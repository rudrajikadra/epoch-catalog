# Epoch preset catalog

`catalog.json` is the list of reset cycles [Epoch](https://github.com/) offers as one-tap presets.
It is published here, separately from the app, because AI plan structures change faster than App
Store review cycles — and because a claim about someone else's product should be something anyone
can check and correct.

**What this is:** presets that prefill a timer. Nothing else.

**What it is not:** iOS cannot observe your usage inside Claude, ChatGPT or Cursor. There is no
API and no background hook. Nothing here is measured, detected or predicted, and nothing in Epoch
is ever sent to any vendor named in this file. Every timer in the app is declared by the person
using it; these presets only save them the typing.

## Files

| File | |
|---|---|
| `catalog.json` | the data the app fetches |
| `schema.json` | the contract — JSON Schema 2020-12 |
| `index.html` | the human-readable page, which fetches `catalog.json` rather than embedding it |
| `sync-bundle.sh` | copies `catalog.json` into the app's bundled fallback |

## Correcting an entry

Open a pull request against `catalog.json`. An entry is accepted when it:

1. **Cites the vendor's own page** in `sourceUrl`, and carries the date you checked it in
   `lastVerified`.
2. **Records only the reset mechanics** — does the quota come back on a rolling window from first
   use, on a fixed daily or weekly cycle, or on a monthly billing date? Record the window length
   only where the source states it.
3. **Contains no message counts, token limits, credit allowances or prices.** These are excluded
   from the schema on purpose. The app cannot verify them, they go stale fastest, and printing
   them invites users to trust numbers nothing here can stand behind. The app rejects any file
   containing such a field outright.
4. **Marks confidence honestly.** `verified` only when an official page states the mechanic;
   `reported` when the docs are ambiguous, partial or unreadable; `unknown`, with
   `resetKind: "unknown"`, when nothing credible was found.

**Guessing is worse than any of these.** An entry that states a window nobody confirmed is a wrong
answer delivered confidently, and someone will plan their day around it. An `unknown` entry is
still useful: the tool stays one tap away and the person sets the window they actually see.

Brand colours are missing for most vendors, and adding one is a good first contribution. It must
be `#RRGGBB` and it should stay legible as a ring colour — the app holds it to 3:1 against every
theme background and ignores anything that fails, so an unreadable colour is silently discarded
rather than shipped.

## Publishing

The app fetches the raw `catalog.json` from this directory and compares `updatedAt` against the
copy it holds, so **`updatedAt` must move whenever the file does** or nothing will pick up the
change. `version` is what shows in the app's Settings screen.

A fetch that fails — offline, 404, malformed — is silent by design. The app keeps its last good
copy and says nothing, because presets are a convenience and never a dependency. That also means a
broken publish is invisible: check `index.html` renders after every change.

## Keeping the bundled fallback fresh

Epoch ships a copy of this file so first launch and offline use are never blank. It is allowed to
lag — that is what a fallback is — but it is worth refreshing before an App Store release:

```sh
./sync-bundle.sh
```
