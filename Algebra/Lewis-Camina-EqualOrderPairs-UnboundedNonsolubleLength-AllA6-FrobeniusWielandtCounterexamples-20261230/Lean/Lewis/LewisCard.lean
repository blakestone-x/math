import LewisChief
import LewisCardTable
namespace Lewis
set_option maxHeartbeats 0
set_option maxRecDepth 10000
def pairToL (p : S×S) : L := ⟨block p.1.val p.2.val,block_mem _ _ p.1.property p.2.property⟩
theorem pairToL_inj : Function.Injective pairToL := by
  intro a b h
  have he := congrArg Subtype.val h
  apply Prod.ext
  · apply Subtype.ext; apply Equiv.ext; intro x
    exact Sum.inl.inj (DFunLike.congr_fun he (Sum.inl x))
  · apply Subtype.ext; apply Equiv.ext; intro x
    exact Sum.inr.inj (DFunLike.congr_fun he (Sum.inr x))
theorem pairToL_surj : Function.Surjective pairToL := by
  intro x
  obtain ⟨a,b,ha,hb,he⟩ := x.property
  exact ⟨(⟨a,ha⟩,⟨b,hb⟩),Subtype.ext he.symm⟩
noncomputable def L_equiv : S×S ≃ L := Equiv.ofBijective pairToL ⟨pairToL_inj,pairToL_surj⟩
theorem L_card : Nat.card L=360^2 := by
  calc
    Nat.card L=Nat.card (S×S) := Nat.card_congr L_equiv.symm
    _ = 360^2 := by rw [Nat.card_prod,S_card]; ring
theorem beta_cube_not_mem : beta^3∉L := by
  intro h
  apply beta_not_mem
  have he : beta = (beta^3)⁻¹*beta^4 := by
    rw [show (4:Nat)=3+1 by decide,pow_add,pow_one,←mul_assoc,inv_mul_cancel,one_mul]
  rw [he]
  exact L.mul_mem (L.inv_mem h) beta_four_mem
theorem beta_small_not_mem (j : Nat) (hj : 0<j) (hk : j<4) : beta^j∉L := by
  interval_cases j
  · simpa using beta_not_mem
  · exact beta_sq_not_mem
  · exact beta_cube_not_mem
def H4 (p : L×Fin 4) : H :=
  ⟨p.1.val*beta^p.2.val,(H_form _).2 ⟨p.1.val,p.1.property,p.2.val,rfl⟩⟩
theorem H4_surj : Function.Surjective H4 := by
  intro x
  obtain ⟨l,hl,j,hj⟩ := (H_form x.val).1 x.property
  let l' : L := ⟨l*(beta^4)^(j/4),L.mul_mem hl (L.pow_mem beta_four_mem _)⟩
  refine ⟨(l',⟨j%4,Nat.mod_lt _ (by decide)⟩),?_⟩
  apply Subtype.ext
  change l*(beta^4)^(j/4)*beta^(j%4)=x.val
  rw [hj]
  symm
  calc
    l*beta^j = l*beta^(4*(j/4)+j%4) := congrArg (fun n=>l*beta^n) (by omega)
    _ = _ := by rw [pow_add,pow_mul,←mul_assoc]
theorem H4_index_eq {a b : L} {i j : Fin 4}
    (h : a.val*beta^i.val=b.val*beta^j.val) : i=j := by
  have hle : ∀ (a b : L) (i j : Fin 4), i.val<j.val →
      a.val*beta^i.val=b.val*beta^j.val → False := by
    intro a b i j hij he
    have hp : beta^(j.val-i.val)∈L := by
      have hdecomp : j.val=(j.val-i.val)+i.val := by omega
      have hh : a.val*beta^i.val=b.val*beta^(j.val-i.val)*beta^i.val := by
        calc
          _ = b.val*beta^j.val := he
          _ = _ := by conv_lhs => rw [hdecomp,pow_add,←mul_assoc]
      have hcan : a.val=b.val*beta^(j.val-i.val) := mul_right_cancel hh
      have heq : beta^(j.val-i.val)=b.val⁻¹*a.val := by rw [hcan,←mul_assoc,inv_mul_cancel,one_mul]
      rw [heq]
      exact L.mul_mem (L.inv_mem b.property) a.property
    exact beta_small_not_mem _ (by omega) (by omega) hp
  apply Fin.ext
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt|hgt
  · exact hle a b i j hlt h
  · exact hle b a j i hgt h.symm
theorem H4_inj : Function.Injective H4 := by
  intro a b h
  have he : a.1.val*beta^a.2.val=b.1.val*beta^b.2.val := congrArg Subtype.val h
  have hij := H4_index_eq he
  apply Prod.ext
  · apply Subtype.ext
    rw [hij] at he
    exact mul_right_cancel he
  · exact hij
theorem H_card : Nat.card H=518400 := by
  calc
    Nat.card H=Nat.card (L×Fin 4) := Nat.card_congr (Equiv.ofBijective H4 ⟨H4_inj,H4_surj⟩).symm
    _ = 518400 := by rw [Nat.card_prod,L_card,Nat.card_fin]; norm_num
def G16 (p : L×Fin 16) : G :=
  ⟨(p.1.val*beta^p.2.val,Multiplicative.ofAdd (p.2.val:ZMod 16)),
    (G_form _).2 ⟨p.1.val,p.1.property,p.2.val,rfl⟩⟩
theorem G16_surj : Function.Surjective G16 := by
  intro x
  obtain ⟨l,hl,j,hj⟩ := (G_form x.val).1 x.property
  refine ⟨(⟨l,hl⟩,⟨j%16,Nat.mod_lt _ (by decide)⟩),?_⟩
  apply Subtype.ext
  rw [hj]
  apply Prod.ext
  · change l*beta^(j%16)=l*beta^j
    congr 1
    symm
    calc
      beta^j = beta^(16*(j/16)+j%16) := congrArg (fun n=>beta^n) (by omega)
      _ = _ := by rw [pow_add,pow_mul,show (16:Nat)=8*2 by decide,pow_mul,beta_eight,one_pow,one_pow,one_mul]
  · change Multiplicative.ofAdd ((j%16:Nat):ZMod 16)=Multiplicative.ofAdd (j:ZMod 16)
    congr 1
    apply ZMod.val_injective 16
    rw [ZMod.val_natCast,ZMod.val_natCast,Nat.mod_mod]
theorem G16_inj : Function.Injective G16 := by
  intro a b h
  have hc := congrArg (fun x:G=>x.val.2) h
  change Multiplicative.ofAdd (a.2.val:ZMod 16)=Multiplicative.ofAdd (b.2.val:ZMod 16) at hc
  have h' := congrArg (fun z:ZMod 16=>z.val) (Multiplicative.ofAdd.injective hc)
  change (a.2.val:ZMod 16).val=(b.2.val:ZMod 16).val at h'
  rw [ZMod.val_natCast_of_lt a.2.isLt,ZMod.val_natCast_of_lt b.2.isLt] at h'
  have hij : a.2=b.2 := Fin.ext h'
  have he := congrArg (fun x:G=>x.val.1) h
  change a.1.val*beta^a.2.val=b.1.val*beta^b.2.val at he
  rw [hij] at he
  exact Prod.ext (Subtype.ext (mul_right_cancel he)) hij
theorem G_card : Nat.card G=2073600 := by
  calc
    Nat.card G=Nat.card (L×Fin 16) := Nat.card_congr (Equiv.ofBijective G16 ⟨G16_inj,G16_surj⟩).symm
    _ = 2073600 := by rw [Nat.card_prod,L_card,Nat.card_fin]; norm_num
def KGtoLH : KG →* LH where
  toFun x := ⟨projectionH x.val,(Subgroup.mem_prod.mp x.property).1⟩
  map_one' := rfl
  map_mul' _ _ := rfl
theorem KGtoLH_bij : Function.Bijective KGtoLH := by
  constructor
  · intro a b h
    apply Subtype.ext
    exact projectionH_inj_KG a.property b.property (congrArg Subtype.val h)
  · intro x
    have h : x.val∈KG.map projectionH := by rw [KG_proj_map]; exact x.property
    obtain ⟨g,hg,he⟩ := h
    exact ⟨⟨g,hg⟩,Subtype.ext he⟩
noncomputable def KG_LH_equiv : KG ≃* LH := MulEquiv.ofBijective KGtoLH KGtoLH_bij
theorem LH_not_simple : ¬ IsSimpleGroup LH := by
  intro h
  letI := h
  letI := S_nontrivial
  let E := KG_equiv.trans KG_LH_equiv
  let f : LH→* S := (MonoidHom.snd S S).comp E.symm.toMonoidHom
  obtain ⟨a,ha⟩ := exists_ne (1:S)
  have hL : E (a,1)∈f.ker := by
    change (E.symm (E (a,1))).2=1
    rw [MulEquiv.symm_apply_apply]
  have hR : E (1,a)∉f.ker := by
    intro hr
    change (E.symm (E (1,a))).2=1 at hr
    rw [MulEquiv.symm_apply_apply] at hr
    exact ha hr
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal f.ker (by infer_instance) with hb|ht
  · rw [hb,Subgroup.mem_bot] at hL
    have he := E.injective (hL.trans E.map_one.symm)
    exact ha (congrArg Prod.fst he)
  · exact hR (ht ▸ Subgroup.mem_top _)
theorem LH_below_NH : LH≤parityH.ker := by
  intro x hx
  apply (NH_eq_kernel x).2
  exact base_mem L (beta^2) hx
theorem counterexample_radical_free :
    Nat.card H=518400 ∧ parityH.ker.index=2 ∧
    (∀ x : H,x∉parityH.ker → orderOf x=8 ∨ orderOf x=16) ∧
    (∀ R : Subgroup H,R.Normal→IsSolvable R→R=⊥) ∧
    LH≤parityH.ker ∧ LH.Normal ∧
    (∀ N : Subgroup H,N.Normal→N≤LH→N=⊥∨N=LH) ∧
    ¬IsSolvable LH ∧ ¬IsSimpleGroup LH :=
  ⟨H_card,NH_index,H_outside_exact_order,radical_free,LH_below_NH,LH_normal,LH_minimal,LH_not_solvable,LH_not_simple⟩
theorem outer_order_exact (p : Equiv.Perm (Fin 10)) (hp : p∈S) :
    orderOf (p*alpha)=4 ∨ orderOf (p*alpha)=8 := by
  obtain ⟨h8,h2⟩ := outer_order_bound p hp
  have hd : orderOf (p*alpha)∣8 := orderOf_dvd_of_pow_eq_one h8
  have hn : ¬ orderOf (p*alpha)∣2 := fun h=>h2 (orderOf_dvd_iff_pow_eq_one.mp h)
  have hc : ∀ n : Fin 9,n.val∣8 → ¬n.val∣2 → n.val=4 ∨ n.val=8 := by decide
  exact hc ⟨orderOf (p*alpha),Nat.lt_succ_of_le (Nat.le_of_dvd (by decide : 0<8) hd)⟩ hd hn
def betaH : H := ⟨beta,generator_in L beta⟩
theorem betaH_outside : betaH∉parityH.ker := by
  intro h
  change (1:ZMod 2)=0 at h
  exact (by decide : (1:ZMod 2)≠0) h
theorem betaH_order : orderOf betaH=8 := by
  rcases H_outside_exact_order betaH betaH_outside with h|h
  · exact h
  · have hs : betaH^8=1 := Subtype.ext beta_eight
    have hdiv := orderOf_dvd_of_pow_eq_one hs
    rw [h] at hdiv
    exact False.elim ((by decide : ¬16∣8) hdiv)
def highH : H := ⟨block (generator 2) 1*beta,
  (H_form _).2 ⟨block (generator 2) 1,block_mem _ _ (generator_mem 2) S.one_mem,1,by rw [pow_one]⟩⟩
theorem highH_outside : highH∉parityH.ker := by
  intro h
  change (1:ZMod 2)=0 at h
  exact (by decide : (1:ZMod 2)≠0) h
theorem highH_pow8_ne : highH^8≠1 := by
  intro h
  have he := congrArg Subtype.val h
  change (block (generator 2) 1*beta)^8=1 at he
  rw [show (8:Nat)=2*4 by decide,pow_mul,twist_sq,block_pow,one_mul,mul_one] at he
  have hz : (generator 2*alpha)^4=1 := by
    apply Equiv.ext; intro x
    exact Sum.inr.inj (DFunLike.congr_fun he (Sum.inr x))
  have hn : ∃ x : Fin 10, iterate (fun x => gen 2 (aFun x)) 4 x≠x := by decide
  obtain ⟨x,hx⟩ := hn
  apply hx
  have hfun : (⇑(generator 2*alpha) : Fin 10 → Fin 10)=fun x=>gen 2 (aFun x) := rfl
  rw [←hfun,←pow_apply_iterate,hz]
  rfl
theorem highH_order : orderOf highH=16 := by
  rcases H_outside_exact_order highH highH_outside with h|h
  · exact False.elim (highH_pow8_ne (h ▸ pow_orderOf_eq_one highH))
  · exact h
end Lewis
#print axioms Lewis.pairToL_inj
#print axioms Lewis.pairToL_surj
#print axioms Lewis.L_card
#print axioms Lewis.beta_cube_not_mem
#print axioms Lewis.beta_small_not_mem
#print axioms Lewis.H4_surj
#print axioms Lewis.H4_index_eq
#print axioms Lewis.H4_inj
#print axioms Lewis.H_card
#print axioms Lewis.G16_surj
#print axioms Lewis.G16_inj
#print axioms Lewis.G_card
#print axioms Lewis.KGtoLH_bij
#print axioms Lewis.LH_not_simple
#print axioms Lewis.LH_below_NH
#print axioms Lewis.counterexample_radical_free
#print axioms Lewis.outer_order_exact
#print axioms Lewis.betaH_outside
#print axioms Lewis.betaH_order
#print axioms Lewis.highH_outside
#print axioms Lewis.highH_pow8_ne
#print axioms Lewis.highH_order
