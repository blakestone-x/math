import Upper
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.Group.Subgroup.Ker
namespace FreyerHenk
noncomputable section
local instance : ∀ p : Prop, Decidable p := Classical.propDecidable
open scoped BigOperators
def latticeL {n : ℕ} (A : ZVec n→+ZVec n) : AddSubgroup (ZVec n) :=
  (A.comp (nsmulAddMonoidHom 2)).range
def qClass {n : ℕ} (A : ZVec n→+ZVec n) (x : ZVec n) : ZVec n ⧸ latticeL A :=
  QuotientAddGroup.mk' (latticeL A) x
theorem qClass_eq_iff {n : ℕ} (A : ZVec n→+ZVec n) (x y : ZVec n) :
    qClass A x=qClass A y ↔ ∃ z : ZVec n,A (2 • z)=x-y := by
  change ((x : ZVec n ⧸ latticeL A)=y) ↔ _
  rw [QuotientAddGroup.eq_iff_sub_mem]
  rfl
noncomputable def halfGeneral {n : ℕ} (A : ZVec n→+ZVec n) (x y : ZVec n) : ZVec n := by
  classical
  exact if h : qClass A x=qClass A y then Classical.choose ((qClass_eq_iff A x y).mp h) else 0
theorem halfGeneral_spec {n : ℕ} (A : ZVec n→+ZVec n) {x y : ZVec n}
    (h : qClass A x=qClass A y) : A (2 • halfGeneral A x y)=x-y := by
  unfold halfGeneral
  rw [dif_pos h]
  exact Classical.choose_spec ((qClass_eq_iff A x y).mp h)
noncomputable def transformedPoint {n : ℕ} (B : RVec n ≃ₗ[ℝ] RVec n) (t : RVec n) (x : ZVec n) : RVec n :=
  B.symm (castVec x-t)
theorem halfGeneral_mem {n : ℕ} (A : ZVec n→+ZVec n) (B : RVec n ≃ₗ[ℝ] RVec n)
    (hAB : ∀ x,B (castVec x)=castVec (A x)) (K : Set (RVec n)) (hK : Convex ℝ K)
    (hsym : ∀ x∈K,-x∈K) (t : RVec n) {x y : ZVec n}
    (h : qClass A x=qClass A y) (hx : transformedPoint B t x∈K) (hy : transformedPoint B t y∈K) :
    castVec (halfGeneral A x y)∈K := by
  have hmid := hK hx (hsym _ hy) (a:=(1/2:ℝ)) (b:=(1/2:ℝ)) (by norm_num) (by norm_num) (by norm_num)
  have he : castVec (halfGeneral A x y)=(1/2:ℝ) • transformedPoint B t x+(1/2:ℝ) • -transformedPoint B t y := by
    apply B.injective
    rw [hAB,map_add,map_smul,map_smul,map_neg]
    simp only [transformedPoint,LinearEquiv.apply_symm_apply]
    have hh := halfGeneral_spec A h
    rw [map_nsmul] at hh
    funext i
    have hi := congrFun hh i
    have hi' : (2:ℝ)*(A (halfGeneral A x y) i:ℝ)=(x i:ℝ)-(y i:ℝ) := by
      rw [two_mul]
      simp only [two_nsmul,Pi.add_apply,Pi.sub_apply] at hi
      exact_mod_cast hi
    simp only [castVec,Pi.add_apply,Pi.smul_apply,Pi.neg_apply,Pi.sub_apply,smul_eq_mul]
    linarith
  rw [he]
  exact hmid
theorem general_fiber_bound {n : ℕ} (A : ZVec n→+ZVec n) (B : RVec n ≃ₗ[ℝ] RVec n)
    (hAB : ∀ x,B (castVec x)=castVec (A x)) (K : Set (RVec n)) (hK : Convex ℝ K)
    (hsym : ∀ x∈K,-x∈K) (S T : Finset (ZVec n)) (t : RVec n)
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔transformedPoint B t x∈K)
    (c : ZVec n ⧸ latticeL A) :
    (T.filter (fun x=>qClass A x=c)).card≤S.card := by
  classical
  let F := T.filter (fun x=>qClass A x=c)
  by_cases hF : F.Nonempty
  · obtain ⟨x0,hx0⟩ := hF
    have h0 := (Finset.mem_filter.mp hx0).2
    apply Finset.card_le_card_of_injOn (fun x=>halfGeneral A x x0)
    · intro x hx
      exact (hS _).mpr (halfGeneral_mem A B hAB K hK hsym t ((Finset.mem_filter.mp hx).2.trans h0.symm)
        ((hT _).mp (Finset.mem_filter.mp hx).1) ((hT _).mp (Finset.mem_filter.mp hx0).1))
    · intro x hx y hy he
      have hhx := halfGeneral_spec A ((Finset.mem_filter.mp hx).2.trans h0.symm)
      have hhy := halfGeneral_spec A ((Finset.mem_filter.mp hy).2.trans h0.symm)
      change halfGeneral A x x0=halfGeneral A y x0 at he
      rw [he,hhy] at hhx
      exact sub_left_inj.mp hhx.symm
  · have h0 : F=∅ := Finset.not_nonempty_iff_eq_empty.mp hF
    change F.card≤S.card
    simp [h0]
def binaryVec {n : ℕ} (b : Fin n→Bool) : ZVec n := fun i=>if b i then 1 else 0
noncomputable def specialClasses {n : ℕ} (A : ZVec n→+ZVec n) : Finset (ZVec n ⧸ latticeL A) := by
  classical
  exact Finset.univ.image (fun b : Fin n→Bool=>qClass A (A (binaryVec b)))
theorem specialClasses_card {n : ℕ} (A : ZVec n→+ZVec n) (hA : Function.Injective A) :
    (specialClasses A).card=2^n := by
  classical
  unfold specialClasses
  rw [Finset.card_image_of_injective]
  · simp [Fintype.card_bool]
  · intro b c h
    obtain ⟨z,hz⟩ := (qClass_eq_iff A _ _).mp h
    rw [←map_sub] at hz
    have he := hA hz
    funext i
    have hi := congrFun he i
    simp only [two_nsmul,Pi.add_apply,Pi.sub_apply,binaryVec] at hi
    cases hb : b i <;> cases hc : c i <;> simp [hb,hc] at hi ⊢ <;> omega
theorem specialClasses_iff {n : ℕ} (A : ZVec n→+ZVec n) (x : ZVec n) :
    qClass A x∈specialClasses A ↔ ∃ z : ZVec n,A z=x := by
  classical
  unfold specialClasses
  constructor
  · intro hx
    obtain ⟨b,_,hb⟩ := Finset.mem_image.mp hx
    obtain ⟨z,hz⟩ := (qClass_eq_iff A _ _).mp hb.symm
    refine ⟨2 • z+binaryVec b,?_⟩
    rw [map_add,hz,sub_add_cancel]
  · rintro ⟨z,rfl⟩
    let b (i : Fin n) : Bool := decide (z i%2=1)
    let w (i : Fin n) : ℤ := z i/2
    have he : binaryVec b-z=2 • (-w) := by
      funext i
      simp only [binaryVec,two_nsmul,Pi.add_apply,Pi.sub_apply,Pi.neg_apply]
      unfold b w
      by_cases h : z i%2=1 <;> simp [h] <;> omega
    apply Finset.mem_image.mpr
    refine ⟨b,Finset.mem_univ _,(qClass_eq_iff _ _ _).mpr ?_⟩
    refine ⟨-w,?_⟩
    rw [←map_sub,he]
theorem general_special_card {n : ℕ} (A : ZVec n→+ZVec n) (hA : Function.Injective A)
    (B : RVec n ≃ₗ[ℝ] RVec n) (hAB : ∀ x,B (castVec x)=castVec (A x)) (K : Set (RVec n))
    (S T : Finset (ZVec n)) (hS : ∀ x,x∈S↔castVec x∈K)
    (hT : ∀ x,x∈T↔transformedPoint B 0 x∈K) :
    (T.filter (fun x=>qClass A x∈specialClasses A)).card=S.card := by
  classical
  have hscaled (x : ZVec n) : transformedPoint B 0 (A x)=castVec x := by
    simp [transformedPoint,←hAB]
  symm
  apply Finset.card_bij (fun x _=>A x)
  · intro x hx
    exact Finset.mem_filter.mpr ⟨(hT _).mpr (by rw [hscaled]; exact (hS _).mp hx),
      (specialClasses_iff A _).mpr ⟨x,rfl⟩⟩
  · intro x hx y hy h
    exact hA h
  · intro y hy
    obtain ⟨x,rfl⟩ := (specialClasses_iff A y).mp (Finset.mem_filter.mp hy).2
    exact ⟨x,(hS _).mpr (by simpa [hscaled] using (hT _).mp (Finset.mem_filter.mp hy).1),rfl⟩
theorem integer_map_translation_upper {n : ℕ} (A : ZVec n→+ZVec n) (B : RVec n ≃ₗ[ℝ] RVec n)
    [Fintype (ZVec n ⧸ latticeL A)] (hAB : ∀ x,B (castVec x)=castVec (A x)) (K : Set (RVec n))
    (hK : Convex ℝ K) (hsym : ∀ x∈K,-x∈K) (S T : Finset (ZVec n)) (t : RVec n)
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔transformedPoint B t x∈K) :
    T.card≤Fintype.card (ZVec n ⧸ latticeL A)*S.card := by
  classical
  have h := card_le_by_fibers T (qClass A) (Finset.univ : Finset (ZVec n ⧸ latticeL A)) S.card
    (fun c _=>general_fiber_bound A B hAB K hK hsym S T t hS hT c)
  simpa using h
theorem integer_map_centered_upper {n : ℕ} (A : ZVec n→+ZVec n) (hA : Function.Injective A)
    (B : RVec n ≃ₗ[ℝ] RVec n) [Fintype (ZVec n ⧸ latticeL A)] (hAB : ∀ x,B (castVec x)=castVec (A x))
    (K : Set (RVec n)) (hK : Convex ℝ K) (hsym : ∀ x∈K,-x∈K) (S T : Finset (ZVec n))
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔transformedPoint B 0 x∈K) :
    T.card≤(Fintype.card (ZVec n ⧸ latticeL A)-2^n+1)*S.card := by
  classical
  let C := (Finset.univ : Finset (ZVec n ⧸ latticeL A)) \ specialClasses A
  have hC : C.card=Fintype.card (ZVec n ⧸ latticeL A)-2^n := by
    unfold C
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),specialClasses_card A hA,Finset.card_univ]
  have h := card_le_by_fibers T (qClass A) C S.card
    (fun c _=>general_fiber_bound A B hAB K hK hsym S T 0 hS hT c)
  rw [hC] at h
  have h' : (T.filter (fun x=>qClass A x∈C))=T.filter (fun x=>¬qClass A x∈specialClasses A) := by
    ext x
    simp [C]
  rw [h'] at h
  have hgood := general_special_card A hA B hAB K S T hS hT
  have hsum := Finset.card_filter_add_card_filter_not (s:=T) (fun x=>qClass A x∈specialClasses A)
  rw [hgood] at hsum
  rw [Nat.add_mul,one_mul]
  omega
end
end FreyerHenk
#print axioms FreyerHenk.qClass_eq_iff
#print axioms FreyerHenk.halfGeneral_spec
#print axioms FreyerHenk.halfGeneral_mem
#print axioms FreyerHenk.general_fiber_bound
#print axioms FreyerHenk.specialClasses_card
#print axioms FreyerHenk.specialClasses_iff
#print axioms FreyerHenk.general_special_card
#print axioms FreyerHenk.integer_map_translation_upper
#print axioms FreyerHenk.integer_map_centered_upper
