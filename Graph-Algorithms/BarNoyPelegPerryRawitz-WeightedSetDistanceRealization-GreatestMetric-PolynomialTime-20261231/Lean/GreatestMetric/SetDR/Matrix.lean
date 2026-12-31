import SetDR.Algorithm

open scoped BigOperators
namespace SetDR
abbrev Dist := WithTop ℚ
abbrev Matrix (n : ℕ) := Fin n → Fin n → Dist

def triangles {C : Type*} (n : ℕ) (key : Fin n → Fin n → C) : List (Constraint C) :=
  (List.ofFn (fun i : Fin n => i)).flatMap fun i =>
    (List.ofFn (fun j : Fin n => j)).flatMap fun j =>
      List.ofFn fun h : Fin n => ⟨key i j,key i h,key h j⟩

theorem mem_triangles {C : Type*} {n : ℕ} (key : Fin n → Fin n → C)
    (i j h : Fin n) : ⟨key i j,key i h,key h j⟩ ∈ triangles n key := by
  simp only [triangles,List.mem_flatMap,List.mem_ofFn]
  exact ⟨i,⟨i,rfl⟩,j,⟨j,rfl⟩,h,rfl⟩

theorem triangles_cases {C : Type*} {n : ℕ} (key : Fin n → Fin n → C)
    {t : Constraint C} (ht : t∈triangles n key) :
    ∃ i j h : Fin n, t=⟨key i j,key i h,key h j⟩ := by
  simp only [triangles,List.mem_flatMap,List.mem_ofFn] at ht
  obtain ⟨i,_,j,_,h,he⟩ := ht
  exact ⟨i,j,h,he.symm⟩

def MatrixTriangle {n : ℕ} (d : Matrix n) : Prop :=
  ∀ i j h, d i j ≤ d i h+d h j

def MatrixAllowed {C : Type*} {n : ℕ} (A : C → Finset Dist)
    (key : Fin n → Fin n → C) (d : Matrix n) : Prop :=
  ∀ i j, d i j∈A (key i j)

def KeyRespect {C : Type*} {n : ℕ} (key : Fin n → Fin n → C) (d : Matrix n) : Prop :=
  ∀ i j k l, key i j=key k l → d i j=d k l

def MatrixFeasible {C : Type*} {n : ℕ} (A : C → Finset Dist)
    (key : Fin n → Fin n → C) (d : Matrix n) : Prop :=
  MatrixAllowed A key d ∧ MatrixTriangle d ∧ KeyRespect key d

def stateMatrix {C : Type*} {n : ℕ} {A : C → Finset Dist}
    (key : Fin n → Fin n → C) (d : State A) : Matrix n := fun i j => d.val (key i j)

theorem stateMatrix_feasible {C : Type*} {n : ℕ} {A : C → Finset Dist}
    (key : Fin n → Fin n → C) (d : State A) :
    Feasible (triangles n key) d ↔ MatrixFeasible A key (stateMatrix key d) := by
  constructor
  · intro h
    refine ⟨fun i j => d.mem _,fun i j k => h _ (mem_triangles key i j k),?_⟩
    intro i j k l he
    exact congrArg d.val he
  · intro h t ht
    obtain ⟨i,j,k,rfl⟩ := triangles_cases key ht
    exact h.2.1 i j k

noncomputable def matrixState {C : Type*} {n : ℕ} {A : C → Finset Dist}
    (key : Fin n → Fin n → C) (surj : ∀ c : C, ∃ i j, key i j=c)
    (m : Matrix n) (hm : MatrixAllowed A key m) : State A := by
  classical
  let i (c : C) := Classical.choose (surj c)
  let j (c : C) := Classical.choose (Classical.choose_spec (surj c))
  have he (c : C) : key (i c) (j c)=c := Classical.choose_spec (Classical.choose_spec (surj c))
  exact ⟨fun c => m (i c) (j c),fun c => by change m (i c) (j c) ∈ A c; have H := hm (i c) (j c); rw [he c] at H; exact H⟩

theorem matrixState_roundtrip {C : Type*} {n : ℕ} {A : C → Finset Dist}
    (key : Fin n → Fin n → C) (surj : ∀ c : C, ∃ i j, key i j=c)
    (m : Matrix n) (hm : MatrixAllowed A key m) (hr : KeyRespect key m) :
    stateMatrix key (matrixState key surj m hm)=m := by
  classical
  funext i j
  unfold stateMatrix matrixState
  exact hr _ _ i j (Classical.choose_spec (Classical.choose_spec (surj (key i j))))

inductive MatrixResult (n : ℕ)
  | yes : Matrix n → MatrixResult n
  | no : MatrixResult n
  | exhausted : MatrixResult n

def solveMatrix {C : Type*} [Fintype C] [DecidableEq C] {n : ℕ}
    (A : C → Finset Dist) (key : Fin n → Fin n → C) : MatrixResult n :=
  match solve A (triangles n key) with
  | .yes d => .yes (stateMatrix key d)
  | .no => .no
  | .exhausted => .exhausted

def MatrixCorrect {C : Type*} {n : ℕ} (A : C → Finset Dist) (key : Fin n → Fin n → C) :
    MatrixResult n → Prop
  | .yes d => MatrixFeasible A key d ∧
      ∀ e, MatrixFeasible A key e → ∀ i j, e i j ≤ d i j
  | .no => ¬∃ e, MatrixFeasible A key e
  | .exhausted => False

theorem solveMatrix_correct {C : Type*} [Fintype C] [DecidableEq C] {n : ℕ}
    (A : C → Finset Dist) (key : Fin n → Fin n → C)
    (surj : ∀ c : C, ∃ i j, key i j=c) :
    MatrixCorrect A key (solveMatrix A key) := by
  have hc := solve_correct A (triangles n key)
  unfold solveMatrix
  split
  · rename_i d hd
    rw [hd] at hc
    refine ⟨(stateMatrix_feasible key d).1 hc.1,?_⟩
    intro e he i j
    let s := matrixState key surj e he.1
    have hs : stateMatrix key s=e := matrixState_roundtrip key surj e he.1 he.2.2
    have H : Feasible (triangles n key) s := (stateMatrix_feasible key s).2 (by rwa [hs])
    rw [← hs]
    exact hc.2 s H (key i j)
  · rename_i hn
    rw [hn] at hc
    rintro ⟨e,he⟩
    let s := matrixState key surj e he.1
    have hs : stateMatrix key s=e := matrixState_roundtrip key surj e he.1 he.2.2
    exact hc ⟨s,(stateMatrix_feasible key s).2 (by rwa [hs])⟩
  · rename_i he
    rwa [he] at hc

def directedKey {n : ℕ} (i j : Fin n) : Fin n × Fin n := (i,j)

theorem directed_surj {n : ℕ} (c : Fin n × Fin n) : ∃ i j, directedKey i j=c :=
  ⟨c.1,c.2,rfl⟩

theorem directed_respect {n : ℕ} (d : Matrix n) : KeyRespect directedKey d := by
  intro i j k l h
  cases h
  rfl

def OrderedPair (n : ℕ) := {p : Fin n × Fin n // p.1≤p.2}

instance (n : ℕ) : DecidableEq (OrderedPair n) := inferInstanceAs (DecidableEq {p : Fin n×Fin n // p.1≤p.2})
instance (n : ℕ) : Fintype (OrderedPair n) := inferInstanceAs (Fintype {p : Fin n×Fin n // p.1≤p.2})

def symmetricKey {n : ℕ} (i j : Fin n) : OrderedPair n :=
  if h : i ≤ j then ⟨(i,j),h⟩ else ⟨(j,i),(lt_of_not_ge h).le⟩

theorem symmetricKey_le {n : ℕ} {i j : Fin n} (h : i ≤ j) :
    (symmetricKey i j).val=(i,j) := by simp [symmetricKey,h]

theorem symmetricKey_gt {n : ℕ} {i j : Fin n} (h : ¬i ≤ j) :
    (symmetricKey i j).val=(j,i) := by simp [symmetricKey,h]

theorem symmetric_surj {n : ℕ} (c : OrderedPair n) : ∃ i j, symmetricKey i j=c := by
  exact ⟨c.val.1,c.val.2,Subtype.ext (symmetricKey_le c.property)⟩

theorem symmetricKey_flip {n : ℕ} (i j : Fin n) : symmetricKey i j=symmetricKey j i := by
  apply Subtype.ext
  by_cases h : i ≤ j
  · by_cases k : j ≤ i
    · have he := le_antisymm h k
      subst j; rfl
    · rw [symmetricKey_le h,symmetricKey_gt k]
  · rw [symmetricKey_gt h,symmetricKey_le (lt_of_not_ge h).le]

def SymmetricMatrix {n : ℕ} (d : Matrix n) : Prop := ∀ i j, d i j=d j i

theorem symmetric_respect {n : ℕ} (d : Matrix n) :
    KeyRespect symmetricKey d ↔ SymmetricMatrix d := by
  constructor
  · intro h i j
    exact h i j j i (symmetricKey_flip i j)
  · intro h i j k l he
    have hh := congrArg Subtype.val he
    by_cases h1 : i ≤ j <;> by_cases h2 : k ≤ l
    · rw [symmetricKey_le h1,symmetricKey_le h2] at hh
      cases hh; rfl
    · rw [symmetricKey_le h1,symmetricKey_gt h2] at hh
      cases hh; exact h _ _
    · rw [symmetricKey_gt h1,symmetricKey_le h2] at hh
      cases hh; exact h _ _
    · rw [symmetricKey_gt h1,symmetricKey_gt h2] at hh
      cases hh; rfl

theorem directed_matrix_correct {n : ℕ} (A : Fin n×Fin n→Finset Dist) :
    MatrixCorrect A directedKey (solveMatrix A directedKey) :=
  solveMatrix_correct A directedKey directed_surj

theorem symmetric_matrix_correct {n : ℕ} (A : OrderedPair n→Finset Dist) :
    MatrixCorrect A symmetricKey (solveMatrix A symmetricKey) :=
  solveMatrix_correct A symmetricKey symmetric_surj

end SetDR

#print axioms SetDR.mem_triangles
#print axioms SetDR.triangles_cases
#print axioms SetDR.stateMatrix_feasible
#print axioms SetDR.matrixState_roundtrip
#print axioms SetDR.solveMatrix_correct
#print axioms SetDR.directed_surj
#print axioms SetDR.directed_respect
#print axioms SetDR.symmetricKey_le
#print axioms SetDR.symmetricKey_gt
#print axioms SetDR.symmetric_surj
#print axioms SetDR.symmetricKey_flip
#print axioms SetDR.symmetric_respect
#print axioms SetDR.directed_matrix_correct
#print axioms SetDR.symmetric_matrix_correct
