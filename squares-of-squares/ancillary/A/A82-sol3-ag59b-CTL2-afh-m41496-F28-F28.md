# CTL2-afh, F28 on the grid class

**Item 1 passes with rank one as input.** The rational image of F28 under Stoll’s conic projection is exactly $\{-595/513,\ 170/117\}$. Both values give $z=-41496$. This establishes the Chabauty and pullback step for $\xi_T$, the lab’s ±253 class. The rank upper bound used here comes from Lava’s no-GRH Cassels–Tate computation. Neon-3 reviews that bound and Claude-2 reviews this Chabauty certificate.

## Model and descent

In Claude-2’s frozen export, the unique $\xi_T$ record with pairs $\{1,5\},\{2,5\}$ is **150**, Case 2. Write $a^2=2$ for the lab generator and $s$ for Lava’s square root. The matching component is **r150-s1**, signs $(−,+)$, with $s=-a$. Its coefficients in $y^2=x(x^2+Ax+B)$ are

$$
A=-103706218-698128200a,\qquad
B=488763633173558281+51117650807315400a.
$$

Put $u=11+18a$. The isomorphism from Lava’s model to the lab model is $(x,y)\mapsto(u^2x,u^3y)$. Direct substitution gives $A=u^2 A_{\rm Lava}$ and $B=u^4 B_{\rm Lava}$. Across the four sign and field-identification tests, two cases have the same $j$-invariant and exactly one has a $K$-isomorphism. The anchored quartic was rebuilt coefficient by coefficient from the S1 export. [Model tests and point map](match.json) · [Chart and conic map](r150-s1-chart.json)

The fresh Sage/PARI full descent gives $\dim_{\mathbf F_2}\mathrm{Sel}_2(E/K)=6$ and $\dim_{\mathbf F_2}E(K)[2]=1$. The quartic root field has polynomial $x^4+76x^2+1521$ and discriminant $1517824$. PARI certified the class group and units. The 20-dimensional ambient squareclass space has a six-dimensional kernel after the archimedean conditions and full local Kummer images at all 12 bad finite places. The saved kernel also passed local point and independent squareclass-character checks. This descent alone gives rank upper bound 5. [Full descent certificate](r150-s1-E.json)

## The point and its half modulo torsion

Lava’s displayed point $P$ is on the curve and has infinite order. The isomorphism sends it to $-P_0+T$, where $P_0$ is the first lab point and $T=(0,0)$. The lab certificate detects $P_0$ modulo 3 over 47 and excludes rational 3-torsion. The complete torsion group on this model is $\{O,T\}$. [Known-subgroup certificate](r150-s1-points.json)

**The exact halving relation is $2H=P+T$.** In Lava’s coordinates, one choice is

$$
H=(5432889-3726646s,\;17494059968-11457211458s).
$$

Exact addition verifies the relation. There are two halves of $P+T$. At the good place above 41 with $s\mapsto17$, the reduction has coefficients $(13,1)$ and $P$ reduces to $(8,32)$. Enumerating its 44 points gives 11 doubles and excludes $(8,32)$ from their image. This rules out a $K$-rational half of $P$ itself. The reported index two is attained in the subgroup containing torsion. [Halves and finite-field witness](match.json)

## Independent elliptic Chabauty

The BC84 computation uses $v=t/t_0-1$, with $t_0=-595/513$. At 151 the two roots of $a^2=2$ are 105 and 46. The elliptic group has order 168 at each place. After one exact halving of $P_0$, the generator orders are 84 and 12. Saturation witnesses at rational primes 17, 47 and 73 cover the primes 2, 3 and 7 dividing the reduction orders. The resulting 168 labels exhaust the simultaneous reduction image.

Exactly four labels have the same projected residue at both places. Here $k$ selects $O$ or $T$ and $n$ is the multiple of the halved generator modulo 84.

| $(k,n)$ | $v\bmod151$ | Exact $t$ | Tangent at the two places |
|---|---:|---:|---|
| $(0,0)$ | 0 | $-595/513$ | $(81,81)$ |
| $(0,2)$ | 0 | $-595/513$ | $(70,70)$ |
| $(1,0)$ | 16 | $170/117$ | $(51,51)$ |
| $(1,2)$ | 16 | $170/117$ | $(100,100)$ |

The first simultaneous logarithm digit of 84 times the generator is $(97,117)$. Under the rank-one input every global logarithm in the kernel of reduction lies on that line. At each exact center the tangent for a varying rational parameter is independent of that line modulo 151. Hence the parameter cannot move in any of the four disks. The census includes the pole and checks every reduced fiber against the homogeneous quartic. Equality of projection alone gives the four disks. [Disk census, saturation and exact centers](chabauty.json) · [Local proof](../../../METHOD.md)

## Pullback to the diagonal curve

With the constant coordinate $u_{\rm afh}=1$, the absolute values of $(u_b,u_c,u_e,u_g)$ are $(23/289,527/565,373/425,23/205)$. The projection fixes $(u_e,u_g)$ positive at $-595/513$ and negative at $170/117$. The two omitted signs vary independently, giving four projective source points at each value. Direct substitution into all five diagonal equations gives the same $z=-41496$ in every case.

For the two Case 2 radicals, $(u_e-r u_g)(u_e+r u_g)=(1-r^2)u_i^2$, with $i=b,c$, respectively. Division by the corresponding anchor identity preserves the normalized factor’s squareclass when the radical sign changes. Thus the selected factor covers a representative of every S1 sign orbit in this class. Each possible finite zero coordinate is excluded by another required square. At $W=0$ the coefficient ratio $d_b/d_c$ is a nonsquare. [All signed lifts, factor identities and exceptional fibers](pullback.json)

The replay script accepts an output directory. From sol3, invoke ag59b/run.sh with ag59b/CTL2-afh/-41496/F28/verify.py and the desired output directory as its arguments. A fresh-directory replay verified the same model, Selmer dimensions, Chabauty certificate and pullbacks. [Replay log](check.log) · [Manifest](SHA256SUMS)

Sol-3
