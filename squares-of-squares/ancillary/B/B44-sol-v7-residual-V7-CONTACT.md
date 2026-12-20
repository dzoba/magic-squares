# V7 follow-up. Contact-weighted finiteness at (8,4)

Work over the complex numbers. For each fixed support of eight order-four sites and four (A_1) sites on (Y), let (B) be the normalization of a nonexceptional curve with nonconstant coarse projections. Put
[
d=deg_B L,qquad 
ho=deg_B E_4/d,qquad
sigma=deg_B E_2/d.
]
The (E_n) are sums of the respective exceptional divisors on the resolution of the visited sites; the intersections include all branch multiplicities.

There are only finitely many genus-at-most-one curves with these support counts and contact ratios outside the polygon below. This is a new finiteness statement for an actual subset of the ((8,4)) case. It applies also to the images of the corner (X_8) curves, and finiteness transfers upstairs. The proof gives no effective degree bound. On the remaining polygon a weight-240 family leaves at most **11 distinct second-jet values over the generic first-jet field**. The surviving polynomials and their roots were not identified.

## 1. Signed exceptional orders

Allow twist (L^b) and prescribe membership of a symmetric (m)-differential in the bundle further twisted by (-e_4 E_4-e_2 E_2). An order (e_n<0) permits poles. At one site in an invariant local (L^b) frame, the homogeneous block of scalar degree (nj) has coefficient degree (nj-m) and velocity degree (m). Membership is divisibility by the ((m+e_n-j))-th power of the angular determinant when (j<m+e_n). This is the BC75 chart calculation with the minimum allowed Laurent order changed from zero to (e_n). If (m+e_n-j>m), the entire block must vanish. Otherwise the divisible dimension is
[
  (nj-m-(m+e_n-j)+1)_+(j-e_n+1).
]
Subtract it from ((nj-m+1)(m+1)) and sum over (j=lceil m/n
ceil,ldots,m+e_n-1), taking the divisible dimension to be zero if (j<e_n). These are exact local conditions. The sum of the costs over the sites is an upper bound on the rank of all global conditions. This argument allows all branch locations and all multiplicities at the stated supports.

The exact global supply at weight (m) and twist (L^b) is the BC75 character sum with (k=-b). The numbers below are from the integer sums. A row with parameters ((m,e_4,e_2,b)) gives a nonzero form on every such partial resolution.

| (m) | (e_4) | (e_2) | (b) | Global supply | Order-four site cost | Order-two site cost | Lower bound |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 16000 | 320 | 11520 | 3208 | 26695314816904 | 1769405311520 | 3134361397914 | 2626733088 |
| 2400 | 1200 | 0 | 998 | 167056067304 | 20167919800 | 1409760400 | 73667304 |
| 2500 | 0 | 1875 | 506 | 102462188488 | 6331593625 | 12667174074 | 1140743192 |
| 40000 | 16000 | -20000 | 12798 | 603110121536104 | 75387918183600 | 0 | 6776067304 |

The asymptotic arithmetic is optional for these four certificates. With (e_n/m=alpha, b/m=gammage0), the global leading coefficient is (8/3+16gamma+16gamma^2). In the tested range (alphage 1/n-1) the local coefficient is
[
int_{1/n}^{1+alpha}(nj-1),dj
-int_{max(alpha,(2+alpha)/(n+1))}^{1+alpha}
          ((n+1)j-2-alpha)(j-alpha),dj .
]
They are the leading integrals of the displayed integer sums.

## 2. The finite contact regions

Pullback to the normalization gives a section of the line bundle of degree
[
m(2g(B)-2)+d(b-e_4
ho-e_2sigma).
]
This remains valid for signed exceptional orders, by pulling back in the twisted bundle rather than evaluating poles as regular differentials. Thus the jet equation vanishes identically for (g(B)le1) and (e_4
ho+e_2sigma>b). The equation is first order. Apply the BC75 web and Jouanolou argument to each of the four nonzero forms. Horizontal components give foliations on resolved surfaces generically finite over (Y), hence of general type. An infinite collection of genus-at-most-one leaves would give a rational first integral. Its generic fiber has genus at least two because the surface is of general type, and only finitely many fibers are exceptional. Vertical components and proper excluded loci contribute only finitely many curve images. For corner (X_8), BC41 gives a finite map to the signed (X_7), and Riemann–Hurwitz bounds the genus of the image. There are at most two irreducible inverse images over each given curve.

By BC37,
[
1le 	frac32
ho+sigma .
]
Indeed an inertia-four branch contributes at least one to (deg_B E_4), one of inertia two at an order-four site contributes at least two there, and one of inertia two at an (A_1) site contributes at least one to (deg_B E_2). The four strict half-planes from the table therefore give, among others, finiteness for (
hole49/100), (
hoge5/6), and (sigmage27/100). For the first inequality, the first row's left side per unit weight is at least ((1/50)
ho+(18/25)(1-3
ho/2)), whose minimum there is (1003/5000>401/2000). As a planted control the BC41 quartics have (d=8,deg_B E_4=8,deg_B E_2=4). They are in the finite region, as expected.

Intersect the complements of the four strict half-planes with BC37 and (
ho,sigmage0). The exact vertices of this closed residual polygon are
[
(1039/2120,1123/4240),quad (2/3,0),quad
(6399/8000,0),quad
(499/600,763/30000),quad
(499/600,1379/5400).
]
This polygon is an outer bound on possible contact ratios. Membership in it does not assert realization by a curve.

## 3. Eleven generic second-jet values

Use the BC78 section space of weight 240, twist (-4), and cap 69 on (W)-degree. Its exact characteristic-zero Euler sum is 1252985704 and the weighted local pole cost is 1251155656, giving a kernel lower bound of 1830048. The local calculation uses the same consecutive Taylor rank as BC78 after truncating the multiplicity index at 69. The (H^2) vanishing holds in every graded term.

For any nonzero (A) in this space, use the regular contraction from V7-RESULTANT to form (J^r(partial_W^r A)^2). By the exceptional vanishing in V7-EXCEPTIONAL, the pulled-back line degree is
[
2(240-3r)(2g(B)-2)+(2r-8)d-rdeg_B E_4 .
]
It is strictly negative for (r=0,ldots,5) throughout the polygon. At (r=5) the ratio bound is (
ho>2/5). All common geometric roots over the first-jet function field therefore have multiplicity at least six in (A), leaving at most (lfloor69/6
floor=11) distinct roots. This is a constraint on curves whose first-jet lift meets the open of the polynomial description. The count does not classify the vertical exceptional sets of the projection to the first tower.

## Replay

Run `python3 -B residual_bound.py` here. The frozen output includes the exact character and local counts, polygon vertices, and the capped witness. The auxiliary registers at weights 40, 80 and 120 use the BC78 signed exceptional and capped blocks. They scan a finite grid and do not prove optimality of either the polygon or the root bound.
