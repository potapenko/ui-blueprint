#[path = "../examples/support/window_view.rs"]
#[allow(dead_code)] // Native command/output helpers are exercised by the example.
mod support;

use gpui_kit::{
    AppContext, Bounds, TestAppContext, WindowBounds, WindowOptions, px, size, test::TestWindowExt,
};
use std::time::Duration;
use uiblueprint_gpui::{Configuration, Request, Session, register};

// Compare actual painted primitives, not successful layout samples. All modes
// use the same content, including RenderOnce controls and a deferred overlay.
#[gpui_kit::test]
fn registration_and_markers_preserve_paint_before_any_request(cx: &mut TestAppContext) {
    let mut baseline = None;
    for (registered, marked) in [(false, false), (true, false), (true, true)] {
        let mut app = cx.new_app();
        app.update(|cx| {
            gpui_kit::init(cx);
            if registered {
                register(Configuration::application("test.app", "paint", "run"), cx).unwrap();
            }
        });
        let (handle, _view) = app.update(|cx| {
            gpui_kit::open_window(
                WindowOptions {
                    window_bounds: Some(WindowBounds::Windowed(Bounds::new(
                        Default::default(),
                        size(px(720.), px(640.)),
                    ))),
                    ..Default::default()
                },
                cx,
                |window, cx| {
                    cx.new(|cx| support::WindowView::new(window, cx, marked, Default::default()))
                },
            )
            .unwrap()
        });
        let mut frames = Vec::new();
        for action in [None, Some("gap"), Some("overlay")] {
            app.update_window(handle, |_, window, cx| {
                if let Some(action) = action {
                    window.click(action, cx);
                }
                window.render_frame(cx);
                if registered {
                    assert!(
                        Session::for_window(window, cx)
                            .unwrap()
                            .take(window)
                            .is_none()
                    );
                }
                let quads = window.painted_quads();
                assert!(quads.len() > 10, "content must actually paint");
                frames.push(format!("{quads:?}"));
            })
            .unwrap();
            app.run_until_parked();
            app.update_window(handle, |_, window, cx| {
                if registered {
                    assert!(
                        Session::for_window(window, cx)
                            .unwrap()
                            .take(window)
                            .is_none()
                    );
                }
                // Include a subsequent cached/ordinary draw after retirement.
                window.render_frame(cx);
                assert_eq!(
                    frames.last().unwrap(),
                    &format!("{:?}", window.painted_quads())
                );
            })
            .unwrap();
        }
        assert_ne!(
            frames[0], frames[1],
            "button input must still change the scene"
        );
        assert_ne!(frames[1], frames[2], "deferred overlay must still paint");
        if let Some(baseline) = &baseline {
            assert_eq!(
                &frames, baseline,
                "registered={registered}, marked={marked}"
            );
        } else {
            baseline = Some(frames.clone());
        }
        if registered {
            let session = app
                .update_window(handle, |_, window, cx| {
                    let session = Session::for_window(window, cx).unwrap();
                    session
                        .request(
                            Request::capture("capture", "paint", Duration::from_secs(2), 1_048_576),
                            window,
                        )
                        .unwrap();
                    window.render_frame(cx);
                    assert_eq!(
                        frames.last().unwrap(),
                        &format!("{:?}", window.painted_quads())
                    );
                    session
                })
                .unwrap();
            app.run_until_parked();
            app.update_window(handle, |_, window, _| {
                let capture = session.take(window).unwrap().unwrap();
                assert!(capture.mount("window_root").is_some());
                assert_eq!(capture.mount("content").is_some(), marked);
                assert!(capture.to_json(&session, window).is_ok());
            })
            .unwrap();
        }
    }
}
