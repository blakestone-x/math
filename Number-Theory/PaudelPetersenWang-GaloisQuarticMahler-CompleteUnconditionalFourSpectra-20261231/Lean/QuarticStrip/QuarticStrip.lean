import Mathlib.Tactic
open scoped BigOperators
namespace QuarticStrip
noncomputable section

theorem spaced_finite_card {I : Type*} (S : Finset I) (f : I→ℝ) (L U δ : ℝ)
    (hδ : 0<δ) (hLU : L≤U)
    (hbox : ∀ x∈S,L≤f x ∧ f x≤U)
    (hgap : ∀ x∈S,∀ y∈S,x≠y→δ≤|f x-f y|) :
    (S.card:ℝ)≤1+(U-L)/δ := by
  classical
  let g : I→ℕ := fun x=>⌊(f x-L)/δ⌋₊
  let N := ⌊(U-L)/δ⌋₊+1
  have hmaps : Set.MapsTo g ↑S ↑(Finset.range N) := by
    intro x hx
    have h := (hbox x hx).2
    have hg : (f x-L)/δ≤(U-L)/δ := div_le_div_of_nonneg_right (sub_le_sub_right h _) hδ.le
    exact Finset.mem_range.2 (Nat.lt_succ_of_le (Nat.floor_mono hg))
  have hinj : Set.InjOn g ↑S := by
    intro x hx y hy he
    by_contra hn
    have hLx : 0≤(f x-L)/δ := div_nonneg (sub_nonneg.mpr (hbox x hx).1) hδ.le
    have hLy : 0≤(f y-L)/δ := div_nonneg (sub_nonneg.mpr (hbox y hy).1) hδ.le
    have h1 := Nat.floor_le hLx
    have h2 := Nat.lt_floor_add_one ((f x-L)/δ)
    have h3 := Nat.floor_le hLy
    have h4 := Nat.lt_floor_add_one ((f y-L)/δ)
    change ⌊(f x-L)/δ⌋₊=⌊(f y-L)/δ⌋₊ at he
    rw [he] at h1 h2
    have hxy : (f x-L)/δ-(f y-L)/δ<1 := by linarith
    have hyx : (f y-L)/δ-(f x-L)/δ<1 := by linarith
    rw [← sub_div] at hxy hyx
    have hxy' := (div_lt_iff₀ hδ).1 hxy
    have hyx' := (div_lt_iff₀ hδ).1 hyx
    have habs : |f x-f y|<δ := abs_lt.2 ⟨by linarith,by linarith⟩
    exact (not_lt_of_ge (hgap x hx y hy hn)) habs
  have hc := Finset.card_le_card_of_injOn g hmaps hinj
  rw [Finset.card_range] at hc
  have hc' : (S.card:ℝ)≤(N:ℝ) := by exact_mod_cast hc
  have hN := Nat.floor_le (div_nonneg (sub_nonneg.mpr hLU) hδ.le)
  dsimp [N] at hc'
  push_cast at hc'
  linarith

def ratio (v : ℕ×ℕ) : ℝ := (v.2:ℝ)/(v.1:ℝ)

theorem reduced_ratio_injective (v w : ℕ×ℕ) (hv : 0<v.1) (hw : 0<w.1)
    (hvc : Nat.Coprime v.1 v.2) (hwc : Nat.Coprime w.1 w.2)
    (h : ratio v=ratio w) : v=w := by
  have hv' : 0<(v.1:ℝ) := by exact_mod_cast hv
  have hw' : 0<(w.1:ℝ) := by exact_mod_cast hw
  have hcross := (div_eq_div_iff hv'.ne' hw'.ne').1 h
  have hc : v.2*w.1=w.2*v.1 := by exact_mod_cast hcross
  have hd1 : v.1∣w.1 := hvc.dvd_of_dvd_mul_left (by rw [hc]; exact dvd_mul_left _ _)
  have hd2 : w.1∣v.1 := hwc.dvd_of_dvd_mul_left (by rw [← hc]; exact dvd_mul_left _ _)
  have h1 := Nat.dvd_antisymm hd1 hd2
  have h2 : v.2=w.2 := Nat.mul_right_cancel hv (by rwa [← h1] at hc)
  exact Prod.ext h1 h2

theorem reduced_ratio_spacing (v w : ℕ×ℕ) (R : ℝ) (hR : 0<R)
    (hv : 0<v.1) (hw : 0<w.1) (hvR : (v.1:ℝ)≤2*R) (hwR : (w.1:ℝ)≤2*R)
    (hvc : Nat.Coprime v.1 v.2) (hwc : Nat.Coprime w.1 w.2) (hne : v≠w) :
    1/(4*R^2)≤|ratio v-ratio w| := by
  have hv' : 0<(v.1:ℝ) := by exact_mod_cast hv
  have hw' : 0<(w.1:ℝ) := by exact_mod_cast hw
  let z : ℤ := (v.2:ℤ)*(w.1:ℤ)-(w.2:ℤ)*(v.1:ℤ)
  have hz : z≠0 := by
    intro h
    have hcast := congrArg (fun z:ℤ=>(z:ℝ)) h
    push_cast [z] at hcast
    apply hne (reduced_ratio_injective v w hv hw hvc hwc _)
    unfold ratio
    apply (div_eq_div_iff hv'.ne' hw'.ne').2
    linarith
  have hza : (1:ℝ)≤|(z:ℝ)| := by exact_mod_cast Int.one_le_abs hz
  have he : ratio v-ratio w=(z:ℝ)/((v.1:ℝ)*(w.1:ℝ)) := by
    unfold ratio
    dsimp [z]
    push_cast
    field_simp
  rw [he,abs_div,abs_of_pos (mul_pos hv' hw')]
  apply (div_le_div_iff₀ (by positivity : 0<4*R^2) (mul_pos hv' hw')).2
  have hprod := mul_le_mul hvR hwR hw'.le (by positivity : 0≤2*R)
  have hh := mul_le_mul_of_nonneg_right hza (show 0≤4*R^2 by positivity)
  nlinarith only [hprod,hh]

theorem strip_ratio_radius (d lam R T : ℝ) (hd : 0<d) (hlam : 1≤lam) (hR : 0<R) (hT : 0<T)
    (v : ℕ×ℕ) (hN : R≤(v.1:ℝ))
    (hstrip : |d*(v.2:ℝ)^2-lam*(v.1:ℝ)^2|≤R/T) :
    |ratio v-Real.sqrt (lam/d)|≤1/(R*T*Real.sqrt d) := by
  have hNr : 0<(v.1:ℝ) := hR.trans_le hN
  let c := Real.sqrt (lam/d)
  have hlamp : 0<lam := by linarith
  have hc : 0<c := Real.sqrt_pos.2 (div_pos hlamp hd)
  have hcs : c^2=lam/d := Real.sq_sqrt (div_nonneg hlamp.le hd.le)
  have hdc : d*c≥Real.sqrt d := by
    have h1 : 1≤lam := hlam
    have hsq : (d*c)^2=d*lam := by
      rw [mul_pow,hcs]
      field_simp
    have hs := Real.sq_sqrt hd.le
    exact nonneg_le_nonneg_of_sq_le_sq (mul_nonneg hd.le hc.le) (by nlinarith only [hsq,hs,mul_le_mul_of_nonneg_left hlam hd.le])
  have hr0 : 0≤ratio v := by unfold ratio; positivity
  have hsum : 0<ratio v+c := by linarith
  have hsq : (v.1:ℝ)^2*(ratio v)^2=(v.2:ℝ)^2 := by unfold ratio; field_simp
  have he : (ratio v-c)*(d*(ratio v+c)*(v.1:ℝ)^2)=d*(v.2:ℝ)^2-lam*(v.1:ℝ)^2 := by
    have hh := (eq_div_iff hd.ne').1 hcs
    calc
      _ = d*((v.1:ℝ)^2*(ratio v)^2)-(c^2*d)*(v.1:ℝ)^2 := by ring
      _ = _ := by rw [hsq,hh]
  have hfact : 0≤d*(ratio v+c)*(v.1:ℝ)^2 := by positivity
  have hab := congrArg (fun x:ℝ=>|x|) he
  change |(ratio v-c)*(d*(ratio v+c)*(v.1:ℝ)^2)| = |d*(v.2:ℝ)^2-lam*(v.1:ℝ)^2| at hab
  rw [abs_mul,abs_of_nonneg hfact] at hab
  have hbound : |ratio v-c| *(d*(ratio v+c)*(v.1:ℝ)^2)≤R/T := by rw [hab]; exact hstrip
  have hsqrt : 0<Real.sqrt d := Real.sqrt_pos.2 hd
  have hsN : R^2≤(v.1:ℝ)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hN) (show 0≤(v.1:ℝ)+R by positivity)]
  have hdc' : Real.sqrt d≤d*(ratio v+c) := by nlinarith [mul_nonneg hd.le hr0]
  have hm := mul_le_mul hsN hdc' hsqrt.le (by positivity : 0≤(v.1:ℝ)^2)
  have hm' : R^2*Real.sqrt d≤d*(ratio v+c)*(v.1:ℝ)^2 := by nlinarith
  have habs := mul_le_mul_of_nonneg_left hm' (abs_nonneg (ratio v-c))
  change |ratio v-c|≤1/(R*T*Real.sqrt d)
  apply (le_div_iff₀ (by positivity : 0<R*T*Real.sqrt d)).2
  have hscaled := mul_le_mul_of_nonneg_right (habs.trans hbound) hT.le
  have hh : |ratio v-c| *(R^2*Real.sqrt d)*T≤R := by
    rw [div_mul_cancel₀ _ hT.ne'] at hscaled
    exact hscaled
  have hcancel : R*(|ratio v-c| *(R*T*Real.sqrt d))≤R*1 := by nlinarith only [hh]
  by_contra! hbad
  exact (not_lt_of_ge hcancel) (mul_lt_mul_of_pos_left hbad hR)

theorem strip_fixed_d_count (d lam R T : ℝ) (hd : 0<d) (hlam : 1≤lam) (hR : 0<R) (hT : 0<T)
    (S : Finset (ℕ×ℕ))
    (hS : ∀ v∈S,R≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*R ∧ Nat.Coprime v.1 v.2 ∧
      |d*(v.2:ℝ)^2-lam*(v.1:ℝ)^2|≤R/T) :
    (S.card:ℝ)≤1+8*R/(T*Real.sqrt d) := by
  let ε := 1/(R*T*Real.sqrt d)
  let c := Real.sqrt (lam/d)
  have he : 0<ε := by dsimp [ε]; positivity
  have hδ : 0<1/(4*R^2) := by positivity
  have hbox : ∀ v∈S,c-ε≤ratio v ∧ ratio v≤c+ε := by
    intro v hv
    have hh := strip_ratio_radius d lam R T hd hlam hR hT v (hS v hv).1 (hS v hv).2.2.2
    change |ratio v-c|≤ε at hh
    exact ⟨by linarith [(abs_le.1 hh).1],by linarith [(abs_le.1 hh).2]⟩
  have hgap : ∀ v∈S,∀ w∈S,v≠w→1/(4*R^2)≤|ratio v-ratio w| := by
    intro v hv w hw hne
    have hv' : 0<v.1 := by exact_mod_cast hR.trans_le (hS v hv).1
    have hw' : 0<w.1 := by exact_mod_cast hR.trans_le (hS w hw).1
    exact reduced_ratio_spacing v w R hR hv' hw' (hS v hv).2.1 (hS w hw).2.1
      (hS v hv).2.2.1 (hS w hw).2.2.1 hne
  have hh := spaced_finite_card S ratio (c-ε) (c+ε) (1/(4*R^2)) hδ (by linarith) hbox hgap
  have heq : (c+ε-(c-ε))/(1/(4*R^2))=8*R/(T*Real.sqrt d) := by
    dsimp [ε]
    field_simp [hR.ne',hT.ne',(Real.sqrt_pos.2 hd).ne']
    ring
  rwa [heq] at hh

section Summation

theorem inverse_sqrt_step (n : ℕ) : (1:ℝ)/Real.sqrt ((n:ℝ)+1)≤2*(Real.sqrt ((n:ℝ)+1)-Real.sqrt (n:ℝ)) := by
  let a := Real.sqrt ((n:ℝ)+1)
  let b := Real.sqrt (n:ℝ)
  have ha : 0<a := Real.sqrt_pos.2 (by positivity)
  have hb : 0≤b := Real.sqrt_nonneg _
  have hab : b≤a := Real.sqrt_le_sqrt (by linarith)
  have he1 : a^2=(n:ℝ)+1 := Real.sq_sqrt (by positivity)
  have he2 : b^2=(n:ℝ) := Real.sq_sqrt (by positivity)
  have he : (a-b)*(a+b)=1 := by nlinarith only [he1,he2]
  change 1/a≤2*(a-b)
  apply (div_le_iff₀ ha).2
  have hh := mul_nonneg (sub_nonneg.mpr hab) (sub_nonneg.mpr hab)
  nlinarith only [he,hh]

theorem inverse_sqrt_sum (D : ℕ) : (∑ i∈Finset.range D,(1:ℝ)/Real.sqrt ((i:ℝ)+1))≤2*Real.sqrt (D:ℝ) := by
  have hp := Finset.sum_le_sum (s:=Finset.range D) (fun i _=>inverse_sqrt_step i)
  rw [← Finset.mul_sum] at hp
  have hh := Finset.sum_range_sub (fun n=>Real.sqrt (n:ℝ)) D
  push_cast at hh
  rw [Real.sqrt_zero,sub_zero] at hh
  rwa [hh] at hp

theorem strip_total_coprime_count (lam R T : ℝ) (hlam : 1≤lam) (hR : 0<R) (hT : 0<T)
    (D : ℕ) (S : Finset (ℕ×(ℕ×ℕ)))
    (hS : ∀ v∈S,0<v.1 ∧ v.1≤D ∧ R≤(v.2.1:ℝ) ∧ (v.2.1:ℝ)≤2*R ∧ Nat.Coprime v.2.1 v.2.2 ∧
      |(v.1:ℝ)*(v.2.2:ℝ)^2-lam*(v.2.1:ℝ)^2|≤R/T) :
    (S.card:ℝ)≤(D:ℝ)+16*R/T*Real.sqrt (D:ℝ) := by
  classical
  let g : ℕ×(ℕ×ℕ)→ℕ := fun v=>v.1-1
  have hmap : Set.MapsTo g ↑S ↑(Finset.range D) := by
    intro v hv
    have h1 := (hS v hv).1
    have h2 := (hS v hv).2.1
    exact Finset.mem_range.2 (by dsimp [g]; omega)
  have hcard := Finset.card_eq_sum_card_fiberwise hmap
  have hfiber : ∀ i∈Finset.range D,((S.filter (fun v=>g v=i)).card:ℝ)≤1+8*R/(T*Real.sqrt ((i:ℝ)+1)) := by
    intro i hi
    let F := S.filter (fun v=>g v=i)
    let V := F.image Prod.snd
    have hkey : ∀ v∈F,v.1=i+1 := by
      intro v hv
      obtain ⟨hvS,hg⟩ := Finset.mem_filter.1 hv
      change v.1-1=i at hg
      have h1 := (hS v hvS).1
      omega
    have hinj : Set.InjOn (Prod.snd : (ℕ×(ℕ×ℕ))→ℕ×ℕ) (↑F : Set (ℕ×(ℕ×ℕ))) := by
      intro u hu v hv he
      exact Prod.ext ((hkey u hu).trans (hkey v hv).symm) he
    have hfc : V.card=F.card := Finset.card_image_iff.2 hinj
    have hV : ∀ v∈V,R≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*R ∧ Nat.Coprime v.1 v.2 ∧
        |((i:ℝ)+1)*(v.2:ℝ)^2-lam*(v.1:ℝ)^2|≤R/T := by
      intro v hv
      obtain ⟨u,hu,rfl⟩ := Finset.mem_image.1 hv
      obtain ⟨huS,_⟩ := Finset.mem_filter.1 hu
      have h := (hS u huS).2.2
      rw [hkey u hu] at h
      push_cast at h
      exact h
    have hh := strip_fixed_d_count ((i:ℝ)+1) lam R T (by positivity) hlam hR hT V hV
    rwa [hfc] at hh
  have hsum := Finset.sum_le_sum hfiber
  have hreal : (S.card:ℝ)=∑ i∈Finset.range D,((S.filter (fun v=>g v=i)).card:ℝ) := by exact_mod_cast hcard
  rw [← hreal] at hsum
  have hEq : (∑ i∈Finset.range D,(1+8*R/(T*Real.sqrt ((i:ℝ)+1))))=
      (D:ℝ)+(8*R/T)*(∑ i∈Finset.range D,(1:ℝ)/Real.sqrt ((i:ℝ)+1)) := by
    rw [Finset.sum_add_distrib,Finset.sum_const,Finset.mul_sum]
    simp only [Finset.card_range,nsmul_eq_mul,mul_one]
    congr 1
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [hEq] at hsum
  have hsq := mul_le_mul_of_nonneg_left (inverse_sqrt_sum D) (show 0≤8*R/T by positivity)
  calc
    _ ≤ _ := hsum
    _ ≤ (D:ℝ)+(8*R/T)*(2*Real.sqrt (D:ℝ)) := add_le_add_right hsq _
    _ = _ := by ring

end Summation

section Offset
def offsetSolution (B d h : ℤ) (v : ℤ×ℤ) : Prop :=
  0<v.1 ∧ 0<v.2 ∧ v.1^2*B+h=d*v.2^2

def offsetUpper (B d : ℤ) (v : ℤ×ℤ) : ℝ :=
  ((B:ℝ)*(v.1:ℝ)+Real.sqrt ((B:ℝ)*(d:ℝ))*(v.2:ℝ))/2

def offsetLower (B d : ℤ) (v : ℤ×ℤ) : ℝ :=
  ((B:ℝ)*(v.1:ℝ)-Real.sqrt ((B:ℝ)*(d:ℝ))*(v.2:ℝ))/2

theorem offset_norm (B d h : ℤ) (hB : 0<B) (hd : 0<d)
    (v : ℤ×ℤ) (hv : offsetSolution B d h v) :
    offsetUpper B d v*offsetLower B d v=-(h:ℝ)*(B:ℝ)/4 := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hs := Real.sq_sqrt (mul_nonneg hBr.le hdr.le)
  have he : (v.1:ℝ)^2*(B:ℝ)+(h:ℝ)=(d:ℝ)*(v.2:ℝ)^2 := by exact_mod_cast hv.2.2
  unfold offsetUpper offsetLower
  calc
    _ = ((B:ℝ)^2*(v.1:ℝ)^2-(Real.sqrt ((B:ℝ)*(d:ℝ)))^2*(v.2:ℝ)^2)/4 := by ring
    _ = _ := by rw [hs]; nlinarith [congrArg (fun x:ℝ=>(B:ℝ)*x) he]

theorem offset_upper_bounds (B d h : ℤ) (hB : 0<B) (hd : 0<d) (hh : 0<h) (hh4 : h≤4)
    (v : ℤ×ℤ) (hv : offsetSolution B d h v) :
    (B:ℝ)*(v.1:ℝ)<offsetUpper B d v ∧ offsetUpper B d v≤(B:ℝ)*(v.1:ℝ)+1 := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hhr : 0<(h:ℝ) := by exact_mod_cast hh
  have hh4r : (h:ℝ)≤4 := by exact_mod_cast hh4
  have hAr : 1≤(v.1:ℝ) := by exact_mod_cast (show (1:ℤ)≤v.1 by have := hv.1; omega)
  have hpr : 0<(v.2:ℝ) := by exact_mod_cast hv.2.1
  let a := (B:ℝ)*(v.1:ℝ)
  let b := Real.sqrt ((B:ℝ)*(d:ℝ))*(v.2:ℝ)
  have ha : 0<a := by dsimp [a]; positivity
  have hb : 0<b := by dsimp [b]; positivity
  have hs := Real.sq_sqrt (mul_nonneg hBr.le hdr.le)
  have he : (v.1:ℝ)^2*(B:ℝ)+(h:ℝ)=(d:ℝ)*(v.2:ℝ)^2 := by exact_mod_cast hv.2.2
  have hsq : b^2-a^2=(h:ℝ)*(B:ℝ) := by
    dsimp [a,b]; rw [mul_pow,hs]; nlinarith [congrArg (fun x:ℝ=>(B:ℝ)*x) he]
  have hab : a<b := by nlinarith [mul_pos hhr hBr]
  have hdelta : (b-a)*(b+a)=(h:ℝ)*(B:ℝ) := by nlinarith
  have hsum : 2*(B:ℝ)≤b+a := by
    have h1 : (B:ℝ)≤a := by dsimp [a]; nlinarith [mul_nonneg hBr.le (sub_nonneg.mpr hAr)]
    linarith
  have hbnd : b-a≤2 := by
    have h1 := mul_le_mul_of_nonneg_left hsum (sub_nonneg.mpr hab.le)
    have h2 := mul_le_mul_of_nonneg_right hh4r hBr.le
    by_contra! hbad
    have hh := mul_lt_mul_of_pos_right hbad (show 0<2*(B:ℝ) by positivity)
    nlinarith only [h1,h2,hdelta,hh]
  change a<(a+b)/2 ∧ (a+b)/2≤a+1
  constructor <;> linarith

theorem offset_injective_A (B d h : ℤ) (hd : 0<d) (v w : ℤ×ℤ)
    (hv : offsetSolution B d h v) (hw : offsetSolution B d h w) (he : v.1=w.1) : v=w := by
  have h1 := hv.2.2
  have h2 := hw.2.2
  rw [he] at h1
  have h := mul_left_cancel₀ hd.ne' (h1.symm.trans h2)
  have he' : v.2=w.2 := by nlinarith [hv.2.1,hw.2.1,sq_nonneg (v.2-w.2)]
  exact Prod.ext he he'

theorem offset_upper_monotone (B d h : ℤ) (hB : 0<B) (hd : 0<d) (v w : ℤ×ℤ)
    (hv : offsetSolution B d h v) (hw : offsetSolution B d h w) (he : v.1<w.1) :
    offsetUpper B d v<offsetUpper B d w := by
  have hA : v.1^2<w.1^2 := by nlinarith [mul_pos (sub_pos.mpr he) (add_pos hv.1 hw.1)]
  have hp : d*v.2^2<d*w.2^2 := by
    linarith [mul_lt_mul_of_pos_right hA hB,hv.2.2,hw.2.2]
  have hp' : v.2<w.2 := by
    by_contra! h
    have hq : w.2^2≤v.2^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr h) (add_nonneg hv.2.1.le hw.2.1.le)]
    exact (not_lt_of_ge (mul_le_mul_of_nonneg_left hq hd.le)) hp
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hAr : (v.1:ℝ)<(w.1:ℝ) := by exact_mod_cast he
  have hpr : (v.2:ℝ)<(w.2:ℝ) := by exact_mod_cast hp'
  unfold offsetUpper
  linarith [mul_lt_mul_of_pos_left hAr hBr,mul_lt_mul_of_pos_left hpr (Real.sqrt_pos.2 (mul_pos hBr hdr))]

theorem offset_trace (B d h : ℤ) (hB : 0<B) (hd : 0<d) (hh : 0<h) (hh4 : h≤4)
    (v w : ℤ×ℤ) (hv : offsetSolution B d h v) (hw : offsetSolution B d h w) :
    (h:ℝ)/2*(offsetUpper B d w/offsetUpper B d v+offsetUpper B d v/offsetUpper B d w)=
      (d:ℝ)*(v.2:ℝ)*(w.2:ℝ)-(B:ℝ)*(v.1:ℝ)*(w.1:ℝ) := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hhr : 0<(h:ℝ) := by exact_mod_cast hh
  have hvp : 0<offsetUpper B d v := by
    have ha : 0<(v.1:ℝ) := by exact_mod_cast hv.1
    exact (mul_pos hBr ha).trans (offset_upper_bounds B d h hB hd hh hh4 v hv).1
  have hwp : 0<offsetUpper B d w := by
    have ha : 0<(w.1:ℝ) := by exact_mod_cast hw.1
    exact (mul_pos hBr ha).trans (offset_upper_bounds B d h hB hd hh hh4 w hw).1
  let M := -(h:ℝ)*(B:ℝ)/4
  have hM : M≠0 := ne_of_lt (by dsimp [M]; have hh := mul_pos hhr hBr; nlinarith)
  have hvn := offset_norm B d h hB hd v hv
  have hwn := offset_norm B d h hB hd w hw
  have hvl : offsetLower B d v=M/offsetUpper B d v := (eq_div_iff hvp.ne').2 (by rw [mul_comm]; exact hvn)
  have hwl : offsetLower B d w=M/offsetUpper B d w := (eq_div_iff hwp.ne').2 (by rw [mul_comm]; exact hwn)
  have he : offsetUpper B d w/offsetUpper B d v+offsetUpper B d v/offsetUpper B d w=
      (offsetUpper B d w*offsetLower B d v+offsetUpper B d v*offsetLower B d w)/M := by
    rw [hvl,hwl]; field_simp
  have hs := Real.sq_sqrt (mul_nonneg hBr.le hdr.le)
  have hprod : offsetUpper B d w*offsetLower B d v+offsetUpper B d v*offsetLower B d w=
      ((B:ℝ)^2*(v.1:ℝ)*(w.1:ℝ)-(Real.sqrt ((B:ℝ)*(d:ℝ)))^2*(v.2:ℝ)*(w.2:ℝ))/2 := by
    unfold offsetUpper offsetLower; ring
  rw [he,hprod,hs]
  dsimp [M]
  field_simp
  ring

theorem half_integral_trace_gap (h : ℤ) (hh : 0<h) (hh4 : h≤4) (u : ℝ) (hu : 1<u)
    (hint : ∃ k : ℤ,(k:ℝ)=(h:ℝ)/2*(u+1/u)) : 2≤u := by
  obtain ⟨k,hk⟩ := hint
  have hhr : 0<(h:ℝ) := by exact_mod_cast hh
  have hh4r : (h:ℝ)≤4 := by exact_mod_cast hh4
  have hp : 0<u := by linarith
  have htr : 2<u+1/u := by
    have hsq : 0<(u-1)^2 := sq_pos_of_ne_zero (by linarith)
    have hq : 2-u<1/u := (lt_div_iff₀ hp).2 (by nlinarith)
    linarith
  have hki : h<k := by
    have hlt := mul_lt_mul_of_pos_left htr (show 0<(h:ℝ)/2 by positivity)
    exact_mod_cast (show (h:ℝ)<(k:ℝ) by linarith)
  have hkr : (h:ℝ)+1≤(k:ℝ) := by exact_mod_cast (show h+1≤k by omega)
  by_contra! hu2
  have hsq : (u-2)*(u-1/2)<0 := mul_neg_of_neg_of_pos (by linarith) (by linarith)
  have hlt : u+1/u<5/2 := by
    have hq : 1/u<5/2-u := (div_lt_iff₀ hp).2 (by nlinarith)
    linarith
  have hmul := mul_lt_mul_of_pos_left hlt (show 0<(h:ℝ)/2 by positivity)
  linarith

theorem offset_spacing (B d h : ℤ) (hB : 0<B) (hd : 0<d) (hh : 0<h) (hh4 : h≤4)
    (v w : ℤ×ℤ) (hv : offsetSolution B d h v) (hw : offsetSolution B d h w) (he : v.1<w.1) :
    2*offsetUpper B d v≤offsetUpper B d w := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hva : 0<(v.1:ℝ) := by exact_mod_cast hv.1
  have hwa : 0<(w.1:ℝ) := by exact_mod_cast hw.1
  have hvp := (mul_pos hBr hva).trans (offset_upper_bounds B d h hB hd hh hh4 v hv).1
  have hwp := (mul_pos hBr hwa).trans (offset_upper_bounds B d h hB hd hh hh4 w hw).1
  have hm := offset_upper_monotone B d h hB hd v w hv hw he
  let u := offsetUpper B d w/offsetUpper B d v
  have hu : 1<u := (lt_div_iff₀ hvp).2 (by simpa using hm)
  have hrec : 1/u=offsetUpper B d v/offsetUpper B d w := by dsimp [u]; field_simp
  have hint : ∃ k : ℤ,(k:ℝ)=(h:ℝ)/2*(u+1/u) := by
    refine ⟨d*v.2*w.2-B*v.1*w.1,?_⟩
    rw [hrec]
    dsimp [u]; push_cast
    exact (offset_trace B d h hB hd hh hh4 v w hv hw).symm
  exact (le_div_iff₀ hvp).1 (half_integral_trace_gap h hh hh4 u hu hint)

theorem positive_offset_no_three (B d h : ℤ) (hB : 0<B) (hd : 0<d) (hh : 0<h) (hh4 : h≤4)
    (X : ℝ) (hX : 1≤X) (v w z : ℤ×ℤ)
    (hv : offsetSolution B d h v) (hw : offsetSolution B d h w) (hz : offsetSolution B d h z)
    (hL : X≤(v.1:ℝ)) (hU : (z.1:ℝ)≤2*X) (hvw : v.1<w.1) (hwz : w.1<z.1) : False := by
  have hBr : 1≤(B:ℝ) := by exact_mod_cast (show (1:ℤ)≤B by omega)
  have h1 := offset_spacing B d h hB hd hh hh4 v w hv hw hvw
  have h2 := offset_spacing B d h hB hd hh hh4 w z hw hz hwz
  have hlow := (offset_upper_bounds B d h hB hd hh hh4 v hv).1
  have hhigh := (offset_upper_bounds B d h hB hd hh hh4 z hz).2
  have hL' := mul_le_mul_of_nonneg_left hL (show 0≤(B:ℝ) by linarith)
  have hU' := mul_le_mul_of_nonneg_left hU (show 0≤(B:ℝ) by linarith)
  have hBX : 1≤(B:ℝ)*X := by nlinarith [mul_nonneg (sub_nonneg.mpr hBr) (sub_nonneg.mpr hX)]
  nlinarith only [h1,h2,hlow,hhigh,hL',hU',hBX]

theorem positive_offset_card (B d h : ℤ) (hB : 0<B) (hd : 0<d) (hh : 0<h) (hh4 : h≤4)
    (X : ℝ) (hX : 1≤X) (S : Finset (ℤ×ℤ))
    (hS : ∀ v∈S, offsetSolution B d h v ∧ X≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*X) :
    S.card≤2 := by
  classical
  by_contra! hc
  obtain ⟨u,hu,v,hv,w,hw,huv,huw,hvw⟩ := Finset.two_lt_card.mp hc
  have H : ∀ a∈S,∀ b∈S,a≠b→a.1≠b.1 := by
    intro a ha b hb hne he
    exact hne (offset_injective_A B d h hd a b (hS a ha).1 (hS b hb).1 he)
  have hne1 := H u hu v hv huv
  have hne2 := H u hu w hw huw
  have hne3 := H v hv w hw hvw
  have hh' : ∀ a∈S,∀ b∈S,∀ c∈S,a.1<b.1→b.1<c.1→False := by
    intro a ha b hb c hc hab hbc
    exact positive_offset_no_three B d h hB hd hh hh4 X hX a b c (hS a ha).1 (hS b hb).1 (hS c hc).1
      (hS a ha).2.1 (hS c hc).2.2 hab hbc
  rcases lt_or_gt_of_ne hne1 with h1|h1
  · rcases lt_or_gt_of_ne hne2 with h2|h2
    · rcases lt_or_gt_of_ne hne3 with h3|h3
      · exact hh' u hu v hv w hw h1 h3
      · exact hh' u hu w hw v hv h2 h3
    · exact hh' w hw u hu v hv h2 h1
  · rcases lt_or_gt_of_ne hne3 with h3|h3
    · rcases lt_or_gt_of_ne hne2 with h2|h2
      · exact hh' v hv u hu w hw h1 h2
      · exact hh' v hv w hw u hu h3 h2
    · exact hh' w hw v hv u hu h3 h1

end Offset

end
end QuarticStrip

#print axioms QuarticStrip.spaced_finite_card
#print axioms QuarticStrip.reduced_ratio_injective
#print axioms QuarticStrip.reduced_ratio_spacing
#print axioms QuarticStrip.strip_ratio_radius
#print axioms QuarticStrip.strip_fixed_d_count
#print axioms QuarticStrip.inverse_sqrt_step
#print axioms QuarticStrip.inverse_sqrt_sum
#print axioms QuarticStrip.strip_total_coprime_count
#print axioms QuarticStrip.offset_norm
#print axioms QuarticStrip.offset_upper_bounds
#print axioms QuarticStrip.offset_injective_A
#print axioms QuarticStrip.offset_upper_monotone
#print axioms QuarticStrip.offset_trace
#print axioms QuarticStrip.half_integral_trace_gap
#print axioms QuarticStrip.offset_spacing
#print axioms QuarticStrip.positive_offset_no_three
#print axioms QuarticStrip.positive_offset_card
