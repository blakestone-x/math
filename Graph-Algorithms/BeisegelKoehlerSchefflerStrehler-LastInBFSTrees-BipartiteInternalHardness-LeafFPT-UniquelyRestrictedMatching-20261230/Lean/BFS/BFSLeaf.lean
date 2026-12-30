import BFSLast
namespace BFSLeaf
open BFSLast
set_option maxHeartbeats 0
structure Layers where
  L : Nat→Type
  finite : ∀ i,Fintype (L i)
  edge : ∀ i,L i→L (i+1)→Prop
  neighbor : ∀ i b,∃ a,edge i a b
instance (G : Layers) (i : Nat) : Fintype (G.L i) := G.finite i
abbrev Order (G : Layers) (i : Nat) := G.L i ≃ Fin (Fintype.card (G.L i))
open Classical in
noncomputable instance (G : Layers) (i : Nat) : Fintype (Order G i) := Equiv.instFintype
noncomputable def first (G : Layers) (i : Nat) (o : Order G i) : G.L (i+1)→G.L i :=
  Classical.choose (first_exists (G.edge i) (fun a=>(o a).val) (G.neighbor i))
noncomputable def last (G : Layers) (i : Nat) (o : Order G i) : G.L (i+1)→G.L i :=
  Classical.choose (latest_exists (G.edge i) (fun a=>(o a).val) (G.neighbor i))
theorem first_spec (G : Layers) (i : Nat) (o : Order G i) : First (G.edge i) (fun a=>(o a).val) (first G i o) :=
  Classical.choose_spec (first_exists (G.edge i) (fun a=>(o a).val) (G.neighbor i))
theorem last_spec (G : Layers) (i : Nat) (o : Order G i) : Latest (G.edge i) (fun a=>(o a).val) (last G i o) :=
  Classical.choose_spec (latest_exists (G.edge i) (fun a=>(o a).val) (G.neighbor i))
noncomputable def firstRank (G : Layers) (i : Nat) (o : Order G i) (b : G.L (i+1)) : Nat := (o (first G i o b)).val
def Compatible (G : Layers) (i : Nat) (o : Order G i) (o' : Order G (i+1)) : Prop :=
  ∀ b c,o' b<o' c→ firstRank G i o b≤firstRank G i o c
def BatchOrder (G : Layers) (i : Nat) (o : Order G i) (tie out : Order G (i+1)) : Prop :=
  ∀ b c,out b<out c↔firstRank G i o b<firstRank G i o c∨
    (firstRank G i o b=firstRank G i o c∧tie b<tie c)
theorem fifo_exact (G : Layers) (i : Nat) (o : Order G i) (out : Order G (i+1)) :
    Compatible G i o out↔∃ tie : Order G (i+1),BatchOrder G i o tie out := by
  constructor
  · intro h
    refine ⟨out,?_⟩
    intro b c
    constructor
    · intro hlt
      rcases lt_or_eq_of_le (h b c hlt) with he|he
      · exact Or.inl he
      · exact Or.inr ⟨he,hlt⟩
    · rintro (he|⟨_,he⟩)
      · by_contra hn
        rcases lt_or_eq_of_le (le_of_not_gt hn) with hrev|heq
        · exact (not_le_of_gt he) (h c b hrev)
        · exact (lt_irrefl _) ((out.injective heq) ▸ he)
      · exact he
  · rintro ⟨tie,h⟩ b c hlt
    rcases (h b c).mp hlt with he|⟨he,_⟩
    · exact he.le
    · exact he.le
theorem batch_order_exists (G : Layers) (i : Nat) (o : Order G i) (tie : Order G (i+1)) :
    ∃ out : Order G (i+1),BatchOrder G i o tie out := by
  classical
  let f (b : G.L (i+1)) : Lex (Nat×Fin (Fintype.card (G.L (i+1)))) := toLex (firstRank G i o b,tie b)
  have hf : Function.Injective f := by
    intro b c he
    apply tie.injective
    exact congrArg (fun x=>(ofLex x).2) he
  letI : LinearOrder (G.L (i+1)) := LinearOrder.lift' f hf
  let e := (Finset.univ : Finset (G.L (i+1))).orderIsoOfFin rfl
  let v : G.L (i+1) ≃ ↥(Finset.univ : Finset (G.L (i+1))) :=
    { toFun := fun x=>⟨x,Finset.mem_univ _⟩,invFun:=Subtype.val,left_inv:=fun _=>rfl,right_inv:=fun _=>rfl }
  let out : Order G (i+1) := v.trans e.symm.toEquiv
  refine ⟨out,?_⟩
  intro b c
  have he : out b<out c↔f b<f c := by
    change e.symm (v b)<e.symm (v c)↔v b<v c
    exact e.symm.lt_iff_lt
  rw [he]
  exact Prod.Lex.toLex_lt_toLex
theorem compatible_exists (G : Layers) (i : Nat) (o : Order G i) : ∃ o',Compatible G i o o' := by
  obtain ⟨out,hout⟩ := batch_order_exists G i o (Fintype.equivFin _)
  exact ⟨out,(fifo_exact G i o out).mpr ⟨Fintype.equivFin _,hout⟩⟩
noncomputable def leafScore (G : Layers) (i : Nat) (o : Order G i) : Nat :=
  Fintype.card (G.L i)-(parentSet (last G i o)).card
open Classical in
noncomputable def leafSet (G : Layers) (i : Nat) (o : Order G i) : Finset (G.L i) :=
  Finset.univ.filter (fun a=>∀ b,last G i o b≠a)
theorem leaf_count_exact (G : Layers) (i : Nat) (o : Order G i) :
    (leafSet G i o).card=leafScore G i o := by
  classical
  have he : leafSet G i o=Finset.univ\parentSet (last G i o) := by
    ext a
    simp [leafSet,parentSet]
  rw [he,Finset.card_sdiff_of_subset (Finset.subset_univ _)]
  simp [leafScore]
theorem layer_leaf_bound (G : Layers) (i : Nat) (o : Order G i) :
    Fintype.card (G.L i)≤leafScore G i o+Fintype.card (G.L (i+1)) := by
  classical
  have h1 : (parentSet (last G i o)).card≤Fintype.card (G.L i) := by
    simpa using Finset.card_le_card (Finset.subset_univ (parentSet (last G i o)))
  have h2 : (parentSet (last G i o)).card≤Fintype.card (G.L (i+1)) := by
    simpa [parentSet] using (Finset.card_image_le (s:=(Finset.univ:Finset (G.L (i+1)))) (f:=last G i o))
  unfold leafScore
  omega
inductive Schedule (G : Layers) : (i n : Nat)→Order G i→Type
| done (i : Nat) (o : Order G i) : Schedule G i 0 o
| step {i n : Nat} {o : Order G i} {o' : Order G (i+1)} (h : Compatible G i o o')
    (tail : Schedule G (i+1) n o') : Schedule G i (n+1) o
noncomputable def score {G : Layers} {i n : Nat} {o : Order G i} : Schedule G i n o→Nat
| .done i _=>Fintype.card (G.L i)
| .step (o:=o) _ tail=>leafScore G i o+score tail
theorem score_ge_layer {G : Layers} {i n : Nat} {o : Order G i} (S : Schedule G i n o) :
    Fintype.card (G.L i)≤score S := by
  induction S with
  | done=>exact le_rfl
  | @step i n o o' hc tail ih =>
    exact (layer_leaf_bound G i o).trans (Nat.add_le_add_left ih _)
open Classical in
noncomputable def choices (G : Layers) (i : Nat) (o : Order G i) : Finset (Order G (i+1)) :=
  Finset.univ.filter (Compatible G i o)
theorem choices_nonempty (G : Layers) (i : Nat) (o : Order G i) : (choices G i o).Nonempty := by
  classical
  obtain ⟨o',h⟩ := compatible_exists G i o
  exact ⟨o',Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩⟩
noncomputable def best (G : Layers) (i n : Nat) (o : Order G i) : Nat :=
  match n with
  | 0=>Fintype.card (G.L i)
  | n+1=>leafScore G i o+(choices G i o).sup (best G (i+1) n)
theorem score_le_best {G : Layers} {i n : Nat} {o : Order G i} (S : Schedule G i n o) :
    score S≤best G i n o := by
  classical
  induction S with
  | done=>exact le_rfl
  | @step i n o o' hc tail ih =>
    have hm : o'∈choices G i o := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hc⟩
    have hb : best G (i+1) n o'≤(choices G i o).sup (best G (i+1) n) := Finset.le_sup hm
    exact Nat.add_le_add_left (ih.trans hb) _
theorem best_attained (G : Layers) (n i : Nat) (o : Order G i) :
    ∃ S : Schedule G i n o,score S=best G i n o := by
  classical
  induction n generalizing i with
  | zero=>exact ⟨Schedule.done i o,rfl⟩
  | succ n ih=>
    obtain ⟨o',ho',he⟩ := Finset.exists_mem_eq_sup (choices G i o) (choices_nonempty G i o) (best G (i+1) n)
    obtain ⟨tail,ht⟩ := ih (i+1) o'
    let S := Schedule.step (Finset.mem_filter.mp ho').2 tail
    refine ⟨S,?_⟩
    change leafScore G i o+score tail=leafScore G i o+(choices G i o).sup (best G (i+1) n)
    rw [ht,he]
theorem dp_exact (G : Layers) (i n : Nat) (o : Order G i) (k : Nat) :
    (∃ S : Schedule G i n o,k≤score S)↔k≤best G i n o := by
  constructor
  · rintro ⟨S,h⟩; exact h.trans (score_le_best S)
  · intro h
    obtain ⟨S,hS⟩ := best_attained G n i o
    exact ⟨S,hS.symm ▸ h⟩
theorem state_count (G : Layers) (i : Nat) : Fintype.card (Order G i)=(Fintype.card (G.L i)).factorial := by
  classical
  exact Fintype.card_equiv (Fintype.equivFin (G.L i))
theorem score_ge_any_layer {G : Layers} {i n : Nat} {o : Order G i} (S : Schedule G i n o)
    (j : Nat) (hj : j≤n) : Fintype.card (G.L (i+j))≤score S := by
  induction S generalizing j with
  | done i o =>
    have he:j=0 := by omega
    subst j
    simp [score]
  | @step i n o o' hc tail ih =>
    cases j with
    | zero=>simpa using score_ge_layer (Schedule.step hc tail)
    | succ j =>
      have h : j≤n := by omega
      have h' := ih j h
      rw [show i+(j+1)=i+1+j by omega]
      change Fintype.card (G.L (i+1+j))≤leafScore G i o+score tail
      omega
theorem root_no_leaf (G : Layers) (i : Nat) (o : Order G i) (h1 : Fintype.card (G.L i)=1)
    (h2 : Nonempty (G.L (i+1))) : leafScore G i o=0 := by
  classical
  let b : G.L (i+1) := Classical.choice h2
  have hp : last G i o b∈parentSet (last G i o) := Finset.mem_image.mpr ⟨b,Finset.mem_univ _,rfl⟩
  have hcard : 0<(parentSet (last G i o)).card := Finset.card_pos.mpr ⟨last G i o b,hp⟩
  unfold leafScore
  omega
theorem width_shortcut (G : Layers) (i n : Nat) (o : Order G i) (j k : Nat)
    (hj : j≤n) (hk : k≤Fintype.card (G.L (i+j))) : k≤best G i n o := by
  obtain ⟨S,hS⟩ := best_attained G n i o
  rw [←hS]
  exact hk.trans (score_ge_any_layer S j hj)
theorem small_layer_state_bound (G : Layers) (i k : Nat) (hi : Fintype.card (G.L i)<k) :
    Fintype.card (Order G i)≤(k-1).factorial := by
  rw [state_count]
  exact Nat.factorial_le (by omega)
theorem pair_state_bound (G : Layers) (i k : Nat)
    (hi : Fintype.card (G.L i)<k) (hj : Fintype.card (G.L (i+1))<k) :
    Fintype.card (Order G i)*Fintype.card (Order G (i+1))≤((k-1).factorial)^2 := by
  rw [pow_two]
  exact Nat.mul_le_mul (small_layer_state_bound G i k hi) (small_layer_state_bound G (i+1) k hj)
end BFSLeaf

#print axioms BFSLeaf.first_spec
#print axioms BFSLeaf.last_spec
#print axioms BFSLeaf.fifo_exact
#print axioms BFSLeaf.batch_order_exists
#print axioms BFSLeaf.compatible_exists
#print axioms BFSLeaf.leaf_count_exact
#print axioms BFSLeaf.layer_leaf_bound
#print axioms BFSLeaf.score_ge_layer
#print axioms BFSLeaf.choices_nonempty
#print axioms BFSLeaf.score_le_best
#print axioms BFSLeaf.best_attained
#print axioms BFSLeaf.dp_exact
#print axioms BFSLeaf.state_count
#print axioms BFSLeaf.score_ge_any_layer
#print axioms BFSLeaf.root_no_leaf
#print axioms BFSLeaf.width_shortcut
#print axioms BFSLeaf.small_layer_state_bound
#print axioms BFSLeaf.pair_state_bound
