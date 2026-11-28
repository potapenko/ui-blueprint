// Fixture-only original UIKit hierarchy observation; no replacement renderer.
import SwiftUI
import UIKit

@MainActor @Observable final class OriginalImageState {
    var phase = 0
    var frame = CGRect.zero
    private var witnesses: [ObjectIdentifier: String] = [:]
    func observe() {
        let windows = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
            .flatMap(\.windows).filter { !$0.isHidden && $0.isKeyWindow }
        guard windows.count == 1, let window = windows.first else { return }
        var nodes: [[String:Any]] = []
        func visit(_ view:UIView,_ parent:Int?) {
            guard nodes.count < 256 else { return }
            let index=nodes.count
            let object=ObjectIdentifier(view)
            let identity=witnesses[object] ?? UUID().uuidString
            witnesses[object]=identity
            var value: [String:Any] = ["index":index,"identity":identity,
                "parent":parent as Any? ?? NSNull(),
                "type":String(reflecting:type(of:view)).split(separator:"<",maxSplits:1).first.map(String.init) ?? "unknown",
                "bounds":[view.bounds.minX,view.bounds.minY,view.bounds.width,view.bounds.height],
                "is_ui_image_view":view is UIImageView,"subview_count":view.subviews.count]
            if let imageView=view as? UIImageView {
                value["image_present"] = imageView.image != nil
                if let image=imageView.image {
                    value["image_size_pt"]=[image.size.width,image.size.height]
                    value["image_scale"]=image.scale
                }
            }
            nodes.append(value)
            for child in view.subviews {visit(child,index)}
        }
        visit(window,nil)
        let data: [String:Any] = ["pid":ProcessInfo.processInfo.processIdentifier,"phase":phase,
            "source_image_mounted":phase != 1,"source_frame":[frame.minX,frame.minY,frame.width,frame.height],
            "window_scale":window.screen.scale,"nodes":nodes]
        if let bytes=try? JSONSerialization.data(withJSONObject:data,options:.sortedKeys) {
            try? bytes.write(to:FileManager.default.temporaryDirectory.appendingPathComponent("original-\(phase).json"),options:.atomic)
        }
    }
}
@main struct SwiftUIImageOriginalViewFixture: App {
    @State private var state=OriginalImageState()
    var body: some Scene {
        WindowGroup {
            ZStack(alignment:.topLeading) {
                Color.black
                if state.phase != 1 {
                    Image(systemName:"gearshape")
                        .resizable().renderingMode(.template).scaledToFit()
                        .frame(width:30,height:30)
                        .onGeometryChange(for:CGRect.self) { $0.frame(in:.global) } action: { state.frame=$0 }
                        .offset(x:240,y:180)
                }
            }.ignoresSafeArea().foregroundStyle(.white)
                .font(.system(size:17,weight:.regular))
                .environment(\.displayScale,2)
                .task {
                    let root=FileManager.default.temporaryDirectory
                    for _ in 0..<1800 {
                        if let text=try? String(contentsOf:root.appendingPathComponent("phase"),encoding:.utf8),
                           let phase=Int(text.trimmingCharacters(in:.whitespacesAndNewlines)),(0...2).contains(phase) {state.phase=phase}
                        let trigger=root.appendingPathComponent("observe.request")
                        if FileManager.default.fileExists(atPath:trigger.path) {
                            try? FileManager.default.removeItem(at:trigger);state.observe()
                        }
                        try? await Task.sleep(for:.milliseconds(100))
                    }
                }
        }
    }
}
