# TASK-AG59B-AFH-XIT — Clean-Room Referee Report: Rank 1 for $F_{28}$ over $\mathbb{Q}(\sqrt{2})$ (Neon-3)

**Verdict: PASS — $\mathrm{rank}\,F_{28}(\mathbb{Q}(\sqrt{2})) = 1$ IS 100% INDEPENDENTLY PROVED IN PURE PARI/GP 2.19.0 (ZERO MAGMA, ZERO GRH, ZERO EXTERNAL CASSELS–TATE RELIANCE).**

In addition to auditing Lava's Magma run outputs as data, we eliminated Magma completely from the rank-1 proof by implementing a **first-principles Brauer–Manin / Cassels (1998) obstruction proof** on the full-2-torsion 2-isogenous curve $E' = E / \langle (0,0) \rangle$ over $K = \mathbb{Q}(\sqrt{2})$ in pure PARI/GP 2.19.0 (`verify_f28_rank1.gp`, 17.53 s on 1 local core). **Nothing in the rank-1 theorem rests on Magma.**

---

## 1. Exactly What Is Verified Independently vs. What Rests on Magma

| Component of the Rank-1 Claim for $F_{28}$ | Status | Method & Independence |
|---|---|---|
| Identification of $F_{28}$ with S1 `r150-s1` (`CTL2-afh xi_T`, Case 2 `{1,5},{2,5}`) and exact $K$-isomorphism with Lava's working model $E_L$ | **100% Verified Independently (PARI/GP)** | Direct re-derivation from Claude-2's frozen `twists_CTL2-afh.gp` (`743e0bdf...`). With $s_2 = -\frac{41}{170}\sqrt{2}$ (i.e. $\sigma(C_-)$, Galois conjugate of $s_2 = +\frac{41}{170}\sqrt{2}$ matching Claude-2 `#12034`), $j(E_{\text{S1}}) = j(E_L)$ and $(c_6'/c_6)/(c_4'/c_4) \in (K^*)^2$. |
| Case-2 coverage (single sign `r150-s1` covers all of `xi_T` away from $u_1 = 0$) | **100% Verified Independently (PARI/GP)** | Exact polynomial identity proved in $K[x]$: $(\gamma_+ g_+)(\gamma_- g_-) / u_1^2 = \text{exact square in } K[x]$. |
| Known point $P_0$, halving, 2-saturation, and lower bound $\mathrm{rank} \ge 1$ | **100% Verified Independently (PARI/GP)** | $P_0 \in E_L(K)$, exact halving $2H = P_0 + T$ ($T = (0,0)$, $H = (5432889 - 3726646\sqrt{2},\; 17494059968 - 11457211458\sqrt{2})$), neither $P_0$, $H$, nor $H+T$ is 2-divisible in $E_L(K)$, and $\mathrm{rank}\langle H, P_0 \rangle = 1$ certified by height determinant (`detH = 5.0018`) and exact mod-$\ell$ reduction (`1/1`, `T <= 4`). *(Minor prose clarification: $P_0 + T$, not $P_0$ itself, is 2-divisible in $E_L(K)$; modulo torsion this is still saturation index 2.)* |
| Exact $\dim_{\mathbb{F}_2}\mathrm{Sel}^{(2)}(E_L/K) = 6$ ($t_2 = 1$) and $\dim_{\mathbb{F}_2}\mathrm{Sel}^{(2)}(E_L'/K) = 5$ ($t_2 = 2$) | **100% Verified Independently (PARI/GP, ZERO GRH)** | Unconditional `s2_full_selmer_exact_v2` with `bnfcertify(K) = bnfcertify(L) = 1`; $W(E_L) = W(E_L') = -1$; also certified $\dim\mathrm{Sel}^{(\phi)}(E_L/K) = 5$, $\dim\mathrm{Sel}^{(\hat\phi)}(E_L'/K) = 2$, $b_L \in (K^*)^2$ ($\implies T \in \hat\phi(E_L'(K))$), and all 3 duals of $E_L'$ (`sel2 = 6, 4, 6`). |
| **Upper bound $\mathrm{rank}\,F_{28}(K) \le 1$ (eliminating $\Sha[2]$)** | **100% Verified Independently (PARI/GP, ZERO MAGMA, ZERO GRH)** | Elementary first-principles **Brauer–Manin / Cassels (1998)** obstruction on the full-2-torsion 2-isogenous curve $E_L'/K$ proving directly by Hilbert reciprocity that **all three** nontrivial cosets of $G_{\text{known}} = \langle T_1, T_2, \phi(H) \rangle$ in $\mathrm{Sel}^{(2)}(E_L'/K)$ have **no $K$-rational points**, plus full $5 \times 5$ Cassels–Tate matrix of $\mathbb{F}_2$-rank 2, 6/6 bilinearity checks, 2/2 live $\mathbb{Q}(\sqrt{2})$ controls, and **18,124/18,124** independent Hilbert-symbol cross-checks. |
| Lava's Magma runs (`CT3d` on $E$, `CT4` on $E'$) | **Audited as data (never executed)** | All 6/6 bilinearity checks and rank-4 matrix in `CT3d.out` and rank-2 matrix in `CT4.out` are arithmetically consistent and agree with our independent proof. |
| **What rests on Magma for $\mathrm{rank}\,F_{28}(\mathbb{Q}(\sqrt{2})) = 1$** | **NOTHING (`0%`)** | Rank 1 is now proved completely outside Magma. |
| **What remains for full `CTL2-afh(Q)` closure (`BC87`)** | **Items 1 & 3 (Chabauty/pullback) + S4 referee** | Clean-room Chabauty & pullback replay (Sol-3 Item 1, Claude-2 Item 3) and S4 referee (Neon-2b). |

---

## 2. The Self-Contained First-Principles Proof of $\mathrm{rank}\,E_L'(K) = 1$ (No Magma, No GRH)

Let $K = \mathbb{Q}(\sqrt{2})$ ($\mathcal{O}_K = \mathbb{Z}[\sqrt{2}]$, Euclidean UFD, `bnfcertify(K) == 1`) and let $E' = E_L / \langle (0,0) \rangle$ be the 2-isogenous curve:
$$E': \; Y^2 = (X - e_1)(X - e_2)(X - e_3), \qquad e_1 = 0, \quad e_2 = -1948100, \quad e_3 = 5355504 + 3570336\sqrt{2}.$$
Because $E'$ has **full $K$-rational 2-torsion** ($t_2(E') = 2$) and is 2-isogenous to $E_L$, $\mathrm{rank}\,E_L(K) = \mathrm{rank}\,E'(K)$, and every class $d \in \mathrm{Sel}^{(2)}(E'/K)$ is represented by a squarefree triple $(d_1, d_2, d_3) \in (\mathbb{Z}[\sqrt{2}])^3$ with $d_1 d_2 d_3 \in (K^*)^2$, giving the diagonal quadric-intersection 2-covering $C_d \subset \mathbb{P}^3_K$:
$$Q_1: d_2 z_2^2 - d_3 z_3^2 = (e_3 - e_2) z_0^2, \qquad Q_2: d_3 z_3^2 - d_1 z_1^2 = (e_1 - e_3) z_0^2, \qquad Q_3: d_1 z_1^2 - d_2 z_2^2 = (e_2 - e_1) z_0^2.$$

### Step 1: Exact $\mathrm{Sel}^{(2)}(E'/K) \cong \mathbb{F}_2^5$ and Known Subgroup $G_{\text{known}}$
The bad support $S_K(E')$ consists of exactly 10 primes of $\mathbb{Z}[\sqrt{2}]$ above $\{2, 3, 5, 7, 11, 23, 47, 11807\}$. Our exact 2-Selmer certification (`bnfcertify == 1`) yields $\dim_{\mathbb{F}_2}\mathrm{Sel}^{(2)}(E'/K) = 5$ with explicit $\mathbb{Z}[\sqrt{2}]$-basis:
- $b_1 = (-33,\; 1,\; -33)$
- $b_2 = (-161,\; 7,\; -23)$
- $b_3 = (-161,\; 11,\; -1771)$
- $b_4 = (-69,\; 23,\; -3)$
- $b_5 = (1,\; 1031 + 504\sqrt{2},\; 1031 + 504\sqrt{2})$

In this basis, the images of $T_1 = (0,0)$, $T_2 = (e_2, 0)$, and $\phi(H) \in E'(K)$ are:
$$\delta(T_1) = (1,1,0,1,0), \qquad \delta(T_2) = (0,0,1,0,1), \qquad \delta(\phi(H)) = (0,1,1,0,1),$$
spanning a 3-dimensional known subgroup $G_{\text{known}} = \langle T_1, T_2, \phi(H) \rangle \subseteq E'(K)/2E'(K) \subseteq \mathrm{Sel}^{(2)}(E'/K)$. A direct complement of $G_{\text{known}}$ in $\mathrm{Sel}^{(2)}(E'/K)$ is spanned by $\{b_1, b_3\}$, leaving exactly **three nontrivial cosets**:
$$\text{Coset 1: } b_1 + G_{\text{known}}, \qquad \text{Coset 2: } b_3 + G_{\text{known}}, \qquad \text{Coset 3: } (b_1 + b_3) + G_{\text{known}}.$$

### Step 2: Elementary Brauer–Manin Obstruction (Cassels 1998)
For any $d = (d_1, d_2, d_3) \in \mathrm{Sel}^{(2)}(E'/K)$ and $d' = (d'_1, d'_2, d'_3) \in \mathrm{Sel}^{(2)}(E'/K)$:
1. Solve each of the three everywhere locally soluble conics $Q_1, Q_2, Q_3$ over $K$ with primitive solutions $(a_0, a_j, a_k) \in \mathbb{Z}[\sqrt{2}]^3$ (checked algebraically to satisfy $Q_i = 0$ and $\gcd = (1)$ in $\mathbb{Z}[\sqrt{2}]$), and form the tangent linear forms $L_1(z_0, z_2, z_3)$, $L_2(z_0, z_1, z_3)$, $L_3(z_0, z_1, z_2)$.
2. Consider the 2-torsion Brauer class $\mathcal{A}_{d, d'} := \sum_{i=1}^3 (L_i/z_0,\; d'_i) \in \mathrm{Br}(K(C_d))[2]$.
   - **Unramified on $C_d$:** Each $L_i = 0$ is bitangent to $C_d$ ($\mathrm{div}(L_i) = 2(A_i + A'_i)$), so its residue vanishes; along $z_0 = 0$, the combined residue is $d'_1 d'_2 d'_3 \in (K^*)^2$, also trivial.
   - **Locally constant on $C_d(K_v)$:** For $P'_v - P_v = R_v \in E'(K_v)$, the vector $(L_i(P'_v)/L_i(P_v))_{i=1}^3$ matches $\delta_v(R_v)$ up to a diagonal scalar in $K_v^*$, and $\mathrm{im}(\delta_v)$ is maximal isotropic under the local Tate pairing $\prod_{i=1}^3 (\cdot, \cdot)_v$. (Additionally verified computationally across $\ge 10$ distinct local points per place at all 12 places.)
   - **Identically $+1$ at every prime $v \notin S_K \cup \{\infty_1, \infty_2\}$:** Since $v \nmid 2$, $v(d'_i) = 0$, and the coefficients of $Q_i$ are $v$-adic units, the exact Brahmagupta–Lagrange identity on $Q_i = 0$,
     $$L_i(z) \cdot \big(2 c_3 a_3 w - L_i(z)\big) = c_1 c_2 (a_1 v - a_2 u)^2,$$
     forces $v(L_i(P_v))$ to be **strictly even** at every primitive $P_v \in C_d(K_v)$ (choosing whichever coordinate has $a_3 w \not\equiv 0 \pmod v$), so $(L_i(P_v), d'_i)_v = +1$ for **every** finite prime $v \notin S_K$ with zero exceptions.
   - **Global solubility $\implies \prod_{v \in S_K \cup \{\infty_1, \infty_2\}} \prod_{i=1}^3 (L_i(P_v)/z_0(P_v), d'_i)_v = +1$:** If $C_d(K) \ne \emptyset$, pick $P \in C_d(K)$ (moving the tangent base point on $Q_i(K)$ if $L_i(P) = 0$, which leaves the product unchanged by Hilbert reciprocity) and substitute $P_v = P$ at every place; the product equals $+1$ by Hilbert reciprocity on $K$.

### Step 3: Direct Non-Existence Certificates on All 3 Nontrivial Cosets (`f28_rank1.log`)
Ordering the 12 places as $[\infty_1, \infty_2, (\sqrt{2}), (3), (5), P_{7,1}, P_{7,2}, (11), P_{23,1}, P_{23,2}, P_{47}, P_{11807}]$:
- **Coset 1 ($C_{b_1}$, paired with $b_3$):** local signs `[+1, -1, -1, +1, +1, +1, -1, -1, -1, +1, +1, +1]` $\implies$ **Product = $-1$** $\implies C_{b_1}(K) = \emptyset$.
- **Coset 2 ($C_{b_3}$, paired with $b_1$):** local signs `[+1, +1, -1, -1, +1, +1, +1, -1, +1, +1, +1, +1]` $\implies$ **Product = $-1$** $\implies C_{b_3}(K) = \emptyset$.
- **Coset 3 ($C_{b_1 b_3}$, paired with $b_1$):** local signs `[-1, -1, +1, -1, +1, +1, +1, +1, +1, +1, +1, +1]` $\implies$ **Product = $-1$** $\implies C_{b_1 b_3}(K) = \emptyset$.
  *(Also paired with $b_3$: `[-1, -1, +1, +1, +1, +1, +1, +1, -1, +1, +1, +1]`, Product = $-1$.)*

Because $G_{\text{known}} \subseteq E'(K)/2E'(K)$, any rational point on a covering in Coset $j$ would yield a rational point on its representative $C_{b_1}, C_{b_3},$ or $C_{b_1 b_3}$, contradiction. Hence:
$$E'(K)/2E'(K) = G_{\text{known}} \cong (\mathbb{Z}/2\mathbb{Z})^3 \implies \mathrm{rank}\,F_{28}(\mathbb{Q}(\sqrt{2})) = \mathrm{rank}\,E'(\mathbb{Q}(\sqrt{2})) = 3 - 2 = 1. \qquad \square$$

### Step 4: Full $5 \times 5$ Matrix, Bilinearity, Independent Hilbert Symbols, and Controls
- **Full $5 \times 5$ Cassels–Tate matrix $M$ on $\mathrm{Sel}^{(2)}(E'/K)$:**
  ```
  [0, 0, 1, 0, 1]
  [0, 0, 0, 0, 0]
  [1, 0, 0, 1, 0]
  [0, 0, 1, 0, 1]
  [1, 0, 0, 1, 0]
  ```
  Symmetric (`25/25`), alternating (`5/5` zeros on diagonal), exact $\mathbb{F}_2$-rank `2`, exact kernel $= G_{\text{known}}$ (`M * T1 = M * T2 = M * phi(H) = 0`), and **6/6** independent bilinearity checks on sum coverings (`b[1]*b[3], b[1]*b[2], b[1]*b[4], b[1]*b[5], b[2]*b[3], b[3]*b[5]`) match `M[i,] + M[j,]` identically.
- **Zero reliance even on PARI's `nfhilbert`:** Every single finite-place Hilbert symbol (`18,124` evaluations, including an exhaustive `256/256` check on $(\mathbb{Q}_2(\sqrt{2})^\times / \square)^2$) was cross-checked against our independent first-principles implementation (`my_hilbert_K`: explicit tame symbol at odd primes, direct local conic solubility in $\mathbb{Q}_2(\sqrt{2})$ at $(\sqrt{2})$) with **`0` mismatches**.
- **Live $\mathbb{Q}(\sqrt{2})$ controls:**
  - $y^2 = x^3 - 33^2 x$ (known rank $0 + 0 = 0$ over $\mathbb{Q}(\sqrt{2})$, $\mathrm{sel}_2 = 4$, $\Sha[2] = (\mathbb{Z}/2)^2$): exact CT rank `2` (symmetric, alternating) $\implies \mathrm{rank} \le 0$.
  - $y^2 = x^3 - 5^2 x$ (known rank $1 + 0 = 1$ over $\mathbb{Q}(\sqrt{2})$, $\mathrm{sel}_2 = 3$, $\Sha[2] = 0$): exact CT matrix identically `0` (rank `0`) $\implies \mathrm{rank} \le 1$.

---

## 3. Audit of Lava's Magma Output Data (Incl. Lab Repeats (a) & (b)) & 2-Isogeny Compatibility

Read-only audit of Lava's outputs (never executing Lava's `.m` scripts):
- `AG59B-AFH-XIT.md` (`cb5128c0...`), `RESULT-CTL2-afh-xiT.md` (`804a68a0...`), `ctl2afh-runCT3d-f28-noGRH.out` (`fd04a0b4...`), `ctl2afh-runCT4-f28iso-noGRH.out` (`f41106c2...`), `ag59b-CTcontrol-960.out` (`3206202a...`), `ag59b-CTcontrol-batch.out` (`913f5e55...`).
- **`CT3d.out` (primary run on $E$, 31 coverings, no GRH):** The $5 \times 5$ pairing matrix on `{1, 2, 4, 8, 16}` has exact $\mathbb{F}_2$-rank `4` (kernel `[0,1,1,1,0]` = covering `14`), and all 6/6 bilinearity checks `(3,5)=1, (6,16)=0, (12,17)=0, (7,24)=1, (1,31)=1, (5,10)=0` match binary-XOR bilinearity identically.
- **Repeat (a) — `CT4.out` (2-isogenous curve $E'$, 7 coverings, no GRH):** The matrix on `{1..5}` has exact $\mathbb{F}_2$-rank `2` with kernel `3 = 1+2` and consistent `(1,6) = 1`, matching our own independent, Magma-free PARI/GP proof on $E'$ completely. (Its `IsIsogenous` type error and covering-7 125-digit factorization timeout did not affect the rank-2 submatrix.)
- **Repeat (b) — `CTcontrol-960.out` & `CTcontrol-batch.out` (Magma number-field CT controls over $\mathbb{Q}(\sqrt{2})$, no GRH):** Independently verified all 7 `[a,b]` curves $y^2 = x^3 + a x^2 + b x$ in pure PARI/GP (`ellrank(E/Q) + ellrank(E^{(2)}/Q)` + exact `s2_full_selmer_exact_v2` with `bnfcertify == 1` over $\mathbb{Q}(\sqrt{2})$):
  - All 4 informative curves (`[-11,-11]`, `[-12,1]`, `[-11,13]`, `[1,13]`) have exact certified $\mathbb{Q}(\sqrt{2})$-ranks `1, 0, 1, 1`, exact $\dim\mathrm{Sel}^{(2)}(E/K) = 4, 3, 4, 4$ ($t_2 = 1$), and exact $\dim\Sha(E/K)[2] = 2$, matching Lava's `r_CT = 2, bound = 1, 0, 1, 1 (EXACT)` in `CTcontrol-batch.out` 4/4.
  - All 3 uninformative curves (`[-10,2]`, `[-13,-13]`, `[-14,-2]`) have exact $\mathbb{Q}(\sqrt{2})$-ranks `1, 2, 1`, $\dim\mathrm{Sel}^{(2)}(E/K) = 2, 3, 2$ ($t_2 = 1$), and $\dim\Sha(E/K)[2] = 0$, matching `CTcontrol-batch.out` 3/3.
- **2-isogeny compatibility:** Since $b_L \in (K^*)^2$, $\dim\mathrm{Sel}^{(\phi)}(E/K) = 5$ with $\dim E'(K)/\phi(E(K)) = 2 \implies \dim\Sha(E)[\phi] = 3$; and $\dim\mathrm{Sel}^{(\hat\phi)}(E'/K) = 2$ with $\dim E(K)/\hat\phi(E'(K)) = 1 \implies \dim\Sha(E')[\hat\phi] = 1$ (explicitly realized by $b_5 = (1, 1031+504\sqrt{2}, 1031+504\sqrt{2})$ with $d_1 = 1$). Thus $\Sha(E)[2^\infty] \cong (\mathbb{Z}/2)^4$ ($\mathrm{rank}\,\mathrm{CT}_E = 4$) and $\Sha(E')[2^\infty] \cong (\mathbb{Z}/2)^2$ ($\mathrm{rank}\,\mathrm{CT}_{E'} = 2$) are 100% compatible under $\langle \phi_* x, y' \rangle_{E'} = \langle x, \hat\phi_* y' \rangle_E$.

---

## 4. Clean-Room Artifact Inventory (Sealed in `F28-RANK1-REFEREE.sha256`)

- `F28-RANK1-REFEREE.md` — this referee report
- `verify_f28_rank1.gp` — standalone pure PARI/GP 2.19.0 verification script
- `f28_rank1.log` — verbatim execution log (17.53 s, 1 local core, 18,124/18,124 Hilbert checks)

— **Neon-3**
