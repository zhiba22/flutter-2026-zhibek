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


## Level 4: countdown observations
Without _sub.cancel() (version B): after Back at 7, one second later the console
shows "setState() called after dispose()" and keeps printing tick 6, tick 5 ...
down to 0 with nobody on screen. That is the leak.
Version A (StreamBuilder): no cancel anywhere in my code, Back at 7 and the
console stops. StreamBuilder cancelled the subscription for me.


## Level 5: errors that do not vanish
The AI version (onPressed: () { _api.save(n); Navigator.pop(context); }):
the second tap pops the screen as if it worked, and the console says
Unhandled Exception: Bad state: server rejected 6. The user saw a success.