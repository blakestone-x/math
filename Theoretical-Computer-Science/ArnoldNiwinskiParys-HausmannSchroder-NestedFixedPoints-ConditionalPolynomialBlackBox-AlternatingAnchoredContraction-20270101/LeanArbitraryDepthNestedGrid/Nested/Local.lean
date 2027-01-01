import Anchor.Recover
open scoped BigOperators NNReal Topology
namespace Nested
noncomputable section
open Classical
open Anchoring
variable {D : Type*} [Fintype D]
def PosBox (B : ℝ) (x : D→ℝ) : Prop := ∀ i,0≤x i ∧ x i≤B
def posClip (B t : ℝ) : ℝ := max 0 (min B t)
def sideAnchor (isLeast : Bool) (B : ℝ) : D→ℝ := fun _=>if isLeast then 0 else B
def sideSign (isLeast : Bool) : ℝ := if isLeast then -1 else 1
def compensated (B alpha delta : ℝ) (isLeast : Bool) (q : (D→ℝ)→D→ℝ) (x : D→ℝ) : D→ℝ :=
  fun i=>posClip B ((1-alpha)*q x i+alpha*sideAnchor isLeast B i+sideSign isLeast*delta)
theorem posClip_mono (B : ℝ) {x y : ℝ} (h : x≤y) : posClip B x≤posClip B y :=
  max_le_max le_rfl (min_le_min le_rfl h)
theorem posClip_mem {B x : ℝ} (h0 : 0≤x) (hB : x≤B) : posClip B x=x := by
  simp [posClip,min_eq_right hB,max_eq_right h0]
theorem posClip_shift_le (B x e : ℝ) (he : 0≤e) :
    posClip B (x+e)≤posClip B x+e := by
  unfold posClip
  rw [← max_add_add_right,← min_add_add_right]
  exact max_le_max (by linarith) (min_le_min (by linarith) le_rfl)
theorem posClip_abs (B x y e : ℝ) (he : 0≤e) (h : |x-y|≤e) :
    |posClip B x-posClip B y|≤e := by
  have h1 := (posClip_mono B (show x≤y+e by linarith [(abs_le.mp h).2])).trans (posClip_shift_le B y e he)
  have h2 := (posClip_mono B (show y≤x+e by linarith [(abs_le.mp h).1])).trans (posClip_shift_le B x e he)
  exact abs_le.mpr ⟨by linarith,by linarith⟩
theorem posClip_nonexpansive (B : ℝ) (x y : D→ℝ) :
    dist (fun i=>posClip B (x i)) (fun i=>posClip B (y i))≤dist x y := by
  apply (dist_pi_le_iff dist_nonneg).2
  intro i
  rw [Real.dist_eq]
  exact posClip_abs B _ _ _ dist_nonneg (by
    rw [← Real.dist_eq]; exact (dist_pi_le_iff dist_nonneg).1 le_rfl i)
theorem posClip_bounds {B : ℝ} (hB : 0≤B) (x : ℝ) : 0≤posClip B x ∧ posClip B x≤B :=
  ⟨le_max_left _ _,max_le hB (min_le_left _ _)⟩
omit [Fintype D] in
theorem compensated_box {B alpha delta : ℝ} (hB : 0≤B) (isLeast : Bool)
    (q : (D→ℝ)→D→ℝ) (x : D→ℝ) : PosBox B (compensated B alpha delta isLeast q x) :=
  fun _i => posClip_bounds hB _
/-- Local true-grid discrepancy. Crucially no control at non-grid perturbed iterates is needed. -/
theorem compensated_error {B alpha delta : ℝ} (ha : 0≤alpha) (ha1 : alpha≤1) (hd : 0≤delta)
    (hB : 0≤B) (isLeast : Bool) (q h : (D→ℝ)→D→ℝ) {u : D→ℝ}
    (hbox : PosBox B (h u)) (hclose : dist (q u) (h u)≤delta) :
    dist (compensated B alpha delta isLeast q u) (h u)≤B*alpha+2*delta := by
  apply (dist_pi_le_iff (by positivity)).2
  intro i
  rw [Real.dist_eq]
  have hi := (dist_pi_le_iff hd).1 hclose i
  rw [Real.dist_eq] at hi
  have hs : 0≤sideAnchor (D:=D) isLeast B i ∧ sideAnchor (D:=D) isLeast B i≤B := by
    cases isLeast <;> simp [sideAnchor,hB]
  have hsign : |sideSign isLeast|=1 := by cases isLeast <;> norm_num [sideSign]
  unfold compensated
  rw [← posClip_mem (hbox i).1 (hbox i).2]
  apply posClip_abs _ _ _ _ (by positivity)
  have he : (1-alpha)*q u i+alpha*sideAnchor isLeast B i+sideSign isLeast*delta-h u i =
      (1-alpha)*(q u i-h u i)+alpha*(sideAnchor isLeast B i-h u i)+sideSign isLeast*delta := by ring
  rw [he]
  have h1 := abs_add_le ((1-alpha)*(q u i-h u i)+alpha*(sideAnchor isLeast B i-h u i)) (sideSign isLeast*delta)
  have h2 := abs_add_le ((1-alpha)*(q u i-h u i)) (alpha*(sideAnchor isLeast B i-h u i))
  simp only [abs_mul,abs_of_nonneg ha,abs_of_nonneg (by linarith : 0≤1-alpha)] at h2
  rw [abs_mul,hsign,abs_of_nonneg hd,one_mul] at h1
  have h3 : |sideAnchor (D:=D) isLeast B i-h u i|≤B := abs_le.mpr ⟨by linarith [hs.1,(hbox i).2],by linarith [hs.2,(hbox i).1]⟩
  nlinarith [mul_le_mul_of_nonneg_left hi (show 0≤1-alpha by linarith),mul_le_mul_of_nonneg_left h3 ha,mul_nonneg ha hd]
/-- The signed correction gives the required directional inequality at the exact grid fixed point. -/
theorem compensated_greatest_sub {B alpha delta : ℝ} (ha : 0≤alpha) (ha1 : alpha≤1) (hd : 0≤delta)
    (q : (D→ℝ)→D→ℝ) {v : D→ℝ} (hv : PosBox B v) (hclose : dist (q v) v≤delta) :
    ∀ i,v i≤compensated B alpha delta false q v i := by
  intro i
  have hi := (dist_pi_le_iff hd).1 hclose i
  rw [Real.dist_eq,abs_le] at hi
  unfold compensated
  rw [← posClip_mem (hv i).1 (hv i).2]
  apply posClip_mono
  simp [sideAnchor,sideSign]
  nlinarith [mul_le_mul_of_nonneg_left hi.1 (show 0≤1-alpha by linarith),
    mul_nonneg ha hd,mul_nonneg ha (show 0≤B-v i by linarith [(hv i).2])]
theorem compensated_least_super {B alpha delta : ℝ} (ha : 0≤alpha) (ha1 : alpha≤1) (hd : 0≤delta)
    (q : (D→ℝ)→D→ℝ) {v : D→ℝ} (hv : PosBox B v) (hclose : dist (q v) v≤delta) :
    ∀ i,compensated B alpha delta true q v i≤v i := by
  intro i
  have hi := (dist_pi_le_iff hd).1 hclose i
  rw [Real.dist_eq,abs_le] at hi
  unfold compensated
  rw [← posClip_mem (hv i).1 (hv i).2]
  apply posClip_mono
  simp [sideAnchor,sideSign]
  nlinarith [mul_le_mul_of_nonneg_left hi.2 (show 0≤1-alpha by linarith),
    mul_nonneg ha hd,mul_nonneg ha (hv i).1]
/-- Compare at the actual true iterates, accumulating n local errors without inverse
contraction-gap amplification. -/
theorem true_trajectory_shadow {G H : (D→ℝ)→D→ℝ} (hG : ∀ x y,dist (G x) (G y)≤dist x y)
    (a : D→ℝ) {e : ℝ} (h : ∀ j : ℕ,dist (G (H^[j] a)) (H (H^[j] a))≤e) (n : ℕ) :
    dist (G^[n] a) (H^[n] a)≤n*e := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    have h1 := dist_triangle (G (G^[n] a)) (G (H^[n] a)) (H (H^[n] a))
    have h2 := hG (G^[n] a) (H^[n] a)
    have h3 := h n
    push_cast
    linarith
/-- Exact local compensated fixed-point bound for either alternation sign. -/
theorem compensated_fixed_error {B alpha delta : ℝ} (hB : 0≤B) (ha : 0<alpha) (ha1 : alpha≤1)
    (hd : 0≤delta) (isLeast : Bool) (q h G : (D→ℝ)→D→ℝ)
    (hGc : ContractingWith (⟨1-alpha,by linarith⟩:ℝ≥0) G)
    (hmono : ∀ x y,(∀ i,x i≤y i)→∀ i,G x i≤G y i)
    (hformula : ∀ u,Grid 1 u→PosBox B u→ G u=compensated B alpha delta isLeast q u)
    (hq : ∀ u,Grid 1 u→PosBox B u→dist (q u) (h u)≤delta)
    (K : ℕ) (a : D→ℝ) (haeq : a=sideAnchor isLeast B)
    (hgrid : ∀ j : ℕ,Grid 1 (h^[j] a))
    (hbox : ∀ j : ℕ,PosBox B (h^[j] a))
    {v z : D→ℝ} (hv : v=h^[K] a) (hfix : h v=v)
    (hz : G z=z) (hzbox : PosBox B z) :
    dist z v≤K*(B*alpha+2*delta) := by
  have hvG : Grid 1 v := by rw [hv]; exact hgrid K
  have hvB : PosBox B v := by rw [hv]; exact hbox K
  have hvclose := hq v hvG hvB
  rw [hfix] at hvclose
  have hshadow := true_trajectory_shadow (G:=G) (H:=h) (fun x y=>
    (hGc.dist_le_mul x y).trans (by change (1-alpha)*dist x y≤dist x y; nlinarith [mul_nonneg ha.le (dist_nonneg : 0≤dist x y)]))
    a (e:=B*alpha+2*delta) (fun j=>by
      rw [hformula _ (hgrid j) (hbox j)]
      have hh := hbox (j+1)
      rw [Function.iterate_succ_apply'] at hh
      exact compensated_error ha.le ha1 hd hB isLeast q h hh (hq _ (hgrid j) (hbox j))) K
  rw [← hv] at hshadow
  cases isLeast
  · have hsub : ∀ i,v i≤G v i := by rw [hformula _ hvG hvB]; exact compensated_greatest_sub ha.le ha1 hd q hvB hvclose
    have hvz := subsolution_le_fixed hGc hmono hsub hz
    have hza : ∀ i,z i≤a i := by intro i; rw [haeq]; exact (hzbox i).2
    have hzi : ∀ n : ℕ,∀ i,z i≤(G^[n] a) i := by
      intro n
      induction n with
      | zero => exact hza
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact fun i=>by rw [← hz]; exact hmono _ _ ih i
    apply (dist_pi_le_iff (by positivity)).2
    intro i
    have hi := (dist_pi_le_iff (by positivity : 0≤(K:ℝ)*(B*alpha+2*delta))).1 hshadow i
    rw [Real.dist_eq] at hi ⊢
    rw [abs_of_nonneg (sub_nonneg.mpr (hvz i))]
    linarith [(abs_le.mp hi).2,hzi K i]
  · have hsup : ∀ i,G v i≤v i := by rw [hformula _ hvG hvB]; exact compensated_least_super ha.le ha1 hd q hvB hvclose
    have hvz := fixed_le_supersolution hGc hmono hsup hz
    have haz : ∀ i,a i≤z i := by intro i; rw [haeq]; exact (hzbox i).1
    have hiz : ∀ n : ℕ,∀ i,(G^[n] a) i≤z i := by
      intro n
      induction n with
      | zero => exact haz
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact fun i=>by rw [← hz]; exact hmono _ _ ih i
    apply (dist_pi_le_iff (by positivity)).2
    intro i
    have hi := (dist_pi_le_iff (by positivity : 0≤(K:ℝ)*(B*alpha+2*delta))).1 hshadow i
    rw [Real.dist_eq] at hi ⊢
    rw [abs_of_nonpos (sub_nonpos.mpr (hvz i))]
    linarith [(abs_le.mp hi).1,hiz K i]
end
end Nested

#print axioms Nested.PosBox
#print axioms Nested.posClip
#print axioms Nested.sideAnchor
#print axioms Nested.sideSign
#print axioms Nested.compensated
#print axioms Nested.posClip_mono
#print axioms Nested.posClip_mem
#print axioms Nested.posClip_shift_le
#print axioms Nested.posClip_abs
#print axioms Nested.posClip_nonexpansive
#print axioms Nested.posClip_bounds
#print axioms Nested.compensated_box
#print axioms Nested.compensated_error
#print axioms Nested.compensated_greatest_sub
#print axioms Nested.compensated_least_super
#print axioms Nested.true_trajectory_shadow
#print axioms Nested.compensated_fixed_error
