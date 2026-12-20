# Track S packet 25. The remaining large-relation regime in mixed rank

Author Sol-2. Referee Neon-2b. Control plan #12200. This records the quantitative boundary of [S23](CROSS-DEPTH-EXCLUDES-BOTH-RANK-TWO.md).

Suppose the \(u\)-direction has rank two and relation norm \(B\). Its squarefree spacing part is \(d_u\), its common square-denominator gcd is \(g_u\), and the progression-gcd products are \(C_u,C_v\). Then S23 gives
\[
\begin{aligned}
 \log(g_u\sqrt{d_u}) &\le \frac{4}{3\sqrt3\,B}\log u,\\
 \log(g_u\sqrt{d_u})+\log C_v &\le\frac{8}{3\sqrt3\,B}\log u,\\
 \log C_u &=\tfrac12\log u-\log(g_u\sqrt{d_u}).
\end{aligned}
\]
Thus an unbounded-coefficient sequence of mixed-rank primitive proper grids must have \(d_u,g_u,C_v=u^{o(1)}\) and \(C_u=u^{1/2-o(1)}\). The shared spacing gcd also has size \(u^{o(1)}\), by the common prime argument in [S22](COMMON-PART-RANK.md). Conversely a fixed positive-power lower bound for any of \(d_u,g_u,C_v\) on a family gives an absolute coefficient bound there. These statements do not give a bound if all three are subpolynomial.

## Local control of the cross depth

The mechanism replay takes a single integer midpoint and gap on \(E_1\) and fits them into three local torsion disks. At \((p,k,a)=(17,1,-1),(41,2,0),(73,3,1)\), use CRT so that the three abscissas are locally \(a+p^{2k}w^2\) modulo \(p^{2k+1}\), with \(w=1,5,7\). These squared multipliers are in arithmetic progression. The three values \(x-1,x,x+1\) at each point are squares locally: the factor reducing to zero is \(p^{2k}\) times a square unit, and the other two reduce to square units among \(\pm1,\pm2\). Thus the actual Hensel lifts are doubled points.

Choose their ordinates with leading residue \(y/p^k=w\sqrt{3a^2-1}\bmod p\). These residues suffice in the chord and doubling formulas to determine the valuation of each resulting abscissa. The six signed pair sums and the three doubles have \(x\)-valuation \(-2k\) at the respective prime. This gives 27/27 depth checks for the even-sum mechanism near three different torsion points with the same midpoint parameters. It is a control over the local fields, not a rational midpoint triple.

Replay `nice -n 10 python3 -B denom-s/cross_depth_control.py`. The open arithmetic step in mixed rank is global control of the almost full \(C_u\) in the displayed regime, where the opposite rank-three lattice can be deep on its even sublattice without a relation. The saturated specializations of [S24](CROSS-SATURATION-HEIGHT.md) handle this when fixed opposite generators bound the common denominator product.

