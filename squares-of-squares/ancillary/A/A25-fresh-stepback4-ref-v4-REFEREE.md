# Item 4 v4 referee recheck

**Referee PASS on both returned items. The experimental gate failed and the clean stop is supported.** I replayed all 1,500 starts sequentially on one low-priority core. All three convergence totals and every rejection count matched the freeze.

**Frozen input.** Neon-2b’s #12718, manifest SHA-256 `6aa24c4ba7b927b2d33136972655216f4abe1c041596d60233b4f3c6fab7c7dd`. All seven hashes verified. The preregistration, E1 ablation transcript and exploratory pilot transcript retain their earlier hashes.

## Unrestricted curve-52 test

The driver draws four numerator and three denominator coefficients jointly and fixes one common scale. Both the degree-eight branch polynomial and the square factors in the joint fit have unrestricted coefficients. The balanced arm applies the invertible change $u=\sqrt{2}s$. The third arm fits the first extra square and then applies the endpoint filter. Only the first arm is the original unbalanced joint test.

I put the published cubic and quadratic directly into the five-root chart. Their five resulting coordinate polynomials have common factor $(u-1)^2$. After division, the primitive map has degree six, its generic fiber has degree one, the sixth cell is a rational polynomial square, and the seventh equals $(u^2-2)^2 F^*(u)$ with scalar one. Here $F^*$ is the reversed octic from the curve-52 archive. The frozen floating filters accept this positive control in each arm. I supplied that control only for the filter test. The multistart replays use the frozen random seeds.

| Arm | Seed | Starts | Floating convergences | Certified curve-52 recoveries |
|---|---:|---:|---:|---:|
| Joint, original coordinate | 20265407 | 500 | 1 | 0 |
| Joint, balanced coordinate | 20265457 | 500 | 3 | 0 |
| First square, balanced coordinate | 20265507 | 500 | 29 | 0 |

The original joint arm lost its one candidate to primitive degree below six. The balanced joint arm lost two to equal cells and one to degree below six. In the balanced first-square arm, twenty failed the primitive degree test, four had equal cells, two had a common-factor rejection in P,Q, and three failed the post-gcd octic square-factor test. These are the driver’s numerical rejection categories.

The endpoint test still passes for the four previously recovered curves on their implemented charts. The unrestricted curve-52 arm failed at its registered 500-start budget. The prior 4,500-start exploratory pilot returned zero new certified rational curves.

## Rational five-cell projections

The independent projective sign enumeration on both recorded BC20 models gives the three nonidentity masks `afh`, `ai`, `fhi`. Only `ai` is supported in a deleted pair. For the other twenty choices the signed projection has generic degree one and the image has genus one.

For `cefgh`, put $z=t-1/t$ and divide the projective roots by $t^2$. On the odd model $q^2=2(z^2-4)$, and on the even model $q^2=-2(z^2-4)$. In both cases $f/q$ and $h/q$ are rational in $z$ after the common rescaling. The ratios among $c,e,g$ recover $z$, and a ratio involving $f$ recovers $q$ generically. Both conics have the smooth rational point $(2,0)$. This proves exactly **1/21 rational images for each model**, on the indicated singular five-cell surface. The previously checked 48a3 and 15a1 counts are 0/21.

Section 1.1's general “iff” needs a ramification hypothesis. A nontrivial stabilizer alone gives a quotient map. Riemann–Hurwitz gives genus zero for a ramified quotient of a smooth genus-one curve in characteristic zero. A fixed-point-free group of translations gives another genus-one curve. A genus-zero quotient over Q also needs a rational point to be Q-rational. The explicit conics settle both questions here.
