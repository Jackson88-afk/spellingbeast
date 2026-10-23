# SpellingBeast — Product Specification v2.4

**Status:** Approved to implement from the supplied visual reference
**Base:** v2.3 Illustrated Adventure Journey (`docs/spec_spelling_v2.3.md`)
**Release theme:** Dreamy Fantasy World UI

## Goal

Redesign the whole app’s presentation and navigation around the supplied pastel fantasy-game reference: a magical sky world, a prominent Play action, cloud-shaped level cards, and a clear Word Bank entry. Keep the child’s next step obvious and preserve all existing learning, Adventure, auth, and persistence rules.

## Design Direction

- Mobile-first, warm and dreamy: lavender, pink, cloud blue, cream, and restrained gold accents; rounded cloud/scroll surfaces, soft depth, outlined icons, and a friendly bee mascot.
- The Adventure hub hierarchy follows the reference: compact real progress chips → SpellingBeast hero/mascot → one prominent Play/Resume action → ascending cloud level cards → persistent, clearly named Word Bank action.
- Use original local inline SVG and CSS artwork/primitives. Treat the screenshot as visual inspiration; do not embed or depend on its raster image, external art, font, or asset service.
- Keep controls and status legible against decoration. Art is decorative, never obscures content, never captures pointer input, and is hidden from assistive technology.

## Functional Requirements

**R1. Adventure hub.** Make the fantasy hub the primary signed-in landing view. Show a compact title/mascot, localized language/account controls, actual progress summaries, the selected word-list name, one obvious Play/Resume CTA, the Adventure level sequence, and a persistent Word Bank action. A first-time/empty account gets a clear Word Bank action; Play routes there instead of starting an invalid session.

**R2. Word Bank selection.** The hub is scoped to one existing word list at a time because Adventure progress is per list. Selecting a list in Word Bank activates it and returns to its hub. With one list, select it automatically; with multiple lists, expose the active list and an easy, labeled way to change it. Do not add a server field or alter word-list/progress persistence solely for this view preference.

**R3. Play behavior.** Play starts the currently recommended unlocked level for the active list directly, with no extra setup screen. If the list has no confirmed completed level, start its first level. After all levels are passed, Play offers the existing replay behavior. Any pending/failed progress save must retain existing retry gating and must not imply an unconfirmed unlock.

**R4. Level cards.** Present existing Adventure levels as ascending, generous cloud-shaped cards with level number, short localized fantasy-world label, best earned stars, and explicit completed/recommended/available/locked status. Selecting an unlocked card starts it directly; locked levels remain disabled and cannot receive keyboard focus. Preserve the underlying five-words-per-level generation, score thresholds, unlock rules, and best-star behavior exactly.

**R5. Real status only.** Progress chips may show only values derivable from current persisted state (for example, earned Adventure stars and active Word Bank word count/list count). Never display invented/static coin, gem, heart, energy, life, streak, or reward balances. This release adds no economy, consumable, penalty, or reward system.

**R6. Word Bank.** Move existing list management behind the clearly labeled Word Bank action. Preserve textarea/TXT/CSV import, validation, create/edit/delete, existing free Practice, Mistakes, and account behavior. A child can select a list and return to its Adventure hub without data loss. Keep non-primary management actions visually secondary.

**R7. Learning screens.** Apply the same visual language to list editing, Free Practice, Mistakes, Adventure practice, feedback, and completion: compact decorative scene, readable card/surfaces, familiar local speaker/pencil/check/retry/arrow/star symbols, and one clearly dominant action at each step. Preserve the exact existing listen → type → submit → feedback → next loop and save retry/error states; do not add screens or steps to the spelling loop.

**R8. Interaction and navigation.** Provide predictable back/home actions from Word Bank, list editing, Practice, Mistakes, and Adventure. After list selection or returning from a level, restore the correct active-list hub and focus/scroll position without unexpectedly stealing keyboard focus. The bottom Word Bank affordance must not cover scrollable content or controls.

**R9. Localization and accessibility.** Fully localize new UI copy and statuses in English and Simplified Chinese. Preserve semantic headings, native buttons/inputs, logical DOM and keyboard order, visible focus, accessible names/state text for stars and locks, contrast, screen-reader status announcements, and touch targets at least 48×48 px where practical. Decorative SVG has `aria-hidden="true"` and cannot intercept pointers.

**R10. Responsive and motion.** Support 320×568, 390×844, tablet, and desktop without horizontal page overflow, clipped focus, card overlap, or obscured content. Reduce decoration density on narrow screens. Motion is optional, brief, non-blocking, and suppressed under `prefers-reduced-motion`.

## Constraints / Out of Scope

- Keep native HTML/CSS/JS and current backend, auth, database, API, schema, migration, scoring, word parsing, audio, progress ownership, and persistence contracts unchanged.
- No coins, gems, hearts/lives, energy, timers, streaks, points, shops, boosters, ads, analytics, new user profile, or invented counters.
- No third-party UI, game, animation, image, or font dependencies; no remote imagery.
- Do not modify or merge `main`; develop only on `feat/fantasy-world-ui-v2.4`, based on `feat/adventure-map-v2.3`.

## Acceptance Criteria

**AC1.** A new/existing user sees a cohesive fantasy hub. Empty Word Bank → Word Bank; one-list and multi-list flows select an active bank clearly; Play starts/resumes the right recommended Adventure level without an extra setup step.

**AC2.** Level cards display the exact active list’s existing levels, in ascending order, with truthful stars and accessible states; locked cards are not operable; selecting unlocked levels preserves current behavior.

**AC3.** The Word Bank remains fully usable for import, create, edit, delete, Free Practice, and Mistakes, including English/Chinese behavior and local/remote persistence.

**AC4.** Free Practice, Mistakes, Adventure answer/audio/feedback/completion, save failure/retry, replay, and unlock behavior remain unchanged apart from presentation/navigation.

**AC5.** No fake resource balance is shown; all displayed counts match persisted data; no schema/API/migration changes are introduced for the redesign.

**AC6.** At 320×568, 390×844, and desktop sizes, there is no horizontal overflow, clipped focus, overlapping controls/cards, or content hidden behind the Word Bank action. Verify representative hub, Word Bank, practice, feedback, completion, and empty states.

**AC7.** Keyboard and screen-reader operation can select a bank, start/replay/unlock levels, practice, use Mistakes, and return to the right hub. Decorative art is ignored and reduced-motion is respected.

**AC8.** `npm test` plus all four existing real-browser UI E2E scripts pass; new browser tests cover hub entry/selection, Play/resume, level states, navigation, counters, both locales, responsive layouts, accessibility, and reduced motion.

**AC9.** Update versioned spec/task/progress and implementation docs with actual verification evidence. Commit and push to `origin/feat/fantasy-world-ui-v2.4`; verify remote SHA and leave `main` untouched and unmerged.
