import Msq8.Chars

/-! The Barrucand–Cohn representation criterion for primes congruent to one modulo eight. -/

namespace Msq8

private lemma nat_norm_cast (a : ℤ) (p : ℕ) :
    (a.natAbs : ZMod p)^2 = (a : ZMod p)^2 := by
  exact_mod_cast congrArg (fun n : ℤ => (n : ZMod p)) (Int.natAbs_sq a)

/-- A collision of two points in a box of side floor(sqrt p)+1 gives a
positive norm at most 3 floor(sqrt p)². A norm of 2p can be halved. -/
private lemma norm_rep {p : ℕ} [hp : Fact p.Prime] (r : ZMod p) (hr : r^2 = -2) :
    ∃ a b : ℕ, p = a^2 + 2*b^2 := by
  let B := Fin (p.sqrt+1)
  let f (t : B × B) : ZMod p := (t.1.val : ZMod p) + r * t.2.val
  obtain ⟨v,w,hne,heq⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by
    simpa [B] using Nat.lt_succ_sqrt p)
  let x : ℤ := (v.1.val : ℤ) - w.1.val
  let y : ℤ := (v.2.val : ℤ) - w.2.val
  have hz : (x : ZMod p) + r * (y : ZMod p) = 0 := by
    dsimp [f] at heq
    dsimp [x,y]; push_cast; linear_combination heq
  have hd : p ∣ x.natAbs^2 + 2*y.natAbs^2 := by
    apply (ZMod.natCast_eq_zero_iff _ _).mp
    push_cast
    rw [nat_norm_cast, nat_norm_cast]
    linear_combination ((x : ZMod p) - r * (y : ZMod p)) * hz + (y : ZMod p)^2 * hr
  have hpos : 0 < x.natAbs^2 + 2*y.natAbs^2 := by
    by_contra! h
    have hx : x = 0 := by by_contra H; have := Int.natAbs_pos.mpr H; nlinarith
    have hy : y = 0 := by by_contra H; have := Int.natAbs_pos.mpr H; nlinarith
    apply hne
    apply Prod.ext <;> apply Fin.ext <;> dsimp [x,y] at hx hy <;> omega
  have bound (i j : B) : ((i.val : ℤ)-j.val).natAbs ≤ p.sqrt := by
    have := i.isLt; have := j.isLt
    dsimp [B] at *; omega
  have hs := Nat.sqrt_le' p
  have hstrict : p.sqrt^2 < p := by
    by_contra! h
    have e : p = p.sqrt*p.sqrt := by nlinarith
    exact hp.out.not_isSquare ⟨_,e⟩
  have hx := Nat.pow_le_pow_left (bound v.1 w.1) 2
  have hy := Nat.pow_le_pow_left (bound v.2 w.2) 2
  change x.natAbs^2 ≤ p.sqrt^2 at hx
  change y.natAbs^2 ≤ p.sqrt^2 at hy
  obtain ⟨k,hk⟩ := hd
  have hsmall : k < 3 := by
    by_contra! h
    have := Nat.mul_le_mul_left p h
    omega
  interval_cases k
  · simp only [Nat.mul_zero] at hk; omega
  · exact ⟨_,_,by simpa using hk.symm⟩
  · have heven : 2 ∣ x.natAbs^2 := by omega
    obtain ⟨c,hc⟩ := Nat.prime_two.dvd_of_dvd_pow heven
    refine ⟨y.natAbs,c,?_⟩
    rw [hc] at hk; nlinarith

section Character
variable {p : ℕ} [hp : Fact p.Prime]
local notation "χ" => quadraticChar (ZMod p)

private lemma eighth_char (h : p % 8 = 1) {u : ZMod p} (hu : u^4 = -1) :
    χ u = if p % 16 = 1 then 1 else -1 := by
  have h0 : u ≠ 0 := by rintro rfl; simp at hu
  have h8 : u^8 = 1 := by rw [show u^8=(u^4)^2 by ring, hu]; norm_num
  split_ifs with hm
  · rw [quadraticChar_one_iff_isSquare h0, ZMod.euler_criterion p h0,
        show p/2 = 8*(p/16) by omega, pow_mul, h8, one_pow]
  · rw [quadraticChar_neg_one_iff_not_isSquare, ZMod.euler_criterion p h0,
        show p/2 = 8*(p/16)+4 by omega, pow_add, pow_mul, h8, one_pow, one_mul, hu]
    intro e; exact two_ne_zero' (p_ne_two_of_mod8 (Or.inl h)) (by linear_combination -e)

/-- The ratio of a root of −2 to 1+i has fourth power −1. -/
private lemma root_char (h : p % 8 = 1) {r : ZMod p} (hr : r^2 = -2) :
    χ r = (if p%16=1 then 1 else -1) * chi p := by
  have h2 := two_ne_zero' (p_ne_two_of_mod8 (Or.inl h))
  obtain ⟨i,hi⟩ := (ZMod.exists_sq_eq_neg_one_iff (p := p)).2 (by omega : p%4≠3)
  have hi' : i^2 = -1 := by linear_combination -hi
  have hn : 1+i ≠ 0 := by
    intro e
    have : (2 : ZMod p) = 0 := by linear_combination hi' - (i-1)*e
    exact h2 this
  let u := r / (1+i)
  have hu : u^2 = i := by
    dsimp [u]; rw [div_pow, div_eq_iff (pow_ne_zero 2 hn)]
    linear_combination hr - (i+2)*hi'
  have hu4 : u^4 = -1 := by rw [show u^4=(u^2)^2 by ring,hu,hi']
  have hs : (r*i)^2 = 2 := by rw [mul_pow,hi',hr]; ring
  have hc := qc_one_add_i h hi' hs
  rw [qc_one_add_sqrt2 h hs] at hc
  calc
    χ r = χ (u*(1+i)) := by rw [div_mul_cancel₀ r hn]
    _ = _ := by rw [qc_mul, eighth_char h hu4,hc]

private lemma char_nat_jac (a : ℕ) : χ (a : ZMod p) = jacobiSym (a : ℤ) p := by
  simpa [legendreSym] using jacobiSym.legendreSym.to_jacobiSym p (a : ℤ)

/-- Any positive divisor of b has character one: at each odd denominator
reciprocity replaces p by the coprime square a²; at 2 use the supplement. -/
private lemma char_den (h : p%8=1) (a n : ℕ) (hn : 0<n) (hc : a.Coprime n)
    (hm : p ≡ a^2 [MOD n]) : χ (n : ZMod p) = 1 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hodd : Odd n
    · rw [char_nat_jac, jacobiSym.quadratic_reciprocity_one_mod_four' hodd (by omega)]
      have em : (p : ℤ) % (n : ℤ) = (a : ℤ)^2 % (n : ℤ) := by exact_mod_cast hm
      rw [jacobiSym.mod_left' em, sq, jacobiSym.mul_left, ← sq]
      exact jacobiSym.sq_one (by rw [Int.gcd_natCast_natCast]; exact hc)
    · have he : n = 2*(n/2) := by rw [Nat.odd_iff] at hodd; omega
      have hdiv : n/2 ∣ n := ⟨2,by omega⟩
      have hh := ih (n/2) (by omega) (by omega) (hc.of_dvd_right hdiv) (hm.of_dvd hdiv)
      calc
        χ (n : ZMod p) = χ ((2 : ZMod p) * ((n/2 : ℕ) : ZMod p)) := by
          congr 1; simpa using congrArg (fun n : ℕ => (n : ZMod p)) he
        _ = 1 := by rw [qc_mul,qc_two_of_mod8 (Or.inl h),hh,one_mul]

private lemma norm_residue (p a b : ℕ) (hn : p=a^2+2*b^2) (h : p%8=1) :
    ((p%16=1 ↔ a%8=1 ∨ a%8=7) ↔ 4 ∣ b) ∧ Odd a := by
  have T : ∀ i j : Fin 16, (i.val^2+2*j.val^2)%8=1 →
      (((i.val^2+2*j.val^2)%16=1 ↔ i.val%8=1 ∨ i.val%8=7) ↔ j.val%4=0) ∧ i.val%2=1 := by decide
  have eq16 : p%16 = ((a%16)^2+2*(b%16)^2)%16 := by
    rw [hn]; simp [Nat.add_mod, Nat.mul_mod, Nat.pow_mod]
  have eq8 : ((a%16)^2+2*(b%16)^2)%8=1 := by omega
  have ht := T ⟨a%16,by omega⟩ ⟨b%16,by omega⟩ eq8
  dsimp at ht
  rw [Nat.odd_iff]
  omega

/-- In any norm representation p=a²+2b², chi is positive exactly when 4 divides b. -/
private lemma chi_norm (h : p%8=1) {a b : ℕ} (hn : p=a^2+2*b^2) :
    chi p = 1 ↔ 4 ∣ b := by
  obtain ⟨table,ha⟩ := norm_residue p a b hn h
  have hb : 0<b := by
    by_contra! e
    have : b=0 := by omega
    exact hp.out.not_isSquare ⟨a,by simpa [this,sq] using hn⟩
  have hb' : b<p := by
    have := Nat.mul_le_mul_left b (show 1≤b by omega)
    nlinarith
  have hc : a.Coprime b := by
    apply Nat.coprime_of_dvd
    intro q hq hqa hqb
    have hd : q ∣ p := hn ▸ dvd_add (dvd_pow hqa (by decide : 2≠0))
      (dvd_mul_of_dvd_right (dvd_pow hqb (by decide : 2≠0)) _)
    have he := (Nat.prime_dvd_prime_iff_eq hq hp.out).1 hd
    have := Nat.le_of_dvd hb hqb
    omega
  have eb := char_den h a b hb hc (by change p%b=a^2%b; rw [hn, Nat.add_mod, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right (dvd_pow_self b two_ne_zero) 2), Nat.add_zero, Nat.mod_mod])
  have ea : χ (a : ZMod p) = if a%8=1 ∨ a%8=7 then 1 else -1 := by
    rw [char_nat_jac, jacobiSym.quadratic_reciprocity_one_mod_four' ha (by omega)]
    have em : (p : ℤ) % (a : ℤ) = (2*(b : ℤ)^2) % (a : ℤ) := by
      exact_mod_cast (show p%a= (2*b^2)%a by rw [hn]; simp [Nat.add_mod,sq])
    rw [jacobiSym.mod_left' em,jacobiSym.mul_left,sq,jacobiSym.mul_left,← sq,
        jacobiSym.sq_one (by rw [Int.gcd_natCast_natCast]; exact hc.symm),
        mul_one,jacobiSym.at_two ha,ZMod.χ₈_nat_eq_if_mod_eight]
    simp [show a%2≠0 by have := Nat.odd_iff.mp ha; omega]
  have bn : (b : ZMod p) ≠ 0 := by
    intro e
    exact (Nat.not_le_of_lt hb') (Nat.le_of_dvd hb ((ZMod.natCast_eq_zero_iff _ _).mp e))
  let r := (a : ZMod p)/(b : ZMod p)
  have hr : r^2 = -2 := by
    dsimp [r]; rw [div_pow,div_eq_iff (pow_ne_zero _ bn)]
    have e := congrArg (fun n : ℕ => (n : ZMod p)) hn
    push_cast at e; rw [ZMod.natCast_self] at e
    linear_combination -e
  have e := root_char h hr
  have ab : χ (a : ZMod p) = χ r := by
    calc χ (a : ZMod p) = χ (r*(b : ZMod p)) := by rw [div_mul_cancel₀ _ bn]
         _ = _ := by rw [qc_mul, eb,mul_one]
  rw [← ab,ea] at e
  rw [← table]
  by_cases hp16 : p%16=1 <;> by_cases ha8 : a%8=1 ∨ a%8=7 <;>
    simp [hp16, ha8] at e ⊢ <;> omega

/-- Barrucand–Cohn, for primes congruent to 1 modulo 8. -/
theorem chi_eq_one_iff_sq_add_32_sq (h : p%8=1) :
    chi p = 1 ↔ ∃ x y : ℤ, (p : ℤ) = x^2 + 32*y^2 := by
  constructor
  · intro hc
    obtain ⟨i,hi⟩ := (ZMod.exists_sq_eq_neg_one_iff (p := p)).2 (by omega : p%4≠3)
    obtain ⟨s,hs⟩ := (ZMod.exists_sq_eq_two_iff (p_ne_two_of_mod8 (Or.inl h))).2 (Or.inl h)
    obtain ⟨a,b,hn⟩ := norm_rep (i*s) (by rw [mul_pow]; linear_combination -s^2*hi + hs)
    obtain ⟨y,hy⟩ := (chi_norm h hn).mp hc
    refine ⟨a,y,?_⟩
    exact_mod_cast (show p=a^2+32*y^2 by rw [hn,hy]; ring)
  · rintro ⟨x,y,he⟩
    apply (chi_norm h (a := x.natAbs) (b := 4*y.natAbs) ?_).mpr (dvd_mul_right _ _)
    have hh : (p : ℤ) = (x.natAbs : ℤ)^2 + 2*(4*(y.natAbs : ℤ))^2 := by
      rw [mul_pow,Int.natAbs_sq, Int.natAbs_sq]; linarith only [he]
    exact_mod_cast hh

#print axioms chi_eq_one_iff_sq_add_32_sq

end Character
end Msq8
