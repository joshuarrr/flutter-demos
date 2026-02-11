# Component libraries we've tried

## Widgetbook

Widgetbook runs as a separate app target: you open the Widgetbook app on a device/simulator and browse use cases there. It integrates with annotations and supports theming; we use it for desktop and web. It does not run inside the main app, so you don’t get the same process or in-app hot reload as the rest of the demos.

| Pros | Cons |
|------|------|
| Solid desktop/web experience; good theming and addons | Must run in isolation (separate app/device), not embedded in main app |
| Annotation-based use cases; familiar Storybook-style workflow | No single-device, in-app catalog alongside other demos |

## storybook_flutter

storybook_flutter is an embeddable storybook: you add it as a route inside your app and get stories, knobs, and theme toggles in the same process with full hot reload. We use it as the in-app component catalog (demo title: “storybook_flutter”). The plugin panel uses fixed-width layout and does not adapt to narrow viewports, so on phones you get overflow and a broken layout.

| Pros | Cons |
|------|------|
| Runs in-app on the same device/simulator; full hot reload | Mobile layout is poor (fixed-width panels overflow on narrow screens) |
| Stories + knobs + theme mode; single dependency | Plugin UI not designed for small viewports |
