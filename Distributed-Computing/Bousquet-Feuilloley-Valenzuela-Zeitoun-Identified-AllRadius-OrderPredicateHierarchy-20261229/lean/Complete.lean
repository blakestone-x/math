import BFS
import Mathlib.Data.Fintype.Card
import Mathlib.Order.WellFounded
namespace UnaryRadius
open Finset
open scoped BigOperators
variable {n : ℕ} [NeZero n]

theorem bfs_children_wf (G : SimpleGraph (Fin n)) :
    WellFounded (fun w v => w ∈ children (parent G (bfsLabels G)) v) := by
  let r : Fin n → Fin n → Prop := fun w v => G.dist 0 v < G.dist 0 w
  letI : IsTrans (Fin n) r := ⟨fun _ _ _ h1 h2 => Nat.lt_trans h2 h1⟩
  letI : Std.Irrefl r := ⟨fun _ => Nat.lt_irrefl _⟩
  apply Subrelation.wf (r:=r) _ (Finite.wellFounded_of_trans_of_irrefl r)
  intro w v hw
  have hp : parent G (bfsLabels G) w=some v := (mem_filter.mp hw).2
  have hd := bfs_parent_decreases G hp
  change G.dist 0 v < G.dist 0 w
  omega

noncomputable def bfsValue (G : SimpleGraph (Fin n)) (a : ℕ → ZMod 2) : Fin n → ZMod 2 :=
    (bfs_children_wf G).fix fun v rec =>
      weight a v.val+∑ w ∈ (children (parent G (bfsLabels G)) v).attach, rec w.val w.property

theorem bfsValue_recurrence (G : SimpleGraph (Fin n)) (a : ℕ → ZMod 2) (v : Fin n) :
    bfsValue G a v=weight a v.val+∑ w ∈ children (parent G (bfsLabels G)) v, bfsValue G a w := by
  unfold bfsValue
  conv_lhs => rw [WellFounded.fix_eq]
  rw [sum_attach]

theorem dense_id_completeness (G : SimpleGraph (Fin n)) (hc : G.Connected) (a : ℕ → ZMod 2)
    (ha0 : a 0=0) (han : a n=1) :
    Accept G a (bfsLabels G) (bfsValue G a) := by
  refine ⟨bfsValue_recurrence G a,?_⟩
  intro v hv
  have he := (bfs_parent_root_iff G hc v).mp hv
  subst v
  simp only [Fin.val_zero,if_true]
  have h := aggregation_roots (parent G (bfsLabels G)) (bfsValue G a)
    (fun v => weight a v.val) (bfsValue_recurrence G a)
  rw [telescoping_fin,ha0,sub_zero,han] at h
  have hsum : ∑ v : Fin n, (if parent G (bfsLabels G) v=none then bfsValue G a v else 0) =
      ∑ v : Fin n, (if v=0 then bfsValue G a 0 else 0) := by
    apply sum_congr rfl
    intro v _
    by_cases hv' : v=0
    · subst v
      simp [hv]
    · have hn := mt (bfs_parent_root_iff G hc v).mp hv'
      simp [hn,hv']
  rw [hsum] at h
  simpa using h

theorem dense_id_exact (G : SimpleGraph (Fin n)) (hc : G.Connected)
    (a : ℕ → ZMod 2) (ha0 : a 0=0) :
    (∃ d q, Accept G a d q) ↔ a n=1 := by
  constructor
  · rintro ⟨d,q,h⟩
    exact dense_id_soundness G a ha0 d q h
  · intro h
    exact ⟨bfsLabels G,bfsValue G a,dense_id_completeness G hc a ha0 h⟩

end UnaryRadius

#print axioms UnaryRadius.bfs_children_wf
#print axioms UnaryRadius.bfsValue_recurrence
#print axioms UnaryRadius.dense_id_completeness
#print axioms UnaryRadius.dense_id_exact
