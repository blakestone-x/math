import Gray.Generate
namespace Gray
open Finset
def slice (G : Finset T) (i : P) := G.filter (H i)

theorem confined_generated {G : Finset T} (hG : G⊆members) {f : T} (hf : Generated G f) {i : P} (hi : H i f) :
    Generated (slice G i) f := by
  induction hf with
  | gen hm => exact Generated.gen (mem_filter.mpr ⟨hm,hi⟩)
  | product hf hg ih₁ ih₂ =>
    obtain ⟨h₁,h₂⟩ := H_mul_confined (generated_closed hG hf) (generated_closed hG hg) hi
    exact Generated.product (ih₁ h₁) (ih₂ h₂)

theorem commute_gen {G : Finset T} {a b : T} (hb : Generated G b)
    (h : ∀ x∈G,mul a x=mul x a) : mul a b=mul b a := by
  induction hb with
  | gen hm => exact h _ hm
  | product _ _ ih₁ ih₂ =>
    rw [←mul_assoc,ih₁,mul_assoc,ih₂,←mul_assoc]

theorem generated_commute {G : Finset T} (h : ∀ a∈G,∀ b∈G,mul a b=mul b a)
    {a b : T} (ha : Generated G a) (hb : Generated G b) : mul a b=mul b a := by
  apply commute_gen hb
  intro x hx
  symm
  apply commute_gen ha
  intro y hy
  exact h x hx y hy

theorem H_noncommute (i : P) (hi : i≠0) : ∃ a b : T,H i a ∧ H i b ∧ mul a b ≠ mul b a := by
  fin_cases i
  · exact (hi rfl).elim
  · exact ⟨gen 0,gen 1,by decide,by decide,by decide⟩
  · exact ⟨gen 2,gen 3,by decide,by decide,by decide⟩
  · exact ⟨gen 4,gen 5,by decide,by decide,by decide⟩

theorem slice_lower {G : Finset T} (hG : G⊆members) (hall : ∀ f : T,S f → Generated G f)
    (i : P) (hi : i≠0) : 2≤(slice G i).card := by
  by_contra! hn
  have hone : (slice G i).card≤1 := by omega
  obtain ⟨a,b,ha,hb,hnc⟩ := H_noncommute i hi
  have hga := confined_generated hG (hall a (Or.inl ⟨i,ha⟩)) ha
  have hgb := confined_generated hG (hall b (Or.inl ⟨i,hb⟩)) hb
  apply hnc
  apply generated_commute _ hga hgb
  intro x hx y hy
  have he := card_le_one.mp hone x hx y hy
  rw [he]

theorem slices_disjoint (G : Finset T) (i j : P) (hij : i≠j) :
    Disjoint (slice G i) (slice G j) := by
  rw [disjoint_left]
  intro x hx hy
  exact hij (H_unique (mem_filter.mp hx).2 (mem_filter.mp hy).2)

theorem slice_subset (G : Finset T) (i : P) : slice G i⊆G := filter_subset _ _

theorem rank_lower (G : Finset T) (hG : G⊆members) (hall : ∀ f : T,S f→Generated G f) :
    6≤G.card := by
  have h1 := slice_lower hG hall 1 (by decide)
  have h2 := slice_lower hG hall 2 (by decide)
  have h3 := slice_lower hG hall 3 (by decide)
  have h12 := slices_disjoint G 1 2 (by decide)
  have h13 := slices_disjoint G 1 3 (by decide)
  have h23 := slices_disjoint G 2 3 (by decide)
  have h123 : Disjoint (slice G 1∪slice G 2) (slice G 3) := disjoint_union_left.mpr ⟨h13,h23⟩
  have hu : (slice G 1∪slice G 2∪slice G 3)⊆G := union_subset (union_subset (slice_subset G 1) (slice_subset G 2)) (slice_subset G 3)
  have hc := card_le_card hu
  rw [card_union_of_disjoint h123,card_union_of_disjoint h12] at hc
  omega

def IsGenerator (G : Finset T) : Prop := G⊆members ∧ ∀ f : T,S f→Generated G f

theorem exact_rank_six : (∃ G : Finset T,IsGenerator G ∧ G.card=6) ∧
    (∀ G : Finset T,IsGenerator G→6≤G.card) := by
  exact ⟨⟨six,⟨six_subset,fun f h=>(six_generate f).mpr h⟩,six_card⟩,
    fun G h=>rank_lower G h.1 h.2⟩

theorem actual_exception :
    members.card=94 ∧ (members.filter fun f=>rank f=3).card=18 ∧
    (members.filter fun f=>rank f=2).card=72 ∧ (members.filter fun f=>rank f=1).card=4 ∧
    (∀ f g : T,S f→S g→S (mul f g)) ∧
    (∀ f : T,S f→∃ g : T,S g ∧ mul (mul f g) f=f) ∧
    (∀ f : T,f∈six→ rank f=3) ∧
    (∀ f : T,Generated six f↔S f) ∧
    (∀ G : Finset T,IsGenerator G→6≤G.card) ∧ six.card=6 := by
  exact ⟨members_card,members_rank_card.1,members_rank_card.2.1,members_rank_card.2.2,
    fun _ _=>S_mul,regular,six_rank_three,six_generate,exact_rank_six.2,six_card⟩

end Gray

#print axioms Gray.slice
#print axioms Gray.confined_generated
#print axioms Gray.commute_gen
#print axioms Gray.generated_commute
#print axioms Gray.H_noncommute
#print axioms Gray.slice_lower
#print axioms Gray.slices_disjoint
#print axioms Gray.slice_subset
#print axioms Gray.rank_lower
#print axioms Gray.IsGenerator
#print axioms Gray.exact_rank_six
#print axioms Gray.actual_exception
