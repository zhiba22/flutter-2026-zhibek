# Notes

# Practice 11

## Level 1: what the server really sends

GET /users: status 200, Content-Type: application/json; charset=utf-8,
a JSON list of 10 users.
GET /users/1: status 200, one object (not a list).
GET /users?id=3: status 200, a list with ONE user, not an object.

Top-level keys of a user: id, name, username, email, address, phone, website, company.

Nested objects: address and company. Nested twice: address.geo.

### User
| field    | JSON type | Dart type | nullable? |
|----------|-----------|-----------|-----------|
| id       | number    | int       | no        |
| name     | string    | String    | no        |
| username | string    | String    | no        |
| email    | string    | String    | no        |
| address  | object    | Address   | no        |
| phone    | string    | String    | no        |
| website  | string    | String?   | yes (only field I treat as optional) |
| company  | object    | record ({String name, String catchPhrase}) | no |

### Address
| field   | JSON type | Dart type | nullable? |
|---------|-----------|-----------|-----------|
| street  | string    | String    | no        |
| suite   | string    | String    | no        |
| city    | string    | String    | no        |
| zipcode | string    | String    | no        |
| geo     | object    | Geo       | no        |

### Geo
| field | JSON type | Dart type | nullable? |
|-------|-----------|-----------|-----------|
| lat   | string ("-37.3159") | double (double.parse) | no |
| lng   | string ("81.1496")  | double (double.parse) | no |

### Company
| field       | JSON type | Dart type | nullable? |
|-------------|-----------|-----------|-----------|
| name        | string    | String    | no        |
| catchPhrase | string    | String    | no        |
| bs          | string    | not used in the model | no |

Absent or null: every field is present for all 10 users. I treat only
`website` as optional, because real APIs often leave it out. A missing
`id` or `name` would be a bug in the response.

## Statuses

GET /users/999: status 404 Not Found, body is an empty object `{}`.
POST /users with a JSON body: status 201 Created. The server returns what I
sent plus a new `"id": 11`. It does not really save anything.


## Level 5: two kinds of "no network"
Airplane mode (or Offline in DevTools): the Offline view appeared in about 1 s,
because the OS knows there is no route and SocketException is immediate.
Wi-Fi that leads nowhere (hotspot without internet / unroutable host): the same
Offline view appeared after about 10 s, because packets leave and never return
and only the 10-second timeout stops the wait.

# Practice 12

## Level 1: package verdicts
Order: publisher, last release, platforms, pub points, dependencies, licence.

- shared_preferences: verified publisher flutter.dev, version 2.5.6 released in October 2026,
  all six platforms, 160/160 pub points, a federated plugin that depends on its own
  per-platform packages, BSD-3-Clause.
  Verdict: safe to use, official, fresh and fully scored.
- flutter_secure_storage: verified publisher steenbakker.dev, version 11.2.0 released in
  September 2026, all six platforms, 160/160 pub points, a plugin with per-platform
  implementations, BSD-3-Clause.
  Verdict: safe to use for the token, recent release and a verified publisher, but it is a
  community package, not an official Flutter one.
- path_provider: verified publisher flutter.dev, version 2.1.6 released in June 2026,
  Android, iOS, Linux, macOS and Windows but NOT web, 160/160 pub points, a federated
  plugin, BSD-3-Clause.
  Verdict: safe to use, but the offline file cache works only on mobile and desktop, not in Chrome.
- image_picker: verified publisher flutter.dev, version 1.2.4 released in October 2026,
  all six platforms, 160/160 pub points, a federated plugin, Apache-2.0 and BSD-3-Clause.
  Verdict: safe to use, official and fresh.
- permission_handler: verified publisher baseflow.com, version 13.0.2 released in September
  2026, Android, iOS, web and Windows only (no macOS or Linux), 160/160 pub points, depends
  on its platform interface and per-platform packages, MIT.
  Verdict: safe to use, a well-known community package, and the camera flow is only for mobile anyway.
- url_launcher: verified publisher flutter.dev, version 6.3.3 released in October 2026,
  all six platforms, 160/160 pub points, a federated plugin, BSD-3-Clause.
  Verdict: safe to use, official and fresh.
 
## Level 3: where the token lives
prefs.setString('token', ...) would put the token into a plain, unencrypted file in the
app folder (on Android a shared_prefs XML or a DataStore file, on iOS a plist).
Who can read it: anyone with root or a jailbroken phone, anyone who extracts a backup,
a person with the unlocked phone and a cable, malware with file access. The Keychain (iOS)
and Keystore (Android) keep it encrypted with a key the OS guards.
Two platform surprises: on iOS the Keychain items can survive an app uninstall, so a
reinstalled app may find the old token. On Android the Keystore keys can be wiped when the
screen lock is removed, so the read can fail or return nothing and the app must treat that
as "signed out" (this is why readToken catches PlatformException).

## Level 5: the No and the links
Android: <сколько раз я нажала Don't allow, пока пришло permanentlyDenied; на какой тап
системное окно исчезло, а появился мой диалог>. Open settings landed in the app's permission page.
iOS (by the docs, no iOS device here): the system asks only once, so a single "Don't Allow" already
gives permanentlyDenied and the only way back is the app settings. The fourth Photos state is
`limited` (the user shared only selected photos).
Every device call can end in a No: pickImage returns null on Cancel, launchUrl returns false when
no app can open the link, request() returns one of several statuses. I handle each of them, so
the app keeps working without the photo.
launchUrl(Uri.parse('kbtu.edu.kz')) without a scheme returned false and opened nothing;
with https:// the browser opened.

# Praactice 13

## Level 2: why the model must not say new
In the old design UsersModel built its own repository inside (`final _repo = HttpUserRepository(ApiClient())`).
The first line of the test I cannot write is the arrange step: there is nothing to pass in, so I have no way
to give the model a repository that fails. The model reaches the real network by itself.

## Level 4: why a widget class and not a _buildHeader() method
A widget class can be const (Flutter then skips rebuilding it when its parent rebuilds) and has its own
rebuild scope (its own build and context, so a change rebuilds only it); a method is part of the parent's
build and does neither.
A widget class also shows up by name in DevTools (the widget tree and "Track widget rebuilds") and can be
tested on its own with pumpWidget; a private method can be none of these.

## Level 5: reading the trace
```text
DartError: TypeError: -37.3159: type 'double' is not a subtype of type 'String'
package:users_api11/features/users/user.dart 6:37          fromJson
package:users_api11/features/users/user.dart 32:16         fromJson
package:users_api11/features/users/user.dart 88:24         fromJson
package:users_api11/planted_bug_repo.dart 38:39            <fn>
package:users_api11/planted_bug_repo.dart 37:14            <fn>
package:users_api11/planted_bug_repo.dart 34:23            getAll
package:users_api11/features/users/users_model.dart 22:34  <fn>
```
1. The message: `type 'double' is not a subtype of type 'String'`, the value -37.3159.
2. My first frame: `user.dart 6:37` (Geo.fromJson), line 6, column 37.
3. The path: Geo.fromJson ← Address.fromJson (32:16) ← User.fromJson (88:24) ← the repository getAll ← UsersModel.load (22:34).
The data that went in: the field `address.geo.lat` of user id 1 was the number -37.3159 instead of the string "-37.3159".

Why #0 was the right place to throw and the wrong place to fix: Geo.fromJson is the first line that sees
the bad data, so throwing there tells the truth. Fixing it there (accepting numbers or swallowing the
error) would hide that the server broke its contract. The fix belongs at the boundary, in the repository,
which turns the throw into BadResponseException, so the screen shows a message instead of crashing.


# Practice 14

## Level 1: identity and version
`1.0.1+2` has two halves. `1.0.1` is the versionName: people read it (users, the store page), I change it when
the app changes in a way that matters to them. `+2` is the versionCode / build number: the store reads it and
refuses an upload whose number did not go up, so it changes on EVERY upload.
Both come from pubspec.yaml (flutter.versionName / flutter.versionCode in Gradle), I never type them in the Gradle file.

## Level 2: the key
Where the key lives: C:\Users\zibek\upload-keystore.jks (outside the repository). Backup copy: "D:\upload-keystore.jks".
`keytool -printcert` of my release APK shows: Owner: `V2 Signer: certificate DN: CN=Zhibek Serikzhan, O=Student, C=KZ`.
If I had committed the key and applicationId, a classmate could build an app with my applicationId, sign it with my
key, and Android would accept it as an update of my app, so he could publish a look-alike update in my name.
Play App Signing changes that: Google keeps the real app-signing key and I only hold an UPLOAD key, so a leaked upload key
can be reset through Google and cannot sign what users actually receive.
Two commands that scrub a file from git history (then the key is still burnt, so I would also make a new one):
`git filter-repo --invert-paths --path android/key.properties`
`git push --force --all`

## Level 3: why the developer host cannot be fromEnvironment
String.fromEnvironment is read at COMPILE time: the value is baked into the binary when I run the build, so it cannot
change while the app is running, and a tester cannot pick a host on the phone. That is why the runtime switch lives in
shared_preferences. It must never be visible in a release build: anyone could point the app to their own server and
the app would send the user's token and data to it. It sits behind `if (kDebugMode)`, a compile-time constant, so in a
release build that code is not even compiled in.

## Level 5: sizes and symbols
Release arm64 APK: <MB> MB. Debug APK: <MB> MB (debug carries the debugger and no tree shaking).
A crash log from an obfuscated build, WITHOUT the symbols, has no readable names: frames look like
`#00 abs 000000752c8a4b10 virt 00000000009d0b10 _kDartIsolateSnapshotInstructions+0x...` and class names are scrambled.
With the symbols archived next to the APK I turn it back into names:
`flutter symbolize -i crash.txt -d releases/1.0.1+2/symbols/app.android-arm64.symbols`