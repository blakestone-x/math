import Mathlib.Tactic
open Finset
namespace TriangleExpansion

abbrev Port (V : Type*) := V × Fin 3
abbrev NewEdge (V E : Type*) := E ⊕ (V × Fin 3)

/-- External edges pair ports; no loops, every port has one matching external edge. -/
structure Cubic (V E : Type*) where
  ends : E → Port V × Port V
  portEdge : Port V → E
  ends_distinct : ∀ e, (ends e).1.1 ≠ (ends e).2.1
  endpoints : ∀ e p, portEdge p = e ↔ p = (ends e).1 ∨ p = (ends e).2

section
variable {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
variable (G : Cubic V E)

def oldEnds (e : E) : V × V := ((G.ends e).1.1,(G.ends e).2.1)

def internalEnds (v : V) (i : Fin 3) : Port V × Port V :=
  ((v,i+1),(v,i+2))

def newEnds : NewEdge V E → Port V × Port V
  | Sum.inl e => G.ends e
  | Sum.inr (v,i) => internalEnds v i

def incident {A B : Type*} [DecidableEq A] (ends : B → A × A) (F : Finset B) (x : A) : Finset B :=
  F.filter (fun e => x = (ends e).1 ∨ x = (ends e).2)

def degree {A B : Type*} [DecidableEq A] (ends : B → A × A) (F : Finset B) (x : A) : ℕ :=
  (incident ends F x).card

def Rel {A B : Type*} (ends : B → A × A) (F : Finset B) (x y : A) : Prop :=
  ∃ e ∈ F, x = (ends e).1 ∧ y = (ends e).2

def Connected {A B : Type*} (ends : B → A × A) (F : Finset B) : Prop :=
  ∀ x y, Relation.EqvGen (Rel ends F) x y

def Hamiltonian {A B : Type*} [DecidableEq A] (ends : B → A × A) (F : Finset B) : Prop :=
  (∀ x, degree ends F x = 2) ∧ Connected ends F

theorem lift_eqv {A B : Type*} {R : A → A → Prop} {S : B → B → Prop} (f : A → B)
    (h : ∀ x y, R x y → Relation.EqvGen S (f x) (f y)) {x y : A}
    (hxy : Relation.EqvGen R x y) : Relation.EqvGen S (f x) (f y) := by
  induction hxy with
  | rel x y hxy => exact h x y hxy
  | refl x => exact Relation.EqvGen.refl _
  | symm x y hxy ih => exact Relation.EqvGen.symm _ _ ih
  | trans x y z hxy hyz ih1 ih2 => exact Relation.EqvGen.trans _ _ _ ih1 ih2

def projection (P : Finset (NewEdge V E)) : Finset E :=
  Finset.univ.filter (fun e => Sum.inl e ∈ P)

def clueMap : NewEdge V E → E
  | Sum.inl e => e
  | Sum.inr p => G.portEdge p

def expansion (C : Finset E) : Finset (NewEdge V E) :=
  Finset.univ.filter (fun d => (clueMap G) d ∈ C)

omit [DecidableEq V] in
theorem expansion_mem (C : Finset E) (d : NewEdge V E) :
    d ∈ (expansion G) C ↔ (clueMap G) d ∈ C := by simp [expansion]

omit [Fintype V] in
theorem projection_mem (P : Finset (NewEdge V E)) (e : E) :
    e ∈ projection P ↔ Sum.inl e ∈ P := by simp [projection]

theorem project_expand (C : Finset E) : projection ((expansion G) C) = C := by
  ext e
  simp [projection_mem,expansion_mem,clueMap]

omit [Fintype V] [Fintype E] in
theorem old_incident_ports (C : Finset E) (v : V) :
    incident ((oldEnds G)) C v = (Finset.univ.filter (fun i : Fin 3 => G.portEdge (v,i) ∈ C)).image
      (fun i => G.portEdge (v,i)) := by
  ext e
  simp only [incident,mem_filter,mem_image,mem_univ,true_and,oldEnds]
  constructor
  · rintro ⟨he,hv|hv⟩
    · refine ⟨(G.ends e).1.2,?_,?_⟩
      · have h := (G.endpoints e (v,(G.ends e).1.2)).mpr (Or.inl (Prod.ext hv rfl))
        simpa [h] using he
      · apply (G.endpoints e _).mpr
        left
        exact Prod.ext hv rfl
    · refine ⟨(G.ends e).2.2,?_,?_⟩
      · have h := (G.endpoints e (v,(G.ends e).2.2)).mpr (Or.inr (Prod.ext hv rfl))
        simpa [h] using he
      · apply (G.endpoints e _).mpr
        right
        exact Prod.ext hv rfl
  · rintro ⟨i,hi,hie⟩
    refine ⟨hie ▸ hi,?_⟩
    rcases (G.endpoints e (v,i)).mp hie with h|h
    · exact Or.inl (congrArg Prod.fst h)
    · exact Or.inr (congrArg Prod.fst h)

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem port_inj (v : V) : Function.Injective (fun i : Fin 3 => G.portEdge (v,i)) := by
  intro i j h
  let e := G.portEdge (v,i)
  have h1 : (v,i) = (G.ends e).1 ∨ (v,i) = (G.ends e).2 := (G.endpoints _ _).mp rfl
  have h2 : (v,j) = (G.ends e).1 ∨ (v,j) = (G.ends e).2 := (G.endpoints _ _).mp h.symm
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2
  · exact congrArg Prod.snd (h1.trans h2.symm)
  · exact (G.ends_distinct e (by have h11 : v = (G.ends e).1.1 := congrArg Prod.fst h1; have h22 : v = (G.ends e).2.1 := congrArg Prod.fst h2; exact h11.symm.trans h22)).elim
  · exact (G.ends_distinct e (by have h11 : v = (G.ends e).1.1 := congrArg Prod.fst h2; have h22 : v = (G.ends e).2.1 := congrArg Prod.fst h1; exact h11.symm.trans h22)).elim
  · exact congrArg Prod.snd (h1.trans h2.symm)

omit [Fintype V] [Fintype E] in
theorem old_degree (C : Finset E) (v : V) :
    degree ((oldEnds G)) C v = (Finset.univ.filter (fun i : Fin 3 => G.portEdge (v,i) ∈ C)).card := by
  rw [degree,old_incident_ports,card_image_of_injective _ ((port_inj G) v)]

def bit {A : Type*} [DecidableEq A] (F : Finset A) (a : A) : ℕ := if a ∈ F then 1 else 0

omit [Fintype V] [Fintype E] in
theorem old_degree_bits (C : Finset E) (v : V) :
    degree (oldEnds G) C v = ∑ i : Fin 3, bit C (G.portEdge (v,i)) := by
  rw [old_degree G]
  exact (Finset.sum_boole (fun i : Fin 3 => G.portEdge (v,i) ∈ C) Finset.univ).symm

omit [Fintype V] [DecidableEq V] in
theorem internal_inc_iff (v w : V) (i j : Fin 3) :
    (v,i) = (internalEnds w j).1 ∨ (v,i) = (internalEnds w j).2 ↔
      v = w ∧ (j=i+1 ∨ j=i+2) := by
  fin_cases i <;> fin_cases j <;> simp [internalEnds]

omit [Fintype E] [Fintype V] in
theorem new_incident_ports (P : Finset (NewEdge V E)) (v : V) (i : Fin 3) :
    incident (newEnds G) P (v,i) =
      ({Sum.inl (G.portEdge (v,i)), Sum.inr (v,i+1), Sum.inr (v,i+2)} :
        Finset (NewEdge V E)).filter (fun d => d ∈ P) := by
  ext d
  cases d with
  | inl e =>
    simp [incident,newEnds,← G.endpoints,eq_comm, and_comm]
  | inr wi =>
    obtain ⟨w,j⟩ := wi
    simp only [incident,mem_filter,newEnds,internal_inc_iff,mem_insert,Sum.inr_ne_inl,
      false_or,mem_singleton,Sum.inr.injEq,Prod.mk.injEq]
    aesop

omit [Fintype V] [Fintype E] in
theorem new_degree_bits (P : Finset (NewEdge V E)) (v : V) (i : Fin 3) :
    degree (newEnds G) P (v,i) =
      bit P (Sum.inl (G.portEdge (v,i))) + bit P (Sum.inr (v,i+1)) + bit P (Sum.inr (v,i+2)) := by
  rw [degree,new_incident_ports,Finset.card_filter]
  have h : (Sum.inr (v,i+1) : NewEdge V E) ≠ Sum.inr (v,i+2) := by
    fin_cases i <;> simp
  have h0 : (Sum.inl (G.portEdge (v,i)) : NewEdge V E) ∉ ({Sum.inr (v,i+1),Sum.inr (v,i+2)} : Finset (NewEdge V E)) := by simp
  have h1 : (Sum.inr (v,i+1) : NewEdge V E) ∉ ({Sum.inr (v,i+2)} : Finset (NewEdge V E)) := by simp [h]
  rw [Finset.sum_insert h0,Finset.sum_insert h1,Finset.sum_singleton]
  unfold bit
  omega

theorem local_degree_classification (x y : Fin 3 → Bool)
    (h : ∀ i, (x i).toNat + (y (i+1)).toNat + (y (i+2)).toNat = 2) :
    ((∀ i, x i = y i) ∧ (∑ i, (x i).toNat) = 2) ∨
      ((∀ i, x i = false) ∧ (∀ i, y i = true)) := by
  revert x y
  decide

def extBits (P : Finset (NewEdge V E)) (v : V) (i : Fin 3) : Bool :=
  decide (Sum.inl (G.portEdge (v,i)) ∈ P)

def intBits (P : Finset (NewEdge V E)) (v : V) (i : Fin 3) : Bool :=
  decide (Sum.inr (v,i) ∈ P)

omit [Fintype V] [Fintype E] in
theorem local_from_degrees (P : Finset (NewEdge V E)) (v : V)
    (h : ∀ i, degree (newEnds G) P (v,i) = 2) :
    ((∀ i, extBits G P v i = intBits P v i) ∧ (∑ i, (extBits G P v i).toNat)=2) ∨
      ((∀ i, extBits G P v i = false) ∧ ∀ i, intBits P v i = true) := by
  apply local_degree_classification
  intro i
  have he := h i
  rw [new_degree_bits] at he
  by_cases ha : Sum.inl (G.portEdge (v,i)) ∈ P <;>
    by_cases hb : Sum.inr (v,i+1) ∈ P <;>
    by_cases hc : Sum.inr (v,i+2) ∈ P <;>
    simp [extBits,intBits,bit,ha,hb,hc] at he ⊢


omit [Fintype V] in
theorem connected_projection (P : Finset (NewEdge V E))
    (h : Connected (newEnds G) P) : Connected (oldEnds G) (projection P) := by
  intro u v
  have hpath := h (u,0) (v,0)
  refine lift_eqv Prod.fst (R := Rel (newEnds G) P) (S := Rel (oldEnds G) (projection P)) ?_ hpath
  intro x y hxy
  obtain ⟨d,hd,rfl,rfl⟩ := hxy
  cases d with
  | inl e => exact Relation.EqvGen.rel _ _ ⟨e,(projection_mem _ _).mpr hd,rfl,rfl⟩
  | inr p => exact Relation.EqvGen.refl _

theorem closed_vertex_class {A : Type*} {R : A → A → Prop} (p : A → Prop)
    (h : ∀ x y, R x y → (p x ↔ p y)) {x y : A} (hp : Relation.EqvGen R x y) :
    p x ↔ p y := by
  induction hp with
  | rel x y hxy => exact h x y hxy
  | refl x => rfl
  | symm x y hxy ih => exact ih.symm
  | trans x y z hxy hyz ih1 ih2 => exact ih1.trans ih2

omit [Fintype V] [Fintype E] in
theorem no_isolated_triangle (P : Finset (NewEdge V E)) (v : V)
    (hc : Connected (newEnds G) P) : ¬ (∀ i, extBits G P v i = false) := by
  intro h
  have hh : ∀ x y, Rel (newEnds G) P x y → (x.1 = v ↔ y.1 = v) := by
    intro x y hxy
    obtain ⟨d,hd,rfl,rfl⟩ := hxy
    cases d with
    | inr p => rfl
    | inl e =>
      constructor
      · intro he
        have h0 := h (G.ends e).1.2
        have hh' : G.portEdge (v,(G.ends e).1.2) = e :=
          (G.endpoints _ _).mpr (Or.inl (Prod.ext he.symm rfl))
        simp [extBits,hh',hd] at h0
      · intro he
        have h0 := h (G.ends e).2.2
        have hh' : G.portEdge (v,(G.ends e).2.2) = e :=
          (G.endpoints _ _).mpr (Or.inr (Prod.ext he.symm rfl))
        simp [extBits,hh',hd] at h0
  let e := G.portEdge (v,0)
  have he : (v,0) = (G.ends e).1 ∨ (v,0) = (G.ends e).2 := (G.endpoints _ _).mp rfl
  rcases he with he|he
  · have heq := (closed_vertex_class (fun x : Port V => x.1=v) hh (hc (v,0) (G.ends e).2)).mp rfl
    exact G.ends_distinct e ((congrArg Prod.fst he).symm.trans heq.symm)
  · have heq := (closed_vertex_class (fun x : Port V => x.1=v) hh (hc (v,0) (G.ends e).1)).mp rfl
    exact G.ends_distinct e (heq.trans (congrArg Prod.fst he))

omit [Fintype V] [Fintype E] in
theorem local_hamiltonian (P : Finset (NewEdge V E)) (v : V)
    (h : Hamiltonian (newEnds G) P) :
    (∀ i, extBits G P v i = intBits P v i) ∧ (∑ i, (extBits G P v i).toNat)=2 := by
  rcases local_from_degrees G P v (fun i => h.1 (v,i)) with h1|h2
  · exact h1
  · exact (no_isolated_triangle G P v h.2 h2.1).elim

theorem expand_project (P : Finset (NewEdge V E)) (h : Hamiltonian (newEnds G) P) :
    expansion G (projection P) = P := by
  ext d
  cases d with
  | inl e => simp [expansion_mem,projection_mem,clueMap]
  | inr p =>
    obtain ⟨v,i⟩ := p
    have he := (local_hamiltonian G P v h).1 i
    simpa [expansion_mem,projection_mem,clueMap,extBits,intBits] using he

omit [Fintype V] in
theorem project_hamiltonian (P : Finset (NewEdge V E)) (h : Hamiltonian (newEnds G) P) :
    Hamiltonian (oldEnds G) (projection P) := by
  refine ⟨?_,connected_projection G P h.2⟩
  intro v
  rw [old_degree_bits]
  have he := (local_hamiltonian G P v h).2
  have hb (i : Fin 3) : (extBits G P v i).toNat = bit (projection P) (G.portEdge (v,i)) := by
    by_cases ht : Sum.inl (G.portEdge (v,i)) ∈ P <;> simp [extBits,bit,projection_mem,ht]
  simpa only [hb] using he


theorem sum_ports_bits (b : Fin 3 → Bool) (h : (∑ i, (b i).toNat)=2) :
    ∀ i, (b i).toNat + (b (i+1)).toNat + (b (i+2)).toNat = 2 := by
  revert b
  decide

def PortLink (b : Fin 3 → Bool) (i j : Fin 3) : Prop :=
  ∃ k : Fin 3, b k = true ∧ ((i=k+1 ∧ j=k+2) ∨ (j=k+1 ∧ i=k+2))

instance (b : Fin 3 → Bool) (i j : Fin 3) : Decidable (PortLink b i j) := by
  unfold PortLink
  infer_instance

theorem port_links_connect (b : Fin 3 → Bool) (h : (∑ i, (b i).toNat)=2) :
    ∀ i j, i=j ∨ PortLink b i j ∨ ∃ k, PortLink b i k ∧ PortLink b k j := by
  revert b
  decide

def oldBits (C : Finset E) (v : V) (i : Fin 3) : Bool := decide (G.portEdge (v,i) ∈ C)

omit [Fintype V] [Fintype E] in
theorem oldBits_sum (C : Finset E) (v : V) (h : degree (oldEnds G) C v = 2) :
    (∑ i, (oldBits G C v i).toNat)=2 := by
  rw [old_degree_bits] at h
  have hb (i : Fin 3) : (oldBits G C v i).toNat = bit C (G.portEdge (v,i)) := by
    by_cases hi : G.portEdge (v,i) ∈ C <;> simp [oldBits,bit,hi]
  simpa only [hb] using h

theorem expand_degree (C : Finset E) (v : V) (i : Fin 3)
    (h : degree (oldEnds G) C v = 2) : degree (newEnds G) (expansion G C) (v,i)=2 := by
  rw [new_degree_bits]
  have he := sum_ports_bits (oldBits G C v) (oldBits_sum G C v h) i
  have hb (j : Fin 3) : (oldBits G C v j).toNat = bit C (G.portEdge (v,j)) := by
    by_cases hj : G.portEdge (v,j) ∈ C <;> simp [oldBits,bit,hj]
  simpa only [hb,bit,expansion_mem,clueMap] using he

omit [DecidableEq V] in
theorem port_link_path (C : Finset E) (v : V) (i j : Fin 3)
    (h : PortLink (oldBits G C v) i j) :
    Relation.EqvGen (Rel (newEnds G) (expansion G C)) (v,i) (v,j) := by
  obtain ⟨k,hk,hij⟩ := h
  have he : Sum.inr (v,k) ∈ expansion G C := by
    simpa [oldBits,expansion_mem,clueMap] using hk
  rcases hij with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact Relation.EqvGen.rel _ _ ⟨Sum.inr (v,k),he,rfl,rfl⟩
  · exact Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ ⟨Sum.inr (v,k),he,rfl,rfl⟩)

theorem triangle_path (C : Finset E) (v : V) (i j : Fin 3)
    (h : degree (oldEnds G) C v = 2) :
    Relation.EqvGen (Rel (newEnds G) (expansion G C)) (v,i) (v,j) := by
  rcases port_links_connect (oldBits G C v) (oldBits_sum G C v h) i j with rfl|h1|⟨k,h1,h2⟩
  · exact Relation.EqvGen.refl _
  · exact port_link_path G C v i j h1
  · exact Relation.EqvGen.trans _ _ _ (port_link_path G C v i k h1) (port_link_path G C v k j h2)

theorem expand_connected (C : Finset E) (h : Hamiltonian (oldEnds G) C) :
    Connected (newEnds G) (expansion G C) := by
  intro x y
  let R := Rel (newEnds G) (expansion G C)
  have hcore : Relation.EqvGen R (x.1,0) (y.1,0) := by
    apply lift_eqv (R := Rel (oldEnds G) C) (S := R) (fun v => (v,(0 : Fin 3))) _ (h.2 x.1 y.1)
    intro v w hvw
    obtain ⟨e,he,rfl,rfl⟩ := hvw
    have hE : Sum.inl e ∈ expansion G C := (expansion_mem G C _).mpr he
    refine Relation.EqvGen.trans _ _ _ (triangle_path G C _ 0 (G.ends e).1.2 (h.1 _)) ?_
    exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.rel _ _ ⟨Sum.inl e,hE,rfl,rfl⟩)
      (triangle_path G C _ (G.ends e).2.2 0 (h.1 _))
  exact Relation.EqvGen.trans _ _ _ (triangle_path G C x.1 x.2 0 (h.1 x.1))
    (Relation.EqvGen.trans _ _ _ hcore (triangle_path G C y.1 0 y.2 (h.1 y.1)))

theorem expand_hamiltonian (C : Finset E) (h : Hamiltonian (oldEnds G) C) :
    Hamiltonian (newEnds G) (expansion G C) := by
  exact ⟨fun x => expand_degree G C x.1 x.2 (h.1 x.1),expand_connected G C h⟩

def exact_hamiltonian_bijection :
    {C : Finset E // Hamiltonian (oldEnds G) C} ≃
      {P : Finset (NewEdge V E) // Hamiltonian (newEnds G) P} := by
  exact ⟨fun C => ⟨expansion G C.val,expand_hamiltonian G C.val C.property⟩,
    fun P => ⟨projection P.val,project_hamiltonian G P.val P.property⟩,
    fun C => Subtype.ext (project_expand G C.val),
    fun P => Subtype.ext (expand_project G P.val P.property)⟩

theorem exact_clue_membership (P : Finset (NewEdge V E)) (h : Hamiltonian (newEnds G) P)
    (d : NewEdge V E) : d ∈ P ↔ clueMap G d ∈ projection P := by
  rw [← expansion_mem,expand_project G P h]


structure Clues (A : Type*) where
  ins : Finset A
  outs : Finset A

inductive Mode | include | exclude | mixed

def Legal {A : Type*} [DecidableEq A] (mode : Mode) (K : Clues A) : Prop :=
  Disjoint K.ins K.outs ∧
    match mode with
    | .include => K.outs = ∅
    | .exclude => K.ins = ∅
    | .mixed => True

def cost {A : Type*} (K : Clues A) := K.ins.card+K.outs.card

def Accepts {A : Type*} [DecidableEq A] (K : Clues A) (C : Finset A) : Prop :=
  K.ins ⊆ C ∧ Disjoint K.outs C

def mapClues (K : Clues (NewEdge V E)) : Clues E :=
  ⟨K.ins.image (clueMap G), K.outs.image (clueMap G)⟩

def liftClues (K : Clues E) : Clues (NewEdge V E) :=
  ⟨K.ins.image Sum.inl,K.outs.image Sum.inl⟩

omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem map_cost (K : Clues (NewEdge V E)) : cost (mapClues G K) ≤ cost K := by
  unfold cost mapClues
  exact Nat.add_le_add card_image_le card_image_le

omit [Fintype V] [Fintype E] in
theorem lift_cost (K : Clues E) : cost (liftClues (V := V) K) = cost K := by
  unfold cost liftClues
  rw [card_image_of_injective _ Sum.inl_injective,card_image_of_injective _ Sum.inl_injective]

theorem map_accepts (K : Clues (NewEdge V E)) (P : Finset (NewEdge V E))
    (h : Hamiltonian (newEnds G) P) : Accepts K P ↔ Accepts (mapClues G K) (projection P) := by
  unfold Accepts mapClues
  constructor
  · intro ⟨hi,ho⟩
    constructor
    · intro e he
      obtain ⟨d,hd,rfl⟩ := mem_image.mp he
      exact (exact_clue_membership G P h d).mp (hi hd)
    · apply Finset.disjoint_left.mpr
      intro e he hP
      obtain ⟨d,hd,rfl⟩ := mem_image.mp he
      exact Finset.disjoint_left.mp ho hd ((exact_clue_membership G P h d).mpr hP)
  · intro ⟨hi,ho⟩
    constructor
    · intro d hd
      exact (exact_clue_membership G P h d).mpr (hi (mem_image_of_mem _ hd))
    · apply Finset.disjoint_left.mpr
      intro d hd hP
      exact Finset.disjoint_left.mp ho (mem_image_of_mem _ hd) ((exact_clue_membership G P h d).mp hP)

theorem lift_accepts (K : Clues E) (C : Finset E) :
    Accepts (liftClues (V := V) K) (expansion G C) ↔ Accepts K C := by
  unfold Accepts liftClues
  constructor
  · intro ⟨hi,ho⟩
    constructor
    · intro e he
      exact (expansion_mem G C _).mp (hi (mem_image_of_mem _ he))
    · apply Finset.disjoint_left.mpr
      intro e he hC
      exact Finset.disjoint_left.mp ho (mem_image_of_mem _ he) ((expansion_mem G C _).mpr hC)
  · intro ⟨hi,ho⟩
    constructor
    · intro d hd
      obtain ⟨e,he,rfl⟩ := mem_image.mp hd
      exact (expansion_mem G C _).mpr (hi he)
    · apply Finset.disjoint_left.mpr
      intro d hd hp
      obtain ⟨e,he,rfl⟩ := mem_image.mp hd
      exact Finset.disjoint_left.mp ho he ((expansion_mem G C _).mp hp)

omit [Fintype V] [Fintype E] in
theorem lift_legal (mode : Mode) (K : Clues E) (h : Legal mode K) :
    Legal mode (liftClues (V := V) K) := by
  refine ⟨?_,?_⟩
  · rw [Finset.disjoint_left]
    intro d hd hdo
    obtain ⟨a,ha,rfl⟩ := mem_image.mp hd
    obtain ⟨b,hb,hab⟩ := mem_image.mp hdo
    have hba : b=a := Sum.inl.inj hab
    subst b
    exact Finset.disjoint_left.mp h.1 ha hb
  · cases mode <;> simp_all [Legal,liftClues]

theorem positive_map_legal (mode : Mode) (K : Clues (NewEdge V E)) (hl : Legal mode K)
    (P : Finset (NewEdge V E)) (hP : Hamiltonian (newEnds G) P) (ha : Accepts K P) :
    Legal mode (mapClues G K) := by
  have h := (map_accepts G K P hP).mp ha
  refine ⟨?_,?_⟩
  · exact (Finset.disjoint_left.mpr (fun e hi ho => Finset.disjoint_left.mp h.2 ho (h.1 hi)))
  · cases mode <;> simp_all [Legal,mapClues]

def Survivor {A B : Type*} [DecidableEq A] [DecidableEq B] (ends : B → A × A) (K : Clues B) :=
  {C : Finset B // Hamiltonian ends C ∧ Accepts K C}

noncomputable def survivorCount {A B : Type*} [DecidableEq A] [DecidableEq B] (ends : B → A × A)
    (K : Clues B) := Nat.card (Survivor ends K)

def map_survivor_equiv (K : Clues (NewEdge V E)) :
    Survivor (newEnds G) K ≃ Survivor (oldEnds G) (mapClues G K) := by
  refine ⟨fun P => ⟨projection P.val,project_hamiltonian G P.val P.property.1,
    (map_accepts G K P.val P.property.1).mp P.property.2⟩,fun C => ?_,?_,?_⟩
  · have hp := expand_hamiltonian G C.val C.property.1
    refine ⟨expansion G C.val,hp,(map_accepts G K _ hp).mpr ?_⟩
    simpa only [project_expand] using C.property.2
  · intro P
    exact Subtype.ext (expand_project G P.val P.property.1)
  · intro C
    exact Subtype.ext (project_expand G C.val)

def lift_survivor_equiv (K : Clues E) :
    Survivor (oldEnds G) K ≃ Survivor (newEnds G) (liftClues (V := V) K) := by
  refine ⟨fun C => ⟨expansion G C.val,expand_hamiltonian G C.val C.property.1,
    (lift_accepts G K C.val).mpr C.property.2⟩,fun P => ?_,?_,?_⟩
  · refine ⟨projection P.val,project_hamiltonian G P.val P.property.1,(lift_accepts G K _).mp ?_⟩
    simpa only [expand_project G P.val P.property.1] using P.property.2
  · intro C
    exact Subtype.ext (project_expand G C.val)
  · intro P
    exact Subtype.ext (expand_project G P.val P.property.1)

theorem map_count (K : Clues (NewEdge V E)) :
    survivorCount (newEnds G) K = survivorCount (oldEnds G) (mapClues G K) :=
  Nat.card_congr (map_survivor_equiv G K)

theorem lift_count (K : Clues E) :
    survivorCount (oldEnds G) K = survivorCount (newEnds G) (liftClues (V := V) K) :=
  Nat.card_congr (lift_survivor_equiv G K)

theorem cost_threshold_equiv (mode : Mode) (target : ℕ → Prop) (hpos : ¬ target 0) (B : ℕ) :
    (∃ K : Clues E, Legal mode K ∧ cost K ≤ B ∧ target (survivorCount (oldEnds G) K)) ↔
      ∃ K : Clues (NewEdge V E), Legal mode K ∧ cost K ≤ B ∧ target (survivorCount (newEnds G) K) := by
  constructor
  · rintro ⟨K,hK,hc,ht⟩
    refine ⟨liftClues K,lift_legal mode K hK,?_,?_⟩
    · rw [lift_cost]; exact hc
    · rw [← lift_count G]; exact ht
  · rintro ⟨K,hK,hc,ht⟩
    have hn : survivorCount (newEnds G) K ≠ 0 := fun hz => hpos (hz ▸ ht)
    have hn' : Nonempty (Survivor (newEnds G) K) := by
      by_contra he
      haveI : IsEmpty (Survivor (newEnds G) K) := not_nonempty_iff.mp he
      exact hn (Nat.card_eq_zero.mpr (Or.inl inferInstance))
    obtain ⟨P⟩ := hn'
    refine ⟨mapClues G K,positive_map_legal G mode K hK P.val P.property.1 P.property.2,
      (map_cost G K).trans hc,?_⟩
    rw [← map_count G]
    exact ht


/-- Ordinary finite cubic incidence data has a port enumeration. -/
noncomputable def portEnum (ends : E → V × V)
    (hd : ∀ v, degree ends Finset.univ v = 3) (v : V) :
    {e : E // e ∈ incident ends Finset.univ v} ≃ Fin 3 := by
  classical
  apply Fintype.equivFinOfCardEq
  simpa [degree] using hd v

noncomputable def fromEnds (ends : E → V × V)
    (hloop : ∀ e, (ends e).1 ≠ (ends e).2)
    (hd : ∀ v, degree ends Finset.univ v = 3) : Cubic V E := by
  classical
  let p := portEnum ends hd
  let lhs (e : E) : Port V := ((ends e).1,p (ends e).1 ⟨e,by simp [incident]⟩)
  let rhs (e : E) : Port V := ((ends e).2,p (ends e).2 ⟨e,by simp [incident]⟩)
  refine ⟨fun e => (lhs e,rhs e),fun x => ((p x.1).symm x.2).val,hloop,?_⟩
  intro e x
  obtain ⟨v,i⟩ := x
  dsimp only
  constructor
  · intro he
    have hi := ((p v).symm i).property
    rw [he] at hi
    have ht := (mem_filter.mp hi).2
    rcases ht with ht|ht
    · left
      subst v
      refine Prod.ext rfl ?_
      have he' : (p (ends e).1).symm i = ⟨e,by simp [incident]⟩ := Subtype.ext he
      exact ((p _).apply_symm_apply i).symm.trans (congrArg (p _) he')
    · right
      subst v
      refine Prod.ext rfl ?_
      have he' : (p (ends e).2).symm i = ⟨e,by simp [incident]⟩ := Subtype.ext he
      exact ((p _).apply_symm_apply i).symm.trans (congrArg (p _) he')
  · intro hx
    rcases hx with hx|hx
    · have hv := congrArg Prod.fst hx
      change v=(ends e).1 at hv
      subst v
      have hi := congrArg Prod.snd hx
      change i=p (ends e).1 ⟨e,by simp [incident]⟩ at hi
      rw [hi,(p _).symm_apply_apply]
    · have hv := congrArg Prod.fst hx
      change v=(ends e).2 at hv
      subst v
      have hi := congrArg Prod.snd hx
      change i=p (ends e).2 ⟨e,by simp [incident]⟩ at hi
      rw [hi,(p _).symm_apply_apply]

omit [Fintype V] [DecidableEq E] in
theorem fromEnds_oldEnds (ends : E → V × V) (hloop : ∀ e, (ends e).1 ≠ (ends e).2)
    (hd : ∀ v, degree ends Finset.univ v = 3) : oldEnds (fromEnds ends hloop hd) = ends := by
  rfl

theorem ordinary_cubic_cost_threshold (ends : E → V × V) (hloop : ∀ e, (ends e).1 ≠ (ends e).2)
    (hd : ∀ v, degree ends Finset.univ v = 3)
    (mode : Mode) (target : ℕ → Prop) (hpos : ¬ target 0) (B : ℕ) :
    (∃ K : Clues E, Legal mode K ∧ cost K ≤ B ∧ target (survivorCount ends K)) ↔
      ∃ K : Clues (NewEdge V E), Legal mode K ∧ cost K ≤ B ∧
        target (survivorCount (newEnds (fromEnds ends hloop hd)) K) := by
  convert cost_threshold_equiv (fromEnds ends hloop hd) mode target hpos B using 1


/-- The one-subdivision has the half-edges (ports) as its edge tokens. -/
def subdivEdgeEnds (p : Port V) : (V ⊕ E) × (V ⊕ E) :=
  (Sum.inl p.1,Sum.inr (G.portEdge p))

def adjacent {A B : Type*} (ends : B → A × A) (x y : A) : Prop :=
  ∃ e, (x=(ends e).1 ∧ y=(ends e).2) ∨ (x=(ends e).2 ∧ y=(ends e).1)

def lineAdjacent {A B : Type*} (ends : B → A × A) (e f : B) : Prop :=
  e ≠ f ∧ ((ends e).1=(ends f).1 ∨ (ends e).1=(ends f).2 ∨
    (ends e).2=(ends f).1 ∨ (ends e).2=(ends f).2)

theorem internal_pair (i j : Fin 3) (h : i ≠ j) :
    ∃ k : Fin 3, (i=k+1 ∧ j=k+2) ∨ (i=k+2 ∧ j=k+1) := by
  revert i j
  decide

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem new_adjacent_line (x y : Port V) :
    adjacent (newEnds G) x y ↔ lineAdjacent (subdivEdgeEnds G) x y := by
  constructor
  · rintro ⟨d,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩
    · cases d with
      | inl e =>
        refine ⟨fun h => G.ends_distinct e (congrArg Prod.fst h),?_⟩
        right; right; right
        simp [subdivEdgeEnds,newEnds,(G.endpoints e _).mpr (Or.inl rfl),(G.endpoints e _).mpr (Or.inr rfl)]
      | inr p =>
        obtain ⟨v,i⟩ := p
        refine ⟨?_,Or.inl rfl⟩
        intro he
        have hh := congrArg Prod.snd he
        change i+1=i+2 at hh
        fin_cases i <;> contradiction
    · cases d with
      | inl e =>
        refine ⟨fun h => G.ends_distinct e (congrArg Prod.fst h.symm),?_⟩
        right; right; right
        simp [subdivEdgeEnds,newEnds,(G.endpoints e _).mpr (Or.inl rfl),(G.endpoints e _).mpr (Or.inr rfl)]
      | inr p =>
        obtain ⟨v,i⟩ := p
        refine ⟨?_,Or.inl rfl⟩
        intro he
        have hh := congrArg Prod.snd he
        change i+2=i+1 at hh
        fin_cases i <;> contradiction
  · intro ⟨hne,h⟩
    simp [subdivEdgeEnds] at h
    rcases h with heq|heq
    · obtain ⟨v,i⟩ := x
      obtain ⟨w,j⟩ := y
      change v=w at heq
      subst w
      have hij : i ≠ j := fun h => hne (Prod.ext rfl h)
      obtain ⟨k,hk|hk⟩ := internal_pair i j hij
      · exact ⟨Sum.inr (v,k),Or.inl ⟨Prod.ext rfl hk.1,Prod.ext rfl hk.2⟩⟩
      · exact ⟨Sum.inr (v,k),Or.inr ⟨Prod.ext rfl hk.1,Prod.ext rfl hk.2⟩⟩
    · let e := G.portEdge x
      have hx : x=(G.ends e).1 ∨ x=(G.ends e).2 := (G.endpoints _ _).mp rfl
      have hy : y=(G.ends e).1 ∨ y=(G.ends e).2 := (G.endpoints _ _).mp heq.symm
      rcases hx with hx|hx <;> rcases hy with hy|hy
      · exact (hne (hx.trans hy.symm)).elim
      · exact ⟨Sum.inl e,Or.inl ⟨hx,hy⟩⟩
      · exact ⟨Sum.inl e,Or.inr ⟨hx,hy⟩⟩
      · exact (hne (hx.trans hy.symm)).elim

theorem expanded_cubic (p : Port V) : degree (newEnds G) Finset.univ p = 3 := by
  obtain ⟨v,i⟩ := p
  rw [new_degree_bits]
  simp [bit]

omit [DecidableEq V] in
theorem expanded_cardinality : Fintype.card (Port V) = 3*Fintype.card V := by
  simp [Port,Nat.mul_comm]


omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem new_no_loop (d : NewEdge V E) : (newEnds G d).1 ≠ (newEnds G d).2 := by
  cases d with
  | inl e => exact fun h => G.ends_distinct e (congrArg Prod.fst h)
  | inr p =>
    obtain ⟨v,i⟩ := p
    intro h
    have he := congrArg Prod.snd h
    change i+1=i+2 at he
    fin_cases i <;> contradiction

def SameUnordered {A : Type*} (x y : A × A) : Prop :=
  (x.1=y.1 ∧ x.2=y.2) ∨ (x.1=y.2 ∧ x.2=y.1)

theorem internal_unique (i j : Fin 3)
    (h : SameUnordered (i+1,i+2) (j+1,j+2)) : i=j := by
  fin_cases i <;> fin_cases j <;> simp_all [SameUnordered]

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem new_unique_edge (d e : NewEdge V E)
    (h : SameUnordered (newEnds G d) (newEnds G e)) : d=e := by
  cases d with
  | inl a =>
    cases e with
    | inl b =>
      have ha := (G.endpoints a (G.ends a).1).mpr (Or.inl rfl)
      have hb : G.portEdge (G.ends a).1 = b := (G.endpoints b _).mpr (by
        rcases h with h|h
        · exact Or.inl h.1
        · exact Or.inr h.1)
      exact congrArg Sum.inl (ha.symm.trans hb)
    | inr p =>
      obtain ⟨v,i⟩ := p
      rcases h with h|h
      · exact (G.ends_distinct a ((congrArg Prod.fst h.1).trans (congrArg Prod.fst h.2).symm)).elim
      · exact (G.ends_distinct a ((congrArg Prod.fst h.1).trans (congrArg Prod.fst h.2).symm)).elim
  | inr p =>
    obtain ⟨v,i⟩ := p
    cases e with
    | inl b =>
      rcases h with h|h
      · have ha : v=(G.ends b).1.1 := congrArg Prod.fst h.1
        have hb : v=(G.ends b).2.1 := congrArg Prod.fst h.2
        exact (G.ends_distinct b (ha.symm.trans hb)).elim
      · have ha : v=(G.ends b).1.1 := congrArg Prod.fst h.2
        have hb : v=(G.ends b).2.1 := congrArg Prod.fst h.1
        exact (G.ends_distinct b (ha.symm.trans hb)).elim
    | inr q =>
      obtain ⟨w,j⟩ := q
      have hv : v=w := by
        rcases h with h|h <;> exact congrArg Prod.fst h.1
      have hi : i=j := by
        apply internal_unique
        rcases h with h|h
        · have h1 : i+1=j+1 := congrArg Prod.snd h.1
          have h2 : i+2=j+2 := congrArg Prod.snd h.2
          exact Or.inl ⟨h1,h2⟩
        · have h1 : i+1=j+2 := congrArg Prod.snd h.1
          have h2 : i+2=j+1 := congrArg Prod.snd h.2
          exact Or.inr ⟨h1,h2⟩
      exact congrArg Sum.inr (Prod.ext hv hi)

noncomputable def portEquiv : Port V ≃ E × Bool := by
  classical
  let f (p : Port V) : E × Bool :=
    (G.portEdge p,decide (p=(G.ends (G.portEdge p)).2))
  let g (e : E × Bool) : Port V := if e.2 then (G.ends e.1).2 else (G.ends e.1).1
  refine ⟨f,g,?_,?_⟩
  · intro p
    rcases (G.endpoints (G.portEdge p) p).mp rfl with h|h
    · have hn : p ≠ (G.ends (G.portEdge p)).2 := by
        intro he
        exact G.ends_distinct _ (congrArg Prod.fst (h.symm.trans he))
      change (if decide (p=(G.ends (G.portEdge p)).2) then (G.ends (G.portEdge p)).2 else (G.ends (G.portEdge p)).1) = p
      simpa only [decide_eq_false hn,Bool.false_eq_true,if_false] using h.symm
    · change (if decide (p=(G.ends (G.portEdge p)).2) then (G.ends (G.portEdge p)).2 else (G.ends (G.portEdge p)).1) = p
      simpa only [decide_eq_true h,if_true] using h.symm
  · rintro ⟨e,b⟩
    cases b
    · have he := (G.endpoints e (G.ends e).1).mpr (Or.inl rfl)
      have hn : (G.ends e).1 ≠ (G.ends e).2 := fun h => G.ends_distinct e (congrArg Prod.fst h)
      simp [f,g,he,hn]
    · have he := (G.endpoints e (G.ends e).2).mpr (Or.inr rfl)
      simp [f,g,he]

omit [DecidableEq E] in
theorem edge_count_identity (G : Cubic V E) : 2*Fintype.card E = 3*Fintype.card V := by
  have he := Fintype.card_congr (portEquiv G)
  simp [Port] at he
  omega

omit [DecidableEq E] in
theorem expanded_edge_count (G : Cubic V E) : 2 * Fintype.card (NewEdge V E) = 9 * Fintype.card V := by
  have he := edge_count_identity G
  simp [NewEdge]
  omega

/-- Bag conditions on the same index tree relation R. The tree itself is unchanged. -/
def Decomposition {A B I : Type*} [DecidableEq A] (ends : B → A × A)
    (R : I → I → Prop) (bags : I → Finset A) (w : ℕ) : Prop :=
  (∀ a, ∃ i, a ∈ bags i) ∧
  (∀ e, ∃ i, (ends e).1 ∈ bags i ∧ (ends e).2 ∈ bags i) ∧
  (∀ a i j, a ∈ bags i → a ∈ bags j →
    Relation.EqvGen (fun i j => R i j ∧ a ∈ bags i ∧ a ∈ bags j) i j) ∧
  (∀ i, (bags i).card ≤ w+1)

def liftBag {I : Type*} (bags : I → Finset V) (i : I) : Finset (Port V) :=
  bags i ×ˢ Finset.univ

omit [Fintype V] [DecidableEq V] in
theorem bag_occurrence {I : Type*} (bags : I → Finset V) (i : I) (p : Port V) :
    p ∈ liftBag bags i ↔ p.1 ∈ bags i := by simp [liftBag]

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem lift_decomposition {I : Type*} (R : I → I → Prop) (bags : I → Finset V) (w : ℕ)
    (h : Decomposition (oldEnds G) R bags w) :
    Decomposition (newEnds G) R (liftBag bags) (3*(w+1)-1) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro p
    obtain ⟨i,hi⟩ := h.1 p.1
    exact ⟨i,(bag_occurrence _ _ _).mpr hi⟩
  · intro d
    cases d with
    | inl e =>
      obtain ⟨i,h1,h2⟩ := h.2.1 e
      exact ⟨i,(bag_occurrence _ _ _).mpr h1,(bag_occurrence _ _ _).mpr h2⟩
    | inr p =>
      obtain ⟨i,hi⟩ := h.1 p.1
      exact ⟨i,(bag_occurrence _ _ _).mpr hi,(bag_occurrence _ _ _).mpr hi⟩
  · intro p i j hi hj
    have hh := h.2.2.1 p.1 i j ((bag_occurrence _ _ _).mp hi) ((bag_occurrence _ _ _).mp hj)
    exact lift_eqv id (fun a b hab => Relation.EqvGen.rel _ _ ⟨hab.1,
      (bag_occurrence _ _ _).mpr hab.2.1,(bag_occurrence _ _ _).mpr hab.2.2⟩) hh
  · intro i
    have hh := h.2.2.2 i
    simp [liftBag,card_product]
    omega


end
end TriangleExpansion
#print axioms TriangleExpansion.lift_eqv
#print axioms TriangleExpansion.expansion_mem
#print axioms TriangleExpansion.projection_mem
#print axioms TriangleExpansion.project_expand
#print axioms TriangleExpansion.old_incident_ports
#print axioms TriangleExpansion.port_inj
#print axioms TriangleExpansion.old_degree
#print axioms TriangleExpansion.old_degree_bits
#print axioms TriangleExpansion.internal_inc_iff
#print axioms TriangleExpansion.new_incident_ports
#print axioms TriangleExpansion.new_degree_bits
#print axioms TriangleExpansion.local_degree_classification
#print axioms TriangleExpansion.local_from_degrees
#print axioms TriangleExpansion.connected_projection
#print axioms TriangleExpansion.closed_vertex_class
#print axioms TriangleExpansion.no_isolated_triangle
#print axioms TriangleExpansion.local_hamiltonian
#print axioms TriangleExpansion.expand_project
#print axioms TriangleExpansion.project_hamiltonian
#print axioms TriangleExpansion.sum_ports_bits
#print axioms TriangleExpansion.port_links_connect
#print axioms TriangleExpansion.oldBits_sum
#print axioms TriangleExpansion.expand_degree
#print axioms TriangleExpansion.port_link_path
#print axioms TriangleExpansion.triangle_path
#print axioms TriangleExpansion.expand_connected
#print axioms TriangleExpansion.expand_hamiltonian
#print axioms TriangleExpansion.exact_hamiltonian_bijection
#print axioms TriangleExpansion.exact_clue_membership
#print axioms TriangleExpansion.map_cost
#print axioms TriangleExpansion.lift_cost
#print axioms TriangleExpansion.map_accepts
#print axioms TriangleExpansion.lift_accepts
#print axioms TriangleExpansion.lift_legal
#print axioms TriangleExpansion.positive_map_legal
#print axioms TriangleExpansion.map_survivor_equiv
#print axioms TriangleExpansion.lift_survivor_equiv
#print axioms TriangleExpansion.map_count
#print axioms TriangleExpansion.lift_count
#print axioms TriangleExpansion.cost_threshold_equiv
#print axioms TriangleExpansion.fromEnds
#print axioms TriangleExpansion.fromEnds_oldEnds
#print axioms TriangleExpansion.ordinary_cubic_cost_threshold
#print axioms TriangleExpansion.internal_pair
#print axioms TriangleExpansion.new_adjacent_line
#print axioms TriangleExpansion.expanded_cubic
#print axioms TriangleExpansion.expanded_cardinality
#print axioms TriangleExpansion.new_no_loop
#print axioms TriangleExpansion.internal_unique
#print axioms TriangleExpansion.new_unique_edge
#print axioms TriangleExpansion.portEquiv
#print axioms TriangleExpansion.edge_count_identity
#print axioms TriangleExpansion.expanded_edge_count
#print axioms TriangleExpansion.bag_occurrence
#print axioms TriangleExpansion.lift_decomposition
