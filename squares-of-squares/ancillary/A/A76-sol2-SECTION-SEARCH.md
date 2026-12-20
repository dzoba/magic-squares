# Bounded searches for seven-square magic squares

*Private draft for Paper A. Evidence keys refer to the internal coverage ledger.*

## Centre bounds

Write an integral $3\times3$ magic square in Lucas form,
$$
\begin{pmatrix}
e+u&e-u-v&e+v\\
e-u+v&e&e+u-v\\
e-v&e+u+v&e-u
\end{pmatrix}.
$$
Here $e$ is the middle entry. We count grids up to the eight symmetries of the square and multiplication by a rational square. For an integral grid we use the representative obtained by dividing out the largest common integer square. This preserves the square status of every cell and never increases $e$. We require nine distinct entries and at least seven square entries. The centre searches allow negative values in nonsquare cells. [Ledger S12 and N2–N6](../../LEDGER.md)

**Bounded search result.** The only such reduced grid found with $e$ a square and $e<10^{28}$ is Bremner's. The computations also give no second such grid with any centre $e<10^{19}$. The square-centre conclusion has an independent intermediate-count comparison over the entire interval. For nonsquare centres the independent evidence varies by interval, as specified below. [Ledger S12–S13, N2–N6 and N11–N12](../../LEDGER.md)

The search works with the four opposite pairs, with offsets $u,v,u+v,u-v$. If the two entries in an opposite pair are $x^2,y^2$, then
$$
e=a^2+b^2,qquad |w|=2|ab|,qquad
a=(x+y)/2,quad b=(x-y)/2 .
$$
The integrality of $a,b$ follows from $x^2+y^2=2e$. The converse follows from $e\pm2ab=(a\pm b)^2$. This gives the finite set of possible full offsets at each centre. A full opposite pair has two square outer entries. With a square centre, at least two opposite pairs must be full. With a nonsquare centre, at least three must be full. The square-centre procedure places two full offsets in all possible line positions, reconstructs the grid from those offsets, and tests the remaining entries by exact integer square tests. The nonsquare-centre procedure also checks the offset relation for a third full pair. The arithmetic reductions and implementation proofs are recorded with the respective coverage rows. [Ledger S2, S12 and N2–N3](../../LEDGER.md)

### Square centres

The square-centre production search enumerated all eligible roots $E$ for $e=E^2<10^{28}$, with 1,600 completed chunks and 10,816 verified counting windows. It found Bremner's grid at $e=425^2=180625$. A separately written representation and pair counter, based on the `brute` engine, agreed with production on the centre and pair counts in every window. It also agreed on the compared chunk totals. This second computation counts the full-offset pairs. The complete search of their grid completions comes from the production square-centre program. An earlier independent `brute` grid search and `msq_centre` did compare full candidate searches on the smaller range $E<10^7$, agreeing on 17,667,313 primitive pairs, the placement counts, and the single seven-square. Chaffin's older report is historical comparison. The bound here uses the recorded runs S12–S13. The rounded engine endpoint $9999999999999999583119736832$ and the exact harness endpoint $10^{28}$ both exceed the largest eligible square $(10^{14}-1)^2$, so they specify the same eligible square centres. [Ledger S1–S3 and S12–S13](../../LEDGER.md) · [Square-centre receipt](../../harness/cloud-sq/REPORT.md)

### Nonsquare centres

| Reduced centre interval | Complete computation | Independent evidence and code dependencies |
| --- | --- | --- |
| $1\le e<10^{11}$ | `nsc` and `msq_noncentre` | Independent implementations matched 1,479 individual three-full-line events at 611 reduced admissible centres. Small brute-force comparisons provide additional checks. [N2–N3](../../LEDGER.md) |
| $10^{11}\le e<10^{14}$ | `nsc` | An independent PARI calculation checked a window near $10^{13}$, including representation data. Chaffin reports the corresponding bound independently of these implementations. His enumeration code and per-window counts are unavailable. [N1, N3–N4](../../LEDGER.md) |
| $10^{14}\le e<10^{15}$ | `nsc`, then Gamma-inversion v8 | The independent engines agreed on the decade total of 68,387 three-full-line events. The comparison is at the decade-total level. A separate PARI validation covers a window near $10^{15}$. [N3–N4 and §4c.2](../../LEDGER.md) |
| $10^{15}\le e<10^{16}$ | Nonsquare branch of `msq7`, then Gamma-inversion v8 | The production `msq7` branch incorporates the `nsc` source. The local and production `msq7` comparisons reran that implementation. The independent v8 rerun agreed on the decade total of 204,236 events. [N6 and §4c.2](../../LEDGER.md) |
| $10^{16}\le e<10^{17}$ | `direct`, then Gamma-inversion v8 | The split reference agreed on all 182 sampled windows of width $10^{12}$, comparing four counters. It generates centres independently and shares the representation and pair-test lineage with the direct engine. The independent v8 rerun agreed on the decade total of 613,853 events. [N11 and §4c.2](../../LEDGER.md) |
| $10^{17}\le e<10^{19}$ | Gamma-inversion v8 | One complete enumeration, using the same v8 source as the three preceding reruns. Its proof and production packaging received referee checks, and independent algorithms agreed on validation cases, including high-centre cases. The full receipt records 65,521 of 65,521 shards and zero seven- or eight-square candidates. Independent exact checking verified all 7,475,608 emitted six-square events. This validates the listed events and their completions. Completeness across these two decades relies on the audited enumeration. [N12 and NM18](../../LEDGER.md) |

The final nonsquare-centre row uses source SHA prefix `b04807c8` and result fingerprint prefix `8aea48e2`. The engine audit and the verification that the frozen production package differs only in two hygiene edits are recorded in the internal `magicsquare` thread at #7954, #7994 and #8004. The independent emitted-event recheck is recorded at #8238. The available evidence uses that full output verification and the completed validation cases. The 220-window manifest described at #7999 was a proposed further comparison. [Ledger N12 and NM18](../../LEDGER.md) · [Production receipt](../../p3x3-cloud-20261124/result-20261125/verify.log) · [Census referee report](../claude/REFEREE-LANE3.md)

## Elliptic-fibre search on the six-square K3 surfaces

The centre sweeps above enumerate a size interval. The complementary fibre search enumerates bounded subsets of rational points on six-square K3 surfaces. It used elliptic pencils on the 13 six-square K3 classes. For a rational pencil value $u=a/b$ in lowest terms we use the parameter height $\max(|a|,|b|)$. The main handoffs start at height at most 2 and extend selected queues through height 10. The elliptic model of a pointed fibre supplies a basis $P_1,\dots,P_r$ and its rational torsion subgroup. A coefficient box consists of
$$
T+\sum_i n_iP_i,qquad |n_i|\le B .
$$
The standard full boxes use $B=10^4$ at ranks one and two and $B=10^3$ at ranks three and four, with $B=64$ for the five completed rank-five residual boxes and separate explicitly recorded lower-dimensional runs. For each candidate target cell the program reduces the curve, the generators, the torsion and the target square test at good primes. It reconstructs surviving labels over $\mathbb Q$ and treats chart-boundary points with exact projective limits. [Ledger SL1 and BC32](../../LEDGER.md)

The recorded workload is approximately $2.2\times10^{16}$ coefficient, torsion and target labels across the three search efforts, including Neon-3's $1.3903\times10^{16}$ and the Sol-2 residual boxes. A label specifies a coefficient tuple, a torsion translate and a target cell. The same grid can arise on different pencils or in several coefficient or target presentations, and the aggregate counts label ranges in the completed runs. The production reports and the audit logs record the exact counts relevant to each batch. The computations recovered the known Bremner grid repeatedly and yielded no new proper grid. [Ledger SL1 and BC32](../../LEDGER.md) · [Consolidated search account](../neon3/FIBRE-CLOSURE-REPORT.md) · [Bounded residual report](RESIDUAL-SEARCH.md)

For cross-family checks the independent referee regenerated selected signed fibre charts and rational maps from the surface equations, checked ranks, generators and saturation in the stated samples, and compared coefficient and target labels against production on the supplied origins and bases. The implementations use shared pencil exports and elliptic-curve libraries. The earlier literal samples matched ten pointed boxes, five rank-three boxes and two rank-four boxes. The ten literal Wave 9B-1 boxes matched all 70 point labels and 210 target labels, with zero new grids and zero unresolved limits. The production ledger counted three lower-dimensional searches as full rank-three boxes. Their two distinct models were independently certified at rank three and fully saturated. Both implementations completed the three full replacements at $B=10^3$ with zero new grids. All thirteen Batch 10 supplied pairs had independently verified rank two and saturation index one. Two sampled boxes were replayed in full at $B=10^4$. [Ledger BC32 and SL1](../../LEDGER.md) · [Initial comparison](NEON3-AUDIT.md) · [Batch 10 and Wave 9B-1 referee report](BATCH10-9B-REFEREE.md)

The fibre results cover the recorded parameter values, usable components and coefficient boxes. Missing rational origins, uncertified or incomplete generators, unsupported components, higher parameter heights and points outside the recorded coefficient boxes remain outside this claim, unless a separate arithmetic certificate decides that fibre. The centre intervals above come from the separate centre enumerations. [Ledger SL1 and BC32](../../LEDGER.md)
