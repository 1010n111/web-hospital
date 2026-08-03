# src/utils/generator KNOWLEDGE BASE

## OVERVIEW
Metadata and emitters for the form builder under `src/views/tool/build`.

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Add/edit component type | `config.js` | Update metadata defaults and Element-UI document URL. |
| Generate template | `html.js` | Builds Vue template strings from fields/layouts. |
| Generate script | `js.js` | Builds data/rules/method script content. |
| Generate style | `css.js` | Emits generated style block. |
| Runtime render | `render.js` | Renders configured components in the builder canvas. |
| Default drawing | `drawingDefalut.js` | Initial builder state loaded by `tool/build/index.vue`. |
| Icon list | `icon.json` | Icon selector source data. |

## CONVENTIONS
- `config.js` exports `formConf`, `inputComponents`, `selectComponents`, `layoutComponents`, and `trigger`.
- Component metadata property presence controls `RightPanel.vue` field visibility.
- `tagIcon` links metadata, SVG icon names, and builder option labels.
- Validation trigger map omits components that should not generate form rules.
- Element-UI docs links are stored per component in `document`.

## ANTI-PATTERNS
- Do not add a component in `config.js` without checking `render.js`, `html.js`, `js.js`, and `RightPanel.vue` support.
- Do not rename metadata keys like `vModel`, `layout`, `children`, `regList`, `changeTag`; builder logic depends on them by string key.
- Do not assume questionnaire uses this full config; it has an inline reduced config.

## NOTES
- `config.js` still has default upload action `https://jsonplaceholder.typicode.com/posts/`; verify backend contract before exposing upload generation in production workflows.
