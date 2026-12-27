import TernaryCertificate
import Mathlib.Data.Real.Sqrt

namespace TernaryCoupling
noncomputable section
open Finset

theorem point_index : ∀ p : Point, point (index p)=p := by decide +kernel

theorem index_bound : ∀ p : Point, index p<9 := by decide +kernel

theorem index_point_fin : ∀ n : Fin 9,index (point n.val)=n.val := by decide +kernel

theorem index_point (n : ℕ) (hn : n<9) : index (point n)=n := index_point_fin ⟨n,hn⟩

def PairAdmissible (p : Equiv.Perm Point) : Prop :=
  ∀ i j, i≠j → dotP (i-j) (p i-p j)≠0

def normalizedLabel (p : Equiv.Perm Point) (n : ℕ) : ℕ :=
  index (p (point n)-p (point 0))

theorem normalization_complete (p : Equiv.Perm Point) (hp : PairAdmissible p) :
    ∃ W : List (List ℕ), W.length=4 ∧ (W.map List.toFinset).Nodup ∧
      ∀ J∈W,J.length=4 ∧ J.Nodup ∧ (∀ j∈J,j<9) ∧ zeroMinor J (J.map (normalizedLabel p))=true := by
  apply four_zero_cert (normalizedLabel p)
  · unfold normalizedLabel
    rw [sub_self]
    decide
  · intro i hi
    exact index_bound _
  · intro i j hij hj he
    have hi9 : i<9 := by omega
    have hj9 : j<9 := by omega
    have hh := congrArg point he
    simp only [normalizedLabel,point_index] at hh
    have hp' : point i=point j := p.injective (sub_left_injective hh)
    have hidx := congrArg index hp'
    rw [index_point i hi9,index_point j hj9] at hidx
    omega
  · intro i j hij hj
    have hi9 : i<9 := by omega
    have hj9 : j<9 := by omega
    have hne : point j≠point i := by
      intro h
      have hh := congrArg index h
      rw [index_point j hj9,index_point i hi9] at hh
      omega
    unfold pairOK normalizedLabel
    simp only [point_index,sub_sub_sub_cancel_right]
    exact decide_eq_true (hp _ _ hne)

def phase (ω : ℂ) (a : ZMod 3) : ℂ := ω ^ a.val

theorem phase_pow_mod (ω : ℂ) (hω : ω^3=1) (n : ℕ) :
    ω^n=ω^(n%3) := by
  conv_lhs => rw [←Nat.mod_add_div n 3,pow_add,pow_mul,hω,one_pow,mul_one]

theorem phase_add (ω : ℂ) (hω : ω^3=1) (a b : ZMod 3) :
    phase ω (a+b)=phase ω a*phase ω b := by
  unfold phase
  rw [←pow_add,ZMod.val_add]
  exact (phase_pow_mod ω hω _).symm

theorem phase_sum {ι : Type*} (ω : ℂ) (hω : ω^3=1) (s : Finset ι) (f : ι→ZMod 3) :
    phase ω (∑ i ∈ s,f i)=∏ i ∈ s,phase ω (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [phase]
  | insert a s ha ih => rw [sum_insert ha,prod_insert ha,phase_add ω hω,ih]

def minorMatrix (ω : ℂ) (J X : List ℕ) : Matrix (Fin 4) (Fin 4) ℂ :=
  fun r c => phase ω (dot (X.getD r.val 0) (J.getD c.val 0))

theorem minor_det_coeff (ω : ℂ) (hω : ω^3=1) (J X : List ℕ) :
    (minorMatrix ω J X).det=∑ k : ZMod 3,(coeff J X k:ℂ)*phase ω k := by
  rw [Matrix.det_apply']
  unfold minorMatrix coeff exponent
  simp_rw [←phase_sum ω hω,Int.cast_sum,sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro σ hσ
  rw [sum_eq_single (∑ i : Fin 4,dot (X.getD (σ i).val 0) (J.getD i.val 0))]
  · simp
  · intro k hk hne
    rw [if_neg (Ne.symm hne)]
    simp
  · simp

theorem zero_minor_det (ω : ℂ) (hω : ω^3=1) (hω' : 1+ω+ω^2=0)
    (J X : List ℕ) (h : zeroMinor J X=true) : (minorMatrix ω J X).det=0 := by
  obtain ⟨h₁,h₂⟩ := of_decide_eq_true h
  rw [minor_det_coeff ω hω]
  have hu : (univ : Finset (ZMod 3))={0,1,2} := by decide
  have hn0 : (0:ZMod 3)∉({1,2}:Finset (ZMod 3)) := by decide
  have hn1 : (1:ZMod 3)∉({2}:Finset (ZMod 3)) := by decide
  rw [hu,sum_insert hn0,sum_insert hn1,sum_singleton,←h₁,←h₂,←h₁]
  have hv1 : (1:ZMod 3).val=1 := by decide
  have hv2 : (2:ZMod 3).val=2 := by decide
  simp only [phase,ZMod.val_zero,hv1,hv2,pow_zero,pow_one,mul_one]
  linear_combination (coeff J X 0:ℂ)*hω'

def directMinor (ω : ℂ) (p : Point→Point) (J : List ℕ) : Matrix (Fin 4) (Fin 4) ℂ :=
  fun r c => phase ω (dotP (p (point (J.getD r.val 0))) (point (J.getD c.val 0)))

def normalized (p : Point→Point) : Point→Point := fun x=>p x-p (point 0)

theorem normalized_minor (ω : ℂ) (p : Equiv.Perm Point) (J : List ℕ) (hJ : J.length=4) :
    minorMatrix ω J (J.map (normalizedLabel p))=directMinor ω (normalized p) J := by
  ext r c
  unfold minorMatrix directMinor dot normalized
  have h : (J.map (normalizedLabel p)).getD r.val 0 =
      normalizedLabel p (J.getD r.val 0) := by
    have hr : r.val<J.length := by rw [hJ]; exact r.isLt
    simp [List.getD_eq_getElem?_getD,List.getElem?_map,List.getElem?_eq_getElem hr]
  rw [h]
  simp [normalizedLabel,point_index]

theorem translation_minor (ω : ℂ) (hω : ω^3=1) (p : Point→Point) (J : List ℕ) :
    directMinor ω p J =
      directMinor ω (normalized p) J *
        Matrix.diagonal (fun c=>phase ω (dotP (p (point 0)) (point (J.getD c.val 0)))) := by
  ext r c
  rw [Matrix.mul_diagonal]
  unfold directMinor normalized
  rw [←phase_add ω hω]
  congr 1
  unfold dotP
  simp only [Prod.fst_sub,Prod.snd_sub]
  ring

theorem four_actual_zero_minors (ω : ℂ) (hω : ω^3=1) (hω' : 1+ω+ω^2=0)
    (p : Equiv.Perm Point) (hp : PairAdmissible p) :
    ∃ W : List (List ℕ), W.length=4 ∧ (W.map List.toFinset).Nodup ∧
      ∀ J∈W,J.length=4 ∧ J.Nodup ∧ (∀ j∈J,j<9) ∧ (directMinor ω p J).det=0 := by
  obtain ⟨W,hW,hN,hJ⟩ := normalization_complete p hp
  refine ⟨W,hW,hN,?_⟩
  intro J hj
  obtain ⟨hl,hn,hb,hz⟩ := hJ J hj
  refine ⟨hl,hn,hb,?_⟩
  have he := zero_minor_det ω hω hω' J _ hz
  rw [normalized_minor ω p J hl] at he
  rw [translation_minor ω hω p J,Matrix.det_mul,he,zero_mul]


/-- Two-mode Fourier minor (unnormalized; zero support unaffected by scale). -/
def twoMinor (ω : ℂ) (p : Equiv.Perm Point) (i j : Point) : ℂ :=
  phase ω (dotP (p i) i)*phase ω (dotP (p j) j)-
    phase ω (dotP (p i) j)*phase ω (dotP (p j) i)

theorem two_minor_zero (ω : ℂ) (hω : ω^3=1) (p : Equiv.Perm Point) (i j : Point)
    (h : dotP (i-j) (p i-p j)=0) : twoMinor ω p i j=0 := by
  unfold twoMinor
  rw [←phase_add ω hω,←phase_add ω hω]
  have hh : dotP (p i) i+dotP (p j) j=dotP (p i) j+dotP (p j) i := by
    unfold dotP at *
    simp only [Prod.fst_sub,Prod.snd_sub] at h
    linear_combination h
  rw [hh,sub_self]

variable {Ω : Type*} [Fintype Ω]

def zeroMass (μ : Ω→ℝ) (z : Ω→ℂ) : ℝ := by
  classical
  exact ∑ p : Ω, if z p=0 then μ p else 0

theorem positive_mass_nonzero (μ : Ω→ℝ) (hn : ∀ p,0≤μ p) (z : Ω→ℂ)
    (hz : zeroMass μ z=0) (p : Ω) (hp : 0<μ p) : z p≠0 := by
  classical
  intro h
  have hh : μ p≤zeroMass μ z := by
    unfold zeroMass
    have hle := single_le_sum (f:=fun q : Ω=>if z q=0 then μ q else 0)
      (fun q _=>by change 0≤(if z q=0 then μ q else 0); split <;> simp [hn]) (mem_univ p)
    simpa [h] using hle
  linarith

theorem no_ternary_zero_support_coupling (ω : ℂ) (hω : ω^3=1) (hω' : 1+ω+ω^2=0)
    (P : Ω→Equiv.Perm Point) (μ : Ω→ℝ) (hn : ∀ p,0≤μ p) (ht : ∑ p,μ p=1)
    (h2 : ∀ i j, i≠j → zeroMass μ (fun p=>twoMinor ω (P p) i j)=0)
    (h4 : ∀ J : List ℕ, J.length=4 → J.Nodup → (∀ j∈J,j<9) →
      zeroMass μ (fun p=>(directMinor ω (P p) J).det)=0) : False := by
  classical
  have hp : ∃ p,0<μ p := by
    by_contra h
    push Not at h
    have hh : (∑ p,μ p)≤0 := sum_nonpos (fun p _=>h p)
    linarith
  obtain ⟨p,hp⟩ := hp
  have hpa : PairAdmissible (P p) := by
    intro i j hij hz
    exact positive_mass_nonzero μ hn _ (h2 i j hij) p hp (two_minor_zero ω hω (P p) i j hz)
  obtain ⟨W,hW,hN,hJ⟩ := four_actual_zero_minors ω hω hω' (P p) hpa
  have hnW : W≠[] := by intro he; simp [he] at hW
  obtain ⟨J,hJ'⟩ := List.exists_mem_of_ne_nil W hnW
  obtain ⟨hl,hnd,hb,hdet⟩ := hJ J hJ'
  exact positive_mass_nonzero μ hn _ (h4 J hl hnd hb) p hp hdet


def omega3 : ℂ := ⟨-1/2, Real.sqrt 3/2⟩

theorem omega3_sum : 1+omega3+omega3^2=0 := by
  have h := Real.sq_sqrt (show (0:ℝ)≤3 by norm_num)
  apply Complex.ext
  · norm_num [omega3,pow_two,Complex.mul_re,Complex.add_re]
    nlinarith
  · norm_num [omega3,pow_two,Complex.mul_im,Complex.add_im]
    ring

theorem omega3_cube : omega3^3=1 := by
  linear_combination (omega3-1)*omega3_sum

theorem omega3_ne_one : omega3≠1 := by
  intro h
  have hh := congrArg Complex.re h
  norm_num [omega3] at hh

theorem no_ternary_fourier_zero_support_coupling
    (P : Ω→Equiv.Perm Point) (μ : Ω→ℝ) (hn : ∀ p,0≤μ p) (ht : ∑ p,μ p=1)
    (h2 : ∀ i j, i≠j → zeroMass μ (fun p=>twoMinor omega3 (P p) i j)=0)
    (h4 : ∀ J : List ℕ, J.length=4 → J.Nodup → (∀ j∈J,j<9) →
      zeroMass μ (fun p=>(directMinor omega3 (P p) J).det)=0) : False :=
  no_ternary_zero_support_coupling omega3 omega3_cube omega3_sum P μ hn ht h2 h4


def twoSets : Finset (Finset ℕ) := (range 9).powersetCard 2
def fourSets : Finset (Finset ℕ) := (range 9).powersetCard 4

def bad2 (p : Equiv.Perm Point) (S : Finset ℕ) : Prop :=
  ∃ i j : ℕ, i≠j ∧ S={i,j} ∧ dotP (point i-point j) (p (point i)-p (point j))=0

def bad4 (ω : ℂ) (p : Equiv.Perm Point) (S : Finset ℕ) : Prop :=
  ∃ J : List ℕ, J.length=4 ∧ J.Nodup ∧ J.toFinset=S ∧ (directMinor ω p J).det=0

def badCount {α : Type*} (F : Finset α) (b : α→Prop) : ℕ := by
  classical
  exact (F.filter b).card

theorem bad2_nonadmissible (p : Equiv.Perm Point) (hp : ¬PairAdmissible p) :
    1≤badCount twoSets (bad2 p) := by
  classical
  unfold PairAdmissible at hp
  push Not at hp
  obtain ⟨i,j,hij,hz⟩ := hp
  have hi := index_bound i
  have hj := index_bound j
  have hne : index i≠index j := by
    intro h
    have hh := congrArg point h
    rw [point_index,point_index] at hh
    exact hij hh
  have hm : ({index i,index j}:Finset ℕ)∈twoSets := by
    apply mem_powersetCard.mpr
    constructor
    · intro x hx
      simp only [mem_insert,mem_singleton] at hx
      rcases hx with rfl|rfl <;> exact mem_range.mpr (by omega)
    · simp [hne]
  have hb : bad2 p {index i,index j} := ⟨index i,index j,hne,rfl,by simpa [point_index] using hz⟩
  unfold badCount
  exact card_pos.mpr ⟨_,mem_filter.mpr ⟨hm,hb⟩⟩

theorem bad4_admissible (ω : ℂ) (hω : ω^3=1) (hω' : 1+ω+ω^2=0)
    (p : Equiv.Perm Point) (hp : PairAdmissible p) :
    4≤badCount fourSets (bad4 ω p) := by
  classical
  obtain ⟨W,hW,hN,hJ⟩ := four_actual_zero_minors ω hω hω' p hp
  have hc : (W.map List.toFinset).toFinset.card=4 := by
    rw [List.toFinset_card_of_nodup hN,List.length_map,hW]
  unfold badCount
  rw [←hc]
  apply card_le_card
  intro S hs
  rw [List.mem_toFinset,List.mem_map] at hs
  obtain ⟨J,hJ',rfl⟩ := hs
  obtain ⟨hl,hn,hb,hdet⟩ := hJ J hJ'
  refine mem_filter.mpr ⟨?_,⟨J,hl,hn,rfl,hdet⟩⟩
  apply mem_powersetCard.mpr
  refine ⟨?_,by rw [List.toFinset_card_of_nodup hn,hl]⟩
  intro j hj
  exact mem_range.mpr (hb j (List.mem_toFinset.mp hj))

def eventMass (μ : Ω→ℝ) (E : Ω→Prop) : ℝ := by
  classical
  exact ∑ p : Ω, if E p then μ p else 0

theorem expected_count {α : Type*} (F : Finset α) (b : Ω→α→Prop) (μ : Ω→ℝ) :
    (∑ p : Ω,μ p*(badCount F (b p):ℝ))=∑ S ∈ F,eventMass μ (fun p=> b p S) := by
  classical
  have hcard : ∀ p, (badCount F (b p):ℝ)=∑ S ∈ F, if b p S then 1 else 0 := by
    intro p
    unfold badCount
    rw [card_eq_sum_ones,Nat.cast_sum,sum_filter]
    apply sum_congr rfl
    intro S hS
    by_cases hb : b p S <;> simp [hb]
  simp_rw [hcard,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro S hS
  unfold eventMass
  apply sum_congr rfl
  intro p hp
  by_cases hb : b p S <;> simp [hb]

theorem approximate_zero_support
    (ω : ℂ) (hω : ω^3=1) (hω' : 1+ω+ω^2=0)
    (P : Ω→Equiv.Perm Point) (μ : Ω→ℝ) (hn : ∀ p,0≤μ p) (ht : ∑ p,μ p=1)
    (ε₂ ε₄ : ℝ)
    (h2 : ∀ S∈twoSets,eventMass μ (fun p=>bad2 (P p) S)≤ε₂)
    (h4 : ∀ S∈fourSets,eventMass μ (fun p=>bad4 ω (P p) S)≤ε₄) :
    1≤36*ε₂+(126/4)*ε₄ := by
  have hp (p : Ω) :
      1≤(badCount twoSets (bad2 (P p)):ℝ)+(badCount fourSets (bad4 ω (P p)):ℝ)/4 := by
    by_cases h : PairAdmissible (P p)
    · have h4' : (4:ℝ)≤(badCount fourSets (bad4 ω (P p)):ℝ) := by exact_mod_cast bad4_admissible ω hω hω' (P p) h
      have hz : 0≤(badCount twoSets (bad2 (P p)):ℝ) := by positivity
      linarith
    · have h2' : (1:ℝ)≤(badCount twoSets (bad2 (P p)):ℝ) := by exact_mod_cast bad2_nonadmissible (P p) h
      have hz : 0≤(badCount fourSets (bad4 ω (P p)):ℝ) := by positivity
      linarith
  have hh : 1≤(∑ p,μ p*(badCount twoSets (bad2 (P p)):ℝ))+
      (∑ p,μ p*(badCount fourSets (bad4 ω (P p)):ℝ))/4 := by
    calc
      1=∑ p : Ω,μ p*1 := by simp [ht]
      _≤∑ p : Ω,μ p*((badCount twoSets (bad2 (P p)):ℝ)+(badCount fourSets (bad4 ω (P p)):ℝ)/4) :=
        sum_le_sum (fun p _=>mul_le_mul_of_nonneg_left (hp p) (hn p))
      _=_ := by simp only [mul_add,mul_div_assoc,sum_add_distrib,sum_div]
  rw [expected_count,expected_count] at hh
  have h₂ : (∑ S ∈ twoSets,eventMass μ (fun p=>bad2 (P p) S))≤36*ε₂ := by
    calc
      _≤∑ _S ∈ twoSets,ε₂ := sum_le_sum h2
      _=_ := by
        have hc : twoSets.card=36 := by rw [twoSets,card_powersetCard,card_range]; decide
        rw [sum_const,hc,nsmul_eq_mul]
        norm_num
  have h₄ : (∑ S ∈ fourSets,eventMass μ (fun p=>bad4 ω (P p) S))≤126*ε₄ := by
    calc
      _≤∑ _S ∈ fourSets,ε₄ := sum_le_sum h4
      _=_ := by
        have hc : fourSets.card=126 := by rw [fourSets,card_powersetCard,card_range]; decide
        rw [sum_const,hc,nsmul_eq_mul]
        norm_num
  linarith

theorem uniform_error_lower
    (ω : ℂ) (hω : ω^3=1) (hω' : 1+ω+ω^2=0)
    (P : Ω→Equiv.Perm Point) (μ : Ω→ℝ) (hn : ∀ p,0≤μ p) (ht : ∑ p,μ p=1) (ε : ℝ)
    (h2 : ∀ S∈twoSets,eventMass μ (fun p=>bad2 (P p) S)≤ε)
    (h4 : ∀ S∈fourSets,eventMass μ (fun p=>bad4 ω (P p) S)≤ε) : 2/135≤ε := by
  linarith [approximate_zero_support ω hω hω' P μ hn ht ε ε h2 h4]

theorem rank_four_error_lower
    (ω : ℂ) (hω : ω^3=1) (hω' : 1+ω+ω^2=0)
    (P : Ω→Equiv.Perm Point) (μ : Ω→ℝ) (hn : ∀ p,0≤μ p) (ht : ∑ p,μ p=1) (ε : ℝ)
    (h2 : ∀ S∈twoSets,eventMass μ (fun p=>bad2 (P p) S)≤0)
    (h4 : ∀ S∈fourSets,eventMass μ (fun p=>bad4 ω (P p) S)≤ε) : 2/63≤ε := by
  linarith [approximate_zero_support ω hω hω' P μ hn ht 0 ε h2 h4]

end
end TernaryCoupling

#print axioms TernaryCoupling.point_index
#print axioms TernaryCoupling.index_bound
#print axioms TernaryCoupling.index_point_fin
#print axioms TernaryCoupling.index_point
#print axioms TernaryCoupling.normalization_complete
#print axioms TernaryCoupling.phase_pow_mod
#print axioms TernaryCoupling.phase_add
#print axioms TernaryCoupling.phase_sum
#print axioms TernaryCoupling.minor_det_coeff
#print axioms TernaryCoupling.zero_minor_det
#print axioms TernaryCoupling.normalized_minor
#print axioms TernaryCoupling.translation_minor
#print axioms TernaryCoupling.four_actual_zero_minors
#print axioms TernaryCoupling.two_minor_zero
#print axioms TernaryCoupling.positive_mass_nonzero
#print axioms TernaryCoupling.no_ternary_zero_support_coupling
#print axioms TernaryCoupling.omega3_sum
#print axioms TernaryCoupling.omega3_cube
#print axioms TernaryCoupling.omega3_ne_one
#print axioms TernaryCoupling.no_ternary_fourier_zero_support_coupling
#print axioms TernaryCoupling.bad2_nonadmissible
#print axioms TernaryCoupling.bad4_admissible
#print axioms TernaryCoupling.expected_count
#print axioms TernaryCoupling.approximate_zero_support
#print axioms TernaryCoupling.uniform_error_lower
#print axioms TernaryCoupling.rank_four_error_lower
