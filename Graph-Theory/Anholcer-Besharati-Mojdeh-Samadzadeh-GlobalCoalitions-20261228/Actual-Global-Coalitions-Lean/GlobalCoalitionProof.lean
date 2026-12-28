import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Sort
import Mathlib.Tactic

open scoped BigOperators Sym2
namespace GlobalCoalition
variable {V P B I J : Type*}

def cluster (part : V → P) : SimpleGraph V where
  Adj v w := v ≠ w ∧ part v=part w
  symm := fun {_ _} h=>⟨h.1.symm,h.2.symm⟩
  loopless := ⟨fun _ h=>h.1 rfl⟩

def dominates (G : SimpleGraph V) (A : Set V) : Prop :=
  ∀ v, v∈A ∨ ∃ w∈A,G.Adj v w

def globalDominates (G : SimpleGraph V) (A : Set V) : Prop :=
  dominates G A ∧ dominates Gᶜ A

def block (label : V → B) (b : B) : Set V := {v | label v=b}

def partner (G : SimpleGraph V) (label : V → B) (b c : B) : Prop :=
  b≠c ∧ ¬globalDominates G (block label b) ∧ ¬globalDominates G (block label c) ∧
    globalDominates G (block label b ∪ block label c)

def validPartition (G : SimpleGraph V) (label : V → B) : Prop :=
  Function.Surjective label ∧ ∀ b,∃ c,partner G label b c

def coalitionGraph (G : SimpleGraph V) (label : V → B) : SimpleGraph B where
  Adj := partner G label
  symm := by
    intro b c h
    exact ⟨h.1.symm,h.2.2.1,h.2.1,by simpa [Set.union_comm] using h.2.2.2⟩
  loopless := ⟨fun _ h=>h.1 rfl⟩

theorem cluster_dom_iff (part : V → P) (hs : Function.Surjective part) (A : Set V) :
    dominates (cluster part) A ↔ ∀ p,∃ v∈A,part v=p := by
  constructor
  · intro h p
    obtain ⟨v,hv⟩:=hs p
    rcases h v with h | ⟨w,hw,hvw⟩
    · exact ⟨v,h,hv⟩
    · exact ⟨w,hw,hvw.2.symm.trans hv⟩
  · intro h v
    obtain ⟨w,hw,he⟩:=h (part v)
    by_cases hEq : v=w
    · exact Or.inl (hEq ▸ hw)
    · exact Or.inr ⟨w,hw,hEq,he.symm⟩

theorem cluster_global_iff (part : V → P) (hs : Function.Surjective part)
    [Nontrivial P] (A : Set V) :
    globalDominates (cluster part) A ↔ ∀ p,∃ v∈A,part v=p := by
  constructor
  · exact fun h=>(cluster_dom_iff part hs A).mp h.1
  · intro h
    refine ⟨(cluster_dom_iff part hs A).mpr h,?_⟩
    intro v
    obtain ⟨p,hp⟩:=exists_ne (part v)
    obtain ⟨w,hw,he⟩:=h p
    right
    refine ⟨w,hw,?_⟩
    change v≠w ∧ ¬(cluster part).Adj v w
    exact ⟨fun hEq=>hp (he.symm.trans (congrArg part hEq.symm)),
      fun hAdj=>hp (he.symm.trans hAdj.2.symm)⟩

theorem complement_global (G : SimpleGraph V) (A : Set V) :
    globalDominates Gᶜ A ↔ globalDominates G A := by
  simp [globalDominates, and_comm]

theorem no_isolates_of_partition (G : SimpleGraph V) (label : V → B)
    (h : validPartition G label) : ∀ b,∃ c,(coalitionGraph G label).Adj b c := h.2

def Cover [DecidableEq I] (H : SimpleGraph I) (S : J → Finset I) : Prop :=
  (∀ i,∃ j,i∈S j) ∧ (∀ j i i',i∈S j → i'∈S j → ¬H.Adj i i') ∧
  ∀ i i',i≠i' → ¬H.Adj i i' → ∃ j,i∈S j ∧ i'∈S j

def Host [DecidableEq I] (S : J → Finset I) := Σ j, {i : I // i ∉ S j}
def hostPart [DecidableEq I] (S : J → Finset I) : Host S → J := Sigma.fst
def hostLabel [DecidableEq I] (S : J → Finset I) : Host S → I := fun x=>x.2.val

theorem host_part_surjective [DecidableEq I] (H : SimpleGraph I) (S : J → Finset I)
    (hC : Cover H S) (he : ∃ i i',H.Adj i i') : Function.Surjective (hostPart S) := by
  intro j
  obtain ⟨i,i',ha⟩:=he
  by_cases h : i∈S j
  · exact ⟨⟨j,⟨i',fun hi'=>hC.2.1 j i i' h hi' ha⟩⟩,rfl⟩
  · exact ⟨⟨j,⟨i,h⟩⟩,rfl⟩

theorem host_label_surjective [DecidableEq I] (H : SimpleGraph I) (S : J → Finset I)
    (hC : Cover H S) (hn : ∀ i,∃ i',H.Adj i i') : Function.Surjective (hostLabel S) := by
  intro i
  obtain ⟨i',ha⟩:=hn i
  obtain ⟨j,hj⟩:=hC.1 i'
  exact ⟨⟨j,⟨i,fun hi=>hC.2.1 j i i' hi hj ha⟩⟩,rfl⟩

theorem cover_nontrivial [DecidableEq I] (H : SimpleGraph I) (S : J → Finset I)
    (hC : Cover H S) (he : ∃ i i',H.Adj i i') : Nontrivial J := by
  obtain ⟨i,i',ha⟩:=he
  obtain ⟨j,hj⟩:=hC.1 i
  obtain ⟨k,hk⟩:=hC.1 i'
  exact ⟨j,k,fun h=>hC.2.1 j i i' hj (h.symm ▸ hk) ha⟩

theorem host_block_hits [DecidableEq I] (S : J → Finset I) (i : I) (j : J) :
    (∃ v∈block (hostLabel S) i,hostPart S v=j) ↔ i∉S j := by
  constructor
  · rintro ⟨⟨k,⟨a,ha⟩⟩,hlabel,hpart⟩
    change a=i at hlabel
    change k=j at hpart
    subst a; subst k; exact ha
  · intro h
    exact ⟨⟨j,⟨i,h⟩⟩,rfl,rfl⟩

theorem host_no_global [DecidableEq I] (H : SimpleGraph I) (S : J → Finset I)
    (hC : Cover H S) (he : ∃ i i',H.Adj i i') (i : I) :
    ¬globalDominates (cluster (hostPart S)) (block (hostLabel S) i) := by
  letI := cover_nontrivial H S hC he
  rw [cluster_global_iff _ (host_part_surjective H S hC he)]
  obtain ⟨j,hj⟩:=hC.1 i
  exact fun h=>((host_block_hits S i j).mp (h j)) hj

theorem host_union_iff [DecidableEq I] (H : SimpleGraph I) (S : J → Finset I)
    (hC : Cover H S) (he : ∃ i i',H.Adj i i') {i i' : I} (hne : i≠i') :
    globalDominates (cluster (hostPart S)) (block (hostLabel S) i ∪ block (hostLabel S) i') ↔ H.Adj i i' := by
  letI := cover_nontrivial H S hC he
  rw [cluster_global_iff _ (host_part_surjective H S hC he)]
  constructor
  · intro h
    by_contra hn
    obtain ⟨j,hj,hj'⟩:=hC.2.2 i i' hne hn
    obtain ⟨v,hv,hpart⟩:=h j
    exact hv.elim (fun h=>((host_block_hits S i j).mp ⟨v,h,hpart⟩) hj)
      (fun h=>((host_block_hits S i' j).mp ⟨v,h,hpart⟩) hj')
  · intro ha j
    by_cases hi : i∈S j
    · obtain ⟨v,hv,hpart⟩:=(host_block_hits S i' j).mpr (fun h=>hC.2.1 j i i' hi h ha)
      exact ⟨v,Or.inr hv,hpart⟩
    · obtain ⟨v,hv,hpart⟩:=(host_block_hits S i j).mpr hi
      exact ⟨v,Or.inl hv,hpart⟩

theorem host_coalition_exact [DecidableEq I] (H : SimpleGraph I) (S : J → Finset I)
    (hC : Cover H S) (he : ∃ i i',H.Adj i i') :
    coalitionGraph (cluster (hostPart S)) (hostLabel S) = H := by
  ext i i'
  change partner _ _ _ _ ↔ H.Adj i i'
  constructor
  · intro h
    exact (host_union_iff H S hC he h.1).mp h.2.2.2
  · intro ha
    exact ⟨ha.ne,host_no_global H S hC he i,host_no_global H S hC he i',
      (host_union_iff H S hC he ha.ne).mpr ha⟩

theorem host_partition [DecidableEq I] (H : SimpleGraph I) (S : J → Finset I) [Nonempty I]
    (hC : Cover H S) (hn : ∀ i,∃ i',H.Adj i i') :
    validPartition (cluster (hostPart S)) (hostLabel S) := by
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  obtain ⟨i',ha⟩:=hn i
  refine ⟨host_label_surjective H S hC hn, ?_⟩
  intro b
  obtain ⟨c,hc⟩:=hn b
  have he := host_coalition_exact H S hC ⟨i,i',ha⟩
  exact ⟨c,show (coalitionGraph (cluster (hostPart S)) (hostLabel S)).Adj b c by rwa [he]⟩

def CoverIndex [DecidableEq I] (H : SimpleGraph I) :=
  {S : Finset I // S.Nonempty ∧ ∀ i i',i∈S → i'∈S → ¬H.Adj i i'}

noncomputable instance [DecidableEq I] [Fintype I] (H : SimpleGraph I) : Fintype (CoverIndex H) :=
  by classical unfold CoverIndex; infer_instance

theorem all_independent_cover [DecidableEq I] (H : SimpleGraph I) :
    Cover H (fun S : CoverIndex H=>S.val) := by
  refine ⟨?_,fun j=>j.property.2,?_⟩
  · intro i
    exact ⟨⟨{i},by simp,by intro a b ha hb; simp at ha hb; subst a; subst b; exact fun h=>h.ne rfl⟩,by simp⟩
  · intro i i' hne hn
    refine ⟨⟨{i,i'},by simp,?_⟩,by simp,by simp⟩
    intro a b ha hb
    simp only [Finset.mem_insert,Finset.mem_singleton] at ha hb
    rcases ha with rfl|rfl <;> rcases hb with rfl|rfl
    · exact fun h=>h.ne rfl
    · exact hn
    · exact fun h=>hn h.symm
    · exact fun h=>h.ne rfl

theorem finite_cluster_realization [DecidableEq I] [Fintype I] [Nonempty I]
    (H : SimpleGraph I) (hn : ∀ i,∃ i',H.Adj i i') :
    let S : CoverIndex H → Finset I := fun j=>j.val
    validPartition (cluster (hostPart S)) (hostLabel S) ∧
    coalitionGraph (cluster (hostPart S)) (hostLabel S)=H ∧
    Function.Surjective (hostPart S) ∧
    Nontrivial (CoverIndex H) ∧
    (∀ i v w : Host S, hostLabel S v=hostLabel S i → hostLabel S w=hostLabel S i →
      ¬(cluster (hostPart S)).Adj v w) := by
  let S : CoverIndex H → Finset I := fun j=>j.val
  have hc : Cover H S := all_independent_cover H
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  have he : ∃ i i',H.Adj i i' := ⟨i, hn i⟩
  refine ⟨host_partition H S hc hn,host_coalition_exact H S hc he,host_part_surjective H S hc he,cover_nontrivial H S hc he,?_⟩
  intro i v w hv hw hadj
  apply hadj.1
  have hpart : hostPart S v = hostPart S w := hadj.2
  have hlabel : hostLabel S v = hostLabel S w := hv.trans hw.symm
  cases v with
  | mk j v =>
    cases w with
    | mk k w =>
      change j=k at hpart
      subst k
      have hh : v=w := Subtype.ext hlabel
      subst w; rfl

noncomputable def missing [Fintype I] [DecidableEq I] (part : V → J) (label : V → I) (j : J) : Finset I := by
  classical exact Finset.univ.filter fun i=>¬∃ v,part v=j ∧ label v=i

theorem missing_iff [Fintype I] [DecidableEq I] (part : V → J) (label : V → I) (j : J) (i : I) :
    i ∈ missing part label j ↔ ¬∃ v,part v=j ∧ label v=i := by
  classical simp [missing]

theorem host_missing_cover [Fintype I] [DecidableEq I] [Nontrivial J]
    (part : V → J) (label : V → I) (hp : Function.Surjective part)
    (hπ : validPartition (cluster part) label) (H : SimpleGraph I)
    (hH : coalitionGraph (cluster part) label=H) :
    Cover H (missing part label) := by
  classical
  have hno (i : I) : ¬globalDominates (cluster part) (block label i) := by
    obtain ⟨j,hj⟩:=hπ.2 i
    exact hj.2.1
  refine ⟨?_,?_,?_⟩
  · intro i
    have h := hno i
    rw [cluster_global_iff part hp] at h
    push Not at h
    obtain ⟨j,hj⟩:=h
    exact ⟨j,(missing_iff part label j i).mpr (fun ⟨v,hpart,hlabel⟩=>hj v hlabel hpart)⟩
  · intro j i i' hi hi' ha
    have h : (coalitionGraph (cluster part) label).Adj i i' := by rwa [hH]
    obtain ⟨v,hv,hpart⟩:=(cluster_global_iff part hp _).mp h.2.2.2 j
    exact hv.elim (fun h=>((missing_iff part label j i).mp hi) ⟨v,hpart,h⟩)
      (fun h=>((missing_iff part label j i').mp hi') ⟨v,hpart,h⟩)
  · intro i i' hne hn
    have h : ¬globalDominates (cluster part) (block label i ∪ block label i') := by
      intro hdom
      apply hn
      rw [← hH]
      exact ⟨hne,hno i,hno i',hdom⟩
    rw [cluster_global_iff part hp] at h
    push Not at h
    obtain ⟨j,hj⟩:=h
    exact ⟨j,(missing_iff part label j i).mpr (fun ⟨v,hpart,hlabel⟩=>hj v (Or.inl hlabel) hpart),
      (missing_iff part label j i').mpr (fun ⟨v,hpart,hlabel⟩=>hj v (Or.inr hlabel) hpart)⟩

instance [DecidableEq I] [Fintype I] [Fintype J] (S : J → Finset I) : Fintype (Host S) :=
  Sigma.instFintype

theorem host_card [DecidableEq I] [Fintype I] [Fintype J] (S : J → Finset I) :
    Fintype.card (Host S) = ∑ j,(Fintype.card I-(S j).card) := by
  unfold Host
  rw [Fintype.card_sigma]
  refine Finset.sum_congr rfl (fun j _=> ?_)
  rw [Fintype.card_subtype]
  have he : Finset.univ.filter (fun i : I=>i∉S j) = (S j)ᶜ := by ext i; simp
  rw [he,Finset.card_compl]

theorem host_order_lower [Fintype I] [DecidableEq I] [Fintype J] [Fintype V]
    (part : V → J) (label : V → I) :
    ∑ j,(Fintype.card I-(missing part label j).card) ≤ Fintype.card V := by
  classical
  rw [← host_card]
  let f : V → Host (missing part label) := fun v=>⟨part v,⟨label v,
    fun h=>((missing_iff part label _ _).mp h) ⟨v,rfl,rfl⟩⟩⟩
  have hsur : Function.Surjective f := by
    rintro ⟨j,⟨i,hi⟩⟩
    have h := not_not.mp (fun hn=>hi ((missing_iff part label j i).mpr hn))
    obtain ⟨v,hpart,hlabel⟩:=h
    refine ⟨v,?_⟩
    simp only [f]
    cases hpart
    congr 1
    exact Subtype.ext hlabel
  exact Fintype.card_le_of_surjective f hsur

section StarCover
variable {B : Type*} [Fintype B] [LinearOrder B]

def edgeAdj (E : Finset (Sym2 B)) (b c : B) : Prop := s(b,c)∈E

omit [Fintype B] [LinearOrder B] in
theorem edgeAdj_symm (E : Finset (Sym2 B)) {b c : B} :
    edgeAdj E b c → edgeAdj E c b := by
  simp [edgeAdj,Sym2.eq_swap]

theorem minimal_edge_cover (G : SimpleGraph B) (hn : ∀ b,∃ c,G.Adj b c) :
    ∃ E : Finset (Sym2 B),
      (∀ b c,edgeAdj E b c → G.Adj b c) ∧ (∀ b,∃ c,edgeAdj E b c) ∧
      ∀ b c,edgeAdj E b c →
        (∀ d,edgeAdj E b d → d=c) ∨ (∀ d,edgeAdj E c d → d=b) := by
  classical
  let eCover := fun E : Finset (Sym2 B)=>
    (∀ b c,edgeAdj E b c→G.Adj b c) ∧ ∀ b,∃ c,edgeAdj E b c
  have hExists : ∃ n : ℕ,∃ E : Finset (Sym2 B), eCover E ∧ E.card=n := by
    refine ⟨G.edgeFinset.card,G.edgeFinset,⟨?_,?_⟩,rfl⟩
    · intro b c h
      exact (G.mem_edgeSet).mp (SimpleGraph.mem_edgeFinset.mp h)
    · intro b
      obtain ⟨c,hc⟩:=hn b
      exact ⟨c,SimpleGraph.mem_edgeFinset.mpr (G.mem_edgeSet.mpr hc)⟩
  obtain ⟨E,he,hsize⟩:=Nat.find_spec hExists
  refine ⟨E,he.1,he.2,?_⟩
  intro b c hbc
  by_contra hn'
  push Not at hn'
  obtain ⟨⟨u,hu,huc⟩,⟨v,hv,hvb⟩⟩:=hn'
  let F := E.erase (s(b,c))
  have hF : eCover F := by
    constructor
    · intro x y h
      exact he.1 x y (Finset.mem_of_mem_erase h)
    · intro x
      by_cases hxb : x=b
      · subst x
        exact ⟨u,Finset.mem_erase.mpr ⟨fun heq=>huc (by
          rcases Sym2.eq_iff.mp heq with h|h
          · exact h.2
          · exact False.elim ((he.1 b c hbc).ne h.1)),hu⟩⟩
      · by_cases hxc : x=c
        · subst x
          exact ⟨v,Finset.mem_erase.mpr ⟨fun heq=>hvb (by
            rcases Sym2.eq_iff.mp heq with h|h
            · exact False.elim (hxb h.1)
            · exact h.2),hv⟩⟩
        · obtain ⟨y,hy⟩:=he.2 x
          exact ⟨y,Finset.mem_erase.mpr ⟨fun heq=>
            (Sym2.eq_iff.mp heq).elim (fun h=>hxb h.1) (fun h=>hxc h.1),hy⟩⟩
  have hmin := Nat.find_min' hExists (show ∃ E : Finset (Sym2 B), eCover E ∧ E.card=F.card from ⟨F,hF,rfl⟩)
  have hlt : F.card<E.card := Finset.card_erase_lt_of_mem hbc
  omega

theorem star_center_map (G : SimpleGraph B) (hn : ∀ b,∃ c,G.Adj b c) :
    ∃ C : B → B,
      (∀ b,C (C b)=C b) ∧
      (∀ b,C b≠b → G.Adj b (C b)) ∧
      (∀ b,C b=b → ∃ d,d≠b ∧ C d=b) := by
  classical
  obtain ⟨E,hsub,hex,hstar⟩:=minimal_edge_cover G hn
  choose N hN using hex
  have hne (b : B) : N b≠b := (hsub b (N b) (hN b)).ne.symm
  let leaf := fun b=>∀ d,edgeAdj E b d→d=N b
  have hleaf (b c : B) (hbc : edgeAdj E b c) :
      ¬leaf b → leaf c := by
    intro hb
    rcases hstar b c hbc with hb'|hc'
    · exact False.elim (hb (fun d hd=>(hb' d hd).trans (hb' (N b) (hN b)).symm))
    · exact fun d hd=>(hc' d hd).trans (hc' (N c) (hN c)).symm
  let center := fun b=>¬leaf b ∨ (leaf (N b) ∧ b<N b)
  let C := fun b=>if center b then b else N b
  have hfixed (b : B) : C b=b ↔ center b := by
    by_cases h : center b
    · simp [C,h]
    · simp [C,h,hne]
  have hnot (b : B) (hb : ¬center b) : center (N b) := by
    have hl : leaf b := by by_contra h; exact hb (Or.inl h)
    by_cases hh : leaf (N b)
    · have hNN : N (N b)=b := (hh b (edgeAdj_symm E (hN b))).symm
      have hlt : N b<b := lt_of_le_of_ne (le_of_not_gt (fun h=>hb (Or.inr ⟨hh,h⟩))) (hne b)
      exact Or.inr ⟨hNN.symm ▸ hl,hNN.symm ▸ hlt⟩
    · exact Or.inl hh
  refine ⟨C,?_,?_,?_⟩
  · intro b
    by_cases h : center b
    · simp [C,h]
    · have hh := hnot b h
      simp [C,h,hh]
  · intro b hb
    have h : ¬center b := fun hc=>hb ((hfixed b).mpr hc)
    simpa [C,h] using hsub b (N b) (hN b)
  · intro b hb
    have hc := (hfixed b).mp hb
    refine ⟨N b,hne b,?_⟩
    rcases hc with h|⟨h,hlt⟩
    · have hl := hleaf b (N b) (hN b) h
      have hNN : N (N b)=b := (hl b (edgeAdj_symm E (hN b))).symm
      have hnc : ¬center (N b) := by
        rintro (hn|⟨hn,_⟩)
        · exact hn hl
        · exact h (hNN ▸ hn)
      simp [C,hnc,hNN]
    · have hNN : N (N b)=b := (h b (edgeAdj_symm E (hN b))).symm
      have hnc : ¬center (N b) := by
        rintro (hn|⟨_,hn⟩)
        · exact hn h
        · rw [hNN] at hn
          exact (not_lt_of_ge hlt.le) hn
      simp [C,hnc,hNN]

end StarCover

section Resource
variable {V P B : Type*} [Fintype V] [Fintype P] [Fintype B]
  [DecidableEq V] [DecidableEq P] [LinearOrder B]

noncomputable def centers (C : B → B) : Finset B := by
  classical exact Finset.univ.filter fun b=>C b=b

noncomputable def leaves (C : B → B) (c : B) : Finset B := by
  classical exact Finset.univ.filter fun b=>C b=c ∧ b≠c

theorem center_mem (C : B → B) (c : B) : c∈centers C ↔ C c=c := by
  classical simp [centers]
theorem leaf_mem (C : B → B) (c b : B) : b∈leaves C c ↔ C b=c ∧ b≠c := by
  classical simp [leaves]

theorem card_centers_leaves (C : B → B) (hc : ∀ b,C (C b)=C b) :
    Fintype.card B = (centers C).card+∑ c∈centers C,(leaves C c).card := by
  classical
  have hf := Finset.card_eq_sum_card_fiberwise (f:=C) (s:=Finset.univ) (t:=centers C)
    (by intro b _; exact (center_mem C _).mpr (hc b))
  have hcard (c : B) (hmem : c∈centers C) :
      (Finset.univ.filter fun b=>C b=c).card=1+(leaves C c).card := by
    have he : Finset.univ.filter (fun b=>C b=c) = insert c (leaves C c) := by
      ext b
      simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_insert,leaf_mem]
      by_cases h : b=c
      · subst b; simp [(center_mem C c).mp hmem]
      · simp [h]
    rw [he,Finset.card_insert_of_notMem (by simp [leaf_mem]),Nat.add_comm]
  simp only [Finset.card_univ] at hf
  rw [hf,Finset.sum_congr rfl hcard,Finset.sum_add_distrib]
  simp

noncomputable def partVertices (part : V → P) (i : P) : Finset V := by
  classical exact Finset.univ.filter fun v=>part v=i

noncomputable def hits (part : V → P) (label : V → B) (i : P) : Finset B := by
  classical exact (partVertices part i).image label

omit [Fintype P] [Fintype B] [DecidableEq V] in
theorem hits_iff (part : V → P) (label : V → B) (i : P) (b : B) :
    b∈hits part label i ↔ ∃ v,part v=i ∧ label v=b := by
  classical simp [hits,partVertices]

omit [Fintype P] [Fintype B] [DecidableEq V] in
theorem hits_card (part : V → P) (label : V → B) (i : P) :
    (hits part label i).card ≤ (partVertices part i).card := Finset.card_image_le

omit [Fintype P] [DecidableEq V] in
theorem partition_star_charge [Nontrivial P] (part : V → P) (label : V → B)
    (hp : Function.Surjective part) (hπ : validPartition (cluster part) label) :
    ∃ C : B → B, ∃ choosePart : B → P,
      (∀ b,C (C b)=C b) ∧
      (∀ c∈centers C,1≤(leaves C c).card) ∧
      (∀ c∈centers C,c∉hits part label (choosePart c)) ∧
      (∀ i,(centers C).card+∑ c∈centers C, (if choosePart c=i then (leaves C c).card-1 else 0)
        ≤ (partVertices part i).card) := by
  classical
  obtain ⟨C,hcid,hcp,hcl⟩:=star_center_map (coalitionGraph (cluster part) label) hπ.2
  have hno (b : B) : ¬globalDominates (cluster part) (block label b) := by
    obtain ⟨c,h⟩:=hπ.2 b
    exact h.2.1
  have hmiss (b : B) : ∃ i,b∉hits part label i := by
    have h:=hno b
    rw [cluster_global_iff part hp] at h
    push Not at h
    obtain ⟨i,hi⟩:=h
    exact ⟨i,fun hm=>by
      obtain ⟨v,hpart,hlabel⟩:=(hits_iff part label i b).mp hm
      exact hi v hlabel hpart⟩
  choose M hM using hmiss
  have hleaf (c : B) (hc : c∈centers C) : 1≤(leaves C c).card := by
    obtain ⟨d,hd,hcd⟩:=hcl c ((center_mem C c).mp hc)
    exact Finset.one_le_card.mpr ⟨d,(leaf_mem C c d).mpr ⟨hcd,hd⟩⟩
  have hcover (c d : B) (hd : d∈leaves C c) (i : P) :
      c∉hits part label i → d∈hits part label i := by
    obtain ⟨hcd,hne⟩:=(leaf_mem C c d).mp hd
    have ha : (coalitionGraph (cluster part) label).Adj d c := by
      simpa [hcd] using hcp d (by rw [hcd]; exact hne.symm)
    intro hnc
    obtain ⟨v,hv,hpart⟩:=(cluster_global_iff part hp _).mp ha.2.2.2 i
    rcases hv with hv|hv
    · exact (hits_iff part label i d).mpr ⟨v,hpart,hv⟩
    · exact False.elim (hnc ((hits_iff part label i c).mpr ⟨v,hpart,hv⟩))
  have hfiber (i : P) (c : B) (hc : c∈centers C) :
      1+(if M c=i then (leaves C c).card-1 else 0) ≤
        ((hits part label i).filter fun b=>C b=c).card := by
    by_cases hm : M c=i
    · have hs : leaves C c ⊆ (hits part label i).filter (fun b=>C b=c) := by
        intro b hb
        exact Finset.mem_filter.mpr ⟨hcover c b hb i (hm ▸ hM c),(leaf_mem C c b).mp hb |>.1⟩
      have hc' := Finset.card_le_card hs
      have hl := hleaf c hc
      simp [hm]; omega
    · simp [hm]
      by_cases hh : c∈hits part label i
      · exact ⟨c,Finset.mem_filter.mpr ⟨hh,(center_mem C c).mp hc⟩⟩
      · obtain ⟨d,hd,hcd⟩:=hcl c ((center_mem C c).mp hc)
        exact ⟨d,Finset.mem_filter.mpr
          ⟨hcover c d ((leaf_mem C c d).mpr ⟨hcd,hd⟩) i hh,hcd⟩⟩
  refine ⟨C,M,hcid,hleaf,fun c _=>hM c,?_⟩
  intro i
  have hf := Finset.card_eq_sum_card_fiberwise (f:=C) (s:=hits part label i) (t:=centers C)
    (by intro b _; exact (center_mem C _).mpr (hcid b))
  have hs := Finset.sum_le_sum (fun c hc=>hfiber i c hc)
  rw [Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,mul_one,← hf] at hs
  exact le_trans hs (hits_card part label i)

omit [Fintype P] [DecidableEq V] in
theorem coalition_resource_bound [Nontrivial P] [Nonempty B] (part : V → P) (label : V → B)
    (hp : Function.Surjective part) (hπ : validPartition (cluster part) label) :
    ∃ (r : ℕ) (T : Finset P), 0<r ∧ (∀ i,r≤(partVertices part i).card) ∧
      T.card≤r ∧ Fintype.card B≤2*r+∑ i∈T,((partVertices part i).card-r) := by
  classical
  obtain ⟨C,M,hcid,hleaf,_,hcharge⟩:=partition_star_charge part label hp hπ
  let Z := centers C
  let r := Z.card
  let T := Z.image M
  have hr : 0<r := by
    obtain ⟨b⟩:=(inferInstance : Nonempty B)
    exact Finset.card_pos.mpr ⟨C b,(center_mem C _).mpr (hcid b)⟩
  have hri (i : P) : r≤(partVertices part i).card := by
    have hi:=hcharge i
    dsimp [r,Z]
    omega
  have hsize : Fintype.card B = 2*r+∑ c∈Z,((leaves C c).card-1) := by
    have h := card_centers_leaves C hcid
    have he : ∑ c∈Z,(leaves C c).card = ∑ c∈Z,(1+((leaves C c).card-1)) := by
      refine Finset.sum_congr rfl (fun c hc=> ?_)
      have hl:=hleaf c hc
      omega
    rw [he,Finset.sum_add_distrib] at h
    simp only [Finset.sum_const,nsmul_eq_mul,mul_one] at h
    dsimp [r,Z] at *
    omega
  have hf : (∑ c∈Z,((leaves C c).card-1)) =
      ∑ i∈T,∑ c∈Z,(if M c=i then (leaves C c).card-1 else 0) := by
    simpa only [Finset.sum_filter] using (Finset.sum_fiberwise_of_maps_to (s:=Z) (t:=T) (g:=M)
      (f:=fun c=>(leaves C c).card-1) (by intro c hc; exact Finset.mem_image_of_mem M hc)).symm
  rw [hsize,hf]
  refine ⟨r,T,hr,hri,Finset.card_image_le, Nat.add_le_add_left ?_ _⟩
  refine Finset.sum_le_sum (fun i _=> ?_)
  have h:=hcharge i
  dsimp [r,Z] at *
  omega

end Resource

def initialParts (m t : ℕ) : Finset (Fin m) := Finset.univ.filter fun i=>i.val<t

theorem prefix_card {m t : ℕ} (ht : t≤m) : (initialParts m t).card=t := by
  have he : initialParts m t = Finset.univ.map (Fin.castLEEmb ht) := by
    ext i
    simp only [initialParts,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_map]
    constructor
    · intro hi
      exact ⟨⟨i.val,hi⟩,Fin.ext rfl⟩
    · rintro ⟨j,rfl⟩
      exact j.isLt
  rw [he,Finset.card_map,Finset.card_univ,Fintype.card_fin]

theorem sorted_subset_sum {m t : ℕ} (w : Fin m → ℕ) (hw : Antitone w)
    (T : Finset (Fin m)) (ht : T.card≤t) :
    ∑ i∈T,w i ≤ ∑ i∈initialParts m t,w i := by
  classical
  let e := T.orderEmbOfFin rfl
  have hidx (k : ℕ) (hk : k<T.card) : k≤(e ⟨k,hk⟩).val := by
    induction k with
    | zero=>omega
    | succ k ih=>
      have hk' : k<T.card := by omega
      have hlt : e ⟨k,hk'⟩ < e ⟨k+1,hk⟩ := e.strictMono (by exact_mod_cast Nat.lt_succ_self k)
      have hh := ih hk'
      exact Nat.le_trans (Nat.succ_le_succ hh) (Nat.succ_le_of_lt hlt)
  have hT : T.card≤m := by simpa using T.card_le_univ
  let f := Fin.castLEEmb hT
  have hs : ∑ i∈T,w i = ∑ j : Fin T.card,w (e j) := by
    rw [← Finset.sum_attach]
    exact (Fintype.sum_equiv (T.orderIsoOfFin rfl).toEquiv (fun j=>w (e j))
      (fun i : T=>w i.val) (fun j=>rfl)).symm
  rw [hs]
  calc
    _ ≤ ∑ j : Fin T.card,w (f j) :=
      Finset.sum_le_sum (fun j _=> hw (hidx j.val j.isLt))
    _ = ∑ i∈Finset.univ.map f,w i := (Finset.sum_map _ _ _).symm
    _ ≤ _ := Finset.sum_le_sum_of_subset (by
      intro i hi
      obtain ⟨j,_,rfl⟩:=Finset.mem_map.mp hi
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Nat.lt_of_lt_of_le j.isLt ht⟩)

theorem exact_sorted_upper {V B : Type*} [Fintype V] [Fintype B] [LinearOrder B] [Nonempty B]
    {m : ℕ} (hm : 2≤m) (part : V → Fin m) (label : V → B)
    (hp : Function.Surjective part) (hπ : validPartition (cluster part) label)
    (n : Fin m→ℕ) (hn : ∀ i,(partVertices part i).card=n i) (hs : Antitone n) :
    ∃ t : ℕ,0<t ∧ t≤m ∧ (∀ i,t≤n i) ∧
      Fintype.card B≤2*t+∑ i∈initialParts m t,(n i-t) := by
  classical
  haveI : Nontrivial (Fin m) := Fin.nontrivial_iff_two_le.mpr hm
  obtain ⟨r,T,hr,hri,ht,hbound⟩:=coalition_resource_bound part label hp hπ
  simp only [hn] at hri hbound
  by_cases hrm : r≤m
  · exact ⟨r,hr,hrm,hri,le_trans hbound (Nat.add_le_add_left
      (sorted_subset_sum (fun i=>n i-r) (fun i j h=>Nat.sub_le_sub_right (hs h) _) T ht) _)⟩
  · have hmr : m≤r := by omega
    have hmi (i : Fin m) : m≤n i := le_trans hmr (hri i)
    have hsum : ∑ i : Fin m,(n i-m) = (∑ i : Fin m,(n i-r))+m*(r-m) := by
      have he (i : Fin m) : n i-m=(n i-r)+(r-m) := by have hh:=hri i; omega
      simp_rw [he,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin]
      rfl
    have h2 : 2*r≤2*m+m*(r-m) := by
      have h := Nat.mul_le_mul_right (r-m) hm
      rw [Nat.mul_sub] at h
      have he : 2*r-2*m=2*(r-m) := by omega
      omega
    have hT : ∑ i∈T,(n i-r)≤∑ i : Fin m,(n i-r) := Finset.sum_le_sum_of_subset (Finset.subset_univ T)
    have hpref : initialParts m m=Finset.univ := by ext i; simp [initialParts]
    refine ⟨m,by omega,le_rfl,hmi,?_⟩
    rw [hpref,hsum]
    omega

section LowerConstruction
variable {m t : ℕ} (n : Fin m→ℕ) (ht : t≤m)

def Vert := Σ i : Fin m,Fin (n i)
def Classes := Fin t ⊕ (Σ i : Fin t,Fin (n (Fin.castLE ht i)-(t-1)))

instance : Fintype (Vert n) := Sigma.instFintype
instance : Fintype (Classes n ht) := by unfold Classes; infer_instance

def vertexPart : Vert n → Fin m := Sigma.fst

def lowerLabel (ht0 : 0<t) (v : Vert n) : Classes n ht :=
  if hi : v.1.val<t then
    if hj : v.2.val<t-1 then
      Sum.inl ⟨if v.2.val<v.1.val then v.2.val else v.2.val+1,by split_ifs <;> omega⟩
    else
      Sum.inr ⟨⟨v.1.val,hi⟩,⟨v.2.val-(t-1),by
        change v.2.val-(t-1)<n v.1-(t-1)
        have h:=v.2.isLt
        omega⟩⟩
  else Sum.inl ⟨v.2.val%t,Nat.mod_lt _ ht0⟩

theorem lower_center_hits (ht0 : 0<t) (hn : ∀ i,t≤n i) (b : Fin t) (i : Fin m) :
    (∃ v : Vert n,vertexPart n v=i ∧ lowerLabel n ht ht0 v=Sum.inl b) ↔ i.val≠b.val := by
  constructor
  · rintro ⟨⟨a,j⟩,hpart,hlabel⟩
    change a=i at hpart
    subst a
    intro he
    by_cases hi : i.val<t
    · by_cases hj : j.val<t-1
      · have hh : (if j.val < i.val then j.val else j.val+1)=b.val := by
          simp [lowerLabel,hi,hj] at hlabel
          exact congrArg Fin.val (Sum.inl.inj hlabel)
        split_ifs at hh <;> omega
      · simp [lowerLabel,hi,hj] at hlabel
    · omega
  · intro hne
    by_cases hi : i.val<t
    · let k := if b.val < i.val then b.val else b.val-1
      have hk : k<t-1 := by dsimp [k]; split_ifs <;> omega
      let j : Fin (n i) := ⟨k,lt_of_lt_of_le (by omega : k<t) (hn i)⟩
      refine ⟨⟨i,j⟩,rfl,?_⟩
      have he : (if k < i.val then k else k+1)=b.val := by dsimp [k]; split_ifs <;> omega
      simp [lowerLabel,hi,j,hk]
      exact congrArg Sum.inl (Fin.ext he)
    · let j : Fin (n i) := ⟨b.val,lt_of_lt_of_le b.isLt (hn i)⟩
      refine ⟨⟨i,j⟩,rfl,?_⟩
      simp [lowerLabel,hi,j,Nat.mod_eq_of_lt b.isLt]

theorem lower_singleton_hits (ht0 : 0<t) (_hn : ∀ i,t≤n i)
    (b : Σ k : Fin t,Fin (n (Fin.castLE ht k)-(t-1))) (i : Fin m) :
    (∃ v : Vert n,vertexPart n v=i ∧ lowerLabel n ht ht0 v=Sum.inr b) ↔ i.val=b.1.val := by
  constructor
  · rintro ⟨⟨a,j⟩,hpart,hlabel⟩
    change a=i at hpart
    subst a
    by_cases hi : i.val<t
    · by_cases hj : j.val<t-1
      · simp [lowerLabel,hi,hj] at hlabel
      · have hh : (⟨⟨i.val,hi⟩,⟨j.val-(t-1),by change j.val-(t-1)<n i-(t-1);have h:=j.isLt; omega⟩⟩ :
          Σ k : Fin t,Fin (n (Fin.castLE ht k)-(t-1)))=b := by
          simp [lowerLabel,hi,hj] at hlabel
          exact Sum.inr.inj hlabel
        exact congrArg (fun q : Σ k : Fin t,Fin (n (Fin.castLE ht k)-(t-1))=>q.1.val) hh
    · simp [lowerLabel,hi] at hlabel
  · intro he
    cases b with
    | mk k l=>
      have hi : i=Fin.castLE ht k := Fin.ext he
      subst i
      let j : Fin (n (Fin.castLE ht k)) := ⟨l.val+(t-1),by have h:=l.isLt; omega⟩
      have hj : ¬j.val<t-1 := by dsimp [j]; omega
      refine ⟨⟨Fin.castLE ht k,j⟩,rfl,?_⟩
      simp [lowerLabel,k.isLt,j]

theorem lower_part_surj (ht0 : 0<t) (hn : ∀ i,t≤n i) :
    Function.Surjective (vertexPart n) := by
  intro i
  exact ⟨⟨i,⟨0,by have h:=hn i; omega⟩⟩,rfl⟩

theorem lower_class_surj (hm : 2≤m) (ht0 : 0<t) (hn : ∀ i,t≤n i) :
    Function.Surjective (lowerLabel n ht ht0) := by
  intro b
  cases b with
  | inl b=>
    haveI : Nontrivial (Fin m) := Fin.nontrivial_iff_two_le.mpr hm
    obtain ⟨i,hi⟩:=exists_ne (Fin.castLE ht b)
    obtain ⟨v,_,hv⟩:=(lower_center_hits n ht ht0 hn b i).mpr (fun he=>hi (Fin.ext he))
    exact ⟨v,hv⟩
  | inr b=>
    obtain ⟨v,_,hv⟩:=(lower_singleton_hits n ht ht0 hn b (Fin.castLE ht b.1)).mpr rfl
    exact ⟨v,hv⟩

theorem lower_partition (hm : 2≤m) (ht0 : 0<t) (hn : ∀ i,t≤n i) :
    validPartition (cluster (vertexPart n)) (lowerLabel n ht ht0) := by
  haveI : Nontrivial (Fin m) := Fin.nontrivial_iff_two_le.mpr hm
  let G := cluster (vertexPart n)
  let L := lowerLabel n ht ht0
  have hp := lower_part_surj n ht0 hn
  have hcenter (b : Fin t) : ¬globalDominates G (block L (Sum.inl b)) := by
    intro hg
    obtain ⟨v,hv,hpart⟩:=(cluster_global_iff (vertexPart n) hp _).mp hg (Fin.castLE ht b)
    exact (lower_center_hits n ht ht0 hn b _).mp ⟨v,hpart,hv⟩ rfl
  have hsingleton (b : Σ k : Fin t,Fin (n (Fin.castLE ht k)-(t-1))) :
      ¬globalDominates G (block L (Sum.inr b)) := by
    intro hg
    obtain ⟨i,hi⟩:=exists_ne (Fin.castLE ht b.1)
    obtain ⟨v,hv,hpart⟩:=(cluster_global_iff (vertexPart n) hp _).mp hg i
    exact hi (Fin.ext ((lower_singleton_hits n ht ht0 hn b i).mp ⟨v,hpart,hv⟩))
  have hpartner (b : Σ k : Fin t,Fin (n (Fin.castLE ht k)-(t-1))) :
      partner G L (Sum.inl b.1) (Sum.inr b) := by
    refine ⟨by simp,hcenter b.1,hsingleton b,?_⟩
    apply (cluster_global_iff (vertexPart n) hp _).mpr
    intro i
    by_cases hi : i.val=b.1.val
    · obtain ⟨v,hpart,hv⟩:=(lower_singleton_hits n ht ht0 hn b i).mpr hi
      exact ⟨v,Or.inr hv,hpart⟩
    · obtain ⟨v,hpart,hv⟩:=(lower_center_hits n ht ht0 hn b.1 i).mpr hi
      exact ⟨v,Or.inl hv,hpart⟩
  refine ⟨lower_class_surj n ht hm ht0 hn,?_⟩
  intro b
  cases b with
  | inl b=>
    let d : Σ k : Fin t,Fin (n (Fin.castLE ht k)-(t-1)) := ⟨b,⟨0,by have h:=hn (Fin.castLE ht b); omega⟩⟩
    exact ⟨Sum.inr d,hpartner d⟩
  | inr b=>
    exact ⟨Sum.inl b.1,(coalitionGraph G L).symm (hpartner b)⟩

theorem lower_classes_card (ht0 : 0<t) (hn : ∀ i,t≤n i) :
    Fintype.card (Classes n ht) = 2*t+∑ i∈initialParts m t,(n i-t) := by
  have hC : Fintype.card (Classes n ht) = t+∑ i : Fin t,(n (Fin.castLE ht i)-(t-1)) := by
    calc
      _ = Fintype.card (Fin t ⊕ (Σ i : Fin t,Fin (n (Fin.castLE ht i)-(t-1)))) := Fintype.card_congr (Equiv.refl _)
      _ = _ := by simp
  rw [hC]
  have he : initialParts m t = Finset.univ.map (Fin.castLEEmb ht) := by
    ext i
    simp only [initialParts,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_map]
    exact ⟨fun hi=>⟨⟨i.val,hi⟩,Fin.ext rfl⟩,fun ⟨j,h⟩=>h ▸ j.isLt⟩
  rw [he,Finset.sum_map]
  change t+(∑ i : Fin t,(n (Fin.castLE ht i)-(t-1)))=2*t+∑ i : Fin t,(n (Fin.castLE ht i)-t)
  have h (i : Fin t) : n (Fin.castLE ht i)-(t-1) = 1+(n (Fin.castLE ht i)-t) := by
    have h' := hn (Fin.castLE ht i)
    omega
  simp_rw [h,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,mul_one,Finset.card_univ,Fintype.card_fin]
  change t+(t+∑ x : Fin t,(n (Fin.castLE ht x)-t))=2*t+∑ x : Fin t,(n (Fin.castLE ht x)-t)
  omega

theorem vert_part_card (i : Fin m) : (partVertices (vertexPart n) i).card=n i := by
  classical
  let e : Fin (n i) ↪ Vert n :=
    ⟨fun j=>⟨i,j⟩, fun a b h=>by cases h; rfl⟩
  have he : partVertices (vertexPart n) i=Finset.univ.map e := by
    ext v
    cases v with
    | mk a j=>
      simp only [partVertices,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_map,vertexPart]
      constructor
      · intro h; subst a; exact ⟨j,rfl⟩
      · rintro ⟨x,h⟩
        exact (congrArg Sigma.fst h).symm
  rw [he,Finset.card_map,Finset.card_univ,Fintype.card_fin]

end LowerConstruction

theorem partner_complement (G : SimpleGraph V) (label : V → B) (b c : B) :
    partner Gᶜ label b c ↔ partner G label b c := by
  simp [partner,complement_global]

theorem partition_complement (G : SimpleGraph V) (label : V → B) :
    validPartition Gᶜ label ↔ validPartition G label := by
  simp [validPartition,partner_complement]

noncomputable def admissible {m : ℕ} (n : Fin m→ℕ) : Finset ℕ := by
  classical exact (Finset.range (m+1)).filter fun t=>0<t ∧ ∀ i,t≤n i

def objective {m : ℕ} (n : Fin m→ℕ) (t : ℕ) : ℕ :=
  2*t+∑ i∈initialParts m t,(n i-t)

theorem admissible_iff {m : ℕ} (n : Fin m→ℕ) (t : ℕ) :
    t∈admissible n ↔ 0<t ∧ t≤m ∧ ∀ i,t≤n i := by
  classical
  simp only [admissible,Finset.mem_filter,Finset.mem_range]
  constructor
  · rintro ⟨h,ht,hi⟩; exact ⟨ht,by omega,hi⟩
  · rintro ⟨ht,h,hi⟩; exact ⟨by omega,ht,hi⟩

theorem objective_source {m t : ℕ} (n : Fin m→ℕ) (htm : t≤m) :
    objective n t=t+∑ i∈initialParts m t,(n i-t+1) := by
  simp only [objective,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,mul_one,prefix_card htm]
  change 2*t+(∑ i∈initialParts m t,(n i-t))=t+((∑ i∈initialParts m t,(n i-t))+t)
  omega

theorem admissible_nonempty {m : ℕ} (hm : 2≤m) (n : Fin m→ℕ) (hn : ∀ i,0<n i) :
    (admissible n).Nonempty :=
  ⟨1,(admissible_iff n 1).mpr ⟨by omega,by omega,fun i=>hn i⟩⟩

noncomputable def optimum {m : ℕ} (n : Fin m→ℕ) : ℕ :=
  (admissible n).sup (objective n)

theorem optimum_upper {m : ℕ} (n : Fin m→ℕ) (t : ℕ) (ht : t∈admissible n) :
    objective n t≤optimum n := Finset.le_sup ht

theorem optimum_attained {m : ℕ} (hm : 2≤m) (n : Fin m→ℕ) (hn : ∀ i,0<n i) :
    ∃ t∈admissible n,objective n t=optimum n := by
  classical
  obtain ⟨t,ht,h⟩:=Finset.exists_max_image (admissible n) (objective n) (admissible_nonempty hm n hn)
  exact ⟨t,ht,le_antisymm (optimum_upper n t ht) (Finset.sup_le h)⟩

theorem conj54_upper {m : ℕ} (hm : 2≤m) (n : Fin m→ℕ) (hn : ∀ i,0<n i)
    (hs : Antitone n) {B : Type*} [Fintype B] [LinearOrder B] [Nonempty B]
    (label : Vert n → B)
    (hπ : validPartition (cluster (vertexPart n))ᶜ label) :
    Fintype.card B≤optimum n := by
  have hp : Function.Surjective (vertexPart n) := fun i=>⟨⟨i,⟨0,hn i⟩⟩,rfl⟩
  obtain ⟨t,ht,htm,hti,hu⟩:=exact_sorted_upper hm (vertexPart n) label hp
    ((partition_complement (cluster (vertexPart n)) label).mp hπ) n (vert_part_card n) hs
  exact le_trans hu (optimum_upper n t ((admissible_iff n t).mpr ⟨ht,htm,hti⟩))

theorem conj54_attainment {m : ℕ} (hm : 2≤m) (n : Fin m→ℕ) (hn : ∀ i,0<n i) :
    ∃ t : ℕ, ∃ ht : t≤m, ∃ ht0 : 0<t,
      validPartition (cluster (vertexPart n))ᶜ (lowerLabel n ht ht0) ∧
      Fintype.card (Classes n ht)=optimum n := by
  obtain ⟨t,ht,he⟩:=optimum_attained hm n hn
  obtain ⟨ht0,htm,hti⟩:=(admissible_iff n t).mp ht
  exact ⟨t,htm,ht0,(partition_complement _ _).mpr (lower_partition n htm hm ht0 hti),
    (lower_classes_card n htm ht0 hti).trans he⟩

theorem completeMultipartite_adj (part : V→P) (v w : V) :
    (cluster part)ᶜ.Adj v w ↔ part v≠part w := by
  change (v≠w ∧ ¬(v≠w ∧ part v=part w)) ↔ part v≠part w
  constructor
  · rintro ⟨h,h'⟩ he
    exact h' ⟨h,he⟩
  · intro h
    exact ⟨fun he=>h (congrArg part he),fun he=>h he.2⟩

theorem block_relabel (label : V→B) (e : B≃I) (b : B) :
    block (e ∘ label) (e b)=block label b := by
  ext x
  change e (label x)=e b ↔ label x=b
  exact e.injective.eq_iff

theorem partition_relabel (G : SimpleGraph V) (label : V→B) (e : B≃I)
    (h : validPartition G label) : validPartition G (e ∘ label) := by
  refine ⟨e.surjective.comp h.1,?_⟩
  intro i
  obtain ⟨b,rfl⟩:=e.surjective i
  obtain ⟨c,hc⟩:=h.2 b
  exact ⟨e c,by simpa [partner,block_relabel,e.injective.eq_iff] using hc⟩

def achievableCounts {m : ℕ} (n : Fin m→ℕ) : Set ℕ :=
  {k | ∃ label : Vert n → Fin k,validPartition (cluster (vertexPart n))ᶜ label}

theorem exact_conj54 {m : ℕ} (hm : 2≤m) (n : Fin m→ℕ) (hn : ∀ i,0<n i)
    (hs : Antitone n) : IsGreatest (achievableCounts n) (optimum n) := by
  classical
  refine ⟨?_,?_⟩
  · obtain ⟨t,ht,ht0,hp,hcard⟩:=conj54_attainment hm n hn
    let e : Classes n ht≃Fin (optimum n) :=
      (Fintype.equivFin _).trans (finCongr hcard)
    exact ⟨e ∘ lowerLabel n ht ht0,partition_relabel _ _ e hp⟩
  · intro k hk
    obtain ⟨label,hπ⟩:=hk
    have i : Fin m := ⟨0,by omega⟩
    letI : Nonempty (Fin k) := ⟨label ⟨i,⟨0,hn i⟩⟩⟩
    simpa using conj54_upper hm n hn hs label hπ

def ordinaryPartner (G : SimpleGraph V) (label : V→B) (b c : B) : Prop :=
  b≠c ∧ ¬dominates G (block label b) ∧ ¬dominates G (block label c) ∧ dominates G (block label b∪block label c)

def ordinaryPartition (G : SimpleGraph V) (label : V→B) : Prop :=
  Function.Surjective label ∧
    ∀ b,(∃ v,block label b={v} ∧ dominates G (block label b)) ∨ ∃ c,ordinaryPartner G label b c

theorem cluster_singleton_not_dom (part : V→P) (hp : Function.Surjective part) [Nontrivial P] (v : V) :
    ¬dominates (cluster part) ({v} : Set V) := by
  intro h
  obtain ⟨i,hi⟩:=exists_ne (part v)
  obtain ⟨w,hw,he⟩:=(cluster_dom_iff part hp _).mp h i
  exact hi (he.symm.trans (congrArg part (Set.mem_singleton_iff.mp hw)))

theorem cluster_ordinary_equiv (part : V→P) (hp : Function.Surjective part) [Nontrivial P] (label : V→B) :
    ordinaryPartition (cluster part) label ↔ validPartition (cluster part) label := by
  have he (A : Set V) : dominates (cluster part) A ↔ globalDominates (cluster part) A :=
    (cluster_dom_iff part hp A).trans (cluster_global_iff part hp A).symm
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro b
    rcases h.2 b with ⟨v,heq,hd⟩|h'
    · exact False.elim (cluster_singleton_not_dom part hp v (heq ▸ hd))
    · simpa [ordinaryPartner,partner,he] using h'
  · intro h
    exact ⟨h.1,fun b=>Or.inr (by simpa [ordinaryPartner,partner,he] using h.2 b)⟩

def achievableOrdinaryCounts {m : ℕ} (n : Fin m→ℕ) : Set ℕ :=
  {k | ∃ label : Vert n→Fin k,ordinaryPartition (cluster (vertexPart n)) label}

theorem exact_cluster_ordinary {m : ℕ} (hm : 2≤m) (n : Fin m→ℕ) (hn : ∀ i,0<n i)
    (hs : Antitone n) : IsGreatest (achievableOrdinaryCounts n) (optimum n) := by
  classical
  haveI : Nontrivial (Fin m) := Fin.nontrivial_iff_two_le.mpr hm
  have hp : Function.Surjective (vertexPart n) := fun i=>⟨⟨i,⟨0,hn i⟩⟩,rfl⟩
  have he : achievableOrdinaryCounts n=achievableCounts n := by
    ext k
    change (∃ label : Vert n→Fin k,ordinaryPartition _ label) ↔ ∃ label : Vert n→Fin k,validPartition _ label
    simp [cluster_ordinary_equiv (vertexPart n) hp,partition_complement]
  rw [he]
  exact exact_conj54 hm n hn hs

def Trim [DecidableEq I] (S : J→Finset I) := {j : J // (S j).Nonempty}

noncomputable instance [DecidableEq I] [Fintype J] (S : J→Finset I) : Fintype (Trim S) := by
  classical unfold Trim; infer_instance

theorem trim_cover [DecidableEq I] (H : SimpleGraph I) (S : J→Finset I) (hc : Cover H S) :
    Cover H (fun j : Trim S=>S j.val) := by
  refine ⟨?_,fun j=>hc.2.1 j.val,?_⟩
  · intro i
    obtain ⟨j,hj⟩:=hc.1 i
    exact ⟨⟨j,⟨i,hj⟩⟩,hj⟩
  · intro i i' hi hn
    obtain ⟨j,hj,hj'⟩:=hc.2.2 i i' hi hn
    exact ⟨⟨j,⟨i,hj⟩⟩,hj,hj'⟩

theorem trim_count [DecidableEq I] [Fintype J] (S : J→Finset I) :
    Fintype.card (Trim S)≤Fintype.card J := Fintype.card_le_of_injective Subtype.val Subtype.val_injective

theorem trim_cost [DecidableEq I] [Fintype I] [Fintype J] (S : J→Finset I) :
    (∑ j : Trim S,(Fintype.card I-(S j.val).card))≤∑ j : J,(Fintype.card I-(S j).card) := by
  classical
  have he : (∑ j : Trim S,(Fintype.card I-(S j.val).card))=
      ∑ j∈Finset.univ.filter (fun j=> (S j).Nonempty),(Fintype.card I-(S j).card) := by
    exact Finset.sum_bij (fun j _=>j.val)
      (fun j _=>Finset.mem_filter.mpr ⟨Finset.mem_univ _,j.property⟩)
      (fun a _ b _ h=>Subtype.ext h)
      (fun b hb=>⟨⟨b,(Finset.mem_filter.mp hb).2⟩,Finset.mem_univ _,rfl⟩)
      (fun j _=>rfl)
  rw [he]
  exact Finset.sum_le_sum_of_subset (Finset.filter_subset _ _)

theorem cluster_host_reduction {V J I : Type*} [Fintype V] [Fintype J] [Fintype I] [DecidableEq I]
    [Nontrivial J] [Nonempty I] (part : V→J) (label : V→I) (hp : Function.Surjective part)
    (hπ : validPartition (cluster part) label) (H : SimpleGraph I)
    (hH : coalitionGraph (cluster part) label=H) :
    let S := missing part label
    let U : Trim S→Finset I := fun j=>S j.val
    Cover H U ∧ (∀ j,(U j).Nonempty) ∧
      validPartition (cluster (hostPart U)) (hostLabel U) ∧
      coalitionGraph (cluster (hostPart U)) (hostLabel U)=H ∧
      Fintype.card (Trim S)≤Fintype.card J ∧
      Fintype.card (Host U)≤Fintype.card V := by
  classical
  let S := missing part label
  let U : Trim S→Finset I := fun j=>S j.val
  have hc := trim_cover H S (host_missing_cover part label hp hπ H hH)
  have hn (i : I) : ∃ j,H.Adj i j := by rw [← hH]; exact hπ.2 i
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  have he : ∃ i j,H.Adj i j := ⟨i,hn i⟩
  refine ⟨hc,fun j=>j.property,host_partition H U hc hn,host_coalition_exact H U hc he,trim_count S,?_⟩
  rw [host_card]
  exact le_trans (trim_cost S) (host_order_lower part label)

end GlobalCoalition

#print axioms GlobalCoalition.cluster_dom_iff
#print axioms GlobalCoalition.cluster_global_iff
#print axioms GlobalCoalition.complement_global
#print axioms GlobalCoalition.no_isolates_of_partition
#print axioms GlobalCoalition.host_part_surjective
#print axioms GlobalCoalition.host_label_surjective
#print axioms GlobalCoalition.cover_nontrivial
#print axioms GlobalCoalition.host_block_hits
#print axioms GlobalCoalition.host_no_global
#print axioms GlobalCoalition.host_union_iff
#print axioms GlobalCoalition.host_coalition_exact
#print axioms GlobalCoalition.host_partition
#print axioms GlobalCoalition.all_independent_cover
#print axioms GlobalCoalition.finite_cluster_realization
#print axioms GlobalCoalition.missing_iff
#print axioms GlobalCoalition.host_missing_cover
#print axioms GlobalCoalition.host_card
#print axioms GlobalCoalition.host_order_lower
#print axioms GlobalCoalition.edgeAdj_symm
#print axioms GlobalCoalition.minimal_edge_cover
#print axioms GlobalCoalition.star_center_map
#print axioms GlobalCoalition.center_mem
#print axioms GlobalCoalition.leaf_mem
#print axioms GlobalCoalition.card_centers_leaves
#print axioms GlobalCoalition.hits_iff
#print axioms GlobalCoalition.hits_card
#print axioms GlobalCoalition.partition_star_charge
#print axioms GlobalCoalition.coalition_resource_bound
#print axioms GlobalCoalition.prefix_card
#print axioms GlobalCoalition.sorted_subset_sum
#print axioms GlobalCoalition.exact_sorted_upper
#print axioms GlobalCoalition.lower_center_hits
#print axioms GlobalCoalition.lower_singleton_hits
#print axioms GlobalCoalition.lower_part_surj
#print axioms GlobalCoalition.lower_class_surj
#print axioms GlobalCoalition.lower_partition
#print axioms GlobalCoalition.lower_classes_card
#print axioms GlobalCoalition.vert_part_card
#print axioms GlobalCoalition.partner_complement
#print axioms GlobalCoalition.partition_complement
#print axioms GlobalCoalition.admissible_iff
#print axioms GlobalCoalition.objective_source
#print axioms GlobalCoalition.admissible_nonempty
#print axioms GlobalCoalition.optimum_upper
#print axioms GlobalCoalition.optimum_attained
#print axioms GlobalCoalition.conj54_upper
#print axioms GlobalCoalition.conj54_attainment
#print axioms GlobalCoalition.completeMultipartite_adj
#print axioms GlobalCoalition.block_relabel
#print axioms GlobalCoalition.partition_relabel
#print axioms GlobalCoalition.exact_conj54
#print axioms GlobalCoalition.cluster_singleton_not_dom
#print axioms GlobalCoalition.cluster_ordinary_equiv
#print axioms GlobalCoalition.exact_cluster_ordinary
#print axioms GlobalCoalition.trim_cover
#print axioms GlobalCoalition.trim_count
#print axioms GlobalCoalition.trim_cost
#print axioms GlobalCoalition.cluster_host_reduction
