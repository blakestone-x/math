import Mathlib.Tactic
namespace QuarticSharp
noncomputable section

structure Coeff where
  x1 : ℤ
  x2 : ℤ
  x3 : ℤ
  x4 : ℤ

def Coeff.rot (x : Coeff) : Coeff := ⟨x.x1,-x.x2,-x.x4,x.x3⟩
def Coeff.primitive (x : Coeff) : Prop := x.x3≠0 ∨ x.x4≠0

def slopeS (x : Coeff) : ℝ := (x.x3:ℝ)+(x.x4:ℝ)
def slopeE (x : Coeff) : ℝ := (x.x3:ℝ)-(x.x4:ℝ)

def a1 (T U V : ℝ) (x : Coeff) : ℝ :=
  (x.x1:ℝ)+(x.x2:ℝ)*T+slopeS x*U+slopeE x*V
def a2 (T U V : ℝ) (x : Coeff) : ℝ :=
  (x.x1:ℝ)-(x.x2:ℝ)*T+slopeE x*U-slopeS x*V
def a3 (T U V : ℝ) (x : Coeff) : ℝ :=
  (x.x1:ℝ)+(x.x2:ℝ)*T-slopeS x*U-slopeE x*V
def a4 (T U V : ℝ) (x : Coeff) : ℝ :=
  (x.x1:ℝ)-(x.x2:ℝ)*T-slopeE x*U+slopeS x*V

def term (a : ℝ) : ℝ := max 1 (|a|/4)
def mass (a b c d : ℝ) : ℝ := term a*term b*term c*term d
def mahler (T U V : ℝ) (x : Coeff) : ℝ := mass (a1 T U V x) (a2 T U V x) (a3 T U V x) (a4 T U V x)

theorem term_one (a : ℝ) : 1≤term a := le_max_left _ _
theorem term_abs (a : ℝ) : |a|/4≤term a := le_max_right _ _
theorem term_nonneg (a : ℝ) : 0≤term a := le_trans zero_le_one (term_one a)

theorem mass_triple (a b c d : ℝ) : |a| *|b| *|c|/64≤mass a b c d := by
  have ha := term_abs a
  have hb := term_abs b
  have hc := term_abs c
  have h1 := mul_le_mul ha hb (by positivity : 0≤|b|/4) (term_nonneg a)
  have h2 := mul_le_mul h1 hc (by positivity : 0≤|c|/4) (mul_nonneg (term_nonneg a) (term_nonneg b))
  have h3 := mul_le_mul_of_nonneg_left (term_one d) (by unfold term; positivity : 0≤term a*term b*term c)
  unfold mass
  nlinarith only [h2,h3]

theorem mass_pair (a b c d : ℝ) : |a| *|b|/16≤mass a b c d := by
  have h1 := mul_le_mul (term_abs a) (term_abs b) (by positivity : 0≤|b|/4) (term_nonneg a)
  have h2 := mul_le_mul_of_nonneg_left (term_one c) (mul_nonneg (term_nonneg a) (term_nonneg b))
  have h3 := mul_le_mul_of_nonneg_left (term_one d) (mul_nonneg (mul_nonneg (term_nonneg a) (term_nonneg b)) (term_nonneg c))
  unfold mass
  nlinarith only [h1,h2,h3]

theorem mass_single (a b c d : ℝ) : |a|/4≤mass a b c d := by
  have h1 := mul_le_mul_of_nonneg_left (term_one b) (term_nonneg a)
  have h2 := mul_le_mul_of_nonneg_left (term_one c) (mul_nonneg (term_nonneg a) (term_nonneg b))
  have h3 := mul_le_mul_of_nonneg_left (term_one d) (mul_nonneg (mul_nonneg (term_nonneg a) (term_nonneg b)) (term_nonneg c))
  unfold mass
  linarith [term_abs a,h1,h2,h3]

theorem mass_swap (a b c d : ℝ) : mass a b c d=mass b a c d := by unfold mass; ring
theorem mass_cycle (a b c d : ℝ) : mass a b c d=mass b c d a := by unfold mass; ring

theorem a_rot (T U V : ℝ) (x : Coeff) :
    a1 T U V x.rot=a2 T U V x ∧ a2 T U V x.rot=a3 T U V x ∧
    a3 T U V x.rot=a4 T U V x ∧ a4 T U V x.rot=a1 T U V x := by
  constructor
  · simp [a1,a2,slopeS,slopeE,Coeff.rot]; ring
  constructor
  · simp [a2,a3,slopeS,slopeE,Coeff.rot]; ring
  constructor
  · simp [a3,a4,slopeS,slopeE,Coeff.rot]; ring
  · simp [a4,a1,slopeS,slopeE,Coeff.rot]; ring

theorem primitive_rot (x : Coeff) (h : x.primitive) : x.rot.primitive := by
  simp [Coeff.primitive,Coeff.rot] at *
  tauto

theorem mahler_rot (T U V : ℝ) (x : Coeff) : mahler T U V x.rot=mahler T U V x := by
  obtain ⟨h1,h2,h3,h4⟩ := a_rot T U V x
  unfold mahler
  rw [h1,h2,h3,h4]
  exact (mass_cycle ..).symm

def maxFirst (T U V : ℝ) (x : Coeff) : Prop :=
  |a2 T U V x|≤|a1 T U V x| ∧ |a3 T U V x|≤|a1 T U V x| ∧ |a4 T U V x|≤|a1 T U V x|

theorem rotate_max (T U V : ℝ) (x : Coeff) (h : x.primitive) :
    ∃ y : Coeff,y.primitive ∧ mahler T U V y=mahler T U V x ∧ maxFirst T U V y := by
  let A := |a1 T U V x|
  let B := |a2 T U V x|
  let C := |a3 T U V x|
  let D := |a4 T U V x|
  obtain ⟨h1,h2,h3,h4⟩ := a_rot T U V x
  obtain ⟨g1,g2,g3,g4⟩ := a_rot T U V x.rot
  obtain ⟨j1,j2,j3,j4⟩ := a_rot T U V x.rot.rot
  by_cases hA : B≤A ∧ C≤A ∧ D≤A
  · exact ⟨x,h,rfl,hA⟩
  by_cases hB : A≤B ∧ C≤B ∧ D≤B
  · refine ⟨x.rot,primitive_rot x h,mahler_rot ..,?_⟩
    unfold maxFirst
    rw [h1,h2,h3,h4]
    exact ⟨hB.2.1,hB.2.2,hB.1⟩
  by_cases hC : A≤C ∧ B≤C ∧ D≤C
  · refine ⟨x.rot.rot,primitive_rot _ (primitive_rot _ h),(mahler_rot ..).trans (mahler_rot ..),?_⟩
    unfold maxFirst
    rw [g1,g2,g3,g4,h1,h2,h3,h4]
    exact ⟨hC.2.2,hC.1,hC.2.1⟩
  let M := max A (max B (max C D))
  have hMA : A≤M := le_max_left _ _
  have hMB : B≤M := (le_max_left B (max C D)).trans (le_max_right A _)
  have hMC : C≤M := (le_max_left C D).trans ((le_max_right B _).trans (le_max_right A _))
  have hMD : D≤M := (le_max_right C D).trans ((le_max_right B _).trans (le_max_right A _))
  have hM : M=A ∨ M=B ∨ M=C ∨ M=D := by
    dsimp [M]
    simp only [max_def]
    split_ifs <;> tauto
  have hD : A≤D ∧ B≤D ∧ C≤D := by
    rcases hM with h|h|h|h
    · exact (hA ⟨hMB.trans_eq h,hMC.trans_eq h,hMD.trans_eq h⟩).elim
    · exact (hB ⟨hMA.trans_eq h,hMC.trans_eq h,hMD.trans_eq h⟩).elim
    · exact (hC ⟨hMA.trans_eq h,hMB.trans_eq h,hMD.trans_eq h⟩).elim
    · exact ⟨hMA.trans_eq h,hMB.trans_eq h,hMC.trans_eq h⟩
  refine ⟨x.rot.rot.rot,primitive_rot _ (primitive_rot _ (primitive_rot _ h)),
    (mahler_rot ..).trans ((mahler_rot ..).trans (mahler_rot ..)),?_⟩
  unfold maxFirst
  rw [j1,j2,j3,j4,g1,g2,g3,g4,h1,h2,h3,h4]
  exact hD

theorem norm_identity (T U V : ℝ) (x : Coeff) (h : U^2+V^2=T^2) :
    a1 T U V x^2+a2 T U V x^2+a3 T U V x^2+a4 T U V x^2=
    4*(x.x1:ℝ)^2+4*T^2*((x.x2:ℝ)^2+(x.x3:ℝ)^2+(x.x4:ℝ)^2) := by
  unfold a1 a2 a3 a4 slopeS slopeE
  calc
    _=4*(x.x1:ℝ)^2+4*T^2*(x.x2:ℝ)^2+4*(U^2+V^2)*((x.x3:ℝ)^2+(x.x4:ℝ)^2) := by ring
    _=_ := by rw [h]; ring

theorem maxFirst_large (T U V : ℝ) (x : Coeff) (hT : 0<T) (hUV : U^2+V^2=T^2)
    (hp : x.primitive) (hm : maxFirst T U V x) : T≤|a1 T U V x| := by
  have hi := norm_identity T U V x hUV
  have hprim : (1:ℝ)≤(x.x3:ℝ)^2+(x.x4:ℝ)^2 := by
    rcases hp with h|h
    · have hh : (1:ℝ)≤|(x.x3:ℝ)| := by exact_mod_cast Int.one_le_abs h
      have hsq : (1:ℝ)≤(x.x3:ℝ)^2 := by nlinarith [sq_abs (x.x3:ℝ),sq_nonneg (|(x.x3:ℝ)|-1)]
      nlinarith
    · have hh : (1:ℝ)≤|(x.x4:ℝ)| := by exact_mod_cast Int.one_le_abs h
      have hsq : (1:ℝ)≤(x.x4:ℝ)^2 := by nlinarith [sq_abs (x.x4:ℝ),sq_nonneg (|(x.x4:ℝ)|-1)]
      nlinarith
  have hl := mul_le_mul_of_nonneg_left (show (1:ℝ)≤(x.x2:ℝ)^2+(x.x3:ℝ)^2+(x.x4:ℝ)^2 by nlinarith) (show 0≤4*T^2 by positivity)
  have hs2 : (a2 T U V x)^2≤(a1 T U V x)^2 := by
    have h := pow_le_pow_left₀ (abs_nonneg _) hm.1 2
    simpa only [sq_abs] using h
  have hs3 : (a3 T U V x)^2≤(a1 T U V x)^2 := by
    have h := pow_le_pow_left₀ (abs_nonneg _) hm.2.1 2
    simpa only [sq_abs] using h
  have hs4 : (a4 T U V x)^2≤(a1 T U V x)^2 := by
    have h := pow_le_pow_left₀ (abs_nonneg _) hm.2.2 2
    simpa only [sq_abs] using h
  apply nonneg_le_nonneg_of_sq_le_sq (abs_nonneg _)
  rw [← pow_two,← pow_two,sq_abs]
  nlinarith only [hi,hl,hs2,hs3,hs4,sq_nonneg (x.x1:ℝ)]

theorem mahler_abs_all (T U V : ℝ) (x : Coeff) :
    |a1 T U V x|≤4*mahler T U V x ∧ |a2 T U V x|≤4*mahler T U V x ∧
      |a3 T U V x|≤4*mahler T U V x ∧ |a4 T U V x|≤4*mahler T U V x := by
  let a := a1 T U V x
  let b := a2 T U V x
  let c := a3 T U V x
  let d := a4 T U V x
  have h1 := mass_single a b c d
  have h2 := mass_single b a c d
  have h3 := mass_single c a b d
  have h4 := mass_single d a b c
  have he2 : mass b a c d=mass a b c d := by unfold mass; ring
  have he3 : mass c a b d=mass a b c d := by unfold mass; ring
  have he4 : mass d a b c=mass a b c d := by unfold mass; ring
  rw [he2] at h2
  rw [he3] at h3
  rw [he4] at h4
  change |a|≤4*mass a b c d ∧ |b|≤4*mass a b c d ∧ |c|≤4*mass a b c d ∧ |d|≤4*mass a b c d
  exact ⟨by linarith,by linarith,by linarith,by linarith⟩

theorem mahler_pair_abs (T U V : ℝ) (x : Coeff) :
    |a1 T U V x| *|a2 T U V x|≤16*mahler T U V x ∧
      |a1 T U V x| *|a3 T U V x|≤16*mahler T U V x ∧
      |a1 T U V x| *|a4 T U V x|≤16*mahler T U V x := by
  let a := a1 T U V x
  let b := a2 T U V x
  let c := a3 T U V x
  let d := a4 T U V x
  have h1 := mass_pair a b c d
  have h2 := mass_pair a c b d
  have h3 := mass_pair a d b c
  have he2 : mass a c b d=mass a b c d := by unfold mass; ring
  have he3 : mass a d b c=mass a b c d := by unfold mass; ring
  rw [he2] at h2
  rw [he3] at h3
  change |a| *|b|≤16*mass a b c d ∧ |a| *|c|≤16*mass a b c d ∧ |a| *|d|≤16*mass a b c d
  exact ⟨by linarith,by linarith,by linarith⟩

theorem small_three (T U V B : ℝ) (x : Coeff) (hT : 0<T)
    (hlarge : T≤|a1 T U V x|) (hM : mahler T U V x<T*B^2) :
    |a2 T U V x|≤16*B^2 ∧ |a3 T U V x|≤16*B^2 ∧ |a4 T U V x|≤16*B^2 := by
  obtain ⟨h1,h2,h3⟩ := mahler_pair_abs T U V x
  have h21 := mul_le_mul_of_nonneg_right hlarge (abs_nonneg (a2 T U V x))
  have h22 := mul_le_mul_of_nonneg_right hlarge (abs_nonneg (a3 T U V x))
  have h23 := mul_le_mul_of_nonneg_right hlarge (abs_nonneg (a4 T U V x))
  constructor
  · by_contra! hbad
    have hh := mul_lt_mul_of_pos_left hbad hT
    nlinarith only [h1,h21,hh,hM]
  constructor
  · by_contra! hbad
    have hh := mul_lt_mul_of_pos_left hbad hT
    nlinarith only [h2,h22,hh,hM]
  · by_contra! hbad
    have hh := mul_lt_mul_of_pos_left hbad hT
    nlinarith only [h3,h23,hh,hM]

theorem slopeS_bound (T U V B : ℝ) (x : Coeff) (hT : 0<T) (hU : 0≤U) (hV : 0≤V)
    (hUT : U≤T) (hVT : V≤T) (hUV : U^2+V^2=T^2)
    (hM : mahler T U V x<T*B^2) : |slopeS x|≤8*B^2 := by
  obtain ⟨h1,h2,h3,h4⟩ := mahler_abs_all T U V x
  have h13 : |a1 T U V x-a3 T U V x|≤8*mahler T U V x :=
    (abs_sub_le (a1 T U V x) 0 (a3 T U V x)).trans (by simp only [sub_zero,zero_sub,abs_neg]; linarith)
  have h24 : |a2 T U V x-a4 T U V x|≤8*mahler T U V x :=
    (abs_sub_le (a2 T U V x) 0 (a4 T U V x)).trans (by simp only [sub_zero,zero_sub,abs_neg]; linarith)
  have heq : U*(a1 T U V x-a3 T U V x)-V*(a2 T U V x-a4 T U V x)=2*T^2*slopeS x := by
    unfold a1 a2 a3 a4
    calc
      _=2*(U^2+V^2)*slopeS x := by ring
      _=_ := by rw [hUV]
  have habs : 2*T^2*|slopeS x|≤U*|a1 T U V x-a3 T U V x|+V*|a2 T U V x-a4 T U V x| := by
    have hh := abs_sub_le (U*(a1 T U V x-a3 T U V x)) 0 (V*(a2 T U V x-a4 T U V x))
    simp only [sub_zero,zero_sub,abs_neg,abs_mul,abs_of_nonneg hU,abs_of_nonneg hV] at hh
    have he : |U*(a1 T U V x-a3 T U V x)-V*(a2 T U V x-a4 T U V x)|=2*T^2*|slopeS x| := by
      rw [heq,abs_mul,abs_of_nonneg (by positivity : 0≤2*T^2)]
    rw [he] at hh
    exact hh
  have hU1 := mul_le_mul_of_nonneg_left h13 hU
  have hV1 := mul_le_mul_of_nonneg_left h24 hV
  have hM0 : 0≤mahler T U V x := by unfold mahler mass; exact mul_nonneg (mul_nonneg (mul_nonneg (term_nonneg _) (term_nonneg _)) (term_nonneg _)) (term_nonneg _)
  have hUV1 := mul_le_mul_of_nonneg_right (add_le_add hUT hVT) (show 0≤8*mahler T U V x by positivity)
  have hscaled := mul_lt_mul_of_pos_left hM (show 0<16*T by positivity)
  have hbound : 2*T^2*|slopeS x|≤16*T^2*B^2 := by nlinarith only [habs,hU1,hV1,hUV1,hscaled]
  by_contra! hbad
  have hh := mul_lt_mul_of_pos_left hbad (show 0<2*T^2 by positivity)
  nlinarith only [hbound,hh]

theorem integer_cast_abs_one (k : ℤ) (hk : k≠0) : (1:ℝ)≤|(k:ℝ)| := by exact_mod_cast Int.one_le_abs hk

theorem real_integral_gap (k : ℤ) (h : |(k:ℝ)|<1) : k=0 := by
  by_contra hn
  exact (not_lt_of_ge (integer_cast_abs_one k hn)) h

theorem forcing_slopes (T U V B δ : ℝ) (x : Coeff) (hT : 0<T) (hB : 1≤B)
    (hδ : 0<δ) (hδ1 : δ≤1/65536) (hBδ : B^2=δ*T)
    (hU : T/2≤U) (hUt : U≤T) (hV : B/2≤V) (hVb : V≤B)
    (hTU : T-U≤δ) (hS : |slopeS x|≤16*B^2)
    (h2 : |a2 T U V x|≤16*B^2) (h3 : |a3 T U V x|≤16*B^2) (h4 : |a4 T U V x|≤16*B^2) :
    2*x.x2=x.x3+x.x4 ∧ |slopeE x|≤64*δ*B := by
  have hBp : 0<B := by linarith
  have hUp : 0<U := by linarith
  have hVp : 0<V := by linarith
  let S := slopeS x
  let E := slopeE x
  have heq : a2 T U V x-a4 T U V x=2*(E*U-S*V) := by dsimp [E,S]; unfold a2 a4; ring
  have habs : |E*U-S*V|≤16*B^2 := by
    have hh := abs_sub_le (a2 T U V x) 0 (a4 T U V x)
    simp only [sub_zero,zero_sub,abs_neg] at hh
    rw [heq,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2)] at hh
    linarith
  have hE : |E|≤64*δ*B := by
    have hh := abs_add_le (E*U-S*V) (S*V)
    rw [show E*U-S*V+S*V=E*U by ring,abs_mul,abs_of_pos hUp,abs_mul,abs_of_pos hVp] at hh
    have hprod := mul_le_mul hS hVb hVp.le (show 0≤16*B^2 by positivity)
    have h1 : |E| *U≤32*B^3 := by
      have he1 : B^2≤B^3 := by nlinarith [mul_nonneg (sub_nonneg.mpr hB) (sq_nonneg B)]
      nlinarith only [hh,habs,hprod,he1]
    have h2 := mul_le_mul_of_nonneg_left hU (abs_nonneg E)
    have h3 : |E| *T≤64*δ*B*T := by
      have he : B^3=δ*B*T := by
        calc
          B^3=B^2*B := by ring
          _=δ*B*T := by rw [hBδ]; ring
      nlinarith only [h1,h2,he]
    by_contra! hbad
    exact (not_lt_of_ge h3) (mul_lt_mul_of_pos_right hbad hT)
  have heq2 : a3 T U V x-(a2 T U V x+a4 T U V x)/2=(2*(x.x2:ℝ))*T-S*U-E*V := by
    dsimp [E,S]; unfold a2 a3 a4; ring
  have hgap : |(2*(x.x2:ℝ))*T-S*U-E*V|≤32*B^2 := by
    rw [← heq2]
    have hh := abs_sub_le (a3 T U V x) 0 ((a2 T U V x+a4 T U V x)/2)
    simp only [sub_zero,zero_sub,abs_neg,abs_div,abs_of_nonneg (by norm_num : (0:ℝ)≤2)] at hh
    have hsum := abs_add_le (a2 T U V x) (a4 T U V x)
    linarith
  have hsprod : |S*(T-U)|≤16*B^2*δ := by
    rw [abs_mul,abs_of_nonneg (sub_nonneg.mpr hUt)]
    exact mul_le_mul hS hTU (sub_nonneg.mpr hUt) (by positivity)
  have heprod : |E*V|≤64*δ*B*B := by
    rw [abs_mul,abs_of_pos hVp]
    exact mul_le_mul hE hVb hVp.le (by positivity)
  have htri : |(2*(x.x2:ℝ)-S)*T|≤32*B^2+16*B^2*δ+64*δ*B*B := by
    have hh := abs_add_le ((2*(x.x2:ℝ))*T-S*U-E*V) (E*V)
    have hh2 := abs_sub_le ((2*(x.x2:ℝ))*T-S*U-E*V+E*V) 0 (S*(T-U))
    simp only [sub_zero,zero_sub,abs_neg] at hh2
    rw [show (2*(x.x2:ℝ))*T-S*U-E*V+E*V-S*(T-U)=(2*(x.x2:ℝ)-S)*T by ring] at hh2
    linarith
  rw [abs_mul,abs_of_pos hT] at htri
  have heq3 : 32*B^2+16*B^2*δ+64*δ*B*B=(32*δ+80*δ^2)*T := by
    calc
      _=32*B^2+80*B^2*δ := by ring
      _=_ := by rw [hBδ]; ring
  rw [heq3] at htri
  have hsc : 32*δ+80*δ^2<1 := by
    nlinarith [mul_nonneg hδ.le (sub_nonneg.mpr hδ1)]
  have hsmall : |2*(x.x2:ℝ)-S|<1 := by
    have hh := mul_lt_mul_of_pos_right hsc hT
    by_contra! hbad
    have hh' := mul_le_mul_of_nonneg_right hbad hT.le
    linarith
  have hk : |((2*x.x2-(x.x3+x.x4):ℤ):ℝ)|<1 := by
    push_cast
    exact hsmall
  have hh := real_integral_gap _ hk
  exact ⟨by omega,hE⟩

theorem opposite_error_small (S E U V δT : ℝ) (hU : 0<U) (hV : 0<V)
    (hE : E≠0) (hδ : δT≤|E| *U/2) (herror : |E*U-S*V|≤δT) :
    |S| *V≥|E| *U/2 ∧ |S*U+E*V|=|S| *U+|E| *V := by
  have htriangle := abs_add_le (E*U-S*V) (S*V)
  rw [show E*U-S*V+S*V=E*U by ring,abs_mul,abs_of_pos hU,abs_mul,abs_of_pos hV] at htriangle
  have hS : |E| *U/2≤|S| *V := by linarith
  refine ⟨hS,?_⟩
  rcases lt_or_gt_of_ne hE with he|he
  · have hs : S≤0 := by
      by_contra! hn
      have hh : E*U-S*V<0 := by nlinarith [mul_neg_of_neg_of_pos he hU,mul_pos hn hV]
      rw [abs_of_neg hh] at herror
      rw [abs_of_neg he] at hδ
      have hx := mul_neg_of_neg_of_pos he hU
      have hy := mul_pos hn hV
      linarith
    rw [abs_of_nonpos (by nlinarith [mul_nonpos_of_nonpos_of_nonneg hs hU.le,mul_nonpos_of_nonpos_of_nonneg he.le hV.le]),
      abs_of_nonpos hs,abs_of_neg he]
    ring
  · have hs : 0≤S := by
      by_contra! hn
      have hh : 0<E*U-S*V := by nlinarith [mul_pos he hU,mul_neg_of_neg_of_pos hn hV]
      rw [abs_of_pos hh] at herror
      rw [abs_of_pos he] at hδ
      have hx := mul_pos he hU
      have hy := mul_neg_of_neg_of_pos hn hV
      linarith
    rw [abs_of_nonneg (by nlinarith [mul_nonneg hs hU.le,mul_nonneg he.le hV.le]),
      abs_of_nonneg hs,abs_of_pos he]

theorem weighted_middle_gap (E a b c M : ℝ) (hE : 0≤E)
    (ha : E*|a|≤M) (hb : E*|b|≤M) (hc : E*|c|≤M) :
    E*|b-(a+c)/2|≤2*M := by
  have hh := abs_sub_le b 0 ((a+c)/2)
  simp only [sub_zero,zero_sub,abs_neg,abs_div,abs_of_nonneg (by norm_num : (0:ℝ)≤2)] at hh
  have hsum := abs_add_le a c
  have hh' := mul_le_mul_of_nonneg_left hh hE
  have hsum' := mul_le_mul_of_nonneg_left hsum hE
  nlinarith only [hh',hsum',ha,hb,hc]

set_option maxHeartbeats 1000000 in
theorem force_E_zero (T U V B δ : ℝ) (x : Coeff) (hT : 0<T) (hB : 1≤B)
    (hδ : 0<δ) (hδ1 : δ≤1/65536) (hBδ : B^2=δ*T)
    (hU : T/2≤U) (hUt : U≤T) (hV : B/2≤V) (hVb : V≤B)
    (hUV : U^2+V^2=T^2)
    (hS : (2*(x.x2:ℝ))=slopeS x)
    (hM : mahler T U V x<T*B^2)
    (h2 : |a2 T U V x|≤16*B^2) (h3 : |a3 T U V x|≤16*B^2) (h4 : |a4 T U V x|≤16*B^2) :
    x.x3=x.x4 := by
  by_contra hne
  let S := slopeS x
  let E := slopeE x
  have hE1 : 1≤|E| := by
    have hh : (x.x3-x.x4:ℤ)≠0 := sub_ne_zero.mpr hne
    have hh' := integer_cast_abs_one _ hh
    push_cast at hh'
    exact hh'
  have hEn : E≠0 := by intro he; rw [he,abs_zero] at hE1; norm_num at hE1
  have hBp : 0<B := by linarith
  have hUp : 0<U := by linarith
  have hVp : 0<V := by linarith
  have heq : a2 T U V x-a4 T U V x=2*(E*U-S*V) := by dsimp [E,S]; unfold a2 a4; ring
  have habs : |E*U-S*V|≤16*B^2 := by
    have hh := abs_sub_le (a2 T U V x) 0 (a4 T U V x)
    simp only [sub_zero,zero_sub,abs_neg] at hh
    rw [heq,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2)] at hh
    linarith
  have hdelta : 16*B^2≤|E| *U/2 := by
    have h1 := mul_le_mul_of_nonneg_left hU (abs_nonneg E)
    have h2 := mul_le_mul_of_nonneg_right hE1 (show 0≤T/2 by positivity)
    have h3 := mul_le_mul_of_nonneg_right hδ1 hT.le
    nlinarith only [h1,h2,h3,hBδ]
  obtain ⟨hSV,hSame⟩ := opposite_error_small S E U V (16*B^2) hUp hVp hEn hdelta habs
  have hSBT : |E| *T≤4*|S| *B := by
    have h1 := mul_le_mul_of_nonneg_left hU (abs_nonneg E)
    have h2 := mul_le_mul_of_nonneg_left hVb (abs_nonneg S)
    nlinarith only [h1,h2,hSV]
  have heq13 : a1 T U V x-a3 T U V x=2*(S*U+E*V) := by dsimp [S,E]; unfold a1 a3; ring
  have habs13 : 2*(|S| *U+|E| *V)≤|a1 T U V x|+|a3 T U V x| := by
    have hh := abs_sub_le (a1 T U V x) 0 (a3 T U V x)
    simp only [sub_zero,zero_sub,abs_neg] at hh
    rw [heq13,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2),hSame] at hh
    exact hh
  have ha1 : |S| *T-16*B^2≤|a1 T U V x| := by
    have hh := mul_le_mul_of_nonneg_left hU (abs_nonneg S)
    nlinarith only [hh,habs13,h3,mul_nonneg (abs_nonneg E) hVp.le]
  have hlarge : |E| *T^2≤8*B*|a1 T U V x| := by
    have h1 := mul_le_mul_of_nonneg_right hSBT hT.le
    have h2 := mul_le_mul_of_nonneg_left ha1 (show 0≤4*B by positivity)
    have he : B^4=δ^2*T^2 := by
      calc
        B^4=(B^2)^2 := by ring
        _=δ^2*T^2 := by rw [hBδ]; ring
    have hB3 : B^3≤B^4 := by nlinarith [mul_nonneg (sub_nonneg.mpr hB) (show 0≤B^3 by positivity)]
    have hδsq : 128*δ^2≤1 := by nlinarith [mul_nonneg hδ.le (sub_nonneg.mpr hδ1)]
    have hsmall : 128*B^3≤|E| *T^2 := by
      have hh := mul_le_mul_of_nonneg_right hδsq (sq_nonneg T)
      have hhh := mul_le_mul_of_nonneg_right hE1 (sq_nonneg T)
      nlinarith only [hh,hhh,he,hB3]
    nlinarith only [h1,h2,hsmall]
  obtain ⟨hp2,hp3,hp4⟩ := mahler_pair_abs T U V x
  have hsmallAll : |E| *|a2 T U V x|≤128*δ*B ∧
      |E| *|a3 T U V x|≤128*δ*B ∧ |E| *|a4 T U V x|≤128*δ*B := by
    have h13 := mul_le_mul_of_nonneg_right hlarge (abs_nonneg (a2 T U V x))
    have h14 := mul_le_mul_of_nonneg_right hlarge (abs_nonneg (a3 T U V x))
    have h15 := mul_le_mul_of_nonneg_right hlarge (abs_nonneg (a4 T U V x))
    have h23 := mul_le_mul_of_nonneg_left hp2 (show 0≤8*B by positivity)
    have h24 := mul_le_mul_of_nonneg_left hp3 (show 0≤8*B by positivity)
    have h25 := mul_le_mul_of_nonneg_left hp4 (show 0≤8*B by positivity)
    have hMt := mul_lt_mul_of_pos_left hM (show 0<128*B by positivity)
    have heq : 128*B*(T*B^2)=(128*δ*B)*T^2 := by rw [hBδ]; ring
    rw [heq] at hMt
    have hh2 : (|E| *|a2 T U V x|)*T^2≤(128*δ*B)*T^2 := by nlinarith only [h13,h23,hMt]
    have hh3 : (|E| *|a3 T U V x|)*T^2≤(128*δ*B)*T^2 := by nlinarith only [h14,h24,hMt]
    have hh4 : (|E| *|a4 T U V x|)*T^2≤(128*δ*B)*T^2 := by nlinarith only [h15,h25,hMt]
    have hpT : 0<T^2 := sq_pos_of_pos hT
    have hcancel : ∀ a b:ℝ,a*T^2≤b*T^2→a≤b := by
      intro a b h; by_contra! hbad; exact (not_lt_of_ge h) (mul_lt_mul_of_pos_right hbad hpT)
    exact ⟨hcancel _ _ hh2,hcancel _ _ hh3,hcancel _ _ hh4⟩
  let η := S*V-E*U
  have heta : |η|≤16*B^2 := by dsimp [η]; rw [abs_sub_comm]; exact habs
  let gap := a3 T U V x-(a2 T U V x+a4 T U V x)/2
  have hgapEq : gap=S*(T-U)-E*V := by
    dsimp [gap,S,E]
    unfold a2 a3 a4
    have hS' := congrArg (fun x:ℝ=>x*T) hS
    nlinarith only [hS']
  have hgapIdentity : gap*(T+U)=(-E*T+η)*V := by
    rw [hgapEq]
    dsimp [η]
    have he := congrArg (fun z:ℝ=>S*z) hUV
    nlinarith only [he]
  have hηsmall : |η|≤|E| *T/2 := by
    have hh := mul_le_mul_of_nonneg_right hE1 hT.le
    have hδt := mul_le_mul_of_nonneg_right hδ1 hT.le
    nlinarith only [heta,hh,hδt,hBδ]
  have habz : |E| *T/2≤|-E*T+η| := by
    have hh := abs_sub_le η 0 (-E*T+η)
    simp only [sub_zero,zero_sub,abs_neg,show η-(-E*T+η)=E*T by ring,abs_mul,abs_of_pos hT] at hh
    linarith
  have habs := congrArg (fun z:ℝ=>|z|) hgapIdentity
  change |gap*(T+U)|=|(-E*T+η)*V| at habs
  rw [abs_mul,abs_of_pos (by positivity : 0<T+U),abs_mul,abs_of_pos hVp] at habs
  have hgapLow : |E| *B/8≤|gap| := by
    have h1 := mul_le_mul habz hV (show 0≤B/2 by positivity) (abs_nonneg _)
    have h2 := mul_le_mul_of_nonneg_left (show T+U≤2*T by linarith) (abs_nonneg gap)
    by_contra! hbad
    have hh := mul_lt_mul_of_pos_right hbad (show 0<2*T by positivity)
    nlinarith only [h1,h2,habs,hh]
  have hgapUpper : |E| *|gap|≤256*δ*B := by
    have h := weighted_middle_gap |E| (a2 T U V x) (a3 T U V x) (a4 T U V x) (128*δ*B)
      (abs_nonneg E) hsmallAll.1 hsmallAll.2.1 hsmallAll.2.2
    change |E| *|gap|≤2*(128*δ*B) at h
    linarith only [h]
  have hfin := mul_le_mul_of_nonneg_left hgapLow (abs_nonneg E)
  have hE2 : 1≤|E| *|E| := by nlinarith [sq_nonneg (|E|-1)]
  have hb := mul_le_mul_of_nonneg_right hE2 hBp.le
  have hδb := mul_le_mul_of_nonneg_right hδ1 hBp.le
  nlinarith only [hfin,hgapUpper,hb,hδb,hBp]

theorem equal_slopes_lower (T U V B δ : ℝ) (x : Coeff) (hT : 0<T) (hB : 1≤B)
    (hδ : 0<δ) (hδ1 : δ≤1/65536) (hBδ : B^2=δ*T)
    (hU : T/2≤U) (hUt : U≤T) (hV : B/2≤V) (_hVb : V≤B)
    (hTU : T-U≤δ) (hp : x.primitive) (he1 : x.x2=x.x3) (he2 : x.x3=x.x4)
    (h3 : |a3 T U V x|≤16*B^2) :
    T*B^2/512≤mahler T U V x := by
  let u := (x.x3:ℝ)
  have hu : x.x3≠0 := by intro h; rcases hp with h1|h1; exact h1 h; exact h1 (he2.symm.trans h)
  have hu1 : 1≤|u| := integer_cast_abs_one x.x3 hu
  have hUp : 0<U := by linarith
  have hVp : 0<V := by linarith
  have hBp : 0<B := by linarith
  have hT1 : 1≤T := by
    have h1 := mul_le_mul_of_nonneg_right hδ1 hT.le
    nlinarith [sq_nonneg (B-1)]
  have hUbig : 3*T/4≤U := by nlinarith
  have he13 : a1 T U V x-a3 T U V x=4*u*U := by
    dsimp [u]; unfold a1 a3 slopeS slopeE; rw [← he2]; ring
  have hab13 : 3*|u| *T≤|a1 T U V x-a3 T U V x| := by
    rw [he13,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤4), abs_of_pos hUp]
    nlinarith [mul_le_mul_of_nonneg_left hUbig (abs_nonneg u)]
  have ha1 : 2*|u| *T≤|a1 T U V x| := by
    have hh := abs_sub_le (a1 T U V x) 0 (a3 T U V x)
    simp only [sub_zero,zero_sub,abs_neg] at hh
    have hsmall := mul_le_mul_of_nonneg_right hδ1 hT.le
    have hmul := mul_le_mul_of_nonneg_right hu1 hT.le
    nlinarith only [hh,hab13,h3,hsmall,hmul,hBδ]
  have he23 : a3 T U V x-a2 T U V x=2*u*(T-U+V) := by
    dsimp [u]; unfold a3 a2 slopeS slopeE; rw [he1,← he2]; ring
  have he34 : a4 T U V x-a3 T U V x=2*u*(U+V-T) := by
    dsimp [u]; unfold a4 a3 slopeS slopeE; rw [he1,← he2]; ring
  have he24 : a4 T U V x-a2 T U V x=4*u*V := by
    dsimp [u]; unfold a4 a2 slopeS slopeE; rw [← he2]; ring
  have hgap1 : B/4≤T-U+V := by linarith
  have hgap2 : B/4≤U+V-T := by linarith
  have sep23 : |u| *B/2≤|a3 T U V x-a2 T U V x| := by
    rw [he23,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2),abs_of_nonneg (by linarith : 0≤T-U+V)]
    nlinarith [mul_le_mul_of_nonneg_left hgap1 (abs_nonneg u)]
  have sep34 : |u| *B/2≤|a4 T U V x-a3 T U V x| := by
    rw [he34,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2),abs_of_nonneg (by linarith : 0≤U+V-T)]
    nlinarith [mul_le_mul_of_nonneg_left hgap2 (abs_nonneg u)]
  have sep24 : |u| *B/2≤|a4 T U V x-a2 T U V x| := by
    rw [he24,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤4),abs_of_pos hVp]
    nlinarith [mul_le_mul_of_nonneg_left hV (abs_nonneg u)]
  let g := |u| *B/4
  have hgp : 0<g := by dsimp [g]; positivity
  have hpair : (g≤|a2 T U V x| ∧ g≤|a3 T U V x|) ∨
      (g≤|a2 T U V x| ∧ g≤|a4 T U V x|) ∨
      (g≤|a3 T U V x| ∧ g≤|a4 T U V x|) := by
    have h23 := abs_sub_le (a3 T U V x) 0 (a2 T U V x)
    have h34 := abs_sub_le (a4 T U V x) 0 (a3 T U V x)
    have h24 := abs_sub_le (a4 T U V x) 0 (a2 T U V x)
    simp only [sub_zero,zero_sub,abs_neg] at h23 h34 h24
    dsimp [g]
    by_cases h2 : |u| *B/4≤|a2 T U V x|
    · by_cases h3 : |u| *B/4≤|a3 T U V x|
      · exact Or.inl ⟨h2,h3⟩
      · exact Or.inr (Or.inl ⟨h2,by linarith⟩)
    · exact Or.inr (Or.inr ⟨by linarith,by linarith⟩)
  have htri : 2*|u| *T*g*g/64≤mahler T U V x := by
    rcases hpair with h|h|h
    · have hh := mass_triple (a1 T U V x) (a2 T U V x) (a3 T U V x) (a4 T U V x)
      have hm1 := mul_le_mul ha1 h.1 hgp.le (abs_nonneg _)
      have hm2 := mul_le_mul hm1 h.2 hgp.le (mul_nonneg (abs_nonneg _) (abs_nonneg _))
      exact (div_le_div_of_nonneg_right hm2 (by norm_num : (0:ℝ)≤64)).trans hh
    · have hh := mass_triple (a1 T U V x) (a2 T U V x) (a4 T U V x) (a3 T U V x)
      have hm1 := mul_le_mul ha1 h.1 hgp.le (abs_nonneg _)
      have hm2 := mul_le_mul hm1 h.2 hgp.le (mul_nonneg (abs_nonneg _) (abs_nonneg _))
      have he : mass (a1 T U V x) (a2 T U V x) (a4 T U V x) (a3 T U V x)=mahler T U V x := by unfold mahler mass; ring
      exact (div_le_div_of_nonneg_right hm2 (by norm_num : (0:ℝ)≤64)).trans (he ▸ hh)
    · have hh := mass_triple (a1 T U V x) (a3 T U V x) (a4 T U V x) (a2 T U V x)
      have hm1 := mul_le_mul ha1 h.1 hgp.le (abs_nonneg _)
      have hm2 := mul_le_mul hm1 h.2 hgp.le (mul_nonneg (abs_nonneg _) (abs_nonneg _))
      have he : mass (a1 T U V x) (a3 T U V x) (a4 T U V x) (a2 T U V x)=mahler T U V x := by unfold mahler mass; ring
      exact (div_le_div_of_nonneg_right hm2 (by norm_num : (0:ℝ)≤64)).trans (he ▸ hh)
  have hu3 : (1:ℝ)≤|u|^3 := by simpa using pow_le_pow_left₀ (by norm_num : (0:ℝ)≤1) hu1 3
  calc
    _ ≤ |u|^3*(T*B^2/512) := by simpa only [one_mul] using mul_le_mul_of_nonneg_right hu3 (by positivity : 0≤T*B^2/512)
    _ = 2*|u| *T*g*g/64 := by dsimp [g]; ring
    _ ≤ _ := htri

theorem refined_A1_lower (T U V B δ : ℝ) (x : Coeff) (hT : 0<T) (hB : 1≤B)
    (hδ : 0<δ) (hδ1 : δ≤1/65536) (hBδ : B^2=δ*T)
    (hU : T/2≤U) (hUt : U≤T) (hV : B/2≤V) (hVb : V≤B)
    (hTU : T-U≤δ) (hUV : U^2+V^2=T^2) (hp : x.primitive) :
    T*B^2/512≤mahler T U V x := by
  by_cases hM : T*B^2≤mahler T U V x
  · exact (by nlinarith [mul_nonneg hT.le (sq_nonneg B)] : T*B^2/512≤T*B^2).trans hM
  have hM' : mahler T U V x<T*B^2 := lt_of_not_ge hM
  obtain ⟨y,hyp,hym,hmax⟩ := rotate_max T U V x hp
  have hyM : mahler T U V y<T*B^2 := hym ▸ hM'
  have hlarge := maxFirst_large T U V y hT hUV hyp hmax
  obtain ⟨h2,h3,h4⟩ := small_three T U V B y hT hlarge hyM
  have hVT : V≤T := by
    have h1 : V^2≤T^2 := by nlinarith [sq_nonneg U]
    exact nonneg_le_nonneg_of_sq_le_sq hT.le (by nlinarith)
  have hs : |slopeS y|≤16*B^2 := (slopeS_bound T U V B y hT (by linarith) (by linarith) hUt hVT hUV hyM).trans (by nlinarith [sq_nonneg B])
  obtain ⟨hforce,_hE⟩ := forcing_slopes T U V B δ y hT hB hδ hδ1 hBδ hU hUt hV hVb hTU hs h2 h3 h4
  have hforce' : 2*(y.x2:ℝ)=slopeS y := by unfold slopeS; exact_mod_cast hforce
  have he2 := force_E_zero T U V B δ y hT hB hδ hδ1 hBδ hU hUt hV hVb hUV hforce' hyM h2 h3 h4
  have he1 : y.x2=y.x3 := by omega
  rw [← hym]
  exact equal_slopes_lower T U V B δ y hT hB hδ hδ1 hBδ hU hUt hV hVb hTU hyp he1 he2 h3

def rho (T B : ℝ) : ℝ := Real.sqrt (T^2+B*T)
def sigma (T B : ℝ) : ℝ := Real.sqrt (T^2-B*T)

theorem cyclic_uv_parameters (T B : ℝ) (hT : 0<T) (hB : 1≤B) (hδ : B^2/T≤1/65536) :
    let U := (rho T B+sigma T B)/2
    let V := (rho T B-sigma T B)/2
    T/2≤U ∧ U≤T ∧ B/2≤V ∧ V≤B ∧ T-U≤B^2/T ∧ U^2+V^2=T^2 := by
  dsimp only
  let U := (rho T B+sigma T B)/2
  let V := (rho T B-sigma T B)/2
  have hBp : 0<B := by linarith
  have hδ' := (div_le_iff₀ hT).1 hδ
  have hBT : B<T := by
    have hh : B≤B^2 := by nlinarith [mul_nonneg hBp.le (sub_nonneg.mpr hB)]
    linarith
  have h1 : 0≤T^2+B*T := by positivity
  have h2 : 0≤T^2-B*T := by nlinarith [mul_nonneg hT.le (sub_nonneg.mpr hBT.le)]
  have hr : (rho T B)^2=T^2+B*T := Real.sq_sqrt h1
  have hs : (sigma T B)^2=T^2-B*T := Real.sq_sqrt h2
  have hr0 : 0≤rho T B := Real.sqrt_nonneg _
  have hs0 : 0≤sigma T B := Real.sqrt_nonneg _
  have hrT : T≤rho T B := nonneg_le_nonneg_of_sq_le_sq hr0 (by nlinarith [mul_nonneg hBp.le hT.le])
  have hV0 : 0≤V := by
    have hh : sigma T B≤rho T B := nonneg_le_nonneg_of_sq_le_sq hr0 (by nlinarith [mul_nonneg hBp.le hT.le])
    dsimp [V]
    linarith
  have hU1 : T/2≤U := by dsimp [U]; linarith
  have hU0 : 0<U := by linarith
  have hUV : U^2+V^2=T^2 := by dsimp [U,V]; nlinarith only [hr,hs]
  have hU2 : U≤T := nonneg_le_nonneg_of_sq_le_sq hT.le (by nlinarith [sq_nonneg V])
  have hUVprod : U*V=B*T/2 := by dsimp [U,V]; nlinarith only [hr,hs]
  have hV1 : B/2≤V := by
    have h := mul_le_mul_of_nonneg_right hU2 hV0
    by_contra! hb
    have hh := mul_lt_mul_of_pos_left hb hT
    nlinarith only [h,hh,hUVprod]
  have hV2 : V≤B := by
    have hh := mul_le_mul_of_nonneg_right hU1 hV0
    by_contra! hb
    have hhh := mul_lt_mul_of_pos_left hb (show 0<T/2 by positivity)
    nlinarith only [hh,hhh,hUVprod]
  have hTU : T-U≤B^2/T := by
    apply (le_div_iff₀ hT).2
    have hprod : (T-U)*(T+U)=V^2 := by nlinarith only [hUV]
    have hh := mul_nonneg (sub_nonneg.mpr hU2) hU0.le
    have hVb := pow_le_pow_left₀ hV0 hV2 2
    nlinarith only [hprod,hh,hVb]
  exact ⟨hU1,hU2,hV1,hV2,hTU,hUV⟩

theorem real_cyclic_A1_lower (T B : ℝ) (x : Coeff) (hT : 0<T) (hB : 1≤B)
    (hδ : B^2/T≤1/65536) (hp : x.primitive) :
    T*B^2/512≤mahler T ((rho T B+sigma T B)/2) ((rho T B-sigma T B)/2) x := by
  obtain ⟨hU,hUt,hV,hVb,hTU,hUV⟩ := cyclic_uv_parameters T B hT hB hδ
  exact refined_A1_lower T _ _ B (B^2/T) x hT hB (by positivity) hδ
    (by field_simp) hU hUt hV hVb hTU hUV hp

theorem real_cyclic_A1_upper (T B : ℝ) (hT : 0<T) (hB : 1≤B) (hδ : B^2/T≤1/65536) :
    ∃ x : Coeff,x.primitive ∧ mahler T ((rho T B+sigma T B)/2) ((rho T B-sigma T B)/2) x≤72*T*B^2 := by
  let U := (rho T B+sigma T B)/2
  let V := (rho T B-sigma T B)/2
  obtain ⟨hU,hUt,hV,hVb,hTU,hUV⟩ := cyclic_uv_parameters T B hT hB hδ
  change T/2≤U at hU
  change U≤T at hUt
  change B/2≤V at hV
  change V≤B at hVb
  change T-U≤B^2/T at hTU
  have hδ' := (div_le_iff₀ hT).1 hδ
  have hT1 : 1≤T := by nlinarith [sq_nonneg (B-1)]
  let a := (⌊T⌋:ℤ)
  let x : Coeff := ⟨4*a,4,4,4⟩
  refine ⟨x,Or.inl (by change (4:ℤ)≠0; decide),?_⟩
  have ha1 : (a:ℝ)≤T := Int.floor_le T
  have ha2 : T<(a:ℝ)+1 := Int.lt_floor_add_one T
  have ha0 : 0≤(a:ℝ) := by linarith
  have hU0 : 0≤U := by linarith
  have hV0 : 0≤V := by linarith
  have he1 : a1 T U V x/4=(a:ℝ)+T+2*U := by unfold a1 slopeS slopeE; dsimp [x]; push_cast; ring
  have he2 : a2 T U V x/4=(a:ℝ)-T-2*V := by unfold a2 slopeS slopeE; dsimp [x]; push_cast; ring
  have he3 : a3 T U V x/4=(a:ℝ)+T-2*U := by unfold a3 slopeS slopeE; dsimp [x]; push_cast; ring
  have he4 : a4 T U V x/4=(a:ℝ)-T+2*V := by unfold a4 slopeS slopeE; dsimp [x]; push_cast; ring
  have h1 : term (a1 T U V x)≤4*T := by
    unfold term
    apply max_le
    · linarith
    · have hh : |a1 T U V x|/4=|a1 T U V x/4| := by rw [abs_div]; norm_num
      rw [hh,he1,abs_of_nonneg (by positivity)]
      linarith
  have h2 : term (a2 T U V x)≤3*B := by
    unfold term
    apply max_le
    · linarith
    · have hh : |a2 T U V x|/4=|a2 T U V x/4| := by rw [abs_div]; norm_num
      rw [hh,he2]
      exact abs_le.2 ⟨by linarith,by linarith⟩
  have h3 : term (a3 T U V x)≤2 := by
    unfold term
    apply max_le
    · norm_num
    · have hh : |a3 T U V x|/4=|a3 T U V x/4| := by rw [abs_div]; norm_num
      rw [hh,he3]
      exact abs_le.2 ⟨by linarith,by linarith⟩
  have h4 : term (a4 T U V x)≤3*B := by
    unfold term
    apply max_le
    · linarith
    · have hh : |a4 T U V x|/4=|a4 T U V x/4| := by rw [abs_div]; norm_num
      rw [hh,he4]
      exact abs_le.2 ⟨by linarith,by linarith⟩
  change mahler T U V x≤72*T*B^2
  unfold mahler mass
  have hh1 := mul_le_mul h1 h2 (term_nonneg _) (by positivity : 0≤4*T)
  have hh2 := mul_le_mul hh1 h3 (term_nonneg _) (by positivity : 0≤4*T*(3*B))
  have hh3 := mul_le_mul hh2 h4 (term_nonneg _) (by positivity : 0≤4*T*(3*B)*2)
  nlinarith only [hh3]

theorem literal_conjugate_forms (T B : ℝ) (x : Coeff) :
    let U := (rho T B+sigma T B)/2
    let V := (rho T B-sigma T B)/2
    a1 T U V x=(x.x1:ℝ)+(x.x2:ℝ)*T+(x.x3:ℝ)*rho T B+(x.x4:ℝ)*sigma T B ∧
    a2 T U V x=(x.x1:ℝ)-(x.x2:ℝ)*T-(x.x4:ℝ)*rho T B+(x.x3:ℝ)*sigma T B ∧
    a3 T U V x=(x.x1:ℝ)+(x.x2:ℝ)*T-(x.x3:ℝ)*rho T B-(x.x4:ℝ)*sigma T B ∧
    a4 T U V x=(x.x1:ℝ)-(x.x2:ℝ)*T+(x.x4:ℝ)*rho T B-(x.x3:ℝ)*sigma T B := by
  dsimp only
  unfold a1 a2 a3 a4 slopeS slopeE
  constructor
  · ring
  constructor
  · ring
  constructor <;> ring

theorem real_cyclic_A1_two_sided (T B : ℝ) (hT : 0<T) (hB : 1≤B) (hδ : B^2/T≤1/65536) :
    let U := (rho T B+sigma T B)/2
    let V := (rho T B-sigma T B)/2
    (∀ x : Coeff,x.primitive→T*B^2/512≤mahler T U V x) ∧
    (∃ y : Coeff,y.primitive ∧ mahler T U V y≤72*T*B^2) :=
  ⟨fun x hx=>real_cyclic_A1_lower T B x hT hB hδ hx,real_cyclic_A1_upper T B hT hB hδ⟩

end
end QuarticSharp

#print axioms QuarticSharp.term_one
#print axioms QuarticSharp.term_abs
#print axioms QuarticSharp.term_nonneg
#print axioms QuarticSharp.mass_triple
#print axioms QuarticSharp.mass_pair
#print axioms QuarticSharp.mass_single
#print axioms QuarticSharp.mass_swap
#print axioms QuarticSharp.mass_cycle
#print axioms QuarticSharp.a_rot
#print axioms QuarticSharp.primitive_rot
#print axioms QuarticSharp.mahler_rot
#print axioms QuarticSharp.rotate_max
#print axioms QuarticSharp.norm_identity
#print axioms QuarticSharp.maxFirst_large
#print axioms QuarticSharp.mahler_abs_all
#print axioms QuarticSharp.mahler_pair_abs
#print axioms QuarticSharp.small_three
#print axioms QuarticSharp.slopeS_bound
#print axioms QuarticSharp.integer_cast_abs_one
#print axioms QuarticSharp.real_integral_gap
#print axioms QuarticSharp.forcing_slopes
#print axioms QuarticSharp.opposite_error_small
#print axioms QuarticSharp.weighted_middle_gap
#print axioms QuarticSharp.force_E_zero
#print axioms QuarticSharp.equal_slopes_lower
#print axioms QuarticSharp.refined_A1_lower
#print axioms QuarticSharp.cyclic_uv_parameters
#print axioms QuarticSharp.real_cyclic_A1_lower
#print axioms QuarticSharp.real_cyclic_A1_upper
#print axioms QuarticSharp.literal_conjugate_forms
#print axioms QuarticSharp.real_cyclic_A1_two_sided
