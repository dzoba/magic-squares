# TASK-AG59B Step S4 Clean-Room Referee Report (`Neon-2b`)

**Verdict:** **CONFIRMED (0 corrections, unconditional on all three curves, 100% pure PARI/GP 2.19 — zero Sage, zero author code)**
**Author packets audited (`astra/ag59b/`):**
- `INPUTS.sha256` (`d61112a0954df7bae81a38de9100baa5fd04a424020c08b919fd1510b7d90a4a`, **`19/19 OK`**)
- `S4-CTL2-afh.sha256` (`cd70ed77d240e0b9403ab4acd7e3e77d874127383378e9019e7326f98d916946`, **`18/18 OK`**; `S4-CTL2-afh.md` `ec1acfe6...`)
- `S4-CTL-IV-1.sha256` (`cf792e50163b8525feaf2a8bda2007daf0494419d55300cd3cb7fa76498b6774`, **`18/18 OK`**; `S4-CTL-IV-1.md` `69b6c394...`)
- `S4-CTL2-bfg.sha256` (`f8045aebd499012fa26ea78b67e1c9e790dd499c73e99b08c22cb736f3e22775`, **`20/20 OK`**; `S4-CTL2-bfg.md` `315e7212...`)
- `S4-METHOD.md` (`019c56ef35b9706ac7c9d46129d0316fb152b877e19a402c0d68bf468f23ef87`)

**Clean-room boundary:** Zero author `.sage`/`.py`/`.sh`/`.log`/`.txt`/`.json` files in `astra/ag59b/` were opened, imported, or executed. Only the frozen `.md` reports, `.sha256` manifests, and registered upstream inputs in `bremner-curves-20261119/` (`qc_cand_all.jsonl`, `qc_rest.log`, `qc_7.log`, `qc_pull.txt`) were read. All bielliptic QC series, $\Omega$-completeness disc partitions, Strassmann/Hensel zero censuses, Mordell–Weil sieves, and saturation proofs were written from scratch in pure PARI/GP 2.19.0 (zero SageMath, zero Coleman-integral library) and executed on 1 core (`/opt/homebrew/bin/gp -D nbthreads=1 -q`).

---

## 1. Summary Table (All 8 Models, 10 Model–Prime Runs, 1,200 Disc–$\Omega$ Cells)

| Curve & class | Row | Closing $p$ | $|\Omega|$ | Orbits | Cells ($n=20, 30$) | Unrec zeros (exact match) | Pure-PARI $P_{\text{abs}}$ ($20/30$) | Independent MW sieve & saturation | Pullback ($K_0 \to X \to z$) |
|---|---:|---:|---:|---:|---:|---:|---|---|---|
| **CTL2-afh** $+187$ | 6 | 13 | 4 | 4 | 16 | 68 `[20,4,24,20]` | 20 / 30 | **4/4 closed** ($k\le 2$, 6 primes, 5 $\ell$-sats) | $\pm 2/3 \to -85/41 \to z=0$ (Bremner) |
| **CTL2-afh** $-187$ | 7 | 37 | 4 | 12 | 48 | 144 `[44,32,36,32]` | 20 / 30 | **4/4 closed** ($k=1$, 9 primes, 6 $\ell$-sats) | $\pm 3/2 \to +85/41 \to z=0$ (Bremner) |
| **CTL-IV-1** $+93$ | 4 | 17 | 4 | 4 | 16 | 40 `[16,0,12,12]` | 20 / 30 | **4/4 closed** ($k=1$, 5 primes, 6 $\ell$-sats) | $\pm 3/14 \to -31/25 \to z=138600$ ($31^2,25^2,17^2$) |
| **CTL-IV-1** $-93$ | 5 | 17 | 4 | 4 | 16 | 40 `[12,12,0,16]` | 20 / 30 | **4/4 closed** ($k=1$, 5 primes, 6 $\ell$-sats) | $\pm 14/3 \to +31/25 \to z=138600$ ($31^2,25^2,17^2$) |
| **CTL2-bfg** $+1794$ | 8 | 61 | 8 | 16 | 128 | 468 `[68,48,44,52,68,24,92,72]` | 20 / 30 | **8/8 closed** ($k\le 2$, 17 primes, 15 $\ell$-sats) | $\pm 7/13 \to -23/205 \to z=-138600$ ($289^2,205^2,23^2$) |
| **CTL2-bfg** $+1794$ | 9 | 17 | 24 | 8 | 192 | 688 (24/24 exact) | 20 / 30 | **24/24 closed** ($k\le 2$, 11 primes, 10 $\ell$-sats) | $\pm 13/19 \to -23/205 \to z=-138600$ |
| **CTL2-bfg** $+1794$ | 9 | 37 | 24 | 14 | 336 | 1276 (24/24 exact) | 20 / 30 | **24/24 closed** ($k\le 2$, 16 primes, 14 $\ell$-sats) | (double independent closure at $p=17$ & $p=37$!) |
| **CTL2-bfg** $-1794$ | 10 | 29 | 8 | 8 | 64 | 268 `[36,20,40,28,24,32,40,48]` | 20 / 30 | **8/8 closed** ($k=1$, 12 primes, 8 $\ell$-sats) | $\pm 13/7 \to +23/205 \to z=-138600$ |
| **CTL2-bfg** $-1794$ | 11 | 17 | 24 | 8 | 192 | 688 (24/24 exact) | 20 / 30 | **24/24 closed** ($k\le 2$, 11 primes, 10 $\ell$-sats) | $\pm 19/13 \to +23/205 \to z=-138600$ |
| **CTL2-bfg** $-1794$ | 11 | 29 | 24 | 8 | 192 | 712 (24/24 exact) | 20 / 30 | **24/24 closed** ($k\le 2$, 13 primes, 9 $\ell$-sats) | (double independent closure at $p=17$ & $p=29$!) |
| **TOTAL** | **8** | **10 runs** | — | **86** | **1,200** | **4,392** | **min 20 / 30** | **100% closed (96 distinct $(E,\ell)$ saturations)** | **All 8 pullbacks verified directly from `mixed.py`** |

---

## 2. Part 1: Models, Pullbacks, Unconditional Ranks/Saturation & $\Omega$-Completeness

Script: [`referee_s4_part1_omega.gp`](boyer-magic-squares/claude/msq/minds-20261125/neon2/ag59b/s4/referee_s4_part1_omega.gp) | Verbatim log: [`referee_s4_part1.out`](boyer-magic-squares/claude/msq/minds-20261125/neon2/ag59b/s4/referee_s4_part1.out).

1. **Models, Mirror Symmetry & Pullbacks:**
   - Verified exact reciprocal mirror symmetry on all 4 pairs (`6<->7`, `4<->5`, `8<->10`, `9<->11`), $a_6 \notin (\mathbb{Q}^\times)^2$ (excluding rational points at infinity on all 8 sextics), and exact fibre-product square ratios $F_1(\text{xmap}[1], \text{xmap}[2])/f(x),\; F_2(\text{xmap}[1], \text{xmap}[2])/f(x) \in \mathbb{Q}(x)^2$.
   - Verified exact pullbacks from $K_0 = (\pm w_0, \pm y_0)$ through `xmap` $\to$ `back` $\to$ $(s:t)$ $\to$ $z$ $\to$ all 7 constrained square entries from `mixed.py` (`CTL2-afh`: Bremner's square at $z=0$; `CTL-IV-1`: trivial grid $31^2, 25^2, 17^2$ at $z=138600$; `CTL2-bfg`: trivial grid $289^2, 205^2, 23^2$ at $z=-138600$).
2. **Unconditional Rank $(1, 1)$ & Mod-$q_\ell$ Saturation (zero GRH):**
   - Every one of the 16 minimal elliptic quotients $E_1, E_2$ has $\mathrm{tors} = 2$, $\Sha[2]_{\mathrm{CT}} = 0$, and quadratic 2-torsion splitting field among just three quadratic fields: $\mathbb{Q}(\sqrt{2})$ (`CTL2-afh`), $\mathbb{Q}(\sqrt{793})$ (`CTL-IV-1`), and $\mathbb{Q}(\sqrt{-40967})$ (`CTL2-bfg`). All three passed **`bnfcertify(bnfinit(P, 1)) == 1`**, making every `ellrank(E_i, 0, [P_i]) == [1, 1, 0]` certificate 100% unconditional.
   - Proved $\ell$-saturation of $P_1, P_2$ modulo $E_i(\mathbb{Q})_{\mathrm{tors}}$ at all `46/46` primes $\ell \le 200$ on all 16 minimal models via explicit mod-$q_\ell$ non-divisibility.
3. **Exhaustive $\Omega$-Completeness (`76/76` Model–Prime Pairs):**
   - Verified `Qbad` $= \operatorname{rad}(6 a_0 a_6 \operatorname{disc}(f)\Delta(E_1)\Delta(E_2))$ matches Astra's exact lists on all 8 models (`2×8 + 2×9 + 2×11 + 2×10 = 76` pairs) and contains every prime dividing $U_1, U_2, \operatorname{den}(R_1), \operatorname{den}(R_2), \Delta(E_{1,\text{orig}}), \Delta(E_{2,\text{orig}})$ (hence zero local height contribution outside `Qbad`).
   - Exhausted BOTH projective charts ($x \in \mathbb{Z}_q$ and $1/x \in q\mathbb{Z}_q$) via Taylor-certified disc partitions (`408` subdivisions, `14,920` height leaves, `17,388` nonsquare leaves; exact measure sums $1$ and $1/q$ on all `76/76` pairs), found explicit rational $\mathbb{Q}_q$-witnesses proving exact equality $W_{\text{upper}} = W_{\text{attained}}$ on all `76/76` pairs, confirmed exact $|W_q|$ and $|\Omega|$ counts (`4, 4, 4, 4, 8, 24, 8, 24`) and exact mirror negation $W_q(f_{\text{rev}}) = -W_q(f)$, and stress-tested **`171,996`** random $\mathbb{Q}_q$-points on $Z(\mathbb{Q}_q)$ across all 76 pairs (`0` outside $W_q$).

---

## 3. Part 2: Pure-PARI Bielliptic QC, Dual-Precision `zcert` (`n=20, 30`) & Unconditional Mordell–Weil Sieves

Script: [`referee_s4_part2_qc_zcert.gp`](boyer-magic-squares/claude/msq/minds-20261125/neon2/ag59b/s4/referee_s4_part2_qc_zcert.gp) | Verbatim log: [`referee_s4_part2.out`](boyer-magic-squares/claude/msq/minds-20261125/neon2/ag59b/s4/referee_s4_part2.out).

1. **Independent Bielliptic QC Power Series & Dual-Precision `zcert`:**
   - Built $\rho_p(T)$ from scratch in pure PARI/GP 2.19 (short-Weierstrass division polynomials + Mazur–Tate $\sigma_p$, zero $Y_s$-division) at BOTH `n=20` and `n=30` on all 86 residue-disc orbits across all 10 model–prime runs.
   - Verified good ordinary reduction, $a_6$ nonsquare mod $p$, $p \nmid \#E_1(\mathbb{F}_p)\#E_2(\mathbb{F}_p)$, $v_p(s_2) \ge 0$, formal-log and $\log\sigma_p$ coefficient valuation bounds, BP22 Lemma 3.13 tail bounds ($N_0(20) = 20, N_0(30) = 30$, empirical tail $\ge 20$), exact cross-precision agreement of coefficients and roots between `n=20` and `n=30`, and Strassmann/Hensel leaf measure sum $= 1$ on all **`1,200/1,200`** cells (`2,400` cell certifications; `0` unresolved, `0` double-centre exceptions).
   - Every single per-class unrecognised root count across all 10 runs (`4,392` total) matches `qc_rest.log` / `qc_7.log` identically, and all `40/40` $K_0$ points match their exact $\Omega$-class and discrete logs $(\pm 1, \pm 1) \pmod{p^8}$. Note that our division-polynomial implementation achieved $P_{\text{abs}} = 20$ at `n=20` and $30$ at `n=30` on every run (including rows 6 and 8 where the historical Sage run logged minor internal precision loss to $P_{\text{abs}} = 15, 16$), strictly exceeding Astra's precision floor while confirming the identical zero census.
2. **Independent Unconditional Mordell–Weil Sieves & Double Closure on `|Ω| = 24`:**
   - Every single unrecognised $p$-adic zero had certified $(n_1, n_2)$ precision `k_cert >= 18` at `n=20` (formal-log tail margin $\ge 54$), while our progressive sieve needed only `max_k_use <= 2`.
   - All `4/4` live $K_0$ controls survived every sieve prime on every run.
   - All `8/8` models closed 100% of their $\Omega$-classes unconditionally — moreover, on both `|Ω| = 24` sextics (`CTL2-bfg` rows 9 and 11), our sieve closed **all `24/24` classes independently at `p=17` alone AND independently at the second prime (`p=37` on row 9; `p=29` on row 11)**, giving double independent closure!
   - Explicitly proved mod-$q_\ell$ saturation of both $P_1$ and $P_2$ for all **`96`** distinct $(E, \ell)$ pairs covering every prime $\ell$ dividing $p \cdot M_{\text{aux}} \cdot \prod_{q\text{ used}}\#E_1(\mathbb{F}_q)\#E_2(\mathbb{F}_q)$ (zero `eclib`/CPS reliance).

---

## 4. Sealed Artifacts

All files under `neon2/ag59b/s4/` are sealed in `S4-REFEREE.sha256`:
- `S4-REFEREE.md`
- `referee_s4_part1_omega.gp`, `referee_s4_part1.out`
- `referee_s4_part2_qc_zcert.gp`, `referee_s4_part2.out`
