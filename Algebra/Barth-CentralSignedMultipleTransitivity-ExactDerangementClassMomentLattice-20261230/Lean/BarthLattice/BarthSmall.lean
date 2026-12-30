import BarthGamma
namespace Barth

theorem type_card_lower (ty:Multiset ℕ) (h:∀ a∈ty,2≤a) :
    2*ty.card≤ty.sum := by
  induction ty using Multiset.induction_on with
  | empty => simp
  | cons a ty ih =>
    have ha:=h a (Multiset.mem_cons_self _ _)
    have hh:=ih (fun b hb=>h b (Multiset.mem_cons_of_mem hb))
    simp only [Multiset.card_cons,Multiset.sum_cons]
    omega

theorem small_derangement_type {n:ℕ} {ty:Multiset ℕ}
    (hn:1≤n) (h3:n≤3) (h:DerangementType n ty) : ty={n} := by
  have hcard:=type_card_lower ty h.2
  rw [h.1] at hcard
  have hpos:0<ty.card:=by
    by_contra h0
    have he:ty.card=0:=by omega
    have he':ty=0:=Multiset.card_eq_zero.mp he
    rw [he'] at h
    have hz:=h.1
    simp at hz
    omega
  have he:ty.card=1:=by omega
  obtain ⟨a,ha⟩:=Multiset.card_eq_one.mp he
  have hs:=h.1
  rw [ha,Multiset.sum_singleton] at hs
  rw [ha,hs]

theorem momentLattice_one : momentLattice 1=⊥ := by
  apply le_antisymm _ bot_le
  apply (AddSubgroup.closure_le _).2
  rintro z ⟨ty,h,rfl⟩
  have he:=small_derangement_type (by decide : 1≤1) (by decide:1≤3) h
  have hz:=h.2 1 (by rw [he]; simp)
  omega

theorem momentLattice_small {n:ℕ} (hn:2≤n) (h3:n≤3) :
    momentLattice n=AddSubgroup.zmultiples (col (classCount n ({n}:Multiset ℕ)) (({n}:Multiset ℕ).count 2)) := by
  apply le_antisymm
  · apply (AddSubgroup.closure_le _).2
    rintro z ⟨ty,h,rfl⟩
    rw [small_derangement_type (by omega) h3 h]
    exact AddSubgroup.mem_zmultiples_iff.mpr ⟨1,by simp⟩
  · apply AddSubgroup.zmultiples_le.mpr
    apply actual_class_column_mem
    constructor
    · simp
    · intro a ha
      have he:=Multiset.mem_singleton.mp ha
      omega

theorem momentLattice_two : momentLattice 2=AddSubgroup.zmultiples (1,1) := by
  rw [momentLattice_small (by decide:2≤2) (by decide:2≤3)]
  have hh:=actual_class_factorial (n:=2) (ty:={2}) (by simp [DerangementType])
  rw [cycleDen_single] at hh
  have hc:classCount 2 ({2}:Multiset ℕ)=1:=by norm_num [Nat.factorial] at hh; omega
  rw [hc]
  rfl

theorem momentLattice_three : momentLattice 3=AddSubgroup.zmultiples (2,0) := by
  rw [momentLattice_small (by decide:2≤3) (by decide:3≤3)]
  have hh:=actual_class_factorial (n:=3) (ty:={3}) (by simp [DerangementType])
  rw [cycleDen_single] at hh
  have hc:classCount 3 ({3}:Multiset ℕ)=2:=by norm_num [Nat.factorial] at hh; omega
  rw [hc]
  rfl

theorem gammaLattice_one : gammaLattice 1=⊥:=by rw [←momentLattice_eq_gamma,momentLattice_one]
theorem gammaLattice_two : gammaLattice 2=AddSubgroup.zmultiples (1,1):=by rw [←momentLattice_eq_gamma,momentLattice_two]
theorem gammaLattice_three : gammaLattice 3=AddSubgroup.zmultiples (2,0):=by rw [←momentLattice_eq_gamma,momentLattice_three]

end Barth

#print axioms Barth.type_card_lower
#print axioms Barth.small_derangement_type
#print axioms Barth.momentLattice_one
#print axioms Barth.momentLattice_small
#print axioms Barth.momentLattice_two
#print axioms Barth.momentLattice_three
#print axioms Barth.gammaLattice_one
#print axioms Barth.gammaLattice_two
#print axioms Barth.gammaLattice_three
