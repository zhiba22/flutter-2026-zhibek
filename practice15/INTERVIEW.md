# Interview prep

Format of every answer: **definition · where it lives in my code · one level deeper.** Then stop.
⭐ = took longer than 40 s or started with "it depends" → rehearse again tomorrow.
✏️ = wrong or vague when checked against the slides.

> Numbering: align these with the lecture's question bank. Q10 (watch/read/select) and Q14 (JSON int vs double) match the practice text; re-order the rest to match the slides. Every `path` must be checked against the real repo.

---

## Twenty questions

**1. StatelessWidget vs StatefulWidget**
A StatelessWidget is a description of UI built only from its constructor arguments; a StatefulWidget pairs with a State object that lives across rebuilds and can change. In my app the show card (`[path to a stateless widget]`) is stateless, the login or search form (`[path to a stateful widget]`) is stateful because it owns its TextEditingControllers. The widget itself is still immutable and rebuilt cheaply — it is the State that survives, which is why controllers live there and not in the widget.

**2. What does setState do?**
setState marks the State as dirty so Flutter calls build() again on the next frame. I use it only for local UI state, like the show-password toggle in `[path]`. It doesn't rebuild synchronously and doesn't rebuild the whole app — just that element's subtree — and calling it after dispose throws.

**3. State lifecycle: initState, dispose**
initState runs once when the State is inserted into the tree; dispose runs once when it is removed for good. In `[path to the form]` I create controllers in initState and dispose them in dispose. You can't use inherited widgets (like `context.watch`) in initState — that belongs in didChangeDependencies or build.

**4. BuildContext**
BuildContext is the widget's position in the element tree. I use it in every screen for `Navigator.of(context)`, `Theme.of(context)` and `context.read<ShowsNotifier>()`. Lookups walk *up* from that position, so a context above the Provider can't find it — the classic "ProviderNotFound" error.

**5. Keys**
A Key tells Flutter which old element matches which new widget when a list of same-type siblings changes. In my list I use `ValueKey(show.id)` in `[path]`. Without keys, removing the first item makes Flutter reuse states by position, so state (like a checkbox or animation) jumps to the wrong row.

**6. const constructors**
A const widget is created once at compile time and reused, so Flutter can skip rebuilding it. Most padding, SizedBox and Text labels in my screens are const. It only works if every argument is itself a compile-time constant — `flutter analyze` tells you where you missed one.

**7. Constraints go down, sizes go up**
A parent passes constraints to its child, the child picks a size within them, the parent positions it. I hit this with a ListView inside a Column in `[path]` and fixed it with Expanded. Unbounded height (a Column inside a scroll view) is the cause of most "RenderFlex overflowed" and "unbounded height" errors.

**8. Navigation and returning a value**
Navigator is a stack of routes: push adds a screen, pop removes it and can return a value. My [screen] returns [value] with `Navigator.pop(context, value)` and the screen before it awaits the push. Since the await crosses an async gap, I check `context.mounted` before using context afterwards.

**9. Future vs Stream, async/await**
A Future is one value later, a Stream is many values over time. Repository calls like the ones in `features/shows/data/shows_repository.dart` return Futures; [a Stream I used — e.g. connectivity / timer]. `await` doesn't block the thread — Dart is single-threaded with an event loop, so the UI keeps drawing while the request is in flight.

**10. watch / read / select**
`context.watch<T>()` subscribes the widget to rebuild on every notifyListeners; `read` gets the object once without subscribing; `select` subscribes to one derived value only. I watch in build of `[shows screen]`, read in onPressed for the reload/retry, and select for [one derived value, e.g. the number of watched shows]. read inside build is a bug (UI won't update), watch inside a callback throws — the rule is "watch in build, read in callbacks".

**11. ChangeNotifier**
ChangeNotifier is a class that holds state and calls notifyListeners() when it changes. `ShowsNotifier` in `features/shows/state/shows_notifier.dart` (and `WatchlistNotifier` in `features/watchlist/state/`) holds the loading/error/data state. It has no BuildContext and no `mounted`, so I can unit-test it with a fake repository without pumping a single widget.

**12. FutureBuilder — why the future is a field**
FutureBuilder rebuilds as a Future completes, showing loading, error or data. I replaced it with a ChangeNotifier in `ShowsNotifier`. If you create the future inside build, every rebuild fires a new request — so it is created once in initState and stored in a field.

**13. HTTP and error handling**
I call the API with the `http` package through `ApiClient` in `core/api/api_client.dart` and `ApiException` in `core/api/api_exception.dart`. It builds URLs with `Uri.https`, sets a 10-second timeout and maps failures to a sealed `ApiException`. Status codes, SocketException and TimeoutException each become a different subclass, so the UI can `switch` over them exhaustively.

**14. JSON int vs double**
`jsonDecode` gives you `int` for `5` and `double` for `5.0`, and the type is `num` at the JSON level. In `features/shows/models/show_rating.dart` I parse numbers as `(json['average'] as num).toDouble()`. Casting directly `as double` crashes when the server sends `5` — it works in tests with `5.0` and breaks on real data.

**15. Null safety**
Types are non-nullable by default; `String?` must be checked before use. My models mark optional API fields nullable in `features/shows/models/show.dart` (TVMaze often sends null for image, rating, network). `!` is a promise to the compiler that crashes at runtime if wrong, so I prefer `??` defaults or an explicit check.

**16. sealed classes and patterns**
A sealed class has a fixed set of subclasses known to the compiler, so `switch` over it is checked for exhaustiveness. `ApiException` (`core/api/api_exception.dart`) and the load state (`core/state/load_status.dart`) are sealed — [verify in the files]. If I add a new subclass, every switch that forgot it stops compiling — the compiler finds the missing UI branch for me.

**17. shared_preferences vs secure storage**
shared_preferences stores small plain key-value settings; flutter_secure_storage encrypts values using Keystore/Keychain. In WatchLog the token lives in secure storage behind the `SecureStore` interface (`core/storage/secure_store.dart`, `flutter_secure_store.dart`, with `memory_secure_store.dart` for tests); I have no settings in prefs yet. Prefs is a plain XML file on Android — anyone with a rooted phone or a backup can read it, so never a token there.

**18. setState after dispose / mounted**
The error happens when an async callback finishes after the widget is gone and calls setState. I hit it with a [stream/timer/request] in `[path]` and fixed it by cancelling the subscription in dispose. Checking `mounted` hides the symptom; cancelling the source (or moving the state into a ChangeNotifier) fixes the cause.

**19. Unit vs widget tests, fakes**
A unit test checks plain Dart (a model, a parser); a widget test pumps a widget and checks what is on screen. I have 109 tests in `test/` — [models, error mapping, notifiers, widget tests: check the split]. They use fakes passed through the constructor (`fake_shows_repository.dart`, `memory_shows_cache.dart`, `memory_secure_store.dart`), which is why every repository, cache and store is an interface.

**20. Debug vs release, signing**
Debug uses JIT and hot reload; release is AOT-compiled, smaller and faster, with asserts off. My v1.0.1 APK is built with `flutter build apk --release --split-per-abi` and signed with an upload key. The keystore and `key.properties` are in `.gitignore` and never in history — a leaked key means anyone can ship an update under your name.

---

## Recording notes (5 answers on the phone)

- Answered: Q__, Q__, Q__, Q__, Q__
- Change 1: [e.g. said "ну / типа" between sentences]
- Change 2: [e.g. Q13 definition turned into a paragraph]

---

## Three stories (≈1 minute each)

### Bug story — five beats
> ⚠️ Must be a real bug. Swap in your own if this one is not yours.

- **Symptom:** On my real phone the shows list was empty, but on the emulator it worked.
- **Wrong first guess:** I thought the API was down and spent time checking it in the browser — it returned data fine.
- **What found it:** I wrapped the parsing in a try/catch and printed the error: `type 'int' is not a subtype of type 'double'`. The real API sent `5`, my fake data had `5.0`.
- **Fix:** Parse numbers as `num` and call `.toDouble()` in `show_rating.dart`, and add a unit test with an integer value.
- **Habit:** I never swallow exceptions silently anymore — every catch either shows the error state or logs it, and test data includes the ugly cases.

### Design decision
I put the shows and watchlist state into `ChangeNotifier`s with provider instead of `setState` in the screen. The alternative was setState plus passing the list through constructors — simpler for one screen, but the catalogue, the watchlist and the account are needed on several screens, and I couldn't test the loading/error logic without pumping widgets. The cost of provider was one more package and learning watch vs read; the gain was a model I test with a fake repository in milliseconds.

### What I'd do differently in Lab 2
I'd write the fake repository first and build every screen against it. The real API came late, so the screens were shaped around its quirks, and the empty and error states were added at the end and are the least tested part. Next project: interface + fake on day one, real implementation last.
