// Controlled source-context feasibility fixture, not consumer application code.
import SwiftUI
import UIKit

@MainActor @Observable final class ImageFixtureState {
    var phase = 0
    var frame = CGRect.zero
}
private final class ImageResolutionBox {
    var size: CGSize?
    var baseline: CGFloat?
}
private struct SourceImageSite: View {
    let state: ImageFixtureState
    @Environment(\.self) private var environment
    private var frameSize: CGFloat { state.phase == 2 ? 40 : 30 }
    private var token: Image { Image(systemName:"gearshape") }
    var body: some View {
        let originalToken = token
        let source = originalToken.resizable().renderingMode(.template).scaledToFit()
            .frame(width:frameSize,height:frameSize)
        source
            .onGeometryChange(for:CGRect.self) { $0.frame(in:.global) } action: { state.frame = $0 }
            .task(id:state.phase) {
                try? await Task.sleep(for:.milliseconds(200))
                let root=FileManager.default.temporaryDirectory
                let enabled=ProcessInfo.processInfo.environment["UIB_IMAGE_FIXTURE_ORACLE"] == "1"
                var output: [String:Any] = ["phase":state.phase,"frame":[state.frame.minX,state.frame.minY,state.frame.width,state.frame.height],"display_scale":environment.displayScale,"enabled":enabled]
                if enabled {
                    let box=ImageResolutionBox()
                    let image=originalToken.resizable().renderingMode(.template)
                    let canvas=Canvas(rendersAsynchronously:false) { context, _ in
                        let resolved=context.resolve(image)
                        box.size=resolved.size;box.baseline=resolved.baseline
                    }.frame(width:1,height:1).environment(\.self,environment)
                    let measure=ImageRenderer(content:canvas)
                    _ = measure.cgImage
                    if let size=box.size, let baseline=box.baseline {
                        output["representation_size"]=[size.width,size.height];output["baseline"]=baseline
                    }
                    let renderer=ImageRenderer(content:source.environment(\.self,environment))
                    renderer.scale=environment.displayScale
                    renderer.proposedSize=ProposedViewSize(width:frameSize,height:frameSize)
                    renderer.isOpaque=false
                    if let image=renderer.cgImage, let png=UIImage(cgImage:image).pngData() {
                        try? png.write(to:root.appendingPathComponent("oracle-\(state.phase).png"),options:.atomic)
                        output["pixels"]=[image.width,image.height]
                    }
                }
                if let data=try? JSONSerialization.data(withJSONObject:output,options:.sortedKeys) {
                    try? data.write(to:root.appendingPathComponent("oracle-\(state.phase).json"),options:.atomic)
                }
            }
    }
}
@main struct SwiftUIImageOracleFixture: App {
    @State private var state=ImageFixtureState()
    var body: some Scene {
        WindowGroup {
            ZStack(alignment:.topLeading) {
                Color.black
                SourceImageSite(state:state).offset(x:240,y:180)
            }.ignoresSafeArea().foregroundStyle(.white)
                .font(.system(size:state.phase == 1 ? 44 : 17,weight:state.phase == 1 ? .black : .regular))
                .environment(\.displayScale,state.phase == 3 ? 3 : 2)
                .task {
                    for _ in 0..<6000 {
                        let p=FileManager.default.temporaryDirectory.appendingPathComponent("phase")
                        if let s=try? String(contentsOf:p,encoding:.utf8),let n=Int(s.trimmingCharacters(in:.whitespacesAndNewlines)),(0...3).contains(n) {state.phase=n}
                        try? await Task.sleep(for:.milliseconds(100))
                    }
                }
        }
    }
}
