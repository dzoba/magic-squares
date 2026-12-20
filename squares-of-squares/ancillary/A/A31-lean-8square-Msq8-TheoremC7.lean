import Msq8.TheoremC

/-! Six-cell extension of C. No distinctness or positivity hypothesis.
The only square cells required are a,b,c,d,g,h. -/
namespace Msq8

abbrev sixPositions : Finset (Fin 3 × Fin 3) :=
  {(0,0), (0,1), (0,2), (1,0), (2,0), (2,1)}

def SixSquare (M : Grid) : Prop :=
  IsMagic M ∧ (∀ x ∈ sixPositions, IsSquare (M x.1 x.2)) ∧ ¬ IsSquare (M 1 1)

lemma six_nonzero {M : Grid} (h : SixSquare M) : M 1 1 ≠ 0 :=
  ne_zero_of_not_isSquare h.2.2

lemma six_div {M : Grid} (h : SixSquare M) {q : ℕ} (hq : q.Prime)
    (hall : ∀ x : Fin 3 × Fin 3, (q : ℤ)^2 ∣ M x.1 x.2) {d m : ℤ}
    (hsq : Squarefree d) (hdm : M 1 1 = d*m^2) :
    SixSquare (fun i j => M i j / (q : ℤ)^2) ∧
      ∃ m' : ℤ, M 1 1 / (q : ℤ)^2 = d*m'^2 := by
  obtain ⟨hm, hsqs, hns⟩ := h
  have hq0 : (q : ℤ)^2 ≠ 0 := pow_ne_zero 2 (by exact_mod_cast hq.ne_zero)
  set N : Grid := fun i j => M i j / (q : ℤ)^2
  have hMN : ∀ i j, M i j = (q : ℤ)^2 * N i j := fun i j =>
    (Int.mul_ediv_cancel' (hall (i,j))).symm
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨h1,h2,h3,h4,h5,h6,h7⟩ := hm
    simp only [hMN] at h1 h2 h3 h4 h5 h6 h7
    refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;>
      apply mul_left_cancel₀ hq0 <;> linarith
  · intro x hx
    obtain ⟨t, ht⟩ := hsqs x hx
    have htq : (q : ℤ) ∣ t := dvd_of_sq_dvd_sq hq (by
      rw [show t^2=t*t by ring, ← ht]; exact hall x)
    obtain ⟨t', rfl⟩ := htq
    refine ⟨t', ?_⟩
    change M x.1 x.2 / (q : ℤ)^2 = t'*t'
    rw [ht, show (q : ℤ)*t'*((q : ℤ)*t') = (q : ℤ)^2*(t'*t') by ring,
      Int.mul_ediv_cancel_left _ hq0]
  · rintro ⟨s, hs⟩
    apply hns
    refine ⟨(q : ℤ)*s, ?_⟩
    rw [hMN, hs]; ring
  · have hqm : (q : ℤ) ∣ m := by
      by_contra hqm
      have hcop : IsCoprime ((q : ℤ)^2) (m^2) :=
        IsCoprime.pow ((Prime.coprime_iff_not_dvd (Nat.prime_iff_prime_int.mp hq)).2 hqm)
      have h1 := hall (1,1)
      simp only at h1
      rw [hdm] at h1
      have hunit := hsq (q : ℤ) (by rw [← sq]; exact hcop.dvd_of_dvd_mul_right h1)
      rw [Int.isUnit_iff] at hunit
      have := hq.two_le
      omega
    obtain ⟨m', rfl⟩ := hqm
    refine ⟨m', ?_⟩
    rw [hdm, show d*((q : ℤ)*m')^2 = (q : ℤ)^2*(d*m'^2) by ring,
      Int.mul_ediv_cancel_left _ hq0]

lemma six_primitive {M : Grid} (h : SixSquare M) {d m : ℤ}
    (hsq : Squarefree d) (hdm : M 1 1 = d*m^2) :
    ∃ (N : Grid) (m' : ℤ), SixSquare N ∧ N 1 1 = d*m'^2 ∧ SqPrimitive N := by
  induction hn : (M 1 1).natAbs using Nat.strong_induction_on generalizing M m with
  | _ n ih =>
    by_cases hp : SqPrimitive M
    · exact ⟨M,m,h,hdm,hp⟩
    · unfold SqPrimitive at hp
      push Not at hp
      obtain ⟨q,hq,hall⟩ := hp
      obtain ⟨h',m',hm'⟩ := six_div h hq hall hsq hdm
      have he := six_nonzero h
      have hlt : (M 1 1 / (q : ℤ)^2).natAbs < n := by
        rw [← hn]
        obtain ⟨c,hc⟩ := hall (1,1)
        simp only at hc
        have hq0 : (q : ℤ)^2 ≠ 0 := pow_ne_zero 2 (by exact_mod_cast hq.ne_zero)
        rw [hc, Int.mul_ediv_cancel_left _ hq0, Int.natAbs_mul]
        have hc0 : c ≠ 0 := by rintro rfl; simp at hc; exact he hc
        have : 1 < ((q : ℤ)^2).natAbs := by
          rw [Int.natAbs_pow, Int.natAbs_natCast]
          have := hq.two_le; nlinarith
        have : 0 < c.natAbs := Int.natAbs_pos.2 hc0
        nlinarith
      exact ih _ hlt h' (by simpa using hm') rfl

lemma six_prim_odd {M : Grid} (h : SixSquare M) (hp : SqPrimitive M)
    {q : ℕ} (hq : q.Prime) (hq2 : q ≠ 2) :
    ¬ ((q : ℤ) ∣ M 1 1 ∧ (q : ℤ) ∣ (M 0 0-M 1 1) ∧
      (q : ℤ) ∣ (M 0 2-M 1 1)) := by
  rintro ⟨he,hu,hv⟩
  obtain ⟨p1,p2,p3,p4,p5,p6⟩ := magic_param h.1
  have ha : (q : ℤ) ∣ M 0 0 := by simpa using dvd_add hu he
  have hc : (q : ℤ) ∣ M 0 2 := by simpa using dvd_add hv he
  have hg : (q : ℤ) ∣ M 2 0 := by rw [p4]; exact dvd_sub he hv
  have lift : ∀ x ∈ sixPositions, (q : ℤ) ∣ M x.1 x.2 → (q : ℤ)^2 ∣ M x.1 x.2 := by
    intro x hx hxq
    obtain ⟨t,ht⟩ := h.2.1 x hx
    have htq : (q : ℤ) ∣ t := Int.Prime.dvd_pow' hq (by rw [sq, ← ht]; exact hxq)
    rw [ht, ← sq]; exact pow_dvd_pow_of_dvd htq 2
  have ha2 := lift (0,0) (by simp) ha
  have hc2 := lift (0,2) (by simp) hc
  have hg2 := lift (2,0) (by simp) hg
  have hcop : IsCoprime ((q : ℤ)^2) 2 := by
    apply IsCoprime.pow_left
    rw [Prime.coprime_iff_not_dvd (Nat.prime_iff_prime_int.mp hq)]
    intro hh
    have : q ∣ 2 := by exact_mod_cast Int.natCast_dvd_natCast.1 (by exact_mod_cast hh)
    exact hq2 ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).1 this)
  have he2 : (q : ℤ)^2 ∣ M 1 1 := hcop.dvd_of_dvd_mul_left (by
    have hid : 2*M 1 1 = M 0 2+M 2 0 := by linarith
    rw [hid]; exact dvd_add hc2 hg2)
  have hu2 := dvd_sub ha2 he2
  have hv2 := dvd_sub hc2 he2
  apply hp q hq
  intro x
  obtain ⟨i,j⟩ := x
  fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]
  · exact ha2
  · rw [p1]; exact dvd_sub (dvd_sub he2 hu2) hv2
  · exact hc2
  · rw [p2]; exact dvd_add (dvd_sub he2 hu2) hv2
  · exact he2
  · rw [p3]; exact dvd_sub (dvd_add he2 hu2) hv2
  · exact hg2
  · rw [p5]; exact dvd_add (dvd_add he2 hu2) hv2
  · rw [p6]; exact dvd_sub he2 hu2

/-- C6: the actual six-cell theorem, without distinctness. -/
theorem theorem_C6 {M : Grid} (h : SixSquare M) {d m : ℤ} (hsq : Squarefree d)
    (hdm : M 1 1 = d*m^2) (hprimes : ∀ p ∈ d.natAbs.primeFactors, p%8=1) :
    ∏ p ∈ d.natAbs.primeFactors, chi p = 1 := by
  obtain ⟨M,m,h,hdm,hprim⟩ := six_primitive h hsq hdm
  have hodd := fun q hq hq2 => six_prim_odd h hprim (q := q) hq hq2
  have he0 := six_nonzero h
  obtain ⟨p1,p2,p3,p4,p5,p6⟩ := magic_param h.1
  obtain ⟨ta,hta⟩ := h.2.1 (0,0) (by simp)
  obtain ⟨tb,htb⟩ := h.2.1 (0,1) (by simp)
  obtain ⟨tc,htc⟩ := h.2.1 (0,2) (by simp)
  obtain ⟨td,htd⟩ := h.2.1 (1,0) (by simp)
  obtain ⟨tg,htg⟩ := h.2.1 (2,0) (by simp)
  obtain ⟨th,hth⟩ := h.2.1 (2,1) (by simp)
  simp only at hta htb htc htd htg hth
  have hu : M 0 0-M 1 1 ≠ 0 := by
    intro hh; apply h.2.2; refine ⟨ta, ?_⟩; linarith
  have hv : M 0 2-M 1 1 ≠ 0 := by
    intro hh; apply h.2.2; refine ⟨tc, ?_⟩; linarith
  have hepos : 0 < M 1 1 := by
    have hc0 : 0 ≤ M 0 2 := by rw [htc]; exact mul_self_nonneg tc
    have hg0 : 0 ≤ M 2 0 := by rw [htg]; exact mul_self_nonneg tg
    have : 0 ≤ M 1 1 := by linarith
    exact lt_of_le_of_ne this (Ne.symm he0)
  have hdpos : 0 < d := by
    rw [hdm] at hepos
    by_contra hd; push Not at hd
    have := mul_nonpos_of_nonpos_of_nonneg hd (sq_nonneg m)
    linarith
  have h8 : d%8=1 := by
    have := mod8_of_primes (Int.squarefree_natAbs.2 hsq) hprimes
    omega
  exact coreC (e := M 1 1) (u := M 0 0-M 1 1) (v := M 0 2-M 1 1)
    hsq h8 hdpos hprimes
    (by rw [sq, ← hta]; ring) (by rw [sq, ← htb, p1]) (by rw [sq, ← htc]; ring)
    (by rw [sq, ← htd, p2]) (by rw [sq, ← htg, p4]) (by rw [sq, ← hth, p5])
    hdm.symm hu hv hodd

/-- C7 for an arbitrary free outer cell; no positivity or distinctness is assumed.
The case k=centre is allowed too, and is the old eight-outer-square case. -/
theorem theorem_C7 {M : Grid} (hm : IsMagic M) (hns : ¬ IsSquare (M 1 1))
    (k : Fin 3 × Fin 3)
    (hs : ∀ x : Fin 3 × Fin 3, x ≠ (1,1) → x ≠ k → IsSquare (M x.1 x.2))
    {d m : ℤ} (hsq : Squarefree d) (hdm : M 1 1 = d*m^2)
    (hprimes : ∀ p ∈ d.natAbs.primeFactors, p%8=1) :
    ∏ p ∈ d.natAbs.primeFactors, chi p = 1 := by
  have go (σ : Fin 3 × Fin 3 → Fin 3 × Fin 3)
      (hmagic : IsMagic (symm σ M)) (hcentre : σ (1,1) = (1,1))
      (havoid : ∀ x ∈ sixPositions, σ x ≠ (1,1) ∧ σ x ≠ k) :
      ∏ p ∈ d.natAbs.primeFactors, chi p = 1 := by
    have hc : symm σ M 1 1 = M 1 1 := by simp [symm, hcentre]
    apply theorem_C6 (M := symm σ M) (m := m) ?_ hsq (by rw [hc]; exact hdm) hprimes
    refine ⟨hmagic, ?_, ?_⟩
    · intro x hx
      exact hs (σ x) (havoid x hx).1 (havoid x hx).2
    · rw [hc]; exact hns
  obtain ⟨r,c⟩ := k
  fin_cases r <;> fin_cases c
  all_goals first
    | exact go id (by simpa [symm] using hm) rfl (by decide)
    | exact go pH (magic_pH hm) (by decide) (by decide)
    | exact go pV (magic_pV hm) (by decide) (by decide)
    | exact go pT (magic_pT hm) (by decide) (by decide)
    | exact go (pV ∘ pH) (by simpa [IsMagic, symm, Function.comp_def] using magic_pH (magic_pV hm))
        (by decide) (by decide)
    | exact go (pT ∘ pH) (by simpa [IsMagic, symm, Function.comp_def] using magic_pH (magic_pT hm))
        (by decide) (by decide)
    | exact go (pT ∘ pV) (by simpa [IsMagic, symm, Function.comp_def] using magic_pV (magic_pT hm))
        (by decide) (by decide)
    | exact go (pT ∘ pV ∘ pH)
        (by simpa [IsMagic, symm, Function.comp_def] using magic_pH (magic_pV (magic_pT hm)))
        (by decide) (by decide)

#print axioms theorem_C6
#print axioms theorem_C7
end Msq8
