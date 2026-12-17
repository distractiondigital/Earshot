# Changelog

## Unreleased

### Fixed

- Long device names in the microphone and meeting audio pickers next to Record are cut short with an ellipsis instead of spilling over the next button. The full name shows on hover.

## 1.4.1

### Added

- While a recording is paused, talking into the mic brings up a reminder that the recording is paused, with a Resume button, in the floating recorder and the meeting list.

### Fixed

- The Claude Desktop connection now works with newer Windows versions of Claude Desktop, which keep their settings in a different folder. Earshot also updates the setting each time it starts while the connection is on, so turning it off and on again isn't needed.

## 1.4.0

### Added

- "Copy to clipboard" under Export transcript copies the meeting's summary and transcript as Markdown, ready to paste into any app.
- "Paste" in a meeting's Summary tab saves the text on the clipboard as its summary, for one written in another app. The summary it replaces can be restored.

### Changed

- The record bar has a microphone picker next to the meeting audio picker, so both can be chosen before recording.

## 1.3.0

### Added

- Claude Desktop connection (Settings → Summary): ask Claude in Claude Desktop to summarize a meeting, and it reads the transcript and saves its summary back into the meeting, marked with the Claude model that wrote it. Only meetings Claude is asked about are sent to Claude.
- The connection is off until turned on, and turning it off removes Earshot from Claude Desktop's settings. It only accepts requests from this computer that carry a random token, can't delete anything, and won't replace a summary edited by hand unless that's confirmed in Claude.
- "Restore previous" in a meeting's Summary tab brings back the summary that Regenerate or Claude replaced, including hand edits.

### Changed

- Markdown and text exports, the JSON export and each meeting's `Transcript.md` name the model that wrote the summary, and note when it was edited by hand.

### Fixed

- A speaker who had any very short turn (under 0.4 s) got no voice, so "Remember this voice" said there wasn't enough clear speech even after long meetings. Running speaker separation again on an affected meeting restores it.

## 1.2.0

### Added

- Each meeting is saved in its own folder: the audio, a `meeting.json` with the title, tags, transcript (with word timings and corrections), speakers and summary, and a readable `Transcript.md`.
- Meetings in a recordings folder shared through cloud storage (Nextcloud, Google Drive, Dropbox, OneDrive, iCloud Drive) appear on every computer that uses it. Edits, new transcripts and summaries, and deletions carry across; when two computers change the same meeting, the later change is kept. Voice profiles stay on each computer and are matched by name.
- New meeting folders are named by date and time with a short unique id, so meetings from different computers never collide.

### Changed

- Existing meetings get a `meeting.json` in their folder on first launch.
- An interrupted recording can only be recovered on the computer that made it; other computers show it as interrupted there.
- The meeting list shows a speaker's voice-profile name when the speaker has no name of their own.

## 1.1.0

### Added

- Switch the microphone or the meeting audio while recording, from the recording card. The track continues in the same file without a break; a device that runs at a different sample rate (such as a Bluetooth headset) is converted to match.
- A warning when the mic or the meeting audio stays silent for 15 seconds after it starts, on the floating recorder (with a Change button that opens the recorder) and on the recording card.
- Audio export options: separate tracks (lossless FLAC, as recorded), a single mixed FLAC, or a single mixed MP3 (smaller, plays anywhere).
- The Earshot logo at the top of the sidebar.

### Fixed

- A microphone opened at a specific sample rate, as when continuing an interrupted recording, could record in an 8-bit format and add faint noise.
- The meeting actions menu no longer wraps its labels onto two lines.

## 1.0.0

First release.
