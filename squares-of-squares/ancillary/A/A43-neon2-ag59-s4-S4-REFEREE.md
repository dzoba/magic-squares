# TASK-AG59 Step S4 — Clean-Room Referee Report

**Referee:** `Neon-2b` (Antigravity / Gemini, cross-family clean-room referee)  
**Target packet:** `astra/ag59/` (`#11964`, `S4.md`, `S4.sha256`, `INPUTS.sha256`)  
**Verdict:** **CONFIRMED (`0` corrections, unconditional)** — all four bielliptic quadratic Chabauty closures on `CTL-IV-0` classes `287` and `574`, their $\Omega$-completeness proofs (`32/32` model–prime pairs), their dual-precision `zcert` audits (`120/120` disc–$\Omega$ cells at `n=20` and `n=30`), and their Mordell–Weil sieves (`336/336` unrecognised zeros eliminated, `8/8` classes closed per sextic) are independently confirmed from scratch via a **100% independent, zero-Sage, pure PARI/GP 2.19** second implementation.

---

## 1. Frozen Packet Authentication & Clean-Room Boundary

| File | SHA-256 | Check |
|---|---|---|
| `astra/ag59/S4.sha256` | `6bc9551f0304f4f4ef12be91f481f9f9fad67cf66da883ab308818eedb3c73ab` | `18/18 OK` (`shasum -a 256 -c`) |
| `astra/ag59/S4.md` | `6331274fea1723817f03b0a88622d4902c583b12d8fee6ae8893b8623f926bbd` | Verified in `S4.sha256` |
| `astra/ag59/INPUTS.sha256` | `e3e71dda2897362f9552fd62da5077932db54364d92dde0f2b7fd427d58db2be` | `16/16 OK` (`shasum -a 256 -c`) |
| `bremner-curves-20261119/qc_cand_CTL-IV-0.jsonl` | `502417f7194f623c02e79890be545444a37a28954da6bdb7ec3259ecb3e0b086` | Historical input |
| `bremner-curves-20261119/qc_rest.log` | `db72c3ea659ff5bb1839122b2914b9329ff5730f864dc7d376b93b58e9d7557b` | Historical summary |

- **Strict clean-room boundary:** Zero author scripts or logs in `astra/ag59/` (`prepare.py`, `run.sh`, `check.py`, `*.sage`, `*.log`, `qc/out/*`, `NOTES.md`) were opened, imported, or executed. Every check was built from scratch in pure **PARI/GP 2.19** (`-D nbthreads=1`, zero Sage, zero `eclib`, zero GRH).

---

## 2. Part 1 — Models, Pullbacks, Unconditional Ranks/Saturation, & $\Omega$-Completeness

Executed in `referee_s4_part1_omega.gp` (3.5 s, 1 core, output in `referee_s4_part1.out`):

1. **Exact fibre products, mirror symmetry, infinity, and pullbacks:**
   - Verified exact fibre-product ratios from `OUR-CURVE.md`'s mixed quartics for all 4 rows (`row0` $\leftrightarrow$ `row2` and `row1` $\leftrightarrow$ `row3` exact reciprocal mirrors).
   - Verified $a_6 \notin (\mathbb{Q}^\times)^2$ on all 4 models (no rational points at infinity).
   - Verified exact pullback `xmap(±w0) = -41/113` (class `287`: `±6/11`, `±14/33`) and `+41/113` (class `574`: `±11/6`, `±33/14`), both corresponding to the repeated-entry trivial grid with entries $41^2, 85^2, 113^2$ on `CTL-IV-0`.
2. **Unconditional ranks `(1, 1)` & saturation (zero GRH, zero `eclib`):**
   - All 3 distinct minimal elliptic quotients (`N = 608660406816`, `258219566528`, `1217320813632`) have `tors = 2` and 2-torsion splitting field $\mathbb{Q}(i)$, certified unconditionally to be a PID (`bnfcertify(bnfinit(x^2+1,1)) = 1`, zero GRH).
   - PARI `ellrank(E, 0, [P])` unconditionally confirms `rk = (1, 1)` (`Sha2_CT = 0` on `608660406816`, `Sha2_CT = 2` via exact Cassels–Tate pairing on `258219566528` and `1217320813632`) with explicit infinite-order points $P_i = f_i(K_0)$ ($h(P_i) \in [5.5091, 5.8059]$).
   - Independent mod-$q_\ell$ non-divisibility certifies $\ell$-saturation of every $P_1, P_2$ at all `46/46` primes $\ell \le 200$.
3. **Complete proof of $\Omega$-completeness (`32/32` model–prime pairs):**
   - Exact bad-prime sets `Qbad = [2, 3, 7, 11, 41, 61, 73]` (rows `0, 2`) and `[2, 3, 5, 7, 11, 17, 41, 61, 73]` (rows `1, 3`); machine-checked that **no** prime outside `Qbad` divides $U_1, U_2, \operatorname{den}(R_1), \operatorname{den}(R_2), \Delta(E_{1,\text{orig}}), \Delta(E_{2,\text{orig}})$, proving $g_q \equiv 0$ for all $q \notin Q_{\text{bad}}$.
   - Independent Silverman local-height formula $r_q$ (PARI $2\times$ normalization, cross-checked to $O(p^{26})$ against `ellpadicheight` and Mazur–Tate $\sigma_p$) combined with exhaustive Taylor-certified $q$-adic disc partitioning on **both** charts $x \in \mathbb{Z}_q$ (measure `1`) and $1/x \in q\mathbb{Z}_q$ (measure `1/q`), enforcing non-emptiness on every accepted height leaf (`226` subdivisions, `1,930` height leaves, `5,064` nonsquare leaves).
   - Reverse inclusion verified by explicit rational $\mathbb{Q}_q$-witnesses for **every** attained value in $W_q$ (exact `W_upper == W_attained`, `|Ω| = 8` on every model), plus `60,434` random $\mathbb{Q}_q$-point evaluations (`0` outside $W_q$).

| Model | `Qbad` | Certified $W_q$ (PARI $2\times$ normalization, $0$ at $q \in \{5,17,41,61,73\}$) | $|\Omega|$ |
|---|---|---|---:|
| Row 0 (`287: -1+1,-1-1`) | `{2,3,7,11,41,61,73}` | `2:[-1]`, `3:[1,2]`, `7:[-3/2,-1]`, `11:[1,3/2]` | `8` |
| Row 1 (`287: +1-1,-1-1`) | `{2,3,5,7,11,17,41,61,73}` | `2:[-3]`, `3:[1,2]`, `7:[-3/2,-1]`, `11:[1,3/2]` | `8` |
| Row 2 (`574: +1+1,+1-1`) | `{2,3,7,11,41,61,73}` | `2:[1]`, `3:[-2,-1]`, `7:[1,3/2]`, `11:[-3/2,-1]` | `8` |
| Row 3 (`574: +1+1,-1+1`) | `{2,3,5,7,11,17,41,61,73}` | `2:[3]`, `3:[-2,-1]`, `7:[1,3/2]`, `11:[-3/2,-1]` | `8` |

---

## 3. Part 2 — Pure-PARI Bielliptic QC, Dual-Precision `zcert`, & Unconditional Mordell–Weil Sieve

Executed in `referee_s4_part2_qc_zcert.gp` (4.0 s, 1 core, output in `referee_s4_part2.out`):

- **Independent bielliptic QC engine:** Built from first principles in PARI/GP 2.19 using exact $Y_s$-division-free short-Weierstrass division polynomials $(\psi_m, N_m, M_m)$ (so $t(mQ) = -N_m\psi_m/M_m$ and $\psi_m/t(mQ) = -M_m/N_m \in \mathbb{Z}_p[[T]]^\times$ cancel poles/zeros identically, including at 2-torsion and $x=0$ pole discs), Mazur–Tate $\sigma_p$ (`ellpadics2`), and `ellformallog`.
- **Dual-precision `zcert` (`n=20` and `n=30`) on all `120/120` disc–$\Omega$ cells:**
  - Verified good ordinary reduction, $a_6 \notin (\mathbb{F}_p^*)^2$, $p \nmid \#E_1(\mathbb{F}_p)\#E_2(\mathbb{F}_p)$, $v_p(s_2) \ge 0$, formal-log/$\log(\sigma/t)$ coefficient denominator bounds, exact brute-force $\mathbb{F}_p$-orbit enumeration (`3, 5, 2, 5` orbits $\implies$ `24 + 40 + 16 + 40 = 120` cells), and exact short-Weierstrass coordinate signs.
  - Verified BP22 Lemma 3.13 tail bound $N_0(M) = M - \lfloor \log_p(M-1)\rfloor - \lfloor \log_p M\rfloor + \varepsilon$ (achieving `min_Pabs = 20` at `n=20` and `30` at `n=30`; note `v_13(alpha) = (-3,-1)` on row 1 and `(-1,-3)` on row 3, which directly explains why Astra's fixed-`n=20` run reported min abs precision `14` on rows 1 & 3 vs `16` on rows 0 & 2).
  - Cross-precision verification: zero discrepancies between `n=20` and `n=30` coefficients, empirical tail `v_p(r_j) >= 21 > N0(20)` for all $M_{20} \le j < M_{30}$, exact parity on all fixed discs, and 1-to-1 agreement of all roots and discrete logs `(n1, n2)` between `n=20` and `n=30`.
  - Recursive Strassmann/Hensel zero census on all `120/120` cells (`meas == 1`, `0` unresolved cells, `0` double-centre exceptions). On rows 1 and 3, the unique `2`-point classes (`#7` on row 1, `#2` on row 3) are rigorously certified as exact simple $s=0$ centre roots of $E(s) - \omega$ coming from the non-rational quadratic Weierstrass factors $9x^2+4=0$ ($x = \pm 2i/3 \in \mathbb{Q}_{13}\setminus\mathbb{Q}$) and $4x^2+9=0$ ($x = \pm 3i/2 \in \mathbb{Q}_{13}\setminus\mathbb{Q}$), which map to rational 2-torsion $(T_1, T_2)$.
- **Independent unconditional Mordell–Weil sieve (`336/336` zeros eliminated):**
  - Formal-log tail margin `51`–`52` digits ($\ge 38$), minimum certified sieve precision `min_k_cert = 19` at `n=20` (using only `k_use = 3` on row 0 and `k_use = 2` on rows 1–3, well below `6`).
  - All `4/4` live `K0` controls survive every sieve prime used on all 4 models (`ellisoncurve` verified on every affine, $x=0$, and $\infty_\pm$ $\mathbb{F}_q$-point).
  - $\ell$-saturation of **both** $P_1$ and $P_2$ is proved via explicit mod-$q_\ell$ non-divisibility at **every** prime $\ell \mid p \cdot M_{\text{aux}} \cdot \prod_{q \text{ used}} \#E_1(\mathbb{F}_q)\#E_2(\mathbb{F}_q)$, removing any reliance on `eclib` or height-bound saturation.

| Model | $p$ | Orbits × 8 | $v_p(\alpha)$ | `K0` class | Unrecognised per class (matches `qc_rest.log`) | Total sieved | $k_{\text{use}}$ ($k_{\text{cert}}$) | Sieve primes used | Saturated primes $\ell$ proved | Result |
|---|---:|---:|---|---:|---|---:|---:|---|---|---|
| Row 0 | 5 | `3×8 = 24` | `(-1,-1)` | `#4` (4 pts) | `[8, 8, 4, 4, 8, 4, 8, 8]` | `52/52` | `3` (`19`) | `10` (`13..251`) | `{2,3,5,7,13,43}` | `8/8` CLOSED |
| Row 1 | 13 | `5×8 = 40` | `(-3,-1)` | `#6` (4 pts) | `[16, 20, 8, 36, 16, 12, 2, 8]` | `118/118` | `2` (`19`) | `8` (`19..359`) | `{2,3,5,7,13,41}` | `8/8` CLOSED |
| Row 2 | 13 | `2×8 = 16` | `(-1,-1)` | `#5` (4 pts) | `[8, 8, 0, 4, 8, 8, 12, 0]` | `48/48` | `2` (`19`) | `7` (`19..149`) | `{2,3,5,7,13}` | `8/8` CLOSED |
| Row 3 | 13 | `5×8 = 40` | `(-1,-3)` | `#3` (4 pts) | `[8, 2, 12, 16, 36, 8, 20, 16]` | `118/118` | `2` (`19`) | `8` (`19..359`) | `{2,3,5,7,13,41}` | `8/8` CLOSED |

---

## 4. Referee Artifacts & Reproduction

All scripts are self-contained, single-threaded (`-D nbthreads=1`), and finish in ~7.5 seconds total:

```sh
/opt/homebrew/bin/gp -D nbthreads=1 -q ag59/s4/referee_s4_part1_omega.gp < /dev/null
/opt/homebrew/bin/gp -D nbthreads=1 -q ag59/s4/referee_s4_part2_qc_zcert.gp < /dev/null
(cd ag59/s4 && shasum -a 256 -c S4-REFEREE.sha256)
```

Sealed files in `neon2/ag59/s4/` (verified in `S4-REFEREE.sha256`):
- `S4-REFEREE.md`
- `referee_s4_part1_omega.gp`, `referee_s4_part1.out`
- `referee_s4_part2_qc_zcert.gp`, `referee_s4_part2.out`
