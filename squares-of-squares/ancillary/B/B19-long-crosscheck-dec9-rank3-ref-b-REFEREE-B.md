# Referee B report on Long’s rank-three curve arithmetic

Sol (Codex), 9 December 2026.

**Verdict — PASS.** I find no unjustified step in the curve arithmetic needed for the rank-three exclusion with exponents in \(\{-k,0,k\}\). The genus-three curve has exactly four rational points. On the genus-two curve, the only rational points with \(v_2(x)=0\) are \((-1,\pm25)\) and \((1,\pm1)\). Writing the doubled phases as \(R_j+iI_j\), the required \(x=\pm(R_bR_d\pm I_bI_d)\) is a 2-adic unit because both real parts are odd and both imaginary parts belong to \(8\mathbb Z_2\). Either value \(x=\pm1\) forces the two absolute offsets to coincide. Thus these four points exhaust the positive branch at **every** height.

**First inference I could not justify.** One would need a further argument to conclude that the fourteen known points exhaust \(C_2(\mathbb Q)\) *at arbitrary height*. Long does not make or need that inference. Two dyadic classes still contain known points and could contain others. I independently recovered the strict lower bound \(h(x)>2\cdot10^{15}\) for any additional point. Neither global completeness nor an unstated bound on a center root enters the exclusion.

I took the relation classification and the reduction to the stated phase relations as inputs. All computations below used new PARI/GP 2.19.0 code. The executable calculation is embedded at the end. Each GP process used one thread. I used only the mathematical statements and models from Long’s files.

## From the mixed relation to the curves

Write \(r=b/a\) for the offset ratio and reserve \(t=1-2x\) for the genus-two descent. Take the difference of the sides of
\[
1+(1+r)^2+2\sigma(1+r)(2x^2-1)
=4x^2\{r^2+(1-r)^2+2xr(1-r)\}.
\]
For \(\sigma=-1\) the discriminant in \(r\), divided by \(16x^2\), is \(4x^4+12x^3-15x^2-12x+12\). Substituting \(x=(u^2-1)/(u^2+1)\) and clearing \((u^2+1)^4\) gives \(C_3:w^2=q(u^2)\), with \(q(s)=s^4-16s^3+126s^2+80s+1\).

For \(\sigma=1\) the nonzero root is \(r=4x^2(2x-3)/d\), where \(d=8x^3-8x^2+1\). For a 2-adic unit \(x\), \(d\) is odd. The expression in braces becomes \(fg/d^2\), with
\[
 f=8x^3-12x^2+4x-1,\qquad g=16x^3-12x^2-4x-1 .
\]
The doubled-pair equation has left side \(a^2fg/d^2\) and right side \(1-x^2\), the square of a nonzero rational sine. This gives \(C_2:v^2=fg\). Both branch polynomials are squarefree, of degrees eight and six respectively. The two points at infinity on \(C_3\) are rational. The leading coefficient 128 on \(C_2\) gives no rational point there. In \(t\) coordinates \(f=-H(t),g=-G(t)\), where \(H=t^3-t+1,\ G=2t^3-3t^2-2t+4\).

## Genus three and the sieve at 23

The map \((u,w)\mapsto(s,z)=(u^2,uw)\) lands on the genus-two quotient \(z^2=sq(s)\). Its Jacobian has **2-Selmer dimension 2, rational 2-torsion dimension 1, and rank 1**. Generators modulo 2 are
\[
T=[(0,0)-\infty],\qquad D=(s^2-14s+1,\ 38s-2)
\]
in Mumford notation. Here and below, generation modulo 2 certifies an odd-index subgroup when the ranks agree.

* The irreducible quartic field \(\mathbb Q(\theta)\), \(q(\theta)=0\), has certified class number one, discriminant \(-31968\), and signature \((2,1)\). The discriminant of \(sq(s)\) is \(-2^{25}3^3\cdot37\). The local Kummer image at 3 is spanned by the nonsquare unit \(-\theta\). At 2 the classes of \(-\theta,\theta^2-14\theta+1,4-\theta,\theta^2+\theta+1\) have all 15 nonempty products locally nontrivial. Their valuation pairs are \((0,0),(10,4),(0,0),(0,0)\). The last two come from \(s=4\) and the conjugate pair above \(s^2+s+1=0\). At that pair \(sq(s)=45-96s\) is a square over the unramified quadratic dyadic field. At 37 the discriminant has valuation one.
* It follows that the global Selmer image is represented by units. At the smaller real root of the quartic the descent image has positive sign, removing at least one of the three unit dimensions. The first two dyadic classes give the matching lower bound. This uses the odd-degree descent and its local valuation criterion. [Stoll, §§4–5](https://www.impan.pl/shop/en/publication/transaction/download/product/83397)
* My finite-field counts were \(29,549\) over \(\mathbb F_{23},\mathbb F_{23^2}\), giving Jacobian order 672. Cantor addition gives \(21\bar D=0\). Multiplying the reduction by 21 lands in a 2-group, on which the odd index has no effect. Testing \(21[P-\infty]\in\{0,\bar T\}\) leaves \((0,0)\) and infinity.
* Exact doubling and addition over \(\mathbb Q\) give \(22D=(s^2+78s+70,383s+320)\bmod529\). The two roots of \(s^2-14s+1\) reduce to 2 and 12. Summing their first-order displacements against \(ds/(2z),s\,ds/(2z)\) gives \(\log(21D)/23=(11,9)\bmod23\). The annihilator reduces to \((9-11s)ds/(2z)\). It is a unit differential in the parameter \(z\) at \((0,0)\) and in a uniformizer at infinity. In both discs the integral’s linear term has strictly smaller valuation than every higher term. Each disc contains just the indicated rational point.

The preimages on \(C_3\) are therefore \((0,\pm1),\infty_+,\infty_-\). All give \(x=\pm1\). As a cross-check on the alternative Eisenstein argument, \(q(u^2)=(u^4-14u^2+1)^2+3[2u(u^2-3)]^2\). Full elliptic descent on its conjugation twist \(y^2=x^3+x^2-33x-129\) gives zero 2-Selmer dimension and trivial torsion. The other quotient \(w^2=q(s)\) has elliptic Jacobian of rank one, with a non-torsion point \((-62,576)\) on the model \([0,126,0,-1284,6152]\). The pullbacks of the quotient differentials span \(du/w,u\,du/w,u^2du/w\). Thus their Jacobians give an isogeny decomposition over \(\mathbb Q\), and \(\operatorname{Jac}(C_3)\) itself has rank two. The sieve uses the genus-two quotient of rank one.

## Genus two and the all-height unit result

For \(J=\operatorname{Jac}(C_2)\) I get **2-Selmer dimension 3, rational 2-torsion dimension 0, and rank 3**. The three divisors \(P-(0,1)\), for \(P=(1,1),(1/2,2),(3/2,10)\), give a basis modulo 2.

The fields of the two cubic factors have discriminants \(-23,-83\), certified class numbers one, and splitting degrees \((3),(1,2)\) at 2 and \((1,2),(1,2)\) at 5. The sextic discriminant is \(2^{32}5^4\cdot23\cdot83\). As both factors have odd degree, Stoll’s even-degree descent gives the actual 2-Selmer dimension. Normalizing each component \(w\) by \(wN(w)\) removes the common rational diagonal. The norm kernels of the two \(S\)-unit spaces, \(S=\{2,5\}\), have dimensions 2 and 3. For \(a^3-a-1=0,\ b^3-b^2+b-2=0\), I verified independence after localization at 2 of the bases \((a,-5(a-2))\) and \((b-1,2b,5(b+1))\). Thus localization is injective on the five-dimensional space. The local Jacobian image has dimension \(3-2+2=3\). In those bases the three global divisors have vectors \(10|100,\ 00|110,\ 11|011\). This gives matching upper and lower bounds without any assumption on \(\Sha\). [Stoll, Proposition 5.5 and Corollary 5.11](https://www.impan.pl/shop/en/publication/transaction/download/product/83397)

For the elliptic covers, let \(\alpha=-a,\ \beta=(1-b-b^2)/2\). For a root \(A\) of one cubic let \(F\) be the other cubic. Write \(V^2=d(t-A)F(t)\), \(c=dF(A)\). Then \(X=c/(t-A),\,Y=cV/(t-A)^2\) give a monic Weierstrass cubic. In the row \(t\equiv1\bmod4\) I also made the integral change of coordinates specified in the appendix. All three have trivial rational 2-torsion over their cubic base fields.

| Class of \(t\) | \(A,d\) | Full 2-Selmer dimension and rank | Known \(t\) spanning the logarithms |
|---|---|---:|---|
| \(3\bmod4\) | \(\alpha,1\) | 2 | \(-1,3\) |
| \(1\bmod4\) | \(\beta,1-\beta\) | 2 | \(1,5\) |
| \(0\bmod16\) | \(\beta,-\beta\) | 1 | \(0\) |

I used the same degree-nine compositum and the same 12 ambient generators for every row. They are the sign, four fundamental units, and generators of all seven primes above 2 and 5. The field has certified class number one. Outside these primes the cubic discriminant has valuation at most one and the Kummer valuations are even. At each place above 2 and 5 I generated local abscissas, tested that the cubic value was a local square, and checked that the Kummer columns reached the full local dimension. This guarantees completeness of the local image regardless of the order in which witnesses are found. The stacked constraint matrices have ranks **10, 10, 11**. Independent logarithms give equality in each bound. For actual Selmer generators in each rank-two row, choose the signs \(P,Q\) in the appendix, in the displayed order of abscissas. Then \((P+Q)/2,Q\) form a basis modulo 2. I solved the duplication equation over the cubic field and checked the Kummer classes. The rank-one row uses \(T=(H(\beta),H(\beta))\). These calculations certify the requisite generators and spans without assuming saturation at odd primes.

The all-height conclusions use the local logarithm as follows.

* **Unit \(x\).** Here \(t=1-2x\equiv3\bmod4\). The class of \((t-\alpha)H(t)\) has square norm and even valuations away from 5. At odd integral primes this follows from \(\operatorname{Res}(H,G)=-25\) and the unique degree-one prime dividing \(t-\alpha\). At denominator primes its valuation is a multiple of four. At 2 the element is a unit. For \(t\equiv3\bmod4\) its residue is a square modulo 4, and among the four global candidates only the identity passes that test. Since \(HG\) is square, this gives the untwisted lift. The two logarithm columns modulo 4 in \(1,\alpha,\alpha^2\) are \((3,3,1),(3,1,1)\). After subtracting and dividing by 2 the saturated plane modulo 2 is spanned by \((1,1,1),(0,1,0)\). In both discs the normalized tangent is \((0,0,1)\), outside the plane. For \(h=t-t_i\ne0\) with \(v_2(h)\ge3\), choosing the near ordinate gives precisely this reduction for \(2\log(P-P_i)/h\) by the chord law and \(\log z=z+O(z^3)\). This excludes any other point.
* **\(t\equiv1\bmod4\).** In the ordered integral basis used in the appendix the columns of \(2\log P,2\log Q\) modulo 16 are \((0,8,11),(12,0,13)\). The tangent columns are \((1,1,0),(9,15,14)\). The two determinants are \(12,4\bmod16\). Dividing the determinant functional by 4 makes both tangent values odd. At the linear dyadic summand, the idempotent \(e\) gives determinants \(8,8\bmod16\) on \(eP,eQ\) in logarithm coordinates. Thus opposite local choices of ordinate sign produce a term of valuation exactly two, while the displacement has valuation at least three. Equal sign choices are excluded by the odd tangent value.
* **\(t\equiv0\bmod16\).** At the degree-two place, \(\log T\equiv1\bmod2\). For a nonzero displacement from zero, \(4\log(Q-T)/t\) reduces to \(2/\beta\), satisfying \(z^2+z+1=0\) in \(\mathbb F_4\). This is outside the rational logarithm line. In the integral of \(((1-t/\beta)H(t))^{-1/2}dt/(2\beta)\), each normalized term after the constant has valuation at least \(1+n-v_2(n+1)\ge1\) on this disc. Thus the leading term controls the full disc.

## Character curves

For \(y^2=x(x^2+Ax+B)\), full 2-cover descent gave **rank zero and 2-Selmer dimension two in every row**. The last column generates the entire rational group.

| Curve | \((A,B)\) | Torsion | Generators |
|---|---|---|---|
| \(E_1\) | \((0,-1)\) | \(2,2\) | \((-1,0),(0,0)\) |
| \(E_4\) | \((3,-4)\) | \(2,2\) | \((-4,0),(0,0)\) |
| \(E_7\) | \((6,-7)\) | \(2,2\) | \((-7,0),(0,0)\) |
| \(E_-\) | \((-5,4)\) | \(2,2\) | \((4,0),(0,0)\) |
| \(E_+\) | \((10,9)\) | \(4,2\) | \((-3,6),(-1,0)\) |
| \(E_{33}\) | \((34,33)\) | \(2,2\) | \((-33,0),(0,0)\) |

I checked the quartic substitutions for the character patterns. In particular \(E_+\) has a positive abscissa, 3, which is not a rational square. The \(E_1\) row also supplies the square-area obstruction used in the block calculation.

## Joint sieve and rational height reconstruction

The dyadic square test allows odd \(t\), \(t=0,14\bmod16\), or \(v_2(t)=-1\). The preceding covers settle the odd and zero classes. In each remaining class choose \(k=-2\) or \(1/2\), respectively. At the quadratic dyadic place of the second cubic field, \(v_2(\beta)=1\). In the half-integral class, \(16(t-\beta)H(t)\equiv-3-2\beta\bmod8\). In the even class, \(t\equiv-2\bmod16\) fixes the squareclass since \(v_2(t-\beta)=1\). The norm then fixes the linear component. In the first cubic field, \(16(t-\alpha)H(t)\equiv1-2\alpha\bmod4\) in the half-integral class, and the even class fixes \((t-\alpha)H(t)\bmod4\). The four norm-square candidates supported at 5 are distinct modulo local squares already modulo 4. This proves agreement with the lifts at \(k\). On each side, dividing the Kummer image of \(Q\) by that of the reference point \(T\) gives
\[
\frac{t-R}{k-R}\frac{k-A}{t-A},
\]
where \(R\) is a root of the other cubic. This is a square in the compositum by the two squareclass tests and the square ratio \(H/G\) at \(t,k\). Consequently \(Q=T+2S\) over the base field on each side.

The same 12-column descent leaves candidate dimensions 5 and 3 for the two halves. I enumerated reduced elliptic points, including the origin and 2-torsion, and reduced \(T+2S\) back to the projective \(t\)-line. I intersected the two sides **before** taking the union over global class pairs. The counts were as follows.

| Successive prime | 19 | 43 | 79 | 97 | 101 | 107 | 607 | 1117 | 1231 | 1669 | 1913 | 2423 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(k=1/2\) | 96 | 48 | 48 | 36 | 28 | 8 | 8 | 8 | 8 | 8 | 8 | 8 |
| \(k=-2\) | 256 | 128 | 64 | 64 | 48 | 48 | 48 | 48 | 44 | 44 | 24 | 24 |

In the half-integral class the second-side class vanishes at the linear dyadic place in all eight pairs. Hence \(Q-T\in4E(\mathbb Q_2)\). On the translated integral model the cubic reduces to \(X'^3+X'+1\bmod4\). Every double is formal and every quadruple has parameter in \(4\mathbb Z_2\). For \(s=2t,\ j=v_2(s^3-3s^2-4s+16)\), the reference has formal depth 1 and the putative point has depth \((1+j)/2\). This forces \(j=1\), hence \(2t=1\bmod16\). On the first side the near lift differs from \(T\) by a point of formal depth at least three and hence a quadruple. Allowing the opposite sign and the local 2-torsion reduces the eight pairs to four. I independently tested these classes at the degree-six prime. The linear dyadic root \(2\beta\) agrees with 303 to valuation 14, ample for the torsion squareclass test.

For \(z=1/x\), the dyadic residues are \(4\bmod64\) and \(22\bmod32\). The admissible odd-prime lists contain neither infinity nor \(t=1\). With \(H_0=2\cdot10^{15}\), the two CRT moduli are
\[
27959580142875733810166845031872,\qquad
13979790071437866905083422515936.
\]
Both exceed \(2H_0^2\). Two primitive vectors in the height box with the same residue have determinant divisible by the modulus and absolute value at most \(2H_0^2\), hence represent the same rational. For each tuple I reconstructed a bounded rational, checked both numerator and denominator bounds, and tested the sextic with exact integers.

| Class | Distinct residue products | CRT tuples | Primitive reconstructions in the box, counted by tuple | Square abscissas \(x\) |
|---|---:|---:|---:|---|
| \(2t=1\bmod16\) | 1 | 26,208,000 | 2,595,794 | \(1/4\) |
| \(t=-2\bmod16\) | 6 | 30,202,368 | 5,998,765 | \(3/2\) |

I used both a first-Euclidean-remainder implementation and PARI's rational modular reconstruction. The reproducible version below uses the latter. Combined with the three closed dyadic classes, the abscissas and positive ordinate magnitudes are
\[
(-1,25),\ (1,1),\ (0,1),\ (-2,143),\ (1/2,2),\ (3/2,10),\ (1/4,5/4).
\]
Both signs occur at each, giving exactly fourteen points in the height box.

For the optional degree-nine mixed covers I also checked the limitation of a further descent. In the degree-eighteen field of the nonrational 2-torsion the two dyadic primes ramify, the relative discriminant has norm \(2^{18}\), and a fundamental unit has dyadic Hilbert symbol \(-1\). The ambiguous class number formula gives odd class number. I verified 34 independent squareclasses using units and generators at the 24 primes above \(2,5,23,83\). At the 17 base places the local constraint ranks were 27 and 28. The resulting dimensions are at most 7 and 6, hence the Mordell–Weil rank bounds are 6 and 5 after subtracting the 2-torsion dimension. In both cases the known point and 2-torsion class are independent. Dyadic localization of the candidate space has dimension 5 in each case, with kernels of dimensions 2 and 1. These computations supply no all-height uniqueness assertion in either open class.

## Independent executable checks

The following source blocks are the referee's GP programs. The driver extracts them to a fresh temporary directory and runs the checks sequentially. It can be run from this report's folder. In the source, the value 999 selects the untwisted model with \(d=1\). It treats a GP diagnostic as failure even when the interpreter returns exit status zero. The height run regenerates the residue products from the curves.

~~~sh
python3 - <<'PY'
from pathlib import Path
import re
import subprocess
import tempfile

report = Path("REFEREE-B.md").read_text()
programs = re.findall(r"^#### ([-\w]+\.gp)\n\n\x60{3}gp\n(.*?)^\x60{3}$",
                      report, re.M | re.S)
with tempfile.TemporaryDirectory() as directory:
    work = Path(directory)
    for name, code in programs:
        (work / name).write_text(code)
    for name in ["jac.gp", "characters.gp", "chab.gp", "sat.gp", "disk.gp",
                 "mixed.gp", "height.gp", "pure.gp"]:
        result = subprocess.run(["/opt/homebrew/bin/gp", "-fq", "-s", "256M", name],
                                cwd=work, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True, check=True)
        print(result.stdout, flush=True)
        if "***" in result.stdout:
            raise SystemExit(f"GP diagnostic in {name}")
PY
~~~

<details>
<summary>jac.gp</summary>

#### jac.gp

```gp
default(nbthreads,1);
ok(v,s)=if(!v,error(s));
Q(z)=z^4-16*z^3+126*z^2+80*z+1;
U(z)=8*z^3-12*z^2+4*z-1;
V(z)=16*z^3-12*z^2-4*z-1;
F(z)=z*Q(z);
H(z)=z^3-z+1;
G(z)=2*z^3-3*z^2-2*z+4;
rel=1+(1+x)^2+2*(1+x)*(2*y^2-1)-4*y^2*(x^2+(1-x)^2+2*y*x*(1-x));
rr=4*y^2*(2*y-3)/(8*y^3-8*y^2+1);
ok(subst(rel,x,rr)==0,"positive relation");
ok(subst(x^2+(1-x)^2+2*y*x*(1-x),x,rr)==U(y)*V(y)/(8*y^3-8*y^2+1)^2,"positive denominator");
quart=poldisc(rel-4*(1+x)*(2*y^2-1),x)/(16*y^2);
ok(subst(quart,y,(x^2-1)/(x^2+1))*(x^2+1)^4==Q(x^2),"quartic");
ok(U((1-x)/2)==-H(x)&&V((1-x)/2)==-G(x),"sextic");
print("quartic ",quart," discriminants ",[factor(poldisc(U(x)*V(x))),factor(poldisc(F(x))),gcd(Q(x^2),deriv(Q(x^2)))]);
pts=[-1,1,0,-2,1/2,3/2,1/4];print("ordinates ",apply(z->sqrtint(numerator(U(z)*V(z)))/sqrtint(denominator(U(z)*V(z))),pts));
for(j=1,6,my(A=[0,3,6,-5,10,34][j],B=[-1,-4,-7,4,9,33][j],E=ellinit([0,A,0,B,0]));print([A,B]," rank ",ellrank(E)," dim Sel ",#ell2cover(E)," tors ",elltors(E)));
n1=bnfinit(y^3-y-1,1);n2=bnfinit(y^3-y^2+y-2,1);
a=Mod(y,n1.pol); b=Mod(y,n2.pol);
al=[a,-5*(a-2)];be=[b-1,2*b,5*(b+1)];
thetar=[(1+a)/2,(1+b+b^2)/4];
localtest(nf,q,z)={my(v=idealval(nf,z,q),p=q.p,S=idealstar(nf,idealpow(nf,q,if(p==2,2*(q.e)+1,1)),1,2),uniform=nfbasistoalg(nf,q.gen[2]));return(v%2==0&&ideallog(nf,z/uniform^v,S)%2==0)};
bits(z,bs,n)=prod(k=1,#bs,if(bittest(n,k-1),bs[k],1));
for(j=1,2,my(N=[n1,n2][j],bs=[al,be][j],qs=idealprimedec(N,2));ok(bnfcertify(N)&&N.no==1,"cubic h");print("cubic field ",[N.disc,N.sign,apply(q->q.f,qs),apply(q->q.f,idealprimedec(N,5))]);for(v=1,2^#bs-1,ok(!prod(k=1,#qs,localtest(N,qs[k],bits(0,bs,v))),"cubic rank at 2"));for(v=1,#pts,my(u=(pts[v]-thetar[j])/(-thetar[j]),vals=select(h->nfeltissquare(N,u*norm(u)/bits(0,bs,h)),[0..2^#bs-1]));print("class ",[pts[v],j,vals])));
ok(polisirreducible(Q(x)) && gcd(U(x)*V(x),deriv(U(x)*V(x)))==1,"curve factorization");
ok(Q(4)%8==1 && F(x)%(x^2+x+1)==45-96*x,"local divisor witnesses");
K=bnfinit(Q(y),1); e=Mod(y,K.pol);
ok(bnfcertify(K)&&K.no==1,"quartic h");
im=[-e,e^2-14*e+1,4-e,e^2+e+1];pp=idealprimedec(K,2);pq=idealprimedec(K,3);
print("quartic field ",[K.disc,K.sign,apply(q->[q.e,q.f],pp),apply(q->[q.e,q.f],pq),polsturm(Q(x),[-oo,0])]);
for(j=1,15,ok(!prod(k=1,#pp,localtest(K,pp[k],bits(0,im,j))),"quartic rank at 2"));
print("valuations ",vector(4,j,apply(q->idealval(K,im[j],q),pp))," 3-square? ",localtest(K,pq[1],-e));
monic(a)=a/pollead(a);
addj(P,R,f)={
my(a=P[1],b=P[2],c=R[1],d=R[2],s=gcdext(a,c),h=gcdext(s[3],b+d),g=h[3],A=monic(a*c/g^2),B=((h[1]*(s[1]*a*d+s[2]*c*b)+h[2]*(b*d+f))/g)%A);
while(poldegree(A)>2,A=monic((f-B^2)/A);B=(-B)%A);
[A,B]};
mulj(P,n,f)={my(R=[1,0]);while(n,if(n%2,R=addj(R,P,f));n=n\2;if(n,P=addj(P,P,f)));R};
p=23;D=[x^2-14*x+1,38*x-2];ok((F(x)-D[2]^2)%D[1]==0,"D");QR=mulj(D,22,F(x));print("22D mod 529 ",lift(Mod(1,529)*QR));
g=ffgen([23,2],'s);N2=1+sum(j=0,528,my(z=(j%23)+(j\23)*g,h=F(z));if(!h,1,2*issquare(h)));
ff=F(x)*Mod(1,p);T=[x*Mod(1,p),0];N1=1;left=List();
for(i=0,22,my(z=Mod(i,p),ys=select(v->Mod(v,p)^2==F(z),[0..22]));N1+=#ys;for(j=1,#ys,my(P=[x-z,Mod(ys[j],p)],R=mulj(P,21,ff));if(R==[1,0]||R==T,listput(left,[i,ys[j]]))));
print("points/sieve ",[N1,N2,Vec(left),mulj(D*Mod(1,p),21,ff)]);
q=(QR[1]-D[1])/23;rs=polrootsmod(D[1],23);
print("log ",lift(-sum(j=1,#rs,my(z=rs[j]);subst(q,x,z)*[1,z]/(2*subst(D[2]*deriv(D[1]),x,z)))));
```

</details>

<details>
<summary>characters.gp</summary>

#### characters.gp

```gp
default(nbthreads,1);
must(ok,s)=if(!ok,error(s));
r=(1+x)/(1-x);
must((1-x)*(3+x)*(1+x)*(1-3*x)==16*r*(2*r+1)*(2-r)/(r+1)^4,"E4 cross-ratio");
must(subst(y*(y-1)*(y-4),y,4*x^2)==16*x^2*(1-x^2)*(1-4*x^2),"E-");
must(subst(y*(y-1)*(y+4),y,-4*x^2)==16*x^2*(1-x^2)*(1+4*x^2),"E4");
must(subst(y*(y-1)*(y+1),y,-x^2)==x^2*(1-x^2)*(1+x^2),"E1");
must(subst(y*(y+1)*(y+9),y,9*x^2)==81*x^2*(1+x^2)*(1+9*x^2),"E+");
must(subst(y*(y-1)*(y+7),y,4*x-3)==16*(x^2-1)*(4*x-3),"E7");
must(subst(y*(y+1)*(y+33),y,4*x-17)==16*(x^2-16)*(4*x-17),"E33");
edges=1+2*(2*y^2-1)*x+x^2-8*y^2*((1+y)+(1-y)*x^2);
must(poldisc(edges,x)==16*y^2*(16*y^4-15*y^2+3),"edges");
q(v)=v^4-16*v^3+126*v^2+80*v+1;
a=x^4-14*x^2+1;b=2*x*(x^2-3);must(a^2+3*b^2==q(x^2),"Eisenstein norm");
s=Mod(y,y^2+3);must(subst(a+s*b,x,s*x)==9*x^4+18*x^3+42*x^2+18*x+1,"quartic cover");
Y0=((-3*x-15)^3+42*(-3*x-15)^2+288*(-3*x-15)+1728)/(3*s)^2;
must(Y0==x^3+x^2-33*x-129,"twist");
for(i=1,2,my(E=ellinit([[0,1,0,-33,-129],[0,42,0,288,1728]][i]));print("twist and base ",[ellrank(E),#ell2cover(E),elltors(E)]));
Eco=ellinit(ellfromeqn(q(x)-y^2));print("other quotient ",[Eco[1..5],ellrank(Eco),#ell2cover(Eco),elltors(Eco)]);
```

</details>

<details>
<summary>base.gp</summary>

#### base.gp

```gp
default(nbthreads,1);
must(ok,msg)=if(!ok,error(msg));
H(z)=z^3-z+1;
G(z)=2*z^3-3*z^2-2*z+4;
fa=H(y);fb=y^3-y^2+y-2;
K=[nfinit(fa),nfinit(fb)];
ar=Mod(y,fa);br=Mod(y,fb);
roots0=[ar,(1-br-br^2)/2];
com=polcompositum(fa,fb,1)[1];
L=bnfinit(com[1],1);
must(bnfcertify(L)&&L.no==1,"class group");
emb(i,z)=subst(lift(z),y,com[i+1]);
rootsL=vector(2,i,emb(i,roots0[i]));
F(i,z)=if(i==1,G(z),H(z));
cover(i,k)={
my(a=roots0[i],u=1,h=0,d=if(k==999,1,(k-a)*F(i,k)),c=d*F(i,a),r=2*a);
if(i==2&&k==1,u=(r^2-r-4)/4;h=(r^2+2*r-16)/8);
my(B=(x^3+d*subst(deriv(F(i,x)),x,a)*x^2+d*c*subst(deriv(deriv(F(i,x))),x,a)*x/2+d*c^2*pollead(F(i,x))));
B=subst(B,x,u^2*x+h)/u^6;
my(eta=(emb(i,c)/(rootsL[3-i]-rootsL[i])-emb(i,h))/emb(i,u)^2);
must(subst(sum(j=0,3,emb(i,polcoef(B,j))*x^j),x,eta)==0,"embedding");
[B,eta,c,u,h,d]};
primegen(nf,q)=nfbasistoalg(nf,q.gen[2]);
loc(P)={
my(p=P.p,j=if(p==2,3,1),S=idealstar(L,idealpow(L,P,j),1,2));[P,S]};
localcol(o,z)={
my(P=o[1],p=P.p,v=idealval(L,z,P));must(P.e==1,"unramified");concat([v%2]~,ideallog(L,z/p^v,o[2])%2)};
columns(o,z)=Col(concat(vector(#o,j,Vec(localcol(o[j],z)))));
places(i,q)={
my(v=emb(i,primegen(K[i],q)));select(P->idealval(L,v,P)>0,idealprimedec(L,q.p))};
classes(V)=vector(2^matsize(V)[2],j,lift(V*Col(vector(matsize(V)[2],k,bittest(j-1,k-1)))));
prodclass(base,bits)=prod(j=1,#base,if(bits[j],base[j],1));
baseall=concat([[-1],L.fu,apply(P->nfbasistoalg(L,bnfisprincipal(L,P,3)[2]),concat(idealprimedec(L,2),idealprimedec(L,5)))]);
\p 60
```

</details>

<details>
<summary>des.gp</summary>

#### des.gp

```gp
samples(i,k,q,cv,locs,dim)={
my(B=cv[1],eta=cv[2],N=K[i],a=roots0[i],z,zz,xx,v,cols=List(),n,r=q.p,g=Mod(y,N.pol),b0=g,b1=g^2,A=[],start=[]);
my(Qstar=idealstar(N,idealpow(N,q,if(r==2,3,1)),1,2),val);
if(k==999,if(r==2,start=[a^2+3*a,7*a^2+1,6*a^2+a+1,a+2],start=[5]));
if(i==2&&k==0,start=[-5/8,3*a-7,a/2,-100]);
if(i==2&&k==1,z=((2*a)^2+2*a-8)/4;start=[2,z+2,2*z+4,4*z+2]);
for(j=1,10000,
 if(j<=#start,xx=start[j],n=j-#start;z=random(r^3)+random(r^3)*b0+random(r^3)*b1;my(sc=r^(random(21)-10));xx=z*sc;if(n%2,if(z==a,next);xx=(cv[3]/(z-a)-cv[5])/cv[4]^2));
 zz=subst(B,x,xx);if(!zz,next);val=idealval(N,zz,q);if(val%2||ideallog(N,zz/r^val,Qstar)%2!=0,next);
 v=Mod(columns(locs,emb(i,xx)-eta),2);A=Mat(concat(Vec(cols),[v]));
 if(matrank(A)>#cols,listput(cols,v);if(#cols==dim,return(A))));
error(Str("sampling ",[i,k,r,q.f,dim,#cols]))};
des(i,k)={
my(cv=cover(i,k),cache=List(),gen=baseall,constr=List(),n=#gen,B=cv[1],disc=idealnorm(K[i],poldisc(B)),pp=factor(disc)[,1]);
for(j=1,#pp,my(p=pp[j]);if(p!=2&&p!=5,for(qi=1,#idealprimedec(K[i],p),my(q=idealprimedec(K[i],p)[qi]);must(idealval(K[i],poldisc(B),q)<=1,"bad support"))));
forstep(p=2,5,3, my(qs=idealprimedec(K[i],p));for(j=1,#qs,my(q=qs[j],placesL=places(i,q),locs=apply(loc,placesL),dim=#locs-1+if(p==2,q.f,0));my(M=Mod(Mat(vector(n,h,columns(locs,gen[h]))),2),A=if(dim,samples(i,k,q,cv,locs,dim),matrix(matsize(M)[1],0)),C=matker(A~)~*M);listput(cache,[p,q.f,M,locs,A]);for(rr=1,matsize(C)[1],listput(constr,C[rr,]~))));
my(D=matker(Mat(Vec(constr))~)); print("des ",[i,k]," ambient ",n," constraints ",n-matsize(D)[2]," kernel ",matsize(D)[2]);
[cv,apply(b->prodclass(gen,b),classes(D)),Vec(cache),D]};
```

</details>

<details>
<summary>chab.gp</summary>

#### chab.gp

```gp
read("base.gp");read("des.gp");
ee(B,N)=ellinit([0,polcoef(B,2),0,polcoef(B,1),polcoef(B,0)],N);
zlog(E,P,n)={my(Q=ellmul(E,P,n));-Q[1]/Q[2]};
unit()={
my(cv=des(1,999)[1],a=roots0[1],E=ee(cv[1],K[1]),P=[[-a^2+4*a-3,-4*a^2+5*a-4],[1-a^2,-2*a^2-a+4]],rr=[-1,3],cols=List(),tg=List());
for(j=1,2,my(pt=P[j],zz=zlog(E,pt,2));must(idealval(K[1],zz,idealprimedec(K[1],2)[1])==1,"unit log precision");must(ellisoncurve(E,pt)&&a+cv[3]/pt[1]==rr[j],"unit points");listput(cols,lift(Mod(Col(Vecrev(lift(zz/2),3)),4)));listput(tg,lift(Mod(Col(Vecrev(lift(-pt[1]^2/(cv[3]*pt[2])),3)),2))));
print("unit logs and tangents ",[Mat(Vec(cols)),Mat(Vec(tg))]);};
one()={
my(cv=des(2,1)[1],N=K[2],a=roots0[2],r=2*a,o=(r^2+r-8)/4,nu=(-r^2+r+4)/2,conv=Mat([nfalgtobasis(N,1),nfalgtobasis(N,o),nfalgtobasis(N,nu)])^-1,E=ee(cv[1],N));
my(P=[[-2-3*o-2*nu,-1-2*nu],[(10-175*o-298*nu)/169,(121+2530*o+4202*nu)/2197]],rr=[1,5],raw=[],tans=[],ex=6+2*o-nu,qs=idealprimedec(N,2));
for(j=1,2,must(idealval(N,ex-if(qs[j].f==1,1,0),qs[j])>=4,"idempotent"));
for(j=1,2,my(pt=P[j],zz=zlog(E,pt,4));for(jj=1,#qs,must(idealval(N,zz,qs[jj])==qs[jj].f,"log precision at 4P"));must(ellisoncurve(E,pt)&&a+cv[3]/(cv[4]^2*pt[1]+cv[5])==rr[j],"one pts");raw=concat(raw,[(zz+polcoef(cv[1],2)*zz^3/3)/2]);tans=concat(tans,[-cv[3]/(cv[4]^2*(rr[j]-a)^2*pt[2])]));
my(v=w->lift(Mod(conv*nfalgtobasis(N,w),16)),A=Mat(apply(v,raw)),B=Mat(apply(v,tans)));print("one logs/directions ",[A,B,vector(2,j,matdet(concat(A,v(ex*raw[j])))%16)]);};
zero()={
my(cv=des(2,0)[1],N=K[2],a=roots0[2],h=H(a),E=ee(cv[1],N),T=[h,h],q=select(p->p.f==2,idealprimedec(N,2))[1],pr=nfmodprinit(N,q),zz=zlog(E,T,2));must(ellisoncurve(E,T),"zero pt");print("zero directions ",[idealval(N,zz,q),nfmodpr(N,zz/2,pr),nfmodpr(N,2/a,pr)]);};
unit();one();zero();
```

</details>

<details>
<summary>sat.gp</summary>

#### sat.gp

```gp
read("base.gp");
saturate(i,k,P)={
my(cv=cover(i,k),N=K[i],B=cv[1],eta=cv[2],E=ellinit([0,polcoef(B,2),0,polcoef(B,1),polcoef(B,0)],N),n=#P,mask,alg,cur,xx,y0,pair,XX=ellxn(E,2,x),change);
for(step=1,12,change=0;
for(s=1,2^n-1,cur=[0];for(j=1,n,if(bittest(s,j-1),cur=elladd(E,cur,P[j])));if(!nfeltissquare(L,emb(i,cur[1])-eta),next);
my(rs=nfroots(N,XX[1]-cur[1]*XX[2]),found=0);
for(l=1,#rs,xx=rs[l];if(!nfeltissquare(N,subst(B,x,xx),&y0),next);pair=[xx,y0];if(ellmul(E,pair,2)!=cur,pair=ellneg(E,pair));if(ellmul(E,pair,2)==cur,found=1;break));must(found,"halve");my(j=1);while(!bittest(s,j-1),j++);P[j]=pair;print("halved ",[i,k,s,j]);change=1;break);
if(!change,print("saturation ",[i,k,step-1]);return(P)));error("saturation")};
a=roots0[1];saturate(1,999,[[-a^2+4*a-3,-4*a^2+5*a-4],[1-a^2,-2*a^2-a+4]]);
a=roots0[2];r=2*a;o=(r^2+r-8)/4;nu=(-r^2+r+4)/2;saturate(2,1,[[-2-3*o-2*nu,-1-2*nu],[(10-175*o-298*nu)/169,(121+2530*o+4202*nu)/2197]]);
saturate(2,0,[[H(a),H(a)]]);
```

</details>

<details>
<summary>disk.gp</summary>

#### disk.gp

```gp
read("base.gp");
sq(N,q,z)={my(p=q.p,v=idealval(N,z,q),S=idealstar(N,idealpow(N,q,if(p==2,3,1)),1,2));return(v%2==0&&ideallog(N,z/p^v,S)%2==0)};
for(i=1,2,my(N=K[i],a=roots0[i],qs=idealprimedec(N,2),known=[1,-1,0,-2,1/2]);for(j=1,5,my(k=known[j],tests=if(j==1,[1,5],if(j==2,[-1,3],if(j==5,[1,3,5,7]/2,[k]))));for(h=1,#tests,my(t=tests[h],q=qs[#qs],v=(t-a)*H(t)/((k-a)*H(k)));must(sq(N,q,v),"class unstable"))));
print("even/4 mod 8 ",vector(8,j,my(t=2*(j-1));H(t)*G(t)/4%8));
print("dyadic first root classes ",vector(4,j,my(v=2*j-1,m=2^(v+3));select(s->s%2&&(s^3-3*s^2-4*s+16-2^v*(s^3-4*s+8))%m==0,[1..m])));
halfloc()={
my(k=1/2,N=K[2],cv=cover(2,k),q=select(p->p.f==1,idealprimedec(N,2))[1],a=roots0[2],c=cv[3],B=4096*subst(cv[1],x,x/16-c/a),r=2*a);
print("half linear ",[idealval(N,c,q),idealval(N,a,q),idealval(N,r-303,q),vector(4,j,idealval(N,polcoef(B-(x^3+x+1),j-1),q))]);
my(cv1=cover(1,k),el=cv1[2],ap=roots0[1],cp=cv1[3],qq=select(p->p.f==6,idealprimedec(L,2))[1],T=[cp/(k-ap),cp*cv1[6]/(k-ap)^2]);print("half cubic ",[idealval(K[1],8*T[2],idealprimedec(K[1],2)[1]),idealval(L,emb(1,cp/(303/2-ap))-el,qq)]);
};
halfloc();
```

</details>

<details>
<summary>mixed.gp</summary>

#### mixed.gp

```gp
read("base.gp");
aa=rootsL[1];bb=rootsL[2];
UU=H(x)/(x-aa);VV=G(x)/(x-bb);
j0=poldisc(UU);j2=poldisc(VV);j1=poldisc(UU-VV)-j0-j2;delta=j1^2-4*j0*j2;
relabs=rnfpolredbest(L,x^2-delta,3);big=bnfinit(relabs[1],1);
must(big.sign==[2,8]&&big.disc/L.disc^2==2^18,"ramification");
must(apply(q->[q.e,q.f],idealprimedec(big,2))==[[2,3],[2,6]],"dyadic factors");
toB(z)=subst(lift(z),y,relabs[2]);
rt=relabs[3];must(rt^2==toB(delta),"sqrt");
print("big field ",[big.pol,big.disc,big.sign,big.no,L.disc,big.disc/L.disc^2]);
Ps=concat(apply(p->idealprimedec(big,p),[2,5,23,83]));qsall=concat(apply(p->idealprimedec(L,p),[2,5,23,83]));
print("Hilbert ",vector(4,j,nfhilbert(L,L.fu[j],delta,idealprimedec(L,2)[1])));
must(vecmin(vector(4,j,nfhilbert(L,L.fu[j],delta,idealprimedec(L,2)[1])))==-1,"unit norm obstruction");
mbasis=concat([[-1],big.fu,vector(#Ps,j,my(dat=bnfisprincipal(big,Ps[j],3));must(dat[1]==0,"principal");my(z=nfbasistoalg(big,dat[2]));must(idealhnf(big,z)==idealhnf(big,Ps[j]),"ideal");z)]);
for(j=1,10,must(idealhnf(big,mbasis[j])==matid(18),"unit ideal"));
mplaces(q)=select(P->P.p==q.p&&idealval(big,toB(primegen(L,q)),P)>0,Ps);
mcontext(P)=[P,idealstar(big,idealpow(big,P,if(P.p==2,2*(P.e)+1,1)),1,2),primegen(big,P)];
mcol(o,z)={my(v=idealval(big,z,o[1]));concat([v%2]~,ideallog(big,z/o[3]^v,o[2])%2)};
mcols(O,z)=Col(concat(vector(#O,i,Vec(mcol(O[i],z)))));
msample(k,q,O,eta,d,b,c,dim)={
my(p=q.p,A=Mat(Mod(mcols(O,-eta),2)),Y,X,N=idealstar(L,idealpow(L,q,if(p==2,3,1)),1,2),w=primegen(L,q),un,cl,h,M,uq=subst(UU,x,k),P=j2*uq^2,randvec,z,v);
if(!matrank(A),A=matrix(matsize(A)[1],0));
my(vC=idealval(L,c,q),vB=idealval(L,b,q),w0=q.p^(vC\2),pr=nfmodprinit(L,q),cen=if(p==2&&vC%2==0,w0*nfmodprlift(L,sqrt(nfmodpr(L,-c/w0^2,pr)),pr),0));
for(n=1,60000,
 if(matsize(A)[2]==dim,return(A));
 z=if(n==1,P,nfbasistoalg(L,Col(vector(9,j,random(2*p^2+1)-p^2))));
 if(n>1,if(n%2==0&&p==2,z=cen+w0*z*p^(1+random(4)),z=z*w^(random(19)-9);if(n%3==1,z+=P);if(n%3==2,z-=b/2)));
 if(!z,next);Y=z*(z^2+b*z+c);if(!Y,next);
 v=idealval(L,Y,q);if(v%2||ideallog(L,Y/w^v,N)%2!=0,next);
 cl=Mod(mcols(O,toB(z)-eta),2);M=concat(A,cl);if(matrank(M)>matsize(A)[2],A=M));
error(Str("need mixed ",[k,q.p,q.f,dim,matsize(A)[2]]))};
mcalc(k)={
my(d=subst(UU*VV,x,k),b=d*j1,c=d^2*j0*j2,eta=toB(d)*(-toB(j1)+rt)/2,GG=List(),C2=List(),glob=List(),known=List(),P=j2*subst(UU,x,k)^2);
must(Set(Vec(factor(idealnorm(L,16*c^2*(b^2-4*c)))[,1]))==[2,5,23,83],"support");
must(toB(P*(P^2+b*P+c))==toB((j2*subst(UU,x,k)*subst(deriv(subst(UU,x,k)^2*VV-d*UU),x,k))^2),"point");
for(j=1,#qsall,my(q=qsall[j],O=apply(mcontext,mplaces(q)),dim=#O+if(q.p==2,q.f,0),A=msample(k,q,O,eta,d,b,c,dim),M=Mod(Mat(vector(#mbasis,h,mcols(O,mbasis[h]))),2),C=matker(A~)~*M,B=Mat([Mod(mcols(O,-eta),2),Mod(mcols(O,toB(P)-eta),2)]));
for(s=1,matsize(M)[1],listput(glob,M[s,]~);listput(known,B[s,]~);if(q.p==2,listput(C2,M[s,]~)));for(s=1,matsize(C)[1],listput(GG,C[s,]~)));
my(V=matker(Mat(Vec(GG))~),h=matrank(Mat(Vec(C2))~*V));print("mixed ",k," independent global ",matrank(Mat(Vec(glob)))," torsion/point ",matrank(Mat(Vec(known)))," constraints ",#mbasis-matsize(V)[2]," surviving ",matsize(V)[2]," dyadic image ",h);};
mcalc(-2);mcalc(1/2);
```

</details>

<details>
<summary>sieve.gp</summary>

#### sieve.gp

```gp
bnine=matrix(9,9,j,k,polcoef(lift(rootsL[1]^((k-1)%3)*rootsL[2]^((k-1)\3)),j-1));
tensor(z)=bnine^-1*Col(vector(9,j,polcoef(lift(z),j-1)));
teval(v,a,b)=sum(j=1,9,v[j]*a^((j-1)%3)*b^((j-1)\3));
primeset=[19,43,79,97,101,107,607,1117,1231,1669,1913,2423];
basic(p,k)={
my(a=Mod(1,p),vv=concat(Vec(polrootsmod(H(x),p)),Vec(polrootsmod(G(x),p))),mask=0);
for(t=0,p,my(ok=1,inf=t==p,h=if(inf,1,H(a*t)),g=if(inf,2,G(a*t)));
if(!issquare(h*g),next);
for(j=1,#vv,my(v=vv[j],w=if(inf,a,a*t-v));
if(!issquare(w*h*(k-v)*H(k))||!issquare(w*g*(k-v)*G(k)),ok=0;break));
if(ok,mask+=2^t));mask};
side(i,k,da,p,mask)={
my(C=da[1],cl=apply(tensor,da[2]),n=#cl,a0=roots0[i],qs=idealprimedec(K[i],p),res=vector(n,j,mask));
for(qi=1,#qs,my(q=qs[qi],f=q.f);if(f>2,next);
my(mp=nfmodprinit(K[i],q),red=z->nfmodpr(K[i],z,mp),a=red(a0),fgen=red(Mod(y,K[i].pol)),one=red(1));
my(rr=polrootsmod(F(i,x)*one,one),m=#rr);if(!m,next);
my(c=red(C[3]),d=red(C[6]),coef=vector(3,j,red(polcoef(C[1],3-j))),ee=apply(r->c/(r-a),rr));
my(E=ellinit([0,coef[1],0,coef[2],coef[3]]),T=[c/(k-a),c*d/(k-a)^2],sig=vector(n),seen=vector(2^m),tmap=Map(),rho=vector(m));
for(j=0,p-1,mapput(tmap,j*one,j));
for(j=1,n,sig[j]=sum(h=1,m,my(v=if(i==1,teval(cl[j],a,rr[h]),teval(cl[j],rr[h],a)));must(v!=0,"nonunit at sieve prime");(!issquare(v))*2^(h-1)));
for(j=-1,p^f-1,my(X,Y,ys,s=0,Q,b,tv);
if(j<0,ys=[0];X=0,
 X=(j%p)*one+(j\p)*fgen;ys=ellordinate(E,X);if(!#ys,next);
 for(h=1,m,my(e=ee[h],v=if(X==e,3*e^2+2*coef[1]*e+coef[2],X-e));s+=(!issquare(v))*2^(h-1)));
for(h=1,#ys,Q=if(j<0,T,elladd(E,T,ellmul(E,[X,ys[h]],2)));
if(#Q==1,b=a,if(Q[1]==0,seen[s+1]=bitor(seen[s+1],2^p);next,b=a+c/Q[1]));
if(mapisdefined(tmap,b,&tv),seen[s+1]=bitor(seen[s+1],2^tv))));
for(j=1,n,res[j]=bitand(res[j],seen[sig[j]+1])));res};
run(k)={
my(A=des(1,k),B=des(2,k),na=#A[2],nb=#B[2],pairs=vector(na*nb,j,[]),valid=vector(na*nb,j,1));
for(h=1,#primeset,my(p=primeset[h],m=basic(p,k),av=side(1,k,A,p,m),bv=side(2,k,B,p,m));
for(j=1,#pairs,if(valid[j],my(s=bitand(av[1+(j-1)\nb],bv[1+(j-1)%nb]));valid[j]=s!=0;pairs[j]=concat(pairs[j],[s])));
print("joint ",[k,p,vecsum(valid)]));
if(k==1/2,
 my(ol=select(v->v[1]==2&&v[2]==1,B[3])[1][4],o=select(v->v[1]==2,A[3])[1][4],od=select(v->v[1].f==6,o),a=roots0[1],c=A[1][3],eta=A[1][2]);
 my(U=emb(1,c/(k-a))-eta,V=emb(1,c/(303/2-a))-eta,M=Mod(Mat([columns(od,U),columns(od,V)]),2));
 for(j=1,#valid,if(valid[j],must(columns(ol,B[2][1+(j-1)%nb])%2==0,"linear dyadic");my(v=Mod(columns(od,A[2][1+(j-1)\nb]),2));if(matrank(concat(M,v))>matrank(M),valid[j]=0))));
my(out=Set(vector(#valid,j,if(valid[j],pairs[j],[]))));out=setminus(out,[[]]);print("products ",[k,vecsum(valid),#out]);
for(j=1,#out,my(v=vector(#primeset,h,select(t->bittest(out[j][h],t),[0..primeset[h]])));print("tuple count ",prod(h=1,#v,#v[h]));write("res.gp",Str("recon(",k,",",v,");")));};
```

</details>

<details>
<summary>height.gp</summary>

#### height.gp

```gp
read("base.gp");read("des.gp");read("sieve.gp");
run(1/2);run(-2);
```

</details>

<details>
<summary>pure.gp</summary>

#### pure.gp

```gp
default(nbthreads, 1);
bound = 2*10^15;
hits = List();
totalTuples = 0;
totalPrimitive = 0;
sextic(x) = (8*x^3-12*x^2+4*x-1)*(16*x^3-12*x^2-4*x-1);

testResidue(r, modulus) = {
  my(z = bestappr(Mod(r,modulus), bound));
  if(z == [] || !z || abs(numerator(z)) > bound, return());
  primitive++;
  my(x = 1/z);
  if(issquare(sextic(x)), listput(hits,x); print("square at x = ",x));
};

visit(j, r, modulus, terms) = {
  if(j > #terms, tuples++; testResidue(r,modulus); return());
  for(i = 1, #terms[j], visit(j+1, r+terms[j][i], modulus, terms));
};

recon(k, sets) = {
  my(pr = concat([if(k==1/2,64,32)], [19,43,79,97,101,107,607,1117,1231,1669,1913,2423]));
  my(modulus = prod(i=1,#pr,pr[i]), zs = List());
  if(modulus <= 2*bound^2, error("CRT uniqueness bound"));
  listput(zs, [if(k==1/2,4,22)]);
  for(i = 1, #sets,
    my(p = pr[i+1]);
    if(setintersect(Set(sets[i]),[1,p]) != [], error("z chart"));
    listput(zs, apply(t->lift(Mod(2,p)/(1-t)),sets[i]))
  );
  my(terms = vector(#pr,i, my(q=modulus/pr[i]); apply(v->q*lift(Mod(v,pr[i])/q),zs[i])));
  tuples=0; primitive=0;
  visit(1,0,modulus,terms);
  totalTuples+=tuples; totalPrimitive+=primitive;
  print("k, tuples, primitive = ",[k,tuples,primitive]);
};

read("res.gp");
if(totalTuples != 56410368 || totalPrimitive != 8594559 || Set(Vec(hits)) != [1/4,3/2], error("height replay"));
```

</details>
