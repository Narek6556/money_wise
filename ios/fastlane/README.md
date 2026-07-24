# TestFlight setup

CI scaffolding (`.github/workflows/testflight.yml` + this `fastlane/` config) is in place.
It builds `flutter build ipa` and uploads to TestFlight via `upload_to_testflight`, using
`fastlane match` (App Store profile type) for code signing.

It cannot run successfully yet — the steps below are one-time, manual, and require an
active Apple Developer Program membership. Team ID `7795JKVBRG` is already referenced in
the Xcode project and in `Appfile`/`ExportOptions.plist`; confirm it's the team you enroll
under, or update those three places if not.

## One-time manual steps

1. **Enroll in the Apple Developer Program** ($99/yr) if not already active for the team.
2. **Register the bundle ID** `com.moneywise.app` in the Apple Developer portal
   (Certificates, IDs & Profiles → Identifiers).
3. **Create the app record** in App Store Connect using that bundle ID (App name, primary
   language, SKU). This is required before `upload_to_testflight` will succeed.
4. **Create an App Store Connect API key** (Users and Access → Integrations → App Store
   Connect API → Team Keys). Download the `.p8` once — it can't be re-downloaded. Note the
   Key ID and Issuer ID.
5. **Create a private git repo** for `fastlane match` (e.g. `moneywise-certs`), empty is
   fine. This stores encrypted certificates/profiles, not code.
6. **Seed match locally** (needs a Mac with Xcode, run once from `ios/`):
   ```bash
   export MATCH_GIT_URL=https://github.com/<you>/moneywise-certs
   export APP_IDENTIFIER=com.moneywise.app
   bundle exec fastlane match appstore
   ```
   This creates the distribution certificate + App Store provisioning profile and pushes
   them (encrypted with `MATCH_PASSWORD`, which you choose) to the certs repo.

## GitHub secrets to add (Settings → Secrets and variables → Actions)

| Secret | Where it comes from |
|---|---|
| `MATCH_GIT_URL` | The certs repo URL from step 5 |
| `MATCH_PASSWORD` | The passphrase you chose in step 6 |
| `MATCH_GIT_BASIC_AUTHORIZATION` | `base64("<github-username>:<personal-access-token>")` with repo read access to the certs repo |
| `APP_STORE_CONNECT_KEY_ID` | Key ID from step 4 |
| `APP_STORE_CONNECT_ISSUER_ID` | Issuer ID from step 4 |
| `APP_STORE_CONNECT_KEY_CONTENT` | Base64 of the downloaded `.p8` file: `base64 -i AuthKey_XXXX.p8 \| pbcopy` |
| `FASTLANE_APPLE_ID` | Your Apple ID email (used for `itc_team_id` lookup) |

## Running it

- Push a tag matching `v*` (e.g. `git tag v0.1.0 && git push origin v0.1.0`), or
- Trigger manually from the Actions tab (`workflow_dispatch`)

The build number is fetched from the latest TestFlight build automatically
(`latest_testflight_build_number + 1`) — no manual bumping needed. App version
(`CFBundleShortVersionString`) still comes from `pubspec.yaml`'s `version:` field.

## Adding testers

Once a build finishes processing in App Store Connect → TestFlight:
- **Internal testers** (fastest, no review): add up to 100 people already on your App Store
  Connect team, under the app's TestFlight tab → Internal Testing.
- **External testers**: create a group, add testers by email, submit for Beta App Review
  (first build only, usually resolves within a day).
