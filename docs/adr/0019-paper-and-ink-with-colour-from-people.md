# 19. Paper and ink, with the colour from people

Status: accepted

## Context

The template takes every colour from one seed (`ColorScheme.fromSeed`). Quotability's design (the "Quotability design" spec) has no brand colour: white paper and near-black ink, quotes set in a serif, and every person in one of ten colours.

## Decision

`AppTheme` builds a monochrome scheme with ink as the only action colour and Inter Tight for text. Quotes are set in Instrument Serif by the quotes feature, sized by their length and styled by their verb (`VerbStyle`). The ten person colours are `PersonHue`, in `lib/theme/app_tokens.dart`. Only saved people have a colour ([20](0020-a-saved-person-is-a-set-of-names.md)); a name nobody saved shows in grey. Both fonts are bundled assets under the SIL Open Font License.

## Consequences

Colours, radii and fonts are tokens in `lib/theme/`, which the hard-coded colour scan does not cover; widgets still read them from there or from the theme. Text in a person's colour would not be readable on white for the light colours (lime, sun, sky), so names are marked with an underline in their colour instead.
