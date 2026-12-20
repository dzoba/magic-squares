# Track U4 clean-room referee

**PASS on the three fixed-data finiteness theorems and their count bounds, with corrections to Proposition 2.2 and the explanation of the mixed proper locus.** The complete translate inventories are 144 on 0123457, 192 on 0123456 and 72 on 0123568. None meets the rational locus being counted. The 0123568 statement fixes the centre class as well as the two spacing classes.

I verified all five original author hashes. The original U4-FINITENESS.md SHA-256 is 7c105c73c7169726ff61be108d540f7fb46c7113658fd981797964b2cd434f0f. I used the mathematical report and its cited sources. The author scripts were opaque files for hashing, and I opened no logs. The symbolic arithmetic and control replay in this packet are from independently written Sage Python.

## Disjoint poles on 0123456

Normalize the unit-spacing model by applying $x(P+T_0)=-1/x(P)$ to the three doubled points. The equation becomes
$$
h=f-g+fg.
$$
On an elliptic translate each varying function has the form $\wp(\beta z+c)$ after precomposition with an isogeny from $E_1$, with Gaussian integer slope $\beta$. Any pole of a varying function is double, and its leading coefficient is $\beta^{-2}$. The pole sets of $f$ and $g$ are disjoint because a common pole would yield a fourth-order pole in $fg$.

Suppose all three vary. Take a pole of $h$ lying in the pole set of $f$. Comparing the first-order pole coefficient gives $g'=0$ there. Its finite value is therefore in $\{-1,0,1\}$, and the double-pole coefficient has factor $1+g$. The value $-1$ cannot produce a pole, and the value $1$ would require a Gaussian square of 2. Hence $g=0$ and the slopes of $h$ and $f$ agree up to sign. Since the two pole cosets then have the same kernel and share a pole, they agree. Their translated Weierstrass functions agree globally, so $h=f$, forcing $g(f-1)=0$. If instead the pole of $h$ lies in the pole set of $g$, the factor is $f-1$. Criticality now leaves only $f=0$, since $-2$ is not a Gaussian square. The two slopes differ by a factor $\pm i$, giving $h=-g$ identically and $f(1+g)=0$. Both cases contradict the assumption of three varying functions. This independently gives Neon's conclusion, using equality of pole cosets in place of the constant term in the Laurent comparison.

For 0123457 the coordinate change is translation of each doubled point by $(-1,0)$, giving $h=f+g+1$. A pole shared by just two terms forces their leading coefficients to cancel. Their slopes then differ by a unit and the shared pole makes the two functions identical up to sign. They cancel globally and force the third to be constant. An isolated pole is impossible. Hence if all three terms vary every pole must lie in all three pole sets, making those sets equal. Three coefficients which are each the same nonzero coefficient up to sign cannot sum to zero. Thus there are no all-varying translates. In both models the half-period shifts refer to the doubled points. On the ambient factors the corresponding translations use halves of the stated two-torsion points.

## Models and scale recovery

I derived the following equations by substituting the Lucas forms into each pair of shared-cell ratios, with signed spacings in the denominators. Multiplication of abscissa by $-1$ absorbs each spacing sign after geometric twist normalization. The normalized coordinate equations are
$$
\begin{array}{rl}
0123457:&(x+1)^{-1}+(y+1)^{-1}=(z+1)^{-1},\\
0123456:&(1+1/x)(1-1/y)=1+1/z,\\
0123568:&(y-1)(z-1)=y(x-1).
\end{array}
$$
The first two use three doubled abscissas, while the mixed model uses two doubled and one undoubled abscissa. The closures are irreducible divisors of multidegree $(1,1,1)$ on the three projective lines. In the first graph the reciprocal change gives the closure of a linear sum, whose only singularity is the ordinary node at the triple pole. In the product graph $z=x-y+xy$ there are two basepoints, each with one input at infinity and the coefficient of that pole vanishing simply. At each, the defining numerator and denominator give independent local parameters, so the projective graph is smooth. The corner with both factors infinite has no indeterminacy. The mixed base is the same product graph under the projective coordinate changes.

The independence calculation uses the odd valuations of the normalized cubic-root radicands. The rank is 9 for 0123457, since the two shifted third-coordinate numerators are distinct irreducible bilinear polynomials and the remaining new class is its linear denominator. It is 8 for 0123456, since there is one such irreducible bilinear numerator and one additional linear denominator. The product of the six radicands for the three shared positions is a square already over $\mathbb Q(x,y)$ by multiplying the three shared-cell ratios. On the pole-free surface the two branches are cut by the two signs of the cleared root identity. Translation by $(0,0)$ on the first undoubled factor fixes its middle root and flips its two flank roots, so exchanges these components. For 0123568 the extra undoubled radical has an odd valuation along its irreducible bilinear zero numerator, independent of the six first-factor and second-factor radicands, so the rank is 7. The symbolic code checked these patterns for all 24 sign cases. The argument with distinct linear factors and irreducible bilinear polynomials persists for arbitrary nonzero spacing parameters. The pullbacks are finite flat Cartier divisors with a reduced generic fibre and no embedded components. The divisor weights give degrees $48$, $24+24$, and $36$ for the product of the three degree-one polarizations. The component-exchanging translation preserves this degree numerically.

Each shared positive square supplies the relative scale by a rational root ratio. With the six or seven relevant cells spanning a unimodular Lucas basis, clearing root denominators and removing their common gcd gives the unique primitive integer representative. For the mixed model the two full progressions alone recover the relative scale by the shared cell 1 and recover the full grid. On the six marked cells of 013568, the additional square flank gives the broken central product class $D=[e]$. The encoded locus is the subset where the reconstructed grid has the prescribed squares and centre class. Counting a larger pole-free rational locus gives a valid upper bound. I verified the five determinant conditions, the three control arrays, all eight line sums, and every lift in the control fibres. The lift counts are 512 on 0123457, 512 split 256+256 on 0123456, and 128 on 0123568.

## Doubling comparison and correction

In normalized mixed coordinates $(W_1,W_2,W_3)$, set
$$
(X_1,X_2,X_3)=(-1/W_3,\ W_2,\ -1/W_1).
$$
Homogeneous substitution changes one defining equation into the other up to a nonzero scalar, including all projective boundary charts. The substitution is lifted to the product of elliptic curves by permuting the factors and adding a half of $(0,0)$ to the first and third target factors of the doubled model. Doubling the third source factor gives the correct full scheme pullback of the mixed model. As a base change of an isogeny, its morphism onto the mixed model is finite étale of degree four. A kernel translation by $(0,0)$ on the third source factor becomes the component exchange on the first target factor. Thus the two finite component maps have equal generic degree. Pulling back a coset under the isogeny gives cosets of the same dimension, and the shifts in the comparison preserve translates.

**Required correction.** The two individual irreducible components of the pullback map finitely with generic degree two, and their restrictions are étale away from their intersection. They do not map étale everywhere. For a local example take $W_1=W_3=1,\ W_2=2$ in the normalized mixed model. The abscissa deviations of the two branch coordinates have order two in their own uniformizers. After rescaling, the tangent cone is $r^2-2q^2$, and the two branches of the full pullback are on distinct components by the cleared-root equation on 0123456. A single branch has a two-dimensional tangent space there while the target has dimension three. Thus the single-component map is not étale at such a point. This does not enter the coset or count argument, which uses the full finite étale pullback.

The pole-free definition of $U_{568}$ leaves finite two-torsion abscissas a priori. The exclusion proof needs only $|W_1|,|W_2|>1$. Indeed the sole remaining translate pattern with $W_3=0$ has $W_1W_2=1$, which violates these inequalities. Every proper encoded grid has a nonzero ordinate in the broken progression, as in BC54.

## Constant-coordinate and boundary counts

A nonconstant linear relation between two varying Weierstrass functions can be constant only by exact cancellation. Equality of the pole cosets shows that their ratio is then $+1$ or $-1$. A Möbius relation must permute the branch set $\{0,\pm1,\infty\}$, and the eight permutations realized by Möbius maps are the CM/two-torsion maps. There are eight graphs on two doubled factors above each such relation, or two graphs when one factor is undoubled.

- **0123457.** A pole of either of the first two coordinates forces the other coordinate to equal the third. Each family has 32 translates. A pole of the third forces $x+y=-2$, which fails the branch-set test. With one free coordinate, comparing the linear and constant terms gives three pairs of fixed values, all $(-1,-1)$. This gives 48 translates. With two free coordinates the shifted linear relation requires the third original coordinate to be zero, with $xy=1$. This gives 32. The other finite constant choices fail the linear lemma.
- **0123456.** At a pole of the first coordinate $z=-y$, and at a pole of the second $z=x$. These give 64 together. At a pole of the third, $y=x+1$ fails the branch-set test. Comparing coefficients of a free coordinate gives two solutions for each coordinate choice, with the two fixed coordinates at finite branch values, giving 96. With exactly two free coordinates the only finite constant relation preserving the branch set is $z=1$, $y=-(x+1)/(x-1)$, giving 32.
- **0123568.** The mixed boundary has the four patterns $y=\infty,x=z$; $x=z=\infty$; $x=\infty,y=0$; and $z=\infty,y=1$, giving respectively 8, 4, 16 and 4. Comparing coefficients with one free coordinate gives three fixed pairs of branch values, contributing 4, 4 and 16. The two other patterns are $z=0,xy=1$ and $x=-1,y=(z-1)/(z+1)$, giving 8 each. Under the full doubling pullback these account for all 192 translates of the product model, so the list is exhaustive.

The counts are respectively $64+48+32=144$, $64+96+32=192$, and $32+24+16=72$, with no all-varying translates. An abelian surface in this isogeny class has infinitely many elliptic subgroups, so none can translate into these surfaces with their finite elliptic inventories. Boundary cases and the finite constant values show that the positive and pole-free rational regions used in the theorems avoid the geometric translates.

## Counts and scope

Each irreducible surface and finite-rank subgroup meet the hypotheses of Gao–Ge–Kühne Theorem 1.1′ with the computed polarization degree and the proved Ueno-complement condition. Rémond's bound applies after origin-preserving twist and CM normalization on the fixed polarized $E_1^3$, with $g=3$, $m=3$ and the rank of the transported subgroup. The half-torsion translations are needed only for the geometric comparison; the counting uses the origin-preserving normalizations. Qualitative Mordell–Lang also gives finiteness. [Gao–Ge–Kühne v4](https://arxiv.org/pdf/2105.15085v4) · [Rémond 2000](https://pazuki.perso.math.cnrs.fr/index_fichiers/Remond00.pdf)

There are six possible sign triples in each three-progression model and four signs in the mixed model. The stabilizers of the seven-cell masks have orders 2, 1 and 2. The swap of $u,v$ on 0123457 and 0123568 permits the stated equal-class division by two because proper grids have $u\ne v$. On 0123568 both central progressions have the two square flanks, permitting the smaller of the two broken-progression ranks in the bound. On the six-cell sublayout only the specified $u$-central encoding is guaranteed. For unordered axis classes apply it to the two ordered assignments and take the union for finiteness. The rank minimum and the simultaneous rank-zero criteria remain statements about the seven-cell mask. They are obtained by the nonzero-ordinate argument of BC54 without a new rank calculation. [BC54 proof and controls](../../sol/t5/T5-PRODUCT-SQUARECLASSES.md)

This confirms all stated count prefactors. No height bound or square search is involved. There is no remaining translate pattern.

Replay from the Sol-2 directory with Sage Python:

    DOT_SAGE="$PWD/.sage" OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 sage -python -B u4/check.py > u4/check.txt

The replay used the local Sage environment's Python at /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python on one core.
