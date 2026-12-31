import Mathlib.Tactic
open scoped BigOperators
namespace MahlerPell
noncomputable section

def solution (B d : ℤ) (v : ℤ×ℤ) : Prop :=
  0<v.1 ∧ 0<v.2 ∧ Odd v.1 ∧ v.1^2*B-4=d*v.2^2

def upper (B d : ℤ) (v : ℤ×ℤ) : ℝ :=
  ((B:ℝ)*(v.1:ℝ)+Real.sqrt ((B:ℝ)*(d:ℝ))*(v.2:ℝ))/2

def lower (B d : ℤ) (v : ℤ×ℤ) : ℝ :=
  ((B:ℝ)*(v.1:ℝ)-Real.sqrt ((B:ℝ)*(d:ℝ))*(v.2:ℝ))/2

theorem pell_odd (B d : ℤ) (hB : Odd B) (v : ℤ×ℤ) (hv : solution B d v) :
    Odd d ∧ Odd v.2 := by
  have hodd : Odd (v.1^2*B-4) := (hv.2.2.1.pow.mul hB).sub_even (by decide)
  rw [hv.2.2.2,Int.odd_mul,Int.odd_pow] at hodd
  exact ⟨hodd.1,hodd.2.resolve_right (by decide)⟩

theorem pell_norm (B d : ℤ) (hB : 0<B) (hd : 0<d) (v : ℤ×ℤ) (hv : solution B d v) :
    upper B d v*lower B d v=(B:ℝ) := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hs := Real.sq_sqrt (mul_nonneg hBr.le hdr.le)
  have he : (v.1:ℝ)^2*(B:ℝ)-4=(d:ℝ)*(v.2:ℝ)^2 := by exact_mod_cast hv.2.2.2
  unfold upper lower
  calc
    _ = ((B:ℝ)^2*(v.1:ℝ)^2-(Real.sqrt ((B:ℝ)*(d:ℝ)))^2*(v.2:ℝ)^2)/4 := by ring
    _ = _ := by rw [hs]; nlinarith [congrArg (fun x:ℝ=>(B:ℝ)*x) he]

theorem pell_positive (B d : ℤ) (hB : 0<B) (hd : 0<d) (v : ℤ×ℤ) (hv : solution B d v) :
    0<upper B d v ∧ 0<lower B d v := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hAr : 0<(v.1:ℝ) := by exact_mod_cast hv.1
  have hpr : 0<(v.2:ℝ) := by exact_mod_cast hv.2.1
  have hu : 0<upper B d v := by unfold upper; positivity
  have hn := pell_norm B d hB hd v hv
  have hl : 0<lower B d v := by
    by_contra! h
    have hnon := mul_nonpos_of_nonneg_of_nonpos hu.le h
    linarith
  exact ⟨hu,hl⟩

theorem pell_upper_bounds (B d : ℤ) (hB : 0<B) (hd : 0<d) (v : ℤ×ℤ) (hv : solution B d v) :
    (B:ℝ)*(v.1:ℝ)/2<upper B d v ∧ upper B d v<(B:ℝ)*(v.1:ℝ) := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hpr : 0<(v.2:ℝ) := by exact_mod_cast hv.2.1
  have hs : 0<Real.sqrt ((B:ℝ)*(d:ℝ)) := Real.sqrt_pos.2 (mul_pos hBr hdr)
  have hpos := mul_pos hs hpr
  have hl := (pell_positive B d hB hd v hv).2
  unfold upper lower at *
  constructor <;> linarith

theorem pell_p_unique (B d : ℤ) (hd : 0<d) (v w : ℤ×ℤ)
    (hv : solution B d v) (hw : solution B d w) (hA : v.1=w.1) : v=w := by
  have he1 := hv.2.2.2
  have he2 := hw.2.2.2
  rw [hA] at he1
  have hp : d*v.2^2=d*w.2^2 := he1.symm.trans he2
  have hp' : v.2^2=w.2^2 := mul_left_cancel₀ hd.ne' hp
  have hvp := hv.2.1
  have hwp := hw.2.1
  have he : v.2=w.2 := by
    nlinarith [sq_nonneg (v.2-w.2)]
  exact Prod.ext hA he

theorem pell_p_monotone (B d : ℤ) (hB : 0<B) (hd : 0<d) (v w : ℤ×ℤ)
    (hv : solution B d v) (hw : solution B d w) (hA : v.1<w.1) : v.2<w.2 := by
  have hsq : v.1^2<w.1^2 := by
    have hp := mul_pos (sub_pos.2 hA) (add_pos hv.1 hw.1)
    nlinarith
  have hBs := mul_lt_mul_of_pos_right hsq hB
  have he1 := hv.2.2.2
  have he2 := hw.2.2.2
  have hp : d*v.2^2<d*w.2^2 := by linarith
  by_contra! h
  have hq := mul_nonneg (sub_nonneg.mpr h) (add_nonneg hv.2.1.le hw.2.1.le)
  have hq' : w.2^2≤v.2^2 := by nlinarith
  exact (not_lt_of_ge (mul_le_mul_of_nonneg_left hq' hd.le)) hp

theorem pell_upper_monotone (B d : ℤ) (hB : 0<B) (hd : 0<d) (v w : ℤ×ℤ)
    (hv : solution B d v) (hw : solution B d w) (hA : v.1<w.1) :
    upper B d v<upper B d w := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hAr : (v.1:ℝ)<(w.1:ℝ) := by exact_mod_cast hA
  have hpr : (v.2:ℝ)<(w.2:ℝ) := by exact_mod_cast pell_p_monotone B d hB hd v w hv hw hA
  have hm1 := mul_lt_mul_of_pos_left hAr hBr
  have hm2 := mul_lt_mul_of_pos_left hpr (Real.sqrt_pos.2 (mul_pos hBr hdr))
  unfold upper
  linarith

theorem pell_trace_integral (B d : ℤ) (hB : Odd B) (v w : ℤ×ℤ)
    (hv : solution B d v) (hw : solution B d w) :
    ∃ T : ℤ, (T:ℝ)=((B:ℝ)*(v.1:ℝ)*(w.1:ℝ)-(d:ℝ)*(v.2:ℝ)*(w.2:ℝ))/2 := by
  obtain ⟨hd,hvp⟩ := pell_odd B d hB v hv
  obtain ⟨_,hwp⟩ := pell_odd B d hB w hw
  have h : Even (B*v.1*w.1-d*v.2*w.2) :=
    ((hB.mul hv.2.2.1).mul hw.2.2.1).sub_odd ((hd.mul hvp).mul hwp)
  obtain ⟨k,hk⟩ := h
  refine ⟨k,?_⟩
  have hr : (B:ℝ)*(v.1:ℝ)*(w.1:ℝ)-(d:ℝ)*(v.2:ℝ)*(w.2:ℝ)=(k:ℝ)+(k:ℝ) := by exact_mod_cast hk
  linarith

theorem pell_trace_ratio (B d : ℤ) (hB : 0<B) (hd : 0<d) (v w : ℤ×ℤ)
    (hv : solution B d v) (hw : solution B d w) :
    upper B d w/upper B d v+upper B d v/upper B d w=
      ((B:ℝ)*(v.1:ℝ)*(w.1:ℝ)-(d:ℝ)*(v.2:ℝ)*(w.2:ℝ))/2 := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hvp := (pell_positive B d hB hd v hv).1
  have hwp := (pell_positive B d hB hd w hw).1
  have hvn := pell_norm B d hB hd v hv
  have hwn := pell_norm B d hB hd w hw
  have hvl : lower B d v=(B:ℝ)/upper B d v := (eq_div_iff hvp.ne').2 (by rw [mul_comm]; exact hvn)
  have hwl : lower B d w=(B:ℝ)/upper B d w := (eq_div_iff hwp.ne').2 (by rw [mul_comm]; exact hwn)
  calc
    _ = (upper B d w*lower B d v+upper B d v*lower B d w)/(B:ℝ) := by
      rw [hvl,hwl]; field_simp
    _ = _ := by
      have hs := Real.sq_sqrt (mul_nonneg hBr.le hdr.le)
      have he : upper B d w*lower B d v+upper B d v*lower B d w=
          ((B:ℝ)^2*(v.1:ℝ)*(w.1:ℝ)-(Real.sqrt ((B:ℝ)*(d:ℝ)))^2*(v.2:ℝ)*(w.2:ℝ))/2 := by unfold upper lower; ring
      rw [he,hs]
      field_simp

theorem positive_integral_trace_gap (u : ℝ) (hu : 1<u) (h : ∃ T : ℤ,(T:ℝ)=u+1/u) :
    2<u := by
  obtain ⟨T,hT⟩ := h
  have hp : 0<u := by linarith
  have h2 : 2<u+1/u := by
    have hh : 0<(u-1)^2 := sq_pos_of_ne_zero (by linarith)
    have hq : 2-u<1/u := (lt_div_iff₀ hp).2 (by nlinarith)
    linarith
  have hTi : (2:ℤ)<T := by exact_mod_cast (show (2:ℝ)<(T:ℝ) by linarith)
  have h3 : (3:ℝ)≤(T:ℝ) := by exact_mod_cast (show (3:ℤ)≤T by omega)
  by_contra! hu2
  have hf : 1/u<1 := (div_lt_iff₀ hp).2 (by linarith)
  linarith

theorem pell_spacing (B d : ℤ) (hB : 0<B) (hd : 0<d) (hBo : Odd B)
    (v w : ℤ×ℤ) (hv : solution B d v) (hw : solution B d w) (hA : v.1<w.1) :
    2*upper B d v<upper B d w := by
  have hvp := (pell_positive B d hB hd v hv).1
  have hwp := (pell_positive B d hB hd w hw).1
  have hm := pell_upper_monotone B d hB hd v w hv hw hA
  have hu : 1<upper B d w/upper B d v := (lt_div_iff₀ hvp).2 (by simpa using hm)
  obtain ⟨T,hT⟩ := pell_trace_integral B d hBo v w hv hw
  have he := pell_trace_ratio B d hB hd v w hv hw
  have hrec : 1/(upper B d w/upper B d v)=upper B d v/upper B d w := by field_simp
  have htrace : ∃ T : ℤ,(T:ℝ)=upper B d w/upper B d v+1/(upper B d w/upper B d v) := ⟨T,by rw [hrec,he,hT]⟩
  exact (lt_div_iff₀ hvp).1 (positive_integral_trace_gap _ hu htrace)

theorem no_three_pell (B d : ℤ) (hB : 0<B) (hd : 0<d) (hBo : Odd B)
    (X : ℝ) (_hX : 0<X) (u v w : ℤ×ℤ)
    (hu : solution B d u) (hv : solution B d v) (hw : solution B d w)
    (h1 : X≤(u.1:ℝ)) (h2 : (w.1:ℝ)≤2*X) (huv : u.1<v.1) (hvw : v.1<w.1) : False := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have h12 := pell_spacing B d hB hd hBo u v hu hv huv
  have h23 := pell_spacing B d hB hd hBo v w hv hw hvw
  have hlow := (pell_upper_bounds B d hB hd u hu).1
  have hhigh := (pell_upper_bounds B d hB hd w hw).2
  have hBX := mul_le_mul_of_nonneg_left h1 hBr.le
  have hXB := mul_le_mul_of_nonneg_left h2 hBr.le
  linarith

theorem pell_box_card (B d : ℤ) (hB : 0<B) (hd : 0<d) (hBo : Odd B)
    (X : ℝ) (hX : 0<X) (S : Finset (ℤ×ℤ))
    (hS : ∀ v∈S, solution B d v ∧ X≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*X) : S.card≤2 := by
  classical
  by_contra! h
  obtain ⟨u,hu,v,hv,w,hw,huv,huw,hvw⟩ := Finset.two_lt_card.mp h
  have H : ∀ a∈S,∀ b∈S, a≠b→a.1≠b.1 := by
    intro a ha b hb hne he
    exact hne (pell_p_unique B d hd a b (hS a ha).1 (hS b hb).1 he)
  have hne1 := H u hu v hv huv
  have hne2 := H u hu w hw huw
  have hne3 := H v hv w hw hvw
  have hh : ∀ a∈S,∀ b∈S,∀ c∈S,a.1<b.1→b.1<c.1→False := by
    intro a ha b hb c hc hab hbc
    exact no_three_pell B d hB hd hBo X hX a b c (hS a ha).1 (hS b hb).1 (hS c hc).1
      (hS a ha).2.1 (hS c hc).2.2 hab hbc
  rcases lt_or_gt_of_ne hne1 with h1|h1
  · rcases lt_or_gt_of_ne hne2 with h2|h2
    · rcases lt_or_gt_of_ne hne3 with h3|h3
      · exact hh u hu v hv w hw h1 h3
      · exact hh u hu w hw v hv h2 h3
    · exact hh w hw u hu v hv h2 h1
  · rcases lt_or_gt_of_ne hne3 with h3|h3
    · rcases lt_or_gt_of_ne hne2 with h2|h2
      · exact hh v hv u hu w hw h1 h2
      · exact hh v hv w hw u hu h3 h2
    · exact hh w hw v hv u hu h3 h1

theorem pell_fiber_bound (S : Finset ((ℤ×ℤ)×(ℤ×ℤ))) (T U : Finset ℤ)
    (X : ℝ) (hX : 0<X)
    (hS : ∀ z∈S, z.1.1∈T ∧ z.1.2∈U ∧ 0<z.1.1 ∧ 0<z.1.2 ∧ Odd z.1.1 ∧
      solution z.1.1 z.1.2 z.2 ∧ X≤(z.2.1:ℝ) ∧ (z.2.1:ℝ)≤2*X) :
    S.card≤2*T.card*U.card := by
  classical
  have hmaps : ∀ z∈S,z.1∈T×ˢU := fun z hz=>Finset.mem_product.2 ⟨(hS z hz).1,(hS z hz).2.1⟩
  have hcard := Finset.card_le_mul_card_image_of_maps_to hmaps 2 (fun bd hbd=>by
    let F := S.filter (fun z=>z.1=bd)
    let V := F.image Prod.snd
    have hinj : Set.InjOn (Prod.snd : ((ℤ×ℤ)×(ℤ×ℤ))→ℤ×ℤ) (↑F : Set ((ℤ×ℤ)×(ℤ×ℤ))) := by
      intro x hx y hy hxy
      exact Prod.ext ((Finset.mem_filter.1 hx).2.trans (Finset.mem_filter.1 hy).2.symm) hxy
    have hfc : V.card=F.card := Finset.card_image_iff.2 hinj
    by_cases hem : F.Nonempty
    · obtain ⟨z,hz⟩ := hem
      have hzS := (Finset.mem_filter.1 hz).1
      have hzbd := (Finset.mem_filter.1 hz).2
      have hB : 0<bd.1 := by rw [← hzbd]; exact (hS z hzS).2.2.1
      have hd : 0<bd.2 := by rw [← hzbd]; exact (hS z hzS).2.2.2.1
      have ho : Odd bd.1 := by rw [← hzbd]; exact (hS z hzS).2.2.2.2.1
      have hV : ∀ v∈V, solution bd.1 bd.2 v ∧ X≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*X := by
        intro v hv
        obtain ⟨z,hz,rfl⟩ := Finset.mem_image.1 hv
        obtain ⟨hzS,hzbd⟩ := Finset.mem_filter.1 hz
        rw [← hzbd]
        exact (hS z hzS).2.2.2.2.2
      have hh := pell_box_card bd.1 bd.2 hB hd ho X hX V hV
      exact hfc ▸ hh
    · have he : F=∅ := Finset.not_nonempty_iff_eq_empty.1 hem
      change F.card≤2
      simp [he])
  rw [Finset.card_product] at hcard
  simpa only [mul_assoc] using hcard

theorem large_divisor_d_bound (X Y P : ℝ) (hX : 0<X) (_hY : 0<Y) (hP : 0<P)
    (B d : ℤ) (v : ℤ×ℤ) (hB : 0<B) (hd : 0<d) (hv : solution B d v)
    (hBa : (B:ℝ)≤2*Y) (hAa : (v.1:ℝ)≤2*X) (hp : P≤(v.2:ℝ)) :
    (d:ℝ)≤8*X^2*Y/P^2 := by
  have hBr : 0<(B:ℝ) := by exact_mod_cast hB
  have hdr : 0<(d:ℝ) := by exact_mod_cast hd
  have hAr : 0<(v.1:ℝ) := by exact_mod_cast hv.1
  have hpr : 0<(v.2:ℝ) := by exact_mod_cast hv.2.1
  have he : (v.1:ℝ)^2*(B:ℝ)-4=(d:ℝ)*(v.2:ℝ)^2 := by exact_mod_cast hv.2.2.2
  have hAsq : (v.1:ℝ)^2≤(2*X)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hAa) (show 0≤2*X+(v.1:ℝ) by positivity)]
  have hpsq : P^2≤(v.2:ℝ)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hp) (show 0≤(v.2:ℝ)+P by positivity)]
  have hprod := mul_le_mul hAsq hBa hBr.le (sq_nonneg (2*X))
  have hdiv := mul_le_mul_of_nonneg_left hpsq hdr.le
  apply (le_div_iff₀ (sq_pos_of_pos hP)).2
  nlinarith only [he,hprod,hdiv]

theorem large_divisor_box_card (S : Finset ((ℤ×ℤ)×(ℤ×ℤ))) (X Y P : ℝ)
    (hX : 0<X) (hY : 0<Y) (hP : 0<P)
    (hS : ∀ z∈S, 0<z.1.1 ∧ 0<z.1.2 ∧ Odd z.1.1 ∧ solution z.1.1 z.1.2 z.2 ∧
      Y≤(z.1.1:ℝ) ∧ (z.1.1:ℝ)≤2*Y ∧ X≤(z.2.1:ℝ) ∧ (z.2.1:ℝ)≤2*X ∧ P≤(z.2.2:ℝ)) :
    S.card≤2*(Finset.Icc (⌈Y⌉:ℤ) ⌊2*Y⌋).card *
      (Finset.Icc (1:ℤ) ⌊8*X^2*Y/P^2⌋).card := by
  apply pell_fiber_bound S _ _ X hX
  intro z hz
  obtain ⟨hB,hd,ho,hv,hY1,hY2,hX1,hX2,hp⟩ := hS z hz
  refine ⟨Finset.mem_Icc.2 ⟨Int.ceil_le.2 hY1,Int.le_floor.2 hY2⟩,
    Finset.mem_Icc.2 ⟨by omega,Int.le_floor.2 (large_divisor_d_bound X Y P hX hY hP z.1.1 z.1.2 z.2 hB hd hv hY2 hX2 hp)⟩,
    hB,hd,ho,hv,hX1,hX2⟩

theorem integer_interval_card_bound (a b : ℝ) (hab : a≤b+1) :
    ((Finset.Icc (⌈a⌉:ℤ) ⌊b⌋).card:ℝ)≤b-a+1 := by
  by_cases h : (⌈a⌉:ℤ)≤⌊b⌋+1
  · have hh := Int.card_Icc_of_le (⌈a⌉:ℤ) ⌊b⌋ h
    have hr : ((Finset.Icc (⌈a⌉:ℤ) ⌊b⌋).card:ℝ)=(⌊b⌋:ℤ)+1-(⌈a⌉:ℤ) := by exact_mod_cast hh
    rw [hr]
    linarith [Int.floor_le b,Int.le_ceil a]
  · have he : (Finset.Icc (⌈a⌉:ℤ) ⌊b⌋)=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.2
      intro x hx
      obtain ⟨hx1,hx2⟩ := Finset.mem_Icc.1 hx
      omega
    rw [he,Finset.card_empty]
    push_cast
    linarith

theorem large_divisor_real_count (S : Finset ((ℤ×ℤ)×(ℤ×ℤ))) (X Y P : ℝ)
    (hX : 0<X) (hY : 1≤Y) (hP : 0<P)
    (hS : ∀ z∈S, 0<z.1.1 ∧ 0<z.1.2 ∧ Odd z.1.1 ∧ solution z.1.1 z.1.2 z.2 ∧
      Y≤(z.1.1:ℝ) ∧ (z.1.1:ℝ)≤2*Y ∧ X≤(z.2.1:ℝ) ∧ (z.2.1:ℝ)≤2*X ∧ P≤(z.2.2:ℝ)) :
    (S.card:ℝ)≤32*X^2*Y^2/P^2 := by
  have hYp : 0<Y := by linarith
  have h := large_divisor_box_card S X Y P hX hYp hP hS
  have hr : (S.card:ℝ)≤2*((Finset.Icc (⌈Y⌉:ℤ) ⌊2*Y⌋).card:ℝ)*
      ((Finset.Icc (1:ℤ) ⌊8*X^2*Y/P^2⌋).card:ℝ) := by exact_mod_cast h
  have hB := integer_interval_card_bound Y (2*Y) (by linarith)
  have hD := integer_interval_card_bound 1 (8*X^2*Y/P^2) (by
    have hh : 0≤8*X^2*Y/P^2 := by positivity
    linarith)
  have hBc : ((Finset.Icc (⌈Y⌉:ℤ) ⌊2*Y⌋).card:ℝ)≤2*Y := by linarith
  have hDc : ((Finset.Icc (1:ℤ) ⌊8*X^2*Y/P^2⌋).card:ℝ)≤8*X^2*Y/P^2 := by simpa using hD
  have hm := mul_le_mul hBc hDc (Nat.cast_nonneg _) (show 0≤2*Y by positivity)
  calc
    _ ≤ _ := hr
    _ ≤ 2*((2*Y)*(8*X^2*Y/P^2)) := by linarith only [hm]
    _ = _ := by ring

theorem large_square_divisor_pairs (S : Finset (ℤ×ℤ)) (X Y P : ℝ)
    (hX : 0<X) (hY : 1≤Y) (hP : 0<P)
    (hS : ∀ z∈S, 0<z.2 ∧ 0<z.1 ∧ Odd z.2 ∧ Odd z.1 ∧
      Y≤(z.2:ℝ) ∧ (z.2:ℝ)≤2*Y ∧ X≤(z.1:ℝ) ∧ (z.1:ℝ)≤2*X ∧
      ∃ d p : ℤ,0<d ∧ 0<p ∧ P≤(p:ℝ) ∧ z.1^2*z.2-4=d*p^2) :
    (S.card:ℝ)≤32*X^2*Y^2/P^2 := by
  classical
  let T := {z : ℤ×ℤ // z∈S}
  have hspec : ∀ z : T, ∃ d p : ℤ,0<d ∧ 0<p ∧ P≤(p:ℝ) ∧ z.val.1^2*z.val.2-4=d*p^2 :=
    fun z=>(hS z.val z.property).2.2.2.2.2.2.2.2
  choose d p hp using hspec
  let f : T→((ℤ×ℤ)×(ℤ×ℤ)) := fun z=>((z.val.2,d z),(z.val.1,p z))
  have hinj : Function.Injective f := by
    intro z w he
    apply Subtype.ext
    exact Prod.ext (congrArg (fun t:((ℤ×ℤ)×(ℤ×ℤ))=>t.2.1) he) (congrArg (fun t:((ℤ×ℤ)×(ℤ×ℤ))=>t.1.1) he)
  let V := S.attach.image f
  have hV : V.card=S.card := by
    rw [Finset.card_image_of_injective _ hinj,Finset.card_attach]
  have hVS : ∀ z∈V, 0<z.1.1 ∧ 0<z.1.2 ∧ Odd z.1.1 ∧ solution z.1.1 z.1.2 z.2 ∧
      Y≤(z.1.1:ℝ) ∧ (z.1.1:ℝ)≤2*Y ∧ X≤(z.2.1:ℝ) ∧ (z.2.1:ℝ)≤2*X ∧ P≤(z.2.2:ℝ) := by
    intro z hz
    obtain ⟨w,hw,rfl⟩ := Finset.mem_image.1 hz
    obtain ⟨hB,hA,hoB,hoA,hY1,hY2,hX1,hX2,he⟩ := hS w.val w.property
    obtain ⟨hd,hp0,hpP,hEq⟩ := hp w
    exact ⟨hB,hd,hoB,⟨hA,hp0,hoA,hEq⟩,hY1,hY2,hX1,hX2,hpP⟩
  have hcount := large_divisor_real_count V X Y P hX hY hP hVS
  rwa [hV] at hcount

section LocalSieve
variable {R : Type*} [CommRing R] [Nontrivial R]

def badLocal (c : R) (z : R×R) : Prop := z.2=0 ∨ z.1^2*z.2=c

instance badLocal_decidable [DecidableEq R] (c : R) : DecidablePred (badLocal c) :=
  fun z=>by unfold badLocal; infer_instance

def unitLocal (c : R) (u : Rˣ) : R×R :=
  (u,c*(↑(u⁻¹):R)^2)

omit [Nontrivial R] in
theorem unitLocal_eq (c : R) (u : Rˣ) :
    (unitLocal c u).1^2*(unitLocal c u).2=c := by
  unfold unitLocal
  calc
    _ = c*((↑u:R)*(↑(u⁻¹):R))^2 := by ring
    _ = c := by rw [Units.mul_inv]; simp

omit [Nontrivial R] in
theorem local_unit_of_solution (c a b : R) (hc : IsUnit c) (h : a^2*b=c) :
    IsUnit a ∧ IsUnit b := by
  have hu : IsUnit (a*a*b) := by rw [← pow_two,h]; exact hc
  exact ⟨(IsUnit.mul_iff.1 (IsUnit.mul_iff.1 hu).1).1,(IsUnit.mul_iff.1 hu).2⟩

omit [Nontrivial R] in
theorem local_unit_solution_unique (c a b : R) (hc : IsUnit c) (h : a^2*b=c) :
    ∃ u : Rˣ, unitLocal c u=(a,b) := by
  let hu := (local_unit_of_solution c a b hc h).1
  let u := hu.unit
  have he : (↑u:R)=a := hu.unit_spec
  have hmul : a*(↑u⁻¹:R)=1 := by rw [← he]; exact Units.mul_inv u
  refine ⟨u,Prod.ext he ?_⟩
  change c*(↑u⁻¹:R)^2=b
  calc
    _ = a^2*b*(↑u⁻¹:R)^2 := by rw [h]
    _ = (a*(↑u⁻¹:R))^2*b := by ring
    _ = _ := by rw [hmul]; simp

def badLocalEquiv (c : R) (hc : IsUnit c) : R ⊕ Rˣ ≃ {z : R×R // badLocal c z} :=
  Equiv.ofBijective
    (fun s=>match s with
      | Sum.inl a=>⟨(a,0),Or.inl rfl⟩
      | Sum.inr u=>⟨unitLocal c u,Or.inr (unitLocal_eq c u)⟩)
    (by
      constructor
      · intro a b h
        cases a with
        | inl x =>
          cases b with
          | inl y =>
            have he := congrArg (fun z : {z : R×R // badLocal c z}=>z.val.1) h
            exact congrArg Sum.inl he
          | inr u =>
            have he : (x,0)=unitLocal c u := congrArg Subtype.val h
            have hh := unitLocal_eq c u
            rw [← he] at hh
            simp at hh
            exact (hc.ne_zero hh.symm).elim
        | inr u =>
          cases b with
          | inl x =>
            have he : unitLocal c u=(x,0) := congrArg Subtype.val h
            have hh := unitLocal_eq c u
            rw [he] at hh
            simp at hh
            exact (hc.ne_zero hh.symm).elim
          | inr v =>
            have he : (↑u:R)=(↑v:R) := congrArg (fun z : {z : R×R // badLocal c z}=>z.val.1) h
            exact congrArg Sum.inr (Units.val_injective he)
      · intro z
        rcases z.property with h | h
        · refine ⟨Sum.inl z.val.1,Subtype.ext ?_⟩
          exact Prod.ext rfl h.symm
        · obtain ⟨u,hu⟩ := local_unit_solution_unique c z.val.1 z.val.2 hc h
          exact ⟨Sum.inr u,Subtype.ext hu⟩)

theorem bad_local_card [Fintype R] [Fintype Rˣ] (c : R) (hc : IsUnit c)
    [DecidablePred (badLocal c)] :
    Fintype.card {z : R×R // badLocal c z}=Fintype.card R+Fintype.card Rˣ := by
  rw [← Fintype.card_congr (badLocalEquiv c hc),Fintype.card_sum]

theorem local_good_card [Fintype R] [Fintype Rˣ] (c : R) (hc : IsUnit c)
    [DecidablePred (badLocal c)] :
    Fintype.card {z : R×R // ¬badLocal c z}=Fintype.card R^2-(Fintype.card R+Fintype.card Rˣ) := by
  rw [Fintype.card_subtype_compl,bad_local_card c hc,Fintype.card_prod,pow_two]

end LocalSieve

theorem prime_square_good_count (p : ℕ) (hp : Nat.Prime p) (hp2 : 3≤p) :
    letI : NeZero (p^2) := ⟨pow_ne_zero _ hp.ne_zero⟩
    Fintype.card {z : ZMod (p^2)×ZMod (p^2) // ¬badLocal (4:ZMod (p^2)) z}=
      p^4-(2*p^2-p) := by
  classical
  letI : NeZero (p^2) := ⟨pow_ne_zero _ hp.ne_zero⟩
  letI : Fact (1<p^2) := ⟨Nat.one_lt_pow (by decide) hp.one_lt⟩
  have hcop : Nat.Coprime 4 p := by
    rw [Nat.coprime_comm,hp.coprime_iff_not_dvd]
    intro h
    have h' : p∣2*2 := by simpa using h
    rcases hp.dvd_mul.1 h' with h2|h2 <;> have hh := Nat.le_of_dvd (by decide : 0<2) h2 <;> omega
  have hc : IsUnit (4:ZMod (p^2)) := (ZMod.isUnit_iff_coprime 4 (p^2)).2 (hcop.pow_right 2)
  rw [local_good_card _ hc,ZMod.card,ZMod.card_units_eq_totient,Nat.totient_prime_pow hp (by decide)]
  have hp1 : 1≤p := by omega
  have he : p-1+1=p := by omega
  have hmul : p*(p-1)+p=p*p := by
    calc
      _ = p*((p-1)+1) := by ring
      _ = _ := by rw [he]
  simp only [show 2-1=1 by decide,pow_one]
  have hsum : p^2+p*(p-1)=2*p^2-p := by simp only [pow_two,two_mul]; omega
  rw [hsum]
  congr 1
  ring

theorem square_dvd_cancel_prime (p x y : ℤ) (hp : Prime p) (hn : ¬p∣x)
    (h : p^2∣x*y) : p^2∣y := by
  obtain ⟨k,hk⟩ := h
  have hdiv : p∣x*y := ⟨p*k,by rw [hk]; ring⟩
  obtain ⟨t,ht⟩ := (hp.dvd_or_dvd hdiv).resolve_left hn
  rw [ht] at hk
  have hcan : p*(x*t)=p*(p*k) := by nlinarith only [hk]
  have hct := mul_left_cancel₀ hp.ne_zero hcan
  have hpd : p∣x*t := ⟨k,hct⟩
  obtain ⟨s,hs⟩ := (hp.dvd_or_dvd hpd).resolve_left hn
  exact ⟨s,by rw [ht,hs]; ring⟩

theorem square_root_sign_mod_prime_square (p x y : ℤ) (hp : Prime p)
    (hp2 : ¬p∣(2:ℤ)) (hpx : ¬p∣x) (h : p^2∣x^2-y^2) :
    p^2∣x-y ∨ p^2∣x+y := by
  have hprod : p^2∣(x-y)*(x+y) := by
    rw [show (x-y)*(x+y)=x^2-y^2 by ring]
    exact h
  by_cases h1 : p∣x-y
  · have h2 : ¬p∣x+y := by
      intro h2
      have hsum := dvd_add h1 h2
      have hh : p∣2*x := by simpa only [show x-y+(x+y)=2*x by ring] using hsum
      exact ((hp.dvd_or_dvd hh).resolve_left hp2 |> hpx)
    left
    apply square_dvd_cancel_prime p (x+y) (x-y) hp h2
    rwa [mul_comm]
  · exact Or.inr (square_dvd_cancel_prime p (x-y) (x+y) hp h1 hprod)

theorem quadratic_sieve_two_signs (p B x y : ℤ) (hp : Prime p) (hp2 : ¬p∣(2:ℤ))
    (hx : p^2∣x^2*B-4) (hy : p^2∣y^2*B-4) :
    p^2∣x-y ∨ p^2∣x+y := by
  have h4 : ¬p∣(4:ℤ) := by
    intro h
    have h' : p∣2*2 := by norm_num at *; exact h
    rcases hp.dvd_or_dvd h' with h2|h2 <;> exact hp2 h2
  have hx0 : p∣x^2*B-4 := (show p∣p^2 from ⟨p,by ring⟩).trans hx
  have hpxB : ¬p∣x^2*B := by
    intro h
    exact h4 (by convert dvd_sub h hx0 using 1; ring)
  have hpx : ¬p∣x := by
    intro h
    obtain ⟨k,hk⟩ := h
    exact hpxB ⟨p*k^2*B,by rw [hk]; ring⟩
  have hpB : ¬p∣B := by
    intro h
    obtain ⟨k,hk⟩ := h
    exact hpxB ⟨x^2*k,by rw [hk]; ring⟩
  have hh : p^2∣B*(x^2-y^2) := by
    convert dvd_sub hx hy using 1
    ring
  exact square_root_sign_mod_prime_square p x y hp hp2 hpx (square_dvd_cancel_prime p B _ hp hpB hh)

theorem odd_prime_quadratic_two_signs (p : ℕ) (hp : Nat.Prime p) (hp2 : 3≤p)
    (B x y : ℤ) (hx : (p:ℤ)^2∣x^2*B-4) (hy : (p:ℤ)^2∣y^2*B-4) :
    (p:ℤ)^2∣x-y ∨ (p:ℤ)^2∣x+y := by
  have hpi : Prime (p:ℤ) := Int.prime_iff_natAbs_prime.2 (by simpa using hp)
  have hpni : ¬(p:ℤ)∣(2:ℤ) := by
    intro h
    have hh : p∣2 := Int.natCast_dvd_natCast.1 h
    have hl := Nat.le_of_dvd (by decide : 0<2) hh
    omega
  exact quadratic_sieve_two_signs (p:ℤ) B x y hpi hpni hx hy

theorem quadratic_sieve_root_card (p : ℕ) (hp : Nat.Prime p) (hp2 : 3≤p) (B : ℤ)
    (S : Finset ℤ) (hS : ∀ x∈S,0≤x ∧ x<(p:ℤ)^2 ∧ (p:ℤ)^2∣x^2*B-4) :
    S.card≤2 := by
  classical
  by_cases he : S.Nonempty
  · obtain ⟨a,ha⟩ := he
    have hpz : 0<(p:ℤ) := by exact_mod_cast hp.pos
    have hn : 0<(p:ℤ)^2 := sq_pos_of_pos hpz
    have hs : S⊆{a,(p:ℤ)^2-a} := by
      intro b hb
      obtain ⟨ha0,ha1,ha2⟩ := hS a ha
      obtain ⟨hb0,hb1,hb2⟩ := hS b hb
      rcases odd_prime_quadratic_two_signs p hp hp2 B a b ha2 hb2 with h|h
      · have hab : a-b=0 := Int.eq_zero_of_abs_lt_dvd h (abs_lt.2 ⟨by linarith,by linarith⟩)
        have hab' : b=a := by linarith
        simp [hab']
      · obtain ⟨k,hk⟩ := h
        have hk0 : 0≤k := by
          by_contra! h
          have hh := mul_neg_of_pos_of_neg hn h
          linarith
        have hk1 : k≤1 := by
          by_contra! h
          have hh := mul_le_mul_of_nonneg_left (show 2≤k by omega) hn.le
          linarith
        rcases show k=0 ∨ k=1 by omega with h | h
        · rw [h,mul_zero] at hk
          have hab : b=a := by linarith
          simp [hab]
        · rw [h,mul_one] at hk
          have hab : b=(p:ℤ)^2-a := by linarith
          simp [hab]
    exact (Finset.card_le_card hs).trans Finset.card_le_two
  · simp [Finset.not_nonempty_iff_eq_empty.1 he]

end
end MahlerPell

#print axioms MahlerPell.pell_odd
#print axioms MahlerPell.pell_norm
#print axioms MahlerPell.pell_positive
#print axioms MahlerPell.pell_upper_bounds
#print axioms MahlerPell.pell_p_unique
#print axioms MahlerPell.pell_p_monotone
#print axioms MahlerPell.pell_upper_monotone
#print axioms MahlerPell.pell_trace_integral
#print axioms MahlerPell.pell_trace_ratio
#print axioms MahlerPell.positive_integral_trace_gap
#print axioms MahlerPell.pell_spacing
#print axioms MahlerPell.no_three_pell
#print axioms MahlerPell.pell_box_card
#print axioms MahlerPell.pell_fiber_bound
#print axioms MahlerPell.large_divisor_d_bound
#print axioms MahlerPell.large_divisor_box_card
#print axioms MahlerPell.integer_interval_card_bound
#print axioms MahlerPell.large_divisor_real_count
#print axioms MahlerPell.large_square_divisor_pairs
#print axioms MahlerPell.unitLocal_eq
#print axioms MahlerPell.local_unit_of_solution
#print axioms MahlerPell.local_unit_solution_unique
#print axioms MahlerPell.bad_local_card
#print axioms MahlerPell.local_good_card
#print axioms MahlerPell.prime_square_good_count
#print axioms MahlerPell.square_dvd_cancel_prime
#print axioms MahlerPell.square_root_sign_mod_prime_square
#print axioms MahlerPell.quadratic_sieve_two_signs
#print axioms MahlerPell.odd_prime_quadratic_two_signs
#print axioms MahlerPell.quadratic_sieve_root_card
