import Dimension
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
def permEdge {n:ℕ} (s:Equiv.Perm (Fin n)) (e:Edge n) : Edge n :=
  ⟨e.val.map s,fun h=>e.property ((Sym2.isDiag_map s.injective).mp h)⟩
theorem permEdge_edge {n:ℕ} (s:Equiv.Perm (Fin n)) (i j:Fin n) (h:i≠j) :
    permEdge s (edge i j h)=edge (s i) (s j) (s.injective.ne h) := rfl
theorem permEdge_symm_apply {n:ℕ} (s:Equiv.Perm (Fin n)) (e:Edge n) :
    permEdge s.symm (permEdge s e)=e := by
  obtain ⟨i,j,h,rfl⟩:=edge_rep e
  rw [permEdge_edge,permEdge_edge]
  apply Subtype.ext
  simp [edge]
theorem permEdge_eq_iff {n:ℕ} (s:Equiv.Perm (Fin n)) (e f:Edge n) :
    permEdge s.symm e=f ↔ e=permEdge s f := by
  constructor
  · intro h
    rw [← h]
    exact (permEdge_symm_apply s.symm e).symm
  · intro h
    rw [h,permEdge_symm_apply]
def permute {n:ℕ} (s:Equiv.Perm (Fin n)) : M F n →ₗ[F] M F n where
  toFun z e := z (permEdge s.symm e)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
theorem permute_unit {n:ℕ} (s:Equiv.Perm (Fin n)) (e:Edge n) :
    permute s (unitEdge (F:=F) e)=unitEdge (permEdge s e) := by
  funext f
  change (unitEdge e) (permEdge s.symm f)=unitEdge (permEdge s e) f
  simp [unitEdge,Pi.single_apply,permEdge_eq_iff]
theorem permute_rectangle {n:ℕ} (s:Equiv.Perm (Fin n)) (a b c d:Fin n) (h:fourDistinct a b c d) :
    permute s (rectangle (F:=F) a b c d h)=
      rectangle (s a) (s b) (s c) (s d) ⟨s.injective.ne h.1,s.injective.ne h.2.1,s.injective.ne h.2.2.1,
        s.injective.ne h.2.2.2.1,s.injective.ne h.2.2.2.2.1,s.injective.ne h.2.2.2.2.2⟩ := by
  simp [rectangle,permute_unit,permEdge_edge]
theorem permute_coeff {n:ℕ} (s:Equiv.Perm (Fin n)) (z:M F n) (i j:Fin n) (h:i≠j) :
    coeff (permute s z) i j=coeff z (s.symm i) (s.symm j) := by
  rw [coeff_ne _ _ _ h,coeff_ne _ _ _ (s.symm.injective.ne h)]
  rfl
def invariant {n:ℕ} (W : Submodule F (M F n)) : Prop :=
  ∀ s:Equiv.Perm (Fin n),∀ z∈W,permute s z∈W
theorem specht_invariant (F:Type*) [Field F] (n:ℕ) : invariant (specht F n) := by
  intro s z hz
  unfold specht at hz
  induction hz using Submodule.span_induction with
  | mem z hz =>
    obtain ⟨a,b,c,d,h,rfl⟩:=hz
    rw [permute_rectangle]
    exact Submodule.subset_span ⟨_,_,_,_,_,rfl⟩
  | zero=>simp
  | add x y hx hy h1 h2=>rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r x hx h1=>rw [map_smul]; exact Submodule.smul_mem _ _ h1
theorem radical_invariant (F:Type*) [Field F] (n:ℕ) : invariant (radical F n) := by
  intro s z hz
  refine ⟨specht_invariant F n s z hz.1,?_⟩
  have h := (orthogonal_iff_squares z).mp hz.2
  apply (orthogonal_iff_squares _).mpr
  intro a b c d hd
  rw [permute_coeff _ _ _ _ hd.2.1,permute_coeff _ _ _ _ hd.2.2.1,
    permute_coeff _ _ _ _ hd.2.2.2.1,permute_coeff _ _ _ _ hd.2.2.2.2.1]
  exact h _ _ _ _ ⟨s.symm.injective.ne hd.1,s.symm.injective.ne hd.2.1,s.symm.injective.ne hd.2.2.1,
    s.symm.injective.ne hd.2.2.2.1,s.symm.injective.ne hd.2.2.2.2.1,s.symm.injective.ne hd.2.2.2.2.2⟩
end
end H80

#print axioms H80.permEdge
#print axioms H80.permEdge_edge
#print axioms H80.permEdge_symm_apply
#print axioms H80.permEdge_eq_iff
#print axioms H80.permute
#print axioms H80.permute_unit
#print axioms H80.permute_rectangle
#print axioms H80.permute_coeff
#print axioms H80.invariant
#print axioms H80.specht_invariant
#print axioms H80.radical_invariant
