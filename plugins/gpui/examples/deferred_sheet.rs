//! Native scheduled-capture regression: after-paint request, normal root, component.
//! Run with an existing output directory in the app's internal temporary area.
use gpui_kit::{base::Sheet, prelude::*, *};
use std::{path::PathBuf, time::Duration};
use uiblueprint_gpui::{Configuration, Request, Session};

struct View {
    armed: bool,
    output: PathBuf,
}
impl Render for View {
    fn render(&mut self, window: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let session = Session::for_window(window, cx).unwrap();
        let leaf = session
            .mark("leaf", div().id("leaf").w(px(80.)).h(px(30.)))
            .unwrap();
        let surface = session
            .mark(
                "surface",
                div()
                    .id("surface")
                    .absolute()
                    .left(px(20.))
                    .top(px(100.))
                    .w(px(300.))
                    .h(px(200.))
                    .child(leaf),
            )
            .unwrap();
        let sheet = Sheet::new(cx).surface(surface);
        if !self.armed {
            self.armed = true;
            let request_session = session.clone();
            let output = self.output.clone();
            // Admit after paint, before WindowProbe's retirement of that same draw.
            window.defer(cx, move |window, _| {
                request_session.request(request(0), window).unwrap();
                finish(request_session, output, 0, window);
            });
        }
        session
            .mark(
                "content",
                div()
                    .id("catalog-root")
                    .size_full()
                    .child(deferred(sheet).with_priority(1)),
            )
            .unwrap()
    }
}
fn request(phase: usize) -> Request {
    let request = Request::capture(
        &format!("capture-{phase}"),
        "sheet",
        Duration::from_secs(2),
        1_048_576,
    );
    if phase == 2 {
        request.component("surface")
    } else {
        request
    }
}
fn finish(session: Session, output: PathBuf, phase: usize, window: &mut Window) {
    window.on_next_frame(move |window, _| {
        window.on_next_frame(move |window, cx| {
            let capture = session
                .take(window)
                .expect("frame retired")
                .expect("complete capture");
            for id in ["surface", "leaf"] {
                assert!(capture.mount(id).is_some());
            }
            assert_eq!(capture.mount("content").is_some(), phase != 2);
            assert_eq!(capture.mount("window_root").is_some(), phase != 2);
            let bytes = capture.to_json(&session, window).unwrap();
            std::fs::write(output.join(format!("capture-{phase}.json")), bytes).unwrap();
            println!("captured phase={phase}");
            if phase < 2 {
                session.request(request(phase + 1), window).unwrap();
                finish(session, output, phase + 1, window);
            } else {
                cx.quit();
            }
        });
    });
}
fn main() {
    let output = PathBuf::from(
        std::env::args()
            .nth(1)
            .expect("existing internal temp output directory"),
    );
    let output = output.canonicalize().unwrap();
    assert!(output.starts_with(std::env::temp_dir().canonicalize().unwrap()));
    application()
        .with_assets(gpui_kit::assets::Assets)
        .run(move |cx| {
            gpui_kit::init(cx);
            uiblueprint_gpui::register(
                Configuration::application("uib.fixture", "deferred-sheet", "native-run")
                    .required_anchors(&["content"]),
                cx,
            )
            .unwrap();
            gpui_kit::open_window(
                WindowOptions {
                    window_bounds: Some(WindowBounds::Windowed(Bounds::new(
                        point(px(100.), px(100.)),
                        size(px(390.), px(797.)),
                    ))),
                    ..Default::default()
                },
                cx,
                |_, cx| {
                    cx.new(|_| View {
                        armed: false,
                        output,
                    })
                },
            )
            .unwrap();
        });
}
