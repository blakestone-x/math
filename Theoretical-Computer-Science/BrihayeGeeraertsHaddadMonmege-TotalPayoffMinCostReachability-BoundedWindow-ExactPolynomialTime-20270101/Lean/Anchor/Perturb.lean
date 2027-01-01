import Anchor.Grid
open scoped BigOperators NNReal Topology
open Filter
namespace Anchoring
noncomputable section
open Classical
variable {D : Type*} [Fintype D]
def NonexpansiveBox (B : ℕ) (F : (D→ℝ)→D→ℝ) : Prop :=
  ∀ x y,InBox B x→InBox B y→dist (F x) (F y)≤dist x y
def clip (B : ℕ) (x : D→ℝ) (i : D) := max (-(B:ℝ)) (min (B:ℝ) (x i))
omit [Fintype D] in
theorem clip_box (B : ℕ) (x : D→ℝ) : InBox B (clip B x) := by
  intro i
  unfold clip
  exact ⟨le_max_left _ _,max_le (by linarith [Nat.cast_nonneg (α:=ℝ) B]) (min_le_left _ _)⟩
omit [Fintype D] in
theorem clip_eq {B : ℕ} {x : D→ℝ} (hx : InBox B x) : clip B x=x := by
  funext i
  simp [clip,min_eq_right (hx i).2,max_eq_right (hx i).1]
omit [Fintype D] in
theorem clip_mono (B : ℕ) {x y : D→ℝ} (h : ∀ i,x i≤y i) (i : D) : clip B x i≤clip B y i :=
  max_le_max le_rfl (min_le_min le_rfl (h i))
theorem clip_shift_le (B : ℕ) (a d : ℝ) (hd : 0≤d) :
    max (-(B:ℝ)) (min B (a+d))≤max (-(B:ℝ)) (min B a)+d := by
  rw [← max_add_add_right,← min_add_add_right]
  exact max_le_max (by linarith) (min_le_min (by linarith) le_rfl)
theorem clip_nonexpansive (B : ℕ) (x y : D→ℝ) : dist (clip B x) (clip B y)≤dist x y := by
  apply (dist_pi_le_iff dist_nonneg).2
  intro i
  rw [Real.dist_eq,abs_le]
  have h := (dist_pi_le_iff dist_nonneg).1 (show dist x y≤dist x y from le_rfl) i
  rw [Real.dist_eq,abs_le] at h
  have h1 : clip B x i≤clip B y i+dist x y :=
    (clip_mono B (y:=fun j=>y j+dist x y) (fun j => by
      have hj := (dist_pi_le_iff dist_nonneg).1 (show dist x y≤dist x y from le_rfl) j
      rw [Real.dist_eq] at hj
      linarith [(abs_le.mp hj).2]) i).trans (clip_shift_le B _ _ dist_nonneg)
  have h2 : clip B y i≤clip B x i+dist x y := by
    refine (clip_mono B (y:=fun j=>x j+dist x y) (fun j => ?_) i).trans (clip_shift_le B _ _ dist_nonneg)
    have hj := (dist_pi_le_iff dist_nonneg).1 (show dist x y≤dist x y from le_rfl) j
    rw [Real.dist_eq] at hj
    linarith [(abs_le.mp hj).1]
  exact ⟨by linarith,by linarith⟩
def anchored (B : ℕ) (F : (D→ℝ)→D→ℝ) (alpha : ℝ) (a x : D→ℝ) : D→ℝ :=
  fun i=>(1-alpha)*F (clip B x) i+alpha*a i
omit [Fintype D] in
theorem anchored_box {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F)
    {alpha : ℝ} (ha : 0≤alpha) (ha1 : alpha≤1) {a : D→ℝ} (hb : InBox B a) (x : D→ℝ) :
    InBox B (anchored B F alpha a x) := by
  intro i
  have h := hF _ (clip_box B x) i
  unfold anchored
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left h.1 (show 0≤1-alpha by linarith),
      mul_le_mul_of_nonneg_left (hb i).1 ha]
  · nlinarith [mul_le_mul_of_nonneg_left h.2 (show 0≤1-alpha by linarith),
      mul_le_mul_of_nonneg_left (hb i).2 ha]
omit [Fintype D] in
theorem anchored_mono {B : ℕ} {F : (D→ℝ)→D→ℝ} (hm : MonotoneBox B F)
    (alpha : ℝ) (ha1 : alpha≤1) (a : D→ℝ) {x y : D→ℝ} (h : ∀ i,x i≤y i) (i : D) :
    anchored B F alpha a x i≤anchored B F alpha a y i := by
  unfold anchored
  have hh := mul_le_mul_of_nonneg_left (hm _ _ (clip_box B x) (clip_box B y) (clip_mono B h) i) (show 0≤1-alpha by linarith)
  linarith
theorem anchored_contracting {B : ℕ} {F : (D→ℝ)→D→ℝ} (hn : NonexpansiveBox B F)
    {alpha : ℝ} (ha : 0<alpha) (ha1 : alpha≤1) (a : D→ℝ) :
    ContractingWith (⟨1-alpha,by linarith⟩:ℝ≥0) (anchored B F alpha a) := by
  refine ⟨?_,LipschitzWith.of_dist_le_mul ?_⟩
  · change 1-alpha<1; linarith
  · intro x y
    change dist (anchored B F alpha a x) (anchored B F alpha a y)≤(1-alpha)*dist x y
    have h := (hn _ _ (clip_box B x) (clip_box B y)).trans (clip_nonexpansive B x y)
    apply (dist_pi_le_iff (mul_nonneg (by linarith) dist_nonneg)).2
    intro i
    have hi := (dist_pi_le_iff dist_nonneg).1 h i
    rw [Real.dist_eq] at hi ⊢
    unfold anchored
    have he : (1-alpha)*F (clip B x) i+alpha*a i-
        ((1-alpha)*F (clip B y) i+alpha*a i)=(1-alpha)*(F (clip B x) i-F (clip B y) i) := by ring
    rw [he,abs_mul,abs_of_nonneg (by linarith : 0≤1-alpha)]
    exact mul_le_mul_of_nonneg_left hi (by linarith)
theorem anchored_difference {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F)
    {alpha : ℝ} (ha : 0≤alpha) {a x : D→ℝ} (hb : InBox B a) (hx : InBox B x) :
    dist (anchored B F alpha a x) (F x)≤2*B*alpha := by
  apply (dist_pi_le_iff (by positivity)).2
  intro i
  rw [Real.dist_eq]
  unfold anchored
  rw [clip_eq hx]
  have he : (1-alpha)*F x i+alpha*a i-F x i=alpha*(a i-F x i) := by ring
  rw [he,abs_mul,abs_of_nonneg ha]
  have hh := hF x hx i
  have hb' := hb i
  have hab : |a i-F x i|≤2*(B:ℝ) := abs_le.mpr ⟨by linarith,by linarith⟩
  nlinarith [mul_le_mul_of_nonneg_left hab ha]
theorem shadow {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F) (hn : NonexpansiveBox B F)
    {alpha : ℝ} (ha : 0≤alpha) (ha1 : alpha≤1) {a x : D→ℝ}
    (hb : InBox B a) (hx : InBox B x) (n : ℕ) :
    dist ((anchored B F alpha a)^[n] x) (F^[n] x)≤2*B*n*alpha := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    let u := (anchored B F alpha a)^[n] x
    let v := F^[n] x
    have hu : InBox B u := iterate_box (fun _ _ => anchored_box hF ha ha1 hb _) hx n
    have hv : InBox B v := iterate_box hF hx n
    have hd := anchored_difference hF ha hb hu
    have he := hn u v hu hv
    have ht := dist_triangle (anchored B F alpha a u) (F u) (F v)
    change dist u v≤2*B*n*alpha at ih
    change dist (anchored B F alpha a u) (F v)≤2*B*(↑(n+1):ℝ)*alpha
    push_cast
    linarith
end
end Anchoring

#print axioms Anchoring.NonexpansiveBox
#print axioms Anchoring.clip
#print axioms Anchoring.clip_box
#print axioms Anchoring.clip_eq
#print axioms Anchoring.clip_mono
#print axioms Anchoring.clip_shift_le
#print axioms Anchoring.clip_nonexpansive
#print axioms Anchoring.anchored
#print axioms Anchoring.anchored_box
#print axioms Anchoring.anchored_mono
#print axioms Anchoring.anchored_contracting
#print axioms Anchoring.anchored_difference
#print axioms Anchoring.shadow
