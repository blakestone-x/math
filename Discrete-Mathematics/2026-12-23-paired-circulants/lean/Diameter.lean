import Join
import Survival
import Mathlib.Combinatorics.SimpleGraph.Circulant
import Mathlib.Combinatorics.SimpleGraph.Diam
import Mathlib.Tactic.IntervalCases

/-! Interpret the sumset as a graph. Use the padding lemma from Survival
and count ordered pairs (including a zero) to force diameter at least 3. -/
namespace Twin
open SimpleGraph Finset
open scoped ENat
set_option maxHeartbeats 1100000
variable {N D C : ℕ} {T : Finset (ZMod N)}

def ExactThree (n d : ℕ) : Prop :=
  ∃ (_ : NeZero n) (S : Finset (ZMod n)), 0 ∉ S ∧ (∀ a ∈ S, -a ∈ S) ∧ S.card=d ∧
    (circulantGraph (S : Set (ZMod n))).IsRegularOfDegree d ∧
    (circulantGraph (S : Set (ZMod n))).ediam = 3

private theorem adjacent (no : 0 ∉ T) (sym : ∀ a ∈ T, -a ∈ T)
    (u v : ZMod N) : (circulantGraph (T : Set (ZMod N))).Adj u v ↔ v-u ∈ T := by
  rw [circulantGraph_adj]
  constructor
  · rintro ⟨_,g|g⟩
    · simpa only [neg_sub] using sym _ g
    · exact g
  · intro a
    exact ⟨fun e => no (by rwa [e,sub_self] at a),.inr a⟩

private theorem two_steps [NeZero N] (no : 0 ∉ T) (sym : ∀ a ∈ T, -a ∈ T)
    (g : (circulantGraph (T : Set (ZMod N))).ediam < 3) : N ≤ (T.card+1)^2 := by
  let G := circulantGraph (T : Set (ZMod N))
  let A := insert 0 T
  let f (p : ZMod N × ZMod N) := p.1+p.2
  have sub : (univ : Finset (ZMod N)) ⊆ (A ×ˢ A).image f := by
    intro z _
    have e : G.edist 0 z < 3 := edist_le_ediam.trans_lt g
    have nt : G.edist 0 z ≠ ⊤ := ne_of_lt (lt_trans e (by exact_mod_cast (ENat.natCast_lt_top 3)))
    have l : (G.edist 0 z).toNat < 3 := by
      have h : ((G.edist 0 z).toNat : ℕ∞) < 3 := by rwa [ENat.natCast_toNat nt]
      exact_mod_cast h
    have cases : G.edist 0 z = 0 ∨ G.edist 0 z = 1 ∨ G.edist 0 z = 2 := by
      rw [← ENat.natCast_toNat nt]
      interval_cases t : (G.edist 0 z).toNat <;> simp
    have m : (0 : ZMod N) ∈ A := mem_insert_self _ _
    rcases cases with a|a|a
    · exact mem_image.mpr ⟨(0,0),mem_product.mpr ⟨m,m⟩,(zero_add _).trans
        (edist_eq_zero_iff.mp a)⟩
    · have u := (adjacent no sym _ _).mp (edist_eq_one_iff_adj.mp a)
      rw [sub_zero] at u
      exact mem_image.mpr ⟨(0,z),mem_product.mpr ⟨m,mem_insert_of_mem u⟩,zero_add _⟩
    obtain ⟨x,hx⟩ := (edist_eq_two_iff.mp a).2.2
    obtain ⟨b,d⟩ := (mem_commonNeighbors _).mp hx
    have ux := (adjacent no sym _ _).mp b
    rw [sub_zero] at ux
    have uy := (adjacent no sym _ _).mp d.symm
    exact mem_image.mpr ⟨(x,z-x),mem_product.mpr ⟨mem_insert_of_mem ux,
      mem_insert_of_mem uy⟩,add_sub_cancel _ _⟩
  simpa only [card_univ,ZMod.card,card_product,A,card_insert_of_notMem no,sq]
    using (card_le_card sub).trans card_image_le

theorem exact_graph (h : Three (ZMod N) C) (hn : N%2=0) (hc : C+1 < D)
    (big : (D+1)^2 < N) : ExactThree N D := by
  have hd : D+1 < N := by nlinarith
  let : NeZero N := ⟨by omega⟩
  obtain ⟨A,c,s,f,t⟩ := h
  obtain ⟨S,sub,no,sym,card⟩ := Robust.pad D hd hn A s f (by omega)
  let G := circulantGraph (S : Set (ZMod N))
  refine ⟨inferInstance,S,no,sym,card,?_,le_antisymm ?_ ?_⟩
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
  · apply ediam_le_of_edist_le
    intro u v
    obtain ⟨x,hx,y,hy,z,hz,h⟩ := t (v-u)
    have a : G.Adj u (u+x) := (adjacent no sym _ _).mpr (by
      rw [add_sub_cancel_left];exact sub hx)
    have b : G.Adj (u+x) (u+x+y) := (adjacent no sym _ _).mpr (by
      rw [add_sub_cancel_left];exact sub hy)
    have d : G.Adj (u+x+y) v := (adjacent no sym _ _).mpr (by
      rw [show v-(u+x+y)=z by rw [← sub_sub,← sub_sub,← h];abel]
      exact sub hz)
    apply (G.edist_triangle (v:=u+x)).trans
    apply (add_le_add le_rfl (G.edist_triangle (v:=u+x+y))).trans
    rw [edist_eq_one_iff_adj.mpr a,edist_eq_one_iff_adj.mpr b,edist_eq_one_iff_adj.mpr d]
    norm_num
  · exact le_of_not_gt (fun he => big.not_ge (card ▸ two_steps no sym he))

#print axioms exact_graph
end Twin
