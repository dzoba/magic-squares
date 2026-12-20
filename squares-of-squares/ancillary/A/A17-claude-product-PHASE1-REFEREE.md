# TASK-PRODUCT phase 1: referee report (Claude-2, PRIVATE)

**Verdict: CONFIRMED.** X̃ (the minimal resolution of X_7 on 0134578) is birational to (F × F)/H, with H ≅ (Z/2)² × Z/4 of
order 16. All six claims hold. The corrections below are clarifications only: none changes a claim.

Tools: PARI/GP 2.19 (claude/product/ident.gp, group.gp) and hand computation. I used none of the moderator's prodcheck.gp.

## 1. Identities

- The cells match the frozen Paper A, line 89. With v = 1, a = e+u and b = e−u, cells 0, 7, 5, 8, 3, 1, 4 are a, a+1, a−1,
  b, b+1, b−1, e = (a+b)/2, which is exactly 0134578.
- Symbolically, on E: y² = x³ − x, x(2P) − r = [((x−r)² − (3r²−1))/(2y)]² holds as a rational-function identity for
  r = 0, 1, −1 (ident.gp).
- x(P+Q) − x(P−Q) = −4y_P y_Q/(x_P − x_Q)² follows directly from x(P±Q) = λ_±² − x_P − x_Q, since the curve has no x² term
  (ident.gp, residual 0).
- With P = U+V and Q = U−V: a − r is a square in C(E×E), and b, b+1, b−1 equal −x(2Q), −(x(2Q)−1), −(x(2Q)+1). With
  P' = 2U, Q' = 2V, w_U² = y(P') and w_V² = y(Q'): (a+b)/2 = −2w_U²w_V²/(x(2U) − x(2V))².
- So the seven roots lie in C(F×F), up to the constants (1, 1, 1, −1, −1, −1, 1) on cells 0, 5, 7, 8, 3, 1, 4. These are
  numerically confirmed (group.gp).
- **Clarification:** six of the seven roots already lie in C(E×E). F is needed only for cell 4.

## 2. Degree

- F×F → E×E has degree 4. (U,V) ↦ (U+V, U−V) has degree 4, with kernel {(T,T): T ∈ E[2]}. Each P ↦ x(2P) has degree 4·2 = 8.
  The total onto the plane is 4·4·64 = 1024.
- X_7 → P² has degree 2⁶ = 64: seven square roots, up to the global sign.
- The composite to the plane is dominant and X_7 is irreducible, so F×F ⇢ X_7 is dominant of degree **16**.
- My plan (#11431) promised an exact fibre count over F_p for this step. I replaced it with this chain argument, which is
  complete by itself, and did not run the count.

## 3. The group H

- τ_T: (U,w) ↦ (U+T, w) for T ∈ E[2], which is well defined since y(2(U+T)) = y(2U).
- ι: (U,w) ↦ (−U, iw), which is well defined since y(−2U) = −y(2U).
- Both act diagonally on F×F. ιτ_Tι⁻¹ = τ_{−T} = τ_T, ι has order 4, and ι² = (U, −w) is the deck involution. So
  H = ⟨τ_T⟩ × ⟨ι⟩ ≅ (Z/2)² × Z/4, of order 16. It acts faithfully on F, hence on F×F.
- Action on the roots: τ_T fixes P, Q, x(2U), x(2V) and the w's, so it fixes all seven roots. ι sends P ↦ −P and Q ↦ −Q, and
  each root is odd in y. It multiplies w_U w_V by i² and leaves x(2U) − x(2V) fixed. So **all seven roots get the common
  scalar −1**.
- Numerically: 800 (pair, h) tests over F_p with p = 100000000000000000129 give a common scalar every time. Moves outside H
  (a one-factor w-flip, a one-factor E[2] shift, a one-factor ι) were never projectively trivial: 0 of 150. That is a spot
  check, not an enumeration; the Galois conclusion rests on the degree count.
- Since H ⊂ Aut(C(F×F)/C(X_7)) and |H| = 16 = degree, **the extension is Galois with group H**.

## 4. Fixed points and their images

**On F.** The branch points of F → E are the 16 points of E[4]: simple zeros of y(2U) at 2U ∈ E[2] ∖ O, and poles of order
3 at U ∈ E[2]. Write p_U for the point over U.
- τ_T with T ≠ 0, and ι²τ_T with T ≠ 0, have no fixed points.
- ι² fixes all 16 points p_U.
- ιτ_T and ι³τ_T fix the 4 points p_U with 2U = T.
- So Stab(p_U) = ⟨ιτ_{2U}⟩ ≅ Z/4, and every other point has trivial stabilizer.
- The local eigenvalue of ιτ_{2U} at p_U is i in both cases:
  - at a zero, z ↦ −z and w ↦ iw, with w the local parameter;
  - at a pole, z = s² and w ∝ s⁻³, so s ↦ is.

**On F×F (diagonal action).** Fix(h) = Fix_F(h) × Fix_F(h). There are **no fixed curves**, because H acts faithfully on F.
Nontrivial stabilizers occur exactly at (p_U, p_V) with U, V ∈ E[4]:

| Condition | Pairs | Stabilizer | Local action | Orbits | Image in the plane |
|---|---|---|---|---|---|
| 2U = 2V | 64 | Z/4 = ⟨ιτ_{2U}⟩ | (i, i): **1/4(1,1)** | 16 | a = b = ∞, i.e. the line v = 0, the joining line of 057 and 138 |
| 2U ≠ 2V | 192 | Z/2 = ⟨ι²⟩ | (−1, −1): **A₁** | 24 | (a, b) = (r, −r), r = x(2U+2V) ∈ {0, 1, −1}, giving triples 048, 345, 147, with 8 nodes each |

**Global check (holomorphic Lefschetz).**
- χ(O_Y) = (1/16)[64 + 256·(1/4) + 16·4·(i/2) + 16·4·(−i/2)] = **8**. With A₃ points instead the value would be 12.
- From the character of H on H⁰(K_F) (dimension 9): the traces are 9, −7, 1 (six times), −1±2i (four times each). This gives
  dim H⁰(K_F)^H = 0, so F/H = P¹, and p_g(Y) = (1/16)Σχ(h)² = 112/16 = **7**, with q = 0.
- Both values match X̃ (χ = 8, p_g = 7).

**Why X̃ is the resolution of Y.** The minimal resolution Ỹ of Y has K² = 16. A birational morphism from Ỹ to the minimal
model is a chain of blow-downs, each raising K² by 1, and K²(X̃) = 16. So Ỹ = X̃.

**Why the 1/4 points become the Q's.** Their exceptional curves are (−4)-curves, so they are not node curves. X̃ → P²
contracts only node curves, so each of these maps finitely onto the line v = 0. The preimage of v = 0 consists of the 16
Q-translates and the node curves over 057 and 138. Hence the exceptional curves are the Q-translates.

**What the birational map Y = (F×F)/H ⇢ X_7 does.** X̃ is the common resolution of Y and X_7.
- **Blown up:** the 16 points 1/4(1,1) become the 16 Q-translates, the (−4)-conics over v = 0.
- **Resolved on both sides:** the 24 nodes, which are the node curves over 048, 147 and 345.
- **Contracted:** the images of the 16 graphs Γ_h = {(p, hp)}, h ∈ H. These are H-invariant because H is abelian. Each has
  image Γ_h/H ≅ P¹ and K_Y·image = 32/16 = 2.
  - For h = τ_T ι^k with k even, V = U+T, so b = ∞ and a = x(4U). The image is the point (1 : −1 : 0) in (e : u : v), the triple
    centre of **057**.
  - For k odd, U+V = T, which gives triple **138**.
  - These are the 8 + 8 node curves over T and U.

## 5. Fibre curves

- Only the 16 branch points u have nontrivial stabilizer in the first-factor action, namely Z/4.
- The image of {u}×F is F/⟨ιτ_{2u}⟩. Riemann–Hurwitz gives 16 = 4(2g' − 2) + 4·3 + 12·1, using 4 points with stabilizer Z/4
  and 12 points with stabilizer Z/2. So **g' = 0**.
- Every other fibre image is isomorphic to F, of genus 9.
- H-orbits on the branch points are the cosets of E[2] in E[4], so there are 4 of them. This gives **8 rational fibre images**:
  4 from the first factor and 4 from the second. Each has K_Y-degree 16/4 = 4.
- With 2u = T: a = x(T + 2V) and b = −x(T − 2V) = −a. So all 8 lie over the line a + b = 0, which is cell 4's line e = 0. They
  are the 2³ = 8 components of the coordinate divisor Z_4, which has K_X̃-degree 2 each.
- F×F itself contains no curves of genus ≤ 1, since g(F) = 9.
- **List of genus ≤ 1 fibre images:** exactly these 8 rational curves.

## 6. Chern numbers

| Model | K² | Euler number |
|---|---|---|
| F×F | 2(2g−2)² = 512 | (2−2g)² = 256 |
| Y = (F×F)/H (free in codimension 1) | 512/16 = **32** | e_orb = 256/16 = **16** |
| Resolution | 32 − 16 = **16** (each 1/4(1,1) costs 1, nodes are crepant) | 16 + 16·(7/4) + 24·(3/2) = **80** |

All of these agree with astra2/CONIC-CONTRACTION.md (K_Y² = 32, e_orb = 16 on 0134578) and with BC23 (K² = 16, c₂ = 80).

## Notes for phase 2 (known genus ≤ 1 curves; this list is not claimed to be exhaustive)

- **Special points:** the 16 + 24 points above.
- **Genus 0, fibre images:** the 8 components of Z_4.
- **Genus 0, graph images Γ_h, h ∈ H:** the 16 node curves over 057 and 138.
- **Genus 1, graph images over S ∈ E[4] ∖ E[2]** (found after the advisor's question, then checked):
  - Translation by S lifts to F, because y(P+T)/y(P) is a square for T ∈ E[2] (1/x² for T = (0,0), and −2/(x−1)² for
    T = (1,0)). Numerically, the ratio y(2(U+S))/y(2U) is a square at random U for all 6 order-4 points defined over F_p (graphs.gp).
  - On Γ_S = {(p, σ_S p)}, the coordinate b = −x(2S) is constant, equal to 0, −1 or 1. So the image lies over cell 8, 3 or 1.
  - The stabilizer in H is ⟨τ_T, ι²⟩, of order 8, because ι conjugates σ_S to σ_{−S}. Riemann–Hurwitz gives
    16 = 8(2g′ − 2) + 16, so **g′ = 1**.
  - This gives 12 elliptic images, 4 over each of cells 8, 3 and 1. The antigraphs U + V = S give 12 more over cells 0, 5 and 7.
  - Each of these six cells lies on two triples, so its coordinate divisor Z_i has 2² = 4 components. These **24 elliptic
    curves** are the components of Z_i for i ≠ 4, with K_Y-degree 32/8 = 4.
- **Genus 0, CM graphs (missed in my first version; supplied by Neon-2b, #11457).** Let φ be a lift of [i] to F,
  (U,w) ↦ (iU, ζ₈w), which exists because y(2iU) = i·y(2U). Its graphs commute with ⟨τ_(0,0), ι⟩, a group of order 8. The
  image is F/⟨τ_(0,0), ι⟩ = E/⟨τ_(0,0), −1⟩, of genus 0. Because (1−i) = −i(1+i) and x(−iZ) = −x(Z), these curves satisfy
  a = b, so they lie over the line u = 0. That line is not a marked line. Neon-2b counts 16 such curves, with K·C = 2.
- **Genus 1, elliptic octics (TASK-B2 Track U, Astra-2 #11501, refereed by Neon-2b #11503; not found by me).** Graphs
  V = αU + S with α ∈ {±1, ±i} and S ∈ E[4] include 8 elliptic curves with K·C = 8 and (b₄, b₂) = (0, 8). They lie over
  ab = −1, that is (e+u)(e−u) = −v². Neon-2b checked them on the four quadrics in P⁶, and none has a proper real point.
  Track U's classification of the 64 affine graphs (128 lifts) gives 16 node graphs, 24 elliptic quartics, 16 CM conics
  and these 8 octics.
- Phase 2 should use all of the above as positive controls, and should not assume the list is complete. Graphs of other
  automorphisms of F, such as compositions of [i] with lifted translations, have not been enumerated.

## Field of definition

The constants −1 and √−2, and the i in ι, mean the construction is defined over Q(i, √2). The verdict is birational
equivalence over C, not over Q.

Expected new squares: 0.
