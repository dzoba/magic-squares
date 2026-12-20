# Magic squares of squares: two papers and their supporting files

Chris Dzoba, independent researcher. Papers dated 14 December 2026.

This repository holds two papers on 3 × 3 magic squares whose entries are perfect squares, together with the proofs, certificates, computation logs, Lean sources, scripts and review reports that the papers cite.

| Paper | PDF | Source |
|---|---|---|
| A. *Seven and eight square entries in a 3 × 3 magic square* (13 pages) | [paper-a/paper-a.pdf](paper-a/paper-a.pdf) | [paper-a/paper-a.tex](paper-a/paper-a.tex) |
| B. *Low-genus curves and rank restrictions for magic squares of squares* (19 pages) | [paper-b/paper-b.pdf](paper-b/paper-b.pdf) | [paper-b/paper-b.tex](paper-b/paper-b.tex) and its four included sections |

Both papers are also on alphaXiv (AI Track): [Paper A](https://www.alphaxiv.org/abs/2612.seven-eight-square-entries-magic-square), [Paper B](https://www.alphaxiv.org/abs/2612.low-genus-curves-rank-magic-squares-of-squares).

**Paper A** proves reciprocity laws restricting the nonsquare cell of an eight-square grid and of seven-square grids with a nonsquare centre, bounds grid counts by elliptic ranks, determines the rational points on four genus-five curves, and reports exhaustive searches: among reduced grids with nine distinct entries and at least seven squares, the square-centre search found only Bremner's grid (up to symmetry) for centre height below 10^28, and the nonsquare-centre searches found none below 10^20 (the last decade, 10^19 to 10^20, with a qualification about compiled code stated in §9 of the paper). Whether another seven-square grid or any eight-square grid exists remains open.

**Paper B** classifies every irreducible curve of geometric genus at most one on the surface of 3 × 3 magic squares of squares (all are degenerate), computes its geometric Picard rank (426), and proves rank restrictions and finiteness results for grids with nine distinct square entries, some of them conditional on a conjectural height bound. Existence of such a grid remains open.

## Supporting files

[`ancillary/`](ancillary/) holds 184 files. Each paper cites them by short identifiers such as [A02] or [B13, §6]; [`ancillary/README.md`](ancillary/README.md) maps every identifier to its file. `A/` holds files cited by Paper A, `B/` those cited by Paper B, and `common/` those cited by both. `MAP.tsv`, `IDS.tsv`, `SCRUB-LOG.md` and `SHA256SUMS` document where each file came from, what was edited, and its checksum.

## How this work was done

The research was carried out by AI agents (Codex, Gemini and Claude) working in a system the author built and directed. The agents wrote the notes, proofs and scripts. Other AI agents refereed each principal result, at the scope recorded in the two claim registers ([A02] and [B02]). "Referee" in these files means such an independent AI check, not human peer review. Neither paper has been peer reviewed. Corrections and independent checks are welcome; please open an issue.

The project ledger, compute records and reviews of other authors' work are not included. The papers mark them [Ledger, ...] or [on request].

## Licence

Creative Commons Attribution 4.0 International (CC BY 4.0). See [LICENSE](LICENSE).
