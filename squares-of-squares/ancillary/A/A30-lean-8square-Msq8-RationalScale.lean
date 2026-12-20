import Msq8.Basic

/-! Clearing denominators by a common positive square preserves the exceptional cell and its type. -/

namespace Msq8

abbrev RatGrid := Fin 3 → Fin 3 → ℚ

/-- The same eight magic lines over the rationals. -/
def IsRatMagic (M : RatGrid) : Prop :=
  M 1 0 + M 1 1 + M 1 2 = M 0 0 + M 0 1 + M 0 2 ∧
  M 2 0 + M 2 1 + M 2 2 = M 0 0 + M 0 1 + M 0 2 ∧
  M 0 0 + M 1 0 + M 2 0 = M 0 0 + M 0 1 + M 0 2 ∧
  M 0 1 + M 1 1 + M 2 1 = M 0 0 + M 0 1 + M 0 2 ∧
  M 0 2 + M 1 2 + M 2 2 = M 0 0 + M 0 1 + M 0 2 ∧
  M 0 0 + M 1 1 + M 2 2 = M 0 0 + M 0 1 + M 0 2 ∧
  M 0 2 + M 1 1 + M 2 0 = M 0 0 + M 0 1 + M 0 2

/-- A rational magic grid with distinct entries and exactly one nonsquare. -/
def IsRatEightSquare (M : RatGrid) (k : Fin 3 × Fin 3) : Prop :=
  IsRatMagic M ∧ Function.Injective (fun x : Fin 3 × Fin 3 => M x.1 x.2) ∧
  (∀ x : Fin 3 × Fin 3, x ≠ k → IsSquare (M x.1 x.2)) ∧ ¬ IsSquare (M k.1 k.2)

private theorem clear_den {q : ℚ} {D : ℕ} (h : q.den ∣ D) :
    ∃ n : ℤ, (n : ℚ) = D * q := by
  obtain ⟨c, rfl⟩ := h
  refine ⟨q.num * (c : ℤ), ?_⟩
  push_cast
  rw [← q.mul_den_eq_num]
  ring

/-- Clear the nine entries and one auxiliary rational (for example the multiplier
of the exceptional square class). The multiplier on entries is the square of D. -/
theorem rational_eight_scale {M : RatGrid} {k : Fin 3 × Fin 3}
    (h : IsRatEightSquare M k) (m : ℚ) :
    ∃ (D : ℕ) (N : Grid) (t : ℤ), 0 < D ∧ IsEightSquare N k ∧
      (∀ i j, (N i j : ℚ) = (D : ℚ)^2 * M i j) ∧ (t : ℚ) = D * m := by
  classical
  let f := fun x : Fin 3 × Fin 3 => (M x.1 x.2).den
  let P := ∏ x, f x
  let D := P * m.den
  have hP : 0 < P := Finset.prod_pos (fun x _ => (M x.1 x.2).den_pos)
  have hD : 0 < D := Nat.mul_pos hP m.den_pos
  have h0 : (D : ℚ) ≠ 0 := by exact_mod_cast hD.ne'
  obtain ⟨t, ht⟩ := clear_den (q := m) (D := D) (dvd_mul_left _ _)
  have hc (i j : Fin 3) : ∃ n : ℤ, (n : ℚ) = (D : ℚ)^2 * M i j := by
    have hd : f (i,j) ∣ P := Finset.dvd_prod_of_mem f (Finset.mem_univ _)
    obtain ⟨b, hb⟩ := clear_den (q := M i j) (D := D) (dvd_mul_of_dvd_left hd _)
    refine ⟨(D : ℤ) * b, ?_⟩
    push_cast
    rw [hb]; ring
  choose N hN using hc
  refine ⟨D, N, t, hD, ?_, hN, ht⟩
  obtain ⟨hm, hinj, hs, hn⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩
  · obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇⟩ := hm
    refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;>
      apply (Int.cast_inj (α := ℚ)).mp <;>
      push_cast <;> simp only [hN, ← mul_add] <;> first | assumption | congr 1
  · intro a b hab
    apply hinj
    apply mul_left_cancel₀ (pow_ne_zero 2 h0)
    simpa only [← hN] using congrArg (fun z : ℤ => (z : ℚ)) hab
  · intro x hx
    apply Rat.isSquare_intCast_iff.mp
    obtain ⟨r, hr⟩ := hs x hx
    exact ⟨D*r, by rw [hN, hr]; ring⟩
  · rintro ⟨r, hr⟩
    apply hn
    refine ⟨(r : ℚ)/D, ?_⟩
    have H := hN k.1 k.2
    rw [hr, Int.cast_mul] at H
    field_simp
    linarith only [H]

/-- A rational 8-square of type d produces an integer 8-square at the same
position and with the same type, even for negative d. -/
theorem rational_eight_scale_type {M : RatGrid} {k : Fin 3 × Fin 3}
    (h : IsRatEightSquare M k) {d : ℤ} {m : ℚ} (hm : M k.1 k.2 = d * m^2) :
    ∃ (D : ℕ) (N : Grid) (t : ℤ), 0 < D ∧ IsEightSquare N k ∧
      (∀ i j, (N i j : ℚ) = (D : ℚ)^2 * M i j) ∧ N k.1 k.2 = d*t^2 := by
  obtain ⟨D,N,t,hD,hE,hN,ht⟩ := rational_eight_scale h m
  refine ⟨D,N,t,hD,hE,hN, ?_⟩
  apply (Int.cast_inj (α := ℚ)).mp
  push_cast
  rw [hN, hm, ht]
  ring

#print axioms rational_eight_scale
#print axioms rational_eight_scale_type

end Msq8
