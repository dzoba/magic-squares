PASS

# Paper A v4.4 — mathematical recheck

All 13 entries in `SHA256SUMS-2` matched. I compared the revised TeX and claim register directly with v4.3. All three corrections and both clarifications in the [round-one mathematics report](REFEREE.md) are resolved.

| Revised location | Recheck |
|---|---|
| TeX 322, register 113 — BC119 origin | For each fixed coefficient $k$, a change of origin by a rational torsion point permutes the four points in the coset $kP+E(\mathbb Q)_{\mathrm{tors}}$. Their union over the tested coefficients is preserved. A change by $P$ shifts the coefficient interval by one. The revised wording covers both cases. The count remains $15\times20{,}001\times4\times3=3{,}600{,}180$ target labels. |
| TeX 350, register 115–119 — BC124 radii | In the phase logs, 223 Orb 13 components had one radius reduction and 76 had two. This gives 299 components and 375 reductions. The corresponding Orb 15 counts are 214 and 68, giving 282 components and 350 reductions. The register explicitly defines the units of its historical ledger quotation. |
| TeX 354, register 119 — signed grids | Summing the Orb 15 component fields gives 488,620 signed occurrences in the elliptic core and 277,842 in the genus-zero scan. Their sum is 766,462. Both texts specify within-component symmetry deduplication, which permits repetitions across slots. |
| TeX 378, register 103 — counts-only shards | Counting each receipt ID once gives 65,521 shards and 17,106,206 SIX events, with zero GRID7, GRID8 or NEG. The 330 pre-v17 shards account for 459,190 SIX events. The other 65,191 have matching event counts. All 47 duplicate receipts agree on the 16 counters. |
| TeX 383, register 105 — endpoints | For each of the 109 recovered curve-52 controls, I identified the fourth opposite-pair offset $w$ from the Lucas spacings and checked the two recorded squarefree parts against $e-w$ and $e+w$. Exactly eight endpoints satisfy the inclusive bound $10^{12}$. |

The revised pencil census and open cases also agree with the archive. The 155 orbits have sizes 16, 32 and 64 with multiplicities 8, 96 and 51, giving 6,464 classes. Of 19,840 slots per marking, 95 remain open on Orb 13 and 97 on Orb 15, including 10 and 12 timeouts respectively. Exactly 19,743 slots closed on both. TeX 352 retains the genus-zero height tail, the untested coefficients and the restriction to transported pencil slices. I also matched the three Orb 10 control jobs in the revised delta to their logged pencil labels, bidegrees and parameters. [Coverage](../../orb13full-ref-dec11/coverage/REFEREE.md) · [Phase logs](../../neon4/orb13-full/runs/) · [Orb 10 job logs](../../neon4/orb10-sieve/runs/)

The new Smith citation at TeX 220 supports the equal-spacing density statement. For $E:y^2=x^3-x$, full rational two-torsion and the absence of a rational cyclic degree-four isogeny give Smith’s Assumption 1.1(3). Algebraic rank is bounded above by the $2^\infty$-Selmer corank. Remark 1.3 bounds the density of twists of corank at least two, and positive squarefree parameters have positive density in the integers. The BC123 statement and proof agree verbatim with the version already checked. [Smith, Theorem 1.2 and Remark 1.3](../../claude/paperB-v3/dl-sources/2207.05674.pdf)

A scratch copy compiled with `/opt/homebrew/bin/tectonic --only-cached`. All 16 pages of layout-preserving extracted text matched the supplied PDF byte for byte. All 81 local TeX citation occurrences match the delta table, and all 124 local register links resolve.

I found no unjustified step in the revisions. The first unsupported extension would still be to identify the historical GPU instructions for the 65,301 v16+ shards with the reviewed rebuilds. TeX 380 keeps that condition explicit. This recheck used the archived counts and controls. It did not repeat the production search. [Machine-code review](../../decade-ref-dec10/generator/SASS-REVIEW.md)
