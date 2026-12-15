# Notice 101

A one-screen notice board for students, in Bangla and English.

Built with Flutter 3.50.3 (stable), Dart 3.14.3.

## How to run

```bash
flutter pub get
dart run build_runner build
flutter run
```

## Testing the states

The debug items in the menu appear only in debug builds.

| State | How |
|---|---|
| Loading | Open the app (5-second skeleton) |
| Empty | Menu > Empty next load, then pull to refresh |
| Error | Turn on airplane mode and open the app, or Menu > Fail next load and pull to refresh |
| Rollback | Menu > Fail next save, then open an unread notice |
| Caught up | Mark all read, then select Unread |

## Key decisions

- Feature folders with data, domain and presentation. Screens use the repository interface only; `main.dart` provides the implementation.
- The mock API is a Dio adapter. Loading waits 5 seconds (the brief also says 0.5 seconds; I followed the Must have section). Saving waits 0.5 seconds.
- The mock works without internet, so the adapter checks connectivity to produce offline errors.
- Read flags are kept in the mock API and saved with `shared_preferences`.
- Marking as read is optimistic. A failed save rolls back only the affected notices and offers Retry.
- Riverpod automatic retry is turned off so the error state is predictable.
- Unread notices use bold text, a dot and a "New" label, not colour alone.
- An open notice stays in the Unread filter until it is closed.
- The starter data had 5 notices with time-only values. I wrote 7 more, used full dates and added a few fictional links.

## What I cut

- Swipe to mark read or unread with undo. It needs a "mark unread" call that the brief does not list.
- Opening attachment links. The chip only shows that a notice has one.

## With more time

- Unit and widget tests, especially for rollback and double taps.
- Swipe with undo.
- Bangla digits in times and counts.
- Opening attachments.

## AI usage

I used an AI assistant (Claude) for planning, much of the code and fixing setup errors. My prompts are listed in [PROMPTS.md](PROMPTS.md).

## Recording and ScreenShots
https://drive.google.com/drive/folders/12wt_P3MdnXML_4HK0qV4EXSbG6_Lao9d?usp=sharing
