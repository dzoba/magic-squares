# Corner eight-square surface · Track P2

**Author finding.** The tested differentials give no new interval of forced vanishing in $0.4964\le M_6\le1.9504$. For the smooth cover with $K^2=256$ and $c_2=224$, the established asymptotic bound is $M_6<(16-\sqrt{133})/9$, whose endpoint rounds to 0.4964. At finite weight 14, a principal-part count improves the prior $1/7$ to $1/6$ for a fixed system, or $48/269$ if the system is chosen from the contact profile. [Smooth-cover computation](../../neon/REPORT-B-JETS.md)

## The finite-weight gain

For a strict transform $D$ let $y_E=(D\cdot E)/(H\cdot D)$ over the 96 exceptional curves. Their sum is $M_6$. Let $T$ be the sum of the 38 largest $y_E$. At weight 14 and twist $-H$, cancelling the leading pole costs at most 15 linear conditions per node. Cancelling the next pole costs at most 39 more. Starting with the established 2,928 sections leaves at least six for the chosen 38 nodes. They vanish on $D$ when $6M_6-T<1$. Since $T\ge 38M_6/96$, this gives the contact-dependent bound above. It falls below the pilot band and uses a dimension count. [Local proof](WEIGHT-14.md)

The two lines $u\pm v=3e$ each give 16 elliptic quartics with $M_6=1$, including the quadfield $E_8$ after interchanging $u,v$. All 32 lie outside this strict inequality. The explicit weight-nine bracket of two rational quartic tensors has pole orders $(4,3,4,4,4,3)$ and restricts nontrivially to every control. Pure polynomials in the tangent-line coordinates cannot compensate on balanced profiles anywhere in $0\le M_6\le2$. [Explicit forms, control values and Bézout proof](FORMS-AND-CONTROLS.md)

## Finite computations and the remaining gap

No descending symmetric differential of weights 1 through 24 and twist $-H$ has pole order at most two at every exceptional divisor. All 128 characters are excluded at each weight, 3,072 cases in total. Such a form would have extended confinement up to $M_6<1/2$. The complementary tests use twists $+H,+3H,+5H$ and require zeros of orders $1,2,3$, respectively, over all six centres. Their degree inequalities would cover $M_6>1$, $M_6>3/2$ and $M_6>5/3$. The positive-twist tests give zero in all 128 characters at every weight 1–10 and in both reflection eigenspaces of the selected character through weight 16. At weight 24, twist $+5H$ and order-three zeros are also excluded in all 128 characters. The selected character for the intermediate tests is $e$ in odd weights and $bcdfghi$ in even weights. The weight-four calculation with twist zero and pole cap two recovers the two-dimensional quartic pencil.

At weight 14 and twist $-H$, the two reflection eigenspaces of character $bcdfghi$ have a combined modular branch kernel of dimension 26. Its six principal-part flags require a sum of signed pole orders of at least 28, even for mixtures of the two signs. For balanced $x_q=M_6/6$, that leaves $M_6<3/14$ as a necessary condition for this character’s degree test. The numerical profile itself need not come from a curve. [Rank certificates](WEIGHT-14.md)

The finite-field exclusions use necessary linear equations over the prime 268435399. A full-rank minor excludes rational and complex solutions to that homogeneous system. Positive dimension modulo the prime alone supplies no section in characteristic zero. [Frame reduction and independent matrix specification](FRAME-CERTIFICATE.md)

The central anti-invariant jet spaces on the smooth cover, and other twists or patterns of unequal contact across general characters, remain outside these exclusions.
