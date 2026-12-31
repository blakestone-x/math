import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
namespace UenoPath
abbrev Word := List Bool
inductive Move : Word→Word→Prop
  | swap (a b:Bool) (p q:Word) : Move (p++[a,b]++q) (p++[b,a]++q)
  | triple (a:Bool) (p q:Word) : Move (p++[a,a,a]++q) (p++[!a,!a,!a]++q)
abbrev Reach := Relation.ReflTransGen Move
theorem move_symm : Symmetric Move := by
  intro l r h
  cases h with
  | swap a b p q => exact Move.swap b a p q
  | triple a p q => simpa using Move.triple (!a) p q
theorem reach_symm : Symmetric Reach := Relation.ReflTransGen.symmetric move_symm
theorem move_cons (a:Bool) {l r:Word} (h:Move l r) : Move (a::l) (a::r) := by
  cases h with
  | swap b c p q => exact Move.swap b c (a::p) q
  | triple b p q => exact Move.triple b (a::p) q
theorem perm_reach {l r:Word} (h:l.Perm r) : Reach l r := by
  induction h with
  | nil => exact Relation.ReflTransGen.refl
  | cons a h ih => exact Relation.ReflTransGen.lift (List.cons a) (fun _ _ h=>move_cons a h) ih
  | swap a b l => exact Relation.ReflTransGen.single (Move.swap b a [] l)
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2
theorem counts_length (l:Word) : l.count true+l.count false=l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => cases a <;> simp <;> omega
def canon (n k:ℕ) : Word := List.replicate k true++List.replicate (n-k) false
theorem canon_reach (l:Word) : Reach l (canon l.length (l.count true)) := by
  apply perm_reach
  rw [List.perm_iff_count]
  intro a
  cases a
  · simp [canon,List.count_append,List.count_replicate]
    have hh:=counts_length l
    omega
  · simp [canon,List.count_append,List.count_replicate]
theorem canon_step (n k:ℕ) (h:k+3≤n) : Reach (canon n k) (canon n (k+3)) := by
  have h₀ : n-k=3+(n-(k+3)) := by omega
  unfold canon
  rw [h₀,List.replicate_add,List.replicate_add]
  exact Relation.ReflTransGen.single (by simpa [List.append_assoc] using Move.triple false (List.replicate k true) (List.replicate (n-(k+3)) false))
theorem canon_increase (n k m:ℕ) (h:k+3*m≤n) : Reach (canon n k) (canon n (k+3*m)) := by
  induction m with
  | zero => simpa using (Relation.ReflTransGen.refl : Reach (canon n k) (canon n k))
  | succ m ih =>
    have hh := ih (by omega)
    have hstep := canon_step n (k+3*m) (by omega)
    exact hh.trans (by simpa [Nat.mul_succ,Nat.add_assoc] using hstep)
theorem canon_congr (n i j:ℕ) (hi:i≤n) (hj:j≤n) (h:i%3=j%3) :
    Reach (canon n i) (canon n j) := by
  wlog hle:i≤j generalizing i j
  · exact reach_symm (this j i hj hi h.symm (by omega))
  let m := (j-i)/3
  have hm : i+3*m=j := by dsimp [m];omega
  simpa [hm] using canon_increase n i m (by omega)
def delta (b:Bool) : ZMod 3 := if b then 1 else -1
def residue (l:Word) : ZMod 3 := (l.map delta).sum
theorem residue_counts (l:Word) : residue l=(l.count true:ZMod 3)-(l.count false:ZMod 3) := by
  induction l with
  | nil => simp [residue]
  | cons a l ih => cases a <;> simp [residue,delta] at * <;> rw [ih] <;> ring
theorem residue_congr (l r:Word) (hlen:l.length=r.length) (hr:residue l=residue r) :
    l.count true%3=r.count true%3 := by
  have hL := congrArg (fun n:ℕ=>(n:ZMod 3)) (counts_length l)
  have hR := congrArg (fun n:ℕ=>(n:ZMod 3)) (counts_length r)
  push_cast at hL hR
  rw [hlen] at hL
  rw [residue_counts,residue_counts] at hr
  have h2 : (2:ZMod 3)*(l.count true:ZMod 3)=(2:ZMod 3)*(r.count true:ZMod 3) := by linear_combination hr+hL-hR
  have h : (l.count true:ZMod 3)=(r.count true:ZMod 3) := mul_left_cancel₀ (by decide : (2:ZMod 3)≠0) h2
  exact (ZMod.natCast_eq_natCast_iff' _ _ 3).1 h
theorem same_endpoints_reachable (l r:Word) (hlen:l.length=r.length) (hr:residue l=residue r) : Reach l r := by
  have h1:=canon_reach l
  have h2:=canon_reach r
  rw [←hlen] at h2
  have hh:=canon_congr l.length (l.count true) (r.count true) (by have hh:=counts_length l;omega) (by have hh:=counts_length r;omega) (residue_congr l r hlen hr)
  exact h1.trans (hh.trans (reach_symm h2))
def beforeEnd (a:ZMod 3) : Word→List (ZMod 3)
  | []=>[]
  | b::l=>a::beforeEnd (a+delta b) l
def walk (a:ZMod 3) (l:Word) : List (ZMod 3) := beforeEnd a l++[a+residue l]
theorem residue_cons (b:Bool) (l:Word) : residue (b::l)=delta b+residue l := by simp [residue]
theorem walk_cons (a:ZMod 3) (b:Bool) (l:Word) : walk a (b::l)=a::walk (a+delta b) l := by
  simp [walk,beforeEnd,residue_cons,add_assoc]
theorem walk_append (a:ZMod 3) (p q:Word) : walk a (p++q)=beforeEnd a p++walk (a+residue p) q := by
  induction p generalizing a with
  | nil => simp [beforeEnd,residue]
  | cons b p ih =>
    rw [List.cons_append,walk_cons,ih,beforeEnd,residue_cons]
    simp [add_assoc]
theorem walk_length (a:ZMod 3) (l:Word) : (walk a l).length=l.length+1 := by induction l generalizing a with | nil=>rfl | cons b l ih=>rw [walk_cons,List.length_cons,ih,List.length_cons]
theorem walk_head (a:ZMod 3) (l:Word) : (walk a l).head?=some a := by cases l with | nil=>simp [walk,beforeEnd,residue] | cons b l=>rw [walk_cons];rfl
theorem walk_last (a:ZMod 3) (l:Word) : (walk a l).getLast?=some (a+residue l) := by simp [walk]
theorem walk_proper (a:ZMod 3) (l:Word) : (walk a l).IsChain (·≠·) := by
  induction l generalizing a with
  | nil => simp [walk,beforeEnd,residue]
  | cons b l ih =>
    rw [walk_cons]
    have hh : walk (a+delta b) l=(a+delta b)::(walk (a+delta b) l).tail := by
      cases l with
      | nil => simp [walk,beforeEnd,residue]
      | cons c l => rw [walk_cons];rfl
    rw [hh,List.isChain_cons_cons]
    refine ⟨?_,?_⟩
    · have hne : ∀ (b:Bool) (a:ZMod 3),a≠a+delta b := by decide
      exact hne b a
    · rw [←hh];exact ih _
inductive LocalSwap : List (ZMod 3)→List (ZMod 3)→Prop
  | single (p q:List (ZMod 3)) (a b c:ZMod 3) (hab:a≠b) (hac:a≠c) (hbc:b≠c) :
      LocalSwap (p++[a,b,a]++q) (p++[a,c,a]++q)
  | pair (p q:List (ZMod 3)) (a b c:ZMod 3) (hab:a≠b) (hac:a≠c) (hbc:b≠c) :
      LocalSwap (p++[a,b,c,a]++q) (p++[a,c,b,a]++q)
abbrev LocalReach := Relation.ReflTransGen LocalSwap
theorem delta_nonzero : ∀ b:Bool,delta b≠0 := by decide
theorem unlike_pair : ∀ b c:Bool,b≠c→∀ a:ZMod 3,
    a+delta b+delta c=a ∧ a+delta c+delta b=a ∧ a≠a+delta b ∧ a≠a+delta c ∧ a+delta b≠a+delta c := by decide
theorem triple_data : ∀ b:Bool,∀ a:ZMod 3,
    a+delta b+delta b+delta b=a ∧ a+delta (!b)+delta (!b)+delta (!b)=a ∧
    a+delta (!b)=a+delta b+delta b ∧ a+delta (!b)+delta (!b)=a+delta b ∧
    a≠a+delta b ∧ a≠a+delta b+delta b ∧ a+delta b≠a+delta b+delta b := by decide
theorem move_walk (start:ZMod 3) {l r:Word} (h:Move l r) : LocalReach (walk start l) (walk start r) := by
  cases h with
  | swap b c p q =>
    by_cases he:b=c
    · subst c;exact Relation.ReflTransGen.refl
    have hdata:=unlike_pair b c he (start+residue p)
    rcases hdata with ⟨h₁,h₂,h₃,h₄,h₅⟩
    simp only [List.append_assoc]
    rw [walk_append start p,walk_append start p]
    simp only [List.cons_append,List.nil_append,walk_cons,h₁,h₂]
    let a := start+residue p
    have hh : walk a q=a::(walk a q).tail := by
      cases q with
      | nil => simp [walk,beforeEnd,residue]
      | cons b q => rw [walk_cons];rfl
    rw [hh]
    exact Relation.ReflTransGen.single (by simpa [List.append_assoc] using LocalSwap.single (beforeEnd start p) (walk a q).tail a (a+delta b) (a+delta c) h₃ h₄ h₅)
  | triple b p q =>
    let a:=start+residue p
    rcases triple_data b a with ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇⟩
    simp only [List.append_assoc]
    rw [walk_append start p,walk_append start p]
    change LocalReach (beforeEnd start p++walk a ([b,b,b]++q)) (beforeEnd start p++walk a ([!b,!b,!b]++q))
    simp only [List.cons_append,List.nil_append,walk_cons]
    rw [h₁,h₂,h₄,h₃]
    let tail := (walk a q).tail
    have hh : walk a q=a::tail := by
      dsimp [tail]
      cases q with
      | nil => simp [walk,beforeEnd,residue]
      | cons b q => rw [walk_cons];rfl
    rw [hh]
    exact Relation.ReflTransGen.single (by simpa [List.append_assoc] using LocalSwap.pair (beforeEnd start p) tail a (a+delta b) (a+delta b+delta b) h₅ h₆ h₇)
theorem path_filling_connectivity (start:ZMod 3) (l r:Word) (hlen:l.length=r.length) (hr:residue l=residue r) :
    LocalReach (walk start l) (walk start r) := by
  have aux : ∀ l r:Word,Reach l r→LocalReach (walk start l) (walk start r) := by
    intro l r h
    induction h with
    | refl=>exact Relation.ReflTransGen.refl
    | tail _ h₂ ih=>exact ih.trans (move_walk start h₂)
  exact aux l r (same_endpoints_reachable l r hlen hr)
theorem delta_surj : ∀ a b:ZMod 3,a≠b→∃ e:Bool,a+delta e=b := by decide
theorem walk_complete (a:ZMod 3) (l:List (ZMod 3)) (h:(a::l).IsChain (·≠·)) :
    ∃ w:Word,walk a w=a::l := by
  induction l generalizing a with
  | nil => exact ⟨[],by simp [walk,beforeEnd,residue]⟩
  | cons b l ih =>
    rw [List.isChain_cons_cons] at h
    obtain ⟨e,he⟩ := delta_surj a b h.1
    obtain ⟨w,hw⟩ := ih b h.2
    exact ⟨e::w,by rw [walk_cons,he,hw]⟩
theorem delta_inj : Function.Injective delta := by decide
theorem walk_injective (a:ZMod 3) : Function.Injective (walk a) := by
  intro w v h
  induction w generalizing a v with
  | nil =>
    have hl := congrArg List.length h
    rw [walk_length,walk_length] at hl
    have hv : v.length=0 := by simpa using (Nat.add_right_cancel hl).symm
    exact (List.length_eq_zero_iff.1 hv).symm
  | cons b w ih =>
    cases v with
    | nil =>
      have hl := congrArg List.length h
      rw [walk_length,walk_length] at hl
      simp at hl
    | cons c v =>
      rw [walk_cons,walk_cons] at h
      have hh := List.cons.inj h
      have hhead := congrArg List.head? hh.2
      rw [walk_head,walk_head] at hhead
      have hbc : b=c := delta_inj (add_left_cancel (Option.some.inj hhead))
      subst c
      exact congrArg (List.cons b) (ih (a:=a+delta b) (v:=v) hh.2)
theorem all_fixed_paths_connected (a:ZMod 3) (l r:List (ZMod 3))
    (hl:(a::l).IsChain (·≠·)) (hr:(a::r).IsChain (·≠·)) (hlen:l.length=r.length)
    (hend:(a::l).getLast?=(a::r).getLast?) :
    LocalReach (a::l) (a::r) := by
  obtain ⟨w,hw⟩ := walk_complete a l hl
  obtain ⟨v,hv⟩ := walk_complete a r hr
  rw [←hw,←hv]
  have hlen' : w.length=v.length := by
    have h1:=congrArg List.length hw
    have h2:=congrArg List.length hv
    rw [walk_length,List.length_cons] at h1 h2
    omega
  rw [←hw,←hv,walk_last,walk_last] at hend
  exact path_filling_connectivity a w v hlen' (add_left_cancel (Option.some.inj hend))
def words : ℕ→List Word
  | 0=>[[]]
  | n+1=>(words n).map (List.cons true)++(words n).map (List.cons false)
theorem words_mem (n:ℕ) (w:Word) : w∈words n↔w.length=n := by
  induction n generalizing w with
  | zero=>cases w <;> simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words]
    | cons b w =>
      cases b <;> simp [words,ih]
theorem words_nodup (n:ℕ) : (words n).Nodup := by
  induction n with
  | zero=>simp [words]
  | succ n ih =>
    rw [words,List.nodup_append]
    refine ⟨ih.map (fun x y h=>List.cons.inj h |>.2),ih.map (fun x y h=>List.cons.inj h |>.2),?_⟩
    intro w hw w' hw' he
    obtain ⟨a,ha,rfl⟩ := List.mem_map.1 hw
    obtain ⟨b,hb,rfl⟩ := List.mem_map.1 hw'
    exact Bool.noConfusion (List.cons.inj he).1
def wordCount (n:ℕ) (r:ZMod 3) : ℕ := ((words n).filter (fun w=>decide (residue w=r))).length
theorem wordCount_rec (n:ℕ) (r:ZMod 3) :
    wordCount (n+1) r=wordCount n (r-1)+wordCount n (r+1) := by
  unfold wordCount
  rw [words,List.filter_append,List.length_append,List.filter_map,List.filter_map,List.length_map,List.length_map]
  congr 1
  · congr 1
    apply List.filter_congr
    intro w _
    change decide (residue (_::w)=r)=decide _
    rw [residue_cons,show delta true=1 by rfl]
    congr 1
    apply propext
    constructor <;> intro h <;> linear_combination h
  · congr 1
    apply List.filter_congr
    intro w _
    change decide (residue (_::w)=r)=decide _
    rw [residue_cons,show delta false= -1 by rfl]
    congr 1
    apply propext
    constructor <;> intro h <;> linear_combination h
theorem wordCount_zero (r:ZMod 3) : wordCount 0 r=if r=0 then 1 else 0 := by
  unfold wordCount words residue
  by_cases h:r=0
  · subst r;simp
  · simp [h,Ne.symm h]
theorem wordCount_symm (n:ℕ) : wordCount n 1=wordCount n 2 := by
  induction n with
  | zero=>decide
  | succ n ih =>
    rw [wordCount_rec,wordCount_rec]
    have h1:(1:ZMod 3)-1=0 := by decide
    have h2:(1:ZMod 3)+1=2 := by decide
    have h3:(2:ZMod 3)-1=1 := by decide
    have h4:(2:ZMod 3)+1=0 := by decide
    rw [h1,h2,h3,h4,ih,Nat.add_comm]
theorem wordCount_exact (n:ℕ) :
    (3:ℤ)*wordCount n 0=2^n+2*(-1:ℤ)^n ∧
    (3:ℤ)*wordCount n 1=2^n-(-1:ℤ)^n ∧
    (3:ℤ)*wordCount n 2=2^n-(-1:ℤ)^n := by
  induction n with
  | zero=>decide
  | succ n ih =>
    rcases ih with ⟨h₁,h₂,h₃⟩
    simp only [wordCount_rec,show (0:ZMod 3)-1=2 by decide,show (0:ZMod 3)+1=1 by decide,
      show (1:ZMod 3)-1=0 by decide,show (1:ZMod 3)+1=2 by decide,
      show (2:ZMod 3)-1=1 by decide,show (2:ZMod 3)+1=0 by decide,Nat.cast_add,pow_succ]
    constructor
    · linarith
    · constructor <;> linarith
theorem path_count9 : wordCount 9 0=170 ∧ wordCount 9 1=171 ∧ wordCount 9 2=171 := by
  obtain ⟨h₁,h₂,h₃⟩ := wordCount_exact 9
  norm_num at h₁ h₂ h₃
  exact ⟨by omega,by omega,by omega⟩
theorem path_count13 : wordCount 13 0=2730 ∧ wordCount 13 1=2731 ∧ wordCount 13 2=2731 := by
  obtain ⟨h₁,h₂,h₃⟩ := wordCount_exact 13
  norm_num at h₁ h₂ h₃
  exact ⟨by omega,by omega,by omega⟩
section TwoColor
variable {C:Type*}
theorem twoColor_tail_unique (a c d:C) (l r:List C)
    (ha:a=c∨a=d) (hl:(a::l).IsChain (·≠·)) (hr:(a::r).IsChain (·≠·))
    (hL:∀ x∈l,x=c∨x=d) (hR:∀ x∈r,x=c∨x=d) (hlen:l.length=r.length) : l=r := by
  induction l generalizing a r with
  | nil=>cases r <;> simp_all
  | cons b l ih =>
    cases r with
    | nil=>simp at hlen
    | cons e r =>
      rw [List.isChain_cons_cons] at hl hr
      have hb:=hL b (by simp)
      have he:=hR e (by simp)
      have hbe : b=e := by rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> rcases he with rfl|rfl <;> simp_all
      subst e
      exact congrArg (List.cons b) (ih b r hb hl.2 hr.2 (fun x hx=>hL x (by simp [hx])) (fun x hx=>hR x (by simp [hx])) (by simpa using hlen))
end TwoColor
def fillings (n:ℕ) (a b:ZMod 3) : List (List (ZMod 3)) :=
    ((words n).filter (fun w=>decide (residue w=b-a))).map (walk a)
theorem fillings_length (n:ℕ) (a b:ZMod 3) : (fillings n a b).length=wordCount n (b-a) := by simp [fillings,wordCount]
theorem fillings_nodup (n:ℕ) (a b:ZMod 3) : (fillings n a b).Nodup :=
  ((words_nodup n).filter _).map (walk_injective a)
theorem fillings_mem (n:ℕ) (a b:ZMod 3) (l:List (ZMod 3)) :
    l∈fillings n a b ↔ l.length=n+1 ∧ l.head?=some a ∧ l.getLast?=some b ∧ l.IsChain (·≠·) := by
  constructor
  · intro hl
    obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hl
    obtain ⟨hm,hr⟩ := List.mem_filter.1 hw
    refine ⟨by rw [walk_length,(words_mem n w).1 hm],walk_head _ _,?_,walk_proper _ _⟩
    rw [walk_last,of_decide_eq_true hr]
    congr 1
    ring
  · rintro ⟨hlen,hhead,hlast,hproper⟩
    cases l with
    | nil=>simp at hlen
    | cons c l =>
      have he:c=a := Option.some.inj hhead
      subst c
      obtain ⟨w,hw⟩ := walk_complete a l hproper
      apply List.mem_map.2
      refine ⟨w,List.mem_filter.2 ⟨?_,?_⟩,hw⟩
      · apply (words_mem n w).2
        have hh:=congrArg List.length hw
        rw [walk_length] at hh
        omega
      · rw [←hw,walk_last] at hlast
        exact decide_eq_true (by have hh:=Option.some.inj hlast;linear_combination hh)
theorem fillings_connected (n:ℕ) (a b:ZMod 3) (l r:List (ZMod 3))
    (hl:l∈fillings n a b) (hr:r∈fillings n a b) : LocalReach l r := by
  obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hl
  obtain ⟨v,hv,rfl⟩ := List.mem_map.1 hr
  obtain ⟨hw1,hw2⟩:=List.mem_filter.1 hw
  obtain ⟨hv1,hv2⟩:=List.mem_filter.1 hv
  exact path_filling_connectivity a w v ((words_mem _ _).1 hw1 |>.trans ((words_mem _ _).1 hv1).symm)
    ((of_decide_eq_true hw2).trans (of_decide_eq_true hv2).symm)
end UenoPath

#print axioms UenoPath.move_symm
#print axioms UenoPath.reach_symm
#print axioms UenoPath.move_cons
#print axioms UenoPath.perm_reach
#print axioms UenoPath.counts_length
#print axioms UenoPath.canon_reach
#print axioms UenoPath.canon_step
#print axioms UenoPath.canon_increase
#print axioms UenoPath.canon_congr
#print axioms UenoPath.residue_counts
#print axioms UenoPath.residue_congr
#print axioms UenoPath.same_endpoints_reachable
#print axioms UenoPath.residue_cons
#print axioms UenoPath.walk_cons
#print axioms UenoPath.walk_append
#print axioms UenoPath.walk_length
#print axioms UenoPath.walk_head
#print axioms UenoPath.walk_last
#print axioms UenoPath.walk_proper
#print axioms UenoPath.delta_nonzero
#print axioms UenoPath.unlike_pair
#print axioms UenoPath.triple_data
#print axioms UenoPath.move_walk
#print axioms UenoPath.path_filling_connectivity
#print axioms UenoPath.delta_surj
#print axioms UenoPath.walk_complete
#print axioms UenoPath.delta_inj
#print axioms UenoPath.walk_injective
#print axioms UenoPath.all_fixed_paths_connected
#print axioms UenoPath.words_mem
#print axioms UenoPath.words_nodup
#print axioms UenoPath.wordCount_rec
#print axioms UenoPath.wordCount_zero
#print axioms UenoPath.wordCount_symm
#print axioms UenoPath.wordCount_exact
#print axioms UenoPath.path_count9
#print axioms UenoPath.path_count13
#print axioms UenoPath.twoColor_tail_unique
#print axioms UenoPath.fillings_length
#print axioms UenoPath.fillings_nodup
#print axioms UenoPath.fillings_mem
#print axioms UenoPath.fillings_connected
