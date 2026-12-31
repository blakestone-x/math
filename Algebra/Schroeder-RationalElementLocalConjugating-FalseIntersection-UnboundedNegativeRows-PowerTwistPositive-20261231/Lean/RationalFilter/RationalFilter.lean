import Mathlib.Tactic
import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
import Mathlib.Data.ZMod.Basic
open scoped BigOperators
namespace RationalFilter
variable {ι : Type*}
variable (F : ι→Type*) [∀ i,Field (F i)] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)]
def commonSign : Subgroup (∀ i,(F i)ˣ) where
  carrier := {h | ∀ i j,quadraticChar (F i) (h i : F i)=quadraticChar (F j) (h j : F j)}
  one_mem' := by intro i j; simp
  mul_mem' := by
    intro a b ha hb i j
    change quadraticChar (F i) ((a i : F i)*(b i : F i))=quadraticChar (F j) ((a j : F j)*(b j : F j))
    rw [map_mul,map_mul,ha i j,hb i j]
  inv_mem' := by
    intro a ha i j
    have hi : quadraticChar (F i) (↑((a i)⁻¹):F i)*quadraticChar (F i) (a i : F i)=1 := by
      rw [←map_mul,←Units.val_mul,inv_mul_cancel,Units.val_one,map_one]
    have hj : quadraticChar (F j) (↑((a j)⁻¹):F j)*quadraticChar (F j) (a j : F j)=1 := by
      rw [←map_mul,←Units.val_mul,inv_mul_cancel,Units.val_one,map_one]
    change quadraticChar (F i) (↑((a i)⁻¹):F i)=quadraticChar (F j) (↑((a j)⁻¹):F j)
    have h := ha i j
    rw [h] at hi
    exact mul_right_cancel₀ (fun hz=>by rw [hz,mul_zero] at hj; norm_num at hj) (hi.trans hj.symm)
abbrev H := commonSign F
def act (h : H F) (a : ∀ i,F i) : ∀ i,F i := fun i=>(h.val i : F i)*a i
theorem act_one (a : ∀ i,F i) : act F 1 a=a := by funext i; simp [act]
theorem act_mul (h k : H F) (a : ∀ i,F i) : act F (h*k) a=act F h (act F k a) := by
  funext i
  change ((h.val i:F i)*(k.val i:F i))*a i=(h.val i:F i)*((k.val i:F i)*a i)
  ring
theorem act_add (h : H F) (a b : ∀ i,F i) : act F h (a+b)=act F h a+act F h b := by
  funext i
  change (h.val i:F i)*(a i+b i)=(h.val i:F i)*a i+(h.val i:F i)*b i
  ring
structure Affine where
  a : ∀ i,F i
  h : H F
@[ext] theorem Affine.ext {g k : Affine F} (ha : g.a=k.a) (hh : g.h=k.h) : g=k := by cases g; cases k; simp_all
instance : One (Affine F) := ⟨⟨0,1⟩⟩
instance : Mul (Affine F) := ⟨fun g k=>⟨g.a+act F g.h k.a,g.h*k.h⟩⟩
instance : Inv (Affine F) := ⟨fun g=>⟨-(act F g.h⁻¹ g.a),g.h⁻¹⟩⟩
theorem aff_mul_a (g k : Affine F) : (g*k).a=g.a+act F g.h k.a := rfl
theorem aff_mul_h (g k : Affine F) : (g*k).h=g.h*k.h := rfl
theorem aff_inv_a (g : Affine F) : (g⁻¹).a=-(act F g.h⁻¹ g.a) := rfl
theorem aff_inv_h (g : Affine F) : (g⁻¹).h=g.h⁻¹ := rfl
theorem aff_one_a : (1:Affine F).a=0 := rfl
theorem aff_one_h : (1:Affine F).h=1 := rfl
instance : Group (Affine F) where
  mul_assoc g k m := by
    ext
    · simp only [aff_mul_a,aff_mul_h,act_mul,act_add,add_assoc]
    · simp only [aff_mul_h,mul_assoc]
  one_mul g := by
    ext
    · simp [aff_mul_a,aff_one_a,aff_one_h,act_one]
    · simp [aff_mul_h,aff_one_h]
  mul_one g := by
    ext
    · have hz : act F g.h 0=0 := by funext i; simp [act]
      simp [aff_mul_a,aff_one_a,hz]
    · simp [aff_mul_h,aff_one_h]
  inv_mul_cancel g := by
    ext
    · simp [aff_mul_a,aff_inv_a,aff_inv_h,aff_one_a]
    · simp [aff_mul_h,aff_inv_h,aff_one_h]
def translation (a : ∀ i,F i) : Affine F := ⟨a,1⟩
def multiplier (h : H F) : Affine F := ⟨0,h⟩
theorem translation_mul (a b : ∀ i,F i) : translation F a*translation F b=translation F (a+b) := by
  apply Affine.ext
  · simp [aff_mul_a,translation,act_one]
  · simp [aff_mul_h,translation]
theorem translation_inj : Function.Injective (translation F) := fun _ _ h=>congrArg Affine.a h
theorem translation_one : translation F 0=1 := rfl
theorem translation_pow (a : ∀ i,F i) (n : ℕ) : (translation F a)^n=translation F (n•a) := by
  induction n with
  | zero => simp [translation_one]
  | succ n ih => rw [pow_succ,ih,translation_mul,succ_nsmul]
theorem conjugate_translation (g : Affine F) (a : ∀ i,F i) :
    g*translation F a*g⁻¹=translation F (act F g.h a) := by
  apply Affine.ext
  · simp only [aff_mul_a,aff_mul_h,translation,mul_one,aff_inv_a]
    have he : act F g.h (-(act F g.h⁻¹ g.a)) = -g.a := by
      funext i
      change (g.h.val i:F i)*(-(((g.h⁻¹).val i:F i)*g.a i))=-(g.a i)
      -- use pointwise cancellation of the multiplier
      simp only [Subgroup.coe_inv,Pi.inv_apply,Units.val_inv_eq_inv_val]
      have hh : (g.h.val i:F i)≠0 := Units.ne_zero _
      field_simp
    rw [he]
    abel
  · simp [aff_mul_h,aff_inv_h,translation]
theorem conjugation_iff (a b : ∀ i,F i) :
    (∃ g : Affine F,g*translation F a*g⁻¹=translation F b) ↔
      ∃ h : H F,act F h a=b := by
  constructor
  · rintro ⟨g,hg⟩
    rw [conjugate_translation] at hg
    exact ⟨g.h,translation_inj F hg⟩
  · rintro ⟨h,hh⟩
    exact ⟨multiplier F h,by rw [conjugate_translation]; exact congrArg (translation F) hh⟩
def projection : Affine F→*H F where
  toFun := Affine.h
  map_one' := rfl
  map_mul' := fun _ _=>rfl
theorem kernel_translation (g : Affine F) (hg : g∈(projection F).ker) : g=translation F g.a := by
  apply Affine.ext F
  · rfl
  · exact MonoidHom.mem_ker.1 hg
theorem kernel_commute (g k : Affine F) (hg : g∈(projection F).ker) (hk : k∈(projection F).ker) :
    g*k=k*g := by
  rw [kernel_translation F g hg,kernel_translation F k hk,translation_mul,translation_mul,add_comm]
theorem metabelian (F : ι→Type*) [∀ i,Field (F i)] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)] :
    ⁅commutator (Affine F),commutator (Affine F)⁆=⊥ := by
  have hk : commutator (Affine F)≤(projection F).ker := by
    change ⁅(⊤ : Subgroup (Affine F)),⊤⁆≤_
    apply Subgroup.commutator_le.2
    intro g hg k hk
    apply MonoidHom.mem_ker.2
    rw [commutatorElement_def,map_mul,map_mul,map_mul,map_inv,map_inv]
    rw [mul_comm ((projection F) g) ((projection F) k)]
    group
  apply le_antisymm _ bot_le
  apply Subgroup.commutator_le.2
  intro g hg k hk'
  rw [Subgroup.mem_bot,commutatorElement_def,kernel_commute F g k (hk hg) (hk hk')]
  group
theorem unit_sign (i : ι) (u : (F i)ˣ) :
    quadraticChar (F i) (u:F i)=1 ∨ quadraticChar (F i) (u:F i)=-1 :=
  quadraticChar_dichotomy (Units.ne_zero u)
theorem sign_realization (hodd : ∀ i,ringChar (F i)≠2) (i : ι) (s : ℤ)
    (hs : s=1∨s=-1) : ∃ u:(F i)ˣ,quadraticChar (F i) (u:F i)=s := by
  rcases hs with rfl|rfl
  · exact ⟨1,by simp⟩
  · exact quadraticChar_exists_neg_one' (hodd i)
theorem orbit_iff_signs (hodd : ∀ i,ringChar (F i)≠2) (u : ∀ i,(F i)ˣ) (a : ∀ i,F i) :
    (∃ h : H F,act F h a=(fun i=>(u i:F i)*a i)) ↔
      ∀ i j,a i≠0→a j≠0→quadraticChar (F i) (u i:F i)=quadraticChar (F j) (u j:F j) := by
  classical
  constructor
  · rintro ⟨h,hh⟩ i j hi hj
    have h1 : (h.val i:F i)=(u i:F i) := mul_right_cancel₀ hi (congrFun hh i)
    have h2 : (h.val j:F j)=(u j:F j) := mul_right_cancel₀ hj (congrFun hh j)
    rw [←h1,←h2]
    exact h.property i j
  · intro hh
    by_cases hn : ∃ i,a i≠0
    · obtain ⟨i0,hi0⟩ := hn
      let s := quadraticChar (F i0) (u i0:F i0)
      have hs : s=1∨s=-1 := unit_sign F i0 (u i0)
      choose v hv using (fun i=>sign_realization F hodd i s hs)
      let w : ∀ i,(F i)ˣ := fun i=>if a i≠0 then u i else v i
      have hw : ∀ i,quadraticChar (F i) (w i:F i)=s := by
        intro i
        by_cases hi : a i≠0
        · simpa [w,hi,s] using hh i i0 hi hi0
        · simpa [w,not_not.1 hi] using hv i
      let h : H F := ⟨w,fun i j=>(hw i).trans (hw j).symm⟩
      refine ⟨h,?_⟩
      funext i
      by_cases hi : a i≠0
      · simp [act,h,w,hi]
      · simp [act,not_not.1 hi]
    · push Not at hn
      exact ⟨1,by funext i; simp [act,hn i]⟩
theorem scalar_orbit (hodd : ∀ i,ringChar (F i)≠2) (n : ℤ) (a : ∀ i,F i)
    (hn : ∀ i,a i≠0→(n:F i)≠0) :
    (∃ g : Affine F,g*translation F a*g⁻¹=translation F (fun i=>(n:F i)*a i)) ↔
      ∀ i j,a i≠0→a j≠0→quadraticChar (F i) (n:F i)=quadraticChar (F j) (n:F j) := by
  classical
  let u : ∀ i,(F i)ˣ := fun i=>if h:a i≠0 then Units.mk0 (n:F i) (hn i h) else 1
  have he : (fun i=>(u i:F i)*a i)=(fun i=>(n:F i)*a i) := by
    funext i
    by_cases hi : a i≠0
    · simp [u,hi]
    · simp [not_not.1 hi]
  rw [conjugation_iff,←he,orbit_iff_signs F hodd]
  constructor
  · intro h i j hi hj
    simpa [u,hi,hj] using h i j hi hj
  · intro h i j hi hj
    simpa [u,hi,hj] using h i j hi hj
def signSet (i : ι) (s : ℤ) : Finset ((F i)ˣ) :=
  Finset.univ.filter (fun u=>quadraticChar (F i) (u:F i)=s)
theorem signSet_mem (i : ι) (s : ℤ) (u : (F i)ˣ) :
    u∈signSet F i s ↔ quadraticChar (F i) (u:F i)=s := by simp [signSet]
theorem signSet_partition (i : ι) :
    (signSet F i 1).card+(signSet F i (-1)).card=Fintype.card ((F i)ˣ) := by
  classical
  have hd : Disjoint (signSet F i 1) (signSet F i (-1)) := by
    apply Finset.disjoint_left.2
    intro u hu hv
    have h1 := (signSet_mem F i 1 u).1 hu
    have h2 := (signSet_mem F i (-1) u).1 hv
    omega
  have he : signSet F i 1∪signSet F i (-1)=Finset.univ := by
    ext u
    simp only [Finset.mem_union,signSet_mem,Finset.mem_univ,iff_true]
    exact unit_sign F i u
  have hh := Finset.card_union_of_disjoint hd
  rw [he,Finset.card_univ] at hh
  exact hh.symm
theorem signSet_equal (i : ι) (hodd : ringChar (F i)≠2) :
    (signSet F i 1).card=(signSet F i (-1)).card := by
  classical
  obtain ⟨u,hu⟩ := quadraticChar_exists_neg_one' (F:=F i) hodd
  have hu' : quadraticChar (F i) (↑u⁻¹:F i)=-1 := by
    have h : quadraticChar (F i) (↑u⁻¹:F i)*quadraticChar (F i) (u:F i)=1 := by
      rw [←map_mul,←Units.val_mul,inv_mul_cancel,Units.val_one,map_one]
    rw [hu] at h
    linarith
  have he : (signSet F i 1).image (fun v=>u*v)=signSet F i (-1) := by
    ext v
    constructor
    · intro hv
      obtain ⟨w,hw,rfl⟩ := Finset.mem_image.1 hv
      apply (signSet_mem F i (-1) _).2
      rw [Units.val_mul,map_mul,hu,(signSet_mem F i 1 w).1 hw,mul_one]
    · intro hv
      refine Finset.mem_image.2 ⟨u⁻¹*v,?_,by group⟩
      apply (signSet_mem F i 1 _).2
      rw [Units.val_mul,map_mul,hu',(signSet_mem F i (-1) v).1 hv]
      norm_num
  rw [←he,Finset.card_image_of_injective _ (fun a b h=>mul_left_cancel h)]
theorem signSet_card (i : ι) (hodd : ringChar (F i)≠2) (s : ℤ) (hs : s=1∨s=-1) :
    (signSet F i s).card=(Fintype.card (F i)-1)/2 := by
  have h := signSet_partition F i
  rw [Fintype.card_units] at h
  have he := signSet_equal F i hodd
  rcases hs with rfl|rfl <;> omega
section Finite
variable [Fintype ι] [DecidableEq ι]
noncomputable instance : Fintype (H F) := Fintype.ofFinite _
noncomputable instance : Fintype (Affine F) := Fintype.ofEquiv ((∀ i,F i)×H F)
  { toFun := fun p=>⟨p.1,p.2⟩, invFun:=fun g=>(g.a,g.h), left_inv:=fun _=>rfl,right_inv:=fun _=>rfl }
theorem commonSign_card (hodd : ∀ i,ringChar (F i)≠2) [Nonempty ι] :
    Fintype.card (H F)=2*∏ i,(Fintype.card (F i)-1)/2 := by
  classical
  let P := Fintype.piFinset (fun i=>signSet F i 1)
  let M := Fintype.piFinset (fun i=>signSet F i (-1))
  let S := (Finset.univ : Finset (∀ i,(F i)ˣ)).filter (fun h=>h∈H F)
  have i0 : ι := Classical.choice inferInstance
  have hd : Disjoint P M := by
    apply Finset.disjoint_left.2
    intro h hp hm
    have h1 := (signSet_mem F i0 1 (h i0)).1 (Fintype.mem_piFinset.1 hp i0)
    have h2 := (signSet_mem F i0 (-1) (h i0)).1 (Fintype.mem_piFinset.1 hm i0)
    omega
  have he : S=P∪M := by
    ext h
    simp only [S,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_union,P,M,Fintype.mem_piFinset,signSet_mem]
    constructor
    · intro hh
      rcases unit_sign F i0 (h i0) with h1|h2
      · exact Or.inl (fun i=>(hh i i0).trans h1)
      · exact Or.inr (fun i=>(hh i i0).trans h2)
    · rintro (hh|hh) i j
      · exact (hh i).trans (hh j).symm
      · exact (hh i).trans (hh j).symm
  have hc : Fintype.card (H F)=S.card := Fintype.card_subtype (fun h : ∀ i,(F i)ˣ=>h∈H F)
  rw [hc,he,Finset.card_union_of_disjoint hd]
  have hp : P.card=∏ i,(Fintype.card (F i)-1)/2 := by
    dsimp [P]
    rw [Fintype.card_piFinset]
    exact Finset.prod_congr rfl (fun i _=>signSet_card F i (hodd i) 1 (Or.inl rfl))
  have hm : M.card=∏ i,(Fintype.card (F i)-1)/2 := by
    dsimp [M]
    rw [Fintype.card_piFinset]
    exact Finset.prod_congr rfl (fun i _=>signSet_card F i (hodd i) (-1) (Or.inr rfl))
  rw [hp,hm]
  ring
theorem affine_card : Fintype.card (Affine F)=(∏ i,Fintype.card (F i))*Fintype.card (H F) := by
  let e : Affine F≃((∀ i,F i)×H F) :=
    {toFun:=fun g=>(g.a,g.h),invFun:=fun p=>⟨p.1,p.2⟩,left_inv:=fun _=>rfl,right_inv:=fun _=>rfl}
  rw [Fintype.card_congr e,Fintype.card_prod,Fintype.card_pi]
omit [Fintype ι] in
theorem project_surjective (hodd : ∀ i,ringChar (F i)≠2) (i : ι) :
    Function.Surjective (fun h:H F=>h.val i) := by
  classical
  intro u
  let s := quadraticChar (F i) (u:F i)
  have hs : s=1∨s=-1 := unit_sign F i u
  choose v hv using (fun j=>sign_realization F hodd j s hs)
  let w : ∀ j,(F j)ˣ := fun j=>if h:j=i then h.symm ▸ u else v j
  have hw : ∀ j,quadraticChar (F j) (w j:F j)=s := by
    intro j
    by_cases h:j=i
    · subst j
      simp [w,s]
    · simpa [w,h] using hv j
  exact ⟨⟨w,fun j k=>(hw j).trans (hw k).symm⟩,by simp [w]⟩
def support (a : ∀ i,F i) : Finset ι := Finset.univ.filter (fun i=>a i≠0)
noncomputable def orbit (a : ∀ i,F i) : Finset (∀ i,F i) := Finset.univ.image (fun h:H F=>act F h a)
omit [∀ i,Fintype (F i)] [DecidableEq ι] in
theorem support_mem (a : ∀ i,F i) (i : ι) : i∈support F a ↔ a i≠0 := by simp [support]
omit [DecidableEq ι] in
theorem support_act (h : H F) (a : ∀ i,F i) : support F (act F h a)=support F a := by
  ext i
  rw [support_mem,support_mem]
  simp [act,Units.ne_zero]
def restrictH (S : Finset ι) (h : H F) : H (fun i : S=>F i.val) :=
  ⟨fun i=>h.val i.val,fun i j=>h.property i.val j.val⟩
omit [Fintype ι] in
theorem restrict_surjective (S : Finset ι) (hS : S.Nonempty) (hodd : ∀ i,ringChar (F i)≠2) :
    Function.Surjective (restrictH F S) := by
  classical
  intro u
  obtain ⟨i0,hi0⟩ := hS
  let s := quadraticChar (F i0) (u.val ⟨i0,hi0⟩:F i0)
  have hs : s=1∨s=-1 := unit_sign F i0 (u.val ⟨i0,hi0⟩)
  choose v hv using (fun j=>sign_realization F hodd j s hs)
  let w : ∀ i,(F i)ˣ := fun i=>if h:i∈S then u.val ⟨i,h⟩ else v i
  have hw : ∀ j,quadraticChar (F j) (w j:F j)=s := by
    intro j
    by_cases hj:j∈S
    · simpa [w,hj,s] using u.property ⟨j,hj⟩ ⟨i0,hi0⟩
    · simpa [w,hj] using hv j
  refine ⟨⟨w,fun i j=>(hw i).trans (hw j).symm⟩,?_⟩
  apply Subtype.ext
  funext i
  simp [restrictH,w]
noncomputable def supportAction (a : ∀ i,F i) (h : H (fun i : support F a=>F i.val)) :
    ∀ i,F i := fun i=>if hi:i∈support F a then (h.val ⟨i,hi⟩:F i)*a i else 0
theorem supportAction_restrict (a : ∀ i,F i) (h : H F) :
    supportAction F a (restrictH F (support F a) h)=act F h a := by
  funext i
  by_cases hi:i∈support F a
  · simp [supportAction,restrictH,hi,act]
  · have he : a i=0 := by simpa [support_mem] using hi
    simp [supportAction,hi,act,he]
theorem supportAction_inj (a : ∀ i,F i) : Function.Injective (supportAction F a) := by
  intro h k he
  apply Subtype.ext
  funext i
  apply Units.ext
  have hh := congrFun he i.val
  have hi := i.property
  have hn := (support_mem F a i.val).1 hi
  have hhk : (h.val i:F i.val)*a i.val=(k.val i:F i.val)*a i.val := by
    simpa [supportAction,hi] using hh
  exact mul_right_cancel₀ hn hhk
theorem orbit_card_support (a : ∀ i,F i) (hS : (support F a).Nonempty)
    (hodd : ∀ i,ringChar (F i)≠2) :
    (orbit F a).card=2*∏ i∈support F a,(Fintype.card (F i)-1)/2 := by
  classical
  let T := support F a
  haveI : Nonempty T := ⟨⟨hS.choose,hS.choose_spec⟩⟩
  have he : orbit F a=(Finset.univ : Finset (H (fun i:T=>F i.val))).image (supportAction F a) := by
    ext b
    constructor
    · intro hb
      obtain ⟨h,_,rfl⟩ := Finset.mem_image.1 hb
      exact Finset.mem_image.2 ⟨restrictH F T h,Finset.mem_univ _,supportAction_restrict F a h⟩
    · intro hb
      obtain ⟨u,_,rfl⟩ := Finset.mem_image.1 hb
      obtain ⟨h,rfl⟩ := restrict_surjective F T hS hodd u
      exact Finset.mem_image.2 ⟨h,Finset.mem_univ _,(supportAction_restrict F a h).symm⟩
  rw [he,Finset.card_image_of_injective _ (supportAction_inj F a),Finset.card_univ,
    commonSign_card (fun i:T=>F i.val) (fun i=>hodd i.val)]
  congr 1
  exact Finset.prod_attach T (fun i=>(Fintype.card (F i)-1)/2)
end Finite
namespace Examples
def p4 : Fin 4→ℕ := ![3,5,7,11]
def p5 : Fin 5→ℕ := ![3,5,7,13,17]
instance prime4 (i : Fin 4) : Fact (Nat.Prime (p4 i)) := ⟨by fin_cases i <;> decide⟩
instance prime5 (i : Fin 5) : Fact (Nat.Prime (p5 i)) := ⟨by fin_cases i <;> decide⟩
abbrev F4 (i : Fin 4) := ZMod (p4 i)
abbrev F5 (i : Fin 5) := ZMod (p5 i)
theorem odd4 : ∀ i,ringChar (F4 i)≠2 := by intro i; rw [ZMod.ringChar_zmod_n]; fin_cases i <;> decide
theorem odd5 : ∀ i,ringChar (F5 i)≠2 := by intro i; rw [ZMod.ringChar_zmod_n]; fin_cases i <;> decide
theorem H4_card : Fintype.card (H F4)=60 := by
  rw [commonSign_card F4 odd4]
  simp_rw [ZMod.card]
  rw [Fin.prod_univ_four]
  decide
theorem H5_card : Fintype.card (H F5)=576 := by
  rw [commonSign_card F5 odd5]
  simp_rw [ZMod.card]
  rw [Fin.prod_univ_succ,Fin.prod_univ_four]
  decide
theorem G4_card : Fintype.card (Affine F4)=69300 := by
  rw [affine_card,H4_card]
  simp_rw [ZMod.card]
  rw [Fin.prod_univ_four]
  decide
theorem G5_card : Fintype.card (Affine F5)=13366080 := by
  rw [affine_card,H5_card]
  simp_rw [ZMod.card]
  rw [Fin.prod_univ_succ,Fin.prod_univ_four]
  decide
theorem nz19 (i : Fin 4) : (19:F4 i)≠0 := by fin_cases i <;> decide
theorem nz43 (i : Fin 4) : (43:F4 i)≠0 := by fin_cases i <;> decide
theorem sign19 (i : Fin 4) : quadraticChar (F4 i) 19=(![(1:ℤ),1,-1,-1] : Fin 4→ℤ) i := by
  rw [quadraticChar_eq_pow_of_char_ne_two (odd4 i) (nz19 i),ZMod.card]
  fin_cases i <;> decide
theorem sign43 (i : Fin 4) : quadraticChar (F4 i) 43=(![(1:ℤ),-1,1,-1] : Fin 4→ℤ) i := by
  rw [quadraticChar_eq_pow_of_char_ne_two (odd4 i) (nz43 i),ZMod.card]
  fin_cases i <;> decide
theorem nzNeg1 (i : Fin 5) : (-1:F5 i)≠0 := by exact neg_ne_zero.mpr one_ne_zero
theorem nz2 (i : Fin 5) : (2:F5 i)≠0 := by fin_cases i <;> decide
theorem signNeg1 (i : Fin 5) : quadraticChar (F5 i) (-1)=(![(-1:ℤ),1,-1,1,1] : Fin 5→ℤ) i := by
  rw [quadraticChar_eq_pow_of_char_ne_two (odd5 i) (nzNeg1 i),ZMod.card]
  fin_cases i <;> decide
theorem sign2 (i : Fin 5) : quadraticChar (F5 i) 2=(![(-1:ℤ),-1,1,-1,1] : Fin 5→ℤ) i := by
  rw [quadraticChar_eq_pow_of_char_ne_two (odd5 i) (nz2 i),ZMod.card]
  fin_cases i <;> decide
def scalarFixed (F : ι→Type*) [∀ i,Field (F i)] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)]
    (n : ℤ) (a : ∀ i,F i) : Prop :=
  ∃ g : Affine F,g*translation F a*g⁻¹=translation F (fun i=>(n:F i)*a i)
theorem signature4 (i j : Fin 4) :
    quadraticChar (F4 i) 19=quadraticChar (F4 j) 19 ∧ quadraticChar (F4 i) 43=quadraticChar (F4 j) 43 ↔ i=j := by
  rw [sign19,sign19,sign43,sign43]
  fin_cases i <;> fin_cases j <;> decide
theorem joint19_43 (a : ∀ i,F4 i) :
    scalarFixed F4 19 a ∧ scalarFixed F4 43 a ↔ ∀ i j,a i≠0→a j≠0→i=j := by
  unfold scalarFixed
  rw [scalar_orbit F4 odd4 19 a (fun i _=>by simpa using nz19 i),
    scalar_orbit F4 odd4 43 a (fun i _=>by simpa using nz43 i)]
  constructor
  · rintro ⟨h1,h2⟩ i j hi hj
    exact (signature4 i j).1 ⟨by simpa using h1 i j hi hj,by simpa using h2 i j hi hj⟩
  · intro h
    exact ⟨fun i j hi hj=>by rw [h i j hi hj],fun i j hi hj=>by rw [h i j hi hj]⟩
def block5 : Fin 5→Fin 4 := ![0,1,2,1,3]
theorem signature5 (i j : Fin 5) :
    quadraticChar (F5 i) (-1)=quadraticChar (F5 j) (-1) ∧ quadraticChar (F5 i) 2=quadraticChar (F5 j) 2 ↔ block5 i=block5 j := by
  rw [signNeg1,signNeg1,sign2,sign2]
  fin_cases i <;> fin_cases j <;> decide
theorem jointNeg1_2 (a : ∀ i,F5 i) :
    scalarFixed F5 (-1) a ∧ scalarFixed F5 2 a ↔ ∀ i j,a i≠0→a j≠0→block5 i=block5 j := by
  unfold scalarFixed
  rw [scalar_orbit F5 odd5 (-1) a (fun i _=>by simp),
    scalar_orbit F5 odd5 2 a (fun i _=>by simpa using nz2 i)]
  constructor
  · rintro ⟨h1,h2⟩ i j hi hj
    exact (signature5 i j).1 ⟨by simpa using h1 i j hi hj,by simpa using h2 i j hi hj⟩
  · intro h
    exact ⟨fun i j hi hj=>by simpa using ((signature5 i j).2 (h i j hi hj)).1,
      fun i j hi hj=>by simpa using ((signature5 i j).2 (h i j hi hj)).2⟩
theorem natural_power (F : ι→Type*) [∀ i,Field (F i)] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)]
    (n : ℕ) (a : ∀ i,F i) : (translation F a)^n=translation F (fun i=>(n:F i)*a i) := by
  rw [translation_pow]
  congr 1
  funext i
  exact nsmul_eq_mul n (a i)
def rationalElement (F : ι→Type*) [∀ i,Field (F i)] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)]
    (a : ∀ i,F i) : Prop :=
  ∀ n : ℕ,Nat.Coprime n (orderOf (translation F a))→
    ∃ g : Affine F,g*translation F a*g⁻¹=(translation F a)^n
theorem scalarFixed_nat (F : ι→Type*) [∀ i,Field (F i)] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)]
    (n : ℕ) (a : ∀ i,F i) :
    scalarFixed F n a ↔ ∃ g : Affine F,g*translation F a*g⁻¹=(translation F a)^n := by
  unfold scalarFixed
  rw [natural_power]
  simp
theorem translation_order4 (a : ∀ i,F4 i) : orderOf (translation F4 a) ∣ 1155 := by
  apply orderOf_dvd_of_pow_eq_one
  rw [natural_power,←translation_one F4]
  congr 1
  funext i
  have hz : (1155:F4 i)=0 := by fin_cases i <;> decide
  simp [hz]
theorem order_coordinate4 (a : ∀ i,F4 i) (i : Fin 4) (hi : a i≠0) :
    p4 i∣orderOf (translation F4 a) := by
  have h := pow_orderOf_eq_one (translation F4 a)
  rw [natural_power,←translation_one F4] at h
  have hh := congrFun (translation_inj F4 h) i
  have hz : ((orderOf (translation F4 a):ℕ):F4 i)=0 := (mul_eq_zero.1 hh).resolve_right hi
  exact (ZMod.natCast_eq_zero_iff _ _).1 hz
theorem rational4_exact (a : ∀ i,F4 i) :
    rationalElement F4 a ↔ ∀ i j,a i≠0→a j≠0→i=j := by
  constructor
  · intro h
    have h19 : Nat.Coprime 19 (orderOf (translation F4 a)) :=
      Nat.Coprime.of_dvd_right (translation_order4 a) (by decide)
    have h43 : Nat.Coprime 43 (orderOf (translation F4 a)) :=
      Nat.Coprime.of_dvd_right (translation_order4 a) (by decide)
    exact (joint19_43 a).1 ⟨(scalarFixed_nat F4 19 a).2 (h 19 h19),(scalarFixed_nat F4 43 a).2 (h 43 h43)⟩
  · intro h n hn
    have hnon : ∀ i,a i≠0→((n:ℤ):F4 i)≠0 := by
      intro i hi hz
      have hz' : (n:F4 i)=0 := by exact_mod_cast hz
      have hdiv := (ZMod.natCast_eq_zero_iff n (p4 i)).1 hz'
      have hdiv' := order_coordinate4 a i hi
      have hh : p4 i∣1 := by simpa [hn.gcd_eq_one] using Nat.dvd_gcd hdiv hdiv'
      have hbad : p4 i≠1 := by fin_cases i <;> decide
      exact hbad (Nat.dvd_one.1 hh)
    apply (scalarFixed_nat F4 n a).1
    apply (scalar_orbit F4 odd4 n a hnon).2
    intro i j hi hj
    rw [h i j hi hj]
theorem translation_order5 (a : ∀ i,F5 i) : orderOf (translation F5 a)∣23205 := by
  apply orderOf_dvd_of_pow_eq_one
  rw [natural_power,←translation_one F5]
  congr 1
  funext i
  have hz : (23205:F5 i)=0 := by fin_cases i <;> decide
  simp [hz]
theorem translation_odd5 (a : ∀ i,F5 i) : Nat.Coprime 2 (orderOf (translation F5 a)) :=
  Nat.Coprime.of_dvd_right (translation_order5 a) (by decide)
theorem powers_units4 (g : Affine F4) :
    Nat.Coprime 19 (orderOf g) ∧ Nat.Coprime 43 (orderOf g) := by
  have hd : orderOf g∣69300 := by rw [←G4_card]; exact orderOf_dvd_card
  exact ⟨Nat.Coprime.of_dvd_right hd (by decide),Nat.Coprime.of_dvd_right hd (by decide)⟩
end Examples
end RationalFilter

#print axioms RationalFilter.act_one
#print axioms RationalFilter.act_mul
#print axioms RationalFilter.act_add
#print axioms RationalFilter.Affine.ext
#print axioms RationalFilter.aff_mul_a
#print axioms RationalFilter.aff_mul_h
#print axioms RationalFilter.aff_inv_a
#print axioms RationalFilter.aff_inv_h
#print axioms RationalFilter.aff_one_a
#print axioms RationalFilter.aff_one_h
#print axioms RationalFilter.translation_mul
#print axioms RationalFilter.translation_inj
#print axioms RationalFilter.translation_one
#print axioms RationalFilter.translation_pow
#print axioms RationalFilter.conjugate_translation
#print axioms RationalFilter.conjugation_iff
#print axioms RationalFilter.kernel_translation
#print axioms RationalFilter.kernel_commute
#print axioms RationalFilter.metabelian
#print axioms RationalFilter.unit_sign
#print axioms RationalFilter.sign_realization
#print axioms RationalFilter.orbit_iff_signs
#print axioms RationalFilter.scalar_orbit
#print axioms RationalFilter.signSet_mem
#print axioms RationalFilter.signSet_partition
#print axioms RationalFilter.signSet_equal
#print axioms RationalFilter.signSet_card
#print axioms RationalFilter.commonSign_card
#print axioms RationalFilter.affine_card
#print axioms RationalFilter.project_surjective
#print axioms RationalFilter.support_mem
#print axioms RationalFilter.support_act
#print axioms RationalFilter.restrict_surjective
#print axioms RationalFilter.supportAction_restrict
#print axioms RationalFilter.supportAction_inj
#print axioms RationalFilter.orbit_card_support
#print axioms RationalFilter.Examples.odd4
#print axioms RationalFilter.Examples.odd5
#print axioms RationalFilter.Examples.H4_card
#print axioms RationalFilter.Examples.H5_card
#print axioms RationalFilter.Examples.G4_card
#print axioms RationalFilter.Examples.G5_card
#print axioms RationalFilter.Examples.nz19
#print axioms RationalFilter.Examples.nz43
#print axioms RationalFilter.Examples.sign19
#print axioms RationalFilter.Examples.sign43
#print axioms RationalFilter.Examples.nzNeg1
#print axioms RationalFilter.Examples.nz2
#print axioms RationalFilter.Examples.signNeg1
#print axioms RationalFilter.Examples.sign2
#print axioms RationalFilter.Examples.signature4
#print axioms RationalFilter.Examples.joint19_43
#print axioms RationalFilter.Examples.signature5
#print axioms RationalFilter.Examples.jointNeg1_2
#print axioms RationalFilter.Examples.natural_power
#print axioms RationalFilter.Examples.scalarFixed_nat
#print axioms RationalFilter.Examples.translation_order4
#print axioms RationalFilter.Examples.order_coordinate4
#print axioms RationalFilter.Examples.rational4_exact
#print axioms RationalFilter.Examples.translation_order5
#print axioms RationalFilter.Examples.translation_odd5
#print axioms RationalFilter.Examples.powers_units4
