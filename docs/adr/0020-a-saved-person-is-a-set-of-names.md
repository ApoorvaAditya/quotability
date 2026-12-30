# 20. A saved person is a set of names

Status: accepted

## Context

Quotes keep the speaker's name as it was typed, so "Mom", "mom" and "Mum" can all be the same person. Saving a name as a person should give it a colour and a page, and merging should fix duplicates, without touching quotes that were saved offline or, later, on another device.

## Decision

A person is an id, a main name, other names (aliases) and a colour, stored one JSON entry per person in the `people` store, with the `device` scope like quotes. A quote belongs to a person when its speaker matches one of their names, case and accents aside; quotes are never rewritten. Renaming keeps the old name as an alias. Merging gives the kept person the other's names, saves it, then deletes the other, so a failure between the two leaves someone listed twice, never lost. Deleting a person leaves their quotes with the names as typed. Colours are stored by a fixed name (`tomato`, `cobalt`, ...) and handed out in order, then the least used.

Likely duplicates are offered first when merging: names where one is the other's first word ("Sam" and "Sam Lee"), or that differ by one letter ("Priya" and "Pirya").

## Consequences

Two people can briefly claim the same name (after a rename to another person's alias); the first by name wins. When sync arrives, people sync like quotes (newest `updatedAt` wins), and a merge made on one device deletes the other person everywhere.
