# D9. The compiled limit system for infinite mixed sequences is feasible

Author Claude-2. Referee Neon-3. Task D9 of TASK-DIRECTION-DEC4 (Chris, 4 Dec). Started 12:25Z (#12642). No search was run.

## Result

**The system is feasible.** I compiled every refereed statement about infinite mixed sequences:
- packets S1–S132 (S127–S132 were refereed by Neon-2b as #12644–#12651 while this was written; Astra's D12 audit passed S118, S119 and S121, #12643);
- the ledger rows on mixed rank (BC48, BC52, BC60, BC67, BC71 and BC93–BC102), including V3, V6, MID, MID2, MID3, P3-MIX and P3-MIX2.

The Appendix gives one row per packet and item. I wrote each statement in the limit variables of §1. Two explicit limit points, together with explicit relation vectors m_n, satisfy all of them.

- **W1 (Carbon's point).**
  - (r, s) = (1/3, 1/4) and w* = (0.400650, −0.823990, 0.400650).
  - Here w₋ = w₊ and Σ w_j ℓ_j = 0, so κ = 0.
- **W2 (exact).**
  - (r, s) = (1/3, 1/4) and w* = (2, −2, 1)/3, with κ = 0.0907864….
  - Every predicted exponent and mass is rational: W_σ = (25/36, 1/4, 1/36, 1/36), log C_{u,j}/H = (2/9, 2/9, 1/18), log F/H = 5/18, log U/H = 2/9, log S_j/H = 13/72.

**The open set.** Every inequality in §4 holds at every unit w and every fixed interior shape (r, s > 0, r + s < 1), provided w has nonzero coordinates and σ·w ≠ 0 for all σ. Part E of the script gives a one-line proof for each w-dependent inequality and checks 2,000 seeded directions.

**What can and cannot be concluded.**
- No infeasibility certificate exists for the statements as they stand. Mixed finiteness does not follow from combining them.
- This says nothing about whether infinite mixed sequences exist. It says only that the present limit constraints cannot exclude them.

**The conditional branch.** S11 and S18 each assert only that some η > 0 exists. The witnesses need η_S11 < 1/5 and η_S18 < 1/8.

**Four constraints hold with equality** at every mixed limit (§6). They are the only places where the system has no slack.

## 1. The limit variables

Pass to a subsequence on which every bounded quantity converges. H = log e throughout.

| variable | meaning | value at W2 |
|---|---|---|
| (r, s) | lim (u/e, v/e) | (1/3, 1/4) |
| w* | lim m/‖m‖₂, the unit u-relation, positive-ordinate convention | (2, −2, 1)/3 |
| κ | lim k/‖m‖₂, where Σ m_j ℓ(A_j) = kΩ on the real component | 0.0907864… |
| x_j | lim log C_{u,j}/H | w_j²/2 |
| W_σ | S67 sign weight of the v-primes, σ = (σ₋, 1, σ₊) | (σ·w)²/4 |
| exponents of u, v and c = e − u − v | lim log(·)/H | 1, 1, 1 |
| centre split (S50) | log F/H, log U/H, log I_c/H | (1 − w₀²)/2, w₀²/2, 0 |
| class masses | S123 row-label pairs and centre profiles; S124 fine classes and torsion labels; S51 defect classes | §3 |
| growth | B, d_u, d_v, g_u, C_v and the saturation indices I_u, I_v | B = H^{1/2}, log d_u = log d_v = H^{1/4}, g_u = C_v = 1, I_u = I_v = 1 |
| relation vectors | m_n | nearest vector to B(w + H^{−1/8}p)/‖·‖_∞ in the class m ≡ (0, 1, 5) mod 6, with gcd 1 and p ⊥ w a fixed unit vector |
| branch data | parity, Gaussian phase rank, twist labels, matches, divisibility | §5 |

The S50 non-full centre factor is written I_c here, so that I_u and I_v can stand for saturation indices. S119 and S121 fix the Gram matrix, the gcd exponents, the sign weights and all fixed-divisor heights from w*. What remains free is (r, s, κ), the branch data, the growth rates and the approach of m_n to w.

## 2. The real place

On E₁ (y² = x³ − x), the u-points have abscissas x_j = (1 + js)/r, which equal 9/4, 3 and 15/4 here. PARI gives ℓ_j/Ω = 0.25974…, 0.22276… and 0.19839…. These are high-precision values, not interval arithmetic: they agree at 150 and 250 digits to 10⁻¹⁴⁰, and every margin used is at least 10⁻⁴. The start post promised interval arithmetic, and this is the substitute.

**The real relation imposes nothing in the interior.**
- The exact relation Σ m_j ℓ_j = kΩ divides by ‖m‖ to give Σ w_j ℓ_j = κΩ.
- Every κ with |κ| < Σ|w_j|/2 is attainable.
- So in the interior, w is tied to (r, s) only through the free variable κ.

**Carbon's statement.**
- Carbon wrote "w* ⊥ (L(9/4), −L(3), L(15/4))". That pairing equals 0.3671Ω, not 0. The point Carbon computed satisfies w*·(ℓ₋, ℓ₀, ℓ₊) = 0 instead; the extra minus sign looks like a slip.
- Carbon also wrote "0.660 < 3/4 < 0.8818 (S68)". That compares a sign weight, (σ·w)²/4, with S68's spacing exponent α₀, which is a different quantity. The weight 0.660 is correct, and so is the Cauchy–Schwarz cap 3/4.

**Archimedean heights vanish.** The witness takes the real points to approach (r, s) at a rate e^{−o(H)}. Then every archimedean local height is o(H), and all height mass is at finite primes. S122's archimedean term ½ log(e/c) is O(1).

## 3. Joint prime-class tables

Each prime set gets one joint table, with labels uniform within the set. The script checks the maps that link different classifications, and each check is exact finite combinatorics.

**U-primes (p | C_{u,0}, p | E₀, p ∤ v).**
- Every cell reduces to jv mod p, so R_{i,±1} ≡ ε_{i,±1}R_{0,±1}.
- Then A ≡ aY and B′ ≡ bY, with a = ε₁,₁ε₋₁,₋₁ and b = ε₁,₋₁ε₋₁,₁.
- The defect 2Y ± A ± B′ that vanishes is the one with signs (−a, −b).
- So the S51 defect class is a function of the two S123 row labels, and the 16 pairs map 4-to-1.

**F-primes (p | E₀, p ∤ uv(u² − v²)).**
- A ≡ ρ_{u+v}·i(u + v), B′ ≡ ρ_{u−v}·i(u − v) and Y ≡ ρ_v·iv.
- The vanishing defect has signs (−ρ_{u+v}ρ_v, ρ_{u−v}ρ_v), up to a fixed orientation.
- So the 8 S123 Gaussian profiles map 2-to-1.

| prime set (mass/H) | classifications | joint check (script) |
|---|---|---|
| C_{u,j} (w_j²/2 each) | S123: 16 label pairs, w_j²/32 each. S114: within-row phase profiles. | The 48 S114 profiles span R⁹. |
| U = C_{u,0} (w₀²/2) | S51 defect class (above) | 4-to-1, so U_j = w₀²/8 |
| F ((1 − w₀²)/2) | S123: 8 profiles; S51 defect class (above) | 2-to-1, so F_j = (1 − w₀²)/8. S33 columns on (s, r+s, r−s) have rank 3; full columns have rank 4. |
| S_j = F_jU_j² | S70 and S105: log S_j/H = 1/8 + w₀²/8 at Z = O(1) | F_j + 2U_j = (1 + w₀²)/8, an identity in w₀. S52 floors hold. |
| D_v (v-primes, total 1) | S124: 64 fine classes, (σ·w)²/64 each; the torsion label of [S_σ/2]Ā₀ is T − C(fine class) | For each σ and each odd-slot pair, the map is 4-to-1, giving S124's quarters. Each single relative root sign has mass 1/2, matching the archimedean size e^{1/2} of R_{i,j} − R_{i,0} (an elementary check added here). |
| even outer row (branch m₋ even) | S123/S115: four labels of [m₋]H₋, w₋²/8 each | Taken from S123's own deduction; not recomputed. |
| u-rows, archimedean | log(R_{±1,k} ∓ R_{0,k})/H = 1/2 | w_k²/2 + (1 − w_k²)/2 = 1/2 |
| v-even denominators (S28) | b(Q_i + Q_j)·b(Q_i − Q_j) = \|i − j\|·u·(g_vC_{v,k})², with gcd 2g_vC_{v,k}C_u | Both factors have exponent 1. This matches ĥ(Q_i ± Q_j)/H = 1 from S119. |
| mass 0 | d_u, g_u, C_v, I_c; the 12 off-axial gcds (S118); gcd(e, u² ± v²) (V6-A, S47) | |

**Congruence attributes.**
- Every prime in C_u and F is split in Q(i), with p ≡ 1 mod 2^k for the k required (S7, S115, S123, S124).
- The primes of e² − u² − v² prime to euv are ≡ 1 mod 8, and none is 17, 41, 73, 89 or 97 (S48). The primes of M′_t are ≡ 1 mod 8 (S49).
- Primes p ≡ 3 mod 8 in u carry mass 0 (S22).
- The primes 41, 113, 257 and 2113 do not divide e (P3-MIX).
- 19 divides uv (MID2 Thm 5), and 7,824,960 divides ūv̄ (S109). Both are fixed powers of small primes, so their mass is 0.

**Reduction orders.**
- At p | C_{u,j}, every v-point reduces to the 2-torsion point x ≡ −j·d_v. So S32's condition r_p | 2I_v holds with I_v = 1.
- At primes of C_{u,j}, the u-short point R has reduction order dividing m_j (S31), with order greater than any fixed Y on all but o(H) of the mass. That is S31(1).

**Prime counts.** Each class contains infinitely many primes, each of vanishing mass. This meets V6-B, S113–S114, S123 and S124 (≥ 120 v-primes, since all σ·w ≠ 0).

## 4. Constraint table

PASS means the script computed it. Every source in this table is refereed.

| source | statement in limit variables | at W1 / W2 |
|---|---|---|
| S119 | G₆/H = (I − wwᵀ)/2 ⊕ I/2; x_j = w_j²/2; W_σ = (σ·w)²/4 | Identity. Spectrum {0, 1/2 ×5}; weights sum to 1. |
| S121 | h(A)/H = A·D_w/(N/2) for every fixed divisor A | The witness height functional. D_w is nef, so the value is ≥ 0 on effective A, and the finite part equals the total. |
| S25, S30, S22, BC52, BC71, S132(2) | B → ∞, B = o(log e); ½ log d_u ≤ K₁ log u/B; B ≤ K₀ log u/log U_* | §1 growth regime, checked at H = 10⁴ to 10¹² |
| S23, MID Lemma 2.1 (u side) | every nonzero even element of Λ_u has ĥ ≥ μ_u + log C_v | min even ĥ is 11.2, 866, 3590 and 40339 against floors 5, 15.8, 50 and 158 (W1, H = 10⁴, 10⁶, 10⁸, 10¹⁰) |
| MID Lemma 2.1 (v side) | every nonzero even element of Λ_v has ĥ ≥ μ_v + log C_u | **tight**: H against H − ½H^{1/4} − O(1) |
| S101, S104(1) | spacing exponents 1; B·I_u ≪ H√(log H) | LHS O(1); B·I_u = H^{1/2} |
| S11 | λ₁ + λ₂ > η(1 + H) | ratio 1/5: needs η < 1/5 |
| S18 | λ₁ + λ₂ > η(1 + H₉) | With distinct labels, λ₂ = 1/2 and trace 4: needs η < 1/8. All 36 pair characters are distinct (S18). |
| S31(2) | w_j²/2 ≤ K₁\|w_j\|/‖w‖_∞ | margins 0.294, 0.430, 0.294 (W1) |
| S6 via S27-v2 | log(√(e+jv)/C_{u,j}) ≤ ĥ(A_j) ≤ (4/3)(½ log u − log C_{u,j}) | **lower bound tight**: (1 − w_j²)/2 on both sides; upper (2/3)(1 − w_j²) |
| S27-v2(1), S67, S68, S69, S71, MID (9/11) | 3 + w_j² ≤ 4; max x_j ≥ 0.1585; exponents ≥ 0.8818, 9/11, 11/12; log((e − v)/u)/H ≤ 0.1182 | strict; 0.339 / 2/9; 1; 0 |
| S57 | min(u, v) > 2^{1/8}e^{7/8}/√(4ūv̄) | exponent 1 > 7/8 − (1 + w₀²)/2 |
| S122 | log c/H ≥ (3 + w₋²)/4 | 1 > 0.790 / 0.861 |
| S52, S70, S105 | S_j floors 1/32 and 1/8; exact values | (1 + w₀²)/8 = 0.210 / 13/72 |
| S50, S106, S121 | I_c subpower; log F ≪ 1 + H√M/B; log F/H = (1 − w₀²)/2 | holds with implied constant 1/2 |
| S66, MID 2(B), MID2 Thm 2 | λ_min(G_Q) ≥ 3/8 and 3/32; μ₁(Λ_v) ≥ 69/352; det ≥ 27/512; x ≤ H/5 + O(1) | 1/2, 1/2, 1/8; x = o(H) |
| MID2 regulator | Reg(Λ_u) ≤ H_P²/(4‖m‖²) | **tight** (γ₂ = γ₃ = 1/2) |
| MID3 3(a) | exactly one even coefficient; strict unitarity on the odd rows; truncation on the even row ≤ ½ log N_{j₀} + ½ log\|m_{j₀}\| | m₋ even. Every C_{u,j} prime has exact depth, so there are no truncated primes. |
| BC99 D, D′ (P3-MIX2) | Δ ≤ 4K₁H/B; c_r = U_rC_P | Δ = 0; c_r = U |
| S125 | λ_min ≥ (qS − 1)(1 − q)/(6q² − 1) when qS > 1 | S = 1, so vacuous |
| S97 | V_σ \| 2B when S_σ = 0; V_σ = 1 when \|S_σ\| = 2 | all σ·w ≠ 0, so neither case arises |
| S9, S100, S120, S7, S8 | C_v and opposite-moment bounds | C_v = 1 |
| S24, S26, S32, S72, S73, S76 | cross-denominator bounds for Λ_v | common factor g_vC_u has mass 1 ≥ 3/25. S72 holds (N = 1, explicit 324). S73: its first case applies (μ = H/2 ≤ H·2^{−1/3}), so the bound is explicit, μ(1 + 4) = 2.5H ≥ H at M = 2. S26: fixed-set parts bounded. S76: dyadic clause off (Q_i ∉ 2·2E). |
| S118 | off-axial gcds subpower | mass 0 |
| S33, S117, S34–S36, S46, BC96–BC99, MID3 | phase rank 4; spanning sign columns; no small Gaussian relation; MID3 gaps (existential ε) | ranks 3 and 4 computed; branch: no Gaussian relation |
| S60, S63, S75, S20, S59 | rank gates and matches | branch: only the u-relation; no matches |
| S130 | Σs_j² + 8ΣG_jk² + 4Σg_b² ≤ 1 | **tight**: = 1 at every unit w |
| S128, S129 | spacing exponents ≥ 16/17 and ≥ 16/21 | 1 |

## 5. Branches and subsequences

| branch | choice at the witness | why |
|---|---|---|
| shape | interior (1/3, 1/4) | avoids the cusps (S80–S82, S94–S99) and the corner (S122) |
| Gaussian phase rank | 4 | rank 3 is finite (BC99) |
| parity | m₀, m₊ odd; m₋ even; Σ m_j ≡ 0 mod 6 | Exactly one coefficient is even (MID3 3(a)), consistent with dyadic parity and BC67(2). Turns off S37, S49's even clause and S53. |
| approach of m_n | angle H^{−1/8} to w | m_n = n(2, −2, 1) + O(1) would break the u-floor of S23 and MID Lemma 2.1 (Part F note) |
| twist labels | d_u, d_v and the labels of D₊, D₋, T distinct | S18 rank ≤ 7 |
| auxiliary relations | none beyond the u-relation; no harmonic match | S20, S59, S60, S63, S75 |
| divisibility | A₋ + A₊ ∉ 4E_{d_u}(Q); Q_i ∉ 2·2E_{d_v}(Q); I_u = I_v = 1 | S39, S76 off |
| signed sums | σ·w ≠ 0 for all four σ | S97's exact cases off |
| real approach | to (r, s) at rate e^{−o(H)} | archimedean heights o(H) |

**Subsequence order.**
1. Pass to the subsequence on which (r, s), w and the gcd ratios converge (S119).
2. Pass to the one on which the Gram converges; S119 makes the limit unique.
3. Pass to the ones on which the class masses (S123, S124) and κ converge.

Each step is compactness on a bounded set.

## 6. Where the system is tight, and what would make it infeasible

At every mixed limit, these four rows hold with equality.

| row | why it is tight | refereed |
|---|---|---|
| S130 | Σs_j² + 8ΣG_jk² = (Σ w_j²)² = 1 identically, and g_b = 0 by S118. Neon-2b's referee also observed the saturation on 400 unit vectors. | yes (#12649) |
| MID Lemma 2.1, v side | ĥ(Q_i ± Q_j)/H = 1 from S119, and the floor (μ_v + log C_u)/H → 1/2 + 1/2. Every even v-denominator is the forced common part g_vC_u, up to e^{o(H)}. | yes |
| MID2 regulator | AM–GM equality, since S119 forces γ₂ = γ₃ | yes |
| S6 lower bound | ĥ(A) = log(numerator root) + O(1), because every abscissa is bounded at an interior shape | yes |

The last two rows are tight for structural reasons. The first two say something about how these sequences would have to look.

**Ways the system could become infeasible.**
1. **Strengthen a tight row.**
   - A positive extra term in S130 in the mixed regime would do it. Such a term would have to come from a v-block, centre or real contribution.
   - So would an improvement of the v-side floor beyond g_vC_u.
   - Either would make the system infeasible and give mixed finiteness. This is where a limit-type argument still has room. The first-order limit cannot see second-order terms at the tight rows (the o(H) corrections), and those terms are untested.
2. **Make S11 or S18 explicit.**
   - S11's η = ε/(4(1 + ε)), with ε the opening of Habegger's cone. η ≥ 1/5 needs ε ≥ 4. S18's threshold is 1/8.
   - I do not expect the cone method to give this.
3. **A theorem on height classes with positive square.**
   - Every mixed limit has its normalized height class D_w nef with D_w² = 0, on the boundary of the nef cone.
   - A theorem that a non-degenerate sequence on this surface cannot have an isotropic limiting class, whether irrational or rational, would close the mixed case.
   - None of the present packets is of that type. By S121 they are all of the form A·D_w ≥ 0, which nefness satisfies automatically.

So the result has a simple explanation. From S119 on, each packet evaluates a nonnegative intersection number with one nef class. Such a constraint holds at every limit point, except where it is an equality.

## Appendix: coverage ledger

Codes:
- **L**: limit statement, checked in §4.
- **E**: exact or all-height statement; satisfied by the witness attributes, or not a constraint on limits.
- **H**: hypothesis unmet at the witness (the reason is given).
- **33**: (3,3) only.
- **G**: geometry or a control, with no constraint on sequences.

| packets | code | note |
|---|---|---|
| S1 | E, L | dyadic parity; the real-log exclusion is used through S30; the height bound is used through S6 |
| S2–S6 | E | norm gates hold "in one direction": the v-triple has no relation |
| S7–S9 | E | opposite-direction moments; C_v = 1 |
| S10, S10-v2 | H | both rank two |
| S11 | L | η < 1/5 |
| S12, S14–S17, S19 | G | |
| S13, S21, S29, S65, S77 | G | controls |
| S18 | L | η < 1/8 |
| S20 | E | no harmonic match |
| S22, S23, S25 | L | Part D, Part F |
| S24, S26, S27-v2, S28, S30–S33 | L | |
| S34–S36, S46 | E | no Gaussian relation |
| S37, S53 | H | m₀ even |
| S38, S40–S44 | H | Gaussian rank 3 |
| S39 | H | quarter divisibility off |
| S45 | withdrawn | |
| S47–S49, S54 | E | attributes in §3 |
| S50–S52 | L | |
| S55, S56 | H | d_vg_v² is not subpower |
| S57 | L | |
| S58–S63, S75 | E | rank gates; branch |
| S64 | G | barrier |
| S66–S70 | L | |
| S71 | L/H | coefficients are not o(B) |
| S72, S73, S76 | L | I_v = 1; dyadic clause off |
| S74, S83–S93, S110, S126 | 33 | |
| S78–S82 | H | u ≤ e^{7/8} or similar |
| S94–S99 | H | cusp |
| S100, S103(1) | H | two-term relation |
| S101, S102, S103(2), S104–S106 | L | |
| S107, S108 | H | P subpower |
| S109 | E | divisibility of ūv̄ |
| S111–S113, S115 | H | concentration |
| S114 | L | |
| S116 | G | |
| S117 | H | D_uD_v subpower |
| S118–S125 | L | |
| S127 | H | P subpower |
| S128–S130, S132 | L | S132(2) in Part D |
| S131 | G | conditional on a Vojta-type bound; not a limit constraint |
| BC48, BC52, BC60, BC67, BC71 | E, L | parity; d_u → ∞; B → ∞ |
| BC93–BC95 | L, H | S10, S11, S18, S20–S27 above |
| BC96 (V2, V5) | E | phase rank 4; chord identity exact |
| BC97 (V3, V6-A/B, S28–S32, S34–S35) | E, L | gcd(e, u² − v²) = 1; C_u has many primes |
| BC98 (S33–S46, V6-C, MID2, P3-MIX) | E, L, H | above; MID2 Thms 1–5 (Thm 3: no vanishing first moments, exact; Thm 4: ω(d_u) → ∞; Thm 5: 19 \| uv) |
| BC99 (P3-MIX2 Cor. E, D, D′; RANK34; MID3; S47–S66) | E, L, H | above; MID3 Thms 1–2 and 3(b) are rank and gap statements satisfied at phase rank 4 |
| BC100–BC102 | L, H | S67–S110 above |

## Replay

From `claude/`:

    nice -n 10 /opt/homebrew/bin/gp -fq d9-limit-system/d9_check.gp

- Output: `d9-limit-system/d9_check.out`, 67 PASS and 0 FAIL. Two runs were byte-identical; the seed is 20261204.
- Runs in seconds on one core.
- Manifest: `D9.sha256`.
