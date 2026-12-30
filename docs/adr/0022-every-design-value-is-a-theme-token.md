# 22. Every design value is a theme token

Status: accepted

## Context

Colours and text already came from the theme, but gaps, radii, icon sizes, hairlines, opacities and animation lengths were written as numbers in the widgets of the design system and of the packages. The same 16 meant a screen's padding in one place and a placeholder's height in another, a redesign had to find every copy, and nothing stopped the next one. The packages could not read the app's spacing at all: it lived in the app.

## Decision

The design tokens live in `packages/app_theme`, one `ThemeExtension` per kind: `AppSpacing`, `AppRadii`, `AppSizes`, `AppStrokes`, `AppOpacities`, `AppMotion` and `AppLayout`, read with `context.spacing`, `context.radii` and so on. The app registers `appDesignTokens` in `AppTheme`; every package that draws widgets depends on `app_theme` and falls back to the default values when a theme has none.

`test/architecture/design_tokens_test.dart` scans every file that imports a Flutter UI library and fails on a number in a design constructor (`EdgeInsets`, `SizedBox`, `Radius`, `Duration`, ...), on a design parameter (`size:`, `spacing:`, `alpha:`, ...) and on a `double` constant, unless the line says why it is not a look (`// not-a-token: ...`). A source scan fits the template's other guards (the footgun and invalid-state tests) and needs no analyzer plugin to maintain; it is one self-contained file that an app can copy.

## Consequences

A redesign, a denser desktop scale or a test that swaps a token changes every screen and package at once. A widget that needs a new value adds a named token first, which is a little more work and the point. Values were moved as they were, so nothing looks different. Numbers that are behaviour rather than look (a share of the screen, how far a drag goes, the sizes Google's ad templates require) stay where they are, each with its reason.

In Quotability, the app's own values (quote sizes and line heights, the card,
input and pill corners, the deck's and the colour picker's lines, the person
dot, the stamp and fly-off timings) are one more token set in the app's copy
of `app_theme`: `AppQuoteTokens`, read with `context.quoteTokens`. They were
`QuoteSizes`, `AppRadii` (renamed out of the way of the template's
`AppRadii`) and constants in the widgets, with the same values.
