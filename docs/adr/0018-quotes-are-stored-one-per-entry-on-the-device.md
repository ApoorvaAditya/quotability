# 18. Quotes are stored one per entry, on the device

Status: accepted

## Context

Quotability is offline first: quotes are typed and saved with no account, and signing in later only turns on sync. The template's stores held one record per feature, read by key, and every store but settings was erased on sign-out.

## Decision

Each quote is one JSON entry in the `quotes` store, keyed by its id, so a later sync can compare and replace quotes one at a time (the newest `updatedAt` wins). `KeyValueStorage` gains `readAll`, which returns every entry but the storage layer's own `__` keys. An entry that cannot be read is left out of the list and reported, and stays on disk. The `quotes` store has the `device` scope: a sign-out must never erase the only copy of quotes saved before any sign-in. Account deletion still erases it.

## Consequences

The whole store is read to show the list, which is fine for the thousands of quotes one person saves; search runs over the quotes in memory. When sync arrives, the scope of the store and what a sign-out does with quotes have to be decided again, in a new record.
