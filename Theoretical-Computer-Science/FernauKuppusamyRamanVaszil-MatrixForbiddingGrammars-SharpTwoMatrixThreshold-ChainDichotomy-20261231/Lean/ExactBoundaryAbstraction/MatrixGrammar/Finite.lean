import MatrixGrammar.Marking
namespace MatrixGrammar
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {N T : Type*}

def yieldOptions (w : List T) : List (List T) :=
  (List.range (w.length+1)).flatMap (fun i=>(List.range (w.length+1)).map (fun k=>(w.drop i).take k))

theorem source_finite_payloads (d : DWord N T) (w : List T) (h : payload d=w)
    (a : Decor N T) (ha : a∈d) : a.2∈yieldOptions w := by
  obtain ⟨l,r,rfl⟩ := List.mem_iff_append.mp ha
  have h' : w=payload l++a.2++payload r := by
    rw [←h,payload_append]
    simp [payload,List.append_assoc]
  have hi : (payload l).length<w.length+1 := by rw [h']; simp
  have hk : a.2.length<w.length+1 := by rw [h']; simp; omega
  apply List.mem_flatMap.mpr
  refine ⟨(payload l).length,List.mem_range.mpr hi,?_⟩
  refine List.mem_map.mpr ⟨a.2.length,List.mem_range.mpr hk,?_⟩
  rw [h',List.append_assoc,List.drop_left,List.take_left]

theorem source_payload_option_bound (w : List T) :
    (yieldOptions w).length=(w.length+1)^2 := by
  unfold yieldOptions
  simp only [List.length_flatMap,List.length_map,List.length_range]
  change (List.map (Function.const ℕ (w.length+1)) (List.range (w.length+1))).sum=_
  rw [List.map_const,List.sum_replicate,List.length_range,nsmul_eq_mul,pow_two]
  rfl

variable [DecidableEq N]
def countName (m : Multiset (N×List T)) (x : N) : ℕ := m.countP (fun a=>a.1=x)
def aggregate (Z : Finset N) (m : Multiset (N×List T)) : ℕ := ∑ x∈Z,countName m x

theorem countName_add (m n : Multiset (N×List T)) (x : N) :
    countName (m+n) x=countName m x+countName n x := Multiset.countP_add _ _ _

theorem countName_filter (m : Multiset (N×List T)) (Z : Finset N) (x : N) :
    countName (m.filter (fun a=>a.1∈Z)) x=if x∈Z then countName m x else 0 := by
  unfold countName
  rw [Multiset.countP_filter]
  by_cases hx : x∈Z
  · rw [if_pos hx]
    apply Multiset.countP_congr rfl
    intro a ha
    apply propext
    constructor
    · exact And.left
    · intro h; exact ⟨h,h ▸ hx⟩
  · rw [if_neg hx,Multiset.countP_eq_zero]
    intro a ha h
    exact hx (h.1 ▸ h.2)

theorem countName_filter_not (m : Multiset (N×List T)) (Z : Finset N) (x : N) :
    countName (m.filter (fun a=>a.1∉Z)) x=if x∈Z then 0 else countName m x := by
  unfold countName
  rw [Multiset.countP_filter]
  by_cases hx : x∈Z
  · rw [if_pos hx,Multiset.countP_eq_zero]
    intro a ha h
    exact h.2 (h.1 ▸ hx)
  · rw [if_neg hx]
    apply Multiset.countP_congr rfl
    intro a ha
    apply propext
    constructor
    · exact And.left
    · intro h; exact ⟨h,h ▸ hx⟩

def precheck (Z : Finset N) (c : N→ℕ) (m : Multiset (N×List T)) : Prop :=
  ∃ removed residual : Multiset (N×List T),m=removed+residual ∧
    (∀ x∈Z,countName removed x=c x) ∧
    (∀ x∉Z,countName removed x=0) ∧ aggregate Z residual=0

theorem source_precheck_exact (Z : Finset N) (c : N→ℕ) (m : Multiset (N×List T)) :
    precheck Z c m ↔ ∀ x∈Z,countName m x=c x := by
  constructor
  · rintro ⟨removed,residual,rfl,hr,_,ha⟩ x hx
    have hz := (Finset.sum_eq_zero_iff.mp ha) x hx
    rw [countName_add,hr x hx,hz,add_zero]
  · intro h
    refine ⟨m.filter (fun a=>a.1∈Z),m.filter (fun a=>a.1∉Z),
      (Multiset.filter_add_not _ _).symm,?_,?_,?_⟩
    · intro x hx; rw [countName_filter,if_pos hx,h x hx]
    · intro x hx; rw [countName_filter,if_neg hx]
    · apply Finset.sum_eq_zero
      intro x hx
      rw [countName_filter_not,if_pos hx]

theorem source_nested_aggregate {k : ℕ} (Z : Fin (k+1)→Finset N)
    (hZ : ∀ i,Z i⊆Z (Fin.last k)) (m : Multiset (N×List T)) :
    (∀ i,aggregate (Z i) m=0) ↔ aggregate (Z (Fin.last k)) m=0 := by
  constructor
  · intro h; exact h _
  · intro h i
    apply Finset.sum_eq_zero
    intro x hx
    exact (Finset.sum_eq_zero_iff.mp h) x (hZ i hx)

theorem source_chain_locked_precheck {k : ℕ} (Z : Fin (k+1)→Finset N)
    (hZ : ∀ i,Z i⊆Z (Fin.last k)) (c : N→ℕ) (m : Multiset (N×List T)) :
    (∃ removed residual : Multiset (N×List T),m=removed+residual ∧
      (∀ x∈Z (Fin.last k),countName removed x=c x) ∧
      (∀ x∉Z (Fin.last k),countName removed x=0) ∧
      (∀ i,aggregate (Z i) residual=0)) ↔
    ∀ x∈Z (Fin.last k),countName m x=c x := by
  rw [←source_precheck_exact]
  unfold precheck
  constructor
  · rintro ⟨a,b,h,hr,hout,hagg⟩
    exact ⟨a,b,h,hr,hout,(source_nested_aggregate Z hZ b).mp hagg⟩
  · rintro ⟨a,b,h,hr,hout,hagg⟩
    exact ⟨a,b,h,hr,hout,(source_nested_aggregate Z hZ b).mpr hagg⟩

end MatrixGrammar

#print axioms MatrixGrammar.source_finite_payloads
#print axioms MatrixGrammar.source_payload_option_bound
#print axioms MatrixGrammar.countName_add
#print axioms MatrixGrammar.countName_filter
#print axioms MatrixGrammar.countName_filter_not
#print axioms MatrixGrammar.source_precheck_exact
#print axioms MatrixGrammar.source_nested_aggregate
#print axioms MatrixGrammar.source_chain_locked_precheck
