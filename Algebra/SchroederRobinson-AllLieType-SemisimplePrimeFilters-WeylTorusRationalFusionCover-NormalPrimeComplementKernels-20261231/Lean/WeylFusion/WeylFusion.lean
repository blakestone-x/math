import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Group
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FieldSimp
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
noncomputable section
namespace WeylFusion
open MulAction
open scoped BigOperators
variable {W X : Type*} [Group W] [Fintype W] [MulAction W X]
local instance orbitFinite (x:X) : Finite (orbit W x) :=
  Finite.of_surjective (fun g:W=> (⟨g•x,mem_orbit_iff.2 ⟨g,rfl⟩⟩ : orbit W x)) (by rintro ⟨y,hy⟩; obtain ⟨g,hg⟩:=mem_orbit_iff.1 hy; exact ⟨g,Subtype.ext hg⟩)
local instance orbitFintype (x:X) : Fintype (orbit W x) := Fintype.ofFinite _
local instance stabFintype (x:X) : Fintype (stabilizer W x) := by classical infer_instance
abbrev Solution (F:X→X) (x:X) := {w:W // w•F x=x}
local instance solFintype (F:X→X) (x:X) : Fintype (Solution (W:=W) F x) := by classical infer_instance
def solEquivStab (F : X→X) (x : X) (w : W) (hw:w•F x=x) : stabilizer W x ≃ Solution (W:=W) F x where
  toFun h := ⟨h.val*w,by rw [mul_smul,hw]; exact mem_stabilizer_iff.1 h.property⟩
  invFun g := ⟨g.val*w⁻¹,by
    apply mem_stabilizer_iff.2
    have h : w⁻¹•x=F x := calc
      w⁻¹•x=w⁻¹•(w•F x) := congrArg (fun z=>w⁻¹•z) hw.symm
      _=F x := inv_smul_smul _ _
    rw [mul_smul,h]; exact g.property⟩
  left_inv h := Subtype.ext (by simp)
  right_inv h := Subtype.ext (by simp)
omit [Fintype W] in
theorem exists_solution_iff (F:X→X) (x:X) :
    Nonempty (Solution (W:=W) F x) ↔ F x∈orbit W x := by
  constructor
  · rintro ⟨⟨w,hw⟩⟩
    exact mem_orbit_iff.2 ⟨w⁻¹,calc w⁻¹ • x = w⁻¹ • (w • F x) := congrArg (fun z=>w⁻¹•z) hw.symm
      _ = F x := inv_smul_smul w (F x)⟩
  · intro h
    obtain ⟨w,hw⟩ := mem_orbit_iff.1 h
    exact ⟨⟨w⁻¹,by rw [←hw,inv_smul_smul]⟩⟩
def orbitTwistEquiv (F:X→X) (x:X) (hF:∀ y∈orbit W x,F y∈orbit W x) :
    (Σ y:orbit W x, Solution (W:=W) F y.val) ≃ W := by
  classical
  let e (y:orbit W x) : stabilizer W x ≃ Solution (W:=W) F y.val := by
    have hrel : orbitRel W X y.val x := (orbitRel_apply).2 y.property
    have hy : F y.val∈orbit W y.val := by rw [orbit_eq_iff.2 y.property]; exact hF y.val y.property
    let w := Classical.choice ((exists_solution_iff F y.val).2 hy)
    exact (stabilizerEquivStabilizerOfOrbitRel hrel).symm.toEquiv.trans (solEquivStab F y.val w.val w.property)
  exact (Equiv.sigmaCongrRight (fun y=>(e y).symm)).trans ((Equiv.sigmaEquivProd _ _).trans (orbitProdStabilizerEquivGroup W x))
theorem orbit_twisted_count (F:X→X) (x:X) (hF:∀ y∈orbit W x,F y∈orbit W x) :
    (∑ y : orbit W x,Fintype.card (Solution (W:=W) F y.val))=Fintype.card W := by
  rw [←Fintype.card_sigma]
  exact Fintype.card_congr (orbitTwistEquiv F x hF)
omit [Fintype W] in
theorem no_solution_outside (F:X→X) (x:X) (h:F x∉orbit W x) :
    IsEmpty (Solution (W:=W) F x) := ⟨fun w=>h ((exists_solution_iff F x).1 ⟨w⟩)⟩
section Selected
variable {I : Type*} [Fintype I]
abbrev SelectedFixed (rep:I→X) (F:X→X) (w:W) :=
  {t:X // (∃ i,t∈orbit W (rep i)) ∧ w•F t=t}
def pairReindex (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j) :
    (Σ i:I, Σ t:orbit W (rep i), Solution (W:=W) F t.val) ≃
      (Σ w:W, SelectedFixed rep F w) := by
  classical
  let g : (Σ i:I, Σ t:orbit W (rep i), Solution (W:=W) F t.val) →
      (Σ w:W, SelectedFixed rep F w) :=
    fun p=>⟨p.2.2.val,⟨p.2.1.val,⟨⟨p.1,p.2.1.property⟩,p.2.2.property⟩⟩⟩
  refine Equiv.ofBijective g ⟨?_,?_⟩
  · rintro ⟨i,⟨x,hx⟩,⟨w,hw⟩⟩ ⟨j,⟨y,hy⟩,⟨v,hv⟩⟩ h
    have hwv : w=v := congrArg Sigma.fst h
    have hxy : x=y := congrArg (fun p=>p.2.val) h
    subst v
    subst y
    have hij := hdisj i j x hx hy
    subst j
    rfl
  · rintro ⟨w,⟨x,hx,hw⟩⟩
    obtain ⟨i,hi⟩ := hx
    exact ⟨⟨i,⟨x,hi⟩,⟨w,hw⟩⟩,rfl⟩
def weightedPairEquiv (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j)
    (hstable:∀ i,∀ t∈orbit W (rep i),F t∈orbit W (rep i)) :
    (Σ w:W, SelectedFixed rep F w) ≃ I×W :=
  (pairReindex rep F hdisj).symm.trans
    ((Equiv.sigmaCongrRight (fun i=>orbitTwistEquiv F (rep i) (hstable i))).trans (Equiv.sigmaEquivProd _ _))
local instance selectedFixedFinite (rep:I→X) (F:X→X) (w:W) :
    Finite (SelectedFixed rep F w) := by
  classical
  let a : SelectedFixed rep F w→Σ i:I, orbit W (rep i) := fun t=>⟨Classical.choose t.property.1,⟨t.val,Classical.choose_spec t.property.1⟩⟩
  apply Finite.of_injective a
  intro t u h
  exact Subtype.ext (congrArg (fun p=>p.2.val) h)
local instance selectedFixedFintype (rep:I→X) (F:X→X) (w:W) :
    Fintype (SelectedFixed rep F w) := Fintype.ofFinite _
theorem weighted_twisted_class_formula {R : Type*} [AddCommMonoid R]
    (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j)
    (hstable:∀ i,∀ t∈orbit W (rep i),F t∈orbit W (rep i))
    (f:X→R) (hf:∀ i,∀ t∈orbit W (rep i), f t=f (rep i)) :
    (∑ w:W, ∑ t:SelectedFixed rep F w, f t.val)=Fintype.card W • ∑ i:I,f (rep i) := by
  classical
  rw [←Fintype.sum_sigma (fun x : Σ w:W,SelectedFixed rep F w=>f x.2.val)]
  calc
    (∑ x:Σ w:W,SelectedFixed rep F w,f x.2.val)=
      ∑ y:I×W,f (rep y.1) := by
      apply Fintype.sum_equiv (weightedPairEquiv rep F hdisj hstable)
      intro x
      let p := (pairReindex rep F hdisj).symm x
      have he := (pairReindex rep F hdisj).apply_symm_apply x
      have hx : p.2.1.val=x.2.val := congrArg (fun y=>y.2.val) he
      change f x.2.val=f (rep p.1)
      rw [←hx]
      exact hf p.1 _ p.2.1.property
    _ = _ := by rw [Fintype.sum_prod_type]; simp [Finset.sum_nsmul]
theorem weighted_twisted_pair_formula {R : Type*} [AddCommMonoid R]
    (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j)
    (hstable:∀ i,∀ t∈orbit W (rep i),F t∈orbit W (rep i))
    (f:∀ w:W,SelectedFixed rep F w→R) (weight:I→R)
    (hf:∀ i w (t:SelectedFixed rep F w), t.val∈orbit W (rep i)→f w t=weight i) :
    (∑ w:W, ∑ t:SelectedFixed rep F w, f w t)=Fintype.card W • ∑ i:I,weight i := by
  classical
  rw [←Fintype.sum_sigma (fun x : Σ w:W,SelectedFixed rep F w=>f x.1 x.2)]
  calc
    (∑ x:Σ w:W,SelectedFixed rep F w,f x.1 x.2)=
      ∑ y:I×W,weight y.1 := by
      apply Fintype.sum_equiv (weightedPairEquiv rep F hdisj hstable)
      intro x
      let p := (pairReindex rep F hdisj).symm x
      have he := (pairReindex rep F hdisj).apply_symm_apply x
      have hx : p.2.1.val=x.2.val := congrArg (fun y=>y.2.val) he
      change f x.1 x.2=weight p.1
      exact hf p.1 x.1 x.2 (hx ▸ p.2.1.property)
    _ = _ := by rw [Fintype.sum_prod_type]; simp [Finset.sum_nsmul]
end Selected
omit [Fintype W] in
theorem stable_from_representative (F:X→X) (σ:W→W)
    (hσ:∀ w x,F (w•x)=σ w•F x) (x:X) (hx:F x∈orbit W x) :
    ∀ y∈orbit W x,F y∈orbit W x := by
  intro y hy
  obtain ⟨w,rfl⟩ := mem_orbit_iff.1 hy
  obtain ⟨v,hv⟩ := mem_orbit_iff.1 hx
  exact mem_orbit_iff.2 ⟨σ w*v,by rw [mul_smul,hv,hσ]⟩
omit [Fintype W] in
theorem no_twist_of_unstable (F:X→X) (σ:W→W)
    (hσ:∀ w x,F (w•x)=σ w•F x) (x:X) (hx:F x∉orbit W x) :
    ∀ y∈orbit W x,IsEmpty (Solution (W:=W) F y) := by
  intro y hy
  apply no_solution_outside
  intro hyF
  have hrel : orbit W y=orbit W x := orbit_eq_iff.2 hy
  have hxx : x∈orbit W y := by rw [hrel];exact mem_orbit_self _
  have hh := stable_from_representative F σ hσ y hyF x hxx
  exact hx (hrel ▸ hh)
section Filter
variable {A : Type*} [CommGroup A]
def orderFilter (P:ℕ→Prop) (h1:P 1)
    (hdown:∀ a b,a∣b→P b→P a)
    (hlcm:∀ a b,P a→P b→P (a.lcm b)) : Subgroup A where
  carrier:={a|P (orderOf a)}
  one_mem' := by simpa using h1
  mul_mem' := fun {a b} ha hb=>hdown _ _ ((Commute.all a b).orderOf_mul_dvd_lcm) (hlcm _ _ ha hb)
  inv_mem' := by intro a ha; change P (orderOf a⁻¹); change P (orderOf a) at ha; simpa using ha
theorem mem_orderFilter (P:ℕ→Prop) (h1:P 1) (hdown:∀ a b,a∣b→P b→P a)
    (hlcm:∀ a b,P a→P b→P (a.lcm b)) (x:A) :
    x∈orderFilter P h1 hdown hlcm↔P (orderOf x) := Iff.rfl
def divisorFilter (n:ℕ) : Subgroup A :=
  orderFilter (fun d=>d∣n) (one_dvd n) (fun _ _ h hh=>h.trans hh) (fun _ _ h hh=>Nat.lcm_dvd h hh)
theorem mem_divisorFilter (n:ℕ) (x:A) : x∈divisorFilter n↔x^n=1 :=
  orderOf_dvd_iff_pow_eq_one
end Filter
section PermutationCover
local instance propDecidable (p : Prop) : Decidable p := Classical.propDecidable p
variable {H : Type*} [Group H] [Fintype H]
abbrev Transporter (A:Subgroup H) (x:H) := {g:H // g⁻¹*x*g∈A}
abbrev CosetFixed (A:Subgroup H) (x:H) := {q:H ⧸ A // x•q=q}
abbrev Central (x:H) := Subgroup.centralizer ({x}:Set H)
abbrev ClassMeet (A:Subgroup H) (x:H) := {a:A // IsConj x a.val}
local instance transportFintype (A:Subgroup H) (x:H) : Fintype (Transporter A x) := by classical infer_instance
local instance cosetFintype (A:Subgroup H) : Fintype (H⧸A) := Fintype.ofFinite _
local instance fixFintype (A:Subgroup H) (x:H) : Fintype (CosetFixed A x) := by classical infer_instance
local instance subFintype (A:Subgroup H) : Fintype A := by classical infer_instance
local instance meetFintype (A:Subgroup H) (x:H) : Fintype (ClassMeet A x) := by classical infer_instance
omit [Fintype H] in
theorem fixed_coset_iff (A:Subgroup H) (x g:H) :
    x•(g:H⧸A)=(g:H⧸A)↔g⁻¹*x*g∈A := by
  rw [eq_comm,MulAction.Quotient.smul_mk,QuotientGroup.eq]
  simp [smul_eq_mul,mul_assoc]
def transportCosetEquiv (A:Subgroup H) (x:H) :
    Transporter A x ≃ CosetFixed A x × A := by
  let e : H≃(H⧸A)×A := Subgroup.groupEquivQuotientProdSubgroup
  have hf : ∀ g:H,(e g).1=(g:H⧸A) := by intro g; rfl
  let E := e.subtypeEquiv (p:=fun g=>g⁻¹*x*g∈A) (q:=fun p=>x•p.1=p.1)
    (fun g=>by change g⁻¹*x*g∈A ↔ x•(e g).1=(e g).1; rw [hf,fixed_coset_iff])
  exact E.trans {
    toFun:=fun p=> (⟨p.val.1,p.property⟩,p.val.2)
    invFun:=fun p=>⟨(p.1.val,p.2),p.1.property⟩
    left_inv:=fun p=>rfl
    right_inv:=fun p=>rfl }
theorem transport_coset_count (A:Subgroup H) (x:H) :
    Fintype.card (Transporter A x)=Fintype.card (CosetFixed A x)*Fintype.card A := by
  rw [←Fintype.card_prod]
  exact Fintype.card_congr (transportCosetEquiv A x)
abbrev ConjFiber (x y:H) := {g:H // g⁻¹*x*g=y}
local instance cfFintype (x y:H) : Fintype (ConjFiber x y) := by classical infer_instance
def fiberCentralEquiv (x y:H) (a:H) (ha:a⁻¹*x*a=y) :
    Central x ≃ ConjFiber x y where
  toFun c := ⟨c.val*a,by
    have hc := Subgroup.mem_centralizer_singleton_iff.1 c.property
    calc (c.val*a)⁻¹*x*(c.val*a)=a⁻¹*(c.val⁻¹*x*c.val)*a := by group
      _=a⁻¹*x*a := by
        have hh : c.val⁻¹*x*c.val=x := calc
          c.val⁻¹*x*c.val=c.val⁻¹*(x*c.val) := mul_assoc ..
          _=c.val⁻¹*(c.val*x) := congrArg (fun z=>c.val⁻¹*z) hc.symm
          _=x := inv_mul_cancel_left _ _
        rw [hh]
      _=y := ha⟩
  invFun g := ⟨g.val*a⁻¹,by
    apply Subgroup.mem_centralizer_singleton_iff.2
    have hg := g.property
    calc (g.val*a⁻¹)*x=g.val*(a⁻¹*x*a)*a⁻¹ := by group
      _=g.val*(g.val⁻¹*x*g.val)*a⁻¹ := by rw [ha,hg]
      _=x*(g.val*a⁻¹) := by group⟩
  left_inv c := Subtype.ext (by simp)
  right_inv g := Subtype.ext (by simp)
def transporterClassEquiv (A:Subgroup H) (x:H) :
    Transporter A x ≃ Σ a:ClassMeet A x,ConjFiber x a.val.val where
  toFun g := ⟨⟨⟨g.val⁻¹*x*g.val,g.property⟩,isConj_iff.2 ⟨g.val⁻¹,by simp⟩⟩,⟨g.val,rfl⟩⟩
  invFun p := ⟨p.2.val,p.2.property.symm ▸ p.1.val.property⟩
  left_inv g := rfl
  right_inv p := by
    rcases p with ⟨⟨⟨a,ha⟩,hc⟩,⟨g,hg⟩⟩
    change g⁻¹*x*g=a at hg
    subst a
    rfl
def classCentralEquiv (A:Subgroup H) (x:H) :
    Transporter A x ≃ ClassMeet A x × Central x := by
  classical
  let E (a:ClassMeet A x) : Central x ≃ ConjFiber x a.val.val := by
    obtain ⟨g,hg⟩ := Classical.indefiniteDescription _ (isConj_iff.1 a.property)
    exact fiberCentralEquiv x a.val.val g⁻¹ (by simpa using hg)
  exact (transporterClassEquiv A x).trans ((Equiv.sigmaCongrRight (fun a=>(E a).symm)).trans (Equiv.sigmaEquivProd _ _))
theorem transport_class_count (A:Subgroup H) (x:H) :
    Fintype.card (Transporter A x)=Fintype.card (ClassMeet A x)*Fintype.card (Central x) := by
  rw [←Fintype.card_prod]
  exact Fintype.card_congr (classCentralEquiv A x)
theorem fixed_char_count (A:Subgroup H) (x:H) :
    Fintype.card A*Fintype.card (CosetFixed A x)=
      Fintype.card (ClassMeet A x)*Fintype.card (Central x) := by
  rw [mul_comm,←transport_coset_count,transport_class_count]
theorem classMeet_sum (A:Subgroup H) (x:H) :
    Fintype.card (ClassMeet A x)=∑ a:A, (if IsConj x a.val then 1 else 0 : ℕ) := by
  classical
  rw [Fintype.card_subtype,←Finset.sum_filter]
  simp
section Join
attribute [local instance] selectedFixedFinite selectedFixedFintype
variable {I : Type*} [Fintype I]
theorem weighted_torus_rows {R:Type*} [AddCommMonoid R]
    (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j)
    (hstable:∀ i,∀ t∈orbit W (rep i),F t∈orbit W (rep i))
    (B:W→Subgroup H) (e:∀ w,SelectedFixed rep F w≃B w) (r:I→H)
    (hclass:∀ i w (t:SelectedFixed rep F w),t.val∈orbit W (rep i)→IsConj (r i) (e w t).val)
    (f:H→R) (hf:∀ a b,IsConj a b→f a=f b) :
    (∑ w:W, ∑ b:B w,f b.val)=Fintype.card W • ∑ i:I,f (r i) := by
  classical
  have hh := weighted_twisted_pair_formula rep F hdisj hstable
    (fun w t=>f (e w t).val) (fun i=>f (r i)) (fun i w t ht=>(hf _ _ (hclass i w t ht)).symm)
  rw [←hh]
  apply Finset.sum_congr rfl
  intro w _
  exact Fintype.sum_equiv (e w).symm _ _ (fun b=>by simp)
theorem class_incidence_count
    (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j)
    (hstable:∀ i,∀ t∈orbit W (rep i),F t∈orbit W (rep i))
    (B:W→Subgroup H) (e:∀ w,SelectedFixed rep F w≃B w) (r:I→H)
    (hclass:∀ i w (t:SelectedFixed rep F w),t.val∈orbit W (rep i)→IsConj (r i) (e w t).val)
    (hdist:∀ i j,IsConj (r i) (r j)→i=j) (x:H) :
    (∑ w:W,Fintype.card (ClassMeet (B w) x))=
      if ∃ i,IsConj x (r i) then Fintype.card W else 0 := by
  classical
  have hf : ∀ a b,IsConj a b→(if IsConj x a then 1 else 0 : ℕ)=(if IsConj x b then 1 else 0) := by
    intro a b hab
    have h : IsConj x a↔IsConj x b := ⟨fun h=>h.trans hab,fun h=>h.trans hab.symm⟩
    by_cases ha:IsConj x a
    · rw [if_pos ha,if_pos (h.1 ha)]
    · rw [if_neg ha,if_neg (fun hb=>ha (h.2 hb))]
  simp_rw [classMeet_sum]
  rw [weighted_torus_rows rep F hdisj hstable B e r hclass _ hf]
  split_ifs with h
  · obtain ⟨i,hi⟩ := h
    have hh : (∑ j:I, (if IsConj x (r j) then 1 else 0 : ℕ))=1 := by
      rw [Fintype.sum_eq_single i]
      · rw [if_pos hi]
      · intro j hj
        have hnot : ¬IsConj x (r j) := fun hjc=>hj (hdist j i (hjc.symm.trans hi))
        rw [if_neg hnot]
    rw [hh,nsmul_eq_mul,mul_one]
    rfl
  · have hz : (∑ j:I, (if IsConj x (r j) then 1 else 0 : ℕ))=0 := by
      apply Finset.sum_eq_zero
      intro j _
      rw [if_neg (fun hj=>h ⟨j,hj⟩)]
    rw [hz,nsmul_zero]
theorem rational_fusion_cover_nat
    (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j)
    (hstable:∀ i,∀ t∈orbit W (rep i),F t∈orbit W (rep i))
    (B:W→Subgroup H) (e:∀ w,SelectedFixed rep F w≃B w) (r:I→H)
    (hclass:∀ i w (t:SelectedFixed rep F w),t.val∈orbit W (rep i)→IsConj (r i) (e w t).val)
    (hdist:∀ i j,IsConj (r i) (r j)→i=j) (x:H) :
    (∑ w:W,Fintype.card (B w)*Fintype.card (CosetFixed (B w) x))=
      Fintype.card W * (if ∃ i,IsConj x (r i) then Fintype.card (Central x) else 0) := by
  classical
  simp_rw [fixed_char_count]
  rw [←Finset.sum_mul,class_incidence_count rep F hdisj hstable B e r hclass hdist]
  split_ifs <;> simp
theorem rational_fusion_cover
    (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j)
    (hstable:∀ i,∀ t∈orbit W (rep i),F t∈orbit W (rep i))
    (B:W→Subgroup H) (e:∀ w,SelectedFixed rep F w≃B w) (r:I→H)
    (hclass:∀ i w (t:SelectedFixed rep F w),t.val∈orbit W (rep i)→IsConj (r i) (e w t).val)
    (hdist:∀ i j,IsConj (r i) (r j)→i=j) (x:H) :
    (∑ w:W,(Fintype.card (B w):ℚ)/(Fintype.card W:ℚ)*Fintype.card (CosetFixed (B w) x))=
      ((if ∃ i,IsConj x (r i) then Fintype.card (Central x) else 0 : ℕ):ℚ) := by
  classical
  have h : (∑ w:W,(Fintype.card (B w):ℚ)*Fintype.card (CosetFixed (B w) x))=
      (Fintype.card W:ℚ)*((if ∃ i,IsConj x (r i) then Fintype.card (Central x) else 0 : ℕ):ℚ) := by
    exact_mod_cast rational_fusion_cover_nat rep F hdisj hstable B e r hclass hdist x
  have hw : (Fintype.card W:ℚ)≠0 := by exact_mod_cast Fintype.card_ne_zero
  simp_rw [div_mul_eq_mul_div]
  simp_rw [div_eq_mul_inv]
  rw [←Finset.sum_mul,h]
  field_simp
omit [Fintype H] in
theorem lift_fusion_cover {E:Type*} [Group E] [Fintype E]
    (rep:I→X) (F:X→X)
    (hdisj:∀ i j,∀ t:X,t∈orbit W (rep i)→t∈orbit W (rep j)→i=j)
    (hstable:∀ i,∀ t∈orbit W (rep i),F t∈orbit W (rep i))
    (B:W→Subgroup H) (e:∀ w,SelectedFixed rep F w≃B w) (r:I→H)
    (hclass:∀ i w (t:SelectedFixed rep F w),t.val∈orbit W (rep i)→IsConj (r i) (e w t).val)
    (hdist:∀ i j,IsConj (r i) (r j)→i=j)
    (π:E→*H) (L:W→Subgroup E) (l:∀ w,L w≃B w)
    (hl:∀ w (a:L w),π a.val=(l w a).val) (s:I→E)
    (hs:∀ i,π (s i)=r i)
    (hreflect:∀ i w (a:L w),IsConj (r i) (π a.val)→IsConj (s i) a.val)
    (x:E) :
    (∑ w:W,(Fintype.card (L w):ℚ)/(Fintype.card W:ℚ)*Fintype.card (CosetFixed (L w) x))=
      ((if ∃ i,IsConj x (s i) then Fintype.card (Central x) else 0 : ℕ):ℚ) := by
  let ee : ∀ w,SelectedFixed rep F w≃L w := fun w=>(e w).trans (l w).symm
  have hclassE : ∀ i w (t:SelectedFixed rep F w),t.val∈orbit W (rep i)→IsConj (s i) (ee w t).val := by
    intro i w t ht
    apply hreflect i w
    rw [hl]
    change IsConj (r i) ((l w ((l w).symm (e w t))).val)
    simpa using hclass i w t ht
  have hd : ∀ i j,IsConj (s i) (s j)→i=j := by
    intro i j hij
    obtain ⟨g,hg⟩ := isConj_iff.1 hij
    apply hdist
    apply isConj_iff.2
    refine ⟨π g,?_⟩
    simpa [map_mul,map_inv,hs] using congrArg π hg
  exact rational_fusion_cover rep F hdisj hstable L ee s hclassE hd x
end Join
end PermutationCover
section SubgroupFusion
variable {G : Type*} [Group G]
theorem subgroup_fusion (K:Subgroup G) (x y:K)
    (hfactor:∀ g:G,∃ h:K,∃ c:Subgroup.centralizer ({x.val}:Set G),g=h.val*c.val) :
    IsConj x.val y.val ↔ IsConj x y := by
  constructor
  · intro h
    obtain ⟨g,hg⟩ := isConj_iff.1 h
    obtain ⟨k,c,hgc⟩ := hfactor g
    have hc := Subgroup.mem_centralizer_singleton_iff.1 c.property
    apply isConj_iff.2
    refine ⟨k,Subtype.ext ?_⟩
    change k.val*x.val*k.val⁻¹=y.val
    calc k.val*x.val*k.val⁻¹=k.val*(c.val*x.val*c.val⁻¹)*k.val⁻¹ := by rw [hc]; group
      _=g*x.val*g⁻¹ := by rw [hgc];group
      _=y.val := hg
  · intro h
    obtain ⟨k,hk⟩ := isConj_iff.1 h
    exact isConj_iff.2 ⟨k.val,congrArg Subtype.val hk⟩
end SubgroupFusion
end WeylFusion

#print axioms WeylFusion.solEquivStab
#print axioms WeylFusion.exists_solution_iff
#print axioms WeylFusion.orbitTwistEquiv
#print axioms WeylFusion.orbit_twisted_count
#print axioms WeylFusion.no_solution_outside
#print axioms WeylFusion.pairReindex
#print axioms WeylFusion.weightedPairEquiv
#print axioms WeylFusion.weighted_twisted_class_formula
#print axioms WeylFusion.weighted_twisted_pair_formula
#print axioms WeylFusion.stable_from_representative
#print axioms WeylFusion.no_twist_of_unstable
#print axioms WeylFusion.orderFilter
#print axioms WeylFusion.mem_orderFilter
#print axioms WeylFusion.divisorFilter
#print axioms WeylFusion.mem_divisorFilter
#print axioms WeylFusion.fixed_coset_iff
#print axioms WeylFusion.transportCosetEquiv
#print axioms WeylFusion.transport_coset_count
#print axioms WeylFusion.fiberCentralEquiv
#print axioms WeylFusion.transporterClassEquiv
#print axioms WeylFusion.classCentralEquiv
#print axioms WeylFusion.transport_class_count
#print axioms WeylFusion.fixed_char_count
#print axioms WeylFusion.classMeet_sum
#print axioms WeylFusion.weighted_torus_rows
#print axioms WeylFusion.class_incidence_count
#print axioms WeylFusion.rational_fusion_cover_nat
#print axioms WeylFusion.rational_fusion_cover
#print axioms WeylFusion.lift_fusion_cover
#print axioms WeylFusion.subgroup_fusion
