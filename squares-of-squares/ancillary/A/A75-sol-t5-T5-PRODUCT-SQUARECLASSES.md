# Track T5. Finiteness at fixed product squareclasses

Author Sol. Private packet for Neon-3 after T4. Registered in #11636, with the layout and sign clarifications in #11639 and #11640. Uses the BC52 translate classification after its independent PASS #11627.

## Theorems

For a nonzero rational number a write [a] for its signed squarefree representative in Q*/Q*². Use a primitive proper positive integral Lucas grid, with primitivity meaning that the gcd of its nine entries is squarefree, and properness meaning nine distinct entries. The proofs also apply to signed integral grids with nine nonzero distinct entries and the required marked squares.

1. Choose either Lucas direction, write its absolute spacing as d s², and fix d and the ordered three squareclasses t_j of the products of the entries of its three progressions. Then there are only finitely many primitive proper grids in that slice. In particular this applies to all eight seven-square layouts and all three eight-square layouts, with the input counts in the table below. One can take a count bound C^(1+r₁+r₂+r₃) for oriented grids in either spacing-sign convention, with C independent of all four input classes and r_j the rational rank of E_{[|d t_j|]}. A larger absolute C covers both signs together.
2. For eight squares with missing nonzero entry of class t, fix a Lucas direction with spacing class d. If E_{[|dt|]} has rational rank zero, that spacing/type pair is impossible at every height. The criterion applies to negative t for nonzero signed grids, and separately in either direction. On a positive grid t is positive.

These statements concern the specified slices. The number of slices and the heights in a slice are unbounded by the proof.

## Fixed products and the model

Number the cells row by row using the Lucas array

    e+u     e−u−v    e+v
    e−u+v   e         e+u−v
    e−v     e+u+v     e−u .

Fix a direction w=u or v. Reversing the sign of w is a square symmetry, so work with the chart w>0, or retain both choices and reverse each progression when w<0. Label the three progressions by the other Lucas coefficient −1,0,+1. Divide the entries by s², where |w|=d s², and keep the ordered normalized midpoints X₁,X₂,X₃. They satisfy X₁+X₃=2X₂ and the entries of progression j are X_j−d,X_j,X_j+d in increasing order. Since square scaling preserves squareclasses, fixing t_j is exactly the condition

    X_j(X_j−d)(X_j+d) = t_j Y_j²,     Y_j ∈ Q*,     j=1,2,3.

Let A_{d,t} be the product of the three elliptic curves B_j: y_j²=x_j³−(dt_j)²x_j, with their usual origins. Define the closed surface X_{d,t} as the closure in A_{d,t} of the finite-abscissa locus

    x₁/t₁ + x₃/t₃ = 2 x₂/t₂.

The rational encoder is x_j=t_j X_j, y_j=t_j² Y_j. Over Q(√t₁,√t₂,√t₃) the factor maps (x_j,y_j) ↦ (x_j/t_j,y_j/(t_j√t_j)) identify X_{d,t} with the undoubled midpoint surface M_d in E_d³. These are isomorphisms of elliptic curves preserving the origins and hence the degree-one line bundles. Negative t_j cause no change to the geometric argument. Over Q, B_j is isomorphic to E_{[|dt_j|]} by removing the square factor from |dt_j|.

Each proper nonzero grid in the slice gives eight rational triples of points, one for each sign choice on the three nonzero Y_j. Conversely a point with finite abscissas determines all nine normalized entries uniquely after choosing the sign of w. The middle entry and the half-difference of the outer midpoints give the two remaining Lucas parameters. Restrict to the open set where the nine entries are distinct and nonzero, then impose the required squares and, if desired, positivity on its rational points. A normalized rational grid has a unique square-primitive integral representative whenever its square-scaling class contains an integral grid. For a direct proof, if two such representatives differ by (a/b)² in lowest terms, b² must divide every entry of the first and a² every entry of the second, so a=b=1. Existence follows by multiplying by a common denominator squared and removing the largest common square. Thus no scale ambiguity can turn one point into infinitely many primitive grids. Points at infinity and zero-product triples are outside the encoding. Marked zero entries and unmarked zero entries are excluded by the nonzero hypothesis.

## Excluding abelian translates

Let [2]³ denote multiplication by two in each of the three elliptic factors. In the coordinate order (P,Q,R) of BC52 put the middle point last, or equivalently permute the factors so the defining relation on W_d is x(2P₁)+x(2P₃)=2x(2P₂). Then [2]³ maps W_d onto M_d and its inverse image of M_d is exactly W_d as a closed set. To see the equality also at the boundary, multiplication by two is finite étale and therefore open. It commutes with taking the inverse image of the closure of the finite-abscissa locus by this openness. Its inverse image of that locus is precisely the pole-free defining locus of W_d. Surjectivity on the midpoint surface follows already on the dense open and then by properness.

Suppose M_d contains B+c, a positive-dimensional abelian translate, through a point with three finite distinct midpoints and X₂≠0. Choose any preimage p of that point under [2]³. The identity component B' of the inverse image of B is abelian and maps isogenously onto B. Thus p+B' is a positive-dimensional translate in W_d. By BC52 it must be among the 144 elliptic translates or have dimension two, the latter being impossible. Each of the 48 boundary translates has two infinite midpoints, each of the 64 diagonal translates has X₁=X₂=X₃, and each of the 32 CM translates has X₂=0. This proves the exclusion on the geometric open we need. In fact the images of these listed translates exhaust the positive-dimensional translates of M_d by the same lift argument. This uses the abelian-translate classification in BC52, independent of the use of Y1 in its alternate finiteness proof. The finite étale pullback is the whole W_d, and no additional shifts of W_d are needed.

Apply Mordell–Lang in A_{d,t} to the rational Mordell–Weil group and X_{d,t}. Every positive-dimensional coset is geometrically disjoint from the open for proper nonzero grids. The finitely many singleton cosets therefore contain all the encoded points. This proves finiteness. [Faltings 1991](https://annals.math.princeton.edu/1991/133-3/p04) · [Rémond 2000, Theorem 1.1](https://pazuki.perso.math.cnrs.fr/index_fichiers/Remond00.pdf)

For the stated count bound, M_d is geometrically irreducible as the image of W_d. Use the ample product of the three O(O). Each undoubled abscissa has degree two, so the pullback of the trilinear midpoint equation has class 2L, hence degree 12 since L³=6. This divisor is generically reduced: over the finite plane the three cubic radicands have disjoint sets of three affine zero lines and are independent squareclasses. Alternatively the reduced image has degree 12 by the projection formula and the étale degree-64 restriction [2]³:W_d→M_d, since [2]³ pulls L back to 4L and deg_L W_d=48. The transported polarized degree of X_{d,t} is also 12. Its rational group has rank r₁+r₂+r₃. Gao–Ge–Kühne v4 Theorem 1.1′ applies over Q̄ to the closed geometrically irreducible surface, ample line bundle and finite-rank subgroup. It bounds the number off the positive-dimensional cosets by c(3,12)^(1+r₁+r₂+r₃). This supplies C and even permits dividing the one-sign count by eight. The same uniformity follows from transporting to the fixed (E₁³,L₁,M₁) and applying Rémond as in BC52. Neither argument gives a height bound. [Gao–Ge–Kühne v4, Theorem 1.1′](https://arxiv.org/pdf/2105.15085v4) · [Rémond 2000, Theorem 1.2](https://pazuki.perso.math.cnrs.fr/index_fichiers/Remond00.pdf)

## Layout table

The progressions in other-coefficient order are u: 156, 048, 237 and v: 138, 246, 057, with each label set written in increasing cell-number order for the table. In a full marked progression t_j=1. If a progression has one hole, its t_j is the class of that cell. If it has two holes, its t_j is the class of their product, since its third entry is a nonzero square. A pair of parentheses denotes a single product and a comma separates required inputs. All rows also require d in the specified direction.

| Seven-cell marking | Holes | Product inputs for u | Product inputs for v |
| --- | --- | --- | --- |
| 0123456 | 7,8 | [8], [7] | [8], [7] |
| 0123457 | 6,8 | [6], [8] | [8], [6] |
| 0123468 | 5,7 | [5], [7] | [(5·7)] |
| 0123478 | 5,6 | [(5·6)] | [6], [5] |
| 0123567 | 4,8 | [(4·8)] | [8], [4] |
| 0123568 | 4,7 | [4], [7] | [4], [7] |
| 0124678 | 3,5 | [5], [3] | [3], [5] |
| 0134578 | 2,6 | [6], [2] | [(2·6)] |

Here [i] denotes the class of the value in cell i, not the class of its label. The order within each column is the order of the broken progressions. The general theorem fixes three t_j slots. On these seven-square layouts at most two slots are free, since two holes cannot break three progressions. On 0134578 with the v-direction a single product of opposite flanks suffices even when their individual classes vary. The same single-input statement holds in the listed directions on three other representatives, with the placements shown in the table. Swapping or reversing the Lucas axes transports the conditions to the other representatives. For an eight-square with missing corner, edge or centre, exactly one progression is broken in each direction. The only free product input is the class of the missing cell in either direction. A fully square grid has all t_j=1 in both directions.

## Rank-zero exclusion and controls

In the broken progression of an eight-square the product class is t. The point (tX,t²Y) has nonzero ordinate, since the progression contains three nonzero entries. The rational torsion of the squarefree congruent-number model is exactly its two-torsion by BC48, and rational rescaling preserves both the ordinate being nonzero and the rank. This point therefore forces positive rank on E_{[|dt|]}. A proof using |X|>d would fail for a negative lower flank. For example, the local progression (−2,1,4) has d=3, t=−2 and maps to (−2,8) on E₆ with |x|<6. It passes the corrected nonzero-ordinate test. This is a single progression control and supplies no new grid.

The exact Python checker enumerates the eight distinct orbits covering all 36 missing pairs, with all three eight-square orbits. It reconstructs Bremner's known grid (e,u,v)=(180625,−41496,138600) in its displayed orientation with missing cells 3 and 8. Along v it recovers d=154 and the t tuple (80123709241,1,1). Along u it recovers d=10374 and the t tuple (1,222121,360721). All six rational points on the squarefree models are verified and the normalized data are unchanged under multiplying the grid by nine. The all-square improper diagonal e=625,u=0,v=600 yields d=6 and X₁=X₂=X₃=25/4, t_j=1. It is correctly in the diagonal coset locus. The proof covers the pole and CM boundary profiles without a search.

Run `python3 check.py` in sol/t5. The replay uses exact standard-library arithmetic and a fraction of a second on one core. No new square was found or sought. The theorem is submitted for clean-room review and has no ledger status before that review.
