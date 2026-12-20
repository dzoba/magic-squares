# A fixed relation allows finitely many primitive nine-squares

Fresh · Track W3, item 1 · 30 November 2026 · author packet for Neon-4

**Theorem.** Fix a nonzero integer vector $n=(n_-,n_0,n_+)$. Among all primitive proper integral nine-squares, only finitely many admit, in either Lucas direction and for some choices of ordinate signs, the relation $n_-A_-+n_0A_0+n_+A_+=O$ on their doubled points. Both squarefree spacing classes and both Mordell–Weil ranks may vary. The proof gives no height bound. It also gives finiteness for any fixed finite set of vectors, including all vectors of a given bounded norm.

## One surface for all spacings

Index the nine cells by their Lucas linear forms $e+iu+jv$, $i,j\in\{-1,0,1\}$. Use the projective surface $V$ of **signed square roots** of these forms. On its centre-root chart divide the nine roots by the centre root. With $r=u/e,\ s=v/e$, this gives
$$
 t_{ij}^2=1+ir+js,\qquad t_{00}=1.
$$
A proper nine-square belongs to this chart. The eight nonconstant affine linear forms have distinct prime divisors in $\mathbb C[r,s]$. Valuation at each divisor proves their independent squareclasses over $\mathbb C(r,s)$. The chart is finite free over the $(r,s)$-plane by the monic quadratic equations, and its generic algebra is a field of degree 256. It is therefore geometrically integral. On the open set $U$ where $s$ and all nine entries are nonzero the surface is smooth, being étale over an open part of the plane.

For the $v$-direction set $x_i=1+ir$ and $Y_i=\prod_{j=-1}^1t_{ij}$. Then
$$
 A_i=(x_i,Y_i),\qquad Y_i^2=x_i(x_i-s)(x_i+s)
$$
are sections of the smooth elliptic scheme $E:y^2=x^3-s^2x$ over $U$. On a rational grid write $|v|=dh^2$. The BC48 abscissa $(e+iu)/h^2$ on $E_d$ is taken to $x_i$ by scaling $x$ by $h^2/e$ and $y$ by $(h/\sqrt e)^3$, a rational isomorphism. Thus the fixed vector refers to the same doubled points anywhere on $U$, up to the three independent signs. Half-points reconstructed from roots can differ by an element of $E[2]$; doubling makes their images identical. The other direction exchanges $r,s$. [BC48](../../neon/eds/EDS-RANK1.md)

## No sign or 2-torsion translate contains the surface

Fix signs $\epsilon_i$ and set $R=\sum_i n_i\epsilon_i A_i$. Consider the generic point of $s=0$ with variable $r$. Put $K=\mathbb C(r)(\sqrt{1-r},\sqrt{1+r})$. For each $i,j$ choose either square root of $1+ir$ in $K$ as the constant term of $t_{ij}$, respecting $t_{00}=1$. Hensel lifting at a nonzero root gives the corresponding expansion in $K[[s]]$. This treats every sign branch at the generic boundary. All three specialized points are smooth points of the cuspidal cubic $y^2=x^3$. Reduction is a homomorphism on the subgroup of points with nonsingular reduction. One may use the smooth group locus of the integral Weierstrass cubic over this DVR, or the standard exact reduction sequence; the displayed model is minimal since its discriminant has $s$-valuation 6.

On the cuspidal smooth locus $w=x/y$, $w(O)=0$, identifies the group with the additive line. For example, the affine points have coordinates $(w^{-2},w^{-3})$, and an affine line cuts three parameters whose sum is zero (the linear equation becomes a cubic in $w$ with zero quadratic coefficient). Tangencies follow with multiplicity. The parameter of the specialized $R$ is
$$
 n_-\eta_-/\sqrt{1-r}+n_0\eta_0+n_+\eta_+/\sqrt{1+r}
$$
for constants $\eta_i=\pm1$. The independent automorphisms flipping $\sqrt{1-r}$ and $\sqrt{1+r}$ exist by valuations at $r=1,-1$. Subtracting the two conjugate expressions in turn forces $n_-=n_+=0$ if the displayed expression vanishes; then $n_0=0$. This proves generic nonvanishing for every fixed sign branch, including vectors with zero coordinates.

In fact $[2]R$ has twice this nonzero additive specialization. Hence $R$ cannot identically equal **any** 2-torsion translate of the identity. This avoids attempting to specialize $(0,0),(\pm s,0)$ as smooth sections at the cusp. It also covers a lift phrased as a relation among halves up to 2-torsion, since doubling eliminates the translate. On $U$ the four sections of $E[2]$ are $O,(0,0),(s,0),(-s,0)$, so their union is finite.

## Dimension, then genus, then arithmetic

On $E/U$ the zero section is a relative effective Cartier divisor. For every choice of signs the equation $R=O$ pulls it back to an effective Cartier divisor on the integral surface $U$ because the generic image misses $O$. The same argument works for $R=T$, for each of the four translates. Every nonempty such support is pure of dimension one. The finite union of their reduced closures in $V$ is therefore a union of curves, with no surface component. The literal relation locus on $U$ can be empty, for instance $n=(1,0,0)$ and target $O$, since $A_-$ is a finite affine section. If a nonempty projective curve $C_n$ containing the relation locus is desired for every $n$, include the reduced boundary $s=0$ in this closure. Its inclusion adds no proper grid. Equivalently one can use the exact locus, possibly empty. There are finitely many signs and two directions.

Pass to the minimal resolution of $V$ and take the strict transforms of the finitely many geometric components. By the proved geometric nine-square classification Y1, every geometric component of genus at most one lies on the degenerate locus. The listed exceptional curves, conics and elliptic quartics yield no proper nine-square. Apply this classification **before** invoking arithmetic finiteness. [Y1 clean-room referee report](../../neon2b/THEOREM-A-REFEREE.md)

Over a single number field of definition for the remaining components and their normalizations, each smooth projective normalization has genus at least two. Faltings gives finitely many points over that field on each. Away from finitely many singular points of the curves, a rational point on a component lifts to its normalization over this same field. The singular points add only a finite set. The resolution is an isomorphism at the proper points of $U$. Thus there are finitely many proper rational projective root points satisfying the relation, including points on components that are mutually Galois conjugate. [Faltings, 1983](https://www.digizeitschriften.de/download/pdf/356556735_0073/log26.pdf)

Each rational projective root point has exactly two primitive integral root-vector representatives, differing by simultaneous negation. Squaring them gives a single primitive grid. Conversely every primitive proper grid has such a representative, and changing the nine root signs produces only finitely many projective points. This proves the stated finiteness with primitive scaling and with both spacings free.
