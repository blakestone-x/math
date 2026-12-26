import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.Group.Subgroup.Finite
open scoped Classical
open MulAction
set_option linter.unusedSectionVars false
namespace SmithWang
variable {A : Type*} [AddCommGroup A] [Finite A] [IsAddCyclic A]
noncomputable def fixedSub (f : AddAut A) : AddSubgroup A where
  carrier := {x | f x = x}
  zero_mem' := map_zero f
  add_mem' := by intro x y hx hy; exact (map_add f x y).trans (congrArg₂ (· + ·) hx hy)
  neg_mem' := by intro x hx; exact (map_neg f x).trans (congrArg Neg.neg hx)
noncomputable def torsionSub (d : ℕ) : AddSubgroup A where
  carrier := {x | d • x = 0}
  zero_mem' := nsmul_zero _
  add_mem' := by intro x y hx hy; change d • (x+y) = 0; rw [nsmul_add, hx, hy, add_zero]
  neg_mem' := by
    intro x hx
    change d • (-x) = 0
    have h : d • x + d • (-x) = 0 := by rw [← nsmul_add, add_neg_cancel, nsmul_zero]
    change d • x = 0 at hx
    rwa [hx, zero_add] at h

theorem le_torsion (H : AddSubgroup A) : H ≤ torsionSub (Nat.card H) := by
  intro x hx
  change Nat.card H • x = 0
  exact congrArg (fun y : H => (y:A)) (card_nsmul_eq_zero' (G:=H) (x:=⟨x,hx⟩))

theorem card_torsion_le (d : ℕ) (hd : 0 < d) : Nat.card (torsionSub (A:=A) d) ≤ d := by
  classical
  letI := Fintype.ofFinite A
  letI := Fintype.ofFinite (torsionSub (A:=A) d)
  rw [Nat.card_eq_fintype_card]
  have h := IsAddCyclic.card_nsmul_eq_zero_le (α:=A) hd
  exact le_trans (Fintype.card_le_of_injective (fun x : torsionSub (A:=A) d => (⟨x.1, by exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (show d • x.1 = 0 from x.2)⟩⟩ : {a // a ∈ Finset.univ.filter (fun a : A => d • a = 0)})) (by intro x y hxy; exact Subtype.ext (congrArg (fun z : {a // a ∈ Finset.univ.filter (fun a : A => d • a = 0)} => z.1) hxy))) (by rw [Fintype.card_coe]; exact h)

theorem eq_torsion (H : AddSubgroup A) : H = torsionSub (Nat.card H) :=
  AddSubgroup.eq_of_le_of_card_ge (le_torsion H) (card_torsion_le _ Nat.card_pos)

theorem fixed_character_same (f h : AddAut A)
    (hc : Nat.card (fixedSub f) = Nat.card (fixedSub h)) :
    ∀ x, f x = x ↔ h x = x := by
  have e : fixedSub f = fixedSub h := (eq_torsion _).trans (hc ▸ (eq_torsion _).symm)
  intro x
  change x ∈ fixedSub f ↔ x ∈ fixedSub h
  rw [e]

theorem fixed_iff_order_dvd (f : AddAut A) (x : A) :
    f x = x ↔ addOrderOf x ∣ Nat.card (fixedSub f) := by
  change x ∈ fixedSub f ↔ _
  nth_rw 1 [eq_torsion (fixedSub f)]
  exact (addOrderOf_dvd_iff_nsmul_eq_zero (x:=x)).symm

section Uniform
variable {G X Y : Type*} [Group G] [MulAction G X] [MulAction G Y]
noncomputable def orbitProduct (K : Subgroup G) (h : ∀ x : X, stabilizer G x = K) :
    orbitRel.Quotient G X × (G ⧸ K) → X :=
  fun p => Quotient.liftOn' p.2 (fun g => g • p.1.out) (by
    intro g g' hgg
    have hm : g⁻¹ * g' ∈ K := (QuotientGroup.leftRel_apply.mp hgg)
    rw [← h p.1.out] at hm
    change (g⁻¹ * g') • p.1.out = p.1.out at hm
    calc
      g • p.1.out = g • ((g⁻¹ * g') • p.1.out) := congrArg (g • ·) hm.symm
      _ = g' • p.1.out := by rw [smul_smul, mul_inv_cancel_left])

theorem orbitProduct_mk (K : Subgroup G) (h : ∀ x : X, stabilizer G x = K)
    (o : orbitRel.Quotient G X) (g : G) :
    orbitProduct K h (o, QuotientGroup.mk g) = g • o.out := rfl

theorem orbitProduct_bijective (K : Subgroup G) (h : ∀ x : X, stabilizer G x = K) :
    Function.Bijective (orbitProduct K h) := by
  constructor
  · rintro ⟨o,q⟩ ⟨p,r⟩
    induction q using Quotient.inductionOn' with | _ g =>
    induction r using Quotient.inductionOn' with | _ k =>
    simp only [orbitProduct_mk]
    intro e
    have eo : (Quotient.mk'' (g • o.out) : orbitRel.Quotient G X) = o := by
      exact (Quotient.sound' (s₁:=orbitRel G X) ⟨g,rfl⟩).trans (Quotient.out_eq' o)
    have ep : (Quotient.mk'' (k • p.out) : orbitRel.Quotient G X) = p := by
      exact (Quotient.sound' (s₁:=orbitRel G X) ⟨k,rfl⟩).trans (Quotient.out_eq' p)
    have op : o = p := eo.symm.trans ((congrArg Quotient.mk'' e).trans ep)
    subst p
    congr 1
    apply Quotient.sound'
    apply QuotientGroup.leftRel_apply.mpr
    rw [← h o.out]
    change (g⁻¹ * k) • o.out = o.out
    rw [mul_smul, ← e, inv_smul_smul]
  · intro x
    let o : orbitRel.Quotient G X := Quotient.mk'' x
    have ho : (Quotient.mk'' x : orbitRel.Quotient G X) = Quotient.mk'' o.out := (Quotient.out_eq' o).symm
    obtain ⟨g,hg⟩ := Quotient.exact' ho
    exact ⟨(o, QuotientGroup.mk g), hg⟩

theorem uniform_action_equiv [Finite X] [Finite Y] (hc : Nat.card X = Nat.card Y)
    (K : Subgroup G) (hx : ∀ x : X, stabilizer G x = K)
    (hy : ∀ y : Y, stabilizer G y = K) :
    ∃ e : X ≃ Y, ∀ (g : G) (x : X), e (g • x) = g • e x := by
  classical
  by_cases hX : Nonempty X
  · letI : Nonempty X := hX
    let ex := Equiv.ofBijective (orbitProduct K hx) (orbitProduct_bijective K hx)
    let ey := Equiv.ofBijective (orbitProduct K hy) (orbitProduct_bijective K hy)
    letI : Finite (G ⧸ K) := Finite.of_injective
      (fun q => ex (Quotient.mk'' (Classical.choice hX), q)) (by
        intro a b hab; exact congrArg Prod.snd (ex.injective hab))
    have hcx : Nat.card (orbitRel.Quotient G X) * Nat.card (G ⧸ K) = Nat.card X := by
      rw [← Nat.card_prod]; exact Nat.card_congr ex
    have hcy : Nat.card (orbitRel.Quotient G Y) * Nat.card (G ⧸ K) = Nat.card Y := by
      rw [← Nat.card_prod]; exact Nat.card_congr ey
    have horb : Nat.card (orbitRel.Quotient G X) = Nat.card (orbitRel.Quotient G Y) :=
      Nat.eq_of_mul_eq_mul_right Nat.card_pos (hcx.trans (hc.trans hcy.symm))
    letI := Fintype.ofFinite (orbitRel.Quotient G X)
    letI := Fintype.ofFinite (orbitRel.Quotient G Y)
    let eo : orbitRel.Quotient G X ≃ orbitRel.Quotient G Y := Fintype.equivOfCardEq (by simpa only [Nat.card_eq_fintype_card] using horb)
    let e := ex.symm.trans ((Equiv.prodCongr eo (Equiv.refl _)).trans ey)
    refine ⟨e, ?_⟩
    intro g x
    obtain ⟨⟨o,q⟩,rfl⟩ := ex.surjective x
    induction q using Quotient.inductionOn' with | _ k =>
    have h₁ : g • ex (o, QuotientGroup.mk k) = ex (o, QuotientGroup.mk (g*k)) := by
      change g • (k • o.out) = (g*k) • o.out
      exact (mul_smul g k _).symm
    rw [h₁]
    have eval (o : orbitRel.Quotient G X) (k : G) :
        e (ex (o, QuotientGroup.mk k)) = k • (eo o).out := by
      change ey ((Equiv.prodCongr eo (Equiv.refl _)) (ex.symm (ex (o, QuotientGroup.mk k)))) = _
      rw [ex.symm_apply_apply]
      rfl
    rw [eval,eval,mul_smul]
  · have hY : ¬ Nonempty Y := by
      intro hy
      letI := hy
      have hp : 0 < Nat.card Y := Nat.card_pos
      rw [← hc] at hp
      exact hX (Nat.card_pos_iff.mp hp).1
    letI : IsEmpty X := not_nonempty_iff.mp hX
    letI : IsEmpty Y := not_nonempty_iff.mp hY
    exact ⟨Equiv.equivOfIsEmpty X Y, fun _ x => isEmptyElim x⟩
end Uniform

section Cyclic
variable {G : Type*} [Group G]
structure OrderLayer (α : G →* AddAut A) (d : ℕ) where
  val : A
  ord : addOrderOf val = d

@[ext] theorem OrderLayer.ext' {α : G →* AddAut A} {d : ℕ} {x y : OrderLayer α d} :
    x.val = y.val → x = y := by cases x; cases y; simp

instance (α : G →* AddAut A) (d : ℕ) : Finite (OrderLayer α d) :=
  Finite.of_injective OrderLayer.val (fun _ _ h => OrderLayer.ext' h)

instance (α : G →* AddAut A) (d : ℕ) : MulAction G (OrderLayer α d) where
  smul g x := ⟨α g x.val, ((α g).addOrderOf_eq x.val).trans x.ord⟩
  one_smul x := by apply OrderLayer.ext'; change α 1 x.val = x.val; rw [map_one]; rfl
  mul_smul g h x := by apply OrderLayer.ext'; change α (g*h) x.val = α g (α h x.val); rw [map_mul]; rfl

theorem layer_stabilizer_iff (α : G →* AddAut A) (d : ℕ) (x : OrderLayer α d) (g : G) :
    g ∈ stabilizer G x ↔ d ∣ Nat.card (fixedSub (α g)) := by
  change g • x = x ↔ _
  calc
    g • x = x ↔ α g x.val = x.val := ⟨fun e => congrArg OrderLayer.val e, fun he => OrderLayer.ext' (show (g • x).val = x.val from he)⟩
    _ ↔ d ∣ Nat.card (fixedSub (α g)) := by simpa only [x.ord] using fixed_iff_order_dvd (α g) x.val

noncomputable def layerTypeEquiv (α β : G →* AddAut A) (d : ℕ) :
    OrderLayer α d ≃ OrderLayer β d where
  toFun x := ⟨x.val, x.ord⟩
  invFun y := ⟨y.val, y.ord⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem layer_equivalent (α β : G →* AddAut A)
    (hc : ∀ g, Nat.card (fixedSub (α g)) = Nat.card (fixedSub (β g))) (d : ℕ) :
    ∃ e : OrderLayer α d ≃ OrderLayer β d, ∀ (g : G) x, e (g • x) = g • e x := by
  classical
  by_cases h : Nonempty (OrderLayer α d)
  · let x := Classical.choice h
    let K := stabilizer G x
    apply uniform_action_equiv (Nat.card_congr (layerTypeEquiv α β d)) K
    · intro y
      ext g
      rw [layer_stabilizer_iff α d, layer_stabilizer_iff α d]
    · intro y
      ext g
      rw [layer_stabilizer_iff β d, layer_stabilizer_iff α d, hc]
  · refine ⟨layerTypeEquiv α β d, ?_⟩
    intro g x
    exact (h ⟨x⟩).elim

noncomputable def allLayers (α : G →* AddAut A) : A ≃ Σ d : ℕ, OrderLayer α d where
  toFun x := ⟨addOrderOf x, ⟨x,rfl⟩⟩
  invFun p := p.2.val
  left_inv _ := rfl
  right_inv := by rintro ⟨d,x,h⟩; subst d; rfl

theorem cyclic_character_complete (α β : G →* AddAut A)
    (hc : ∀ g, Nat.card (fixedSub (α g)) = Nat.card (fixedSub (β g))) :
    ∃ e : A ≃ A, e 0 = 0 ∧ (∀ x, addOrderOf (e x) = addOrderOf x) ∧
      (∀ g x, e (α g x) = β g (e x)) := by
  classical
  choose E hE using layer_equivalent α β hc
  let e := (allLayers α).trans ((Equiv.sigmaCongrRight E).trans (allLayers β).symm)
  have ord (x : A) : addOrderOf (e x) = addOrderOf x := (E _ ⟨x,rfl⟩).ord
  refine ⟨e, ?_, ord, ?_⟩
  · exact AddMonoid.addOrderOf_eq_one_iff.mp ((ord 0).trans (by simp))
  · intro g x
    let d := addOrderOf x
    let X : OrderLayer α d := ⟨x,rfl⟩
    have aux (i : ℕ) (y : OrderLayer α i) : e y.val = (E i y).val := by
      cases y with | mk y hy =>
      subst i
      rfl
    calc
      e (α g x) = e (g • X).val := rfl
      _ = (E d (g • X)).val := aux d _
      _ = (g • E d X).val := congrArg OrderLayer.val (hE d g X)
      _ = β g (E d X).val := rfl
      _ = β g (e x) := congrArg (β g) (aux d X).symm

theorem cyclic_character_iff (α β : G →* AddAut A) :
    (∀ g, Nat.card (fixedSub (α g)) = Nat.card (fixedSub (β g))) ↔
    (∃ e : A ≃ A, e 0 = 0 ∧ (∀ x, addOrderOf (e x) = addOrderOf x) ∧
      (∀ g x, e (α g x) = β g (e x))) := by
  refine ⟨cyclic_character_complete α β, ?_⟩
  rintro ⟨e,_,_,he⟩ g
  apply Nat.card_congr
  apply e.subtypeEquiv
  intro x
  change α g x = x ↔ β g (e x) = e x
  rw [← he g x, e.apply_eq_iff_eq]

#print axioms le_torsion
#print axioms card_torsion_le
#print axioms eq_torsion
#print axioms fixed_character_same
#print axioms fixed_iff_order_dvd
#print axioms orbitProduct_mk
#print axioms orbitProduct_bijective
#print axioms uniform_action_equiv
#print axioms layer_stabilizer_iff
#print axioms layer_equivalent
#print axioms cyclic_character_complete
#print axioms cyclic_character_iff
end Cyclic
end SmithWang

