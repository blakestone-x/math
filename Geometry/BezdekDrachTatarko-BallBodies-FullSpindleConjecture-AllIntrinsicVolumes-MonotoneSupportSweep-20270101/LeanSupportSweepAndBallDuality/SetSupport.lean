import Transfer
namespace SpindleTransfer
open scoped InnerProductSpace BigOperators
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem convexHull_inner_bound (P:Finset E) (u:E) (z:ℝ) (hP:∀p∈P,⟪u,p⟫_ℝ≤z) :
    ∀q∈convexHull ℝ (↑P:Set E),⟪u,q⟫_ℝ≤z := by
  let K:Set E:={q|⟪u,q⟫_ℝ≤z}
  have hK:Convex ℝ K := by
    intro q hq q' hq' α β hα hβ hsum
    change ⟪u,q⟫_ℝ≤z at hq
    change ⟪u,q'⟫_ℝ≤z at hq'
    change ⟪u,α•q+β•q'⟫_ℝ≤z
    rw [inner_add_right,real_inner_smul_right,real_inner_smul_right]
    calc
      _ ≤ α*z+β*z := add_le_add (mul_le_mul_of_nonneg_left hq hα) (mul_le_mul_of_nonneg_left hq' hβ)
      _ = z := by rw [←add_mul,hsum,one_mul]
  exact fun q hq=>convexHull_min (show (↑P:Set E)⊆K from hP) hK hq

theorem balanced_sweep_support (P:Finset E) (c:E→ℝ) (a b l:ℝ) (u:E)
    (ha:0<a) (hb:0<b) (hc:a^2+b^2=1) (hl:0≤l) (hla:l≤a)
    (hu:‖u‖=1) (hunit:∀p∈P,‖p‖=1) (hn:∀p∈P,0≤c p) (hs:∑p∈P,c p=1)
    (hbal:∑p∈P,c p•p=0) :
    ∃z:ℝ,0≤z ∧ z≤1 ∧ (∃p∈P,⟪u,p⟫_ℝ=z) ∧ (∀p∈P,⟪u,p⟫_ℝ≤z) ∧
      (∃y∈roundedSweep b l (convexHull ℝ (↑P:Set E)),⟪u,y⟫_ℝ=SpindleSweep.sweepValue b z l) ∧
      (∀y∈roundedSweep b l (convexHull ℝ (↑P:Set E)),⟪u,y⟫_ℝ≤SpindleSweep.sweepValue b z l) := by
  obtain ⟨p,hp,z,hz,hz1,he,hmax,_⟩:=SpindleLens.balanced_contact_cap P c a b (-u) ha hb hc
    (by rw [norm_neg,hu]) hunit hn hs hbal
  simp only [inner_neg_left,neg_inj,neg_neg] at he hmax
  have H:=sweep_set_exact_support (convexHull ℝ (↑P:Set E)) b l z u p hb hl hz hz1 hu
    (subset_convexHull ℝ _ hp) he (convexHull_inner_bound P u z hmax)
    (fun v hv=>rounded_nonnegative a b v ha hb hc hv.1 (hv.2.trans hla))
  exact ⟨z,hz,hz1,⟨p,hp,he⟩,hmax,H.1,H.2⟩

end SpindleTransfer

#print axioms SpindleTransfer.convexHull_inner_bound
#print axioms SpindleTransfer.balanced_sweep_support
