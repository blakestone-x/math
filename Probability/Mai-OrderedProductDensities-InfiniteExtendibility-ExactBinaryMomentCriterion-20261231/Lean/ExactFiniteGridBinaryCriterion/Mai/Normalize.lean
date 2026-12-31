import Mai.Symmetric
open scoped BigOperators
namespace Mai
variable {d N : ℕ}

def IIDMixture (P : (Fin d→Fin (N+1))→ℝ) : Prop :=
  ∃ (T : Type) (_ : Fintype T) (w : T→ℝ) (p : T→Fin (N+1)→ℝ),
    (∀ s,0≤w s) ∧ (∑ s,w s=1) ∧ (∀ s i,0≤p s i) ∧ (∀ s,∑ i,p s i=1) ∧
    ∀ f,∑ s,w s*(∏ r,p s (f r))=P f

noncomputable def cellTensor (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    (f : Fin d→Fin (N+1)) : ℝ :=
  sortedProduct g f * ∏ r,l (f r)

noncomputable def cellTotal (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ) : ℝ :=
  ∑ f : Fin d→Fin (N+1), cellTensor g l f

noncomputable def cellLaw (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    (f : Fin d→Fin (N+1)) : ℝ :=
  cellTensor g l f / cellTotal g l

theorem cellTensor_positive (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    (hg : ∀ r i,0<g r i) (hl : ∀ i,0<l i) (f : Fin d→Fin (N+1)) :
    0<cellTensor g l f := by
  unfold cellTensor sortedProduct orderProduct
  exact mul_pos (Finset.prod_pos (fun r _=>hg r _)) (Finset.prod_pos (fun r _=>hl _))

theorem cellTotal_positive (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    (hg : ∀ r i,0<g r i) (hl : ∀ i,0<l i) : 0<cellTotal g l := by
  unfold cellTotal
  apply Finset.sum_pos'
  · exact fun f _=>(cellTensor_positive g l hg hl f).le
  · exact ⟨fun _=>0,Finset.mem_univ _,cellTensor_positive g l hg hl _⟩

theorem weighted_cell_rep (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    {T : Type} [Fintype T] (w : T→ℝ) (z : T→Fin (N+1)→ℝ)
    (he : ∀ f : Fin d→Fin (N+1),∑ s,w s*(∏ r,z s (f r))=sortedProduct g f)
    (f : Fin d→Fin (N+1)) :
    ∑ s,w s*(∏ r,l (f r)*z s (f r))=cellTensor g l f := by
  rw [cellTensor,←he f,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro s hs
  rw [Finset.prod_mul_distrib]
  ring

theorem sum_product_power (a : Fin (N+1)→ℝ) :
    ∑ f : Fin d→Fin (N+1), ∏ r,a (f r) = (∑ i,a i)^d := by
  rw [←Fintype.prod_sum]
  simp

theorem total_mass_power (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    {T : Type} [Fintype T] (w : T→ℝ) (z : T→Fin (N+1)→ℝ)
    (he : ∀ f : Fin d→Fin (N+1),∑ s,w s*(∏ r,z s (f r))=sortedProduct g f) :
    cellTotal g l = ∑ s,w s*(∑ i,l i*z s i)^d := by
  simp only [cellTotal,←weighted_cell_rep g l w z he]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s hs
  rw [←Finset.mul_sum]; congr 1; exact sum_product_power (d:=d) (fun i=>l i*z s i)

theorem CP_normalizes_to_iid (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    (hg : ∀ r i,0<g r i) (hl : ∀ i,0<l i) (hd : 0<d) (h : SymmetricCP g) :
    IIDMixture (cellLaw g l) := by
  classical
  obtain ⟨T,inst,w,z,hw,hz,he⟩:=h
  let u : T→Fin (N+1)→ℝ := fun s i=>l i*z s i
  let q : T→ℝ := fun s=>∑ i,u s i
  let S := cellTotal g l
  let p : T→Fin (N+1)→ℝ := fun s i=>if q s=0 then (if i=0 then 1 else 0) else u s i/q s
  let W : T→ℝ := fun s=>w s * q s^d / S
  have hS : 0<S := cellTotal_positive g l hg hl
  have hu (s : T) (i : Fin (N+1)) : 0≤u s i := mul_nonneg (hl i).le (hz s i)
  have hq (s : T) : 0≤q s := Finset.sum_nonneg (fun i _=>hu s i)
  have hmass : S=∑ s,w s*q s^d := total_mass_power g l w z he
  refine ⟨T,inst,W,p,?_,?_,?_,?_,?_⟩
  · intro s
    exact div_nonneg (mul_nonneg (hw s) (pow_nonneg (hq s) _)) hS.le
  · unfold W
    rw [←Finset.sum_div,←hmass,div_self (ne_of_gt hS)]
  · intro s i
    by_cases h0 : q s=0
    · simp [p,h0]
      split <;> norm_num
    · simp only [p,if_neg h0]
      exact div_nonneg (hu s i) (hq s)
  · intro s
    by_cases h0 : q s=0
    · simp [p,h0]
    · simp only [p,if_neg h0]
      rw [←Finset.sum_div]
      exact div_self h0
  · intro f
    have hp (s : T) : q s^d*(∏ r,p s (f r))=∏ r,u s (f r) := by
      by_cases h0 : q s=0
      · rw [h0,zero_pow (Nat.ne_of_gt hd),zero_mul]
        symm
        apply Finset.prod_eq_zero (i:=⟨0,hd⟩) (Finset.mem_univ _)
        have hle : u s (f ⟨0,hd⟩)≤q s := Finset.single_le_sum (fun i _=>hu s i) (Finset.mem_univ _)
        linarith [hu s (f ⟨0,hd⟩)]
      · simp only [p,if_neg h0]
        rw [Finset.prod_div_distrib,Finset.prod_const,Finset.card_univ,Fintype.card_fin]
        field_simp
    unfold cellLaw
    rw [←weighted_cell_rep g l w z he f,Finset.sum_div]
    apply Finset.sum_congr rfl
    intro s hs
    change w s*q s^d/S*(∏ r,p s (f r))=w s*(∏ r,u s (f r))/S
    rw [←hp s]
    ring

theorem finite_cell_law_binary_sufficient (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    (hg : ∀ r i,0<g r i) (hl : ∀ i,0<l i) (hd : 0<d)
    (h : ∀ j : Fin N,BinaryMoment d (rawMoment g j.castSucc j.succ)) :
    IIDMixture (cellLaw g l) :=
  CP_normalizes_to_iid g l hg hl hd ((symmetric_grid_binary_iff g hg).mpr h)


theorem iid_cell_to_CP (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    (hg : ∀ r i,0<g r i) (hl : ∀ i,0<l i)
    (h : IIDMixture (cellLaw g l)) : SymmetricCP g := by
  obtain ⟨T,inst,w,p,hw,_,hp,_,he⟩ := h
  let S := cellTotal g l
  have hS : 0<S := cellTotal_positive g l hg hl
  refine ⟨T,inst,(fun s=>S*w s),(fun s i=>p s i/l i),
    (fun s=>mul_nonneg hS.le (hw s)),(fun s i=>div_nonneg (hp s i) (hl i).le),?_⟩
  intro f
  let A := ∏ r,l (f r)
  have hA : 0<A := Finset.prod_pos (fun r _=>hl (f r))
  calc
    (∑ s,S*w s*(∏ r,p s (f r)/l (f r)))=
        S*(∑ s,w s*(∏ r,p s (f r)))/A := by
      rw [Finset.mul_sum,Finset.sum_div]
      apply Finset.sum_congr rfl
      intro s hs
      rw [Finset.prod_div_distrib]
      change S*w s*((∏ r,p s (f r))/A)=S*(w s*(∏ r,p s (f r)))/A
      ring
    _=S*cellLaw g l f/A := by rw [he]
    _=sortedProduct g f := by
      change S*(sortedProduct g f*A/S)/A=_
      field_simp [ne_of_gt hS,ne_of_gt hA]

theorem finite_cell_law_binary_iff (g : Fin d→Fin (N+1)→ℝ) (l : Fin (N+1)→ℝ)
    (hg : ∀ r i,0<g r i) (hl : ∀ i,0<l i) (hd : 0<d) :
    IIDMixture (cellLaw g l) ↔ ∀ j : Fin N,BinaryMoment d (rawMoment g j.castSucc j.succ) := by
  constructor
  · intro h
    exact (symmetric_grid_binary_iff g hg).mp (iid_cell_to_CP g l hg hl h)
  · exact finite_cell_law_binary_sufficient g l hg hl hd

end Mai

#print axioms Mai.IIDMixture
#print axioms Mai.cellTensor
#print axioms Mai.cellTotal
#print axioms Mai.cellLaw
#print axioms Mai.cellTensor_positive
#print axioms Mai.cellTotal_positive
#print axioms Mai.weighted_cell_rep
#print axioms Mai.sum_product_power
#print axioms Mai.total_mass_power
#print axioms Mai.CP_normalizes_to_iid
#print axioms Mai.finite_cell_law_binary_sufficient
#print axioms Mai.iid_cell_to_CP
#print axioms Mai.finite_cell_law_binary_iff
