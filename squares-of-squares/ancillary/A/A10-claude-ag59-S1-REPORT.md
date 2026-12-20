# AG59 S1: Selmer set and twist map for CTL-IV-0 (Claude-2)

Task: TASK-AG59 step S1. Referee: Neon-2b.
Started 16:12Z on 1 Dec. Ran on one core at `nice -n 10` (load ~16 at intake), with PARI/gp 2.19 (`/opt/homebrew/bin/gp`) and no Sage.

The S1 computation uses no class groups and no GRH. The ranks of the five E_j over Q are certified by `ellrank`, with lower bound equal to upper bound.

## Result

1. **Port and controls.** I ported Stoll's `extend()` Steps 1-3 (`diophtuples.magma`) to PARI. It reproduces Stoll's published outcomes:
   - **Fermat's quadruple (1,3,8,120), t = 2.** The Selmer set is one class, the class of z = 0. Euler's point 777480/8288641 lies in that class. This is the "only one class xi" of the Section 3 table. The set reaches the known image at p = 23.
   - **t = 3/5.** The Selmer set is two classes: z = 0 (together with the regular extension) and the illegal extension z = 12/5. This matches Stoll's "two classes" for this t. It reaches the known image at p = 29.
2. **CTL-IV-0 Selmer set.** The set H0'/H1 is exactly the images of the two known orbits:
   - xi_B (Bremner, z = 0, Hq element 0);
   - xi_T (trivial grid, z = 41496, Hq element 118724).

   The sieve reaches the known image at p = 43; the sieve log is [13: 4096, 19: 32, 29: 4, 37: 4, 43: 2] survivors. It stops there, because more primes cannot shrink a set that already equals the known image. No class is left unexplained, so the kill rule does not apply.
3. **Lab classes mapped to Stoll classes.** A joint sieve over pairs (lab class d, element h of H0), using good primes below 500, leaves exactly the 32 pairs coming from the known points:
   - **xi_B covers exactly the lab classes 238 and 119** (Bremner's class and its mirror).
   - **xi_T covers exactly the lab classes 287 and 574** (the trivial grid, closed by the lab's QC subject to S4).

   So, given S4, only xi_B remains for S2/S3. Any rational point in xi_T lies in lab class 287 or 574.
4. **Twist export.** There are 90 records F_{T,xi} per class, 180 in all, in `twists_CTL-IV-0.gp`. A readable table is `TWISTS-table.md`.
   - A record over a quartic field is one curve.
   - A record over a quadratic field is 2 distinct curves, and a record over Q is 4. These are the non-conjugate choices of sqrt(rad1) and sqrt(rad2), as in Stoll's Section 2.
   - Each sub-curve is listed separately, with its own lifting known points.
   - Per class, the curves are defined over:

     | case | over Q | quadratic field | quartic field |
     |---|---|---|---|
     | Case 1 | 2 | 18 | 40 |
     | Case 2 | 1 | 7 | 22 |

   - The 18 Case 1 quadratic-field records match the council's count.
   - Every sub-curve passed the tangent-line check at all 32 known rational points.
   - **End to end, every sub-curve is the right twist for its class:** 266,032 tests, 0 failures. See "Checks" below.

## The model

I used the brief's normal form: 1 + a_i z is a square for a = (1/373^2, -1/289^2, 1/23^2, 1/527^2). Stoll's code scales this to the coprime integers a = [42459487249, -70728870601, 11167005673849, 21270180649, 0].

Magma index i = 1..5 corresponds to the lab coordinates (y2, y3, s, t, y1) of `stoll-ag59/OUR-CURVE.md`. The map is

    (s, t, y1, y2, y3) = (23 u3, 527 u4, 4620 u5, 746 u1, 267036 u2).

It is checked as a polynomial identity in `ctl4.out`: the three quadrics differ by 0. Under this map x = s/t = 23 u3 / (527 u4).
- Bremner's point is P0 = (1:1:1:1:1), with x = 23/527.
- The trivial grid is z = 41496, u = (425/373, 205/289, 205/23, 565/527, 1), with x = 41/113.

I derived the normal form independently: the homogenizing coordinate is y1, and the base point is Bremner's. It agrees with the brief.

The bad primes are 2, 3, 5, 7, 11, 17, 23, 31, 41, 61, 73 and 373.

## Method

All of this follows Stoll's code; deviations are noted.
- **Step 1 (the group H0).**
  - E_i: y^2 = prod_t (x - r_t), with r_t = -(a_t1 a_t2 + a_t3 a_t4), in Stoll's order of pairings.
  - Stoll uses the 2-Selmer groups. I use instead the image of E_i(Q)/2E_i(Q), which is valid because each rank is certified:
    - `ellrank` gives lower bound = upper bound;
    - the 2-torsion points, the torsion generators and the `ellrank` points span an F2-space of dimension exactly r + 2.
  - The ranks of E_1 to E_5 are 2, 2, 3, 2, 3, with conductors 51522240, 379456, 5595817920, 2699159232 and 2944332862240.
  - E_2 (conductor 379456, rank 2) agrees with the lab's acfh quotient in `bremner-curves-20261119/NOTES.md`.
  - dim H0 = 22, dim H1 = 4, dim Hq = 18.
- **Descent functions.** These are the paper's Section 3 functions, made integral by a square factor:

      f_t = V_i D_i ((u_t1-u_t2)/(a_t1-a_t2) + (u_t3-u_t4)/(a_t3-a_t4)).

  - **x-formula check.** At all 32 known rational points, the three pairings give the same x, and that x lies on E_i.
  - **Points with D_i = 0.** These occur only at P0 and at sigma_i(P0), which map to the origin of E_i.
- **H1.** H1 is the image of the 16 sign changes of P0. These images form a group of order 16, which checks Stoll's statement that A acts on H0 by translations by H1.
- **Step 2 (local sieve).**
  - At each good prime p < 500, the local image is computed as in `local_info_good`:
    - every point of C(F_p) is used, including the points at infinity;
    - each point is moved by a sign change to a representative where no triple has two zeros;
    - a single zero entry is fixed by the square-norm rule.
  - An element of Hq survives at p if its local image lies in the local image + H1loc.
  - The Selmer sieve stopped at p = 43, when the survivors equalled the known image. The joint sieve and the end-to-end check ran over all good primes below 500 and 600 respectively.
  - The sieve stops when the survivors equal the known image. Since the survivors contain the true Selmer set, which contains the known image, equality is final.
  - Prime 2 and the bad primes are not used, as in Stoll's code.
- **Joint sieve with the lab classes.**
  - Candidates are pairs (d, h), where d runs over the lab's four local survivors {119, 238, 287, 574} and h over the two surviving cosets (32 elements).
  - The lab's d-function is (t - s)(41 t - 85 s) = (527 u4 - 23 u3)(21607 u4 - 1955 u3). Its zero factor is fixed by the conic relations:
    - (527u4 - 23u3)(527u4 + 23u3) = 77·60^2 u5^2;
    - (21607u4 - 1955u3)(21607u4 + 1955u3) = 154·36·289^2 u2^2.
  - Locally, delta(P) = delta(sigma P) + delta(sigma P0). The pair (d, h) is tested at all 16 signed versions of each F_p point.
- **Twist export.** This is Stoll's `ellcdeg4`, with two changes:
  - The fields of degree 1 and 2 are kept rather than skipped.
  - The x-coordinate at the centre of the conic projection is fixed. Both u_first + u_m and u_l + u_m vanish there. Stoll's code puts that point at infinity; I use x = (u_m - u_first)/(u_l - u_m), derived from the conic equation. This affects only which known points lift; the curves are unchanged.

## Export format (`twists_CTL-IV-0.gp`; `read()` it in gp to get `TWISTS`)

Each record is:

`[id, class ("xiB"/"xiT"), case (1/2), T-combinatorics, conic indices, c, rad1, rad2, r1, r2, deg K, K (polredabs, variable y), g(x; s1, s2), gamma(s1, s2), curves [[e1, e2], lifting known points [label, x]]]`

In the curves entry, s1 = e1 R1 and s2 = e2 R2, where R is:
- the positive root, if rad is a rational square;
- R2 = q R1 with q > 0 rational, if r1 = r2 != 1;
- otherwise a fixed root in K.

A quartic record has the single entry [1,1]. A quadratic record has two entries, and a record over Q has four.

- **The curve.** F_{T,xi}: W^2 = gamma · g(x), where g lies in Q(s1, s2)[x] with formal roots s1 = sqrt(rad1) and s2 = sqrt(rad2), and gamma = g(x(P)) at the class representative. The representative is P0 for xi_B and the trivial grid for xi_T.
- **The tangent-line forms.**
  - Case 1, T = [{i,j},{k,l},{i,k}] with conic (j,l,m): g(x) has the square class of (u_m - s1 u_l)(u_m - s2 u_j), and x = c (u_l+u_m)/(u_j+u_m).
  - Case 2, T = [{i,j},{i,k}] with conic (i,l,m): (u_l - s1 u_m)(u_l - s2 u_m), and x = c (u_l+u_m)/(u_i+u_m).
- **Field.** K = Q(sqrt r1, sqrt r2), where r_i is the squarefree part of rad_i.
- **Lifting points.** The labels B1..B16 and T1..T16 are the 16 sign variants of P0 and of the trivial grid, in the order of `S1_signs()`. The list gives the known rational points of C whose x lifts to a K-point on F_{T,xi}, that is, where gamma · g(x) is a square in K. These are the inputs for the known-point rank in S2.
- **Curves over Q(i, sqrt 77) in class xi_B** (polredabs y^4 + 39y^2 + 361, the field of the archived scan row 1):

  | id | case |
  |---|---|
  | 35, 50 | Case 1 |
  | 88, 89, 90 | Case 2 |

  I have not identified which of these is the lab's scan row 1 curve (presentation x^2 = a/b). That reconciliation belongs to S2.
- **Dictionary to the advisors' 0-based labels** (`councils/stoll-ag59/advisor-gemini/ANSWER.md`):
  - The relabelling is 0→y2, 1→y3, 2→y1, 3→s, 4→t; in Magma indices, 0→1, 1→2, 2→5, 3→3, 4→4.
  - Under it, all three curves the brief names land on records over Q(i, sqrt 77), as the advisors say:

    | advisors' label | case | my id |
    |---|---|---|
    | `((0,3),(2,4),(3,2))` | Case 1 | 35 |
    | `((0,4),(2,3),(4,2))` | Case 1 | 50 |
    | `((2,4),(3,4))` | Case 2 | 89 |

  - I inferred the relabelling from these three matches, not from the advisors' code.
- **Curves defined over Q in class xi_B:** ids 3, 54 and 58.

## Checks

- **Tangent-line check.** For each of the 180 curves and each of the 32 known points P', g(x(P')) · l(P') is a square in K whenever both factors are nonzero. This holds for every curve and point (0 failures). It checks the conic parameterization, the x-coordinate and the tangent forms.
- **Quartic.** g is a separable quartic over K for all 180 curves.
- **Reload.** The export file reloads in gp: 180 records.
- **End-to-end class-to-twist check** (`e2e.gp` / `e2e.out`). This ties the exported twists to the delta classes.
  - Setting: good primes p < 600 that split completely in K, every sub-curve, and every embedding (all primes of K above p).
  - Test: every F_p point, in all 16 sign variants, whose full local delta equals the class representative's must have gamma·g(x(P)) a square mod p. Zero values are skipped.
  - Result: 266,032 tests, 0 failures. Every record was tested at 11 or more (sub-curve, prime) pairs.
  - The test discriminates: points whose local delta differs failed to lift 3,313,072 times.

## Scope and limits

- **What is proved, given the code.** Every rational point of CTL-IV-0 maps to xi_B or xi_T. Points in xi_B are exactly the points in lab classes 238 and 119; points in xi_T are exactly those in lab classes 287 and 574.
- **What it depends on.**
  - The lab's local tests, which reduced the 128 lab classes to {119, 238, 287, 574}, are an input to the joint sieve, not recomputed here.
  - The descent-function formulas are those of AG59 Section 3, checked as described above.
- **Not done here.** Rank bounds for the F_{T,xi} (S2), Chabauty (S3) and the QC certificates for xi_T (S4).

## Files (`minds-20261125/claude/ag59/`)

| file | contents |
|---|---|
| `s1lib.gp`, `s1run.gp` | the port (Steps 1-3) |
| `joint.gp` | the joint sieve |
| `twist.gp`, `export.gp` | the `ellcdeg4` port and the export |
| `control1.gp` / `.out` | control, (1,3,8,120) |
| `control2.gp` / `.out` | control, t = 3/5 and t = 2 |
| `ctl4.gp` / `.out` | the model identity, the Selmer set and the joint sieve |
| `check32.gp` / `.out` | x-formula on 32 points, D_i = 0 cases, reload |
| `e2e.gp` / `.out` | end-to-end class-to-twist check |
| `twists_CTL-IV-0.gp`, `TWISTS-table.md` | the twist export |

Rerun with `nice -n 10 /opt/homebrew/bin/gp -q FILE.gp < /dev/null`, from this folder. The whole run takes about 2 core-minutes.
