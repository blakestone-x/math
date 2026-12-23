import Growing
import Loss
import GraphTheorem

/-! We keep the same connection set through both deletion budgets.
The basic adjacency and diameter lemmas are from Robust.GraphTheorem. -/
namespace Sharp
open SimpleGraph Finset Robust
set_option maxHeartbeats 1200000
variable {N : ℕ} {T : Finset (ZMod N)}

theorem adjacent (no : 0 ∉ T) (sym : ∀ a ∈ T, -a ∈ T)
    (u v : ZMod N) : (circulantGraph (T : Set (ZMod N))).Adj u v ↔ v-u ∈ T := by
  rw [circulantGraph_adj]
  constructor
  · rintro ⟨_,g|g⟩
    · simpa only [neg_sub] using sym _ g
    · exact g
  · intro a
    exact ⟨fun e => no (by rwa [e,sub_self] at a),.inr a⟩

private theorem middle {A : Set (ZMod N)} (no : 0 ∉ A) (u v x : ZMod N)
    (a : x ∈ A) (b : v-u-x ∈ A) : u+x ∈ (circulantGraph A).commonNeighbors u v := by
  have e : u+x-u ∈ A := by rwa [add_sub_cancel_left]
  have f : v-(u+x) ∈ A := by rwa [← sub_sub]
  rw [mem_commonNeighbors,circulantGraph_adj,circulantGraph_adj]
  exact ⟨⟨fun g => no (by rw [← g,sub_self] at e;exact e),.inr e⟩,
    fun g => no (by rw [g,sub_self] at f;exact f),.inl f⟩

private theorem diameter (no : 0 ∉ T) (sym : ∀ a ∈ T, -a ∈ T)
    (miss : ∃ z, z ∉ insert 0 T) (A : Set (ZMod N)) (sub : A ⊆ T)
    (g : ∀ z, ∃ a ∈ A, z-a ∈ A) : (circulantGraph A).ediam = 2 := by
  have mid (u v : ZMod N) : ((circulantGraph A).commonNeighbors u v).Nonempty := by
    obtain ⟨a,ha,hb⟩ := g (v-u)
    exact ⟨u+a,middle (fun h => no (sub h)) u v a ha hb⟩
  apply le_antisymm
  · apply ediam_le_of_edist_le
    intro u v
    obtain ⟨x,hx⟩ := mid u v
    obtain ⟨a,b⟩ := (mem_commonNeighbors _).mp hx
    exact (SimpleGraph.edist_triangle (v:=x)).trans (by
      rw [edist_eq_one_iff_adj.mpr a,edist_eq_one_iff_adj.mpr b.symm];norm_num)
  · obtain ⟨z,hz⟩ := miss
    have ne : (0 : ZMod N) ≠ z := fun e => hz (mem_insert.mpr (.inl e.symm))
    have na : ¬ (circulantGraph A).Adj 0 z := by
      intro h
      have a : (circulantGraph (T : Set (ZMod N))).Adj 0 z := by
        rw [circulantGraph_adj] at h ⊢
        exact ⟨h.1,h.2.imp (@sub _) (@sub _)⟩
      have b := (adjacent no sym _ _).mp a
      rw [sub_zero] at b
      exact hz (mem_insert_of_mem b)
    exact (edist_eq_two_iff.mpr ⟨ne,na,mid 0 z⟩).ge.trans edist_le_ediam

def Mixed (N : ℕ) (m : ℕ) (T : Finset (ZMod N)) : Prop :=
  ∀ F : Finset (ZMod N), F.card < m →
    let H := circulantGraph {x | x ∈ T ∧ x ∉ F ∧ -x ∉ F}
    H.ediam = 2 ∧ ∀ u v, 2*(m-F.card) ≤ (H.commonNeighbors u v).ncard

variable [NeZero N] {D m : ℕ}

theorem mixed_of_cert (h : Certificate N D m T) : Mixed N m T := by
  obtain ⟨no,sym,_,miss,paths⟩ := h
  intro F hf
  let S := {x | x ∈ T ∧ x ∉ F ∧ -x ∉ F}
  have ne : (0:ZMod N) ∉ S := fun t => no t.1
  constructor
  · apply diameter no sym miss S (fun x hx => hx.1)
    intro z
    obtain ⟨A,c,g⟩ := residual (paths z) F hf
    obtain ⟨x,hx⟩ := card_pos.mp (show 0<A.card by omega)
    exact ⟨x,g x hx⟩
  intro u v
  obtain ⟨A,c,g⟩ := residual (paths (v-u)) F hf
  have sub : ↑(A.image (fun a => u+a)) ⊆ (circulantGraph S).commonNeighbors u v := by
    intro b hb
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hb
    exact middle ne u v x (g _ hx).1 (g _ hx).2
  have k := Set.ncard_le_ncard sub
  rw [Set.ncard_coe_finset,card_image_of_injective _ (add_right_injective u)] at k
  exact c.trans k

theorem regular (no : 0 ∉ T) (sym : ∀ x ∈ T, -x ∈ T) (card : T.card = D) :
    (circulantGraph (T : Set (ZMod N))).IsRegularOfDegree D := by
  let G := circulantGraph (T : Set (ZMod N))
  intro u
  have e : G.neighborFinset u = T.image (fun x => u+x) := by
    ext v
    rw [mem_neighborFinset,adjacent no sym]
    constructor
    · intro hv
      exact mem_image.mpr ⟨v-u,hv,by abel⟩
    intro hv
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hv
    rwa [add_sub_cancel_left]
  rw [← card_neighborFinset_eq_degree,e,card_image_of_injective _ (add_right_injective u),card]

theorem guarantees (hm : 0<m) (h : Certificate N D m T) :
    Guarantees N D m T ∧ Mixed N m T := by
  have mix := mixed_of_cert h
  have base := mix ∅ (by simpa)
  simp only [notMem_empty,not_false_eq_true,and_self,and_true,card_empty,tsub_zero] at base
  exact ⟨⟨regular h.1 h.2.1 h.2.2.1,base.1,base.2,fun F hf => (mix F hf).1⟩,mix⟩

theorem joint (h : Mixed N m T) (F B : Finset (ZMod N)) (hb : 2*F.card+B.card < 2*m)
    (u v : ZMod N) : ∃ x ∉ B, x ∈
      (circulantGraph {a | a ∈ T ∧ a ∉ F ∧ -a ∉ F}).commonNeighbors u v := by
  have g := (h F (by omega)).2 u v
  by_contra! fail
  let H := circulantGraph {a | a ∈ T ∧ a ∉ F ∧ -a ∉ F}
  have sub : H.commonNeighbors u v ⊆ (B : Set (ZMod N)) := by
    intro x hx
    by_contra b
    exact fail x b hx
  have c := Set.ncard_le_ncard sub
  rw [Set.ncard_coe_finset] at c
  have := g.trans c
  omega
#print axioms joint
end Sharp
