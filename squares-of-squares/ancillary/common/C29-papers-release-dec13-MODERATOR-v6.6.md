# Paper B v6.6 (moderator, 13 Dec 2026)

Both round-two rechecks of Paper B v6.5 returned PASS WITH CORRECTIONS for the same single item:
`../paper-ref-dec13/b-math/RECHECK.md` and `../paper-ref-dec13/b-scope/RECHECK.md`.

- **The error:** the descent sentence at `midpoint.tex` line 151, repeated in register line 51, omitted the trivial
  twist d = 1.
- **The fix:** both referees gave the same replacement text. I applied it verbatim in `paper-b-v6.6/midpoint.tex` and
  `CLAIMS-B-v6.6.md`.
- **Other edits:** I updated the date line and the register filename in `paper-v6.6.tex`. Nothing else changed.
- **Build:** compiled with `/opt/homebrew/bin/tectonic --only-cached`, 26 pages.

Paper A v4.4 passed both rechecks without corrections: `../paper-ref-dec13/a-math/RECHECK.md` and
`../paper-ref-dec13/a-scope/RECHECK.md`.

## Release candidates

- **Paper A:** `paper-a-v4.4.tex` / `.pdf`.
- **Paper B:** `paper-b-v6.6/paper-v6.6.tex` / `.pdf`.

Open decisions for Chris are in `DECISIONS-FOR-CHRIS.md`. Nothing has been posted, submitted or sent.
