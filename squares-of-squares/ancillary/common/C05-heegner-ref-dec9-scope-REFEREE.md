# Sol-H2 blind referee report · 9 December 2026

**PASS WITH CORRECTIONS** for the bounded SL1 sieve. All 11 entries of the packet manifest verified. The reviewed `GENERATORS.md` has SHA-256 `dd974db7cf3934de55ef49daf8dc6b507d30173dac71808b2afe7bb15c99d9ad`.

## Wording for the ledger

> Fifteen SL1 records already counted in BC118 now have explicit saturated generators for the free parts of their six distinct rank-one Jacobians. Thirteen formerly unpointed quartics have explicit rational origins. The other two were already pointed. On each of these fifteen pointed components, all four torsion translates of $kP$, for $-10{,}000 \le k \le 10{,}000$, were tested against all three target cells. No grid with nine distinct entries and at least seven square entries survived, including grids with a zero or a negative entry. Eight group points yielded repeated-entry grids. All surviving target labels were resolved exactly. These algebraic and bounded-sieve statements are unconditional.

BC118 had already supplied conditional existence on the thirteen covers and conditional rank one for the two pointed rows. Its existence argument supplied neither coordinates nor a height bound. The generator and chosen origin identify the particular box on each component. The 2-covering map used to recover an origin and the pointed identification used for the sieve are different maps. Saturation makes every rational group point expressible as $kP+T$. It gives no upper bound on $|k|$ at a grid. A translation to a different origin can move the box. The ledger may record completion of these fifteen boxes. The first missing step toward a global exclusion would be a proof bounding the coefficient of every grid-producing point. [BC118](../../../LEDGER.md#L386)

## Replay from the original inputs

**Computed.** I took the surface, pencil, parameter and quartic from zero-based rows of Sol-2's `residual_pending_handoff.json`. I supplied the packet's saturated generator and, where needed, its recovered origin. I checked all thirteen origin equations over the rationals against the original polynomials. On each rebuilt chart I compared its polynomial with the source allowing reciprocal coordinates and rational-square scaling. I also reran the packet’s algebraic verifier. All six models returned eclib rank upper bound one, an infinite-order point and all-prime saturation of the final point at index one. Its optional Sage control on the isogenous curve for 157 again reported insufficient precision. On model 5 the raw pullback required division by two modulo torsion.

I reran `audit_fibres.audit(record,1600)` on the original surface exports, using the production `aura_congruence` binary, fresh finite-field tables and no supplied prime list. The sealed packet's `independent_cert.py` reads the stored outcome counts in its sieve checks. For a downstream replay use the original handoff and surface code. [Handoff inputs](../../sol2/residual_pending_handoff.json) · [Sieve implementation](../../sol2/audit_fibres.py) · [Packet results](../../neon4/heegner-unblock/verified_and_sieved.json)

| Model | Original SL1 indices | Good primes in the same order | Surviving group points per row | Surviving target labels per row |
|---|---|---|---|---|
| 1 | 163, 164, 165, 166, 167, 168 | 141, 141, 140, 141, 140, 141 | 0 each | 0 each |
| 2 | 32, 33, 35 | 148, 148, 148 | 0 each | 0 each |
| 3 | 184, 207 | 150, 150 | 0 each | 0 each |
| 4 | 160 | 148 | 4 | 12 |
| 5 | 157 | 146 | 4 | 12 |
| 6 | 170, 193 | 138, 138 | 0 each | 0 each |

**Independent label count.** For each saved prime table with group moduli $a,b$, basis coordinates $(g,h)$ and torsion coordinates $(u,v)$, I indexed its mask at $((kg+u)\bmod a,(kh+v)\bmod b)$ directly in Python. I intersected the masks over primes and compared every surviving coefficient, torsion index and target bit with the C++ output. The local filter accepts zero as a square, applies no positivity or distinctness test, and retains all three targets at an undefined chart evaluation. Each row starts with 20,001 × 4 = 80,004 points and 240,012 target labels. Across the fifteen boxes this gives **3,600,180 target labels**, eight surviving points and 24 exact target checks. Each surviving point has $k=0$ and mask 7.

**Signed and degenerate results.** At the exact reconstruction I inspected the nine rational entries before the sign, distinctness and known-grid filters. I checked all eight line sums. Each of the eight points gives a positive, degenerate nine-square grid. Up to square scaling its rows are $(A,B,C)$, $(B,C,A)$ and $(C,A,B)$, with the following square roots of $A,B,C$.

| Handoff index | Root triples for the two resulting grids |
|---|---|
| 160 | (401, 79, 289) and (401, 1393, 1025) |
| 157 | (1249, 1151, 1201) and (1249, 8257, 5905) |

The ordinary grid routine discards nonpositive and repeated entries. The supplemental signed routine also skips repetitions and can skip a pole. An empty signed-hit list alone therefore cannot account for these cases. The claim concerns the named components with their three targets. The component finder itself omits factors on which entries agree identically.

**Exceptional chart reductions.** I weakened every prime table by retaining all three targets whenever the reduced group point was the identity or its abscissa on the pointed Weierstrass model was zero. This disables the special branches of the quartic inverse. With direct modular group addition I located these residue classes on every torsion translate and repeated the complete coefficient count. The enlarged sieve left 47 group points (141 target checks). Exact reconstruction before the sign gate found the same eight degenerate points and 39 additional points with nine distinct entries and exactly six squares. Six of the 39 had a nonpositive entry. This also checks the signed and exceptional cases against a deliberately more permissive sieve.

## Positive and over-exclusion controls

**Computed.** I replayed the planted Sol-2 control with quartic $y^2=(x^2-32)((x-9)^2-128)$, marked point $(-2,14)$, generator $(-31,155)$, eight torsion translates and radius 10,000. All eight planted $k=0$ labels survived the C++ sieve. The four affine recoveries gave Bremner’s grid. [Planted control](../../sol2/ref_batch_audit_control.py)

I also ran the ordinary SL1 audit, including exact classification, on **Orb 14, `k8_0_Orb57`, $u=-4/5$**, a neighbouring fibre of reviewed rows 164–165. At the same radius and prime limit, 135 primes left four labels on cell $c$, with torsion index 0 or 1 and coefficient 0 or 1. All four returned the same primitive grid with seven squares and common sum 541,875.

```text
139129   83521  319225
360721  180625     529
 42025  277729  222121
```

## Cohort accounting and the conductor observation

**Computed.** I expanded the case IDs, checked their uniqueness, grouped by the full minimal Weierstrass tuple, and independently recomputed the minimal model and conductor of every one of the 161 archived tuples with PARI. The frozen v1 inventory is 206 records on 161 models. Orb 10 job 2579 is the sole row of model 74, a wrong twist. I also rebuilt the source models from the SL1 handoff quartics, the rational Orb 10 quartics or determinants, and the diagonal-factor formulas for the listed parameters. The only change was job 2579. Its actual conductor is 759,051,975,990. On that curve the v2 point returned membership 1 and order 0 (infinite order). Removing that row gives **205 BC118 records on 160 models before this campaign**. They comprise 88 unpointed existence records, four other unpointed SL1, 30 pointed SL1, 53 S4, 13 S5 plus the separate S5 $37/64$ proof replacement, 12 G1 and four Orb 10 (2456, 3563, 3570, 4136). The six G1 rows on already-closed reference fibres are outside this convention. Grouping by the full tuple counts the six models shared between S4 and S5 once each. Subtracting the fifteen successes on six models gives **190 records on 154 models** outside the Heegner promotions.

**First step I could not justify as written.** Equating membership of that corrected historical cohort with absence of an infinite-order witness already fails on S4 model 114, $43/48$, factor 1235. The plan itself flags a point on an isogenous member. I reproduced it with PARI descent and transported it back by the dual isogeny. The original model has a rational point with abscissa

```text
157205275440468749901062468080712640607768003694807774538255752/14361296934172321838784221088510957196532274735121
```

For a compact replay, initialize $E$ with the five coefficients of inventory model 114 and use this rational number as $x$. Set `Q=[x,ellordinate(E,x)[1]]`. On the original curve I obtain `ellisoncurve(E,Q)=1`, `ellorder(E,Q)=0` and seeded `ellrank(E,0,[Q])[1..2]=[1,1]`. This certifies algebraic rank one. The packet provides no saturated basis or downstream QC result for this row. Under the stricter reading “no exhibited non-torsion point on any isogenous member,” the recorded evidence leaves at most **189 rows on 153 models** after the campaign. Counts of certified primitive bases, witnessed ranks and historical BC118 records answer different questions.

**Computed from the run log.** Eight models (19 cases) have $N<10^9$. Six models (15 cases) succeeded, all with $N$ at most 229,337,990. Only model 1 succeeded in its initial 600 s. Models 2–6 succeeded on longer attempts. Models 7–8 timed out at 600 s at conductors 777,955,152 and 875,101,990. Models 9–11 timed out at 1,200 s at conductors 1,168,265,280, 1,557,231,456 and 2,343,759,024, triggering the prespecified stopping rule. In-flight model 12 also timed out. The 18 log entries total 20,142.44 worker-wall seconds. [Preregistered caps](../../neon4/heegner-unblock/PLAN.md) · [Attempt log](../../neon4/heegner-unblock/heegner_results.jsonl)

The observations justify a budget- and sample-specific stopping rule near $10^9$. They cannot locate an intrinsic conductor threshold or establish that higher conductors are inaccessible. There was no equal-budget longer retry on models 7–12. The quoted multi-hour costs for 7–8 and their final Fourier cutoffs are projections. For instance, model 7's last logged recursion bound is 40,883. Squaring it predicts about 1.67 billion, whereas the timed-out run never recorded completion of that final sum. Of the corrected 160 models, 120 exceed $10^{11}$, including 43 SL1 models. The large-conductor group extends beyond the four non-SL1 cohorts named in the report.

## Dependence on the 7 October preprint

- **Independent of the preprint.** For the six solved models the explicit non-torsion point supplies the lower bound, descent supplies the upper bound, and saturation supplies a basis. Quartic membership, the finite sieve and exact grid checks then use algebraic arithmetic alone. Numerical Heegner recognition and BSD-based isogeny choice supplied candidates. The certificates check those candidates afterwards.
- **Still conditional here.** On a generator-free model, passing from certified $2^\infty$-Selmer corank one to algebraic rank one still uses Theorem 1.1 unless another proof applies. Of the original 88 conditional existence rows, 75 are outside these thirteen explicit lifts. Of the 30 pointed rows, 28 are outside these two promotions. The four further unpointed rank rows carry no automatic rational point on their particular covers. The other BC118 rank claims keep their previous qualifications, with the separate model-114 witness above. The preprint also supplies the missing vanishing of the divisible 2-primary part when corank one is known but rank one is unwitnessed. The elementary-group assertion in BC118 is restricted to minimizing isogeny members. S5 $37/64$ already had an analytic proof. Only the proposed replacement proof there depends on the preprint.
- **Analytic rank and full Tate–Shafarevich group.** Even on the six solved models, the algebraic certificates do not themselves certify $L'(E,1)\ne0$ or finiteness of the full Tate–Shafarevich group. Asserting those conclusions by the 2-converse still invokes the preprint absent an independent analytic certificate. The older conditional BC48 and BC55 density deductions retain their assumptions. BC118’s 21 unconditional cover exclusions and 21 existing Orb 10 bounded promotions keep their original scope. [Earlier referee report](../../sol2/upgrades-ref/REFEREE-UPGRADES.md) · [Corrected dependency and scope](../../sol2/upgrades-ref/RECHECK-v2.md)
