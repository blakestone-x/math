import Mathlib.Tactic
namespace TensorScale
variable {F V T : Type*} [Field F] [AddCommGroup V] [Module F V]

def outer (a : V) (v : T→F) : T→V := fun j => v j • a

def outerMap (a : V) : (T→F) →ₗ[F] (T→V) where
  toFun := outer a
  map_add' := by intro u v; ext j; simp [outer,add_smul]
  map_smul' := by intro r v; ext j; simp [outer,mul_smul]

def blockSpan (A : Set V) (B : Set (T→F)) : Submodule F (T→V) :=
  Submodule.span F {x | ∃ a∈A,∃ b∈B,x=outer a b}

theorem outer_mem (A : Set V) (B : Set (T→F)) (a : V) (ha : a∈A)
    (v : T→F) (hv : v∈Submodule.span F B) : outer a v∈blockSpan A B := by
  have hle : Submodule.span F B ≤ (blockSpan A B).comap (outerMap a) := by
    apply Submodule.span_le.mpr
    intro b hb
    exact Submodule.subset_span ⟨a,ha,b,hb,rfl⟩
  exact hle hv

theorem full_block_span [Fintype T] [DecidableEq T]
    (A : Set V) (B : Set (T→F)) (hB : Submodule.span F B=⊤) :
    blockSpan A B=Submodule.pi Set.univ (fun _ : T => Submodule.span F A) := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro x ⟨a,ha,b,hb,rfl⟩
    exact Submodule.mem_pi.mpr (fun j _ =>
      Submodule.smul_mem _ _ (Submodule.subset_span ha))
  · intro x hx
    have hs : ∀ j, (Pi.single j (x j) : T→V)∈blockSpan A B := by
      intro j
      have hle : Submodule.span F A≤(blockSpan A B).comap (LinearMap.single F (fun _ : T => V) j) := by
        apply Submodule.span_le.mpr
        intro a ha
        have hv : (Pi.single j (1:F) : T→F)∈Submodule.span F B := by rw [hB]; trivial
        have h := outer_mem A B a ha (Pi.single j (1:F)) hv
        have he : outer a (Pi.single j (1:F))=(Pi.single j a : T→V) := by
          ext k
          by_cases hk : k=j
          · subst k; simp [outer]
          · simp [outer,hk]
        rw [he] at h
        exact h
      exact hle (Submodule.mem_pi.mp hx j (Set.mem_univ _))
    have hsum := Submodule.sum_mem (blockSpan A B) (fun j (_ : j∈Finset.univ) => hs j)
    rwa [Finset.univ_sum_single] at hsum

def piEquiv [Fintype T] (W : Submodule F V) :
    ↥(Submodule.pi Set.univ (fun _ : T => W)) ≃ₗ[F] (T→W) where
  toFun := fun x j => ⟨x.val j,Submodule.mem_pi.mp x.prop j (Set.mem_univ _)⟩
  invFun := fun x => ⟨fun j => (x j).val,Submodule.mem_pi.mpr (fun j _ => (x j).prop)⟩
  left_inv := by intro x; exact Subtype.ext rfl
  right_inv := by intro x; rfl
  map_add' := by intro x y; rfl
  map_smul' := by intro r x; rfl

theorem full_block_rank [Fintype T] [DecidableEq T] [FiniteDimensional F V]
    (A : Set V) (B : Set (T→F)) (hB : Submodule.span F B=⊤) :
    Module.finrank F (blockSpan A B) = Fintype.card T * Module.finrank F (Submodule.span F A) := by
  rw [full_block_span A B hB, (piEquiv (T:=T) (Submodule.span F A)).finrank_eq,
    Module.finrank_pi_fintype]
  simp

theorem single_block_span (a : V) (B : Set (T→F)) :
    blockSpan {a} B = (Submodule.span F B).map (outerMap a) := by
  unfold blockSpan
  rw [Submodule.map_span]
  congr 1
  ext x
  constructor
  · rintro ⟨b,hb,v,hv,rfl⟩
    have he : b=a := hb
    subst b
    exact ⟨v,hv,rfl⟩
  · rintro ⟨v,hv,rfl⟩
    exact ⟨a,rfl,v,hv,rfl⟩

theorem outer_injective (a : V) (ha : a≠0) : Function.Injective (outerMap (F:=F) (T:=T) a) := by
  intro u v h
  ext j
  exact smul_left_injective F ha (congrFun h j)

theorem single_block_rank (a : V) (ha : a≠0) (B : Set (T→F)) :
    Module.finrank F (blockSpan {a} B) = Module.finrank F (Submodule.span F B) := by
  rw [single_block_span]
  exact (Submodule.equivMapOfInjective (outerMap a) (outer_injective a ha)
    (Submodule.span F B)).finrank_eq.symm

theorem zero_block_span (B : Set (T→F)) : blockSpan ({0} : Set V) B = ⊥ := by
  apply le_antisymm _ bot_le
  apply Submodule.span_le.mpr
  rintro x ⟨a,ha,b,hb,rfl⟩
  have he : a=0 := ha
  subst a
  change outer (0:V) b=0
  ext j
  simp [outer]

theorem half_block_rank_loss [Fintype T] [DecidableEq T]
    (a : V) (B S : Set (T→F))
    (hB : Submodule.span F B=⊤)
    (hS : Fintype.card T≤Module.finrank F (Submodule.span F S)+1) :
    Module.finrank F (blockSpan {a} B)≤Module.finrank F (blockSpan {a} S)+1 := by
  by_cases ha : a=0
  · subst a
    rw [zero_block_span,zero_block_span]
    omega
  · rw [single_block_rank a ha,single_block_rank a ha,hB,finrank_top,Module.finrank_pi]
    exact hS

theorem union_block_span {I : Type*} (s : Finset I) (a : I→V) (B : Set (T→F)) :
    s.sup (fun i => blockSpan {a i} B) = blockSpan (a '' ↑s) B := by
  apply le_antisymm
  · apply Finset.sup_le
    intro i hi
    apply Submodule.span_le.mpr
    rintro x ⟨v,hv,b,hb,rfl⟩
    have he : v=a i := hv
    subst v
    exact Submodule.subset_span ⟨a i,⟨i,hi,rfl⟩,b,hb,rfl⟩
  · apply Submodule.span_le.mpr
    rintro x ⟨v,⟨i,hi,rfl⟩,b,hb,rfl⟩
    exact (show blockSpan {a i} B≤s.sup (fun i => blockSpan {a i} B) from Finset.le_sup (f:=fun j => blockSpan {a j} B) hi)
      (Submodule.subset_span ⟨a i,rfl,b,hb,rfl⟩)

theorem union_full_rank {I : Type*} [Fintype T] [DecidableEq T] [FiniteDimensional F V]
    (s : Finset I) (a : I→V) (B : Set (T→F)) (hB : Submodule.span F B=⊤) :
    Module.finrank F ↥(s.sup (fun i => blockSpan {a i} B)) =
      Fintype.card T*Module.finrank F (Submodule.span F (a '' ↑s)) := by
  rw [union_block_span,full_block_rank _ _ hB]

end TensorScale
#print axioms TensorScale.outer_mem
#print axioms TensorScale.full_block_span
#print axioms TensorScale.full_block_rank
#print axioms TensorScale.single_block_span
#print axioms TensorScale.outer_injective
#print axioms TensorScale.single_block_rank
#print axioms TensorScale.zero_block_span
#print axioms TensorScale.half_block_rank_loss
#print axioms TensorScale.union_block_span
#print axioms TensorScale.union_full_rank
