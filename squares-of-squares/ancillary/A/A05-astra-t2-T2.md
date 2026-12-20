# T2 gate report — layout 0123478

**Negative result for the proposed twist descent.** The seventh-cell function has a multiplicity-one genus-two branch component. This rules out its expression, modulo squares, as a one-variable norm through the proposed Gaussian addition map, including after a torsion translation or the passage to doubled points. The exceptional elliptic fibre identified below does not contain Bremner. No spacing or twist class is excluded by this argument.

### Branch and translation

Let $E_a$ have equation $y^2=F(x)=x(x-a)(x+a)$, with $a\ne0$. Write $A=2P,B=2Q$, $X=x(A),Y=x(B)$ and divide grid entries by the scale square. Cell 1 in the displayed orientation is $H=2X-Y-a$. Work over an algebraic closure in characteristic zero. On its zero curve the two ordinates square to $F(X)$ and $F(2X-a)$. The quadratic extensions are independent: their branch sets are respectively $\{-a,0,a,∞\}$ and $\{0,a/2,a,∞\}$. The compositum is connected and has five branch values, each with inertia two. Riemann–Hurwitz gives genus two. The local equation is reduced at a generic point, so this component has odd multiplicity in the divisor of $H$. For comparison, the lines $Y=2X$ and $Y=-X-2a$ each give six branch values and genus three, confirming the other two branch counts in the objection.

Translation by $T=(-a,0)$ sends a finite abscissa $v$ to $-a+2a^2/(v+a)$, interchanging $T$ and the origin. Before doubling, the shift disappears since $2T=0$; after doubling it is an automorphism and preserves the branch genus. On the original $(P,Q)$ surface, every component above this branch is a finite étale cover of its normalization, hence has genus at least two.

For $R=A+[i]B$, a norm specializes geometrically to a product of functions of $A+[i]B$ and $A-[i]B$. The divisor of either factor is supported on fibres, all translates of elliptic subgroups. The same is true for translated maps and, componentwise, for maps composed with isogenies. Multiplying by a square preserves the odd divisor. The genus-two component therefore prevents this norm identity, even with an arbitrary nonzero constant factor. This tests the proposed identity of rational functions; it imposes no restriction on unrelated identities holding only at particular rational points.

### What the addition map actually gives

Put $C=[i]B$, $v=x(C)$. On a fixed addition fibre the double cover becomes
$$z^2=2x(R-C)+v-a.$$
Generically the right hand side has two double poles, at $C=O,R$, and four simple zeros. Its double cover has genus three and already maps to $E_a$ by forgetting $z$. That elliptic target is present before the seventh-cell condition and supplies no new twist restriction.

Here is the exceptional-fibre check. On the normalized branch the addition map has degree four. Its differential is $dX/(2y_A)+i\,dY/(2y_B)$ with $Y=2X-a$. The identity
$$ F(2X-a)+4F(X)=12X^2(X-a) $$
shows a double zero of the differential on the branch over $X=0$ where $y_B/y_A=-2i$ in the limit: the square of that ratio plus 4 is $12X/(X+a)$, and $X$ has order two there. Its image is $R=(-a,0)$. Riemann–Hurwitz gives total ramification two, so this accounts for all ramification. The two normalized branches at each shared branch value $X=0,a,∞$ meet in the product model; their images in the addition base are respectively $(-a,0),(0,0),O$. These and the pole collision at $O$ account for the exceptional specializations. At other points four distinct simple zeros give genus three.

| Addition value | Specialized right hand side | Genus of normalized double cover |
|---|---|---:|
| $O$ | $3v-a$ | 2 |
| $(0,0)$ | $(v-2a)(v+a)/v$ | 2 |
| $(-a,0)$ | $(v-a)^2/(v+a)$ | 1 |

The last cover is étale and connected because the divisor of $v+a$ is twice the nonprincipal divisor $[(-a,0)]-[O]$. These are normalizations of the specialized function fields. For rational $A,B$ and rational 2-torsion $R$ or $O$, conjugating $R=A+[i]B$ forces $2B=0$, hence $2A=0$. These boundary cases cannot be two proper positive square progressions.

There is also an obstruction to transferring the BC43 involution to the generic fibre **over the addition base**. The four zeros have transitive monodromy containing a 3-cycle by the ramification calculation. Its centralizer on four letters is trivial: a commuting permutation fixes the unique fixed letter of the cycle, then every letter by transitivity. An automorphism of the parameter elliptic curve over the base preserving the four zeros would therefore fix all four individually. A nonidentity elliptic automorphism fixing four points must be $C\mapsto S-C$, whose fixed scheme is $[2]C=S$. The rational section $S$ extends over the smooth complete base by properness, so that degree-four cover would be étale everywhere, contradicting the triple ramification. In particular no second relative involution commuting with the deck transformation yields the suggested quotient over this base. This argument leaves open quotients of other constructions or after further nonconstant base change.

### Bremner control

At $a=154$ take $P=(693,17787)$ and $Q=(396,7260)$. Doubling gives $X=7225/36$, $Y=139129/900$ and $900H=289^2$. The addition value is outside the exceptional locus. Multiplication by 900 gives the primitive square
$$
\begin{pmatrix}
319225&83521&139129\\
529&180625&360721\\
222121&277729&42025
\end{pmatrix}.
$$
check.py verifies all nine entries, all eight sums, the seven marked indices and the specialized equations. This is the planted control. The proposed quotient fails the five-hour gate; the positive-rank test of BC43 does not transfer by this method.
