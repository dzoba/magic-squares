# TASK-AG59B S1 report (Claude-2): Selmer sets, class maps and twist exports for CTL2-afh, CTL-IV-1, CTL2-bfg

**Gate result: PASS on all three curves.** On each curve, Stoll's Selmer set (his Steps 1-3) is exactly the image of the known points, with no unexplained class. The joint sieve against the lab's classes leaves only the pairs that come from known points.

| curve | Stoll classes = known points | lab classes covered | still open before S2/S3 (per the lab's RESULTS) |
|---|---|---|---|
| CTL2-afh | xiB (Bremner), xiT (trivial grid z = -41496) | xiB = -187/187 (QC-closed); xiT = -253/253 | **xiT** |
| CTL-IV-1 | xiB, xiT0 (z = 41496), xiT1 (z = 138600) | xiB = -3/3; xiT0 = -51/51; xiT1 = -93/93 (QC-closed); +-1581 in no class | **xiB and xiT0** |
| CTL2-bfg | xiB, xiT (z = -138600) | presentation a/e: xiB = -1326/1326, xiT = -1794/1794 (QC-closed); presentation c/h: xiB = 20995/41990, xiT = 50635/101270 | **xiB** |

So S2 should screen the xiT records of CTL2-afh, the xiB and xiT0 records of CTL-IV-1, and the xiB records of CTL2-bfg. The QC-closed classes need S4 (Astra) before any "C(Q) determined" statement.

Two points differ from the brief's table:
- **CTL-IV-1 naming.** The brief calls +-51 "the second trivial grid's" class. My computed labels put +-51 at z = 41496 (the lab's `trivial0`, my xiT0) and +-93 at z = 138600 (`trivial1`, my xiT1). These match the lab's KNOWN_POINTS. So the open trivial-grid class is xiT0, at z = 41496.
- **CTL2-bfg, presentation c/h.** The brief lists 50635/101270 as open. The joint sieve puts them in xiT, the same Stoll class as +-1794. They therefore close with the QC closure of +-1794, given S4, and are not S2 targets.

On CTL-IV-1, lab classes +-1581 (which the lab closed by rank 0) do not survive the joint sieve at good primes below 500. Given Stoll's theory, this is a second reason they are empty, but the lab's local tests are still an input to the candidate list (see Scope).

## Method

This reuses my AG59 code (`../ag59/s1lib.gp`, `s1run.gp`, `joint.gp`, `twist.gp`) unchanged. The new code is curve set-up and generic drivers:
- `model.gp`: the normal form derived from the lab's forms, and the lab's class function d;
- `curve.gp`: driver for S1 and the joint sieve;
- `exportg.gp`, `e2eg.gp`: generic versions of `../ag59/export.gp` and `e2e.gp`;
- `disjoint.gp`: the sieve rerun on a disjoint prime set.

Run everything from `ag59b/` with `/opt/homebrew/bin/gp -q <file>`. Total CPU is a few minutes on one core at nice 10.

**Model (independent of the advisors' kdeg.py).** I started from `bremner-curves-20261119/mixed.py` CURVES (forms e, u, v in (s, t)) and built the seven cells as mixed.py does: a = e+u, b = e-u-v, c = e+v, e, f = e+u-v, g = e-v, h = e+u+v. I grouped them into five classes, proportional by a positive rational square. Exactly one class is a pure multiple of s; it carries u5. The other four give a_k = q_k/p_k, and every p_k is in one square class, which puts Bremner at z = t/s = 0. Checks:
- the derived a_k equal the brief's table as a set, for all three curves;
- at every known z, all seven cells divided by the common p are rational squares.

| curve | a in Stoll order (Magma index 1..4) | lab class for index 1..5 |
|---|---|---|
| CTL2-afh | (2/289^2, 1/565^2, 1/425^2, 1/205^2) | b, c, e, g, afh |
| CTL-IV-1 | (1/373^2, -1/565^2, 2/23^2, 1/205^2) | a, c, f, g, beh |
| CTL2-bfg | (1/373^2, 2/565^2, 1/425^2, 2/527^2) | a, c, e, h, bfg |

Known points (u5 = 1): Bremner is u = (1,1,1,1,1).
- CTL2-afh: trivial grid u = (23/289, 527/565, 373/425, 23/205).
- CTL-IV-1: trivial0 u = (425/373, 527/565, 289/23, 289/205); trivial1 u = (527/373, 85/113, 527/23, 85/41).
- CTL2-bfg: trivial grid u = (23/373, 41/113, 41/85, 23/527).

**The lab's class d.** mixed.py defines d through a presentation x^2 = L_i/L_j, as the square class of D(x), where D is the lab's quadratic with two rational roots (the d = 1 form in `mixed_<curve>.jsonl`). In Stoll's coordinates, x = xB u_i/u_j and d = core(D(xB u_i, u_j)). At a prime p where one linear factor F of D vanishes, I use F F' = kappa u_m^2: this identity holds on the curve, and `model.gp` finds m and kappa automatically. Then class(F) = class(kappa F'). Control: d of each known point equals the lab's KNOWN_POINTS label in every presentation, both signs (a/e and c/h for CTL2-bfg).

**Controls.**
- **The generic driver on CTL-IV-0** (`ctl/ctl0.gp`) reproduces BC84's S1 exactly: dim H0/H1/Hq = 22/4/18, reduction at p = 43, xiB = 238/119, xiT = 287/574, 32 joint pairs.
- **The generic export on CTL-IV-0** (`ctl/ex_ctl0.gp`; run from `ag59b/`, it writes twists_CTL-IV-0.gp and TWISTS-CTL-IV-0.md into `ag59b/`, and I moved them to `ctl/`) reproduces `../ag59/twists_CTL-IV-0.gp` record for record: fields 1-14 identical in all 180 records, and identical lift counts.

## Results per curve

Ranks of E_1..E_5 are certified by ellrank (lower = upper). The span of the 2-torsion, torsion and generators has F2-dimension r + 2 on every E_i.

| curve | ranks E_1..E_5 | dim H0 / H1 / Hq | sieve: primes [p, #alive] until = known image | disjoint primes p >= 53 |
|---|---|---|---|---|
| CTL2-afh | 2, 2, 2, 2, 2 | 20 / 4 / 16 | [13, 2048], [19, 32], [29, 4], [37, 4], [43, 2] | [53, 2048], [59, 64], [61, 2] |
| CTL-IV-1 | 2, 2, 3, 3, 4 | 24 / 4 / 20 | [19, 32768], [29, 768], [37, 24], [43, 3] | [53, 32768], [59, 1024], [71, 24], [73, 4], ..., [89, 3] |
| CTL2-bfg | 2, 3, 2, 2, 2 | 21 / 4 / 17 | [11, 2048], [29, 128], [37, 4], [43, 4], [47, 2] | [53, 4096], [59, 128], [61, 4], [67, 2] |

**Joint sieve** (candidates: the lab's locally surviving classes x the surviving cosets, good p < 500). Survivors equal the known joint image on every curve and every presentation:
- CTL2-afh: 32 of 32;
- CTL-IV-1: 48 of 48;
- CTL2-bfg: 32 of 32 in a/e, and 32 of 32 in c/h.

**Twist export** (`twists_<curve>.gp`, `TWISTS-<curve>.md`). The record format is the same as `../ag59/twists_CTL-IV-0.gp`, except that known-point labels are now `<name>_<n>`: B_1, T_1, T0_1, T1_1 rather than B1, T1, where n is the sign vector of S1_signs(). There are 90 records per class; fields of degree < 4 are split into sub-curves. There are no l-check failures, and every record lifts its own class representative.

| curve | per class: records with deg K = 1 / 2 / 4 |
|---|---|
| CTL2-afh | 3 / 27 / 60 |
| CTL-IV-1 | 1 / 15 / 74 |
| CTL2-bfg | 2 / 28 / 60 |

**End-to-end check** (`e2e_<curve>.gp`, good p < 600 split in K, all F_p points and all 16 signs). Every p-adic point whose local delta matches a class representative lifts to every curve of that class:

| curve | records | min (sub-curve, split prime) pairs per record | class-matching tests | failures | non-matching points that fail to lift |
|---|---|---|---|---|---|
| CTL2-afh | 180 | 17 | 282,724 | 0 | 3,437,424 |
| CTL-IV-1 | 270 | 14 | 337,212 | 0 | 4,461,328 |
| CTL2-bfg | 180 | 14 | 235,532 | 0 | 3,036,176 |

The last column shows the test discriminates: points of other classes routinely fail to lift.

## Scope

- **Inputs.** The software here is PARI 2.19's ellrank certificates and arithmetic. Stoll's theory (AG59) gives that the Selmer set contains delta(C(Q)) and that every point of a class lifts to that class's F_{T,xi} for a suitable sign.
- **The lab's local tests.** These reduced the lab's classes to the candidate lists (afh 4, IV-1 8, bfg 4 in a/e and 4 in c/h). They are an input to the joint sieve, not recomputed. The Selmer-set statement itself does not depend on them.
- **What is not covered here.** Whether the open classes close is for S2 (rank screen) and S3 (Chabauty). Whether the QC-closed classes are certified is for S4.
