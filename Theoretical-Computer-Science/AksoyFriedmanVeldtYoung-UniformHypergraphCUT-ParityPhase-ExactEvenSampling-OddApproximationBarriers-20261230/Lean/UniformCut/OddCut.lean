import UniformCut

open scoped BigOperators
open Finset

namespace OddCut
open UniformCut
variable {V : Type*} [Fintype V] [DecidableEq V]

def codeg (H:Finset (Finset V)) (T:Finset V):ℕ := (H.filter fun e => T⊆e).card

def Steiner (H:Finset (Finset V)) (r:ℕ):Prop :=
  (∀ e∈H,e.card=r) ∧ ∀ U:Finset V,U.card=r-1→codeg H U=1

def faces (e T:Finset V):Finset (Finset V) :=
  (e.powersetCard (e.card-1)).filter fun U=>T⊆U

omit [Fintype V] in
theorem face_count (e T:Finset V) (hT:T⊆e) (he:0<e.card) :
    (faces e T).card=e.card-T.card := by
  classical
  have hf:faces e T=(e\ T).image (fun x=>e.erase x):=by
    ext U
    simp only [faces,mem_filter,mem_powersetCard,mem_image,mem_sdiff]
    constructor
    · rintro ⟨⟨hU,hc⟩,hTU⟩
      have hd:(e\ U).card=1:=by rw [card_sdiff_of_subset hU,hc]; omega
      obtain ⟨x,hx⟩:=card_eq_one.mp hd
      have hxmem:x∈e\ U:=by rw [hx]; simp
      have hxe: x∈e:=(mem_sdiff.mp hxmem).1
      have hxU:x∉U:=(mem_sdiff.mp hxmem).2
      have hxT:x∉T:=fun hh=>hxU (hTU hh)
      refine ⟨x,⟨hxe,hxT⟩,?_⟩
      ext y
      simp only [mem_erase]
      constructor
      · rintro ⟨hy,hyE⟩
        by_contra hyU
        have hym:y∈e\ U:=mem_sdiff.mpr ⟨hyE,hyU⟩
        exact hy (by simpa [hx] using hym)
      · intro hy
        exact ⟨fun hyx=>hxU (hyx ▸ hy),hU hy⟩
    · rintro ⟨x,⟨hxe,hxT⟩,rfl⟩
      refine ⟨⟨erase_subset _ _,card_erase_of_mem hxe⟩,?_⟩
      intro y hy
      exact mem_erase.mpr ⟨fun hyx=>hxT (hyx ▸ hy),hT hy⟩
  rw [hf,card_image_of_injOn,card_sdiff_of_subset hT]
  intro x hx y hy hxy
  have hxe: x∈e:=(mem_sdiff.mp hx).1
  have hye: y∈e:=(mem_sdiff.mp hy).1
  by_contra hn
  have hm:x∈e.erase y:=mem_erase.mpr ⟨hn,hxe⟩
  change e.erase x=e.erase y at hxy
  rw [←hxy] at hm
  exact (mem_erase.mp hm).1 rfl

theorem codeg_faces (H:Finset (Finset V)) (r:ℕ) (hH:∀ e∈H,e.card=r) (hr:0<r)
    (T:Finset V) :
    (∑ U ∈ (univ:Finset V).powersetCard (r-1) with T⊆U, codeg H U) =
      (r-T.card)*codeg H T := by
  classical
  unfold codeg
  simp only [card_filter, sum_filter]
  have hswap : (∑ U ∈ (univ:Finset V).powersetCard (r-1),
      if T⊆U then ∑ e∈H,if U⊆e then 1 else 0 else 0) =
      ∑ e∈H, ∑ U ∈ (univ:Finset V).powersetCard (r-1), if T⊆U ∧ U⊆e then 1 else 0 := by
    rw [sum_comm]
    apply sum_congr rfl
    intro U hU
    by_cases h:T⊆U <;> simp [h]
  rw [hswap]
  rw [mul_sum]
  apply sum_congr rfl
  intro e he
  have hE:=hH e he
  by_cases hT:T⊆e
  · rw [if_pos hT,mul_one]
    have hf : ((univ:Finset V).powersetCard (r-1)).filter (fun U=>T⊆U ∧ U⊆e)=faces e T := by
      ext U
      simp [faces,mem_powersetCard,hE]
      tauto
    rw [←card_filter,hf,face_count e T hT (hE ▸ hr),hE]
  · rw [if_neg hT,mul_zero]
    exact sum_eq_zero fun U _=>if_neg (fun h=>hT (h.1.trans h.2))

theorem steiner_codeg_equal (H K:Finset (Finset V)) (r:ℕ)
    (hH:Steiner H r) (hK:Steiner K r) (hr:0<r) (T:Finset V) (hT:T.card<r) :
    codeg H T=codeg K T := by
  have h1:=codeg_faces H r hH.1 hr T
  have h2:=codeg_faces K r hK.1 hr T
  have hs : (∑ U ∈ (univ:Finset V).powersetCard (r-1) with T⊆U,codeg H U) =
      ∑ U ∈ (univ:Finset V).powersetCard (r-1) with T⊆U,codeg K U := by
    apply sum_congr rfl
    intro U hU
    have hc:U.card=r-1:=(mem_powersetCard.mp (mem_filter.mp hU).1).2
    rw [hH.2 U hc,hK.2 U hc]
  rw [h1,h2] at hs
  exact Nat.eq_of_mul_eq_mul_left (by omega) hs

def subsetSign (T:Finset V):ℝ := (-1)^T.card

omit [Fintype V] in
theorem subsetSign_sum (X:Finset V):
    ∑ T∈X.powerset,subsetSign T=(if X=∅ then 1 else 0) := by
  classical
  induction X using Finset.induction_on with
  | empty=>simp [subsetSign]
  | insert x X hx ih=>
    have hn:insert x X≠∅:=insert_ne_empty _ _
    rw [if_neg hn,sum_powerset_insert hx,←sum_add_distrib]
    apply sum_eq_zero
    intro T hT
    have hxT:x∉T:=fun hh=>hx ((mem_powerset.mp hT) hh)
    simp [subsetSign,card_insert_of_notMem hxT,pow_succ]

omit [Fintype V] in
theorem odd_edge_expansion (e S:Finset V) (ho:Odd e.card) (hp:0<e.card) :
    edgeCut e S=1-∑ T∈e.powerset.erase e,if T⊆S then subsetSign T else 0 := by
  classical
  have hfull : (∑ T∈e.powerset,if T⊆S then subsetSign T else 0)=
      if e∩S=∅ then 1 else 0:=by
    rw [←sum_filter]
    have hh:e.powerset.filter (fun T=>T⊆S)=(e∩S).powerset:=by
      ext T
      simp [mem_powerset,subset_inter_iff]
    rw [hh,subsetSign_sum]
  rw [←sum_erase_add _ _ (mem_powerset.mpr (Subset.refl e))] at hfull
  have hs:subsetSign e= -1:=by
    obtain ⟨k,hk⟩:=ho
    simp [subsetSign,hk,pow_succ]
  rw [hs] at hfull
  unfold edgeCut crosses
  by_cases hsub:e⊆S
  · have hn:e∩S≠∅:=by rw [inter_eq_left.mpr hsub]; exact nonempty_iff_ne_empty.mp (card_pos.mp hp) 
    rw [if_pos hsub,if_neg hn] at hfull
    have hh:¬((∃ x∈e,x∈S)∧∃ x∈e,x∉S):=by
      rintro ⟨_,x,hxe,hxs⟩
      exact hxs (hsub hxe)
    rw [if_neg hh]
    linarith
  · rw [if_neg hsub] at hfull
    by_cases hem:e∩S=∅
    · rw [if_pos hem] at hfull
      have hh:¬((∃ x∈e,x∈S)∧∃ x∈e,x∉S):=by
        rintro ⟨⟨x,hxe,hxs⟩,_⟩
        have hx:x∈e∩S:=mem_inter.mpr ⟨hxe,hxs⟩
        rw [hem] at hx
        exact notMem_empty _ hx
      rw [if_neg hh]
      linarith
    · rw [if_neg hem] at hfull
      have hh:((∃ x∈e,x∈S)∧∃ x∈e,x∉S):=by
        obtain ⟨x,hx⟩:=nonempty_iff_ne_empty.mpr hem
        refine ⟨⟨x,(mem_inter.mp hx).1,(mem_inter.mp hx).2⟩,?_⟩
        by_contra! h
        exact hsub h
      rw [if_pos hh]
      linarith

theorem odd_cut_profile (H:Finset (Finset V)) (r:ℕ) (S:Finset V)
    (hr:Odd r) (hp:0<r) (hH:∀ e∈H,e.card=r) :
    cut H (fun _=>1) S = H.card - ∑ T∈(univ:Finset V).powerset with T.card<r ∧ T⊆S,
      subsetSign T*(codeg H T:ℝ) := by
  classical
  unfold cut
  simp only [one_mul]
  have hh : (∑ e∈H,edgeCut e S)=∑ e∈H,(1-∑ T∈e.powerset.erase e,if T⊆S then subsetSign T else 0):=by
    apply sum_congr rfl
    intro e he
    exact odd_edge_expansion e S (hH e he ▸ hr) (hH e he ▸ hp)
  rw [hh,sum_sub_distrib]
  simp only [sum_const,nsmul_one]
  congr 1
  have hE:∀ e∈H, e.powerset.erase e =
      ((univ:Finset V).powerset).filter (fun T=>T.card<r ∧ T⊆e) := by
    intro e he
    ext T
    simp only [mem_erase,mem_powerset,mem_filter,subset_univ,true_and]
    constructor
    · rintro ⟨hne,hs⟩
      refine ⟨?_,hs⟩
      rw [←hH e he]
      exact lt_of_le_of_ne (card_le_card hs) (fun h=>hne (eq_of_subset_of_card_le hs h.ge))
    · rintro ⟨hc,hs⟩
      exact ⟨fun heq=>by rw [heq,hH e he] at hc; omega,hs⟩
  calc
    _ = ∑ e∈H,∑ T∈(univ:Finset V).powerset,if T.card<r ∧ T⊆S ∧ T⊆e then subsetSign T else 0 := by
      apply sum_congr rfl
      intro e he
      rw [hE e he,sum_filter]
      apply sum_congr rfl
      intro T hT
      by_cases h1:T.card<r <;> by_cases h2:T⊆S <;> by_cases h3:T⊆e <;> simp [h1,h2,h3]
    _ = _ := by
      rw [sum_comm,sum_filter]
      apply sum_congr rfl
      intro T hT
      unfold codeg
      by_cases h1:T.card<r ∧ T⊆S
      · simp only [h1.1,h1.2,true_and,if_true]
        rw [card_filter]
        push_cast
        rw [mul_sum]
        apply sum_congr rfl
        intro e he
        by_cases h:T⊆e <;> simp [h]
      · simp [show ∀ e:Finset V,¬(T.card<r ∧ T⊆S ∧ T⊆e) from fun e h=>h1 ⟨h.1,h.2.1⟩,h1]

theorem steiner_cut_equal (H K:Finset (Finset V)) (r:ℕ) (hH:Steiner H r) (hK:Steiner K r)
    (hr:Odd r) (hp:0<r) (S:Finset V) :
    cut H (fun _=>1) S=cut K (fun _=>1) S := by
  rw [odd_cut_profile H r S hr hp hH.1,odd_cut_profile K r S hr hp hK.1]
  have hsize: H.card=K.card:=by
    have hh:=steiner_codeg_equal H K r hH hK hp ∅ (by simpa using hp)
    simpa [codeg] using hh
  rw [hsize]
  congr 1
  apply sum_congr rfl
  intro T hT
  rw [steiner_codeg_equal H K r hH hK hp T (mem_filter.mp hT).2.1]

def relabel (H:Finset (Finset V)) (p:Equiv.Perm V):Finset (Finset V) :=
  H.map (Finset.mapEmbedding p.toEmbedding).toEmbedding

omit [Fintype V] [DecidableEq V] in
theorem map_inverse (T:Finset V) (p:Equiv.Perm V) : (T.map p.toEmbedding).map p.symm.toEmbedding=T:=by
  ext x
  simp

omit [Fintype V] [DecidableEq V] in
theorem map_mem_relabel (H:Finset (Finset V)) (T:Finset V) (p:Equiv.Perm V) :
    T.map p.toEmbedding∈relabel H p ↔ T∈H := by
  unfold relabel
  exact mem_map' _

omit [Fintype V] [DecidableEq V] in
theorem relabel_uniform (H:Finset (Finset V)) (r:ℕ) (hH:∀ e∈H,e.card=r) (p:Equiv.Perm V) :
    ∀ e∈relabel H p,e.card=r := by
  intro e he
  obtain ⟨T,hT,rfl⟩:=mem_map.mp he
  change (T.map p.toEmbedding).card=r
  rw [card_map,hH T hT]

omit [Fintype V] in
theorem codeg_relabel (H:Finset (Finset V)) (T:Finset V) (p:Equiv.Perm V) :
    codeg (relabel H p) (T.map p.toEmbedding)=codeg H T := by
  classical
  unfold codeg relabel
  have hf: (H.map (Finset.mapEmbedding p.toEmbedding).toEmbedding).filter
    (fun e=>T.map p.toEmbedding⊆e) =
    (H.filter fun e=>T⊆e).map (Finset.mapEmbedding p.toEmbedding).toEmbedding := by
    ext e
    simp only [mem_filter,mem_map]
    constructor
    · rintro ⟨⟨b,hb,rfl⟩,hs⟩
      exact ⟨b,⟨hb,(Finset.map_subset_map.mp hs)⟩,rfl⟩
    · rintro ⟨b,⟨hb,hs⟩,rfl⟩
      exact ⟨⟨b,hb,rfl⟩,Finset.map_subset_map.mpr hs⟩
  rw [hf,card_map]

omit [Fintype V] in
theorem steiner_relabel (H:Finset (Finset V)) (r:ℕ) (hH:Steiner H r) (p:Equiv.Perm V) :
    Steiner (relabel H p) r := by
  refine ⟨relabel_uniform H r hH.1 p,?_⟩
  intro U hU
  rw [←map_inverse U p.symm]
  simp only [Equiv.symm_symm]
  rw [codeg_relabel]
  exact hH.2 _ (by rwa [card_map])

theorem steiner_relabel_cut (H:Finset (Finset V)) (r:ℕ) (hH:Steiner H r)
    (hr:Odd r) (hp:0<r) (p:Equiv.Perm V) (S:Finset V):
    cut (relabel H p) (fun _=>1) S = cut H (fun _=>1) S :=
  steiner_cut_equal _ _ r (steiner_relabel H r hH p) hH hr hp S

theorem steiner_size (H:Finset (Finset V)) (r:ℕ) (hH:Steiner H r) (hp:0<r) :
    r*H.card=(Fintype.card V).choose (r-1) := by
  have hh:=codeg_faces H r hH.1 hp ∅
  have hleft:(∑ U∈(univ:Finset V).powersetCard (r-1) with ∅⊆U,codeg H U) =
      (Fintype.card V).choose (r-1) := by
    have hh:(∑ U∈(univ:Finset V).powersetCard (r-1) with ∅⊆U,codeg H U)=
        ∑ U∈(univ:Finset V).powersetCard (r-1) with ∅⊆U,1:=by
      apply sum_congr rfl
      intro U hU
      exact hH.2 U (mem_powersetCard.mp (mem_filter.mp hU).1).2
    rw [hh]
    simp [card_powersetCard]
  rw [hleft] at hh
  simpa [codeg] using hh.symm

noncomputable def edgeIndicator (H:Finset (Finset V)) (T:Finset V) : ℝ := if T∈H then 1 else 0
noncomputable def meanHit (H:Finset (Finset V)) (T:Finset V):ℝ :=
  (∑ p:Equiv.Perm V,edgeIndicator H (T.map p.toEmbedding))/Fintype.card (Equiv.Perm V)

theorem meanHit_equal (H:Finset (Finset V)) (T U:Finset V) (hc:T.card=U.card):
    meanHit H T=meanHit H U:=by
  classical
  obtain ⟨p,hp⟩:=Equiv.Perm.exists_map_finset_eq T U hc
  unfold meanHit
  congr 1
  symm
  apply Fintype.sum_equiv (Equiv.mulRight p)
  intro q
  rw [←hp,map_map]
  rfl

theorem meanHit_uniform (H:Finset (Finset V)) (r:ℕ) (hH:∀ e∈H,e.card=r) (T:Finset V) (hT:T.card=r):
    meanHit H T=(H.card:ℝ)/(Fintype.card V).choose r := by
  classical
  let R:Finset (Finset V):=(univ:Finset V).powersetCard r
  have hR:R.card=(Fintype.card V).choose r:=by simp [R,card_powersetCard]
  have hRp:0<R.card:=card_pos.mpr ⟨T,mem_powersetCard.mpr ⟨subset_univ _,hT⟩⟩
  have h1:(∑ U∈R,meanHit H U)=R.card*meanHit H T:=by
    rw [←nsmul_eq_mul,←sum_const]
    apply sum_congr rfl
    intro U hU
    exact meanHit_equal H U T ((mem_powersetCard.mp hU).2.trans hT.symm)
  have h2:(∑ U∈R,meanHit H U)=H.card:=by
    unfold meanHit
    rw [←sum_div,sum_comm]
    have hh:∀ p:Equiv.Perm V,(∑ U∈R,edgeIndicator H (U.map p.toEmbedding))=H.card:=by
      intro p
      unfold edgeIndicator
      rw [sum_boole]
      have heq:(R.filter fun U=>U.map p.toEmbedding∈H).map (Finset.mapEmbedding p.toEmbedding).toEmbedding=H:=by
        ext U
        simp only [mem_map,mem_filter]
        constructor
        · rintro ⟨b,⟨hb,hbH⟩,rfl⟩
          exact hbH
        · intro hU
          refine ⟨U.map p.symm.toEmbedding,⟨?_,?_⟩,?_⟩
          · exact mem_powersetCard.mpr ⟨subset_univ _,by rw [card_map,hH U hU]⟩
          · simpa using (show (U.map p.symm.toEmbedding).map p.symm.symm.toEmbedding∈H from by rw [map_inverse]; exact hU)
          · simpa using map_inverse U p.symm
      have hc:=congrArg Finset.card heq
      rw [card_map] at hc
      exact_mod_cast hc
    simp_rw [hh]
    rw [sum_const,card_univ,nsmul_eq_mul]
    have hp:(Fintype.card (Equiv.Perm V):ℝ)≠0:=by positivity
    field_simp
  have hne:(R.card:ℝ)≠0:=by exact_mod_cast (ne_of_gt hRp)
  rw [h1] at h2
  rw [←hR]
  apply (eq_div_iff hne).mpr
  linarith only [h2]

theorem steiner_mean_hit (H:Finset (Finset V)) (r:ℕ) (hH:Steiner H r) (hp:0<r)
    (T:Finset V) (hT:T.card=r):
    meanHit H T=1/((Fintype.card V-r+1:ℕ):ℝ):=by
  rw [meanHit_uniform H r hH.1 T hT]
  have hn:r≤Fintype.card V:=hT ▸ card_le_univ T
  have hc:=Nat.choose_succ_right_eq (Fintype.card V) (r-1)
  have hr:r-1+1=r:=by omega
  rw [hr,show Fintype.card V-(r-1)=Fintype.card V-r+1 by omega] at hc
  have hs:=steiner_size H r hH hp
  rw [←hs] at hc
  have he:(Fintype.card V).choose r = H.card*(Fintype.card V-r+1):=by
    apply Nat.eq_of_mul_eq_mul_right hp
    simpa [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hc
  have hpos:(Fintype.card V).choose r>0:=Nat.choose_pos hn
  rw [he] at hpos
  rw [he]
  push_cast
  have hHpos:(H.card:ℝ)≠0:=by exact_mod_cast (show H.card≠0 by intro h; simp [h] at hpos)
  have hd:((Fintype.card V-r+1:ℕ):ℝ)≠0:=by positivity
  field_simp

omit [Fintype V] in
theorem relabel_indicator (H:Finset (Finset V)) (T:Finset V) (p:Equiv.Perm V):
    edgeIndicator (relabel H p) T=edgeIndicator H (T.map p.symm.toEmbedding):=by
  classical
  unfold edgeIndicator
  have hh:T∈relabel H p ↔ T.map p.symm.toEmbedding∈H:=by
    have h:=map_mem_relabel H (T.map p.symm.toEmbedding) p
    have hi:=map_inverse T p.symm
    simp only [Equiv.symm_symm] at hi
    rwa [hi] at h
  rw [if_congr hh rfl rfl]

theorem mean_relabel_hit (H:Finset (Finset V)) (T:Finset V):
    (∑ p:Equiv.Perm V,edgeIndicator (relabel H p) T)/Fintype.card (Equiv.Perm V)=meanHit H T:=by
  unfold meanHit
  congr 1
  simp_rw [relabel_indicator]
  exact Equiv.sum_comp (Equiv.inv (Equiv.Perm V)) (fun p:Equiv.Perm V=>edgeIndicator H (T.map p.toEmbedding))

/-- An arbitrary finitely randomized output law independent of the hidden
    relabeling has exact mean success 1/(n-r+1). -/
theorem steiner_randomized_mean (H:Finset (Finset V)) (r:ℕ) (hH:Steiner H r) (hp:0<r)
    (a:Finset V→ℝ) (ha:∑ T∈(univ:Finset V).powersetCard r,a T=1):
    (∑ p:Equiv.Perm V, ∑ T∈(univ:Finset V).powersetCard r,
        a T * edgeIndicator (relabel H p) T)/Fintype.card (Equiv.Perm V)
      = 1/((Fintype.card V-r+1:ℕ):ℝ) := by
  classical
  rw [sum_comm,sum_div]
  simp_rw [←mul_sum,mul_div_assoc,mean_relabel_hit]
  have hh:∀ T∈(univ:Finset V).powersetCard r, meanHit H T=1/((Fintype.card V-r+1:ℕ):ℝ):=
    fun T hT=>steiner_mean_hit H r hH hp T (mem_powersetCard.mp hT).2
  calc
    _ = ∑ T∈(univ:Finset V).powersetCard r,a T*(1/((Fintype.card V-r+1:ℕ):ℝ)):=by
      apply sum_congr rfl
      intro T hT
      rw [hh T hT]
    _ = _:=by rw [←sum_mul,ha,one_mul]

theorem steiner_adversarial_relabeling (H:Finset (Finset V)) (r:ℕ) (hH:Steiner H r)
    (ho:Odd r) (hp:0<r) (a:Finset V→ℝ) (ha:∑ T∈(univ:Finset V).powersetCard r,a T=1) :
    ∃ p:Equiv.Perm V,
      (∀ S:Finset V,cut (relabel H p) (fun _=>1) S=cut H (fun _=>1) S) ∧
      (∑ T∈(univ:Finset V).powersetCard r,a T*edgeIndicator (relabel H p) T)
      ≤1/((Fintype.card V-r+1:ℕ):ℝ) := by
  classical
  have hmean:=steiner_randomized_mean H r hH hp a ha
  have hcard:(Fintype.card (Equiv.Perm V):ℝ)>0:=by positivity
  have hh:∃ p:Equiv.Perm V,(∑ T∈(univ:Finset V).powersetCard r,a T*edgeIndicator (relabel H p) T)
    ≤1/((Fintype.card V-r+1:ℕ):ℝ):=by
    by_contra! hn
    have hlt:(∑ p:Equiv.Perm V,(1/((Fintype.card V-r+1:ℕ):ℝ))) <
        ∑ p:Equiv.Perm V,∑ T∈(univ:Finset V).powersetCard r,a T*edgeIndicator (relabel H p) T:=by
      apply sum_lt_sum (fun p _=>le_of_lt (hn p))
      exact ⟨1,mem_univ _,hn 1⟩
    rw [sum_const,card_univ,nsmul_eq_mul] at hlt
    have heq:=(div_eq_iff (ne_of_gt hcard)).mp hmean
    linarith
  obtain ⟨p,hp'⟩:=hh
  exact ⟨p,steiner_relabel_cut H r hH ho hp p,hp'⟩

def shadowCells (T:Finset V) (i:T):Finset V := {i.1}

omit [Fintype V] in
theorem shadow_alternating_edge (e T:Finset V) (hc:T.card<e.card) (hp:0<T.card) :
    alternatingEdge e (shadowCells T)=if T⊆e then -1 else 0 := by
  classical
  unfold alternatingEdge
  by_cases hT:T⊆e
  · rw [if_pos hT]
    have hout:∃ x∈e,x∉T:=by
      by_contra! h
      have hh:=card_le_card h
      omega
    obtain ⟨y,hye,hyT⟩:=hout
    have hpoint:∀ J:Finset T,edgeCut e (unionCells (shadowCells T) J)=1-(if J=∅ then 1 else 0):=by
      intro J
      unfold edgeCut
      by_cases hJ:J=∅
      · subst J
        have hn:¬crosses e (unionCells (shadowCells T) ∅):=by simp [crosses,unionCells]
        simp [hn]
      · obtain ⟨i,hi⟩:=nonempty_iff_ne_empty.mpr hJ
        have hcross:crosses e (unionCells (shadowCells T) J):=by
          refine ⟨⟨i.1,hT i.2,?_⟩,⟨y,hye,?_⟩⟩
          · exact mem_biUnion.mpr ⟨i,hi,mem_singleton_self _⟩
          · intro hy
            obtain ⟨j,_,hj⟩:=mem_biUnion.mp hy
            exact hyT ((mem_singleton.mp hj).symm ▸ j.2)
        simp [hcross,hJ]
    simp_rw [hpoint,mul_sub,mul_one]
    rw [sum_sub_distrib]
    obtain ⟨i,hi⟩:=card_pos.mp hp
    rw [sign_sum (⟨i,hi⟩:T)]
    have h0:(∑ J∈(univ:Finset T).powerset,sign J*(if J=∅ then 1 else 0))=1:=by simp [mul_ite,sign]
    rw [h0]
    norm_num
  · rw [if_neg hT]
    have h:∃ x∈T,x∉e:=by
      by_contra! hh
      exact hT hh
    obtain ⟨x,hx,hxe⟩:=h
    let i:T:=⟨x,hx⟩
    apply alternating_cancel _ i
    intro J _
    apply edgeCut_missing
    intro y hye hy
    have hyx:y=x:=mem_singleton.mp hy
    exact hxe (hyx ▸ hye)

omit [Fintype V] in
theorem shadow_cut_query (H:Finset (Finset V)) (T:Finset V) (r:ℕ)
    (hH:∀ e∈H,e.card=r) (hc:T.card<r) (hp:0<T.card):
    -(∑ J∈(univ:Finset T).powerset,sign J*cut H (fun _=>1) (unionCells (shadowCells T) J))
    = codeg H T := by
  classical
  unfold cut
  simp only [one_mul,mul_sum]
  rw [sum_comm]
  have hh : (∑ e∈H,∑ J∈(univ:Finset T).powerset,sign J*edgeCut e (unionCells (shadowCells T) J)) =
      ∑ e∈H,if T⊆e then (-1:ℝ) else 0:=by
    apply sum_congr rfl
    intro e he
    exact shadow_alternating_edge e T (hH e he ▸ hc) hp
  rw [hh]
  unfold codeg
  rw [card_filter]
  push_cast
  rw [←sum_neg_distrib]
  apply sum_congr rfl
  intro e he
  by_cases h:T⊆e <;> simp [h]

omit [Fintype V] in
theorem exists_positive_shadow (H:Finset (Finset V)) (r:ℕ) (hH:∀ e∈H,e.card=r)
    (hN:H.Nonempty) (hr:2≤r):∃ T:Finset V,T.card=r-1 ∧ 0<codeg H T:=by
  obtain ⟨e,he⟩:=hN
  have hh:0<e.card:=by rw [hH e he]; omega
  obtain ⟨x,hx⟩:=card_pos.mp hh
  refine ⟨e.erase x,by rw [card_erase_of_mem hx,hH e he],?_⟩
  exact card_pos.mpr ⟨e,mem_filter.mpr ⟨he,erase_subset _ _⟩⟩

theorem extension_card (T:Finset V) (r:ℕ) (hT:T.card=r-1) (hr:0<r) (hrn:r≤Fintype.card V) :
    (((univ:Finset V).powersetCard r).filter fun e=>T⊆e).card=Fintype.card V-r+1 := by
  classical
  have hTr:T.card+1=r:=by omega
  have hf:((univ:Finset V).powersetCard r).filter (fun e=>T⊆e)=
      (univ\ T).image (fun x=>insert x T):=by
    ext e
    simp only [mem_filter,mem_powersetCard,subset_univ,true_and,mem_image,mem_sdiff,mem_univ]
    constructor
    · rintro ⟨he,hTe⟩
      have hc:(e\ T).card=1:=by rw [card_sdiff_of_subset hTe,he,hT]; omega
      obtain ⟨x,hx⟩:=card_eq_one.mp hc
      have hx':x∈e\ T:=by rw [hx]; simp
      refine ⟨x,(mem_sdiff.mp hx').2,?_⟩
      ext y
      simp only [mem_insert]
      constructor
      · rintro (rfl|hy)
        · exact (mem_sdiff.mp hx').1
        · exact hTe hy
      · intro hy
        by_cases hyT:y∈T
        · exact Or.inr hyT
        · exact Or.inl (by have hh:y∈e\ T:=mem_sdiff.mpr ⟨hy,hyT⟩; rwa [hx,mem_singleton] at hh)
    · rintro ⟨x,hx,rfl⟩
      exact ⟨by rw [card_insert_of_notMem hx,hTr],subset_insert _ _⟩
  rw [hf,card_image_of_injOn,card_sdiff_of_subset (subset_univ _),card_univ,hT]
  · have hTc:=card_le_univ T
    omega
  · intro x hx y hy heq
    have hxT:x∉T:=(mem_sdiff.mp hx).2
    have h : x∈insert y T:=by
      change insert x T=insert y T at heq
      rw [←heq]
      exact mem_insert_self _ _
    exact (mem_insert.mp h).resolve_right hxT

theorem extension_success (H:Finset (Finset V)) (r:ℕ) (hH:∀ e∈H,e.card=r)
    (T:Finset V) (hT:T.card=r-1) (hr:0<r) (hrn:r≤Fintype.card V) :
    (∑ e ∈ ((univ:Finset V).powersetCard r).filter (fun e=>T⊆e), edgeIndicator H e) /
      (((univ:Finset V).powersetCard r).filter (fun e=>T⊆e)).card =
      (codeg H T:ℝ)/((Fintype.card V-r+1:ℕ):ℝ):=by
  classical
  unfold edgeIndicator
  rw [sum_boole,extension_card T r hT hr hrn]
  unfold codeg
  have hh:(((univ:Finset V).powersetCard r).filter (fun e=>T⊆e)).filter (fun e=>e∈H) = H.filter (fun e=>T⊆e) := by
    ext e
    simp only [mem_filter,mem_powersetCard,subset_univ,true_and]
    constructor
    · rintro ⟨⟨hc,hTe⟩,he⟩
      exact ⟨he,hTe⟩
    · rintro ⟨he,hTe⟩
      exact ⟨⟨hH e he,hTe⟩,he⟩
  rw [hh]

/-- Positive (r−1)-shadow extracted from CUT values yields an actual uniform
    extension output law with success at least 1/(n-r+1). -/
theorem odd_cut_upper (H:Finset (Finset V)) (r:ℕ) (hH:∀ e∈H,e.card=r)
    (hN:H.Nonempty) (hr:3≤r):
    ∃ T:Finset V,T.card=r-1 ∧
      0 < -(∑ J∈(univ:Finset T).powerset,sign J*cut H (fun _=>1) (unionCells (shadowCells T) J)) ∧
      1/((Fintype.card V-r+1:ℕ):ℝ) ≤
      (∑ e ∈ ((univ:Finset V).powersetCard r).filter (fun e=>T⊆e), edgeIndicator H e) /
      (((univ:Finset V).powersetCard r).filter (fun e=>T⊆e)).card := by
  obtain ⟨T,hT,hc⟩:=exists_positive_shadow H r hH hN (by omega)
  refine ⟨T,hT,?_,?_⟩
  · rw [shadow_cut_query H T r hH (by omega) (by omega)]
    exact_mod_cast hc
  · have hrn:r≤Fintype.card V:=by
      obtain ⟨e,he⟩:=hN
      exact hH e he ▸ card_le_univ e
    rw [extension_success H r hH T hT (by omega) hrn]
    apply div_le_div_of_nonneg_right _ (by positivity)
    exact_mod_cast (show 1≤codeg H T by omega)

/-- Finite-depth adaptive CUT query policy. Terminal laws may be randomized;
    query choices can depend arbitrarily on previous real oracle responses. -/
inductive QueryPolicy (V:Type*) : ℕ→Type _
  | output {d:ℕ} (a:Finset V→ℝ) : QueryPolicy V d
  | query {d:ℕ} (S:Finset V) (next:ℝ→QueryPolicy V d) : QueryPolicy V (d+1)

def runPolicy (oracle:Finset V→ℝ) : {d:ℕ}→QueryPolicy V d→(Finset V→ℝ)
  | _,.output a=>a
  | _,.query S next=>runPolicy oracle (next (oracle S))

omit [Fintype V] [DecidableEq V] in
theorem runPolicy_eq (f g:Finset V→ℝ) (heq:∀ S,f S=g S) {d:ℕ} (P:QueryPolicy V d):
    runPolicy f P=runPolicy g P:=by
  induction P with
  | output=>rfl
  | query S next ih =>
    rw [runPolicy,runPolicy,heq S]
    exact ih (g S)

theorem steiner_adaptive_lower (H:Finset (Finset V)) (r:ℕ) (hH:Steiner H r)
    (ho:Odd r) (hp:0<r) {d:ℕ} (P:QueryPolicy V d)
    (hn:∑ T∈(univ:Finset V).powersetCard r, runPolicy (cut H (fun _=>1)) P T=1):
    ∃ p:Equiv.Perm V,
      (∑ T∈(univ:Finset V).powersetCard r,
        runPolicy (cut (relabel H p) (fun _=>1)) P T*edgeIndicator (relabel H p) T)
      ≤1/((Fintype.card V-r+1:ℕ):ℝ):=by
  obtain ⟨p,hCut,hbound⟩:=steiner_adversarial_relabeling H r hH ho hp (runPolicy (cut H (fun _=>1)) P) hn
  exact ⟨p,by rw [runPolicy_eq _ _ hCut P]; exact hbound⟩

end OddCut

#print axioms OddCut.face_count
#print axioms OddCut.codeg_faces
#print axioms OddCut.steiner_codeg_equal
#print axioms OddCut.subsetSign_sum
#print axioms OddCut.odd_edge_expansion
#print axioms OddCut.odd_cut_profile
#print axioms OddCut.steiner_cut_equal
#print axioms OddCut.map_inverse
#print axioms OddCut.map_mem_relabel
#print axioms OddCut.relabel_uniform
#print axioms OddCut.codeg_relabel
#print axioms OddCut.steiner_relabel
#print axioms OddCut.steiner_relabel_cut
#print axioms OddCut.steiner_size
#print axioms OddCut.meanHit_equal
#print axioms OddCut.meanHit_uniform
#print axioms OddCut.steiner_mean_hit
#print axioms OddCut.relabel_indicator
#print axioms OddCut.mean_relabel_hit
#print axioms OddCut.steiner_randomized_mean
#print axioms OddCut.steiner_adversarial_relabeling
#print axioms OddCut.shadow_alternating_edge
#print axioms OddCut.shadow_cut_query
#print axioms OddCut.exists_positive_shadow
#print axioms OddCut.extension_card
#print axioms OddCut.extension_success
#print axioms OddCut.odd_cut_upper
#print axioms OddCut.runPolicy_eq
#print axioms OddCut.steiner_adaptive_lower
