import Counting.Tree
import Mathlib.Data.List.Sublists
import Mathlib.Data.List.Sort
import Mathlib.Tactic

namespace A202062.Counting

def Primitive : Word → Prop
  | [] => True
  | [_] => True
  | a::b::w => a≠b ∧ Primitive (b::w)

def Desc (u : Word) : Word → Prop
  | [] => True
  | b::ds => Desc u ds ∧ b < (ds++u).headD 0

def DescentBlock (u ds : Word) : Prop :=
  Desc u ds ∧ Valid (ds++u) ∧ Primitive (ds++u)

theorem valid_cons {w : Word} (hn : w≠[]) (x : ℕ) :
    Valid (x::w) ↔ Valid w ∧ x≤rises w+1 ∧ forbidden w x=false := by
  cases w with
  | nil => contradiction
  | cons b w =>
    change ((Ascent (b::w) ∧ x≤rises (b::w)+1) ∧ (Avoids (b::w) ∧ forbidden (b::w) x=false)) ↔ _
    unfold Valid
    tauto

theorem primitive_cons {w : Word} (hn : w≠[]) (x : ℕ) :
    Primitive (x::w) ↔ x≠w.headD 0 ∧ Primitive w := by
  cases w with
  | nil => contradiction
  | cons b w => rfl

theorem le_peak_head (w : Word) : w.headD 0≤peak w := by
  cases w <;> simp [peak]

theorem peak_desc (u ds : Word) (h : Desc u ds) : peak (ds++u)=peak u := by
  induction ds with
  | nil => rfl
  | cons b ds ih =>
    have h' := h.2
    have hp := le_peak_head (ds++u)
    have hlt : b≤peak (ds++u) := by omega
    change max b (peak (ds++u))=peak u
    rw [max_eq_right hlt,ih h.1]

theorem legal_desc_subset (u ds : Word) (h : Desc u ds) :
    legalBelow (ds++u) ⊆ legalBelow u := by
  induction ds with
  | nil => exact fun _ h => h
  | cons b ds ih =>
    have hp := le_peak_head (ds++u)
    have hlt : b<peak (ds++u) := lt_of_lt_of_le h.2 hp
    change legalBelow (b::(ds++u)) ⊆ legalBelow u
    rw [legalBelow_low hlt]
    exact fun _ hx => ih h.1 (List.mem_filter.mp hx).1

theorem legal_desc_filter (u : Word) (b : ℕ) (ds : Word) (h : Desc u (b::ds)) :
    legalBelow ((b::ds)++u)=(legalBelow u).filter (fun c => decide (c≤b)) := by
  induction ds generalizing b with
  | nil =>
    have hp := le_peak_head u
    exact legalBelow_low (lt_of_lt_of_le h.2 hp)
  | cons a ds ih =>
    have hlt : b<a := h.2
    have hp : b<peak ((a::ds)++u) := lt_of_lt_of_le hlt (le_peak_head ((a::ds)++u))
    change legalBelow (b::((a::ds)++u))=_
    rw [legalBelow_low hp,ih a h.1,List.filter_filter]
    apply List.filter_congr
    intro c hc
    apply Bool.eq_iff_iff.mpr
    simp; omega

theorem desc_pairwise (u ds : Word) (h : Desc u ds) : ds.Pairwise (·<·) := by
  induction ds with
  | nil => simp
  | cons a ds ih =>
    apply List.pairwise_cons.mpr
    refine ⟨?_,ih h.1⟩
    intro b hb
    cases ds with
    | nil => simp at hb
    | cons c ds =>
      have hac : a<c := h.2
      rcases List.mem_cons.mp hb with rfl|hb
      · exact hac
      · exact hac.trans ((List.pairwise_cons.mp (ih h.1)).1 b hb)

theorem legal_sorted (u : Word) : (legalBelow u).Pairwise (·<·) :=
  List.Pairwise.filter _ List.pairwise_lt_range

theorem sorted_subset_sublist {u v : Word} (hu : u.Pairwise (·<·))
    (hv : v.Pairwise (·<·)) (hs : u⊆v) : List.Sublist u v :=
  List.sublist_of_subperm_of_pairwise (hu.nodup.subperm hs) hu hv

theorem descentBlock_iff_sublist (a : ℕ) (w ds : Word)
    (hv : Valid (a::w)) (hp : Primitive (a::w)) (hh : a=peak (a::w)) :
    DescentBlock (a::w) ds ↔ List.Sublist ds (legalBelow (a::w)) := by
  induction ds with
  | nil =>
    constructor
    · intro _; exact List.nil_sublist _
    · intro _; exact ⟨True.intro,hv,hp⟩
  | cons b ds ih =>
    have hn : ds++a::w≠[] := by simp
    constructor
    · rintro ⟨hd,hv',hp'⟩
      have hv0 := (valid_cons hn b).mp hv'
      have hp0 := (primitive_cons hn b).mp hp'
      have hds := ih.mp ⟨hd.1,hv0.1,hp0.2⟩
      have hlt : b<peak (ds++a::w) := lt_of_lt_of_le hd.2 (le_peak_head _)
      have hbLegal : b∈legalBelow (ds++a::w) := mem_legalBelow.mpr ⟨hlt,hv0.2.2⟩
      apply sorted_subset_sublist (desc_pairwise _ _ hd) (legal_sorted _)
      intro c hc
      rcases List.mem_cons.mp hc with rfl|hc
      · exact legal_desc_subset (a::w) ds hd.1 hbLegal
      · exact hds.subset hc
    · intro hs
      have hpair := List.Pairwise.sublist hs (legal_sorted (a::w))
      have hds : List.Sublist ds (legalBelow (a::w)) := (List.sublist_cons_self b ds).trans hs
      rcases ih.mpr hds with ⟨hd,hv0,hp0⟩
      have hb : b∈legalBelow (a::w) := hs.subset (by simp)
      have hb' : b<(ds++a::w).headD 0 := by
        cases ds with
        | nil => change b<a; rw [hh]; exact (mem_legalBelow.mp hb).1
        | cons c ds =>
          exact (List.pairwise_cons.mp hpair).1 c (by simp)
      have hbLegal : b∈legalBelow (ds++a::w) := by
        cases ds with
        | nil => exact hb
        | cons c ds =>
          rw [legal_desc_filter (a::w) c ds hd,List.mem_filter]
          exact ⟨hb,decide_eq_true (Nat.le_of_lt hb')⟩
      have hmem := mem_legalBelow.mp hbLegal
      have hpeak := peak_le_rises hv0.1
      have hv' := (valid_cons hn b).mpr ⟨hv0,by omega,hmem.2⟩
      have hp' := (primitive_cons hn b).mpr ⟨Nat.ne_of_lt hb',hp0⟩
      exact ⟨⟨hd,hb'⟩,hv',hp'⟩

theorem rises_cons_nonempty (w : Word) (x : ℕ) (hn : w≠[]) :
    rises (x::w)=rises w+(if w.headD 0<x then 1 else 0) := by
  cases w with
  | nil => contradiction
  | cons c w => rfl

theorem descent_rises (u ds : Word) (hn : u≠[]) (h : Desc u ds) :
    rises (ds++u)=rises u := by
  induction ds with
  | nil => rfl
  | cons b ds ih =>
    have hnon : ds++u≠[] := by simp [hn]
    change rises (b::(ds++u))=rises u
    rw [rises_cons_nonempty _ _ hnon,if_neg (by have := h.2; omega),Nat.add_zero,ih h.1]

end A202062.Counting

#print axioms A202062.Counting.valid_cons
#print axioms A202062.Counting.primitive_cons
#print axioms A202062.Counting.le_peak_head
#print axioms A202062.Counting.peak_desc
#print axioms A202062.Counting.legal_desc_subset
#print axioms A202062.Counting.legal_desc_filter
#print axioms A202062.Counting.desc_pairwise
#print axioms A202062.Counting.legal_sorted
#print axioms A202062.Counting.sorted_subset_sublist
#print axioms A202062.Counting.descentBlock_iff_sublist
#print axioms A202062.Counting.rises_cons_nonempty
#print axioms A202062.Counting.descent_rises
