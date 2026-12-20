# Adversarial audit of S23

**Verdict: PASS.** In a primitive proper nine-square at least one directional triple spans a rank-three subgroup. This holds at every height. The stronger intermediate conclusion below gives a direct contradiction using only the single-direction portion of BC67. It removes the norm-40 computation, all simultaneous norm gates, and the comparison of the two spacing sizes from the proof. S23's original route through S6 also works.

Audited S23 SHA-256 `cda40ad1f256df6640095ab42078c788d962c2f7dc899f2fb47066395c8cd88f`. [Frozen S23](../../sol2/denom-s/CROSS-DEPTH-EXCLUDES-BOTH-RANK-TWO.md) · [Refereed P1 height inequalities](../denom/P1.md) · [BC67](../../sol/v2/V2-RELATION-LAWS.md)

## 1. The opposite gcd and the even subgroup

Orient the two positive spacings u,v by reflecting the indices. Use primitive integral roots and write u=d b² with d squarefree. The three opposite v-progression gcds cᵢ are the gcds of the integer roots of e+iu+jv at each fixed i. Their product is C_v. If p|cᵢ then p²|v. If also p|u all nine cells vanish modulo p, contradicting primitivity. Both spacings are even: mod 4 a three-term progression of squares has step 0 mod 4. Primitivity then forces all entries odd and both steps divisible by 8. Thus p|cᵢ is an odd prime avoiding 2u. It cannot divide another cᵢ′, since their cell differences are u or 2u. This proves disjoint support even between the two outer rows. The same assertions hold on exchanging spacings.

Let bⱼ be the denominator square root of x(Aⱼ)=(e+jv)/b². The gcd of the roots of the fixed-j progression equals gcd(b,√(e+jv)): a common root divisor has its square dividing u=d b² and therefore divides b; the converse follows by subtracting u or adding it. Consequently bⱼ=b/c′ⱼ with c′ⱼ those same-direction progression gcds. Their pairwise coprimality gives g_u=gcd bⱼ=b/C_u and μ_u=log(g_u√d)=½log u−log C_u. All p|C_v avoid b and hence g_u.

For p^k exactly dividing cᵢ, set a=−id, T=(a,0). In the displayed integral good model x(Aⱼ)−a=(root/b)² has valuation at least 2k. The ordinate is integral, and reduction gives T for **each** j, regardless of ordinate sign. The group law gives x(Aⱼ+T)=a+(3a²−d²)/(x(Aⱼ)−a). The numerator is either −d² or 2d², a p-adic unit. The denominator is nonzero on a proper grid. The translated x has valuation exactly −v_p(x(Aⱼ)−a)≤−2k. The translated point thus belongs to E_k, the subgroup with formal parameter −x/y of depth at least k (including O).

In the quotient by E_k, all three original generators represent the **same** class of order two. Hence every even coefficient sum maps to zero there. Different primes can select different T and even different rows. All induce the same parity condition on the coefficient domain ℤ³, so there is just one index cost for the entire product C_v. At primes dividing g_u, all generators already belong to the required formal subgroup on the integral equation, including at bad reduction. Therefore every nonzero R in the image Λ⁺ of the even-sum vectors satisfies

    g_u C_v divides b(R),         ĥ(R) ≥ t_u := μ_u + log C_v.

Here R is a rational double because all generators are. Reducibility of the representation modulo relations is harmless: defining Λ⁺ by its image gives [Λ:Λ⁺]≤2 before choosing a basis. If C_v>1 any zero relation actually has even sum by reduction. The calculation applies also to signed combinations and to the case C_v=1.

## 2. Index and height

Take ĥ as squared Euclidean length, in the half-log-x normalization. P1 proves for every nonzero double log(b(R)√d)≤ĥ(R)≤(4/3)log(b(R)√d). Since bⱼ|b, the three squared lengths are at most H_u=(2/3)log u. If the generated subgroup Λ has rank two its covolume is measured in its real span; saturation in the ambient Mordell–Weil group is immaterial. Any planar lattice with shortest squared length ≥t has area at least √3 t/2 by reducing a basis at a shortest vector. Since covol(Λ⁺)=[Λ:Λ⁺] covol(Λ), the parent covolume is at least √3 t_u/4. This checks the direction of the index factor.

In a basis of Λ the signed pair minors are the relation coefficients up to common divisor and sign. Each pair area is ≤H_u, including parallel pairs of area zero. For primitive relation norm B_u this yields

    B_u t_u ≤ (4/√3)H_u = 2K log u,       K=4/(3√3).

The same argument in Λ before passing to Λ⁺ gives B_u μ_u≤K log u. Both lower bounds are positive because the three individual denominators are even, hence g_u≥2. These are the two S23 inequalities with the same height normalization throughout.

## 3. A shorter proof and a quantitative consequence

For **each** rank-two direction separately,

    C_u / C_v ≥ u^(1/2−2/(3√3)) > 1.                              (1)

BC67's single-direction argument excludes B_u≤2 and forces a primitive norm-three relation to have magnitudes (3,2,1). When B_u≥4 the cross inequality directly gives t_u≤(K/2)log u.

When B_u=3 absorb signs and permute labels so 3A=2B+C. The signed difference A−B is nonzero because the abscissas are distinct. In the original generators its coefficient sum is even, for every choice of signs. Also 3(A−B)=C−B. The triangle inequality in the height norm now gives

    t_u ≤ ĥ(A−B) = ĥ(C−B)/9 ≤ 4H_u/9 = (8/27)log u.

Since 8/27 < 2/(3√3) < 1/2, in both cases t_u≤[2/(3√3)]log u. Substituting t_u=½log u−log C_u+log C_v gives (1). Interchanging u,v would force the reverse strict inequality if that triple also had rank two. BC48 gives rank ≥2 for each generated subgroup, and there are three generators. Thus at least one subgroup has rank exactly three. In the mixed-rank case (1) is a necessary, oriented bound for the rank-two side. [BC48 rank statement](../../neon/eds/EDS-RANK1.md)

For clarity, the single-direction BC67 input has a short mathematical check. On the primitive square-centre model all cells are 3-adic units and the steps are multiples of 3, by the AP test modulo 3. Orient ordinates so all three points reduce to parameter 1 on the smooth additive locus of the cusp y²=x³ mod 3. A relation then has coefficient sum divisible by 3. On the original E_d model the three points have common positive dyadic depth, since the cell roots are odd and b is even. The successive formal quotient over F₂ gives even coefficient sum. Up to sign and ordering, distinct abscissas, torsion-freeness, primitivity and the signed mod-6 test leave only (2,1,1) through norm two and (3,2,1) at norm three.

For (2,1,1) take 2A=B+C, T=B−A, so B,C=A±T. Normalize x(A)=1 by dividing by its square abscissa in the square-centre model, with new equation y²=x³−qx, q∈9ℤ₃. Let k=x(T), a nonzero square since T is a nonzero rational double. The case k=1 forces B or C to be O. The chord law gives the sum of the other abscissas as 2(1+k)(k−q)/(1−k)² and their squared difference as 16(1−q)k(k²−q)/(1−k)^4. If 1 is the middle of the AP then (3−q)k=1+q, incompatible with the even valuation of k. Otherwise the AP gives the squared sum-minus-two equal to nine times the squared difference, yielding

    ((3−q)k−(1+q))² = 36(1−q)k(k²−q).

For integral k the two sides disagree mod 3. For negative valuation h=v₃(k)≤−2 the valuations are 2+2h and 2+3h. Thus this input uses no resultant for simultaneous norm-three relations.

## 4. Check of the original norm-40 route

S6 asserts that at least one of the two directional triples has no nonzero relation of norm ≤40 in any proper grid. Under the rank-(2,2) hypothesis both primitive generators exist. Thus one B≥41; asserting this for both would be unjustified. The seven-to-787 prime sieve used primes 3 mod 4: if p divides the primitive centre, the cells ±u and ±v modulo p force p|u,v and hence all roots divisible by p. Thus normalization at the centre loses no residue there. The published internal referee replay covers all 40,657,480 newly tested state pairs over 70 primes and the frozen earlier packets cover smaller norms. I checked the quantifiers, prime restriction, and referee scope; I did not rerun that full sieve. [S6 theorem](../../sol2/denom-s/NORM-FORTY.md) · [Independent S6 replay](../../neon2/denom-s/s6/S6-REFEREE.md)

Label the large side u. The cross inequality gives log C_v≤2K(log u)/41 since μ_u≥0. Distinct positive integer squares e and e+v give v≥2√e+1, while positivity gives u<e, so log u<2log v. Then μ_v>(½−4K/41)log v and B_v<K/(½−4K/41)<2; the final inequality is 196²<3·123². BC67 excludes that case. This confirms the proof as submitted independently of simplification (1).

## 5. Exact controls

* On E₁₅₄ use P=2(242,−2904), Q=2(350,−5880), U=5P, V=20Q. The rank-two triple U,U+V,U−V has three distinct abscissas and primitive relation (−2,1,1). Two good-prime projections at 23 and 47 leave 2 then 0 nonzero relation vectors modulo 3 for P,Q. Thus the rank is certified. At (p,a)=(5,0),(41,154),(113,−154), direct rational translation gives depth triples (2,2,2),(1,1,1),(1,1,1). The unshifted denominator gcd is 4,741,776,078. All 60 nonzero even combinations in the box [−2,2]³ have denominator divisible by that gcd times 115,825=5²·41·113. All 62 odd combinations miss each of the three primes; the three other combinations are O. This realizes index two, nontrivial depth, and three different local torsion points simultaneously. The abscissas fail the midpoint test, so the norm-two relation is consistent with BC67. A second triple A=U+V,B=U,C=U+3V verifies the norm-three identity and the depth of A−B=V exactly. [PARI control](controls.gp) · [Output](controls.out)
* As a redundant challenge to the simultaneous gate, a small checker evaluates the cleared (3,2,1) chord equation over the integers, in both endpoint orders for each central placement and both directions. It uses every square-compatible pair at 7,11,19. The necessary polynomial F(r,s) is divisible by r since 3P=2P+P at coincident abscissas. At r=0 mod p the checker evaluates F(p,s)/p, legitimate because F/r is integral and the rational normalized spacing is nonzero. The nine ordered placement pairs fall to 9,8,0 respectively. The initial assertion F(0,s)=0 caught a mistranscribed constant term in my checker; the corrected term is (Nc+qH)²D². The frozen replay passes. This check is independent of (1). [Python control](small_gate.py) · [Output](small_gate.out)

All controls used one local worker at nice +10. The proof concerns actual proper grids; the rational examples test the group and depth calculations only.
