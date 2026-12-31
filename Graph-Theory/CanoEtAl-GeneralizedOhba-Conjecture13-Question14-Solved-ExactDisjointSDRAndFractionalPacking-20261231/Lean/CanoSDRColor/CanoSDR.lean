import Mathlib.Tactic
import Mathlib.Data.Finset.Powerset
open scoped BigOperators
namespace CanoSDR
variable {α : Type*} [DecidableEq α]
def ranges : List (Finset α) → Finset (Finset α)
  | [] => {∅}
  | C::Cs => C.biUnion fun a => ((ranges Cs).filter (fun S => a∉S)).image (insert a)
theorem mem_ranges_nil (S : Finset α) : S∈ranges [] ↔ S=∅ := by simp [ranges]
theorem mem_ranges_cons (S C : Finset α) (Cs : List (Finset α)) :
    S∈ranges (C::Cs) ↔ ∃ a∈C, ∃ T∈ranges Cs, a∉T ∧ S=insert a T := by
  simp only [ranges,Finset.mem_biUnion,Finset.mem_image,Finset.mem_filter]
  constructor
  · rintro ⟨a,ha,T,⟨hT,hn⟩,rfl⟩
    exact ⟨a,ha,T,hT,hn,rfl⟩
  · rintro ⟨a,ha,T,hT,hn,rfl⟩
    exact ⟨a,ha,T,⟨hT,hn⟩,rfl⟩
theorem ranges_card (Cs : List (Finset α)) (S : Finset α) (hS : S∈ranges Cs) :
    S.card=Cs.length := by
  induction Cs generalizing S with
  | nil => simp_all [mem_ranges_nil]
  | cons C Cs ih =>
    obtain ⟨a,ha,T,hT,hn,rfl⟩ := (mem_ranges_cons S C Cs).1 hS
    simp [Finset.card_insert_of_notMem hn,ih T hT]
theorem ranges_subset_union (Cs : List (Finset α)) (S : Finset α) (hS : S∈ranges Cs) :
    ∀ a∈S, ∃ C∈Cs,a∈C := by
  induction Cs generalizing S with
  | nil => simp_all [mem_ranges_nil]
  | cons C Cs ih =>
    obtain ⟨b,hb,T,hT,hn,rfl⟩ := (mem_ranges_cons S C Cs).1 hS
    intro a ha
    rcases Finset.mem_insert.1 ha with rfl|ha
    · exact ⟨C,List.mem_cons_self,hb⟩
    · obtain ⟨D,hD,haD⟩ := ih T hT a ha
      exact ⟨D,List.mem_cons_of_mem _ hD,haD⟩
theorem ranges_mono (Cs Ds : List (Finset α)) (h : List.Forall₂ (·⊆·) Cs Ds) :
    ranges Cs ⊆ ranges Ds := by
  induction h with
  | nil => exact Finset.Subset.rfl
  | @cons C D Cs Ds hCD hrest ih =>
    intro S hS
    obtain ⟨a,ha,T,hT,hn,rfl⟩ := (mem_ranges_cons S C Cs).1 hS
    exact (mem_ranges_cons _ _ _).2 ⟨a,hCD ha,T,ih hT,hn,rfl⟩
theorem ranges_perm (Cs Ds : List (Finset α)) (h : Cs.Perm Ds) : ranges Cs=ranges Ds := by
  induction h with
  | nil => rfl
  | cons C h ih => simp [ranges,ih]
  | swap C D Cs =>
    ext S
    constructor
    · intro hS
      obtain ⟨a,ha,T,hT,hn,rfl⟩ := (mem_ranges_cons _ _ _).1 hS
      obtain ⟨b,hb,U,hU,hnb,rfl⟩ := (mem_ranges_cons _ _ _).1 hT
      have hab : a≠b := fun e=>hn (by simp [e])
      have hna : a∉U := fun h=>hn (Finset.mem_insert_of_mem h)
      apply (mem_ranges_cons _ _ _).2
      refine ⟨b,hb,insert a U,(mem_ranges_cons _ _ _).2 ⟨a,ha,U,hU,hna,rfl⟩,?_,?_⟩
      · simp [hab.symm,hnb]
      · exact Finset.insert_comm _ _ _
    · intro hS
      obtain ⟨a,ha,T,hT,hn,rfl⟩ := (mem_ranges_cons _ _ _).1 hS
      obtain ⟨b,hb,U,hU,hnb,rfl⟩ := (mem_ranges_cons _ _ _).1 hT
      have hab : a≠b := fun e=>hn (by simp [e])
      have hna : a∉U := fun h=>hn (Finset.mem_insert_of_mem h)
      apply (mem_ranges_cons _ _ _).2
      refine ⟨b,hb,insert a U,(mem_ranges_cons _ _ _).2 ⟨a,ha,U,hU,hna,rfl⟩,?_,?_⟩
      · simp [hab.symm,hnb]
      · exact Finset.insert_comm _ _ _
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2
theorem erase_ranges (Cs : List (Finset α)) (a : α) (S : Finset α) :
    S∈ranges (Cs.map (fun C=>C.erase a)) ↔ S∈ranges Cs ∧ a∉S := by
  induction Cs generalizing S with
  | nil => simp only [List.map_nil,mem_ranges_nil]; exact ⟨fun h=>⟨h,h ▸ Finset.notMem_empty a⟩,And.left⟩
  | cons C Cs ih =>
    rw [List.map_cons,mem_ranges_cons,mem_ranges_cons]
    constructor
    · rintro ⟨b,hb,T,hT,hn,rfl⟩
      obtain ⟨hT',hna⟩ := (ih T).1 hT
      obtain ⟨hne,hb'⟩ := Finset.mem_erase.1 hb
      exact ⟨⟨b,hb',T,hT',hn,rfl⟩,by simp [hne.symm,hna]⟩
    · rintro ⟨⟨b,hb,T,hT,hn,rfl⟩,hna⟩
      have hne : b≠a := fun e=>hna (by simp [e])
      have hna' : a∉T := fun hm=>hna (Finset.mem_insert_of_mem hm)
      exact ⟨b,Finset.mem_erase.2 ⟨hne,hb⟩,T,(ih T).2 ⟨hT,hna'⟩,hn,rfl⟩
theorem deletion_contraction (C : Finset α) (Cs : List (Finset α)) (a : α) (ha : a∈C) :
    (ranges (Cs.map (fun D=>D.erase a))).card +
      (ranges ((C::Cs).map (fun D=>D.erase a))).card ≤ (ranges (C::Cs)).card := by
  let A := ranges (Cs.map (fun D=>D.erase a))
  let B := ranges ((C::Cs).map (fun D=>D.erase a))
  let A' := A.image (insert a)
  have hinj : Set.InjOn (insert a) (↑A : Set (Finset α)) := by
    intro S hS T hT he
    have hS' := ((erase_ranges Cs a S).1 hS).2
    have hT' := ((erase_ranges Cs a T).1 hT).2
    have he' := congrArg (fun U:Finset α=>U.erase a) he
    simpa [Finset.erase_insert hS',Finset.erase_insert hT'] using he'
  have hc : A'.card=A.card := Finset.card_image_iff.2 hinj
  have hdis : Disjoint A' B := by
    apply Finset.disjoint_left.2
    intro S hS hSB
    obtain ⟨T,hT,rfl⟩ := Finset.mem_image.1 hS
    exact ((erase_ranges _ a _).1 hSB).2 (Finset.mem_insert_self ..)
  have hsub : A'∪B ⊆ ranges (C::Cs) := by
    intro S hS
    rcases Finset.mem_union.1 hS with hS|hS
    · obtain ⟨T,hT,rfl⟩ := Finset.mem_image.1 hS
      obtain ⟨hT',hn⟩ := (erase_ranges Cs a T).1 hT
      exact (mem_ranges_cons _ _ _).2 ⟨a,ha,T,hT',hn,rfl⟩
    · exact ((erase_ranges _ a _).1 hS).1
  have hh := Finset.card_le_card hsub
  rwa [Finset.card_union_of_disjoint hdis,hc] at hh
theorem append_ranges (Cs Ds : List (Finset α)) (S : Finset α) :
    S∈ranges (Cs++Ds) ↔ ∃ A∈ranges Cs, ∃ B∈ranges Ds, Disjoint A B ∧ S=A∪B := by
  induction Cs generalizing S with
  | nil =>
    simp only [List.nil_append,mem_ranges_nil]
    constructor
    · intro h; exact ⟨∅,rfl,S,h,by simp,by simp⟩
    · rintro ⟨A,rfl,B,hB,_,rfl⟩; simpa using hB
  | cons C Cs ih =>
    simp only [List.cons_append,mem_ranges_cons]
    constructor
    · rintro ⟨a,ha,T,hT,hn,rfl⟩
      obtain ⟨A,hA,B,hB,hd,rfl⟩ := (ih T).1 hT
      have hna : a∉A := fun h=>hn (Finset.mem_union_left _ h)
      have hnb : a∉B := fun h=>hn (Finset.mem_union_right _ h)
      refine ⟨insert a A,⟨a,ha,A,hA,hna,rfl⟩,B,hB,?_,?_⟩
      · exact Finset.disjoint_insert_left.2 ⟨hnb,hd⟩
      · exact (Finset.insert_union ..).symm
    · rintro ⟨A,⟨a,ha,T,hT,hn,rfl⟩,B,hB,hd,rfl⟩
      obtain ⟨hnb,hd'⟩ := Finset.disjoint_insert_left.1 hd
      refine ⟨a,ha,T∪B,(ih _).2 ⟨T,hT,B,hB,hd',rfl⟩,?_,?_⟩
      · simp [hn,hnb]
      · exact Finset.insert_union ..
theorem ranges_nonempty (Cs : List (Finset α)) (L : ℕ)
    (hlen : Cs.length≤L) (hC : ∀ C∈Cs,L≤C.card) : (ranges Cs).Nonempty := by
  induction Cs generalizing L with
  | nil => exact ⟨∅,by simp [ranges]⟩
  | cons C Cs ih =>
    have hlen' : Cs.length≤L := by simpa using (show Cs.length≤L by simp at hlen; omega)
    obtain ⟨T,hT⟩ := ih L hlen' (fun D hD=>hC D (List.mem_cons_of_mem _ hD))
    have hc : T.card<C.card := by rw [ranges_card Cs T hT]; have := hC C List.mem_cons_self; simp at hlen; omega
    have hdiff : (C\T).Nonempty := by
      by_contra! h
      have hsub : C⊆T := Finset.sdiff_eq_empty_iff_subset.1 h
      exact (not_le_of_gt hc) (Finset.card_le_card hsub)
    obtain ⟨a,ha⟩ := hdiff
    obtain ⟨haC,han⟩ := Finset.mem_sdiff.1 ha
    exact ⟨insert a T,(mem_ranges_cons _ _ _).2 ⟨a,haC,T,hT,han,rfl⟩⟩
theorem list_erase_bound (Cs : List (Finset α)) (a : α) (L : ℕ)
    (hC : ∀ C∈Cs,L≤C.card) :
    ∀ C∈Cs.map (fun C=>C.erase a),L-1≤C.card := by
  intro C h
  obtain ⟨D,hD,rfl⟩ := List.mem_map.1 h
  have hc := hC D hD
  by_cases h : a∈D
  · have he := Finset.card_erase_of_mem h
    omega
  · rw [Finset.erase_eq_of_notMem h]
    omega
theorem no_terminal_count (L : ℕ) (Cs : List (Finset α))
    (hlen : Cs.length≤L) (hC : ∀ C∈Cs,L≤C.card) :
    L.choose Cs.length ≤ (ranges Cs).card := by
  induction L generalizing Cs with
  | zero =>
    have hc : Cs=[] := List.length_eq_zero_iff.1 (by omega)
    simp [hc,ranges]
  | succ L ih =>
    by_cases h : Cs.length=L+1
    · rw [h,Nat.choose_self]
      exact Finset.card_pos.2 (ranges_nonempty Cs (L+1) hlen hC)
    · cases Cs with
      | nil => simp [ranges]
      | cons C Cs =>
        have hn : C.Nonempty := Finset.card_pos.1 ?_
        · obtain ⟨a,ha⟩ := hn
          have hC' := list_erase_bound (C::Cs) a (L+1) hC
          have hC'' := list_erase_bound Cs a (L+1) (fun D hD=>hC D (List.mem_cons_of_mem _ hD))
          have h1 := ih (Cs.map (fun D=>D.erase a)) (by simp at hlen ⊢; omega) (by simpa using hC'')
          have h2 := ih ((C::Cs).map (fun D=>D.erase a)) (by simp at hlen h ⊢; omega) (by simpa using hC')
          simp only [List.length_map,List.length_cons] at h1 h2 ⊢
          rw [Nat.choose_succ_succ']
          exact (Nat.add_le_add h1 h2).trans (deletion_contraction C Cs a ha)
        · have := hC C List.mem_cons_self
          omega
theorem disjoint_range (X : Finset α) (Cs : List (Finset α))
    (h : ∀ C∈Cs,Disjoint X C) (S : Finset α) (hS : S∈ranges Cs) :
    Disjoint X S := by
  apply Finset.disjoint_left.2
  intro a haX haS
  obtain ⟨C,hC,haC⟩ := ranges_subset_union Cs S hS a haS
  exact Finset.disjoint_left.1 (h C hC) haX haC
theorem disjoint_cons_count (X : Finset α) (Cs : List (Finset α))
    (h : ∀ C∈Cs,Disjoint X C) :
    (ranges (X::Cs)).card=X.card*(ranges Cs).card := by
  let F : α×Finset α→Finset α := fun p=>insert p.1 p.2
  let A := X.product (ranges Cs)
  have heq : A.image F=ranges (X::Cs) := by
    ext S
    constructor
    · intro hS
      obtain ⟨⟨a,T⟩,hp,rfl⟩ := Finset.mem_image.1 hS
      obtain ⟨ha,hT⟩ := Finset.mem_product.1 hp
      exact (mem_ranges_cons _ _ _).2 ⟨a,ha,T,hT,fun hn=>Finset.disjoint_left.1 (disjoint_range X Cs h T hT) ha hn,rfl⟩
    · intro hS
      obtain ⟨a,ha,T,hT,hn,rfl⟩ := (mem_ranges_cons _ _ _).1 hS
      exact Finset.mem_image.2 ⟨(a,T),Finset.mem_product.2 ⟨ha,hT⟩,rfl⟩
  have hi : Set.InjOn F ↑A := by
    rintro ⟨a,S⟩ hp ⟨b,T⟩ hq he
    obtain ⟨ha,hS⟩ := Finset.mem_product.1 hp
    obtain ⟨hb,hT⟩ := Finset.mem_product.1 hq
    have hdS := disjoint_range X Cs h S hS
    have hdT := disjoint_range X Cs h T hT
    change insert a S=insert b T at he
    have ha' : a∈insert b T := he ▸ Finset.mem_insert_self _ _
    have hab : a=b := by
      rcases Finset.mem_insert.1 ha' with h|h
      · exact h
      · exact False.elim (Finset.disjoint_left.1 hdT ha h)
    subst b
    have hS' : a∉S := fun h=>Finset.disjoint_left.1 hdS ha h
    have hT' : a∉T := fun h=>Finset.disjoint_left.1 hdT hb h
    have he' := congrArg (fun U:Finset α=>U.erase a) he
    have hST : S=T := by simpa [Finset.erase_insert hS',Finset.erase_insert hT'] using he'
    exact Prod.ext rfl hST
  rw [← heq,Finset.card_image_iff.2 hi]
  exact Finset.card_product _ _
def sizes (Xs : List (Finset α)) : ℕ := (Xs.map Finset.card).prod
omit [DecidableEq α] in
theorem sizes_cons (X : Finset α) (Xs : List (Finset α)) : sizes (X::Xs)=X.card*sizes Xs := rfl
theorem disjoint_terminal_count (Xs : List (Finset α))
    (h : Xs.Pairwise Disjoint) : (ranges Xs).card=sizes Xs := by
  induction Xs with
  | nil => simp [sizes,ranges]
  | cons X Xs ih =>
    obtain ⟨h1,h2⟩ := List.pairwise_cons.1 h
    rw [disjoint_cons_count X Xs h1,ih h2,sizes_cons]
theorem restrict_terminals (Xs : List (Finset α)) (S : Finset α)
    (h : Xs.Pairwise Disjoint) :
    (Xs.map (fun X=>X\S)).Pairwise Disjoint := by
  induction Xs with
  | nil => simp
  | cons X Xs ih =>
    obtain ⟨h1,h2⟩ := List.pairwise_cons.1 h
    rw [List.map_cons,List.pairwise_cons]
    refine ⟨?_,ih h2⟩
    intro T hT
    obtain ⟨Y,hY,rfl⟩ := List.mem_map.1 hT
    exact Disjoint.mono Finset.sdiff_subset Finset.sdiff_subset (h1 Y hY)
theorem fixed_clique_lower (Cs Xs : List (Finset α)) (S : Finset α)
    (hS : S∈ranges Cs) (hX : Xs.Pairwise Disjoint) :
    sizes (Xs.map (fun X=>X\S)) ≤ (ranges (Cs++Xs)).card := by
  let A := ranges (Xs.map (fun X=>X\S))
  have hd : ∀ C∈Xs.map (fun X=>X\S),Disjoint S C := by
    intro C hC
    obtain ⟨X,hX,rfl⟩ := List.mem_map.1 hC
    exact Finset.disjoint_left.2 (fun a ha hb=>(Finset.mem_sdiff.1 hb).2 ha)
  let F : Finset α→Finset α := fun T=>S∪T
  have hi : Set.InjOn F ↑A := by
    intro T hT U hU he
    change S∪T=S∪U at he
    have hT' := disjoint_range S _ hd T hT
    have hU' := disjoint_range S _ hd U hU
    ext a
    constructor
    · intro ha
      have hnot : a∉S := fun hm=>Finset.disjoint_left.1 hT' hm ha
      have hh : a∈S∪U := he ▸ Finset.mem_union_right S ha
      exact (Finset.mem_union.1 hh).resolve_left hnot
    · intro ha
      have hnot : a∉S := fun hm=>Finset.disjoint_left.1 hU' hm ha
      have hh : a∈S∪T := he.symm ▸ Finset.mem_union_right S ha
      exact (Finset.mem_union.1 hh).resolve_left hnot
  have hsub : A.image F ⊆ ranges (Cs++Xs) := by
    intro U hU
    obtain ⟨T,hT,rfl⟩ := Finset.mem_image.1 hU
    have hmono : ranges (Xs.map (fun X=>X\S))⊆ranges Xs := by
      apply ranges_mono
      have hforall : ∀ Ys : List (Finset α),List.Forall₂ (·⊆·) (Ys.map (fun X=>X\S)) Ys := by
        intro Ys
        induction Ys with
        | nil => exact List.Forall₂.nil
        | cons X Ys ih => exact List.Forall₂.cons Finset.sdiff_subset ih
      exact hforall Xs
    exact (append_ranges Cs Xs _).2 ⟨S,hS,T,hmono hT,disjoint_range S _ hd T hT,rfl⟩
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_image_iff.2 hi] at hcard
  exact (disjoint_terminal_count _ (restrict_terminals Xs S hX)) ▸ hcard
def losses (Xs : List (Finset α)) (S : Finset α) : ℕ :=
  (Xs.map (fun X=>(X∩S).card)).sum
theorem losses_le_card (Xs : List (Finset α)) (S : Finset α)
    (hX : Xs.Pairwise Disjoint) : losses Xs S≤S.card := by
  induction Xs generalizing S with
  | nil => simp [losses]
  | cons X Xs ih =>
    obtain ⟨h1,h2⟩ := List.pairwise_cons.1 hX
    have he : ∀ Y∈Xs,Y∩(S\X)=Y∩S := by
      intro Y hY
      ext a
      simp only [Finset.mem_inter,Finset.mem_sdiff]
      constructor
      · rintro ⟨ha,hs,_⟩; exact ⟨ha,hs⟩
      · rintro ⟨ha,hs⟩; exact ⟨ha,hs,fun hx=>Finset.disjoint_left.1 (h1 Y hY) hx ha⟩
    have he' : losses Xs (S\X)=losses Xs S := by
      unfold losses
      congr 1
      apply List.map_congr_left
      intro Y hY
      rw [he Y hY]
    have hh := ih (S\X) h2
    rw [he'] at hh
    have hc : (S\X).card+(X∩S).card=S.card := by
      rw [Finset.inter_comm X S]
      exact Finset.card_sdiff_add_card_inter S X
    simp only [losses,List.map_cons,List.sum_cons]
    change (X∩S).card+losses Xs S≤S.card
    omega
theorem product_loss (Xs : List (Finset α)) (S : Finset α) (N : ℕ)
    (hN : ∀ X∈Xs,N≤X.card) :
    (N-losses Xs S)*sizes Xs ≤ N*sizes (Xs.map (fun X=>X\S)) := by
  induction Xs with
  | nil => simp [losses,sizes]
  | cons X Xs ih =>
    have hNX := hN X List.mem_cons_self
    have hrest := ih (fun Y hY=>hN Y (List.mem_cons_of_mem _ hY))
    let d := (X∩S).card
    let l := losses Xs S
    have hd : d≤X.card := Finset.card_le_card Finset.inter_subset_left
    have he : (X\S).card=X.card-d := by
      have hh := Finset.card_sdiff_add_card_inter X S
      omega
    change (N-(d+l))*(X.card*sizes Xs)≤N*((X\S).card*sizes (Xs.map (fun X=>X\S)))
    by_cases hh : N≤d+l
    · simp [Nat.sub_eq_zero_of_le hh]
    · have hl : l≤N := by omega
      have hdl : d+l≤N := by omega
      have hh1 : N-(d+l)=N-l-d := by omega
      have hx : N-l≤X.card := (Nat.sub_le ..).trans hNX
      have hscalar : (N-(d+l))*X.card≤(X\S).card*(N-l) := by
        rw [hh1,he]
        have h1 : N-l-d+d=N-l := by omega
        have h2 : X.card-d+d=X.card := by omega
        have h3 := Nat.mul_le_mul_left d hx
        nlinarith only [h3,congrArg (fun a:ℕ=>a*X.card) h1,congrArg (fun a:ℕ=>a*(N-l)) h2]
      calc
        _ = ((N-(d+l))*X.card)*sizes Xs := by ring
        _ ≤ ((X\S).card*(N-l))*sizes Xs := Nat.mul_le_mul_right _ hscalar
        _ = (X\S).card*((N-l)*sizes Xs) := by ring
        _ ≤ (X\S).card*(N*sizes (Xs.map (fun X=>X\S))) := Nat.mul_le_mul_left _ hrest
        _ = _ := by ring
theorem boundary_count (Cs : List (Finset α)) (X : Finset α) (Xs : List (Finset α))
    (L : ℕ) (hlen : Cs.length=L) (hC : ∀ C∈Cs,L≤C.card)
    (hX : (X::Xs).Pairwise Disjoint) (hN : ∀ Y∈Xs,X.card≤Y.card)
    (hXL : L≤X.card) :
    (X.card-L)*sizes Xs ≤ (ranges (Cs++X::Xs)).card := by
  by_cases h0 : X.card=0
  · simp [h0]
  have hpos : 0<X.card := by omega
  obtain ⟨S,hS⟩ := ranges_nonempty Cs L hlen.le hC
  have hs := ranges_card Cs S hS
  have hloss := losses_le_card (X::Xs) S hX
  have hprod := product_loss (X::Xs) S X.card (by
    intro Y hY; rcases List.mem_cons.1 hY with rfl|hY; exact le_rfl; exact hN Y hY)
  have hmul := Nat.mul_le_mul_right (sizes (X::Xs)) (show X.card-L≤X.card-losses (X::Xs) S by omega)
  have hchain := hmul.trans hprod
  rw [sizes_cons] at hchain
  have htarget : X.card*((X.card-L)*sizes Xs)≤X.card*(ranges (Cs++X::Xs)).card := by
    calc
      _ = (X.card-L)*(X.card*sizes Xs) := by ring
      _ ≤ _ := hchain
      _ ≤ _ := Nat.mul_le_mul_left _ (fixed_clique_lower Cs (X::Xs) S hS hX)
  exact Nat.le_of_mul_le_mul_left htarget hpos
def bracket (L r N : ℕ) : ℕ := L.choose (r+1)+(N-L)*L.choose r
theorem choose_bound (L r : ℕ) : L.choose (r+1)≤L*L.choose r := by
  have h := Nat.choose_mul (n:=L) (k:=r+1) (s:=r) (by omega)
  rw [Nat.choose_succ_self_right] at h
  have hsub : r+1-r=1 := by omega
  rw [hsub,Nat.choose_one_right] at h
  have h1 := Nat.mul_le_mul_left (L.choose (r+1)) (show 1≤r+1 by omega)
  have h2 := Nat.mul_le_mul_left (L.choose r) (show L-r≤L by omega)
  nlinarith only [h,h1,h2]
theorem bracket_remove (L r N N' : ℕ) (hL : L≤N) (hN : N≤N') :
    N'*bracket L r N≤N*bracket L r N' := by
  unfold bracket
  have h1 : N'-L+L=N' := by omega
  have h2 : N-L+L=N := by omega
  have h3 := choose_bound L r
  have h4 := Nat.mul_le_mul_left (N'-N) h3
  have h5 : N'-N+N=N' := by omega
  nlinarith only [h4,congrArg (fun x:ℕ=>x*N'*L.choose r) h2,congrArg (fun x:ℕ=>x*N*L.choose r) h1,
    congrArg (fun x:ℕ=>x*L.choose (r+1)) h5,congrArg (fun x:ℕ=>x*L*L.choose r) h5]
theorem bracket_one_terminal (L r N : ℕ) (hL : L≤N) : bracket L r N≤N*L.choose r := by
  unfold bracket
  have h := choose_bound L r
  have he : N-L+L=N := by omega
  nlinarith only [h,congrArg (fun x:ℕ=>x*L.choose r) he]
theorem bracket_pascal (L r N : ℕ) (hr : 0<r) (hL : 0<L) (hN : L≤N) :
    bracket (L-1) (r-1) (N-1)+bracket (L-1) r (N-1)=bracket L r N := by
  have h1 : (r-1)+1=r := by omega
  have h2 : L-1+1=L := by omega
  have h3 : (N-1)-(L-1)=N-L := by omega
  have ha := Nat.choose_succ_succ (L-1) (r-1)
  have hb := Nat.choose_succ_succ (L-1) r
  change (L-1+1).choose (r-1+1)=(L-1).choose (r-1)+(L-1).choose (r-1+1) at ha
  change (L-1+1).choose (r+1)=(L-1).choose r+(L-1).choose (r+1) at hb
  rw [h2,h1] at ha
  rw [h2] at hb
  unfold bracket
  rw [h3,h1,ha,hb]
  ring
theorem erase_disjoint_tail (X : Finset α) (Xs : List (Finset α)) (a : α)
    (ha : a∈X) (hX : (X::Xs).Pairwise Disjoint) :
    (Xs.map (fun C=>C.erase a))=Xs := by
  have h := (List.pairwise_cons.1 hX).1
  calc
    _ = Xs.map id := by
      apply List.map_congr_left
      intro Y hY
      exact Finset.erase_eq_of_notMem (fun hy=>Finset.disjoint_left.1 (h Y hY) ha hy)
    _ = _ := List.map_id _
theorem deletion_disjoint (X : Finset α) (Xs : List (Finset α)) (a : α)
    (hX : (X::Xs).Pairwise Disjoint) : (X.erase a::Xs).Pairwise Disjoint := by
  obtain ⟨h1,h2⟩ := List.pairwise_cons.1 hX
  exact List.pairwise_cons.2 ⟨fun Y hY=>Disjoint.mono_left (Finset.erase_subset a X) (h1 Y hY),h2⟩
theorem deletion_order (X : Finset α) (Xs : List (Finset α)) (a : α)
    (hX : (X::Xs).Pairwise (fun A B=>A.card≤B.card)) :
    (X.erase a::Xs).Pairwise (fun A B=>A.card≤B.card) := by
  obtain ⟨h1,h2⟩ := List.pairwise_cons.1 hX
  exact List.pairwise_cons.2 ⟨fun Y hY=>(Finset.card_le_card (Finset.erase_subset a X)).trans (h1 Y hY),h2⟩
theorem terminal_count_aux (k L : ℕ) (Cs : List (Finset α)) (X : Finset α) (Xs : List (Finset α))
    (hr : Cs.length≤L) (hC : ∀ C∈Cs,L≤C.card) (hL : L≤X.card)
    (hX : (X::Xs).Pairwise Disjoint)
    (hord : (X::Xs).Pairwise (fun A B=>A.card≤B.card)) (hk : L+Xs.length≤k) :
    bracket L Cs.length X.card * sizes Xs ≤ (ranges (Cs++X::Xs)).card := by
  induction k using Nat.strong_induction_on generalizing L Cs X Xs with
  | h k ih =>
   by_cases hzero : Cs=[]
   · subst Cs
     simp only [List.length_nil,List.nil_append]
     rw [disjoint_terminal_count _ hX,sizes_cons]
     have he : bracket L 0 X.card=X.card := by unfold bracket; simp; omega
     rw [he]
   by_cases hbound : Cs.length=L
   · rw [hbound]
     have he : bracket L L X.card=X.card-L := by simp [bracket,Nat.choose_succ_self]
     rw [he]
     exact boundary_count Cs X Xs L hbound hC hX (List.pairwise_cons.1 hord).1 hL
   have hrlt : Cs.length<L := by omega
   have hrpos : 0<Cs.length := List.length_pos_iff.2 hzero
   have hLpos : 0<L := by omega
   by_cases hover : ∃ C∈Cs, ∃ a∈X,a∈C
   · obtain ⟨C,hCm,a,haX,haC⟩ := hover
     let Ds := Cs.erase C
     have hp : Cs.Perm (C::Ds) := List.perm_cons_erase hCm
     have hlen : Ds.length+1=Cs.length := by simpa using hp.length_eq.symm
     have hCs : ∀ D∈C::Ds,L≤D.card := fun D hD=>hC D (hp.mem_iff.2 hD)
     have hDs : ∀ D∈Ds,L≤D.card := fun D hD=>hCs D (List.mem_cons_of_mem _ hD)
     have heTail := erase_disjoint_tail X Xs a haX hX
     have heX : (X.erase a).card=X.card-1 := Finset.card_erase_of_mem haX
     have hL' : L-1≤(X.erase a).card := by omega
     have hX' := deletion_disjoint X Xs a hX
     have hord' := deletion_order X Xs a hord
     let E := Ds.map (fun D=>D.erase a)
     let F := (C::Ds).map (fun D=>D.erase a)
     have hE : ∀ D∈E,L-1≤D.card := list_erase_bound Ds a L hDs
     have hF : ∀ D∈F,L-1≤D.card := list_erase_bound (C::Ds) a L hCs
     have hElen : E.length=Cs.length-1 := by dsimp [E]; simp only [List.length_map]; omega
     have hFlen : F.length=Cs.length := by dsimp [F]; simp only [List.length_map]; omega
     have hEbound : E.length≤L-1 := by omega
     have hFbound : F.length≤L-1 := by omega
     have h1 := ih (L-1+Xs.length) (by omega) (L-1) E (X.erase a) Xs hEbound hE hL' hX' hord' (by omega)
     have h2 := ih (L-1+Xs.length) (by omega) (L-1) F (X.erase a) Xs hFbound hF hL' hX' hord' (by omega)
     rw [hElen,heX] at h1
     rw [hFlen,heX] at h2
     have hDC := deletion_contraction C (Ds++X::Xs) a haC
     simp only [List.map_append,List.map_cons,heTail] at hDC
     change (ranges (E++X.erase a::Xs)).card+(ranges (F++X.erase a::Xs)).card≤(ranges (C::(Ds++X::Xs))).card at hDC
     have hp' := hp.append_right (X::Xs)
     have hrange := ranges_perm _ _ hp'
     have hs := Nat.add_le_add h1 h2
     rw [← Nat.add_mul,bracket_pascal L Cs.length X.card hrpos hLpos hL] at hs
     rw [hrange]
     exact hs.trans hDC
   · have hdis : ∀ Y∈Cs,Disjoint X Y := by
       intro Y hY
       exact Finset.disjoint_left.2 (fun a haX haY=>hover ⟨Y,hY,a,haX,haY⟩)
     have hdis' : ∀ Y∈Cs++Xs,Disjoint X Y := by
       intro Y hY
       rcases List.mem_append.1 hY with hY|hY
       · exact hdis Y hY
       · exact (List.pairwise_cons.1 hX).1 Y hY
     have hp : (Cs++X::Xs).Perm (X::(Cs++Xs)) := by
       simpa only [List.append_assoc,List.singleton_append,List.cons_append] using (List.perm_append_singleton X Cs).append_right Xs
     rw [ranges_perm _ _ hp,disjoint_cons_count X (Cs++Xs) hdis']
     cases hXs : Xs with
     | nil =>
       simp only [List.append_nil,sizes,List.map_nil,List.prod_nil,Nat.mul_one]
       exact (bracket_one_terminal L Cs.length X.card hL).trans (Nat.mul_le_mul_left _ (no_terminal_count L Cs hr hC))
     | cons Y Ys =>
       have hord0 : (X::Y::Ys).Pairwise (fun A B : Finset α=>A.card≤B.card) := by rw [← hXs]; exact hord
       have hX0 : (X::Y::Ys).Pairwise Disjoint := by rw [← hXs]; exact hX
       have hXY := (List.pairwise_cons.1 hord0).1 Y List.mem_cons_self
       have hY := hL.trans hXY
       have hX' := (List.pairwise_cons.1 hX0).2
       have hord' := (List.pairwise_cons.1 hord0).2
       have hrec := ih (L+Ys.length) (by have hh := congrArg List.length hXs; simp at hh; omega) L Cs Y Ys hr hC hY hX' hord' (by have hh := congrArg List.length hXs; simp at hh; omega)
       rw [sizes_cons]
       calc
         _ = (Y.card*bracket L Cs.length X.card)*sizes Ys := by ring
         _ ≤ (X.card*bracket L Cs.length Y.card)*sizes Ys := Nat.mul_le_mul_right _ (bracket_remove L Cs.length X.card Y.card hL hXY)
         _ = X.card*(bracket L Cs.length Y.card*sizes Ys) := by ring
         _ ≤ _ := Nat.mul_le_mul_left _ hrec
theorem terminal_count (L : ℕ) (Cs : List (Finset α)) (X : Finset α) (Xs : List (Finset α))
    (hr : Cs.length≤L) (hC : ∀ C∈Cs,L≤C.card) (hL : L≤X.card)
    (hX : (X::Xs).Pairwise Disjoint) (hmin : ∀ Y∈Xs,X.card≤Y.card) :
    bracket L Cs.length X.card * sizes Xs ≤ (ranges (Cs++X::Xs)).card := by
  let le : Finset α→Finset α→Bool := fun A B=>decide (A.card≤B.card)
  let Ys := Xs.mergeSort le
  have hp : Ys.Perm Xs := List.mergeSort_perm Xs le
  have hord : Ys.Pairwise (fun A B=>A.card≤B.card) := by
    have hh := List.pairwise_mergeSort (le:=le)
      (fun A B C h1 h2=>by dsimp [le] at *; simpa using (of_decide_eq_true h1).trans (of_decide_eq_true h2))
      (fun A B=>by dsimp [le]; simp [le_total]) Xs
    exact hh.imp (fun h=>by simpa [le] using h)
  have hX' : (X::Ys).Pairwise Disjoint := (hp.cons X).pairwise_iff (fun h=>h.symm) |>.2 hX
  have hord' : (X::Ys).Pairwise (fun A B=>A.card≤B.card) :=
    List.pairwise_cons.2 ⟨fun Y hY=>hmin Y (hp.mem_iff.1 hY),hord⟩
  have hh := terminal_count_aux (L+Ys.length) L Cs X Ys hr hC hL hX' hord' le_rfl
  have hs : sizes Ys=sizes Xs := (hp.map Finset.card).prod_eq
  have hrange := ranges_perm _ _ ((hp.cons X).append_left Cs)
  rwa [hs,hrange] at hh
theorem replicate_ranges (r : ℕ) (Y : Finset α) :
    ranges (List.replicate r Y)=Y.powersetCard r := by
  induction r with
  | zero => ext S; simp [mem_ranges_nil]
  | succ r ih =>
    ext S
    rw [List.replicate_succ,mem_ranges_cons,ih,Finset.mem_powersetCard]
    constructor
    · rintro ⟨a,ha,T,hT,hn,rfl⟩
      obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.1 hT
      exact ⟨Finset.insert_subset ha hsub,by rw [Finset.card_insert_of_notMem hn,hcard]⟩
    · rintro ⟨hsub,hcard⟩
      have hpos : 0<S.card := by omega
      obtain ⟨a,ha⟩ := Finset.card_pos.1 hpos
      have ht : S.erase a∈Y.powersetCard r := Finset.mem_powersetCard.2 ⟨(Finset.erase_subset a S).trans hsub,by rw [Finset.card_erase_of_mem ha,hcard]; omega⟩
      exact ⟨a,hsub ha,S.erase a,ht,Finset.notMem_erase a S,(Finset.insert_erase ha).symm⟩
theorem identical_one_terminal (r : ℕ) (Y X : Finset α) (hY : Y⊆X) :
    (ranges (X::List.replicate r Y)).card=bracket Y.card r X.card := by
  let A := Y.powersetCard (r+1)
  let P := (X\Y).product (Y.powersetCard r)
  let F : α×Finset α→Finset α := fun p=>insert p.1 p.2
  let B := P.image F
  have hi : Set.InjOn F ↑P := by
    rintro ⟨a,S⟩ hp ⟨b,T⟩ hq he
    obtain ⟨ha,hS⟩ := Finset.mem_product.1 hp
    obtain ⟨hb,hT⟩ := Finset.mem_product.1 hq
    have han := (Finset.mem_sdiff.1 ha).2
    have hbn := (Finset.mem_sdiff.1 hb).2
    have hSY := (Finset.mem_powersetCard.1 hS).1
    have hTY := (Finset.mem_powersetCard.1 hT).1
    change insert a S=insert b T at he
    have hab : a=b := by
      have hh : a∈insert b T := he ▸ Finset.mem_insert_self _ _
      exact (Finset.mem_insert.1 hh).resolve_right (fun h=>han (hTY h))
    subst b
    have hST : S=T := by
      have hh := congrArg (fun U:Finset α=>U.erase a) he
      simpa [Finset.erase_insert (fun h=>han (hSY h)),Finset.erase_insert (fun h=>hbn (hTY h))] using hh
    exact Prod.ext rfl hST
  have hdis : Disjoint A B := by
    apply Finset.disjoint_left.2
    intro S hS hSB
    obtain ⟨⟨a,T⟩,hp,rfl⟩ := Finset.mem_image.1 hSB
    have ha := (Finset.mem_sdiff.1 (Finset.mem_product.1 hp).1).2
    exact ha ((Finset.mem_powersetCard.1 hS).1 (Finset.mem_insert_self _ _))
  have he : ranges (X::List.replicate r Y)=A∪B := by
    ext S
    rw [mem_ranges_cons,replicate_ranges]
    constructor
    · rintro ⟨a,ha,T,hT,hn,rfl⟩
      apply Finset.mem_union.2
      by_cases hay : a∈Y
      · left
        obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.1 hT
        exact Finset.mem_powersetCard.2 ⟨Finset.insert_subset hay hsub,by rw [Finset.card_insert_of_notMem hn,hcard]⟩
      · right
        exact Finset.mem_image.2 ⟨(a,T),Finset.mem_product.2 ⟨Finset.mem_sdiff.2 ⟨ha,hay⟩,hT⟩,rfl⟩
    · intro hS
      rcases Finset.mem_union.1 hS with hS|hS
      · obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.1 hS
        obtain ⟨a,ha⟩ := Finset.card_pos.1 (show 0<S.card by omega)
        refine ⟨a,hY (hsub ha),S.erase a,?_,Finset.notMem_erase a S,(Finset.insert_erase ha).symm⟩
        exact Finset.mem_powersetCard.2 ⟨(Finset.erase_subset a S).trans hsub,by rw [Finset.card_erase_of_mem ha,hcard]; omega⟩
      · obtain ⟨⟨a,T⟩,hp,rfl⟩ := Finset.mem_image.1 hS
        obtain ⟨ha,hT⟩ := Finset.mem_product.1 hp
        obtain ⟨haX,haY⟩ := Finset.mem_sdiff.1 ha
        exact ⟨a,haX,T,hT,fun ht=>haY ((Finset.mem_powersetCard.1 hT).1 ht),rfl⟩
  rw [he,Finset.card_union_of_disjoint hdis]
  dsimp [A,B]
  rw [Finset.card_image_iff.2 hi]
  dsimp [P]
  rw [Finset.card_product,Finset.card_powersetCard,Finset.card_powersetCard,Finset.card_sdiff_of_subset hY]
  rfl
theorem terminal_tail_factor (Cs Xs : List (Finset α))
    (hX : Xs.Pairwise Disjoint) (hcross : ∀ Y∈Xs,∀ C∈Cs,Disjoint Y C) :
    (ranges (Cs++Xs)).card=(ranges Cs).card*sizes Xs := by
  induction Xs with
  | nil => simp [sizes]
  | cons Y Ys ih =>
    obtain ⟨h1,h2⟩ := List.pairwise_cons.1 hX
    have hdis : ∀ T∈Cs++Ys,Disjoint Y T := by
      intro T hT
      rcases List.mem_append.1 hT with hT|hT
      · exact hcross Y List.mem_cons_self T hT
      · exact h1 T hT
    have hp : (Cs++Y::Ys).Perm (Y::(Cs++Ys)) := by
      simpa only [List.append_assoc,List.singleton_append,List.cons_append] using (List.perm_append_singleton Y Cs).append_right Ys
    rw [ranges_perm _ _ hp,disjoint_cons_count Y _ hdis,ih h2 (fun T hT=>hcross T (List.mem_cons_of_mem _ hT)),sizes_cons]
    ring
theorem sharp_identical (r : ℕ) (Y X : Finset α) (Xs : List (Finset α))
    (hY : Y⊆X) (hX : (X::Xs).Pairwise Disjoint) :
    (ranges (List.replicate r Y++X::Xs)).card=bracket Y.card r X.card*sizes Xs := by
  have hp : (List.replicate r Y++X::Xs).Perm ((X::List.replicate r Y)++Xs) := by
    simpa only [List.append_assoc,List.singleton_append,List.cons_append] using (List.perm_append_singleton X (List.replicate r Y)).append_right Xs
  rw [ranges_perm _ _ hp,terminal_tail_factor,identical_one_terminal r Y X hY]
  · exact (List.pairwise_cons.1 hX).2
  · intro Z hZ C hC
    have hZX := ((List.pairwise_cons.1 hX).1 Z hZ).symm
    rcases List.mem_cons.1 hC with rfl|hC
    · exact hZX
    · have he := List.eq_of_mem_replicate hC
      subst C
      exact Disjoint.mono_right hY hZX
theorem exact_minimum (L r : ℕ) (X : Finset α) (Xs : List (Finset α))
    (hr : r≤L) (hL : L≤X.card) (hX : (X::Xs).Pairwise Disjoint) (hmin : ∀ Y∈Xs,X.card≤Y.card) :
    (∀ Cs : List (Finset α), Cs.length=r → (∀ C∈Cs,L≤C.card) →
      bracket L r X.card*sizes Xs≤(ranges (Cs++X::Xs)).card) ∧
    ∃ Cs : List (Finset α), Cs.length=r ∧ (∀ C∈Cs,L≤C.card) ∧
      (ranges (Cs++X::Xs)).card=bracket L r X.card*sizes Xs := by
  constructor
  · intro Cs hlen hC
    have hh := terminal_count L Cs X Xs (by omega) hC hL hX hmin
    rwa [hlen] at hh
  · obtain ⟨Y,hY,hcard⟩ := Finset.exists_subset_card_eq hL
    refine ⟨List.replicate r Y,List.length_replicate,?_,?_⟩
    · intro C hC
      rw [List.eq_of_mem_replicate hC,hcard]
    · rw [sharp_identical r Y X Xs hY hX,hcard]
theorem identical_zero_terminal (r : ℕ) (Y : Finset α) :
    (ranges (List.replicate r Y)).card=Y.card.choose r := by rw [replicate_ranges,Finset.card_powersetCard]
def extendable (Cs Xs Bs : List (Finset α)) : Prop :=
  ∃ S∈ranges (Cs++Xs), ∀ Y∈Bs, ¬ Y⊆S
theorem extend_below_ranges (Cs Xs Bs : List (Finset α)) (k : ℕ)
    (hcore : Cs.length+Xs.length=k) (hBs : ∀ Y∈Bs,Y.card=k)
    (hcount : Bs.length<(ranges (Cs++Xs)).card) : extendable Cs Xs Bs := by
  classical
  unfold extendable
  by_contra! h
  have hsub : ranges (Cs++Xs) ⊆ Bs.toFinset := by
    intro S hS
    have hs := ranges_card (Cs++Xs) S hS
    rw [List.length_append,hcore] at hs
    obtain ⟨Y,hY,hsub⟩ := h S hS
    have he : Y=S := Finset.eq_of_subset_of_card_le hsub (by rw [hs,hBs Y hY])
    exact List.mem_toFinset.2 (he ▸ hY)
  have hh := (Finset.card_le_card hsub).trans (List.toFinset_card_le Bs)
  omega
omit [DecidableEq α] in
theorem uniform_sizes (Xs : List (Finset α)) (k : ℕ) (hXs : ∀ Y∈Xs,Y.card=k) :
    sizes Xs=k^Xs.length := by
  induction Xs with
  | nil => simp [sizes]
  | cons Y Ys ih =>
    rw [sizes_cons,hXs Y List.mem_cons_self]
    rw [ih (by intro T hT; exact hXs T (List.mem_cons_of_mem _ hT))]
    simp [pow_succ,Nat.mul_comm]
theorem disjoint_core_lower (r m k : ℕ) (Cs : List (Finset α)) (X : Finset α) (Xs Bs : List (Finset α))
    (hr : Cs.length=r) (hm : Xs.length=m) (hk : k=r+m+1)
    (hC : ∀ C∈Cs,C.card=k) (hX : X.card=k) (hXs : ∀ Y∈Xs,Y.card=k)
    (hd : (X::Xs).Pairwise Disjoint) (hb : Bs.length < k.choose (r+1)*k^m)
    (hBs : ∀ Y∈Bs,Y.card=k) :
    extendable Cs (X::Xs) Bs := by
  have hsizes := uniform_sizes Xs k hXs
  have hh := terminal_count k Cs X Xs (by omega) (fun C h=>by rw [hC C h]) (by omega) hd (fun Y h=>by rw [hX,hXs Y h])
  rw [hr,hX,hsizes,hm] at hh
  simp [bracket] at hh
  apply extend_below_ranges Cs (X::Xs) Bs k (by simp; omega) hBs
  exact hb.trans_le hh
theorem block_all_ranges (Cs Xs : List (Finset α)) (k b : ℕ)
    (hcore : Cs.length+Xs.length=k) (hpos : 0<(ranges (Cs++Xs)).card)
    (hb : (ranges (Cs++Xs)).card≤b) :
    ∃ Bs : List (Finset α), Bs.length=b ∧ (∀ Y∈Bs,Y.card=k) ∧ ¬ extendable Cs Xs Bs := by
  classical
  let A := ranges (Cs++Xs)
  obtain ⟨T,hT⟩ := Finset.card_pos.1 hpos
  change A.card≤b at hb
  let Bs := A.toList++List.replicate (b-A.card) T
  have hlen : Bs.length=b := by dsimp [Bs]; rw [List.length_append,Finset.length_toList,List.length_replicate]; omega
  refine ⟨Bs,hlen,?_,?_⟩
  · intro Y hY
    have hYA : Y∈A := by
      rcases List.mem_append.1 hY with hY|hY
      · exact Finset.mem_toList.1 hY
      · rw [List.eq_of_mem_replicate hY]; exact hT
    have hh := ranges_card (Cs++Xs) Y hYA
    rwa [List.length_append,hcore] at hh
  · rintro ⟨S,hS,hblock⟩
    have hSB : S∈Bs := List.mem_append_left _ (Finset.mem_toList.2 hS)
    exact (hblock S hSB) Finset.Subset.rfl
theorem disjoint_core_sharp (r m k b : ℕ) (X : Finset α) (Xs : List (Finset α))
    (hm : Xs.length=m) (hk : k=r+m+1) (hX : X.card=k)
    (hXs : ∀ Y∈Xs,Y.card=k) (hd : (X::Xs).Pairwise Disjoint)
    (hb : k.choose (r+1)*k^m≤b) :
    ∃ Cs Bs : List (Finset α), Cs.length=r ∧ Bs.length=b ∧
      (∀ C∈Cs,C.card=k) ∧ (∀ Y∈Bs,Y.card=k) ∧ ¬extendable Cs (X::Xs) Bs := by
  let Cs := List.replicate r X
  have hc : Cs.length=r := List.length_replicate
  have hC : ∀ C∈Cs,C.card=k := fun C h=>by rw [List.eq_of_mem_replicate h,hX]
  have hsizes := uniform_sizes Xs k hXs
  have hcount : (ranges (Cs++X::Xs)).card=k.choose (r+1)*k^m := by
    rw [sharp_identical r X X Xs Finset.Subset.rfl hd,hX,hsizes,hm]
    simp [bracket]
  have hpos : 0<(ranges (Cs++X::Xs)).card := by
    rw [hcount]
    exact Nat.mul_pos (Nat.choose_pos (by omega)) (pow_pos (by omega) _)
  obtain ⟨Bs,hBs,hB,hno⟩ := block_all_ranges Cs (X::Xs) k b (by simp [hc,hm]; omega) hpos (by rw [hcount]; exact hb)
  exact ⟨Cs,Bs,hc,hBs,hC,hB,hno⟩
end CanoSDR

#print axioms CanoSDR.mem_ranges_nil
#print axioms CanoSDR.mem_ranges_cons
#print axioms CanoSDR.ranges_card
#print axioms CanoSDR.ranges_subset_union
#print axioms CanoSDR.ranges_mono
#print axioms CanoSDR.ranges_perm
#print axioms CanoSDR.erase_ranges
#print axioms CanoSDR.deletion_contraction
#print axioms CanoSDR.append_ranges
#print axioms CanoSDR.ranges_nonempty
#print axioms CanoSDR.list_erase_bound
#print axioms CanoSDR.no_terminal_count
#print axioms CanoSDR.disjoint_range
#print axioms CanoSDR.disjoint_cons_count
#print axioms CanoSDR.sizes_cons
#print axioms CanoSDR.disjoint_terminal_count
#print axioms CanoSDR.restrict_terminals
#print axioms CanoSDR.fixed_clique_lower
#print axioms CanoSDR.losses_le_card
#print axioms CanoSDR.product_loss
#print axioms CanoSDR.boundary_count
#print axioms CanoSDR.choose_bound
#print axioms CanoSDR.bracket_remove
#print axioms CanoSDR.bracket_one_terminal
#print axioms CanoSDR.bracket_pascal
#print axioms CanoSDR.erase_disjoint_tail
#print axioms CanoSDR.deletion_disjoint
#print axioms CanoSDR.deletion_order
#print axioms CanoSDR.terminal_count_aux
#print axioms CanoSDR.terminal_count
#print axioms CanoSDR.replicate_ranges
#print axioms CanoSDR.identical_one_terminal
#print axioms CanoSDR.terminal_tail_factor
#print axioms CanoSDR.sharp_identical
#print axioms CanoSDR.exact_minimum
#print axioms CanoSDR.identical_zero_terminal
#print axioms CanoSDR.extend_below_ranges
#print axioms CanoSDR.uniform_sizes
#print axioms CanoSDR.disjoint_core_lower
#print axioms CanoSDR.block_all_ranges
#print axioms CanoSDR.disjoint_core_sharp
