# Recording cues and sources moved out of the speaker notes

Headings use the numbers of the earlier 68-slide deck, not the current one.

## Slide 14

Source: Group Report architecture.dot and report.md at 7598b8e; Website e069782.

## Slide 24

Sources: Website e069782. src/pages/login.astro 154–242; backend/internal/auth/auth.go 75–158; backend/internal/httpapi/server.go 97–122 and 178–229.

## Slide 27

The rule is in website/src/lib/build-match.ts, lines 52 to 59.

## Slide 47

See commit 493d7cb, website docs/invariants.md and the recorded Bombadil findings.

## Slide 49

PC Builder segment · 0:00–1:45 · Guest-mode demo from 0:45 to 1:45. [0:00–0:15] Show slide 49, IndexedDB concurrency control. Point to the two tabs. Two browser tabs can open the same saved build. In the old Builder, one tab could finish saving, then the other could overwrite that newer save using its old copy. [0:15–0:45] Switch once to the prepared source view. Point to build-storage.ts lines 24–38 and 51–52. Keep build-session.ts lines 35–50 beside it if it fits at a readable size. I moved guest saves to IndexedDB. One read/write transaction reads the saved record, compares it with the tab’s last known copy, and writes only when they match. We report success when the transaction completes. If the records differ, the newer save stays put and the unsaved draft stays in the open tab. [0:45–1:10] Start the demo. In the Builder, click Rename, type Recording build, press Enter and wait for the save status to clear. Reload with Ctrl+R. Once the name and Ryzen 5 7600 reappear, point to both and finish the cue. Here’s a normal save. I’ll rename this build, then reload. The new name and the selected processor are still there. [1:10–1:45] Switch once to the prepared evidence view. Point to the warning and draft and then to staleSaveRejected: true on the storage evidence card. Leave the evidence visible until 1:45. In the Chrome test, a newer save arrives while the rename field is open. The Builder shows a warning and keeps ‘My unsaved draft’ visible. The test reads IndexedDB separately. It confirms that the newer save is still there and the stale write was refused. Fallback: play recording-assets/pc-builder-fallback.mp4 at 0:45. Start the conflict narration on its screenshot at 1:05 and return to slide 50 at 1:45. Versions 1 and 2 are illustrative. The storage layer compares serialized records. Demo and source views: Website v2.1.0, 1c036c0ab61dd0b98dd938e9fb139dd1b18c5ffa. Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/src/lib/build-storage.ts#L24-L64 Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/src/lib/build-session.ts#L19-L58 Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/tests/rename.browser.mjs#L63-L69 Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/tests/fixtures/storage-browser.mjs#L42-L53

## Slide 50

PC Builder segment · 1:45–2:30 · Historical mutation experiment. [1:45–2:04] End the demo. Return to PowerPoint, advance to slide 50, Mutation testing and regression validation, and point to the mutant and the new assertion. Stay on this slide. Mutant forty-six made a rejected save update the localStorage copy anyway. IndexedDB still refused the write. I added a check that the copy kept the previous save. That check caught the mutation in Chrome. [2:04–2:30] Point to 22/50, 41/50, 49/50 and the timeout line. Hold slide 50 through the handoff to the existing search validation material on slide 51. On that November snapshot, the original Bun suite caught twenty-two out of fifty deliberate changes, or forty-four percent. The expanded suite caught forty-one, or eighty-two percent. With targeted Chrome checks, we caught forty-nine, or ninety-eight percent. One process timed out. It stayed in the total but did not count as a detection. Historical baseline: 895718551a868d2bc486b531e2c8963e7aed5865. Results apply to the fixed 50-mutant manifest. The timed-out process stays in the denominator, not the detection count. Evidence: Website PR #10, archived mutation-report.txt and mutants.json. Mutant #46 failed with “rejected draft was mirrored”. Source: https://github.com/Comp3500-SoftwareEngineering/website/pull/10 Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/tests/fixtures/storage-browser.mjs#L47-L50 Hand off after this slide. The shared deck resumes search validation on slide 51.

## Provenance (numbers of the 66-slide deck: 20, 26, 45 and 46)

- 20: Lecture 5 (sequence diagrams), website documentation and compatibility tests.
- 26: website README, architecture notes and backend API documentation.
- 45, 46: screenshots from a local browser check; 46 also has the compatibility test for a selected socket mismatch.
