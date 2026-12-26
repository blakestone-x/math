import EJMPolygon
open scoped BigOperators
namespace EJMEven
open EJMFinite EJMPhysical EJMRadius EJMPolygon
noncomputable section
set_option maxHeartbeats 1800000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

def tieCondition (h : ℕ) (q : Q (2*h)→ℂ) : Prop :=
  ∀ z, weight z=h →
    (starRingEnd ℂ) (q z)*q z=1 ∧
    ((starRingEnd ℂ) (q z)*q (z+allOnes (2*h))).re=0

def tieBalanced (h : ℕ) (q : Q (2*h)→ℂ) (T : ℂ) : Prop :=
  ∀ j : Fin (2*h), ∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => weight z=h ∧ z j=1),q z=T

def evenState (h : ℕ) (u : ℕ→ℂ) (q : Q (2*h)→ℂ) : Amp (2*h) := fun z =>
  if weight z<h then ((Real.sqrt 2:ℝ):ℂ)*u (weight z)
  else if weight z=h then q z else 0

theorem evenState_mass (h : ℕ) (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (hu : unitPhases u)
    (hq : tieCondition h q) (z : Q (2*h)) :
    mass (evenState h u q) z=if weight z<h then 2 else if weight z=h then 1 else 0 := by
  unfold mass evenState
  by_cases hz : weight z<h
  · rw [if_pos hz,if_pos hz,map_mul]
    have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
    simp only [Complex.conj_ofReal]
    calc
      _ = ((((Real.sqrt 2:ℝ):ℂ))^2*((starRingEnd ℂ) (u (weight z))*u (weight z))).re := by congr 1; ring
      _ = _ := by rw [hu,hs,mul_one]; norm_num
  · rw [if_neg hz,if_neg hz]
    by_cases he : weight z=h
    · rw [if_pos he,if_pos he,(hq z he).1]
      simp
    · simp [he]

theorem evenState_pair (h : ℕ) (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (hu : unitPhases u)
    (hq : tieCondition h q) : PairCondition (evenState h u q) := by
  intro z
  have hw := weight_complement z
  by_cases hz : weight z<h
  · have hc : ¬weight (z+allOnes (2*h))<h := by omega
    have he : weight (z+allOnes (2*h))≠h := by omega
    simp [evenState_mass h u q hu hq,hz,hc,he,evenState]
  · by_cases he : weight z=h
    · have hc : weight (z+allOnes (2*h))=h := by omega
      norm_num [evenState_mass h u q hu hq,hz,he,hc,evenState,(hq z he).2]
    · have hc : weight (z+allOnes (2*h))<h := by omega
      simp [evenState_mass h u q hu hq,hz,he,hc,evenState]

theorem evenState_in_ansatz (h : ℕ) (hh : 1≤h) (u : ℕ→ℂ) (q : Q (2*h)→ℂ)
    (hu : unitPhases u) (hq : tieCondition h q) :
    ∃ f : Amp (2*h), Flat f ∧ U (by omega) f=evenState h u q :=
  (pair_iff_in_ansatz (by omega) _).mp (evenState_pair h u q hu hq)

theorem Z_even_symmetric (h : ℕ) (u : ℕ→ℂ) (q : Q (2*h)→ℂ)
    (hu : unitPhases u) (hq : tieCondition h q) (i j : Fin (2*h)) :
    (inner (evenState h u q) (Z (unit i) (evenState h u q))).re =
      (inner (evenState h u q) (Z (unit j) (evenState h u q))).re := by
  rw [Z_mean,Z_mean]
  congr 1
  let e : Equiv.Perm (Fin (2*h)) := Equiv.swap i j
  let ee : Q (2*h) ≃ Q (2*h) := {
    toFun := fun z k => z (e k)
    invFun := fun z k => z (e.symm k)
    left_inv := by intro z; funext k; simp
    right_inv := by intro z; funext k; simp }
  have hs := Equiv.sum_comp ee (fun z => (char (unit i) z:ℝ)*mass (evenState h u q) z)
  change (∑ z : Q (2*h),(char (unit i) (fun k => z (e k)):ℝ)*mass (evenState h u q) (fun k => z (e k))) = _ at hs
  simp_rw [char_unit,evenState_mass h u q hu hq]
  simp_rw [char_unit,evenState_mass h u q hu hq,weight_perm] at hs
  have he : e i=j := Equiv.swap_apply_left i j
  rw [he] at hs
  exact hs.symm

theorem even_saturates_score (h : ℕ) (u : ℕ→ℂ) (q : Q (2*h)→ℂ)
    (hu : unitPhases u) (hq : tieCondition h q) :
    ∑ z : Q (2*h),mass (evenState h u q) z*magnet z =
      ∑ z : Q (2*h),|magnet z| := by
  rw [sum_abs_eq_twice_pos,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro z hz
  rw [evenState_mass h u q hu hq]
  have he : 0<magnet z ↔ weight z<h := by
    rw [magnet_weight]
    constructor
    · intro hh
      by_contra! hn
      have hh' : (h:ℝ)≤weight z := by exact_mod_cast hn
      push_cast at hh
      linarith
    · intro hh
      have hh' : (weight z:ℝ)<h := by exact_mod_cast hh
      push_cast
      linarith
  simp only [he]
  by_cases hw : weight z<h
  · simp [hw]
  · by_cases hz : weight z=h
    · simp [hw,hz,magnet_weight]
    · simp [hw,hz]

theorem Z_even_exact (h : ℕ) (hh : 1≤h) (u : ℕ→ℂ) (q : Q (2*h)→ℂ)
    (hu : unitPhases u) (hq : tieCondition h q) (j : Fin (2*h)) :
    (inner (evenState h u q) (Z (unit j) (evenState h u q))).re=coeff h := by
  let f := evenState h u q
  have ht := signed_Z_sum f (0:Q (2*h))
  simp only [char_zero,Int.cast_one,one_mul] at ht
  have he : ∀ z : Q (2*h), signedMagnet 0 z=magnet z := by simp [signedMagnet,magnet,char_zero]
  simp_rw [he] at ht
  rw [even_saturates_score h u q hu hq,even_abs_magnet h hh] at ht
  have hsame : ∀ i : Fin (2*h), (inner f (Z (unit i) f)).re=(inner f (Z (unit j) f)).re :=
    fun i => Z_even_symmetric h u q hu hq i j
  simp_rw [hsame] at ht
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin,card_cube] at ht
  push_cast at ht
  have hn : (0:ℝ)<((2*h:ℕ):ℝ) := by positivity
  apply (mul_left_cancel₀ (ne_of_gt hn))
  change ((2*h:ℕ):ℝ)*(inner f (Z (unit j) f)).re = _
  push_cast
  calc
    _ = _ := ht
    _ = _ := by unfold coeff central; ring

theorem tie_edge_sum (h : ℕ) (hh : 1≤h) (q : Q (2*h)→ℂ) (j : Fin (2*h)) :
    ∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z=h-1),q (z+unit j) =
      ∑ y ∈ Finset.univ.filter (fun y : Q (2*h) => weight y=h ∧ y j=1),q y := by
  apply Finset.sum_bij' (fun z _ => z+unit j) (fun y _ => y+unit j)
  · intro z hz
    have ⟨h0,hw⟩ := (Finset.mem_filter.mp hz).2
    simp [h0,unit_self,weight_flip_other z j h0,hw,show h-1+1=h by omega]
  · intro y hy
    have ⟨hw,h1⟩ := (Finset.mem_filter.mp hy).2
    have h0 : (y+unit j) j=0 := by simp [h1,unit_self,f2_add_self]
    have hflip := weight_flip_other (y+unit j) j h0
    rw [add_assoc,cube_add_self,add_zero,hw] at hflip
    simp [h0,show weight (y+unit j)=h-1 by omega]
  · intro z hz
    rw [add_assoc,cube_add_self,add_zero]
  · intro y hy
    rw [add_assoc,cube_add_self,add_zero]
  · intro z hz
    rfl

theorem even_XY_exact (h : ℕ) (hh : 1≤h) (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (T : ℂ)
    (hb : tieBalanced h q T) (j : Fin (2*h)) :
    inner (evenState h u q) (physical j Axis.X (evenState h u q))+
      Complex.I*inner (evenState h u q) (physical j Axis.Y (evenState h u q)) =
    (4*(∑ w ∈ Finset.range (h-1),(Nat.choose (2*h-1) w:ℂ)*(starRingEnd ℂ) (u w)*u (w+1))+
      2*((Real.sqrt 2:ℝ):ℂ)*(starRingEnd ℂ) (u (h-1))*T)/(2^(2*h):ℂ) := by
  rw [XY_sum,card_cube]
  push_cast
  congr 1
  have hs : ∀ z : Q (2*h),
      (if z j=0 then 2*(starRingEnd ℂ) (evenState h u q z)*evenState h u q (z+unit j) else 0) =
      (if z j=0 ∧ weight z<h-1 then 4*((starRingEnd ℂ) (u (weight z))*u (weight z+1)) else 0)+
      (if z j=0 ∧ weight z=h-1 then 2*((Real.sqrt 2:ℝ):ℂ)*(starRingEnd ℂ) (u (h-1))*q (z+unit j) else 0) := by
    intro z
    by_cases hz : z j=0
    · rw [if_pos hz]
      by_cases hw : weight z<h-1
      · have hw1 : weight z<h := by omega
        have hw2 : weight z+1<h := by omega
        have hne : weight z≠h-1 := by omega
        simp only [hz,true_and,hw,if_pos,evenState,hw1,weight_flip_other z j hz,hw2,map_mul,
          Complex.conj_ofReal,hne,if_false,add_zero]
        have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
        linear_combination 2*((starRingEnd ℂ) (u (weight z))*u (weight z+1))*hs
      · by_cases he : weight z=h-1
        · have hlt : weight z<h := by omega
          have he2 : weight (z+unit j)=h := by rw [weight_flip_other z j hz,he]; omega
          simp [hz,hw,he,evenState,hlt,he2,show 0<h by omega,map_mul,mul_assoc]
        · have hhi : ¬weight (z+unit j)<h := by rw [weight_flip_other z j hz]; omega
          have hne : weight (z+unit j)≠h := by rw [weight_flip_other z j hz]; omega
          simp [hz,hw,he,evenState,hhi,hne]
    · simp [hz]
  simp_rw [hs]
  rw [Finset.sum_add_distrib,← Finset.sum_filter,← Finset.sum_filter,← Finset.mul_sum,← Finset.mul_sum]
  congr 1
  · congr 1
    have hf := Finset.sum_fiberwise_eq_sum_filter
      (Finset.univ.filter (fun z : Q (2*h) => z j=0)) (Finset.range (h-1)) weight
      (fun z => (starRingEnd ℂ) (u (weight z))*u (weight z+1))
    simp only [Finset.mem_range,Finset.filter_filter] at hf
    rw [← hf]
    apply Finset.sum_congr rfl
    intro w hw
    have he : (∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z=w),
        (starRingEnd ℂ) (u (weight z))*u (weight z+1)) =
        ∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z=w),
          (starRingEnd ℂ) (u w)*u (w+1) := by
      apply Finset.sum_congr rfl
      intro z hz
      rw [(Finset.mem_filter.mp hz).2.2]
    rw [he,Finset.sum_const,card_zero_weight,nsmul_eq_mul]
    ring
  · rw [tie_edge_sum h hh q j,hb j]

def evenLengths (h w : ℕ) : ℝ := Nat.choose (2*h-1) w

theorem evenLengths_nonneg (h w : ℕ) : 0≤evenLengths h w := by unfold evenLengths; positivity

theorem even_length_sum (h : ℕ) (hh : 1≤h) :
    4*sumLen (evenLengths h) (h-1)+2*central h=(2^(2*h):ℝ) := by
  have hs := Nat.sum_range_choose (2*h-1)
  rw [show 2*h-1+1=h+h by omega,Finset.sum_range_add] at hs
  have he : (∑ k ∈ Finset.range h,Nat.choose (2*h-1) (h+k)) =
      ∑ k ∈ Finset.range h,Nat.choose (2*h-1) k := by
    rw [← Finset.sum_range_reflect (fun k => Nat.choose (2*h-1) k) h]
    apply Finset.sum_congr rfl
    intro k hk
    have hkn := Finset.mem_range.mp hk
    rw [show h-1-k=(2*h-1)-(h+k) by omega,Nat.choose_symm (by omega)]
  rw [he] at hs
  have hn : Nat.choose (2*h) h=2*Nat.choose (2*h-1) (h-1) := by
    have hp := Nat.choose_succ_succ (2*h-1) (h-1)
    have hs := Nat.choose_symm (n:=2*h-1) (k:=h-1) (by omega)
    rw [show 2*h-1-(h-1)=h by omega] at hs
    change Nat.choose (2*h-1+1) (h-1+1)=Nat.choose (2*h-1) (h-1)+Nat.choose (2*h-1) (h-1+1) at hp
    rw [show 2*h-1+1=2*h by omega,show h-1+1=h by omega,hs] at hp
    omega
  -- Re-establish the clean half sum (avoid rewriting h inside its own binomial arguments).
  have hs0 := Nat.sum_range_choose (2*h-1)
  have hr : 2*h-1+1=h+h := by omega
  rw [hr,Finset.sum_range_add,he] at hs0
  have hs1 : ∑ k ∈ Finset.range h,Nat.choose (2*h-1) k =
      ∑ k ∈ Finset.range (h-1),Nat.choose (2*h-1) k + Nat.choose (2*h-1) (h-1) := by
    have hh := Finset.sum_range_succ (fun k => Nat.choose (2*h-1) k) (h-1)
    rw [show h-1+1=h by omega] at hh
    exact hh
  rw [hs1] at hs0
  have hs2 : (2:ℝ)*((∑ k ∈ Finset.range (h-1),(Nat.choose (2*h-1) k:ℝ))+
      (Nat.choose (2*h-1) (h-1):ℝ))=2^(2*h-1) := by exact_mod_cast (show 2*((∑ k ∈ Finset.range (h-1),Nat.choose (2*h-1) k)+Nat.choose (2*h-1) (h-1))=2^(2*h-1) by omega)
  have hc : central h=2*(Nat.choose (2*h-1) (h-1):ℝ) := by unfold central; exact_mod_cast hn
  unfold sumLen evenLengths
  have hp : (2:ℝ)^(2*h)=2^(2*h-1)*2 := by conv_lhs => rw [show 2*h=2*h-1+1 by omega,pow_succ]
  rw [hc,hp]
  linarith

theorem even_inc_to_half (h k : ℕ) (hk : k<h-1) :
    evenLengths h k≤evenLengths h (k+1) := by
  have hh := Nat.choose_succ_right_eq (2*h-1) k
  have hc : (Nat.choose (2*h-1) (k+1):ℝ)*((k+1:ℕ):ℝ)=
      (Nat.choose (2*h-1) k:ℝ)*((2*h-1-k:ℕ):ℝ) := by exact_mod_cast hh
  have hnat : k+1≤2*h-1-k := by omega
  have hle : ((k+1:ℕ):ℝ)≤((2*h-1-k:ℕ):ℝ) := by exact_mod_cast hnat
  apply (mul_le_mul_iff_left₀ (by positivity : (0:ℝ)<((k+1:ℕ):ℝ))).mp
  unfold evenLengths
  exact (mul_le_mul_of_nonneg_left hle (by positivity)).trans (le_of_eq hc.symm)

theorem even_precentral_bound (h : ℕ) (hh : 2≤h) :
    maxLen (evenLengths h) (h-1)≤evenLengths h (h-2) := by
  have haux : ∀ k, k≤h-1 → maxLen (evenLengths h) k≤evenLengths h (h-2) := by
    intro k hk
    induction k with
    | zero => exact evenLengths_nonneg _ _
    | succ k ih =>
      have hb : ∀ j, j≤h-2 → k≤j → evenLengths h k≤evenLengths h j := by
        intro j
        induction j with
        | zero =>
          intro hj hkj
          have he : k=0 := by omega
          rw [he]
        | succ j ihj =>
          intro hj hkj
          by_cases he : k=j+1
          · simp [he]
          · exact le_trans (ihj (by omega) (by omega)) (even_inc_to_half h j (by omega))
      exact max_le (ih (by omega)) (hb _ (by omega) (by omega))
  exact haux _ (by omega)

theorem even_precentral_ratio (h : ℕ) (hh : 2≤h) :
    evenLengths h (h-2)=central h*(h-1:ℝ)/(2*(h+1)) := by
  have hc := Nat.choose_succ_right_eq (2*h-1) (h-2)
  rw [show h-2+1=h-1 by omega,show 2*h-1-(h-2)=h+1 by omega] at hc
  have hc' : (Nat.choose (2*h-1) (h-1):ℝ)*((h-1:ℕ):ℝ) =
      (Nat.choose (2*h-1) (h-2):ℝ)*((h+1:ℕ):ℝ) := by exact_mod_cast hc
  have hp := Nat.choose_succ_succ (2*h-1) (h-1)
  have hs := Nat.choose_symm (n:=2*h-1) (k:=h-1) (by omega)
  rw [show 2*h-1-(h-1)=h by omega] at hs
  change Nat.choose (2*h-1+1) (h-1+1)=Nat.choose (2*h-1) (h-1)+Nat.choose (2*h-1) (h-1+1) at hp
  rw [show 2*h-1+1=2*h by omega,show h-1+1=h by omega,hs] at hp
  have hreal : (Nat.choose (2*h) h:ℝ)=2*(Nat.choose (2*h-1) (h-1):ℝ) := by exact_mod_cast (show Nat.choose (2*h) h=2*Nat.choose (2*h-1) (h-1) by omega)
  rw [Nat.cast_sub (by omega : 1≤h)] at hc'
  unfold evenLengths central
  rw [eq_div_iff (by positivity),hreal]
  push_cast at hc' ⊢
  nlinarith

theorem coeff_5 : coeff 5=63/256 := by norm_num [coeff,central,Nat.choose]
theorem coeff_6 : coeff 6=231/1024 := by norm_num [coeff,central,Nat.choose]
theorem coeff_7 : coeff 7=429/2048 := by norm_num [coeff,central,Nat.choose]

theorem even_coeff_upper (h : ℕ) (hh : 4≤h) :
    Real.sqrt 2*coeff h≤1-2*coeff h := by
  have hc := coeff_antitone 4 h hh
  rw [coeff_4] at hc
  have hs : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
  have hp := Real.sqrt_nonneg 2
  have hbound : Real.sqrt 2≤10/7 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hc hp]

theorem even_coeff_lower (h : ℕ) (hh : 4≤h) :
    coeff h*(2+4*(h-1:ℝ)/(h+1)-Real.sqrt 2)≤1 := by
  have hs : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
  have hp := Real.sqrt_nonneg 2
  have hmin : 1≤Real.sqrt 2 := by nlinarith
  by_cases h4 : h=4
  · subst h; rw [coeff_4]; norm_num; linarith
  · by_cases h5 : h=5
    · subst h; rw [coeff_5]; norm_num; linarith
    · by_cases h6 : h=6
      · subst h; rw [coeff_6]; norm_num; linarith
      · have hc := coeff_antitone 7 h (by omega)
        rw [coeff_7] at hc
        have hfrac : ((h:ℝ)-1)/(h+1)≤1 := (div_le_iff₀ (by positivity)).mpr (by linarith)
        have hfrac2 : 4*((h:ℝ)-1)/(h+1)≤4 := by rw [mul_div_assoc]; linarith
        have hcoef := coeff_nonneg h
        have hmax : 7/5≤Real.sqrt 2 := by nlinarith
        have hpos : 0≤6-Real.sqrt 2 := by nlinarith
        calc
          _ ≤ coeff h*(6-Real.sqrt 2) := mul_le_mul_of_nonneg_left (by linarith) hcoef
          _ ≤ (429/2048)*(6-Real.sqrt 2) := mul_le_mul_of_nonneg_right hc hpos
          _ ≤ 1 := by linarith

theorem even_target_polygon (h : ℕ) (hh : 4≤h) :
    ∃ q : ℕ→ℂ, (∀ k<h-1,‖q k‖=evenLengths h k) ∧
      ∑ k ∈ Finset.range (h-1),q k=((central h/4:ℝ):ℂ)*(1+Complex.I) := by
  have hu := even_coeff_upper h hh
  have hl := even_coeff_lower h hh
  have hs := even_length_sum h (by omega)
  let M : ℝ := 2^(2*h)
  have hM : 0<M := by dsimp [M]; positivity
  have hu' : Real.sqrt 2*central h≤M-2*central h := by
    unfold coeff at hu
    change Real.sqrt 2*(central h/M)≤1-2*(central h/M) at hu
    have hm := mul_le_mul_of_nonneg_right hu hM.le
    field_simp at hm
    nlinarith
  have hl' : central h*(2+4*(h-1:ℝ)/(h+1)-Real.sqrt 2)≤M := by
    unfold coeff at hl
    change central h/M*(2+4*(h-1:ℝ)/(h+1)-Real.sqrt 2)≤1 at hl
    rw [div_mul_eq_mul_div] at hl
    simpa using (div_le_iff₀ hM).mp hl
  have hn : ‖((central h/4:ℝ):ℂ)*(1+Complex.I)‖=Real.sqrt 2*central h/4 := by
    have he : ((central h/4:ℝ):ℂ)*(1+Complex.I)=((central h/2:ℝ):ℂ)*(1+Complex.I)/2 := by push_cast; ring
    rw [he,norm_div,show ‖(2:ℂ)‖=2 by norm_num,target_norm]
    ring
  apply polygon_resultant _ _ (evenLengths_nonneg h)
  · rw [hn]
    have hmax := even_precentral_bound h (by omega)
    rw [even_precentral_ratio h (by omega)] at hmax
    dsimp [M] at hl'
    have he : central h*(2+4*(h-1:ℝ)/(h+1)-Real.sqrt 2) =
       2*central h+8*(central h*(h-1:ℝ)/(2*(h+1)))-Real.sqrt 2*central h := by field_simp; ring
    rw [he] at hl'
    have hp := central_pos h
    have hm := Real.sqrt_nonneg 2
    nlinarith
  · rw [hn]
    dsimp [M] at hu'
    linarith

def evenIncrements (h : ℕ) (q : ℕ→ℂ) : ℕ→ℂ :=
  fun k => if k<h-1 then q k/(evenLengths h k:ℂ) else 1

theorem evenIncrements_unit (h : ℕ) (q : ℕ→ℂ) (hq : ∀ k<h-1,‖q k‖=evenLengths h k) :
    unitPhases (evenIncrements h q) := by
  intro k
  have hnorm : ‖evenIncrements h q k‖=1 := by
    unfold evenIncrements
    by_cases hk : k<h-1
    · rw [if_pos hk,norm_div,hq k hk,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (evenLengths_nonneg h k)]
      exact div_self (by unfold evenLengths; exact_mod_cast (Nat.choose_pos (by omega : k≤2*h-1)).ne')
    · simp [hk]
  rw [mul_comm,Complex.mul_conj,Complex.normSq_eq_norm_sq,hnorm]
  norm_num

theorem even_attainment_zero_tie (h : ℕ) (hh : 4≤h) (q : Q (2*h)→ℂ)
    (hq : tieCondition h q) (hb : tieBalanced h q 0) :
    ∃ f : Amp (2*h), Flat f ∧ ∀ j : Fin (2*h), ∀ axis : Axis,
      (inner (U (by omega) f) (physical j axis (U (by omega) f))).re=coeff h := by
  obtain ⟨p,hp,hs⟩ := even_target_polygon h hh
  let d := evenIncrements h p
  have hd : unitPhases d := evenIncrements_unit h p hp
  let u := phaseSeq d
  have hu : unitPhases u := phaseSeq_unit d hd
  obtain ⟨f,hf,he⟩ := evenState_in_ansatz h (by omega) u q hu hq
  refine ⟨f,hf,?_⟩
  intro j axis
  have hz : (inner (U (by omega : 2≤2*h) f) (physical j Axis.Z (U (by omega : 2≤2*h) f))).re=coeff h := by
    rw [he]
    exact Z_even_exact h (by omega) u q hu hq j
  have hxy : inner (U (by omega : 2≤2*h) f) (physical j Axis.X (U (by omega : 2≤2*h) f))+
      Complex.I*inner (U (by omega : 2≤2*h) f) (physical j Axis.Y (U (by omega : 2≤2*h) f))=
      (coeff h:ℂ)*(1+Complex.I) := by
    rw [he,even_XY_exact h (by omega) u q 0 hb j,mul_zero,add_zero]
    have ht : (∑ w ∈ Finset.range (h-1),(Nat.choose (2*h-1) w:ℂ)*(starRingEnd ℂ) (u w)*u (w+1)) =
        ∑ w ∈ Finset.range (h-1),p w := by
      apply Finset.sum_congr rfl
      intro w hw
      rw [mul_assoc,phaseSeq_increment d hd w]
      have hk := Finset.mem_range.mp hw
      have hn : (evenLengths h w:ℂ)≠0 := by
        apply Complex.ofReal_ne_zero.mpr
        unfold evenLengths
        exact_mod_cast (Nat.choose_pos (by omega : w≤2*h-1)).ne'
      change (Nat.choose (2*h-1) w:ℂ)*d w=p w
      simp only [d,evenIncrements,if_pos hk]
      have hcast : (Nat.choose (2*h-1) w:ℂ)=(evenLengths h w:ℂ) := by unfold evenLengths; push_cast; rfl
      rw [hcast]
      field_simp
    rw [ht,hs]
    unfold coeff
    push_cast
    ring
  have hx0 := X_mean_real (U (by omega : 2≤2*h) f) j
  have hy0 := Y_mean_real (U (by omega : 2≤2*h) f) j
  have hx := congrArg Complex.re hxy
  have hy := congrArg Complex.im hxy
  simp only [Complex.add_re,Complex.mul_re,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_sub,
    Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,zero_add,sub_zero,mul_one] at hx
  simp only [Complex.add_im,Complex.mul_im,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_add,
    Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,mul_one] at hy
  rw [hy0,neg_zero,add_zero] at hx
  rw [hx0,zero_add] at hy
  cases axis
  · exact hx
  · exact hz
  · exact hy

/-- Six-bit source orientation certificate, little-endian indexing. -/
def mask6 (z : Q 6) : ℕ := ∑ i, (z i).val*2^i.val
def plusList : List ℕ := [7,13,22,25,26]
def plus6 (z : Q 6) : Bool :=
  if z 5=0 then decide (mask6 z ∈ plusList)
  else !(decide (mask6 (z+allOnes 6) ∈ plusList))

def aPlus : ℂ := (1+Complex.I)/((Real.sqrt 2:ℝ):ℂ)
def aMinus : ℂ := (1-Complex.I)/((Real.sqrt 2:ℝ):ℂ)
def q6 (z : Q 6) : ℂ := if plus6 z then aPlus else aMinus

theorem plus6_flip (z : Q 6) : plus6 (z+allOnes 6)= !plus6 z := by
  have h : ∀ z : Q 6, plus6 (z+allOnes 6)= !plus6 z := by decide +kernel
  exact h z

theorem plus6_count (j : Fin 6) :
    (Finset.univ.filter (fun z : Q 6 => (weight z=3 ∧ z j=1) ∧ plus6 z=true)).card=5 := by
  fin_cases j <;> decide +kernel

theorem minus6_count (j : Fin 6) :
    (Finset.univ.filter (fun z : Q 6 => (weight z=3 ∧ z j=1) ∧ ¬plus6 z=true)).card=5 := by
  fin_cases j <;> decide +kernel

theorem aPlus_unit : (starRingEnd ℂ) aPlus*aPlus=1 := by
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  have hn : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hs; norm_num at hs
  unfold aPlus
  rw [map_div₀,map_add,Complex.conj_I,map_one,Complex.conj_ofReal]
  field_simp
  rw [hs]
  linear_combination -Complex.I_sq

theorem aMinus_unit : (starRingEnd ℂ) aMinus*aMinus=1 := by
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  have hn : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hs; norm_num at hs
  unfold aMinus
  rw [map_div₀,map_sub,Complex.conj_I,map_one,Complex.conj_ofReal]
  field_simp
  rw [hs]
  linear_combination -Complex.I_sq

theorem aCross : ((starRingEnd ℂ) aPlus*aMinus).re=0 := by
  unfold aPlus aMinus
  rw [map_div₀,map_add,Complex.conj_I,map_one,Complex.conj_ofReal,div_mul_div_comm]
  have he : (1-Complex.I)*(1-Complex.I)=-2*Complex.I := by linear_combination Complex.I_sq
  rw [← sub_eq_add_neg,he,← pow_two]
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  rw [hs]
  have he : (-2*Complex.I)/2=-Complex.I := by ring
  rw [he]
  simp

theorem q6_condition : tieCondition 3 q6 := by
  intro z hz
  have hrev : ((starRingEnd ℂ) aMinus*aPlus).re=0 := by
    have hh : (starRingEnd ℂ) ((starRingEnd ℂ) aPlus*aMinus) =
        (starRingEnd ℂ) aMinus*aPlus := by rw [map_mul,Complex.conj_conj,mul_comm]
    rw [← hh,Complex.conj_re,aCross]
  have hflip := plus6_flip z
  cases h : plus6 z
  · simp [q6,h,hflip,aMinus_unit,hrev]
  · simp only [q6,h,hflip,Bool.not_true,if_pos,if_false,Bool.false_eq_true]
    exact ⟨aPlus_unit,aCross⟩

theorem q6_balanced : tieBalanced 3 q6 (5*((Real.sqrt 2:ℝ):ℂ)) := by
  intro j
  let S : Finset (Q 6) := Finset.univ.filter (fun z => weight z=3 ∧ z j=1)
  change ∑ z ∈ S,q6 z=_
  rw [← Finset.sum_filter_add_sum_filter_not S (fun z => plus6 z=true) q6]
  have h1 : (∑ z ∈ S.filter (fun z => plus6 z=true),q6 z) = ∑ z ∈ S.filter (fun z => plus6 z=true),aPlus := by
    apply Finset.sum_congr rfl
    intro z hz
    simp [q6,(Finset.mem_filter.mp hz).2]
  have h2 : (∑ z ∈ S.filter (fun z => ¬plus6 z=true),q6 z) = ∑ z ∈ S.filter (fun z => ¬plus6 z=true),aMinus := by
    apply Finset.sum_congr rfl
    intro z hz
    simp [q6,(Finset.mem_filter.mp hz).2]
  rw [h1,h2,Finset.sum_const,Finset.sum_const,nsmul_eq_mul,nsmul_eq_mul]
  simp only [S,Finset.filter_filter,plus6_count,minus6_count]
  norm_num [aPlus,aMinus]
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  have hn : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hs; norm_num at hs
  field_simp
  linear_combination -hs

def lens6 (k : ℕ) : ℝ := if k=0 then 1 else if k=1 ∨ k=2 then 5 else 0

theorem lens6_target :
    ∃ p : ℕ→ℂ, (∀ k<3,‖p k‖=lens6 k) ∧ ∑ k ∈ Finset.range 3,p k=5*(1+Complex.I) := by
  have hnorm : ‖(5:ℂ)*(1+Complex.I)‖=5*Real.sqrt 2 := by
    rw [norm_mul,show ‖(5:ℂ)‖=5 by norm_num]
    congr 1
    apply norm_of_sq _ _ (Real.sqrt_nonneg 2)
    norm_num [Real.sq_sqrt (by norm_num : (0:ℝ)≤2)]
  have hL : ∀ k,0≤lens6 k := by
    intro k
    unfold lens6
    split
    · norm_num
    · split <;> norm_num
  have hs : sumLen lens6 3=11 := by norm_num [sumLen,lens6,Finset.sum_range_succ]
  have hm : maxLen lens6 3=5 := by norm_num [maxLen,lens6]
  apply polygon_resultant lens6 3 hL
  · rw [hm,hs,hnorm]
    have hp := Real.sqrt_nonneg 2
    linarith
  · rw [hs,hnorm]
    have hp := Real.sqrt_nonneg 2
    have hh : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
    nlinarith

theorem unit_of_norm {z : ℂ} (h : ‖z‖=1) : (starRingEnd ℂ) z*z=1 := by
  rw [mul_comm,Complex.mul_conj,Complex.normSq_eq_norm_sq,h]
  norm_num

theorem norm_of_unit {z : ℂ} (h : (starRingEnd ℂ) z*z=1) : ‖z‖=1 := by
  rw [mul_comm,Complex.mul_conj,Complex.normSq_eq_norm_sq] at h
  have hh : ‖z‖^2=(1:ℝ) := by exact_mod_cast h
  nlinarith [norm_nonneg z]

theorem six_sharp_attainment :
    ∃ f : Amp 6, Flat f ∧ ∀ j : Fin 6, ∀ axis : Axis,
      (inner (U (by decide) f) (physical j axis (U (by decide) f))).re=coeff 3 := by
  obtain ⟨p,hp,hs⟩ := lens6_target
  have h0 : ‖p 0‖=1 := by simpa [lens6] using hp 0 (by decide)
  have h1 : ‖p 1‖=5 := by simpa [lens6] using hp 1 (by decide)
  have h2 : ‖p 2‖=5 := by simpa [lens6] using hp 2 (by decide)
  let d0 := p 0
  let d1 := p 1/5
  let d2 := p 2/5
  have hd0 : (starRingEnd ℂ) d0*d0=1 := unit_of_norm h0
  have hd1 : (starRingEnd ℂ) d1*d1=1 := by apply unit_of_norm; simp [d1,norm_div,h1]
  have hd2 : (starRingEnd ℂ) d2*d2=1 := by apply unit_of_norm; simp [d2,norm_div,h2]
  let u2 := (starRingEnd ℂ) d2
  let u1 := u2*(starRingEnd ℂ) d1
  let u0 := u1*(starRingEnd ℂ) d0
  let u : ℕ→ℂ := fun k => if k=0 then u0 else if k=1 then u1 else if k=2 then u2 else 1
  have hu2 : (starRingEnd ℂ) u2*u2=1 := by dsimp [u2]; rw [Complex.conj_conj,mul_comm,hd2]
  have hu1 : (starRingEnd ℂ) u1*u1=1 := by
    change (starRingEnd ℂ) (u2*(starRingEnd ℂ) d1)*_=_
    simp only [map_mul,Complex.conj_conj]
    calc
      _ = ((starRingEnd ℂ) u2*u2)*((starRingEnd ℂ) d1*d1) := by ring
      _ = _ := by rw [hu2,hd1,one_mul]
  have hu0 : (starRingEnd ℂ) u0*u0=1 := by
    change (starRingEnd ℂ) (u1*(starRingEnd ℂ) d0)*_=_
    simp only [map_mul,Complex.conj_conj]
    calc
      _ = ((starRingEnd ℂ) u1*u1)*((starRingEnd ℂ) d0*d0) := by ring
      _ = _ := by rw [hu1,hd0,one_mul]
  have hu : unitPhases u := by
    intro k
    unfold u
    split <;> first | exact hu0 | split <;> first | exact hu1 | split <;> first | exact hu2 | simp
  have hinc0 : (starRingEnd ℂ) (u 0)*u 1=d0 := by
    change (starRingEnd ℂ) u0*u1=_
    dsimp [u0]
    rw [map_mul,Complex.conj_conj]
    calc
      _ = d0*((starRingEnd ℂ) u1*u1) := by ring
      _ = _ := by rw [hu1,mul_one]
  have hinc1 : (starRingEnd ℂ) (u 1)*u 2=d1 := by
    change (starRingEnd ℂ) u1*u2=_
    change (starRingEnd ℂ) (u2*(starRingEnd ℂ) d1)*u2=_
    simp only [map_mul,Complex.conj_conj]
    calc
      _ = d1*((starRingEnd ℂ) u2*u2) := by ring
      _ = _ := by rw [hu2,mul_one]
  have hinc2 : (starRingEnd ℂ) (u 2)=d2 := by change (starRingEnd ℂ) u2=d2; exact Complex.conj_conj _
  obtain ⟨f,hf,he⟩ := evenState_in_ansatz 3 (by decide) u q6 hu q6_condition
  refine ⟨f,hf,?_⟩
  intro j axis
  have hz : (inner (U (by decide : 2≤6) f) (physical j Axis.Z (U (by decide : 2≤6) f))).re=coeff 3 := by
    rw [he]
    exact Z_even_exact 3 (by decide) u q6 hu q6_condition j
  have hxy : inner (U (by decide : 2≤6) f) (physical j Axis.X (U (by decide : 2≤6) f))+
      Complex.I*inner (U (by decide : 2≤6) f) (physical j Axis.Y (U (by decide : 2≤6) f))=
      (coeff 3:ℂ)*(1+Complex.I) := by
    rw [he,even_XY_exact 3 (by decide) u q6 _ q6_balanced j]
    change (4*(∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*(starRingEnd ℂ) (u w)*u (w+1))+
      2*((Real.sqrt 2:ℝ):ℂ)*(starRingEnd ℂ) (u 2)*(5*((Real.sqrt 2:ℝ):ℂ)))/(2^6:ℂ)=_
    rw [Finset.sum_range_succ,Finset.sum_range_succ,Finset.sum_range_zero]
    norm_num
    rw [mul_assoc,hinc0,mul_assoc,hinc1,hinc2]
    have hs' : p 0+p 1+p 2=5*(1+Complex.I) := by simpa [Finset.sum_range_succ] using hs
    rw [coeff_3]
    push_cast
    have hsq : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
    dsimp [d0,d1,d2]
    linear_combination (1/16:ℂ)*hs' + (p 2/32)*hsq
  have hx0 := X_mean_real (U (by decide : 2≤6) f) j
  have hy0 := Y_mean_real (U (by decide : 2≤6) f) j
  have hx := congrArg Complex.re hxy
  have hy := congrArg Complex.im hxy
  simp only [Complex.add_re,Complex.mul_re,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_sub,
    Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,zero_add,sub_zero,mul_one] at hx
  simp only [Complex.add_im,Complex.mul_im,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_add,
    Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,mul_one] at hy
  rw [hy0,neg_zero,add_zero] at hx
  rw [hx0,zero_add] at hy
  cases axis
  · exact hx
  · exact hz
  · exact hy

def gauss4 (k : ZMod 4) : ℤ×ℤ :=
  if k=0 then (1,0) else if k=1 then (0,1) else if k=2 then (-1,0) else (0,-1)
def phase4 (k : ZMod 4) : ℂ := (gauss4 k).1+(gauss4 k).2*Complex.I

theorem gauss4_mul (a b : ZMod 4) :
    gauss4 (a+b)=((gauss4 a).1*(gauss4 b).1-(gauss4 a).2*(gauss4 b).2,
      (gauss4 a).1*(gauss4 b).2+(gauss4 a).2*(gauss4 b).1) := by
  have h : ∀ a b : ZMod 4, gauss4 (a+b)=
      ((gauss4 a).1*(gauss4 b).1-(gauss4 a).2*(gauss4 b).2,
        (gauss4 a).1*(gauss4 b).2+(gauss4 a).2*(gauss4 b).1) := by decide +kernel
  exact h a b

theorem phase4_mul (a b : ZMod 4) : phase4 (a+b)=phase4 a*phase4 b := by
  unfold phase4
  rw [gauss4_mul]
  push_cast
  linear_combination -((gauss4 a).2:ℂ)*(gauss4 b).2*Complex.I_sq

theorem gauss4_conj (a : ZMod 4) :
    gauss4 (-a)=((gauss4 a).1,-(gauss4 a).2) := by
  have h : ∀ a : ZMod 4,gauss4 (-a)=((gauss4 a).1,-(gauss4 a).2) := by decide +kernel
  exact h a

theorem phase4_conj (a : ZMod 4) : (starRingEnd ℂ) (phase4 a)=phase4 (-a) := by
  unfold phase4
  rw [gauss4_conj,map_add,map_mul,map_intCast,map_intCast,Complex.conj_I]
  push_cast
  ring

theorem phase4_unit (a : ZMod 4) : (starRingEnd ℂ) (phase4 a)*phase4 a=1 := by
  rw [phase4_conj,← phase4_mul,neg_add_cancel]
  norm_num [phase4,gauss4]

theorem phase4_re (a : ZMod 4) : (phase4 a).re=((gauss4 a).1:ℝ) := by
  simp [phase4,Complex.mul_re]

def exp159 (z : Q 4) : ZMod 4 :=
  let a := bit4 (z 0)
  let b := bit4 (z 1)
  let c := bit4 (z 2)
  let d := bit4 (z 3)
  b*c+3*c*d+2*a*b*c+a*b*d+3*a*c*d+a*b*c*d

def f159 (z : Q 4) : ℂ := phase4 (exp159 z)

theorem f159_flat : Flat f159 := by
  intro z
  unfold mass f159
  rw [phase4_unit]
  simp

theorem row_k_phase (j : Fin 4) (axis : Axis) :
    Complex.I^(row 4 (by decide) j axis).k=phase4 ((row 4 (by decide) j axis).k:ZMod 4) := by
  have h0 : phase4 (0:ZMod 4)=1 := by norm_num [phase4,gauss4]
  have h1 : phase4 (1:ZMod 4)=Complex.I := by norm_num [phase4,gauss4,show (1:ZMod 4)≠0 by decide]
  have hm : phase4 (-1:ZMod 4)=-Complex.I := by
    rw [← phase4_conj,h1,Complex.conj_I]
  have hi : Complex.I^(-1:ℤ)=-Complex.I := by rw [zpow_neg_one]; field_simp; rw [Complex.I_sq]; ring
  cases axis
  · simp [row,h0]
  · simp [row,h0]
  · by_cases h : j.val+1=4
    · simp [row,h,hi,hm]
    · simp [row,h,h1]

def score159 (j : Fin 4) (axis : Axis) : ℤ :=
  let r := row 4 (by decide) j axis
  ∑ z : Q 4, char r.b (z+r.a)*(gauss4 ((r.k:ZMod 4)+exp159 (z+r.a)-exp159 z)).1

theorem score159_exact (j : Fin 4) (axis : Axis) : score159 j axis=6 ∨ score159 j axis=(-6) := by
  fin_cases j <;> cases axis <;> decide +kernel

theorem physical159_score (j : Fin 4) (axis : Axis) :
    (inner (U (by decide : 2≤4) f159) (physical j axis (U (by decide : 2≤4) f159))).re =
      (score159 j axis:ℝ)/16 := by
  let r := row 4 (by decide) j axis
  have hp : physical j axis (U (by decide : 2≤4) f159)=U (by decide : 2≤4) (P r f159) := by
    rw [← physical_pullback (by decide : 2≤4) j axis,U_Udag]
  rw [hp,U_inner]
  unfold inner
  rw [card_cube]
  norm_num
  suffices (∑ z : Q 4,((starRingEnd ℂ) (f159 z)*P r f159 z).re)=(score159 j axis:ℝ) by
    simpa [Complex.mul_re] using this
  unfold score159
  push_cast
  apply Finset.sum_congr rfl
  intro z hz
  change ((starRingEnd ℂ) (phase4 (exp159 z))*((Complex.I^r.k)*((char r.b (z+r.a):ℂ)*phase4 (exp159 (z+r.a))))).re=_
  rw [phase4_conj,show Complex.I^r.k=phase4 (r.k:ZMod 4) from row_k_phase j axis]
  have he : (phase4 (-exp159 z)*(phase4 (r.k:ZMod 4)*((char r.b (z+r.a):ℂ)*phase4 (exp159 (z+r.a))))) =
      (char r.b (z+r.a):ℂ)*(phase4 (-exp159 z)*phase4 (r.k:ZMod 4)*phase4 (exp159 (z+r.a))) := by ring
  rw [he,← phase4_mul,← phase4_mul]
  have hm : -exp159 z+(r.k:ZMod 4)+exp159 (z+r.a)=(r.k:ZMod 4)+exp159 (z+r.a)-exp159 z := by abel
  rw [hm]
  simp [Complex.mul_re,phase4_re]
  rfl

/-- Prior four-qubit phase polynomial class159 reaches the new universal maximum. -/
theorem four_sharp_attainment :
    ∃ f : Amp 4, Flat f ∧ ∀ j : Fin 4, ∀ axis : Axis,
      |(inner (U (by decide) f) (physical j axis (U (by decide) f))).re|=coeff 2 := by
  refine ⟨f159,f159_flat,?_⟩
  intro j axis
  rw [physical159_score,coeff_2]
  rcases score159_exact j axis with h|h <;> rw [h] <;> norm_num

end
end EJMEven

#print axioms EJMEven.evenState_mass
#print axioms EJMEven.evenState_pair
#print axioms EJMEven.evenState_in_ansatz
#print axioms EJMEven.Z_even_symmetric
#print axioms EJMEven.even_saturates_score
#print axioms EJMEven.Z_even_exact
#print axioms EJMEven.tie_edge_sum
#print axioms EJMEven.even_XY_exact
#print axioms EJMEven.evenLengths_nonneg
#print axioms EJMEven.even_length_sum
#print axioms EJMEven.even_inc_to_half
#print axioms EJMEven.even_precentral_bound
#print axioms EJMEven.even_precentral_ratio
#print axioms EJMEven.coeff_5
#print axioms EJMEven.coeff_6
#print axioms EJMEven.coeff_7
#print axioms EJMEven.even_coeff_upper
#print axioms EJMEven.even_coeff_lower
#print axioms EJMEven.even_target_polygon
#print axioms EJMEven.evenIncrements_unit
#print axioms EJMEven.even_attainment_zero_tie
#print axioms EJMEven.plus6_flip
#print axioms EJMEven.plus6_count
#print axioms EJMEven.minus6_count
#print axioms EJMEven.aPlus_unit
#print axioms EJMEven.aMinus_unit
#print axioms EJMEven.aCross
#print axioms EJMEven.q6_condition
#print axioms EJMEven.q6_balanced
#print axioms EJMEven.lens6_target
#print axioms EJMEven.unit_of_norm
#print axioms EJMEven.norm_of_unit
#print axioms EJMEven.six_sharp_attainment
#print axioms EJMEven.gauss4_mul
#print axioms EJMEven.phase4_mul
#print axioms EJMEven.gauss4_conj
#print axioms EJMEven.phase4_conj
#print axioms EJMEven.phase4_unit
#print axioms EJMEven.phase4_re
#print axioms EJMEven.f159_flat
#print axioms EJMEven.row_k_phase
#print axioms EJMEven.score159_exact
#print axioms EJMEven.physical159_score
#print axioms EJMEven.four_sharp_attainment
