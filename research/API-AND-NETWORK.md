# API and network analysis

## Hangly

The official [`PRIVACY.md`](https://github.com/SharanCreatedThis/Hangly-Windows/blob/main/PRIVACY.md) describes an installation registry in Firebase, Google Analytics Measurement Protocol events, crash reports, GitHub release/update checks, and announcement checks. It says the installation record is sent at most daily/on change; events use a random installation ID; crash content is sent on the following launch after redaction. It also says imported images are stored locally and are not sent.

Static strings in the extracted app assembly include a registry URL under `asia-south1-hangly-sm.cloudfunctions.net/registry`, identifiers for the Google Analytics endpoint/measurement configuration and a GitHub update feed. The measurement secret value is intentionally not copied into this report. These are binary strings/config identifiers, not observed connections. The set and purpose of all destinations are **partly verified from project documentation** and not runtime-confirmed.

The embedded 2.3.2 release notes state a clock-skew issue had caused repeated daily check-ins and says a fix was included. This is corroborating package text, not packet-capture evidence.

## Driftloom

No telemetry, updater, analytics, crash reporting, network fetch, remote image, or account feature is implemented. The WebKit view loads local files. Image import reads a user-selected local file and stores its data URL in the local browser profile. Flatpak manifest requests no network share and no broad filesystem access. Runtime packet capture was not performed; source review finds no application network client.
