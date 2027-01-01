import BPS.HessSplit
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
open scoped BigOperators
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def inactiveProjection (s : ι→ℝ) : Directions ι →ₗ[ℝ] (inactive s→ℝ) :=
  { toFun := fun p i=>p.2.2 i.1
    map_add' := by intros; rfl
    map_smul' := by intros; rfl }

noncomputable def inactiveEmbed (s : ι→ℝ) : (inactive s→ℝ) →ₗ[ℝ] Directions ι := by
  classical
  exact {
    toFun := fun w => (0,0,fun i=>if h:s i=0 then w ⟨i,h⟩ else 0)
    map_add' := by
      intro x y
      apply Prod.ext
      · simp
      · apply Prod.ext
        · simp
        · funext i
          by_cases h:s i=0 <;> simp [h]
    map_smul' := by
      intro r x
      apply Prod.ext
      · simp
      · apply Prod.ext
        · simp
        · funext i
          by_cases h:s i=0 <;> simp [h] }

omit [Fintype ι] [DecidableEq ι] in
theorem inactive_embed_left_inverse (s : ι→ℝ) :
    Function.LeftInverse (inactiveProjection s) (inactiveEmbed s) := by
  classical
  intro w
  funext i
  change (if h:s i.1=0 then w ⟨i.1,h⟩ else 0)=w i
  simp [i.2]

def NegativeDefiniteOn (t : ℝ) (s : ι→ℝ) (W : Submodule ℝ (Directions ι)) : Prop :=
  ∀p∈W,p≠0 → hessQ t s p<0

theorem index_upper_bound {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (W : Submodule ℝ (Directions ι))
    (hW : NegativeDefiniteOn t s W) :
    Module.finrank ℝ W ≤ Nat.card (inactive s) := by
  classical
  letI : Fintype (inactive s) := by unfold inactive; infer_instance
  have hproj : Function.Injective ((inactiveProjection s).comp W.subtype) := by
    apply (LinearMap.ker_eq_bot).1
    apply bot_unique
    intro p hp
    change p=0
    have hzero : (inactiveProjection s) (p:Directions ι)=0 := LinearMap.mem_ker.mp hp
    by_contra! hne
    have hn : (p:Directions ι)≠0 := by intro h; exact hne (Subtype.ext h)
    have hw (i : ι) (hi : s i=0) : (p:Directions ι).2.2 i=0 := congrFun hzero ⟨i,hi⟩
    have H := hessQ_positive_on_complement ht ht2 s hs (p:Directions ι).1 (p:Directions ι).2.1 (p:Directions ι).2.2 hw hn
    have H' := hW p p.2 hn
    exact (lt_asymm H H')
  have h := LinearMap.finrank_le_finrank_of_injective hproj
  rw [Module.finrank_pi] at h
  simpa [Nat.card_eq_fintype_card] using h

theorem index_attained {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) :
    ∃ W : Submodule ℝ (Directions ι), NegativeDefiniteOn t s W ∧ Module.finrank ℝ W=Nat.card (inactive s) := by
  classical
  letI : Fintype (inactive s) := by unfold inactive; infer_instance
  refine ⟨(inactiveEmbed s).range,?_,?_⟩
  · intro p hp hn
    obtain ⟨w,rfl⟩ := hp
    let w' : ι→ℝ := fun i=>if h:s i=0 then w ⟨i,h⟩ else 0
    change hessQ t s (0,0,w')<0
    apply hessQ_negative_on_inactive ht ht2 s hs w'
    · intro i hi; simp [w',hi]
    · intro H
      apply hn
      change (0,0,w')=(0:Directions ι)
      rw [H]; rfl
  · rw [LinearMap.finrank_range_of_inj (inactive_embed_left_inverse s).injective,Module.finrank_pi,Nat.card_eq_fintype_card]

theorem exact_Morse_index {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) :
    (∀ W : Submodule ℝ (Directions ι),NegativeDefiniteOn t s W →
         Module.finrank ℝ W≤Nat.card (inactive s)) ∧
    (∃ W : Submodule ℝ (Directions ι),NegativeDefiniteOn t s W ∧
         Module.finrank ℝ W=Nat.card (inactive s)) :=
    ⟨fun W hW=>index_upper_bound ht ht2 s hs W hW,index_attained ht ht2 s hs⟩

-- The directional quadratic form has no nonzero radical in the coordinates used above.
theorem nondegenerate_directional_Hessian {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (p : Directions ι)
    (hrad : ∀v : Directions ι,hessQ t s (p+v)=hessQ t s p+hessQ t s v) :
    p=0 := by
  classical
  let v : Directions ι := (0,0,inactivePart s p.2.2)
  let u : Directions ι := (p.1,p.2.1,activePart s p.2.2)
  have hp : p=u+v := by
    apply Prod.ext
    · simp [u,v]
    · apply Prod.ext
      · simp [u,v]
      · exact (parts_add s p.2.2).symm
  have hsplit : hessQ t s p=hessQ t s u+hessQ t s v :=
    hessQ_orthogonal_split ht ht2 s hs p.1 p.2.1 p.2.2
  have huv : hessQ t s (u+v+v)=hessQ t s u+4*hessQ t s v := by
    -- double the inactive component; the cross square is unaffected.
    change hessQ t s (p.1+0+0,p.2.1+0+0,activePart s p.2.2+inactivePart s p.2.2+inactivePart s p.2.2)=_
    simp only [add_zero]
    have hsplit' := hessQ_orthogonal_split ht ht2 s hs p.1 p.2.1
      (activePart s p.2.2+inactivePart s p.2.2+inactivePart s p.2.2)
    have ha : activePart s (activePart s p.2.2+inactivePart s p.2.2+inactivePart s p.2.2)=activePart s p.2.2 := by
      funext i; by_cases h:s i=0 <;> simp [activePart,inactivePart,h,Pi.add_apply]
    have hv : inactivePart s (activePart s p.2.2+inactivePart s p.2.2+inactivePart s p.2.2)=fun i=>2*inactivePart s p.2.2 i := by
      funext i; by_cases h:s i=0 <;> simp [activePart,inactivePart,h,Pi.add_apply]; ring
    rw [ha,hv] at hsplit'
    rw [hsplit']
    unfold u v
    simp only [hessQ_formula ht ht2 s hs,Pi.zero_apply,zero_pow (by norm_num : 2≠(0:ℕ)),zero_div,add_zero,mul_zero,zero_add]
    unfold linearWeight
    simp only [show ∀i,2*s i*(2*inactivePart s p.2.2 i)/q (s i)=2*(2*s i*inactivePart s p.2.2 i/q (s i)) from fun i=>by ring,←Finset.mul_sum]
    -- rewrite the doubled pure-inactive quadratic.
    have he : (∑i,longCoefficient t s i*(2*inactivePart s p.2.2 i)^2)=4*(∑i,longCoefficient t s i*(inactivePart s p.2.2 i)^2) := by
      rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; ring
    rw [he]
    ring
  have hvzero : hessQ t s v=0 := by
    have H := hrad v
    rw [hp,huv,←hp,hsplit] at H
    linarith
  have hvpart : inactivePart s p.2.2=0 := by
    by_contra H
    have H' := hessQ_negative_on_inactive ht ht2 s hs (inactivePart s p.2.2) (fun i hi=>by simp [inactivePart,hi]) H
    change hessQ t s v<0 at H'
    linarith
  have hv0 : v=0 := by change (0,0,inactivePart s p.2.2)=(0:Directions ι); rw [hvpart]; rfl
  have hu_eq : p=u := by rw [hp,hv0,add_zero]
  have hqzero : hessQ t s p=0 := by
    have H := hrad p
    have he : hessQ t s (p+p)=4*hessQ t s p := by
      rcases p with ⟨a,b,c⟩
      change hessQ t s (a+a,b+b,c+c)=4*hessQ t s (a,b,c)
      simp only [hessQ_formula ht ht2 s hs,Pi.add_apply]
      unfold linearWeight
      have hT : (∑i,(transCoefficient t s i*((a i+a i)^2/2+(b i+b i)^2/6)+longCoefficient t s i*(c i+c i)^2))=4*(∑i,(transCoefficient t s i*((a i)^2/2+(b i)^2/6)+longCoefficient t s i*(c i)^2)) := by
        rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; ring
      have hL : (∑i,2*s i*(c i+c i)/q (s i))=2*(∑i,2*s i*c i/q (s i)) := by
        rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; ring
      rw [hT]; simp only [Pi.add_apply]; rw [hL]; ring
    linarith
  by_contra H
  have hw : ∀i,s i=0 → p.2.2 i=0 := by
    intro i hi
    have H := congrFun hvpart i
    simp [inactivePart,hi] at H
    exact H
  have H' := hessQ_positive_on_complement ht ht2 s hs p.1 p.2.1 p.2.2 hw H
  linarith

end BPS

#print axioms BPS.inactive_embed_left_inverse
#print axioms BPS.index_upper_bound
#print axioms BPS.index_attained
#print axioms BPS.exact_Morse_index
#print axioms BPS.nondegenerate_directional_Hessian
