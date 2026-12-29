import Mathlib.Tactic

open Finset
namespace Bipyramid

variable {I J : Type*} [Fintype I] [DecidableEq I] [Fintype J]

def sqdist (c : I → J → ℝ) (i j : I) : ℝ :=
  ∑ k, (c i k-c j k)^2

def excess (c : I → J → ℝ) (i j : I) : ℝ :=
  if i=j then 0 else sqdist c i j-4

omit [Fintype I] [DecidableEq I] in
theorem sqdist_diag (c : I → J → ℝ) (i : I) : sqdist c i i = 0 := by simp [sqdist]

omit [DecidableEq I] in
theorem affine_distance_identity (c : I → J → ℝ) (z : I → ℝ)
    (hz : ∑ i, z i=0) (hc : ∀ k, ∑ i, z i*c i k=0) :
    ∑ i, ∑ j, z i*z j*sqdist c i j=0 := by
  classical
  unfold sqdist
  simp only [mul_sum]
  have h : (∑ i, ∑ j, ∑ k, z i*z j*(c i k-c j k)^2) =
      ∑ k, ∑ i, ∑ j, z i*z j*(c i k-c j k)^2 := by
    calc
      _ = ∑ i, ∑ k, ∑ j, z i*z j*(c i k-c j k)^2 := by
        apply sum_congr rfl
        intro i _
        exact sum_comm
      _ = _ := sum_comm
  -- rearrange using explicit intermediate sum
  rw [h]
  apply sum_eq_zero
  intro k _
  have he : (∑ i, ∑ j, z i*z j*(c i k-c j k)^2) =
    (∑ i, z i*c i k^2)*(∑ j,z j) +
    (∑ i,z i)*(∑ j,z j*c j k^2) -
    2*(∑ i,z i*c i k)*(∑ j,z j*c j k) := by
    simp only [sum_mul,mul_sum,← sum_add_distrib,← sum_sub_distrib]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro j _
    ring
  rw [he,hz,hc]
  ring

theorem excess_identity (c : I → J → ℝ) (z : I → ℝ)
    (hz : ∑ i,z i=0) (hc : ∀ k, ∑ i,z i*c i k=0) :
    ∑ i, ∑ j, z i*z j*excess c i j = 4*∑ i,z i^2 := by
  classical
  have hs := affine_distance_identity c z hz hc
  have h : (∑ i, ∑ j, z i*z j*excess c i j) =
      (∑ i, ∑ j, z i*z j*sqdist c i j) - 4*(∑ i,z i)*(∑ j,z j) + 4*∑ i,z i^2 := by
    simp only [sum_mul,mul_sum,← sum_add_distrib,← sum_sub_distrib]
    apply sum_congr rfl
    intro i _
    have hh : z i^2*4 = ∑ j : I, if j=i then z i^2*4 else 0 := by simp
    -- scalar factor and diagonal correction exposed
    rw [show 4*z i^2 = ∑ j : I, if j=i then 4*z i^2 else 0 by simp, ← sum_add_distrib]
    apply sum_congr rfl
    intro j _
    by_cases hij : i=j
    · subst j
      simp [excess,sqdist]
      ring
    · simp [excess,hij,Ne.symm hij]
      ring
  rw [h,hs,hz]
  ring

theorem pair_norm_bound (z : I → ℝ) (a b : I) (hab : a ≠ b)
    (hz : ∑ i,z i=0) (d : ℝ) (hd : 0 < d)
    (hcard : ((univ.erase a |>.erase b).card : ℝ)=d) :
    (2+4/d)*(z a*z b) ≤ ∑ i,z i^2 := by
  classical
  let R := (univ.erase a).erase b
  have ha : a ∈ (univ : Finset I) := mem_univ _
  have hb : b ∈ (univ.erase a : Finset I) := mem_erase.mpr ⟨Ne.symm hab,mem_univ _⟩
  have hsum : ∑ i ∈ R,z i = -z a-z b := by
    have h1 := sum_erase_add univ z ha
    have h2 := sum_erase_add (univ.erase a) z hb
    dsimp [R]
    linarith
  have hnorm : ∑ i,z i^2 = z a^2+z b^2+∑ i ∈ R,z i^2 := by
    have h1 := sum_erase_add univ (fun i => z i^2) ha
    have h2 := sum_erase_add (univ.erase a) (fun i => z i^2) hb
    dsimp [R]
    linarith
  let m := (-z a-z b)/d
  have hpos : 0 ≤ ∑ i ∈ R,(z i-m)^2 := sum_nonneg (fun _ _ => sq_nonneg _)
  have hexp : ∑ i ∈ R,(z i-m)^2 = (∑ i ∈ R,z i^2)-2*m*(∑ i ∈ R,z i)+(R.card:ℝ)*m^2 := by
    rw [show (R.card:ℝ)*m^2 = ∑ i ∈ R, m^2 by simp]
    simp only [mul_sum,← sum_sub_distrib,← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    ring
  rw [hexp,hsum,hcard] at hpos
  have hm : d*m = -z a-z b := by dsimp [m]; field_simp
  have hh : (-z a-z b)^2 ≤ d*(∑ i ∈ R,z i^2) := by
    have hp := mul_nonneg hd.le hpos
    nlinarith [congrArg (fun x : ℝ => x*m*d) hm, congrArg (fun x : ℝ => x*(-z a-z b)) hm]
  rw [hnorm]
  have hquot : (z a+z b)^2/d ≤ ∑ i ∈ R,z i^2 := (div_le_iff₀ hd).mpr (by nlinarith)
  have h4 : 4*(z a*z b)/d ≤ (z a+z b)^2/d := div_le_div_of_nonneg_right (by nlinarith [sq_nonneg (z a-z b)]) hd.le
  calc
    _ = 2*(z a*z b)+4*(z a*z b)/d := by ring
    _ ≤ _ := by nlinarith [sq_nonneg (z a-z b)]

omit [Fintype I] in
theorem excess_nonnegative (c : I → J → ℝ) (hs : ∀ i j, i ≠ j → 4 ≤ sqdist c i j) :
    ∀ i j, 0 ≤ excess c i j := by
  intro i j
  by_cases h : i=j
  · simp [excess,h]
  · simp [excess,h,hs i j h]

theorem sharp_excess (c : I → J → ℝ) (z : I → ℝ) (d : ℝ)
    (hd : 0 < d) (hn : (Fintype.card I : ℝ)=d+2)
    (hz : ∑ i,z i=0) (hc : ∀ k, ∑ i,z i*c i k=0)
    (hzpos : 0 < ∑ i,z i^2)
    (hs : ∀ i j, i ≠ j → 4 ≤ sqdist c i j) :
    8+16/d ≤ ∑ i, ∑ j, excess c i j := by
  classical
  let p : I × I → ℝ := fun ij => if ij.1=ij.2 then 0 else z ij.1*z ij.2
  have hne : Nonempty I := by
    apply Fintype.card_pos_iff.mp
    by_contra h
    have hh : Fintype.card I=0 := by omega
    rw [hh] at hn
    norm_num at hn
    linarith
  let S := (univ : Finset (I × I)).image p
  have hS : S.Nonempty := by
    let i := Classical.choice hne
    exact ⟨p (i,i),mem_image.mpr ⟨(i,i),mem_univ _,rfl⟩⟩
  let P := S.max' hS
  have hP : ∀ i j, p (i,j) ≤ P := fun i j => le_max' S _ (mem_image.mpr ⟨(i,j),mem_univ _,rfl⟩)
  have he := excess_identity c z hz hc
  have hE := excess_nonnegative c hs
  have hbound : (∑ i, ∑ j,z i*z j*excess c i j) ≤ P*(∑ i, ∑ j,excess c i j) := by
    simp only [mul_sum]
    apply sum_le_sum
    intro i _
    apply sum_le_sum
    intro j _
    by_cases hij : i=j
    · simp [excess,hij]
    · exact mul_le_mul_of_nonneg_right (by simpa [p,hij] using hP i j) (hE i j)
  have hsum : 0 ≤ ∑ i, ∑ j, excess c i j := sum_nonneg (fun i _ => sum_nonneg (fun j _ => hE i j))
  have hPpos : 0 < P := by
    by_contra h
    have hh := mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt h) hsum
    linarith
  obtain ⟨⟨a,b⟩,_,habP⟩ := mem_image.mp (max'_mem S hS)
  have hab : a ≠ b := by
    intro hh
    subst b
    simp [p] at habP
    linarith
  have habP' : z a*z b=P := by simpa [p,hab] using habP
  have hcard : (((univ.erase a).erase b).card : ℝ)=d := by
    have ha : a ∈ (univ : Finset I) := mem_univ _
    have hb : b ∈ (univ.erase a : Finset I) := mem_erase.mpr ⟨Ne.symm hab,mem_univ _⟩
    have h1 := card_erase_add_one ha
    have h2 := card_erase_add_one hb
    have h1' : ((univ.erase a).card:ℝ)+1=Fintype.card I := by exact_mod_cast (by simpa using h1 : (univ.erase a).card+1=Fintype.card I)
    have h2' : (((univ.erase a).erase b).card:ℝ)+1=(univ.erase a).card := by exact_mod_cast h2
    linarith
  have hN := pair_norm_bound z a b hab hz d hd hcard
  rw [habP'] at hN
  have htotal : (8+16/d)*P ≤ P*(∑ i, ∑ j,excess c i j) := by
    rw [show 8+16/d=4*(2+4/d) by ring]
    linarith [mul_le_mul_of_nonneg_left hN (by norm_num : 0 ≤ (4:ℝ))]
  exact le_of_mul_le_mul_right (by simpa [mul_comm P] using htotal) hPpos

theorem equality_pair_excess (c : I → J → ℝ) (z : I → ℝ) (P : ℝ)
    (hs : ∀ i j, i ≠ j → 4 ≤ sqdist c i j)
    (hP : ∀ i j, i ≠ j → z i*z j ≤ P)
    (he : ∑ i, ∑ j,z i*z j*excess c i j = P*(∑ i, ∑ j,excess c i j)) :
    ∀ i j, i ≠ j → z i*z j < P → excess c i j=0 := by
  classical
  let f : I → I → ℝ := fun i j => (P-z i*z j)*excess c i j
  have hf : ∀ i j, 0 ≤ f i j := by
    intro i j
    by_cases h : i=j
    · simp [f,excess,h]
    · exact mul_nonneg (sub_nonneg.mpr (hP i j h)) (excess_nonnegative c hs i j)
  have hz : ∑ i, ∑ j,f i j=0 := by
    simp only [f,sub_mul,sum_sub_distrib,← mul_sum]
    linarith
  intro i j hij hlt
  have hi : ∑ k, f i k=0 := (sum_eq_zero_iff_of_nonneg (fun u _ => sum_nonneg (fun w _ => hf u w))).mp hz i (mem_univ _)
  have hj : f i j=0 := (sum_eq_zero_iff_of_nonneg (fun w _ => hf i w)).mp hi j (mem_univ _)
  exact (mul_eq_zero.mp hj).resolve_left (sub_ne_zero.mpr (ne_of_gt hlt))

theorem moment_sharp (c : I → J → ℝ) (z : I → ℝ) (d : ℝ)
    (hd : 0 < d) (hn : (Fintype.card I : ℝ)=d+2)
    (hz : ∑ i,z i=0) (hc : ∀ k, ∑ i,z i*c i k=0)
    (hzpos : 0 < ∑ i,z i^2)
    (hs : ∀ i j, i ≠ j → 4 ≤ sqdist c i j) :
    d+1+2/d ≤ (∑ i, ∑ j,sqdist c i j)/(4*Fintype.card I) := by
  classical
  have hE := sharp_excess c z d hd hn hz hc hzpos hs
  have h : (∑ i, ∑ j,sqdist c i j) =
      (∑ i, ∑ j,excess c i j)+4*(Fintype.card I:ℝ)*((Fintype.card I:ℝ)-1) := by
    let n : ℝ := Fintype.card I
    have hh : ∀ i : I, (∑ j,sqdist c i j) =
      (∑ j,excess c i j)+4*(n-1) := by
      intro i
      have hc' : (∑ j : I, if i=j then (0:ℝ) else 4) = 4*(n-1) := by
        rw [show (∑ j : I, if i=j then (0:ℝ) else 4) = ∑ j : I, (4-(if i=j then (4:ℝ) else 0)) by
          apply sum_congr rfl
          intro j _
          split <;> simp_all]
        rw [sum_sub_distrib]
        simp [n]
        ring
      rw [← hc',← sum_add_distrib]
      apply sum_congr rfl
      intro j _
      by_cases hij : i=j
      · subst j; simp [excess,sqdist]
      · simp [excess,hij]
    simp_rw [hh]
    rw [sum_add_distrib]
    simp [n]
    ring
  rw [h,hn]
  apply (le_div_iff₀ (by positivity : 0 < 4*(d+2))).mpr
  have hid : (d+1+2/d)*(4*(d+2)) = 4*(d+2)*(d+1)+8+16/d := by
    field_simp
    ring
  rw [hid]
  linarith

omit [DecidableEq I] in
theorem affine_dependence (c : I → J → ℝ)
    (hn : Fintype.card I = Fintype.card J+2) :
    ∃ z : I → ℝ, (∑ i,z i=0) ∧ (∀ k, ∑ i,z i*c i k=0) ∧ 0 < ∑ i,z i^2 := by
  classical
  let v : I → Option J → ℝ := fun i j => match j with
    | none => 1
    | some k => c i k
  have hli : ¬ LinearIndependent ℝ v := by
    intro h
    have hl := h.fintype_card_le_finrank
    rw [Module.finrank_pi,Fintype.card_option,hn] at hl
    omega
  rw [Fintype.linearIndependent_iff] at hli
  push Not at hli
  obtain ⟨z,hzero,i,hi⟩ := hli
  have hsum : ∑ i,z i=0 := by
    have h := congrFun hzero none
    simpa [v,Finset.sum_apply,Pi.smul_apply,smul_eq_mul] using h
  have hcoord : ∀ k, ∑ i,z i*c i k=0 := by
    intro k
    have h := congrFun hzero (some k)
    simpa [v,Finset.sum_apply,Pi.smul_apply,smul_eq_mul] using h
  have hp : 0 < z i^2 := sq_pos_of_ne_zero hi
  have hle : z i^2 ≤ ∑ j,z j^2 := single_le_sum (fun j _ => sq_nonneg (z j)) (mem_univ i)
  exact ⟨z,hsum,hcoord,lt_of_lt_of_le hp hle⟩

theorem d_plus_two_lower_bound (c : I → J → ℝ)
    (hd : 0 < Fintype.card J) (hn : Fintype.card I=Fintype.card J+2)
    (hs : ∀ i j, i ≠ j → 4 ≤ sqdist c i j) :
    (Fintype.card J:ℝ)+1+2/Fintype.card J ≤
      (∑ i, ∑ j,sqdist c i j)/(4*Fintype.card I) := by
  obtain ⟨z,hz,hc,hp⟩ := affine_dependence c hn
  exact moment_sharp c z (Fintype.card J) (by exact_mod_cast hd) (by exact_mod_cast hn) hz hc hp hs

noncomputable def point (d : ℕ) (i : Sum Bool (Fin d)) (k : Fin d) : ℝ :=
  match i with
  | Sum.inl b => (if b then 1 else -1) * Real.sqrt ((2+2/(d:ℝ))/d)
  | Sum.inr j => Real.sqrt 2 * ((if j=k then 1 else 0)-1/(d:ℝ))

theorem pole_equator (d : ℕ) (hd : 0 < d) (b : Bool) (j : Fin d) :
    sqdist (point d) (Sum.inl b) (Sum.inr j)=4 := by
  classical
  let a := Real.sqrt 2
  let r := (if b then (1:ℝ) else -1)*Real.sqrt ((2+2/(d:ℝ))/d)
  let q := 1/(d:ℝ)
  have ha : a^2=2 := Real.sq_sqrt (by norm_num)
  have hr : r^2=(2+2/(d:ℝ))/d := by
    dsimp [r]
    cases b <;> simp only [Bool.false_eq_true,if_false,if_true,one_mul,neg_mul,neg_sq,Real.sq_sqrt (by positivity : 0 ≤ (2+2/(d:ℝ))/d)]
  have hD : (d:ℝ) ≠ 0 := by positivity
  have hq : (d:ℝ)*q=1 := by dsimp [q]; field_simp
  unfold sqdist
  change (∑ k : Fin d,(r-a*((if j=k then 1 else 0)-q))^2)=4
  have he : (∑ k : Fin d,(r-a*((if j=k then 1 else 0)-q))^2) =
      (d:ℝ)*(r+a*q)^2 - 2*(r+a*q)*a+a^2 := by
    have hh : ∀ k : Fin d, (r-a*((if j=k then 1 else 0)-q))^2 =
      (r+a*q)^2 + (if j=k then (-2*(r+a*q)*a+a^2) else 0) := by
      intro k
      split <;> simp_all
      nlinarith [ha]
    simp_rw [hh]
    rw [sum_add_distrib]
    simp
    ring
  rw [he]
  have hrD : (d:ℝ)*r^2=2+2/(d:ℝ) := by rw [hr]; field_simp
  have hq2 : (d:ℝ)*q^2=q := by nlinarith [congrArg (fun z:ℝ => z*q) hq]
  have hqa : q=1/(d:ℝ) := rfl
  calc
    _ = (d:ℝ)*r^2 + 2*r*a*((d:ℝ)*q-1) + a^2*((d:ℝ)*q^2-2*q+1) := by ring
    _ = 4 := by rw [hrD,hq,hq2,ha,hqa]; ring

theorem equator_equator (d : ℕ) (j k : Fin d) (hjk : j ≠ k) :
    sqdist (point d) (Sum.inr j) (Sum.inr k)=4 := by
  classical
  unfold sqdist point
  have hh : ∀ l : Fin d,
      (Real.sqrt 2*((if j=l then 1 else 0)-1/(d:ℝ)) -
       Real.sqrt 2*((if k=l then 1 else 0)-1/(d:ℝ)))^2 =
       (if j=l then 2 else 0)+(if k=l then 2 else 0) := by
    intro l
    by_cases h1 : j=l
    · subst l
      simp only [if_true,if_neg (Ne.symm hjk),add_zero]
      have hh : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
      calc
        _ = (Real.sqrt 2)^2 := by ring
        _ = _ := hh
    · by_cases h2 : k=l
      · subst l
        simp only [if_neg h1,if_true,zero_add]
        have hh : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
        calc
          _ = (Real.sqrt 2)^2 := by ring
          _ = _ := hh
      · simp [h1,h2]
  simp_rw [hh]
  rw [sum_add_distrib]
  norm_num

theorem opposite_poles (d : ℕ) (hd : 0 < d) :
    sqdist (point d) (Sum.inl false) (Sum.inl true)=8+8/(d:ℝ) := by
  unfold sqdist point
  simp only [Bool.false_eq_true,if_false,if_true,one_mul]
  have hh : (-1*Real.sqrt ((2+2/(d:ℝ))/d)-Real.sqrt ((2+2/(d:ℝ))/d))^2 =
    4*((2+2/(d:ℝ))/d) := by
    have h := Real.sq_sqrt (by positivity : 0 ≤ (2+2/(d:ℝ))/d)
    nlinarith
  simp_rw [hh]
  simp
  field_simp
  ring

omit [Fintype I] [DecidableEq I] in
theorem sqdist_symm (c : I → J → ℝ) (i j : I) : sqdist c i j = sqdist c j i := by
  unfold sqdist
  apply sum_congr rfl
  intro k _
  ring

theorem bipyramid_excess_formula (d : ℕ) (hd : 0 < d) (i j : Sum Bool (Fin d)) :
    excess (point d) i j =
       if (i=Sum.inl false ∧ j=Sum.inl true) ∨ (i=Sum.inl true ∧ j=Sum.inl false)
       then 4+8/(d:ℝ) else 0 := by
  cases i with
  | inl b =>
    cases j with
    | inl b' =>
      cases b <;> cases b'
      · simp [excess]
      · simp [excess,opposite_poles d hd]; ring
      · rw [excess,sqdist_symm,opposite_poles d hd]
        simp
        ring
      · simp [excess]
    | inr k => simp [excess,pole_equator d hd]
  | inr k =>
    cases j with
    | inl b =>
      rw [excess,sqdist_symm,pole_equator d hd]
      simp
    | inr j =>
      by_cases h : k=j
      · subst j; simp [excess]
      · simp [excess,h,equator_equator d k j h]

theorem bipyramid_feasible (d : ℕ) (hd : 0 < d) :
    ∀ i j : Sum Bool (Fin d), i ≠ j → 4 ≤ sqdist (point d) i j := by
  intro i j hij
  have he := bipyramid_excess_formula d hd i j
  rw [excess,if_neg hij] at he
  split at he <;> linarith [show 0 ≤ 8/(d:ℝ) by positivity]

theorem bipyramid_moment (d : ℕ) (hd : 0 < d) :
    (∑ i : Sum Bool (Fin d), ∑ j : Sum Bool (Fin d), sqdist (point d) i j) /
      (4*Fintype.card (Sum Bool (Fin d))) = (d:ℝ)+1+2/d := by
  classical
  have he : ∀ i j : (Sum Bool (Fin d)), sqdist (point d) i j =
      (if i=j then 0 else 4) + excess (point d) i j := by
    intro i j
    by_cases hij : i=j
    · subst j; simp [sqdist,excess]
    · simp [excess,hij]
  have h1 : (∑ i : (Sum Bool (Fin d)), ∑ j : (Sum Bool (Fin d)), (if i=j then (0:ℝ) else 4)) =
      4*(Fintype.card (Sum Bool (Fin d)):ℝ)*((Fintype.card (Sum Bool (Fin d)):ℝ)-1) := by
    have hh : ∀ i : (Sum Bool (Fin d)), (∑ j : (Sum Bool (Fin d)), (if i=j then (0:ℝ) else 4)) = 4*((Fintype.card (Sum Bool (Fin d)):ℝ)-1) := by
      intro i
      rw [show (∑ j : (Sum Bool (Fin d)), if i=j then (0:ℝ) else 4) = ∑ j : (Sum Bool (Fin d)), (4-(if i=j then (4:ℝ) else 0)) by
        apply sum_congr rfl; intro j _; split <;> simp_all]
      rw [sum_sub_distrib]
      simp [eq_comm]
      ring
    simp_rw [hh]
    simp
    ring
  have h2 : (∑ i : (Sum Bool (Fin d)), ∑ j : (Sum Bool (Fin d)), excess (point d) i j)=8+16/(d:ℝ) := by
    simp_rw [bipyramid_excess_formula d hd]
    have hh : ∀ i j : (Sum Bool (Fin d)),
      (if (i=Sum.inl false ∧ j=Sum.inl true) ∨ (i=Sum.inl true ∧ j=Sum.inl false)
       then 4+8/(d:ℝ) else 0) =
      (if i=Sum.inl false then (if j=Sum.inl true then 4+8/(d:ℝ) else 0) else 0) +
      (if i=Sum.inl true then (if j=Sum.inl false then 4+8/(d:ℝ) else 0) else 0) := by
      intro i j
      cases i with
      | inr k => simp
      | inl a =>
        cases a <;> simp
    simp_rw [hh,sum_add_distrib]
    simp
    ring
  change (∑ i : (Sum Bool (Fin d)), ∑ j : (Sum Bool (Fin d)), sqdist (point d) i j)/(4*Fintype.card (Sum Bool (Fin d))) = _
  simp_rw [he,sum_add_distrib]
  rw [h1,h2]
  have hc : Fintype.card (Sum Bool (Fin d))=d+2 := by simp [Nat.add_comm]
  rw [hc]
  push_cast
  have hd' : (d:ℝ) ≠ 0 := by positivity
  have hplus : (d:ℝ)+2 ≠ 0 := by positivity
  field_simp
  ring

end Bipyramid
#print axioms Bipyramid.sqdist_diag
#print axioms Bipyramid.affine_distance_identity
#print axioms Bipyramid.excess_identity
#print axioms Bipyramid.pair_norm_bound
#print axioms Bipyramid.excess_nonnegative
#print axioms Bipyramid.sharp_excess
#print axioms Bipyramid.equality_pair_excess
#print axioms Bipyramid.moment_sharp
#print axioms Bipyramid.affine_dependence
#print axioms Bipyramid.d_plus_two_lower_bound
#print axioms Bipyramid.pole_equator
#print axioms Bipyramid.equator_equator
#print axioms Bipyramid.opposite_poles
#print axioms Bipyramid.sqdist_symm
#print axioms Bipyramid.bipyramid_excess_formula
#print axioms Bipyramid.bipyramid_feasible
#print axioms Bipyramid.bipyramid_moment
