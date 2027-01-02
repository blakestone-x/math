import Mathlib.Algebra.Module.Submodule.Union
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic

noncomputable section
open Set Submodule
open scoped BigOperators
namespace ZCap
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

abbrev line (a : V) : Submodule ℝ V := Submodule.span ℝ {a}
abbrev plane (a b : V) : Submodule ℝ V := line a ⊔ line b

theorem mem_plane_left (a b : V) : a∈plane a b := Submodule.mem_sup_left (Submodule.mem_span_singleton_self a)
theorem mem_plane_right (a b : V) : b∈plane a b := Submodule.mem_sup_right (Submodule.mem_span_singleton_self b)

theorem plane_mem_iff (a b x : V) : x∈plane a b ↔ ∃ r s : ℝ,r • a+s • b=x := by
  rw [Submodule.mem_sup]
  constructor
  · rintro ⟨u,hu,v,hv,rfl⟩
    obtain ⟨r,rfl⟩:=Submodule.mem_span_singleton.mp hu
    obtain ⟨s,rfl⟩:=Submodule.mem_span_singleton.mp hv
    exact ⟨r,s,rfl⟩
  · rintro ⟨r,s,rfl⟩
    exact ⟨r • a,Submodule.mem_span_singleton.mpr ⟨r,rfl⟩,s • b,Submodule.mem_span_singleton.mpr ⟨s,rfl⟩,rfl⟩

theorem plane_exchange (a b x : V) (hx:x∈plane a b) (hne:x∉line a) : b∈plane a x := by
  obtain ⟨r,s,hr⟩:= (plane_mem_iff a b x).mp hx
  have hs:s≠0 := by
    intro he
    apply hne
    exact Submodule.mem_span_singleton.mpr ⟨r,by simpa [he] using hr⟩
  have hmem : s • b∈plane a x := by
    have h : s • b=x-r • a := by rw [← hr]; abel
    rw [h]
    exact (plane a x).sub_mem (mem_plane_right a x) ((plane a x).smul_mem r (mem_plane_left a x))
  have h := (plane a x).smul_mem s⁻¹ hmem
  simpa [smul_smul,inv_mul_cancel₀ hs] using h

theorem dual_separate (P : Submodule ℝ V) (a : V) (ha:a∉P) :
    ∃ f : Module.Dual ℝ V, f a≠0 ∧ ∀ x∈P,f x=0 := by
  obtain ⟨f,hf,hmap⟩:=Submodule.exists_dual_map_eq_bot_of_notMem ha inferInstance
  refine ⟨f,hf,?_⟩
  intro x hx
  have hmem : f x∈P.map f:=Submodule.mem_map.mpr ⟨x,hx,rfl⟩
  simpa [hmap] using hmem

theorem dual_separate_many {ι : Type*} [Finite ι] (P : Submodule ℝ V) (a : ι→V)
    (ha:∀i,a i∉P) :
    ∃ f : Module.Dual ℝ V,(∀ x∈P,f x=0) ∧ ∀ i,f (a i)≠0 := by
  let Q : Submodule ℝ (Module.Dual ℝ V):=P.dualAnnihilator
  let L (i : ι) : Module.Dual ℝ (Module.Dual ℝ V):=Module.Dual.eval ℝ V (a i)
  have h (i : ι) : ∃ f∈Q,L i f≠0 := by
    obtain ⟨f,hf,hz⟩:=dual_separate P (a i) (ha i)
    exact ⟨f,(Submodule.mem_dualAnnihilator f).mpr hz,hf⟩
  obtain ⟨f,hQ,hf⟩:=Module.Dual.exists_forall_mem_ne_zero_of_forall_exists Q L h
  exact ⟨f,(Submodule.mem_dualAnnihilator f).mp hQ,hf⟩

def kink (x y : ℝ) : ℝ := |x+y|+|x-y|-2*|x|

theorem kink_nonneg (x y : ℝ) : 0≤kink x y := by
  have h:=abs_add_le (x+y) (x-y)
  have he : x+y+(x-y)=2*x:=by ring
  rw [he,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2)] at h
  unfold kink
  linarith

theorem kink_zero_of_small (x y : ℝ) (h:|y|≤|x|) : kink x y=0 := by
  have hy:=abs_le.mp (show |y|≤|x| from h)
  rcases le_total 0 x with hx|hx
  · rw [abs_of_nonneg hx] at hy
    unfold kink
    rw [abs_of_nonneg (by linarith : 0≤x+y),abs_of_nonneg (by linarith : 0≤x-y),abs_of_nonneg hx]
    ring
  · rw [abs_of_nonpos hx] at hy
    unfold kink
    rw [abs_of_nonpos (by linarith : x+y≤0),abs_of_nonpos (by linarith : x-y≤0),abs_of_nonpos hx]
    ring

theorem kink_at_zero (y : ℝ) : kink 0 y=2*|y| := by simp [kink]; ring

theorem exists_small_scale {ι : Type*} [Fintype ι] (x y : ι→ℝ)
    (hz:∀i,x i=0→y i=0) : ∃ t : ℝ,0<t ∧ ∀ i,|t*y i|≤|x i| := by
  classical
  have hh (s : Finset ι) : ∃ t : ℝ,0<t ∧ ∀ i∈s,|t*y i|≤|x i| := by
    induction s using Finset.induction_on with
    | empty=>exact ⟨1,by norm_num,by simp⟩
    | @insert i s hi ih=>
      obtain ⟨t,ht,hbound⟩:=ih
      by_cases hxi:x i=0
      · refine ⟨t,ht,?_⟩
        intro j hj
        rcases Finset.mem_insert.mp hj with rfl|hj
        · simp [hxi,hz j hxi]
        · exact hbound j hj
      · let q := |x i|/(|y i|+1)
        have hq : 0<q := div_pos (abs_pos.mpr hxi) (by positivity)
        let u := min t q
        have hu : 0<u:=lt_min ht hq
        refine ⟨u,hu,?_⟩
        intro j hj
        rcases Finset.mem_insert.mp hj with rfl|hj
        · rw [abs_mul,abs_of_pos hu]
          have h₁ : u≤q:=min_le_right _ _
          have h₂ : q*|y j|≤|x j| := by
            have he : q*(|y j|+1)=|x j| := div_mul_cancel₀ _ (by positivity)
            nlinarith
          exact (mul_le_mul_of_nonneg_right h₁ (abs_nonneg _)).trans h₂
        · rw [abs_mul,abs_of_pos hu]
          have h := hbound j hj
          rw [abs_mul,abs_of_pos ht] at h
          exact (mul_le_mul_of_nonneg_right (min_le_left _ _) (abs_nonneg _)).trans h
  obtain ⟨t,ht,h⟩:=hh Finset.univ
  exact ⟨t,ht,fun i=>h i (Finset.mem_univ i)⟩

def supportSum {ι : Type*} [Fintype ι] (a : ι→V) (w : ι→ℝ) (f : Module.Dual ℝ V) : ℝ :=
  ∑ i,w i*|f (a i)|

theorem support_kink {ι : Type*} [Fintype ι] (a : ι→V) (w : ι→ℝ)
    (f g : Module.Dual ℝ V) (t : ℝ) :
    supportSum a w (f+t • g)+supportSum a w (f-t • g)-2*supportSum a w f =
      ∑ i,w i*kink (f (a i)) (t*g (a i)) := by
  unfold supportSum kink
  simp only [LinearMap.add_apply,LinearMap.sub_apply,LinearMap.smul_apply,smul_eq_mul,mul_add,mul_sub]
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem support_equator_candidate {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) (hs:∀ k,0≤s k)
    (i : ι) (k : κ) (hk:0<s k)
    (he:∀ f : Module.Dual ℝ V,f (a i)=0→supportSum a w f=supportSum b s f) :
    ∃ j : ι,b k∈plane (a i) (a j) := by
  classical
  by_contra! hn
  have hbk : b k∉line (a i) := fun h=>hn i (Submodule.mem_sup_left h)
  obtain ⟨g,hg,hgz⟩:=dual_separate (line (a i)) (b k) hbk
  have hga : g (a i)=0:=hgz _ (Submodule.mem_span_singleton_self _)
  let J := {j : ι // a j∉line (a i)}
  have hJ (j : J) : a j.val∉plane (a i) (b k) := by
    intro hj
    exact hn j.val (plane_exchange _ _ _ hj j.property)
  obtain ⟨f,hf,hfJ⟩:=dual_separate_many (plane (a i) (b k)) (fun j:J=>a j.val) hJ
  have hfa : f (a i)=0:=hf _ (mem_plane_left _ _)
  have hfb : f (b k)=0:=hf _ (mem_plane_right _ _)
  have hzero (j : ι) : f (a j)=0→g (a j)=0 := by
    intro hh
    by_contra hh'
    have hj : a j∉line (a i):=fun hj=>hh' (hgz _ hj)
    exact hfJ ⟨j,hj⟩ hh
  obtain ⟨t,ht,hts⟩:=exists_small_scale (fun j=>f (a j)) (fun j=>g (a j)) hzero
  have hz : (∑ j,w j*kink (f (a j)) (t*g (a j)))=0 := by
    apply Finset.sum_eq_zero
    intro j _
    rw [kink_zero_of_small _ _ (hts j),mul_zero]
  have hpos : 0 < ∑ j,s j*kink (f (b j)) (t*g (b j)) := by
    have hh : 0<s k*kink (f (b k)) (t*g (b k)) := by
      rw [hfb,kink_at_zero]
      exact mul_pos hk (mul_pos (by norm_num) (abs_pos.mpr (mul_ne_zero ht.ne' hg)))
    exact hh.trans_le (Finset.single_le_sum (fun j _=>mul_nonneg (hs j) (kink_nonneg (f (b j)) (t*g (b j)))) (Finset.mem_univ k))
  have hp : (f+t • g) (a i)=0:=by simp [hfa,hga]
  have hm : (f-t • g) (a i)=0:=by simp [hfa,hga]
  rw [← support_kink] at hz hpos
  rw [he _ hp,he _ hm,he _ hfa] at hz
  linarith

end ZCap

#print axioms ZCap.line
#print axioms ZCap.plane
#print axioms ZCap.mem_plane_left
#print axioms ZCap.mem_plane_right
#print axioms ZCap.plane_mem_iff
#print axioms ZCap.plane_exchange
#print axioms ZCap.dual_separate
#print axioms ZCap.dual_separate_many
#print axioms ZCap.kink
#print axioms ZCap.kink_nonneg
#print axioms ZCap.kink_zero_of_small
#print axioms ZCap.kink_at_zero
#print axioms ZCap.exists_small_scale
#print axioms ZCap.supportSum
#print axioms ZCap.support_kink
#print axioms ZCap.support_equator_candidate
