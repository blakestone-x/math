import Upper
import Mathlib.Combinatorics.SimpleGraph.Operations
namespace DomCrit
open Finset SimpleGraph Kind

def addEdge {W:Type*} (G:SimpleGraph W) (u v:W):SimpleGraph W:=G ⊔ SimpleGraph.edge u v
theorem le_addEdge {W:Type*} (G:SimpleGraph W) (u v:W):G≤addEdge G u v:=le_sup_left
theorem add_adj {W:Type*} (G:SimpleGraph W) {u v:W} (hne:u≠v):(addEdge G u v).Adj u v:=by
  exact Or.inr ((SimpleGraph.edge_adj _ _ _ _).2 ⟨Or.inl ⟨rfl,rfl⟩,hne⟩)

def regular {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)):Finset (V r):=
  T.image (fun i=>(i,endpoint (s i))) ∪ T.image (fun i=>(i,arm (s i))) ∪ mids T

theorem reg_end {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {i:Fin r} (hi:i∈T):
    (i,endpoint (s i))∈regular s T:=by
  apply mem_union_left
  apply mem_union_left
  exact mem_image.mpr ⟨i,hi,rfl⟩

theorem reg_arm {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {i:Fin r} (hi:i∈T):
    (i,arm (s i))∈regular s T:=by
  apply mem_union_left
  apply mem_union_right
  exact mem_image.mpr ⟨i,hi,rfl⟩

theorem reg_mid {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {i:Fin r} (hi:i∈T):
    (i,x)∈regular s T:=by
  apply mem_union_right
  exact mem_image.mpr ⟨i,hi,rfl⟩

theorem reg_cases {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {v:V r} (h:v∈regular s T):
    (∃ i∈T,v=(i,endpoint (s i)))∨(∃ i∈T,v=(i,arm (s i)))∨(∃ i∈T,v=(i,x)):=by
  rcases mem_union.mp h with h|h
  · rcases mem_union.mp h with h|h
    · obtain ⟨i,hi,hv⟩:=mem_image.mp h
      exact Or.inl ⟨i,hi,hv.symm⟩
    · obtain ⟨i,hi,hv⟩:=mem_image.mp h
      exact Or.inr (Or.inl ⟨i,hi,hv.symm⟩)
  · obtain ⟨i,hi,hv⟩:=mem_image.mp h
    exact Or.inr (Or.inr ⟨i,hi,hv.symm⟩)

theorem reg_card_le {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)):
    (regular s T).card≤3*T.card:=by
  unfold regular mids
  exact (card_union_le _ _).trans (by
    have h1:=card_union_le (T.image (fun i=>(i,endpoint (s i)))) (T.image (fun i=>(i,arm (s i))))
    have h2: (T.image (fun i=>(i,endpoint (s i)))).card≤T.card:=card_image_le
    have h3: (T.image (fun i=>(i,arm (s i)))).card≤T.card:=card_image_le
    have h4: (T.image (fun i=>(i,x))).card≤T.card:=card_image_le
    omega)

theorem reg_dominates {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {i:Fin r} (hi:i∈T) (k:Kind)
    {H:SimpleGraph (V r)} (hbase:base r≤H):
    (i,k)∈regular s T∨∃ v∈regular s T,H.Adj (i,k) v:=by
  rcases kind_cases (s i) k with rfl|rfl|rfl|rfl|rfl
  · exact Or.inl (reg_end s T hi)
  · refine Or.inr ⟨(i,endpoint (s i)),reg_end s T hi,hbase (base_clique (C_endpoint _) (C_endpoint _) ?_)⟩
    intro he; exact endpoint_flip_ne _ (congrArg Prod.snd he)
  · exact Or.inl (reg_arm s T hi)
  · exact Or.inr ⟨(i,x),reg_mid s T hi,hbase (base_arm_x i _)⟩
  · exact Or.inl (reg_mid s T hi)

theorem reg_reach {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {i0:Fin r} (hi0:i0∈T)
    {H:SimpleGraph (V r)} (hbase:base r≤H) {D:Finset (V r)} (hsub:regular s T⊆D)
    (v:V r) (hv:v∈regular s T):
    (H.induce (D:Set (V r))).Reachable
      ⟨(i0,endpoint (s i0)),hsub (reg_end s T hi0)⟩ ⟨v,hsub hv⟩:=by
  have reachEnd (i:Fin r) (hi:i∈T):
      (H.induce (D:Set (V r))).Reachable ⟨(i0,endpoint (s i0)),hsub (reg_end s T hi0)⟩
        ⟨(i,endpoint (s i)),hsub (reg_end s T hi)⟩:=by
    by_cases h:i0=i
    · subst i; exact Reachable.rfl
    · exact induced_adj_reach _ _ (hbase (base_clique (C_endpoint _) (C_endpoint _) (by intro he; exact h (congrArg Prod.fst he))))
  have reachArm (i:Fin r) (hi:i∈T):
      (H.induce (D:Set (V r))).Reachable ⟨(i0,endpoint (s i0)),hsub (reg_end s T hi0)⟩
        ⟨(i,arm (s i)),hsub (reg_arm s T hi)⟩ :=
    (reachEnd i hi).trans (induced_adj_reach _ _ (hbase (base_end_arm i (s i))))
  rcases reg_cases s T hv with ⟨i,hi,rfl⟩|⟨i,hi,rfl⟩|⟨i,hi,rfl⟩
  · exact reachEnd i hi
  · exact reachArm i hi
  · exact (reachArm i hi).trans (induced_adj_reach _ _ (hbase (base_arm_x i (s i))))

theorem choose_orientation (k:Kind):∃ s:Bool,k=endpoint s∨k=arm s∨k=x:=by
  cases k
  · exact ⟨false,Or.inl rfl⟩
  · exact ⟨true,Or.inl rfl⟩
  · exact ⟨false,Or.inr (Or.inl rfl)⟩
  · exact ⟨true,Or.inr (Or.inl rfl)⟩
  · exact ⟨false,Or.inr (Or.inr rfl)⟩

theorem reg_allows_kind {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {i:Fin r} (hi:i∈T) {k:Kind}
    (hk:k=endpoint (s i)∨k=arm (s i)∨k=x):(i,k)∈regular s T:=by
  rcases hk with rfl|rfl|rfl
  · exact reg_end s T hi
  · exact reg_arm s T hi
  · exact reg_mid s T hi

end DomCrit

#print axioms DomCrit.le_addEdge
#print axioms DomCrit.add_adj
#print axioms DomCrit.reg_end
#print axioms DomCrit.reg_arm
#print axioms DomCrit.reg_mid
#print axioms DomCrit.reg_cases
#print axioms DomCrit.reg_card_le
#print axioms DomCrit.reg_dominates
#print axioms DomCrit.reg_reach
#print axioms DomCrit.choose_orientation
#print axioms DomCrit.reg_allows_kind
