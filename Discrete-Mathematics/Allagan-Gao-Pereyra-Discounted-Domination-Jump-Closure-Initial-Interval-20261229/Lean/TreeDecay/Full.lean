import Mathlib.Tactic

open Finset
namespace DiscountedDomination

variable {V : Type*} [Fintype V] [DecidableEq V]

omit [DecidableEq V] in
theorem finite_comparison (W : V → V → ℝ) (lam : ℝ) (hlam : lam < 1)
    (hW : ∀ v w, 0 ≤ W v w) (hrow : ∀ v, ∑ w, W v w ≤ lam)
    (f g b : V → ℝ)
    (hf : ∀ v, f v ≤ b v + ∑ w, W v w * f w)
    (hg : ∀ v, b v + ∑ w, W v w * g w ≤ g v) :
    ∀ v, f v ≤ g v := by
  classical
  intro v
  by_contra h
  have hv : 0 < f v - g v := sub_pos.mpr (lt_of_not_ge h)
  let S := univ.image (fun w : V => f w - g w)
  have hS : S.Nonempty := ⟨f v-g v, mem_image.mpr ⟨v,mem_univ _,rfl⟩⟩
  let M := S.max' hS
  have hm : ∀ w : V, f w-g w ≤ M := fun w =>
    le_max' S _ (mem_image.mpr ⟨w,mem_univ _,rfl⟩)
  have hM : 0 < M := lt_of_lt_of_le hv (hm v)
  obtain ⟨u,_,hu⟩ := mem_image.mp (max'_mem S hS)
  have hs : f u-g u ≤ ∑ w, W u w*(f w-g w) := by
    simp only [mul_sub,sum_sub_distrib]
    linarith [hf u,hg u]
  have hsum : (∑ w, W u w*(f w-g w)) ≤ ∑ w, W u w*M :=
    sum_le_sum (fun w _ => mul_le_mul_of_nonneg_left (hm w) (hW u w))
  rw [← sum_mul] at hsum
  rw [hu] at hs
  have hr := mul_le_mul_of_nonneg_right (hrow u) hM.le
  have hh := mul_lt_mul_of_pos_right hlam hM
  linarith

theorem single_leaf_perturbation (W : V → V → ℝ) (lam B : ℝ) (hlam : lam < 1)
    (hB : 0 ≤ B) (hW : ∀ v w, 0 ≤ W v w)
    (hrow : ∀ v, ∑ w, W v w ≤ lam)
    (l : V) (δ H : V → ℝ)
    (hδ : ∀ v ≠ l, δ v = ∑ w, W v w*δ w)
    (hHl : H l = 1) (hδl : |δ l| ≤ B)
    (hzero : ∀ w, W l w = 0)
    (hH : ∀ v ≠ l, ∑ w, W v w*H w ≤ H v) :
    ∀ v, |δ v| ≤ B*H v := by
  apply finite_comparison W lam hlam hW hrow (fun v => |δ v|) (fun v => B*H v)
    (fun v => if v=l then B else 0)
  · intro v
    by_cases hv : v=l
    · subst v
      simp [hzero,hδl]
    · rw [if_neg hv,zero_add,hδ v hv]
      calc
        _ ≤ ∑ w, |W v w*δ w| := abs_sum_le_sum_abs _ _
        _ = _ := by apply sum_congr rfl; intro w _; rw [abs_mul,abs_of_nonneg (hW v w)]
  · intro v
    by_cases hv : v=l
    · subst v
      simp [hzero,hHl]
    · rw [if_neg hv,zero_add]
      have he : (∑ w, W v w*(B*H w)) = B*∑ w, W v w*H w := by
        rw [mul_sum]
        apply sum_congr rfl
        intro w _
        ring
      rw [he]
      exact mul_le_mul_of_nonneg_left (hH v hv) hB

theorem radial_internal (ν h : ℝ) (d : ℕ) (j : ℕ)
    (hj : 0 < j)
    (eq : h=ν*(1+(d:ℝ)*h^2)) :
    h^j = ν*(h^(j-1)+(d:ℝ)*h^(j+1)) := by
  have heq : j=(j-1)+1 := by omega
  have h1 : h^j = h^(j-1)*h := by rw [← pow_succ, ← heq]
  calc
    h^j = h^(j-1)*h := h1
    _ = h^(j-1)*(ν*(1+(d:ℝ)*h^2)) := congrArg (fun x => h^(j-1)*x) eq
    _ = ν*(h^(j-1)+(d:ℝ)*h^(j+1)) := by
      have heq2 : j+1=(j-1)+2 := by omega
      rw [heq2,pow_add]
      ring

theorem root_recurrence_growth (D q : ℝ) (hD : 1 < D) (hq : 1 < q)
    (C : ℕ → ℝ) (h0 : C 0=1) (h1 : C 1=q)
    (hrec : ∀ j, C (j+2)=(D*q*C (j+1)-C j)/(D-1)) :
    ∀ j, 0 < C j ∧ q*C j ≤ C (j+1) := by
  intro j
  induction j with
  | zero => simp [h0,h1]
  | succ j ih =>
    have hpos : 0 < C (j+1) := lt_of_lt_of_le (mul_pos (by linarith) ih.1) ih.2
    refine ⟨hpos,?_⟩
    rw [hrec]
    apply (le_div_iff₀ (by linarith : 0 < D-1)).mpr
    have hh : C j ≤ C (j+1) := by nlinarith
    nlinarith

theorem relative_overlap (a b χ₀ χ₁ ε : ℝ)
    (ha : 0 < a) (hb : 0 < b)
    (hχ : 0 < χ₀) (hε : 0 ≤ ε) (hχ' : χ₀*(1+ε) ≤ χ₁)
    (hd : |a-b| ≤ ε*min a b) :
    ∃ t, χ₀*a ≤ t ∧ t ≤ χ₁*a ∧ χ₀*b ≤ t ∧ t ≤ χ₁*b := by
  refine ⟨χ₀*max a b, ?_, ?_, ?_, ?_⟩
  · exact mul_le_mul_of_nonneg_left (le_max_left _ _) hχ.le
  · have hd' : max a b ≤ (1+ε)*a := by
      rw [max_le_iff]
      have h := mul_le_mul_of_nonneg_left (min_le_left a b) hε
      rw [abs_le] at hd
      constructor <;> nlinarith
    calc
      _ ≤ χ₀*((1+ε)*a) := mul_le_mul_of_nonneg_left hd' hχ.le
      _ ≤ χ₁*a := by rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right hχ' ha.le
  · exact mul_le_mul_of_nonneg_left (le_max_right _ _) hχ.le
  · have hd' : max a b ≤ (1+ε)*b := by
      rw [max_le_iff]
      have h := mul_le_mul_of_nonneg_left (min_le_right a b) hε
      rw [abs_le] at hd
      constructor <;> nlinarith
    calc
      _ ≤ χ₀*((1+ε)*b) := mul_le_mul_of_nonneg_left hd' hχ.le
      _ ≤ χ₁*b := by rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right hχ' hb.le

def treeWeight (l : V) (P : Finset V) (parent : V → V) (far : V → Finset V)
    (ν : ℝ) (β : V → ℝ) (v w : V) : ℝ :=
  if v=l then 0
  else if v ∈ P then (if w ∈ insert (parent v) (far v) then ν else 0)
  else if w=parent v then β v else 0

theorem tree_leaf_decay (l : V) (P : Finset V) (parent : V → V) (far : V → Finset V)
    (ν lam h B : ℝ) (d : ℕ) (β : V → ℝ) (dist : V → ℕ) (δ : V → ℝ)
    (hν : 0 ≤ ν) (hlam₀ : 0 ≤ lam) (hlam : lam < 1)
    (hh : 0 ≤ h) (hB : 0 ≤ B)
    (hdeg : ν*((d:ℝ)+1) ≤ lam)
    (hβ : ∀ v, 0 ≤ β v ∧ β v ≤ h ∧ β v ≤ lam)
    (root : h=ν*(1+(d:ℝ)*h^2)) (hl : dist l=0)
    (hpos : ∀ v ≠ l, 0 < dist v)
    (hpar : ∀ v ≠ l, dist (parent v)=dist v-1)
    (hfar : ∀ v ∈ P, ∀ w ∈ far v, dist w=dist v+1)
    (hcard : ∀ v ∈ P, (far v).card=d)
    (hnot : ∀ v, parent v ∉ far v)
    (hδl : |δ l| ≤ B)
    (hδ : ∀ v ≠ l, δ v = ∑ w, treeWeight l P parent far ν β v w * δ w) :
    ∀ v, |δ v| ≤ B*h^(dist v) := by
  classical
  let W := treeWeight l P parent far ν β
  have hW : ∀ v w, 0 ≤ W v w := by
    intro v w
    simp only [W,treeWeight]
    split
    · norm_num
    · split
      · split <;> simp [hν]
      · split <;> simp [(hβ v).1]
  have row_inner : ∀ v ≠ l, v ∈ P → ∀ F : V → ℝ,
      (∑ w, W v w*F w) = ν*F (parent v) + ∑ w ∈ far v, ν*F w := by
    intro v hv hP F
    simp only [W,treeWeight,hv,if_false,hP,if_true,ite_mul,zero_mul]
    rw [← sum_filter]
    have hi : univ.filter (fun w => w ∈ insert (parent v) (far v)) =
        insert (parent v) (far v) := by ext w; simp
    rw [hi,sum_insert (hnot v)]
  have row_leaf : ∀ v ≠ l, v ∉ P → ∀ F : V → ℝ,
      (∑ w, W v w*F w) = β v*F (parent v) := by
    intro v hv hP F
    simp [W,treeWeight,hv,hP,ite_mul]
  have hrow : ∀ v, ∑ w, W v w ≤ lam := by
    intro v
    by_cases hv : v=l
    · subst v; simp [W,treeWeight,hlam₀]
    · by_cases hp : v ∈ P
      · have hr := row_inner v hv hp (fun _ => 1)
        simp [hcard v hp] at hr
        rw [hr]
        nlinarith
      · have hr := row_leaf v hv hp (fun _ => 1)
        simp at hr
        rw [hr]
        exact (hβ v).2.2
  have hH : ∀ v ≠ l, (∑ w, W v w*h^(dist w)) ≤ h^(dist v) := by
    intro v hv
    by_cases hp : v ∈ P
    · rw [row_inner v hv hp, hpar v hv]
      have hf : (∑ w ∈ far v, ν*h^(dist w)) = (d:ℝ)*(ν*h^(dist v+1)) := by
        calc
          _ = ∑ w ∈ far v, ν*h^(dist v+1) := by apply sum_congr rfl; intro w hw; rw [hfar v hp w hw]
          _ = _ := by simp [hcard v hp]
      rw [hf,radial_internal ν h d (dist v) (hpos v hv) root]
      ring_nf
      exact le_rfl
    · rw [row_leaf v hv hp,hpar v hv]
      have hx : h^dist v = h^(dist v-1)*h := by
        rw [← pow_succ]
        congr 1
        have hp' := hpos v hv
        omega
      rw [hx,mul_comm (h^(dist v-1)) h]
      exact mul_le_mul_of_nonneg_right (hβ v).2.1 (pow_nonneg hh _)
  exact single_leaf_perturbation W lam B hlam hB hW hrow l δ (fun v => h^dist v)
    hδ (by simp [hl]) hδl (by intro w; simp [W,treeWeight]) hH

end DiscountedDomination
#print axioms DiscountedDomination.finite_comparison
#print axioms DiscountedDomination.single_leaf_perturbation
#print axioms DiscountedDomination.radial_internal
#print axioms DiscountedDomination.root_recurrence_growth
#print axioms DiscountedDomination.relative_overlap
#print axioms DiscountedDomination.tree_leaf_decay
