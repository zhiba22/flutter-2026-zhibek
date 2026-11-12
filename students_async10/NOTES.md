# Notes

## Level 1: order of events
Predicted: A, C, (first frame), then after 2 seconds B and "6 students".
Actual: A, C, the first frame, and only 2 seconds later B and "6 students".
main() ran to the end, the event loop drew the screen, and the two callbacks
came later as events.

Third call of fetchStudents() in a row:
Unhandled Exception: Instance of 'NoConnectionException'
The app keeps running as if nothing happened.


## Level 2: the guard
Without `if (!mounted) return;` and Back within two seconds, the console shows:
setState() called after dispose(): _StudentsScreenState#df723(lifecycle state: defunct, not mounted)