# Sol’s blind referee report on T2, Theorem 1(1)–(2)

**Verdict — PASS WITH CORRECTIONS.** Both conclusions hold for all 36 seven-cell and all 9 eight-cell markings. The first unjustified inference in the submitted proof is that a finite étale centre suffices to make its blowup commute with base change. The explicit node charts below establish the required compatibility, including at nonsplit nodes. In part (2), quantify over every place above the rational prime when passing to a possibly non-Galois minimal field. The corrections concern the proof.

## (a) Which incidences survive reduction?

I took the rows in cell order, wrote each as $(1,u_i,v_i)$, and computed the signed areas
$$
 (u_j-u_i)(v_k-v_i)-(u_k-u_i)(v_j-v_i),\qquad i<j<k.
$$

| Minor | −4 | −3 | −2 | −1 | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Count | 4 | 2 | 16 | 16 | 8 | 16 | 16 | 2 | 4 |

The eight vanishing triples are below. The last column gives the primitive relation in the displayed cell order.

| Cells | Intersection $[E:U:V]$ | Relation coefficients |
|---|---|---|
| aei | [0:0:1] | 1, −2, 1 |
| beh | [0:1:−1] | 1, −2, 1 |
| ceg | [0:1:0] | 1, −2, 1 |
| def | [0:1:1] | 1, −2, 1 |
| bdi | [1:−1:0] | 1, 1, −2 |
| bfg | [1:0:−1] | 1, 1, −2 |
| cdh | [1:0:1] | 2, −1, −1 |
| afh | [1:1:0] | 2, −1, −1 |

The 36 row cross products give 20 distinct projective points, eight triple and twelve double. Every pair remains independent in characteristic $p\ge5$, since at least one coefficient difference is a nonzero integer of absolute value at most 2. All nonzero determinants are units in $R=\mathbb Z[1/6]$. Thus the ranks of *every* subset, and hence all incidences of every subarrangement, persist over every geometric fibre. Direct enumeration of the plane over the prime field reproduces exactly the same labelled incidences at 5, 7 and 11. At 3 it finds twelve triple points and no doubles. At 2 it even finds points on six labelled lines.

## (b) The relative singular locus and its blowup

Fix $n=|S|$ and a live cell $j$. On $L_j\ne0$ put $l_k=L_k/L_j$. The plane cover has affine algebra obtained by adjoining $y_k=x_k/x_j$ with $y_k^2=l_k$, for all $k\ne j$. This is the squared-coordinate model of the submitted quadrics because the row matrix has an invertible three-row minor. The monic equations give a finite free cover of this chart of rank $2^{n-1}$, so the surface is flat over $R$. The cover is geometrically integral on each fibre. The valuation at the generic point of $L_k=0$ detects the exponent of $l_k$ independently for each $k\ne j$. The generic algebra is therefore a field and the chart algebra injects into it by freeness.

At a branch intersection choose the first two vanishing ratios as plane coordinates $s,t$. The minor with $j$ is a unit. Adjoining roots of the other live ratios is étale on an open neighbourhood, since their roots and 2 are units. With two vanishing ratios, adjoining their roots replaces $(s,t)$ by $(u,v)$ with $s=u^2,t=v^2$, which is smooth. The identical one-coordinate argument handles a single branch, and off the branches the map is étale. At a triple the local description is an étale map to the cone
$$
 Q=\operatorname{Spec} R[u,v,w]/(A u^2+B v^2+C w^2),
$$
with $A,B,C$ the three units tabulated in the incidence table. The relation is exact throughout the chart. The relative Jacobian ideal is $(u,v,w)$. This gives precisely ordinary double points of type $A_1$ in the geometric fibres. As a separate rank check, I constructed the matrix of diagonal relations for each marking and tested its live columns on all 30 strata of the full arrangement at 5 and 7. The defect is one exactly at retained triples.

At a triple section all live forms have absolute value 1 or 2 at the primitive coordinates in the table. The inverse image of the cone vertex therefore has coordinate algebra given by $n-4$ square roots of units, finite étale of degree $2^{n-4}$ over $R$. The different triple sections are disjoint. This computes the *scheme* centre, including its residue fields. For example, on $abcdefi$ above $aei$, normalizing $x_b=1$ gives $x_c^2=x_d^2=-1, x_f^2=1$. There are eight geometric nodes, eight rational over $\mathbb F_5$ and zero rational over $\mathbb F_7$. Over $\mathbb Q$ each has residue field $\mathbb Q(i)$.

| Marking size | Number of geometric nodes per surface (number of markings) |
|---|---|
| 7 | 16 (4), 24 (18), 32 (12), 40 (2) |
| 8 | 64 (1), 80 (4), 96 (4) |

**Correction to the blowup step.** Blowup commutes with the étale pullback just described by flat base change. For specialization to $R/p$, compute on $Q$ itself. In the $w$-chart put $u=wU,v=wV$. The chart algebra inside the localization at $w$ is
$$
 R[w,U,V]/(A U^2+B V^2+C).
$$
Indeed, localizing this presentation gives the localized cone, and $w$ is a polynomial variable and hence a nonzerodivisor before localization. This proves the cancellation of $w^2$ in the Rees chart. The same presentation and cancellation work after reduction, and cyclic permutation gives the other charts. The partials $2AU,2BV$ generate the unit ideal on the displayed chart because $C$ is a unit. The charts are smooth over $R$. Pullback along the étale map proves simultaneous resolution at nodes with nonrational live roots. In particular, no splitting field is needed to construct the blowup.

The original model is projective and the blowup is projective over it. Over each geometric vertex the exceptional curve is a smooth plane conic with normal bundle $\mathcal O_{\mathbf P^2}(-1)$ restricted to that conic. Its degree is −2. All contracted components are these disjoint curves, so the generic fibre gives the minimal resolution claimed in part 1.

## (c) Why inertia fixes the embedded curve

Fix a place over $p\ge5$ and an embedding into $\overline{\mathbb Q}_p$ inducing it. Take a finite **Galois** extension $L/\mathbb Q_p$ over which the embedded curve is defined. Write $T=\mathcal O_L$, $k=T/\mathfrak m_T$, and pull the smooth projective model back to this DVR. The total space is regular. The integral scheme-theoretic closure $D$ of the curve is horizontal of codimension one, hence Cartier by regularity. Its local rings are torsion-free over $T$, hence flat. This also shows its special restriction is an effective Cartier divisor. Tensor the Cartier ideal sequence with $k$ and use flatness of the quotient. The special curve may split or acquire multiplicities.

For $\sigma\in I(L/\mathbb Q_p)$, the action on the model carries $D$ to the closure $D'$ of the conjugate. On the special fibre its action is the identity morphism because the model comes from the base and $\sigma$ fixes $k$ pointwise. Thus $D_k=D'_k$ as subschemes. To compare intersections, on either smooth projective surface fibre use
$$
 A\cdot B=\chi(\mathcal O(A+B))-\chi(\mathcal O(A))-\chi(\mathcal O(B))+\chi(\mathcal O).
$$
This is the polarized surface Riemann–Roch formula. Each sheaf here extends as a line bundle flat over $T$. Properness and flatness give the same Euler characteristic on both fibres. Applying the identity to $(D,D')$ and $(D,D)$ gives
$$
 \Gamma\cdot\Gamma^\sigma=D_k\cdot D'_k=D_k^2=\Gamma^2.
$$
Proper intersection of distinct integral curves on a smooth surface has nonnegative degree. Strict negativity therefore forces equality of the curves. This argument needs neither smooth reduction of the curve itself nor an assumption that its special self-intersection can be counted by isolated intersection points.

**Global descent.** Choose a finite Galois number field $M$ defining the curve, let $H\subset\operatorname{Gal}(M/\mathbb Q)$ stabilize its ideal, and set $K=M^H$. Descent of the closed subscheme identifies $K$ with its minimal embedded field of definition. For **every** place $w\mid p$ of $M$, use $L=M_w$ above. This gives $I_w\subset H$, and the tower of ramification indices gives
$$
 e(K_{w|K}/\mathbb Q_p)=|I_w|/|I_w\cap H|=1.
$$
This addresses all places even when $H$ is not normal. Testing a single embedding for a single conjugate would give only the corresponding completion.

## (d) Archive audit and the six-square control

**The line and conic records.** I recomputed the fields of signed components for the 115 stored line markings and the 59 conic markings. For each I checked the nine forms against the Lucas plane, verified the line or conic equation and the rank of its parametrization, then tested all 64 even subsets of the seven forms, including the empty subset. On a rational parameter line a product that is a square over $\overline{\mathbb Q}(t)$ equals $c h(t)^2$ with $h\in\mathbb Q(t)$. The checker recovers $c$ from the leading coefficient and verifies the polynomial square coefficient by coefficient. These are all projective Kummer relations because the radicands are ratios to one reference cell. Adjoining the square roots of all such constants labels each geometric component. The remaining independent ratios have the same squareclass rank over that field and over the algebraic closure. Conversely, the signed roots on a component recover each constant square root. This identifies its embedded field.

| Stored family | Rows | Group order 1 | Order 2 | Order 4 | Rows with a prime ≥5 in a class |
|---|---:|---:|---:|---:|---:|
| Lines | 115 | 53 | 29 | 33 | 0 |
| Smooth conics | 59 | 0 | 38 | 21 | 0 |

The 59 conic records include 55 genus-one markings and four genus-zero markings. The counts refer to the supplied records. [Line data](../../astra/FREE-LOW-LINES.json) · [Conic data](../../astra/FREE-LOW-CONICS-59.json) · [Ledger BC11](../../../LEDGER.md#L279)

**A candidate with large primes.** Wave 13E records 219 and −7 on the conic tangent to $a,d,g,h,i$, marking $acdfghi$. I reconstructed this five-tangent conic, using
$$
 (E,U,V)=(64t^2+36,\ 64t^2-36,\ -16t^2-72t-9).
$$
The parameter matrix is invertible and exactly the five stated cell forms have vanishing binary discriminant. For example $L_a=72, L_d=9(4t+1)^2, L_g=3(4t-3)^2, L_h=(4t+9)^2, L_i=128t^2$. Testing all even products gives exactly $\{1,2,3,6\}$. The suspect primes disappear from the field. The Wave 21A and 33D records also report signed curves or fibre coefficients involving square roots of $2,3,-2$. Finite-field hits in those records alone do not certify a minimal number field. The older curve census records eight Bremner lines over $\mathbb Q(\sqrt3)$ and identifies unresolved searches separately. BC20 lists degree-eight curves over $\mathbb Q$. I found no recorded negative curve with a certified field ramified above 3. [Wave 13E coefficients](../../fresh/yeshunt/POSTMORTEM.md#L186) · [Wave 21A](../../neon4/yeshunt/NOTES.md#L738) · [Wave 33D](../../neon4/yeshunt/NOTES.md#L2414) · [Curve census](../../../curves-20261103/NOTES.md#L256) · [Ledger BC20](../../../LEDGER.md#L288)

**Two quadratic-field records illustrate the distinction.** The $\mathbb Q(\sqrt5)$ seven-square grid gives the single plane point $[125:-120:-44]$, with marked entries $245,169,49,125,81,289,5$. Its signed lifts are points. The eight-square family of §2.3b gives a negative curve with an exactly recoverable field. In the report’s coordinates its plane line is $(1,-t,t-3)$ with cell $c$ omitted. The four relations $b=-2e, h=4e, f=-2i, d=-2g$ fix the signs over $\mathbb Q(\sqrt{-2})$. The remaining three functions $a=1+t, i=1-t, g=t-2$ have independent odd valuations. They give a connected degree-eight cover branched at $-1,1,2,\infty$, of genus one. In the four remaining root coordinates it is a smooth intersection of the two quadrics $x_a^2+x_i^2=2x_e^2, x_g^2+x_i^2=-x_e^2$. Smoothness follows directly from the distinct branch values, or from the Jacobian. The fixed signs embed this quartic linearly in the eight-square model. Its smooth strict transform has degree 4 and self-intersection −8 by adjunction, since $K_Y=2H$ by complete intersection adjunction and the crepant node resolution. The constant $x_b/x_e$ recovers $\sqrt{-2}$, proving minimality of the field. [Quadratic-field records, §§2.3–2.3b](../../../quadfield/NOTES.md)

**A smooth six-square fibre ramified at 5.** On $S=abcegi$ the triple $aei$ gives a map to the smooth conic with coordinates $[x_a:x_e:x_i]$, $x_a^2+x_i^2=2x_e^2$. Its base points are exactly the nodes over $aei$. The blowup resolves the map by recording this direction. Put $U/E=4/5, z=V/E$, and take the fibre at $[1/\sqrt5:1:3/\sqrt5]$. Its other three normalized radicands are $9/5+z, 1-z, 1+z$. The three distinct finite zeros imply independence modulo squares over the algebraic closure. The degree-eight cover has four branch places, including infinity, each with inertia of order two. Thus $2g-2=-16+4\cdot4=0$. The projective fibre is smooth. In the $x_e=1$ chart at most one radicand vanishes simply, and over infinity $x_b\ne0$ with both $x_c/x_b$ and $x_g/x_b$ nonzero, so $x_e/x_b$ is a local parameter. Near the former cone vertices the direction chart gives the same smooth fibre. The defining equations use exactly $\mathbb Q(\sqrt5)$, since the constant ratio $x_e/x_a$ recovers $\sqrt5$. Its inertia conjugate at 5 is a distinct fibre of the same conic pencil. On the resolved K3 they are disjoint, and $F\cdot F^\sigma=0=F^2$. This is an explicit ramified twist with rational plane image. It tests the equality of intersection numbers and shows exactly where the inference to equality of curves ends.

## Reproduction and scope

Run `python3 check_ref1.py` here. The checker uses the Python standard library, one process and the two frozen JSON inputs linked above. It exits 0 with `PASS`. Add `--minors` for the entire labelled list of 84 determinants. The archive search checks the specified records and gives exact replays for the tabulated families and controls. The general conclusion for unlisted curves follows from (a)–(c). This verdict covers only Theorem 1(1)–(2) for the seven- and eight-square surfaces. [Independent checker](check_ref1.py)
