import Mathlib.Tactic
import Mathlib.Data.Fintype.Pi
open scoped BigOperators
namespace CanoPacking
variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [DecidableEq α]
def assignments (A : ι→Finset α) : Finset (ι→α) := Fintype.piFinset A
omit [DecidableEq α] in
theorem assignment_mem (A : ι→Finset α) (f : ι→α) :
    f∈assignments A ↔ ∀ i,f i∈A i := Fintype.mem_piFinset
omit [DecidableEq α] in
theorem assignments_card (A : ι→Finset α) : (assignments A).card=∏ i,(A i).card :=
    Fintype.card_piFinset A
theorem collision_bound (A : ι→Finset α) (u v : ι) (h : u≠v) :
    ((assignments A).filter (fun f=>f u=f v)).card*(A v).card≤(assignments A).card := by
  classical
  let C := (assignments A).filter (fun f=>f u=f v)
  let F : (ι→α)×α→(ι→α) := fun p=>Function.update p.1 v p.2
  have hm : Set.MapsTo F ↑(C.product (A v)) ↑(assignments A) := by
    rintro ⟨f,a⟩ hp
    obtain ⟨hf,ha⟩ := Finset.mem_product.1 hp
    have hf' := (assignment_mem A f).1 (Finset.mem_filter.1 hf).1
    apply (assignment_mem A _).2
    intro i
    by_cases hi : i=v
    · subst i; simpa [F] using ha
    · simpa [F,Function.update_of_ne hi] using hf' i
  have hinj : Set.InjOn F ↑(C.product (A v)) := by
    rintro ⟨f,a⟩ hp ⟨g,b⟩ hq he
    obtain ⟨hf,ha⟩ := Finset.mem_product.1 hp
    obtain ⟨hg,hb⟩ := Finset.mem_product.1 hq
    have he1 : a=b := by simpa [F] using congrFun he v
    have he2 : f=g := by
      funext i
      by_cases hi : i=v
      · subst i
        have hu : f u=g u := by simpa [F,Function.update_of_ne h] using congrFun he u
        exact ((Finset.mem_filter.1 hf).2).symm.trans (hu.trans ((Finset.mem_filter.1 hg).2))
      · simpa [F,Function.update_of_ne hi] using congrFun he i
    exact Prod.ext he2 he1
  have hc := Finset.card_le_card_of_injOn F hm hinj
  change (C ×ˢ (A v)).card ≤ _ at hc
  rwa [Finset.card_product] at hc
theorem fixed_assignment_bound {l q : ℕ} (A : ι→Finset α) (g : Fin l→ι) (c : Fin l→α)
    (hg : Function.Injective g) (hA : ∀ i,q≤(A i).card) :
    ((assignments A).filter (fun f=>∀ j,f (g j)=c j)).card*q^l≤(assignments A).card := by
  classical
  let J := Finset.univ.image g
  let R (i : ι) := (A i).filter (fun x=>∀ j,g j=i→x=c j)
  have he : (assignments A).filter (fun f=>∀ j,f (g j)=c j)=assignments R := by
    ext f
    rw [Finset.mem_filter,assignment_mem,assignment_mem]
    constructor
    · rintro ⟨hf,hc⟩ i
      exact Finset.mem_filter.2 ⟨hf i,fun j h=>h ▸ hc j⟩
    · intro h
      exact ⟨fun i=>(Finset.mem_filter.1 (h i)).1,fun j=>(Finset.mem_filter.1 (h (g j))).2 j rfl⟩
  have hcard : J.card=l := by
    dsimp [J]
    rw [Finset.card_image_of_injective _ hg,Finset.card_univ,Fintype.card_fin]
  let w : ι→ℕ := fun i=>if i∈J then q else 1
  have hpoint : ∀ i,(R i).card*w i≤(A i).card := by
    intro i
    by_cases hi : i∈J
    · obtain ⟨j,_,rfl⟩ := Finset.mem_image.1 hi
      have hsub : R (g j)⊆{c j} := by
        intro x hx
        exact Finset.mem_singleton.2 ((Finset.mem_filter.1 hx).2 j rfl)
      have h1 : (R (g j)).card≤1 := by simpa using Finset.card_le_card hsub
      rw [show w (g j)=q by simp [w,hi]]
      exact (Nat.mul_le_mul_right _ h1).trans (by simpa using hA (g j))
    · rw [show w i=1 by simp [w,hi],Nat.mul_one]
      exact Finset.card_filter_le _ _
  have hw : (∏ i,w i)=q^l := by
    have hsplit : (Finset.univ.filter (fun i=>i∈J))=J := by ext i; simp
    dsimp [w]
    rw [Finset.prod_ite,hsplit,Finset.prod_const,hcard]
    simp
  rw [he,assignments_card,assignments_card,← hw,← Finset.prod_mul_distrib]
  exact Finset.prod_le_prod' (fun i _=>hpoint i)
def used (f : ι→α) : Finset α := Finset.univ.image f
omit [DecidableEq ι] in
theorem used_card (f : ι→α) : (used f).card≤Fintype.card ι := by
  unfold used
  simpa using (Finset.card_image_le (s:=Finset.univ) (f:=f))
theorem hit_distinct_bound {l q : ℕ} (A : ι→Finset α) (c : Fin l→α)
    (hc : Function.Injective c) (hA : ∀ i,q≤(A i).card) :
    ((assignments A).filter (fun f=>∀ j,c j∈used f)).card*q^l≤
      (Fintype.card ι)^l*(assignments A).card := by
  classical
  let G := (Finset.univ : Finset (Fin l→ι)).filter Function.Injective
  let F (g : Fin l→ι) := (assignments A).filter (fun f=>∀ j,f (g j)=c j)
  let B := (assignments A).filter (fun f=>∀ j,c j∈used f)
  have hsub : B⊆G.biUnion F := by
    intro f hf
    obtain ⟨hfA,hfc⟩ := Finset.mem_filter.1 hf
    have hchoose : ∀ j,∃ i,f i=c j := by
      intro j
      obtain ⟨i,_,he⟩ := Finset.mem_image.1 (hfc j)
      exact ⟨i,he⟩
    choose g hg using hchoose
    have hginj : Function.Injective g := by
      intro i j he
      exact hc ((hg i).symm.trans ((congrArg f he).trans (hg j)))
    exact Finset.mem_biUnion.2 ⟨g,Finset.mem_filter.2 ⟨Finset.mem_univ _,hginj⟩,Finset.mem_filter.2 ⟨hfA,hg⟩⟩
  have hcard := (Finset.card_le_card hsub).trans Finset.card_biUnion_le
  have hmult := Nat.mul_le_mul_right (q^l) hcard
  rw [Finset.sum_mul] at hmult
  have hsum := Finset.sum_le_sum (s:=G) (fun g hg=>fixed_assignment_bound A g c (Finset.mem_filter.1 hg).2 hA)
  rw [Finset.sum_const,nsmul_eq_mul] at hsum
  have hG : G.card≤(Fintype.card ι)^l := by
    have hh := Finset.card_filter_le (Finset.univ : Finset (Fin l→ι)) Function.Injective
    rwa [Finset.card_univ,Fintype.card_fun,Fintype.card_fin] at hh
  exact hmult.trans (hsum.trans (Nat.mul_le_mul_right _ hG))
def good (A : ι→Finset α) (E : Finset (ι×ι)) : Finset (ι→α) :=
  (assignments A).filter (fun f=>∀ e∈E,f e.1≠f e.2)
theorem collision_union_bound (A : ι→Finset α) (E : Finset (ι×ι)) (q : ℕ)
    (hA : ∀ i,q≤(A i).card) (hE : ∀ e∈E,e.1≠e.2) :
    ((assignments A).filter (fun f=>¬∀ e∈E,f e.1≠f e.2)).card*q≤E.card*(assignments A).card := by
  classical
  let F (e : ι×ι) := (assignments A).filter (fun f=>f e.1=f e.2)
  let B := (assignments A).filter (fun f=>¬∀ e∈E,f e.1≠f e.2)
  have hsub : B⊆E.biUnion F := by
    intro f hf
    obtain ⟨hfA,hfB⟩ := Finset.mem_filter.1 hf
    push Not at hfB
    obtain ⟨e,he,hfe⟩ := hfB
    exact Finset.mem_biUnion.2 ⟨e,he,Finset.mem_filter.2 ⟨hfA,hfe⟩⟩
  have hc := (Finset.card_le_card hsub).trans Finset.card_biUnion_le
  have hmul := Nat.mul_le_mul_right q hc
  rw [Finset.sum_mul] at hmul
  have hs := Finset.sum_le_sum (s:=E) (fun e he=>
    (Nat.mul_le_mul_left (F e).card (hA e.2)).trans (collision_bound A e.1 e.2 (hE e he)))
  rw [Finset.sum_const,nsmul_eq_mul] at hs
  exact hmul.trans hs
theorem arithmetic_half (T G B e q : ℕ) (hq : 0<q) (hsum : G+B=T)
    (hb : B*q≤e*T) (he : 2*e≤q) : T≤2*G := by
  have h1 := Nat.mul_le_mul_left 2 hb
  have h2 := Nat.mul_le_mul_right T he
  have hh : (2*B)*q≤T*q := by
    calc
      _ = 2*(B*q) := by ring
      _ ≤ 2*(e*T) := h1
      _ = (2*e)*T := by ring
      _ ≤ q*T := h2
      _ = _ := Nat.mul_comm ..
  have hh' := Nat.le_of_mul_le_mul_right hh hq
  omega
theorem good_half (A : ι→Finset α) (E : Finset (ι×ι)) (q : ℕ)
    (hq : 0<q) (hA : ∀ i,q≤(A i).card) (hE : ∀ e∈E,e.1≠e.2) (hEq : 2*E.card≤q) :
    (assignments A).card≤2*(good A E).card := by
  classical
  let B := (assignments A).filter (fun f=>¬∀ e∈E,f e.1≠f e.2)
  have hB : B.card*q≤E.card*(assignments A).card := collision_union_bound A E q hA hE
  have hsum : (good A E).card+B.card=(assignments A).card := by
    unfold good
    exact Finset.card_filter_add_card_filter_not (s:=assignments A) (fun f:ι→α=>∀ e∈E,f e.1≠f e.2)
  exact arithmetic_half _ _ _ _ _ hq hsum hB hEq
theorem good_nonempty (A : ι→Finset α) (E : Finset (ι×ι)) (q : ℕ)
    (hq : 0<q) (hA : ∀ i,q≤(A i).card) (hE : ∀ e∈E,e.1≠e.2) (hEq : 2*E.card≤q) :
    (good A E).Nonempty := by
  have htot : 0<(assignments A).card := by
    rw [assignments_card]
    exact Finset.prod_pos (fun i _=>hq.trans_le (hA i))
  exact Finset.card_pos.1 (by have := good_half A E q hq hA hE hEq; omega)
theorem conditional_hit_count {l q : ℕ} (A : ι→Finset α) (E : Finset (ι×ι)) (c : Fin l→α)
    (hq : 0<q) (hc : Function.Injective c) (hA : ∀ i,q≤(A i).card)
    (hE : ∀ e∈E,e.1≠e.2) (hEq : 2*E.card≤q) :
    ((good A E).filter (fun f=>∀ j,c j∈used f)).card*q^l≤
      2*(Fintype.card ι)^l*(good A E).card := by
  classical
  have hsub : (good A E).filter (fun f=>∀ j,c j∈used f)⊆(assignments A).filter (fun f=>∀ j,c j∈used f) := by
    intro f hf
    obtain ⟨hfG,hfc⟩ := Finset.mem_filter.1 hf
    exact Finset.mem_filter.2 ⟨(Finset.mem_filter.1 hfG).1,hfc⟩
  have h1 := Nat.mul_le_mul_right (q^l) (Finset.card_le_card hsub)
  have h2 := hit_distinct_bound A c hc hA
  have h3 := Nat.mul_le_mul_left ((Fintype.card ι)^l) (good_half A E q hq hA hE hEq)
  calc
    _ ≤ _ := h1
    _ ≤ _ := h2
    _ ≤ _ := h3
    _ = _ := by ring
theorem inner_hit_count {k l q : ℕ} (A : ι→Finset α) (E : Finset (ι×ι)) (H F : Finset α)
    (hk : H.card=k) (hl : l≤k) (hF : F.card≤k-l)
    (hq : 0<q) (hA : ∀ i,q≤(A i).card) (hE : ∀ e∈E,e.1≠e.2) (hEq : 2*E.card≤q) :
    ((good A E).filter (fun f=>H⊆F∪used f)).card*q^l≤2*(Fintype.card ι)^l*(good A E).card := by
  classical
  have hi : (H∩F).card≤F.card := Finset.card_le_card Finset.inter_subset_right
  have hh := Finset.card_sdiff_add_card_inter H F
  have hL : l≤(H\F).card := by omega
  obtain ⟨D,hD,hDl⟩ := Finset.exists_subset_card_eq hL
  let e : D ≃ Fin l := D.equivFin.trans (finCongr hDl)
  let c : Fin l→α := fun j=>(e.symm j).val
  have hc : Function.Injective c := fun u v h=>e.symm.injective (Subtype.ext h)
  have hs : (good A E).filter (fun f=>H⊆F∪used f) ⊆
      (good A E).filter (fun f=>∀ j,c j∈used f) := by
    intro f hf
    obtain ⟨hfG,hfH⟩ := Finset.mem_filter.1 hf
    refine Finset.mem_filter.2 ⟨hfG,?_⟩
    intro j
    have hDj : c j∈D := (e.symm j).property
    obtain ⟨hHj,hFj⟩ := Finset.mem_sdiff.1 (hD hDj)
    exact (Finset.mem_union.1 (hfH hHj)).resolve_left hFj
  have h1 := Nat.mul_le_mul_right (q^l) (Finset.card_le_card hs)
  exact h1.trans (conditional_hit_count A E c hq hc hA hE hEq)
omit [DecidableEq ι] in
theorem outer_hit_restriction (S I F H : Finset α) (f : ι→α) (a k r : ℕ)
    (hI : I⊆S) (hIF : Disjoint I F) (hIS : Disjoint S (used f))
    (hH : H⊆F∪used f) (hHk : H.card=k) (hSr : S.card=r)
    (hF : (F\S).card≤k-r) (hr : r≤k) (ha : Fintype.card ι≤a) :
    I⊆S\H ∧ (S\H).card≤a := by
  have hno : Disjoint I H := by
    apply Finset.disjoint_left.2
    intro x hx hxH
    rcases Finset.mem_union.1 (hH hxH) with hxF|hxf
    · exact Finset.disjoint_left.1 hIF hx hxF
    · exact Finset.disjoint_left.1 hIS (hI hx) hxf
  have hdiff : H\S⊆(F\S)∪used f := by
    intro x hx
    obtain ⟨hxH,hxS⟩ := Finset.mem_sdiff.1 hx
    rcases Finset.mem_union.1 (hH hxH) with hxF|hxf
    · exact Finset.mem_union_left _ (Finset.mem_sdiff.2 ⟨hxF,hxS⟩)
    · exact Finset.mem_union_right _ hxf
  have hc := (Finset.card_le_card hdiff).trans (Finset.card_union_le _ _)
  have hfc := (used_card f).trans ha
  have hh := Finset.card_sdiff_add_card_inter H S
  have hs := Finset.card_sdiff_add_card_inter S H
  rw [Finset.inter_comm S H] at hs
  refine ⟨?_,by omega⟩
  intro x hx
  exact Finset.mem_sdiff.2 ⟨hI hx,fun h=>Finset.disjoint_left.1 hno hx h⟩
noncomputable def blockProbability (G H : Finset α) (l : ℕ) (F : Finset α→Finset α)
    (A : Finset α→ι→Finset α) (E : Finset (ι×ι)) : ℝ :=
  (∑ I∈G.powersetCard l, (((good (A I) E).filter (fun f=>H⊆F I∪used f)).card:ℝ)/((good (A I) E).card:ℝ))/
    ((G.powersetCard l).card:ℝ)
theorem two_stage_block_bound (G S H : Finset α) (k r l a q : ℕ)
    (F : Finset α→Finset α) (A : Finset α→ι→Finset α) (E : Finset (ι×ι))
    (hG : G⊆S) (hlG : l≤G.card) (hk : H.card=k) (hr : S.card=r) (hrk : r≤k) (hlk : l≤k)
    (ha : Fintype.card ι≤a) (hq : 0<q) (hE : ∀ e∈E,e.1≠e.2) (hEq : 2*E.card≤q)
    (hF : ∀ I∈G.powersetCard l,(F I).card≤k-l ∧ Disjoint I (F I) ∧ (F I\S).card≤k-r)
    (hA : ∀ I∈G.powersetCard l,∀ i,q≤(A I i).card ∧ Disjoint S (A I i)) :
    blockProbability G H l F A E ≤ 2*(a.choose l:ℝ)*(a:ℝ)^l/((G.card.choose l:ℝ)*(q:ℝ)^l) := by
  classical
  let O := G.powersetCard l
  let W (I : Finset α) := (good (A I) E).filter (fun f=>H⊆F I∪used f)
  let P := O.filter (fun I=>(W I).Nonempty)
  have hP : P.card≤a.choose l := by
    by_cases hPn : P.Nonempty
    · obtain ⟨I,hI⟩ := hPn
      obtain ⟨hIO,hIW⟩ := Finset.mem_filter.1 hI
      obtain ⟨f,hf⟩ := hIW
      have hrestrict : ∀ J∈P,J⊆S\H ∧ (S\H).card≤a := by
        intro J hJ
        obtain ⟨hJO,hJW⟩ := Finset.mem_filter.1 hJ
        obtain ⟨g,hg⟩ := hJW
        obtain ⟨hgG,hgH⟩ := Finset.mem_filter.1 hg
        have hgA := (assignment_mem _ _).1 (Finset.mem_filter.1 hgG).1
        have hdis : Disjoint S (used g) := by
          apply Finset.disjoint_left.2
          intro x hx hxg
          obtain ⟨i,_,rfl⟩ := Finset.mem_image.1 hxg
          exact Finset.disjoint_left.1 (hA J hJO i).2 hx (hgA i)
        exact outer_hit_restriction S J (F J) H g a k r ((Finset.mem_powersetCard.1 hJO).1.trans hG)
          (hF J hJO).2.1 hdis hgH hk hr (hF J hJO).2.2 hrk ha
      have hcard := (hrestrict I hI).2
      have hsub : P⊆(S\H).powersetCard l := by
        intro J hJ
        exact Finset.mem_powersetCard.2 ⟨(hrestrict J hJ).1,(Finset.mem_powersetCard.1 (Finset.mem_filter.1 hJ).1).2⟩
      have hh := Finset.card_le_card hsub
      rw [Finset.card_powersetCard] at hh
      exact hh.trans (Nat.choose_le_choose l hcard)
    · have h := Finset.not_nonempty_iff_eq_empty.1 hPn
      simp [h]
  have hO : 0<(O.card:ℝ) := by
    exact_mod_cast (show 0<O.card by rw [Finset.card_powersetCard]; exact Nat.choose_pos hlG)
  have hqR : 0<(q:ℝ) := by exact_mod_cast hq
  have hPow : 0<(q:ℝ)^l := pow_pos hqR _
  have hR := fun I (hI:I∈O)=>good_nonempty (A I) E q hq (fun i=>(hA I hI i).1) hE hEq
  have hinner : ∀ I∈O,((W I).card:ℝ)/((good (A I) E).card:ℝ)≤2*(a:ℝ)^l/(q:ℝ)^l := by
    intro I hI
    have hcount := inner_hit_count (A I) E H (F I) hk hlk (hF I hI).1 hq (fun i=>(hA I hI i).1) hE hEq
    have hcount' : ((W I).card:ℝ)*(q:ℝ)^l≤2*(Fintype.card ι:ℝ)^l*((good (A I) E).card:ℝ) := by exact_mod_cast hcount
    have hgood : 0<((good (A I) E).card:ℝ) := by exact_mod_cast Finset.card_pos.2 (hR I hI)
    apply (div_le_div_iff₀ hgood hPow).2
    have ha' : (Fintype.card ι:ℝ)≤a := by exact_mod_cast ha
    have hpow := pow_le_pow_left₀ (show 0≤(Fintype.card ι:ℝ) by positivity) ha' l
    exact hcount'.trans (by gcongr)
  have hzero : ∀ I∈O, I∉P→((W I).card:ℝ)/((good (A I) E).card:ℝ)=0 := by
    intro I hI hn
    have hW : ¬(W I).Nonempty := fun h=>hn (Finset.mem_filter.2 ⟨hI,h⟩)
    simp [Finset.not_nonempty_iff_eq_empty.1 hW]
  have hsum : (∑ I∈O,((W I).card:ℝ)/((good (A I) E).card:ℝ))≤(P.card:ℝ)*(2*(a:ℝ)^l/(q:ℝ)^l) := by
    have hh := Finset.sum_le_sum (s:=O) (fun I hI=>show ((W I).card:ℝ)/((good (A I) E).card:ℝ)≤
        if I∈P then 2*(a:ℝ)^l/(q:ℝ)^l else 0 by
      by_cases hp : I∈P
      · simpa [hp] using hinner I hI
      · simp [hp,hzero I hI hp])
    have hPsub : P⊆O := Finset.filter_subset _ _
    have hfilter : O.filter (fun I=>I∈P)=P := by ext I; simp [and_iff_right_of_imp (fun h=>hPsub h)]
    rw [← Finset.sum_filter,hfilter,Finset.sum_const,nsmul_eq_mul] at hh
    exact hh
  have hP' : (P.card:ℝ)≤a.choose l := by exact_mod_cast hP
  unfold blockProbability
  change (∑ I∈O,((W I).card:ℝ)/((good (A I) E).card:ℝ))/(O.card:ℝ)≤_
  have hsum' := hsum.trans (mul_le_mul_of_nonneg_right hP' (show 0≤2*(a:ℝ)^l/(q:ℝ)^l by positivity))
  calc
    _ ≤ ((a.choose l:ℝ)*(2*(a:ℝ)^l/(q:ℝ)^l))/(O.card:ℝ) := div_le_div_of_nonneg_right hsum' hO.le
    _ = _ := by dsimp [O]; rw [Finset.card_powersetCard]; ring
theorem source_constant (n k l a q : ℕ) (hk : 0<k) (ha : 0<a) (hl : l≤n)
    (hN : (k:ℝ)/4≤(n:ℝ)+1-l) (hq : (k:ℝ)/(4*a)≤q) :
    2*(a.choose l:ℝ)*(a:ℝ)^l/((n.choose l:ℝ)*(q:ℝ)^l) ≤
      2*(l.factorial:ℝ)*(a.choose l:ℝ)*(16*(a:ℝ)^2)^l/(k:ℝ)^(2*l) := by
  have kp : 0<(k:ℝ) := by exact_mod_cast hk
  have ap : 0<(a:ℝ) := by exact_mod_cast ha
  have qp : 0<(q:ℝ) := (div_pos kp (by positivity)).trans_le hq
  have hp : 0<(n.choose l:ℝ) := by exact_mod_cast Nat.choose_pos hl
  have hfac : 0<(l.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos l
  have hfall := Nat.pow_sub_le_descFactorial n l
  rw [Nat.descFactorial_eq_factorial_mul_choose] at hfall
  have hfall' : ((n:ℝ)+1-l)^l≤(l.factorial:ℝ)*(n.choose l:ℝ) := by
    have hh : ((n+1-l:ℕ):ℝ)=(n:ℝ)+1-l := by rw [Nat.cast_sub (by omega),Nat.cast_add,Nat.cast_one]
    have hcast : ((n+1-l:ℕ):ℝ)^l≤(l.factorial:ℝ)*(n.choose l:ℝ) := by exact_mod_cast hfall
    rwa [hh] at hcast
  have hleft := (pow_le_pow_left₀ (show 0≤(k:ℝ)/4 by positivity) hN l).trans hfall'
  have hright := pow_le_pow_left₀ (show 0≤(k:ℝ)/(4*a) by positivity) hq l
  have hmul := mul_le_mul hleft hright (by positivity : 0≤((k:ℝ)/(4*a))^l) (by positivity : 0≤(l.factorial:ℝ)*(n.choose l:ℝ))
  have hden : (k:ℝ)^(2*l)≤(16*(a:ℝ))^l*((l.factorial:ℝ)*(n.choose l:ℝ)*(q:ℝ)^l) := by
    have hm := mul_le_mul_of_nonneg_left hmul (show 0≤(16*(a:ℝ))^l by positivity)
    calc
      _ = (16*(a:ℝ))^l*(((k:ℝ)/4)^l*((k:ℝ)/(4*a))^l) := by
        rw [← mul_pow,← mul_pow,pow_mul]
        have he : 16*(a:ℝ)*((k:ℝ)/4*((k:ℝ)/(4*a)))=(k:ℝ)^2 := by field_simp; ring
        rw [he]
      _ ≤ _ := hm
  apply (div_le_div_iff₀ (by positivity : 0<(n.choose l:ℝ)*(q:ℝ)^l) (by positivity : 0<(k:ℝ)^(2*l))).2
  have hm := mul_le_mul_of_nonneg_left hden (show 0≤2*(a.choose l:ℝ)*(a:ℝ)^l by positivity)
  calc
    _ ≤ _ := hm
    _ = _ := by
      have he : (a:ℝ)^l*(16*(a:ℝ))^l=(16*(a:ℝ)^2)^l := by rw [← mul_pow]; congr 1; ring
      calc
        _ = 2*(a.choose l:ℝ)*((a:ℝ)^l*(16*(a:ℝ))^l)*((l.factorial:ℝ)*(n.choose l:ℝ)*(q:ℝ)^l) := by ring
        _ = _ := by rw [he]; ring
theorem fractional_average (G : Finset α) (l : ℕ) (F : Finset α→Finset α)
    (A : Finset α→ι→Finset α) (E : Finset (ι×ι)) (Blocks : Finset (Finset α)) (w : Finset α→ℝ)
    (hl : l≤G.card) (hgood : ∀ I∈G.powersetCard l,(good (A I) E).Nonempty)
    (hcover : ∀ I∈G.powersetCard l,∀ f∈good (A I) E,
      1≤∑ H∈Blocks,if H⊆F I∪used f then w H else 0) :
    1≤∑ H∈Blocks,w H*blockProbability G H l F A E := by
  classical
  let O := G.powersetCard l
  let C (I : Finset α) := good (A I) E
  let W (I H : Finset α) := (C I).filter (fun f=>H⊆F I∪used f)
  have hO : 0<(O.card:ℝ) := by exact_mod_cast (show 0<O.card by rw [Finset.card_powersetCard]; exact Nat.choose_pos hl)
  have hinner : ∀ I∈O,1≤∑ H∈Blocks,w H*((W I H).card:ℝ)/((C I).card:ℝ) := by
    intro I hI
    have hp : 0<((C I).card:ℝ) := by exact_mod_cast Finset.card_pos.2 (hgood I hI)
    have hh := Finset.sum_le_sum (s:=C I) (fun f hf=>hcover I hI f hf)
    rw [Finset.sum_comm] at hh
    have he : ∀ H, (∑ f∈C I,if H⊆F I∪used f then w H else 0) = w H*((W I H).card:ℝ) := by
      intro H
      rw [← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]
      change ((W I H).card:ℝ)*w H = _
      ring
    simp only [Finset.sum_const,nsmul_eq_mul,mul_one] at hh
    have hh' : ((C I).card:ℝ)≤∑ H∈Blocks,w H*((W I H).card:ℝ) := by
      calc
        _ ≤ _ := hh
        _ = _ := Finset.sum_congr rfl (fun H _=>he H)
    rw [← Finset.sum_div]
    exact (le_div_iff₀ hp).2 (by simpa using hh')
  have hs := Finset.sum_le_sum (s:=O) (fun I hI=>hinner I hI)
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one] at hs
  rw [Finset.sum_comm] at hs
  have he : (∑ H∈Blocks,w H*blockProbability G H l F A E)=
      (∑ H∈Blocks,∑ I∈O,w H*((W I H).card:ℝ)/((C I).card:ℝ))/(O.card:ℝ) := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro H hH
    unfold blockProbability
    change w H*((∑ I∈O,((W I H).card:ℝ)/((C I).card:ℝ))/(O.card:ℝ))=(∑ I∈O,w H*((W I H).card:ℝ)/((C I).card:ℝ))/(O.card:ℝ)
    rw [← mul_div_assoc,Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro I hI
    ring
  rw [he]
  exact (le_div_iff₀ hO).2 (by simpa using hs)
theorem fractional_lower (G : Finset α) (l : ℕ) (F : Finset α→Finset α)
    (A : Finset α→ι→Finset α) (E : Finset (ι×ι)) (Blocks : Finset (Finset α)) (w : Finset α→ℝ) (K : ℝ)
    (hl : l≤G.card) (hgood : ∀ I∈G.powersetCard l,(good (A I) E).Nonempty)
    (hcover : ∀ I∈G.powersetCard l,∀ f∈good (A I) E,
      1≤∑ H∈Blocks,if H⊆F I∪used f then w H else 0)
    (hw : ∀ H∈Blocks,0≤w H) (hK : 0<K) (hblock : ∀ H∈Blocks,blockProbability G H l F A E≤K) :
    1/K≤∑ H∈Blocks,w H := by
  have h := fractional_average G l F A E Blocks w hl hgood hcover
  have hs := Finset.sum_le_sum (s:=Blocks) (fun H hH=>mul_le_mul_of_nonneg_left (hblock H hH) (hw H hH))
  rw [← Finset.sum_mul] at hs
  exact (div_le_iff₀ hK).2 (h.trans hs)
theorem intersection_budget {V : Type*} [DecidableEq V] (S : Finset α) (T : Finset V)
    (X : V→Finset α) (M : ℕ) (hM : ∀ v∈T,(S\X v).card≤M) :
    S.card≤(S.filter (fun x=>∀ v∈T,x∈X v)).card+T.card*M := by
  classical
  let G := S.filter (fun x=>∀ v∈T,x∈X v)
  let D := S.filter (fun x=>¬∀ v∈T,x∈X v)
  have hsub : D⊆T.biUnion (fun v=>S\X v) := by
    intro x hx
    obtain ⟨hxS,hxd⟩ := Finset.mem_filter.1 hx
    push Not at hxd
    obtain ⟨v,hv,hxv⟩ := hxd
    exact Finset.mem_biUnion.2 ⟨v,hv,Finset.mem_sdiff.2 ⟨hxS,hxv⟩⟩
  have hh := (Finset.card_le_card hsub).trans Finset.card_biUnion_le
  have hs := Finset.sum_le_sum (s:=T) hM
  rw [Finset.sum_const,nsmul_eq_mul] at hs
  have hsum : G.card+D.card=S.card :=
    Finset.card_filter_add_card_filter_not (s:=S) (fun x:α=>∀ v∈T,x∈X v)
  exact hsum ▸ Nat.add_le_add_left (hh.trans hs) G.card
theorem reserve_room {V : Type*} [DecidableEq V] (S : Finset α) (T : Finset V)
    (X : V→Finset α) (M c l : ℕ) (hM : ∀ v∈T,(S\X v).card≤M)
    (hroom : c+l+T.card*M≤S.card) :
    ∃ J G : Finset α, J.card=c ∧ l≤G.card ∧ J⊆S ∧ G⊆S ∧ Disjoint J G ∧
      (∀ v∈T,J⊆X v ∧ G⊆X v) ∧ S.card≤G.card+c+T.card*M := by
  classical
  let S' := S.filter (fun x=>∀ v∈T,x∈X v)
  have hbudget := intersection_budget S T X M hM
  change S.card≤S'.card+T.card*M at hbudget
  have hJc : c≤S'.card := by omega
  obtain ⟨J,hJ,hJcard⟩ := Finset.exists_subset_card_eq hJc
  let G := S'\J
  have hGc : G.card=S'.card-c := by
    dsimp [G]
    rw [Finset.card_sdiff_of_subset hJ,hJcard]
  have hGsub : G⊆S' := Finset.sdiff_subset
  have hS'S : S'⊆S := Finset.filter_subset _ _
  refine ⟨J,G,hJcard,by omega,hJ.trans hS'S,hGsub.trans hS'S,?_,?_,by omega⟩
  · exact Finset.disjoint_left.2 (fun x hx hxG=>(Finset.mem_sdiff.1 hxG).2 hx)
  · intro v hv
    exact ⟨fun x hx=>(Finset.mem_filter.1 (hJ hx)).2 v hv,fun x hx=>(Finset.mem_filter.1 (hGsub hx)).2 v hv⟩
theorem partial_range_structure (S I J B U : Finset α) (k r c l : ℕ)
    (hS : S.card=r) (hr : k=r+c+l) (hI : I⊆S) (hJ : J⊆S) (hIJ : Disjoint I J)
    (hIc : I.card=l) (hJc : J.card=c) (hB : Disjoint B S) (hBc : B.card=c+l) (hU : U⊆J) :
    let P := (S\(I∪J))∪B∪U
    P.card≤k-l ∧ Disjoint I P ∧ (P\S).card≤k-r := by
  intro P
  have hsub : I∪J⊆S := Finset.union_subset hI hJ
  have hcard : (S\(I∪J)).card=r-(l+c) := by
    rw [Finset.card_sdiff_of_subset hsub,hS,Finset.card_union_of_disjoint hIJ,hIc,hJc]
  have hUcard := Finset.card_le_card hU
  have hPcard := (Finset.card_union_le ((S\(I∪J))∪B) U).trans (Nat.add_le_add_right (Finset.card_union_le _ _) _)
  have hr' : l+c≤r := by
    have hh := Finset.card_le_card hsub
    rw [Finset.card_union_of_disjoint hIJ,hIc,hJc,hS] at hh
    exact hh
  refine ⟨?_,?_,?_⟩
  · change P.card≤k-l
    change P.card≤(S\(I∪J)).card+B.card+U.card at hPcard
    rw [hJc] at hUcard
    rw [hcard,hBc] at hPcard
    omega
  · apply Finset.disjoint_left.2
    intro x hx hxP
    change x∈(S\(I∪J))∪B∪U at hxP
    rcases Finset.mem_union.1 hxP with hxP|hxU
    · rcases Finset.mem_union.1 hxP with hxS|hxB
      · exact (Finset.mem_sdiff.1 hxS).2 (Finset.mem_union_left _ hx)
      · exact Finset.disjoint_left.1 hB hxB (hI hx)
    · exact Finset.disjoint_left.1 hIJ hx (hU hxU)
  · have hs : P\S⊆B := by
      intro x hx
      obtain ⟨hxP,hxS⟩ := Finset.mem_sdiff.1 hx
      change x∈(S\(I∪J))∪B∪U at hxP
      rcases Finset.mem_union.1 hxP with hxP|hxU
      · rcases Finset.mem_union.1 hxP with hxP|hxB
        · exact False.elim (hxS (Finset.mem_sdiff.1 hxP).1)
        · exact hxB
      · exact False.elim (hxS (hJ (hU hxU)))
    have hc := Finset.card_le_card hs
    omega
noncomputable def constant (a l : ℕ) : ℝ :=
  2*(l.factorial:ℝ)*(a.choose l:ℝ)*(16*(a:ℝ)^2)^l
theorem source_probability_packing (G S H : Finset α) (k r l a q : ℕ)
    (F : Finset α→Finset α) (A : Finset α→ι→Finset α) (E : Finset (ι×ι))
    (hG : G⊆S) (hlG : l≤G.card) (hk : H.card=k) (hr : S.card=r) (hrk : r≤k) (hlk : l≤k)
    (hkpos : 0<k) (hapos : 0<a) (ha : Fintype.card ι≤a) (hq : 0<q)
    (hGsz : (k:ℝ)/4≤(G.card:ℝ)+1-l) (hqsz : (k:ℝ)/(4*a)≤q)
    (hE : ∀ e∈E,e.1≠e.2) (hEq : 2*E.card≤q)
    (hF : ∀ I∈G.powersetCard l,(F I).card≤k-l ∧ Disjoint I (F I) ∧ (F I\S).card≤k-r)
    (hA : ∀ I∈G.powersetCard l,∀ i,q≤(A I i).card ∧ Disjoint S (A I i)) :
    blockProbability G H l F A E≤constant a l/(k:ℝ)^(2*l) :=
  (two_stage_block_bound G S H k r l a q F A E hG hlG hk hr hrk hlk ha hq hE hEq hF hA).trans
    (source_constant G.card k l a q hkpos hapos hlG hGsz hqsz)
theorem source_fractional_bound (G S : Finset α) (k r l a q : ℕ)
    (F : Finset α→Finset α) (A : Finset α→ι→Finset α) (E : Finset (ι×ι))
    (Blocks : Finset (Finset α)) (w : Finset α→ℝ)
    (hG : G⊆S) (hlG : l≤G.card) (hr : S.card=r) (hrk : r≤k) (hlk : l≤k)
    (hkpos : 0<k) (hapos : 0<a) (hla : l≤a) (ha : Fintype.card ι≤a) (hq : 0<q)
    (hGsz : (k:ℝ)/4≤(G.card:ℝ)+1-l) (hqsz : (k:ℝ)/(4*a)≤q)
    (hE : ∀ e∈E,e.1≠e.2) (hEq : 2*E.card≤q)
    (hF : ∀ I∈G.powersetCard l,(F I).card≤k-l ∧ Disjoint I (F I) ∧ (F I\S).card≤k-r)
    (hA : ∀ I∈G.powersetCard l,∀ i,q≤(A I i).card ∧ Disjoint S (A I i))
    (hB : ∀ H∈Blocks,H.card=k) (hw : ∀ H∈Blocks,0≤w H)
    (hcover : ∀ I∈G.powersetCard l,∀ f∈good (A I) E,
      1≤∑ H∈Blocks,if H⊆F I∪used f then w H else 0) :
    (k:ℝ)^(2*l)/constant a l≤∑ H∈Blocks,w H := by
  have hK : 0<constant a l := by
    unfold constant
    have h1 : 0<(a.choose l:ℝ) := by exact_mod_cast Nat.choose_pos hla
    have h2 : 0<(l.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos l
    have h3 : 0<(a:ℝ) := by exact_mod_cast hapos
    positivity
  have hkp : 0<(k:ℝ) := by exact_mod_cast hkpos
  have hden : 0<(k:ℝ)^(2*l) := by positivity
  have h := fractional_lower G l F A E Blocks w (constant a l/(k:ℝ)^(2*l)) hlG
      (fun I hI=>good_nonempty (A I) E q hq (fun i=>(hA I hI i).1) hE hEq) hcover hw (div_pos hK hden)
      (fun H hH=>source_probability_packing G S H k r l a q F A E hG hlG (hB H hH) hr hrk hlk hkpos hapos ha hq hGsz hqsz hE hEq hF hA)
  convert h using 1
  field_simp [hK.ne',hden.ne']
theorem source_unblocked_range (G S : Finset α) (k r l a q : ℕ)
    (F : Finset α→Finset α) (A : Finset α→ι→Finset α) (E : Finset (ι×ι))
    (Blocks : Finset (Finset α))
    (hG : G⊆S) (hlG : l≤G.card) (hr : S.card=r) (hrk : r≤k) (hlk : l≤k)
    (hkpos : 0<k) (hapos : 0<a) (hla : l≤a) (ha : Fintype.card ι≤a) (hq : 0<q)
    (hGsz : (k:ℝ)/4≤(G.card:ℝ)+1-l) (hqsz : (k:ℝ)/(4*a)≤q)
    (hE : ∀ e∈E,e.1≠e.2) (hEq : 2*E.card≤q)
    (hF : ∀ I∈G.powersetCard l,(F I).card≤k-l ∧ Disjoint I (F I) ∧ (F I\S).card≤k-r)
    (hA : ∀ I∈G.powersetCard l,∀ i,q≤(A I i).card ∧ Disjoint S (A I i))
    (hB : ∀ H∈Blocks,H.card=k) (hsmall : (Blocks.card:ℝ)*constant a l<(k:ℝ)^(2*l)) :
    ∃ I∈G.powersetCard l,∃ f∈good (A I) E,∀ H∈Blocks,¬H⊆F I∪used f := by
  classical
  by_contra! hn
  have hcover : ∀ I∈G.powersetCard l,∀ f∈good (A I) E,
      1≤∑ H∈Blocks,if H⊆F I∪used f then (1:ℝ) else 0 := by
    intro I hI f hf
    obtain ⟨H,hH,hsub⟩ := hn I hI f hf
    simpa [hsub] using (Finset.single_le_sum (f:=fun H=>if H⊆F I∪used f then (1:ℝ) else 0)
      (fun H _=>by by_cases hp : H⊆F I∪used f <;> simp [hp]) hH)
  have h := source_fractional_bound G S k r l a q F A E Blocks (fun _=>1) hG hlG hr hrk hlk hkpos hapos hla ha hq hGsz hqsz hE hEq hF hA hB (fun H hH=>by norm_num) hcover
  have hK : 0<constant a l := by
    unfold constant
    have h1 : 0<(a.choose l:ℝ) := by exact_mod_cast Nat.choose_pos hla
    have h2 : 0<(l.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos l
    have h3 : 0<(a:ℝ) := by exact_mod_cast hapos
    positivity
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one] at h
  exact (not_lt_of_ge ((div_le_iff₀ hK).1 h)) hsmall
end CanoPacking

#print axioms CanoPacking.assignment_mem
#print axioms CanoPacking.assignments_card
#print axioms CanoPacking.collision_bound
#print axioms CanoPacking.fixed_assignment_bound
#print axioms CanoPacking.used_card
#print axioms CanoPacking.hit_distinct_bound
#print axioms CanoPacking.collision_union_bound
#print axioms CanoPacking.arithmetic_half
#print axioms CanoPacking.good_half
#print axioms CanoPacking.good_nonempty
#print axioms CanoPacking.conditional_hit_count
#print axioms CanoPacking.inner_hit_count
#print axioms CanoPacking.outer_hit_restriction
#print axioms CanoPacking.two_stage_block_bound
#print axioms CanoPacking.source_constant
#print axioms CanoPacking.fractional_average
#print axioms CanoPacking.fractional_lower
#print axioms CanoPacking.intersection_budget
#print axioms CanoPacking.reserve_room
#print axioms CanoPacking.partial_range_structure
#print axioms CanoPacking.source_probability_packing
#print axioms CanoPacking.source_fractional_bound
#print axioms CanoPacking.source_unblocked_range
