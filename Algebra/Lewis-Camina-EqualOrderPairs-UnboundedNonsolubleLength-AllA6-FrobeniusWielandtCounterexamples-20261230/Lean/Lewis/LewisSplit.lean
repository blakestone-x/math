import LewisGroup
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.TypeTags.Hom
import Mathlib.GroupTheory.OrderOfElement
namespace Lewis
set_option maxHeartbeats 0
set_option maxRecDepth 10000
section Generic
variable {A : Type*} [Group A]
def generated (K : Subgroup A) (t : A) : Subgroup A := Subgroup.closure {x | x∈K ∨ x=t}
theorem base_mem (K : Subgroup A) (t : A) {x : A} (hx : x∈K) : x ∈ generated K t :=
  Subgroup.subset_closure (Or.inl hx)
theorem generator_in (K : Subgroup A) (t : A) : t ∈ generated K t :=
  Subgroup.subset_closure (Or.inr rfl)
theorem normal_form (K : Subgroup A) (t : A) (m : Nat) (hm : 0<m) (ht : t^m=1)
    (hc : ∀ x∈K, t*x*t⁻¹∈K ∧ t⁻¹*x*t∈K)
    (x : A) (hx : x∈generated K t) :
    ∃ l∈K, ∃ j : Nat, x=l*t^j := by
  have hinv : t⁻¹ = t^(m-1) := by
    have hh : t^(m-1)*t = 1 := by
      rw [←pow_succ,show m-1+1=m by omega,ht]
    exact (eq_inv_of_mul_eq_one_left hh).symm
  unfold generated at hx
  induction hx using Subgroup.closure_induction_left with
  | one => exact ⟨1,K.one_mem,0,by simp⟩
  | mul_left a ha b hb ih =>
    obtain ⟨l,hl,j,hj⟩ := ih
    rcases ha with ha|rfl
    · exact ⟨a*l,K.mul_mem ha hl,j,by rw [hj,mul_assoc]⟩
    · refine ⟨a*l*a⁻¹,(hc l hl).1,j+1,?_⟩
      rw [hj,pow_succ']
      group
  | inv_mul_cancel a ha b hb ih =>
    obtain ⟨l,hl,j,hj⟩ := ih
    rcases ha with ha|rfl
    · exact ⟨a⁻¹*l,K.mul_mem (K.inv_mem ha) hl,j,by rw [hj,mul_assoc]⟩
    · refine ⟨a⁻¹*l*a,(hc l hl).2,(m-1)+j,?_⟩
      rw [hj,pow_add,←hinv]
      group
theorem normal_form_iff (K : Subgroup A) (t : A) (m : Nat) (hm : 0<m) (ht : t^m=1)
    (hc : ∀ x∈K, t*x*t⁻¹∈K ∧ t⁻¹*x*t∈K)
    (x : A) : x∈generated K t ↔ ∃ l∈K, ∃ j : Nat, x=l*t^j := by
  refine ⟨normal_form K t m hm ht hc x,?_⟩
  rintro ⟨l,hl,j,rfl⟩
  exact (generated K t).mul_mem (base_mem K t hl) ((generated K t).pow_mem (generator_in K t) j)
end Generic
abbrev P20 := Equiv.Perm (Fin 10 ⊕ Fin 10)
def H : Subgroup P20 := generated L beta
def NH : Subgroup P20 := generated L (beta^2)
theorem H_form (x : P20) : x ∈ H ↔ ∃ l∈L, ∃ j : Nat, x=l*beta^j :=
  normal_form_iff L beta 8 (by decide) beta_eight beta_normalizes_L x
theorem beta_sq_normalizes (x : P20) (hx : x∈L) :
    beta^2*x*(beta^2)⁻¹∈L ∧ (beta^2)⁻¹*x*beta^2∈L := by
  constructor
  · exact beta_pow_normalizes_L 2 x hx
  · have he : (beta^2)⁻¹*x*beta^2 = beta⁻¹*(beta⁻¹*x*beta)*beta := by rw [pow_two]; group
    rw [he]
    exact (beta_normalizes_L _ (beta_normalizes_L x hx).2).2
theorem NH_form (x : P20) : x∈NH ↔ ∃ l∈L, ∃ j : Nat, x=l*(beta^2)^j := by
  exact normal_form_iff L (beta^2) 4 (by decide) (by rw [←pow_mul]; exact beta_eight) beta_sq_normalizes x
theorem even_mem_NH (l : P20) (hl : l∈L) (j : Nat) (hj : j%2=0) :
    l*beta^j∈NH := by
  refine (NH_form _).2 ⟨l,hl,j/2,?_⟩
  rw [←pow_mul]
  congr 2
  omega
theorem H_outside_orders (x : P20) (hx : x∈H) (hn : x∉NH) :
    x^16=1 ∧ x^4≠1 := by
  obtain ⟨l,hl,j,rfl⟩ := (H_form x).1 hx
  have hj : j%2=1 := by
    by_contra h
    exact hn (even_mem_NH l hl j (by omega))
  exact odd_twist l hl j hj
abbrev C16 := Multiplicative (ZMod 16)
abbrev C2 := Multiplicative (ZMod 2)
def gBeta : P20 × C16 := (beta,Multiplicative.ofAdd 1)
def K : Subgroup (P20 × C16) := L.prod ⊥
def G : Subgroup (P20 × C16) := generated K gBeta
theorem gBeta_pow (j : Nat) : gBeta^j = (beta^j, Multiplicative.ofAdd (j : ZMod 16)) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [pow_succ,ih,Nat.cast_succ,pow_succ]
    rfl
theorem gBeta16 : gBeta^16=1 := by
  rw [gBeta_pow]
  apply Prod.ext
  · change beta^16=1
    rw [show (16:Nat)=8*2 by decide,pow_mul,beta_eight,one_pow]
  · decide
theorem gBeta_normalizes (x : P20 × C16) (hx : x ∈ K) :
    gBeta*x*gBeta⁻¹ ∈ K ∧ gBeta⁻¹*x*gBeta ∈ K := by
  obtain ⟨hL,h1⟩ := Subgroup.mem_prod.mp hx
  have he : x.2=1 := Subgroup.mem_bot.mp h1
  have h := beta_normalizes_L x.1 hL
  constructor
  · apply Subgroup.mem_prod.mpr
    refine ⟨h.1,Subgroup.mem_bot.mpr ?_⟩
    change (Multiplicative.ofAdd (1:ZMod 16))*x.2*(Multiplicative.ofAdd (1:ZMod 16))⁻¹=1
    rw [he,mul_one,mul_inv_cancel]
  · apply Subgroup.mem_prod.mpr
    refine ⟨h.2,Subgroup.mem_bot.mpr ?_⟩
    change (Multiplicative.ofAdd (1:ZMod 16))⁻¹*x.2*(Multiplicative.ofAdd (1:ZMod 16))=1
    rw [he,mul_one,inv_mul_cancel]
theorem G_form (x : P20 × C16) :
    x∈G ↔ ∃ l∈L, ∃ j : Nat, x=(l*beta^j,Multiplicative.ofAdd (j : ZMod 16)) := by
  rw [G,normal_form_iff K gBeta 16 (by decide) gBeta16 gBeta_normalizes]
  constructor
  · rintro ⟨l,hl,j,rfl⟩
    obtain ⟨hL,h2⟩ := Subgroup.mem_prod.mp hl
    refine ⟨l.1,hL,j,?_⟩
    rw [gBeta_pow]
    apply Prod.ext
    · rfl
    · change l.2 * Multiplicative.ofAdd (j:ZMod 16)=_
      rw [Subgroup.mem_bot.mp h2,one_mul]
  · rintro ⟨l,hl,j,rfl⟩
    refine ⟨(l,1),Subgroup.mem_prod.mpr ⟨hl,Subgroup.one_mem _⟩,j,?_⟩
    rw [gBeta_pow]
    apply Prod.ext
    · rfl
    · exact (one_mul _).symm
def parity16 : C16 →* C2 :=
  AddMonoidHom.toMultiplicative (ZMod.castHom (show 2∣16 by decide) (ZMod 2)).toAddMonoidHom
def projection16 : G →* C16 := (MonoidHom.snd P20 C16).comp G.subtype
def parityG : G →* C2 := parity16.comp projection16
def NG : Subgroup G := parityG.ker
theorem parity16_nat (j : Nat) : parity16 (Multiplicative.ofAdd (j : ZMod 16)) =
    Multiplicative.ofAdd (j : ZMod 2) := by
  change Multiplicative.ofAdd ((ZMod.castHom (show 2∣16 by decide) (ZMod 2)) (j : ZMod 16)) = _
  rw [map_natCast]
theorem odd_of_outside (x : G) (hn : x∉NG) (l : P20) (j : Nat)
    (hx : (x : P20 × C16)=(l*beta^j,Multiplicative.ofAdd (j:ZMod 16))) : j%2=1 := by
  have hf : parityG x ≠ 1 := hn
  have he : parityG x = Multiplicative.ofAdd (j : ZMod 2) := by
    change parity16 (x.val.2)=_
    rw [hx,parity16_nat]
  rw [he] at hf
  have hh : (j : ZMod 2) ≠ 0 := hf
  by_contra h
  apply hh
  apply (ZMod.val_injective 2)
  rw [ZMod.val_natCast]
  have hh' : j%2=0 := by omega
  exact hh'
theorem C16_odd_pow (j : Nat) (hj : j%2=1) :
    (Multiplicative.ofAdd (j : ZMod 16):C16)^16=1 ∧
    ∀ m : Nat, m<16 → 0<m → (Multiplicative.ofAdd (j : ZMod 16):C16)^m≠1 := by
  have hc : ∀ z : ZMod 16, z.val%2=1 →
    (Multiplicative.ofAdd z:C16)^16=1 ∧
    ∀ m : Fin 16, 0<m.val → (Multiplicative.ofAdd z:C16)^m.val≠1 := by decide
  have hj' : (j:ZMod 16).val%2=1 := by rw [ZMod.val_natCast]; omega
  obtain ⟨ha,hb⟩ := hc (j:ZMod 16) hj'
  exact ⟨ha,fun m hm hp => hb ⟨m,hm⟩ hp⟩
theorem outside_G_exact_order (x : G) (hn : x∉NG) : orderOf x=16 := by
  obtain ⟨l,hl,j,hx⟩ := (G_form x.val).1 x.property
  have hj := odd_of_outside x hn l j hx
  have h1 := (odd_twist l hl j hj).1
  obtain ⟨h2,h3⟩ := C16_odd_pow j hj
  apply (orderOf_eq_iff (by decide)).2
  constructor
  · apply Subtype.ext
    change x.val^16=1
    rw [hx]
    exact Prod.ext h1 h2
  · intro m hm hp he
    have hh := congrArg (fun y : G => y.val.2) he
    change (x.val.2)^m=1 at hh
    rw [hx] at hh
    exact h3 m hm hp hh
theorem gBeta_mem : gBeta∈G := generator_in K gBeta
theorem parityG_surj : Function.Surjective parityG := by
  intro z
  have h : z=1 ∨ z=Multiplicative.ofAdd (1:ZMod 2) := by
    exact (show ∀ z:C2, z=1 ∨ z=Multiplicative.ofAdd (1:ZMod 2) from by decide) z
  rcases h with rfl|rfl
  · exact ⟨1,map_one _⟩
  · exact ⟨⟨gBeta,gBeta_mem⟩,by decide⟩
theorem NG_index : NG.index=2 := by
  rw [NG,Subgroup.index_ker,MonoidHom.range_eq_top.mpr parityG_surj]
  calc
    Nat.card (↥(⊤ : Subgroup C2)) = Nat.card C2 := Nat.card_congr Subgroup.topEquiv.toEquiv
    _ = Nat.card (ZMod 2) := Nat.card_congr Multiplicative.toAdd
    _ = 2 := Nat.card_zmod 2
def side : Fin 10 ⊕ Fin 10 → ZMod 2
| .inl _ => 0
| .inr _ => 1
theorem side_beta (x : Fin 10 ⊕ Fin 10) : side (beta x)=1+side x := by
  cases x <;> rfl
theorem side_L (l : P20) (hl : l∈L) (x : Fin 10 ⊕ Fin 10) : side (l x)=side x := by
  obtain ⟨a,b,ha,hb,rfl⟩ := hl
  cases x <;> rfl
theorem side_beta_pow (j : Nat) (x : Fin 10 ⊕ Fin 10) : side ((beta^j) x)= (j : ZMod 2)+side x := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ']
    change side (beta ((beta^j) x)) = _
    rw [side_beta,ih,Nat.cast_succ]
    ring
theorem side_H (p : P20) (hp : p∈H) (x : Fin 10 ⊕ Fin 10) :
    side (p x)=side (p (Sum.inl 0))+side x := by
  obtain ⟨l,hl,j,rfl⟩ := (H_form p).1 hp
  change side (l ((beta^j) x)) = side (l ((beta^j) (Sum.inl 0)))+side x
  rw [side_L l hl,side_L l hl,side_beta_pow,side_beta_pow]
  simp [side]
def parityH : H →* C2 where
  toFun p := Multiplicative.ofAdd (side (p.val (Sum.inl 0)))
  map_one' := rfl
  map_mul' := by
    intro p q
    change Multiplicative.ofAdd (side (p.val (q.val (Sum.inl 0)))) =
      Multiplicative.ofAdd (side (p.val (Sum.inl 0))+side (q.val (Sum.inl 0)))
    rw [side_H p.val p.property]
theorem parityH_surj : Function.Surjective parityH := by
  intro z
  rcases (show ∀ z:C2, z=1 ∨ z=Multiplicative.ofAdd (1:ZMod 2) from by decide) z with rfl|rfl
  · exact ⟨1,map_one _⟩
  · exact ⟨⟨beta,generator_in L beta⟩,rfl⟩
theorem NH_eq_kernel (p : H) : p∈parityH.ker ↔ p.val∈NH := by
  constructor
  · intro hp
    obtain ⟨l,hl,j,hj⟩ := (H_form p.val).1 p.property
    have hzero : side (p.val (Sum.inl 0))=0 := hp
    rw [hj] at hzero
    change side (l ((beta^j) (Sum.inl 0)))=0 at hzero
    rw [side_L l hl,side_beta_pow] at hzero
    have hj0 : (j:ZMod 2)=0 := by simpa [side] using hzero
    have he : j%2=0 := by
      have h := congrArg (fun z:ZMod 2=>z.val) hj0
      change (j:ZMod 2).val=(0:ZMod 2).val at h
      rw [ZMod.val_natCast] at h
      exact h
    rw [hj]
    exact even_mem_NH l hl j he
  · intro hp
    obtain ⟨l,hl,j,hj⟩ := (NH_form p.val).1 hp
    change side (p.val (Sum.inl 0))=0
    rw [hj,←pow_mul]
    change side (l ((beta^(2*j)) (Sum.inl 0)))=0
    rw [side_L l hl,side_beta_pow]
    simp [side,show (2:ZMod 2)=0 by decide]
theorem NH_index : parityH.ker.index=2 := by
  rw [Subgroup.index_ker,MonoidHom.range_eq_top.mpr parityH_surj]
  calc
    Nat.card (↥(⊤ : Subgroup C2)) = Nat.card C2 := Nat.card_congr Subgroup.topEquiv.toEquiv
    _ = Nat.card (ZMod 2) := Nat.card_congr Multiplicative.toAdd
    _ = 2 := Nat.card_zmod 2
theorem H_outside_exact_order (x : H) (hx : x∉parityH.ker) : orderOf x=8 ∨ orderOf x=16 := by
  have hh := H_outside_orders x.val x.property (fun h=>hx ((NH_eq_kernel x).2 h))
  have h16 : x^16=1 := Subtype.ext hh.1
  have h4 : x^4≠1 := fun h=>hh.2 (congrArg Subtype.val h)
  have hd : orderOf x ∣ 16 := orderOf_dvd_of_pow_eq_one h16
  have hnd : ¬ orderOf x ∣ 4 := fun h=>h4 (orderOf_dvd_iff_pow_eq_one.mp h)
  have hc : ∀ n : Fin 17, n.val∣16 → ¬n.val∣4 → n.val=8 ∨ n.val=16 := by decide
  exact hc ⟨orderOf x,by have := Nat.le_of_dvd (by decide : 0<16) hd; omega⟩ hd hnd
end Lewis
#print axioms Lewis.base_mem
#print axioms Lewis.generator_in
#print axioms Lewis.normal_form
#print axioms Lewis.normal_form_iff
#print axioms Lewis.H_form
#print axioms Lewis.beta_sq_normalizes
#print axioms Lewis.NH_form
#print axioms Lewis.even_mem_NH
#print axioms Lewis.H_outside_orders
#print axioms Lewis.gBeta_pow
#print axioms Lewis.gBeta16
#print axioms Lewis.gBeta_normalizes
#print axioms Lewis.G_form
#print axioms Lewis.parity16_nat
#print axioms Lewis.odd_of_outside
#print axioms Lewis.C16_odd_pow
#print axioms Lewis.outside_G_exact_order
#print axioms Lewis.gBeta_mem
#print axioms Lewis.parityG_surj
#print axioms Lewis.NG_index
#print axioms Lewis.side_beta
#print axioms Lewis.side_L
#print axioms Lewis.side_beta_pow
#print axioms Lewis.side_H
#print axioms Lewis.parityH_surj
#print axioms Lewis.NH_eq_kernel
#print axioms Lewis.NH_index
#print axioms Lewis.H_outside_exact_order
