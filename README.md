# Fiesta Dark — JetBrains IDE Theme

A dark, minimalistic theme inspired by the **San Antonio Spurs Fiesta** tricolor identity
(1989–2002, revived 2020–21 and 2025–26 City Edition).

**Design principle:** The IDE chrome stays neutral grayscale. The Fiesta tricolor lives
exclusively in the code — pink keywords, turquoise functions/types, orange numbers/constants.
The only Fiesta touch in the UI is the pink underline on the active tab.

Based on the structural approach of **One Dark Native** (pure JetBrains theme JSON + XML, no
Material Theme dependency). No islands variant included.

---

## 9 variations of the Fiesta palette

Every variant is a remix of the same three Fiesta colors — pink, turquoise, and orange — and
their close cousins (coral, peach, gold, mint, rose). What changes between variants is which
color leads, how saturated everything is, and the background depth. Every variant meets
**WCAG AA**.

| Variant | Vibe | Primary | Secondary | Accent |
|---------|------|---------|-----------|--------|
| **Fiesta Dark** | Classic balanced tricolor | `#F9386A` | `#00B3B8` | `#F99F1C` |
| **Pink** | Pink leads — keywords AND functions both pink | `#F9386A` | `#FF8FA8` | `#F99F1C` |
| **Turquoise** | Turquoise leads — keywords AND functions both teal/mint | `#00B3B8` | `#5EEAD4` | `#F99F1C` |
| **Sunset** | Orange leads, pink functions, gold numbers | `#FB923C` | `#F9386A` | `#FCD34D` |
| **Inverted** | Classic with pink ↔ turquoise role-swap | `#00B3B8` | `#F9386A` | `#F99F1C` |
| **Vivid** | Boosted saturation of the classic tricolor | `#FF5C8A` | `#00E5EA` | `#FFB840` |
| **Coral** | Warm pink-orange — coral, peach, gold | `#FF6F8F` | `#FFB347` | `#FCD34D` |
| **High Contrast** | Pure-black BG, white FG, boosted accents (AAA) | `#FF5C8A` | `#00E5EA` | `#FFB840` |
| **AMOLED** | Pure-black BG, classic Fiesta tricolor | `#F9386A` | `#00B3B8` | `#F99F1C` |

---

## Syntax mapping (shared across all variants)

| Token | Color slot |
|-------|------------|
| Keywords, control flow, storage, `self`/`this`/`super` | **primary** |
| Functions, methods, class/type names, HTML attributes | **secondary** |
| Numbers, booleans, constants, decorators, annotations, lifetimes | **accent** |
| String literals | **string green / pale variant** |
| Function parameters | **parameter** (italic) |
| Line/block comments, line numbers | muted gray |
| Doc comments (JavaDoc, rustdoc, pydoc) | doc-comment green (italic) |
| Operators, punctuation, brackets | subtle gray |

---

## WCAG contrast — all variants

| Variant | Primary | Secondary | Accent | String | Default FG | Comments |
|---------|---------|-----------|--------|--------|------------|----------|
| Fiesta Dark | 4.8 | 6.8 | 8.3 | 12.7 | 11.7 | 4.7 |
| Pink | 4.8 | 8.1 | 8.3 | 12.7 | 11.7 | 4.7 |
| Turquoise | 6.8 | 11.8 | 8.3 | 12.7 | 11.7 | 4.7 |
| Sunset | 7.7 | 4.8 | 12.1 | 12.9 | 11.7 | 4.7 |
| Inverted | 6.8 | 4.8 | 8.3 | 12.7 | 11.7 | 4.7 |
| Vivid | 5.9 | 11.1 | 10.1 | 14.1 | 11.7 | 4.7 |
| Coral | 6.6 | 9.8 | 12.1 | 12.9 | 11.7 | 4.7 |
| **High Contrast** | 7.2 | 13.4 | 12.2 | 17.0 | 21.0 | 8.0 |
| **AMOLED** | 5.8 | 8.1 | 10.0 | 15.3 | 14.2 | 5.7 |

Diagnostic colors (error/warning/info/success) stay conventional red/yellow/blue/green,
preserving meaning for color-blind users.

---

## Language Coverage

Full JetBrains color scheme attribute coverage for:

Java · Kotlin · Python · JavaScript · TypeScript · Go · Rust ·
HTML · XML · CSS · SCSS · Markdown · JSON · YAML · Shell/Bash · SQL · TOML

---

## Install

### From ZIP (local build)

```powershell
cd intellij-fiesta-dark
.\package.ps1                                                # builds build/distributions/*.zip
```
Then in any JetBrains IDE: **Settings → Plugins → gear icon → Install Plugin from Disk…** and
select the ZIP.

### From JetBrains Marketplace

Search **"Fiesta Dark"** in the Plugins Marketplace. See [PUBLISHING.md](../PUBLISHING.md) for
how the plugin gets onto the Marketplace.

### Switch between variants

After install:
- **UI theme** (sidebar, tabs, status bar): Settings → Appearance & Behavior → Appearance → Theme
- **Editor color scheme** (syntax): Settings → Editor → Color Scheme

The theme and color scheme have matching names (e.g. "Fiesta Dark — Vivid" pairs with the
"Fiesta Dark — Vivid" color scheme).

---

## Building

### Prerequisites

- JDK 17+
- Gradle wrapper (`gradle wrapper --gradle-version 8.10` if `gradle-wrapper.jar` is missing)

### Commands

```powershell
.\package.ps1            # builds plugin ZIP
.\package.ps1 -Verify    # also runs JetBrains plugin verifier
```

---

## Credits

- **Fiesta palette** — San Antonio Spurs Fiesta City Edition identity (1989–2002, 2020–21, 2025–26).
- **Structural reference** — One Dark Native (plugin 12131 on JetBrains Marketplace).
- **Author** — Jose (aneudy2000@gmail.com)
- **License** — MIT

---

## Screenshots

> _Install the theme and open a Java, Kotlin, or Python file in each variant to see the palette in action._
> _(Screenshot placeholder — add `screenshots/<variant>.png` and reference here before publishing.)_
