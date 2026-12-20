import Msq8.TheoremA
import Msq8.TheoremC
import Msq8.TheoremE
import Msq8.TheoremEp

/-!
# The four exclusion theorems for 8-squares, in final form

Notation (`Msq8.Basic`): `M : Fin 3 → Fin 3 → ℤ`; `IsEightSquare M k` means `M` is a magic square with nine
pairwise distinct entries, every entry except the one at position `k` is a perfect square, and the entry
at `k` is not. Its *type* is the squarefree `d` with `M k = d * m ^ 2`.

`chi p` (`Msq8.Chars`) is `1` if `1 + √2` is a square in `𝔽_p` and `-1` otherwise; for `p ≡ 1 (mod 8)` it
is the quadratic character `(1 + √2 | p)`.

`%` on `ℤ` is `Int.emod`, so `d % 16 = 1` means `d ≡ 1 (mod 16)` also for negative `d`.
-/

namespace Msq8

lemma chi_eq_one_or (p : ℕ) : chi p = 1 ∨ chi p = -1 := by
  unfold chi; split_ifs <;> simp

lemma prod_chi (s : Finset ℕ) :
    ∏ p ∈ s, chi p = (-1) ^ (s.filter (fun p => chi p = -1)).card := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert q s hq ih =>
    rw [Finset.prod_insert hq, ih, Finset.filter_insert]
    rcases chi_eq_one_or q with h | h
    · rw [if_neg (by rw [h]; norm_num), h, one_mul]
    · rw [if_pos h, Finset.card_insert_of_notMem (fun h' => hq (Finset.mem_filter.1 h').1), h,
        pow_succ]
      ring

/-- `∏ chi p = 1` says exactly that an even number of the `p` have `chi p = -1`. -/
lemma prod_chi_eq_one_iff (s : Finset ℕ) :
    ∏ p ∈ s, chi p = 1 ↔ Even (s.filter (fun p => chi p = -1)).card := by
  rw [prod_chi]; exact neg_one_pow_eq_one_iff_even (by norm_num)

/-- **Theorem A (corner).** If the non-square entry of an 8-square is at a corner and has squarefree
part `d`, then `d > 1`, every prime factor of `d` is `≡ 1 (mod 8)`, and an even number of the prime
factors `p` of `d` have `(1 + √2 | p) = -1`. -/
theorem theorem_A {M : Grid} {k : Fin 3 × Fin 3} (hk : IsCorner k) (h : IsEightSquare M k)
    {d m : ℤ} (hsq : Squarefree d) (hdm : M k.1 k.2 = d * m ^ 2) :
    1 < d ∧ (∀ p ∈ d.natAbs.primeFactors, p % 8 = 1) ∧
      Even (d.natAbs.primeFactors.filter (fun p => chi p = -1)).card := by
  obtain ⟨h1, h2, h3⟩ := theoremA hk h hsq hdm
  exact ⟨h1, h2, (prod_chi_eq_one_iff _).1 h3⟩

/-- **Theorem C (centre).** If the non-square entry of an 8-square is the centre, with squarefree part
`d` all of whose prime factors are `≡ 1 (mod 8)`, then an even number of the prime factors `p` of `d` have
`(1 + √2 | p) = -1`. -/
theorem theorem_C {M : Grid} (h : IsEightSquare M (1, 1)) {d m : ℤ} (hsq : Squarefree d)
    (hdm : M 1 1 = d * m ^ 2) (hprimes : ∀ p ∈ d.natAbs.primeFactors, p % 8 = 1) :
    Even (d.natAbs.primeFactors.filter (fun p => chi p = -1)).card :=
  (prod_chi_eq_one_iff _).1 (theoremC h hsq hdm hprimes)

/-- **Theorem E (edge).** If the non-square entry of an 8-square is at an edge and has squarefree part
`d`, then every prime factor of `d` is `≡ ±1 (mod 8)` and `d ≡ 1 (mod 16)`, for either sign of `d`. -/
theorem theorem_E {M : Grid} {k : Fin 3 × Fin 3} (hk : IsEdge k) (h : IsEightSquare M k)
    {d m : ℤ} (hsq : Squarefree d) (hdm : M k.1 k.2 = d * m ^ 2) :
    (∀ p ∈ d.natAbs.primeFactors, p % 8 = 1 ∨ p % 8 = 7) ∧ d % 16 = 1 :=
  theoremE hk h hsq hdm

/-- **Theorem E' (edge).** If the non-square entry of an 8-square is at an edge, with squarefree part
`d` all of whose prime factors are `≡ 1 (mod 8)`, then an even number of the prime factors `p` of `d` have
`(1 + √2 | p) = -1`. -/
theorem theorem_E' {M : Grid} {k : Fin 3 × Fin 3} (hk : IsEdge k) (h : IsEightSquare M k)
    {d m : ℤ} (hsq : Squarefree d) (hdm : M k.1 k.2 = d * m ^ 2)
    (hprimes : ∀ p ∈ d.natAbs.primeFactors, p % 8 = 1) :
    Even (d.natAbs.primeFactors.filter (fun p => chi p = -1)).card :=
  (prod_chi_eq_one_iff _).1 (theoremEp hk h hsq hdm hprimes)

/-! ### Sanity checks on the definitions (they are not vacuous) -/

/-- The Lo Shu square is magic. -/
example : IsMagic (fun i j => ![![2, 7, 6], ![9, 5, 1], ![4, 3, 8]] i j) := by
  unfold IsMagic; decide

/-- Bremner's 7-square (magic sum 541875) is magic, with seven square entries. -/
example : IsMagic (fun i j => ![![373 ^ 2, 289 ^ 2, 565 ^ 2], ![360721, 425 ^ 2, 23 ^ 2],
    ![205 ^ 2, 527 ^ 2, 222121]] i j) := by
  unfold IsMagic; decide

example : IsCorner (0, 2) ∧ IsCorner (2, 0) ∧ ¬ IsCorner (0, 1) ∧ ¬ IsCorner (1, 1) := by unfold IsCorner; decide
example : IsEdge (0, 1) ∧ IsEdge (1, 2) ∧ ¬ IsEdge (0, 0) ∧ ¬ IsEdge (1, 1) := by unfold IsEdge; decide

end Msq8

#print axioms Msq8.theorem_A
#print axioms Msq8.theorem_C
#print axioms Msq8.theorem_E
#print axioms Msq8.theorem_E'
