import Mathlib.Data.List.Basic
import Mathlib.Data.List.Range
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic

namespace StrictSlot
/-- The natural poset associated to a clique chain: a <_P b exactly when
a and b have a strict articulation label between them. -/
def Lt (cuts : Finset ℕ) (a b : ℕ) : Prop :=
  a < b ∧ ∃ c ∈ cuts, a < c ∧ c < b

def Incomp (cuts : Finset ℕ) (a b : ℕ) : Prop :=
  ¬ Lt cuts a b ∧ ¬ Lt cuts b a

/-- Definition 2.25 expressed recursively: neither a P-descent nor
a nonterminal right-left P-minimum at any position. -/
def Power (cuts : Finset ℕ) : List ℕ → Prop
  | [] => True
  | [_] => True
  | a::b::t => ¬ Lt cuts b a ∧ (∃ z ∈ b::t, ¬ Lt cuts a z) ∧ Power cuts (b::t)

def descend (w : ℕ) : ℕ → List ℕ
  | 0 => []
  | 1 => []
  | k+2 => if k+2 = w then descend w (k+1) else (k+2)::descend w (k+1)

theorem descend_mem (w k a : ℕ) :
    a ∈ descend w k ↔ 2 ≤ a ∧ a ≤ k ∧ a ≠ w := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    rcases k with _ | (_ | k)
    · simp [descend]; omega
    · simp [descend]; omega
    · rw [descend]
      split
      · rw [ih (k+1) (by omega)]
        omega
      · rw [List.mem_cons, ih (k+1) (by omega)]
        omega

theorem descend_head (w k : ℕ) (hk : 2 ≤ k) (hne : k ≠ w) :
    descend w k = k :: descend w (k-1) := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hk
  simp [descend, Nat.add_comm 2 j]
  omega

theorem descend_skip_head (w k : ℕ) (hw : 3 ≤ w) (he : k = w) :
    descend w k = (k-1)::descend w (k-2) := by
  subst k
  have hk : 2 ≤ w := by omega
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [Nat.add_comm 2 j, descend]
  simp
  have h := descend_head (j+2) (j+1) (by omega) (by omega)
  simpa using h

theorem descend_nodup (w k : ℕ) : (descend w k).Nodup := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    rcases k with _ | (_ | k)
    · simp [descend]
    · simp [descend]
    · rw [descend]
      split
      · exact ih _ (by omega)
      · rw [List.nodup_cons]
        exact ⟨fun h => by have := (descend_mem w (k+1) (k+2)).mp h; omega,
          ih _ (by omega)⟩

theorem consecutive_not_lt (cuts : Finset ℕ) (a : ℕ) : ¬ Lt cuts a (a+1) := by
  rintro ⟨_,c,_,hc,hc'⟩
  omega

theorem skip_not_lt (cuts : Finset ℕ) (w : ℕ) (hw : w ∉ cuts) :
    ¬ Lt cuts (w-1) (w+1) := by
  rintro ⟨_,c,hc,hc1,hc2⟩
  have : c=w := by omega
  exact hw (this ▸ hc)

theorem descend_power (cuts : Finset ℕ) (w : ℕ) (hw : 3 ≤ w) (hcut : w ∉ cuts)
    (k : ℕ) : Power cuts (descend w k) := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    rcases k with _ | (_ | k)
    · simp [descend,Power]
    · simp [descend,Power]
    · rw [descend]
      split
      · exact ih _ (by omega)
      · have ht := ih (k+1) (by omega)
        by_cases hk : k+1 < 2
        · have : k=0 := by omega
          subst k
          simp [descend,Power]
        · by_cases he : k+1 = w
          · rw [descend_skip_head w (k+1) hw he] at ht ⊢
            simp only [Power]
            refine ⟨?_,⟨k+1-1,by simp,?_⟩,ht⟩
            · have hh := skip_not_lt cuts w hcut
              have h1 : k+1-1=w-1 := by omega
              have h2 : k+2=w+1 := by omega
              rwa [h1,h2]
            · intro h; have := h.1; omega
          · rw [descend_head w (k+1) (by omega) he] at ht ⊢
            simp only [Power]
            refine ⟨consecutive_not_lt cuts (k+1),⟨k+1,by simp,?_⟩,ht⟩
            intro h; have := h.1; omega

theorem descend_length (w k : ℕ) (hw : 3 ≤ w) :
    (descend w k).length = if w ≤ k then k-2 else k-1 := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    rcases k with _ | (_ | k)
    · simp [descend]
    · simp [descend]
    · rw [descend]
      split
      · rw [ih _ (by omega)]
        split <;> split <;> omega
      · rw [List.length_cons, ih _ (by omega)]
        split <;> split <;> omega

def longWord (n w : ℕ) : List ℕ := 1::w::descend w (n-2)
def shortWord (n v : ℕ) : List ℕ := if v=n-1 then [n-1,n] else [n,n-1]

/-- The two specific source Definition 6.1 strict-slot alternatives at j=2. -/
def StrictSecond (cuts : Finset ℕ) (a b : List ℕ) : Prop :=
  ∃ a1 a2 b1 b2 b3 t, a=[a1,a2] ∧ b=b1::b2::b3::t ∧
    Lt cuts b1 b2 ∧ Lt cuts b2 a2 ∧
      ((Lt cuts b2 a1 ∧ ¬ Lt cuts b3 a2) ∨
       (Incomp cuts b2 a1 ∧ ¬ Lt cuts b3 a1))

/-- Source powerful array conditions for the shape (k,2), k≥3.
The third condition has no cells to check in the second row beyond k. -/
def PowerfulTwo (cuts : Finset ℕ) (a b : List ℕ) : Prop :=
  Power cuts a ∧ Power cuts b ∧
    ∃ a1 a2 b1 b2 t, a=[a1,a2] ∧ b=b1::b2::t ∧
      Lt cuts b1 a1 ∧ Lt cuts b2 a2

theorem long_mem (n w a : ℕ) (hw : 3 ≤ w) (hwn : w ≤ n-2) :
    a ∈ longWord n w ↔ 1 ≤ a ∧ a ≤ n-2 := by
  simp only [longWord,List.mem_cons,descend_mem]
  omega

theorem long_nodup (n w : ℕ) (hw : 3 ≤ w) :
    (longWord n w).Nodup := by
  simp only [longWord,List.nodup_cons,List.mem_cons,descend_mem]
  refine ⟨by omega,by omega,descend_nodup w (n-2)⟩

theorem long_length (n w : ℕ) (hw : 3 ≤ w) (hwn : w ≤ n-2) :
    (longWord n w).length = n-2 := by
  simp [longWord,descend_length w (n-2) hw,hwn]
  omega

theorem both_labels (n w v : ℕ) (hw : 3 ≤ w) (hwn : w ≤ n-2) :
    (longWord n w ++ shortWord n v).Nodup ∧
      ∀ a, a ∈ longWord n w ++ shortWord n v ↔ 1 ≤ a ∧ a ≤ n := by
  have hn : 5 ≤ n := by omega
  constructor
  · rw [List.nodup_append']
    refine ⟨long_nodup n w hw,?_,?_⟩
    · unfold shortWord
      split <;> simp <;> omega
    · intro a ha hb
      have h1 := (long_mem n w a hw hwn).mp ha
      unfold shortWord at hb
      split at hb <;> simp at hb <;> omega
  · intro a
    simp only [List.mem_append,long_mem n w a hw hwn]
    unfold shortWord
    split <;> simp <;> omega

/-- Explicit source geometric conditions: cut labels u,v bound the
chosen internal clique; no other articulation lies strictly inside it. -/
def InternalClique (n : ℕ) (cuts : Finset ℕ) (u w v : ℕ) : Prop :=
  (∀ c ∈ cuts, 2 ≤ c ∧ c ≤ n-1) ∧
  u ∈ cuts ∧ v ∈ cuts ∧ u < w ∧ w < v ∧
  (∀ c ∈ cuts, ¬ (u < c ∧ c < v))

theorem internal_strict_witness (n : ℕ) (cuts : Finset ℕ) (u w v : ℕ)
    (H : InternalClique n cuts u w v) :
    PowerfulTwo cuts (shortWord n v) (longWord n w) ∧
    StrictSecond cuts (shortWord n v) (longWord n w) ∧
    (longWord n w).length = n-2 ∧ 3 ≤ (longWord n w).length ∧
    (shortWord n v).length = 2 ∧
    (longWord n w ++ shortWord n v).Nodup ∧
    (∀ a, a ∈ longWord n w ++ shortWord n v ↔ 1 ≤ a ∧ a ≤ n) := by
  obtain ⟨hcuts,hu,hv,huw,hwv,hinside⟩ := H
  have hu2 := (hcuts u hu).1
  have hvn := (hcuts v hv).2
  have hw3 : 3 ≤ w := by omega
  have hwn : w ≤ n-2 := by omega
  have hn : 5 ≤ n := by omega
  have hwc : w ∉ cuts := fun h => hinside w h ⟨huw,hwv⟩
  let x := if w=n-2 then n-3 else n-2
  have hxlist : ∃ t, descend w (n-2) = x::t := by
    by_cases h : w = n-2
    · refine ⟨descend w (n-4),?_⟩
      dsimp [x]
      rw [if_pos h,descend_skip_head w (n-2) hw3 h.symm]
      congr 1
    · exact ⟨descend w (n-2-1),by simp only [x,if_neg h]; exact descend_head w (n-2) (by omega) (Ne.symm h)⟩
  obtain ⟨t,ht⟩ := hxlist
  have hxm : x ∈ descend w (n-2) := by rw [ht]; simp
  have hx2 := (descend_mem w (n-2) x).mp hxm
  have hxl : ¬ Lt cuts x w := by
    by_cases h : w=n-2
    · have he : x+1=w := by simp [x,h]; omega
      rw [← he]
      exact consecutive_not_lt cuts x
    · intro hlt
      have := hlt.1
      simp [x,h] at this
      omega
  have hcne : cuts.Nonempty := ⟨u,hu⟩
  let c0 := cuts.min' hcne
  have hc0 := cuts.min'_mem hcne
  have hc0le : c0 ≤ u := cuts.min'_le u hu
  have hc0m : c0 ∈ descend w (n-2) :=
    (descend_mem w (n-2) c0).mpr ⟨(hcuts c0 hc0).1,by omega,by omega⟩
  have hc0P : ¬ Lt cuts 1 c0 := by
    rintro ⟨_,d,hd,_,hdc⟩
    have hmin : c0 ≤ d := cuts.min'_le d hd
    omega
  have hum : u ∈ descend w (n-2) := (descend_mem w (n-2) u).mpr ⟨hu2,by omega,by omega⟩
  have hb : Power cuts (longWord n w) := by
    rw [longWord,ht]
    simp only [Power]
    refine ⟨?_,⟨c0,?_,hc0P⟩,hxl,⟨u,?_,?_⟩,?_⟩
    · intro hl; have := hl.1; omega
    · rw [ht] at hc0m; exact List.mem_cons_of_mem _ hc0m
    · rwa [← ht]
    · intro hl; have := hl.1; omega
    · rw [← ht]; exact descend_power cuts w hw3 hwc _
  have ha : Power cuts (shortWord n v) := by
    unfold shortWord
    have hnot := consecutive_not_lt cuts (n-1)
    have hn1 : n-1+1=n := by omega
    rw [hn1] at hnot
    have hnot' : ¬ Lt cuts n (n-1) := by intro h; have := h.1; omega
    split <;> simp [Power,hnot,hnot']
  have h1w : Lt cuts 1 w := ⟨by omega,u,hu,by omega,by omega⟩
  have h1n : Lt cuts 1 n := ⟨by omega,u,hu,by omega,by omega⟩
  have h1n1 : Lt cuts 1 (n-1) := ⟨by omega,u,hu,by omega,by omega⟩
  have hwnP : Lt cuts w n := ⟨by omega,v,hv,by omega,by omega⟩
  have hslot : PowerfulTwo cuts (shortWord n v) (longWord n w) ∧
      StrictSecond cuts (shortWord n v) (longWord n w) := by
    by_cases he : v=n-1
    · have hwi : Incomp cuts w (n-1) := by
        constructor
        · rintro ⟨_,c,hc,h1,h2⟩
          exact hinside c hc ⟨by omega,by omega⟩
        · intro hl; have := hl.1; omega
      have hxnot : ¬ Lt cuts x (n-1) := by
        by_cases h : w=n-2
        · have h1 : x=w-1 := by simp [x,h]; omega
          have h2 : n-1=w+1 := by omega
          rw [h1,h2]
          exact skip_not_lt cuts w hwc
        · have h1 : x+1=n-1 := by simp [x,h]; omega
          rw [← h1]
          exact consecutive_not_lt cuts x
      refine ⟨⟨ha,hb,n-1,n,1,w,descend w (n-2),by simp [shortWord,he],rfl,h1n1,hwnP⟩,?_⟩
      exact ⟨n-1,n,1,w,x,t,by simp [shortWord,he],by simp [longWord,ht],h1w,hwnP,
        Or.inr ⟨hwi,hxnot⟩⟩
    · have hwn1 : Lt cuts w (n-1) := ⟨by omega,v,hv,by omega,by omega⟩
      have hwne : w≠n-2 := by omega
      have hxnot : ¬ Lt cuts x (n-1) := by
        have h1 : x+1=n-1 := by simp [x,hwne]; omega
        rw [← h1]
        exact consecutive_not_lt cuts x
      refine ⟨⟨ha,hb,n,n-1,1,w,descend w (n-2),by simp [shortWord,he],rfl,h1n,hwn1⟩,?_⟩
      exact ⟨n,n-1,1,w,x,t,by simp [shortWord,he],by simp [longWord,ht],h1w,hwn1,
        Or.inl ⟨hwnP,hxnot⟩⟩
  have hl := long_length n w hw3 hwn
  have hs : (shortWord n v).length=2 := by unfold shortWord; split <;> simp
  exact ⟨hslot.1,hslot.2,hl,by omega,hs,(both_labels n w v hw3 hwn).1,
    (both_labels n w v hw3 hwn).2⟩

/-- Clique-interval construction on natural labels: each succeeding clique
starts at the previous right endpoint. Sizes are represented by positive increments
(size minus one). -/
def intervals (s : ℕ) : List ℕ → List (ℕ × ℕ)
  | [] => []
  | d::ds => (s,s+d)::intervals (s+d) ds

def cutLabels (s : ℕ) : List ℕ → Finset ℕ
  | [] => ∅
  | [_] => ∅
  | d::e::ds => insert (s+d) (cutLabels (s+d) (e::ds))

def sameClique (s : ℕ) (ds : List ℕ) (a b : ℕ) : Prop :=
  ∃ I ∈ intervals s ds, I.1 ≤ a ∧ a ≤ I.2 ∧ I.1 ≤ b ∧ b ≤ I.2

theorem interval_bounds (s : ℕ) (ds : List ℕ) (I : ℕ × ℕ)
    (h : I ∈ intervals s ds) : s ≤ I.1 ∧ I.2 ≤ s+ds.sum ∧ I.1 ≤ I.2 := by
  induction ds generalizing s with
  | nil => simp [intervals] at h
  | cons d ds ih =>
    rw [intervals,List.mem_cons] at h
    rcases h with rfl | h
    · simp
    · obtain ⟨h1,h2,h3⟩ := ih _ h
      simp only [List.sum_cons]
      omega

theorem cut_bounds (s : ℕ) (ds : List ℕ) (hpos : ∀ d ∈ ds, 0 < d)
    (c : ℕ) (hc : c ∈ cutLabels s ds) :
    s < c ∧ c < s + ds.sum := by
  induction ds generalizing s with
  | nil => simp [cutLabels] at hc
  | cons d ds ih =>
    cases ds with
    | nil => simp [cutLabels] at hc
    | cons e es =>
      have hd := hpos d (by simp)
      have he := hpos e (by simp)
      have htail : ∀ j ∈ e::es, 0 < j := fun j hj => hpos j (List.mem_cons_of_mem _ hj)
      rw [cutLabels,Finset.mem_insert] at hc
      rcases hc with rfl | hc
      · simp only [List.sum_cons]; omega
      · obtain ⟨h1,h2⟩ := ih (s+d) htail hc
        simp only [List.sum_cons] at *
        omega

theorem sameClique_iff_noCut (s : ℕ) (ds : List ℕ) (hds : ds ≠ [])
    (hpos : ∀ d ∈ ds, 0 < d) (a b : ℕ) (ha : s ≤ a) (hab : a < b)
    (hb : b ≤ s+ds.sum) :
    sameClique s ds a b ↔ ¬ Lt (cutLabels s ds) a b := by
  induction ds generalizing s with
  | nil => contradiction
  | cons d ds ih =>
    cases ds with
    | nil =>
      have H : b ≤ s+d := by simpa using hb
      simp [sameClique,intervals,cutLabels,Lt,ha,H,show a ≤ s+d by omega,show s ≤ b by omega]
    | cons e es =>
      have htail : ∀ j ∈ e::es, 0 < j := fun j hj => hpos j (List.mem_cons_of_mem _ hj)
      have hb' : b ≤ s+d+(e::es).sum := by simp only [List.sum_cons] at *; omega
      constructor
      · rintro ⟨I,hI,h1,h2,h3,h4⟩ ⟨_,c,hc,hac,hcb⟩
        rw [intervals,List.mem_cons] at hI
        rw [cutLabels,Finset.mem_insert] at hc
        rcases hI with rfl | hI
        · rcases hc with rfl | hc
          · omega
          · have := (cut_bounds (s+d) (e::es) htail c hc).1
            omega
        · have hstart := (interval_bounds (s+d) (e::es) I hI).1
          rcases hc with rfl | hc
          · omega
          · have hR := (ih (s+d) (by simp) htail (by omega) hb').mp ⟨I,hI,h1,h2,h3,h4⟩
            exact hR ⟨hab,c,hc,hac,hcb⟩
      · intro h
        by_cases hleft : b ≤ s+d
        · exact ⟨(s,s+d),by simp [intervals],ha,by omega,by omega,hleft⟩
        · have hright : s+d ≤ a := by
            by_contra hc
            exact h ⟨hab,s+d,by simp [cutLabels],by omega,by omega⟩
          have hR : ¬ Lt (cutLabels (s+d) (e::es)) a b := by
            rintro ⟨_,c,hc,hac,hcb⟩
            exact h ⟨hab,c,by simp [cutLabels,hc],hac,hcb⟩
          obtain ⟨I,hI,h1,h2,h3,h4⟩ := (ih (s+d) (by simp) htail hright hb').mpr hR
          exact ⟨I,List.mem_cons_of_mem _ hI,h1,h2,h3,h4⟩

def prefixEnds (s : ℕ) : List ℕ → Finset ℕ
  | [] => ∅
  | d::ds => insert (s+d) (prefixEnds (s+d) ds)

theorem cut_append (s : ℕ) (pre tail : List ℕ) (ht : tail ≠ []) :
    cutLabels s (pre++tail) = prefixEnds s pre ∪ cutLabels (s+pre.sum) tail := by
  induction pre generalizing s with
  | nil => simp [prefixEnds]
  | cons d pre ih =>
    have hne : pre++tail ≠ [] := by simp [ht]
    cases h : pre++tail with
    | nil => contradiction
    | cons e es =>
      have h₁ : cutLabels s (d::(pre++tail)) =
          insert (s+d) (cutLabels (s+d) (pre++tail)) := by rw [h,cutLabels]
      rw [List.cons_append,h₁,ih]
      simp [prefixEnds,List.sum_cons,Nat.add_assoc,Finset.insert_union]

theorem prefixEnds_le (s : ℕ) (ds : List ℕ) (c : ℕ)
    (hc : c ∈ prefixEnds s ds) : c ≤ s+ds.sum := by
  induction ds generalizing s with
  | nil => simp [prefixEnds] at hc
  | cons d ds ih =>
    rw [prefixEnds,Finset.mem_insert] at hc
    rcases hc with rfl | hc
    · simp
    · have := ih (s+d) hc
      simp only [List.sum_cons]
      omega

theorem prefixEnds_last (s : ℕ) (ds : List ℕ) (h : ds ≠ []) :
    s+ds.sum ∈ prefixEnds s ds := by
  induction ds generalizing s with
  | nil => contradiction
  | cons d ds ih =>
    by_cases he : ds=[]
    · subst ds; simp [prefixEnds]
    · have hlast := ih (s+d) he
      simp only [prefixEnds,Finset.mem_insert,List.sum_cons]
      right
      simpa [Nat.add_assoc] using hlast

/-- Every genuine internal clique of the interval-glued chain has precisely
the two cut bounds required by the universal strict-witness theorem. -/
theorem internal_clique_of_composition (pre post : List ℕ) (d w : ℕ)
    (hp : pre ≠ []) (hq : post ≠ [])
    (hpos : ∀ j ∈ pre++d::post, 0 < j)
    (hw1 : 1+pre.sum < w) (hw2 : w < 1+pre.sum+d) :
    InternalClique (1+(pre++d::post).sum) (cutLabels 1 (pre++d::post))
      (1+pre.sum) w (1+pre.sum+d) := by
  have hne : d::post ≠ [] := by simp
  have htpos : ∀ j ∈ post, 0 < j := fun j hj => hpos j (List.mem_append.mpr (Or.inr (List.mem_cons_of_mem _ hj)))
  have HC := cut_append 1 pre (d::post) hne
  have HR : cutLabels (1+pre.sum) (d::post) =
      insert (1+pre.sum+d) (cutLabels (1+pre.sum+d) post) := by
    cases post <;> simp_all [cutLabels]
  refine ⟨?_,?_,?_,hw1,hw2,?_⟩
  · intro c hc
    have h := cut_bounds 1 (pre++d::post) hpos c hc
    omega
  · rw [HC]
    exact Finset.mem_union_left _ (prefixEnds_last 1 pre hp)
  · rw [HC,HR]
    exact Finset.mem_union_right _ (Finset.mem_insert_self _ _)
  · intro c hc hc'
    rw [HC,HR,Finset.mem_union,Finset.mem_insert] at hc
    rcases hc with hc | (rfl | hc)
    · have := prefixEnds_le 1 pre c hc
      omega
    · omega
    · have := (cut_bounds (1+pre.sum+d) post htpos c hc).1
      omega

theorem all_internal_compositions_have_witness (pre post : List ℕ) (d w : ℕ)
    (hp : pre ≠ []) (hq : post ≠ [])
    (hpos : ∀ j ∈ pre++d::post, 0 < j)
    (hw1 : 1+pre.sum < w) (hw2 : w < 1+pre.sum+d) :
    let n := 1+(pre++d::post).sum
    let cuts := cutLabels 1 (pre++d::post)
    let v := 1+pre.sum+d
    PowerfulTwo cuts (shortWord n v) (longWord n w) ∧
      StrictSecond cuts (shortWord n v) (longWord n w) ∧
      (longWord n w).length = n-2 ∧ 3 ≤ (longWord n w).length ∧
      (shortWord n v).length = 2 ∧
      (longWord n w ++ shortWord n v).Nodup ∧
      (∀ a, a ∈ longWord n w ++ shortWord n v ↔ 1 ≤ a ∧ a ≤ n) :=
  internal_strict_witness _ _ _ _ _
    (internal_clique_of_composition pre post d w hp hq hpos hw1 hw2)

def increments (γ : List ℕ) : List ℕ := γ.map (fun x => x-1)

theorem increments_nonempty {γ : List ℕ} (h : γ ≠ []) : increments γ ≠ [] := by
  simp [increments,h]

theorem increments_pos {γ : List ℕ} (h : ∀ j ∈ γ, 2 ≤ j) :
    ∀ d ∈ increments γ, 0 < d := by
  intro d hd
  obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hd
  have := h j hj
  omega

/-- Exact original source clique-size convention, with an arbitrary noncut
label inside the chosen internal clique. -/
theorem source_composition_strict_slot (pre post : List ℕ) (g w : ℕ)
    (hp : pre ≠ []) (hq : post ≠ [])
    (hsize : ∀ j ∈ pre++g::post, 2 ≤ j)
    (hw1 : 1+(increments pre).sum < w)
    (hw2 : w < 1+(increments pre).sum+(g-1)) :
    let n := 1+(increments (pre++g::post)).sum
    let cuts := cutLabels 1 (increments (pre++g::post))
    let v := 1+(increments pre).sum+(g-1)
    PowerfulTwo cuts (shortWord n v) (longWord n w) ∧
      StrictSecond cuts (shortWord n v) (longWord n w) ∧
      (longWord n w).length = n-2 ∧ 3 ≤ (longWord n w).length ∧
      (shortWord n v).length = 2 ∧
      (longWord n w ++ shortWord n v).Nodup ∧
      (∀ a, a ∈ longWord n w ++ shortWord n v ↔ 1 ≤ a ∧ a ≤ n) := by
  have he : increments (pre++g::post) = increments pre ++ (g-1)::increments post := by
    simp [increments]
  have hpos := increments_pos hsize
  rw [he] at hpos
  rw [he]
  exact all_internal_compositions_have_witness (increments pre) (increments post) (g-1) w
    (increments_nonempty hp) (increments_nonempty hq) hpos hw1 hw2

theorem source_internal_size_counterexample (pre post : List ℕ) (g : ℕ)
    (hp : pre ≠ []) (hq : post ≠ [])
    (hsize : ∀ j ∈ pre++g::post, 2 ≤ j) (hg : 3 ≤ g) :
    let n := 1+(increments (pre++g::post)).sum
    let cuts := cutLabels 1 (increments (pre++g::post))
    let v := 1+(increments pre).sum+(g-1)
    ∃ w, PowerfulTwo cuts (shortWord n v) (longWord n w) ∧
      StrictSecond cuts (shortWord n v) (longWord n w) ∧
      (longWord n w).length = n-2 ∧ 3 ≤ (longWord n w).length ∧
      (shortWord n v).length = 2 ∧
      (longWord n w ++ shortWord n v).Nodup ∧
      (∀ a, a ∈ longWord n w ++ shortWord n v ↔ 1 ≤ a ∧ a ≤ n) := by
  exact ⟨1+(increments pre).sum+1,
    source_composition_strict_slot pre post g _ hp hq hsize (by omega) (by omega)⟩

theorem longWord_injective (n : ℕ) : Function.Injective (longWord n) := by
  intro w z h
  have he := congrArg (fun L : List ℕ => L[1]?) h
  simpa [longWord] using he

end StrictSlot
#print axioms StrictSlot.Lt
#print axioms StrictSlot.Incomp
#print axioms StrictSlot.Power
#print axioms StrictSlot.descend
#print axioms StrictSlot.descend_mem
#print axioms StrictSlot.descend_head
#print axioms StrictSlot.descend_skip_head
#print axioms StrictSlot.descend_nodup
#print axioms StrictSlot.consecutive_not_lt
#print axioms StrictSlot.skip_not_lt
#print axioms StrictSlot.descend_power
#print axioms StrictSlot.descend_length
#print axioms StrictSlot.longWord
#print axioms StrictSlot.shortWord
#print axioms StrictSlot.StrictSecond
#print axioms StrictSlot.PowerfulTwo
#print axioms StrictSlot.long_mem
#print axioms StrictSlot.long_nodup
#print axioms StrictSlot.long_length
#print axioms StrictSlot.both_labels
#print axioms StrictSlot.InternalClique
#print axioms StrictSlot.internal_strict_witness
#print axioms StrictSlot.intervals
#print axioms StrictSlot.cutLabels
#print axioms StrictSlot.sameClique
#print axioms StrictSlot.interval_bounds
#print axioms StrictSlot.cut_bounds
#print axioms StrictSlot.sameClique_iff_noCut
#print axioms StrictSlot.prefixEnds
#print axioms StrictSlot.cut_append
#print axioms StrictSlot.prefixEnds_le
#print axioms StrictSlot.prefixEnds_last
#print axioms StrictSlot.internal_clique_of_composition
#print axioms StrictSlot.all_internal_compositions_have_witness
#print axioms StrictSlot.increments
#print axioms StrictSlot.increments_nonempty
#print axioms StrictSlot.increments_pos
#print axioms StrictSlot.source_composition_strict_slot
#print axioms StrictSlot.source_internal_size_counterexample
#print axioms StrictSlot.longWord_injective
