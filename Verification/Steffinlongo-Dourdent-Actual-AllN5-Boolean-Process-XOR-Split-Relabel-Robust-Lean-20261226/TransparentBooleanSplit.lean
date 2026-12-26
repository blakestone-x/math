import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Basic
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.FinCases

namespace TransparentBooleanSplit
abbrev Configuration (I : Type*) := I → Bool
abbrev LocalOps (I : Type*) := I → Bool → Bool
abbrev Consistent {I : Type*} (w : Configuration I → Configuration I) : Prop :=
  ∀ F : LocalOps I, ∃! a : Configuration I, ∀ i, a i = F i (w a i)
abbrev Robust {I : Type*} (w : Configuration I → Configuration I) : Prop :=
  ∀ i : I, ∀ v : Bool, ∃ a b : Configuration I,
    a i ≠ b i ∧ (∀ j ≠ i, a j = b j) ∧
    w a i = v ∧ w b i = v ∧ w a ≠ w b

variable {I J : Type*}

def merge (a : Configuration (Sum I Bool)) : Configuration (Option I)
  | some i => a (.inl i)
  | none => Bool.xor (a (.inr false)) (a (.inr true))

def split (w : Configuration (Option I) → Configuration (Option I))
    (a : Configuration (Sum I Bool)) : Configuration (Sum I Bool)
  | .inl i => w (merge a) (some i)
  | .inr _ => w (merge a) none

def mergedOps (F : LocalOps (Sum I Bool)) : LocalOps (Option I)
  | some i => F (.inl i)
  | none => fun v => Bool.xor (F (.inr false) v) (F (.inr true) v)

def liftSolved (w : Configuration (Option I) → Configuration (Option I))
    (F : LocalOps (Sum I Bool)) (a : Configuration (Option I)) :
    Configuration (Sum I Bool)
  | .inl i => a (some i)
  | .inr b => F (.inr b) (w a none)

theorem merge_liftSolved
    (w : Configuration (Option I) → Configuration (Option I)) (F : LocalOps (Sum I Bool))
    (a : Configuration (Option I)) (ha : ∀ i, a i = mergedOps F i (w a i)) :
    merge (liftSolved w F a) = a := by
  funext i
  cases i with
  | none => exact (ha none).symm
  | some i => rfl

theorem merge_of_solution
    (w : Configuration (Option I) → Configuration (Option I)) (F : LocalOps (Sum I Bool))
    (x : Configuration (Sum I Bool)) (hx : ∀ j, x j = F j (split w x j)) :
    ∀ i, merge x i = mergedOps F i (w (merge x) i) := by
  intro i
  cases i with
  | none =>
    change Bool.xor (x (.inr false)) (x (.inr true)) =
      Bool.xor (F (.inr false) (w (merge x) none)) (F (.inr true) (w (merge x) none))
    rw [hx (.inr false), hx (.inr true)]
    rfl
  | some i => exact hx (.inl i)

theorem split_consistent
    (w : Configuration (Option I) → Configuration (Option I))
    (hw : Consistent w) : Consistent (split w) := by
  intro F
  obtain ⟨a, ha, huniq⟩ := hw (mergedOps F)
  have hm := merge_liftSolved w F a ha
  refine ⟨liftSolved w F a, ?_, ?_⟩
  · intro j
    cases j with
    | inl i =>
      change a (some i) = F (.inl i) (w (merge (liftSolved w F a)) (some i))
      rw [hm]
      exact ha (some i)
    | inr b =>
      change F (.inr b) (w a none) = F (.inr b) (w (merge (liftSolved w F a)) none)
      rw [hm]
  · intro x hx
    have hmx : merge x = a := huniq (merge x) (merge_of_solution w F x hx)
    funext j
    cases j with
    | inl i => exact congrFun hmx (some i)
    | inr b =>
      change x (.inr b) = F (.inr b) (w a none)
      rw [hx (.inr b)]
      change F (.inr b) (w (merge x) none) = _
      rw [hmx]

def liftAt (c : Bool) (a : Configuration (Option I)) :
    Configuration (Sum I Bool)
  | .inl i => a (some i)
  | .inr b => if b = c then a none else false

theorem merge_liftAt (c : Bool) (a : Configuration (Option I)) :
    merge (liftAt c a) = a := by
  funext i
  cases i with
  | some i => rfl
  | none => cases c <;> simp [merge, liftAt]

theorem split_liftAt_vector_ne
    (w : Configuration (Option I) → Configuration (Option I)) (c : Bool)
    (a b : Configuration (Option I)) (hn : w a ≠ w b) :
    split w (liftAt c a) ≠ split w (liftAt c b) := by
  intro h
  apply hn
  funext i
  cases i with
  | some i =>
    have hh := congrFun h (Sum.inl i)
    simpa only [split, merge_liftAt] using hh
  | none =>
    have hh := congrFun h (Sum.inr false)
    simpa only [split, merge_liftAt] using hh

theorem split_robust
    (w : Configuration (Option I) → Configuration (Option I))
    (hw : Robust w) : Robust (split w) := by
  intro j v
  cases j with
  | inl i =>
    obtain ⟨a,b,hab,hsame,ha,hb,hne⟩ := hw (some i) v
    refine ⟨liftAt false a, liftAt false b, hab, ?_, ?_, ?_, split_liftAt_vector_ne w false a b hne⟩
    · intro k hk
      cases k with
      | inl k =>
        change a (some k) = b (some k)
        apply hsame
        intro h
        apply hk
        exact congrArg Sum.inl (Option.some.inj h)
      | inr k =>
        have hh := hsame none (by simp)
        simp [liftAt, hh]
    · simpa only [split, merge_liftAt] using ha
    · simpa only [split, merge_liftAt] using hb
  | inr c =>
    obtain ⟨a,b,hab,hsame,ha,hb,hne⟩ := hw none v
    refine ⟨liftAt c a, liftAt c b, ?_, ?_, ?_, ?_, split_liftAt_vector_ne w c a b hne⟩
    · simpa [liftAt] using hab
    · intro k hk
      cases k with
      | inl i => exact hsame (some i) (by simp)
      | inr d =>
        have hd : d ≠ c := fun h => hk (congrArg Sum.inr h)
        simp [liftAt, hd]
    · simpa only [split, merge_liftAt] using ha
    · simpa only [split, merge_liftAt] using hb

theorem robust_nonconstant (w : Configuration I → Configuration I) (hw : Robust w)
    (i : I) : ∃ a b, w a i ≠ w b i := by
  obtain ⟨a,_,_,_,ha,_,_⟩ := hw i false
  obtain ⟨b,_,_,_,hb,_,_⟩ := hw i true
  exact ⟨a,b,by simp [ha,hb]⟩

def reindex (e : I ≃ J) (w : Configuration I → Configuration I)
    (a : Configuration J) (j : J) : Bool := w (fun i => a (e i)) (e.symm j)

theorem reindex_consistent (e : I ≃ J) (w : Configuration I → Configuration I)
    (hw : Consistent w) : Consistent (reindex e w) := by
  intro F
  let F' : LocalOps I := fun i => F (e i)
  obtain ⟨a,ha,huniq⟩ := hw F'
  let b : Configuration J := fun j => a (e.symm j)
  have hback : (fun i => b (e i)) = a := by funext i; simp [b]
  refine ⟨b, ?_, ?_⟩
  · intro j
    change a (e.symm j) = F j (w (fun i => b (e i)) (e.symm j))
    rw [hback]
    simpa [F'] using ha (e.symm j)
  · intro x hx
    have halv : ∀ i, x (e i) = F' i (w (fun j => x (e j)) i) := by
      intro i
      simpa [reindex,F'] using hx (e i)
    have hxa : (fun i => x (e i)) = a := huniq _ halv
    funext j
    have h := congrFun hxa (e.symm j)
    simpa [b] using h

theorem reindex_robust (e : I ≃ J) (w : Configuration I → Configuration I)
    (hw : Robust w) : Robust (reindex e w) := by
  intro j v
  obtain ⟨a,b,hab,hsame,ha,hb,hne⟩ := hw (e.symm j) v
  let a' : Configuration J := fun x => a (e.symm x)
  let b' : Configuration J := fun x => b (e.symm x)
  have ha' : (fun i => a' (e i)) = a := by funext i; simp [a']
  have hb' : (fun i => b' (e i)) = b := by funext i; simp [b']
  refine ⟨a',b',hab,?_,?_,?_,?_⟩
  · intro k hk
    exact hsame _ (fun h => hk (e.symm.injective h))
  · simpa only [reindex,ha'] using ha
  · simpa only [reindex,hb'] using hb
  · intro h
    apply hne
    funext i
    have hh := congrFun h (e i)
    simpa only [reindex,ha',hb',Equiv.symm_apply_apply] using hh

theorem one_more (m : ℕ)
    (h : ∃ w : Configuration (Fin (m+1)) → Configuration (Fin (m+1)), Consistent w ∧ Robust w) :
    ∃ w : Configuration (Fin (m+2)) → Configuration (Fin (m+2)), Consistent w ∧ Robust w := by
  obtain ⟨w,hwc,hwr⟩ := h
  let e₁ := finSuccEquiv m
  let w₁ := reindex e₁ w
  have hw₁c : Consistent w₁ := reindex_consistent e₁ w hwc
  have hw₁r : Robust w₁ := reindex_robust e₁ w hwr
  let e₂ : Sum (Fin m) Bool ≃ Fin (m+2) :=
    (Equiv.sumCongr (Equiv.refl _) finTwoEquiv.symm).trans finSumFinEquiv
  exact ⟨reindex e₂ (split w₁), reindex_consistent e₂ (split w₁) (split_consistent w₁ hw₁c),
    reindex_robust e₂ (split w₁) (split_robust w₁ hw₁r)⟩

theorem all_larger
    (h : ∃ w : Configuration (Fin 5) → Configuration (Fin 5), Consistent w ∧ Robust w) :
    ∀ k : ℕ, ∃ w : Configuration (Fin (k+5)) → Configuration (Fin (k+5)), Consistent w ∧ Robust w := by
  intro k
  induction k with
  | zero => exact h
  | succ k ih =>
    have h' : ∃ w : Configuration (Fin ((k+4)+1)) → Configuration (Fin ((k+4)+1)),
        Consistent w ∧ Robust w := ih
    exact one_more (k+4) h'

def relabel (out inp : I → Bool ≃ Bool)
    (w : Configuration I → Configuration I) (a : Configuration I) (i : I) : Bool :=
  inp i (w (fun j => (out j).symm (a j)) i)

theorem relabel_robust (out inp : I → Bool ≃ Bool)
    (w : Configuration I → Configuration I) (hw : Robust w) :
    Robust (relabel out inp w) := by
  intro i v
  obtain ⟨a,b,hab,hsame,ha,hb,hne⟩ := hw i ((inp i).symm v)
  let a' : Configuration I := fun j => out j (a j)
  let b' : Configuration I := fun j => out j (b j)
  have ha' : (fun j => (out j).symm (a' j)) = a := by funext j; simp [a']
  have hb' : (fun j => (out j).symm (b' j)) = b := by funext j; simp [b']
  refine ⟨a',b',fun h => hab ((out i).injective h),?_,?_,?_,?_⟩
  · intro j hj
    exact congrArg (out j) (hsame j hj)
  · rw [relabel,ha',ha]
    exact (inp i).apply_symm_apply v
  · rw [relabel,hb',hb]
    exact (inp i).apply_symm_apply v
  · intro h
    apply hne
    funext j
    apply (inp j).injective
    have hh := congrFun h j
    simpa only [relabel,ha',hb'] using hh

theorem relabel_consistent (out inp : I → Bool ≃ Bool)
    (w : Configuration I → Configuration I) (hw : Consistent w) :
    Consistent (relabel out inp w) := by
  intro F
  let F' : LocalOps I := fun i v => (out i).symm (F i (inp i v))
  obtain ⟨a,ha,huniq⟩ := hw F'
  let a' : Configuration I := fun i => out i (a i)
  have ha' : (fun j => (out j).symm (a' j)) = a := by funext j; simp [a']
  refine ⟨a', ?_, ?_⟩
  · intro i
    rw [relabel,ha']
    change out i (a i) = _
    simpa [F'] using congrArg (out i) (ha i)
  · intro x hx
    let y : Configuration I := fun i => (out i).symm (x i)
    have hy : ∀ i, y i = F' i (w y i) := by
      intro i
      exact congrArg (out i).symm (hx i)
    have hya := huniq y hy
    funext i
    have hi := congrArg (out i) (congrFun hya i)
    simpa [y,a'] using hi

theorem not_transparent (w : Configuration I → Configuration I) (hw : Robust w) :
    ¬ ∃ i : I, ∀ a b : Configuration I,
      a i ≠ b i → (∀ j ≠ i, a j = b j) → w a i = true → w a = w b := by
  rintro ⟨i,ht⟩
  obtain ⟨a,b,ha,hs,hv,_,hn⟩ := hw i true
  exact hn (ht a b ha hs hv)

theorem consistent_no_self (w : Configuration I → Configuration I) (hw : Consistent w)
    (i : I) (a b : Configuration I) (hs : ∀ j ≠ i, a j = b j) : w a i = w b i := by
  classical
  by_contra hn
  let F : LocalOps I := fun j v => if j = i then
    (if v = w a j then a j else b j) else a j
  have ha : ∀ j, a j = F j (w a j) := by
    intro j
    by_cases hj : j = i
    · simp [F,hj]
    · simp [F,hj]
  have hb : ∀ j, b j = F j (w b j) := by
    intro j
    by_cases hj : j = i
    · subst j
      simp [F,Ne.symm hn]
    · simp [F,hj,hs j hj]
  obtain ⟨x,_,hu⟩ := hw F
  have hab : a = b := (hu a ha).trans (hu b hb).symm
  exact hn (congrArg (fun a => w a i) hab)

def blend [DecidableEq I] (s : Finset I) (a b : Configuration I) :
    Configuration I := fun j => if j ∈ s then b j else a j

theorem one_edge_changes [Fintype I] (f : Configuration I → Bool)
    (a b : Configuration I) (hne : f a ≠ f b) :
    ∃ k : I, ∃ x y : Configuration I,
      x k ≠ y k ∧ (∀ j ≠ k, x j = y j) ∧ f x ≠ f y := by
  classical
  by_contra h
  push Not at h
  have hedge : ∀ k : I, ∀ x y : Configuration I, (∀ j ≠ k, x j = y j) → f x = f y := by
    intro k x y hs
    by_cases hk : x k = y k
    · have heq : x = y := by
        funext j
        by_cases hj : j = k
        · simpa [hj] using hk
        · exact hs j hj
      rw [heq]
    · exact h k x y hk hs
  have hall : ∀ s : Finset I, f (blend s a b) = f a := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      have hh : blend (∅ : Finset I) a b = a := by funext j; simp [blend]
      rw [hh]
    | @insert k s hk ih =>
      rw [← ih]
      apply hedge k
      intro j hj
      simp [blend,hj]
  apply hne
  have hh : blend (Finset.univ : Finset I) a b = b := by funext j; simp [blend]
  rw [← hh]
  exact (hall Finset.univ).symm

theorem actual_no_global_past [Fintype I] (w : Configuration I → Configuration I)
    (hwc : Consistent w) (hwr : Robust w) :
    ∀ i : I, ∃ k : I, k ≠ i ∧ ∃ x y : Configuration I,
      x k ≠ y k ∧ (∀ j ≠ k, x j = y j) ∧ w x i ≠ w y i := by
  intro i
  obtain ⟨a,b,hne⟩ := robust_nonconstant w hwr i
  obtain ⟨k,x,y,hk,hs,hn⟩ := one_edge_changes (fun a => w a i) a b hne
  have hki : k ≠ i := by
    intro h
    subst k
    exact hn (consistent_no_self w hwc i x y hs)
  exact ⟨k,hki,x,y,hk,hs,hn⟩

#print axioms consistent_no_self
#print axioms one_edge_changes
#print axioms actual_no_global_past
#print axioms relabel_robust
#print axioms relabel_consistent
#print axioms not_transparent
#print axioms reindex_consistent
#print axioms reindex_robust
#print axioms one_more
#print axioms all_larger
#print axioms split_consistent
#print axioms split_robust
#print axioms robust_nonconstant
end TransparentBooleanSplit
