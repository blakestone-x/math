import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace PengSteeleUpper
noncomputable section
open Real

def f (n : ℕ) : ℝ := if n=0 then 0 else √(2*(n:ℝ))+Real.log (n:ℝ)/6

theorem f_pos_formula {n : ℕ} (hn : 0<n) :
    f n = √(2*(n:ℝ))+Real.log (n:ℝ)/6 := by simp [f, Nat.ne_of_gt hn]

theorem f_nonneg (n : ℕ) : 0 ≤ f n := by
  by_cases h : n=0
  · simp [f,h]
  · rw [f_pos_formula (Nat.pos_of_ne_zero h)]
    have hn : (1:ℝ) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr h
    exact add_nonneg (Real.sqrt_nonneg _) (div_nonneg (Real.log_nonneg hn) (by norm_num))

theorem f_mono : Monotone f := by
  intro a b hab
  by_cases ha : a=0
  · subst a; simpa [f] using f_nonneg b
  · have ha' := Nat.pos_of_ne_zero ha
    have hb : 0<b := lt_of_lt_of_le ha' hab
    rw [f_pos_formula ha', f_pos_formula hb]
    have h1 : (a:ℝ) ≤ b := by exact_mod_cast hab
    have h2 : 0 < (a:ℝ) := by exact_mod_cast ha'
    have hlog := Real.log_le_log h2 h1
    have hsqrt : √(2*(a:ℝ)) ≤ √(2*(b:ℝ)) := Real.sqrt_le_sqrt (by linarith)
    linarith

theorem log_lower {u : ℝ} (hu : 0≤u) :
    u-u^2 ≤ Real.log (1+u) := by
  have hp : 0 < 1+u := by linarith
  have h := Real.log_le_sub_one_of_pos (inv_pos.mpr hp)
  rw [Real.log_inv] at h
  have hdiv : u-u^2 ≤ u/(1+u) := by
    apply (le_div_iff₀ hp).2
    nlinarith [mul_nonneg (sq_nonneg u) hu]
  have hident : (1+u)⁻¹-1 = -u/(1+u) := by field_simp <;> ring
  rw [hident, neg_div] at h
  linarith

theorem log_drop_bounds {N J : ℝ} (hN : 0<N) (hJ : 0≤J) (hJN : J<N) :
    J/N ≤ Real.log N-Real.log (N-J) ∧
    Real.log N-Real.log (N-J) ≤ J/(N-J) := by
  have hP : 0 < N-J := by linarith
  have h := Real.log_le_sub_one_of_pos (div_pos hP hN)
  rw [Real.log_div (ne_of_gt hP) (ne_of_gt hN)] at h
  have hh := Real.log_le_sub_one_of_pos (div_pos hN hP)
  rw [Real.log_div (ne_of_gt hN) (ne_of_gt hP)] at hh
  have h1 : (N-J)/N-1 = -(J/N) := by field_simp <;> ring
  have h2 : N/(N-J)-1 = J/(N-J) := by field_simp <;> ring
  rw [h1] at h; rw [h2] at hh
  constructor <;> linarith

theorem sqrt_drop_lower {A J : ℝ} (hA : 0<A) (hJ : 0≤J) (hP : 0≤A^2-2*J) :
    J/A+J^2/(2*A^3) ≤ A-√(A^2-2*J) := by
  have hs := Real.sq_sqrt hP
  have hs0 := Real.sqrt_nonneg (A^2-2*J)
  have hle : √(A^2-2*J) ≤ A := by
    have H := Real.sqrt_le_sqrt (show A^2-2*J ≤ A^2 by linarith)
    rw [Real.sqrt_sq_eq_abs, abs_of_pos hA] at H
    exact H
  let D := A-√(A^2-2*J)
  have hD : 0≤D := sub_nonneg.mpr hle
  have hD2 : D^2 = 2*A*D-2*J := by dsimp [D]; nlinarith
  have hfirst : J/A≤D := by
    apply (div_le_iff₀ hA).2
    nlinarith [sq_nonneg D]
  have hfirst0 : 0≤J/A := div_nonneg hJ hA.le
  have hsq : (J/A)^2 ≤ D^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hfirst) (add_nonneg hD hfirst0)]
  have hdiv : J^2/(2*A^3) = (J/A)^2/(2*A) := by
    field_simp
    left
    ring
  rw [hdiv]
  change J/A+(J/A)^2/(2*A) ≤ D
  have hA2 : 0<2*A := by positivity
  have hel : D-J/A = D^2/(2*A) := by
    apply (eq_div_iff (ne_of_gt hA2)).2
    calc
      (D-J/A)*(2*A) = 2*A*D-2*J := by field_simp <;> ring
      _ = D^2 := hD2.symm
  linarith [div_le_div_of_nonneg_right hsq hA2.le]

theorem sqrt_forward_lower {A : ℝ} (hA : 0<A) :
    1/A-1/(2*A^3) ≤ √(A^2+2)-A := by
  have hs := Real.sq_sqrt (show 0≤A^2+2 by positivity)
  have hle : A≤√(A^2+2) := by
    have H := Real.sqrt_le_sqrt (show A^2≤A^2+2 by linarith)
    rwa [Real.sqrt_sq_eq_abs, abs_of_pos hA] at H
  let D := √(A^2+2)-A
  have hd : 0≤D := sub_nonneg.mpr hle
  have hd2 : D^2 = 2-2*A*D := by dsimp [D]; nlinarith
  have hu : D≤1/A := by
    apply (le_div_iff₀ hA).2
    nlinarith [sq_nonneg D]
  have h1 : D^2 ≤ (1/A)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hu) (add_nonneg hd (by positivity : 0≤1/A))]
  have hA2 : 0<2*A := by positivity
  have hident : 1/A-D = D^2/(2*A) := by
    apply (eq_div_iff (ne_of_gt hA2)).2
    calc
      (1/A-D)*(2*A) = 2-2*A*D := by field_simp <;> ring
      _ = D^2 := hd2.symm
  have hh : (1/A)^2/(2*A) = 1/(2*A^3) := by field_simp <;> ring
  have h := div_le_div_of_nonneg_right h1 hA2.le
  rw [hh] at h
  change 1/A-1/(2*A^3) ≤ D
  linarith

theorem root_threshold_lower {A : ℝ} (hA : 4≤A) :
    A-√(A^2-2*A+4) ≤ 1-1/A ∧
    (2*(A-2)/(A^2-2*A+4))/6 ≤ 1/A := by
  have hA0 : 0<A := by linarith
  have hp : 0 < A^2-2*A+4 := by nlinarith [sq_nonneg (A-1)]
  have hs : 0≤√(A^2-2*A+4) := Real.sqrt_nonneg _
  have hsq := Real.sq_sqrt hp.le
  have hI : 0≤1/A := by positivity
  have hAi : A*(1/A)=1 := by field_simp
  have hIle : 1/A≤1 := by
    apply (div_le_iff₀ hA0).2
    linarith
  have htarget : 0≤A-1+1/A := by linarith
  have hsqbound : (A-1+1/A)^2 ≤ A^2-2*A+4 := by
    have hh : (1/A)^2≤2/A := by
      rw [show 2/A=2*(1/A) by ring]
      nlinarith [mul_nonneg hI (by linarith : 0≤2-1/A)]
    nlinarith
  have htargetle : A-1+1/A≤√(A^2-2*A+4) := by nlinarith
  constructor
  · linarith
  · have h1 : 2*(A-2)/(A^2-2*A+4) ≤ 6/A := by
      apply (div_le_iff₀ hp).2
      have hs : (6/A)*(A^2-2*A+4) = 6*A-12+24/A := by field_simp <;> ring
      rw [hs,show 24/A=24*(1/A) by ring]
      linarith
    rw [show 6/A=6*(1/A) by ring] at h1
    linarith

def poly (A t : ℝ) : ℝ :=
  t-t*(t-1)/(2*A)-t*(t-1)/(6*A^2)-t*(t-1)*(2*t-1)/(12*A^3)

def Hupper (A : ℝ) : ℝ :=
  A/2+1/6+17/(36*A)+1/(12*A^2)+5/(2*A^3)

theorem poly_upper {A t : ℝ} (hA : 4≤A) (ht1 : A-2≤t) (ht2 : t≤A+1) :
    poly A t ≤ Hupper A := by
  let r := t-A
  have hA0 : 0<A := by linarith
  have hr1 : -2≤r := by dsimp [r]; linarith
  have hr2 : r≤1 := by dsimp [r]; linarith
  have h1 : -r^2/2-r/3+5/12≤17/36 := by nlinarith [sq_nonneg (r+1/3)]
  have h2 : -(r^2-r)≤1/4 := by nlinarith [sq_nonneg (r-1/2)]
  have h3 : -(6*r^2-6*r+1)≤1/2 := by nlinarith [sq_nonneg (r-1/2)]
  have h4 : -(r*(r-1)*(2*r-1))≤30 := by
    have ha : |r|≤2 := abs_le.mpr ⟨hr1,by linarith⟩
    have hb : |r-1|≤3 := abs_le.mpr ⟨by linarith,by linarith⟩
    have hc : |2*r-1|≤5 := abs_le.mpr ⟨by linarith,by linarith⟩
    have hab : |r| * |r-1|≤6 := by nlinarith [mul_le_mul ha hb (abs_nonneg _) (by norm_num : (0:ℝ)≤2)]
    have habc : |r| * |r-1| * |2*r-1|≤30 := by nlinarith [mul_le_mul hab hc (abs_nonneg _) (by norm_num : (0:ℝ)≤6)]
    have hh : -(r*(r-1)*(2*r-1)) ≤ |r*(r-1)*(2*r-1)| := neg_le_abs _
    rw [abs_mul,abs_mul] at hh
    linarith
  have h5 := div_le_div_of_nonneg_right h1 hA0.le
  have h6 := div_le_div_of_nonneg_right h2 (show 0≤6*A^2 by positivity)
  have h7 := div_le_div_of_nonneg_right h3 (show 0≤12*A^2 by positivity)
  have h8 := div_le_div_of_nonneg_right h4 (show 0≤12*A^3 by positivity)
  have hident : poly A t =
      A/2+1/6+(-r^2/2-r/3+5/12)/A
        +(-(r^2-r))/(6*A^2)+(-(6*r^2-6*r+1))/(12*A^2)
        +(-(r*(r-1)*(2*r-1)))/(12*A^3) := by
    unfold poly r; field_simp <;> ring
  rw [hident]
  unfold Hupper
  have he1 : (17/36:ℝ)/A=17/(36*A) := by ring
  have he2 : (1/4:ℝ)/(6*A^2)+(1/2:ℝ)/(12*A^2)=1/(12*A^2) := by ring
  have he3 : (30:ℝ)/(12*A^3)=5/(2*A^3) := by ring
  linarith

def forwardLower (A : ℝ) : ℝ := 1/A-1/(2*A^3)+1/(3*A^2)-2/(3*A^4)

theorem forward_strict {A : ℝ} (hA : 4≤A) :
    Hupper A < (A^2/2+1)*forwardLower A := by
  have hA0 : 0<A := by linarith
  have hA2 : 16≤A^2 := by nlinarith [sq_nonneg (A-4)]
  have hA3 : 64≤A^3 := by nlinarith [mul_le_mul_of_nonneg_right hA2 (show 0≤A by linarith)]
  have hI : 1/A≤1/4 := by apply (div_le_iff₀ hA0).2; linarith
  have hI2 : 1/A^2≤1/16 := by apply (div_le_iff₀ (by positivity : 0<A^2)).2; linarith
  have hI3 : 1/A^3≤1/64 := by apply (div_le_iff₀ (by positivity : 0<A^3)).2; linarith
  have hdiff : A*((A^2/2+1)*forwardLower A-Hupper A) =
      5/18-1/(12*A)-3/A^2-2/(3*A^3) := by
    unfold forwardLower Hupper; field_simp <;> ring
  have he1 : 1/(12*A)=(1/A)/12 := by ring
  have he2 : 2/(3*A^3)=2*(1/A^3)/3 := by ring
  rw [he1,he2,show 3/A^2=3*(1/A^2) by ring] at hdiff
  have hh : 0<A*((A^2/2+1)*forwardLower A-Hupper A) := by linarith
  have := pos_of_mul_pos_right hh hA0.le
  linarith

def gain (n j : ℕ) : ℝ := 1-f n+f (n-j)

theorem gain_antitone (n : ℕ) : Antitone (gain n) := by
  intro a b hab
  unfold gain
  have h := f_mono (Nat.sub_le_sub_left hab n)
  linarith

theorem Nfacts {n : ℕ} (hn : 8≤n) :
    4≤√(2*(n:ℝ)) ∧ √(2*(n:ℝ))^2=2*(n:ℝ) := by
  have hn' : (8:ℝ)≤n := by exact_mod_cast hn
  have hs := Real.sq_sqrt (show 0≤2*(n:ℝ) by positivity)
  have h0 := Real.sqrt_nonneg (2*(n:ℝ))
  constructor
  · nlinarith
  · exact hs

theorem gain_drop_lower {n j : ℕ} (hn : 8≤n) (hj : j<n) :
    let A := √(2*(n:ℝ))
    (j:ℝ)/A+(j:ℝ)^2/(2*A^3)+(j:ℝ)/(3*A^2) ≤ f n-f (n-j) := by
  intro A
  have ⟨hA, hAs⟩ := Nfacts hn
  change 4≤A at hA
  change A^2=2*(n:ℝ) at hAs
  have hA0 : 0<A := by linarith
  have hn0 : 0<n := by omega
  have hnj : 0<n-j := by omega
  have hN : 0<(n:ℝ) := by exact_mod_cast hn0
  have hJ : (j:ℝ)<n := by exact_mod_cast hj
  have hcast : ((n-j:ℕ):ℝ)=(n:ℝ)-(j:ℝ) := Nat.cast_sub hj.le
  have hs : √(2*((n-j:ℕ):ℝ))=√(A^2-2*(j:ℝ)) := by rw [hcast,hAs]; congr 1 <;> ring
  have h := sqrt_drop_lower hA0 (show 0≤(j:ℝ) by positivity) (show 0≤A^2-2*(j:ℝ) by linarith)
  have hl := (log_drop_bounds hN (show 0≤(j:ℝ) by positivity) hJ).1
  have hident : (j:ℝ)/(3*A^2)=((j:ℝ)/(n:ℝ))/6 := by rw [hAs]; ring
  rw [f_pos_formula hn0,f_pos_formula hnj,hs,hcast,hident]
  change _ ≤ A+Real.log (n:ℝ)/6-(√(A^2-2*(j:ℝ))+Real.log ((n:ℝ)-(j:ℝ))/6)
  linarith

theorem gain_nonneg_small {n j : ℕ} (hn : 8≤n)
    (hj : (j:ℝ) ≤ √(2*(n:ℝ))-2) : 0≤gain n j := by
  let A := √(2*(n:ℝ))
  have ⟨hA,hAs⟩ := Nfacts hn
  change 4≤A at hA
  change A^2=2*(n:ℝ) at hAs
  change (j:ℝ)≤A-2 at hj
  have hA0 : 0<A := by linarith
  have hn0 : 0<n := by omega
  have h1 : (j:ℝ)<n := by nlinarith [sq_nonneg (A-1)]
  have hjn : j<n := by exact_mod_cast h1
  have hnj : 0<n-j := by omega
  have hN : 0<(n:ℝ) := by exact_mod_cast hn0
  have hcast : ((n-j:ℕ):ℝ)=(n:ℝ)-(j:ℝ) := Nat.cast_sub hjn.le
  have hs : √(2*((n-j:ℕ):ℝ))=√(A^2-2*(j:ℝ)) := by rw [hcast,hAs]; congr 1 <;> ring
  have ⟨hr,hl⟩ := root_threshold_lower hA
  have hmono : √(A^2-2*A+4)≤√(A^2-2*(j:ℝ)) := Real.sqrt_le_sqrt (by linarith)
  have hdrop : A-√(A^2-2*(j:ℝ))≤1-1/A := by linarith
  have hlog := (log_drop_bounds hN (show 0≤(j:ℝ) by positivity) h1).2
  have hfrac : (j:ℝ)/((n:ℝ)-(j:ℝ)) ≤ 2*(A-2)/(A^2-2*A+4) := by
    have hP : 0 < (n:ℝ)-(j:ℝ) := by linarith
    have hQ : 0 < A^2-2*A+4 := by nlinarith [sq_nonneg (A-1)]
    apply (div_le_div_iff₀ hP hQ).2
    have hh : 0≤(A^2)*(A-2-(j:ℝ)) := mul_nonneg (sq_nonneg A) (by linarith)
    nlinarith [congrArg (fun z : ℝ => z*(A-2)) hAs]
  have hlogdrop : (Real.log (n:ℝ)-Real.log ((n:ℝ)-(j:ℝ)))/6≤1/A := by linarith
  unfold gain
  rw [f_pos_formula hn0,f_pos_formula hnj,hs,hcast]
  change 0≤1-(A+Real.log (n:ℝ)/6)+(√(A^2-2*(j:ℝ))+Real.log ((n:ℝ)-(j:ℝ))/6)
  linarith

theorem gain_nonneg_large_bound {n j : ℕ} (hn : 8≤n) (hj : j<n) (hg : 0≤gain n j) :
    (j:ℝ) ≤ √(2*(n:ℝ)) := by
  let A := √(2*(n:ℝ))
  have ⟨hA,hAs⟩ := Nfacts hn
  change 4≤A at hA
  have hA0 : 0<A := by linarith
  have h := gain_drop_lower hn hj
  change (j:ℝ)/A+(j:ℝ)^2/(2*A^3)+(j:ℝ)/(3*A^2) ≤ f n-f (n-j) at h
  have hp : 0≤(j:ℝ)^2/(2*A^3) := by positivity
  have hq : 0≤(j:ℝ)/(3*A^2) := by positivity
  unfold gain at hg
  have hdiv : (j:ℝ)/A≤1 := by linarith
  change (j:ℝ)≤A
  simpa only [one_mul] using (div_le_iff₀ hA0).1 hdiv

theorem terminal_negative {n : ℕ} (hn : 8≤n) : gain n n<0 := by
  have hn0 : 0<n := by omega
  have hn1 : (1:ℝ)≤n := by exact_mod_cast (show 1≤n by omega)
  have ⟨hA,_⟩ := Nfacts hn
  have hl := Real.log_nonneg hn1
  unfold gain
  rw [Nat.sub_self, f_pos_formula hn0]
  rw [show f 0=0 by simp [f]]
  linarith

theorem threshold_exists {n : ℕ} (hn : 8≤n) :
    ∃ t : ℕ, 0<t ∧ t≤n ∧ √(2*(n:ℝ))-2≤(t:ℝ) ∧ (t:ℝ)≤√(2*(n:ℝ))+1 ∧
      (∀ j<t, 0≤gain n j) ∧ (∀ j, t≤j → gain n j<0) := by
  have hex : ∃ j, gain n j<0 := ⟨n,terminal_negative hn⟩
  let t := Nat.find hex
  have ht : gain n t<0 := Nat.find_spec hex
  have htN : t≤n := Nat.find_min' hex (terminal_negative hn)
  have hprev : ∀ j<t, 0≤gain n j := by
    intro j hj
    exact le_of_not_gt (Nat.find_min hex hj)
  have ht0 : 0<t := by
    by_contra hh
    have hz : t=0 := by omega
    rw [hz] at ht
    norm_num [gain] at ht
  refine ⟨t,ht0,htN,?_,?_,hprev,?_⟩
  · by_cases hh : √(2*(n:ℝ))-2≤(t:ℝ)
    · exact hh
    · have h := gain_nonneg_small hn (show (t:ℝ)≤√(2*(n:ℝ))-2 from le_of_lt (lt_of_not_ge hh))
      linarith
  · have h := gain_nonneg_large_bound hn (show t-1<n by omega) (hprev (t-1) (by omega))
    rw [Nat.cast_sub (show 1≤t by omega),Nat.cast_one] at h
    linarith
  · intro j hj
    exact lt_of_le_of_lt (gain_antitone n hj) ht

theorem poly_sum (A : ℝ) (hA : 0<A) (t : ℕ) :
    ((List.range t).map (fun j : ℕ => 1-(j:ℝ)/A-(j:ℝ)^2/(2*A^3)-(j:ℝ)/(3*A^2))).sum =
    poly A t := by
  induction t with
  | zero => simp [poly]
  | succ t ih =>
    rw [List.range_succ,List.map_append,List.sum_append,ih]
    simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero,Nat.cast_succ]
    unfold poly
    ring

theorem range_prefix {h : ℕ → ℝ} {t n : ℕ} (htn : t≤n)
    (hzero : ∀ k, t≤k → h k=0) :
    ((List.range n).map h).sum=((List.range t).map h).sum := by
  induction n with
  | zero =>
    have ht : t=0 := by omega
    simp [ht]
  | succ n ih =>
    by_cases h : t=n+1
    · rw [h]
    · rw [List.range_succ,List.map_append,List.sum_append,ih (by omega)]
      simp [hzero n (by omega)]

def H (n : ℕ) : ℝ := ((List.range (n+1)).map (fun j => max (gain n j) 0)).sum

theorem gain_sum_upper {n : ℕ} (hn : 8≤n) :
    H n ≤ Hupper (√(2*(n:ℝ))) := by
  obtain ⟨t,ht0,htn,ht1,ht2,hprev,hpost⟩ := threshold_exists hn
  let A := √(2*(n:ℝ))
  have ⟨hA,_⟩ := Nfacts hn
  have hA0 : 0<A := by dsimp [A]; linarith
  have heq : H n = ((List.range t).map (gain n)).sum := by
    unfold H
    rw [range_prefix (show t≤n+1 by omega) (fun k hk => max_eq_right (hpost k hk).le)]
    congr 1
    apply List.map_congr_left
    intro k hk
    exact max_eq_left (hprev k (List.mem_range.mp hk))
  rw [heq]
  calc
    _ ≤ ((List.range t).map (fun j : ℕ => 1-(j:ℝ)/A-(j:ℝ)^2/(2*A^3)-(j:ℝ)/(3*A^2))).sum := by
      apply List.sum_le_sum
      intro j hj
      have h := gain_drop_lower hn (show j<n by have := List.mem_range.mp hj; omega)
      change (j:ℝ)/A+(j:ℝ)^2/(2*A^3)+(j:ℝ)/(3*A^2) ≤ f n-f (n-j) at h
      unfold gain
      linarith
    _ = poly A t := poly_sum A hA0 t
    _ ≤ Hupper A := poly_upper hA ht1 ht2

theorem forward_bound {n : ℕ} (hn : 8≤n) :
    forwardLower (√(2*(n:ℝ))) ≤ f (n+1)-f n := by
  let A := √(2*(n:ℝ))
  have ⟨hA,hAs⟩ := Nfacts hn
  change 4≤A at hA
  change A^2=2*(n:ℝ) at hAs
  have hA0 : 0<A := by linarith
  have hn0 : 0<n := by omega
  have hN : 0<(n:ℝ) := by exact_mod_cast hn0
  have hs : √(2*((n+1:ℕ):ℝ))=√(A^2+2) := by rw [Nat.cast_succ,hAs]; congr 1 <;> ring
  have hlog : Real.log ((n+1:ℕ):ℝ)-Real.log (n:ℝ) = Real.log (1+1/(n:ℝ)) := by
    rw [← Real.log_div (by positivity : ((n+1:ℕ):ℝ)≠0) hN.ne']
    congr 1
    push_cast
    field_simp <;> ring
  have h1 := log_lower (show 0≤1/(n:ℝ) by positivity)
  have h2 := sqrt_forward_lower hA0
  have hiden : (1/(n:ℝ)-(1/(n:ℝ))^2)/6 = 1/(3*A^2)-2/(3*A^4) := by
    have hh : A^4=4*(n:ℝ)^2 := by nlinarith [congrArg (fun x:ℝ => x^2) hAs]
    rw [hAs,hh]
    ring
  rw [f_pos_formula (show 0<n+1 by omega), f_pos_formula hn0,hs]
  change forwardLower A ≤ √(A^2+2)+Real.log ((n+1:ℕ):ℝ)/6-(A+Real.log (n:ℝ)/6)
  unfold forwardLower
  linarith

/-- Strict supersolution for every integer n≥8, actual clipped Bellman gain sum. -/
theorem supersolution {n : ℕ} (hn : 8≤n) :
    H n < ((n:ℝ)+1)*(f (n+1)-f n) := by
  have ⟨hA,hAs⟩ := Nfacts hn
  let A := √(2*(n:ℝ))
  have h := gain_sum_upper hn
  have hf := forward_strict hA
  have hl := forward_bound hn
  have he : A^2/2+1=(n:ℝ)+1 := by dsimp [A]; linarith
  calc
    H n ≤ Hupper A := h
    _ < (A^2/2+1)*forwardLower A := hf
    _ = ((n:ℝ)+1)*forwardLower A := by rw [he]
    _ ≤ ((n:ℝ)+1)*(f (n+1)-f n) := mul_le_mul_of_nonneg_left hl (by positivity)

def bellman (v : ℕ → ℝ) : Prop :=
  ∀ n : ℕ, v (n+1) =
    ((List.range (n+1)).map (fun j => max (v n) (1+v (n-j)))).sum / ((n:ℝ)+1)

theorem bellman_base (v : ℕ → ℝ) (h0 : v 0=0) (hb : bellman v) :
    ∀ n : ℕ, 0<n → n≤8 → (v n)^2<2*(n:ℝ) ∧ 0≤v n := by
  have h1 : v 1=1 := by
    have hh := hb 0
    norm_num [List.range_succ,h0,max_def] at hh
    exact hh
  have h2 : v 2=3/2 := by
    have hh := hb 1
    norm_num [List.range_succ,h0,h1,max_def] at hh
    exact hh
  have h3 : v 3=2 := by
    have hh := hb 2
    norm_num [List.range_succ,h0,h1,h2,max_def] at hh
    exact hh
  have h4 : v 4=19/8 := by
    have hh := hb 3
    norm_num [List.range_succ,h0,h1,h2,h3,max_def] at hh
    exact hh
  have h5 : v 5=109/40 := by
    have hh := hb 4
    norm_num [List.range_succ,h0,h1,h2,h3,h4,max_def] at hh
    exact hh
  have h6 : v 6=731/240 := by
    have hh := hb 5
    norm_num [List.range_succ,h0,h1,h2,h3,h4,h5,max_def] at hh
    exact hh
  have h7 : v 7=5599/1680 := by
    have hh := hb 6
    norm_num [List.range_succ,h0,h1,h2,h3,h4,h5,h6,max_def] at hh
    exact hh
  have h8 : v 8=605/168 := by
    have hh := hb 7
    norm_num [List.range_succ,h0,h1,h2,h3,h4,h5,h6,h7,max_def] at hh
    exact hh
  intro n hn hN
  have hc : n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 := by omega
  rcases hc with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    norm_num [h1,h2,h3,h4,h5,h6,h7,h8]

theorem base_upper (v : ℕ → ℝ) (h0 : v 0=0) (hb : bellman v)
    {n : ℕ} (hn : 0<n) (hN : n≤8) : v n<f n := by
  have ⟨hs,hp⟩ := bellman_base v h0 hb n hn hN
  have hn1 : (1:ℝ)≤n := by exact_mod_cast hn
  have hlog := Real.log_nonneg hn1
  have hsq := Real.sq_sqrt (show 0≤2*(n:ℝ) by positivity)
  have hs0 := Real.sqrt_nonneg (2*(n:ℝ))
  rw [f_pos_formula hn]
  have h : v n<√(2*(n:ℝ)) := by nlinarith
  linarith

theorem sum_gain_identity (n : ℕ) (xs : List ℕ) :
    (xs.map (fun j => max (f n) (1+f (n-j)))).sum =
      (xs.map (fun j => max (gain n j) 0)).sum + (xs.length:ℝ)*f n := by
  induction xs with
  | nil => simp
  | cons j xs ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_succ,ih]
    unfold gain
    by_cases h : f n≤1+f (n-j)
    · rw [max_eq_right h,max_eq_left (by linarith : 0≤1-f n+f (n-j))]
      ring
    · rw [max_eq_left (le_of_not_ge h),max_eq_right (by linarith : 1-f n+f (n-j)≤0)]
      ring

theorem induction_step (v : ℕ → ℝ) (hb : bellman v) {n : ℕ}
    (hn : 8≤n) (hi : ∀ j≤n, v j≤f j) : v (n+1)<f (n+1) := by
  have hs := supersolution hn
  have hsum : ((List.range (n+1)).map (fun j => max (v n) (1+v (n-j)))).sum ≤
      ((List.range (n+1)).map (fun j => max (f n) (1+f (n-j)))).sum := by
    apply List.sum_le_sum
    intro j hj
    exact max_le_max (hi n le_rfl) (by linarith [hi (n-j) (Nat.sub_le n j)])
  rw [sum_gain_identity,List.length_range,Nat.cast_succ] at hsum
  change _ ≤ H n+((n:ℝ)+1)*f n at hsum
  have hn' : 0<(n:ℝ)+1 := by positivity
  rw [hb n]
  apply (div_lt_iff₀ hn').2
  linarith

/-- Every positive integer has strictly negative residual for the exact Bellman recursion. -/
theorem strict_upper (v : ℕ → ℝ) (h0 : v 0=0) (hb : bellman v)
    (n : ℕ) (hn : 0<n) : v n < √(2*(n:ℝ))+Real.log (n:ℝ)/6 := by
  rw [← f_pos_formula hn]
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hN : n≤8
    · exact base_upper v h0 hb hn hN
    · obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
      apply induction_step v hb (by omega)
      intro j hj
      by_cases hj0 : j=0
      · simp [hj0,h0,f]
      · exact (ih j (by omega) (Nat.pos_of_ne_zero hj0)).le

theorem range_reflect (n : ℕ) :
    (List.range (n+1)).map (fun j => n-j) = (List.range (n+1)).reverse := by
  apply List.ext_getElem (by simp)
  intro i h1 h2
  simp only [List.getElem_map,List.getElem_range,List.getElem_reverse,List.length_range]
  omega

/-- Same theorem with the reverse-rank form of the exact Bellman equation. -/
theorem strict_upper_ascending (v : ℕ → ℝ) (h0 : v 0=0)
    (hb : ∀ n : ℕ, v (n+1) =
      ((List.range (n+1)).map (fun k => max (v n) (1+v k))).sum / ((n:ℝ)+1))
    (n : ℕ) (hn : 0<n) : v n < √(2*(n:ℝ))+Real.log (n:ℝ)/6 := by
  apply strict_upper v h0 _ n hn
  intro k
  rw [hb k]
  have h := congrArg (fun l : List ℕ => (l.map (fun j => max (v k) (1+v j))).sum) (range_reflect k)
  dsimp only at h
  rw [List.map_reverse,List.sum_reverse,List.map_map] at h
  change ((List.range (k+1)).map (fun j => max (v k) (1+v (k-j)))).sum =
    ((List.range (k+1)).map (fun j => max (v k) (1+v j))).sum at h
  rw [h]

#print axioms strict_upper_ascending
#print axioms strict_upper
#print axioms supersolution
end
end PengSteeleUpper
