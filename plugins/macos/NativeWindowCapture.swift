import Foundation
import AppKit
import CoreGraphics
import CryptoKit
import Darwin

// Explicit one-shot external capture; no AX reads, application mutation or permissions UI.
enum NativeWindowCapture {
    struct Refusal: Error { let code: String; let exit: Int32 }
    struct Options {
        let pid: Int32
        let window: UInt32
        let bundle: String
        let output: URL
        let parentDirectory: FileHandle
        let request: String
        let deadlineMS: Int
        let expectedLaunch: Double?
        static func parse(_ arguments: [String]) throws -> Options {
            guard arguments.count <= 14, arguments.count % 2 == 0,
                  arguments.reduce(0, { $0 + $1.utf8.count }) <= 8192 else { throw invalid() }
            var values: [String: String] = [:]
            let allowed = Set(["--pid", "--window-id", "--expected-bundle", "--out", "--request-id", "--deadline-ms", "--expected-launch-time"])
            for index in stride(from: 0, to: arguments.count, by: 2) {
                let flag = arguments[index], value = arguments[index + 1]
                guard allowed.contains(flag), values[flag] == nil, !value.isEmpty,
                      !value.utf8.contains(0) else { throw invalid() }
                values[flag] = value
            }
            guard let rawPID = values["--pid"], rawPID.allSatisfy({ $0.isASCII && $0.isNumber }),
                  let pid = Int32(rawPID), pid > 0,
                  let rawWindow = values["--window-id"], rawWindow.allSatisfy({ $0.isASCII && $0.isNumber }),
                  let window = UInt32(rawWindow), window > 0,
                  let bundle = values["--expected-bundle"], bundle.utf8.count <= 256,
                  bundle.utf8.allSatisfy({ (65...90).contains($0) || (97...122).contains($0) || (48...57).contains($0) || [45,46,95].contains($0) }),
                  let path = values["--out"], path.hasPrefix("/"), path.utf8.count <= 4096,
                  let request = values["--request-id"], request.utf8.count <= 64,
                  request.utf8.allSatisfy({ (65...90).contains($0) || (97...122).contains($0) || (48...57).contains($0) || [45,46,95].contains($0) })
            else { throw invalid() }
            let deadline = try values["--deadline-ms"].map { value in
                guard let ms = Int(value), ms > 0 else { throw invalid() }
                return ms
            } ?? 5000
            var launch: Double?
            if let value = values["--expected-launch-time"] {
                guard let number = Double(value), number.isFinite, number > 0 else { throw invalid() }
                launch = number
            }
            let url = URL(fileURLWithPath: path)
            let output = url.standardizedFileURL
            func canonical(_ path: String) throws -> String {
                guard let actual = realpath(path, nil) else { throw Refusal(code: "invalid_destination", exit: 2) }
                defer { free(actual) }
                return String(cString: actual)
            }
            let parent = try canonical(output.deletingLastPathComponent().path)
            let temp = try canonical(FileManager.default.temporaryDirectory.path)
            let flags = O_RDONLY | O_DIRECTORY | O_CLOEXEC
            let parentDirectory: FileHandle
            if path.hasPrefix("/Volumes/") || parent.hasPrefix("/Volumes/") || (parent != temp && !parent.hasPrefix(temp + "/")) {
                // Darwin Foundation may return the user cache volume even when TMPDIR
                // names a different, explicitly selected task workspace.
                guard path == output.path, let task = ProcessInfo.processInfo.environment["TMPDIR"],
                      task.hasPrefix("/") else { throw Refusal(code: "destination_must_be_system_temp", exit: 2) }
                let taskPath = task.hasSuffix("/") ? String(task.dropLast()) : task
                let components = URL(fileURLWithPath: taskPath).pathComponents
                let parentPath = output.deletingLastPathComponent().path
                guard components.count >= 5, components[1] == "Volumes", components[components.count-2] == "tmp",
                      parent == parentPath, parentPath == taskPath || parentPath.hasPrefix(taskPath + "/") else {
                    throw Refusal(code: "destination_must_be_system_temp", exit: 2)
                }
                func ownedDirectory(_ fd: Int32, on device: dev_t? = nil) throws -> FileHandle {
                    guard fd >= 0 else { throw Refusal(code: "invalid_destination", exit: 2) }
                    let handle = FileHandle(fileDescriptor: fd, closeOnDealloc: true)
                    var info = stat()
                    guard fstat(fd, &info) == 0, info.st_uid == geteuid(),
                          device.map({ info.st_dev == $0 && info.st_mode & 0o022 == 0 }) ?? (info.st_mode & 0o777 == 0o700) else {
                        throw Refusal(code: "invalid_destination", exit: 2)
                    }
                    return handle
                }
                var handle = try ownedDirectory(open(taskPath, flags | O_NOFOLLOW_ANY))
                var mount = statfs()
                let volume = "/Volumes/" + components[2]
                guard fstatfs(handle.fileDescriptor, &mount) == 0, withUnsafeBytes(of: &mount.f_mntonname, {
                    String(decoding: $0.prefix(while: { $0 != 0 }), as: UTF8.self) == volume
                }) else { throw Refusal(code: "invalid_destination", exit: 2) }
                var rootInfo = stat()
                guard fstat(handle.fileDescriptor, &rootInfo) == 0 else { throw Refusal(code: "invalid_destination", exit: 2) }
                for child in parentPath.dropFirst(taskPath.count).split(separator: "/") {
                    handle = try ownedDirectory(openat(handle.fileDescriptor, String(child), flags | O_NOFOLLOW), on: rootInfo.st_dev)
                }
                parentDirectory = handle
            } else {
                let fd = open(parent, flags | O_NOFOLLOW_ANY)
                guard fd >= 0 else { throw Refusal(code: "invalid_destination", exit: 2) }
                parentDirectory = FileHandle(fileDescriptor: fd, closeOnDealloc: true)
            }
            return Options(pid: pid, window: window, bundle: bundle,
                output: URL(fileURLWithPath: parent, isDirectory: true).appendingPathComponent(output.lastPathComponent, isDirectory: true), parentDirectory: parentDirectory,
                request: request, deadlineMS: deadline, expectedLaunch: launch)
        }
    }
    static func discoveryOptions(_ arguments: [String]) throws -> Options {
        guard arguments.filter({ $0 == "--list-windows" }).count == 1 else { throw invalid() }
        let rest = arguments.filter { $0 != "--list-windows" }
        guard rest.count % 2 == 0, rest.count <= 8 else { throw invalid() }
        for index in stride(from: 0, to: rest.count, by: 2) {
            guard ["--pid", "--expected-bundle", "--expected-launch-time", "--deadline-ms"].contains(rest[index]) else { throw invalid() }
        }
        return try Options.parse(rest + ["--window-id", "1", "--out",
            FileManager.default.temporaryDirectory.appendingPathComponent("unused-window-list").path,
            "--request-id", "window-list"])
    }
    @MainActor static func listWindows(_ options: Options) throws -> [String: Any] {
        let process = try ProcessIdentity.read(options)
        guard let rows = CGWindowListCopyWindowInfo([.optionAll, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] else {
            throw OwnedCaptureError.targetUnresolved
        }
        var windows: [[String: Any]] = []
        // Window-server inventory is an opaque public API return. Only exact-PID
        // numeric metadata is copied/output; never titles or other-owner content.
        for row in rows where row[kCGWindowOwnerPID as String] as? Int32 == process.pid {
            guard let window = row[kCGWindowNumber as String] as? UInt32,
                  let values = row[kCGWindowBounds as String] as? [String: Any],
                  let frame = CGRect(dictionaryRepresentation: values as CFDictionary),
                  [frame.minX, frame.minY, frame.width, frame.height].allSatisfy({ $0.isFinite }),
                  frame.width > 0, frame.height > 0 else { throw NativeAcquisitionError.limit }
            windows.append(["window_id": window, "frame": rect(frame),
                "layer": row[kCGWindowLayer as String] as? Int ?? 0,
                "on_screen": row[kCGWindowIsOnscreen as String] as? Bool ?? false])
        }
        guard try ProcessIdentity.read(options) == process else { throw OwnedCaptureError.staleTarget }
        return ["format_version": "1.0.0", "kind": "native_window_candidates", "source": "CGWindowListCopyWindowInfo",
            "process": ["pid": process.pid, "bundle_id": process.bundle, "launch_time": process.launch],
            "coordinate_space": ["kind": "screen", "units": "pt", "origin": "top_left"],
            "windows": windows, "capture_performed": false, "selection": "caller_selects_exact_window_id"]
    }
    struct ProcessIdentity: Equatable {
        let pid: Int32
        let bundle: String
        let launch: Double
        @MainActor static func read(_ options: Options) throws -> ProcessIdentity {
            guard let app = NSRunningApplication(processIdentifier: options.pid), !app.isTerminated,
                  app.bundleIdentifier == options.bundle,
                  let launch = app.launchDate?.timeIntervalSince1970, launch.isFinite,
                  options.expectedLaunch == nil || options.expectedLaunch == launch else {
                throw Refusal(code: "target_unresolved_or_stale_process", exit: 4)
            }
            return ProcessIdentity(pid: options.pid, bundle: options.bundle, launch: launch)
        }
    }
    static let help = """
    capture-window --pid PID --window-id CG_WINDOW_ID --expected-bundle BUNDLE --out NEW_TASK_TEMP_DIRECTORY --request-id ID [--deadline-ms POSITIVE_MS] [--expected-launch-time SECONDS]
    capture-window --list-windows --pid PID --expected-bundle BUNDLE [--expected-launch-time SECONDS]
    Exact already-running window; lossless native window.png + capture.json. No shadow/cursor/audio/child windows, no focus/resize/permission prompt/retry. The platform wait defaults to 5000ms and accepts a positive caller deadline. Capture uses the selected window’s natural pixel size. All image files remain, including partials on failure.
    """
    static func invalid() -> Refusal { Refusal(code: "invalid_capture_arguments", exit: 2) }
    static func limits() -> NativeAcquisitionLimits {
        let memory = Int(clamping: ProcessInfo.processInfo.physicalMemory)
        return NativeAcquisitionLimits(ax_windows: 32, array_page: 32, child_entries: 1280,
            value_utf8_bytes: 4096, action_names: 32, action_name_utf8_bytes: 256,
            batch_values: 8, batch_utf8_bytes: 16384, copied_utf8_bytes: 262144,
            response_slots: 65536, response_string_utf8_bytes: 1048576,
            image_width: memory / 4, image_height: memory / 4, image_pixels: memory / 4,
            image_bytes: memory, png_bytes: .max, sidecar_bytes: 16384)
    }
    static func requireSameDirectory(_ url: URL, _ held: FileHandle) throws {
        var expected = stat(), actual = stat()
        let fd = open(url.path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW_ANY | O_CLOEXEC)
        guard fd >= 0 else { throw Refusal(code: "destination_changed", exit: 2) }
        defer { close(fd) }
        guard fstat(held.fileDescriptor, &expected) == 0, fstat(fd, &actual) == 0,
              expected.st_dev == actual.st_dev, expected.st_ino == actual.st_ino else {
            throw Refusal(code: "destination_changed", exit: 2)
        }
    }
    @discardableResult static func newDirectory(_ url: URL, parentDirectory: FileHandle) throws -> FileHandle {
        try requireSameDirectory(url.deletingLastPathComponent(), parentDirectory)
        let parent = parentDirectory.fileDescriptor
        var info = stat()
        guard fstat(parent, &info) == 0, info.st_uid == geteuid(),
              mkdirat(parent, url.lastPathComponent, mode_t(0o700)) == 0 else {
            throw Refusal(code: "destination_exists_or_unavailable", exit: 2)
        }
        let directory = openat(parent, url.lastPathComponent, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard directory >= 0 else { throw Refusal(code: "invalid_destination", exit: 2) }
        let handle = FileHandle(fileDescriptor: directory, closeOnDealloc: true)
        guard fstat(directory, &info) == 0, info.st_uid == geteuid(), info.st_mode & 0o077 == 0 else {
            throw Refusal(code: "invalid_destination", exit: 2)
        }
        return handle
    }
    static func rect(_ value: CGRect) -> [String: Double] {
        ["x": value.minX, "y": value.minY, "width": value.width, "height": value.height]
    }
    static func imageHash(_ directory: FileHandle, expectedBytes: Int) throws -> String {
        let fd = openat(directory.fileDescriptor, "window.png", O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else { throw NativeAcquisitionError.io }
        let file = FileHandle(fileDescriptor: fd, closeOnDealloc: true)
        defer { try? file.close() }
        var hash = SHA256(), count = 0
        while let chunk = try file.read(upToCount: 65536), !chunk.isEmpty {
            count = try nativeAdd(count, chunk.count)
            guard count <= expectedBytes else { throw NativeAcquisitionError.limit }
            hash.update(data: chunk)
        }
        guard count == expectedBytes else { throw NativeAcquisitionError.io }
        return hash.finalize().map { String(format: "%02x", $0) }.joined()
    }
    @MainActor static func execute(_ options: Options, deadline: Double) async throws -> (metadata: [String: Any], geometry: CaptureGeometry, process: ProcessIdentity, directory: FileHandle) {
        let started = ProcessInfo.processInfo.systemUptime
        let startedUTC = Date().timeIntervalSince1970
        let process = try ProcessIdentity.read(options)
        let before = try CaptureGeometry.read(windowID: options.window, pid: options.pid)
        guard before.frame.width > 0, before.frame.height > 0 else { throw invalid() }
        guard CGPreflightScreenCaptureAccess() else { throw OwnedCaptureError.permissionRequired }
        let directory = try newDirectory(options.output, parentDirectory: options.parentDirectory)
        let acquisition = try NativeAcquisition(limits(), deadline: deadline)
        let acquiredStart = ProcessInfo.processInfo.systemUptime
        // This command owns its process; no H01 parent or reusable session is created.
        // Existing parentOwned path skips the fixture-only global file lock and faults.
        let capture = try await CaptureLifecycle.capture(windowID: options.window, pid: options.pid,
            budget: deadline - acquiredStart, admission: .parentOwned, acquisition: acquisition)
        let acquiredEnd = ProcessInfo.processInfo.systemUptime
        guard try ProcessIdentity.read(options) == process else { throw OwnedCaptureError.staleTarget }
        try before.requireUnchanged(CaptureGeometry.read(windowID: options.window, pid: options.pid))
        let bytes = try writeNativePNG(capture.image, admission: acquisition, directory: options.output, name: "window.png", captureDirectory: directory)
        let hash = try imageHash(directory, expectedBytes: bytes)
        guard try ProcessIdentity.read(options) == process else { throw OwnedCaptureError.staleTarget }
        try before.requireUnchanged(CaptureGeometry.read(windowID: options.window, pid: options.pid))
        try acquisition.check()
        let screenSpace: [String: Any] = ["units": "pt", "origin": "top_left", "kind": "screen"]
        let imageSpace: [String: Any] = ["units": "px", "origin": "top_left", "kind": "image"]
        var mapping: [String: Any] = ["status": "unknown", "reason": "full_window_source_mapping_not_established"]
        if let known = capture.mapping {
            mapping = ["status": "known", "source": "SCContentFilter.contentRect_and_pointPixelScale_with_CG_geometry_revalidation",
                "from": screenSpace, "to": imageSpace, "screen_to_image_affine": known.affine,
                "window_local_to_image_affine": [Double(capture.scale), 0, 0, Double(capture.scale), 0, 0]]
        }
        let metadata: [String: Any] = ["format_version": "1.0.0", "kind": "native_window_capture", "status": "captured",
            "request_id": options.request, "capture_id": UUID().uuidString,
            "source": "UIBlueprint.native-host-helper.ScreenCaptureKit",
            "process": ["pid": process.pid, "bundle_id": process.bundle, "launch_time": process.launch],
            "window_id": options.window,
            "timing": ["clock": "system_uptime_seconds", "request_start": started,
                "request_start_unix_seconds": startedUTC, "acquisition_start": acquiredStart,
                "acquisition_end": acquiredEnd, "validated_end": ProcessInfo.processInfo.systemUptime],
            "window_server_frame": rect(before.frame), "sck_window_frame": rect(capture.windowFrame),
            "filter_content_rect": rect(capture.filterRect), "window_coordinate_space": screenSpace,
            "point_pixel_scale": capture.scale,
            "image": ["path": options.output.appendingPathComponent("window.png").path,
                "format": "png", "lossless": true, "width_px": capture.image.width, "height_px": capture.image.height,
                "bytes": bytes, "sha256": hash, "resampled": false, "bits_per_component": capture.image.bitsPerComponent],
            "metadata_path": options.output.appendingPathComponent("capture.json").path,
            "convention": ["capture_kind": "window_isolated", "region": "full_window", "shadow": false,
                "cursor": false, "audio": false, "child_windows": false, "dynamic_range": "SDR"],
            "mapping": mapping,
            "association": ["layout_snapshot_modified": false, "layout_root_to_window": "consumer_verification_required",
                "presented_frame_atomicity": "unknown", "occlusion": "not_established"]]
        return (metadata, before, process, directory)
    }
    @MainActor static func run(_ arguments: [String]) async -> Int32 {
        if arguments == ["--help"] { FileHandle.standardOutput.write(Data((help + "\n").utf8)); return 0 }
        do {
            let listing = arguments.contains("--list-windows")
            let options = try listing ? discoveryOptions(arguments) : Options.parse(arguments)
            let deadline = ProcessInfo.processInfo.systemUptime + Double(options.deadlineMS) / 1000
            guard let fire = UInt64(exactly: (deadline * 1_000_000_000).rounded(.up)) else { throw invalid() }
            let watchdog = DispatchWorkItem { @Sendable in
                FileHandle.standardError.write(Data("capture_deadline\n".utf8)); _exit(4)
            }
            DispatchQueue.global().asyncAfter(deadline: DispatchTime(uptimeNanoseconds: fire), execute: watchdog)
            defer { watchdog.cancel() }
            if listing {
                let result = try listWindows(options)
                let data = try JSONSerialization.data(withJSONObject: result, options: [.sortedKeys])
                FileHandle.standardOutput.write(data); FileHandle.standardOutput.write(Data([10]))
                return 0
            }
            let captured = try await execute(options, deadline: deadline)
            let result = captured.metadata
            var data = try JSONSerialization.data(withJSONObject: result, options: [.sortedKeys])
            data.append(10)
            let writer = try NativeArtifactWriter(directory: options.output, destination: "capture.json",
                cap: data.count, deadline: deadline, captureDirectory: captured.directory)
            let stored = data.withUnsafeBytes { writer.put($0.baseAddress!, count: $0.count) }
            _ = try writer.finish(encoderSucceeded: stored == data.count)
            do {
                guard try ProcessIdentity.read(options) == captured.process else { throw OwnedCaptureError.staleTarget }
                try captured.geometry.requireUnchanged(CaptureGeometry.read(windowID: options.window, pid: options.pid))
                try requireSameDirectory(options.output, captured.directory)
                guard ProcessInfo.processInfo.systemUptime < deadline else { throw NativeAcquisitionError.expired }
            } catch {
                // Only this request's non-image sidecar is retired on failed final validation.
                // PNG/staging image paths are always retained and never advertised as success.
                _ = unlinkat(captured.directory.fileDescriptor, "capture.json", 0)
                throw error
            }
            FileHandle.standardOutput.write(data)
            return 0
        } catch {
            let failure: Refusal
            if let refusal = error as? Refusal { failure = refusal }
            else if let native = error as? NativeAcquisitionError {
                failure = Refusal(code: native == .limit ? "capture_limit" : native == .expired ? "capture_deadline" : "capture_io", exit: native == .limit ? 2 : native == .expired ? 4 : 1)
            } else { failure = Refusal(code: CaptureLifecycle.issue(error).code, exit: 4) }
            FileHandle.standardError.write(Data((failure.code + "\n").utf8)); return failure.exit
        }
    }
}
