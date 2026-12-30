# 21. The deck is home

Status: accepted

## Context

Quotability should bring old quotes back without being asked. The design makes the deck, one quote card at a time, the home screen, with search opening the full list.

## Decision

`/` is the deck; the list moves to `/quotes` and capture to `/new`, a route of its own so the deck and the list can both open it. The deck deals every quote that is not private in this order: what was said on this day in earlier years (most recent year first), then favourites not shown for a week (the longest unseen first), then everything else shuffled. Each card that comes to the front is recorded in the `deck_history` store (one entry per quote id holding a UTC moment, device scope); the history only steers the order, so failing to read or write it is not reported. Private quotes stay out of the deck until Face ID can unlock them.

Gestures: swipe for the next card (past a third of the width, or a flick), pull down to shuffle, double tap for a favourite. Buttons and screen reader actions do the same, so nothing needs a gesture. With reduced motion, cards move without animating.

## Consequences

The deck and the list read the same quotes separately, and the deck deals again whenever a screen opened from it closes, so a new or changed quote shows straight away (in a new order). The history keeps an entry for a deleted quote until it is erased with the rest of the data.
