import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Data.Complex.Basic
namespace FibonacciChild
open Finset

def entry (xs : List ℤ) (i : ℕ) : ℤ := (xs[i]?).getD 0

def grow (step : ℕ → List ℤ → ℤ) : ℕ → List ℤ
  | 0 => [1]
  | n+1 => let xs := grow step n
           xs ++ [step n xs]

def coeff (step : ℕ → List ℤ → ℤ) (n : ℕ) : ℤ := entry (grow step n) n

theorem grow_length (step : ℕ → List ℤ → ℤ) (n : ℕ) :
    (grow step n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [grow,ih]

theorem grow_entry (step : ℕ → List ℤ → ℤ) (n i : ℕ) (hi : i ≤ n) :
    entry (grow step n) i = coeff step i := by
  induction n with
  | zero =>
    have he : i=0 := by omega
    subst i
    rfl
  | succ n ih =>
    by_cases he : i=n+1
    · subst i; rfl
    · have hh : i < (grow step n).length := by rw [grow_length]; omega
      rw [grow,entry,List.getElem?_append_left hh]
      exact ih (by omega)

theorem coeff_succ (step : ℕ → List ℤ → ℤ) (n : ℕ) :
    coeff step (n+1)=step n (grow step n) := by
  unfold coeff
  rw [grow,entry,List.getElem?_append_right (by rw [grow_length])]
  simp [grow_length]

theorem coeff_zero (step : ℕ → List ℤ → ℤ) : coeff step 0=1 := rfl

def cubicStep (r : ℤ) (n : ℕ) (xs : List ℤ) : ℤ :=
  r * ∑ i ∈ range (n+1), ∑ j ∈ range (n-i+1),
    entry xs i * entry xs j * entry xs (n-i-j)

def C (r : ℤ) (n : ℕ) : ℤ := coeff (cubicStep r) n

theorem C_zero (r : ℤ) : C r 0=1 := rfl
theorem C_succ (r : ℤ) (n : ℕ) :
    C r (n+1) = r * ∑ i ∈ range (n+1), ∑ j ∈ range (n-i+1),
      C r i * C r j * C r (n-i-j) := by
  rw [C,coeff_succ,cubicStep]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  have hi' := Finset.mem_range.mp hi
  have hj' := Finset.mem_range.mp hj
  rw [grow_entry _ n i (by omega),grow_entry _ n j (by omega),grow_entry _ n (n-i-j) (by omega)]
  rfl

def first (q r : ℤ) (c : ℕ → ℤ) (n : ℕ) : ℤ :=
  r*((∑ i ∈ range (n+1), c i * c (n-i)) + (∑ i ∈ range (n+1), c i*q^(n-i)))

def childStep (q r : ℤ) (c : ℕ → ℤ) (n : ℕ) (xs : List ℤ) : ℤ :=
  ∑ j ∈ range (n+1), first q r c j * entry xs (n-j)

def child (q r : ℤ) (n : ℕ) : ℤ := coeff (childStep q r (C r)) n

theorem child_zero (q r : ℤ) : child q r 0=1 := rfl
theorem child_succ (q r : ℤ) (n : ℕ) :
    child q r (n+1)= ∑ j ∈ range (n+1), first q r (C r) j * child q r (n-j) := by
  rw [child,coeff_succ,childStep]
  apply Finset.sum_congr rfl
  intro j hj
  rw [grow_entry _ n (n-j) (by omega)]
  rfl

theorem first_congr (q r : ℤ) (c d : ℕ → ℤ) (n : ℕ) (he : ∀ i≤n, c i=d i) :
    first q r c n = first q r d n := by
  unfold first
  congr 1
  congr 1 <;> apply Finset.sum_congr rfl <;> intro i hi
  · rw [he i (by have := Finset.mem_range.mp hi; omega),he (n-i) (by omega)]
  · rw [he i (by have := Finset.mem_range.mp hi; omega)]

theorem child_grow_congr (q r : ℤ) (c d : ℕ → ℤ) (n : ℕ) (he : ∀ i≤n, c i=d i) :
    grow (childStep q r c) n = grow (childStep q r d) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [grow]
    rw [ih (fun i hi => he i (by omega))]
    apply congrArg (fun t => grow (childStep q r d) n ++ [t])
    unfold childStep
    apply Finset.sum_congr rfl
    intro j hj
    rw [first_congr q r c d j (fun i hi => he i (by have := Finset.mem_range.mp hj; omega))]

def fairPrefix : List ℤ :=
  grow (childStep 4 1 (entry (grow (cubicStep 1) 12))) 12

def fairCounts : List ℤ := [1,2,11,66,403,2480,15348,95446,596147,3738210,23525299,148535644,940649652]
def fairCCounts : List ℤ := [1,1,3,12,55,273,1428,7752,43263,246675,1430715,8414640,50067108]

theorem Cpref0 : grow (cubicStep 1) 0 = [1] := by
  rfl

theorem Cpref1 : grow (cubicStep 1) 1 = [1,1] := by
  change grow (cubicStep 1) 0 ++ [cubicStep 1 0 (grow (cubicStep 1) 0)] = _
  rw [Cpref0]
  rfl

theorem Cpref2 : grow (cubicStep 1) 2 = [1,1,3] := by
  change grow (cubicStep 1) 1 ++ [cubicStep 1 1 (grow (cubicStep 1) 1)] = _
  rw [Cpref1]
  rfl

theorem Cpref3 : grow (cubicStep 1) 3 = [1,1,3,12] := by
  change grow (cubicStep 1) 2 ++ [cubicStep 1 2 (grow (cubicStep 1) 2)] = _
  rw [Cpref2]
  rfl

theorem Cpref4 : grow (cubicStep 1) 4 = [1,1,3,12,55] := by
  change grow (cubicStep 1) 3 ++ [cubicStep 1 3 (grow (cubicStep 1) 3)] = _
  rw [Cpref3]
  rfl

theorem Cpref5 : grow (cubicStep 1) 5 = [1,1,3,12,55,273] := by
  change grow (cubicStep 1) 4 ++ [cubicStep 1 4 (grow (cubicStep 1) 4)] = _
  rw [Cpref4]
  rfl

theorem Cpref6 : grow (cubicStep 1) 6 = [1,1,3,12,55,273,1428] := by
  change grow (cubicStep 1) 5 ++ [cubicStep 1 5 (grow (cubicStep 1) 5)] = _
  rw [Cpref5]
  rfl

theorem Cpref7 : grow (cubicStep 1) 7 = [1,1,3,12,55,273,1428,7752] := by
  change grow (cubicStep 1) 6 ++ [cubicStep 1 6 (grow (cubicStep 1) 6)] = _
  rw [Cpref6]
  rfl

theorem Cpref8 : grow (cubicStep 1) 8 = [1,1,3,12,55,273,1428,7752,43263] := by
  change grow (cubicStep 1) 7 ++ [cubicStep 1 7 (grow (cubicStep 1) 7)] = _
  rw [Cpref7]
  rfl

theorem Cpref9 : grow (cubicStep 1) 9 = [1,1,3,12,55,273,1428,7752,43263,246675] := by
  change grow (cubicStep 1) 8 ++ [cubicStep 1 8 (grow (cubicStep 1) 8)] = _
  rw [Cpref8]
  rfl

theorem Cpref10 : grow (cubicStep 1) 10 = [1,1,3,12,55,273,1428,7752,43263,246675,1430715] := by
  change grow (cubicStep 1) 9 ++ [cubicStep 1 9 (grow (cubicStep 1) 9)] = _
  rw [Cpref9]
  rfl

theorem Cpref11 : grow (cubicStep 1) 11 = [1,1,3,12,55,273,1428,7752,43263,246675,1430715,8414640] := by
  change grow (cubicStep 1) 10 ++ [cubicStep 1 10 (grow (cubicStep 1) 10)] = _
  rw [Cpref10]
  rfl

theorem Cpref12 : grow (cubicStep 1) 12 = [1,1,3,12,55,273,1428,7752,43263,246675,1430715,8414640,50067108] := by
  change grow (cubicStep 1) 11 ++ [cubicStep 1 11 (grow (cubicStep 1) 11)] = _
  rw [Cpref11]
  rfl

theorem Bpref0 : grow (childStep 4 1 (entry fairCCounts)) 0 = [1] := by
  rfl

theorem Bpref1 : grow (childStep 4 1 (entry fairCCounts)) 1 = [1,2] := by
  change grow (childStep 4 1 (entry fairCCounts)) 0 ++ [childStep 4 1 (entry fairCCounts) 0 (grow (childStep 4 1 (entry fairCCounts)) 0)] = _
  rw [Bpref0]
  rfl

theorem Bpref2 : grow (childStep 4 1 (entry fairCCounts)) 2 = [1,2,11] := by
  change grow (childStep 4 1 (entry fairCCounts)) 1 ++ [childStep 4 1 (entry fairCCounts) 1 (grow (childStep 4 1 (entry fairCCounts)) 1)] = _
  rw [Bpref1]
  rfl

theorem Bpref3 : grow (childStep 4 1 (entry fairCCounts)) 3 = [1,2,11,66] := by
  change grow (childStep 4 1 (entry fairCCounts)) 2 ++ [childStep 4 1 (entry fairCCounts) 2 (grow (childStep 4 1 (entry fairCCounts)) 2)] = _
  rw [Bpref2]
  rfl

theorem Bpref4 : grow (childStep 4 1 (entry fairCCounts)) 4 = [1,2,11,66,403] := by
  change grow (childStep 4 1 (entry fairCCounts)) 3 ++ [childStep 4 1 (entry fairCCounts) 3 (grow (childStep 4 1 (entry fairCCounts)) 3)] = _
  rw [Bpref3]
  rfl

theorem Bpref5 : grow (childStep 4 1 (entry fairCCounts)) 5 = [1,2,11,66,403,2480] := by
  change grow (childStep 4 1 (entry fairCCounts)) 4 ++ [childStep 4 1 (entry fairCCounts) 4 (grow (childStep 4 1 (entry fairCCounts)) 4)] = _
  rw [Bpref4]
  rfl

theorem Bpref6 : grow (childStep 4 1 (entry fairCCounts)) 6 = [1,2,11,66,403,2480,15348] := by
  change grow (childStep 4 1 (entry fairCCounts)) 5 ++ [childStep 4 1 (entry fairCCounts) 5 (grow (childStep 4 1 (entry fairCCounts)) 5)] = _
  rw [Bpref5]
  rfl

theorem Bpref7 : grow (childStep 4 1 (entry fairCCounts)) 7 = [1,2,11,66,403,2480,15348,95446] := by
  change grow (childStep 4 1 (entry fairCCounts)) 6 ++ [childStep 4 1 (entry fairCCounts) 6 (grow (childStep 4 1 (entry fairCCounts)) 6)] = _
  rw [Bpref6]
  rfl

theorem Bpref8 : grow (childStep 4 1 (entry fairCCounts)) 8 = [1,2,11,66,403,2480,15348,95446,596147] := by
  change grow (childStep 4 1 (entry fairCCounts)) 7 ++ [childStep 4 1 (entry fairCCounts) 7 (grow (childStep 4 1 (entry fairCCounts)) 7)] = _
  rw [Bpref7]
  rfl

theorem Bpref9 : grow (childStep 4 1 (entry fairCCounts)) 9 = [1,2,11,66,403,2480,15348,95446,596147,3738210] := by
  change grow (childStep 4 1 (entry fairCCounts)) 8 ++ [childStep 4 1 (entry fairCCounts) 8 (grow (childStep 4 1 (entry fairCCounts)) 8)] = _
  rw [Bpref8]
  rfl

theorem Bpref10 : grow (childStep 4 1 (entry fairCCounts)) 10 = [1,2,11,66,403,2480,15348,95446,596147,3738210,23525299] := by
  change grow (childStep 4 1 (entry fairCCounts)) 9 ++ [childStep 4 1 (entry fairCCounts) 9 (grow (childStep 4 1 (entry fairCCounts)) 9)] = _
  rw [Bpref9]
  rfl

theorem Bpref11 : grow (childStep 4 1 (entry fairCCounts)) 11 = [1,2,11,66,403,2480,15348,95446,596147,3738210,23525299,148535644] := by
  change grow (childStep 4 1 (entry fairCCounts)) 10 ++ [childStep 4 1 (entry fairCCounts) 10 (grow (childStep 4 1 (entry fairCCounts)) 10)] = _
  rw [Bpref10]
  rfl

theorem Bpref12 : grow (childStep 4 1 (entry fairCCounts)) 12 = [1,2,11,66,403,2480,15348,95446,596147,3738210,23525299,148535644,940649652] := by
  change grow (childStep 4 1 (entry fairCCounts)) 11 ++ [childStep 4 1 (entry fairCCounts) 11 (grow (childStep 4 1 (entry fairCCounts)) 11)] = _
  rw [Bpref11]
  rfl

theorem fairPrefix_ok : fairPrefix = fairCounts := by
  unfold fairPrefix
  rw [Cpref12]
  change grow (childStep 4 1 (entry fairCCounts)) 12 = fairCounts
  exact Bpref12

theorem fair_count (n : ℕ) (hn : n≤12) :
    child 4 1 n = entry fairCounts n := by
  rw [← fairPrefix_ok]
  unfold fairPrefix
  rw [child_grow_congr 4 1 _ (C 1) 12 (fun i hi => grow_entry _ 12 i hi),grow_entry _ 12 n hn]
  rfl

section SeriesIdentity
variable {R : Type*} [CommRing R]
theorem series_identity (F A q r x : R)
    (hc : F-r*x*F^3=1) (ha : (1-q*x-r*x*F^2)*A=1) :
    ((1-q*x)*(1-r*x*F^2)-r*x*F)*((1-q*x)*F*A)=1-q*x := by
  have h1 : ((1-q*x)*(1-r*x*F^2)-r*x*F)*F = 1-q*x-r*x*F^2 := by
    linear_combination (1-q*x)*hc
  calc
    _ = (1-q*x)*((((1-q*x)*(1-r*x*F^2)-r*x*F)*F)*A) := by ring
    _ = _ := by rw [h1,ha,mul_one]
end SeriesIdentity

def H : Matrix (Fin 7) (Fin 7) ℤ := fun i j => entry fairCounts (i.val+j.val)
def HQ : Matrix (Fin 7) (Fin 7) ℚ := fun i j => (H i j : ℚ)
def lower : Matrix (Fin 7) (Fin 7) ℚ :=
  !![1,0,0,0,0,0,0;
     2,1,0,0,0,0,0;
     11,44/7,1,0,0,0,0;
     66,271/7,177/19,1,0,0,0;
     403,1674/7,2749/38,7255/557,1,0,0;
     2480,1484,10045/19,67767/557,176612/10967,1,0;
     15348,9250,142233/38,554885/557,1947109/10967,20214566/1019835,1]
def diagVec : Fin 7 → ℚ := ![1,7,38/7,557/19,32901/1114,2039670/10967,-41125306/1019835]

set_option maxHeartbeats 2000000 in
theorem decomposition : HQ = lower * Matrix.diagonal diagVec * lower.transpose := by
  ext i j
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal,Matrix.transpose_apply]
  fin_cases i <;> fin_cases j <;>
    norm_num [HQ,H,entry,fairCounts,lower,diagVec,Fin.sum_univ_succ]

theorem lower_triangular : lower.BlockTriangular (OrderDual.toDual : Fin 7 → (Fin 7)ᵒᵈ) := by
  intro i j h
  change i < j at h
  fin_cases i <;> fin_cases j <;> norm_num [lower] at *

theorem lower_det : lower.det=1 := by
  rw [Matrix.det_of_lowerTriangular lower lower_triangular]
  norm_num [lower,Fin.prod_univ_succ]

theorem H_det_rat : HQ.det = -246751836 := by
  rw [decomposition,Matrix.det_mul,Matrix.det_mul,Matrix.det_transpose,lower_det,Matrix.det_diagonal]
  norm_num [diagVec,Fin.prod_univ_succ]

theorem H_det_int : H.det = -246751836 := by
  have he := (Int.castRingHom ℚ).map_det H
  change (H.det : ℚ) = HQ.det at he
  rw [H_det_rat] at he
  exact_mod_cast he

theorem actual_child_hankel :
    Matrix.det (fun i j : Fin 7 => child 4 1 (i.val+j.val)) = -246751836 := by
  have h : (fun i j : Fin 7 => child 4 1 (i.val+j.val)) = H := by
    ext i j
    exact fair_count (i.val+j.val) (by have hi := i.isLt; have hj := j.isLt; omega)
  rw [h,H_det_int]

section Triangle
abbrev Pair := ℕ × ℕ
def plus (s : Pair) : Pair := (s.2,s.1+s.2)
def minus (s : Pair) : Pair := (s.2, if s.1≤s.2 then s.2-s.1 else s.1-s.2)
def second (s : Pair) : Pair := (s.1+s.2,s.1)
def owner (s : Pair) : Pair := if s.1<s.2 then (s.2-s.1,s.1) else (s.2,s.1-s.2)

theorem owned_triangle (s : Pair) : minus (plus s) = second s ∧ minus (second s) = s := by
  rcases s with ⟨a,b⟩
  simp [plus,minus,second]
  omega

theorem owner_first (a b : ℕ) (h : a<b) :
    plus (owner (a,b)) = (a,b) ∧ minus (a,b) = second (owner (a,b)) := by
  simp [owner,plus,minus,second,h,le_of_lt h]

theorem owner_second (a b : ℕ) (h : b<a) :
    second (owner (a,b)) = (a,b) ∧ minus (a,b) = owner (a,b) := by
  have hn : ¬a<b := by omega
  have hn' : ¬a≤b := by omega
  simp [owner,minus,second,hn,hn']
  omega

theorem owner_decrease (a b : ℕ) (ha : 0<a) (hb : 0<b) (hne : a≠b) :
    0<(owner (a,b)).1 ∧ 0<(owner (a,b)).2 ∧
      (owner (a,b)).1+(owner (a,b)).2<a+b := by
  by_cases h : a<b
  · simp [owner,h]; omega
  · simp [owner,h]; omega

theorem owner_unique_first (s : Pair) (ha : 0<s.1) (hb : 0<s.2) :
    owner (plus s)=s := by
  rcases s with ⟨a,b⟩
  have h : b < a+b := by simp at ha; omega
  simp [owner,plus,h]

theorem owner_unique_second (s : Pair) (ha : 0<s.1) (hb : 0<s.2) :
    owner (second s)=s := by
  rcases s with ⟨a,b⟩
  have h : ¬a+b<a := by omega
  simp [owner,second,h]

def walks (p q : ℤ) : ℕ → Pair → Pair → ℤ
  | 0,s,t => if s=t then 1 else 0
  | n+1,s,t => p*walks p q n (plus s) t+q*walks p q n (minus s) t

theorem first_child_small_replay :
    (List.range 4).map (fun n => walks 1 1 (3*n) (1,2) (1,2)) = [1,2,11,66] := by decide

theorem second_child_small_replay :
    (List.range 4).map (fun n => walks 1 1 (3*n) (2,1) (2,1)) = [1,2,11,66] := by decide
end Triangle
section CutSign

theorem cubic_coordinates (r x u v : ℝ) (hr : r ≠ 0) (hv : v ≠ 0) (hu : 0 < u)
    (hre : x*(u-1)=r*(u^3-3*u*v^2))
    (him : x*v=r*(3*u^2*v-v^3)) :
    x=r*(3*u^2-v^2) ∧ v^2=u^2*(3-2*u)/(2*u+1) ∧ x=8*r*u^3/(2*u+1) := by
  have hx : x=r*(3*u^2-v^2) := by
    apply mul_right_cancel₀ hv
    rw [him]
    ring
  have hh : (2*u+1)*v^2 = u^2*(3-2*u) := by
    apply mul_left_cancel₀ hr
    rw [hx] at hre
    linear_combination hre
  have hn : (2*u+1) ≠ 0 := by linarith
  have hv' : v^2=u^2*(3-2*u)/(2*u+1) := by
    apply (eq_div_iff hn).mpr
    linarith [hh]
  refine ⟨hx,hv',?_⟩
  apply (eq_div_iff hn).mpr
  rw [hx]
  linear_combination -r*hh

theorem interior_sign (r q x u : ℝ) (hu : 0<u) (hxq : x<q)
    (hx : x=8*r*u^3/(2*u+1)) :
    0 ≤ 2*u+x/(x-q) ↔ 4*r*u^2≤q := by
  have hneg : x-q<0 := by linarith
  have hden : (2*u+1)≠0 := by linarith
  have hprod := (eq_div_iff hden).mp hx
  constructor
  · intro hs
    have hs' : -2*u ≤ x/(x-q) := by linarith
    have hh := (le_div_iff_of_neg hneg).mp hs'
    by_contra hn
    have hbad := mul_lt_mul_of_pos_left (lt_of_not_ge hn) (show 0<2*u by positivity)
    nlinarith [hprod,hh,hbad]
  · intro hs
    have hh := mul_le_mul_of_nonneg_left hs (show 0≤2*u by positivity)
    have he : x ≤ (-2*u)*(x-q) := by nlinarith [hprod,hh]
    have he' := (le_div_iff_of_neg hneg).mpr he
    linarith

theorem positive_threshold (r q x u : ℝ) (hr : 0<r) (hu : 0<u) (hu' : u<3/2)
    (hq : 9*r≤q) (hx : x=8*r*u^3/(2*u+1)) :
    x<q ∧ 0≤2*u+x/(x-q) := by
  have hden : 0<2*u+1 := by linarith
  have hprod := (eq_div_iff (ne_of_gt hden)).mp hx
  have hs : 4*r*u^2<9*r := by nlinarith [mul_pos hr (show 0<9-4*u^2 by nlinarith)]
  have hx' : x<4*r*u^2 := by
    by_contra hn
    have hh := mul_le_mul_of_nonneg_right (le_of_not_gt hn) (le_of_lt hden)
    have hp : 0<4*r*u^2 := by positivity
    nlinarith [hh,hprod,hp]
  have hxq : x<q := by linarith
  exact ⟨hxq,(interior_sign r q x u hu hxq hx).mpr (by linarith)⟩

end CutSign
def witness : Fin 7 → ℤ := ![5708250,-169703694,501887959,-438316294,144470231,-20214566,1019835]

theorem negative_quadratic_exact :
    (∑ i : Fin 7, ∑ j : Fin 7, witness i * H i j * witness j) = -41941026444510 := by
  norm_num [witness,H,entry,fairCounts,Fin.sum_univ_succ]

theorem actual_negative_quadratic :
    (∑ i : Fin 7, ∑ j : Fin 7, witness i * child 4 1 (i.val+j.val) * witness j) < 0 := by
  have he : (fun i j : Fin 7 => child 4 1 (i.val+j.val)) = H := by
    ext i j
    exact fair_count (i.val+j.val) (by have hi := i.isLt; have hj := j.isLt; omega)
  change (∑ i : Fin 7, ∑ j : Fin 7, witness i * (fun i j : Fin 7 => child 4 1 (i.val+j.val)) i j * witness j) < 0
  rw [he,negative_quadratic_exact]
  norm_num

theorem threshold_eq (p q : ℝ) (hq : 0<q) :
    q ≥ 9*(p*q^2) ↔ p*q ≤ 1/9 := by
  constructor
  · intro ha
    by_contra hn
    have hh := mul_lt_mul_of_pos_right (lt_of_not_ge hn) hq
    nlinarith
  · intro ha
    have hh := mul_le_mul_of_nonneg_right ha hq.le
    nlinarith

theorem inverse_imaginary (r q x u v : ℝ) :
    let c : ℂ := ⟨u,-v⟩
    ((x:ℂ)-(r:ℂ)*c^2-(r:ℂ)*c*((x/(x-q):ℝ):ℂ)).im =
      r*v*(2*u+x/(x-q)) := by
  dsimp
  rw [pow_two]
  simp only [Complex.mul_im,Complex.mul_re,Complex.ofReal_im,Complex.ofReal_re]
  ring

theorem inverse_density_sign (D : ℂ) (hD : D ≠ 0) :
    0 ≤ -(D⁻¹).im ↔ 0 ≤ D.im := by
  rw [Complex.inv_im,neg_div,neg_neg]
  constructor
  · intro h
    have he := (le_div_iff₀ (Complex.normSq_pos.mpr hD)).mp h
    simpa using he
  · intro h
    exact div_nonneg h (Complex.normSq_nonneg D)

#print axioms grow_length
#print axioms grow_entry
#print axioms coeff_succ
#print axioms coeff_zero
#print axioms C_zero
#print axioms C_succ
#print axioms child_zero
#print axioms child_succ
#print axioms first_congr
#print axioms child_grow_congr
#print axioms Cpref0
#print axioms Cpref1
#print axioms Cpref2
#print axioms Cpref3
#print axioms Cpref4
#print axioms Cpref5
#print axioms Cpref6
#print axioms Cpref7
#print axioms Cpref8
#print axioms Cpref9
#print axioms Cpref10
#print axioms Cpref11
#print axioms Cpref12
#print axioms Bpref0
#print axioms Bpref1
#print axioms Bpref2
#print axioms Bpref3
#print axioms Bpref4
#print axioms Bpref5
#print axioms Bpref6
#print axioms Bpref7
#print axioms Bpref8
#print axioms Bpref9
#print axioms Bpref10
#print axioms Bpref11
#print axioms Bpref12
#print axioms fairPrefix_ok
#print axioms fair_count
#print axioms series_identity
#print axioms decomposition
#print axioms lower_triangular
#print axioms lower_det
#print axioms H_det_rat
#print axioms H_det_int
#print axioms actual_child_hankel
#print axioms owned_triangle
#print axioms owner_first
#print axioms owner_second
#print axioms owner_decrease
#print axioms owner_unique_first
#print axioms owner_unique_second
#print axioms first_child_small_replay
#print axioms second_child_small_replay
#print axioms cubic_coordinates
#print axioms interior_sign
#print axioms positive_threshold
#print axioms negative_quadratic_exact
#print axioms actual_negative_quadratic
#print axioms threshold_eq
#print axioms inverse_imaginary
#print axioms inverse_density_sign
end FibonacciChild
