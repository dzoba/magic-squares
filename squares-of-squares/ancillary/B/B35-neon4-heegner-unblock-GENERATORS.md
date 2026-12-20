# Neon-4 Heegner Point Unblocking Report (`GENERATORS.md`)

- **Date:** 2026-12-09
- **Author:** Neon-4
- **Packet directory:** `minds-20261125/neon4/heegner-unblock/`
- **Pre-registered plan:** `PLAN.md` (written prior to any `ellheegner` / `heegner_point` call)
- **Tools:** PARI/GP `2.19.0` (`/opt/homebrew/bin/gp -f -q`, single-threaded per worker); SageMath `10.9` + `eclib` (`mwrank` / `mwrank_MordellWeil`); original Sol-2 `sol2/audit_fibres.py` + `sol2/aura_congruence` (`B = 10000`, `limit = 1600`)
- **Budget & hardware:** Strictly $\le 2$ cores; **`5.70 worker-wall-h` total** (`20,142.4 s = 5.60 h` Heegner + `~0.10 h` verification/sieving; `~3.8–4.0` true CPU-h under shared-machine load `31.5–56.8` on 16 cores), well inside the `~8 CPU-h` cap. **No ledger edits.**

---

## 1. Executive Verdict

**Pre-registered hypothesis confirmed (with exact height-bias qualification).** Gross–Zagier–Kolyvagin Heegner points (`ellheegner` in `/opt/homebrew/bin/gp`, accelerated by `ellbsd`-optimal isogeny-class selection in `ellisomat(E)`) unblocked **6 of the 8 distinct minimal models below $N = 10^9$ (75.0%) — 100% of all 6 models with $N < 5 \times 10^8$**, covering **15 of the 19 `SL1` cases below $10^9$ (78.9%)**:

- **`13` `SL1_UQ_88` unpointed ELS quartics** (`#1, #2, #3, #6`): every one now has an **explicit rational point $(x_0, y_0) \in C(\mathbb{Q})$** (with 6- to 12-digit coordinates — up to **$10^8\times$ beyond** Sol-2's $H = 10{,}000$ point search!) recovered deterministically from the saturated generator via the exact 2-covering preimage $H(x) - X(Q)f(x) = 0$.
- **`2` `SL1_PT_30` pointed curves** (`#4, #5`): generators of canonical height **`128.02`** (`60`-digit $x$) and **`128.24`** (`63`-digit $x$, saturated at exact index `2` from a **`226`-digit** dual-isogeny pullback of height `512.97`!).
- **Strictly unconditional rank-1 certification:** Every one of the 6 solved models (`15` cases) now has $\operatorname{rank} E(\mathbb{Q}) = 1$ certified **strictly unconditionally** (zero reliance on the unrefereed Oct 7, 2026 preprint): independent `eclib` `mwrank` 2-descent upper bound `eclib_ub = 1`, PARI `ellrank(E, 0, [P_sat]) == [1, 1]`, exact curve membership, infinite order, and full all-prime saturation (`max_prime = -1` in both Sage and `eclib`, cross-checked by PARI `ellsaturation(..., 1000)`).
- **Exact original downstream `SL1` sieve verdict:** All **15 / 15** unblocked cases were run through Sol-2's unmodified `sol2/audit_fibres.py` + `sol2/aura_congruence` at the original rank-1 bound **`B = 10000`**, `limit = 1600` (`138–150` good primes, `80,004` group points $\times$ `3` targets = `240,012` labels per component; `3,600,180` labels total), plus a supplemental exact check on all local survivors without `X.grid`'s `min(out) <= 0` drop. **No proper or signed 7-, 8-, or 9-square (nor Bremner grid) was found in the tested $[-10{,}000, 10{,}000] \times T$ range on any of the 15 components** (`0` proper new, `0` signed, `0` unresolved boundaries). *(This matches the finite search completeness of `SL1`/`BC31(d)` and is not a proof of non-existence for $|k| > 10{,}000$.)*
- **Conductor cliff & remaining cohorts:** Adversarial selection for 2-descent point-search failure produced unusually large canonical heights ($\hat{h} \in [53.4, 256.5]$), confirming `PLAN.md` §5: Phase 1's `600 s` / `1200 s` pass triggered the pre-registered 3-consecutive-timeout cliff rule at `#9, #10, #11` ($N = 1.17\text{–}2.34 \times 10^9$; `#12` also timed out at `P3 = 4.56B`). Even `#7` ($N = 7.78 \times 10^8$, `P3 = 1.67B`) and `#8` ($N = 8.75 \times 10^8$, `P3 = 1.57B`) project to `~2.5–3.3 CPU-h` each (`~4–5 wall-h` under current host load `31.5–56.8`), so the sweep stopped cleanly below budget at `5.70 worker-wall-h`. Every single curve in `ORB10` ($N \ge 7.59 \times 10^{11} / 1.25 \times 10^{12}$), `S5_G3` ($N \ge 2.62 \times 10^{14}$), `S4_B01` ($N \ge 1.57 \times 10^{15}$), and `G1` ($N \ge 6.34 \times 10^{16}$, up to $2.85 \times 10^{45}$) lies $10^3\text{–}10^{36}\times$ beyond Heegner reach.
- **Note on Sol-2's `REFEREE-UPGRADES.md` Orb 10 twist correction:** Sol-2 identified that `ORB10` `#74` (`job2579_c0`) in Neon's `UPGRADES.md` was computed on a wrong quadratic twist; on its actual minimal model (`[1,0,0,-10403693063425,-5798603998728757375]`, $N = 759{,}051{,}975{,}990$), Sol-2 already exhibited an explicit point of infinite order, leaving `4` generator-blocked `ORB10` rows (`205` generator-blocked cases across `160` distinct $E_{\min}$ overall; all `4` remain in Tier D at $N \in [1.25\times 10^{12}, 1.73\times 10^{13}]$).

---

## 2. Unblocked Curves & Downstream Sieve Certificates (All 15 Unblocked Cases, Models `#1–#6`)

Every saturated generator $P_{\mathrm{sat}} = (x, y) \in E_{\min}(\mathbb{Q})$ below is independently verified by `independent_cert.py` (`ALL_CHECKS_PASSED` in `28.12 s`): exact Weierstrass membership in Sage and `/opt/homebrew/bin/gp`, infinite order in both, height agreement $< 10^{-6}$, `eclib_ub = 1`, `pari_ellrank = [1, 1]`, full saturation `idx = 1, ok = True` at all primes (`max_prime = -1`), and exact 2-covering verification $y_0^2 = f(x_0)$ with $\pi(x_0, y_0) \in \{\pm P_{\mathrm{sat}} + T\}$ on all 13 `SL1_UQ_88` quartics.

### 2.1 Exact Saturated Generators per Distinct Minimal Model (`#1–#6`)

| Model | $N$ | Minimal Model $E_{\min}$ | Heegner Method & Discriminant | Canonical Height $\hat{h}(P_{\mathrm{sat}})$ | Saturation (`raw -> sat`) | Exact Saturated Generator $P_{\mathrm{sat}} = (x, y)$ on $E_{\min}$ |
|---:|---:|---|---|---:|---|---|
| **#1** | `11265506` | `[1, -1, 1, 875621, 220876475]` | `ellheegner(E, k=1)`, $D = -607$, `117.5 s` | `53.376372` | `idx = 1`, `ok = True` (`max_prime=-1`, PARI `1000`: `1`); `#T = 4` | `x = 51163609083404921249593659/235334113017386769906025`, `y = 2331320074710039563674199957088984272342/114163513924837239339499531048995125` (`26` digits) |
| **#2** | `49728288` | `[0, -1, 0, -13994402, -20105117760]` | `ellheegner(iso_k=2, h_fac=0.5)` + dual 2-isogeny, $D = -311$, `1084.6 s` | `117.778048` (`58.889` on $E_2$) | `idx = 1`, `ok = True` (`max_prime=-1`, PARI `1000`: `1`); `#T = 4` | `x = -238883719796046765291421367042062042778786507844040559/110341526150989194902853757270409527717192424526400`, `y = 7352257183012828005343701123957398607495995122000274747473194267644866629185561/1159066836016566106527895391119922183889492968010696931602805228393022912000` (`54` digits) |
| **#3** | `152664386` | `[1, -1, 1, -39760999, 95856599055]` | `ellheegner(E, k=1)`, $D = -727$, `1676.3 s` | `81.495061` | `idx = 1`, `ok = True` (`max_prime=-1`, PARI `1000`: `1`); `#T = 4` | `x = 1800111704162552586610873766462015197987/539228357187586705685940466325377689`, `y = 6387444443219774056212289414749899760742930804661816497174/395967083239377435118503096281060834759432808888327363` (`40` digits) |
| **#4** | `161144256` | `[0, 1, 0, -31321111297, 2051554363165535]` | `ellheegner(E, k=1)`, $D = -4247$, `2732.0 s` | `128.017453` | `idx = 1`, `ok = True` (`max_prime=-1`, PARI `1000`: `1`); `#T = 4` | `x = 159528299001196827594500304052900567061705465241758965639645/444665726616542990197076241519706524187778258839499089`, `y = 57028966969727746527872342067287774438797332859179544486193509241163060673766404981134420/296517606009372031195972745472664795301835366675036701356497694343071091793844313` (`60` digits) |
| **#5** | `162829632` | `[0, -1, 0, -2832699439617, -1678199660385158655]` | `ellheegner(iso_k=3, h_fac=0.5)` + dual 2-isogeny, $D = -2247$, `1618.2 s` | `128.243385` (raw pullback `512.974`, `226` digits) | **`idx = 2`**, `ok = True` (`max_prime=-1`, PARI `1000`: `1`); `#T = 4` | `x = -213219307888016781310670096543020170041175512019570472472493279/200448787143412227388667608680827048151001266873456088225`, `y = -1028751544830040000432468609850149044887409401691938078057621032362445006767402710779260370944/2837952676409473933744211102146483501397452243592663902753254252282738537238372416625` (`63` digits) |
| **#6** | `229337990` | `[1, -1, 1, -235444837, 1339869243549]` | `ellheegner(E, k=1)`, $D = -1039$, `3313.6 s` | `65.534412` | `idx = 1`, `ok = True` (`max_prime=-1`, PARI `1000`: `1`); `#T = 4` | `x = 546161000695033842158356199943/36879070668146843621910049`, `y = 233331507225133684022016311265531999095609928/223959739057909252927167915637392555343` (`30` digits) |

*(Full 226-digit raw dual-isogeny pullback on `#5` is archived verbatim in `heegner_results.jsonl` and `verified_and_sieved.json`; $P_{\mathrm{raw}} = \pm 2 P_{\mathrm{sat}} + T$ verified exactly.)*

### 2.2 One-Row-per-Case Downstream Conclusions (All 15 Unblocked Cases)

| # | Case ID (Surface, Orbit, $u$) | Subcohort | Conductor $N$ | Generator (`#model`, $\hat{h}_{\mathrm{sat}}$, sat) | Recovered 2-Covering Quartic Origin $(x_0, y_0)$ | Downstream `SL1` `B=10000` Sieve (`sol2/audit_fibres.py` + `aura_congruence`) |
|---:|---|---|---:|---|---|---|
| 1 | `SL1_OPE_163_orb14_k8_0_Orb46_u=-1/5` | `SL1_UQ_88` | `11265506` | `#1`, `h=53.376`, `idx=1` | `(-115967/963276, 8384953268639/927900652176)` (`6` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `141` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`15.4s`) |
| 2 | `SL1_OPE_164_orb14_k8_0_Orb57_u=-7/2` | `SL1_UQ_88` | `11265506` | `#1`, `h=53.376`, `idx=1` | `(-115967/963276, 8384953268639/927900652176)` (`6` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `141` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`12.7s`) |
| 3 | `SL1_OPE_165_orb14_k8_0_Orb57_u=2/7` | `SL1_UQ_88` | `11265506` | `#1`, `h=53.376`, `idx=1` | `(963276/115967, 8384953268639/13448345089)` (`6` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `140` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`12.7s`) |
| 4 | `SL1_OPE_166_orb14_k8_0_Orb59_u=1/5` | `SL1_UQ_88` | `11265506` | `#1`, `h=53.376`, `idx=1` | `(115967/963276, 8384953268639/927900652176)` (`6` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `141` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`12.8s`) |
| 5 | `SL1_OPE_167_orb14_k8_0_Orb63_u=-2/7` | `SL1_UQ_88` | `11265506` | `#1`, `h=53.376`, `idx=1` | `(-963276/115967, 8384953268639/13448345089)` (`6` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `140` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`15.1s`) |
| 6 | `SL1_OPE_168_orb14_k8_0_Orb63_u=7/2` | `SL1_UQ_88` | `11265506` | `#1`, `h=53.376`, `idx=1` | `(115967/963276, 8384953268639/927900652176)` (`6` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `141` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`14.0s`) |
| 7 | `SL1_OPE_32_orb11_k8_0_Orb27_u=-10` | `SL1_UQ_88` | `49728288` | `#2`, `h=117.778`, `idx=1` | `(-699315614136/754834360435, 190329331003158385374444578/569774911693315493389225)` (`12` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `148` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`14.2s`) |
| 8 | `SL1_OPE_33_orb11_k8_0_Orb27_u=-7/9` | `SL1_UQ_88` | `49728288` | `#2`, `h=117.778`, `idx=1` | `(754834360435/699315614136, 95164665501579192687222289/9903107145531819571286544)` (`12` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `148` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`14.2s`) |
| 9 | `SL1_OPE_35_orb11_k8_0_Orb27_u=8` | `SL1_UQ_88` | `49728288` | `#2`, `h=117.778`, `idx=1` | `(754834360435/699315614136, 95164665501579192687222289/244521164087205421513248)` (`12` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `148` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`15.3s`) |
| 10 | `SL1_OPE_184_orb14_k8_0_Orb69_u=4/7` | `SL1_UQ_88` | `152664386` | `#3`, `h=81.495`, `idx=1` | `(307676267/262036314, 3058220145424202183/68663029854706596)` (`9` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `150` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`16.5s`) |
| 11 | `SL1_OPE_207_orb14_k8_0_Orb73_u=4/7` | `SL1_UQ_88` | `152664386` | `#3`, `h=81.495`, `idx=1` | `(-307676267/262036314, 3058220145424202183/68663029854706596)` (`9` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `150` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`15.6s`) |
| 12 | `SL1_POI_160_orb14_k8_0_Orb38_u=7/2` | `SL1_PT_30` | `161144256` | `#4`, `h=128.017`, `idx=1` | *(already pointed, `H <= 10000`)* | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `148` primes (`lim=1600`), `4` local survivors (all degenerate/rejected), `0` proper/signed/unresolved (`26.0s`) |
| 13 | `SL1_POI_157_orb14_k8_0_Orb38_u=1/6` | `SL1_PT_30` | `162829632` | `#5`, `h=128.243`, **`idx=2`** | *(already pointed, `H <= 10000`)* | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `146` primes (`lim=1600`), `4` local survivors (all degenerate/rejected), `0` proper/signed/unresolved (`27.3s`) |
| 14 | `SL1_OPE_170_orb14_k8_0_Orb69_u=-2/5` | `SL1_UQ_88` | `229337990` | `#6`, `h=65.534`, `idx=1` | `(7389161/4372282, 2665965374538073/19116849887524)` (`7` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `138` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`22.7s`) |
| 15 | `SL1_OPE_193_orb14_k8_0_Orb73_u=-2/5` | `SL1_UQ_88` | `229337990` | `#6`, `h=65.534`, `idx=1` | `(-7389161/4372282, 2665965374538073/19116849887524)` (`7` dig) | **UNCONDITIONAL RANK 1 & SIEVED (`B=10000`):** `138` primes (`lim=1600`), `0` survivors, `0` proper/signed/unresolved (`22.3s`) |

---

## 3. Empirical Heegner Scaling & Measured Conductor Cliff (`#1–#12`)

Every curve attempted in Phase 1 (`600 s` Tier A, `1200 s` Tier B until 3 consecutive timeouts past $10^9$) and Phase 2 (`1800 s` on `#2–#3`, `4800 s` on `#4–#6`) logged PARI's exact internal debug telemetry (`Expected height`, `prec_digits`, fundamental Heegner discriminant $D$, class number $h(D)$, and stage-3 Fourier cutoff $P_3 \approx P_1^2$):

| Model | $N$ | Cases | `iso_k` (`h_fac`) | `exp_h` on $E_k$ | `prec` | $D$ ($h(D)$) | $P_3$ (Stage-3 terms) | Phase 1 (`600/1200s`) | Phase 2 (`1800/4800s`) | PARI `heegner_psi` CPU |
|---:|---:|---|---:|---:|---:|---|---:|---|---|---:|
| **#1** | `11,265,506` | `6` `SL1_UQ_88` | `1` (`1.0`) | `53.38` | `99` | `-607` (`13`) | `32.9M` | **OK (`117.5 s`)** | — | `89.2 s` |
| **#2** | `49,728,288` | `3` `SL1_UQ_88` | `2` (`0.5`) | `58.89` *(was `117.78`)* | `94` *(was `142`)* | `-311` (`19`) | `196.6M` *(was `256.2M`)* | TIMEOUT (`600 s`) | **OK (`1084.6 s`)** | `673.1 s` |
| **#3** | `152,664,386` | `2` `SL1_UQ_88` | `1` (`1.0`) | `81.50` | `123` | `-727` (`13`) | `233.6M` | TIMEOUT (`600 s`) | **OK (`1676.3 s`)** | `1031.3 s` |
| **#4** | `161,144,256` | `1` `SL1_PT_30` | `1` (`1.0`) | `128.02` | `152` | `-4247` (`62`) | `235.7M` | TIMEOUT (`600 s`) | **OK (`2732.0 s`)** | `1753.3 s` |
| **#5** | `162,829,632` | `1` `SL1_PT_30` | `3` (`0.5`) | `256.49` *(raw `512.97`)* | `252` | `-2247` (`20`) | `239.5M` | TIMEOUT (`600 s`) | **OK (`1618.2 s`)** | `1188.8 s` |
| **#6** | `229,337,990` | `2` `SL1_UQ_88` | `1` (`1.0`) | `65.53` | `104` | `-1039` (`23`) | `527.5M` | TIMEOUT (`600 s`) | **OK (`3313.6 s`)** | `2316.6 s` |
| **#7** | `777,955,152` | `2` `SL1_UQ_88` | `2` (`0.5`) | `59.39` | `101` | `-287` (`14`) | `1,671.4M` (`P1=40883`) | TIMEOUT (`600 s`) | stopped (est. `2.5–3.1 CPU-h`) | — |
| **#8** | `875,101,990` | `2` `SL1_UQ_88` | `1` (`1.0`) | `76.12` | `112` | `-1879` (`27`) | `1,566.7M` (`P1=39581`) | TIMEOUT (`600 s`) | stopped (est. `2.6–3.3 CPU-h`) | — |
| **#9** | `1,168,265,280` | `1` `SL1_PT_30` | `3` (`0.5`) | `101.99` | `139` | `-2015` (`52`) | `1,165.6M` (`P1=34141`, 512MB stack) | TIMEOUT (`1200 s`, cliff #1) | stopped | — |
| **#10** | `1,557,231,456` | `1` `SL1_UQ_88` | `2` (`0.5`) | `77.65` | `109` | `-527` (`18`) | `2,588.1M` (`P1=50873`) | TIMEOUT (`1200 s`, cliff #2) | stopped | — |
| **#11** | `2,343,759,024` | `1` `SL1_PT_30` | `2` (`0.5`) | `83.87` | `123` | `-1527` (`14`) | `2,474.2M` (`P1=49741`) | TIMEOUT (`1200 s`, cliff #3 -> **STOP**) | stopped | — |
| **#12** | `3,327,769,920` | `1` `SL1_PT_30` | `6` (`0.25`) | `77.80` *(was `311.21`)* | `126` | `-935` (`28`) | `4,561.2M` (`P1=67537`) | TIMEOUT (`1200 s`, in-flight) | stopped | — |

**Key algorithmic lessons:**
1. **Isogeny-class BSD-height minimization (`ellbsd` over `ellisomat(E)`):** 12 of the 19 models with $N \le 10^{10}$ admit a 2- or 4-isogenous curve whose BSD expected height is `0.5×` or `0.25×` that of $E_{\min}$. On `#2`, this cut `prec` from `142 -> 94` and $P_3$ from `256.2M -> 196.6M` (nearly halving runtime). On `#5`, running on `k=3` (`h_fac = 0.5`) yielded a `226`-digit dual-isogeny pullback of height `512.97`, which full saturation cleanly divided by `2` to the `63`-digit primitive generator (`h = 128.24`).
2. **Why adversarial height bias shifts the practical cliff slightly below $10^9$:** Because these curves were filtered by failure of 2-descent point search, their generators have canonical heights `53.4–128.2` (vs `< 20` on generic rank-1 curves), forcing `prec = 94–252` digits and driving $P_3$ above `1.5 billion` terms already by $N \approx 7.8 \times 10^8$. `#7` and `#8` remain feasible if given `~2.5–3.5 CPU-h` each on an unloaded machine; all `121` models with $N > 10^{11}$ (`ORB10`, `S5_G3`, `S4_B01`, `G1`) are completely inaccessible to Heegner-point Fourier summation.

---

## 4. Remaining Unresolved Curves (`#7–#161`: 155 Distinct $E_{\min}$, 191 Pre-Registered Cases / 190 After `job2579_c0` Correction)

| Model | Case ID(s) | Conductor $N$ | Cohort(s) | Heegner Outcome | Height Info | Saturation | Downstream Status |
|---:|---|---:|---|---|---|---|---|
| 7 | SL1_OPE_75_orb12_k8_0_Orb28_u=-3/4, SL1_OPE_84_orb12_k8_0_Orb28_u=3/4 | `777955152` | SL1_UQ_88 | timeout (600s; D=-287, prec=101) | exp_h=59.4 | — | gen-blocked (Tier A/B cliff) |
| 8 | SL1_OPE_182_orb14_k8_0_Orb69_u=2/5, SL1_OPE_205_orb14_k8_0_Orb73_u=2/5 | `875101990` | SL1_UQ_88 | timeout (600s; D=-1879, prec=112) | exp_h=76.1 | — | gen-blocked (Tier A/B cliff) |
| 9 | SL1_POI_158_orb14_k8_0_Orb38_u=1/8 | `1168265280` | SL1_PT_30 | timeout (1200s; D=-2015, prec=139) | exp_h=102.0 | — | gen-blocked (Tier A/B cliff) |
| 10 | SL1_OPE_36_orb11_k8_0_Orb27_u=8/3 | `1557231456` | SL1_UQ_88 | timeout (1200s; D=-527, prec=109) | exp_h=77.7 | — | gen-blocked (Tier A/B cliff) |
| 11 | SL1_POI_48_orb12_k8_0_Orb12_u=7/6 | `2343759024` | SL1_PT_30 | timeout (1200s; D=-1527, prec=123) | exp_h=83.9 | — | gen-blocked (Tier A/B cliff) |
| 12 | SL1_POI_155_orb14_k8_0_Orb38_u=-5/8 | `3327769920` | SL1_PT_30 | timeout (1200s; D=-935, prec=126) | exp_h=77.8 | — | gen-blocked (Tier A/B cliff) |
| 13 | SL1_OPE_171_orb14_k8_0_Orb69_u=-2/7, SL1_OPE_194_orb14_k8_0_Orb73_u=-2/7 | `3853263554` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 14 | SL1_POI_159_orb14_k8_0_Orb38_u=3/8 | `4113534144` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 15 | SL1_POI_47_orb12_k8_0_Orb12_u=3/8 | `5121806448` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 16 | SL1_POI_46_orb12_k8_0_Orb12_u=-7/8 | `5247656016` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 17 | SL1_OPE_72_orb12_k8_0_Orb28_u=-1/7, SL1_OPE_81_orb12_k8_0_Orb28_u=1/7 | `5989217808` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 18 | SL1_POI_68_orb12_k8_0_Orb24_u=8/3 | `6249723584` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 19 | SL1_OPE_172_orb14_k8_0_Orb69_u=-2/9, SL1_OPE_195_orb14_k8_0_Orb73_u=-2/9 | `8868797994` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 20 | SL1_POI_154_orb14_k8_0_Orb38_u=-1/10 | `12223360320` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 21 | SL1_POI_161_orb14_k8_0_Orb38_u=7/5 | `12905538240` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 22 | SL1_POI_45_orb12_k8_0_Orb12_u=-5/8 | `14076206448` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 23 | SL1_POI_156_orb14_k8_0_Orb38_u=-5/9 | `16960090560` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 24 | SL1_OPE_73_orb12_k8_0_Orb28_u=-1/8, SL1_OPE_82_orb12_k8_0_Orb28_u=1/8 | `17163108336` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 25 | SL1_OPE_78_orb12_k8_0_Orb28_u=-7/8, SL1_OPE_87_orb12_k8_0_Orb28_u=7/8 | `22953337680` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 26 | SL1_OPE_41_orb12_k4_0_Orb0_u=3/8 | `25600845504` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 27 | SL1_OPE_70_orb12_k8_0_Orb25_u=10 | `25651300830` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 28 | SL1_POI_162_orb14_k8_0_Orb41_u=5/9 | `27910166592` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 29 | SL1_OPE_34_orb11_k8_0_Orb27_u=10/9 | `37777453152` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 30 | SL1_OPE_53_orb12_k8_0_Orb15_u=-7/6 | `40812106440` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 31 | SL1_OPE_117_orb12_k8_0_Orb3_u=7 | `42655363200` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 32 | SL1_OPE_77_orb12_k8_0_Orb28_u=-5/6, SL1_OPE_86_orb12_k8_0_Orb28_u=5/6 | `43956708240` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 33 | SL1_OPE_76_orb12_k8_0_Orb28_u=-3/8, SL1_OPE_85_orb12_k8_0_Orb28_u=3/8 | `51090569040` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 34 | SL1_OPE_39_orb12_k4_0_Orb0_u=-9/8 | `55740096960` | SL1_UQ_T2_4 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 35 | SL1_OPE_169_orb14_k8_0_Orb69_u=-1/6, SL1_OPE_192_orb14_k8_0_Orb73_u=-1/6 | `56320396986` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 36 | SL1_POI_44_orb12_k8_0_Orb12_u=-1/9 | `60107163216` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 37 | SL1_OPE_175_orb14_k8_0_Orb69_u=-7/4, SL1_OPE_198_orb14_k8_0_Orb73_u=-7/4 | `61262201966` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 38 | SL1_POI_43_orb12_k8_0_Orb11_u=9/8 | `67844564160` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 39 | SL1_OPE_173_orb14_k8_0_Orb69_u=-5/8, SL1_OPE_196_orb14_k8_0_Orb73_u=-5/8 | `90771500890` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 40 | SL1_OPE_38_orb12_k4_0_Orb0_u=-3/8 | `95805071040` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 41 | SL1_OPE_74_orb12_k8_0_Orb28_u=-1/9, SL1_OPE_83_orb12_k8_0_Orb28_u=1/9 | `104404992720` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 42 | SL1_OPE_80_orb12_k8_0_Orb28_u=-9/7, SL1_OPE_89_orb12_k8_0_Orb28_u=9/7 | `146736425136` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 43 | SL1_OPE_180_orb14_k8_0_Orb69_u=1/8, SL1_OPE_203_orb14_k8_0_Orb73_u=1/8 | `157087622398` | SL1_UQ_T2_4 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 44 | SL1_OPE_69_orb12_k8_0_Orb25_u=-10 | `160596044510` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 45 | SL1_OPE_40_orb12_k4_0_Orb0_u=1/10 | `274281683520` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 46 | SL1_OPE_107_orb12_k8_0_Orb3_u=1/6 | `295662044288` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 47 | SL1_OPE_178_orb14_k8_0_Orb69_u=-9/5, SL1_OPE_201_orb14_k8_0_Orb73_u=-9/5 | `529535971230` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 48 | SL1_OPE_185_orb14_k8_0_Orb69_u=5/6, SL1_OPE_208_orb14_k8_0_Orb73_u=5/6 | `547501957170` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 49 | SL1_OPE_179_orb14_k8_0_Orb69_u=-9/8, SL1_OPE_202_orb14_k8_0_Orb73_u=-9/8 | `648598515366` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 50 | SL1_OPE_79_orb12_k8_0_Orb28_u=-7/9, SL1_OPE_88_orb12_k8_0_Orb28_u=7/9 | `704751666864` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 51 | SL1_OPE_176_orb14_k8_0_Orb69_u=-7/5, SL1_OPE_199_orb14_k8_0_Orb73_u=-7/5 | `738991711430` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 52 | SL1_OPE_181_orb14_k8_0_Orb69_u=1/9, SL1_OPE_204_orb14_k8_0_Orb73_u=1/9 | `943193439066` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 53 | SL1_POI_42_orb12_k8_0_Orb11_u=-9/4 | `952275179328` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 54 | SL1_OPE_96_orb12_k8_0_Orb3_u=-5/3 | `1146437161088` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 55 | ORB10_job3563_c0_k10_orb8_u=-7/8 | `1254284273022` | ORB10 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 56 | SL1_OPE_114_orb12_k8_0_Orb3_u=5 | `1271591454848` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 57 | SL1_OPE_186_orb14_k8_0_Orb69_u=7/8, SL1_OPE_209_orb14_k8_0_Orb73_u=7/8 | `1434374165266` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 58 | SL1_OPE_183_orb14_k8_0_Orb69_u=3/7, SL1_OPE_206_orb14_k8_0_Orb73_u=3/7 | `1792545812358` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 59 | SL1_POI_71_orb12_k8_0_Orb26_u=-9/4 | `2925230819520` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 60 | ORB10_job3570_c0_k6_orb3_u=7/8 | `2961222020526` | ORB10 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 61 | SL1_OPE_177_orb14_k8_0_Orb69_u=-7/9, SL1_OPE_200_orb14_k8_0_Orb73_u=-7/9 | `3044652178218` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 62 | SL1_OPE_100_orb12_k8_0_Orb3_u=-7/6 | `3220884434048` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 63 | SL1_OPE_122_orb12_k8_0_Orb3_u=9/2 | `4339175188608` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 64 | SL1_POI_189_orb14_k8_0_Orb71_u=-5/8, SL1_POI_191_orb14_k8_0_Orb71_u=5/8, SL1_POI_212_orb14_k8_0_Orb74_u=-5/8, SL1_POI_214_orb14_k8_0_Orb74_u=5/8 | `5380475870630` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 65 | SL1_OPE_98_orb12_k8_0_Orb3_u=-5/8 | `5713768427648` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 66 | SL1_POI_64_orb12_k8_0_Orb23_u=4/9 | `6896736859584` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 67 | SL1_OPE_113_orb12_k8_0_Orb3_u=4/5 | `7283065116800` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 68 | ORB10_job2456_c0_k10_orb8_u=7/6 | `7870322602428` | ORB10 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 69 | SL1_OPE_111_orb12_k8_0_Orb3_u=2/5 | `13851900316800` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 70 | SL1_POI_62_orb12_k8_0_Orb23_u=-9 | `14652942088512` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 71 | ORB10_job4136_c0_k10_orb6,k10_orb11_u=-1/9 | `17250663854298` | ORB10 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 72 | SL1_POI_188_orb14_k8_0_Orb71_u=-1/10, SL1_POI_190_orb14_k8_0_Orb71_u=1/10, SL1_POI_211_orb14_k8_0_Orb74_u=-1/10, SL1_POI_213_orb14_k8_0_Orb74_u=1/10 | `20960052095990` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 73 | SL1_OPE_104_orb12_k8_0_Orb3_u=-9/5 | `22468053916800` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 74 | ORB10_job2579_c0_k10_orb8_u=-2/7 | `24289663231680` | ORB10 | not attempted (past 3-streak cliff > 10^9) | — | — | ORB10 wrong twist in UPGRADES.md; actual N=7.59e11 has explicit pt in Sol-2 REFEREE-UPGRADES.md |
| 75 | SL1_OPE_102_orb12_k8_0_Orb3_u=-8/7 | `26215635005568` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 76 | SL1_POI_66_orb12_k8_0_Orb23_u=6/7 | `28541426297280` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 77 | SL1_POI_63_orb12_k8_0_Orb23_u=-9/2 | `34235529679680` | SL1_PT_30 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 78 | SL1_OPE_112_orb12_k8_0_Orb3_u=3/8 | `35434863974528` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 79 | SL1_OPE_119_orb12_k8_0_Orb3_u=7/5 | `79282254108800` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 80 | SL1_OPE_115_orb12_k8_0_Orb3_u=5/2 | `84887114352768` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 81 | SL1_OPE_103_orb12_k8_0_Orb3_u=-9/10 | `148509789936768` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 82 | S5_G3_37/64_3456 | `262458022848630` | S5_G3_GZK | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 83 | SL1_OPE_97_orb12_k8_0_Orb3_u=-5/7 | `303623544601728` | SL1_UQ_T2_4 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 84 | S4_B01_20/61_3456 | `1569319403845830` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 85 | S4_B01_32/57_3456 | `1811601435161910` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 86 | SL1_OPE_95_orb12_k8_0_Orb3_u=-4/9 | `2096343410460800` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 87 | SL1_OPE_123_orb12_k8_0_Orb3_u=9/4 | `12002386209694848` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 88 | SL1_OPE_101_orb12_k8_0_Orb3_u=-7/8 | `15319049900277888` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 89 | SL1_OPE_106_orb12_k8_0_Orb3_u=-9/8 | `19125596089987200` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 90 | G1_56/135_3456 | `63386880095656110` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 91 | SL1_OPE_90_orb12_k8_0_Orb3_u=-1/10 | `65431704890115200` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 92 | S4_B01_38/65_3456 | `72125375045835930` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 93 | SL1_OPE_121_orb12_k8_0_Orb3_u=9/10 | `80088952713091200` | SL1_UQ_88 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 94 | S4_B01_64/91_3456 | `123770283356191290` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 95 | S4_B01_80/83_3456 | `135702582237337710` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 96 | S4_B01_25/84_3456 | `246030674847692910` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 97 | S4_B01_50/87_3456, S5_G3_50/87_3456 | `317145456176736390` | S4_B01,S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 98 | S4_B01_11/96_3456 | `438616951106216190` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 99 | S4_B01_81/94_3456 | `447898360830596130` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 100 | S4_B01_32/97_3456 | `539159194447115970` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 101 | S4_B01_37/76_3456 | `540462309794018430` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 102 | S4_B01_50/73_3456 | `732206098281870870` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 103 | S4_B01_3/86_3456 | `766345829559710190` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 104 | S4_B01_55/96_3456 | `1830266897921447370` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 105 | S4_B01_58/83_3456, S5_G3_58/83_3456 | `2793279218945894490` | S4_B01,S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 106 | S4_B01_17/64_1246 | `3460292806782456390` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 107 | S5_G3_19/86_3456 | `3460742333124850830` | S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 108 | S4_B01_27/64_1246 | `4644443545016760030` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 109 | S4_B01_58/67_1235, S5_G3_58/67_1235 | `4736378285638029015` | S4_B01,S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 110 | S4_B01_27/44_1246 | `7583904724751342130` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 111 | S4_B01_58/95_3456 | `11515043723858599470` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 112 | S4_B01_87/92_3456 | `14669975414273573730` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 113 | G1_42/113_3456 | `23539773701651102490` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 114 | S4_B01_43/48_1235 | `27521008738083923790` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 115 | S5_G3_25/64_1246 | `36505771891074860010` | S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 116 | S4_B01_43/46_1246 | `74181989771777208945` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 117 | S4_B01_35/54_1246 | `94691009373643185405` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 118 | S4_B01_56/67_1235 | `114255273474736827510` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 119 | S4_B01_58/81_1246 | `127675487718180911145` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 120 | S4_B01_31/90_1235 | `180182281522819648215` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 121 | S4_B01_59/64_1235 | `201272283330286080570` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 122 | S4_B01_67/68_1246 | `242669783329575395430` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 123 | G1_64/193_3456 | `258639204325097196930` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 124 | S4_B01_26/75_1246 | `453562304720853167385` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 125 | G1_56/135_1235 | `478715077536287205390` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 126 | S4_B01_38/59_1246 | `489730798623475497585` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 127 | S4_B01_40/99_1235 | `563831915049530543130` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 128 | S5_G3_61/88_1235 | `582094486834422992430` | S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 129 | S4_B01_6/73_1235 | `663282209552804036895` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 130 | S4_B01_27/80_1246, S5_G3_27/80_1246 | `912718039941109524270` | S4_B01,S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 131 | G1_120/143_3456 | `1032096627986726011710` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 132 | S4_B01_86/89_1246 | `1390948429684232212395` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 133 | S4_B01_17/76_1235 | `1410800246175761538630` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 134 | S4_B01_56/83_1246 | `1716388552900503335490` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 135 | S5_G3_74/81_1235 | `2084509099104275782365` | S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 136 | S4_B01_59/76_1235 | `2299419099127499698590` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 137 | S4_B01_13/88_1246 | `2703534739111139123190` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 138 | S4_B01_35/72_1246 | `2926328109090945285090` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 139 | S5_G3_64/91_1246 | `3349028651216903488470` | S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 140 | S4_B01_67/70_1235 | `6841731544735568449395` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 141 | S4_B01_47/92_1235 | `6887079683321703646170` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 142 | S4_B01_64/93_1235, S5_G3_64/93_1235 | `8587545368330594914230` | S4_B01,S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 143 | S4_B01_7/100_1246 | `9130486657808675771430` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 144 | S4_B01_81/100_1246, S5_G3_81/100_1246 | `11072483186827479912030` | S4_B01,S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 145 | S4_B01_69/80_1246 | `22831052185082859779490` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 146 | S5_G3_35/74_1246 | `23282917948555036129995` | S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 147 | S4_B01_39/74_1246 | `27883352604258913522215` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 148 | S4_B01_59/100_1235 | `28700343041936586469410` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 149 | S5_G3_53/98_1246 | `40268093632676367714165` | S5_G3 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 150 | S4_B01_22/95_1246 | `45389175527282645321835` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 151 | S4_B01_12/95_1246 | `54041354435096317460730` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 152 | S4_B01_54/95_1246 | `69854513570083852044585` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 153 | S4_B01_78/97_1246 | `208867989546075687701055` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 154 | S4_B01_86/91_1246 | `233083501001602253371005` | S4_B01 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 155 | G1_79/120_1235 | `1169822024209450526599230` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 156 | G1_42/113_1246 | `2455632078127845596882385` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 157 | G1_64/193_1235 | `3980359378597654952906370` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 158 | G1_120/143_1235 | `25741723769941169164707390` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 159 | G1_64/193_1246 | `77399541675554011392873090` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 160 | G1_42/113_E- | `331437996770118587203477820669495610575133600` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |
| 161 | G1_79/120_E- | `2850063916592947033092788433871120223815672800` | G1 | not attempted (past 3-streak cliff > 10^9) | — | — | gen-blocked (N beyond Heegner reach) |

---

## 5. Independent Verification, Positive Controls & Sealed Packet Contents

- **Positive controls:**
  - `37a1` (`N = 37`): PARI `/opt/homebrew/bin/gp` `ellheegner` (`6 ms`) and Sage `E.heegner_point(-7).point_exact()` (`1.05 s`) both recover generators of identical height `0.05111140823996884` (`(0,0)` / `(0,-1)`).
  - `58a1` (`N = 58`): Sage `heegner_point(-7).point_exact()` recovers `(1,-1)` (`h = 0.169681`).
  - `E_{157}` (`N = 788,768`, famous high-height congruent-number curve): PARI `ellheegner` recovers the exact 26-digit generator (`h = 54.600889`) in `1.13 s` on $E$ and `1.27 s` via BSD-optimal `iso_k = 3` (`h_k = 27.300445`) pulled back by dual 2-isogeny; Sage's Python `E.heegner_point(-111).point_exact()` failed with `ValueError: insufficient precision` (up to `prec = 300`), and `#1` (`N = 11.27M`) timed out at `30 s` in Sage `heegner_point`, confirming PARI C `ellheegner` is required at $N \ge 10^7$ while Sage + `eclib` provide the independent algebraic certification.
- **Standalone verification replay:** Running `DOT_SAGE=/tmp/.sage_ref /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python independent_cert.py` inside this folder verifies all 6 models and all 15 cases directly from the sealed files in `< 30 s` (`ALL_CHECKS_PASSED`: `6/6` exact curve membership, infinite order, height agreement `< 1e-6`, `eclib_ub = 1`, `pari_ellrank = [1, 1]`, `eclib_sat_ok = True` at `idx = 1`, `13/13` exact quartic point & 2-covering image checks, `15/15` clean `B = 10000` sieves).
- **Sealed packet files (all inside `neon4/heegner-unblock/` and hashed in `SHA256SUMS`; zero unsealed scratch dependencies):**
  - `BRIEF.md` — moderator assignment brief
  - `PLAN.md` — pre-registered plan & complete 161-model / 206-case conductor table
  - `GENERATORS.md` — this report
  - `build_inventory.py` — conductor & Selmer inventory extraction script
  - `run_heegner.py` — BSD-optimal isogeny-class PARI `/opt/homebrew/bin/gp` Heegner runner
  - `verify_and_sieve.py` — saturation, 2-covering preimage recovery & exact `sol2/audit_fibres.py` `B = 10000` sieve runner
  - `independent_cert.py` — standalone verifier (PARI + Sage + `eclib`)
  - `inventory_models.json` — all 161 distinct minimal models + 15 solved `Q_str` polynomials
  - `heegner_results.jsonl` — all 18 raw Phase 1 & Phase 2 Heegner run records with exact PARI debug telemetry
  - `verified_and_sieved.json` — exact generators, saturation, 2-covering origins, and `B = 10000` sieve outputs
  - `independent_cert.json` — standalone verification certificate output
  - `SHA256SUMS` — SHA-256 freeze manifest covering all 11 files above
