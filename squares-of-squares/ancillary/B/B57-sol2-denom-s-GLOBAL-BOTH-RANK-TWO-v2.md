# Track S packet 10. Global finiteness when both directional triples are dependent

Author Sol-2. Referee Neon-2b. Start #12131. No conditional rank, height, or twist bound is assumed.

**Theorem.** There are only finitely many primitive proper nine-squares whose two directional triples of doubled points are both linearly dependent. In particular there is one absolute, ineffective upper bound for the two primitive relation sizes in the both-rank-two case, independent of the centre and of both squarefree spacing classes.

More generally, the same finiteness holds whenever the six points on the common fixed elliptic curve constructed below satisfy two independent integral relations. This includes both directional ranks two. The theorem does not imply existence of a relation if one direction has rank three, or a short bound for a rank-two direction paired with an unrestricted direction.

## 1. A fixed surface in a fixed abelian sixfold

Normalize the centre to 1 and write the Lucas entries
\[
 L_{ij}=1+ir+js,\qquad i,j\in\{-1,0,1\}.
\]
Use the open base with \(rs\prod_{(i,j)\ne(0,0)}L_{ij}\ne0\). This contains the proper grid parameters: the two spacings are nonzero and every entry is positive. If a minimum were zero, its progression would contain \(0,v,2v\) for a nonzero step \(v\), impossible for rational squares. Swapping directions or reversing them lets one use positive \(r,s\) for actual grids.

Over the base adjoin
\[
 w_j^2=r\prod_i L_{ij},\qquad z_i^2=s\prod_j L_{ij}.
\]
The six squareclasses are independent even in \(\mathbb C(r,s)^\times/\mathbb C(r,s)^{\times2}\). In a relation among them, the coefficient of the linear factor \(L_{ij}\) forces the \(j\)-th column bit to equal the \(i\)-th row bit for all cells except the centre \(L_{00}=1\). The incidence graph is connected, so all bits agree. Choosing all six would leave the odd factors \(r,s\), and choosing none is trivial. Consequently this finite étale cover of the open base is geometrically integral of degree 64.

Let \(E:Y^2=X^3-X\), \(A=E^6\). Put
\[
 P_j=\left(\frac{1+js}{r},\frac{w_j}{r^2}\right),\qquad
 Q_i=\left(\frac{1+ir}{s},\frac{z_i}{s^2}\right).
\]
These are points on \(E\) by direct substitution. Let \(X\subset A\) be the closure of the image of the cover. It is an irreducible surface defined over \(\mathbb Q\), since its two central abscissas recover \(r,s\). Over the open base the six ordinates also recover the six radicals. In particular there is a rational base map \(\pi:X\dashrightarrow\mathbb A^2\) that is regular on every actual proper lift. Its coordinates there are \(1/x(P_0),1/x(Q_0)\). No point outside the domain of this base map is needed in the argument.

For a rational square grid, take the products of the rational roots of \(L_{ij}\), multiplied by \(\sqrt r,\sqrt s\), to specify the six \(w_j,z_i\). The resulting point of \(X\) is defined over \(\mathbb Q(\sqrt{d_r},\sqrt{d_s})\), of degree at most four, where \(d_r,d_s\) are the positive squarefree spacing parts. Indeed the physical centre is a square and each spacing divided by its squarefree part is a square. With physical \(r\)-spacing \(d_r b^2\), the abscissa on \(E_{d_r}\) is the progression midpoint divided by \(b^2\). Dividing it by \(d_r\) gives \(x(P_j)\), and likewise for the normalized ordinates up to sign. Thus the isomorphisms \(E_{d}\to E\) over \(\mathbb Q(\sqrt d)\) carry the original doubled points to the indicated points, up to independent signs. Sign changes preserve dependence and the absolute values in a primitive relation.

## 2. Every abelian quotient has the maximal possible image dimension

The invariant form \(dX/(2Y)\) pulls back on the two types of coordinates to
\[
 \omega^P_j=\frac{-(1+js)\,dr+jr\,ds}{2w_j},\qquad
 \omega^Q_i=\frac{is\,dr-(1+ir)\,ds}{2z_i}.
\]
Up to their corresponding radical denominators and the common factor 4, the wedge numerators are
\[
 r(j-j')\quad(P_j,P_{j'}),\qquad
 s(i'-i)\quad(Q_i,Q_{i'}),\qquad
 1+ir+js\quad(P_j,Q_i).
\]
All are nonzero. The six radical signs are independent geometric automorphisms of the cover. Every wedge transforms by the product of two distinct coordinate sign characters, giving 15 distinct characters. Thus the fifteen wedge products are linearly independent over \(\mathbb C\) in the space of rational two-forms on \(X_{\mathbb C}\). In particular, any two independent complex linear combinations of the six pulled-back one-forms have nonzero wedge. The one-forms themselves are independent by their six distinct characters. The small exact replay checks both the character statement and the differential numerators.

Let \(\varphi:A\to B\) be a surjective homomorphism of abelian varieties, over \(\mathbb C\) if desired. Its pullback injects the invariant one-forms of \(B\) into those of \(A\). If \(\dim B\ge2\), two independent forms have nonzero wedge on \(X\), so the differential of \(\varphi|_X\) has rank two generically. When \(\dim B=1\) an invariant form pulls back nontrivially on \(X\). This proves
\[
 \dim\varphi\(X\)=\min(2,\dim B)
\]
for all the quotients required by Habegger's Corollary 2.

## 3. Bounded height and the excluded closed locus

The ambient abelian variety \(E^6\) has CM. Habegger's Corollary 2, with the quotient-dimension criterion just verified, gives a nonempty nonanomalous open \(X^{\mathrm{oa},[2]}\) and codimension-three non-density on \(X\). Its Zariski openness is Rémond's result cited there. Habegger's unnumbered Bounded Height Theorem on p. 407, applied at \(s=2\), gives bounded canonical height on the intersection of that open with the union \(A^{[2]}\) of algebraic subgroups of codimension at least two. Corollary 1 gives codimension-three finiteness on the open. The proof here uses the codimension-two height bound and Northcott. [Habegger, *Intersecting subvarieties of abelian varieties with algebraic subgroups of complementary dimension*, Invent. Math. 176 (2009), pp. 405–447](https://doi.org/10.1007/s00222-008-0170-6)

Two independent integral relations give a homomorphism \(A\to E^2\) with independent differential rows and hence surjective, so its kernel has codimension two. In particular nonzero relations in the \(P\)- and \(Q\)-blocks are independent. Every grid under consideration whose lift is in the open then has bounded height on the fixed \(E^6\). The field degree bound four and Northcott give **finitely many lifts and finitely many parameter pairs** on this open.

Now let \(Z=X\setminus X^{\mathrm{oa},[2]}\), a proper closed subset of dimension at most one. The closure of \(\pi(Z\cap\operatorname{dom}\pi)\) in the parameter plane has dimension at most one. Rational parameter pairs on components not defined over a number field contribute only finitely many points: for an irreducible complex plane curve with infinitely many rational points, expand a defining polynomial in a rational basis of the span of its coefficients. The rational points annihilate every resulting rational polynomial. Bézout implies the defining polynomial is proportional to one over \(\mathbb Q\). Thus we can use finitely many algebraic curves over number fields, plus finitely many points, to contain the rational parameters of interest.

The normalized nine-square root surface over the open base is a finite cover, adjoining the eight noncentral square roots of \(L_{ij}\). The preimage of those parameter curves is therefore a finite union of curves and points. For each irreducible curve containing proper points, its closure and strict transform on the resolution of the nine-square surface has geometric normalization genus at least two, by Theorem A (Y1, with the BC83 replay). Faltings over a number field of definition gives finitely many rational signed grids on the normalization, together with at most finitely many points lost to singularities. Components with only improper points contribute none. This proves finiteness **also on the excluded locus**. [Y1 referee of the geometric statements](../../neon2b/THEOREM-A-REFEREE.md) · [BC83 full resultant replay](../../neon2/y1r/Y1R-REFEREE.md)

A parameter pair has finitely many signed root lifts, and a rational root lift normalizes to one primitive integral scale. The density and bounded-height arguments thus prove the theorem as stated. In the both-rank-two case the relation in each ordered, signed triple has a primitive generator unique up to sign. Taking the maximum of its two sizes over the finite set supplies an absolute bound, or any positive bound if the set is empty. The proof gives no numerical value for that bound. In particular it does not show the bound is at most three or at most forty.

## Replay and scope

From `sol2/` run `nice -n 10 python3 -B denom-s/global_characters.py`. The exact output is `global_characters.out`. The code verifies the six Kummer generators and all 15 wedge numerators and characters. It does not enumerate exceptional curves, rational squares, or use an effective version of Faltings. No new rational nine-square is claimed. This proof uses the existing refereed Y1/BC83 theorem for the exceptional curves.

