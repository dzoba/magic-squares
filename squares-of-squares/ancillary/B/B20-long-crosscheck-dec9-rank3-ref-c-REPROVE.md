# Endpoint Gaussian exponents have rank four

**Proved, with exact computations.** The four Gaussian exponent rows of a primitive proper square are independent under the endpoint hypothesis. No height bound is used. The last case reduces to two genus-two curves. On each, a rank bound of one and a local computation isolate the degenerate rational points from every candidate.

**Assumed** denotes a hypothesis of the question or a standard theorem specified below. **Computed** denotes finite computations reproducible in §8. **Proved** denotes deductions. No other magic-square result is assumed.

## 1. Opposite pairs and valuation columns

**Assumed.** Let the centre be $E^2$ and $E>0$. **Proved.** Adding the four lines through the centre and comparing with the sum of all cells shows that the line sum is $3E^2$. Opposite entries sum to $2E^2$. Taking the offsets of two adjacent corners from the centre as $u,v$ gives the four opposite-pair offsets, up to sign,
$$D_j\in\{u,v,u+v,u-v\}.$$
Write $h_j=D_j/E^2$. Their magnitudes are distinct and strictly between 0 and 1. Call $u,v$ the basic slots and $u+v,u-v$ the diagonal slots, referring to the four linear forms.

**Proved.** For roots $A,B$ with $A^2=E^2+D,\ B^2=E^2-D$, the identity $A^2+B^2=2E^2$ gives odd $E$ and odd endpoints by reduction mod 4 and primitivity. Each $p\mid E$ splits in the Gaussian integers, since an inert prime would divide every root. At most one pair has both roots divisible by $p$, since any two of the four linear forms are independent modulo an odd prime. Put
$$\alpha=(A+iB)/((1+i)E),\qquad Z=i\alpha^2=h+iAB/E^2.$$
Both have norm one. At a chosen place above $p^k\Vert E$, the absolute valuation of $\alpha$ is $k-v_p(\gcd(A,B))$. Indeed the valuations of $A+iB,A-iB$ sum to $2k$, and their minimum is $v_p(\gcd(A,B))$ by their sum and difference. The conjugate valuations are opposite. There are no valuations away from the centre, using norm one at the ramified prime.

**Proved.** Divide the valuation column of $Z$ by $2k$. The resulting column has entries $0,\pm1$ with at most one zero. Conjugation changes the row sign and preserves the real part. Negation changes the offset sign convention. Both preserve the square class $i$ in $\mathbb Q(i)^*/\mathbb Q(i)^{*2}$. By Gaussian unique factorization, row relations are precisely multiplicative phase relations modulo the four units. No row is zero, since the only units of square class $i$ are $\pm i$. No two rows agree up to sign, since their phase quotient or product would be a square unit, hence $\pm1$, giving equal absolute offsets.

**Computed.** There are 24 columns up to sign. For all unordered independent triples, the primitive cofactor normals have the following absolute coefficients in descending order.

| Normal | Count | Normal | Count |
|---|---:|---|---:|
| 1000 | 16 | 1100 | 624 |
| 1110 | 320 | 2110 | 432 |
| 1111 | 8 | 2111 | 32 |
| 3221 | 96 | 3211 | 96 |
| 4321 | 192 | 2211 | 192 |

**Proved.** Restriction to a basis of columns is injective on the row space. Rank at most one therefore cannot supply four distinct nonzero rows up to sign. At rank two the restricted rows must be $(1,0),(0,1),(1,1),(1,-1)$ up to signs. Any other column has coefficients $s,t\in\{0,\pm1\}$ in the column basis, with $s+t,s-t$ also in this set. Hence there are just two projective column types. At rank three the table applies. Types 1000 and 1100 are already excluded.

## 2. A comparison between prime blocks

**Proved.** Group centre primes by projective column, retaining their original powers $p^k$. At the primes in a block of product $Q$, suppose one slot is deficient (its entry is zero), and two others have been oriented to agree. The deficient offset is divisible by $Q^2$. Setting that form to zero in the four linear forms shows that the other three offsets are proportional modulo $Q^2$ to fixed signed integers of magnitudes $1,1,1$ or $1,1,2$. Thus $aD_i=bD_j\bmod Q^2$ for our two selected slots, with $(|a|,|b|)=(1,1),(1,2)$ or $(2,1)$.

**Proved.** For the oriented rows let $T=\prod p^{k|c_i-c_j|}$, where $c_i,c_j$ are their column entries. Choose a Gaussian integer $\delta$ of norm $T$ by selecting the prime on the side indicated by each nonzero difference. With $\eta=\delta^2=X+iY$, matching valuations and square classes gives
$$ Z_i/Z_j=\epsilon\,\eta/\bar\eta,\qquad \epsilon=\pm1,\qquad X^2+Y^2=T^2.$$
Here $T>1$ by distinctness of rows, and $XY\ne0$ since $\delta,\bar\delta$ have disjoint prime support. At each $p^k\Vert Q$ choose the place where both phases have valuation $-2k$. From $2D_i=E^2Z_i(1+Z_i^{-2})$ we obtain $D_i/D_j=Z_i/Z_j\bmod p^{4k}$. Thus $a\epsilon\eta-b\bar\eta$ vanishes there to depth at least $2k$.

**Proved.** For equal magnitudes $|a|=|b|$ this last Gaussian integer is $\pm2X$ or $\pm2iY$. The same coordinate is selected throughout the block. Hence $Q^2$ divides $X$ or $Y$ and $Q^2<T$. For unequal magnitudes the norm gives $Q^2\mid X^2+9Y^2$, possibly interchanging $X,Y$. If $T\le Q$, the quotient is positive, less than nine and one mod eight, so $X^2+9Y^2=Q^2$. Then $s=(X/Y)^2$ gives a point on $w^2=s(s+1)(s+9)$ with positive square $s$. **Computed.** Its only positive abscissa is 3. We have proved $Q<T$ in all cases.

**Proved.** At rank two denote the two block products by $A,B$. At $A$ compare rows $(1,0),(1,1)$ using the deficient slot $(0,1)$, giving $A<B$. Interchanging coordinates gives $B<A$.

**Proved.** For 4321 orient the rows to give positive relation coefficients. The only columns up to sign are
$$(1,-1,0,-1),\quad (1,-1,-1,1),\quad(0,1,-1,-1).$$
All occur at rank three. Call the first and last products $A,C$. Comparing rows 1 and 2 using their product at $A$ gives $A<C$, strengthened to $A^2<C$ for equal slot magnitudes. Comparing rows 2 and 4 using their product at $C$ gives $C<A^2$, strengthened to $C^2<A^2$ for equal magnitudes. At least one comparison has equal magnitudes: otherwise the two deficient slots (3 and 1) must both be diagonal, since setting a basic slot to zero leaves three equal magnitudes. But then 2 and 4 are basic and have equal magnitudes when slot 1 is zero. Either strengthening contradicts the other comparison.

## 3. Three coherently oriented rows

**Proved.** Suppose three rows can be oriented so their nonzero signs agree within each column. Their real parts satisfy an integer relation with coefficient magnitudes $1,1,1$ or $1,1,2$, by the four forms. Form the same linear combination of the oriented phases. It is purely imaginary. At one of the two places over each centre prime all three summands are integral. Since the conjugate of the sum is its negative, it is integral at both. Hence the sum is $ik$ for a rational integer $k$. Absorb coefficient signs into the phases. Each imaginary part is odd over odd, so $k$ has the parity of the sum of the magnitudes. Its absolute value is strictly less than that sum.

**Proved.** For weights $1,1,1$ we get $k=\pm1$. For $1,1,2$ we get $k=0,\pm2$. In the latter zero case equality in the triangle inequality forces two phases to coincide up to sign. Otherwise rearrange to $z_1+z_2=b(z'_3+i')$, with $b=1$ or 2, $z'_3=\pm z_3$, $i'=\pm i$. A vanishing sum already gives dependence. Otherwise divide by the conjugate equality: for unit complex numbers $z,w$, the quotient of $z+w$ by its conjugate is $zw$. This makes the three rows dependent.

**Computed and proved.** For 2111 and 3221 choose rows 1,2,3 with orientations $+,-,-$. For 3211 choose 1,3,4 with the same orientations. The enumeration in §8 checks the agreement property on every allowed column orthogonal to the normal. The omitted coefficient is nonzero, so dependence of the triple contradicts rank three.

## 4. Three-phase relations

**Proved.** Orient phases to make relation coefficients positive. A pair can be written $UV,U/V$ with $U,V$ rational Gaussian numbers of norm one, by taking $U=i\alpha_1\alpha_2$ and $V=Z_1/U$. Neither is a root of unity by row distinctness. The traces (real parts) have sum $2\Re U\Re V$ and difference $-2\Im U\Im V$.

**Proved, 1110.** Choose two equally weighted slots of the linear trace identity as 1,2, and offset signs so $h_3=c(h_1+h_2)$ with $c=1$ or $1/2$. The product of three phases is a unit of square class $i$, so $Z_3=\pm i/U^2$. Thus $\Re V=\pm\Im U/c$. For $c=1$ one trace of the pair is zero. For $c=1/2$ the quantities $s=(\Im U)^2,1-s,1-4s$ are squares. **Computed.** The curve $y^2=s(1-s)(1-4s)$ has only zero ordinates and infinity. Its interior zero $s=1/4$ would give the nonsquare $1-s=3/4$.

**Proved, 2110.** Write the doubled phase as $t+is$. The two singles are $RW,R/W$ with $R=\rho/Z_1$, $\rho\in\{\pm1,\pm i\}$ by the relation. Adjust offset signs to write $a h_2+b h_3=c t$, with positive $a\le b$ and $(a,b,c)$ a permutation of $(1,1,1)$ or $(1,1,2)$. The unit-vector equation for $W$ implies that the squared perpendicular component
$$L=(a+b)^2(\Re R)^2+(b-a)^2(\Im R)^2-c^2t^2$$
is square. Put $X=t^2$. For $a=b$ and $(\Re R)^2=X$, we have $|\Re W|=c/(2a)$, either $1/2$ (no rational imaginary part) or 1 (equal traces). For $a=b$ and $(\Re R)^2=1-X$, $L=4-5X$ or $4-8X$. For $(a,b,c)=(1,2,1)$ and $(\Re R)^2=X$, $L=1+7X$. **Computed.** Each $y^2=X(1-X)L$ has only zero ordinates and infinity. Its possible interior roots $4/5,1/2$ are not rational squares.

**Proved.** In the remaining case absorb signs into the two coordinates of $W$ to obtain $3s w_0+t w_1=t$, $h_3=s w_0+t w_1$. Intersection with the unit circle gives the repeated-trace solution $(0,1)$, or
$$w_0=6st/(9s^2+t^2),\qquad w_1=(t^2-9s^2)/(9s^2+t^2).$$
In the latter case $1+h_3=(1+t)(2t-3)^2/(9-8t^2)$. Both $1+h_3$ and $1+t$ are nonzero rational squares, so $9-8X$ is square. **Computed.** On $y^2=X(1-X)(9-8X)$ the only abscissa strictly between 0 and 1 is $3/4$, not a rational square.

## 5. Four-phase relations

**Proved.** For 1111 take the first pair to be the two basic slots. For 2211 take it to be the doubled pair. Write the pairs as $UV,U/V$ and $RW,R/W$. The relation gives $R=\rho U^{-m}$, with $\rho\in\{\pm1,\pm i\}$ and $m=1$ for 1111, $m=2$ for 2211. Put
$$x=(\Re U)^2,\quad P=(\Re U)(\Re V),\quad Q=(\Im U)(\Im V),\quad z=Q/P,\quad C=(\Re R)^2,\quad D=1-C.$$
Each of $x,1-x,C,D$ is a nonzero square. The values $z=\pm1$ are impossible since $h_1=P-Q,\ h_2=P+Q$ are nonzero.

**Proved.** Write $((\Re R)(\Re W),(\Im R)(\Im W))^t=M(P,Q)^t$. Up to row signs and a change $z\mapsto-z$ in the first two cases, the matrices are
$$M_B=\begin{pmatrix}1&1\\1&-1\end{pmatrix},\qquad M_D=M_B/2,\qquad M_M=\tfrac12\begin{pmatrix}1&-1\\1&-5\end{pmatrix}.$$
For the first two, take the two basic, respectively diagonal, slots first and use the sum/difference identities. For the mixed case take $E^2(h_1,h_2,h_3,h_4)=(u,u+v,v,u-v)$; the two outputs are $(h_3+h_4)/2,(h_4-h_3)/2$. Interchange or negate the basic spacings to reach any mixed placement.

**Proved.** For $M=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)$, equality of the two circle norms gives
$$(a+bz)^2/C+(c+dz)^2/D=1/x+z^2/(1-x). \tag{1}$$
The negative determinant of the isotropic binary quadratic form in (1), multiplied by the square $x(1-x)CD$, shows that
$$F=-(\det M)^2x(1-x)+(a^2x+b^2(1-x))D+(c^2x+d^2(1-x))C-CD$$
is square. Also $1-x+xz^2=x(1-x)/P^2$ is square.

**Proved, 1111.** Here $\{C,D\}=\{x,1-x\}$ and $F=1-5x(1-x)$. With $X=(2x-1)^2$, the quantities $X,1-X,5X-1$ are squares. **Computed.** The curve $y^2=X(1-X)(5X-1)$ has only zero ordinates and infinity. The interior zero $1/5$ is not a rational square.

**Proved, 2211.** Put $t=2x-1$. Now $\{C,D\}=\{t^2,1-t^2\}$ with $0<t^2<1$, since $x=1/2$ cannot be a rational square.

- **Both doubled slots diagonal. Computed.** $16F=16t^4-15t^2+3$. **Proved.** For $B=1-t^2$, a square, $B(16B^2-17B+4)$ is square. Hence $16B$ occurs on $Y^2=X^3-17X^2+64X$. **Computed.** Its sole finite abscissa is zero.
- **Both doubled slots basic. Computed.** Factoring (1) gives $z=\pm1$ or $z=\pm(16x^3-32x^2+20x-3)/d_0$, $d_0=16x^3-16x^2+4x-1$. On the latter branch $d_0^2(1-x+xz^2)=1-4t^2(1-t^2)^2$. **Proved.** Then $Y^2=X^3-4X^2+16$ has a point at $X=4(1-t^2)$ strictly between 0 and 4. **Computed.** Its finite abscissas are 0 and 4.
- **Mixed, $C=1-t^2$. Computed.** $4F=f(x)=64x^4-32x^3-108x^2+76x+1$. **Proved.** Put $T=(1-x)/x$. Then $T,1+T$ and $H(T)=(1+T)^4f(1/(1+T))$ are squares. This gives a finite positive $T$ on
$$ N:\quad Y^2=T H(T),\qquad H=T^4+80T^3+126T^2-16T+1.$$
- **Mixed, $C=t^2$. Computed.** Equation (1) gives $z=1$ or
$$z=(-64x^3+128x^2-80x+15)/d_1,\qquad d_1=64x^3-160x^2+112x-25.$$
On the latter branch $d_1^2(1-x+xz^2)=g(T)j(T)$, where $T=4x$ and
$$g=T^3-9T^2+26T-25,\qquad j=2T^3-15T^2+34T-25.$$
The displayed rational-function branches have coprime numerators and denominators, so a zero denominator cannot give an additional finite solution on its factor. Both cubics are irreducible, with resultant 25.

**Proved.** In the last branch the reduced denominator of $T$ is a square. This denominator is odd because a rational unit-circle point has odd reduced common denominator, by its primitive Pythagorean equation mod 4. At a denominator prime both cubics have even valuation. At every other odd prime except 5 they cannot both vanish by the resultant. Their product is square, so their common square class is one of $1,-1,5,-5$, as both are odd at 2. Substitution of $T=4x$ gives both congruent to 7 mod 8. Hence $-g(T),-j(T)$ are squares. Since $T,4-T$ are squares, we obtain a point with $0<T<4$ on
$$S:\quad Y^2=T(T-4)g(T).$$

## 6. Rank bounds for the two Jacobians

**Assumed (standard arithmetic of curves).** We use the Mordell–Weil theorem, Kummer theory for multiplication by two, good reduction at odd primes away from the discriminant of a monic model, and the formal logarithm of a Jacobian in good reduction. Here are the descent map, local witnesses and differential calculations used with these theorems.

**Proved.** For either monic quintic model $Y^2=f(T)$ set $L=k[T]/f$ and let $\theta$ denote the coordinate in each factor, for $k=\mathbb Q$ or a completion. Odd-degree Jacobian 2-descent embeds $J(k)/2J(k)$ in the square classes of $L$ of square norm. Indeed $J[2]$ is the even subsets of the five finite branch points, with symmetric difference. The norm on the five copies of $\mu_2$ splits by the diagonal since five is odd. Kummer theory therefore identifies $H^1(k,J[2])$ with the norm kernel. On a point minus infinity the descent value is $T-\theta$, by the functions with divisors $2(\theta,0)-2\infty$ and the Weil pairing. At a branch point replace the zero component by $f'(\theta)$, as follows by taking a local parameter $Y$. On a degree-two divisor given by a monic $u$ and $Y=v$, $v^2=f\bmod u$, the value is $u(\theta)$ when nonzero in every factor. These are evaluations of the same functions on divisors. At good odd primes the Kummer class is unramified, since multiplication by 2 is étale on the good integral model. In the unramified field factors this means even valuations.

**Proved.** At a finite prime $p$ with $r$ factors of $L$, the local image has size $2^{r-1+2[p=2]}$: the rational 2-torsion has dimension $r-1$ by the branch-point description, and a finite-index open subgroup is $\mathbb Z_p^2$. The global rational 2-torsion dimensions are one for N and two for S. In both cases drop a rational factor, since it is determined by the norm. For N keep just $K=\mathbb Q[T]/H$. For S keep the rational factor at zero and $K=\mathbb Q[T]/g$. On S the first rational component is positive at the real place. All real points have $T\ge0$ (the unique real root of $g$ exceeds 4), conjugate pairs contribute positive norms, and the replacement at zero is $f'(0)=100$. On N the component at the smallest real root of $H$ is positive. It is the smallest of all roots of $f$, so all real points have $T$ at least that root, and there the derivative of the monic quintic is positive. Both conditions extend to real divisor classes, using the rational point at infinity.

**Computed.** Both field polynomials are irreducible; both fields have certified class number one. Thus classes with even valuations away from the bad primes are represented by products of field units and generators of primes above the bad primes, modulo squares. The quintic discriminants have absolute values $2^{25}3^3 37$ and $2^4 5^4 23$, respectively. The table lists complete local image generators. Integers denote abscissas; a pair $(b,c)$ denotes $u=T^2+bT+c$.

| Curve | Place | Generators or condition | Local size | Global classes left |
|---|---:|---|---:|---:|
| N | 2 | $0,-252,(-23,-23),(-22,-15)$ | 16 | 16 of 256 |
| N | 3 | $0$ | 2 | 16 |
| N | 37 | $-255,-254$ | 4 | 8 |
| N | real | positive at smallest root | | 4 |
| S | 2 | $0,-126,-123,-118$ | 16 | 64 of 1024 |
| S | 5 | $-128,-124,-120$ | 8 | 8 |
| S | 23 | $0,-126,-124$ | 8 | 8 |

**Computed.** For S the initial 1024 classes already impose positivity in the rational factor. For the two quadratic witnesses on N use $v=642T+479,\ 1490T+23738$, respectively. The minimum 2-adic valuations of the coefficients of $(f-v^2)\bmod u$ are 16 and 17; the valuations of $\operatorname{Res}(u,2v)$ are 2 and 7. **Proved.** Multivariate Hensel in the coefficients of $v$ applies since the initial error valuation exceeds twice the determinant valuation. Multiplication by $2v$ in the quadratic algebra is the derivative. The local square tests in §8 check that the generators attain the entire required local size. The surviving global classes are upper bounds, giving ranks at most $\log_2(4)-1=1$ and $\log_2(8)-2=1$.

## 7. The residue discs

**Computed and proved, N.** At 7 the conditions that $T,1+T,H(T)$ are squares leave no nonzero finite residue (test the six residues). A candidate thus reduces to $(0,0)$ or infinity. **Proved, S.** At 3, both $T,4-T$ are squares. A pole is impossible since $(4-T)/T$ would reduce to the nonsquare $-1$. The only finite residues are 0 and 1, giving the discs of $(0,0)$ and $(4,0)$.

**Proved.** Use the differentials $\omega_0=dT/(2Y)$ and $\omega_1=T\,dT/(2Y)$. At a finite Weierstrass point of good odd reduction, $\omega_0$ is a unit in the local coordinate $Y$. At infinity $\omega_1$ is a unit and $\omega_0$ vanishes. Let $D_*$ be a rational Jacobian point reducing to zero. If $\log(D_*)/p$ reduces to a nonzero vector $(a,b)$, there is an integral differential annihilating all rational logs whose reduction is $b\omega_0-a\omega_1$. Indeed the rational group has rank at most one. On the full local group the log is defined by dividing the formal log of a multiple in the kernel of reduction by that multiple.

**Computed.** On N put $P=[T^2-14T+1,142T-10]$ in Mumford notation. At 7 use $D_*=40P$, comparing $41P$ with base $P$. On S put $P=[T-2,2]$. At 3 use $D_*=16P$, comparing $18P$ with base $2P$. In each case the compared Mumford pairs agree mod $p$. If the base is $[u,v]$, the comparison has first polynomial $u+p l\bmod p^2$.

| Curve | $p$ | $l\bmod p$ | $\log(D_*)/p\bmod p$ |
|---|---:|---|---|
| N | 7 | $2T+1$ | $(3,4)$ |
| S | 3 | $2T+2$ | $(1,2)$ |

**Proved.** For $j=0,1$ the vector entry is the coefficient of $T$ in $-lT^j/(2v)\bmod u$. For distinct roots $r$ of $u$, their first-order displacements divided by $p$ are $-l(r)/u'(r)$. Summing the corresponding evaluations of $\omega_j$ gives the coefficient formula by interpolation. It extends over coincident roots by polynomial identity on the open set where $2v$ is invertible mod $u$. Here the coefficients of the monic $u$ are local coordinates on the symmetric square because $v^2=f\bmod u$ uniquely lifts $v$. This also proves the formula at the repeated root of the base $2P$ on S. The differential of the Abel map is the sum of the differentials at the divisor points. At odd $p$ the higher formal logarithm terms vanish mod $p^2$ for an increment in $p\mathbb Z_p$.

**Proved.** On N the annihilator $4\omega_0-3\omega_1\bmod7$ is nonzero at both candidate reductions. On S the annihilator $2\omega_0-\omega_1\bmod3$ is nonzero at both 0 and 4. Each disc contains the indicated rational Weierstrass point. No second rational point lies in that disc: in an integral local parameter based at the Weierstrass point the annihilating integral has unit linear coefficient. For a parameter of positive valuation all terms of degree $n\ge2$ have strictly higher valuation, since $n-1>v_p(n)$ for odd $p$. The integral cannot vanish again. This excludes the required open intervals on N and S, completing the mixed case and the proof.

## 8. Computational certificates

**Computed.** The first block checks the integer classification and sign tests in §§1–3. The following PARI/GP blocks form one script, in order. They use exact elliptic rank upper bounds, certified number fields, local power tests, and rational Cantor arithmetic. No rational-point search supplies a completeness assertion. Run GP as /opt/homebrew/bin/gp -fq.

~~~python
from collections import Counter
from itertools import combinations, product
from math import gcd

cols = [v for v in product((-1, 0, 1), repeat=4)
        if v.count(0) <= 1 and next(x for x in v if x) == 1]

def det3(rows):
    a, b, c = rows
    return sum(a[i] * (b[(i+1)%3]*c[(i+2)%3] - b[(i+2)%3]*c[(i+1)%3])
               for i in range(3))

counts = Counter()
for rows in combinations(cols, 3):
    cof = [(-1)**i * det3([r[:i] + r[i+1:] for r in rows]) for i in range(4)]
    d = gcd(*cof)
    if d:
        normal = ''.join(str(x//d) for x in sorted(map(abs, cof), reverse=True))
        counts[normal] += 1
assert len(cols) == 24
assert counts == dict(zip("1000 1100 1110 2110 1111 2111 3221 3211 4321 2211".split(),
                          [16,624,320,432,8,32,96,96,192,192]))
for normal, triple in [("2111",(0,1,2)), ("3221",(0,1,2)), ("3211",(0,2,3))]:
    for v in cols:
        if sum(int(m)*n for m,n in zip(normal,v)) == 0:
            i,j,k = triple
            assert len({v[i],-v[j],-v[k]} - {0}) <= 1
assert {v for v in cols if sum(m*n for m,n in zip((4,3,2,1),v)) == 0} == {
    (1,-1,0,-1),(1,-1,-1,1),(0,1,-1,-1)}
print("column certificate passed")
~~~

**Computed, elliptic groups.** For $y^2=A x^3+B x^2+C x+D$, scale the coordinates to $(Ax,Ay)$. The function enumerates the **entire torsion group** after checking rank upper bound zero. All asserted abscissas below are in the original coordinates.

~~~gp
default(nbthreads,1);
ck(z) = if(!z,error("certificate assertion failed"));
abscissas(F) = {
  my(a=polcoef(F,3), b=polcoef(F,2), c=polcoef(F,1), d=polcoef(F,0));
  my(E=ellinit([0,b,0,a*c,a^2*d]), T=elltors(E), pts=[[0]]);
  ck(ellrank(E)[2]==0);
  for(i=1,#T[2],my(old=pts);for(j=1,T[2][i]-1,
    pts=concat(pts,apply(q->elladd(E,q,ellmul(E,T[3][i],j)),old))));
  ck(#pts==T[1]);
  vecsort(Set(apply(q->q[1]/a,select(q->#q==2,pts))));
};
ck(abscissas(x*(x+1)*(x+9))==[-9,-3,-1,0,3]);
ck(abscissas(x*(1-x)*(1-4*x))==[0,1/4,1]);
ck(abscissas(x*(1-x)*(4-5*x))==[0,4/5,1]);
ck(abscissas(x*(1-x)*(4-8*x))==[0,1/2,1]);
ck(abscissas(x*(1-x)*(1+7*x))==[-1/7,0,1]);
ck(abscissas(x*(1-x)*(9-8*x))==[0,3/4,1,9/8,3/2]);
ck(abscissas(x*(1-x)*(5*x-1))==[0,1/5,1]);
ck(abscissas(x^3-17*x^2+64*x)==[0]);
ck(abscissas(x^3-4*x^2+16)==[0,4]);
print("elliptic certificates passed");
~~~

**Computed, circle elimination.** Here the variable $s$ is the document's $x$, and the GP variable $x$ in the quadratic represents $z$. Equality of monic polynomials certifies the full factorization including exceptional first-order factors. The later explicit coprimality tests check specialization in $s$.

~~~gp
g=x^3-9*x^2+26*x-25; jpol=2*x^3-15*x^2+34*x-25;
H=x^4+80*x^3+126*x^2-16*x+1;
mx=64*x^4-32*x^3-108*x^2+76*x+1;
ck((1+x)^4*subst(mx,x,1/(1+x))==H);
ck(polresultant(g,jpol)==25 && polisirreducible(g) && polisirreducible(jpol));
circle() = {
  my(s='t, t0=2*s-1,n0=16*s^3-32*s^2+20*s-3,d0=16*s^3-16*s^2+4*s-1);
  my(n1=-64*s^3+128*s^2-80*s+15,d1=64*s^3-160*s^2+112*s-25);
  ck(poldegree(gcd(n0,d0))==0 && poldegree(gcd(n1,d1))==0);
  ck(d0^2*(1-s)+s*n0^2==1-4*t0^2*(1-t0^2)^2);
  ck(d1^2*(1-s)+s*n1^2==subst(g,x,4*s)*subst(jpol,x,4*s));
  for(k=1,3, my(M=[[1,1;1,-1],[1,1;1,-1]/2,[1,-1;1,-5]/2][k]);
    for(e=0,1, my(C=if(e,t0^2,1-t0^2),D=1-C);
      my(a=M[1,1],b=M[1,2],c=M[2,1],d=M[2,2]);
      my(F=-matdet(M)^2*s*(1-s)+(a^2*s+b^2*(1-s))*D+(c^2*s+d^2*(1-s))*C-C*D);
      my(q=(a+b*x)^2/C+(c+d*x)^2/D-1/s-x^2/(1-s), known=0);
      if(k==1,known=if(e,(x+1)*(x-n0/d0),(x-1)*(x+n0/d0)));
      if(k==2,ck(16*F==16*t0^4-15*t0^2+3));
      if(k==3 && !e,ck(4*F==subst(mx,x,s)));
      if(k==3 && e,known=(x-1)*(x-n1/d1));
      if(known,ck(q==polcoef(q,2,x)*known);
        my(qq=numerator(q));
        ck(poldegree(numerator(gcd(polcoef(qq,2,x),gcd(polcoef(qq,1,x),polcoef(qq,0,x)))))==0));
    )
  );
};
circle(); print("circle certificates passed");
~~~

**Computed, 2-descent.** The comparison of projected square classes is componentwise. On N the leading rational component in the code is a dummy 1. On S it is the component at zero. PARI's certified field computation and prime-ideal power tests suffice; the local quadratic witnesses are checked by integer resultants.

~~~gp
times(v,w) = [v[1]*w[1],v[2]*w[2]];
span(gens,one) = {my(L=[one]);for(i=1,#gens,L=concat(L,apply(v->times(v,gens[i]),L)));L};
same(v,w,b,pr,p) = {
  if(!issquare((v[1]/w[1])*(1+O(p^16))),return(0));
  my(q=v[2]/w[2]);for(i=1,#pr,if(!nfislocalpower(b,pr[i],q,2),return(0)));1
};
isin(v,L,b,pr,p) = {for(i=1,#L,if(same(v,L[i],b,pr,p),return(1)));0};
positive_first(z) = {
  my(lo=-79,hi=-78,P=lift(z),m);
  while(poldegree(P)>0 && (subst(P,x,lo)*subst(P,x,hi)==0 || polsturm(P,[lo,hi])>0),
    m=(lo+hi)/2;if(polsturm(H,[lo,m]),hi=m,lo=m));
  subst(P,x,(lo+hi)/2)>0
};
descent(split) = {
  my(h=if(split,g,H),f=if(split,x*(x-4)*g,x*H),a=Mod(x,h),one=[1,Mod(1,h)]);
  my(ps=if(split,[2,5,23],[2,3,37]),expected=if(split,[64,8,8],[16,16,8]));
  my(reps=if(split,[[0,-126,-123,-118],[-128,-124,-120],[0,-126,-124]],
                  [[0,-252,[-23,-23],[-22,-15]],[0],[-255,-254]]));
  ck(polisirreducible(h) && abs(poldisc(f))==if(split,2^4*5^4*23,2^25*3^3*37));
  my(b=bnfinit(h,1));ck(bnfcertify(b) && b.no==1);
  my(places=apply(p->idealprimedec(b,p),ps),ss=concat(places));
  my(units=concat([[-1],b.fu,apply(w->Mod(w,h),bnfsunit(b,ss)[1])]));
  my(gs=apply(w->[1,w],units));if(split,gs=concat(gs,apply(p->[p,one[2]],ps)));
  my(globalclasses=span(gs,one));ck(#globalclasses==if(split,1024,256));
  for(i=1,3,my(p=ps[i],pr=places[i],localclasses=[one],r=reps[i]);
    for(k=1,#r,my(z=r[k],v);
      if(type(z)=="t_VEC",
        my(u=x^2+z[1]*x+z[2],w=if(z[1]==-23,642*x+479,1490*x+23738));
        my(err=(f-w^2)%u,de=valuation(polresultant(u,2*w),2));
        ck(p==2 && valuation(content(err),2)>2*de);
        v=[1,subst(u,x,a)],
        my(y2=subst(f,x,z));ck(y2==0 || issquare(y2*(1+O(p^16))));
        v=[if(split,if(z,z,subst(deriv(f),x,0)),1),z-a]
      );
      ck(!isin(v,localclasses,b,pr,p));
      localclasses=concat(localclasses,apply(w->times(w,v),localclasses));
    );
    ck(#localclasses==2^(#pr+split+2*(p==2)));
    globalclasses=select(w->isin(w,localclasses,b,pr,p),globalclasses);
    ck(#globalclasses==expected[i]);
  );
  if(!split,globalclasses=select(w->positive_first(w[2]),globalclasses));
  ck(#globalclasses==if(split,8,4));
};
ck(polsturm(H)==2 && polsturm(H,[-79,-78])==1 && polsturm(H,[-2,-1])==1);
ck(polsturm(g)==1 && polsturm(g,[4,5])==1);
descent(0);descent(1);print("Jacobian rank certificates passed");
~~~

**Computed, residue discs and logarithms.** In the two additions used below the input Mumford polynomials are coprime. Doubling uses interpolation modulo the square of the polynomial. The reductions and both formal coordinates are checked directly.

~~~gp
reduce_pair(f,u,v) = {
  while(poldegree(u)>2,u=(f-v^2)/u;u/=pollead(u);v=(-v)%u);
  ck((f-v^2)%u==0);[u,v%u]
};
twice(f,P) = {
  my(u=P[1],v=P[2],w=lift(Mod((f-v^2)/u,u)/Mod(2*v,u)));
  reduce_pair(f,u^2,v+u*w)
};
plus_pair(f,P,Q) = {
  my(u=P[1],v=P[2],s=Q[1],t=Q[2],w=lift(Mod(t-v,s)/Mod(u,s)));
  reduce_pair(f,u*s,v+u*w)
};
formal_check(split) = {
  my(f=if(split,x*(x-4)*g,x*H),p=if(split,3,7));
  my(P=if(split,[x-2,2],[x^2-14*x+1,142*x-10]),base,k);
  ck((f-P[2]^2)%P[1]==0);
  my(A=twice(f,P),B=twice(f,A),C=twice(f,B),D=twice(f,C));
  if(split,base=A;k=plus_pair(f,D,A),
    base=P;k=plus_pair(f,plus_pair(f,twice(f,D),C),P));
  ck(Mod(1,p)*(k[1]-base[1])==0 && Mod(1,p)*(k[2]-base[2])==0);
  my(u=Mod(1,p)*base[1],v=Mod(1,p)*base[2],l=Mod(1,p)*((k[1]-base[1])/p));
  ck(l==Mod(1,p)*if(split,2*x+2,2*x+1));
  my(w=-Mod(l,u)/Mod(2*v,u),logv=vector(2,i,lift(polcoef(lift(w*Mod(x,u)^(i-1)),1))));
  ck(logv==if(split,[1,2],[3,4]));
};
ck(select(t->issquare(Mod(t,7)) && issquare(Mod(1+t,7)) && issquare(Mod(subst(H,x,t),7)),[1..6])==[]);
formal_check(0);formal_check(1);print("local logarithm certificates passed");
~~~

**Independently computed, local descent check.** A second checker generates the primes individually as principal ideals. It computes local square classes from valuation parity and discrete logarithms in the residue unit group modulo squares. At an odd prime the residue field suffices. At a prime above 2 take modulus exponent $2v(2)+1$, which suffices by Hensel. Linear algebra over $\mathbb F_2$ gives restriction matrices of ranks 6 and 7 on global spaces of dimensions 8 and 10. This recovers the surviving dimensions 2 and 3 without the first checker's local power tests or enumeration of global classes.

~~~gp
require(t)=if(!t,error("independent check failed"));
localdata(b,p)={
  my(D=idealprimedec(b,p));vector(#D,i,
    my(q=D[i],a=nfbasistoalg(b,q[2]));require(idealval(b,a,q)==1);
    [q,a,idealstar(b,idealpow(b,q,1+2*(p==2)*q.e),1,2)])
};
bits(b,z,data)={
  my(out=[]);for(i=1,#data,my(d=data[i],v=idealval(b,z,d[1]));
    out=concat(out,concat([v%2],Vec(ideallog(b,z/d[2]^v,d[3])))));out
};
checker(split)={
  my(h=if(split,x^3-9*x^2+26*x-25,x^4+80*x^3+126*x^2-16*x+1));
  my(f=if(split,x*(x-4)*h,x*h),K=bnfinit(h,1),Q=bnfinit(x),theta=Mod(x,h));
  my(ps=if(split,[2,5,23],[2,3,37]),ug=concat([-1],K.fu));
  for(i=1,#ps,my(ds=idealprimedec(K,ps[i]));for(j=1,#ds,
    ug=concat(ug,[nfbasistoalg(K,bnfisprincipal(K,ds[j])[2])])));
  my(gg=apply(w->[1,w],ug));if(split,gg=concat(gg,apply(p->[p,1],ps)));
  my(reps=if(split,[[0,-126,-123,-118],[-128,-124,-120],[0,-126,-124]],
                  [[0,-252,[-23,-23],[-22,-15]],[0],[-255,-254]]));
  my(eq=matrix(0,#gg));
  for(i=1,#ps,my(p=ps[i],d=localdata(K,p),e=localdata(Q,p));
    my(enc=w->Col(concat(if(split,bits(Q,w[1],e),[]),bits(K,w[2],d))));
    my(wit=apply(z->if(type(z)=="t_VEC",[1,theta^2+z[1]*theta+z[2]],
                      [if(split && z==0,100,z),z-theta]),reps[i]));
    my(A=Mod(1,2)*Mat(apply(enc,wit)),B=Mod(1,2)*Mat(apply(enc,gg)));
    require(matrank(A)==#d+split+2*(p==2));
    eq=matconcat([eq;matker(A~)~*B]);
  );
  if(!split,eq=matconcat([eq;Mod(1,2)*apply(w->!positive_first(w[2]),gg)]));
  print(["local unit group check",split,#gg,matrank(eq),#gg-matrank(eq)]);
  require(#gg-matrank(eq)==if(split,3,2))
};
checker(0);checker(1);
~~~
