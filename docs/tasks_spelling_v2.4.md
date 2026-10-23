# SpellingBeast v2.4 — Dev Task Plan

**Source of truth:** `docs/spec_spelling_v2.4.md`
**Base:** v2.3 `feat/adventure-map-v2.3` / `93877139a1a8ccc3ef3e14816a985c2581c3e292`
**Target branch:** `feat/fantasy-world-ui-v2.4`
**Protected:** never modify, push to, or merge into `main`; do not merge a PR.

## TASK-240 — UI inventory and design system — COMPLETE

- Inspect all existing screens/routes, responsive rules, localization, SVG sprite, and test helpers before editing.
- Define and implement local fantasy theme tokens, original cloud/scroll/card/button primitives, sky scenery, and bee/illustration treatments based on the supplied image.
- Do not use the attached image as a page background or add external assets/dependencies.
- Done when the visual primitives are reusable, accessible/decorative as appropriate, and do not alter existing business behavior.

## TASK-241 — Adventure hub and Play/Resume — COMPLETE

- Rework the primary signed-in landing screen into the reference-inspired fantasy hub.
- Add actual-data progress chips, active word-list indicator/selection, a single dominant Play/Resume action, level list, and persistent Word Bank navigation.
- Empty list → Word Bank; one list → auto-select; multiple lists → explicit active bank/change path. Keep list selection UI-only; no new server schema.
- Play begins the recommended level directly; locked and save-failure behaviors remain truthful.
- Done when first-run, one-list, multi-list, progress, replay, and zero-list states have automated browser coverage.

## TASK-242 — Cloud level cards and Adventure integration — COMPLETE

- Replace existing map presentation with vertically readable cloud-shaped cards using localized themed labels, stars, and accessible completed/recommended/available/locked states.
- Preserve the existing level-domain module and per-list progress semantics.
- Done when unlocked cards start directly, locked cards are disabled/out of tab order, current stars/status are accurate, and map return/scroll/focus behavior works.

## TASK-243 — Word Bank and existing navigation — COMPLETE

- Give the existing word-list manager a matching Word Bank presentation and wire select/switch/back navigation to the correct active Adventure hub.
- Preserve create/import/edit/delete, TXT/CSV/textarea formats, Free Practice, Mistakes, and account/logout flows.
- Done when existing list CRUD and entry actions still work from the redesigned navigation with no data loss.

## TASK-244 — Practice, feedback, and completion reskin — COMPLETE

- Apply restrained fantasy scene/components to setup, Free Practice, Mistakes, Adventure practice, answer feedback, and completion/error states.
- Retain short labels, one dominant action, existing exact spelling/audio/session transitions, completion actions, and retry-save gating.
- Done when both practice modes and Mistakes execute the old full loop without an added decision step.

## TASK-245 — Localization, accessibility, responsive, regression — COMPLETE

- Complete English/Chinese copy; keyboard/focus, ARIA, contrast, reduced motion, touch target, and overflow behavior.
- Add deterministic unit/browser assertions for active-list selection, hub transitions, displayed real counters, level statuses, no fake currencies/lives, Word Bank actions, and all key viewport/state combinations.
- Done when `npm test` and all 4 existing UI E2E scripts plus new v2.4 E2E checks pass; fix failures.

## TASK-246 — Docs, visual QA, delivery evidence — COMPLETE

- Update `docs/progress_spelling.md` and `docs/implementation_notes.md` without leaving stale claims that contradict v2.4.
- Run full tests and real-browser E2E; visually inspect the 320×568, 390×844, and desktop hub plus at least one learning flow; correct obvious issues.
- Confirm no DB/API/migration/economy scope creep. Commit and push only `feat/fantasy-world-ui-v2.4`; verify origin SHA equals local HEAD and worktree is clean. Do not create/merge a PR.
- Final evidence: actual behavior summary, exact test commands/results, commit SHA, remote branch URL, preview/screenshot if usable, and cloud-only checks not run.
