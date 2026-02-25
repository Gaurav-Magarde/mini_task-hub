# Mini TaskHub

Hi! This is my submission for the Flutter Internship assignment.
It's a simple, responsive to-do app to track personal tasks. 
I used Riverpod for state management and Supabase to handle the backend
and database.

## App Demo Video
You can watch the working demo of the app here: https://drive.google.com/file/d/1ROnBCEP59viuC5fDmUpKstS1s_8bbJTu/view?usp=drivesdk

## Tech Stack Used
* Flutter & Dart
* Supabase (Auth & PostgreSQL)
* Riverpod (State Management)

## Features Working in this Build
* Email/Password Sign up and Login.
* Adding new tasks.
* Marking tasks as complete (UI updates with a strikethrough).
* Deleting tasks from the database.
* Real-time sync (changes update instantly without refreshing).

---

## Theoretical Question

### Q: What is the difference between Hot Reload and Hot Restart in Flutter?

**Hot Reload:**
When we use Hot Reload, Flutter basically injects the updated code directly
into the running app without losing the current state. 
For example, if I'm typing something in a text field and I
change the button color in my code, Hot Reload will update the color
but my typed text will still be there. It's extremely fast and I use it
mostly for making quick UI tweaks.

**Hot Restart:**
Hot Restart completely destroys the current app state and compiles the
code from scratch, starting again from the `main()` function. It takes a
little longer than Hot Reload. I usually use this when I add new packages,
change global variables, or make major logic changes where a simple UI refresh isn't enough.