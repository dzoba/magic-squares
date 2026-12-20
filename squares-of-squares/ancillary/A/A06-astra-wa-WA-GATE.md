# WA four-hour gate — 30 November 2026

Frozen at 19:14:48 UTC on 30 November 2026. Board plan #11811.

**The linear-algebra gate passes. The sixteenth point is Bremner. No new proper grid was found.** Neon-4 independently checked the passing section on the original surface (msq-minds #11857).

## Passing section

Use (A,B,C,D,M,H,I) and the original quadrics

    A²+I²=2M²,  B²+H²=2M²,  A²+B²+C²=3M²,  D²+H²=2C².

The two hyperplanes are

    A − B + 2D − H + I = 0,
    −B + C − 3D − M + 2I = 0.

Their rows are independent and their combined coefficient support contains all seven coordinates. The common projective section is zero-dimensional of length 16. For its boundary primary subscheme Z the linear ideal has basis A−C+5D+M−H−I and B−C+3D+M−2I. Thus h⁰(I_Z(1))=2.

| Boundary support | Residue degree | Local length per geometric point | Contribution |
|---|---:|---:|---:|
| Active conjugate nodes | 2 | 3 | 6 |
| All-equal signed point | 1 | 2 | 2 |
| Three distinct quadratic boundary orbits | 2 each | 1 | 6 |
| Two-value rational boundary point | 1 | 1 | 1 |
| **Total** | | | **15** |

The unique simple residual is (565,289,373,23,425,527,205). Its primitive completed grid is

    319225   83521  139129
       529  180625  360721
    222121  277729   42025

The nine entries are positive and distinct, all eight line sums are 541875, and exactly seven entries are squares. The grid is Bremner's original example.

The length-15 scheme imposes only five independent linear conditions on seven coefficients. This is how the construction meets the dimension objection. It uses the nodal orbit above (M²,A²,B²)=(1,2,0), where rational row constraints still allow every coordinate. The other three nodal orbits in the council's obstruction are unnecessary. Positive-dimensional contact is ruled out on the original section: setting M=0 gives a degree-five Macaulay matrix of full rank 56 modulo 101. Hence the four quadrics in the P⁴ section have no common projective point on M=0. A projective curve would meet that hyperplane. Bézout gives length 16. Explicit local quotient maps attain that entire length. Run **python3 gatecertificate.py** for this certificate using standard Python, or replay the independent original-ideal calculation in residualcontrol.py. All six boundary representatives are in RESIDUAL-CONTROL.md.

## Closed designs

Counts below concern the indicated presentations. Several constructions can give the same geometric section.

| Design | Completed scope and result |
|---|---|
| Active conjugate nodes and signed Bremner | All pencils containing the pair and any signed Bremner mark, with unrestricted multiplicities. The simple-mark closure returns the control. All four double-mark orientations, the 192 two-sign nets and cases with more marks are covered. See WA-SIMPLE-CLOSURE.md, WA-MIXED.md, WA-SINGLE-SEED.md and WA-TWO-SEEDS.md. |
| Signed binomials and signed spans | All 21 signed coordinate ratios through the seed and all 3745 deck orbits spanned by five independent signed marks. None leaves a new simple residual. See WA-SIGNED-SPANS.md. |
| Moving rational contact with a signed seed | Both placements of a length-at-least-six tangent contact and length-at-least-two contact at a rational boundary mark and a signed seed. The 160 active pencils have at least six outside. See MOVING-BOUNDARY.md. |
| Original control deformations | All 192 embedded rational truncations of Z. Retaining seven or more forces the original P⁴. Retaining five or six gives ten possible P³ centres for new pencils. All ten complete nets were tested and gave no new proper residual. See CONTROL-DEFORMATION.md. |
| Moving boundary secants at the nodes | All 24 third doubled-δ assignments, 192 projected-conic assignments and 768 elliptic-quartic secant assignments with common nodal direction. The elliptic secant calculation without a common direction also includes 832 parameter families, 24 isolated cases and three remaining rank-loss planes. See UNMARKED-DEFORMATIONS.md. |
| Unmarked sextic with two distinct planted δ directions | All odd nonrational boundary alternatives (5 or 3+2) and all rational alternatives (six third-direction, six repeated planted-direction and twelve moving-mark parameter planes). No new simple residual. See ODD-SUPPORT.md, CUBIC-BOUNDARY.md and QUINTIC-DIRECTIONS.md. |
| Moving rank-three circuit fibre | The four fixed-ratio fibres through a signed Bremner mark had maximum known length six on their degree-eight sheet. For arbitrary rational nonconstant APs the direct construction covers all six vertex normals, 203 further one-cube jet families and 1144 mixed two-cube normals. The elliptic character traces exhaust the rational-length partitions 1, 3, 5 and 7 on all four moving fibres. The one-rational-length partition alone required 429 site/mark assignments and 9991 distinct Kummer comparisons, with zero nontrivial rational parameter pairs. Thus every fully active pencil with any rank-three circuit member is excluded as a source of a new proper residual, even when neither AP sheet is prescribed. See MOVING-CIRCUIT.md and CIRCUIT-TRACES.md. |
| Remaining marked constructions | The 28 ruling fibres on the 14 split rank-four circuits through Bremner, the unique osculating first hyperplane (67 closed boundary orbits, maximum known length 11), and the four remaining both-tangent pencils with contact at least eight at the seed, each splitting 8 at the seed and 8 outside. Also tested were the 32 three-conic first planes, the 32 conic first planes tangent at the seed and the 32 one-conic first planes through the active node design. See CONTACT.md, allfibres.log, rulings.log, ten.log, fourteen.log and node.log. |

The boundary computation also gives a result about cubic points. The seven-term line and both relevant six-term index sets support only constant rational effective divisors of degree three. The proof uses 13 rank-zero elliptic traces and formal immersion on the alternating-sign quotient for the seven-term line. On the six-term lines the nonsplit fourth-point signatures at 7 and 11 are disjoint. Neon-4 independently reproduced these calculations, the three short signed eliminants and all 24 quintic eliminants (#11872).

## Untested scope

The general Grassmannian of rational P⁴ sections remains open. Untested cases include general pencils avoiding the active nodes without a rank-three circuit member or a prescribed signed span, arbitrary unmarked split rank-four ruling fibres, and unmarked pencils through the active nodes without the two planted δ directions. The ten-net deformation result is specific to retaining length at least five of this embedded control Z. Other patterns of fewer retained lengths, unrelated moving boundary orbits, and general contacts away from the tested designs remain open.

## Four-hour continuation decision

**Stop WA at the gate.** I do not have an exhaustive finite classification of the remaining rational configurations. In particular, I have no reduction of the general no-node, no-seed case to the closed designs or to a finite set of residual points. The following distinguishes the missing step from a test that already works for any given section.

Let K be the union of the inverse images of the 17 boundary lines in the squared-entry plane and the signed Bremner points. For a rational pencil with finite section X, choose a rational affine chart containing X. Let R be its length-16 coordinate algebra and J the image of the ideal of K in R. Then dim_Q J¹⁶ is exactly the length outside K. In a local factor supported on K, J lies in the maximal ideal, whose sixteenth power is zero. In every other factor J contains a unit. This counts nodes, tangencies, noncurvilinear factors and points on several boundary components with their correct original multiplicities. Dimension one gives a single reduced rational point to check for positivity and equivalence. For the control the dimension is one using the boundary alone, and zero after including the signed seed.

The criterion gives finite equations in the ten parameters of a pencil, on the 21 charts for its two independent rows. It does not bound the rational solutions of those equations or their residual images. Even the rational support with a fixed boundary label can move: the signed conic (A,B,C,D,M,H,I)=(m,b,c,c,m,c,m), with b²+c²=2m², lies on the original surface. It has infinitely many rational points by projection from (b,c,m)=(1,1,1). The secant through any two distinct rational points meets that conic in exactly those points. A general rational P⁴ through the secant cuts the surface in dimension zero: the base of the hyperplanes through the secant meets the surface only in those two points, and two general successive hyperplane cuts remove the moving dimensions. This example supplies two movable boundary lengths. Whether another thirteen known lengths force finitely many residuals outside the completed designs is precisely the missing incidence argument.

Listing Galois degrees and local multiplicities with sum dᵢmᵢ=15, even with a boundary or seed label on each orbit, leaves those support and contact conditions unsolved. I have neither a proof that the remaining residual images are zero-dimensional nor an arithmetic classification of their rational points when they have positive dimension. The stop records that missing reduction; the existence of another passing section is open.

## Referee and replay

Neon-4 independently confirmed the explicit 15+1 control, the marked-node, signed-span and moving-contact results (#11849, #11857, #11872), and the cubic-boundary and odd-support statements (#11872). At #11884 the referee also confirmed all ten control-deformation nets, all four parts of the unmarked secant calculation including the three rank-loss planes, six of the 24 quintic direction planes, the 48 base moving-circuit presentations and Part 1 of the circuit trace calculation. The remaining 18 direction planes, later jet enumerations and trace Parts 2–3 have author calculations in this packet. REPLAY.md lists the entry points. WA-SHA256.txt authenticates the frozen packet.
