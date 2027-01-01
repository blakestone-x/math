import Geometry
open scoped BigOperators
namespace SimultaneousUCT
variable {V : Type*} [DecidableEq V]
abbrev FullType (V : Type*) := List (V×Bool)
structure Small (V : Type*) where
  top : Option V
  second : Option V
  witnessed : Bool
deriving DecidableEq
def emptySmall : Small V := ⟨none,none,false⟩
def compress : FullType V→Small V
  | [] => emptySmall
  | a::[] => ⟨some a.1,none,a.2⟩
  | a::b::_ => ⟨some a.1,some b.1,a.2⟩
def sorted (r : V→ℤ) (s : FullType V) : Prop := s.Pairwise (fun a b=>r b.1<r a.1)
def witnessedTail (s : FullType V) : Prop := ∀ a∈s.tail,a.2=true
def fullSelect (r : V→ℤ) (v : V) (s : FullType V) : Option (FullType V) :=
  match s with
  | [] => some [(v,false)]
  | a::rest => if r a.1<r v ∧ a.2=true then some ((v,false)::a::rest) else none
def smallSelect (r : V→ℤ) (v : V) (s : Small V) : Option (Small V) :=
  match s.top with
  | none => some ⟨some v,none,false⟩
  | some a => if r a<r v ∧ s.witnessed=true then some ⟨some v,some a,false⟩ else none
omit [DecidableEq V] in
theorem select_simulates (r : V→ℤ) (v : V) (s : FullType V) :
    (fullSelect r v s).map compress=smallSelect r v (compress s) := by
  cases s with
  | nil => rfl
  | cons a rest =>
    cases rest <;> simp [fullSelect,smallSelect,compress]
omit [DecidableEq V] in
theorem select_preserves_sorted (r : V→ℤ) (v : V) (s s' : FullType V) (hs : sorted r s)
    (h : fullSelect r v s=some s') : sorted r s' := by
  cases s with
  | nil =>
    simp [fullSelect] at h
    subst s'
    simp [sorted]
  | cons a rest =>
    change List.Pairwise _ (a::rest) at hs
    simp only [List.pairwise_cons] at hs
    simp only [fullSelect] at h
    split_ifs at h with hc
    · injection h with he
      subst s'
      simp only [sorted,List.pairwise_cons]
      refine ⟨?_,hs⟩
      intro b hb
      rcases List.mem_cons.mp hb with rfl|hb
      · exact hc.1
      · exact (hs.1 b hb).trans hc.1
omit [DecidableEq V] in
theorem select_preserves_witnessedTail (r : V→ℤ) (v : V) (s s' : FullType V) (hs : witnessedTail s)
    (h : fullSelect r v s=some s') : witnessedTail s' := by
  cases s with
  | nil =>
    simp [fullSelect] at h
    subst s'
    simp [witnessedTail]
  | cons a rest =>
    simp only [fullSelect] at h
    split_ifs at h with hc
    · injection h with he
      subst s'
      intro b hb
      change b∈a::rest at hb
      rcases List.mem_cons.mp hb with rfl|hb
      · exact hc.2
      · exact hs b hb
def fullMark : FullType V→FullType V
  | [] => []
  | a::rest => (a.1,true)::rest
def smallMark (s : Small V) : Small V :=
  if s.top.isSome then {s with witnessed:=true} else s
omit [DecidableEq V] in
theorem mark_simulates (s : FullType V) : compress (fullMark s)=smallMark (compress s) := by
  cases s with
  | nil => rfl
  | cons a rest => cases rest <;> rfl
omit [DecidableEq V] in
theorem mark_preserves_sorted (r : V→ℤ) (s : FullType V) (hs : sorted r s) : sorted r (fullMark s) := by
  cases s with
  | nil => exact hs
  | cons a rest => simpa only [sorted,fullMark,List.pairwise_cons] using hs
omit [DecidableEq V] in
theorem mark_preserves_witnessedTail (s : FullType V) (hs : witnessedTail s) : witnessedTail (fullMark s) := by
  cases s <;> exact hs
def fullExpire (v : V) : FullType V→Option (FullType V)
  | []=>some []
  | a::rest=>if a.1=v then if a.2=true then some rest else none else some ((a::rest).filter (fun b=>b.1≠v))
def smallExpire (v : V) (s : Small V) : Option (Small V) :=
  if s.top=some v then if s.witnessed=true then some emptySmall else none
  else if s.second=some v then some {s with second:=none} else some s
theorem expire_simulates (r : V→ℤ) (v : V) (s : FullType V) (hs : sorted r s)
    (he : ∀ a∈s,r v≤r a.1) :
    (fullExpire v s).map compress=smallExpire v (compress s) := by
  cases s with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil =>
      by_cases ha : a.1=v
      · simp [fullExpire,smallExpire,compress,emptySmall,ha]
      · simp [fullExpire,smallExpire,compress,ha]
    | cons b tail =>
      have hab : r b.1<r a.1 := (List.pairwise_cons.mp hs).1 b (by simp)
      have hna : a.1≠v := by
        intro h
        have hbe:=he b (by simp)
        rw [←h] at hbe
        exact not_lt_of_ge hbe hab
      by_cases hb : b.1=v
      · have hnil : tail=[] := by
          by_contra hn
          obtain ⟨c,hc⟩ := List.exists_mem_of_ne_nil _ hn
          have hbc := (List.pairwise_cons.mp (List.pairwise_cons.mp hs).2).1 c hc
          have hce := he c (by simp [hc])
          rw [← hb] at hce
          exact not_lt_of_ge hce hbc
        subst tail
        simp [fullExpire,smallExpire,compress,hna,hb]
      · simp [fullExpire,smallExpire,compress,hna,hb]
theorem expire_preserves_sorted (r : V→ℤ) (v : V) (s s' : FullType V) (hs : sorted r s)
    (he : fullExpire v s=some s') : sorted r s' := by
  cases s with
  | nil => simp [fullExpire] at he; subst s'; exact hs
  | cons a rest =>
    simp only [fullExpire] at he
    split_ifs at he with h1 h2
    · injection he with h; subst s'
      exact (List.pairwise_cons.mp hs).2
    · injection he with h; subst s'
      exact hs.filter _
def cap (s : Small V) : ℕ := if s.top.isNone then 0 else if s.second.isNone then 1 else 2
omit [DecidableEq V] in
theorem cap_compress (s : FullType V) : cap (compress s)=min 2 s.length := by
  cases s with
  | nil => rfl
  | cons a rest => cases rest <;> simp [cap,compress]
end SimultaneousUCT
namespace SimultaneousUCT
variable {V : Type*} [DecidableEq V]
theorem expire_preserves_witnessedTail (v : V) (s s' : FullType V) (hs : witnessedTail s)
    (h : fullExpire v s=some s') : witnessedTail s' := by
  cases s with
  | nil => simp [fullExpire] at h; subst s'; exact hs
  | cons a rest =>
    simp only [fullExpire] at h
    split_ifs at h with h1 h2
    · injection h with hh; subst s'
      intro b hb
      exact hs b (List.mem_of_mem_tail hb)
    · injection h with hh; subst s'
      simp [h1,witnessedTail] at hs ⊢
      intro b hb
      exact (hs b hb).elim
end SimultaneousUCT
#print axioms SimultaneousUCT.FullType
#print axioms SimultaneousUCT.Small
#print axioms SimultaneousUCT.emptySmall
#print axioms SimultaneousUCT.compress
#print axioms SimultaneousUCT.sorted
#print axioms SimultaneousUCT.witnessedTail
#print axioms SimultaneousUCT.fullSelect
#print axioms SimultaneousUCT.smallSelect
#print axioms SimultaneousUCT.select_simulates
#print axioms SimultaneousUCT.select_preserves_sorted
#print axioms SimultaneousUCT.select_preserves_witnessedTail
#print axioms SimultaneousUCT.fullMark
#print axioms SimultaneousUCT.smallMark
#print axioms SimultaneousUCT.mark_simulates
#print axioms SimultaneousUCT.mark_preserves_sorted
#print axioms SimultaneousUCT.mark_preserves_witnessedTail
#print axioms SimultaneousUCT.fullExpire
#print axioms SimultaneousUCT.smallExpire
#print axioms SimultaneousUCT.expire_simulates
#print axioms SimultaneousUCT.expire_preserves_sorted
#print axioms SimultaneousUCT.cap
#print axioms SimultaneousUCT.cap_compress
#print axioms SimultaneousUCT.expire_preserves_witnessedTail
