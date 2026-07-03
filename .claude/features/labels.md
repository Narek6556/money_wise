# Feature: Labels

Labels are the primary organizational unit for expenses. Every expense has exactly one label. Labels are managed globally (not per month) and can be created inline during expense entry.

---

## Screens

- `LabelsPage` — full label list with create, edit, delete (accessible from Settings)
- `LabelPickerSheet` — bottom sheet used during expense creation (search + inline create)
- `CreateLabelPage` / `EditLabelPage` — label form (or modal)

Labels do **not** have a dedicated bottom nav tab in MVP.

---

## Data Model

```json
{
  "id": "label_id",
  "name": "Food",
  "color": "#FF9500",
  "icon": "fork.knife",
  "createdAt": "2026-06-28T10:30:00"
}
```

Fields:
- `name` — unique, user-defined string
- `color` — hex color string
- `icon` — optional SF Symbol / icon name

---

## Default Labels

Seeded on first app launch:

Food, Transport, Rent, Mortgage, Entertainment, Health, Subscriptions, Shopping, Gifts, Education, Other

---

## Label Picker (Inline During Expense Entry)

1. User opens label field on the Add Expense form
2. Bottom sheet opens showing all labels
3. User can search by name (real-time filter)
4. If typed name does not match any label → show **"Create 'X' label"** option
5. Tapping "Create" → creates the label and attaches it to the expense in one action

---

## Label Management (Settings)

From `LabelsPage`:
- View all labels (name, color, icon)
- Create a new label
- Edit an existing label (name, color, icon)
- Delete a label

**Delete behavior:**
- If the label has no expenses → delete immediately
- If the label has expenses → show confirmation dialog:
  - "Move expenses to 'Other' and delete" → reassigns all expenses, then deletes label
  - "Cancel" → no change

---

## Architecture

**Layer:** `features/labels/`

```
labels/
├── data/
│   └── label_repository.dart      # LabelRow → Label domain model
├── domain/
│   └── label_service.dart         # BehaviorSubject<List<Label>>, CRUD ops
└── presentation/
    ├── pages/
    │   ├── labels_page.dart
    │   └── label_form_page.dart    # create + edit
    ├── store/
    │   └── label_store.dart
    └── widgets/
        ├── label_tile.dart
        └── label_picker_sheet.dart   # shared, used by ExpenseFormPage
```

**`LabelService` exposes:**
- `labels$` → `Stream<List<Label>>` — BehaviorSubject, replays on subscribe
- `createLabel(String name, String color, String? icon)`
- `updateLabel(String id, String name, String color, String? icon)`
- `deleteLabel(String id, {bool moveExpensesToOther = true})`

`LabelPickerSheet` is a presentation widget shared between the Expenses and Labels features. Because it's used in 2+ features it lives in `lib/shared/widgets/` or `features/labels/presentation/widgets/` — promote to shared if used outside the labels/expenses boundary.

---

## Empty States

| Condition | Message | CTA |
|---|---|---|
| No labels | "Create labels to organize your expenses." | Create Label |
