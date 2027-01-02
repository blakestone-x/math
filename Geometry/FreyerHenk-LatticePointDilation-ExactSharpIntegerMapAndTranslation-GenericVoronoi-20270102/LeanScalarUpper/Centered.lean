import Upper
open scoped BigOperators
namespace FreyerHenk
noncomputable def goodResidues (n m : ℕ) : Finset (Fin n→ZMod (2*m)) :=
  Finset.univ.image (fun B : Fin n→Bool=>fun i=>if B i then (m:ZMod (2*m)) else 0)
theorem goodResidues_iff {n m : ℕ} (c : Fin n→ZMod (2*m)) :
    c∈goodResidues n m ↔ ∀ i,c i=0 ∨ c i=(m:ZMod (2*m)) := by
  classical
  unfold goodResidues
  constructor
  · intro h i
    obtain ⟨B,_,rfl⟩ := Finset.mem_image.mp h
    cases hb : B i <;> simp [hb]
  · intro h
    apply Finset.mem_image.mpr
    refine ⟨fun i=>decide (c i=(m:ZMod (2*m))),Finset.mem_univ _,?_⟩
    funext i
    by_cases hm : c i=(m:ZMod (2*m))
    · simp [hm]
    · have h0 : c i=0 := (h i).resolve_right hm
      have hd : decide (c i=(m:ZMod (2*m)))=false := by simp [hm]
      change (if decide (c i=(m:ZMod (2*m)))=true then (m:ZMod (2*m)) else 0)=c i
      rw [hd]
      simp [h0]
theorem goodResidues_card (n m : ℕ) (hm : 0<m) : (goodResidues n m).card=2^n := by
  have hlt : m<2*m := by omega
  have hne : (m:ZMod (2*m))≠0 := by
    intro h
    have hv := congrArg ZMod.val h
    rw [ZMod.val_natCast_of_lt hlt,ZMod.val_zero] at hv
    omega
  unfold goodResidues
  rw [Finset.card_image_of_injective]
  · simp [Fintype.card_bool]
  · intro B C h
    funext i
    have hi := congrFun h i
    cases hb : B i <;> cases hc : C i <;> simp [hb,hc,hne,Ne.symm hne] at hi ⊢
theorem residue_good_divisible {n m : ℕ} (_hm : 0<m) (x : ZVec n) :
    residue m x∈goodResidues n m ↔ ∀ i,(m:ℤ)∣x i := by
  rw [goodResidues_iff]
  constructor
  · intro h i
    rcases h i with h0|hh
    · have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd (x i) (2*m)).mp h0
      exact (show (m:ℤ)∣((2*m:ℕ):ℤ) by exact_mod_cast (dvd_mul_left m 2)).trans hd
    · have hz : ((x i-(m:ℤ):ℤ):ZMod (2*m))=0 := by
        simp [residue] at hh
        simpa using sub_eq_zero.mpr hh
      have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp hz
      have hdm : (m:ℤ)∣x i-(m:ℤ) :=
        (show (m:ℤ)∣((2*m:ℕ):ℤ) by exact_mod_cast (dvd_mul_left m 2)).trans hd
      exact by simpa using dvd_add hdm (dvd_refl (m:ℤ))
  · intro h i
    obtain ⟨k,hk⟩ := h i
    by_cases he : k%2=0
    · left
      apply (ZMod.intCast_zmod_eq_zero_iff_dvd (x i) (2*m)).mpr
      refine ⟨k/2,?_⟩
      have hk' : k=2*(k/2) := by omega
      rw [hk]
      conv_lhs => rw [hk']
      push_cast
      ring
    · right
      have hk' : k=2*(k/2)+1 := by omega
      have hd : ((2*m:ℕ):ℤ)∣x i-(m:ℤ) := by
        refine ⟨k/2,?_⟩
        rw [hk]
        conv_lhs => rw [hk']
        push_cast
        ring
      have hz := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr hd
      simpa [residue,sub_eq_zero] using hz
def multiplyVec {n : ℕ} (m : ℕ) (x : ZVec n) : ZVec n := fun i=>(m:ℤ)*x i
theorem multiply_scaled_zero {n m : ℕ} (hm : 0<m) (x : ZVec n) :
    scaledPoint m 0 (multiplyVec m x)=castVec x := by
  funext i
  have h : (m:ℝ)≠0 := by exact_mod_cast Nat.ne_of_gt hm
  simp [scaledPoint,multiplyVec,castVec,h,mul_div_cancel_left₀]
theorem good_fiber_card {n m : ℕ} (hm : 0<m) (K : Set (RVec n))
    (S T : Finset (ZVec n))
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔scaledPoint m 0 x∈K) :
    (T.filter (fun x=>residue m x∈goodResidues n m)).card=S.card := by
  classical
  symm
  apply Finset.card_bij (fun x _=>multiplyVec m x)
  · intro x hx
    apply Finset.mem_filter.mpr
    refine ⟨(hT _).mpr ?_,(residue_good_divisible hm _).mpr ?_⟩
    · rw [multiply_scaled_zero hm]
      exact (hS _).mp hx
    · intro i
      exact ⟨x i,rfl⟩
  · intro x hx y hy he
    funext i
    have hi := congrFun he i
    change (m:ℤ)*x i=(m:ℤ)*y i at hi
    exact mul_left_cancel₀ (show (m:ℤ)≠0 by exact_mod_cast Nat.ne_of_gt hm) hi
  · intro y hy
    have hd := (residue_good_divisible hm y).mp (Finset.mem_filter.mp hy).2
    let x : ZVec n := fun i=>Classical.choose (hd i)
    have he : multiplyVec m x=y := by
      funext i
      exact (Classical.choose_spec (hd i)).symm
    refine ⟨x,(hS _).mpr ?_,he⟩
    rw [←multiply_scaled_zero hm x,he]
    exact (hT _).mp (Finset.mem_filter.mp hy).1
theorem centered_upper {n m : ℕ} (hm : 0<m) (K : Set (RVec n)) (hK : Convex ℝ K)
    (hsym : ∀ x∈K,-x∈K) (S T : Finset (ZVec n))
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔scaledPoint m 0 x∈K) :
    T.card≤((2*m)^n-2^n+1)*S.card := by
  classical
  letI : NeZero (2*m) := ⟨by omega⟩
  let C := (Finset.univ : Finset (Fin n→ZMod (2*m))) \ goodResidues n m
  have hC : C.card=(2*m)^n-2^n := by
    unfold C
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),goodResidues_card n m hm]
    simp [ZMod.card]
  have h := card_le_by_fibers T (residue m) C S.card (fun c _=>fiber_bound hm K hK hsym S T 0 hS hT c)
  rw [hC] at h
  have h' : (T.filter (fun x=>residue m x∈C))=T.filter (fun x=>¬residue m x∈goodResidues n m) := by
    ext x
    simp [C]
  rw [h'] at h
  have hgood := good_fiber_card hm K S T hS hT
  have hsum := Finset.card_filter_add_card_filter_not (s:=T) (fun x=>residue m x∈goodResidues n m)
  rw [hgood] at hsum
  rw [Nat.add_mul,one_mul]
  omega
end FreyerHenk
#print axioms FreyerHenk.goodResidues_iff
#print axioms FreyerHenk.goodResidues_card
#print axioms FreyerHenk.residue_good_divisible
#print axioms FreyerHenk.multiply_scaled_zero
#print axioms FreyerHenk.good_fiber_card
#print axioms FreyerHenk.centered_upper
