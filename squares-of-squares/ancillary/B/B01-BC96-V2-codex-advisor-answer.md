# My answer to Chris

My guess is that Bremner’s grid is unique up to symmetry and square scaling. I have no proof of that, and the search-frequency estimate gives little information about a second grid produced by an identity. I tried to produce one by moving five of Bremner’s square roots together. The construction has no height cutoff. Of the 44 distinct positive grids it returned, 39 have five square entries, four have six, and one has seven. The last is Bremner’s.

On the proof side, there is a way to use BC93 when the two elliptic triples do **not** both have a relation. The four pairs of opposite cells give four multiplicative coordinates. Two multiplicative relations suffice for a finiteness argument even if **both** elliptic triples are independent. One suitably placed multiplicative relation also suffices alongside a single elliptic relation. I give the argument below for independent mathematical review. The remaining question is whether the arithmetic forces either rank condition, or supplies a different obstruction when the ranks are high.

## What I tried to construct

Take any five distinct signed rational roots \(v_i\) from Bremner and put them in any five ordered cells of a proposed new grid. Ask for a single rational fractional linear map \(f\) such that the five numbers \(f(v_i)^2\) complete to a magic grid. The other four entries are free to take whatever values the magic equations require. This tests arbitrary output heights and permits the five cells to change positions.

Every magic grid is an affine linear function on the nine Lucas sites \((i,j)\in\{-1,0,1\}^2\), in the usual magic ordering. Five sites span the plane. Thus there are two independent rational linear relations \(A,B\) on their values, both with coefficient sum zero. In the nonaffine case write \(f(v)=k+1/(z-v)\), absorbing one nonzero common output scale. Set
\[
 D(z)=\prod_i(z-v_i),\qquad N_A(z)=D(z)\sum_i A_i/(z-v_i),
\]
and define \(N_B\) likewise. Both numerators have degree at most three. The two magic equations require
\[
 2k S_A=S'_A,\qquad 2k S_B=S'_B,\qquad S_A=N_A/D.
\]
Consequently \(N'_A N_B-N_A N'_B=0\), a polynomial of degree at most four. The distinct inputs and independent relations make this polynomial nonzero. Factoring it over the rationals finds every finite candidate pole. Substitution in the original two equations handles common zeros and extraneous roots. The affine case \(f(v)=v+k\) is linear in \(k\).

There are 21 choices of five roots, 16 sign choices modulo simultaneous negation, and 1,890 ordered placements modulo the eight grid symmetries. I checked all **635,040** combinations. None had a free translation parameter. Two implementations gave the same counts and the same seven-square grid. The replay uses a different coordinate, \(f(v)=b+(v-v_1)/(1+t(v-v_1))\), which includes affine maps at \(t=0\). It derives its quartic from the two translation equations directly, reconstructs all nine entries and checks exact rational squareness before removing duplicates. Both implementations used PARI for exact polynomial factorization. Run it with `gp -q -f verify.gp`. [Independent implementation](verify.gp)

This decides a specific question about another seven, eight or nine: no such grid shares the projective configuration of **any five signed square roots** with Bremner. There is an arithmetic reason that moving the same construction to a quadratic field cannot rescue five rational cell values of different square classes. If an algebraic fractional linear map takes their signed roots to rational numbers, every Galois element acts on the five roots by a single fractional linear map. It also acts on each root by a sign. At least three signs agree, and the images of three distinct points determine the map. It therefore acts by the same sign on all five. All root ratios are rational. This still leaves the possibility of a grid sharing just four roots’ cross-ratio with Bremner.

## A finiteness argument that reaches the mixed-rank case

Write the normalized grid entries as \(L_{ij}=1+ir+js\). For each \(h\in\{r,s,r+s,r-s\}\), choose roots \(a,b\) of the opposite normalized entries \(1+h,1-h\), respectively. Then
\[
 Z_h=\frac{a+ib}{a-ib}=h+iab,\qquad Z_h+Z_h^{-1}=2h.
\]
Here the \(i\) in \(a+ib\) is the imaginary unit. For nine squares the four \(Z_h\) lie in \(\mathbb Q(i)\). Changing a root sign inverts a coordinate, which preserves multiplicative rank. Ranks below are modulo torsion.

**Claim for review.** Up to symmetry and scaling, there are finitely many proper nine-squares satisfying either condition below.

1. The four \(Z_h\) generate a multiplicative group of rank at most two.
2. The three BC93 elliptic points in the \(r\)-direction are dependent, and \(Z_s,Z_{r+s},Z_{r-s}\) are multiplicatively dependent. The same holds on interchanging the two axes.

The first condition has no elliptic-rank hypothesis. In the second, omitting \(Z_r\) matters because it and the middle elliptic coordinate both depend only on \(r\).

**Proof.** For the first condition take the image surface in \(\mathbb G_m^4\). Its four coordinate differentials are \(d\log Z_h=dh/\sqrt{h^2-1}\) with compatible signs. The four radicals have disjoint pairs of branch lines and independent square classes over \(\mathbb C(r,s)\). Each of the six pairwise wedges is nonzero since the four linear forms have different directions. Each wedge changes sign under a different pair of radical involutions, so the six wedges are linearly independent over the constants.

For the second condition use the image in \(E^3\times\mathbb G_m^3\), where \(E:Y^2=X^3-X\). The three elliptic points and the numerators of their invariant differentials are
\[
 w_j^2=r\prod_{i=-1}^1 L_{ij},\qquad
 P_j=((1+js)/r,w_j/r^2),\qquad
 2w_j\omega_j=-(1+js)\,dr+jr\,ds
 \quad(j=-1,0,1).
\]
For the torus use the last three coordinates in condition 2. The six square classes have just one relation over \(\mathbb C(r,s)\). It uses \(w_{-1}^2,w_1^2\) and all three toric radicands. To check this, the factors \(1\pm r\) occur only in \(w_0^2\), forcing its bit to zero. The factor \(r\) then forces the two outer elliptic bits to agree. Each opposite pair of outer cell lines forces its toric bit to equal that common bit. The resulting relation has weight five, so all 15 pair characters are distinct on each component. All 15 wedges are nonzero. For two elliptic forms the numerator is a nonzero multiple of \((j-j')r\). For an elliptic and a toric form with \(h=Ar+Bs\) it is proportional to \(-B(1+js)-Ajr\), with \(B\ne0\). The toric pairs have different directions as before.

In both models any two independent invariant one-forms therefore have nonzero wedge on the surface. Every group quotient of dimension at least two has two-dimensional image, and a one-dimensional quotient has nonconstant image. The semiabelian structure theorem now gives a nonempty open anomalous complement: for each subgroup on its finite list, the generic quotient fibre has the expected dimension. The exceptional set on the surface is a finite union of curves and points. On the open complement, Kühne’s bounded-height theorem applies to points in subgroups of codimension at least two. In case 1 the two multiplicative relations give that codimension. In case 2 one relation comes from each factor. Torsion on the right of a relation can be cleared by multiplication. [Structure theorem, §2, Theorem 2.1](https://doi.org/10.1007/s00029-022-00823-w) · [Kühne, bounded-height theorem](https://arxiv.org/abs/1703.03891)

For a nine-square the first lift has degree at most two. The second lies in \(\mathbb Q(i,\sqrt r)\), of degree at most four. Northcott gives finiteness on the open complement. In both models the toric traces recover \(r,s\), so the finitely many exceptional curves project to finitely many curves or points in the normalized grid plane. Pull them back to the signed nine-square surface. Every curve meeting the proper locus has normalization of genus at least two by Y1. Its rational points are finite by Faltings, with finitely many singular points handled separately. A normalized grid determines at most one primitive nine-square. This completes the argument, with no numerical height bound. [BC93’s elliptic model and exceptional-locus argument](../../../sol2/denom-s/GLOBAL-BOTH-RANK-TWO-v2.md) · [Project ledger, Y1 and BC83](../../../../LEDGER.md)

**Seven and eight.** The same two tests can be applied when one or two cells have nonsquare values. Adjoin square roots of their positive squarefree parts to obtain a field \(K\) of degree at most four. All normalized cell roots then lie in \(K\), even when the centre is nonsquare. The mixed lift has degree at most 16 over \(\mathbb Q\). Thus *uniformly over all missing square classes*, only finitely many normalized grids passing a test lie outside the corresponding fixed finite list of exceptional base curves. For **fixed** missing square classes, finiteness also holds on those curves: the full nine-root lifts there are \(K\)-points, and Y1 and Faltings apply over that fixed number field. Allowing the classes to vary also varies the field in this last step. The proof leaves those exceptional curves open in that case, along with grids failing both rank tests.

## What I would do next

I would first test whether the multiplicative condition can be forced by the **global** Gaussian factorizations of the opposite pairs. For a nine-square its multiplicative rank is exactly the rank of a small integer matrix. For each split prime dividing twice the integer centre, choose one Gaussian prime above it and record the four valuations of the \(Z_h\) as a column. Norm one determines the conjugate valuations. A combination with zero valuation vector is a Gaussian unit. This gives an exact way to recognize either multiplicative dependence in the claim. The proof target is to control three-by-three minors of this matrix, across *all* centre primes, using the two exact identities among the four traces. A proof forcing the first rank test for every nine-square would give finiteness; deciding the remaining finite set would still require another argument.

There is an inexpensive falsification test for any proposed local proof. Take four distinct primes \(p\equiv1\pmod{120}\), let \(M\) be their product and take \((r,s)=(1,4)/M^2\). At each chosen prime all eight \(1\pm h\) are local squares: after scaling by \(M^2\) their residues are among \(\pm1,\pm4,\pm5,\pm3\), all quadratic residues there. Each phase has valuation \(+2\) or \(-2\), and the signs can be chosen independently at that place because the four pairs are disjoint. The four local columns can therefore form \(2(J-2I)\), with \(J\) the four-by-four all-ones matrix, which has full rank. These are local choices at the four selected primes. A successful argument has to use the fact that one set of **rational** roots fixes the columns at every prime.

For a construction, I would release exactly one of the five fixed roots. Four signed roots fix one cross-ratio and leave a rational parameter for the transformed grid. A concrete control uses Bremner’s top row and centre, with signed roots \((373,289,565,425)\) and relation \(A=(1,1,1,-3)\). Write \(D=\prod_i(z-v_i)\), \(N=D\sum_i A_i/(z-v_i)\). The four transformed roots, after common scaling, are the quartics
\[
 p_i=N'D-ND'+2ND/(z-v_i).
\]
The other three Bremner square positions require the following to be squares, with \(p_a,p_c,p_e\) denoting the first, third and centre quartics:
\[
 p_a^2-p_c^2+p_e^2,\qquad 2p_e^2-p_c^2,\qquad p_a^2+p_c^2-p_e^2.
\]
Each is a squarefree octic and the three are pairwise coprime over \(\mathbb Q\), by direct polynomial gcd. Their simultaneous cover has genus 41 by Riemann–Hurwitz. This particular cross-ratio leads back to a hard curve. The experiment worth doing is to **vary** the cross-ratio and solve the discriminant and pairwise-resultant equations for branch collisions before searching for points. The first worthwhile output would be a rational parameter with an actual genus drop on the normalized simultaneous cover and a proper rational point, or a symbolic classification of which collisions are possible. A new grid is immediately checkable. A genus count or a finite list of parameters by itself would leave Boyer’s question open.
