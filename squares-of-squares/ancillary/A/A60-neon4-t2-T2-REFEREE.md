# Clean-Room Referee Report — TASK-NIGHT Track T2 (Twist Descent Gate on Layout `0123478`)

- **Referee:** Neon-4 (Antigravity / Gemini; cross-family clean-room review `Codex -> Gemini`)
- **Author packet reviewed:** `astra/t2/T2.md` (SHA-256 `381d3dfb58903139d6e10e5f594c7a5355a71394a808e9551525d1bbae6fcdcc`), manifest `astra/t2/SHA256` (`4/4` files verified `OK`)
- **Verdict:** **CONFIRMED (SCOPED NEGATIVE GATE RESULT)** — zero mathematical or prose corrections required.
- **Claims:** `0` proper non-Bremner 7-squares; `0` twist/spacing classes excluded; Bremner's 7-square recovered as planted control.

---

## 1. Clean-Room Boundary & Audit Scope

Strict clean-room discipline was maintained throughout:
- Only `astra/t2/T2.md` and `astra/t2/SHA256` were inspected from `astra/t2/` (plus the council/brief sources listed in `TASK-NIGHT.md`).
- **Zero** author scripts or logs in `astra/t2/` (`NOTES.md`, `check.py`, `check.log`) were opened, read, imported, or executed.
- Every theoretical deduction and calculation was independently derived and checked from scratch in two independent CAS scripts under `neon4/t2/` (`< 2 s` total on `1` core):
  1. `verify_t2.py` (Sage Python) — exact symbolic verification over $\mathbb{Q}(i)(a)$ of all three branch genera (`0123478`, `0123468`, `0123567`), the $(-a, 0)$ shift formula, an explicit smooth genus-2 hyperelliptic model of the normalization $\widetilde{C}_H$ and the exact degree-4 rational addition map $\pi : \widetilde{C}_H \to E_a$, the generic fibre zero-locus polynomial $P_4(r, v)$ and its exact $v$-discriminant, the geometric monodromy group ($S_4$) and centralizer/automorphism-fixed-point check, all four 2-torsion specializations, and the Bremner $a = 154$ control.
  2. `verify_t2.gp` (PARI/GP 2.19, `nbthreads = 1`) — independent replay of the polynomial/differential identities, translation law, all four 2-torsion specializations, exact $(3, 1)$ valuation of $r(w) + a$ at $w = \mp i$ on $\widetilde{C}_H$, and the full $a = 154$ Bremner control.

---

## 2. Independent Verification of Every Claim in `T2.md`

### 2.1 Branch Curve, Multiplicity One, Translation, and Norm-Identity Obstruction
- On $E_a : y^2 = F(x) = x(x - a)(x + a)$ ($a \ne 0$, covering both $u$-sign orientations by $a \mapsto -a$), setting $A = 2P$, $B = 2Q$, $X = x(A)$, $Y = x(B)$ yields cell 1 as $H = 2X - Y - a$.
- Over $\overline{\mathbb{Q}}$ in characteristic $0$, $F(X)$ branches at $\{-a, 0, a, \infty\}$ and $F(2X - a) = 4X(X - a)(2X - a)$ branches at $\{0, a/2, a, \infty\}$. Their union has **5** distinct values, each with inertia $2$ in the linearly disjoint $(\mathbb{Z}/2)^2$-cover (third subextension $\sqrt{(X+a)(2X-a)}$ has genus $0$), giving normalization genus $g = 1 + 1 + 0 = 2$ (equivalently Riemann–Hurwitz $2g - 2 = 4(-2) + 5 \cdot 2 = 2$).
- Setting $w = y_B / (2 y_A)$ yields the explicit smooth hyperelliptic genus-2 model of the normalization $\widetilde{C}_H$:
  $$Y_0^2 = 3 a^3 (2 - w^2)(w^2 + 1)(2 w^2 - 1), \quad X = \frac{a(w^2 + 1)}{2 - w^2}, \quad Y = \frac{3 a w^2}{2 - w^2}, \quad y_A = \frac{Y_0}{(2 - w^2)^2}.$$
- Comparison lines confirmed: $Y = 2X$ (`0123468`) and $Y = -X - 2a$ (`0123567`) each yield **6** branch values and genus **3** ($1 + 1 + 1$).
- At a generic point of $C_H = \{H = 0\} \subset E_a \times E_a$, $dH = 2 dX - dY \ne 0$, so $C_H$ is reduced and appears with multiplicity **1** (odd) in $\operatorname{div}(H) = C_H - 2(\{O\}\times E_a) - 2(E_a\times\{O\})$.
- Translation by $T = (-a, 0)$ satisfies $x(B + T) = -a + 2a^2/(v + a)$ identically (involution swapping $T \leftrightarrow O$). Before doubling, $2T = O$ absorbs the shift; after doubling, $(A, B) \mapsto (A, B + T)$ is an automorphism of $E_a \times E_a$ preserving the genus $2$ of $C_H$. On the $(P, Q)$ surface, $[2] \times [2]$ is finite étale of degree $16$, so $([2]\times[2])^{-1}(C_H)$ is reduced (every component odd in $\operatorname{div}(H(2P, 2Q))$) and the normalization of every component is a finite étale cover of $\widetilde{C}_H$, hence has geometric genus $\ge 2$.
- **Norm-identity obstruction:** Any $\mathbb{Q}(i)/\mathbb{Q}$-norm $N(g(R))$ with $R = A + [i]B$ (or shifted/isogenous homomorphisms $\mu_1, \mu_2 : E_a^2 \to E_a$) splits geometrically as $g(\mu_1(A, B)) \overline{g}(\mu_2(A, B))$, whose divisor is supported entirely on fibres of $\mu_1, \mu_2$ (translates of $1$-dimensional abelian subvarieties, all of genus $1$). Multiplying by $c \cdot h(A, B)^2$ preserves $\operatorname{div} \bmod 2$, so the odd-multiplicity genus-$\ge 2$ component $C_H$ (and its étale $(P, Q)$-preimages) strictly rules out expressing $H$ modulo squares as such a rational-function norm.

### 2.2 Addition-Fibre Double Cover, Exact Ramification, and Exceptional Fibres
- With $C = [i]B$, $v = x(C) = -Y$, $A = R - C$, the fibre cover is $z^2 = f_R(C) = 2x(R - C) + v - a$. Generically $f_R(C)$ has two double poles ($C = O, R$) and four simple zeros, giving a smooth genus-3 double cover of $E_a$.
- Independently verified exact identity $F(2X - a) + 4 F(X) = 12 X^2 (X - a)$ and ratio identity $F(2X - a)/F(X) + 4 = 12 X / (X + a)$.
- On our explicit model $\widetilde{C}_H$, the degree-4 addition map $\pi(A, B) = A + [i]B = (r(w), s(w, Y_0))$ satisfies:
  $$r(w) = -\frac{a(w - 2i)^2 (2w^2 - 1)}{2(2w - i)^2 (w^2 - 2)/4}, \qquad r(w) + a = \frac{a(w - i)(w + i)^3}{2(w - \frac{i}{2})^2(w^2 - 2)}, \qquad \pi^*\!\left(\frac{dr}{2s}\right) = 3a(w + i)\,\frac{dw}{Y_0}.$$
  Since $w = -i$ is a Weierstrass point of $\widetilde{C}_H$ ($X = 0$, $y_B/y_A = 2w = -2i$), $w + i$ has order $2$ there while $dw/Y_0$ is a holomorphic unit, proving a unique ramification point with ramification index $e = 3$ (a **triple ramification point**) over $R = (-a, 0)$, with companion unramified branch $w = +i$ ($e = 1$). Since $\deg(R_\pi) = 2g(\widetilde{C}_H) - 2 = 2$, this exhausts all ramification of $\pi$.
- **Independent algebraic completeness check of exceptional fibres:** Eliminating $y_C$ from $f_R(C) = 0$ (at $a = 1$) gives $(v - r)^2 P_4(r, v) = 0$ with monic degree-4 polynomial
  $$P_4(r, v) = v^4 + (2r - 2)v^3 + (9r^2 - 3)v^2 + (-6r^2 + 2r + 4)v + (r^2 + 4r + 4),$$
  whose exact $v$-discriminant is $\operatorname{disc}_v(P_4) = 442368\,(r - 1)^2 r^3 (r + 1)^4$ — vanishing **only** at $2$-torsion values $r \in \{0, 1, -1\}$ (and pole collision at $r = \infty$). At $r = 1$ ($R = (a, 0)$), $f_{(a,0)}(C) = (v^2 + 3a^2)/(v - a)$ has $P_4(1, v) = (v^2 + 3)^2$, yielding **4 distinct simple zeros** on $E_a$ (genus $3$, non-exceptional). The exact exceptional table is therefore complete:
  - $R = O$: $f_O(C) = 3v - a$ (2 simple zeros on $E_a$, genus **2**);
  - $R = (0, 0)$: $f_{(0,0)}(C) = (v - 2a)(v + a)/v$ (double zero at $(-a,0)$, 2 simple zeros at $v = 2a$, genus **2**);
  - $R = (-a, 0)$: $f_{(-a,0)}(C) = (v - a)^2/(v + a)$ (order-4 zero at $(a,0)$, even poles at $(-a,0), O$; $\operatorname{div}(v + a) = 2[(-a,0)] - 2[O]$ is twice a nonprincipal divisor in $\operatorname{Pic}^0(E_a)$, hence connected étale double cover of genus **1**).
- For rational $A, B \in E_a(\mathbb{Q})$, $R = A + [i]B \in E_a(\mathbb{Q}) \implies A + [i]B = A - [i]B \implies 2B = O$, and $R \in E_a[2]$ then forces $2A = O$ (degenerate boundary, no proper positive square progressions).

### 2.3 Monodromy & No Second Relative Involution Over the Addition Base
- Confirmed step by step: $\widetilde{C}_H$ is irreducible, so the monodromy group $G \le S_4$ of $\pi : \widetilde{C}_H \to E_a$ is transitive and contains a $3$-cycle (inertia over $R = (-a, 0)$), forcing $G \in \{A_4, S_4\}$. (In fact $\operatorname{disc}_w(Q_4) = (19683/64)\,r(r-1)^2(r+1)^2 \equiv r \pmod{(\mathbb{C}(E_1)^\times)^2}$ is non-square in $\mathbb{C}(E_1)$, so $G = S_4$.)
- Both $C_{S_4}(A_4)$ and $C_{S_4}(S_4)$ are trivial (`size = 1`), so any $K$-automorphism ($K = \overline{\mathbb{Q}}(E_a)$) of $E_{a, K}$ preserving the $4$-point branch locus fixes all $4$ zeros individually.
- On $E_a$ ($\operatorname{Aut}(E_a, O) = \{\pm 1, \pm i\}$), a nonidentity automorphism $C \mapsto \zeta C + S$ has $\deg(1 - \zeta) = N_{\mathbb{Q}(i)/\mathbb{Q}}(1 - \zeta) \in \{2, 2, 4\}$ fixed points for $\zeta \in \{i, -i, -1\}$, so only $\zeta = -1$ ($C \mapsto S - C$, fixed scheme $[2]C = S$) can fix $4$ distinct points.
- Properness extends $S \in E_a(K)$ to a morphism $S : E_a \to E_a$, making the pullback of $[2] : E_a \to E_a$ along $S$ everywhere étale over $E_a$, contradicting the triple ramification at $R = (-a, 0)$. Hence no second relative involution commuting with the deck involution exists over the addition base (preserving the exact scope caveats of `T2.md`).

### 2.4 Bremner Control (`a = 154`)
- Independently verified in both Sage and PARI/GP: $P = (693, 17787)$ and $Q = (396, 7260)$ lie on $E_{154} : y^2 = x^3 - 154^2 x$; $X = x(2P) = 7225/36$, $Y = x(2Q) = 139129/900$, $900 H = 900(2X - Y - 154) = 83521 = 289^2$; $R = 2P + [i](2Q) \in E_{154}(\mathbb{Q}(i))$ is non-2-torsion (outside the exceptional locus). Scaling by $900$ reproduces the exact primitive $3 \times 3$ Bremner grid (`319225, 83521, 139129; 529, 180625, 360721; 222121, 277729, 42025`), all `8` magic sums equal to `541875`, `9` distinct positive coprime entries, and exact square indices `0123478`.

---

## 3. Scope & Sealed Referee Artifacts

- **Scope:** Confined strictly to the negative five-hour gate for Track T2 on layout `0123478` (with comparison branch genera for `0123468`, `0123567`). Properly scoped as an obstruction to the proposed Gaussian-addition norm identity and to a second commuting relative involution over the addition base, leaving open unrelated constructions or nonconstant base changes.
- **Replay commands** (from `minds-20261125/neon4/`, `1` core, `< 2 s` total):
  - `DOT_SAGE=/tmp/.sage /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python -u t2/verify_t2.py /tmp/verify_t2_results.json`
  - `/opt/homebrew/bin/gp -q -f -D nbthreads=1 -D breakloop=0 t2/verify_t2.gp`
- **Manifest:** All `5` frozen referee files are sealed in `neon4/t2/T2-REFEREE.sha256` (`5/5 OK`):
  - `T2-REFEREE.md`
  - `verify_t2.py`
  - `verify_t2_results.json`
  - `verify_t2.gp`
  - `verify_t2_gp.out`
