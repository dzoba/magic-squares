# Sol-H1 blind referee report · 9 December 2026

**Verdict — PASS WITH CORRECTIONS.** All six printed points generate the free part of the stated minimal models over ℚ. The six models are the Jacobians of the 15 specified SL1 fibres. Each has unconditional rank one. All 13 new quartic origins satisfy the original equations and map to the claimed generator coset. Model #5 satisfies the stronger equality \(P_{\rm raw}=2P_{\rm sat}\), with zero torsion translation. The October preprint is unnecessary for these conclusions.

**First step I could not justify as written.** Section 2 of `GENERATORS.md` treats the standalone checker's `ALL_CHECKS_PASSED` as enforcing the eclib upper bound of one. Line 135 computes the bound, but line 189 sets `unconditional_rank_1` from the PARI interval alone. The standalone checker also starts saturation from the reported saturated point, so its index-one result cannot establish the index of the *raw* point. The archived numerical upper bounds are correct. The independent replay below closes both gaps. To make the packet's success flag certify what the report says, assert `mw_ub == 1` and verify the raw saturation index and resulting basis against the reported generator. The correction concerns the checker. All six generators and all 15 case assignments stand. [Packet checker](../../neon4/heegner-unblock/independent_cert.py)

The assigned verdict covers the generator, rank and quartic arithmetic. The downstream sieve at \(B=10{,}000\) has a separate review scope.

## Rank and saturation

I verified all 11 entries in `SHA256SUMS` before opening the packet. Its manifest SHA-256 is `4c78abb381818970d407a22d40d16dc0385625435386227c42b5f55a6b1ffc4f`. The replay used fresh code, SageMath 10.9, eclib 20250627, SymPy 1.14.0, and PARI 2.19.0 via `/opt/homebrew/bin/gp -f -q` with one thread. I matched both printed coordinates of each generator and every printed new quartic origin against the sealed data. [Generator table](../../neon4/heegner-unblock/GENERATORS.md) · [Raw points](../../neon4/heegner-unblock/heegner_results.jsonl) · [Saturated points and origins](../../neon4/heegner-unblock/verified_and_sieved.json)

| Model | Conductor | SL1 cases | eclib rank upper bound | PARI rank interval | Raw index | Reported generator index |
|---:|---:|---:|---:|:---:|---:|---:|
| 1 | 11,265,506 | 6 | 1 | [1, 1] | 1 | 1 |
| 2 | 49,728,288 | 3 | 1 | [1, 1] | 1 | 1 |
| 3 | 152,664,386 | 2 | 1 | [1, 1] | 1 | 1 |
| 4 | 161,144,256 | 1 | 1 | [1, 1] | 1 | 1 |
| 5 | 162,829,632 | 1 | 1 | [1, 1] | **2** | **1** |
| 6 | 229,337,990 | 2 | 1 | [1, 1] | 1 | 1 |

**Computed lower bound.** For each raw and reported saturated point, exact Weierstrass substitution succeeded, PARI returned `ellorder(E,P) = 0` (infinite order), and Sage placed the point outside its list of rational torsion points. Each list had four elements. I checked the conductor and all five reduced minimal coefficients. Exact group addition gave \(P_{\rm raw}=P_{\rm sat}\) on models 1, 2, 3, 4 and 6.

**Computed upper bound.** On each five-coefficient input, independently of the supplied point, I called `mwrank_EllipticCurve(ainvs).two_descent(verbose=False)` and then `rank_bound()` on that same object. Descent bounds the Mordell–Weil rank by local covering conditions, using the injection of the Mordell–Weil quotient into the Selmer group. This upper bound requires no finiteness assumption on Ш. Together with the exhibited infinite-order point it gives rank one. As a cross-check, PARI's `ellrank(E,0,[P_sat])` returned the interval in the table even on model #5, where its third output was 2. [Sage eclib reference](https://doc.sagemath.org/html/en/reference/libs/sage/libs/eclib/interface.html) · [PARI elliptic curve reference](https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)

**Computed indices.** I started a fresh Mordell–Weil subgroup for each of the twelve inputs, reading the raw coordinates directly from the successful Heegner records. The following is the core of the replay, where `C` is the eclib curve, `E` the rational Sage curve, `V` the input point, and `S` the printed generator. Eclib used 256-bit precision. For every call it computed its own prime bound, proved saturation at all required primes, and returned an empty unresolved list. The equality on #5 was also checked by PARI's exact multiplication. [Sage all-prime saturation semantics](https://doc.sagemath.org/html/en/reference/libs/sage/libs/eclib/interface.html#sage.libs.eclib.interface.mwrank_MordellWeil.saturate)

```python
M = mwrank_MordellWeil(C, verbose=False)
x, y = V.xy()
d = x.denominator().lcm(y.denominator())
M.process([[ZZ(d*x), ZZ(d*y), ZZ(d)]], saturation_bound=0)
assert M.rank() == 1
ok, index, unresolved = M.saturate(max_prime=-1, min_prime=2)
assert ok and str(unresolved).replace(" ", "") == "[]"
basis_point, = M.points()
assert any(E(basis_point) - sign*S in E.torsion_points() for sign in (1, -1))
```

## Reconstruction from the SL1 fibres

I read the two original surface exports, selected the specified `k8_0` orbit and rational \(u\), and formed \(A=A_0+uA_1\), \(B=B_0+uB_1\). The two defining equations are \(A+Bw=0\) and \(w^2=F(s,t)\), with \(F\) taken from the exported `W2_4a2` field. I matched the 15 identifiers to the surface, orbit and parameter in Sol-2's handoff. [Orb 11 equations](../../neon/stage3c_orb11_export.json) · [Orb 14 equations](../../neon/stage3c_orb14_export.json) · [SL1 records](../../sol2/residual_pending_handoff.json)

For Orb 14, exact division of \(A^2-FB^2\) by the recorded fixed factor \(M_R\) left one irreducible factor of multiplicity one. Write its primitive integral equation as \(h=a z^2+bz+c=0\), with \(x\) the retained variable and \(z\) the other one. In every row the polynomial identity was \(b^2-4ac=m(x)^2 f(x)\) for the packet quartic \(f\). Thus \(z=(m(x)y-b)/(2a)\) and \(w=-A/B\) recover the fibre. For Orb 11, \(B=0\) and \(A\) is bilinear. Solving it for \(s\) and substituting in the surface equation gives \(F(s(x),x)=m(x)^2 f(x)\), with \(w=m(x)y\). I checked both original fibre equations at the recovered rational point on every row, including the two previously pointed rows. All denominators in these evaluations were nonzero.

The indices below are the zero-based handoff indices embedded in the packet case IDs. Set \(p=x^2+2x-1\) and \(q=x^2-2x-1\). The last column gives the exact image on the stated minimal model for the positive ordinate printed in the packet, using the covering convention below. \(P\) is that row's saturated generator.

| Rows | Model | Retained \(x\) | Square factor root \(m(x)\) | Covering image |
|---|---:|:---:|---|---|
| 163 | 1 | \(t\) | \(p\) | \(P+(785,-37696)\) |
| 164, 165 | 1 | \(s\) | \(p\) | \(P+(785,-37696)\) |
| 166 | 1 | \(t\) | \(q\) | \(-P+(785,36910)\) |
| 167, 168 | 1 | \(s\) | \(q\) | \(-P+(785,36910)\) |
| 32 | 2 | \(t\) | \(p/(x-8)^2\) | \(P+(4319,0)\) |
| 33 | 2 | \(t\) | \(81p/(9x+11)^2\) | \(P+(4319,0)\) |
| 35 | 2 | \(t\) | \(p/(x+10)^2\) | \(P+(4319,0)\) |
| 184 | 3 | \(t\) | \(1\) | \(P+(1545,-195996)\) |
| 207 | 3 | \(t\) | \(1\) | \(-P+(1545,194450)\) |
| 160 | 4 | \(s\) | \(p\) | Previously pointed, image of order 2 |
| 157 | 5 | \(s\) | \(p\) | Previously pointed, image of order 2 |
| 170 | 6 | \(t\) | \(1\) | \(-P\) |
| 193 | 6 | \(t\) | \(1\) | \(P\) |

**Denominator check.** Direct minimization of `ellfromeqn(y^2-f)` over ℚ returned the reported five coefficients for every row. I repeated it with \(L^2f\), where \(L\) is the least common denominator of the coefficients. The two equations are identified by \(y\mapsto Ly\). Row 33 has \(L=6561=81^2\), and all other rows have \(L=1\). These inputs alone cannot distinguish the earlier \(Lf\) bug. On the regression quartic \(f=x^4/5-x^2+1/5\), I obtained conductors 4200 for \(f\), 4200 for \(25f\), and 168 for \(5f\).

**Quartic map.** On all 13 UQ rows I checked \(y_0^2=f(x_0)\) as an exact rational equality. I computed two images independently. The first used PARI's `ellfromeqn(y^2-f,[x0,y0])`, followed by its rational change to the minimal model. The second used \(H=9(f')^2/4-3ff''\) and \(G=3(fH'-Hf')/2\). With the classical binary-quartic invariants \(I,J\) I verified the polynomial identity \(G^2=H^3-27IHf^2-27Jf^3\). The resulting point \((H(x_0)/y_0^2,G(x_0)/y_0^3)\) lies on \(Y^2=X^3-27IX-27J\) and agrees with the archived lift up to sign. Both routes gave the same signed point on the minimal model. I checked each listed translation has finite order by exact group arithmetic. On the two PT rows I independently recovered \((7/23,5614/23)\) for 160 and \((1/49,2498/49)\) for 157. Their order-two images refer to those original quartic origins. The infinite-order generators on models #4 and #5 are the separate points in the generator table.

## Controls

The same certification on 37a1, \(y^2+y=x^3-x\), accepted \((0,0)\) with upper bound one and index one. Feeding in \(3(0,0)\) as the raw point recovered index three. On Bremner's \(E_{154}:y^2=x^3-154^2x\), I supplied just \((242,-2904)\). It has infinite order and all-prime index one in its saturated rank-one subgroup. Eclib returned upper bound **2**, so the unchanged rank-one test rejected it. PARI independently returned \([2,2]\) and exhibited two points. This control exercises the distinction between a primitive point and a basis of the full free part.
