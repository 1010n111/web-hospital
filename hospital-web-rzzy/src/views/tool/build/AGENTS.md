# src/views/tool/build KNOWLEDGE BASE

## OVERVIEW
Generic drag/drop form generator UI. It creates Vue code from component metadata in `src/utils/generator`.

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Builder page | `index.vue` | Three-column designer, export/copy flow, drawing list state. |
| Property editor | `RightPanel.vue` | Large conditional Element-UI panel keyed by `activeData` fields. |
| Canvas item rendering | `DraggableItem.vue` | Nested row/col item interactions. |
| Generation type dialog | `CodeTypeDialog.vue` | Selects generation output mode and file name. |
| Icon/tree dialogs | `IconsDialog.vue`, `TreeNodeDialog.vue` | Helpers for icon and cascader option editing. |
| Component metadata | `../../utils/generator/config.js` | Source of input/select/layout component definitions. |
| Code emitters | `../../utils/generator/html.js`, `js.js`, `css.js`, `render.js` | Transform metadata to Vue template/script/style. |

## CONVENTIONS
- `index.vue` uses `vuedraggable` groups named `componentsGroup` and clones palette items into `drawingList`.
- `cloneComponent` assigns `formId`, `renderKey`, `vModel` or `componentName`; generated names follow `field<N>` and `row<N>`.
- `RightPanel.vue` shows fields by testing whether properties exist on `activeData`; metadata shape controls UI visibility.
- Code generation path: `AssembleFormData()` -> `makeUpHtml/makeUpJs/makeUpCss` -> `vueTemplate/vueScript/cssStyle` -> `beautifier.html`.
- Copy uses hidden `#copyNode` plus `ClipboardJS`; download uses `file-saver`.

## ANTI-PATTERNS
- Do not add new editable properties only in `RightPanel.vue`; add defaults in `src/utils/generator/config.js` and emit handling if needed.
- Do not break `renderKey` updates; they force Element/Vue rerenders after component type and color-format changes.
- Do not remove `layoutTree` or row/col recursive handling when touching nested layouts.
- Do not reuse this builder's full component set for questionnaire without checking `src/views/questionnaire/AGENTS.md`.

## HOTSPOTS
- `RightPanel.vue` is 900+ lines and mostly conditional property forms; prefer small local edits.
- `index.vue` has unscoped SCSS for the full-height board; inspect visual side effects manually after layout changes.
