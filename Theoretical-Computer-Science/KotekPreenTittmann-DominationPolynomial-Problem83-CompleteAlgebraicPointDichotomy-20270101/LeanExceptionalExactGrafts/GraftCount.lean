import GraftFactor
namespace Domination
open scoped BigOperators
attribute [local instance] Classical.propDecidable
variable {α κ W:Type*} [Fintype α] [DecidableEq α] [Fintype κ] [DecidableEq κ]
  [Fintype W] [DecidableEq W]
variable {R:Type*} [CommRing R]

noncomputable def covered (G:SimpleGraph α) (s:Selection α):Finset α:=by
  classical
  exact Finset.univ.filter (domAt G s)

noncomputable def U (G:SimpleGraph α) (s:Selection α):ℕ:=Fintype.card α-(covered G s).card

omit [DecidableEq α] in
theorem selected_subset_covered (G:SimpleGraph α) (s:Selection α):
    selected s⊆covered G s:=by
  classical
  intro i hi
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Or.inl (Finset.mem_filter.mp hi).2⟩

theorem covered_diff (G:SimpleGraph α) (s:Selection α):
    (Finset.univ.filter fun i=>s i≠true ∧ domAt G s i)=covered G s\selected s:=by
  classical
  ext i
  simp [covered,selected,and_comm]

theorem uncovered_filter (G:SimpleGraph α) (s:Selection α):
    (Finset.univ.filter fun i=>¬domAt G s i)=Finset.univ\covered G s:=by
  classical
  ext i
  simp [covered]

theorem factor_product (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R)
    (s:Selection α) (k:ℕ):
    (∏i,factor G H r x s i k)=
    x^(selected s).card*(A H r x^k)^(selected s).card*
      (B H x^k)^((covered G s).card-(selected s).card)*
      (B H x^k-C H r x^k)^(U G s):=by
  classical
  have HH(i:α):factor G H r x s i k=
    (if s i=true then x*A H r x^k else 1)*
      (if s i≠true ∧ domAt G s i then B H x^k else 1)*
      (if ¬domAt G s i then B H x^k-C H r x^k else 1):=by
    by_cases hs:s i=true
    · have hd:domAt G s i:=Or.inl hs
      simp [factor,hs,hd]
    · by_cases hd:domAt G s i <;> simp [factor,hs,hd]
  simp_rw [HH,Finset.prod_mul_distrib,Finset.prod_ite,Finset.prod_const,one_pow,mul_one]
  rw [mul_pow,covered_diff G s,uncovered_filter G s,Finset.card_sdiff_of_subset (selected_subset_covered G s),Finset.card_sdiff_of_subset (Finset.subset_univ (covered G s)),Finset.card_univ]
  rfl

theorem D_graft (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop) (x:R):
    D (graft (κ:=κ) G H r) x=∑s:Selection α,
      x^(selected s).card*(A H r x^Fintype.card κ)^(selected s).card*
      (B H x^Fintype.card κ)^((covered G s).card-(selected s).card)*
      (B H x^Fintype.card κ-C H r x^Fintype.card κ)^(U G s):=by
  rw [D_graft_product]
  exact Finset.sum_congr rfl (fun s _=>factor_product G H r x s (Fintype.card κ))

theorem uncovered_card (G:SimpleGraph α) (s:Selection α) (d:DecidablePred fun i=>¬domAt G s i):
    (@Finset.filter α (fun i=>¬domAt G s i) d Finset.univ).card=U G s:=by
  classical
  have H:@Finset.filter α (fun i=>¬domAt G s i) d Finset.univ=Finset.univ\covered G s:=by
    ext i
    simp [covered]
  rw [H,Finset.card_sdiff_of_subset (Finset.subset_univ (covered G s)),Finset.card_univ]
  rfl

end Domination
#print axioms Domination.selected_subset_covered
#print axioms Domination.covered_diff
#print axioms Domination.uncovered_filter
#print axioms Domination.factor_product
#print axioms Domination.D_graft
#print axioms Domination.uncovered_card
