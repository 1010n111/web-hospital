# src/views/questionnaire KNOWLEDGE BASE

## OVERVIEW
Questionnaire management plus a customized drag/drop questionnaire designer derived from the generic form builder.

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Questionnaire list CRUD | `index.vue` | Main questionnaire management screen. |
| Answer records | `answer.vue` | Questionnaire answer/result surface. |
| Designer shell | `QuestionnaireItems.vue` | Dialog-based builder; saves questionnaire items to backend. |
| Field property panel | `RightPanel.vue` | Designer-side property editing. |
| Draggable rendering | `DraggableItem.vue` | Component placement/copy/delete behavior. |
| Dialog helpers | `CodeTypeDialog.vue`, `IconsDialog.vue`, `TreeNodeDialog.vue` | Builder modals retained from generator pattern. |

## CONVENTIONS
- `QuestionnaireItems.vue` opens as an `el-dialog` titled `问卷设计`, not a full route page.
- The questionnaire builder defines a reduced `baseComponents` list inline; it does not use the full `src/utils/generator/config.js` lists.
- Item type persistence uses `tagIcon`: saved as `itemType`, restored by matching `baseComponents.filter(it => it.tagIcon == item.itemType)`.
- Options are persisted as JSON strings: `itemOptions` is parsed on load and assigned to `newData.options`.
- Saving builds `items[]` with `questionnaireId`, `itemName`, `itemType`, `itemOptions`, then posts `{ json: JSON.stringify(items) }` through `saveItems`.
- Component identity uses both incrementing `formId` and generated `renderKey`.

## ANTI-PATTERNS
- Do not copy generic `tool/build` behavior wholesale; questionnaire builder intentionally limits component types and save format.
- Do not change `tagIcon` values without updating backend-stored `itemType` compatibility.
- Do not store `itemOptions` as a raw object unless backend contract changes; current load path expects JSON text from the API.
- Do not assume `generateCode` paths are active user flows here; questionnaire save is the main action.

## NOTES
- `QuestionnaireItems.vue` contains global, non-scoped SCSS for the builder board. Style changes can affect the dialog broadly.
- `console.log(clone.renderKey)` exists in `cloneComponent`; production ESLint only warns for console.
