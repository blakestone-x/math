import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

open Finset
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000
namespace TwoRegularRelay
variable {V : Type*} [DecidableEq V]

structure TwoRegular (V : Type*) [DecidableEq V] where
  nbr : V → Finset V
  deg : ∀ v, (nbr v).card=2
  loopless : ∀ v, v ∉ nbr v
  symm : ∀ u v, u ∈ nbr v ↔ v ∈ nbr u

namespace TwoRegular
variable (H : TwoRegular V)

def GAdj (u v : V) : Prop := u≠v ∧ u∉H.nbr v
instance : DecidableRel H.GAdj := fun _ _ => by unfold GAdj; infer_instance

def B (r : V) : Finset V := H.nbr r
def M (r v : V) : Finset V := H.nbr v \ insert r (H.B r)
def R (r v : V) : Finset V := H.B r \ insert v (H.nbr v)

theorem pair_neighbors {r a b : V} (ha : a∈H.nbr r) (hb : b∈H.nbr r) (hne : a≠b) :
    H.nbr r={a,b} := by
  symm
  apply eq_of_subset_of_card_le
  · intro x hx
    simp only [mem_insert,mem_singleton] at hx
    rcases hx with rfl|rfl <;> assumption
  · simp [H.deg,hne]

theorem no_third {r a b c : V} (ha : a∈H.nbr r) (hb : b∈H.nbr r) (hc : c∈H.nbr r)
    (hab : a≠b) (hac : a≠c) (hbc : b≠c) : False := by
  rw [H.pair_neighbors ha hb hab] at hc
  simp [Ne.symm hac,Ne.symm hbc] at hc

theorem mem_M {r v i : V} : i∈H.M r v ↔ i∈H.nbr v ∧ i≠r ∧ i∉H.B r := by simp [M]
theorem mem_R {r v b : V} : b∈H.R r v ↔ b∈H.B r ∧ b≠v ∧ b∉H.nbr v := by simp [R]

theorem M_card_le (r v : V) : (H.M r v).card≤2 := by
  rw [← H.deg v]
  exact card_le_card (sdiff_subset)

theorem R_card_le (r v : V) : (H.R r v).card≤2 := by
  rw [← H.deg r]
  exact card_le_card sdiff_subset

theorem card_M_eq_R (r v : V) : (H.M r v).card=(H.R r v).card := by
  have hn : r∉H.B r := H.loopless r
  have hv : v∉H.nbr v := H.loopless v
  have e1 : (H.nbr v) ∩ insert r (H.B r) =
      if v∈H.B r then insert r ((H.nbr v)∩H.B r) else (H.nbr v)∩H.B r := by
    ext x
    by_cases h : v∈H.B r
    · have hr : r∈H.nbr v := (H.symm _ _).2 h
      simp [h,mem_inter,mem_insert]
      aesop
    · have hr : r∉H.nbr v := fun hr => h ((H.symm _ _).1 hr)
      simp [h,mem_inter,mem_insert]
      aesop
  have e2 : (H.B r) ∩ insert v (H.nbr v) =
      if v∈H.B r then insert v ((H.nbr v)∩H.B r) else (H.nbr v)∩H.B r := by
    ext x
    by_cases h : v∈H.B r <;> simp [h,mem_inter,mem_insert] <;> aesop
  have e3 : (insert r (H.B r)) ∩ H.nbr v = H.nbr v ∩ insert r (H.B r) := inter_comm _ _
  have e4 : insert v (H.nbr v) ∩ H.B r = H.B r ∩ insert v (H.nbr v) := inter_comm _ _
  unfold M R
  rw [card_sdiff,card_sdiff,e3,e4,e1,e2,H.deg v]
  change 2-(if v∈H.B r then insert r ((H.nbr v)∩H.B r) else _).card =
    (H.B r).card - (if v∈H.B r then insert v ((H.nbr v)∩H.B r) else _).card
  rw [B,H.deg r]
  by_cases h : v∈H.nbr r
  · have hnr : r∉H.nbr v∩H.nbr r := fun hh => hn (mem_inter.mp hh).2
    have hnv : v∉H.nbr v∩H.nbr r := fun hh => hv (mem_inter.mp hh).1
    simp [h,card_insert_of_notMem hnr,card_insert_of_notMem hnv]
  · simp [h]

theorem relay_distinct {r v i b : V} (hi : i∈H.M r v) (hb : b∈H.R r v) : i≠b := by
  intro h
  exact (H.mem_M.1 hi).2.2 (h ▸ (H.mem_R.1 hb).1)

theorem each_row_at_most_one_bad {r v i b c : V}
    (hi : i∈H.M r v) (hb : b∈H.R r v) (hc : c∈H.R r v) (hne : b≠c)
    (hib : b∈H.nbr i) (hic : c∈H.nbr i) : False := by
  exact H.no_third ((H.symm _ _).1 (H.mem_M.1 hi).1) hib hic
    (Ne.symm (H.mem_R.1 hb).2.1) (Ne.symm (H.mem_R.1 hc).2.1) hne

theorem each_col_at_most_one_bad {r v i j b : V}
    (hi : i∈H.M r v) (hj : j∈H.M r v) (hb : b∈H.R r v) (hne : i≠j)
    (hbi : b∈H.nbr i) (hbj : b∈H.nbr j) : False := by
  exact H.no_third ((H.symm _ _).1 (H.mem_R.1 hb).1)
    ((H.symm _ _).1 hbi) ((H.symm _ _).1 hbj)
    (Ne.symm (H.mem_M.1 hi).2.1) (Ne.symm (H.mem_M.1 hj).2.1) hne

def RelayMatching (r v : V) (f : V → V) : Prop :=
  Set.InjOn f ↑(H.M r v) ∧ ∀ i∈H.M r v, f i∈H.R r v ∧ f i∉H.nbr i

theorem matching_empty (r v : V) (h : (H.M r v).card=0) :
    ∃ f, H.RelayMatching r v f := by
  have he := card_eq_zero.mp h
  exact ⟨fun _ => r,by simp [RelayMatching,he,Set.InjOn]⟩

theorem matching_two (r v : V) (h : (H.M r v).card=2) :
    ∃ f, H.RelayMatching r v f := by
  obtain ⟨i,j,hij,hM⟩ := card_eq_two.mp h
  obtain ⟨b,c,hbc,hR⟩ := card_eq_two.mp ((H.card_M_eq_R r v).symm.trans h)
  have hi : i∈H.M r v := by simp [hM]
  have hj : j∈H.M r v := by simp [hM]
  have hb : b∈H.R r v := by simp [hR]
  have hc : c∈H.R r v := by simp [hR]
  have hmatch (b' c' : V) (hb' : b'∈H.R r v) (hc' : c'∈H.R r v)
      (hne : b'≠c') (hib : b'∉H.nbr i) (hjc : c'∉H.nbr j) :
      ∃ f, H.RelayMatching r v f := by
    refine ⟨fun x=>if x=i then b' else c',?_⟩
    constructor
    · intro x hx y hy he
      have hx' : x=i ∨ x=j := by simpa [hM] using hx
      have hy' : y=i ∨ y=j := by simpa [hM] using hy
      rcases hx' with rfl|rfl <;> rcases hy' with rfl|rfl
      · rfl
      · simp [Ne.symm hij,hne] at he
      · simp [Ne.symm hij,Ne.symm hne] at he
      · rfl
    · intro x hx
      have hx' : x=i ∨ x=j := by simpa [hM] using hx
      rcases hx' with rfl|rfl
      · simp [hb',hib]
      · simp [Ne.symm hij,hc',hjc]
  by_cases hib : b∈H.nbr i
  · have hic : c∉H.nbr i := fun h' => H.each_row_at_most_one_bad hi hb hc hbc hib h'
    have hjb : b∉H.nbr j := fun h' => H.each_col_at_most_one_bad hi hj hb hij hib h'
    exact hmatch c b hc hb hbc.symm hic hjb
  · by_cases hjc : c∈H.nbr j
    · have hic : c∉H.nbr i := fun h' => H.each_col_at_most_one_bad hi hj hc hij h' hjc
      have hjb : b∉H.nbr j := fun h' => H.each_row_at_most_one_bad hj hb hc hbc h' hjc
      exact hmatch c b hc hb hbc.symm hic hjb
    · exact hmatch b c hb hc hbc hib hjc

def C4Root (r : V) : Prop :=
  ∃ a b c, ({r,a,b,c} : Finset V).card=4 ∧ H.nbr r={a,c} ∧
    H.nbr a={r,b} ∧ H.nbr b={a,c} ∧ H.nbr c={b,r}

def C5Root (r : V) : Prop :=
  ∃ a b c d, ({r,a,b,c,d} : Finset V).card=5 ∧ H.nbr r={a,d} ∧
    H.nbr a={r,b} ∧ H.nbr b={a,c} ∧ H.nbr c={b,d} ∧ H.nbr d={c,r}

theorem matching_one_or_small_cycle (r v : V) (hvr : v≠r) (h : (H.M r v).card=1) :
    (∃ f, H.RelayMatching r v f) ∨ H.C4Root r ∨ H.C5Root r := by
  obtain ⟨i,hM⟩ := card_eq_one.mp h
  obtain ⟨b,hR⟩ := card_eq_one.mp ((H.card_M_eq_R r v).symm.trans h)
  have hi : i∈H.M r v := by simp [hM]
  have hb : b∈H.R r v := by simp [hR]
  obtain ⟨hiv,hir,hiB⟩ := H.mem_M.1 hi
  obtain ⟨hbB,hbv,hbNv⟩ := H.mem_R.1 hb
  have hib := H.relay_distinct hi hb
  have hbr : b≠r := fun he => H.loopless r (he ▸ hbB)
  have hiv' : i≠v := fun he => H.loopless v (he ▸ hiv)
  by_cases hbi : b∈H.nbr i
  · right
    by_cases hvB : v∈H.B r
    · left
      have hrv : r∈H.nbr v := (H.symm _ _).2 hvB
      have hvi : v∈H.nbr i := (H.symm _ _).1 hiv
      have hri : r∈H.nbr b := (H.symm _ _).1 hbB
      have hib' : i∈H.nbr b := (H.symm _ _).1 hbi
      refine ⟨v,i,b,?_,H.pair_neighbors hvB hbB hbv.symm,
        H.pair_neighbors hrv hiv hir.symm,
        H.pair_neighbors hvi hbi hbv.symm,
        H.pair_neighbors hib' hri hir⟩
      simp [hvr.symm,hir.symm,hbr.symm,hiv'.symm,hbv.symm,hib]
    · right
      have hrv : r∉H.nbr v := fun hh => hvB ((H.symm _ _).1 hh)
      obtain ⟨j,k,hjk,hN⟩ := card_eq_two.mp (H.deg v)
      have hji : i=j ∨ i=k := by simpa [hN] using hiv
      have hother : ∃ a, a≠i ∧ a∈H.nbr v := by
        rcases hji with rfl|rfl
        · exact ⟨k,hjk.symm,by simp [hN]⟩
        · exact ⟨j,hjk,by simp [hN]⟩
      obtain ⟨a,hai,hav⟩ := hother
      have har : a≠r := fun he => hrv (he ▸ hav)
      have haB : a∈H.B r := by
        by_contra ha
        have haM : a∈H.M r v := H.mem_M.2 ⟨hav,har,ha⟩
        rw [hM,mem_singleton] at haM
        exact hai haM
      have hab : a≠b := fun he => hbNv (he ▸ hav)
      have hav' : a≠v := fun he => H.loopless v (he ▸ hav)
      refine ⟨a,v,i,b,?_,H.pair_neighbors haB hbB hab,
        H.pair_neighbors ((H.symm _ _).1 haB) ((H.symm _ _).1 hav) hvr.symm,
        H.pair_neighbors hav hiv hai,
        H.pair_neighbors ((H.symm _ _).1 hiv) hbi hbv.symm,
        H.pair_neighbors ((H.symm _ _).1 hbi) ((H.symm _ _).1 hbB) hir⟩
      simp [har.symm,hvr.symm,hir.symm,hbr.symm,hav',hai,hab,hiv'.symm,hbv.symm,hib]
  · left
    refine ⟨fun _=>b,?_⟩
    constructor
    · intro x hx y hy _
      rw [hM] at hx hy
      have hx' : x=i := by simpa using hx
      have hy' : y=i := by simpa using hy
      exact hx'.trans hy'.symm
    · intro x hx
      rw [hM,mem_singleton] at hx
      subst x
      exact ⟨hb,hbi⟩

theorem relay_matching_exists (r v : V) (hvr : v≠r)
    (h4 : ¬H.C4Root r) (h5 : ¬H.C5Root r) : ∃ f, H.RelayMatching r v f := by
  have h := H.M_card_le r v
  have hc : (H.M r v).card=0 ∨ (H.M r v).card=1 ∨ (H.M r v).card=2 := by omega
  rcases hc with h0|h1|h2
  · exact H.matching_empty r v h0
  · rcases H.matching_one_or_small_cycle r v hvr h1 with hh|hh|hh
    · exact hh
    · exact False.elim (h4 hh)
    · exact False.elim (h5 hh)
  · exact H.matching_two r v h2

variable [Fintype V]

def A (r : V) : Finset V := univ \ insert r (H.B r)

theorem mem_A {r i : V} : i∈H.A r ↔ i≠r ∧ i∉H.B r := by simp [A]

theorem A_card (r : V) : (H.A r).card = Fintype.card V-3 := by
  rw [A,B,card_sdiff_of_subset (subset_univ _),card_univ,card_insert_of_notMem (H.loopless r),H.deg]
  
def parent (r i : V) (f : V → V → V) (v : V) : V :=
  if v=r then r else if v=i then r else if i∈H.nbr v then f v i else i

theorem parent_root (r i : V) (f : V → V → V) : H.parent r i f r=r := by simp [parent]
theorem parent_color (r i : V) (f : V → V → V) : H.parent r i f i=r := by simp [parent]

theorem parent_relay {r i v : V} (f : V → V → V)
    (hi : i∈H.A r) (hv : v≠r) (hiv : i∈H.nbr v)
    (hf : H.RelayMatching r v (f v)) :
    H.parent r i f (f v i)=i := by
  have hm : i∈H.M r v := H.mem_M.2 ⟨hiv,(H.mem_A.1 hi).1,(H.mem_A.1 hi).2⟩
  obtain ⟨hb,hn⟩ := hf.2 i hm
  have hbr : f v i≠r := fun h => H.loopless r (h ▸ (H.mem_R.1 hb).1)
  have hbi : f v i≠i := (H.relay_distinct hm hb).symm
  have hin : i∉H.nbr (f v i) := fun h => hn ((H.symm _ _).1 h)
  simp [parent,hbr,hbi,hin]

theorem parent_edge {r i : V} (f : V → V → V)
    (hi : i∈H.A r) (hf : ∀ v≠r,H.RelayMatching r v (f v)) :
    ∀ v≠r,H.GAdj (H.parent r i f v) v := by
  intro v hvr
  by_cases hvi : v=i
  · subst v
    rw [parent_color]
    exact ⟨hvr.symm,fun h => (H.mem_A.1 hi).2 ((H.symm _ _).1 h)⟩
  · by_cases hiv : i∈H.nbr v
    · have hm : i∈H.M r v := H.mem_M.2 ⟨hiv,(H.mem_A.1 hi).1,(H.mem_A.1 hi).2⟩
      have hb := (H.mem_R.1 ((hf v hvr).2 i hm).1)
      simp [parent,hvr,hvi,hiv,GAdj,hb.2.1,hb.2.2]
    · simp [parent,hvr,hvi,hiv,GAdj,Ne.symm hvi]

theorem parent_depth_three {r i : V} (f : V → V → V)
    (hi : i∈H.A r) (v : V) (hf : v≠r → H.RelayMatching r v (f v)) :
    H.parent r i f (H.parent r i f (H.parent r i f v))=r := by
  by_cases hvr : v=r
  · subst v
    simp [parent_root]
  · by_cases hvi : v=i
    · subst v
      rw [parent_color,parent_root,parent_root]
    · by_cases hiv : i∈H.nbr v
      · have he : H.parent r i f v = f v i := by simp [parent,hvr,hvi,hiv]
        rw [he,H.parent_relay f hi hvr hiv (hf hvr),parent_color]
      · have he : H.parent r i f v = i := by simp [parent,hvr,hvi,hiv]
        rw [he,parent_color,parent_root]

def interior4 (p : V → V) (r v : V) : Finset V :=
  {p v,p (p v),p (p (p v))} \ {r,v}

theorem interior_parent_formula {r i : V} (f : V → V → V)
    (hi : i∈H.A r) (v : V) (hf : v≠r → H.RelayMatching r v (f v)) :
    interior4 (H.parent r i f) r v =
      if v=r ∨ v=i then ∅ else if i∈H.nbr v then {i,f v i} else {i} := by
  by_cases hvr : v=r
  · subst v
    simp [interior4,parent_root]
  · by_cases hvi : v=i
    · subst v
      simp [interior4,parent_root,parent_color]
    · by_cases hiv : i∈H.nbr v
      · have hm : i∈H.M r v := H.mem_M.2 ⟨hiv,(H.mem_A.1 hi).1,(H.mem_A.1 hi).2⟩
        have hb := H.mem_R.1 ((hf hvr).2 i hm).1
        have hbr : f v i≠r := fun he => H.loopless r (he ▸ hb.1)
        have he : H.parent r i f v = f v i := by simp [parent,hvr,hvi,hiv]
        rw [if_neg (not_or.mpr ⟨hvr,hvi⟩),if_pos hiv]
        unfold interior4
        rw [he,H.parent_relay f hi hvr hiv (hf hvr),parent_color]
        have hir := (H.mem_A.1 hi).1
        ext x
        by_cases hx : x=r
        · subst x
          simp [hir.symm,hbr.symm]
        · by_cases hxv : x=v
          · subst x
            simp [hvi,Ne.symm hb.2.1]
          · simp [hx,hxv,or_comm]
      · have he : H.parent r i f v = i := by simp [parent,hvr,hvi,hiv]
        rw [if_neg (not_or.mpr ⟨hvr,hvi⟩),if_neg hiv]
        unfold interior4
        rw [he,parent_color,parent_root]
        have hir := (H.mem_A.1 hi).1
        ext x
        by_cases hx : x=r
        · subst x
          simp [hir.symm]
        · by_cases hxv : x=v
          · subst x
            simp [hvi]
          · simp [hx,hxv]

theorem ordinary_independence {r i j : V} (f : V → V → V)
    (hi : i∈H.A r) (hj : j∈H.A r) (hij : i≠j) (v : V)
    (hf : v≠r → H.RelayMatching r v (f v)) :
    Disjoint (interior4 (H.parent r i f) r v) (interior4 (H.parent r j f) r v) := by
  rw [H.interior_parent_formula f hi v hf,H.interior_parent_formula f hj v hf]
  by_cases hvr : v=r
  · simp [hvr]
  · by_cases hvi : v=i
    · simp [hvi]
    · by_cases hvj : v=j
      · simp [hvj]
      · rw [if_neg (not_or.mpr ⟨hvr,hvi⟩),if_neg (not_or.mpr ⟨hvr,hvj⟩)]
        by_cases hiv : i∈H.nbr v <;> by_cases hjv : j∈H.nbr v
        · rw [if_pos hiv,if_pos hjv]
          have him : i∈H.M r v := H.mem_M.2 ⟨hiv,(H.mem_A.1 hi).1,(H.mem_A.1 hi).2⟩
          have hjm : j∈H.M r v := H.mem_M.2 ⟨hjv,(H.mem_A.1 hj).1,(H.mem_A.1 hj).2⟩
          have hir := (H.mem_R.1 ((hf hvr).2 i him).1).1
          have hjr := (H.mem_R.1 ((hf hvr).2 j hjm).1).1
          have hne : f v i≠f v j := fun h => hij ((hf hvr).1 him hjm h)
          have hijr : i≠f v j := fun h => (H.mem_A.1 hi).2 (h ▸ hjr)
          have hjir : j≠f v i := fun h => (H.mem_A.1 hj).2 (h ▸ hir)
          simp [hij.symm,hjir,hijr.symm,hne.symm]
        · rw [if_pos hiv,if_neg hjv]
          have him : i∈H.M r v := H.mem_M.2 ⟨hiv,(H.mem_A.1 hi).1,(H.mem_A.1 hi).2⟩
          have hir := (H.mem_R.1 ((hf hvr).2 i him).1).1
          have hjir : j≠f v i := fun h => (H.mem_A.1 hj).2 (h ▸ hir)
          simp [hij.symm,hjir]
        · rw [if_neg hiv,if_pos hjv]
          have hjm : j∈H.M r v := H.mem_M.2 ⟨hjv,(H.mem_A.1 hj).1,(H.mem_A.1 hj).2⟩
          have hjr := (H.mem_R.1 ((hf hvr).2 j hjm).1).1
          have hijr : i≠f v j := fun h => (H.mem_A.1 hi).2 (h ▸ hjr)
          simp [hij,hijr]
        · simp [hiv,hjv,hij]

theorem ordinary_root_family (r : V) (h4 : ¬H.C4Root r) (h5 : ¬H.C5Root r) :
    ∃ P : V → V → V,
      (∀ i∈H.A r, P i r=r ∧ (∀ v≠r,H.GAdj (P i v) v) ∧
        ∀ v,P i (P i (P i v))=r) ∧
      (∀ i∈H.A r, ∀ j∈H.A r, i≠j → ∀ v,Disjoint (interior4 (P i) r v) (interior4 (P j) r v)) := by
  classical
  let f : V → V → V := fun v => if hv : v≠r then Classical.choose (H.relay_matching_exists r v hv h4 h5) else fun _=>r
  have hf : ∀ v≠r,H.RelayMatching r v (f v) := by
    intro v hv
    simpa [f,hv] using Classical.choose_spec (H.relay_matching_exists r v hv h4 h5)
  exact ⟨fun i => H.parent r i f,
    fun i hi => ⟨H.parent_root r i f,H.parent_edge f hi hf,fun v => H.parent_depth_three f hi v (hf v)⟩,
    fun i hi j hj hne v => H.ordinary_independence f hi hj hne v (hf v)⟩

theorem cycle5_nodup {r a b c d : V} (h : ({r,a,b,c,d} : Finset V).card=5) :
    [r,a,b,c,d].Nodup := by
  have h' : [r,a,b,c,d].dedup.length=5 := by rw [← List.card_toFinset]; simpa using h
  exact List.dedup_eq_self.mp ((List.dedup_sublist [r,a,b,c,d]).eq_of_length (by simpa using h'))

theorem singleton_matching {r v i b : V} (hM : H.M r v={i}) (hR : H.R r v={b})
    (hn : b∉H.nbr i) : H.RelayMatching r v (fun _ => b) := by
  constructor
  · intro x hx y hy _
    have hx' : x=i := by simpa [hM] using hx
    have hy' : y=i := by simpa [hM] using hy
    exact hx'.trans hy'.symm
  · intro x hx
    have hx' : x=i := by simpa [hM] using hx
    subst x
    simp [hR,hn]

theorem parent_edge_local {r i v : V} (f : V → V → V) (hi : i∈H.A r) (hvr : v≠r)
    (hf : ∀ i∈H.M r v, f v i∈H.R r v) : H.GAdj (H.parent r i f v) v := by
  by_cases hvi : v=i
  · subst v
    rw [parent_color]
    exact ⟨hvr.symm,fun h => (H.mem_A.1 hi).2 ((H.symm _ _).1 h)⟩
  · by_cases hiv : i∈H.nbr v
    · have hm : i∈H.M r v := H.mem_M.2 ⟨hiv,(H.mem_A.1 hi).1,(H.mem_A.1 hi).2⟩
      have hb := H.mem_R.1 (hf i hm)
      simp [parent,hvr,hvi,hiv,GAdj,hb.2.1,hb.2.2]
    · simp [parent,hvr,hvi,hiv,GAdj,Ne.symm hvi]

theorem exceptional_independence {r a b c d : V} (P : V → V → V)
    (hB : H.B r={a,d})
    (hform : ∀ i∈H.A r, interior4 (P i) r b =
      if i=b then ∅ else if i=c then {a,c,d} else {i})
    (i j : V) (hi : i∈H.A r) (hj : j∈H.A r) (hne : i≠j) :
    Disjoint (interior4 (P i) r b) (interior4 (P j) r b) := by
  have hia : i≠a := fun h => (H.mem_A.1 hi).2 (by simp [hB,h])
  have hid : i≠d := fun h => (H.mem_A.1 hi).2 (by simp [hB,h])
  have hja : j≠a := fun h => (H.mem_A.1 hj).2 (by simp [hB,h])
  have hjd : j≠d := fun h => (H.mem_A.1 hj).2 (by simp [hB,h])
  rw [hform i hi,hform j hj]
  by_cases hib : i=b
  · simp [hib]
  · by_cases hjb : j=b
    · simp [hjb]
    · by_cases hic : i=c
      · have hjc : j≠c := fun e => hne (hic.trans e.symm)
        rw [if_neg hib,if_pos hic,if_neg hjb,if_neg hjc]
        simp [hja,hjc,hjd]
      · by_cases hjc : j=c
        · rw [if_neg hib,if_neg hic,if_neg hjb,if_pos hjc]
          simp [hia,hic,hid]
        · simp [hib,hjb,hic,hjc,hne]

theorem five_cycle_root_family (r : V) (h5 : H.C5Root r) :
    ∃ P : V → V → V,
      (∀ i∈H.A r, P i r=r ∧ (∀ v≠r,H.GAdj (P i v) v) ∧
        ∀ v,P i (P i (P i (P i v)))=r) ∧
      (∀ i∈H.A r, ∀ j∈H.A r, i≠j → ∀ v,Disjoint (interior4 (P i) r v) (interior4 (P j) r v)) := by
  classical
  obtain ⟨a,b,c,d,hcard,hNr,hNa,hNb,hNc,hNd⟩ := h5
  have hN := cycle5_nodup hcard
  simp only [List.nodup_cons,List.mem_cons,List.mem_singleton,List.not_mem_nil,or_false,true_and,not_or,and_true] at hN
  have hra : r≠a := by tauto
  have hrb : r≠b := by tauto
  have hrc : r≠c := by tauto
  have hrd : r≠d := by tauto
  have hab : a≠b := by tauto
  have hac : a≠c := by tauto
  have had : a≠d := by tauto
  have hbc : b≠c := by tauto
  have hbd : b≠d := by tauto
  have hcd : c≠d := by tauto
  have hB : H.B r={a,d} := hNr
  have hAb : b∈H.A r := H.mem_A.2 ⟨hrb.symm,by simp [hB,hab.symm,hbd]⟩
  have hAc : c∈H.A r := H.mem_A.2 ⟨hrc.symm,by simp [hB,hac.symm,hcd]⟩
  have hMa : H.M r a={b} := by ext x; simp [M,hNa,hB,hrb,hrb.symm,hab.symm,hbd]; aesop
  have hRa : H.R r a={d} := by ext x; simp [R,hNa,hB,had,had.symm,hrd.symm,hbd.symm]; aesop
  have hMb : H.M r b={c} := by ext x; simp [M,hNb,hB,hac,hac.symm,hrc.symm,hcd]; aesop
  have hRb : H.R r b={d} := by ext x; simp [R,hNb,hB,had.symm,hbd.symm,hcd.symm]; aesop
  have hMc : H.M r c={b} := by ext x; simp [M,hNc,hB,hab.symm,hrb.symm,hbd]; aesop
  have hRc : H.R r c={a} := by ext x; simp [R,hNc,hB,hac,hab,had]; aesop
  have hMd : H.M r d={c} := by ext x; simp [M,hNd,hB,hrc.symm,hac.symm,hcd]; aesop
  have hRd : H.R r d={a} := by ext x; simp [R,hNd,hB,had,hac,hra.symm]; aesop
  have hnormal : ∀ v, v≠r → v≠b → v≠c → ∃ f, H.RelayMatching r v f := by
    intro v hvr hvb hvc
    by_cases hva : v=a
    · subst v
      exact ⟨fun _=>d,H.singleton_matching hMa hRa (by simp [hNb,had.symm,hcd.symm])⟩
    · by_cases hvd : v=d
      · subst v
        exact ⟨fun _=>a,H.singleton_matching hMd hRd (by simp [hNc,hab,had])⟩
      · have hn : r∉H.nbr v ∧ a∉H.nbr v ∧ d∉H.nbr v := by
          refine ⟨fun h=>?_,fun h=>?_,fun h=>?_⟩
          · have h' := (H.symm _ _).1 h
            simp [hNr,hva,hvd] at h'
          · have h' := (H.symm _ _).1 h
            simp [hNa,hvr,hvb] at h'
          · have h' := (H.symm _ _).1 h
            simp [hNd,hvc,hvr] at h'
        have hem : H.M r v=H.nbr v := by
          ext x
          simp [M,hB]
          intro hx
          exact ⟨fun h => hn.1 (h ▸ hx),fun h => hn.2.1 (h ▸ hx),fun h => hn.2.2 (h ▸ hx)⟩
        exact H.matching_two r v (by rw [hem,H.deg])
  let f : V → V → V := fun v =>
    if hvb : v=b then fun _=>d else if hvc : v=c then fun _=>a else
    if hvr : v=r then fun _=>r else Classical.choose (hnormal v hvr hvb hvc)
  have hfNormal : ∀ v, v≠r → v≠b → v≠c → H.RelayMatching r v (f v) := by
    intro v hvr hvb hvc
    simpa [f,hvr,hvb,hvc] using Classical.choose_spec (hnormal v hvr hvb hvc)
  have hfb : ∀ i, f b i=d := by intro i; simp [f]
  have hfc : ∀ i, f c i=a := by intro i; simp [f,hbc.symm]
  have hfac : f a b=d := by
    have hh := (hfNormal a hra.symm hab hac).2 b (by simp [hMa])
    simpa [hRa] using hh.1
  have hfdc : f d c=a := by
    have hh := (hfNormal d hrd.symm hbd.symm hcd.symm).2 c (by simp [hMd])
    simpa [hRd] using hh.1
  have hfWeak : ∀ v≠r, ∀ i∈H.M r v, f v i∈H.R r v := by
    intro v hv i hi
    by_cases hvb : v=b
    · subst v; simp [hfb,hRb]
    · by_cases hvc : v=c
      · subst v; simp [hfc,hRc]
      · exact ((hfNormal v hv hvb hvc).2 i hi).1
  let P := fun i => H.parent r i f
  have Proot : ∀ i, P i r=r := fun i => H.parent_root r i f
  have Pcolor : ∀ i, P i i=r := fun i => H.parent_color r i f
  have Pc_b : P c b=d := by simp [P,parent,hrb.symm,hbc,hNb,hfb]
  have Pc_d : P c d=a := by simp [P,parent,hrd.symm,hcd.symm,hNd,hfdc]
  have Pc_a : P c a=c := by simp [P,parent,hra.symm,hac,hNa,hrc.symm,hbc.symm]
  have Pb_c : P b c=a := by simp [P,parent,hrc.symm,hbc.symm,hNc,hfc]
  have Pb_a : P b a=d := by simp [P,parent,hra.symm,hab,hNa,hfac]
  have Pb_d : P b d=b := by simp [P,parent,hrd.symm,hbd.symm,hNd,hbc,hrb.symm]
  have Pnormal_b (i : V) (hi : i∈H.A r) (hib : i≠b) (hic : i≠c) : P i b=i := by
    have hia : i≠a := fun he => (H.mem_A.1 hi).2 (by simp [hB,he])
    simp [P,parent,hrb.symm,hib.symm,hNb,hia,hic]
  have Pnormal_c (i : V) (hi : i∈H.A r) (hib : i≠b) (hic : i≠c) : P i c=i := by
    have hid : i≠d := fun he => (H.mem_A.1 hi).2 (by simp [hB,he])
    simp [P,parent,hrc.symm,hic.symm,hNc,hib,hid]
  have hbform : ∀ i∈H.A r, interior4 (P i) r b =
        if i=b then ∅ else if i=c then {a,c,d} else {i} := by
    intro i hi
    by_cases hib : i=b
    · subst i
      simp [interior4,Pcolor,Proot]
    · by_cases hic : i=c
      · subst i
        rw [if_neg hbc.symm,if_pos rfl]
        simp [interior4,Pc_b,Pc_d,Pc_a,hra.symm,hrc.symm,hrd.symm,hab,hbc.symm,hbd.symm,had,hac,hcd]
        ext x
        simp [or_comm,or_left_comm,or_assoc]
        rintro (rfl|rfl|rfl) <;> simp [hra.symm,hrc.symm,hrd.symm,hab,hbc.symm,hbd.symm]
      · rw [if_neg hib,if_neg hic]
        simp [interior4,Pnormal_b i hi hib hic,Pcolor,Proot]
        ext x
        by_cases hx : x=i
        · subst x; simp [(H.mem_A.1 hi).1,hib]
        · simp [hx]; tauto
  have hcform : ∀ i∈H.A r, interior4 (P i) r c =
        if i=c then ∅ else if i=b then {a,b,d} else {i} := by
    intro i hi
    by_cases hic : i=c
    · subst i
      simp [interior4,Pcolor,Proot]
    · by_cases hib : i=b
      · subst i
        rw [if_neg hbc,if_pos rfl]
        simp [interior4,Pb_c,Pb_a,Pb_d,hra.symm,hrb.symm,hrd.symm,hac,hbc,hcd.symm,hab,had,hbd]
        ext x
        simp [or_comm,or_left_comm,or_assoc]
        rintro (rfl|rfl|rfl) <;> simp [hra.symm,hrb.symm,hrd.symm,hac,hbc,hcd.symm]
      · rw [if_neg hic,if_neg hib]
        simp [interior4,Pnormal_c i hi hib hic,Pcolor,Proot]
        ext x
        by_cases hx : x=i
        · subst x; simp [(H.mem_A.1 hi).1,hic]
        · simp [hx]; tauto
  refine ⟨P,?_,?_⟩
  · intro i hi
    refine ⟨Proot i,fun v hv=>H.parent_edge_local f hi hv (hfWeak v hv),?_⟩
    intro v
    by_cases hvb : v=b
    · subst v
      by_cases hib : i=b
      · subst i
        rw [Pcolor,Proot,Proot,Proot]
      · by_cases hic : i=c
        · subst i
          rw [Pc_b,Pc_d,Pc_a,Pcolor]
        · rw [Pnormal_b i hi hib hic,Pcolor,Proot,Proot]
    · by_cases hvc : v=c
      · subst v
        by_cases hic : i=c
        · subst i
          rw [Pcolor,Proot,Proot,Proot]
        · by_cases hib : i=b
          · subst i
            rw [Pb_c,Pb_a,Pb_d,Pcolor]
          · rw [Pnormal_c i hi hib hic,Pcolor,Proot,Proot]
      · have hn := H.parent_depth_three f hi v (fun hvr => hfNormal v hvr hvb hvc)
        change P i (P i (P i v))=r at hn
        rw [hn,Proot]
  · intro i hi j hj hij v
    by_cases hvb : v=b
    · subst v
      exact H.exceptional_independence P hB hbform i j hi hj hij
    · by_cases hvc : v=c
      · subst v
        exact H.exceptional_independence P hB hcform i j hi hj hij
      · exact H.ordinary_independence f hi hj hij v (fun hvr=>hfNormal v hvr hvb hvc)

theorem root_family_non4 (r : V) (h4 : ¬H.C4Root r) :
    ∃ P : V → V → V,
      (∀ i∈H.A r, P i r=r ∧ (∀ v≠r,H.GAdj (P i v) v) ∧
        ∀ v,P i (P i (P i (P i v)))=r) ∧
      (∀ i∈H.A r, ∀ j∈H.A r, i≠j → ∀ v,Disjoint (interior4 (P i) r v) (interior4 (P j) r v)) := by
  by_cases h5 : H.C5Root r
  · exact H.five_cycle_root_family r h5
  · obtain ⟨P,hp,hi⟩ := H.ordinary_root_family r h4 h5
    refine ⟨P,?_ ,hi⟩
    intro i h
    refine ⟨(hp i h).1,(hp i h).2.1,?_⟩
    intro v
    rw [(hp i h).2.2 v,(hp i h).1]

theorem indexed_root_family_non4 (r : V) (h4 : ¬H.C4Root r) :
    ∃ P : Fin (Fintype.card V-3) → V → V,
      (∀ i, P i r=r ∧ (∀ v≠r,H.GAdj (P i v) v) ∧
        ∀ v,P i (P i (P i (P i v)))=r) ∧
      (∀ i j, i≠j → ∀ v,Disjoint (interior4 (P i) r v) (interior4 (P j) r v)) := by
  classical
  obtain ⟨P,hp,hi⟩ := H.root_family_non4 r h4
  let e : Fin (Fintype.card V-3) ≃ ↥(H.A r) := (Fintype.equivFinOfCardEq (by rw [Fintype.card_coe,H.A_card])).symm
  exact ⟨fun i=>P (e i),fun i=>hp _ (e i).property,fun i j hne=>hi _ (e i).property _ (e j).property
      (fun he=>hne (e.injective (Subtype.ext he)))⟩

end TwoRegular
end TwoRegularRelay

#print axioms TwoRegularRelay.TwoRegular.GAdj
#print axioms TwoRegularRelay.TwoRegular.B
#print axioms TwoRegularRelay.TwoRegular.M
#print axioms TwoRegularRelay.TwoRegular.R
#print axioms TwoRegularRelay.TwoRegular.pair_neighbors
#print axioms TwoRegularRelay.TwoRegular.no_third
#print axioms TwoRegularRelay.TwoRegular.mem_M
#print axioms TwoRegularRelay.TwoRegular.mem_R
#print axioms TwoRegularRelay.TwoRegular.M_card_le
#print axioms TwoRegularRelay.TwoRegular.R_card_le
#print axioms TwoRegularRelay.TwoRegular.card_M_eq_R
#print axioms TwoRegularRelay.TwoRegular.relay_distinct
#print axioms TwoRegularRelay.TwoRegular.each_row_at_most_one_bad
#print axioms TwoRegularRelay.TwoRegular.each_col_at_most_one_bad
#print axioms TwoRegularRelay.TwoRegular.RelayMatching
#print axioms TwoRegularRelay.TwoRegular.matching_empty
#print axioms TwoRegularRelay.TwoRegular.matching_two
#print axioms TwoRegularRelay.TwoRegular.C4Root
#print axioms TwoRegularRelay.TwoRegular.C5Root
#print axioms TwoRegularRelay.TwoRegular.matching_one_or_small_cycle
#print axioms TwoRegularRelay.TwoRegular.relay_matching_exists
#print axioms TwoRegularRelay.TwoRegular.A
#print axioms TwoRegularRelay.TwoRegular.mem_A
#print axioms TwoRegularRelay.TwoRegular.A_card
#print axioms TwoRegularRelay.TwoRegular.parent
#print axioms TwoRegularRelay.TwoRegular.parent_root
#print axioms TwoRegularRelay.TwoRegular.parent_color
#print axioms TwoRegularRelay.TwoRegular.parent_relay
#print axioms TwoRegularRelay.TwoRegular.parent_edge
#print axioms TwoRegularRelay.TwoRegular.parent_depth_three
#print axioms TwoRegularRelay.TwoRegular.interior4
#print axioms TwoRegularRelay.TwoRegular.interior_parent_formula
#print axioms TwoRegularRelay.TwoRegular.ordinary_independence
#print axioms TwoRegularRelay.TwoRegular.ordinary_root_family
#print axioms TwoRegularRelay.TwoRegular.cycle5_nodup
#print axioms TwoRegularRelay.TwoRegular.singleton_matching
#print axioms TwoRegularRelay.TwoRegular.parent_edge_local
#print axioms TwoRegularRelay.TwoRegular.exceptional_independence
#print axioms TwoRegularRelay.TwoRegular.five_cycle_root_family
#print axioms TwoRegularRelay.TwoRegular.root_family_non4
#print axioms TwoRegularRelay.TwoRegular.indexed_root_family_non4
