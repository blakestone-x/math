import LewisSimple
import LewisSplit
import Mathlib.GroupTheory.Solvable
namespace Lewis
set_option maxHeartbeats 0
set_option maxRecDepth 10000
def leftHom : S →* P20 where
  toFun a := block a.val 1
  map_one' := block_one
  map_mul' a b := by rw [block_mul,mul_one]; rfl
def rightHom : S →* P20 where
  toFun a := block 1 a.val
  map_one' := block_one
  map_mul' a b := by rw [block_mul,one_mul]; rfl
theorem left_mem (a : S) : leftHom a∈L := block_mem _ _ a.property S.one_mem
theorem right_mem (a : S) : rightHom a∈L := block_mem _ _ S.one_mem a.property
theorem left_inj : Function.Injective leftHom := by
  intro a b h
  apply Subtype.ext
  apply Equiv.ext
  intro x
  exact Sum.inl.inj (DFunLike.congr_fun h (Sum.inl x))
theorem right_inj : Function.Injective rightHom := by
  intro a b h
  apply Subtype.ext
  apply Equiv.ext
  intro x
  exact Sum.inr.inj (DFunLike.congr_fun h (Sum.inr x))
theorem left_right (a b : S) : leftHom a * rightHom b = block a.val b.val := by
  change block a.val 1 * block 1 b.val = _
  rw [block_mul,mul_one,one_mul]
theorem block_inv (a b : Equiv.Perm (Fin 10)) : (block a b)⁻¹=block a⁻¹ b⁻¹ := by
  apply Equiv.ext
  intro x
  cases x <;> rfl
theorem left_to_right (a : S) : beta*leftHom a*beta⁻¹=rightHom a := by
  change beta*block a.val 1*beta⁻¹=block 1 a.val
  rw [beta_conj,mul_one,mul_inv_cancel]
theorem noncentral (a : S) (ha : a≠1) :
    ∃ c : S, c*a≠a*c := by
  classical
  by_contra h
  push Not at h
  apply ha
  apply Subtype.ext
  exact centralizer_trivial a.val (fun s hs => by
    have hh := h ⟨s,hs⟩
    exact (congrArg Subtype.val hh).symm)
theorem left_nontriv (N : Subgroup P20)
    (hN : ∀ g∈L, ∀ x∈N, g*x*g⁻¹∈N)
    (a b : S) (hab : block a.val b.val∈N) (ha : a≠1) :
    ∃ x : S, x≠1 ∧ leftHom x∈N := by
  obtain ⟨c,hc⟩ := noncentral a ha
  let x := c*a*c⁻¹*a⁻¹
  have hx : x≠1 := by
    intro h
    apply hc
    have he : x*a*c = a*c := by rw [h,one_mul]
    have hcalc : x*a*c=c*a := by dsimp [x]; group
    rw [hcalc] at he
    exact he
  have hn := hN (leftHom c) (left_mem c) _ hab
  have hp := N.mul_mem hn (N.inv_mem hab)
  refine ⟨x,hx,?_⟩
  change block c.val 1 * block a.val b.val * (block c.val 1)⁻¹ * (block a.val b.val)⁻¹ ∈ N at hp
  rw [block_inv,block_inv,block_mul,block_mul,block_mul] at hp
  simpa [leftHom,x] using hp
theorem allLeft (N : Subgroup P20)
    (hN : ∀ g∈L, ∀ x∈N, g*x*g⁻¹∈N)
    (h : ∃ x : S, x≠1 ∧ leftHom x∈N) :
    ∀ a : S, leftHom a∈N := by
  let M := N.comap leftHom
  have hm : M.Normal := ⟨fun x hx g => by
    change leftHom (g*x*g⁻¹)∈N
    rw [map_mul,map_mul,map_inv]
    exact hN _ (left_mem g) _ hx⟩
  obtain ⟨x,hx,hmem⟩ := h
  rcases simple_normal M hm with hbot|htop
  · have hh : x∈M := hmem
    rw [hbot,Subgroup.mem_bot] at hh
    exact False.elim (hx hh)
  · intro a
    change a∈M
    rw [htop]
    exact Subgroup.mem_top _
theorem invariant_subgroup_dichotomy (N : Subgroup P20) (hle : N≤L)
    (hN : ∀ g∈L, ∀ x∈N, g*x*g⁻¹∈N)
    (hb : ∀ x∈N, beta*x*beta⁻¹∈N) :
    N=⊥ ∨ N=L := by
  classical
  by_cases h : ∀ x∈N, x=1
  · exact Or.inl ((Subgroup.eq_bot_iff_forall N).2 h)
  · push Not at h
    obtain ⟨p,hp,hne⟩ := h
    obtain ⟨a,b,ha,hb',rfl⟩ := hle hp
    let aa : S := ⟨a,ha⟩
    let bb : S := ⟨b,hb'⟩
    have hp' : block aa.val bb.val∈N := hp
    have hleft : ∃ x:S,x≠1 ∧ leftHom x∈N := by
      by_cases hna : aa≠1
      · exact left_nontriv N hN aa bb hp' hna
      · have hnb : bb≠1 := by
          intro hbb
          apply hne
          change block aa.val bb.val=1
          rw [show aa=1 by exact not_not.mp hna,hbb]
          exact block_one
        let c : S := ⟨alpha*b*alpha⁻¹,(alpha_normalizes b hb').1⟩
        have hc : c≠1 := by
          intro h
          apply hnb
          apply Subtype.ext
          have he := congrArg Subtype.val h
          change alpha*b*alpha⁻¹=1 at he
          calc
            b = alpha⁻¹*(alpha*b*alpha⁻¹)*alpha := by group
            _ = 1 := by rw [he]; group
        have hh := hb _ hp'
        rw [beta_conj] at hh
        exact left_nontriv N hN c aa hh hc
    have hall := allLeft N hN hleft
    have hr (b : S) : rightHom b∈N := by
      have hh := hb _ (hall b)
      rw [left_to_right] at hh
      exact hh
    right
    apply le_antisymm hle
    rintro p ⟨a,b,ha,hb,rfl⟩
    rw [←left_right ⟨a,ha⟩ ⟨b,hb⟩]
    exact N.mul_mem (hall _) (hr _)
theorem L_le_H : L≤H := fun _ hx => base_mem L beta hx
def LH : Subgroup H := L.comap H.subtype
theorem LH_normal : LH.Normal := by
  constructor
  intro x hx g
  change g.val*x.val*g.val⁻¹∈L
  obtain ⟨l,hl,j,hj⟩ := (H_form g.val).1 g.property
  rw [hj]
  have he : l*beta^j*x.val*(l*beta^j)⁻¹ = l*(beta^j*x.val*(beta^j)⁻¹)*l⁻¹ := by group
  rw [he]
  exact L.mul_mem (L.mul_mem hl (beta_pow_normalizes_L j _ hx)) (L.inv_mem hl)
theorem LH_map : LH.map H.subtype=L := by
  ext x
  constructor
  · rintro ⟨y,hy,rfl⟩
    exact hy
  · intro hx
    exact ⟨⟨x,L_le_H hx⟩,hx,rfl⟩
theorem LH_minimal (N : Subgroup H) (hn : N.Normal) (hle : N≤LH) : N=⊥ ∨ N=LH := by
  let M := N.map H.subtype
  have hm : M≤L := by rw [←LH_map]; exact Subgroup.map_mono hle
  have hinv (g : P20) (hg : g∈H) (x : P20) (hx : x∈M) : g*x*g⁻¹∈M := by
    obtain ⟨y,hy,rfl⟩ := hx
    exact ⟨⟨g,hg⟩*y*⟨g,hg⟩⁻¹,hn.conj_mem _ hy _,rfl⟩
  rcases invariant_subgroup_dichotomy M hm (fun g hg=>hinv g (L_le_H hg))
      (fun x hx=>hinv beta (generator_in L beta) x hx) with hbot|htop
  · left
    apply (Subgroup.eq_bot_iff_forall N).2
    intro x hx
    have h : x.val∈M := ⟨x,hx,rfl⟩
    rw [hbot,Subgroup.mem_bot] at h
    exact Subtype.ext h
  · right
    apply Subgroup.map_subtype_inj.mp
    rw [←show M=N.map H.subtype from rfl,htop,LH_map]
theorem S_not_solvable : ¬ IsSolvable S := by
  letI := S_simple
  intro h
  exact S_noncommute ((IsSimpleGroup.comm_iff_isSolvable (G:=S)).2 h _ _)
theorem H_centralizer (p : P20) (hp : p∈H) (hc : ∀ l∈L,p*l=l*p) : p=1 := by
  have hside : side (p (Sum.inl 0))=0 := by
    cases hh : p (Sum.inl 0) with
    | inl y => rfl
    | inr y =>
      have h := DFunLike.congr_fun (hc (leftHom (genElt 0)) (left_mem _)) (Sum.inl 0)
      change p (Sum.inl (gen 0 0)) = (leftHom (genElt 0)) (p (Sum.inl 0)) at h
      rw [hh] at h
      change p (Sum.inl (gen 0 0)) = Sum.inr y at h
      rw [←hh] at h
      exact False.elim ((show gen 0 0≠0 from by decide) (Sum.inl.inj (p.injective h)))
  obtain ⟨l,hl,j,hj⟩ := (H_form p).1 hp
  have hzero := hside
  rw [hj] at hzero
  change side (l ((beta^j) (Sum.inl 0)))=0 at hzero
  rw [side_L l hl,side_beta_pow] at hzero
  have hz : (j:ZMod 2)=0 := by simpa [side] using hzero
  have hh := congrArg (fun z:ZMod 2=>z.val) hz
  change (j:ZMod 2).val=(0:ZMod 2).val at hh
  rw [ZMod.val_natCast] at hh
  change j%2=0 at hh
  have hje : j=2*(j/2) := by omega
  obtain ⟨a,b,ha,hb,rfl⟩ := hl
  have he : p=block (a*alpha^(j/2)) (b*alpha^(j/2)) := by
    calc
      p = block a b*beta^j := hj
      _ = block a b*beta^(2*(j/2)) := congrArg (fun n => block a b*beta^n) hje
      _ = _ := by rw [pow_mul,beta_sq,block_pow,block_mul]
  rw [he] at hc
  have ha' : a*alpha^(j/2)=1 := by
    apply centralizer_trivial
    intro s hs
    have h := hc (block s 1) (block_mem _ _ hs S.one_mem)
    rw [block_mul,block_mul] at h
    apply Equiv.ext
    intro x
    exact Sum.inl.inj (DFunLike.congr_fun h (Sum.inl x))
  have hb' : b*alpha^(j/2)=1 := by
    apply centralizer_trivial
    intro s hs
    have h := hc (block 1 s) (block_mem _ _ S.one_mem hs)
    rw [block_mul,block_mul] at h
    apply Equiv.ext
    intro x
    exact Sum.inr.inj (DFunLike.congr_fun h (Sum.inr x))
  rw [he,ha',hb',block_one]
def leftIntoH : S →* H where
  toFun a := ⟨leftHom a,L_le_H (left_mem a)⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' _ _ := Subtype.ext (map_mul _ _ _)
theorem leftIntoH_inj : Function.Injective leftIntoH := fun _ _ h => left_inj (congrArg Subtype.val h)
theorem LH_not_solvable : ¬ IsSolvable LH := by
  intro h
  letI := h
  let f : S →* LH := {
    toFun := fun a => ⟨leftIntoH a,left_mem a⟩
    map_one' := Subtype.ext (map_one _)
    map_mul' := fun _ _ => Subtype.ext (map_mul _ _ _) }
  have hf : Function.Injective f := fun a b he => leftIntoH_inj (congrArg Subtype.val he)
  exact S_not_solvable (solvable_of_solvable_injective hf)
theorem radical_free (R : Subgroup H) (hR : R.Normal) (hs : IsSolvable R) : R=⊥ := by
  letI : R.Normal := hR
  letI : LH.Normal := LH_normal
  letI : IsSolvable R := hs
  let M := R ⊓ LH
  have hm : M.Normal := inferInstance
  have hbot : M=⊥ := by
    rcases LH_minimal M hm inf_le_right with hm0|hm1
    · exact hm0
    · exfalso
      have hle : LH≤R := hm1 ▸ inf_le_left
      let f : LH →* R := Subgroup.inclusion hle
      exact LH_not_solvable (solvable_of_solvable_injective (Subgroup.inclusion_injective hle))
  apply (Subgroup.eq_bot_iff_forall R).2
  intro r hr
  have hc : ∀ l∈LH, r*l=l*r := by
    intro l hl
    have h1 : r*l*r⁻¹*l⁻¹∈LH := LH.mul_mem (LH_normal.conj_mem _ hl _) (LH.inv_mem hl)
    have he : r*l*r⁻¹*l⁻¹ = r*(l*r⁻¹*l⁻¹) := by group
    have h2 : r*l*r⁻¹*l⁻¹∈R := by
      rw [he]
      exact R.mul_mem hr (hR.conj_mem _ (R.inv_mem hr) _)
    have hh : r*l*r⁻¹*l⁻¹∈M := ⟨h2,h1⟩
    rw [hbot,Subgroup.mem_bot] at hh
    calc
      r*l = (r*l*r⁻¹*l⁻¹)*l*r := by group
      _ = l*r := by rw [hh,one_mul]
  apply Subtype.ext
  exact H_centralizer r.val r.property (fun l hl=>congrArg Subtype.val (hc ⟨l,L_le_H hl⟩ hl))
def KG : Subgroup G := K.comap G.subtype
theorem KG_ker : KG=projection16.ker := by
  ext x
  constructor
  · intro hx
    exact Subgroup.mem_bot.mp (Subgroup.mem_prod.mp hx).2
  · intro hx
    have hzero : x.val.2=1 := hx
    obtain ⟨l,hl,j,hj⟩ := (G_form x.val).1 x.property
    have hh : Multiplicative.ofAdd (j:ZMod 16)=1 := by rw [hj] at hzero; exact hzero
    have hz : (j:ZMod 16)=0 := hh
    have hv := congrArg (fun z : ZMod 16=>z.val) hz
    change (j:ZMod 16).val=(0:ZMod 16).val at hv
    rw [ZMod.val_natCast] at hv
    change j%16=0 at hv
    have he : j=16*(j/16) := by omega
    have hpow : beta^j=1 := by
      calc
        beta^j = beta^(16*(j/16)) := congrArg (fun n=>beta^n) he
        _ = 1 := by rw [pow_mul,show (16:Nat)=8*2 by decide,pow_mul,beta_eight,one_pow,one_pow]
    change x.val∈K
    rw [hj,hpow,mul_one]
    exact Subgroup.mem_prod.mpr ⟨hl,Subgroup.mem_bot.mpr hh⟩
theorem KG_normal : KG.Normal := by rw [KG_ker]; infer_instance
theorem KG_below_NG : KG≤NG := by
  intro x hx
  rw [KG_ker] at hx
  change parity16 (projection16 x)=1
  have he : projection16 x=1 := hx
  rw [he,map_one]
def projectionH : G →* H where
  toFun x := ⟨x.val.1,by
    obtain ⟨l,hl,j,hj⟩ := (G_form x.val).1 x.property
    exact (H_form _).2 ⟨l,hl,j,congrArg Prod.fst hj⟩⟩
  map_one' := rfl
  map_mul' _ _ := rfl
theorem projectionH_surj : Function.Surjective projectionH := by
  intro x
  obtain ⟨l,hl,j,hj⟩ := (H_form x.val).1 x.property
  refine ⟨⟨(x.val,Multiplicative.ofAdd (j:ZMod 16)), (G_form _).2 ⟨l,hl,j,Prod.ext hj rfl⟩⟩,?_⟩
  rfl
theorem KG_proj_map : KG.map projectionH=LH := by
  ext p
  constructor
  · rintro ⟨x,hx,rfl⟩
    exact (Subgroup.mem_prod.mp hx).1
  · intro hp
    have hk : (p.val,(1:C16)) ∈ K := Subgroup.mem_prod.mpr ⟨hp,Subgroup.one_mem _⟩
    exact ⟨⟨(p.val,1),base_mem K gBeta hk⟩,hk,rfl⟩
theorem projectionH_inj_KG {x y : G} (hx : x∈KG) (hy : y∈KG)
    (he : projectionH x=projectionH y) : x=y := by
  apply Subtype.ext
  apply Prod.ext
  · exact congrArg Subtype.val he
  · have hx' : x.val.2=1 := Subgroup.mem_bot.mp (Subgroup.mem_prod.mp hx).2
    have hy' : y.val.2=1 := Subgroup.mem_bot.mp (Subgroup.mem_prod.mp hy).2
    rw [hx',hy']
theorem KG_minimal (N : Subgroup G) (hn : N.Normal) (hle : N≤KG) : N=⊥ ∨ N=KG := by
  let M := N.map projectionH
  have hm : M.Normal := hn.map _ projectionH_surj
  have hle' : M≤LH := by rw [←KG_proj_map]; exact Subgroup.map_mono hle
  rcases LH_minimal M hm hle' with hbot|htop
  · left
    apply (Subgroup.eq_bot_iff_forall N).2
    intro x hx
    have h : projectionH x∈M := ⟨x,hx,rfl⟩
    rw [hbot,Subgroup.mem_bot] at h
    exact projectionH_inj_KG (hle hx) (KG.one_mem) (h.trans (map_one _).symm)
  · right
    apply le_antisymm hle
    intro x hx
    have h : projectionH x∈LH := by rw [←KG_proj_map]; exact ⟨x,hx,rfl⟩
    rw [←htop] at h
    obtain ⟨y,hy,he⟩ := h
    have he' := projectionH_inj_KG (hle hy) hx he
    simpa [he'] using hy
def pairIntoKG : S×S →* KG where
  toFun p := ⟨⟨(block p.1.val p.2.val,1),base_mem K gBeta
    (Subgroup.mem_prod.mpr ⟨block_mem _ _ p.1.property p.2.property,Subgroup.one_mem _⟩)⟩,
    Subgroup.mem_prod.mpr ⟨block_mem _ _ p.1.property p.2.property,Subgroup.one_mem _⟩⟩
  map_one' := by
    apply Subtype.ext; apply Subtype.ext; apply Prod.ext
    · exact block_one
    · rfl
  map_mul' a b := by
    apply Subtype.ext; apply Subtype.ext; apply Prod.ext
    · change block (a.1.val*b.1.val) (a.2.val*b.2.val) =
        block a.1.val a.2.val * block b.1.val b.2.val
      rw [block_mul]
    · change (1:C16)=1*1
      rw [one_mul]
theorem pairIntoKG_inj : Function.Injective pairIntoKG := by
  intro a b h
  have he : block a.1.val a.2.val = block b.1.val b.2.val :=
    congrArg (fun x : KG=>x.val.val.1) h
  apply Prod.ext
  · apply Subtype.ext; apply Equiv.ext; intro x
    exact Sum.inl.inj (DFunLike.congr_fun he (Sum.inl x))
  · apply Subtype.ext; apply Equiv.ext; intro x
    exact Sum.inr.inj (DFunLike.congr_fun he (Sum.inr x))
theorem pairIntoKG_surj : Function.Surjective pairIntoKG := by
  intro x
  have hx : x.val.val∈K := x.property
  obtain ⟨hl,hr⟩ := Subgroup.mem_prod.mp hx
  obtain ⟨a,b,ha,hb,he⟩ := hl
  refine ⟨(⟨a,ha⟩,⟨b,hb⟩),?_⟩
  apply Subtype.ext; apply Subtype.ext; apply Prod.ext
  · exact he.symm
  · exact (Subgroup.mem_bot.mp hr).symm
noncomputable def KG_equiv : S×S ≃* KG := MulEquiv.ofBijective pairIntoKG ⟨pairIntoKG_inj,pairIntoKG_surj⟩
theorem KG_nonsolvable : ¬ IsSolvable KG := by
  intro h
  letI := h
  let f : S →* KG := pairIntoKG.comp (MonoidHom.inl S S)
  have hf : Function.Injective f := fun a b he => congrArg Prod.fst (pairIntoKG_inj he)
  exact S_not_solvable (solvable_of_solvable_injective hf)
theorem KG_not_simple : ¬ IsSimpleGroup KG := by
  intro h
  letI := h
  letI := S_nontrivial
  let f : KG →* S := (MonoidHom.snd S S).comp KG_equiv.symm.toMonoidHom
  have hnon : ∃ a:S,a≠1 := exists_ne 1
  obtain ⟨a,ha⟩ := hnon
  have hL : KG_equiv (a,1)∈f.ker := by
    change (KG_equiv.symm (KG_equiv (a,1))).2=1
    rw [MulEquiv.symm_apply_apply]
  have hR : KG_equiv (1,a)∉f.ker := by
    intro hr
    change (KG_equiv.symm (KG_equiv (1,a))).2=1 at hr
    rw [MulEquiv.symm_apply_apply] at hr
    exact ha hr
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal f.ker (by infer_instance) with hb|ht
  · rw [hb,Subgroup.mem_bot] at hL
    have he := KG_equiv.injective (hL.trans KG_equiv.map_one.symm)
    exact ha (congrArg Prod.fst he)
  · exact hR (ht ▸ Subgroup.mem_top _)
theorem counterexample_equal_order :
    NG.index=2 ∧ (∀ x : G, x∉NG → orderOf x=16) ∧ KG≤NG ∧ KG.Normal ∧
    (∀ N : Subgroup G, N.Normal → N≤KG → N=⊥ ∨ N=KG) ∧
    ¬ IsSolvable KG ∧ ¬ IsSimpleGroup KG :=
  ⟨NG_index,outside_G_exact_order,KG_below_NG,KG_normal,KG_minimal,KG_nonsolvable,KG_not_simple⟩
end Lewis
#print axioms Lewis.left_mem
#print axioms Lewis.right_mem
#print axioms Lewis.left_inj
#print axioms Lewis.right_inj
#print axioms Lewis.left_right
#print axioms Lewis.block_inv
#print axioms Lewis.left_to_right
#print axioms Lewis.noncentral
#print axioms Lewis.left_nontriv
#print axioms Lewis.allLeft
#print axioms Lewis.invariant_subgroup_dichotomy
#print axioms Lewis.L_le_H
#print axioms Lewis.LH_normal
#print axioms Lewis.LH_map
#print axioms Lewis.LH_minimal
#print axioms Lewis.S_not_solvable
#print axioms Lewis.H_centralizer
#print axioms Lewis.leftIntoH_inj
#print axioms Lewis.LH_not_solvable
#print axioms Lewis.radical_free
#print axioms Lewis.KG_ker
#print axioms Lewis.KG_normal
#print axioms Lewis.KG_below_NG
#print axioms Lewis.projectionH_surj
#print axioms Lewis.KG_proj_map
#print axioms Lewis.projectionH_inj_KG
#print axioms Lewis.KG_minimal
#print axioms Lewis.pairIntoKG_inj
#print axioms Lewis.pairIntoKG_surj
#print axioms Lewis.KG_nonsolvable
#print axioms Lewis.KG_not_simple
#print axioms Lewis.counterexample_equal_order
