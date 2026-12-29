import Mathlib.Tactic
open Finset BigOperators
namespace SelectorPeriod
def bitVal (b : Bool) : ℕ := if b then 1 else 0
def wordValue {n : ℕ} (a : Fin n → Bool) : ℕ := ∑ j, bitVal (a j)*2^j.val
theorem wordValue_cons {n : ℕ} (b : Bool) (a : Fin n → Bool) :
    wordValue (Fin.cons (α := fun _ : Fin (n+1) => Bool) b a) =
      bitVal b + 2*wordValue a := by
  unfold wordValue
  rw [Fin.sum_univ_succ]
  simp only [Fin.cons_zero,Fin.val_zero,pow_zero,mul_one,Fin.cons_succ,Fin.val_succ,pow_succ]
  rw [mul_sum]
  congr 1
  apply sum_congr rfl; intro i _; ring
theorem binary_word (n d : ℕ) (hd : d < 2^n) :
    ∃ a : Fin n → Bool, wordValue a = d := by
  induction n generalizing d with
  | zero =>
    refine ⟨fun j => Fin.elim0 j,?_⟩
    simp [wordValue]
    omega
  | succ n ih =>
    have hh : d/2 < 2^n := by rw [pow_succ] at hd; omega
    obtain ⟨a,ha⟩ := ih (d/2) hh
    let b := (d%2 == 1)
    have hb : bitVal b = d%2 := by
      unfold bitVal b
      by_cases h : d%2=1
      · simp [h]
      · have hz : d%2=0 := by omega
        simp [hz]
    refine ⟨Fin.cons b a,?_⟩
    rw [wordValue_cons,hb,ha]
    omega

variable (n : ℕ)
abbrev Row := Sum (Fin n) (Sum Unit (Fin (n+1) × Bool))
abbrev Col := Fin (n+1) × Bool × Bool
def A : Matrix (Row n) (Col n) ℤ := fun r c =>
  match r with
  | .inl j => if c.2.2 then 0 else if c.1=j.succ then 1 else if c.1=j.castSucc then -2 else 0
  | .inr (.inl _) => if c.2.1 && !c.2.2 then 1 else 0
  | .inr (.inr j) => if c.1=j.1 ∧ c.2.1=j.2 then 1 else 0

theorem row_count : Fintype.card (Row n)=3*(n+1) := by simp [Row]; omega
theorem col_count : Fintype.card (Col n)=4*(n+1) := by simp [Col]; omega
theorem coefficient_set (r : Row n) (c : Col n) :
    A n r c ∈ ({-2,-1,0,1}:Finset ℤ) := by
  rcases r with j | (_|j)
  · simp only [A]; split_ifs <;> decide
  · simp only [A]; split_ifs <;> decide
  · simp only [A]; split_ifs <;> decide

def X (z : Col n → ℕ) (j : Fin (n+1)) : ℕ := z (j,false,false)+z (j,true,false)
def matrixEval (z : Col n → ℕ) (r : Row n) : ℤ := ∑ c, A n r c*(z c:ℤ)
def rhs (a : Fin (n+1) → Bool) (M d : ℕ) (r : Row n) : ℤ :=
  match r with
  | .inl _ => 0
  | .inr (.inl _) => (d*M:ℕ)
  | .inr (.inr (j,e)) => if e=a j then (d*2^j.val*M:ℕ) else 0
def feasible (a : Fin (n+1) → Bool) (M d : ℕ) (z : Col n → ℕ) : Prop :=
  ∀ r, matrixEval n z r = rhs n a M d r

theorem rec_eval (z : Col n → ℕ) (j : Fin n) :
    matrixEval n z (.inl j) = (X n z j.succ:ℤ)-2*(X n z j.castSucc:ℤ) := by
  unfold matrixEval
  rw [Fintype.sum_prod_type]
  simp only [Fintype.sum_prod_type,A]
  simp only [Fintype.sum_bool]
  simp only [Bool.false_eq_true,if_false,if_true,zero_mul]
  have hne : j.succ ≠ j.castSucc := by
    intro h
    have hh := congrArg Fin.val h
    simp at hh
  have he : ∀ i : Fin (n+1), (if i=j.succ then (1:ℤ) else if i=j.castSucc then -2 else 0) =
    (if i=j.succ then 1 else 0)+(if i=j.castSucc then -2 else 0) := by
    intro i; split_ifs with h1 h2 <;> simp_all
  simp_rw [he,add_mul]
  simp_rw [ite_mul,zero_mul,one_mul]
  simp [sum_add_distrib,X]
  ring

theorem out_eval (z : Col n → ℕ) :
    matrixEval n z (.inr (.inl ())) = ∑ j, (z (j,true,false):ℤ) := by
  unfold matrixEval
  rw [Fintype.sum_prod_type]
  simp [Fintype.sum_prod_type,A]
theorem sel_eval (z : Col n → ℕ) (j : Fin (n+1)) (e : Bool) :
    matrixEval n z (.inr (.inr (j,e))) = (z (j,e,false):ℤ)+z (j,e,true) := by
  unfold matrixEval
  rw [Fintype.sum_prod_type]
  cases e <;> simp [Fintype.sum_prod_type,A,ite_and,add_comm]

theorem rec_solution (a : Fin (n+1) → Bool) (M d : ℕ) (z : Col n → ℕ)
    (hz : feasible n a M d z) (j : Fin (n+1)) :
    X n z j = 2^j.val*X n z 0 := by
  induction j using Fin.induction with
  | zero => simp
  | succ j ih =>
    have hr := hz (.inl j)
    rw [rec_eval] at hr
    change (X n z j.succ:ℤ)-2*(X n z j.castSucc:ℤ) = 0 at hr
    have h : X n z j.succ = 2*X n z j.castSucc := by omega
    rw [h,ih]
    simp [pow_succ]; ring

theorem disabled (a : Fin (n+1) → Bool) (M d : ℕ) (z : Col n → ℕ)
    (hz : feasible n a M d z) (j : Fin (n+1)) (e : Bool) (he : e ≠ a j) :
    z (j,e,false)=0 ∧ z (j,e,true)=0 := by
  have h := hz (.inr (.inr (j,e)))
  rw [sel_eval] at h
  simp [rhs,he] at h
  omega

theorem selected_value (a : Fin (n+1) → Bool) (M d : ℕ) (z : Col n → ℕ)
    (hz : feasible n a M d z) (j : Fin (n+1)) :
    z (j,true,false) = bitVal (a j)*2^j.val*X n z 0 := by
  have hr := rec_solution n a M d z hz j
  cases h : a j with
  | false =>
      have he : true ≠ a j := by simp [h]
      have hd := (disabled n a M d z hz j true he).1
      simp [bitVal,hd]
  | true =>
      have he : false ≠ a j := by simp [h]
      have hd := (disabled n a M d z hz j false he).1
      simp [X,hd] at hr
      simpa [bitVal,h] using hr

theorem feasible_implies_product (a : Fin (n+1) → Bool) (M d : ℕ) (z : Col n → ℕ)
    (hz : feasible n a M d z) :
    d*M = wordValue a*X n z 0 := by
  have ho := hz (.inr (.inl ()))
  rw [out_eval] at ho
  change (∑ j : Fin (n+1), (z (j,true,false):ℤ)) = (d*M:ℕ) at ho
  have hc : (∑ j : Fin (n+1), z (j,true,false)) = d*M := by exact_mod_cast ho
  rw [← hc]
  simp only [selected_value n a M d z hz,wordValue, sum_mul]

def witness (a : Fin (n+1) → Bool) (M d T : ℕ) (c : Col n) : ℕ :=
  if c.2.1 = a c.1 then
    if c.2.2 then 2^c.1.val*(d*M-T) else 2^c.1.val*T
  else 0

theorem witness_X (a : Fin (n+1) → Bool) (M d T : ℕ) (j : Fin (n+1)) :
    X n (witness n a M d T) j = 2^j.val*T := by
  cases h : a j <;> simp [X,witness,h]

theorem witness_feasible (a : Fin (n+1) → Bool) (M d T : ℕ)
    (hT : T ≤ d*M) (hprod : wordValue a*T=d*M) :
    feasible n a M d (witness n a M d T) := by
  intro r
  rcases r with j | (_|⟨j,e⟩)
  · rw [rec_eval,witness_X,witness_X]
    simp [rhs,pow_succ]
    ring
  · rw [out_eval]
    have he : ∀ j : Fin (n+1), witness n a M d T (j,true,false) =
        bitVal (a j)*2^j.val*T := by
      intro j; cases h : a j <;> simp [witness,bitVal,h]
    simp only [he,rhs]
    exact_mod_cast (show (∑ j : Fin (n+1), bitVal (a j)*2^j.val*T)=d*M by
      rw [← sum_mul]; exact hprod)
  · rw [sel_eval]
    by_cases he : e=a j
    · simp only [rhs,witness,he,if_true,if_false,Bool.false_eq_true]
      have h : 2^j.val*T + 2^j.val*(d*M-T) = d*2^j.val*M := by
        rw [← Nat.mul_add,Nat.add_sub_of_le hT]; ring
      exact_mod_cast h
    · simp [rhs,witness,he]

theorem witness_bound (a : Fin (n+1) → Bool) (M d T : ℕ)
    (hT : T ≤ d*M) (c : Col n) :
    witness n a M d T c ≤ 2^c.1.val*(d*M) := by
  unfold witness
  split_ifs
  · exact Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  · exact Nat.mul_le_mul_left _ hT
  · exact Nat.zero_le _

theorem endpoint_feasible (a : Fin (n+1) → Bool) (M : ℕ) (hd : 0 < wordValue a) :
    feasible n a M (wordValue a) (witness n a M (wordValue a) M) := by
  apply witness_feasible
  · have hh := Nat.mul_le_mul_right M (show 1 ≤ wordValue a by omega)
    simpa using hh
  · rfl
theorem middle_iff_dvd (a : Fin (n+1) → Bool) (M : ℕ) (hd : 0 < wordValue a) :
    (∃ z, feasible n a M 1 z) ↔ wordValue a ∣ M := by
  constructor
  · rintro ⟨z,hz⟩
    refine ⟨X n z 0,?_⟩
    simpa using feasible_implies_product n a M 1 z hz
  · rintro ⟨T,hT⟩
    refine ⟨witness n a M 1 T,witness_feasible n a M 1 T ?_ ?_⟩
    · have hh := Nat.mul_le_mul_right T (show 1 ≤ wordValue a by omega)
      simp only [one_mul] at hh ⊢
      omega
    · simp [hT]

def feasibleRhs (b : Row n → ℤ) : Prop := ∃ z : Col n → ℕ, ∀ r, matrixEval n z r=b r
def feasibleBox (U : ℕ) (b : Row n → ℤ) : Prop :=
    ∃ z : Col n → ℕ, (∀ c, z c ≤ U) ∧ ∀ r, matrixEval n z r=b r

def lineConvex (M : ℕ) (F : (Row n → ℤ) → Prop) : Prop :=
    ∀ v : Row n → ℤ, ∃ C : Set ℝ, Convex ℝ C ∧
      ∀ t : ℤ, (t:ℝ)∈C ↔ F (fun r => t*(M:ℤ)*v r)
theorem line_closure (M d : ℕ) (hd : 0 < d)
    (F : (Row n → ℤ) → Prop) (h : lineConvex n M F)
    (v : Row n → ℤ) (h0 : F (fun _ => 0)) (hD : F (fun r => (d:ℤ)*(M:ℤ)*v r)) :
    F (fun r => (M:ℤ)*v r) := by
  obtain ⟨C,hC,hmem⟩ := h v
  have h0' : (0:ℝ) ∈ C := by
    have hh := (hmem 0).mpr (by simpa using h0)
    simpa using hh
  have hd' : (d:ℝ) ∈ C := by exact_mod_cast (hmem (d:ℤ)).mpr hD
  have hdR : 0 < (d:ℝ) := by exact_mod_cast hd
  have h1 : (1:ℝ) ∈ C := by
    have h := hC h0' hd' (show 0 ≤ 1-1/(d:ℝ) from by
      have hh : 1/(d:ℝ) ≤ 1 := (div_le_one hdR).mpr (by exact_mod_cast hd)
      linarith) (div_nonneg (by norm_num) hdR.le) (by ring : (1-1/(d:ℝ))+1/(d:ℝ)=1)
    simp only [smul_eq_mul,mul_zero,zero_add] at h
    have he : (1/(d:ℝ))*(d:ℝ)=1 := by field_simp
    rwa [he] at h
  have hh := (hmem 1).mp (by simpa using h1)
  simpa using hh

theorem rhs_scaled (a : Fin (n+1) → Bool) (M d : ℕ) (r : Row n) :
    rhs n a M d r = (d:ℤ)*(M:ℤ)*rhs n a 1 1 r := by
  rcases r with j | (_|⟨j,e⟩)
  · simp [rhs]
  · simp [rhs]
  · by_cases he : e=a j
    · simp [rhs,he]; ring
    · simp [rhs,he]

theorem origin_feasible : feasibleRhs n (fun _ => 0) := by
  refine ⟨fun _=>0,?_⟩
  intro r; simp [matrixEval]
theorem origin_box (U : ℕ) : feasibleBox n U (fun _ => 0) := by
  refine ⟨fun _=>0,fun _ => Nat.zero_le _,?_⟩
  intro r; simp [matrixEval]
theorem arbitrary_d_divides_period (M : ℕ) (hM : lineConvex n M (feasibleRhs n))
    (d : ℕ) (hd : 0 < d) (hdlt : d < 2^(n+1)) : d ∣ M := by
  obtain ⟨a,ha⟩ := binary_word (n+1) d hdlt
  have hp : 0 < wordValue a := by omega
  have he := endpoint_feasible n a M hp
  rw [ha] at he
  have hD : feasibleRhs n (fun r => (d:ℤ)*(M:ℤ)*rhs n a 1 1 r) := by
    refine ⟨witness n a M d M,?_⟩
    intro r
    change matrixEval n (witness n a M d M) r = (d:ℤ)*(M:ℤ)*rhs n a 1 1 r
    rw [← rhs_scaled]
    exact he r
  obtain ⟨z,hz⟩ := line_closure n M d hd (feasibleRhs n) hM (rhs n a 1 1) (origin_feasible n) hD
  have hh : feasible n a M 1 z := by
    intro r
    rw [rhs_scaled]
    simpa using hz r
  rw [← ha]
  exact (middle_iff_dvd n a M hp).mp ⟨z,hh⟩

def periodLower : ℕ := (range (2^(n+1))).filter (fun i => 0 < i) |>.lcm id
theorem lcm_divides_period (M : ℕ) (hM : lineConvex n M (feasibleRhs n)) :
    periodLower n ∣ M := by
  apply Finset.lcm_dvd
  intro d hd
  exact arbitrary_d_divides_period n M hM d (mem_filter.mp hd).2 (mem_range.mp (mem_filter.mp hd).1)
theorem unbounded_period_lower (M : ℕ) (hMpos : 0 < M) (hM : lineConvex n M (feasibleRhs n)) :
    periodLower n ≤ M := Nat.le_of_dvd hMpos (lcm_divides_period n M hM)

def boundU : ℕ := 2^(2*(n+1))*periodLower n
theorem bounded_period_lower (M : ℕ) (hMpos : 0 < M)
    (hM : lineConvex n M (feasibleBox n (boundU n))) : periodLower n ≤ M := by
  by_contra hn
  have hlt : M < periodLower n := by omega
  have hdiv : ∀ d ∈ (range (2^(n+1))).filter (fun i => 0 < i), d ∣ M := by
    intro d hd
    have hd0 := (mem_filter.mp hd).2
    have hdlt := mem_range.mp (mem_filter.mp hd).1
    obtain ⟨a,ha⟩ := binary_word (n+1) d hdlt
    have hp : 0 < wordValue a := by omega
    have he := endpoint_feasible n a M hp
    rw [ha] at he
    have hD : feasibleBox n (boundU n) (fun r => (d:ℤ)*(M:ℤ)*rhs n a 1 1 r) := by
      refine ⟨witness n a M d M,?_,?_⟩
      · intro c
        have h1 := witness_bound n a M d M (by
          have h := Nat.mul_le_mul_right M (show 1 ≤ d by omega)
          simpa using h) c
        have h2 : 2^c.1.val ≤ 2^(n+1) := Nat.pow_le_pow_right (by norm_num) c.1.isLt.le
        have h3 : d*M ≤ 2^(n+1)*periodLower n := Nat.mul_le_mul hdlt.le hlt.le
        refine h1.trans ((Nat.mul_le_mul h2 h3).trans ?_)
        unfold boundU
        rw [← Nat.mul_assoc,← pow_add,← two_mul]
      · intro r
        change matrixEval n (witness n a M d M) r = (d:ℤ)*(M:ℤ)*rhs n a 1 1 r
        rw [← rhs_scaled]
        exact he r
    obtain ⟨z,_,hz⟩ := line_closure n M d hd0 (feasibleBox n (boundU n)) hM
      (rhs n a 1 1) (origin_box n _) hD
    have hh : feasible n a M 1 z := by
      intro r; rw [rhs_scaled]; simpa using hz r
    rw [← ha]
    exact (middle_iff_dvd n a M hp).mp ⟨z,hh⟩
  have hh : periodLower n ∣ M := Finset.lcm_dvd hdiv
  exact hn (Nat.le_of_dvd hMpos hh)
end SelectorPeriod
#print axioms SelectorPeriod.wordValue_cons
#print axioms SelectorPeriod.binary_word
#print axioms SelectorPeriod.row_count
#print axioms SelectorPeriod.col_count
#print axioms SelectorPeriod.coefficient_set
#print axioms SelectorPeriod.rec_eval
#print axioms SelectorPeriod.out_eval
#print axioms SelectorPeriod.sel_eval
#print axioms SelectorPeriod.rec_solution
#print axioms SelectorPeriod.disabled
#print axioms SelectorPeriod.selected_value
#print axioms SelectorPeriod.feasible_implies_product
#print axioms SelectorPeriod.witness_X
#print axioms SelectorPeriod.witness_feasible
#print axioms SelectorPeriod.witness_bound
#print axioms SelectorPeriod.endpoint_feasible
#print axioms SelectorPeriod.middle_iff_dvd
#print axioms SelectorPeriod.line_closure
#print axioms SelectorPeriod.rhs_scaled
#print axioms SelectorPeriod.origin_feasible
#print axioms SelectorPeriod.origin_box
#print axioms SelectorPeriod.arbitrary_d_divides_period
#print axioms SelectorPeriod.lcm_divides_period
#print axioms SelectorPeriod.unbounded_period_lower
#print axioms SelectorPeriod.bounded_period_lower
