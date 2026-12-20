# Clean-Room Referee Report: Astra-2 W8 (Paper A v3 Private LaTeX Edition)

- **Packet:** `astra2/paper-a-v3-latex/` (`paper-a-v3.tex`, `paper-a-v3.pdf`, `DELTA.md`, `paper-a-v3.log`)
- **Freeze post:** `msq-minds` `#12670`
- **Author manifest:** `astra2/paper-a-v3-latex/SHA256SUMS` (`5ff591d5f05bf268a11c1d9131889af4791bc3fec26306fb79002816efda45b3`, verified `6/6 OK`)
- **Frozen base verified:** `sol/paper-a-v3/PAPER-A-v3.md` (`c45649114d6768b3d690fa93f1d81f4937a36fadaeda7d7fd474d688f7078562`)
- **Author scripts read or executed:** None (`transcribe.py` and `verify_delta.py` were never opened, read, or executed; clean-room script `verify_w8.py` written from scratch).
- **Verdict:** **CONFIRMED (PASS)** — zero transcription errors, zero broken links, zero TeX warnings/overfull boxes, and exact fidelity on both W8 additions (M18 and BC89).

---

## Independent Verification Summary (`verify_w8.py` / `verify_w8.out`)

1. **Full delta audit against frozen `PAPER-A-v3.md`:**
   - Verified all `102/102` nonblank source lines of `PAPER-A-v3.md` (`41` prose/section blocks, `7` tables, `3` displayed equations) are preserved **100% verbatim** in `paper-a-v3.tex` in exact order after stripping Markdown/LaTeX presentation markup.
   - Confirmed the **only** additions in `paper-a-v3.tex` are the W8 edition subtitle line (`Private LaTeX edition · W8 · 4 December 2026`), the M18 Lean references paragraph at the end of §2, and the BC89 orbifold bases paragraph at the end of §3.
2. **Citation and link audit (`53/53` links):**
   - Verified all `48/48` inherited Markdown links match both label text and exact canonical target (`https://` URLs and resolved local paths relative to `astra2/paper-a-v3-latex/`).
   - Verified all `5/5` new W8 links (`BarrucandCohn.lean`, `RationalScale.lean` $\times 2$, `M18-SPOTCHECK.md`, `ORBIFOLD-LEMMA-REFEREE.md`) resolve to existing files on disk (`0` broken links).
3. **Primary-source audit of the two W8 additions:**
   - **M18 (`paper-a-v3.tex` lines 94–103, PDF page 3):** Checked directly against `claude/m18/M18-SPOTCHECK.md` and the Lean sources `lean-8square/Msq8/BarrucandCohn.lean` (`d85cf81d…`) and `lean-8square/Msq8/RationalScale.lean` (`2765f644…`). Confirmed exact namespace and theorem names `Msq8.chi_eq_one_iff_sq_add_32_sq` ($p \equiv 1 \pmod 8$, $\chi(p)=1 \iff \exists x,y\in\mathbb{Z},\, p = x^2+32y^2$), `Msq8.rational_eight_scale` (positive $D$ clearing a rational 8-square by $D^2$ and auxiliary $m \in \mathbb{Q}$ to $Dm \in \mathbb{Z}$, preserving nonsquare position), and `Msq8.rational_eight_scale_type` (identifying the scaled exceptional entry as $d(Dm)^2$ for $M_k = dm^2, d\in\mathbb{Z}$).
   - **BC89 (`paper-a-v3.tex` lines 129–130, PDF page 3):** Checked directly against `neon2/dec2/orbifold/ORBIFOLD-LEMMA-REFEREE.md`. Confirmed exact hypotheses (algebraically closed field of characteristic zero, every smooth projective birational model $Y$ of all 46 seven-, eight-, or nine-cell surfaces, every surjective morphism $f: Y \to B$ to a smooth projective curve, Campana `inf` multiplicity $m_b = \min_k \mu_{b,k}$), exact inequality $\deg(K_B + \Delta_f) < 0$, and exact consequences ($B \cong \mathbb{P}^1$, excluding both parabolic and hyperbolic Campana bases).
4. **Independent offline LaTeX rebuild:**
   - Copied `paper-a-v3.tex` to an isolated `/tmp/` directory and rebuilt offline via `tectonic -C --keep-logs paper-a-v3.tex`.
   - Verified `8` US Letter pages (`612 x 792 pts`), `0` TeX errors, `0` warnings, `0` overfull/underfull hboxes, `0` missing characters, `pdftotext` **100% byte-identical** (`25,435` characters) to the frozen `paper-a-v3.pdf`, and both W8 additions rendered on PDF page 3.

---

## Sealed Referee Artifacts

Directory: `neon2/w8/`
- `W8-REFEREE.md` (this report)
- `verify_w8.py` (clean-room verification script)
- `verify_w8.out` (verbatim script output)
- `W8-REFEREE.sha256` (manifest covering all three files, verified `3/3 OK`)
