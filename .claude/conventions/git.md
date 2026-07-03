# Git Conventions

## Branch naming

```
main                      — always deployable, protected
feature/<short-name>      — new feature work
fix/<short-name>          — bug fixes
refactor/<short-name>     — structural changes, no behavior change
chore/<short-name>        — deps, config, docs, tooling
```

Examples:
```
feature/labels-crud
feature/add-expense-form
feature/dashboard-income-section
fix/savings-calculation-when-no-income
refactor/expense-service-to-behavior-subject
chore/add-drift-package
```

Branch off `main`. Merge via PR when the feature passes its acceptance criteria.

---

## Commit format

```
<type>(<scope>): <short description>

[optional body — what and why, not how]
[optional footer — breaking changes, closes #issue]
```

Types:
- `feat` — new user-visible feature
- `fix` — bug fix
- `refactor` — code change with no behavior change
- `chore` — non-code change (pubspec, config, docs)
- `test` — adding or fixing tests
- `style` — formatting only

Scopes (match feature folder names):
`labels`, `expenses`, `income`, `dashboard`, `analytics`, `settings`, `database`, `di`, `router`, `design-system`

Examples:
```
feat(expenses): add optimistic delete with rollback
feat(labels): inline create from expense form
fix(dashboard): savings card shows wrong sign when expenses > income
refactor(income): extract actual income sum to service layer
chore(database): add Drift package and AppDatabase skeleton
test(expenses): cover optimistic rollback in ExpenseListStore
```

---

## WIP commits during Claude Code sessions

When Claude Code is in the middle of multi-step implementation and needs to checkpoint:

```
wip(expenses): add expense repository and dao — store pending

WIP: repository and DAO complete, passing tests.
Next: implement ExpenseListStore and wire to DashboardService.
```

WIP commits must be squashed before merging to main. Never merge a branch with a `wip:` commit at the tip.

To squash:
```bash
git rebase -i origin/main
# mark all wip commits as "squash" or "fixup"
```

---

## Progress tracking in commits

After completing a feature's layer, update the checklist in `.claude/CLAUDE.md`:

```
chore(progress): mark expenses data + domain layer complete
```

Update `.claude/progress/active.md` at the start and end of every Claude session:

```
chore(progress): update active.md — starting expense store implementation
```

---

## What not to commit

- `*.g.dart` — **do commit** generated files (they are part of the build)
- `.dart_tool/` — gitignored
- `build/` — gitignored
- `.claude/progress/active.md` changes that don't reflect actual progress — keep this file accurate

---

## Before opening a PR

1. `flutter analyze` — zero issues
2. `flutter test` — all passing
3. Feature checklist in `.claude/CLAUDE.md` updated
4. No `wip:` commits remaining
5. `active.md` updated to reflect completion
