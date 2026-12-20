# Vibe Coding Notes — Job Application Tracker

How to extend this project screen by screen with an AI coding assistant,
while keeping full manual control of quality.

## Workflow

1. Write the feature list first, in plain words, before asking for code.
2. Generate **one screen or one feature at a time** — never the whole app again.
3. Run the app after every change (`flutter run`) and test the flow yourself.
4. If an error appears, paste the exact error message back and ask for a fix.
5. Commit small, working steps to Git with a clear message.
6. Update the README and add screenshots whenever a feature is finished.

## Extension Prompts (copy, adapt, one at a time)

1. Add a calendar view of deadlines and interviews
2. Add a follow-up reminder date per application
3. Add salary comparison between offers
4. Add a documents checklist per application

Example prompt shape:

> In this Flutter app, add [one feature]. Keep Material 3, keep the existing
> sample data and state approach, use no new packages unless I approve them,
> and show me only the changed code with a short explanation.

## Manual Test Checklist

- [ ] Filter Interview and confirm only interview-stage applications show
- [ ] Add an application with an empty company and confirm validation blocks saving
- [ ] Move an application from Applied to Shortlisted and check stats
- [ ] Check an application with a near deadline appears in upcoming count
- [ ] Delete an application and confirm the confirmation dialog appears
- [ ] Toggle dark mode and check text remains readable
- [ ] Rotate / resize the window and confirm nothing overflows
- [ ] Restart the app and confirm sample data reloads (in-memory state)

## Rules I Follow

- No feature is "done" until I have tapped through it myself.
- No backend, database or login is claimed until it really exists.
- Sample data stays clearly labelled as sample data.
