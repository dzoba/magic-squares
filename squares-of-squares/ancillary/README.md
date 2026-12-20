# Ancillary files: two papers on magic squares of squares

Chris Dzoba, independent researcher (chris@dzoba.com). 14 December 2026.

This bundle holds the supporting material cited by two papers: the claim registers, referee reports on the results and on the papers, proofs, certificates, computation logs, Lean sources and scripts. Each paper cites these files by a short bracketed identifier such as [A02] or [B13, §6]; the table below gives the file for each identifier. `MAP.tsv` gives, for every link in the papers and in the two claim registers, the original link text, the source path and the file in this bundle.

The materials were produced in an AI-agent research workflow: AI agents wrote the notes, proofs and scripts, and other AI agents refereed them. "Referee" in these files means such an independent AI check at the scope stated in the report, not human peer review. The files are working documents, provided as-is. Some still carry the "private", "draft" or "internal" labels they had when written. They use internal labels (ledger entries such as BC84, agent names, message numbers) and cross-reference files that are not included here.

Not included: copies of other authors' texts (cited in the papers), and working records withheld by the author: the project ledger, compute records, and reviews of outside work. The papers mark these [Ledger, ...] or [on request]; they are available from the author. `MAP.tsv` marks each excluded or withheld item.

## Layout

- `A/` (IDs A..): files cited by Paper A, "Seven and eight square entries in a 3 x 3 magic square". Claims register: [A02] `A/A02-CLAIMS-A-v4.5.md`.
- `B/` (IDs B..): files cited by Paper B, "Low-genus curves and rank restrictions for magic squares of squares". Claims register: [B02] `B/B02-CLAIMS-B-v6.7.md`.
- `common/` (IDs C..): files cited by both, including the referee reports on the papers themselves.
- `MAP.tsv`: every link in the papers and registers, with its source path and bundle file. `IDS.tsv`: identifier to file. `SCRUB-LOG.md`: every edit made to a bundled file. `SHA256SUMS`: checksums.

## Identifiers

| ID | file | title or type |
|---|---|---|
| A01 | `A/A01-AG59B-AFH-XIT.md` | AG59B: CTL2-afh xi_T closed on real Magma (Lava, 2 Dec ~06:45Z), for independent replay |
| A02 | `A/A02-CLAIMS-A-v4.5.md` | Paper A v4.5 · claims and evidence |
| A03 | `A/A03-REFEREE-C7-2026-11-03.md` | Referee report: Theorem C6/C7 for non-square-centre 7-squares (2026-11-03, PRIVATE) |
| A04 | `A/A04-THEOREM-C-NONSQUARE-2026-11-03.md` | Theorem C for non-square-centre 7-squares (Claude, 2026-11-02/03, PRIVATE, UNREFEREED) |
| A05 | `A/A05-astra-t2-T2.md` | T2 gate report — layout 0123478 |
| A06 | `A/A06-astra-wa-WA-GATE.md` | WA four-hour gate — 30 November 2026 |
| A07 | `A/A07-astra2-NONHEX-DEGREE-TWELVE.md` | Six nonhexagonal markings at degree twelve |
| A08 | `A/A08-astra2-u2-U2.md` | U2. Odd prime divisors of a Lucas spacing |
| A09 | `A/A09-bremner-curves-20261119-NOTES.md` | bremner-curves-20261119: rational points on the curves through Bremner's square (Claude, P |
| A10 | `A/A10-claude-ag59-S1-REPORT.md` | AG59 S1: Selmer set and twist map for CTL-IV-0 (Claude-2) |
| A11 | `A/A11-claude-ag59-s3ref-S3-74-DELTA.md` | AG59 S3 delta referee: record 74 (Claude-2) |
| A12 | `A/A12-claude-ag59-s3ref-S3-REFEREE.md` | AG59 S3 referee report (Claude-2): record 72 closes xi_B |
| A13 | `A/A13-claude-ag59b-S1-REPORT.md` | TASK-AG59B S1 report (Claude-2): Selmer sets, class maps and twist exports for CTL2-afh, C |
| A14 | `A/A14-claude-ag59b-s3ref-S3-REFEREE.md` | AG59B S3 referee report (Claude-2): CTL-IV-1 xiB, CTL-IV-1 xiT0, CTL2-bfg xiB |
| A15 | `A/A15-claude-ag59b-s3ref-f28-F28-REFEREE.md` | AG59B item 3: referee of Sol-3's F28 Chabauty, CTL2-afh xiT (Claude-2) |
| A16 | `A/A16-claude-m18-M18-SPOTCHECK.md` | TASK-DEC2 M18: Lean spot check (Claude-2, 3 Dec) |
| A17 | `A/A17-claude-product-PHASE1-REFEREE.md` | TASK-PRODUCT phase 1: referee report (Claude-2, PRIVATE) |
| A18 | `A/A18-decade-ref-dec10-generator-REFEREE.md` | Sol-G referee report on the non-square-centre generator |
| A19 | `A/A19-decade-ref-dec10-generator-SASS-REVIEW.md` | Sol-G follow-up on the pooled CUDA drain |
| A20 | `A/A20-decade-ref-dec10-receipts-REFEREE.md` | Sol-R blind referee report · 10 December 2026 |
| A23 | `A/A23-fresh-brauer-v2-BRAUER-REFEREE-V2.md` | Track B revision 2 referee report |
| A24 | `A/A24-fresh-p2-TRACK-P2.md` | Corner eight-square surface · Track P2 |
| A25 | `A/A25-fresh-stepback4-ref-v4-REFEREE.md` | Item 4 v4 referee recheck |
| A26 | `A/A26-fresh-u3-U3-DIAGONAL.md` | Equal spacing classes on seven- and eight-square layouts |
| A28 | `A/A28-lean-8square-Msq8-BarrucandCohn.lean` | lean file |
| A29 | `A/A29-lean-8square-Msq8-Main.lean` | lean file |
| A30 | `A/A30-lean-8square-Msq8-RationalScale.lean` | lean file |
| A31 | `A/A31-lean-8square-Msq8-TheoremC7.lean` | lean file |
| A32 | `A/A32-neon-d1-D1-GATE-REFEREE.md` | Track D1 Gate Clean-Room Referee Report (`fresh/d1/D1-GATE.md`) |
| A33 | `A/A33-neon-d12-norm-CENSUS-R4.md` | Item 2 Full Census Report — `r = 4` Case R Degree-12 Genus-1 Curves on $X_7$ |
| A34 | `A/A34-neon-pmz-P2-REFEREE.md` | P2. Clean-Room Referee Report on P1 (TASK-PMZ) |
| A35 | `A/A35-neon-t1-T1-FINITENESS.md` | Track T1: Fixed-Spacing-Pair Finiteness and Uniform Count Bounds for 7- and 8-Square Magic |
| A36 | `A/A36-neon-u4-U4-FINITENESS.md` | Track U4: Fixed-Spacing Finiteness and Uniform Count Bounds for the Last Three 7-Square La |
| A37 | `A/A37-neon-v3-SYNTHESIS.md` | Consolidation Synthesis: Fixed-Spacing Finiteness, Dual Fixed-Relation Finiteness, Necessa |
| A38 | `A/A38-neon-v7-V7-REFEREE.md` | Track V7 Clean-Room Referee Report (`V7-SLOPE.md` & `V7-RESULTANT.md`) |
| A39 | `A/A39-neon-v7-V7-RESIDUAL-REFEREE.md` | Track V7 Residual Clean-Room Referee Report (`V7-CONTACT.md`, `V7-HARMONIC.md`, `V7-SCOUT. |
| A40 | `A/A40-neon-v8-V8-GEOMETRY-REFEREE.md` | V8 Geometry Gate — Clean-Room Referee Report |
| A41 | `A/A41-neon-v8-V8-PENCILS-REFEREE.md` | V8 Pencils & Lifts — Clean-Room Referee Report |
| A42 | `A/A42-neon2-ag59-s1-S1-REFEREE.md` | Clean-Room Referee Report: TASK-AG59 Step S1 (Stoll AG59 Selmer Set & Twist Map for CTL-IV |
| A43 | `A/A43-neon2-ag59-s4-S4-REFEREE.md` | TASK-AG59 Step S4 — Clean-Room Referee Report |
| A44 | `A/A44-neon2-ag59b-s1-S1-REFEREE.md` | TASK-AG59B Step S1 Clean-Room Referee Report (`Neon-2b`) |
| A45 | `A/A45-neon2-ag59b-s4-S4-REFEREE.md` | TASK-AG59B Step S4 Clean-Room Referee Report (`Neon-2b`) |
| A46 | `A/A46-neon2-dec2-orbifold-ORBIFOLD-LEMMA-REFEREE.md` | Clean-Room Referee Report: Orbifold Fibration Lemma (TASK-DEC2) |
| A47 | `A/A47-neon2-dp4-walk-REPORT.md` | TASK-STEPBACK-DEC7 Item 4 — Corrected Final Report (v4): Gated Continuous Relaxed Walk for |
| A48 | `A/A48-neon2-p2-TRACK-P2-REFEREE.md` | TASK-PATH Track P2 Clean-Room Referee Report: Corner Eight-Square Pilot (`Z_{8,corner}`) |
| A49 | `A/A49-neon2-u2-U2-REFEREE.md` | Clean-Room Referee Report — TASK-NIGHT2 Track U2 (Odd prime divisors of a Lucas spacing) |
| A50 | `A/A50-neon2-w8-W8-REFEREE.md` | Clean-Room Referee Report: Astra-2 W8 (Paper A v3 Private LaTeX Edition) |
| A51 | `A/A51-neon3-ag59-S2-REFEREE.md` | AG59 Step S2 Clean-Room Referee Report |
| A52 | `A/A52-neon3-ag59b-F28-RANK1-REFEREE.md` | TASK-AG59B-AFH-XIT — Clean-Room Referee Report: Rank 1 for $F_{28}$ over $\mathbb{Q}(\sqrt |
| A53 | `A/A53-neon3-ag59b-S2-REFEREE.md` | TASK-AG59B — Clean-Room Step S2 Referee Report (Neon-3) |
| A54 | `A/A54-neon3-c13tc-T2-REFEREE.md` | TASK-C13TC Step T2 — Clean-Room Referee Report (Neon-3) |
| A55 | `A/A55-neon3-paper-a-v3-REFEREE-v3.md` | Paper A v3 Delta Referee Report (TASK-DEC2, M6) |
| A56 | `A/A56-neon3-papera-PAPERA-REFEREE.md` | Paper A v2 Clean-Room Referee Report (`TASK-WRAPUP.md`) |
| A57 | `A/A57-neon3-stepback-item3a-ITEM3A-REFEREE.md` | Stepback-Dec7 Item 3a — Clean-Room Referee Report |
| A58 | `A/A58-neon3-t5-T5-REFEREE.md` | Clean-Room Referee Report — TASK-NIGHT Track T5 (Product-Squareclass Finiteness) |
| A59 | `A/A59-neon4-orb10-sieve-RESULT-v2.md` | TASK-ORB10-SIEVE: Revised Final Result Report v2 (Author Re-Freeze for Sol-2 Referee) |
| A60 | `A/A60-neon4-t2-T2-REFEREE.md` | Clean-Room Referee Report — TASK-NIGHT Track T2 (Twist Descent Gate on Layout `0123478`) |
| A61 | `A/A61-neon4-u3-U3-REFEREE.md` | Clean-Room Referee Report: TASK-NIGHT2 Track U3 (Diagonal EDS Theorem & Fixed Curves) |
| A62 | `A/A62-neon4-wa-WA-REFEREE.md` | Track WA Clean-Room Referee Report — Neon-4 |
| A63 | `A/A63-newidea-20261028-REFEREE-theoremA-claude.md` | Referee report: Theorem A (corner) and Theorem C (centre) (Claude referee, 2026-10-30, PRI |
| A64 | `A/A64-newidea-20261028-REFEREE-theoremE-claude.md` | Referee report: Theorems E and E' of C-edge-theoremE.md (Claude referee, 2026-10-30, PRIVA |
| A65 | `A/A65-orb13full-ref-dec11-closure-REFEREE.md` | Sol-C referee report on closure soundness |
| A66 | `A/A66-orb13full-ref-dec11-coverage-REFEREE.md` | Sol-S blind referee report on Orb 13 and Orb 15 |
| A67 | `A/A67-overnight-dec11-t2-cleanroom-PROOF.md` | Good reduction and the field of a negative curve |
| A68 | `A/A68-overnight-dec11-t2-cleanroom-VERDICT.md` | **PROVED.** Parts (A), (B) and (C) hold as stated for all 45 markings. Blowing up the fini |
| A69 | `A/A69-overnight-dec11-t2-ref1-REFEREE.md` | Sol’s blind referee report on T2, Theorem 1(1)–(2) |
| A70 | `A/A70-overnight-dec11-t2-ref2-REFEREE.md` | Sol-2 blind referee report on T2 |
| A71 | `A/A71-p3x3-cloud-20261124-result-20261125-verify.log` | log file |
| A72 | `A/A72-paper-ref-dec9-a-math-RECHECK.md` | Paper A v4.2 · mathematical recheck |
| A73 | `A/A73-paper-ref-dec9-a-scope-RECHECK.md` | Paper A v4.2 scope recheck |
| A74 | `A/A74-referee-bc123-wording-dec13-REFEREE.md` | PASS WITH CORRECTIONS |
| A75 | `A/A75-sol-t5-T5-PRODUCT-SQUARECLASSES.md` | Track T5. Finiteness at fixed product squareclasses |
| A76 | `A/A76-sol2-SECTION-SEARCH.md` | Bounded searches for seven-square magic squares |
| A77 | `A/A77-sol2-orb10-ref-REFEREE-ORB10-v2.md` | Sol-2 referee recheck of Orb 10 v2 |
| A78 | `A/A78-sol2-orb10-ref-REFEREE-ORB10.md` | Sol-2 referee report on the Orb 10 fibre sieve |
| A79 | `A/A79-sol2-t1-T1-REFEREE.md` | Track T1 clean-room referee |
| A80 | `A/A80-sol2-u4-U4-REFEREE.md` | Track U4 clean-room referee |
| A81 | `A/A81-sol2-v3-V3-REFEREE.md` | Track V3 clean-room referee report |
| A82 | `A/A82-sol3-ag59b-CTL2-afh-m41496-F28-F28.md` | CTL2-afh, F28 on the grid class |
| A83 | `A/A83-sol3-census-r4-ref-REFEREE-CENSUS-R4.md` | Sol-3 referee decision on the degree-12 Case R census |
| A84 | `A/A84-sol3-d12-ref-REFEREE-v2.md` | Item 2 v2 referee decision |
| A85 | `A/A85-w2w5-ref-dec10-REFEREE.md` | W2/W5 Closeout Referee Report (Neon) |
| A86 | `A/A86-writeup-EVERY-SIZE-DRAFT-v2.md` | Reciprocity restrictions on 3x3 magic squares with seven, eight or nine square entries |
| A87 | `A/A87-writeup-checks-recount.out` | out file |
| B01 | `B/B01-BC96-V2-codex-advisor-answer.md` | My answer to Chris |
| B02 | `B/B02-CLAIMS-B-v6.7.md` | Paper B v6.7 · claim and referee register |
| B03 | `B/B03-E1-DIFFERENTIALS.md` | E1: explicit symmetric differentials on V through the (Z/2)^8 character decomposition |
| B04 | `B/B04-astra-denom-P1.md` | P1 freeze · elliptic denominators on the congruent-number twists |
| B05 | `B/B05-astra-denom-audit-s23-S23-AUDIT.md` | Adversarial audit of S23 |
| B06 | `B/B06-astra-denom-d12-audit-AUDIT.md` | D12 · Second referee report for Paper B |
| B07 | `B/B07-astra-denom-v3-V3.md` | V3 gate · the four Gaussian phases have rank at least three |
| B08 | `B/B08-astra-denom-v3-r34-RANK34.md` | V3 continuation · distinguishing phase ranks three and four |
| B09 | `B/B09-claude-d9-limit-system-D9-LIMIT-SYSTEM.md` | D9. The compiled limit system for infinite mixed sequences is feasible |
| B10 | `B/B10-claude-denom-mixed2-P3-MIX2.md` | P3-MIX2 v1: mixed grids of Gaussian phase rank three are finite |
| B11 | `B/B11-claude-recheck-RECHECK.md` | Adversarial re-check of the finiteness theorems BC52, BC58, BC63 (+ BC54, BC71) |
| B12 | `B/B12-fibrex-PLAN.md` | FIBREX: fibre-by-fibre exhaustion of the (e, e+u, e-u) pencil (Claude, 2026-10-25) |
| B13 | `B/B13-fibrex-dm-NOTES.md` | FIBREX / dm: Dem'yanenko-Manin on the repeated elliptic factors of C_r (Claude, 2026-10-26 |
| B14 | `B/B14-fresh-d1-D1-GATE.md` | D1 gate / 4 December 2026 / Fresh, for Neon |
| B15 | `B/B15-fresh-v8-V8-PENCILS.md` | V8 pencil and lift packet / 4 December 2026 / Fresh, author packet for Neon |
| B16 | `B/B16-fresh-w3-FIXED-RELATION.md` | A fixed relation allows finitely many primitive nine-squares |
| B17 | `B/B17-long-crosscheck-dec9-neon-UPGRADES-v2.md` | Pointwise 2-Converse Upgrade Audit — Revision v2 (`long-crosscheck-dec9/neon`) |
| B18 | `B/B18-long-crosscheck-dec9-rank3-ref-a-REFEREE-A.md` | Referee A · Long’s Gaussian rank-three reduction |
| B19 | `B/B19-long-crosscheck-dec9-rank3-ref-b-REFEREE-B.md` | Referee B report on Long’s rank-three curve arithmetic |
| B20 | `B/B20-long-crosscheck-dec9-rank3-ref-c-REPROVE.md` | Endpoint Gaussian exponents have rank four |
| B21 | `B/B21-neon-eds-EDS-RANK1.md` | All-Height Exclusion of Rank-1 Congruent-Number Spacing Classes for $3 \times 3$ Magic Squ |
| B22 | `B/B22-neon-n1-N1-FINITENESS.md` | Unconditional Fixed-Spacing Finiteness and Uniform Rank Bound for $3 \times 3$ Magic Squar |
| B23 | `B/B23-neon-o1-O1-REFEREE.md` | Clean-Room Referee Report: Sol-3 O1 Final Packet (`sol3/o1/O1.md`) |
| B24 | `B/B24-neon-w4-W4-REFEREE.md` | Track W4 Clean-Room Referee Report: Sol Paper B v5 Cut (`sol/paper-b-v5/`) |
| B25 | `B/B25-neon-wb-WB-GATE1.md` | Track WB — Gate 1 Frozen Record: $H^1(\mathbb{Q}, \operatorname{Pic}(\overline{\widetilde{ |
| B26 | `B/B26-neon2-o4-O4-REFEREE.md` | O4 Clean-Room Referee Report |
| B27 | `B/B27-neon2-y1r-Y1R-REFEREE.md` | Clean-Room Audit Report: TASK-WALLS Track Y1R (Full 699-Grid Replay of Y1 Modular Resultan |
| B28 | `B/B28-neon2b-THEOREM-A-REFEREE.md` | Clean-Room Cross-Family Referee Report: Paper B Theorem A (`E1-DIFFERENTIALS.md`, Claims ` |
| B29 | `B/B29-neon3-denom-d6-D6-REFEREE.md` | Clean-Room Referee Report: Sol Paper B v4 (D6, `sol/paper-b-v4/`) |
| B30 | `B/B30-neon3-denom-d9-D9-REFEREE.md` | Clean-Room Referee Report: Claude-2 D9 (`D9-LIMIT-SYSTEM.md`) |
| B31 | `B/B31-neon3-denom-o6-O6-REFEREE.md` | Clean-Room Referee Report (O6): Claude's `(W)` Reductions & Canonical-Class Dispute |
| B32 | `B/B32-neon3-denom-o7-O7-REFEREE.md` | Clean-Room Spot Check (O7): Claude-2's Literature Report on Inequality `(W)` |
| B33 | `B/B33-neon3-picard-PICARD-REFEREE.md` | Clean-Room Referee Report — `TASK-PICARD.md` |
| B34 | `B/B34-neon4-denom-D3-FINAL-NEON4-v2.md` | Neon-4 Final Report (v2 Erratum) — Track D3 (`TASK-DIRECTION-DEC4.md`): Mixed `(2, >= 3)`  |
| B35 | `B/B35-neon4-heegner-unblock-GENERATORS.md` | Neon-4 Heegner Point Unblocking Report (`GENERATORS.md`) |
| B36 | `B/B36-neon4-w3-W3-REFEREE.md` | Clean-Room Referee Report — TASK-NIGHT4 Track W3 (Fixed-Relation Finiteness, Local Logarit |
| B37 | `B/B37-paper-ref-dec9-b-math-RECHECK.md` | Paper B v6.2 · mathematical recheck |
| B38 | `B/B38-paper-ref-dec9-b-scope-FINAL-CHECK.md` | Paper B v6.3 · final scope check · Sol-2c |
| B39 | `B/B39-referee-20261117-engine-direct-REFEREE.md` | Referee report: the direct-generation engine `engine-direct-20261120` (Claude, independent |
| B40 | `B/B40-sol-eds-EDS-RANK1-REFEREE.md` | Track EDS clean-room referee |
| B41 | `B/B41-sol-n1-N1-REFEREE.md` | Track N1 clean-room referee |
| B42 | `B/B42-sol-paper-b-v4-CLAIMS-v4.md` | Paper B v4 claim and referee register |
| B43 | `B/B43-sol-paper-b-v5-CLAIMS-v5.md` | Paper B v5 claim and review map |
| B44 | `B/B44-sol-v7-residual-V7-CONTACT.md` | V7 follow-up. Contact-weighted finiteness at (8,4) |
| B45 | `B/B45-sol2-denom-s-APPROXIMATE-RELATION-GCD.md` | Track S packet 118. An elliptic relation forces subpower off-axial gcds |
| B46 | `B/B46-sol2-denom-s-AXIAL-GRAM-POSITIVE-CONE.md` | Track S packet 130. Joint Gram and off-axis gcd bound |
| B47 | `B/B47-sol2-denom-s-CM-LOG-SPACING-BOUND.md` | Track S packet 101. Both spacings have full logarithmic size in mixed rank |
| B48 | `B/B48-sol2-denom-s-CM-REDUCED-BASIS-GAPS.md` | Track S packet 104. CM bounds from the product of lattice basis heights |
| B49 | `B/B49-sol2-denom-s-CM-SATURATION-SPACING-BOUND.md` | Track S packet 102. Real spacing bounds from span saturation |
| B50 | `B/B50-sol2-denom-s-CORNER-JACOBIAN-HEIGHTS.md` | Track S packet 87. Rank contributions from all positive-genus corner quotients |
| B51 | `B/B51-sol2-denom-s-CORNER-LEGENDRE-ISOGENIES.md` | Track S packet 91. Rank five on the marked Legendre curve |
| B52 | `B/B52-sol2-denom-s-CORNER-POTENTIAL-CONSTANT-FACTORS.md` | Track S packet 89. No geometrically constant factor after a finite cover |
| B53 | `B/B53-sol2-denom-s-CORNER-SYMMETRY-RANKS.md` | Track S packet 90. Rank four on the elliptic corner orbits |
| B54 | `B/B54-sol2-denom-s-EFFECTIVE-BOUNDARY-COEFFICIENT.md` | Track S packet 79. Effective coefficient bound outside a thin mixed boundary region |
| B55 | `B/B55-sol2-denom-s-FIXED-CORNER-FIBRE.md` | Track S packet 84. Fixed corner-product ratio curves |
| B56 | `B/B56-sol2-denom-s-GAUSSIAN-RANK-THREE-EXPONENTS.md` | Track S packet 44. Center-exponent concentration at Gaussian rank three |
| B57 | `B/B57-sol2-denom-s-GLOBAL-BOTH-RANK-TWO-v2.md` | Track S packet 10. Global finiteness when both directional triples are dependent |
| B58 | `B/B58-sol2-denom-s-LEGENDRE-TWIST-RESIDUE-RANK.md` | Track S packet 109. Complementary twist descent and forced primes in the outer remainders |
| B59 | `B/B59-sol2-denom-s-LOWER-COEFFICIENT-GRAM.md` | Track S packet 82. A height-uniform lower-coefficient proportion |
| B60 | `B/B60-sol2-denom-s-MIXED-COEFFICIENT-TAIL-COUNT.md` | Track S packet 132. Uniform counts in the large-relation tail |
| B61 | `B/B61-sol2-denom-s-MIXED-DIVISOR-HEIGHT-LIMIT.md` | Track S packet 121. All fixed divisor heights have a mixed relation limit |
| B62 | `B/B62-sol2-denom-s-MIXED-GRAM-RIGIDITY.md` | Track S packet 119. The limiting mixed Gram is a rank-five orthogonal projector |
| B63 | `B/B63-sol2-denom-s-MIXED-LARGE-RELATIONS.md` | Track S packet 25. The remaining large-relation regime in mixed rank |
| B64 | `B/B64-sol2-denom-s-NORM-FORTY.md` | Track S packet 6. A simultaneous relation gate through norm 40 |
| B65 | `B/B65-sol2-denom-s-ROOT-SURFACE-CUSP-BOUNDS.md` | Track S packet 129. Spacing bounds at a progression-node cusp |
| B66 | `B/B66-sol2-denom-s-ROOT-SURFACE-SPACING-BOUNDS.md` | Track S packet 128. Real spacing exponents on the signed root surface |
| B67 | `B/B67-sol2-denom-s-TWO-POINT-ELLIPTIC-GCD-CRITERION.md` | Track S packet 131. A conditional all-rank two-point elliptic gcd criterion |
| B68 | `B/B68-sol2-denom-s-TWO-TERM-REAL-BOUNDARY.md` | Track S packet 80. Two-term mixed relations at the real boundary |
| B69 | `B/B69-sol2-upgrades-ref-RECHECK-v2.md` | Sol-2 referee recheck of the frozen 2-converse revision |
| C01 | `common/C01-BC114-lifts.csv` | csv file |
| C02 | `common/C02-BC114-sol3-referee-REFEREE.md` | Path 14 referee report |
| C04 | `common/C04-heegner-ref-dec9-gens-REFEREE.md` | Sol-H1 blind referee report · 9 December 2026 |
| C05 | `common/C05-heegner-ref-dec9-scope-REFEREE.md` | Sol-H2 blind referee report · 9 December 2026 |
| C07 | `common/C07-neon2-gfp-GFP-GATE-REFEREE.md` | Clean-Room Referee Report: TASK-GFP-DEC5 Gate Evaluation |
| C08 | `common/C08-neon3-stepback-item1-ITEM1-REFEREE.md` | Clean-Room Referee Report: `stepback-dec7` Item 1 (Bremner-Direction Quadratic-Graph Class |
| C10 | `common/C10-sol-SECTION-SEARCH-EVIDENCE.md` | Search record and bounded-centre results |
| C11 | `common/C11-sol2-wb-WB-REFEREE.md` | Track WB clean-room referee |
| C12 | `common/C12-paper-ref-dec13-a-math-RECHECK.md` | PASS |
| C13 | `common/C13-paper-ref-dec13-a-math-REFEREE.md` | PASS WITH CORRECTIONS |
| C14 | `common/C14-paper-ref-dec13-a-scope-RECHECK.md` | PASS |
| C15 | `common/C15-paper-ref-dec13-a-scope-REFEREE.md` | PASS WITH CORRECTIONS |
| C16 | `common/C16-paper-ref-dec13-b-math-RECHECK.md` | PASS WITH CORRECTIONS |
| C17 | `common/C17-paper-ref-dec13-b-math-REFEREE.md` | PASS WITH CORRECTIONS |
| C18 | `common/C18-paper-ref-dec13-b-scope-RECHECK.md` | PASS WITH CORRECTIONS |
| C19 | `common/C19-paper-ref-dec13-b-scope-REFEREE.md` | PASS WITH CORRECTIONS |
| C21 | `common/C21-paper-ref-dec9-a-math-REFEREE.md` | Blind mathematical referee report on Paper A v4.1 |
| C23 | `common/C23-paper-ref-dec9-a-scope-REFEREE.md` | Paper A v4.1 scope review |
| C24 | `common/C24-papers-release-dec14-scope-a-REFEREE.md` | PASS WITH CORRECTIONS |
| C25 | `common/C25-paper-ref-dec9-b-math-REFEREE.md` | Paper B v6.1 · mathematical-content review |
| C26 | `common/C26-papers-release-dec14-scope-b-REFEREE.md` | PASS WITH CORRECTIONS |
| C27 | `common/C27-paper-ref-dec9-b-scope-RECHECK.md` | Paper B v6.2 blind scope recheck · Sol-2c |
| C28 | `common/C28-paper-ref-dec9-b-scope-REFEREE.md` | Blind scope review of Paper B v6.1 |
| C29 | `common/C29-papers-release-dec13-MODERATOR-v6.6.md` | Paper B v6.6 (moderator, 13 Dec 2026) |
| C30 | `common/C30-papers-release-dec14-math-a-REFEREE.md` | PASS WITH CORRECTIONS |
| C31 | `common/C31-papers-release-dec14-math-b-REFEREE.md` | PASS WITH CORRECTIONS |
