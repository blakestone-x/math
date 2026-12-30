import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace DenseZeroCycle
open Finset
noncomputable section
variable {V : Type*} [Fintype V] [DecidableEq V]

def MissingOut (adj : V→V→Prop) (v : V) : Finset V := by
  classical
  exact univ.filter (fun w=>w≠v ∧ ¬adj v w)
def MissingIn (adj : V→V→Prop) (v : V) : Finset V := by
  classical
  exact univ.filter (fun w=>w≠v ∧ ¬adj w v)
def OutNeighbors (adj : V→V→Prop) (v : V) : Finset V := by
  classical
  exact univ.filter (adj v)

theorem outNeighbors_lower (adj : V→V→Prop) (r : ℕ) (v : V)
    (h : (MissingOut adj v).card≤r) :
    Fintype.card V≤(OutNeighbors adj v).card+r+1 := by
  classical
  have hU : OutNeighbors adj v ∪ MissingOut adj v ∪ {v}=(univ : Finset V) := by
    ext w
    simp only [mem_union,mem_singleton,mem_univ,iff_true,OutNeighbors,MissingOut,mem_filter,true_and]
    by_cases he:w=v
    · simp [he]
    · by_cases ha:adj v w <;> simp [he,ha]
  have hh := card_union_le (OutNeighbors adj v ∪ MissingOut adj v) ({v} : Finset V)
  have hh' := card_union_le (OutNeighbors adj v) (MissingOut adj v)
  rw [hU,card_univ,card_singleton] at hh
  omega

structure Path (adj : V→V→Prop) (n : ℕ) where
  point : Fin (n+1)→V
  injective : Function.Injective point
  links : ∀ i : Fin n,adj (point i.castSucc) (point i.succ)

def Path.last {adj : V→V→Prop} {n : ℕ} (P : Path adj n) := P.point (Fin.last n)

omit [DecidableEq V] in
theorem path_length_bound {adj : V→V→Prop} {n : ℕ} (P : Path adj n) :
    n+1≤Fintype.card V := by
  simpa using Fintype.card_le_of_injective P.point P.injective

def appendPath {adj : V→V→Prop} {n : ℕ} (P : Path adj n) (x : V)
    (hout : ∀ i,x≠P.point i) (hlink : adj P.last x) : Path adj (n+1) := by
  let p := @Fin.snoc (n+1) (fun _=>V) P.point x
  have hs (i : Fin (n+1)) : p i.castSucc=P.point i := Fin.snoc_castSucc _ _ _
  have hl : p (Fin.last (n+1))=x := Fin.snoc_last _ _
  refine ⟨p,?_,?_⟩
  · exact Fin.snoc_injective_of_injective P.injective (fun ⟨i,hi⟩=>hout i hi.symm)
  · intro i
    refine Fin.lastCases ?_ (fun j=>?_) i
    · have h1 : (Fin.last n).castSucc=(Fin.last n : Fin (n+1)).castSucc := rfl
      have h2 : (Fin.last n).succ=Fin.last (n+1) := Fin.ext rfl
      rw [h2,hs,hl]
      exact hlink
    · have h1 : j.castSucc.succ=j.succ.castSucc := Fin.ext rfl
      rw [h1,hs,hs]
      exact P.links j

omit [DecidableEq V] in
theorem longestPath_exists (adj : V→V→Prop) (hne : Nonempty V) :
    ∃ n,∃ _P : Path adj n,∀ _Q : Path adj (n+1),False := by
  classical
  obtain ⟨v⟩ := hne
  let F := (range (Fintype.card V)).filter (fun n=>Nonempty (Path adj n))
  have h0 : 0∈F := by
    apply mem_filter.mpr
    refine ⟨mem_range.mpr (Fintype.card_pos_iff.mpr ⟨v⟩),⟨⟨fun _=>v,?_,fun i=>Fin.elim0 i⟩⟩⟩
    intro i j _
    exact Fin.ext (by have :=i.isLt; have :=j.isLt; omega)
  let m := F.max' ⟨0,h0⟩
  have hm := max'_mem F ⟨0,h0⟩
  obtain ⟨P⟩ := (mem_filter.mp hm).2
  refine ⟨m,P,?_⟩
  intro Q
  have hQ := path_length_bound Q
  have hmem : m+1∈F := mem_filter.mpr ⟨mem_range.mpr (by omega),⟨Q⟩⟩
  have hh := le_max' F _ hmem
  omega

def next {n : ℕ} (i : Fin n) : Fin n :=
  if h:i.val+1<n then ⟨i.val+1,h⟩ else ⟨0,by have :=i.isLt; omega⟩

theorem next_val {n : ℕ} (i : Fin n) : (next i).val=if i.val+1<n then i.val+1 else 0 := by
  unfold next
  split <;> rfl

theorem next_inj (n : ℕ) : Function.Injective (@next n) := by
  intro i j h
  have he := congrArg Fin.val h
  rw [next_val,next_val] at he
  apply Fin.ext
  have hi := i.isLt
  have hj := j.isLt
  split at he <;> split at he <;> omega

structure Cycle (adj : V→V→Prop) (n : ℕ) where
  point : Fin n→V
  injective : Function.Injective point
  links : ∀ i,adj (point i) (point (next i))

omit [DecidableEq V] in
theorem cycle_length_bound {adj : V→V→Prop} {n : ℕ} (C : Cycle adj n) :
    n≤Fintype.card V := by simpa using Fintype.card_le_of_injective C.point C.injective


omit [Fintype V] in
theorem longest_outneighbors_present {adj : V→V→Prop} {n : ℕ} (P : Path adj n)
    (hmax : ∀ _Q : Path adj (n+1),False) (x : V) (hx : adj P.last x) :
    ∃ i,P.point i=x := by
  classical
  by_contra! h
  exact hmax (appendPath P x (fun i=>(h i).symm) hx)

def suffixCycle {adj : V→V→Prop} {n : ℕ} (P : Path adj n) (j : Fin (n+1))
    (hclose : adj P.last (P.point j)) : Cycle adj (n+1-j.val) := by
  let m := n+1-j.val
  let q : Fin m→V := fun i=>P.point ⟨j.val+i.val,by have :=i.isLt; have :=j.isLt; omega⟩
  refine ⟨q,?_,?_⟩
  · intro i l he
    apply Fin.ext
    have he' := congrArg Fin.val (P.injective he)
    change j.val+i.val=j.val+l.val at he'
    omega
  · intro i
    by_cases hi : i.val+1<m
    · let k : Fin n := ⟨j.val+i.val,by dsimp [m] at hi; omega⟩
      have h1 : q i=P.point k.castSucc := rfl
      have h2 : q (next i)=P.point k.succ := by
        unfold q
        congr 1
        apply Fin.ext
        simp only [next_val,if_pos hi]
        change j.val+(i.val+1)=j.val+i.val+1
        omega
      rw [h1,h2]
      exact P.links k
    · have h1 : q i=P.last := by
        unfold q Path.last
        congr 1
        apply Fin.ext
        change j.val+i.val=n
        have :=i.isLt
        dsimp [m] at *
        omega
      have h2 : q (next i)=P.point j := by
        unfold q
        congr 1
        apply Fin.ext
        simp [next_val,hi]
      rw [h1,h2]
      exact hclose

theorem long_cycle_exists (adj : V→V→Prop) (hir : ∀ v,¬adj v v) (r : ℕ)
    (hB : r+2≤Fintype.card V) (hout : ∀ v,(MissingOut adj v).card≤r) :
    ∃ m, Fintype.card V≤m+r ∧ 2≤m ∧ Nonempty (Cycle adj m) := by
  classical
  have hne : Nonempty V := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨n,P,hmax⟩ := longestPath_exists adj hne
  let O := OutNeighbors adj P.last
  let J := (univ : Finset (Fin (n+1))).filter (fun i=>adj P.last (P.point i))
  have hO := outNeighbors_lower adj r P.last (hout P.last)
  have hOpos : 0<O.card := by change 0<(OutNeighbors adj P.last).card; omega
  obtain ⟨x,hx⟩ := card_pos.mp hOpos
  have hxa : adj P.last x := (mem_filter.mp hx).2
  obtain ⟨i,hi⟩ := longest_outneighbors_present P hmax x hxa
  have hiJ : i∈J := mem_filter.mpr ⟨mem_univ _,hi.symm▸hxa⟩
  let j := J.min' ⟨i,hiJ⟩
  have hj := min'_mem J ⟨i,hiJ⟩
  have hclose : adj P.last (P.point j) := (mem_filter.mp hj).2
  have hJlast (k : Fin (n+1)) (hk:k∈J) : k.val<n := by
    have ha := (mem_filter.mp hk).2
    by_contra! hh
    have he : k=Fin.last n := Fin.ext (show k.val=n by have :=k.isLt; omega)
    rw [he] at ha
    exact hir P.last ha
  have hJcard : J.card≤n-j.val := by
    let f : ↥J→Fin (n-j.val) := fun k=>⟨k.val.val-j.val,by
      have hk := hJlast k.val k.property
      have hjk : j.val≤k.val.val := (min'_le J k.val k.property)
      omega⟩
    have hinj : Function.Injective f := by
      intro a b he
      apply Subtype.ext
      apply Fin.ext
      have ha : j.val≤a.val.val := min'_le J a.val a.property
      have hb : j.val≤b.val.val := min'_le J b.val b.property
      have hval := congrArg Fin.val he
      change a.val.val-j.val=b.val.val-j.val at hval
      omega
    have hh := Fintype.card_le_of_injective f hinj
    simpa using hh
  have hOJ : O=J.image P.point := by
    ext x
    constructor
    · intro hx
      have ha : adj P.last x := (mem_filter.mp hx).2
      obtain ⟨k,hk⟩ := longest_outneighbors_present P hmax x ha
      exact mem_image.mpr ⟨k,mem_filter.mpr ⟨mem_univ _,hk.symm▸ha⟩,hk⟩
    · intro hx
      obtain ⟨k,hk,rfl⟩ := mem_image.mp hx
      exact mem_filter.mpr ⟨mem_univ _,(mem_filter.mp hk).2⟩
  have hCardO : O.card=J.card := by rw [hOJ,card_image_of_injective _ P.injective]
  have hJ := hJlast j hj
  have hJbound : Fintype.card V≤n+1-j.val+r := by
    change Fintype.card V≤O.card+r+1 at hO
    omega
  exact ⟨n+1-j.val,hJbound,by omega,⟨suffixCycle P j hclose⟩⟩


theorem good_gap {adj : V→V→Prop} {n : ℕ} (C : Cycle adj n) (r : ℕ)
    (hlen : 2*r<n) (x : V) (houtside : ∀ i,x≠C.point i)
    (hin : (MissingIn adj x).card≤r) (hout : (MissingOut adj x).card≤r) :
    ∃ i,adj (C.point i) x ∧ adj x (C.point (next i)) := by
  classical
  let A := (univ : Finset (Fin n)).filter (fun i=>¬adj (C.point i) x)
  let B := (univ : Finset (Fin n)).filter (fun i=>¬adj x (C.point (next i)))
  have hA : A.card≤r := by
    have hsub : A.image C.point⊆MissingIn adj x := by
      intro y hy
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
      exact mem_filter.mpr ⟨mem_univ _,(houtside i).symm,(mem_filter.mp hi).2⟩
    have hh := card_le_card hsub
    rw [card_image_of_injective _ C.injective] at hh
    exact hh.trans hin
  have hB : B.card≤r := by
    have hsub : B.image (fun i=>C.point (next i))⊆MissingOut adj x := by
      intro y hy
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
      exact mem_filter.mpr ⟨mem_univ _,(houtside (next i)).symm,(mem_filter.mp hi).2⟩
    have hh := card_le_card hsub
    rw [card_image_of_injective _ (show Function.Injective (fun i=>C.point (next i)) from C.injective.comp (next_inj n))] at hh
    exact hh.trans hout
  by_contra! h
  have hU : (univ : Finset (Fin n))⊆A∪B := by
    intro i hi
    by_cases h1 : adj (C.point i) x
    · exact mem_union.mpr (Or.inr (mem_filter.mpr ⟨mem_univ _,h i h1⟩))
    · exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨mem_univ _,h1⟩))
  have hc := card_le_card hU
  rw [card_univ,Fintype.card_fin] at hc
  have hc' := card_union_le A B
  omega

def insertPoint {n : ℕ} (p : Fin n→V) (x : V) (g : Fin n) (i : Fin (n+1)) : V :=
  if h:i.val≤g.val then p ⟨i.val,lt_of_le_of_lt h g.isLt⟩
  else if i.val=g.val+1 then x
  else p ⟨i.val-1,by have :=i.isLt; omega⟩

omit [Fintype V] [DecidableEq V] in
theorem insert_before {n : ℕ} (p : Fin n→V) (x : V) (g : Fin n) (i : Fin (n+1))
    (h : i.val≤g.val) :
    insertPoint p x g i=p ⟨i.val,lt_of_le_of_lt h g.isLt⟩ := by simp [insertPoint,h]

omit [Fintype V] [DecidableEq V] in
theorem insert_at {n : ℕ} (p : Fin n→V) (x : V) (g : Fin n) (i : Fin (n+1))
    (h : i.val=g.val+1) : insertPoint p x g i=x := by
  simp [insertPoint,h]

omit [Fintype V] [DecidableEq V] in
theorem insert_after {n : ℕ} (p : Fin n→V) (x : V) (g : Fin n) (i : Fin (n+1))
    (h : g.val+1<i.val) :
    insertPoint p x g i=p ⟨i.val-1,by have :=i.isLt; omega⟩ := by
  have h1 : ¬i.val≤g.val := by omega
  have h2 : i.val≠g.val+1 := by omega
  simp [insertPoint,h1,h2]

omit [Fintype V] [DecidableEq V] in
theorem insert_injective {n : ℕ} (p : Fin n→V) (x : V) (g : Fin n)
    (hp : Function.Injective p) (hx : ∀ i,x≠p i) : Function.Injective (insertPoint p x g) := by
  intro i j he
  apply Fin.ext
  rcases lt_trichotomy i.val (g.val+1) with hi|hi|hi <;>
    rcases lt_trichotomy j.val (g.val+1) with hj|hj|hj
  · rw [insert_before _ _ _ _ (by omega),insert_before _ _ _ _ (by omega)] at he
    exact congrArg (fun q:Fin n=>q.val) (hp he)
  · rw [insert_before _ _ _ _ (by omega),insert_at _ _ _ _ hj] at he
    exact False.elim (hx _ he.symm)
  · rw [insert_before _ _ _ _ (by omega),insert_after _ _ _ _ hj] at he
    have hh := congrArg (fun q:Fin n=>q.val) (hp he)
    change i.val=j.val-1 at hh
    omega
  · rw [insert_at _ _ _ _ hi,insert_before _ _ _ _ (by omega)] at he
    exact False.elim (hx _ he)
  · omega
  · rw [insert_at _ _ _ _ hi,insert_after _ _ _ _ hj] at he
    exact False.elim (hx _ he)
  · rw [insert_after _ _ _ _ hi,insert_before _ _ _ _ (by omega)] at he
    have hh := congrArg (fun q:Fin n=>q.val) (hp he)
    change i.val-1=j.val at hh
    omega
  · rw [insert_after _ _ _ _ hi,insert_at _ _ _ _ hj] at he
    exact False.elim (hx _ he.symm)
  · rw [insert_after _ _ _ _ hi,insert_after _ _ _ _ hj] at he
    have hh := congrArg (fun q:Fin n=>q.val) (hp he)
    change i.val-1=j.val-1 at hh
    omega

def insertCycle {adj : V→V→Prop} {n : ℕ} (C : Cycle adj n) (x : V) (g : Fin n)
    (hx : ∀ i,x≠C.point i) (h1 : adj (C.point g) x) (h2 : adj x (C.point (next g))) :
    Cycle adj (n+1) := by
  let q := insertPoint C.point x g
  refine ⟨q,insert_injective _ _ _ C.injective hx,?_⟩
  intro i
  have hi := i.isLt
  have hg := g.isLt
  by_cases hbefore : i.val<g.val
  · have hn : i.val+1<n+1 := by omega
    have hnext : (next i).val=i.val+1 := by simp [next_val,hn]
    rw [show q i=C.point ⟨i.val,by omega⟩ from insert_before _ _ _ _ (by omega)]
    rw [show q (next i)=C.point ⟨(next i).val,by omega⟩ from insert_before _ _ _ _ (by omega)]
    let k : Fin n := ⟨i.val,by omega⟩
    have hk : (next k).val=(next i).val := by
      rw [hnext,next_val]
      dsimp [k]
      rw [if_pos (by omega : i.val+1<n)]
    have he : next k=(⟨(next i).val,by omega⟩:Fin n) := Fin.ext hk
    exact he ▸ C.links k
  · by_cases he : i.val=g.val
    · have hn : i.val+1<n+1 := by omega
      have hnext : (next i).val=g.val+1 := by simp [next_val,he,hg]
      have hq : q i=C.point g := by
        rw [show q i=C.point ⟨i.val,by omega⟩ from insert_before _ _ _ _ (by omega)]
        congr 1
        exact Fin.ext he
      rw [hq,show q (next i)=x from insert_at _ _ _ _ hnext]
      exact h1
    · by_cases hat : i.val=g.val+1
      · rw [show q i=x from insert_at _ _ _ _ hat]
        by_cases hi' : i.val<n
        · have hnext : (next i).val=i.val+1 := by simp [next_val,show i.val+1<n+1 by omega]
          have hq : q (next i)=C.point (next g) := by
            rw [show q (next i)=C.point ⟨(next i).val-1,by have :=(next i).isLt; omega⟩ from insert_after _ _ _ _ (by omega)]
            congr 1
            apply Fin.ext
            change (next i).val-1=(next g).val
            rw [hnext,next_val,if_pos (by omega : g.val+1<n)]
            omega
          rw [hq]; exact h2
        · have hnext : (next i).val=0 := by simp [next_val,show ¬i.val+1<n+1 by omega]
          have hq : q (next i)=C.point (next g) := by
            rw [show q (next i)=C.point ⟨(next i).val,by omega⟩ from insert_before _ _ _ _ (by omega)]
            congr 1
            apply Fin.ext
            change (next i).val=(next g).val
            rw [hnext,next_val,if_neg (by omega : ¬g.val+1<n)]
          rw [hq]; exact h2
      · have hafter : g.val+1<i.val := by omega
        let k : Fin n := ⟨i.val-1,by omega⟩
        have hq : q i=C.point k := insert_after _ _ _ _ hafter
        rw [hq]
        by_cases hi' : i.val<n
        · have hnext : (next i).val=i.val+1 := by simp [next_val,show i.val+1<n+1 by omega]
          have hq' : q (next i)=C.point (next k) := by
            rw [show q (next i)=C.point ⟨(next i).val-1,by have :=(next i).isLt; omega⟩ from insert_after _ _ _ _ (by omega)]
            congr 1
            apply Fin.ext
            simp only [next_val]
            have hh : k.val+1<n := by dsimp [k]; omega
            rw [if_pos hh,if_pos (by omega : i.val+1<n+1)]
            dsimp [k]
            omega
          rw [hq']; exact C.links k
        · have hnext : (next i).val=0 := by simp [next_val,show ¬i.val+1<n+1 by omega]
          have hq' : q (next i)=C.point (next k) := by
            rw [show q (next i)=C.point ⟨(next i).val,by omega⟩ from insert_before _ _ _ _ (by omega)]
            congr 1
            apply Fin.ext
            simp only [next_val]
            have hh : ¬k.val+1<n := by dsimp [k]; omega
            rw [if_neg hh,if_neg (by omega : ¬i.val+1<n+1)]
          rw [hq']; exact C.links k

theorem dense_cycle (adj : V→V→Prop) (hir : ∀ v,¬adj v v) (r : ℕ)
    (hB : r+2≤Fintype.card V) (h3 : 3*r<Fintype.card V)
    (hin : ∀ v,(MissingIn adj v).card≤r) (hout : ∀ v,(MissingOut adj v).card≤r) :
    Nonempty (Cycle adj (Fintype.card V)) := by
  classical
  obtain ⟨m,hm,hm2,⟨C⟩⟩ := long_cycle_exists adj hir r hB hout
  let F := (range (Fintype.card V+1)).filter (fun n=>Nonempty (Cycle adj n))
  have hmF : m∈F := mem_filter.mpr ⟨mem_range.mpr (by have :=cycle_length_bound C; omega),⟨C⟩⟩
  let n := F.max' ⟨m,hmF⟩
  have hn := max'_mem F ⟨m,hmF⟩
  obtain ⟨Q⟩ := (mem_filter.mp hn).2
  have hmn : m≤n := le_max' F m hmF
  have hlen : 2*r<n := by omega
  have hnB : n≤Fintype.card V := cycle_length_bound Q
  have he : n=Fintype.card V := by
    by_contra! hne
    have hlt : n<Fintype.card V := by omega
    have hnot : ¬Function.Surjective Q.point := by
      intro hs
      have he := Fintype.card_le_of_surjective Q.point hs
      rw [Fintype.card_fin] at he
      omega
    unfold Function.Surjective at hnot
    push Not at hnot
    obtain ⟨x,hx⟩ := hnot
    have hx' : ∀ i,x≠Q.point i := fun i=>(hx i).symm
    obtain ⟨g,hg1,hg2⟩ := good_gap Q r hlen x hx' (hin x) (hout x)
    let Q' := insertCycle Q x g hx' hg1 hg2
    have hmem : n+1∈F := mem_filter.mpr ⟨mem_range.mpr (by omega),⟨Q'⟩⟩
    have hh := le_max' F _ hmem
    omega
  exact he ▸ ⟨Q⟩


theorem dense_hamiltonian_order (adj : V→V→Prop) (hir : ∀ v,¬adj v v) (r : ℕ)
    (hB : r+2≤Fintype.card V) (h3 : 3*r<Fintype.card V)
    (hin : ∀ v,(MissingIn adj v).card≤r) (hout : ∀ v,(MissingOut adj v).card≤r) :
    ∃ e : Fin (Fintype.card V)≃V,∀ i,adj (e i) (e (next i)) := by
  obtain ⟨C⟩ := dense_cycle adj hir r hB h3 hin hout
  have hb : Function.Bijective C.point := (Fintype.bijective_iff_injective_and_card _).mpr
    ⟨C.injective,by simp⟩
  exact ⟨Equiv.ofBijective C.point hb,C.links⟩

section Blocks
variable {B : Type*} [Fintype B] [DecidableEq B]

def blockAdj (zero : V→V→Prop) (head tail : B→V) (u v : B) : Prop :=
  u≠v ∧ zero (tail u) (head v)

theorem blocks_missing_out (zero : V→V→Prop) (head tail : B→V)
    (hhead : Function.Injective head) (hcross : ∀ u v,u≠v→tail u≠head v) (u : B) :
    (MissingOut (blockAdj zero head tail) u).card≤(MissingOut zero (tail u)).card := by
  classical
  let A := MissingOut (blockAdj zero head tail) u
  have hsub : A.image head⊆MissingOut zero (tail u) := by
    intro x hx
    obtain ⟨v,hv,rfl⟩ := mem_image.mp hx
    have hv' := (mem_filter.mp hv).2
    refine mem_filter.mpr ⟨mem_univ _,(hcross u v hv'.1.symm).symm,?_⟩
    intro hz
    exact hv'.2 ⟨hv'.1.symm,hz⟩
  have hh := card_le_card hsub
  rw [card_image_of_injective _ hhead] at hh
  exact hh

theorem blocks_missing_in (zero : V→V→Prop) (head tail : B→V)
    (htail : Function.Injective tail) (hcross : ∀ u v,u≠v→tail u≠head v) (u : B) :
    (MissingIn (blockAdj zero head tail) u).card≤(MissingIn zero (head u)).card := by
  classical
  let A := MissingIn (blockAdj zero head tail) u
  have hsub : A.image tail⊆MissingIn zero (head u) := by
    intro x hx
    obtain ⟨v,hv,rfl⟩ := mem_image.mp hx
    have hv' := (mem_filter.mp hv).2
    refine mem_filter.mpr ⟨mem_univ _,hcross v u hv'.1,?_⟩
    intro hz
    exact hv'.2 ⟨hv'.1,hz⟩
  have hh := card_le_card hsub
  rw [card_image_of_injective _ htail] at hh
  exact hh

theorem dense_block_completion (zero : V→V→Prop) (head tail : B→V)
    (hhead : Function.Injective head) (htail : Function.Injective tail)
    (hcross : ∀ u v,u≠v→tail u≠head v) (r : ℕ)
    (hB : r+2≤Fintype.card B) (h3 : 3*r<Fintype.card B)
    (hin : ∀ b,(MissingIn zero (head b)).card≤r)
    (hout : ∀ b,(MissingOut zero (tail b)).card≤r) :
    ∃ e : Fin (Fintype.card B)≃B,∀ i,zero (tail (e i)) (head (e (next i))) := by
  obtain ⟨e,he⟩ := dense_hamiltonian_order (blockAdj zero head tail)
    (fun b h=>h.1 rfl) r hB h3
    (fun b=>(blocks_missing_in zero head tail htail hcross b).trans (hin b))
    (fun b=>(blocks_missing_out zero head tail hhead hcross b).trans (hout b))
  exact ⟨e,fun i=>(he i).2⟩

end Blocks
end
end DenseZeroCycle
#print axioms DenseZeroCycle.outNeighbors_lower
#print axioms DenseZeroCycle.path_length_bound
#print axioms DenseZeroCycle.longestPath_exists
#print axioms DenseZeroCycle.next_val
#print axioms DenseZeroCycle.next_inj
#print axioms DenseZeroCycle.cycle_length_bound
#print axioms DenseZeroCycle.longest_outneighbors_present
#print axioms DenseZeroCycle.long_cycle_exists
#print axioms DenseZeroCycle.good_gap
#print axioms DenseZeroCycle.insert_before
#print axioms DenseZeroCycle.insert_at
#print axioms DenseZeroCycle.insert_after
#print axioms DenseZeroCycle.insert_injective
#print axioms DenseZeroCycle.dense_cycle
#print axioms DenseZeroCycle.dense_hamiltonian_order
#print axioms DenseZeroCycle.blocks_missing_out
#print axioms DenseZeroCycle.blocks_missing_in
#print axioms DenseZeroCycle.dense_block_completion
