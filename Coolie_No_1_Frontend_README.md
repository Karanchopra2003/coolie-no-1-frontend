# Coolie No. 1 --- Frontend

> **Product tagline:** Your luggage. Our responsibility.

This repository contains the Flutter frontend for **Coolie No. 1**, a
railway porter-booking platform that connects passengers with verified
and authorized porters at railway stations.

This README is the frontend's source of truth for its purpose,
architecture, technology choices, design direction, development
workflow, and current setup. Update it whenever an important frontend
decision changes.

------------------------------------------------------------------------

## 1. Product overview

Coolie No. 1 helps a passenger arrange luggage-carrying assistance at a
railway station.

The platform has three user experiences:

1.  **Passenger mobile app** --- passengers discover porters and
    make/manage bookings.
2.  **Porter mobile app** --- porters manage their profile,
    availability, and booking requests.
3.  **Admin web dashboard** --- authorized administrators manage
    platform operations and verification.

### Current frontend product decision

The planned release is **two mobile applications and one web
application**:

  Application   Platform          Main users
  ------------- ----------------- -------------------------
  Passenger     Android and iOS   Passengers
  Porter        Android and iOS   Porters
  Admin         Web browser       Platform administrators

The apps will have separate role-specific experiences. They will
communicate with the same backend platform; they are not three
independent backend systems.

**Architecture note:** A single role-based mobile app could technically
support Passenger, Porter, and Admin roles. The current product
direction is to keep Passenger and Porter as separate mobile apps and
Admin as a web dashboard, because their workflows are substantially
different. Revisit this only if the product decision changes.

------------------------------------------------------------------------

## 2. Repository responsibility

This repository is for **frontend code only**.

It owns: - Flutter applications and shared Flutter packages. - Screens,
navigation, widgets, themes, and client-side state. - API client code
and frontend models. - Form validation and user-facing
error/loading/empty states. - Platform-specific configuration for
Android, iOS, and Web. - Frontend tests and build configuration.

It does **not** own: - Business rules that must be enforced securely by
the server. - Authentication authority, role authorization, booking
validation, or payment processing. - Database schemas or database
access. - Kafka topics, event consumers, or microservice
implementation. - Backend secrets, signing keys, or production
credentials.

The backend is maintained in a separate repository:
`coolie-no-1-backend`.

------------------------------------------------------------------------

## 3. Technology choices

  -----------------------------------------------------------------------
  Area                                Planned technology
  ----------------------------------- -----------------------------------
  UI framework                        Flutter

  Language                            Dart

  Flutter channel                     Stable

  Current installed Flutter           3.50.3

  Current installed Dart              3.14.3

  IDE for Flutter                     Android Studio

  Mobile targets                      Android and iOS

  Web target                          Chrome during development;
                                      production browser deployment later

  API communication                   REST over HTTPS

  API client                          To be selected/standardized before
                                      implementation

  State management                    To be selected before feature
                                      implementation

  Navigation                          To be selected before feature
                                      implementation

  Backend                             Java 21 + Spring Boot microservices
                                      (separate repository)

  Database                            MongoDB (backend responsibility)

  Messaging                           Apache Kafka (backend
                                      responsibility)
  -----------------------------------------------------------------------

Do not add packages or architecture layers just because they are
popular. Choose them when a feature needs them, record the decision, and
keep versions compatible with the installed stable Flutter SDK.

### Current SDK verification

At the time this README was created: - `flutter --version` reported
Flutter 3.50.3 stable and Dart 3.14.3. - Android SDK 36.1.0 was
detected. - Android licenses were accepted. - Chrome web development was
detected. - `flutter pub get` completed successfully. -
`flutter analyze` reported **No issues found** after applying the
Flutter Material UI migration.

The Visual Studio warning from `flutter doctor` is not a blocker: Visual
Studio is needed for Windows desktop builds, which are not part of the
current target platforms.

Recheck the installed SDK with:

``` powershell
flutter --version
flutter doctor
```

------------------------------------------------------------------------

## 4. Planned repository architecture

The intended frontend repository organization is:

``` text
coolie-no-1-frontend/
│
├── apps/
│   ├── passenger_app/       # Passenger Android/iOS application
│   ├── porter_app/          # Porter Android/iOS application
│   └── admin_app/           # Admin web application
│
├── packages/
│   ├── core/                # Shared utilities and common foundations
│   ├── design_system/       # Colors, typography, themes, reusable UI
│   └── networking/          # Shared API client and networking utilities
│
├── docs/                    # Frontend architecture and API notes
├── README.md
└── .gitignore
```

This is the **target organization**, not a claim that every folder
already exists. The current Flutter bootstrap has been run from the
`frontend` repository root. Before moving or restructuring it, inspect
the actual repository and preserve the working project.

### Shared code

Where practical, common code should live in shared packages: - Design
tokens, colors, typography, and common components. - API client
configuration and shared networking behavior. - Common models only where
the data contract is genuinely shared. - Reusable utilities and
error-handling helpers.

Keep role-specific screens, navigation, and workflows inside their
respective applications. Do not force unrelated user experiences into
one generic screen system.

------------------------------------------------------------------------

## 5. Application responsibilities

### 5.1 Passenger app

Primary purpose: help a passenger find and book an authorized porter.

Planned feature areas (the detailed requirements and API contracts must
be agreed before implementation):

-   Registration, login, logout, and account management.
-   Passenger profile.
-   Station selection and relevant station information.
-   Porter discovery/search and porter details.
-   Availability and service information.
-   Booking creation and booking status.
-   Booking history and booking details.
-   Notifications and support/help.
-   Payment and refund screens when the backend/payment design is ready.

### 5.2 Porter app

Primary purpose: help an enrolled porter manage their work.

Planned feature areas:

-   Porter registration/enrollment and profile.
-   Verification/application status.
-   Availability controls.
-   Incoming booking requests.
-   Accept/reject booking actions, subject to backend rules.
-   Active and past bookings.
-   Earnings/settlement information when supported by the backend.
-   Notifications and support/help.

Only porters who have passed the required verification and
railway/operator authorization process should become bookable. The
frontend must display server-provided verification status; it must not
decide authorization by itself.

### 5.3 Admin web dashboard

Primary purpose: give authorized administrators tools to operate the
platform.

Planned feature areas:

-   Secure admin login and role-based access.
-   Dashboard and operational overview.
-   Porter enrollment and verification review.
-   Passenger and porter management.
-   Station and service-area management.
-   Booking monitoring and issue handling.
-   Reports and audit-related views as supported by backend services.

The admin UI is desktop-first and responsive. Do not simply stretch a
mobile screen to fill a desktop browser.

------------------------------------------------------------------------

## 6. Brand and UI design direction

The design should feel **premium, modern, clean, trustworthy, and easy
to use**. Avoid clutter and unnecessary decoration.

### Initial brand palette

  Purpose            Color
  ------------------ -----------
  Primary red        `#C62828`
  Secondary red      `#E53935`
  White              `#FFFFFF`
  App background     `#F8F9FB`
  Main text          `#242424`
  Secondary text     `#747474`
  Borders/dividers   `#E8E8E8`

Use semantic colors for success, warning, and error states. Keep
contrast and accessibility in mind.

### Typography and components

-   Inter or a similar clean sans-serif font is the initial direction.
-   Use consistent spacing, readable hierarchy, and clear labels.
-   Use rounded cards and controls thoughtfully.
-   Prefer subtle borders and restrained shadows.
-   Use clear, recognizable icons.
-   Design loading, error, empty, disabled, and success states---not
    only the happy path.
-   Keep mobile layouts mobile-first and the admin dashboard
    desktop-first.

### Design references

UI mockups were previously created for: 1. Passenger experience. 2.
Porter experience. 3. Admin dashboard. 4. Combined product overview.

These are visual references, not working code or final specifications.
Before implementing a screen, refer to the latest approved mockup if it
is available and confirm any unclear behavior.

------------------------------------------------------------------------

## 7. Frontend/backend integration principles

The frontend and backend are separate repositories but must be developed
against agreed API contracts.

For every feature:

1.  Agree on the user flow and expected behavior.
2.  Agree on the API contract: method, path, authentication, request
    body, response body, status codes, and error format.
3.  Build the Flutter UI and Spring Boot API in parallel.
4.  Connect the UI to the real API.
5.  Test the complete flow, including failure and edge cases.
6.  Commit the working feature.

Example sequence:

  -----------------------------------------------------------------------
  Feature                 Frontend work           Backend work
  ----------------------- ----------------------- -----------------------
  Authentication          Login/register screens  Auth endpoints, token
                          and validation          handling, user identity

  Passenger home          Home screen and station Station/service data
                          selection UI            endpoints

  Porter discovery        Search, list, and       Porter search and
                          details screens         availability endpoints

  Booking                 Booking flow and status Booking validation and
                          screens                 lifecycle

  Notifications           Notification list and   Notification delivery
                          details                 and event handling
  -----------------------------------------------------------------------

### API rules

-   Do not invent endpoint paths or response fields. Agree on the
    contract first.
-   Do not hardcode production URLs in widgets.
-   Keep API configuration environment-aware (local development,
    staging, production).
-   Keep secrets and private keys out of the Flutter repository.
-   Treat the backend as the authority for authentication,
    authorization, pricing, availability, booking state, and
    verification.
-   Handle expired sessions and unauthorized responses consistently.
-   Provide useful loading, retry, empty, and error states.
-   Avoid logging passwords, tokens, personal documents, or sensitive
    user data.

------------------------------------------------------------------------

## 8. Security and privacy expectations

-   Store authentication tokens using an appropriate secure platform
    mechanism once the authentication design is finalized.
-   Never store passwords in the app.
-   Do not rely on hiding a button or screen as the only authorization
    check. The backend must enforce permissions.
-   Show only the personal information required for the current task.
-   Request device permissions only when needed and explain their
    purpose.
-   Do not commit API secrets, signing credentials, private
    certificates, or real user data.
-   Use HTTPS for non-local environments.
-   Treat uploaded identity documents and porter verification
    information as sensitive data.

------------------------------------------------------------------------

## 9. Development workflow

### Tools

-   Android Studio: Flutter UI development.
-   Physical Android phone: mobile testing.
-   Chrome: Flutter web development and admin UI testing.
-   Git/GitHub: version control.
-   Postman or an equivalent API client: backend API testing.

An Android emulator is **not required** for this project. The intended
mobile test device is a physical Android phone. Connect it and enable
USB debugging when mobile-device testing begins.

### Run the Flutter app in Chrome

Run commands from the directory containing the relevant Flutter app's
`pubspec.yaml`:

``` powershell
flutter pub get
flutter analyze
flutter run -d chrome
```

Stop the running app with `q` in the terminal.

### Run on a physical Android phone

After connecting the phone and enabling USB debugging:

``` powershell
flutter devices
```

Find the phone's device ID, then run:

``` powershell
flutter run -d <DEVICE_ID>
```

Replace `<DEVICE_ID>` with the actual ID shown by Flutter.

### Before committing

Run:

``` powershell
flutter pub get
flutter analyze
flutter test
```

Run the relevant app and manually test the changed flow. Do not commit
generated build output or local secrets.

------------------------------------------------------------------------

## 10. Feature implementation approach

Work incrementally. Do not build every screen or every service at once.

For each feature, keep the following record:

-   Feature name and user role.
-   User story and expected behavior.
-   Screens involved.
-   API contract and backend dependency.
-   Validation and error cases.
-   Permissions/security considerations.
-   Test cases.
-   Completion status.

A feature is not complete just because its screen looks correct. It
should be connected to the API (when applicable), handle failures, and
pass the relevant tests.

------------------------------------------------------------------------

## 11. Testing expectations

### Automated checks

-   Dart/Flutter static analysis.
-   Unit tests for business-independent frontend logic and state
    behavior.
-   Widget tests for important UI behavior.
-   Integration tests for critical end-to-end flows where practical.

### Manual checks

-   Test on a physical Android phone.
-   Test the web app in Chrome.
-   Check different screen sizes.
-   Check loading, empty, offline, timeout, and server-error states.
-   Check invalid input and session expiry.
-   Confirm role-specific screens are not exposed to unauthorized users;
    backend authorization must also be tested.

------------------------------------------------------------------------

## 12. Git and account configuration

The frontend repository is hosted under the user's **personal GitHub
account**:

-   Repository:
    `https://github.com/Karanchopra2003/coolie-no-1-frontend`
-   Local Git author name: `Karan Chopra`
-   Local Git author email: `karanchopra0203@gmail.com`

Git identity is configured locally in this repository. Do not change the
global Git identity or remove the user's office GitHub
account/credentials. Office Git configuration must remain available for
office work.

Useful checks:

``` powershell
git remote -v
git config user.name
git config user.email
git status
```

------------------------------------------------------------------------

## 13. Current setup status

Status recorded on **14 December 2026**:

-   [x] Frontend GitHub repository created and cloned.
-   [x] Personal Git identity configured locally for this repository.
-   [x] Flutter stable channel selected.
-   [x] Flutter upgraded to 3.50.3 stable.
-   [x] Dart 3.14.3 available.
-   [x] Android SDK detected.
-   [x] Android licenses accepted.
-   [x] Chrome web development detected.
-   [x] `flutter pub get` completed successfully.
-   [x] Flutter Material UI migration applied.
-   [x] `flutter analyze` completed with no issues.
-   [x] Flutter app launched successfully in Chrome.
-   [ ] Physical Android phone connected and tested.
-   [ ] Final multi-app folder structure implemented.
-   [ ] State management, navigation, and API-client choices documented.
-   [ ] Approved screen-by-screen requirements documented.
-   [ ] Backend API contracts agreed.
-   [ ] Passenger, Porter, and Admin experiences implemented.

This checklist must be updated as work progresses. A checked item means
it was actually completed and verified, not merely planned.

------------------------------------------------------------------------

## 14. Immediate next steps

1.  Inspect the current frontend repository and confirm where the
    existing Flutter project lives.
2.  Decide and implement the final multi-app folder organization without
    losing the working Flutter bootstrap.
3.  Record the state-management, navigation, and networking decisions.
4.  Finalize the Passenger app's first feature and its API contract.
5.  Build the first Passenger UI and corresponding backend API in
    parallel.
6.  Connect, test, and commit the completed feature before moving to the
    next one.

------------------------------------------------------------------------

## 15. Project decision log

  Topic                  Current decision
  ---------------------- ------------------------------------------------
  Product                Coolie No. 1 railway porter-booking platform
  Frontend repository    Separate from backend repository
  Passenger experience   Separate Flutter mobile app
  Porter experience      Separate Flutter mobile app
  Admin experience       Flutter web dashboard
  Mobile testing         Physical Android phone; no emulator planned
  Web testing            Chrome
  Flutter SDK at setup   3.50.3 stable
  Dart SDK at setup      3.14.3
  Backend integration    REST APIs, contracts agreed feature by feature
  Backend technology     Java 21 + Spring Boot
  Backend architecture   Microservices
  Database               MongoDB
  Event messaging        Apache Kafka

If any decision changes, update this table and the relevant section of
this README. Do not treat an old plan as final when a newer explicit
project decision has been made.

------------------------------------------------------------------------

## 16. How to use this README in future ChatGPT sessions

When continuing this project in a new conversation, share this README
and say:

> This is the current Coolie No. 1 frontend project README. Read it
> first and use it as the source of truth. Continue from the current
> setup and checklist. Do not assume planned items are already
> implemented. Ask me for the current code or terminal output when you
> need to inspect the actual implementation.

For backend work, use the separate backend README as the source of truth
for backend architecture, services, database, Kafka, APIs, and backend
setup. Keep shared API contracts consistent between both READMEs.
