# Checkiva Brand Identity Guidelines

## 1. Logo
A geometric monogram uniting a confident **checkmark** with subtle symmetric **Indian lotus petal** curves and a **bindi-inspired precision accent dot** inside a rounded squircle.

- **Master vector (SVG):** `assets/icons/checkiva_logo.svg`
- **App icon (JPG):** `assets/icons/checkiva_logo.jpg` *(generated)*
- **Flutter widget:** `frontend/lib/widgets/checkiva_logo.dart` (`CheckivaLogo` & `CheckivaBrandHeader`)
- **Tagline:** *Verify. Track. Simplify.*

## 2. Indian-Inspired Color Palette
Defined in `frontend/lib/theme/app_colors.dart`:

| Role | Name | Hex |
|---|---|---|
| Primary | **Peacock Teal (Mayur)** | `#0F766E` / `#14B8A6` |
| Secondary | **Saffron Gold (Kesari)** | `#D97706` / `#F59E0B` |
| Brand Deep | **Royal Indigo (Neel)** | `#1E1B4B` |
| Light Background | **Warm Ivory** | `#FFFBF5` |
| Light Surface | **Sandstone** | `#F5EFE6` |
| Dark Background | **Deep Night Indigo** | `#0F111A` |
| Dark Surface | **Midnight Indigo** | `#1A1D2B` |
| Success | **Tulsi Green** | `#15803D` |
| Error | **Kumkum Crimson** | `#B91C1C` |
| Warning | **Haldi Amber** | `#B45309` |
| Info | **Lotus Blue** | `#0369A1` |

## 3. Typography
Defined in `frontend/lib/theme/app_typography.dart`:
- **Display / Headings:** Geometric sans pairing (`Poppins` target, system fallback offline).
- **Body / UI Labels:** Clean legible sans (`Inter` target, system fallback offline).
- Material 3 scale wired into both `AppTheme.lightTheme` and `AppTheme.darkTheme`.

## 4. Usage Rules
- Always keep generous clear space around the squircle logo (at least 15% of its width).
- Use `CheckivaBrandHeader` in top app bars and onboarding headers.
- Do not distort, stretch, or recolor the saffron checkmark away from the official palette.
