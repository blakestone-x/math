import RobustRoot
import Mathlib.Combinatorics.SimpleGraph.Circulant
import Mathlib.Combinatorics.SimpleGraph.Diam
import Mathlib.Data.Set.Card

/-! Interpret the theorem using Mathlib's graph definitions, including
the graph after removal of entire inverse pairs of jumps. -/
namespace Robust
open SimpleGraph Finset
set_option maxHeartbeats 1200000

variable {N : ℕ} {T : Finset (ZMod N)}

private theorem adjacent (no : 0 ∉ T) (sym : ∀ a ∈ T, -a ∈ T)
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

def Guarantees (N : ℕ) [NeZero N] (D m : ℕ) (T : Finset (ZMod N)) : Prop :=
  let G := circulantGraph (T : Set (ZMod N))
  G.IsRegularOfDegree D ∧ G.ediam = 2 ∧
  (∀ u v, 2*m ≤ (G.commonNeighbors u v).ncard) ∧
  ∀ F : Finset (ZMod N), F.card < m →
    (circulantGraph {x | x ∈ T ∧ x ∉ F ∧ -x ∉ F}).ediam = 2

theorem interpret [NeZero N] {D m : ℕ} (hm : 0<m) (h : Strong N D m) :
    ∃ T : Finset (ZMod N), 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ Guarantees N D m T := by
  obtain ⟨S,no,sym,card,miss,paths,out⟩ := h
  let G := circulantGraph (S : Set (ZMod N))
  refine ⟨S,no,sym,?_,?_,?_,?_⟩
  · intro u
    have e : G.neighborFinset u = S.image (fun x => u+x) := by
      ext v
      rw [mem_neighborFinset,adjacent no sym]
      constructor
      · intro hv
        exact mem_image.mpr ⟨v-u,hv,by abel⟩
      intro hv
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hv
      rwa [add_sub_cancel_left]
    rw [← card_neighborFinset_eq_degree,e,card_image_of_injective _ (add_right_injective u),card]
  · apply diameter no sym miss _ (Set.Subset.refl _)
    intro z
    obtain ⟨a,⟨hx,hy⟩,_⟩ := out ∅ (by simpa) z
    exact ⟨_,hx,hy⟩
  · intro u v
    obtain ⟨J,c,all⟩ := paths (v-u)
    have sub : ↑(J.image (fun a => u+a)) ⊆ G.commonNeighbors u v := by
      intro b hb
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hb
      exact middle no u v x (all _ hx).1 (all _ hx).2
    have k := Set.ncard_le_ncard sub
    rwa [Set.ncard_coe_finset,card_image_of_injective _ (add_right_injective u),c] at k
  · intro F hf
    apply diameter no sym miss {x | x ∈ S ∧ x ∉ F ∧ -x ∉ F} (fun _ hx => hx.1)
    intro z
    obtain ⟨a,⟨ha,hb⟩,ga,gb⟩ := out F hf z
    exact ⟨a,⟨ha,ga⟩,hb,gb⟩

theorem circulants (c : ℝ) (hc : c < Real.sqrt 2 - 1) :
    ∃ D₀ : ℕ, ∀ m : ℕ, 0 < m → ∀ D ≥ m*D₀,
      ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
        c*(D : ℝ)^2 < (m : ℝ)*N ∧ 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ Guarantees N D m T := by
  have h : (1:ℝ) < Real.sqrt 2 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  obtain ⟨d,g⟩ := robust_root (max 0 c) (max_lt (by linarith) hc)
  refine ⟨d,fun m hm D hd => ?_⟩
  obtain ⟨n,hn,hs⟩ := g m hm D hd
  have pos : 0 < (m:ℝ)*n := lt_of_le_of_lt (mul_nonneg (le_max_left _ _) (sq_nonneg _)) hn
  have nz : NeZero n := ⟨by intro e;simp [e] at pos⟩
  obtain ⟨S,no,sy,cov⟩ := interpret hm hs
  exact ⟨n,nz,S,lt_of_le_of_lt (mul_le_mul_of_nonneg_right (le_max_right _ _) (sq_nonneg _)) hn,
    no,sy,cov⟩

#print axioms circulants
end Robust
