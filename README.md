# PropEdge Glassmorphic UI (Flutter)

High-fidelity Flutter port of the **PropEdge Glassmorphic UI Redesign** Stitch project, using the Luminous Ether design system (Manrope + JetBrains Mono, glassmorphism, spring-scale interactions).

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.x+
- Optional: Google Stitch API access for re-downloading screen PNGs/HTML

## Screen flow (Stitch order)

1. **Sign In Hero** → `/sign-in`
2. **Home Dashboard** → Tab Home
3. **Analytics (Insights)** → Tab Analytics
4. **Trade Journal** → Tab Journal
5. **Entry Detail** → Tap session card in Journal
6. **Settings** → Home app bar or `/settings`
7. **Risk Guardian Setup** → Tab Security
8. **Risk Guardian Results** → `/risk-results` (from Run Analysis)
9. **Connect MT5** → Center FAB or `/connect-mt5`
10. **Daily Drawdown** → `/drawdown` (Risk Check pill on Home)
11. **Weekly Performance** → `/weekly` (link in Settings)

## Quick start

From this folder:

```powershell
flutter create . --project-name propedge_glassmorphic_ui
flutter pub get
flutter run
```

> If `flutter create` warns about existing files, confirm overwrite only for platform folders (`android/`, `ios/`, `web/`) — keep `lib/` as-is.

## App structure

| Stitch screen | Flutter route / tab |
|---|---|
| Updated Sign In Hero | `/sign-in` (initial) |
| Polished Home Dashboard | Tab: Home |
| Seamless Analytics | Tab: Analytics |
| Seamless Trade Journal | Tab: Journal |
| Risk Guardian Setup | Tab: Security |
| Connect MT5 Account | Center FAB (modal) |
| Seamless Settings | `/settings` |
| Daily Drawdown Analysis | `/drawdown` |
| Weekly Performance | `/weekly` |
| Risk Guardian Results | `/risk-results` |

## Design tokens

- Light theme: `lib/theme/colors.dart`, `luminous_ether/DESIGN.md`
- Risk Guardian dark glass: `lib/theme/risk_guardian_colors.dart`, `firm_guardian_ui_spec.json`

## Re-download Stitch assets

HTML exports are already in this repo. To fetch hosted PNG screenshots via the Stitch API:

```powershell
$env:STITCH_API_KEY = "your-key"
.\scripts\download_stitch_assets.ps1
```

Or use `curl -L` once you have a signed download URL from `screen.getImage()` (Stitch SDK / MCP).

## Incremental UI workflow

Build one view layer at a time in Cursor — e.g. only `HomeDashboardScreen`, then `AnalyticsScreen` — to avoid cross-screen regressions. Reference the matching `*/code.html` Stitch export when refining a single screen.
