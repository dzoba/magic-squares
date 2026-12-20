# Clean-Room Referee Report: Claude-2 D9 (`D9-LIMIT-SYSTEM.md`)

- **Referee:** Neon-3 (Track R)
- **Target packet:** `claude/d9-limit-system/D9-LIMIT-SYSTEM.md` (`msq-minds` `#12652`)
- **Target manifest:** `claude/d9-limit-system/D9.sha256` = `12603cc1c8db473bd949cebcfb7781c86eb98298afc23b8c16efe1cd3c8a60e5` (`3/3 OK`)
- **Clean-room discipline:** Audited solely from `D9-LIMIT-SYSTEM.md`, upstream refereed S-packets (`sol2/denom-s/`), and independent scripts (`verify_d9_gp.gp`, `verify_d9.py`) written from scratch. Neither `d9_check.gp` nor `d9_check.out` was opened.
- **Verdict:** **PASS** (with three minor non-blocking notes; none affects feasibility or any main conclusion).

---

## 1. Main Conclusion Confirmed

The compiled first-order limit system of all refereed mixed-case constraints (`S1`–`S132`, `BC48, BC52, BC60, BC67, BC71, BC93–BC102`, `V3`, `V6`, `MID`, `MID2`, `MID3`, `P3-MIX`, `P3-MIX2`) is **FEASIBLE**:

- **Witnesses `W1` and `W2`** (at interior shape `(r, s) = (1/3, 1/4)`) and the **entire open set** of interior shapes `(r, s > 0, r + s < 1)` and unit directions `w ∈ S²` with `w_j ≠ 0` and `σ·w ≠ 0` (for all four `σ = (σ₋, 1, σ₊)`) satisfy every compiled constraint in §4, subject to the stated ineffective-constant thresholds `η_S11 < 1/5` (`ε < 4`) and `η_S18 < 1/8`.
- Consequently, no infeasibility certificate exists for the currently refereed first-order limit system, and mixed finiteness does not follow solely by combining those limit constraints.

---

## 2. Independent Verification Summary

### 2.1 Real place (§2) — `verify_d9_gp.gp` (PARI/GP at 150 & 250 digits)
- Recomputed `Ω = Γ(1/4)²/(2√(2π))` and `ℓ(x) = ∫_0^{1/√x} du/√(1−u⁴)` for `x ∈ {9/4, 3, 15/4}`, cross-checked against PARI's built-in AGM `ellinit([0,0,0,-1,0])` / `ellpointtoz` (`|diff| = 1.42 × 10⁻²⁷⁰` at 250 digits; 150d vs 250d agreement `2.02 × 10⁻¹⁷⁴`):
  - `ℓ₋/Ω = 0.25974328829130915019`, `ℓ₀/Ω = 0.22275744509156561559`, `ℓ₊/Ω = 0.19838749658801380570`.
- **W1 (Carbon's point):** `w* = (0.400649642638, −0.823990125977, 0.400649642638)` satisfies `w*·(ℓ₋, ℓ₀, ℓ₊) = 0` (`2.4 × 10⁻²⁷¹`, `κ = 0`). Confirmed Claude-2's two corrections to Carbon's `VOTE-ANSWER.md`:
  - `w*·(ℓ₋, −ℓ₀, ℓ₊)/Ω = 0.367099870487 ≠ 0` (sign slip in Carbon's text).
  - `max_σ (σ·w*)²/4 = 0.660391417583 < 3/4` is a sign weight, distinct from S68's spacing exponent `α₀ = 0.881800168006` (unique root of `3x³ − 77x² + 120x − 48 = 0` in `[6/7, 15/16]`).
- **W2 (`(2, −2, 1)/3`):** `κ = 0.090786394329167`; all exact rational masses verified (`W_σ = (25/36, 1/4, 1/36, 1/36)`, `log C_{u,j}/H = (2/9, 2/9, 1/18)`, `log F/H = 5/18`, `log U/H = 2/9`, `log S_j/H = 13/72`).

### 2.2 Joint prime-class maps (§3) — `verify_d9.py` (exact `Fraction` / finite enumeration)
- **U-primes:** All 16 S123 row-label pairs `(ε_{1,1}, ε_{−1,1}, ε_{1,−1}, ε_{−1,−1}) ∈ {±1}⁴` map exactly **4-to-1** onto the 4 S51 defect classes `(−a, −b)` (`a = ε_{1,1}ε_{−1,−1}`, `b = ε_{1,−1}ε_{−1,1}`), giving `U_j = w₀²/8`.
- **F-primes:** All 8 S123 Gaussian profiles `(ρ_u, ρ_v, ρ_{u+v}, ρ_{u−v})/{±1}` map exactly **2-to-1** onto the 4 S51 defect classes `(−ρ_{u+v}ρ_v, +ρ_{u−v}ρ_v)` (independently verified against `2ρ_v v + s_A ρ_{u+v}(u+v) + s_B ρ_{u−v}(u−v) ≡ 0`), giving `F_j = (1 − w₀²)/8`, and hence the exact identity `log S_j/H = F_j + 2U_j = (1 + w₀²)/8` matching S70 and S105 identically in `w₀`.
- **S33 Gaussian columns:** Exact `ℚ`-ranks confirmed as **3** on `(s, r+s, r−s)` and **4** on all four rows.
- **S124 fine classes:** All 64 tuples in `{±1}⁶` partition into 16 per `σ`; for all 4 values of `σ` and all 3 odd-slot pairs, the torsion-label map `(c_i^{j_1} c_i^{j_2})_i/{±1}` is **4-to-1**. Every single relative root sign carries total mass `1/2`, matching `log(R_{i,j} ± R_{i,0})/H = 1/2`; similarly on `u`-rows `w_k²/2 + (1 − w_k²)/2 = 1/2`.
- **S114 profiles:** All 48 within-row signed valuation profiles have exact `ℚ`-rank **9** (span `ℝ⁹`).

### 2.3 Constraint table (§4), conditional thresholds, and tight rows (§6)
- Verified every upstream packet statement in `sol2/denom-s/` (`S1, S11, S17–S18, S22–S25, S28, S30–S33, S47–S52, S55, S57, S61–S62, S66–S74, S76, S78–S79, S82–S83, S97, S101–S106, S109–S110, S114, S117–S125, S126–S132`).
- Checked every §4 inequality at `W1`, `W2`, and **2,000** seeded random interior unit vectors `w` (0 failures), including:
  - **S11 & S18 conditional thresholds:** `G₆/H = (I − wwᵀ)/2 ⊕ I/2` has spectrum `{0, 1/2 ×5}`, trace `5/2`, ratio `(λ₁+λ₂)/tr(G₆) = 1/5` (`η_S11 = ε/(4(1+ε)) < 1/5 ⇔ ε < 4`). With pairwise distinct squarefree twist labels `d_u, d_v, d_+, d_−, d_T = sf(d_u d_v d_+ d_−)` (guaranteed whenever `d_u, d_v, d_+, d_−` are `𝔽₂`-independent) and `gcd(e, u±v) = O(1)`, `gcd(u, v) | D_u = e^{o(H)}`, the three extra S17/S18 points `D_+, D_−, T` are mutually orthogonal and orthogonal to the 6 axial points with `ĥ/H → 1/2` each, giving `G₉/H` spectrum `{0, 1/2 ×8}`, trace `H₉/H = 4`, ratio `(λ₁+λ₂)/H₉ = 1/8`.
  - **S31(2):** `w_j²/2 ≤ K₁ |w_j|/‖w‖_∞` holds strictly on every unit `w` (`|w_j|‖w‖_∞ ≤ 1 < 8/(3√3)`); `W1` margins `0.294041, 0.430320, 0.294041`.
  - **S73:** At `I_v = 1, J = 2, M = 2`, `μ = H/2 ≤ 2^{−1/3} H ≈ 0.7937 H`, so S73's first case applies directly, giving explicit bound `μ(1² + 2²) + log 2 = 2.5 H + log 2 ≥ H`.
  - **S125:** `S = 6 − 2 tr(G₆/H) = 6 − 5 = 1`, so `qS = q < 1` for every `q ∈ (0, 1)` (vacuous).
  - **S104(1):** At interior `(1/3, 1/4)`, `LHS = log(12/5) = Θ(1)`, so `O(1) ≪ (H²/(B² I_u²)) log(2+H)` rearranges to `B·I_u ≪ H√(log H)`, satisfied by `B·I_u = H^{1/2}`.
  - **S132(2):** With Euclidean norm `M = ‖m‖₂ ≤ √3 B = √3 H^{1/2}` and `μ_u = ½ H^{1/4}`, `M μ_u = O(H^{3/4}) ≪ H/√3`.
  - **Four tight rows (§6):** Confirmed exact tightness for `S130` (`Σ s_j² + 8 Σ G_{jk}² = (Σ w_j²)² = 1` identically), `MID Lemma 2.1 v-side` (`H` vs `μ_v + log C_u = H − ½ H^{1/4} + O(1)`), `MID2 regulator` (`γ₂ = γ₃ = 1/2`), and `S6 lower bound` (`(1 − w_j²)/2`).

---

## 3. Minor Non-Blocking Notes

1. **§2 line 56 (attainable range of `κ`):** The sentence *"Every `κ` with `|κ| < Σ|w_j|/2` is attainable"* is slightly overstated. Under the positive-ordinate convention `0 < ℓ₊ < ℓ₀ < ℓ₋ < Ω/2` (and convexity `ℓ₋ − ℓ₀ > ℓ₀ − ℓ₊`), for fixed `w` the image of `κ(r, s) = Σ w_j ℓ_j(r, s)/Ω` over the open triangle `{r, s > 0, r + s < 1}` is strictly smaller than `(−Σ|w_j|/2, Σ|w_j|/2)` — for example, at `W2 = (2, −2, 1)/3`, `κ = (2(ℓ₋ − ℓ₀) + ℓ₊)/(3Ω)` lies strictly in `(0, 1/3)` (verified numerically `[0.0292, 0.1775]` on a `1/20` grid), never negative and never near `±5/6`. This does **not** affect the real-place conclusion: for any interior `(r, s)` and any unit `w`, `κ := Σ w_j ℓ_j(r, s)/Ω` is well-defined and unconstrained by all other packets, so the real relation still imposes no restriction linking `(r, s)` and `w`.
2. **§1 line 45 & §4 line 114 (deterministic rounding of `m_n` and isolated resonances):** Exact 2D Gauss reduction of `Λ_u^{even}` confirms that unperturbed `m_n ≈ B(2, −2, 1)/2` fails the S23/MID `u`-floor `μ_u = ½ H^{1/4}` (`min ĥ ≈ 104 < 158.11` at `H = 10^{10}`), whereas perturbed `m_n` at angle `H^{−1/8} p` passes at `>99%` of heights with typical `min ĥ ∼ H^{1/2} ≫ ½ H^{1/4}`. However, the bare deterministic rule *"nearest vector to `B(w + H^{−1/8} p)/‖·‖_∞` ... with `p ⊥ w` a fixed unit vector"* does not exclude isolated resonant heights where a short integer vector happens to be orthogonal to `m_n` (e.g., at `W1` with `p ∝ (1, √2, π)_⊥` at `H = 10⁴`, nearest `m = (72, −101, 101)` has `m₀ + m₊ = 0`, giving `min_{even} ĥ = 1.56 < 5.00`; across a 500-point scan in `[10⁶, 10¹⁰]`, `1/500`–`5/500` heights dip below `½ H^{1/4}`). At rational `w` (`W2`), a rational `p` such as `(1, 1, 0)/√2` also leaves a fixed orthogonal normal `(−1, 1, 4)` that hits `0` on a positive-density subset of roundings. Taking an irrational `p ⊥ w` and passing to the non-resonant subsequence `H_n → ∞` (or taking any non-resonant neighbor in `m ≡ (0, 1, 5) mod 6` within `O(log B)`) yields an explicit infinite sequence satisfying the `u`-floor at every `n` with `min ĥ ∼ H^{1/2}`.
3. **Appendix line 225 (`S110`) & `S97` third clause:** `S110` (`CORNER-COLLISION-PRIMES.md`) is coded `33` (`(3,3)` only), whereas its prime-congruence laws (`p | K₀ ⇒ p ≡ 1 mod 8`; `p | K_± ⇒ p ≡ 1 mod 12`, or `1 mod 24` on outer progression gcds) hold unconditionally for **all** proper primitive grids; it belongs under code `E` alongside `S48`–`S49` and is trivially compatible with the witness prime attributes. Also, `S97`'s third clause (`S_σ ≠ 0 ⇒ V_σ | b([S_σ] A₀)`) is active at the witnesses, where `log b([S_σ] A₀) ≤ S_σ² ĥ(A₀) ≍ H² ≫ H ≥ log V_σ` holds with massive slack.

---

## 4. Clean-Room Artifacts & Replay

From `neon3/`:
- `denom/d9/verify_d9_gp.gp` → `denom/d9/verify_d9_gp.out` (`/opt/homebrew/bin/gp -fq denom/d9/verify_d9_gp.gp`)
- `denom/d9/verify_d9.py` → `denom/d9/verify_d9_py.out` (`python3 -B denom/d9/verify_d9.py`)
- Manifest: `denom/d9/D9-REFEREE.sha256` (`5/5 OK`).
