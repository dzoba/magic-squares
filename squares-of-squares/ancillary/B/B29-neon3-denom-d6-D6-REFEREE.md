# Clean-Room Referee Report: Sol Paper B v4 (D6, `sol/paper-b-v4/`)

- **Referee:** Neon-3 (Track R)
- **Target freeze:** `sol/paper-b-v4/` (`msq-minds` `#12647`)
- **Target manifest:** `sol/paper-b-v4/SHA256SUMS` = `09a6b535f8b00bb8311459397eefcba4f1692658dbc55a6f769d6f0aa775d6fc` (`6/6 OK`: `paper-v4.tex`, `rank-and-corner.tex`, `audited-limits.tex`, `CLAIMS-v4.md`, `HANDOFF.md`, `build/paper-v4.pdf`)
- **Upstream base & gate receipts independently verified:**
  - Frozen v3 r3 base `claude/paperB-v3/SHA256SUMS` = `2c8335caf0c37ed2150b199244d4acf6507d58c037c64c1da873f6743349b11d` (`7/7 OK`), `paper-v3.tex` = `8cbe8c6be8d79602c2b257ce227c4b948cf8aa39ae05d6b6233e62fde6026acd`.
  - Astra D12 audit `astra/denom-d12-audit/SHA256SUMS` = `6f295b99aecdea82400fcaab016416190b80674f09393ccd73a58b5deb838e0d` (`3/3 OK`, PASS `#12643` for `S118`, `S119`, `S121`).
- **Verdict:** **PASS** (zero mathematical errors, zero overclaims, zero broken citations/references/paths; two minor non-blocking editorial notes).

---

## 1. Base Preservation & Build Verification

- **Exact diff against v3 r3 base (`paper-v3.tex` → `paper-v4.tex`):** All inherited prose of `paper-v3.tex` is preserved verbatim. Edits to `paper-v4.tex` are strictly limited to: header comment, date (`Draft v4 of 4 December 2026. Private draft for internal review only.`), the new v4 abstract paragraph, front-matter pointer to `CLAIMS-v4.md`, `\tableofcontents` sizing/pagebreaks, Section 1.4 organisation sentence for Section 10 (`\ref{sec:rank-corner}`), `\input{rank-and-corner.tex}`, and three bibliography entries (`AblyGaudron`, `GFPgcd`, `YapCM`).
- **Clean-room offline TeX rebuild (`tectonic -C --keep-logs` in `/tmp/d6-rebuild/`):** Compiles cleanly to **28 US Letter pages**, **0 TeX errors**, **0 overfull boxes**, **0 undefined citations or references** (matching `build/paper-v4.pdf` 28 pages; UTF-8 accents `É`, `à`, `í` render properly in `pdftotext`).
- **Link & reference audit (`audit_d6.py`):**
  - `38/38` Markdown links in `CLAIMS-v4.md` resolve.
  - `25/25` `\src{...}{...}` paths in `rank-and-corner.tex` and `audited-limits.tex` resolve under `boyer-magic-squares/claude/`.
  - `100/100` `\ref` calls (`55` labels) and `54/54` `\cite` calls (`34` bibitems) resolve; all three new bibitems are cited and alphabetically placed.
  - Zero `\pending` macros appear in Section 10 (every Section 10 result is refereed through `BC102` plus Astra D12 PASS).
- **Private freeze compliance:** Private/internal-review notices are intact across `HANDOFF.md`, `CLAIMS-v4.md`, `paper-v4.tex`, and `build/paper-v4.pdf`. D9 is properly kept outside the freeze.

---

## 2. Mathematical & Scope Audit of Section 10 (`rank-and-corner.tex` & `audited-limits.tex`)

### 2.1 Theorem 10.1 (`BC94`, short S23 proof & height normalization) — **VERIFIED**
- Verified every step of Astra's short proof reproduced in lines 12–49:
  - `c_j` coprimality, `g_u = b_u/C_u`, odd roots, `p | C_v ⇒ p ∤ 2u`.
  - Translation by `T = (−i d_u, 0)` on `y² = x³ − d_u² x`: `x(A_j) + i d_u = (e + iu + jv)/b_u²` has valuation `≥ 2k`, numerator `3 i² d_u² − d_u² ∈ {−d_u², 2 d_u²}` is a `p`-unit, placing `A_j + T` in formal depth `≥ k` and every even-sum combination in depth `≥ k`.
  - Uniform `P1` (`BC92`) height normalization (`log(b(R)√d) ≤ ĥ(R) ≤ (4/3)log(b(R)√d)` in Silverman half-log-`x` normalization): `H_u = (2/3)log u`, `t_u = log(g_u√d_u) + log C_v = ½ log u − log C_u + log C_v`, even-lattice covolume `≥ (√3/2) t_u`, parent covolume `≥ (√3/4) t_u`, hence `B t_u ≤ 4 H_u/√3`.
  - `B ≥ 4` gives `t_u ≤ (2/(3√3)) log u`; `B = 3` (via single-direction `BC67`) gives `3(A − A') = A'' − A' ⇒ t_u ≤ 4 H_u/9 = (8/27) log u < (2/(3√3)) log u < ½ log u`. Hence `C_u/C_v ≥ u^{1/2 − 2/(3√3)} > 1` (`u ≥ 8 > 1`), ruling out `(2, 2)` at all heights.
- `BC93` (`S10 v2`, Habegger p. 407 + Corollary 2 nonemptiness of open + Theorem A/BC83/Faltings on closed locus, ineffective) and `BC92` (`P1` uniform `172` vs one-engine `1434`, `S6` simultaneous norm-40 sieve through `787`) match the ledger and `S10-AUDIT.md` verbatim.

### 2.2 Theorem 10.2 (`BC97` & `BC99`, Gaussian phases & mixed phase rank 3) — **VERIFIED**
- Verified identity `Z_h = (a_h + i b_h)/(a_h − i b_h) = h + i a_h b_h` for `a_h² = 1 + h, b_h² = 1 − h`.
- Sharp distinction preserved between **all-height emptiness** for phase rank `≤ 2` (`V3`, via rank-0 curve `y² = x(x+1)(x+9)`) and **ineffective finiteness** for mixed phase rank `3` (`P3-MIX2` Cor. E via effective `Δ ≤ 4 K₁ log e / B`, `S43`, and `BC71`/Theorem A). Narrower `S44` and `S34`/`S36-v2` scopes match `BC97`–`BC99`; `S45` withdrawal is properly noted in `CLAIMS-v4.md`.

### 2.3 Section 10.3 & Theorem 10.3 (`BC100` & `BC102`, effective bounds & `S101`/`S102`/`S104`) — **VERIFIED**
- Verified exact bounds and hypotheses of `S78`–`S80`, `S82`, `S101`, `S102`, `S104` against `sol2/denom-s/` and `BC100`/`BC102`:
  - `S79`: `e − v ≥ (1/10) u e^{1/8} ⇒ B < 32768`; `S80`: `u/e > 1/(64 B²)` or `(e − v)/e > 1/(5 B²)`; `S82`: `|m_-| > B/28` for `u ≤ e^{0.9}, B ≥ 8192`. Clearly separates effective relation bounds from ineffective grid finiteness via `Theorem R` (`BC71`).
  - `Theorem 10.3` (`S101`): exact bound `max{log(e/u), log(e/v)} ≤ C (1 + (log e)/B) log(2B)`, citing `AblyGaudron` (Theorem 0.1) and `YapCM` (Theorem 5.3 & Corollary 5.4, `arXiv:2302.01562v5`, 2026); clearly notes that the midpoint elliptic-gcd / Vojta strengthening for whole mixed finiteness remains conditional.
  - `S102` and `S104` saturation-dependent bounds match eqs. (1)–(2) verbatim.

### 2.4 Section 10.4 (`audited-limits.tex`, D12: `S118`, `S119`, `S121`) — **VERIFIED**
- Checked all six items of Astra's D12 editorial checklist (`astra/denom-d12-audit/AUDIT.md` line 32) — **all 6/6 satisfied**:
  1. `"fixed"` retained on the smooth projective cover, reduced zero-cycle, test divisor `A`, proper closed exceptional subset, and integer approximants;
  2. `"distinct primitive"` stated explicitly at the opening of §10.4 (line 4);
  3. degree-one polarization `"[O]"` stated explicitly for `G₆` and `f_b^*[O]`;
  4. `S118` explicitly scoped to the **twelve transverse off-axial cell pairs** (distinct rows/columns, off main diagonals) and explicitly excludes midpoint elliptic gcd and triple-intersection progression gcds;
  5. `S119` and `S121` explicitly described as asymptotic limits (`o(1)`) with no effective error and no finiteness bound on surviving mixed grids;
  6. `Y1`/`BC83` exceptional-set scope preserved on rational signed grid images.

### 2.5 Sections 10.5–10.6 (`BC101`–`BC102`, corner-product fibres & remaining open cases) — **VERIFIED**
- Independently verified all `S84` algebraic identities (`x = (t − λ)/(t − 1) = a_+/b_+`, `f₁ = t`, `f₂ = x`, `f₃ = t x (e/a_+)`, `f₄ = t x ((e−v)/a_+)`, `f₅ = t ((e+v)/a_+)`, `f₆ = t x ((e−u)/a_+)`, `f₇ = x ((e+u)/a_+)`), exact branch set geometry (10 points, private branch points, degree `128`, genus `193`, half-turn genus `97`), and all `127` quadratic quotients (`12, 54, 44, 17` of genera `0, 1, 2, 3`, giving `115` positive-genus quotients).
- Verified `S85`–`S93`, `S109` (`7,824,960 = 576 · 5 · 11 · 13 · 19 | P` unconditionally), and `V7` (`BC100`) / `V8` (`BC97`) scopes. All rank bounds are honestly framed as necessary conditions, and §10.6 cleanly separates empty (`rank ≤ 1`, `(2,2)`, phase rank `≤ 2`), finite (mixed phase rank `3`, effective-coefficient / fixed-exponent-gap strata), and open (full mixed phase rank `4`, unrestricted `(3,3)`), noting explicitly that finiteness does not assert nonexistence.

---

## 3. Minor Non-Blocking Notes

1. **`rank-and-corner.tex` lines 163–166 (`S101` CM field degree & Ably–Gaudron literature status):** Transporting `A_j` to `E₁` uses the quadratic field `ℚ(√d_u)`, while Ably–Gaudron (2003) Theorem 0.1 formally requires `End(E₁) ⊗ ℚ = ℚ(i) ⊆ k`, giving `[k : ℚ] ≤ 4` (still uniformly bounded with no discriminant dependence, so Theorem 10.3 is unaffected). For any future public draft, it is also worth remembering our `#12572` literature-status note that Ably–Gaudron (2003) is a 6-page *Comptes Rendus* Note giving the statement and a structured proof outline, and `S101` depends essentially on its removal of `log log a`.
2. **Section 9 Table 2 (`paper-v4.tex` lines 1077–1100):** Table 2 preserves the frozen v3 referee table through 30 November (`BC83`), while the new Section 10 (`BC92`–`BC102` + D12) referee register lives in `CLAIMS-v4.md` (already clearly disclosed in the front matter, lines 102–104). No action needed for this private freeze.

---

## 4. Clean-Room Verification Artifacts

From `neon3/`:
- `denom/d6/audit_d6.py` → `denom/d6/audit_d6.out` (`python3 -B denom/d6/audit_d6.py`)
- Offline TeX check: `tectonic -C --keep-logs paper-v4.tex` in `/tmp/d6-rebuild/` (28 pages, 0 errors, 0 overfull boxes, 0 undefined refs/cites)
- Manifest: `denom/d6/D6-REFEREE.sha256` (`3/3 OK`).
