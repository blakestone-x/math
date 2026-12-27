import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic
namespace PairStarRank

variable {V : Type*} [DecidableEq V]
abbrev Edge (V : Type*) := Finset V

def edge (u v : V) : Edge V := {u,v}
def star (u : V) (A : Finset V) : Finset (Edge V) := A.image (edge u)
def treeEdges (u v : V) (A B : Finset V) : Finset (Edge V) := star u A ∪ star v B

def Neighbors (u v : V) (A : Finset V) : Prop := u ∉ A ∧ v ∉ A

theorem edge_comm (u v : V) : edge u v = edge v u := by ext x; simp [edge,or_comm]

theorem no_center_collision (u v x y : V) (huv : u ≠ v)
    (hy : y ≠ u) : edge u x ≠ edge v y := by
  intro h
  have hm : u ∈ edge v y := h ▸ (by simp [edge] : u ∈ edge u x)
  simp [edge,huv,Ne.symm hy] at hm

theorem star_card (u : V) (A : Finset V) (h : u ∉ A) : (star u A).card = A.card := by
  apply Finset.card_image_of_injOn
  intro x hx y hy he
  have hm : x ∈ edge u y := he ▸ (by simp [edge] : x ∈ edge u x)
  have hn : x ≠ u := fun hh => h (hh ▸ hx)
  simpa [edge,hn] using hm

theorem stars_disjoint (u v : V) (A B : Finset V) (huv : u ≠ v)
    (_hA : Neighbors u v A) (hB : Neighbors u v B) :
    Disjoint (star u A) (star v B) := by
  apply Finset.disjoint_left.mpr
  intro e he hf
  obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp he
  obtain ⟨y,hy,heq⟩ := Finset.mem_image.mp hf
  exact no_center_collision u v x y huv (fun h => hB.1 (h ▸ hy)) heq.symm

theorem tree_card (u v : V) (A B : Finset V) (huv : u ≠ v)
    (hA : Neighbors u v A) (hB : Neighbors u v B) :
    (treeEdges u v A B).card = A.card+B.card := by
  rw [treeEdges,Finset.card_union_of_disjoint (stars_disjoint u v A B huv hA hB),
    star_card u A hA.1,star_card v B hB.2]

structure Rank (V : Type*) [DecidableEq V] where
  r : Finset (Edge V) → ℕ
  mono : ∀ {S T}, S ⊆ T → r S ≤ r T
  submod : ∀ S T, r (S ∪ T) + r (S ∩ T) ≤ r S + r T

def Circuit (R : Rank V) (C : Finset (Edge V)) : Prop :=
  R.r C + 1 = C.card ∧ ∀ e ∈ C, R.r (C.erase e) = R.r C

def OverlapCircuits (R : Rank V) (t s : ℕ) : Prop :=
  ∀ u v A B, u ≠ v → Neighbors u v A → Neighbors u v B →
    A.card=t → B.card=t → (A∩B).card=s → Circuit R (treeEdges u v A B)

theorem circuit_closes (R : Rank V) {S C : Finset (Edge V)} {e : Edge V}
    (hc : Circuit R C) (he : e ∈ C) (hs : C.erase e ⊆ S) :
    R.r (insert e S) = R.r S := by
  have hI : C.erase e ⊆ S ∩ C := by
    intro x hx
    exact Finset.mem_inter.mpr ⟨hs hx,Finset.mem_of_mem_erase hx⟩
  have hr := R.mono hI
  rw [hc.2 e he] at hr
  have hsub := R.submod S C
  have hU : insert e S ⊆ S ∪ C := by
    intro x hx
    rcases Finset.mem_insert.mp hx with rfl|hx
    · exact Finset.mem_union_right _ he
    · exact Finset.mem_union_left _ hx
  have hle := R.mono hU
  have hge := R.mono (Finset.subset_insert e S)
  omega

theorem closure_all (R : Rank V) (S F : Finset (Edge V))
    (hSF : S ⊆ F) (h : ∀ e ∈ F, R.r (insert e S) = R.r S) :
    R.r F = R.r S := by
  have haux : ∀ T : Finset (Edge V), T ⊆ F → R.r (S∪T) = R.r S := by
    intro T
    induction T using Finset.induction_on with
    | empty => simp
    | @insert e T he ih =>
      intro hT
      have hmem : e ∈ F := hT (Finset.mem_insert_self _ _)
      have hsub : T ⊆ F := (Finset.subset_insert _ _).trans hT
      have hr := ih hsub
      have hs := h e hmem
      have hI : S ⊆ (S∪T)∩insert e S := by
        intro x hx
        exact Finset.mem_inter.mpr ⟨Finset.mem_union_left _ hx,Finset.mem_insert_of_mem hx⟩
      have hge := R.mono hI
      have hsubmod := R.submod (S∪T) (insert e S)
      rw [hr,hs] at hsubmod
      have heq : (S∪T)∪insert e S = S∪insert e T := by ext x; simp; tauto
      rw [heq] at hsubmod
      have hmono := R.mono (Finset.subset_union_left (s₁ := S) (s₂ := insert e T))
      omega
  simpa [Finset.union_eq_right.mpr hSF] using haux F (Finset.Subset.refl _)

theorem replacement_overlap (A B : Finset V) (t s : ℕ)
    (ha : A.card=t) (hi : (A∩B).card=s) (hs : 0<s) (hst : s<t)
    {x : V} (hx : x ∉ A) :
    ∃ z ∈ A, (insert x (A.erase z)).card = t ∧
      ((insert x (A.erase z))∩B).card = s := by
  by_cases hxB : x ∈ B
  · have hn : (A∩B).Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨z,hz⟩ := hn
    have hzA := (Finset.mem_inter.mp hz).1
    have hzB := (Finset.mem_inter.mp hz).2
    have hnx : x ∉ A.erase z := fun hh => hx (Finset.mem_of_mem_erase hh)
    have hxI : x ∉ (A∩B).erase z := by
      intro hh
      exact hx (Finset.mem_inter.mp (Finset.mem_of_mem_erase hh)).1
    refine ⟨z,hzA,?_ ,?_⟩
    · rw [Finset.card_insert_of_notMem hnx,Finset.card_erase_of_mem hzA,ha]
      omega
    · have he : insert x (A.erase z) ∩ B = insert x ((A∩B).erase z) := by
        ext w
        simp [hxB]
      rw [he,Finset.card_insert_of_notMem hxI,Finset.card_erase_of_mem hz,hi]
      omega
  · have hn : (A\B).Nonempty := by
      apply Finset.card_pos.mp
      have hh := Finset.card_sdiff_add_card_inter A B
      omega
    obtain ⟨z,hz⟩ := hn
    have hzA := (Finset.mem_sdiff.mp hz).1
    have hzB := (Finset.mem_sdiff.mp hz).2
    have hnx : x ∉ A.erase z := fun hh => hx (Finset.mem_of_mem_erase hh)
    refine ⟨z,hzA,?_ ,?_⟩
    · rw [Finset.card_insert_of_notMem hnx,Finset.card_erase_of_mem hzA,ha]
      omega
    · have he : insert x (A.erase z) ∩ B = A∩B := by
        ext w
        simp
        aesop
      rw [he,hi]

theorem replacement_closure (R : Rank V) (t s : ℕ) (H : OverlapCircuits R t s)
    (hs : 0<s) (hst : s<t) (u v : V) (A B : Finset V)
    (huv : u ≠ v) (hA : Neighbors u v A) (hB : Neighbors u v B)
    (ha : A.card=t) (hb : B.card=t) (hi : (A∩B).card=s)
    (x : V) (hxu : x ≠ u) (hxv : x ≠ v) :
    R.r (insert (edge u x) (treeEdges u v A B)) = R.r (treeEdges u v A B) := by
  by_cases hx : x ∈ A
  · have he : edge u x ∈ treeEdges u v A B := Finset.mem_union_left _ (Finset.mem_image_of_mem _ hx)
    rw [Finset.insert_eq_of_mem he]
  · obtain ⟨z,hz,ha',hi'⟩ := replacement_overlap A B t s ha hi hs hst hx
    let A' := insert x (A.erase z)
    have hA' : Neighbors u v A' := by
      rcases hA with ⟨hAu,hAv⟩
      simp [Neighbors,A',Ne.symm hxu,Ne.symm hxv,hAu,hAv]
    have hc := H u v A' B huv hA' hB ha' hb hi'
    have he : edge u x ∈ treeEdges u v A' B :=
      Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_insert_self _ _))
    apply circuit_closes R hc he
    intro e' he'
    obtain ⟨hne,he'mem⟩ := Finset.mem_erase.mp he'
    rcases Finset.mem_union.mp he'mem with h|h
    · obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp h
      rcases Finset.mem_insert.mp hw with rfl|hw
      · exact (hne rfl).elim
      · exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_of_mem_erase hw))
    · exact Finset.mem_union_right _ h

variable [Fintype V]

def others (u v : V) : Finset V := (Finset.univ.erase u).erase v
def pairStar (u v : V) : Finset (Edge V) := treeEdges u v (others u v) (others u v)
noncomputable def completeEdges : Finset (Edge V) := Finset.univ.powersetCard 2

theorem mem_others (u v x : V) : x ∈ others u v ↔ x ≠ u ∧ x ≠ v := by
  simp [others,and_comm]

theorem card_others (u v : V) (h : u ≠ v) : (others u v).card = Fintype.card V - 2 := by
  rw [others,Finset.card_erase_of_mem (by simp [Ne.symm h]),Finset.card_erase_of_mem (Finset.mem_univ _)]
  simp only [Finset.card_univ]
  omega

theorem exists_overlap (t s : ℕ) (hs : s≤t) (hn : 2*t-s ≤ Fintype.card V-2)
    (u v : V) (huv : u ≠ v) :
    ∃ A B : Finset V, A⊆others u v ∧ B⊆others u v ∧ A.card=t ∧ B.card=t ∧ (A∩B).card=s := by
  let W := others u v
  have hW : 2*t-s ≤ W.card := by simpa [W,card_others u v huv] using hn
  obtain ⟨A,hAW,hA⟩ := Finset.exists_subset_card_eq (show t ≤ W.card by omega)
  obtain ⟨P,hPA,hP⟩ := Finset.exists_subset_card_eq (show s ≤ A.card by omega)
  have hdiff := Finset.card_sdiff_of_subset hAW
  obtain ⟨Q,hQ,hQc⟩ := Finset.exists_subset_card_eq (show t-s ≤ (W\A).card by omega)
  have hd : Disjoint P Q := by
    refine Finset.disjoint_left.mpr ?_
    intro x hx hy
    exact (Finset.mem_sdiff.mp (hQ hy)).2 (hPA hx)
  let B := P ∪ Q
  have hBW : B⊆W := Finset.union_subset (hPA.trans hAW) (hQ.trans Finset.sdiff_subset)
  have hB : B.card=t := by change (P ∪ Q).card=t; rw [Finset.card_union_of_disjoint hd,hP,hQc]; omega
  have hI : A∩B=P := by
    ext x
    have hQ' : x ∈ Q → x ∉ A := fun hx => (Finset.mem_sdiff.mp (hQ hx)).2
    have hP' : x ∈ P → x ∈ A := fun hx => hPA hx
    simp [B]
    tauto
  exact ⟨A,B,hAW,hBW,hA,hB,by rw [hI,hP]⟩

theorem pair_star_rank (R : Rank V) (t s : ℕ) (H : OverlapCircuits R t s)
    (hs : 0<s) (hst : s<t) (hn : 2*t-s ≤ Fintype.card V-2)
    (u v : V) (huv : u ≠ v) : R.r (pairStar u v) = 2*t-1 := by
  obtain ⟨A,B,hAW,hBW,ha,hb,hi⟩ := exists_overlap t s hst.le hn u v huv
  have hA : Neighbors u v A := ⟨fun h => (mem_others u v u).mp (hAW h) |>.1 rfl,
    fun h => (mem_others u v v).mp (hAW h) |>.2 rfl⟩
  have hB : Neighbors u v B := ⟨fun h => (mem_others u v u).mp (hBW h) |>.1 rfl,
    fun h => (mem_others u v v).mp (hBW h) |>.2 rfl⟩
  have hc := H u v A B huv hA hB ha hb hi
  have hcard := tree_card u v A B huv hA hB
  rw [ha,hb] at hcard
  have hsub : treeEdges u v A B ⊆ pairStar u v := by
    exact Finset.union_subset_union (Finset.image_subset_image hAW) (Finset.image_subset_image hBW)
  have hcl := closure_all R (treeEdges u v A B) (pairStar u v) hsub
  have hh : ∀ e ∈ pairStar u v, R.r (insert e (treeEdges u v A B)) = R.r (treeEdges u v A B) := by
    intro e he
    rcases Finset.mem_union.mp he with h|h
    · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp h
      have hn' := (mem_others u v x).mp hx
      exact replacement_closure R t s H hs hst u v A B huv hA hB ha hb hi x hn'.1 hn'.2
    · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp h
      have hn' := (mem_others u v x).mp hx
      have hi' : (B∩A).card=s := by rwa [Finset.inter_comm]
      have h' := replacement_closure R t s H hs hst v u B A huv.symm
        ⟨hB.2,hB.1⟩ ⟨hA.2,hA.1⟩ hb ha hi' x hn'.2 hn'.1
      simpa only [treeEdges,Finset.union_comm] using h'
  rw [hcl hh]
  have hcr := hc.1
  rw [hcard] at hcr
  omega

theorem edge_complete (u v : V) (h : u ≠ v) : edge u v ∈ completeEdges := by
  simp [completeEdges,edge,Finset.card_insert_of_notMem,h]

theorem pair_star_subset (u v : V) : pairStar u v ⊆ completeEdges := by
  intro e he
  rcases Finset.mem_union.mp he with h|h
  · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp h
    exact edge_complete u x ((mem_others u v x).mp hx).1.symm
  · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp h
    exact edge_complete v x ((mem_others u v x).mp hx).2.symm

def commonEdges (u v w : V) : Finset (Edge V) :=
  insert (edge v w) (star u ((others u v).erase w))

theorem common_card (u v w : V) (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w)
    (hn : 3 ≤ Fintype.card V) : (commonEdges u v w).card = Fintype.card V-2 := by
  have hmem : w ∈ others u v := (mem_others u v w).mpr ⟨huw.symm,hvw.symm⟩
  have hu : u ∉ (others u v).erase w := by simp [others]
  have hnot : edge v w ∉ star u ((others u v).erase w) := by
    intro he
    obtain ⟨x,hx,heq⟩ := Finset.mem_image.mp he
    exact no_center_collision u v x w huv huw.symm heq
  rw [commonEdges,Finset.card_insert_of_notMem hnot,star_card _ _ hu,
    Finset.card_erase_of_mem hmem,card_others u v huv]
  omega

theorem common_subset (u v w : V) (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w) :
    commonEdges u v w ⊆ pairStar u v ∩ pairStar u w := by
  intro e he
  rcases Finset.mem_insert.mp he with rfl|he
  · apply Finset.mem_inter.mpr
    constructor
    · exact Finset.mem_union_right _ (Finset.mem_image_of_mem _
        ((mem_others u v w).mpr ⟨huw.symm,hvw.symm⟩))
    · rw [edge_comm v w]
      exact Finset.mem_union_right _ (Finset.mem_image_of_mem _
        ((mem_others u w v).mpr ⟨huv.symm,hvw⟩))
  · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp he
    have hh := Finset.mem_erase.mp hx
    have hh' := (mem_others u v x).mp hh.2
    exact Finset.mem_inter.mpr ⟨
      Finset.mem_union_left _ (Finset.mem_image_of_mem _ hh.2),
      Finset.mem_union_left _ (Finset.mem_image_of_mem _
        ((mem_others u w x).mpr ⟨hh'.1,hh.1⟩))⟩

theorem every_edge_in_some_pair (u : V) (hn : 3 ≤ Fintype.card V)
    (e : Edge V) (he : e ∈ completeEdges) :
    ∃ v : V, v ≠ u ∧ e ∈ pairStar u v := by
  have hcard := (Finset.mem_powersetCard.mp he).2
  obtain ⟨x,y,hxy,rfl⟩ := Finset.card_eq_two.mp hcard
  change ∃ v, v ≠ u ∧ edge x y ∈ pairStar u v
  by_cases hxu : x = u
  · subst x
    have hnon : (others u y).Nonempty := by
      apply Finset.card_pos.mp
      rw [card_others u y hxy]
      omega
    obtain ⟨v,hv⟩ := hnon
    have hh := (mem_others u y v).mp hv
    exact ⟨v,hh.1,Finset.mem_union_left _ (Finset.mem_image_of_mem _
      ((mem_others u v y).mpr ⟨hxy.symm,hh.2.symm⟩))⟩
  · by_cases hyu : y = u
    · subst y
      have hnon : (others u x).Nonempty := by
        apply Finset.card_pos.mp
        rw [card_others u x (Ne.symm hxu)]
        omega
      obtain ⟨v,hv⟩ := hnon
      have hh := (mem_others u x v).mp hv
      rw [edge_comm]
      exact ⟨v,hh.1,Finset.mem_union_left _ (Finset.mem_image_of_mem _
        ((mem_others u v x).mpr ⟨hxu,hh.2.symm⟩))⟩
    · exact ⟨x,hxu,Finset.mem_union_right _ (Finset.mem_image_of_mem _
        ((mem_others u x y).mpr ⟨hyu,hxy.symm⟩))⟩

def DominatesUniform (R : Rank V) (k : ℕ) : Prop :=
  ∀ F ⊆ completeEdges, min k F.card ≤ R.r F

theorem pair_union_rank (R : Rank V) (t s : ℕ) (H : OverlapCircuits R t s)
    (hs : 0<s) (hst : s<t) (hn : 2*t+1 ≤ Fintype.card V)
    (hU : DominatesUniform R (2*t-1))
    (u v w : V) (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w) :
    R.r (pairStar u v ∪ pairStar u w) = 2*t-1 := by
  have hN : 2*t-s ≤ Fintype.card V-2 := by omega
  have h1 := pair_star_rank R t s H hs hst hN u v huv
  have h2 := pair_star_rank R t s H hs hst hN u w huw
  have hI := common_subset u v w huv huw hvw
  have hC := common_card u v w huv huw hvw (by omega)
  have hsub : commonEdges u v w ⊆ completeEdges := by
    exact hI.trans (Finset.inter_subset_left.trans (pair_star_subset u v))
  have hCR := hU _ hsub
  rw [hC,min_eq_left (by omega)] at hCR
  have hRI := R.mono hI
  have hsm := R.submod (pairStar u v) (pairStar u w)
  have hmono := R.mono (Finset.subset_union_left : pairStar u v ⊆ pairStar u v∪pairStar u w)
  omega

theorem uniform_maximal_rank (R : Rank V) (t s : ℕ) (H : OverlapCircuits R t s)
    (hs : 0<s) (hst : s<t) (hn : 2*t+1 ≤ Fintype.card V)
    (hU : DominatesUniform R (2*t-1)) :
    R.r completeEdges = 2*t-1 := by
  have hpos : 0 < Fintype.card V := by omega
  letI : Nonempty V := Fintype.card_pos_iff.mp hpos
  let u : V := Classical.choice inferInstance
  have hv : (Finset.univ.erase u).Nonempty := by
    apply Finset.card_pos.mp
    rw [Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ]
    omega
  obtain ⟨v,hv⟩ := hv
  have huv : u ≠ v := (Finset.mem_erase.mp hv).1.symm
  have hN : 2*t-s ≤ Fintype.card V-2 := by omega
  have hr := pair_star_rank R t s H hs hst hN u v huv
  have hsub := pair_star_subset u v
  have hcl : ∀ e ∈ completeEdges, R.r (insert e (pairStar u v)) = R.r (pairStar u v) := by
    intro e he
    obtain ⟨w,hwu,hw⟩ := every_edge_in_some_pair u (by omega) e he
    by_cases hvw : v=w
    · subst w
      rw [Finset.insert_eq_of_mem hw]
    · have hR := pair_union_rank R t s H hs hst hn hU u v w huv hwu.symm hvw
      have hS : insert e (pairStar u v) ⊆ pairStar u v∪pairStar u w := by
        intro f hf
        rcases Finset.mem_insert.mp hf with rfl|hf
        · exact Finset.mem_union_right _ hw
        · exact Finset.mem_union_left _ hf
      have hle := R.mono hS
      have hge := R.mono (Finset.subset_insert e (pairStar u v))
      omega
  rw [closure_all R _ _ hsub hcl,hr]

theorem no_common_upper (R : Rank V) (t s : ℕ) (H : OverlapCircuits R t s)
    (hs : 0<s) (hst : s<t) (ht : 3≤t) (hn : 2*t+1 ≤ Fintype.card V)
    (hU : DominatesUniform R (2*t-1))
    (hlarge : 3*t-3 ≤ R.r completeEdges) : False := by
  have hh := uniform_maximal_rank R t s H hs hst hn hU
  omega

def uniformRank (k : ℕ) : Rank V where
  r F := min k F.card
  mono := by intro S T h; have hh := Finset.card_le_card h; omega
  submod := by
    intro S T
    have hcard := Finset.card_union_add_card_inter S T
    have hI1 := Finset.card_le_card (Finset.inter_subset_left : S∩T ⊆ S)
    have hI2 := Finset.card_le_card (Finset.inter_subset_right : S∩T ⊆ T)
    have hU1 := Finset.card_le_card (Finset.subset_union_left : S ⊆ S∪T)
    have hU2 := Finset.card_le_card (Finset.subset_union_right : T ⊆ S∪T)
    omega

omit [Fintype V] in
theorem uniform_is_overlap (t s : ℕ) (ht : 1≤t) : OverlapCircuits (uniformRank (2*t-1) : Rank V) t s := by
  intro u v A B huv hA hB ha hb hi
  have hcard := tree_card u v A B huv hA hB
  rw [ha,hb] at hcard
  constructor
  · change min (2*t-1) (treeEdges u v A B).card+1=(treeEdges u v A B).card
    omega
  · intro e he
    change min (2*t-1) ((treeEdges u v A B).erase e).card =
      min (2*t-1) (treeEdges u v A B).card
    rw [Finset.card_erase_of_mem he]
    omega

theorem uniform_maximal (R : Rank V) (t s : ℕ) (H : OverlapCircuits R t s)
    (hs : 0<s) (hst : s<t) (hn : 2*t+1 ≤ Fintype.card V)
    (hU : DominatesUniform R (2*t-1))
    (hbound : ∀ F, R.r F ≤ F.card)
    (F : Finset (Edge V)) (hF : F ⊆ completeEdges) :
    R.r F = (uniformRank (2*t-1) : Rank V).r F := by
  have hr := uniform_maximal_rank R t s H hs hst hn hU
  have hlow := hU F hF
  have hhigh := R.mono hF
  have hhigh' := hbound F
  change R.r F = min (2*t-1) F.card
  omega

end PairStarRank

#print axioms PairStarRank.Edge
#print axioms PairStarRank.edge
#print axioms PairStarRank.star
#print axioms PairStarRank.treeEdges
#print axioms PairStarRank.Neighbors
#print axioms PairStarRank.edge_comm
#print axioms PairStarRank.no_center_collision
#print axioms PairStarRank.star_card
#print axioms PairStarRank.stars_disjoint
#print axioms PairStarRank.tree_card
#print axioms PairStarRank.Rank
#print axioms PairStarRank.Circuit
#print axioms PairStarRank.OverlapCircuits
#print axioms PairStarRank.circuit_closes
#print axioms PairStarRank.closure_all
#print axioms PairStarRank.replacement_overlap
#print axioms PairStarRank.replacement_closure
#print axioms PairStarRank.others
#print axioms PairStarRank.pairStar
#print axioms PairStarRank.completeEdges
#print axioms PairStarRank.mem_others
#print axioms PairStarRank.card_others
#print axioms PairStarRank.exists_overlap
#print axioms PairStarRank.pair_star_rank
#print axioms PairStarRank.edge_complete
#print axioms PairStarRank.pair_star_subset
#print axioms PairStarRank.commonEdges
#print axioms PairStarRank.common_card
#print axioms PairStarRank.common_subset
#print axioms PairStarRank.every_edge_in_some_pair
#print axioms PairStarRank.DominatesUniform
#print axioms PairStarRank.pair_union_rank
#print axioms PairStarRank.uniform_maximal_rank
#print axioms PairStarRank.no_common_upper
#print axioms PairStarRank.uniformRank
#print axioms PairStarRank.uniform_is_overlap
#print axioms PairStarRank.uniform_maximal
