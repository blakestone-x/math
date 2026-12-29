import Mathlib.Tactic
open Finset BigOperators
namespace OPUCTropical
-- none means the zero coefficient, hence the absent logarithmic line.
def cap (x : ℝ) (a : Option ℝ) : ℝ :=
  match a with | none => x | some u => max x u
def recur (a : ℕ → Option ℝ) (t : ℝ) (w : ℕ → ℝ) : ℕ → ℝ
 | 0 => 0
 | n+1 => cap (recur a t w n+t) (a n)+w n
def cumulative (w : ℕ → ℝ) (n : ℕ) : ℝ := ∑ j ∈ range n,w j
def lines (a : ℕ → Option ℝ) (t : ℝ) (w : ℕ → ℝ) : ℕ → List ℝ
 | 0 => [0]
 | n+1 =>
    let shifted := (lines a t w n).map (fun z => z+t+w n)
    match a n with
    | none => shifted
    | some u => (u+w n)::shifted

theorem lines_nonempty (a : ℕ → Option ℝ) (t : ℝ) (w : ℕ → ℝ) (n : ℕ) :
    lines a t w n ≠ [] := by
  induction n with
  | zero => simp [lines]
  | succ n ih =>
    unfold lines
    cases a n <;> simp_all

theorem recur_is_max (a : ℕ → Option ℝ) (t : ℝ) (w : ℕ → ℝ) (n : ℕ) :
    (∀ z ∈ lines a t w n, z ≤ recur a t w n) ∧ recur a t w n ∈ lines a t w n := by
  induction n with
  | zero => simp [lines,recur]
  | succ n ih =>
    rw [recur,lines]
    generalize h : a n = c
    cases c with
    | none =>
      simpa [cap,List.mem_map] using ih
    | some u =>
      simp only [cap,List.mem_cons,List.mem_map]
      constructor
      · intro z hz
        rcases hz with rfl | ⟨y,hy,rfl⟩
        · linarith [le_max_right (recur a t w n+t) u]
        · linarith [ih.1 y hy,le_max_left (recur a t w n+t) u]
      · rcases le_total (recur a t w n+t) u with hh | hh
        · left; rw [max_eq_right hh]
        · right; exact ⟨recur a t w n,ih.2,by rw [max_eq_left hh]⟩

theorem lines_exact (a : ℕ → Option ℝ) (t : ℝ) (w : ℕ → ℝ) (n : ℕ) (z : ℝ) :
    z ∈ lines a t w n ↔
      z = (n:ℝ)*t+cumulative w n ∨
      ∃ j < n, ∃ u, a j = some u ∧
        z = u+((n-1-j:ℕ):ℝ)*t+cumulative w n-cumulative w j := by
  induction n generalizing z with
  | zero => simp [lines,cumulative]
  | succ n ih =>
    rw [lines]
    have hcum : cumulative w (n+1)=cumulative w n+w n := sum_range_succ _ _
    have hbase : (n:ℝ)*t+cumulative w n+t+w n = (n+1:ℕ)*t+cumulative w (n+1) := by
      rw [hcum]; push_cast; ring
    have hshift (j : ℕ) (hj : j < n) (u : ℝ) :
        u+((n-1-j:ℕ):ℝ)*t+cumulative w n-cumulative w j+t+w n =
        u+((n+1-1-j:ℕ):ℝ)*t+cumulative w (n+1)-cumulative w j := by
      have hh : n+1-1-j = (n-1-j)+1 := by omega
      rw [hh,hcum]; push_cast; ring
    have hinj (u : ℝ) :
        u+w n = u+((n+1-1-n:ℕ):ℝ)*t+cumulative w (n+1)-cumulative w n := by
      rw [hcum]; simp; ring
    cases h : a n with
    | none =>
        simp only [List.mem_map]
        constructor
        · rintro ⟨y,hy,rfl⟩
          rcases (ih y).mp hy with rfl | ⟨j,hj,u,hu,rfl⟩
          · exact Or.inl hbase
          · exact Or.inr ⟨j,by omega,u,hu,hshift j hj u⟩
        · rintro (hz | ⟨j,hj,u,hu,hz⟩)
          · exact ⟨(n:ℝ)*t+cumulative w n,(ih _).mpr (Or.inl rfl),hbase.trans hz.symm⟩
          · have hj' : j < n := by
              by_contra hn
              have he : j=n := by omega
              subst j; rw [h] at hu; contradiction
            exact ⟨u+((n-1-j:ℕ):ℝ)*t+cumulative w n-cumulative w j,
              (ih _).mpr (Or.inr ⟨j,hj',u,hu,rfl⟩),(hshift j hj' u).trans hz.symm⟩
    | some v =>
        simp only [List.mem_cons,List.mem_map]
        constructor
        · rintro (rfl | ⟨y,hy,rfl⟩)
          · exact Or.inr ⟨n,by omega,v,h,hinj v⟩
          · rcases (ih y).mp hy with rfl | ⟨j,hj,u,hu,rfl⟩
            · exact Or.inl hbase
            · exact Or.inr ⟨j,by omega,u,hu,hshift j hj u⟩
        · rintro (hz | ⟨j,hj,u,hu,hz⟩)
          · exact Or.inr ⟨(n:ℝ)*t+cumulative w n,(ih _).mpr (Or.inl rfl),hbase.trans hz.symm⟩
          · by_cases he : j=n
            · subst j
              have huv : v=u := Option.some.inj (h.symm.trans hu)
              subst u
              exact Or.inl (hz.trans (hinj v).symm)
            · have hj' : j < n := by omega
              exact Or.inr ⟨u+((n-1-j:ℕ):ℝ)*t+cumulative w n-cumulative w j,
                (ih _).mpr (Or.inr ⟨j,hj',u,hu,rfl⟩),(hshift j hj' u).trans hz.symm⟩

theorem zero_cumulative (n : ℕ) : cumulative (fun _=>0) n=0 := by simp [cumulative]

theorem clean_lines (a : ℕ → Option ℝ) (t : ℝ) (n : ℕ) (z : ℝ) :
    z ∈ lines a t (fun _=>0) n ↔
      z=(n:ℝ)*t ∨ ∃ j < n, ∃ u, a j=some u ∧ z=u+((n-1-j:ℕ):ℝ)*t := by
  simpa [zero_cumulative] using lines_exact a t (fun _=>0) n z

theorem max_error (a : ℕ → Option ℝ) (t : ℝ) (w : ℕ → ℝ) (n : ℕ) (B : ℝ)
    (hB : 0 ≤  B) (hM : ∀ k ≤ n, |cumulative w k|≤ B) :
    |recur a t w n-recur a t (fun _=>0) n|≤2*B := by
  obtain ⟨hmax,hin⟩ := recur_is_max a t w n
  obtain ⟨hclean,hinclean⟩ := recur_is_max a t (fun _=>0) n
  simp only [abs_le] at hM ⊢
  constructor
  · rcases (clean_lines a t n _).mp hinclean with h | ⟨j,hj,u,hu,h⟩
    · have hc : (n:ℝ)*t+cumulative w n ∈ lines a t w n :=
        (lines_exact a t w n _).mpr (Or.inl rfl)
      linarith [hmax _ hc,(hM n le_rfl).1]
    · have hc : u+((n-1-j:ℕ):ℝ)*t+cumulative w n-cumulative w j ∈ lines a t w n :=
        (lines_exact a t w n _).mpr (Or.inr ⟨j,hj,u,hu,rfl⟩)
      linarith [hmax _ hc,(hM n le_rfl).1,(hM j hj.le).2]
  · rcases (lines_exact a t w n _).mp hin with h | ⟨j,hj,u,hu,h⟩
    · have hc : (n:ℝ)*t ∈ lines a t (fun _=>0) n :=
        (clean_lines a t n _).mpr (Or.inl rfl)
      linarith [hclean _ hc,(hM n le_rfl).2]
    · have hc : u+((n-1-j:ℕ):ℝ)*t ∈ lines a t (fun _=>0) n :=
        (clean_lines a t n _).mpr (Or.inr ⟨j,hj,u,hu,rfl⟩)
      linarith [hclean _ hc,(hM n le_rfl).2,(hM j hj.le).1]

theorem clean_outside (a : ℕ → Option ℝ) (t : ℝ) (n : ℕ)
    (ht : 0 ≤  t) (ha : ∀ j u, a j=some u → u≤ 0) :
    recur a t (fun _=>0) n = (n:ℝ)*t := by
  obtain ⟨hmax,hin⟩ := recur_is_max a t (fun _=>0) n
  have hbase := hmax _ ((clean_lines a t n _).mpr (Or.inl rfl))
  rcases (clean_lines a t n _).mp hin with h | ⟨j,hj,u,hu,h⟩
  · exact h
  · have hcount : (↑(n-1-j):ℝ) ≤ n := by exact_mod_cast (show n-1-j≤ n by omega)
    have hterm := mul_le_mul_of_nonneg_right hcount ht
    linarith [ha j u hu]

-- Exact comparator for an empirical list of logarithmic radii, sorted increasingly.
def tailSum (r : ℕ → ℝ) (n k : ℕ) : ℝ :=
  ∑ i ∈ (range n).filter (fun i => k ≤ i), r i
def radialPotential (r : ℕ → ℝ) (n : ℕ) (t : ℝ) : ℝ := ∑ i ∈ range n, max t (r i)

theorem line_below_radial (r : ℕ → ℝ) (n k : ℕ) (hk : k ≤ n) (t : ℝ) :
    (k:ℝ)*t+tailSum r n k ≤ radialPotential r n t := by
  unfold radialPotential tailSum
  have hsplit : range n = range k ∪ (range n).filter (fun i => k ≤ i) := by
    ext i; simp
    omega
  have hd : Disjoint (range k) ((range n).filter fun i => k ≤ i) := by
    apply disjoint_left.mpr
    intro i hi hj
    exact (not_lt_of_ge (mem_filter.mp hj).2) (mem_range.mp hi)
  have hsum : (∑ i ∈ range k, t) + ∑ i ∈ (range n).filter (fun i => k ≤ i), r i ≤
      (∑ i ∈ range k, max t (r i)) + ∑ i ∈ (range n).filter (fun i => k ≤ i), max t (r i) :=
    add_le_add (sum_le_sum (fun i _ => le_max_left _ _)) (sum_le_sum (fun i _ => le_max_right _ _))
  rw [← sum_union hd,← hsplit,sum_const,card_range,nsmul_eq_mul] at hsum
  exact hsum

theorem threshold_exists (r : ℕ → ℝ) (n : ℕ) (t : ℝ)
    (hs : Monotone r) :
    ∃ k ≤ n, (∀ i < k, r i≤ t) ∧ (∀ i, k ≤ i → i < n → t≤r i) := by
  classical
  by_cases hex : ∃ i < n, t < r i
  · let k := Nat.find hex
    have hp := Nat.find_spec hex
    refine ⟨k,hp.1.le,?_,?_⟩
    · intro i hi
      by_contra hh
      have hlt : t < r i := lt_of_not_ge hh
      exact (Nat.find_min' hex ⟨hi.trans hp.1,hlt⟩).not_gt hi
    · intro i hi _
      exact hp.2.le.trans (hs hi)
  · refine ⟨n,le_rfl,?_,?_⟩
    · intro i hi
      by_contra hh
      exact hex ⟨i,hi,lt_of_not_ge hh⟩
    · intro i hi hj; omega

theorem radial_attainment (r : ℕ → ℝ) (n : ℕ) (t : ℝ) (hs : Monotone r) :
    ∃ k ≤ n, radialPotential r n t = (k:ℝ)*t+tailSum r n k := by
  obtain ⟨k,hk,hleft,hright⟩ := threshold_exists r n t hs
  refine ⟨k,hk,?_⟩
  unfold radialPotential tailSum
  have hsplit : range n = range k ∪ (range n).filter (fun i => k ≤ i) := by
    ext i; simp; omega
  have hd : Disjoint (range k) ((range n).filter fun i => k ≤ i) := by
    apply disjoint_left.mpr
    intro i hi hj
    exact (not_lt_of_ge (mem_filter.mp hj).2) (mem_range.mp hi)
  conv_lhs => rw [hsplit,sum_union hd]
  have hl : (∑ i ∈ range k, max t (r i)) = ∑ _i ∈ range k,t := by
    apply sum_congr rfl
    intro i hi; exact max_eq_left (hleft i (mem_range.mp hi))
  have hr : (∑ i ∈ (range n).filter (fun i => k ≤ i), max t (r i)) =
      ∑ i ∈ (range n).filter (fun i => k ≤ i), r i := by
    apply sum_congr rfl
    intro i hi
    exact max_eq_right (hright i (mem_filter.mp hi).2 (mem_range.mp (mem_filter.mp hi).1))
  rw [hl,hr,sum_const,card_range,nsmul_eq_mul]

def radiusHistory (r : ℕ → ℝ) (n j : ℕ) : Option ℝ :=
    if j < n then some (tailSum r n (n-1-j)) else none
theorem sorted_radius_comparator (r : ℕ → ℝ) (n : ℕ) (t : ℝ) (hs : Monotone r) :
    recur (radiusHistory r n) t (fun _=>0) n = radialPotential r n t := by
  obtain ⟨hmax,hin⟩ := recur_is_max (radiusHistory r n) t (fun _=>0) n
  have htail : tailSum r n n=0 := by
    unfold tailSum
    apply sum_eq_zero
    intro i hi
    have h := mem_filter.mp hi
    have h' := mem_range.mp h.1
    omega
  have hupper : recur (radiusHistory r n) t (fun _=>0) n ≤ radialPotential r n t := by
    rcases (clean_lines _ t n _).mp hin with h | ⟨j,hj,u,hu,hz⟩
    · rw [h]
      have hh := line_below_radial r n n le_rfl t
      simpa [htail] using hh
    · have hu' : u=tailSum r n (n-1-j) := by
        simpa [radiusHistory,hj] using hu.symm
      rw [hz,hu']
      have hh := line_below_radial r n (n-1-j) (by omega) t
      simpa [add_comm] using hh
  obtain ⟨k,hk,hr⟩ := radial_attainment r n t hs
  have hlower : radialPotential r n t ≤ recur (radiusHistory r n) t (fun _=>0) n := by
    by_cases he : k=n
    · rw [hr,he,htail,add_zero]
      exact hmax _ ((clean_lines _ t n _).mpr (Or.inl rfl))
    · let j := n-1-k
      have hj : j < n := by dsimp [j]; omega
      have hjk : n-1-j=k := by dsimp [j]; omega
      have hh : radiusHistory r n j=some (tailSum r n k) := by simp [radiusHistory,hj,hjk]
      have hm : tailSum r n k+(k:ℝ)*t ∈ lines (radiusHistory r n) t (fun _=>0) n := by
        apply (clean_lines _ t n _).mpr
        exact Or.inr ⟨j,hj,_,hh,by rw [hjk]⟩
      rw [hr,add_comm]
      exact hmax _ hm
  exact le_antisymm hupper hlower

theorem recur_prefix_eq (a b : ℕ → Option ℝ) (t : ℝ) (w : ℕ → ℝ) (n : ℕ)
    (h : ∀ j < n, a j=b j) : recur a t w n = recur b t w n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [recur,recur,ih (fun j hj => h j (by omega)),h n (by omega)]
theorem recur_zero_tail (a : ℕ → Option ℝ) (t : ℝ) (m k : ℕ)
    (ha : ∀ j, m ≤ j → a j=none) :
    recur a t (fun _=>0) (m+k) = recur a t (fun _=>0) m+(k:ℝ)*t := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show m+(k+1)=m+k+1 by omega,recur,ha (m+k) (by omega),cap,ih]
    push_cast; ring
theorem radius_with_zeros (r : ℕ → ℝ) (m z : ℕ) (t : ℝ) (hs : Monotone r) :
    recur (radiusHistory r m) t (fun _=>0) (m+z) =
      (z:ℝ)*t+radialPotential r m t := by
  rw [recur_zero_tail _ _ m z (fun j hj => by simp [radiusHistory,not_lt_of_ge hj]),
    sorted_radius_comparator r m t hs,add_comm]
theorem total_potential_error (a : ℕ → Option ℝ) (t : ℝ) (w v : ℕ → ℝ)
    (n : ℕ) (B C : ℝ) (hB : 0 ≤ B) (hM : ∀ k ≤ n, |cumulative w k| ≤ B)
    (hC : |cumulative v n| ≤ C) :
    |(recur a t w n+cumulative v n)-recur a t (fun _=>0) n|≤2*B+C := by
  have h := max_error a t w n B hB hM
  calc
    _ = |(recur a t w n-recur a t (fun _=>0) n)+cumulative v n| := by congr 1; ring
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add h hC)

open scoped ComplexConjugate

noncomputable def schur (z α : ℂ) : ℂ := (z-conj α)/(1-α*z)
theorem schur_difference (z α : ℂ) :
    Complex.normSq (1-α*z)-Complex.normSq (z-conj α) =
      (1-Complex.normSq z)*(1-Complex.normSq α) := by
  simp [Complex.normSq_apply,Complex.sub_re,Complex.sub_im,Complex.mul_re,Complex.mul_im]
  ring

theorem schur_denominator_ne (z α : ℂ) (hz : ‖z‖ < 1) (ha : ‖α‖ < 1) :
    1-α*z ≠ 0 := by
  by_contra h
  have hh : α*z=1 := by linear_combination -h
  have hn := congrArg norm hh
  rw [norm_mul,norm_one] at hn
  have hp : ‖α‖*‖z‖ < 1 := by
    calc
      _ ≤ ‖α‖*1 := mul_le_mul_of_nonneg_left hz.le (norm_nonneg _)
      _ < 1 := by simpa using ha
  linarith
theorem schur_contracts (z α : ℂ) (hz : ‖z‖ < 1) (ha : ‖α‖ < 1) :
    ‖schur z α‖ < 1 := by
  have hd := schur_denominator_ne z α hz ha
  have hh := schur_difference z α
  simp only [Complex.normSq_eq_norm_sq] at hh
  have hpos : 0 < (1-‖z‖^2)*(1-‖α‖^2) := by
    apply mul_pos
    · nlinarith [norm_nonneg z]
    · nlinarith [norm_nonneg α]
  have hlt : ‖z-conj α‖ < ‖1-α*z‖ := by
    nlinarith [norm_nonneg (z-conj α),norm_nonneg (1-α*z)]
  rw [schur,norm_div]
  exact (div_lt_one (norm_pos_iff.mpr hd)).mpr hlt
theorem szego_ratio (φ ψ z α : ℂ) (hψ : ψ ≠ 0) (hden : 1-α*z*(φ/ψ) ≠ 0) :
    (z*φ-conj α*ψ)/(ψ-α*z*φ) = schur (z*(φ/ψ)) α := by
  have hd : ψ-α*z*φ ≠ 0 := by
    intro h
    apply hden
    field_simp
    linear_combination h
  unfold schur
  field_simp

noncomputable def logWeight (α : ℂ) : Option ℝ :=
    if α=0 then none else some (Real.log ‖α‖)
noncomputable def numeratorDefect (z α b : ℂ) : ℝ :=
    Real.log ‖z*b-conj α‖ - cap (Real.log ‖b‖+Real.log ‖z‖) (logWeight α)
noncomputable def denominatorDefect (z α b : ℂ) : ℝ := Real.log ‖1-α*(z*b)‖
theorem exact_log_schur (z α b : ℂ) (hn : z*b-conj α ≠ 0) (hd : 1-α*(z*b) ≠ 0) :
    Real.log ‖schur (z*b) α‖ =
      cap (Real.log ‖b‖+Real.log ‖z‖) (logWeight α) +
        numeratorDefect z α b - denominatorDefect z α b := by
  rw [schur,norm_div,Real.log_div (norm_ne_zero_iff.mpr hn) (norm_ne_zero_iff.mpr hd)]
  unfold numeratorDefect denominatorDefect
  ring
theorem zero_alpha_defect (z b : ℂ) (hz : z ≠ 0) (hb : b ≠ 0) :
    numeratorDefect z 0 b = 0 := by
  unfold numeratorDefect logWeight
  simp [cap,Real.log_mul (norm_ne_zero_iff.mpr hz) (norm_ne_zero_iff.mpr hb)]
  ring

theorem clean_convex (a : ℕ → Option ℝ) (n : ℕ) :
    ConvexOn ℝ Set.univ (fun t : ℝ => recur a t (fun _=>0) n) := by
  induction n with
  | zero => exact convexOn_const 0 convex_univ
  | succ n ih =>
      have h : ConvexOn ℝ Set.univ (fun t : ℝ => recur a t (fun _=>0) n+t) :=
        ih.add (convexOn_id convex_univ)
      cases he : a n with
      | none =>
        simpa [recur,cap,he] using h
      | some u =>
        have hc : ConvexOn ℝ Set.univ (fun _ : ℝ => u) := convexOn_const u convex_univ
        have hm := h.sup hc
        simpa [recur,cap,he] using hm
theorem clean_slope_bound (a : ℕ → Option ℝ) (n : ℕ) (x y : ℝ) (hxy : x ≤ y) :
    0 ≤ recur a y (fun _=>0) n-recur a x (fun _=>0) n ∧
      recur a y (fun _=>0) n-recur a x (fun _=>0) n ≤ (n:ℝ)*(y-x) := by
  induction n with
  | zero => simp [recur]
  | succ n ih =>
      have h1 : recur a x (fun _=>0) n+x ≤ recur a y (fun _=>0) n+y := by linarith [ih.1]
      have h2 : (recur a y (fun _=>0) n+y)-(recur a x (fun _=>0) n+x) ≤ ((n+1:ℕ):ℝ)*(y-x) := by
        push_cast; nlinarith [ih.2]
      cases he : a n with
      | none => simp only [recur,cap,he,add_zero]; exact ⟨by linarith,h2⟩
      | some u =>
        simp only [recur,cap,he,add_zero]
        refine ⟨sub_nonneg.mpr (max_le_max h1 le_rfl),?_⟩
        have hh := max_sub_max_le_max (recur a y (fun _=>0) n+y) u (recur a x (fun _=>0) n+x) u
        apply hh.trans
        rw [sub_self]
        exact max_le h2 (mul_nonneg (by positivity) (sub_nonneg.mpr hxy))
end OPUCTropical
#print axioms OPUCTropical.lines_nonempty
#print axioms OPUCTropical.recur_is_max
#print axioms OPUCTropical.lines_exact
#print axioms OPUCTropical.zero_cumulative
#print axioms OPUCTropical.clean_lines
#print axioms OPUCTropical.max_error
#print axioms OPUCTropical.clean_outside
#print axioms OPUCTropical.line_below_radial
#print axioms OPUCTropical.threshold_exists
#print axioms OPUCTropical.radial_attainment
#print axioms OPUCTropical.sorted_radius_comparator
#print axioms OPUCTropical.recur_prefix_eq
#print axioms OPUCTropical.recur_zero_tail
#print axioms OPUCTropical.radius_with_zeros
#print axioms OPUCTropical.total_potential_error
#print axioms OPUCTropical.schur_difference
#print axioms OPUCTropical.schur_denominator_ne
#print axioms OPUCTropical.schur_contracts
#print axioms OPUCTropical.szego_ratio
#print axioms OPUCTropical.exact_log_schur
#print axioms OPUCTropical.zero_alpha_defect
#print axioms OPUCTropical.clean_convex
#print axioms OPUCTropical.clean_slope_bound
