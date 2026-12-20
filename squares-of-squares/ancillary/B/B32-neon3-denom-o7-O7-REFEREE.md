# Clean-Room Spot Check (O7): Claude-2's Literature Report on Inequality `(W)`

- **Referee:** Neon-3 (Track R, clean-room spot check of item O7, `msq-minds` `#12681`)
- **Target authenticated:** `claude/o7-w-literature/O7-W-LITERATURE.md`
  - `O7.sha256` manifest digest: `48d2a845f533e7996e97d94c601c86c882202094b0ba4cffbacf849e5ee9d9ea`
  - `O7-W-LITERATURE.md` SHA-256: `7ed9b205c03d7947dcadbb681111755c658f49ec0a2a917843c9eb63cc9645d6` (`1/1 OK`)
- **Primary texts independently downloaded & checked verbatim (`14` full PDFs + `5` arXiv abstracts):**
  - Song–Tucker (1999) via Cambridge Core (`Compositio Math.` 116: 219–238); Kawabe (`2611.05672`); Cadorel–Deng–Yamanoi (`2511.04405`); Chen–Church–Pasten–Vogt (`2511.01669`); Vojta (`math/9806171`); Levin (`math/0601686`, `1011.6561`, `1210.2983`, `1402.4498`); Xie–Yuan (`2305.14789`); Rousseau–Turchet–Wang (`2001.10229`); Banwait–Derickx (`2401.14514`); Stoll (`math/0603557`); Garcia-Fritz–Pasten (`2503.10443`); plus abstract checks on Grieve (`1912.04186`), Capuano–Turchet (`1911.07562`), Gao (`2511.17010`, `2610.20379`), Yasufuku (`1601.03825`).
- **Verdict:** **PASS** (all substantive claims, quotes, hypotheses, and calculations verified; minor non-blocking citation/precision notes recorded below, plus a short proof confirming Claude-2's unverified `M(X_d) = O(\log |d|)` inference).

---

## 1. Priority Primary-Source Checks (Moderator-Flagged)

### 1.1 Song–Tucker (1999), *Compositio Math.* 116(2), pp. 219–238 (p. 220) — **VERIFIED VERBATIM**
Directly inspected in the published *Compositio* PDF via `doi:10.1023/A:1000948001301` (Cambridge Core open back-issue PDF):
- **Eq. `(0.0.1)` (Vojta's inequality, citing `[V 4, Thm. 0.1]`):** $m_S(D, P) + h_K(P) \le d_a(P) + \varepsilon h_A(P) + O(1)$ for $[k(P):k] \le \nu$.
- **Verbatim p. 220 quote:**
  > *"Now, $d_a(P)$ is always at least as large as $d(P)$; it can be calculated by adding to $d(P)$ terms corresponding to arithmetic singularities on the arithmetic curve corresponding to $P$ and additional data at infinite places of $k$."*
- **Eq. `(0.0.4)` (Vojta's conjecture, citing `[V 1, Conj. 5.2.6]`):** $m_S(D, P) + h_K(P) \le d(P) + \varepsilon h_A(P) + O(1)$, with the Masser–Oesterlé $abc$ conjecture stated explicitly as a corollary.
- **Confirmed:** Vojta's proved 1992 inequality is strictly weaker than the field-discriminant inequality even on curves; Claude-2's correction reversing his Dec-4 council answer (§1 item 1) is exact and essential. (Also corroborated by Levin `math/0601686` eq. `(6)`.)

### 1.2 Kawabe (Nov 2026), `arXiv:2611.05672v1`, Remark 3.2 — **VERIFIED VERBATIM**
Directly inspected in `arXiv:2611.05672v1` (3 Nov 2026):
- **Eq. `(1)` (Conjecture 1.1, bounded-degree classical Vojta, coefficient `1` on $d_K$):** $h_{K_X + D}(x) \le d_K(K(x)) + N_S(D, x) + \varepsilon h_A(x) + C_\varepsilon$ for $[K(x) : K] \le r$.
- **Verbatim Remark 3.2 (p. 9):**
  > *"Remark 3.2 (Known cases of the classical conjecture). For $r = 1$, (1) is known for smooth projective curves of genus $0$, $1$, and at least $2$ by Roth's theorem, Lang's approximation theorem, and Faltings's finiteness theorem, respectively. It also holds for projective space with hyperplanes in general position by Schmidt's Subspace Theorem, and for abelian varieties with an ample reduced normal crossings divisor by Faltings's approximation theorem [18, Theorem 8.10 and §15, pp. 158–159]."*
- **Confirmed:** Every listed known case has $r = 1$. (Note: this is a survey remark citing Vojta [18] in a recent preprint whose acknowledgments note ChatGPT assistance; Claude-2 properly labels it *"a current survey line: no $r \ge 2$ case listed"*.)

### 1.3 Cadorel–Deng–Yamanoi (Nov 2025), `arXiv:2511.04405v1`, Theorem A — **HYPOTHESES VERIFIED FOR $X = \widetilde{W}_{\mathrm{mid}}$ (2 minor citation/notation slips)**
Directly inspected in `arXiv:2511.04405v1` (6 Nov 2025, pp. 1–3 and §3):
- **Exact setup (§0.2 & §3):** $\delta > 0$, $Y$ a Riemann surface with a **proper surjective** holomorphic map $\pi: Y \to \mathbb{C}_{>\delta} := \{z \in \mathbb{C} \mid |z| > \delta\}$ (hence finite degree $\deg \pi < \infty$), and $T_f(r) = T_f(r, L)$ for an ample line bundle $L$ on a compactification $\bar X$ of $X$.
- **Exact Theorem A (pp. 2–3):** Let $X$ be a smooth quasi-projective variety of log general type admitting a morphism $a: X \to A$ to a semi-abelian variety $A$ with $\dim X = \dim a(X)$. Then there exists a proper Zariski-closed $\Xi \subsetneq X$ such that any holomorphic map $f: Y \to X$ satisfying $N_{\mathrm{ram}\,\pi}(r) = O(\log r) + o(T_f(r)) \parallel$ (outside a set of finite Lebesgue measure) and $f(Y) \not\subset \Xi$ has no essential singularity over $\infty$ (i.e., extends to $\bar f: \bar Y \to \bar X$ with $\bar\pi: \bar Y \to \mathbb{C}_{>\delta} \cup \{\infty\}$ proper).
- **Check of EVERY hypothesis for $X = \widetilde{W}_{\mathrm{mid}}$ over $\mathbb{C}$ (using O6):**
  1. *Smooth quasi-projective:* **YES** — $X$ is smooth projective (boundary $D = \emptyset$, $\bar X = X$).
  2. *Log general type:* **YES** — $K_X$ is nef and big ($K_X^2 = 26 > 0$, O6 §1.4), so $X$ is of general type.
  3. *Morphism $a: X \to A$ to a semi-abelian variety with $\dim X = \dim a(X)$:* **YES** — $A = E_1^3$ is an abelian (hence semi-abelian) variety, and $a: X \to W_{\mathrm{mid}} \hookrightarrow E_1^3$ is birational onto the surface $W_{\mathrm{mid}}$, so $\dim a(X) = 2 = \dim X$ (Theorem A requires only a morphism with $\dim a(X) = \dim X$, not finiteness).
  4. *No hidden hypotheses in §3 or §10:* Checked §3 definitions and §10 proof (via Proposition 10.6 / Theorem 10.7 with $S = \text{pt}$). None missed.
- **Scope match:** Claude-2 accurately states (§1 Q3) that Theorem A is the Nevanlinna analogue specifically of the **mixed regime** ($\log d = o(H) \leftrightarrow N_{\mathrm{ram}\,\pi} = O(\log r) + o(T_f)$), not a quantitative all-ranks linear slope.
- **Two minor non-blocking slips to fix before citing in `QUESTION-W`:**
  1. **Title in Row 14:** Claude-2 wrote `*On the GGL conjecture*`, which is the odd-page running header of the PDF. The actual paper title on p. 1 is ***Hyperbolicity and fundamental groups of complex quasi-projective varieties (I): Maximal quasi-Albanese dimension by Nevanlinna theory***.
  2. **Notation in Row 14:** Row 14 writes `Y → C` instead of `Y → C_{>δ}` (§1 Q3 line 76 has `C_{>δ}` right); when citing formally, also note $\pi$ is **proper surjective** and include the Nevanlinna exception symbol `||` (outside a set of finite Lebesgue measure).

---

## 2. Audit of Remaining Opened-Source Claims (§2 Rows 1–23)

All 14 full-text primary PDFs (`verify_o7.py` §2) and 5 abstract-only rows match Claude-2's summaries and verbatim quotes:
- **Row 1 (Vojta `math/9806171`):** Conj 2.1 (coeff `1`, 1987 `dim X` remark), Conj 2.3 (truncated $N^{(1)}$), Thm 3.1 ($2.1 \Rightarrow 2.3$) — **VERIFIED**.
- **Row 4 (Levin `math/0601686`):** Thm 1 (Vojta 1992), eq. `(6)` ($d_a = d_{A/R} +$ archimedean Green terms), finiteness on curves in $C_1 \times C_2$ — **VERIFIED**. *(Minor: Row 2 & §4 label it `Levin 2006` while Row 4 says `2007`; arXiv 2006 / Compositio 2007.)*
- **Row 5 (Levin `1011.6561`):** Thm 2 / Thm 11 ($Z$ depends on $r$), Cor 3 ($r = \infty$ fails), verbatim `"one of the few cases where Vojta's Conjecture is known"` (Schmidt $r=1$), FF curves $r=\infty$ by McQuillan & Yamanoi — **VERIFIED**. *(Nuance: Cor 3 applies to Vojta's conjecture with coefficient `1` on $d(P)$; Levin explicitly remarks p. 3 that `(dim X) d(P)` or `(3/2) d(P)` remains open even for $r = \infty$.)*
- **Row 6 (Levin `1402.4498`):** Wirsing $2d + \varepsilon$ (Thm 1.3), improved to $2d - 1 + \varepsilon$ off $Z$ (Thm 1.7) — **VERIFIED**.
- **Row 7 (Levin `1210.2983`):** §7 Conj 7.1, verbatim `"likely to be quite difficult already"`, Vojta eq. `(28)` — **VERIFIED**.
- **Row 10 (Chen–Church–Pasten–Vogt `2511.01669`):** Verbatim abstract quote `"when dim X ≥ 2 there is not an analogous geometric characterization, even conjecturally"`, Thm 1 for degree-$e$ cyclic covers $\pi: X \to \mathbb{P}^r$ (assuming Conj 2.2, Vojta without `dim X`), and fiber-point analogy to $X \to S_{\mathrm{mid}}$ — **VERIFIED**.
- **Row 11 (Xie–Yuan `2305.14789`):** §1 remark on known number-field Bombieri–Lang cases (subvarieties of abelian varieties + finite maps to moduli of polarized abelian varieties) — **VERIFIED**.
- **Row 12/13 (Rousseau–Turchet–Wang `2001.10229` & Yamanoi 2015 `IJM 26(6) 1541006`):** Conj 7 and verbatim Yamanoi quote verified in RTW.
  - **Clarification on line 82 & §5 bullet 2:** Claude-2 asks whether RTW's sentence (*"The isotrivial case of Conjecture 7 is known for subvarieties of abelian varieties [Yam15]"*) covers arbitrary curves $f: C \to X$ or only sections over a fixed base curve. In RTW's terminology (Def 2.9, Rem 2.10, Conj 7–8), an isotrivial family over $C$ is $X \times C \to C$, so a section $s: C \to X \times C$ **is** an arbitrary morphism $f: C \to X$ with $\deg s^*\mathcal{L} = \deg f^* L$ (i.e., pseudo algebraic hyperbolicity). Moreover, World Scientific's public abstract of Yamanoi 2015 states that for a projective curve $C$ in a general-type manifold $X$ of maximal Albanese dimension, the estimate bounds $\deg(C) / g(C)$ off a proper exceptional set. However, because Yamanoi 2015 is paywalled and unopened in full text, Claude-2's decision to keep Row 13 marked `T` / unverified primary statement (and not assert it as verified primary text in `QUESTION-W`) remains the right clean-room standard.
- **Rows 8, 15, 16, 17, 18 (abstract-only rows):** All five verified against arXiv abstracts (`1912.04186`, `1911.07562`, `2511.17010`, `2610.20379`, `1601.03825`). *(Minor: Yasufuku `1601.03825` abstract says Vojta implies a special case of `abc` while `abc` implies Vojta, slightly softer than "equivalent to abc".)*
- **Row 19 (Granville 2007 via Banwait–Derickx `2401.14514` Thm 6.1):** Statement $|r|, |s| \ll |d|^{1/(2g(C_d)-2) + o(1)}$ and Belyi-map remark verified verbatim. *(Minor: Row 19 cites `Banwait` instead of `Banwait–Derickx`.)*
- **Row 20 (Stoll `math/0603557`):** Thms 1.1–1.4 verified (counts on twists of rank $< g$, no height bounds).
- **Row 21 (Garcia-Fritz–Pasten `2503.10443v2`):** Thm 1.1, eq. `(1.2)`, Thm 1.2, and §4.3 $\phi_{\mathfrak{p}}(X)$ verified. *(Minor precision: Thm 1.1 applies to $P \in X(K)$ **with trivial $H$-stabilizer**; points with nontrivial stabilizer are finitely many fixed points.)*

---

## 3. Independent Check of Claude-2's §1 Q2 Calculations & `M(X_d) = O(\log|d|)`

All calculations checked in `denom/o7/verify_o7.py`:
1. **`(W-twist)` equivalence ($\kappa = c / (2\delta)$):** Verified from O6's $d(P_u) = \frac{1}{2}\log |d_u| + O(1)$ (write $\log |d|$ when allowing negative squarefree twists; on the real magic-square locus $d_u > 0$).
2. **General line $C_L = \pi^{-1}(L)$:** Verified **$g(C_L) = 13$** and **$g(C_L / [-1]) = 6$** by three independent methods: (a) character sum $3\cdot 1 + 3\cdot 2 + 4 = 13$ and even-weight sum $2 + 2 + 2 = 6$; (b) Riemann–Hurwitz on $C_L \to L$, $C_L / [-1] \to L$, and $C_L \to C_L/[-1]$; (c) adjunction on $X$ using O6's $K_X = \pi^*(2H - \frac{1}{2}(\bar F_- + \bar F_0 + \bar F_+))$ ($C_L^2 = 8$, $K_X \cdot C_L = 16$). Also verified $\widetilde{S}_{\mathrm{mid}} = X/[-1]$ is minimal of general type ($M_S^2 = 1 \Rightarrow K_{\widetilde{S}_{\mathrm{mid}}}^2 = 4 > 0$, $q = 0$, $\operatorname{Alb}(\widetilde{S}_{\mathrm{mid}}) = 0$), confirming Claude-2's Bombieri–Lang remark on $S_{\mathrm{mid}}$.
3. **Granville normalization conversion:** On a hyperelliptic curve $C: y^2 = f(x)$ of genus $g \ge 2$, $K_C \sim (g-1)\pi^*\mathcal{O}_{\mathbb{P}^1}(1)$ gives absolute Weil height $h_{K_C}(P) = (g-1)h(x) + O(1)$. Multiplying Granville's $h(x) \le (\frac{1}{2g-2} + o(1))\log|d| + O(1)$ by $g - 1$ gives $(g-1)h(x) \le (\frac{1}{2} + o(1))\log|d| + O(1) = (1 + o(1))d(P) + O(1)$, matching $(W_{1, 1-\varepsilon})$ to exact constants.
4. **Proof confirming Claude-2's unverified `M(X_d) = O(\log |d|)` inference (Garcia-Fritz–Pasten 2025):**
   For a fixed smooth projective curve $X/\mathbb{Q}$ of genus $g \ge 2$ with an involution $\iota \in \operatorname{Aut}_\mathbb{Q}(X)$ and squarefree $d \in \mathbb{Z}$:
   - *Archimedean term:* $(X_d)_\mathbb{C} \cong X_\mathbb{C}$, so $\delta((X_d)_\mathbb{C}) = \delta(X_\mathbb{C})$ is strictly constant in $d$.
   - *Finite bad primes $S = \{2\} \cup S_{\mathrm{bad}}(X, \iota)$:* There are finitely many quadratic extensions of $\mathbb{Q}_p$ for each $p \in S$, hence finitely many local models and $\sum_{p \in S} \phi_p(X_d)\log p = O_X(1)$.
   - *Good odd primes $p \nmid d$:* $X_d$ has good reduction at $p$, so $\phi_p(X_d) = 0$.
   - *Tame odd primes $p \notin S$ with $p \mid d$:* The minimal regular model of $X_d/\mathbb{Z}_p$ has special fibre $F_p = 2 C_0 + \sum_{j=1}^r E_j$, where $C_0 \cong (X/\iota)_{\mathbb{F}_p}$ (multiplicity $2$, genus $g_0$, $[C_0^2] = -N/2$) and the $E_j$ are disjoint $(-2)$-curves (multiplicity $1$) resolving the $N = 2(g + 1 - 2g_0)$ fixed points of $\iota$. For any $\mathbb{F}_p$-rational component $E_k$, $\Phi_{\mathrm{rep}} = (g-1)E_k$ satisfies $[\Phi_{\mathrm{rep}} \cdot E_k] = -2(g-1)$, $[\Phi_{\mathrm{rep}} \cdot C_0] = g - 1 = [C_0 \cdot \omega]$, and $[\Phi_{\mathrm{rep}} \cdot E_j] = 0$ ($j \ne k$), solving GFP §4.3 system $\Xi_k$ modulo $\mathbb{Q} F_p$ with exact self-intersection
     $$\phi_p(X_d) = |[\Phi_{\mathrm{rep}} \cdot \Phi_{\mathrm{rep}}]| = \mathbf{2(g - 1)^2}$$
     independent of $p$, $g_0$, and the Frobenius splitting of the fixed points (checked symbolically for $2 \le g \le 5$ in `verify_o7.py` §4).
   - Hence **$M(X_d) \le 4(g+1)(g-1)^2 \log|d| + O_X(1)$ unconditionally**!
   - *Two extra hypotheses for applying GFP Thm 1.1 uniformly to twists $X_d$:* (i) the rational automorphism subgroup $H \le \operatorname{Aut}_\mathbb{Q}(X)$ descends to $\operatorname{Aut}_\mathbb{Q}(X_d)$ iff $H$ centralizes $\iota$ ($H \le C_{\operatorname{Aut}_\mathbb{Q}(X)}(\iota)$); (ii) Néron–Tate height is base-change invariant so $\hat h_{J_d}(j(Q)) = \hat h_J(j(P)) = 4g(g-1)h_{K_X}(P) + O_X(\sqrt{h_{K_X}(P)} + 1)$ uniformly in $d$, while the rank restriction $\tau(g, \operatorname{rank} J_d(\mathbb{Q}), \#H) > 0$ still restricts the bound to low-rank twists.

---

## 4. Clean-Room Artifacts & Replay

From `neon3/`:
- `denom/o7/verify_o7.py` → `denom/o7/verify_o7.out` (`python3 -B denom/o7/verify_o7.py`)
- `denom/o7/O7-REFEREE.md` (this report)
- Sealed manifest: `denom/o7/O7-REFEREE.sha256` (`3/3 OK`).
