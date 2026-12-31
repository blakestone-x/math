import PakPerm.Expansion
namespace PakPerm
set_option linter.unnecessarySeqFocus false
open MvPolynomial
variable {I : Type*} [Fintype I] [DecidableEq I]

def degree (D : I→I→ℤ) (i : I) : ℕ :=
  ∑ j, if D i j ≠ 0 then 1 else 0
def targetFun (D : I→I→ℤ) : Vertex I → ℕ
  | .inl (.inl i) => degree D i - 1
  | .inl (.inr _) => 1
  | .inr a => if D a.1 a.2=1 then 1 else 0
noncomputable def target (D : I→I→ℤ) : Exp I := Finsupp.equivFunOnFinite.symm (targetFun D)

omit [DecidableEq I] in
theorem target_eval (D : I→I→ℤ) (a : Vertex I) : target D a = targetFun D a := rfl

def valid (D : I→I→ℤ) (f : I×I→Fin 4) : Prop :=
  ∀ a, (f a=0 ∨ f a=1) ∧ (D a.1 a.2=0 → f a=0)

omit [Fintype I] in
theorem localZ (D : I→I→ℤ) (a b : I×I) (k : Fin 4) :
    localExp D a k (z b) =
      if a=b ∧ D a.1 a.2=1 then (if k=0∨k=1 then 1 else if k=2 then 0 else 2) else 0 := by
  unfold localExp
  by_cases he : D a.1 a.2=1
  · rw [if_pos he]
    fin_cases k <;> simp [sx,sy,sz,x,y,z,he,Finsupp.single_apply] <;> split <;> omega
  · simp only [he, if_false, and_false]
    split <;> (try split) <;> simp [sx,sy,x,y,z] 

theorem totalZ (D : I→I→ℤ) (f : I×I→Fin 4) (a : I×I) :
    totalExp D f (z a) =
      if D a.1 a.2=1 then (if f a=0∨f a=1 then 1 else if f a=2 then 0 else 2) else 0 := by
  classical
  unfold totalExp
  rw [Finsupp.coe_finset_sum, Finset.sum_apply, Finset.sum_eq_single a]
  · simp [localZ]
  · intro b _ h
    simp [localZ,h]
  · simp

theorem valid_of_nonzero (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (f : I×I→Fin 4) (he : totalExp D f = target D) (hw : weight D f ≠ 0) :
    valid D f := by
  intro a
  have hlocal : localWeight D a (f a) ≠ 0 := by
    intro h
    apply hw
    unfold weight
    exact Finset.prod_eq_zero (Finset.mem_univ a) h
  have hz := congrArg (fun f : Exp I => f (z a)) he
  change totalExp D f (z a) = target D (z a) at hz
  rw [totalZ,target_eval] at hz
  have hd := hD a.1 a.2
  simp only [Finset.mem_insert,Finset.mem_singleton] at hd
  rcases hd with hd|hd|hd
  · simp [localWeight,hd] at hlocal
    constructor
    · by_contra! hn; simp [hn.1,hn.2] at hlocal
    · omega
  · simp [localWeight,hd] at hlocal
    exact ⟨Or.inl hlocal,fun _ => hlocal⟩
  · simp [targetFun,z,hd] at hz
    constructor
    · by_contra! hn
      simp [hn.1,hn.2] at hz
      split at hz <;> omega
    · omega

omit [Fintype I] in
theorem localX_valid (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (f : I×I→Fin 4) (hv : valid D f) (a : I×I) (i : I) :
    localExp D a (f a) (x i) =
      if a.1=i ∧ D a.1 a.2≠0 ∧ f a=0 then 1 else 0 := by
  have hd := hD a.1 a.2
  simp only [Finset.mem_insert,Finset.mem_singleton] at hd
  have h := hv a
  rcases hd with hd|hd|hd <;> rcases h.1 with h0|h1 <;>
    simp_all [localExp,sx,sy,sz,x,y,z,Finsupp.single_apply]

omit [Fintype I] in
theorem localY_valid (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (f : I×I→Fin 4) (hv : valid D f) (a : I×I) (i : I) :
    localExp D a (f a) (y i) =
      if a.2=i ∧ f a=1 then 1 else 0 := by
  have hd := hD a.1 a.2
  simp only [Finset.mem_insert,Finset.mem_singleton] at hd
  have h := hv a
  rcases hd with hd|hd|hd <;> rcases h.1 with h0|h1 <;>
    simp_all [localExp,sx,sy,sz,x,y,z,Finsupp.single_apply]
end PakPerm

#print axioms PakPerm.degree
#print axioms PakPerm.targetFun
#print axioms PakPerm.target
#print axioms PakPerm.target_eval
#print axioms PakPerm.valid
#print axioms PakPerm.localZ
#print axioms PakPerm.totalZ
#print axioms PakPerm.valid_of_nonzero
#print axioms PakPerm.localX_valid
#print axioms PakPerm.localY_valid
