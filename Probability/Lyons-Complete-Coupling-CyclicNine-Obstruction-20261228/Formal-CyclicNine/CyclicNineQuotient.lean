import CyclicNineFourier

namespace CyclicNineQuotient
open CyclicNine CyclicNineFourier Finset
open scoped ComplexConjugate
noncomputable section

variable {Ω G : Type*} [Fintype Ω] [Fintype G] [DecidableEq G]

def fiber (q : G→Nine) (x : Nine) : Finset G := univ.filter (fun g=>q g=x)

abbrev groundEvent (X : Ω→Nine→G) (p : Ω) (i j : Nine) (g h : G) : Prop :=
  (X p i=g ∧ X p j=h) ∨ (X p i=h ∧ X p j=g)

def groundMass (X : Ω→Nine→G) (μ : Ω→ℝ) (i j : Nine) (g h : G) : ℝ :=
  ∑ p : Ω, if groundEvent X p i j g h then μ p else 0

structure GroundLaw (q : G→Nine) (t : ℕ) (X : Ω→Nine→G) (μ : Ω→ℝ) : Prop where
  positive_fiber : 0<t
  equal_fiber : ∀ x, (fiber q x).card=t
  nonneg : ∀ p, 0≤μ p
  total : ∑ p,μ p=1
  distinct : ∀ p, 0<μ p → Function.Injective (X p)
  pair : ∀ i j g h, i≠j → g≠h →
    groundMass X μ i j g h=target i j (q g) (q h)/(t:ℝ)^2

theorem projected_injective (q : G→Nine) (t : ℕ) (X : Ω→Nine→G) (μ : Ω→ℝ)
    (h : GroundLaw q t X μ) (p : Ω) (hp : 0<μ p) :
    Function.Injective (fun i=>q (X p i)) := by
  intro i j he
  by_contra hn
  have hne : X p i≠X p j := fun hh=>hn (h.distinct p hp hh)
  have hz := h.pair i j (X p i) (X p j) hn hne
  have ht : target i j (q (X p i)) (q (X p j))=0 := by
    simp [target,he,cosine]
  have hlow : μ p≤groundMass X μ i j (X p i) (X p j) := by
    unfold groundMass
    have hh := single_le_sum (f:=fun p' : Ω=>if groundEvent X p' i j (X p i) (X p j) then μ p' else 0)
      (fun p' _=>by change 0≤(if groundEvent X p' i j (X p i) (X p j) then μ p' else 0); split <;> simp [h.nonneg]) (mem_univ p)
    simpa [groundEvent] using hh
  rw [ht,zero_div] at hz
  linarith

def projected (q : G→Nine) (t : ℕ) (X : Ω→Nine→G) (μ : Ω→ℝ)
    (h : GroundLaw q t X μ) (p : Ω) : Equiv.Perm Nine :=
  if hp : 0<μ p then Equiv.ofBijective (fun i=>q (X p i))
    ⟨projected_injective q t X μ h p hp,
      (Finite.injective_iff_surjective).mp (projected_injective q t X μ h p hp)⟩
  else Equiv.refl _

theorem projected_apply (q : G→Nine) (t : ℕ) (X : Ω→Nine→G) (μ : Ω→ℝ)
    (h : GroundLaw q t X μ) (p : Ω) (hp : 0<μ p) (i : Nine) :
    projected q t X μ h p i=q (X p i) := by simp [projected,hp]

def fiberPairs (q : G→Nine) (x y : Nine) : Finset (G×G) := (fiber q x).product (fiber q y)

omit [DecidableEq G] in
theorem mem_fiberPairs (q : G→Nine) (x y : Nine) (r : G×G) :
    r∈fiberPairs q x y ↔ q r.1=x ∧ q r.2=y := by simp [fiberPairs,fiber]

theorem ground_event_sum (q : G→Nine) (t : ℕ) (X : Ω→Nine→G) (μ : Ω→ℝ)
    (h : GroundLaw q t X μ) (p : Ω) (i j x y : Nine) (hxy : x≠y) :
    (∑ r ∈ fiberPairs q x y, if groundEvent X p i j r.1 r.2 then μ p else 0)=
      if pairEvent (projected q t X μ h p) i j x y then μ p else 0 := by
  by_cases hp : 0<μ p
  · simp only [pairEvent,projected_apply q t X μ h p hp]
    by_cases he : (q (X p i)=x ∧ q (X p j)=y) ∨
        (q (X p i)=y ∧ q (X p j)=x)
    · rw [if_pos he]
      rcases he with ⟨hi,hj⟩|⟨hi,hj⟩
      · have hh : (X p i,X p j)∈fiberPairs q x y := (mem_fiberPairs _ _ _ _).mpr ⟨hi,hj⟩
        rw [sum_eq_single (X p i,X p j)]
        · simp
        · intro r hr hne
          have hh := (mem_fiberPairs _ _ _ _).mp hr
          apply if_neg
          rintro (⟨h₁,h₂⟩|⟨h₁,h₂⟩)
          · exact hne (Prod.ext h₁.symm h₂.symm)
          · exact hxy (by rw [←hi,h₁,hh.2])
        · exact fun hn=>False.elim (hn hh)
      · have hh : (X p j,X p i)∈fiberPairs q x y := (mem_fiberPairs _ _ _ _).mpr ⟨hj,hi⟩
        rw [sum_eq_single (X p j,X p i)]
        · simp
        · intro r hr hne
          have hh := (mem_fiberPairs _ _ _ _).mp hr
          apply if_neg
          rintro (⟨h₁,h₂⟩|⟨h₁,h₂⟩)
          · exact hxy (by rw [←hj,h₂,hh.2])
          · exact hne (Prod.ext h₂.symm h₁.symm)
        · exact fun hn=>False.elim (hn hh)
    · rw [if_neg he]
      apply sum_eq_zero
      intro r hr
      have hh := (mem_fiberPairs _ _ _ _).mp hr
      apply if_neg
      rintro (⟨h₁,h₂⟩|⟨h₁,h₂⟩)
      · exact he (Or.inl ⟨by rw [h₁,hh.1],by rw [h₂,hh.2]⟩)
      · exact he (Or.inr ⟨by rw [h₁,hh.2],by rw [h₂,hh.1]⟩)
  · have hz : μ p=0 := le_antisymm (le_of_not_gt hp) (h.nonneg p)
    simp [hz]

theorem projected_pair_mass (q : G→Nine) (t : ℕ) (X : Ω→Nine→G) (μ : Ω→ℝ)
    (h : GroundLaw q t X μ) (i j x y : Nine) (hij : i≠j) (hxy : x≠y) :
    pairMass (projected q t X μ h) μ i j x y=target i j x y := by
  unfold pairMass
  simp_rw [←ground_event_sum q t X μ h _ i j x y hxy]
  rw [sum_comm]
  change (∑ r ∈ fiberPairs q x y,groundMass X μ i j r.1 r.2)=_
  calc
    _=∑ _r ∈ fiberPairs q x y,target i j x y/(t:ℝ)^2 := by
      apply sum_congr rfl
      intro r hr
      have hh := (mem_fiberPairs _ _ _ _).mp hr
      have he : r.1≠r.2 := fun he=>hxy (by rw [←hh.1,he,hh.2])
      rw [h.pair i j r.1 r.2 hij he,hh.1,hh.2]
    _=target i j x y := by
      rw [sum_const]
      change ((fiber q x) ×ˢ (fiber q y)).card • _ = _
      rw [card_product,h.equal_fiber,h.equal_fiber]
      simp only [nsmul_eq_mul,Nat.cast_mul]
      have ht : (t:ℝ)≠0 := by exact_mod_cast h.positive_fiber.ne'
      field_simp

theorem no_equal_fiber_ground_law (q : G→Nine) (t : ℕ) (X : Ω→Nine→G) (μ : Ω→ℝ) :
    ¬GroundLaw q t X μ := by
  intro h
  exact no_pair_law (projected q t X μ h) μ
    ⟨h.nonneg,h.total,fun i j x y hij hxy=>projected_pair_mass q t X μ h i j x y hij hxy⟩


section Group
variable [Group G]

def quotientMap (q : G→*Multiplicative Nine) : G→Nine :=
  fun g=>Multiplicative.toAdd (q g)

omit [Fintype G] [DecidableEq G] in
theorem quotient_surj (q : G→*Multiplicative Nine) (hq : Function.Surjective q) :
    Function.Surjective (quotientMap q) := by
  intro x
  obtain ⟨g,hg⟩ := hq (Multiplicative.ofAdd x)
  exact ⟨g,congrArg Multiplicative.toAdd hg⟩

omit [Fintype G] [DecidableEq G] in
theorem quotient_add (q : G→*Multiplicative Nine) (g h : G) :
    quotientMap q (g*h)=quotientMap q g+quotientMap q h := by
  unfold quotientMap
  rw [map_mul]
  rfl

omit [DecidableEq G] in
theorem quotient_fiber_equal (q : G→*Multiplicative Nine) (hq : Function.Surjective q)
    (x y : Nine) :
    (fiber (quotientMap q) x).card=(fiber (quotientMap q) y).card := by
  obtain ⟨a,ha⟩ := quotient_surj q hq (y-x)
  apply card_bij (fun g _=>a*g)
  · intro g hg
    have hh : quotientMap q g=x := by simpa [fiber] using hg
    simp [fiber,quotient_add,ha,hh]
  · intro g hg h hh he
    exact mul_left_cancel he
  · intro g hg
    have hh : quotientMap q g=y := by simpa [fiber] using hg
    refine ⟨a⁻¹*g,?_,by group⟩
    have hqa : quotientMap q a⁻¹= -(quotientMap q a) := by
      unfold quotientMap
      rw [map_inv]
      rfl
    simp [fiber,quotient_add,hqa,ha,hh]

def quotientMultiplicity (q : G→*Multiplicative Nine) : ℕ :=
  (fiber (quotientMap q) 0).card

omit [DecidableEq G] in
theorem quotientMultiplicity_pos (q : G→*Multiplicative Nine) (hq : Function.Surjective q) :
    0<quotientMultiplicity q := by
  obtain ⟨g,hg⟩ := quotient_surj q hq 0
  apply card_pos.mpr
  exact ⟨g,by simp [fiber,hg]⟩


omit [DecidableEq G] in
theorem quotient_card (q : G→*Multiplicative Nine) (hq : Function.Surjective q) :
    Fintype.card G=9*quotientMultiplicity q := by
  have hh : (∑ x : Nine,(fiber (quotientMap q) x).card)=Fintype.card G := by
    simp only [fiber,card_eq_sum_ones]
    rw [sum_fiberwise_of_maps_to (fun g _=>mem_univ (quotientMap q g))]
    simp
  have he : (∑ x : Nine,(fiber (quotientMap q) x).card)=∑ _x : Nine,quotientMultiplicity q := by
    apply sum_congr rfl
    intro x hx
    exact quotient_fiber_equal q hq x 0
  rw [he,sum_const] at hh
  simpa [nsmul_eq_mul] using hh.symm

theorem no_group_quotient_coupling (q : G→*Multiplicative Nine) (hq : Function.Surjective q)
    (X : Ω→Nine→G) (μ : Ω→ℝ)
    (hμ : ∀ p,0≤μ p) (htotal : ∑ p,μ p=1)
    (hdistinct : ∀ p,0<μ p → Function.Injective (X p)) :
    ¬(∀ i j g h, i≠j → g≠h → groundMass X μ i j g h=
      target i j (quotientMap q g) (quotientMap q h)/(quotientMultiplicity q:ℝ)^2) := by
  intro hpair
  apply no_equal_fiber_ground_law (quotientMap q) (quotientMultiplicity q) X μ
  exact ⟨quotientMultiplicity_pos q hq,fun x=>quotient_fiber_equal q hq x 0,
    hμ,htotal,hdistinct,hpair⟩


def groundEntry (q : G→*Multiplicative Nine) (g : G) (j : Nine) : ℂ :=
  FEntry (quotientMap q g) j/(Real.sqrt (quotientMultiplicity q:ℝ):ℂ)

def groundKernel (q : G→*Multiplicative Nine) (i j : Nine) (g h : G) : ℂ :=
  groundEntry q g i*starRingEnd ℂ (groundEntry q h i)+groundEntry q g j*starRingEnd ℂ (groundEntry q h j)

omit [DecidableEq G] in
theorem groundKernel_scale (q : G→*Multiplicative Nine) (hq : Function.Surjective q)
    (i j : Nine) (g h : G) :
    groundKernel q i j g h=
      kernelPair i j (quotientMap q g) (quotientMap q h)/(quotientMultiplicity q:ℂ) := by
  have ht : 0<(quotientMultiplicity q:ℝ) := by exact_mod_cast quotientMultiplicity_pos q hq
  have hs : (Real.sqrt (quotientMultiplicity q:ℝ):ℂ)≠0 := by
    exact_mod_cast (Real.sqrt_pos.2 ht).ne'
  have he : (Real.sqrt (quotientMultiplicity q:ℝ):ℂ)^2=(quotientMultiplicity q:ℂ) := by
    exact_mod_cast Real.sq_sqrt ht.le
  unfold groundKernel groundEntry kernelPair
  simp only [map_div₀,Complex.conj_ofReal]
  rw [←he]
  field_simp

omit [DecidableEq G] in
theorem groundKernel_det_formula (q : G→*Multiplicative Nine) (hq : Function.Surjective q)
    (i j : Nine) (g h : G) :
    (groundKernel q i j g g*groundKernel q i j h h-
      groundKernel q i j g h*groundKernel q i j h g).re =
      target i j (quotientMap q g) (quotientMap q h)/(quotientMultiplicity q:ℝ)^2 := by
  simp only [groundKernel_scale q hq]
  have he :
      kernelPair i j (quotientMap q g) (quotientMap q g)/(quotientMultiplicity q:ℂ)*
        (kernelPair i j (quotientMap q h) (quotientMap q h)/(quotientMultiplicity q:ℂ))-
      kernelPair i j (quotientMap q g) (quotientMap q h)/(quotientMultiplicity q:ℂ)*
        (kernelPair i j (quotientMap q h) (quotientMap q g)/(quotientMultiplicity q:ℂ))=
      (kernelPair i j (quotientMap q g) (quotientMap q g)*
        kernelPair i j (quotientMap q h) (quotientMap q h)-
      kernelPair i j (quotientMap q g) (quotientMap q h)*
        kernelPair i j (quotientMap q h) (quotientMap q g))/(quotientMultiplicity q:ℂ)^2 := by ring
  rw [he,←Complex.ofReal_natCast,←Complex.ofReal_pow,Complex.div_ofReal_re,kernelPair_det_formula]

theorem no_group_fourier_coupling (q : G→*Multiplicative Nine) (hq : Function.Surjective q)
    (X : Ω→Nine→G) (μ : Ω→ℝ)
    (hμ : ∀ p,0≤μ p) (htotal : ∑ p,μ p=1)
    (hdistinct : ∀ p,0<μ p → Function.Injective (X p)) :
    ¬(∀ i j g h, i≠j → g≠h → groundMass X μ i j g h=
      (groundKernel q i j g g*groundKernel q i j h h-
        groundKernel q i j g h*groundKernel q i j h g).re) := by
  intro h
  apply no_group_quotient_coupling q hq X μ hμ htotal hdistinct
  intro i j g k hi hk
  exact (h i j g k hi hk).trans (groundKernel_det_formula q hq i j g k)

end Group

end
end CyclicNineQuotient

#print axioms CyclicNineQuotient.projected_injective
#print axioms CyclicNineQuotient.projected_apply
#print axioms CyclicNineQuotient.mem_fiberPairs
#print axioms CyclicNineQuotient.ground_event_sum
#print axioms CyclicNineQuotient.projected_pair_mass
#print axioms CyclicNineQuotient.no_equal_fiber_ground_law
#print axioms CyclicNineQuotient.quotient_surj
#print axioms CyclicNineQuotient.quotient_add
#print axioms CyclicNineQuotient.quotient_fiber_equal
#print axioms CyclicNineQuotient.quotientMultiplicity_pos
#print axioms CyclicNineQuotient.quotient_card
#print axioms CyclicNineQuotient.no_group_quotient_coupling
#print axioms CyclicNineQuotient.groundKernel_scale
#print axioms CyclicNineQuotient.groundKernel_det_formula
#print axioms CyclicNineQuotient.no_group_fourier_coupling
