import Separating
namespace ApexLift
variable {C W : Type*} [Fintype C] [DecidableEq C] [AddCommGroup W] [Module ℝ W]

omit [DecidableEq C] in theorem ordered_rank_exists (f : C→ℝ) (hf : Function.Injective f) :
    ∃ E : C≃Fin (Fintype.card C),∀ x y,E x<E y↔f x<f y := by
  classical
  let S:=Finset.univ.image f
  have hS : S.card=Fintype.card C := by rw [Finset.card_image_of_injective _ hf,Finset.card_univ]
  let F : C→↥S:=fun c=>⟨f c,Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩
  have hF : Function.Bijective F := by
    refine ⟨fun a b he=>hf (congrArg Subtype.val he),?_⟩
    intro z
    obtain ⟨c,_,he⟩:=Finset.mem_image.mp z.property
    exact ⟨c,Subtype.ext he⟩
  let E0:=Equiv.ofBijective F hF
  let E1:=S.orderIsoOfFin hS
  let E:=E0.trans E1.symm.toEquiv
  refine ⟨E,?_⟩
  intro x y
  change E1.symm (F x)<E1.symm (F y)↔f x<f y
  rw [E1.symm.lt_iff_lt]
  rfl

def hook {k : ℕ} (hk : 0<k) (E : C≃Fin (Fintype.card C)) (x : C) : Fin k :=
  ⟨min (E x).val (k-1),by omega⟩

omit [DecidableEq C] in theorem hook_surjective {k : ℕ} (hk : 0<k) (hcard : k≤Fintype.card C)
    (E : C≃Fin (Fintype.card C)) : Function.Surjective (hook hk E) := by
  intro j
  let a : Fin (Fintype.card C):=⟨j.val,j.isLt.trans_le hcard⟩
  refine ⟨E.symm a,?_⟩
  apply Fin.ext
  change min (E (E.symm a)).val (k-1)=j.val
  rw [Equiv.apply_symm_apply]
  change min j.val (k-1)=j.val
  omega

omit [DecidableEq C] in theorem hook_crossing (p : C→W) (L : W→ₗ[ℝ] ℝ) {k : ℕ} (hk : 0<k)
    (hcard : k≤Fintype.card C) (E : C≃Fin (Fintype.card C))
    (hOrder : ∀ x y,E x<E y↔L (p x)<L (p y)) : CoreCF p (hook hk E) := by
  intro j l hne
  have hsep : ∀ a b : Fin k,a<b→Disjoint (sourceHull p (hook hk E) a) (sourceHull p (hook hk E) b) := by
    intro a b hab
    let c:=E.symm ⟨a.val,a.isLt.trans_le hcard⟩
    have hc : (E c).val=a.val := by simp [c]
    apply Set.disjoint_left.mpr
    intro z hz hz'
    have ha : z∈{z:W | L z≤L (p c)} := by
      apply convexHull_min ?_ (convex_halfSpace_le L.isLinear _) hz
      rintro y ⟨x,hx,rfl⟩
      have hx' : hook hk E x=a := by simpa [fiber] using hx
      have hv := congrArg Fin.val hx'
      change min (E x).val (k-1)=a.val at hv
      have hE : (E x).val=a.val := by have hh:=b.isLt; have hab':=Fin.lt_def.mp hab; omega
      have he : x=c := E.injective (Fin.ext (hE.trans hc.symm))
      rw [he]
      change L (p c)≤L (p c)
      exact le_rfl
    have hb : z∈{z:W | L (p c)<L z} := by
      apply convexHull_min ?_ (convex_halfSpace_gt L.isLinear _) hz'
      rintro y ⟨x,hx,rfl⟩
      have hx' : hook hk E x=b := by simpa [fiber] using hx
      have hv := congrArg Fin.val hx'
      change min (E x).val (k-1)=b.val at hv
      apply (hOrder c x).1
      apply Fin.lt_def.mpr
      have hlt:=Fin.lt_def.mp hab
      omega
    change L z≤L (p c) at ha
    change L (p c)<L z at hb
    exact (not_lt_of_ge ha) hb
  rcases lt_or_gt_of_ne hne with h|h
  · exact hsep j l h
  · exact (hsep l j h).symm

omit [DecidableEq C] in theorem hook_legal (p : C→W) (L : W→ₗ[ℝ] ℝ) {k : ℕ} (hk : 0<k)
    (hcard : k≤Fintype.card C) (E : C≃Fin (Fintype.card C))
    (hOrder : ∀ x y,E x<E y↔L (p x)<L (p y)) : CoreLegal p (hook hk E) :=
  ⟨hook_surjective hk hcard E,hook_crossing p L hk hcard E hOrder⟩

omit [DecidableEq C] in theorem hook_has_singleton {k : ℕ} (hk : 2≤k) (hcard : k≤Fintype.card C) (E : C≃Fin (Fintype.card C)) :
    ∃ x,∀ y,hook (by omega:0<k) E y=hook (by omega:0<k) E x→y=x := by
  let x:=E.symm ⟨0,by omega⟩
  refine ⟨x,?_⟩
  intro y h
  have he:=congrArg Fin.val h
  change min (E y).val (k-1)=min (E x).val (k-1) at he
  have hx:(E x).val=0 := by simp [x]
  apply E.injective
  apply Fin.ext
  omega

omit [DecidableEq C] in theorem hook_not_big {k : ℕ} (hk : 2≤k) (hcard : k≤Fintype.card C) (E : C≃Fin (Fintype.card C)) :
    ¬BigFibers (hook (by omega:0<k) E) := by
  intro h
  obtain ⟨x,hx⟩:=hook_has_singleton hk hcard E
  obtain ⟨y,hy,he⟩:=h x
  exact hy (hx y he)

omit [DecidableEq C] in theorem reverse_order (f : C→ℝ) (E : C≃Fin (Fintype.card C))
    (hE : ∀ x y,E x<E y↔f x<f y) :
    ∀ x y,E.trans Fin.revPerm x<E.trans Fin.revPerm y↔-f x< -f y := by
  intro x y
  change (E x).rev<(E y).rev↔-f x< -f y
  rw [Fin.rev_lt_rev,hE y x]
  exact neg_lt_neg_iff.symm

omit [DecidableEq C] in theorem three_hooks_different (hcard : 4≤Fintype.card C) (E : C≃Fin (Fintype.card C)) :
    ¬Rename (hook (k:=3) (by decide) E) (hook (k:=3) (by decide) (E.trans Fin.revPerm)) := by
  rintro ⟨π,hπ⟩
  let x:=E.symm ⟨0,by omega⟩
  let y:=E.symm ⟨1,by omega⟩
  have hx:(E x).val=0 := by simp [x]
  have hy:(E y).val=1 := by simp [y]
  have he1 : hook (k:=3) (by decide) E x≠hook (k:=3) (by decide) E y := by
    intro he
    have hh:=congrArg Fin.val he
    change min (E x).val 2=min (E y).val 2 at hh
    omega
  have he2 : hook (k:=3) (by decide) (E.trans Fin.revPerm) x=hook (k:=3) (by decide) (E.trans Fin.revPerm) y := by
    apply Fin.ext
    change min (E x).rev.val 2=min (E y).rev.val 2
    rw [Fin.val_rev,Fin.val_rev]
    omega
  rw [hπ] at he2
  exact he1 (π.injective he2)

omit [DecidableEq C] in theorem core3_two_from_linear (p : C→W) (L : W→ₗ[ℝ] ℝ)
    (hL : Function.Injective (L∘p)) (hcard : 4≤Fintype.card C) : Core3Two p := by
  obtain ⟨E,hE⟩:=ordered_rank_exists (L∘p) hL
  let P:=hook (k:=3) (by decide) E
  let Q:=hook (k:=3) (by decide) (E.trans Fin.revPerm)
  refine ⟨P,Q,hook_legal p L (by decide) (by omega) E hE,?_ ,three_hooks_different hcard E⟩
  apply hook_legal p (-L) (by decide) (by omega)
  intro x y
  simpa using reverse_order (L∘p) E hE x y

end ApexLift
#print axioms ApexLift.ordered_rank_exists
#print axioms ApexLift.hook
#print axioms ApexLift.hook_surjective
#print axioms ApexLift.hook_crossing
#print axioms ApexLift.hook_legal
#print axioms ApexLift.hook_has_singleton
#print axioms ApexLift.hook_not_big
#print axioms ApexLift.reverse_order
#print axioms ApexLift.three_hooks_different
#print axioms ApexLift.core3_two_from_linear
