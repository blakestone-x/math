import Mathlib.Tactic
namespace CooperativeCore
variable {V W C : Type*}

structure Edge (V C : Type*) where
  left : V
  right : V
  color : C
  deriving DecidableEq

def compatible (φ : V → C) (e : Edge V C) : Prop :=
  ¬(φ e.left=e.color ∧ φ e.right=e.color)

def coloring (E : Set (Edge V C)) (φ : V → C) : Prop := ∀ e∈E,compatible φ e

theorem forced_terminal (E : Set (Edge V C)) (e : Edge V C)
    (hb : ¬∃ φ, coloring E φ) (φ : V → C)
    (hφ : coloring (E\{e}) φ) : φ e.left=e.color ∧ φ e.right=e.color := by
  classical
  by_contra h
  apply hb
  refine ⟨φ,?_⟩
  intro f hf
  by_cases he : f=e
  · subst f
    exact h
  · exact hφ f ⟨hf,he⟩

def Forbidden (allow : V → C → Prop) := {vc : V×C // ¬allow vc.1 vc.2}
abbrev Expanded (allow : V → C → Prop) (W : Type*) := V⊕(Forbidden allow×W)

def expandEdges (E : Set (Edge V C)) (allow : V → C → Prop)
    (G : C → Set (Edge W C)) (term : C → W) : Set (Edge (Expanded allow W) C) :=
  {e | (∃ f∈E,e=⟨Sum.inl f.left,Sum.inl f.right,f.color⟩) ∨
    (∃ a : Forbidden allow,∃ f∈G a.val.2,e=⟨Sum.inr (a,f.left),Sum.inr (a,f.right),f.color⟩) ∨
    (∃ a : Forbidden allow,e=⟨Sum.inl a.val.1,Sum.inr (a,term a.val.2),a.val.2⟩)}

theorem list_extension (E : Set (Edge V C)) (allow : V → C → Prop)
    (G : C → Set (Edge W C)) (term : C → W)
    (hG : ∀ c, ∃ ψ : W→C,coloring (G c) ψ)
    (hforce : ∀ c (ψ : W→C), coloring (G c) ψ → ψ (term c)=c) :
    (∃ φ : Expanded allow W → C, coloring (expandEdges E allow G term) φ) ↔
      ∃ φ : V→C, coloring E φ ∧ ∀ v,allow v (φ v) := by
  classical
  constructor
  · rintro ⟨φ,hφ⟩
    let old : V→C := fun v => φ (.inl v)
    have hold : coloring E old := by
      intro f hf
      exact hφ _ (Or.inl ⟨f,hf,rfl⟩)
    refine ⟨old,hold,?_⟩
    intro v
    by_contra hv
    let a : Forbidden allow := ⟨(v,old v),hv⟩
    let ψ : W→C := fun w => φ (.inr (a,w))
    have hψ : coloring (G (old v)) ψ := by
      intro f hf
      exact hφ _ (Or.inr (Or.inl ⟨a,f,hf,rfl⟩))
    have ht := hforce (old v) ψ hψ
    have h' := hφ ⟨Sum.inl a.val.1,Sum.inr (a,term a.val.2),a.val.2⟩
      (Or.inr (Or.inr ⟨a,rfl⟩))
    exact h' ⟨rfl,ht⟩
  · rintro ⟨φ,hφ,hallow⟩
    choose ψ hψ using hG
    let ψ' : Expanded allow W→C := fun e =>
      match e with | .inl v => φ v | .inr (a,w) => ψ a.val.2 w
    refine ⟨ψ',?_⟩
    intro e he
    rcases he with ⟨f,hf,rfl⟩|⟨a,f,hf,rfl⟩|⟨a,rfl⟩
    · exact hφ f hf
    · exact hψ a.val.2 f hf
    · intro hh
      have h0 : φ a.val.1=a.val.2 := hh.1
      exact a.prop (h0 ▸ hallow a.val.1)

def encode (a b : C) (orientation truth : Bool) : C :=
  if orientation=truth then a else b

theorem wire_constraint (a b : C) (hab : a≠b)
    (o1 o2 x y : Bool) (ho : o1≠o2) :
    (¬(encode a b o1 x=encode a b o1 true ∧
      encode a b o2 y=encode a b o1 true)) ↔ (x=true → y=true) := by
  have hba : b≠a := fun h => hab h.symm
  cases o1 <;> cases o2 <;> cases x <;> cases y <;> simp_all [encode]

theorem wire_matching {I : Type*} (next : I→I) (col : I→C)
    (hinj : Function.Injective next) (hd : ∀ i, col i≠col (next i))
    (i j : I) (hij : i≠j) (hcol : col i=col j) :
    i≠next j ∧ next i≠j ∧ next i≠next j := by
  refine ⟨?_,?_,fun h => hij (hinj h)⟩
  · intro h
    exact hd j (hcol.symm.trans (congrArg col h))
  · intro h
    exact hd i (hcol.trans (congrArg col h).symm)

theorem opposite_color (a b : C) (hab : a≠b) (o1 o2 : Bool) (ho : o1≠o2) :
    encode a b o1 true ≠ encode a b o2 true := by
  have hba : b≠a := fun h => hab h.symm
  cases o1 <;> cases o2 <;> simp_all [encode]

theorem clause_selection (a : Fin 3→C) (ha : Function.Injective a) (literal : Fin 3→Bool)
    (occ : Fin 3→C) (hocc : ∀ j, occ j=a j ↔ literal j=false) :
    (∃ c : C, (∃ j,c=a j) ∧ ∀ j, ¬(c=a j ∧ occ j=a j)) ↔
      ∃ j,literal j=true := by
  constructor
  · rintro ⟨c,⟨j,rfl⟩,h⟩
    refine ⟨j,?_⟩
    have hn : literal j≠false := fun he => h j ⟨rfl,(hocc j).mpr he⟩
    cases h' : literal j <;> simp_all
  · rintro ⟨j,hj⟩
    refine ⟨a j,⟨j,rfl⟩,?_⟩
    intro i hi
    have he := ha hi.1
    subst i
    have hc := (hocc j).mp hi.2
    simp_all

theorem finite_wire_cycle (n : ℕ) (hn : 0<n) (a b : C) (hab : a≠b)
    (orientation truth : Fin n→Bool)
    (opposite : ∀ i : Fin n, orientation i≠orientation ⟨(i.val+1)%n,Nat.mod_lt _ hn⟩)
    (good : ∀ i : Fin n, let j := (⟨(i.val+1)%n,Nat.mod_lt _ hn⟩ : Fin n)
      ¬(encode a b (orientation i) (truth i)=encode a b (orientation i) true ∧
        encode a b (orientation j) (truth j)=encode a b (orientation i) true)) :
    ∀ i j, truth i=truth j := by
  let f : ℕ→Bool := fun k => truth ⟨k%n,Nat.mod_lt _ hn⟩
  have hperiod : ∀ k, f (k+n)=f k := by intro k; simp [f]
  have himp : ∀ k, f k=true→f (k+1)=true := by
    intro k hk
    let i : Fin n := ⟨k%n,Nat.mod_lt _ hn⟩
    have h := (wire_constraint a b hab (orientation i) _ (truth i) _ (opposite i)).mp (good i)
    simpa [f,i,Nat.mod_add_mod] using h hk
  have hforward : ∀ i r, f i=true→f (i+r)=true := by
    intro i r hi
    induction r with
    | zero => simpa using hi
    | succ r ih => exact himp (i+r) ih
  have hmul : ∀ j r, f (j+r*n)=f j := by
    intro j r
    induction r with
    | zero => simp
    | succ r ih => rw [Nat.succ_mul,← Nat.add_assoc,hperiod,ih]
  have hall : ∀ i, f i=true → ∀ j, f j=true := by
    intro i hi j
    have hle : i≤j+i*n := by nlinarith
    have he := hforward i (j+i*n-i) hi
    rwa [Nat.add_sub_of_le hle,hmul] at he
  intro i j
  have heq : f i.val=f j.val := by
    cases hi : f i.val <;> cases hj : f j.val
    · rfl
    · exact hi.symm.trans (hall _ hj _)
    · exact (hall _ hi _).symm.trans hj
    · rfl
  simpa [f,Nat.mod_eq_of_lt i.isLt,Nat.mod_eq_of_lt j.isLt] using heq

theorem minimum_bad_gadget [DecidableEq V] [DecidableEq C] [Nonempty C]
    (legal : Finset (Finset (Edge V C)))
    (hdel : ∀ E∈legal, E.Nonempty → ∃ e∈E, E.erase e∈legal)
    (hbad : ∃ E∈legal, ¬∃ φ, coloring (↑E : Set (Edge V C)) φ) :
    ∃ E∈legal, ∃ e∈E, E.erase e∈legal ∧
      (∃ φ, coloring (↑(E.erase e) : Set (Edge V C)) φ) ∧
      ∀ φ, coloring (↑(E.erase e) : Set (Edge V C)) φ →
        φ e.left=e.color ∧ φ e.right=e.color := by
  classical
  let bad := legal.filter (fun E : Finset (Edge V C) => ¬∃ φ, coloring (↑E : Set (Edge V C)) φ)
  obtain ⟨E0,hE0,hb0⟩ := hbad
  have hn : bad.Nonempty := ⟨E0,Finset.mem_filter.mpr ⟨hE0,hb0⟩⟩
  obtain ⟨E,hE,hmin⟩ := Finset.exists_min_image bad Finset.card hn
  obtain ⟨hElegal,hEbad⟩ := Finset.mem_filter.mp hE
  have hEne : E.Nonempty := by
    by_contra he
    rw [Finset.not_nonempty_iff_eq_empty.mp he] at hEbad
    apply hEbad
    exact ⟨fun _ => Classical.choice (inferInstance : Nonempty C),by simp [coloring]⟩
  obtain ⟨e,he,hel⟩ := hdel E hElegal hEne
  have hgood : ∃ φ, coloring (↑(E.erase e) : Set (Edge V C)) φ := by
    by_contra hb
    have hbad' : E.erase e∈bad := Finset.mem_filter.mpr ⟨hel,hb⟩
    have hle := hmin _ hbad'
    exact (not_lt_of_ge hle) (Finset.card_erase_lt_of_mem he)
  refine ⟨E,hElegal,e,he,hel,hgood,?_⟩
  intro φ hφ
  rw [Finset.coe_erase] at hφ
  exact forced_terminal (↑E : Set (Edge V C)) e hEbad φ hφ

end CooperativeCore
#print axioms CooperativeCore.forced_terminal
#print axioms CooperativeCore.list_extension
#print axioms CooperativeCore.wire_constraint
#print axioms CooperativeCore.wire_matching
#print axioms CooperativeCore.opposite_color
#print axioms CooperativeCore.clause_selection
#print axioms CooperativeCore.finite_wire_cycle
#print axioms CooperativeCore.minimum_bad_gadget
