import BackAndForth
namespace H94
open Classical FirstOrder
noncomputable section
inductive PathRelation : ℕ→Type
  | marker : PathRelation 1
  | successor : PathRelation 2
def PathLanguage : FirstOrder.Language where
  Functions := fun _=>Empty
  Relations := PathRelation
@[reducible] def pathStructure {X:Type*} (A:RelGraph X) : PathLanguage.Structure X where
  funMap f := Empty.elim f
  RelMap r xs:=match r with
    | .marker=>A.U (xs 0)
    | .successor=>A.E (xs 0) (xs 1)
def realizeGraph {X:Type*} (A:RelGraph X) {n:ℕ}
    (φ:PathLanguage.BoundedFormula Empty n) (xs:Fin n→X) : Prop :=
  letI := pathStructure A
  φ.Realize Empty.elim xs
def formulaDepth {n:ℕ} : PathLanguage.BoundedFormula Empty n→ℕ
  | .falsum=>0
  | .equal _ _=>0
  | .rel _ _=>0
  | .imp φ ψ=>max (formulaDepth φ) (formulaDepth ψ)
  | .all φ=>formulaDepth φ+1
theorem term_variable {n:ℕ} (t:PathLanguage.Term (Empty ⊕ Fin n)) :
    ∃ i:Fin n,t=.var (Sum.inr i) := by
  cases t with
  | var v=>cases v with
    | inl e=>exact Empty.elim e
    | inr i=>exact ⟨i,rfl⟩
  | func f ts=>exact Empty.elim f
theorem match_recognizes_eq {t u:Bool} {k r:ℕ} {xs:Fin k→Domain t} {ys:Fin k→Domain u}
    (h:Match r xs ys) (i j:Fin k) : xs i=xs j ↔ ys i=ys j := by
  rw [← shift_zero_iff,← shift_zero_iff]
  exact h.2 i j 0 (by simp)
theorem match_recognizes_edge {t u:Bool} {k r:ℕ} {xs:Fin k→Domain t} {ys:Fin k→Domain u}
    (h:Match r xs ys) (hr:1≤r) (i j:Fin k) : edge (xs i) (xs j) ↔ edge (ys i) (ys j) :=
  h.2 i j 1 (by simp; omega)

theorem realizeGraph_match {n:ℕ} (φ:PathLanguage.BoundedFormula Empty n) :
    ∀ {t u:Bool} {xs:Fin n→Domain t} {ys:Fin n→Domain u},
      Match (2^(formulaDepth φ)) xs ys →
      (realizeGraph (forest t false) φ xs↔realizeGraph (forest u false) φ ys) := by
  induction φ with
  | falsum=>intros; rfl
  | equal t1 t2 =>
    intro t u xs ys h
    obtain ⟨i,rfl⟩:=term_variable t1
    obtain ⟨j,rfl⟩:=term_variable t2
    exact match_recognizes_eq h i j
  | @rel n l R ts =>
    intro t u xs ys h
    cases R with
    | marker =>
      change (forest t false).U (@Language.Term.realize PathLanguage (Domain t) (pathStructure (forest t false)) _ (Sum.elim Empty.elim xs) (ts 0)) ↔
        (forest u false).U (@Language.Term.realize PathLanguage (Domain u) (pathStructure (forest u false)) _ (Sum.elim Empty.elim ys) (ts 0))
      simp [forest]
    | successor =>
      obtain ⟨i,hi⟩:=term_variable (ts 0)
      obtain ⟨j,hj⟩:=term_variable (ts 1)
      change edge (@Language.Term.realize PathLanguage (Domain t) (pathStructure (forest t false)) _ (Sum.elim Empty.elim xs) (ts 0))
        (@Language.Term.realize PathLanguage (Domain t) (pathStructure (forest t false)) _ (Sum.elim Empty.elim xs) (ts 1)) ↔
        edge (@Language.Term.realize PathLanguage (Domain u) (pathStructure (forest u false)) _ (Sum.elim Empty.elim ys) (ts 0))
        (@Language.Term.realize PathLanguage (Domain u) (pathStructure (forest u false)) _ (Sum.elim Empty.elim ys) (ts 1))
      rw [hi,hj]
      exact match_recognizes_edge h (by simp [formulaDepth]) i j
  | imp φ ψ ihφ ihψ =>
    intro t u xs ys h
    have hφ:Match (2^(formulaDepth φ)) xs ys := match_mono h (by
      change 2^(formulaDepth φ)≤2^(max (formulaDepth φ) (formulaDepth ψ))
      exact Nat.pow_le_pow_right (by decide) (le_max_left _ _))
    have hψ:Match (2^(formulaDepth ψ)) xs ys := match_mono h (by
      change 2^(formulaDepth ψ)≤2^(max (formulaDepth φ) (formulaDepth ψ))
      exact Nat.pow_le_pow_right (by decide) (le_max_right _ _))
    exact imp_congr (ihφ hφ) (ihψ hψ)
  | all φ ih =>
    intro t u xs ys h
    have hh : Match (2*2^(formulaDepth φ)) xs ys := by
      convert h using 1
      simp [formulaDepth,pow_succ,Nat.mul_comm]
    change (∀ x,realizeGraph (forest t false) φ (Fin.snoc xs x))↔
      (∀ y,realizeGraph (forest u false) φ (Fin.snoc ys y))
    constructor
    · intro H y
      obtain ⟨x,hx⟩:=match_extend (match_symm hh) y
      exact (ih (match_symm hx)).mp (H x)
    · intro H x
      obtain ⟨y,hy⟩:=match_extend hh x
      exact (ih hy).mpr (H y)
def TheoryEq {X Y:Type*} (A:RelGraph X) (B:RelGraph Y) : Prop :=
  ∀ φ:PathLanguage.Sentence,realizeGraph A φ (fun i=>Fin.elim0 i) ↔ realizeGraph B φ (fun i=>Fin.elim0 i)
theorem forests_elementarily_equivalent (t u:Bool) : TheoryEq (forest t false) (forest u false) := by
  intro φ
  exact realizeGraph_match φ ⟨fun i=>Fin.elim0 i,fun i=>Fin.elim0 i⟩
theorem B_B0_elementarily_equivalent : TheoryEq B B0 := forests_elementarily_equivalent true false
end
end H94

#print axioms H94.PathRelation
#print axioms H94.PathLanguage
#print axioms H94.pathStructure
#print axioms H94.realizeGraph
#print axioms H94.formulaDepth
#print axioms H94.term_variable
#print axioms H94.match_recognizes_eq
#print axioms H94.match_recognizes_edge
#print axioms H94.realizeGraph_match
#print axioms H94.TheoryEq
#print axioms H94.forests_elementarily_equivalent
#print axioms H94.B_B0_elementarily_equivalent
