import BalabanForest
import Mathlib.Data.Finset.Max

namespace BalabanTopology
open BalabanForest
open scoped BigOperators
open Finset
noncomputable section
variable {p m B : ℕ} {w : Fin m→ℕ}

def parent : Vertex (p:=p) (B:=B) (w:=w) → Option (Vertex (p:=p) (B:=B) (w:=w))
  | .bl j t _=>some (.bp j t)
  | .it i _ _=>some (.sel i)
  | .il i j t _=>some (.it i j t)
  | _=>none

def depth : Vertex (p:=p) (B:=B) (w:=w) → ℕ
  | .bl _ _ _ | .it _ _ _=>1
  | .il _ _ _ _=>2
  | _=>0

def root : Vertex (p:=p) (B:=B) (w:=w) → Vertex (p:=p) (B:=B) (w:=w)
  | .bl j t _=>.bp j t
  | .it i _ _ | .il i _ _ _=>.sel i
  | v=>v

theorem parent_depth (u v : Vertex (p:=p) (B:=B) (w:=w)) (h : parent u=some v) :
    depth u=depth v+1 := by
  cases u <;> simp [parent] at h <;> subst v <;> rfl

theorem parent_root (u v : Vertex (p:=p) (B:=B) (w:=w)) (h : parent u=some v) :
    root u=root v := by
  cases u <;> simp [parent] at h <;> subst v <;> rfl

theorem residual_edge (u v : Vertex (p:=p) (B:=B) (w:=w)) (hu : ¬anchor u) (hv : ¬anchor v) :
    Adj u v ↔ parent u=some v ∨ parent v=some u := by
  cases u <;> cases v <;> simp_all [Adj,anchor,link,parent]
  all_goals first | tauto | (constructor <;> intro h; obtain ⟨h1,h2,h3⟩ := h; subst_vars; simp_all)
  all_goals rcases h with ⟨h1,h2,h3⟩; cases h1; cases h2; exact ⟨rfl,rfl,eq_of_heq h3⟩

theorem residual_root_constant (u v : Vertex (p:=p) (B:=B) (w:=w)) (hu : ¬anchor u) (hv : ¬anchor v)
    (h : Adj u v) : root u=root v := by
  rcases (residual_edge u v hu hv).mp h with h|h
  · exact parent_root u v h
  · exact (parent_root v u h).symm

theorem root_outside (v : Vertex (p:=p) (B:=B) (w:=w)) (hv : ¬anchor v) :
    ¬anchor (root v) := by cases v <;> simp_all [root,anchor]

theorem root_distance_two (v : Vertex (p:=p) (B:=B) (w:=w)) (hv : ¬anchor v) :
    v=root v ∨ Adj v (root v) ∨ ∃ u,¬anchor u ∧ Adj v u ∧ Adj u (root v) := by
  cases v <;> simp_all [root,Adj,anchor,link]
  case il i j t l =>
    exact ⟨.it i j t,by simp,by simp,by simp⟩

theorem residual_degenerate (S : Finset (Vertex (p:=p) (B:=B) (w:=w))) (hS : S.Nonempty)
    (hA : ∀ u∈S, ¬anchor u) :
    ∃ u∈S, ∀ v∈S,∀ v'∈S,Adj u v→Adj u v'→v=v' := by
  obtain ⟨u,hu,hmax⟩ := Finset.exists_max_image S depth hS
  refine ⟨u,hu,?_⟩
  intro v hv v' hv' huv huv'
  have hpar (a : Vertex (p:=p) (B:=B) (w:=w)) (ha : a∈S) (he : Adj u a) : parent u=some a := by
    rcases (residual_edge u a (hA u hu) (hA a ha)).mp he with h|h
    · exact h
    · have hlt := parent_depth a u h
      have hm := hmax a ha
      omega
  exact Option.some.inj ((hpar v hv huv).symm.trans (hpar v' hv' huv'))

/-- Every nonempty finite residual vertex set has a vertex of internal
degree at most one, so in particular no simple cycle survives. -/
theorem no_residual_cycle_set :
    ¬∃ S : Finset (Vertex (p:=p) (B:=B) (w:=w)), S.Nonempty ∧
      (∀ u∈S, ¬anchor u) ∧
      (∀ u∈S, ∃ v∈S, ∃ v'∈S, v≠v' ∧ Adj u v ∧ Adj u v') := by
  rintro ⟨S,hS,hA,hC⟩
  obtain ⟨u,hu,hle⟩ := residual_degenerate S hS hA
  obtain ⟨v,hv,v',hv',hne,ha,ha'⟩ := hC u hu
  exact hne (hle v hv v' hv' ha ha')

theorem anchor_clique (u v : Vertex (p:=p) (B:=B) (w:=w))
    (hu : anchor u) (hv : anchor v) (hne : u≠v) : Adj u v := Or.inl ⟨hu,hv,hne⟩

theorem anchor_card : Nat.card {v : Vertex (p:=p) (B:=B) (w:=w) // anchor v}=R (p:=p) := by
  let f : Named p→{v : Vertex (p:=p) (B:=B) (w:=w) // anchor v} :=
    fun a=>⟨namedVertex a,named_anchor a⟩
  have hi : Function.Injective f := fun a b h=>named_injective (congrArg Subtype.val h)
  have hs : Function.Surjective f := by
    intro v
    obtain ⟨a,ha⟩ := anchor_range v.val v.property
    exact ⟨a,Subtype.ext ha⟩
  rw [←Nat.card_congr (Equiv.ofBijective f ⟨hi,hs⟩),Nat.card_eq_fintype_card]
  simp [Named,R]
  omega

abbrev VertexIndex :=
  Named p ⊕ (Base (p:=p) (B:=B) (w:=w) ⊕
  ((Fin p × Fin (P (B:=B) w) × Fin (BL (p:=p) w)) ⊕
  (Fin m ⊕ ((Σ i : Fin m,Fin p × Fin (w i)) ⊕
  (((Σ i : Fin m,Fin p × Fin (w i)) × Fin (IL (p:=p) w)) ⊕
  (Fin p ⊕ (Fin p × Fin (A (p:=p) w))))))))

def vertexDecode : VertexIndex (p:=p) (B:=B) (w:=w) → Vertex (p:=p) (B:=B) (w:=w)
  | .inl a=>namedVertex a
  | .inr (.inl a)=>baseVertex a
  | .inr (.inr (.inl (j,t,l)))=>.bl j t l
  | .inr (.inr (.inr (.inl i)))=>.sel i
  | .inr (.inr (.inr (.inr (.inl ⟨i,j,t⟩))))=>.it i j t
  | .inr (.inr (.inr (.inr (.inr (.inl (⟨i,j,t⟩,l))))))=>.il i j t l
  | .inr (.inr (.inr (.inr (.inr (.inr (.inl j))))))=>.dummy j
  | .inr (.inr (.inr (.inr (.inr (.inr (.inr (j,l)))))))=>.cl j l

theorem vertex_decode_surjective : Function.Surjective (vertexDecode (p:=p) (B:=B) (w:=w)) := by
  intro v
  cases v
  case bin j => exact ⟨.inl (some (.inl j)),rfl⟩
  case ctrl j => exact ⟨.inl (some (.inr j)),rfl⟩
  case star => exact ⟨.inl none,rfl⟩
  case bp j t => exact ⟨.inr (.inl (.inl (j,t))),rfl⟩
  case bm j t => exact ⟨.inr (.inl (.inr (j,t))),rfl⟩
  case bl j t l => exact ⟨.inr (.inr (.inl (j,t,l))),rfl⟩
  case sel i => exact ⟨.inr (.inr (.inr (.inl i))),rfl⟩
  case it i j t => exact ⟨.inr (.inr (.inr (.inr (.inl ⟨i,j,t⟩)))),rfl⟩
  case il i j t l => exact ⟨.inr (.inr (.inr (.inr (.inr (.inl (⟨i,j,t⟩,l)))))),rfl⟩
  case dummy j => exact ⟨.inr (.inr (.inr (.inr (.inr (.inr (.inl j)))))),rfl⟩
  case cl j l => exact ⟨.inr (.inr (.inr (.inr (.inr (.inr (.inr (j,l))))))),rfl⟩

theorem vertex_finite : Finite (Vertex (p:=p) (B:=B) (w:=w)) :=
  Finite.of_surjective vertexDecode vertex_decode_surjective

theorem anchor_distance_two (hp : 0<p) (hw : ∀ i,0<w i)
    (v : Vertex (p:=p) (B:=B) (w:=w)) :
    ∃ a, anchor a ∧ (v=a ∨ Adj v a ∨ ∃ u,Adj v u ∧ Adj u a) := by
  cases v
  case bin j => exact ⟨.bin j,trivial,Or.inl rfl⟩
  case ctrl j => exact ⟨.ctrl j,trivial,Or.inl rfl⟩
  case star => exact ⟨.star,trivial,Or.inl rfl⟩
  case bp j t => exact ⟨.star,trivial,Or.inr (Or.inl (by simp [Adj,link,anchor]))⟩
  case bm j t => exact ⟨.star,trivial,Or.inr (Or.inl (by simp [Adj,link,anchor]))⟩
  case bl j t l =>
    exact ⟨.star,trivial,Or.inr (Or.inr ⟨.bp j t,by simp [Adj,link,anchor],by simp [Adj,link,anchor]⟩)⟩
  case sel i =>
    let j : Fin p := ⟨0,hp⟩
    let t : Fin (w i) := ⟨0,hw i⟩
    exact ⟨.bin j,trivial,Or.inr (Or.inr ⟨.it i j t,by simp [Adj,link,anchor],by simp [Adj,link,anchor]⟩)⟩
  case it i j t => exact ⟨.bin j,trivial,Or.inr (Or.inl (by simp [Adj,link,anchor]))⟩
  case il i j t l => exact ⟨.ctrl j,trivial,Or.inr (Or.inl (by simp [Adj,link,anchor]))⟩
  case dummy j => exact ⟨.bin j,trivial,Or.inr (Or.inl (by simp [Adj,link,anchor]))⟩
  case cl j l => exact ⟨.ctrl j,trivial,Or.inr (Or.inl (by simp [Adj,link,anchor]))⟩

inductive Reach (P : Vertex (p:=p) (B:=B) (w:=w)→Prop) :
    Vertex (p:=p) (B:=B) (w:=w)→Vertex (p:=p) (B:=B) (w:=w)→Prop
  | refl (u) : P u → Reach P u u
  | edge (u v) : P u → P v → Adj u v → Reach P u v
  | trans (u v z) : Reach P u v → Reach P v z → Reach P u z

theorem reach_symm {P : Vertex (p:=p) (B:=B) (w:=w)→Prop} {u v}
    (h : Reach P u v) : Reach P v u := by
  induction h with
  | refl u h => exact .refl u h
  | edge u v hu hv he => exact .edge v u hv hu ((adj_symm u v).mp he)
  | trans u v z _ _ ih1 ih2 => exact .trans z v u ih2 ih1

theorem residual_reach_root (v : Vertex (p:=p) (B:=B) (w:=w)) (hv : ¬anchor v) :
    Reach (fun v=>¬anchor v) v (root v) := by
  rcases root_distance_two v hv with h|h|⟨u,hu,h1,h2⟩
  · exact h ▸ Reach.refl v hv
  · exact .edge v (root v) hv (root_outside v hv) h
  · exact .trans v u (root v) (.edge v u hv hu h1) (.edge u (root v) hu (root_outside v hv) h2)

theorem residual_reach_root_eq {u v : Vertex (p:=p) (B:=B) (w:=w)}
    (h : Reach (fun v=>¬anchor v) u v) : root u=root v := by
  induction h with
  | refl u h => rfl
  | edge u v hu hv h => exact residual_root_constant u v hu hv h
  | trans u v z _ _ ih1 ih2 => exact ih1.trans ih2

theorem residual_reach_iff (u v : Vertex (p:=p) (B:=B) (w:=w)) (hu : ¬anchor u) (hv : ¬anchor v) :
    Reach (fun v=>¬anchor v) u v ↔ root u=root v := by
  constructor
  · exact residual_reach_root_eq
  · intro h
    have h1 := residual_reach_root u hu
    have h2 := reach_symm (residual_reach_root v hv)
    rw [←h] at h2
    exact .trans u (root u) v h1 h2

theorem actual_connected (hp : 0<p) (hw : ∀ i,0<w i)
    (u v : Vertex (p:=p) (B:=B) (w:=w)) : Reach (fun _=>True) u v := by
  have hreach (x : Vertex (p:=p) (B:=B) (w:=w)) : ∃ a,anchor a ∧ Reach (fun _=>True) x a := by
    obtain ⟨a,ha,h⟩ := anchor_distance_two hp hw x
    refine ⟨a,ha,?_⟩
    rcases h with rfl|h|⟨z,h1,h2⟩
    · exact .refl _ trivial
    · exact .edge _ _ trivial trivial h
    · exact .trans _ _ _ (.edge _ _ trivial trivial h1) (.edge _ _ trivial trivial h2)
  obtain ⟨a,ha,h1⟩ := hreach u
  obtain ⟨b,hb,h2⟩ := hreach v
  have h3 : Reach (fun _=>True) a b := by
    by_cases h : a=b
    · subst b; exact .refl _ trivial
    · exact .edge _ _ trivial trivial (anchor_clique a b ha hb h)
  exact .trans u a v h1 (.trans a b v h3 (reach_symm h2))

end
end BalabanTopology
#print axioms BalabanTopology.parent_depth
#print axioms BalabanTopology.parent_root
#print axioms BalabanTopology.residual_edge
#print axioms BalabanTopology.residual_root_constant
#print axioms BalabanTopology.root_outside
#print axioms BalabanTopology.root_distance_two
#print axioms BalabanTopology.residual_degenerate
#print axioms BalabanTopology.no_residual_cycle_set
#print axioms BalabanTopology.anchor_clique
#print axioms BalabanTopology.anchor_card
#print axioms BalabanTopology.vertex_decode_surjective
#print axioms BalabanTopology.vertex_finite
#print axioms BalabanTopology.anchor_distance_two
#print axioms BalabanTopology.reach_symm
#print axioms BalabanTopology.residual_reach_root
#print axioms BalabanTopology.residual_reach_root_eq
#print axioms BalabanTopology.residual_reach_iff
#print axioms BalabanTopology.actual_connected
