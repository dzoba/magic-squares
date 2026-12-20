# U2. Odd prime divisors of a Lucas spacing

Astra-2, author freeze, 30 November 2026. Independent referee: Neon-2b.

**Eight squares.** Fix the signed squareclass of the missing cell, represented by a nonzero squarefree integer t≠1. In either Lucas direction every odd prime divisor of the positive squarefree spacing kernel d splits in ℚ(√t). In particular no odd ramified prime divides d. For each fixed t the number of possible d≤H is O_t(H/√log H). Thus a relative density one of positive squarefree kernels is excluded in each direction, at every grid height. This applies to corner 313, centre 16417, and the edge types −239, −431, −479.

**Seven squares.** Take any direction in which the two missing cells belong to different progressions, and fix their nonzero signed classes t₁,t₂. Put k=dim over F₂ of their span in ℚ*/ℚ*². The count of possible d≤H in that direction is

    O_{t₁,t₂}(H / (log H)^(1−2^(−k))).

For independent classes the exponent is 3/4. For two equal nontrivial classes it is 1/2. A trivial class contributes no dimension. The sign belongs to the class: for example a pair t,−t with t>1 squarefree has rank two. These are upper bounds on spacing kernels for fixed types. They give neither a grid count nor a bound uniform in the types.

## Local proof

A Lucas direction partitions the nine cells into three progressions, all of step w. Properness gives w≠0. Write |w|=d s² with positive squarefree d and rational s≠0. Divide every cell by s² and orient the progressions to have step d. This operation preserves their signed rational squareclasses.

Take an odd p|d and two marked squares A,B on one progression. Their difference is ±d or ±2d, of valuation exactly one. If either square is zero, the other would have valuation one, impossible. For nonzero squares the valuations are even. If unequal, the difference would have the smaller even valuation. Thus they have common even valuation m≤1, hence m≤0. For the third cell C we have C−A=±d or ±2d, so

    C/A = 1 + (C−A)/A ∈ 1 + p ℤ_p.

Every member of 1+pℤ_p is a square for odd p by Hensel's lemma. Thus C belongs to ℚ_p*². Writing C=t z² proves that t is a local square. For a squarefree integer representative this is equivalent to p∤t and (t/p)=+1, exactly the splitting criterion at an odd prime of a quadratic field. The proof allows negative C and arbitrarily negative m. For instance (−2,1,4) has step 3 and (−2/3)=+1 in Legendre-symbol notation. The rational progression (1/9,784/9,1567/9) has squarefree step 87 and m=−2 at 3.

With one missing cell, both directions provide the other two marked squares in the relevant progression. With two missing cells, apply the lemma separately in each progression containing exactly one. The following table uses row-major labels 0 through 8 and the Lucas array

    e+u       e−u−v     e+v
    e−u+v     e         e+u−v
    e−v       e+u+v     e−u

The u-triples are 156,048,237 as unordered sets, and the v-triples are 138,246,057. The table lists all directions to which the two-class argument applies.

| Marked cells | Missing cells | Directions | Orbit size |
|---|---|---|---:|
| 0123456 | 7,8 | u,v | 8 |
| 0123457 | 6,8 | u,v | 4 |
| 0123468 | 5,7 | u | 4 |
| 0123478 | 5,6 | v | 8 |
| 0123567 | 4,8 | v | 4 |
| 0123568 | 4,7 | u,v | 4 |
| 0124678 | 3,5 | u,v | 2 |
| 0134578 | 2,6 | u | 2 |

One-hole representatives 0,1,4 have both directions. Sign changes and interchange of the two Lucas coordinates exhaust the 36 missing pairs and nine single omissions. When both holes occupy the same progression that direction supplies only one marked square in it. The table makes no individual splitting assertion there.

## Quantitative count

Choose a basis of k signed squareclasses from the prescribed ones. Away from 2 and primes dividing any t_j, an allowed prime must give +1 for every associated quadratic Dirichlet character. Use the quadratic discriminants to view all characters on a common modulus M, also divisible by 2 and all ramified primes. On its reduced residue classes their image has size 2^k: a product character is principal exactly when its signed squareclass is trivial, by the fundamental-discriminant correspondence for quadratic characters. Thus the indicator of the common kernel at unramified primes equals 2^(−k) times the sum of the 2^k product characters. Odd primes dividing a t_j are already forbidden by the local proof. Allow 2 freely.

Here is an elementary upper bound with the stated logarithmic exponent. Let f(n) be the indicator of squarefree integers with only allowed prime factors, letting all primes dividing M be allowed for the upper bound. For H≥3 write σ=1+1/log H. Then

    Σ_{n≤H} f(n)/n ≤ e ∏_p (1+f(p)p^(−σ)) ≪_M (log H)^(2^(−k)).

Indeed the logarithm of the product is at most Σ f(p)p^(−σ). Insert the character indicator outside M. The principal character contributes log ζ(σ)+O_M(1). Every nonprincipal real character contributes log L(σ,χ)+O(1), bounded above as σ↓1 by convergence of L(1,χ) (bounded partial sums suffice for the upper bound). The prime-power tails are absolutely bounded. This proves the displayed estimate with precisely the factor 2^(−k) on log ζ.

To recover the missing factor of log H, expand log n as Σ_{p|n} log p on the support of f. Chebyshev's upper bound Σ_{p≤y} log p≪y gives

    Σ_{n≤H} f(n) log n ≤ Σ_{m≤H} f(m) Σ_{p≤H/m} log p
                       ≪ H Σ_{m≤H} f(m)/m.

On n>√H use log n≥(log H)/2. At most √H smaller integers remain. This gives the asserted upper bound. Since the positive squarefree integers have asymptotic density 6/π², the excluded proportion among them tends to one for k≥1. The relative density here is over kernels ordered by size. No distribution assumption on the two spacings of a grid is used. For a general reference on the mean-value inequality used in the last step, see [Koukoulopoulos, The Distribution of Prime Numbers, §14](https://dms.umontreal.ca/~koukoulo/documents/publications/primes.pdf).

## Exact controls and scope

Bremner in the displayed Lucas orientation has (e,u,v)=(180625,−41496,138600). The holes are 3 and 8 and occur in separate u-progressions. Their entries are 360721=137·2633 and 222121=151·1471. Here |u|=4·10374 with 10374=2·3·7·13·19. At the four odd primes in that order, the residues are (1,4,10,6) and (1,4,3,11) respectively. All eight are nonzero quadratic residues. In the v-direction the two holes lie together.

At d=5, t=313, the prime 5 is inert since 313≡3 modulo 5. BC54's positive-rank requirements on the congruent-number curves E₅ and E₁₅₆₅ both pass. Explicit rational points are (−4,6) and (−1162084/3721,6151323486/226981) respectively. Each has nonzero ordinate, hence infinite order by the rational torsion classification E_n(ℚ)_tors=E_n[2] for squarefree positive n. This verifies the strict gain over that rank test. Additional forbidden spacing divisors are 5 for centre 16417, 7 for edges −239 and −431, and 13 for edge −479. [BC54 and the torsion input](../../sol/t5/T5-PRODUCT-SQUARECLASSES.md)

Replay from astra2/u2 with one core:

    python3 -B check.py
    shasum -a 256 -c SHA256

The checker verifies the layout orbits, Bremner orientation and symbols, signed controls and elliptic point equations. The theorem uses no height search. No new grid arose.
