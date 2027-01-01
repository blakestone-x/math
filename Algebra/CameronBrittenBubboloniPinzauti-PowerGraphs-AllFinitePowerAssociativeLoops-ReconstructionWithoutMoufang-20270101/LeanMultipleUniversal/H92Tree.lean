import H92Universal
import Mathlib.Logic.Relation
namespace CameronH92
open Finset Relation
variable {V:Type*} [Fintype V] [DecidableEq V] (P:CyclicIncidence V)
def Nodes:Finset (Finset V):=univ.image P.C
def NodeDepth (p:ℕ) (A:Finset V):ℕ:=A.card.factorization p
def NodeWeight (A:Finset V):ℕ:=((univ:Finset V).filter (fun x=>P.C x=A)).card
theorem node_mem (A:Finset V):A∈Nodes P↔∃ x:V,P.C x=A := by simp [Nodes]
theorem actual_node_weight {p:ℕ} (hp:Primary P p) {A:Finset V} (hA:A∈Nodes P):
    NodeWeight P A=Nat.totient (p^(NodeDepth p A)) := by
  obtain ⟨x,rfl⟩:=(node_mem P A).mp hA
  change (GClass P x).card=Nat.totient (p^(Depth P p x))
  rw [gclass_card,←primary_depth_order P hp]
def Parent (p:ℕ) (A B:Finset V):Prop:=
  A∈Nodes P∧B∈Nodes P∧A⊆B∧NodeDepth p B=NodeDepth p A+1
theorem primary_unique_parent {p:ℕ} (hp:Primary P p) {B:Finset V}
    (hB:B∈Nodes P) (hn:B≠{P.e}):
    ∃! A:Finset V,Parent P p A B := by
  obtain ⟨x,rfl⟩:=(node_mem P B).mp hB
  have hxd:0<Depth P p x:=by
    by_contra! h
    have h0:Depth P p x=0:=by omega
    have he: x=P.e:=(primary_depth_zero_iff P hp x).mp h0
    exact hn (by rw [he,P.identity_singleton])
  obtain ⟨A,hA,hu⟩:=primary_unique_subobject_at_depth P hp x (r:=Depth P p x-1) (by omega)
  obtain ⟨⟨y,hy,rfl⟩,hycard⟩:=hA
  have hydep:Depth P p y=Depth P p x-1:=by
    change ord P y=p^(Depth P p x-1) at hycard
    rw [primary_depth_order P hp y] at hycard
    exact (pow_right_injective₀ hp.1.pos hp.1.ne_one) hycard
  refine ⟨P.C y,⟨(node_mem P _).mpr ⟨y,rfl⟩,(node_mem P _).mpr ⟨x,rfl⟩,
    (P.mem_iff_subset x y).mp hy,by change Depth P p x=Depth P p y+1;omega⟩,?_⟩
  intro A' hA'
  obtain ⟨z,rfl⟩:=(node_mem P _).mp hA'.1
  have hz:z∈P.C x:=(P.mem_iff_subset x z).mpr hA'.2.2.1
  have hzd:Depth P p x=Depth P p z+1:=hA'.2.2.2
  apply hu
  exact ⟨⟨z,hz,rfl⟩,by change ord P z=_;rw [primary_depth_order P hp z,show Depth P p x-1=Depth P p z by omega]⟩
noncomputable def UniversalVertices:Finset V:=open Classical in univ.filter (Universal P)
theorem primary_universal_path {p:ℕ} (hp:Primary P p):
    ∃ hi:V,Universal P hi∧UniversalVertices P=P.C hi∧
      (UniversalVertices P).card=p^(Depth P p hi) := by
  classical
  obtain ⟨hi,hhi,hmax⟩:=Finset.exists_max_image (UniversalVertices P) (ord P)
    ⟨P.e,by simp [UniversalVertices,identity_universal P]⟩
  have hh:Universal P hi:=by simpa [UniversalVertices] using hhi
  have he:UniversalVertices P=P.C hi:=by
    ext y
    simp only [UniversalVertices,mem_filter,mem_univ,true_and]
    constructor
    · intro hy
      have hle:=hmax y (by simp [UniversalVertices,hy])
      exact (subset_of_adj_order P (adj_sym P (hh y)) hle) (P.self_mem y)
    · intro hy
      exact fun z=>primepow_neighborhood_nested P hp.1 (primary_depth_order P hp hi) ((P.mem_iff_subset hi y).mp hy) z (hh z)
  exact ⟨hi,hh,he,by rw [he,←ord,primary_depth_order P hp hi]⟩
def StrictDesc (parent x:V):Prop:=P.C parent⊆P.C x∧P.C parent≠P.C x
def FirstChild (p:ℕ) (parent child:V):Prop:=
  P.C parent⊆P.C child∧Depth P p child=Depth P p parent+1
def Branch (child x:V):Prop:=P.C child⊆P.C x
theorem strict_desc_depth {p:ℕ} (hp:Primary P p) {parent x:V} (h:StrictDesc P parent x):
    Depth P p parent<Depth P p x := by
  have hm:=primary_depth_mono P hp h.1
  by_contra! H
  have he:Depth P p parent=Depth P p x:=by omega
  have H':ord P parent=ord P x:=by rw [primary_depth_order P hp parent,primary_depth_order P hp x,he]
  exact h.2 (Finset.eq_of_subset_of_card_le h.1 H'.ge)
theorem first_child_exists {p:ℕ} (hp:Primary P p) {parent x:V} (h:StrictDesc P parent x):
    ∃ child:V,FirstChild P p parent child∧Branch P child x := by
  have hd:Depth P p parent+1≤Depth P p x:=strict_desc_depth P hp h
  have hdvd:p^(Depth P p parent+1)∣ord P x:=by rw [primary_depth_order P hp x];exact pow_dvd_pow p hd
  obtain ⟨child,hchild,hcard⟩:=P.divisor_realized x _ (pow_pos hp.1.pos _) hdvd
  change ord P child=p^(Depth P p parent+1) at hcard
  rw [primary_depth_order P hp child] at hcard
  have he:=pow_right_injective₀ hp.1.pos hp.1.ne_one hcard
  refine ⟨child,⟨?_,he⟩,(P.mem_iff_subset x child).mp hchild⟩
  exact (primary_ancestor P hp ((P.mem_iff_subset x parent).mpr h.1) hchild).mpr (by omega)
theorem first_children_unique_inside {p:ℕ} (hp:Primary P p) {parent a b x:V}
    (ha:FirstChild P p parent a) (hb:FirstChild P p parent b)
    (hax:Branch P a x) (hbx:Branch P b x):P.C a=P.C b := by
  apply P.unique_order_inside x a b ((P.mem_iff_subset x a).mpr hax) ((P.mem_iff_subset x b).mpr hbx)
  change ord P a=ord P b
  rw [primary_depth_order P hp a,primary_depth_order P hp b,ha.2,hb.2]
theorem branch_is_strict_desc {p:ℕ} (hp:Primary P p) {parent child x:V}
    (hc:FirstChild P p parent child) (h:Branch P child x):StrictDesc P parent x := by
  refine ⟨hc.1.trans h,?_⟩
  intro he
  have H:=primary_depth_mono P hp (show P.C child⊆P.C parent by rw [he];exact h)
  have Hc:=hc.2
  omega
theorem branch_closed {p:ℕ} (hp:Primary P p) {parent child x y:V}
    (hc:FirstChild P p parent child) (hx:Branch P child x) (hy:StrictDesc P parent y)
    (ha:Adj P x y):Branch P child y := by
  rcases ha with h|h
  · exact hx.trans h
  · exact (primary_ancestor P hp ((P.mem_iff_subset x child).mpr hx) ((P.mem_iff_subset x y).mpr h)).mpr
      (hc.2 ▸ strict_desc_depth P hp hy)
def ResidualEdge (parent x y:V):Prop:=StrictDesc P parent x∧StrictDesc P parent y∧Adj P x y
def ResidualReach (parent x y:V):Prop:=ReflTransGen (ResidualEdge P parent) x y
theorem residual_reach_same_branch {p:ℕ} (hp:Primary P p) {parent child x y:V}
    (hc:FirstChild P p parent child) (hx:Branch P child x):
    ResidualReach P parent x y↔Branch P child y := by
  constructor
  · intro h
    induction h with
    | refl=>exact hx
    | tail _ e ih=>exact branch_closed P hp hc ih e.2.1 e.2.2
  · intro hy
    have hchild:Branch P child child:=fun _ h=>h
    have hxc:ResidualEdge P parent x child:=⟨branch_is_strict_desc P hp hc hx,
      branch_is_strict_desc P hp hc hchild,Or.inr hx⟩
    have hcy:ResidualEdge P parent child y:=⟨branch_is_strict_desc P hp hc hchild,
      branch_is_strict_desc P hp hc hy,Or.inl hy⟩
    exact (ReflTransGen.single hxc).tail hcy
end CameronH92

#print axioms CameronH92.Nodes
#print axioms CameronH92.NodeDepth
#print axioms CameronH92.NodeWeight
#print axioms CameronH92.node_mem
#print axioms CameronH92.actual_node_weight
#print axioms CameronH92.Parent
#print axioms CameronH92.primary_unique_parent
#print axioms CameronH92.UniversalVertices
#print axioms CameronH92.primary_universal_path
#print axioms CameronH92.StrictDesc
#print axioms CameronH92.FirstChild
#print axioms CameronH92.Branch
#print axioms CameronH92.strict_desc_depth
#print axioms CameronH92.first_child_exists
#print axioms CameronH92.first_children_unique_inside
#print axioms CameronH92.branch_is_strict_desc
#print axioms CameronH92.branch_closed
#print axioms CameronH92.ResidualEdge
#print axioms CameronH92.ResidualReach
#print axioms CameronH92.residual_reach_same_branch
