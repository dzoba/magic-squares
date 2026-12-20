# Sol-2 referee recheck of the frozen 2-converse revision

**PASS WITH CORRECTIONS.** The seven corrected Orb 10 Jacobians, the BC55 sharpness hypothesis, and the restriction of the elementary 2-primary group to minimizing isogeny members pass. The Sage table identifies skipped computations explicitly. Seven rows labeled “H3 unresolved” already have evidence that rules out H3. Correcting those labels leaves the 205 conditional records, 21 unconditional exclusions and 21 bounded-sieve promotions unchanged.

All 13 entries of the original manifest and all eight entries of the revision manifest verified. The reviewed report has SHA-256 **71b45715925f21803ead2ffbeba715573ef2a20f1bbfefd1db7dba3dee7ebf61**. I used the original fibre equations and single-threaded PARI for the arithmetic below. The H3 recount uses the author's detailed batch records, which are outside the manifest. I separately reran descent on each of the seven disputed rows. [Frozen revision](../../long-crosscheck-dec9/neon/UPGRADES-v2.md) · [Original referee report and replay code](REFEREE-UPGRADES.md)

## Rational models and the seven changed jobs

For each of the 19 retained adjoints I read the rational determinant quartic \(F\) from the original Orb 10 pass logs. I compared minimal models built directly with `ellfromeqn(y^2-F)` against those from \(L^2 F\) and \(LF\), where \(L\) is the least common denominator of the coefficients. The change \(y\mapsto Ly\) gives a rational isomorphism for the square scaling. All 19 direct models match v2. The old scaling changed precisely the seven models below. As a separate regression test, \(F=x^4/5-x^2+1/5\) gave conductor 4200 for both \(F\) and \(25F\), and 168 for \(5F\).

Here \(T=\dim E(\mathbb Q)[2]\), \(C=\dim\mathrm{Sel}_2(E)\), \(s\) is the Cassels pairing rank, \(R=C-T-s\), and \(R^*\) is the minimum of \(R\) over the rational isogeny class. I used `ellisomat`, counted the `ell2cover` basis, and used the upper bound and actual independent points from `ellrank`. The tuple is on the original Jacobian. A matching point lower bound gives each positive rank in the last column.

| Job | Square class of \(L\) | Correct conductor | \((T,C,s,R)\) | \(R^*=\mathrm{rank}\) |
|---:|---:|---:|---|---:|
| 1471 | 5 | 59,103,323,070 | (1,2,0,1) | 1 |
| 1922 | 3 | 9,362,582,490 | (1,5,2,2) | 0 |
| 1963 | 3 | 86,190,605,490 | (1,2,0,1) | 1 |
| 2579 | 2 | 759,051,975,990 | (1,4,0,3) | 1 |
| 2783 | 7 | 1,331,139,347,538 | (1,3,0,2) | 2 |
| 3234 | 7 | 1,053,771,816,174 | (1,3,0,2) | 0 |
| 3275 | 7 | 609,887,057,010 | (1,4,2,1) | 1 |

For **1471** the minimal model is \([1,0,1,-316619682768,11706964206461758]\). For **2579** it is \([1,0,0,-10403693063425,-5798603998728757375]\). On those models I verified the respective points

\[
\left(\frac{21936630965934214}{40325057721},
\frac{170009726559935271067505}{8097715166011731}\right),\qquad
\left(-\frac{4437008680}{2401},\frac{313953966208175}{117649}\right).
\]

Both returned `ellisoncurve = 1` and `ellorder = 0` (infinite order). The 19 adjoints comprise six rank-zero, eight witnessed rank-one, three further corank-one and two witnessed rank-two Jacobians. The three generator-free adjoints are 2456, 3563 and 4136. Ordinary quartic 3570 brings the generator-free Orb 10 total to four. [Frozen adjoint records](../../long-crosscheck-dec9/neon/v2_recheck_compact.json)

**First statement I could not justify as written.** Section 1.1 says \(L=1\) on all 181 pending quartic inputs. I obtained 178 with \(L=1\), indices 33 and 34 with \(L=6561=81^2\), and index 36 with \(L=81=9^2\), using zero-based handoff indices. The correct statement is “all 181 denominators have trivial square class.” I checked all 181 direct minimal models individually against the old models and against square scaling. All matched. [Pending quartic inputs](../residual_pending_handoff.json)

**First mathematical step accepted on assumption.** On a generator-free curve, the descent proves \(s_2=1\). Inferring a rational point of infinite order and finiteness of the full Tate–Shafarevich group uses Theorem 1.1 of the unrefereed 7 October 2026 preprint. This recheck verifies the applications. For the two density claims, Smith's distribution theorem is a published input. Correct the description of Smith as an unrefereed dependency in section 1. [Pointwise 2-converse, cited version](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/A-pointwise-2-converse-for-elliptic-curves-with-rational-two-torsion-October-7-2026/paper.pdf) · [Smith, Theorem 1.2](https://doi.org/10.1090/jams/1062)

## Scope of the 2-primary group claim

Write \(\Sha(E')[2^\infty]\cong(\mathbb Q_2/\mathbb Z_2)^d\oplus A\) with \(A\) finite. The paired finite group gives \(R(E')-s_2=\dim 2A[4]\), an even nonnegative integer. On a minimizing member with \(R^*\le1\), this dimension vanishes and the finite part is elementary of dimension \(s(E')\). For the **whole** 2-primary group to be elementary one also needs \(d=s_2-\mathrm{rank}=0\). At \(R^*=0\) this is unconditional. At \(R^*=1\) an infinite-order point proves it unconditionally, or the cited preprint supplies it conditionally. Carry that qualifier when extracting the summary in section 1.

Job 2579 tests the distinction. Its original Jacobian has rank and corank one, \(\dim\Sha(E)[2]=4-1-1=2\), and \(s=0\). The two independent order-two classes lift to order four. Transferring the elementary structure from the minimizing member to this Jacobian would give a false result. For 1471 the original Jacobian has \(C-T=1\) and rank one, hence \(\Sha(E)[2]=0\). For 241 and 1471 the existing local checks on the intersection of quadrics then give \(C_4(\mathbb Q)\ne\varnothing\) unconditionally. [Local calculations for the adjoints](../orb10-ref/open_adjoint.out)

## H3 and independent cross-check labels

H3 asks whether \(s_2\in\{0,1\}\). With \(w\) independent points on a single isogeny member, \(w\le s_2\le R^*\) and \(s_2\equiv R^*\pmod2\). Thus \(R^*=4\) and even one point certify \(s_2\ge2\). The uncertainty between 2 and 4 concerns the exact corank. The H3 decision is settled.

| Cohort | Rows | Certified \(s_2\ge2\) | H3 unresolved by this descent |
|---|---:|---:|---:|
| S14 factors | 610 | 579 | 31 |
| S4 sampled and edge rows | 78 | 28 | 50 |
| SL1 unpointed remainder | 54 | 28 | 26 |
| SL1 pointed remainder | 4 | 1 | 3 |

The four S14 rows are `S14_43_60_1235_1235`, `S14_37_82_1235_1235`, `S14_91_94_1235_123`, and `S14_91_94_1235_125`. The S4 row is `S4AB_62_83_1346_p0`. The SL1 rows have handoff indices **55** (unpointed) and **126** (pointed). Fresh `ellrank` runs across each of these seven isogeny classes gave minimum upper bound 4 and at least one independent point in every class. The 31 remaining S14 factors allow both 1 and 3 by the recorded descent. Zero of the 610 certify low corank. Preserve the term “unresolved by this descent” when a low and a high corank both survive. The 1,456 unsampled S4 bounds and 271 unsampled G2 bounds are inherited.

The 148-row Sage TSV passes the requested labeling check. All 148 models and torsion dimensions matched. The conductor and sign matched on 143 and were marked `SKIPPED_LARGE_N` on five. Of 137 completed eclib comparisons, 83 attained `EQ_R2MIN` and 54 were `BOUND_CONSISTENT`. The remaining 11 have absent bounds and explicit `SKIPPED_LARGE_N` labels. The ledger may report zero contradictions among the 137 completed comparisons. [Frozen Sage results](../../long-crosscheck-dec9/neon/sage_xcheck_v2.tsv)

## Known-point controls and replay

I ran the unchanged `check(f)` from the original referee report on a quartic recovered from Bremner's seven-square. Put \(u=138600/425^2\) and \(F=(1+x)(1-u+x)(1-u-x)(1+u+x)\). At \(x=-41496/425^2\) the four numerators over \(425^2\) are \(373^2,23^2,289^2,527^2\). This recovers \(y=265949/6640625\). The checker returned class minimum 3, original \(C-T=3\), \(T=2\), nine finite places checked and four liftable abscissas. The rank-zero exclusion preserves the known point.

A second positive control reaches the torsion test itself. For \(y^2=x^4+4\), the same routine returned class minimum 0, \(C-T=0\), \(T=2\), one finite place checked and two liftable abscissas. Both \(x=0\), with \(y=\pm2\), and the projective abscissa at infinity pass the lift test. On Bremner's spacing curve \(E_{154}\), descent with \((242,-2904)\) and \((350,-5880)\) gave rank two, outside the BC48 low-rank exclusion. Finally I replayed all 109 original quartics in the referee appendix. The 88 existence hypotheses passed with 462 finite-place checks. The 21 rank-zero covers had zero rational torsion lifts, with 145 finite-place checks. [Checker and input selection](REFEREE-UPGRADES.md)

## Exact scope for a ledger row

- **205 conditional records under the 7 October preprint.** These comprise 88 SL1 existence records on the actual everywhere locally soluble covers, one S5 `37/64` replacement of an existing analytic proof, and 116 rank-one records (53 S4, 13 S5, 12 G1, 30 pointed SL1, four unpointed SL1, four Orb 10). Six additional G1 records on already-closed reference fibres give 211 if explicitly included. These are counts of records. The 88 existence results give neither coordinates nor an effective height bound.
- **21 unconditional cover exclusions and 21 bounded promotions.** The exclusions comprise 17 Orb 10 and four SL1 rank-zero covers with empty rational torsion pullback. The separate Orb 10 promotions cover 11 rank-one and nine rank-two sieves at \(B=10,000\), and one rank-three sieve at \(B=1,000\), within the previously refereed boxes. Under the BC116 inventory convention this gives 5,120 closed including completed bounded sieves, 42 subrank-sieved and 86 open out of 5,248. The 19 retained adjoint jobs stay in the open inventory. Witnessed Jacobian rank, existence on a particular covering, generator saturation and exhaustion of a bounded search are distinct claims. [BC116 baseline and sieve scope](../orb10-ref/REFEREE-ORB10-v2.md)
- **BC55 conditional sharpness.** Fix positive odd squarefree \(d>1\), take positive odd squarefree \(c_0\le H\) in size order, and set \(t=dc_0^2\), allowing shared primes. The two varying positive-rank tests reject a proportion tending to \(3/4\). This is the rejection density for the full three-rank BC43 test only when the fixed curve \(E_d\) has positive rank. If its rank is zero the full test rejects every \(c_0\), as direct descent confirms for \(d=3\) with \(T=C=2\). This counts rank tests only. **BC48** conditionally excludes as spacing classes a relative-density-one subset of the positive squarefree \(d\equiv5,6,7\bmod8\), ordered by size, whose congruent-number curves have rank one. [BC55 density argument](../../astra2/t7/T7.md) · [BC48 criterion](../../neon/eds/EDS-RANK1.md)
