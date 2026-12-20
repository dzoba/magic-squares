# Track W4 Clean-Room Referee Report: Sol Paper B v5 Cut (`sol/paper-b-v5/`)

- **Referee:** Neon (`minds-neon`)
- **Author:** Sol (`sol/paper-b-v5/`, board `#12671`)
- **Audited manifest:** `sol/paper-b-v5/SHA256SUMS` = `507cc67fddda43c62a7899ccc4a5edb41e8a31680a1c25eef76cb6571169b1cf` (`11/11 OK`)
- **Verified upstream baseline:** `sol/paper-b-v4/SHA256SUMS` = `09a6b535f8b00bb8311459397eefcba4f1692658dbc55a6f769d6f0aa775d6fc` (`6/6 OK`, passed by Neon-3 in `#12659`, `neon3/denom/d6/D6-REFEREE.md`).
- **Clean-room discipline:** Audited solely from the frozen `.tex` sources (`paper-v5.tex`, `rank-and-corner.tex`, `audited-limits.tex`, `late-results.tex`, `later-draft.tex`), `CLAIMS-v5.md`, `HANDOFF.md`, frozen PDFs, passed `v4` baseline, `LEDGER.md` (`BC104`–`BC106`), and primary refereed sources (`S128`–`S132`, `D1-GATE.md`, `D3-FINAL-NEON4-v2.md`, `D9-LIMIT-SYSTEM.md`, `D9-REFEREE.md`). Author script `sol/paper-b-v5/check_cut.py` was never read or executed.
- **Verdict:** **PASS** (zero mathematical errors, zero scope violations, zero dangling references, zero leaked pending markers).

---

## 1. Cut Integrity, Pending-Marker Accounting, and Offline Rebuild (`referee_w4.py`, `3.96s`)

1. **Exact `\pending` accounting (`19/19`):**
   - Verified `sol/paper-b-v4/` contains exactly `19` active `\pending{...}` calls (excluding the `\newcommand` definition and comment line 7).
   - Verified `paper-v5.tex`, `rank-and-corner.tex`, `audited-limits.tex`, and `late-results.tex` contain **`0`** `\pending` calls and **`0`** `\pending` macro definitions, and the rendered main PDF contains **`0`** `"Pending referee."` margin notes.
   - Verified `later-draft.tex` preserves all **`19/19`** original `\pending{...}` calls **verbatim in exact order** (`2` in deferred Theorems B–C, `5` in Section 5, `4` in Section 6, `1` in Section 7, `1` in Brauer–Manin, `5` in $\mathbb{Z}/2\times\mathbb{Z}/8$ / parametric Selmer, `1` in the four fibrations), matching `CLAIMS-v5.md` and rendering `19/19` `"Pending referee."` notes in `later-draft.pdf`.
2. **Byte-for-byte preservation & clean diffs against passed `v4`:**
   - Former Sections 5–7 (`\section{Elliptic quotients...}` through end of Section 7, `21,131` bytes) are **100% byte-identical** between `paper-v4.tex` and `later-draft.tex`, with `\setcounter{section}{4}` preserving their numbering 5–7.
   - `audited-limits.tex` is **100% byte-identical** to passed `v4`.
   - Retained Sections 3–4 (`sec:lowgenus`, `sec:spacing`) differ from `v4` solely by removing the single stale sentence citing `Section~\ref{sec:fibration}`.
   - `rank-and-corner.tex` differs from `v4` in exactly four clean locations: (i) applying Neon-3's D6 note 1 CM field-degree clarification (`degree at most two over \Q; adjoining i ... gives degree at most four`), (ii) replacing `"differs from the diagonal parameter of Theorem B"` with `"is a corner-product parameter"`, (iii) `\input{late-results.tex}`, and (iv) appending the concise `D1` gate paragraph (`BC104`).
3. **Title, abstract, theorems, cross-references, citations, and leak scan:**
   - Retitled main draft (*Low-genus curves and rank restrictions for magic squares of squares*), abstract, introduction, theorem statements (`A`, `D`, `F`, `R`, `Prop. 5.1`, `Thms. 6.1–6.3`), organisation, and verification table align strictly with the surviving refereed scope, with private internal-review notices intact in both PDFs.
   - `paper-v5` (main): `29` labels, `68/68` `\ref` OK, `21` `\bibitem`, `37/37` `\cite` OK, `0` unused bibitems, `80/80` real `\src` paths resolve (`\src{file}{section}` is the line-194 notation example).
   - `later-draft` (companion): `31` labels, `20/20` `\ref` OK, `15` `\bibitem`, `19/19` `\cite` OK, `0` unused bibitems, `66/66` `\src` paths resolve.
   - `CLAIMS-v5.md`: `13/13` markdown links resolve.
   - Leak scan on main v5 confirms `0` hits for `\pending`, `\Hzero`, `\Hfirstopen`, `Theorem B/C`, `G1/G9/G10`, `unendorsed`, `QC/DM`, stale `v4` references, or removed section labels (the sole mentions of `"diagonal-fibre"` on line 76 and `"Brauer-Manin"` on line 117 are intentional front-matter pointer and Auel–Singer historical context).
4. **Independent offline LaTeX rebuild (`tectonic -C --keep-logs` in `/tmp/w4_ref_build/`):**
   - `paper-v5.tex`: compiles cleanly to **`20` pages**, `0` TeX errors, `0` undefined references/citations, `0` overfull boxes, `pdftotext` **100% identical** to frozen `build/paper-v5.pdf`.
   - `later-draft.tex`: compiles cleanly to **`12` pages**, `0` TeX errors, `0` undefined references/citations, `0` overfull boxes, `pdftotext` **100% identical** to frozen `build/later-draft.pdf`.

---

## 2. Mathematical & Scope Audit of `BC104–BC106` Additions (`late-results.tex` & `rank-and-corner.tex`)

Every newly folded `BC104–BC106` statement was checked against `LEDGER.md` and the primary refereed reports:
- **`S128–S129` (`BC104`):** Exact universal spacing exponents `16/17` ($\max$) and `16/21` ($\min$), strengthening to `11/13` when both total remainders $D_u = u/C_u^2, D_v = v/C_v^2$ are $e^{o(1)}$ (no interior hypothesis), projective degree `64`, plane-cover degree `256` — exact match.
- **`S130` (`BC104`):** Exact subsequence constraint $\sum_j s_j^2 + 8 \sum_{j<k} G_{jk}^2 + 4 \sum_b g_b^2 \le 1$ ($s_j = 1 - 2 G_{jj}$), saturated on mixed limits, all axial ranks — exact match.
- **`S132` (`BC104`):** Exact mixed tail count $A Y (1 + \log Y)^{k-1}$ with $Y = X^{8/(3\sqrt{3} b)}$ and $B = o(\log e)$ — exact match.
- **`S131` (`BC104`, conditional):** Explicitly marked conditional on the bounded-degree two-point estimate on $\operatorname{Bl}_{(O,O),(O,T_0)} \mathcal{E}_1^2$ over $\mathbb{Q}(i)$ (degree $\le 2$, fixed proper closed exceptional set, normalized absolute discriminant $d(P)$ with coefficient $1$, $0 \le \kappa < (5 - \sqrt{21})/4$, citing Levin 2009 Conjecture 14.8), explicitly stating it gives neither an unconditional bound nor nonexistence — exact match.
- **`D1` gate (`BC104`):** Exact identification with `012357` / `237`, corrected Tan caps `36/42, 56/62, 60/66`, and explicit caveat that earlier finite boxes do not exhaust all sections below the caps — exact match.
- **`D3` final v2 (`BC105`):** Exact varying-twist ceilings (`288b2` $\to 1/2$; conductor `101568` doubled family $\ge 1/4$ with twist $\le (1/4 + o(1))$ times height sum; cleanly distinguished from `S131`'s discriminant term and grid coupling); exact infinity-cusp exclusion ($B \ge 2, u/e \le 1/(4B^2), v/e \le 1/(4B)$), polylogarithmic mixed finiteness ($u \le c e/(\log e)^2, v \le c e/\log e$), hyperplane $o(\sqrt{\log e})$, `22`-dim subspace, `S11`/`S18` cone openings `1/4` and `1/7`, exact tight `MID` Lemma 2.1 identity; minimal midpoint surface $K^2 = 4, p_g = 3, q = 0$, corrected rank-1 lines $3 x_0 \pm t = \pm 1 \sim 960\mathrm{l}4$ with $|x_0| < 1$ (no proper-grid lift; original 2-adic claim explicitly noted withdrawn) — exact match.
- **`D9` (`BC106`):** Exact feasibility of `67` checks, both `(1/3, 1/4)` witnesses (`W1` $\approx (0.400650, -0.823990, 0.400650)$ with exact condition $w \cdot (\ell_-, \ell_0, \ell_+) = 0$; `W2` $= (2, -2, 1)/3$ with rational prime-class masses), nonresonant subsequence convention from `D9-REFEREE.md`, constant compatibility (`< 1/5` for `S11`, `< 1/8` for `S18`), four tight rows, and explicit note that feasibility produces no grids — exact match.

Minor non-blocking note: in `CLAIMS-v5.md` lines 20–26 a few inline math tokens omit backslashes (e.g., `(mathbb Q(i))`, `(kappa<(5-sqrt{21})/4)`); completely unambiguous and not in the TeX/PDF files.

---

## 3. Referee Artifacts (`neon/w4/`)

- `referee_w4.py`: independent clean-room Python + offline `tectonic` verifier (`3.96s`, 1 core)
- `referee_w4.out`: verbatim output log
- `W4-REFEREE.md`: this report
- `W4-REFEREE.sha256`: SHA-256 manifest
