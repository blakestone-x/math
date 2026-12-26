import EJMContinuousOdd
import EJMEven
import EJMCyclic
open scoped BigOperators
namespace EJMContinuousEven
open EJMFinite EJMPhysical EJMRadius EJMPolygon EJMEven EJMCyclic EJMContinuousPolygon EJMContinuousOdd
noncomputable section
set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

def evenPathState (h : ℕ) (t : ℝ) (u : ℕ→ℂ) (q : Q (2*h)→ℂ) : Amp (2*h) := fun z =>
  if weight z<h then ((Real.sqrt (1+t):ℝ):ℂ)*u (weight z)
  else if weight z=h then q z
  else Complex.I*alt (h-1) (2*h-weight z)*((Real.sqrt (1-t):ℝ):ℂ)*u (2*h-weight z)

theorem evenPath_mass (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (hu : unitPhases u) (hq : tieCondition h q) (z : Q (2*h)) :
    mass (evenPathState h t u q) z = if weight z<h then 1+t else if weight z=h then 1 else 1-t := by
  have hsplus : (((Real.sqrt (1+t):ℝ):ℂ))^2=1+(t:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  have hsminus : (((Real.sqrt (1-t):ℝ):ℂ))^2=1-(t:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  unfold mass evenPathState
  by_cases hz : weight z<h
  · rw [if_pos hz,if_pos hz,map_mul,Complex.conj_ofReal]
    calc
      _ = ((((Real.sqrt (1+t):ℝ):ℂ))^2*((starRingEnd ℂ) (u (weight z))*u (weight z))).re := by congr 1; ring
      _ = _ := by rw [hsplus,hu,mul_one]; simp
  · rw [if_neg hz,if_neg hz]
    by_cases he : weight z=h
    · rw [if_pos he,if_pos he,(hq z he).1]
      simp
    · rw [if_neg he,if_neg he]
      simp only [map_mul,Complex.conj_I,alt_conj,Complex.conj_ofReal]
      calc
        _ = ((-Complex.I*Complex.I)*(alt (h-1) (2*h-weight z)*alt (h-1) (2*h-weight z))*
          (((Real.sqrt (1-t):ℝ):ℂ))^2*((starRingEnd ℂ) (u (2*h-weight z))*u (2*h-weight z))).re := by congr 1; ring
        _ = _ := by rw [neg_mul,Complex.I_mul_I,neg_neg,alt_sq,hsminus,hu,one_mul,mul_one]; simp

theorem evenPath_pair (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (hu : unitPhases u) (hq : tieCondition h q) :
    PairCondition (evenPathState h t u q) := by
  intro z
  have hw := weight_complement z
  have hp : 2*h-weight (z+allOnes (2*h))=weight z := by omega
  by_cases hz : weight z<h
  · have hc : ¬weight (z+allOnes (2*h))<h := by omega
    have hne : weight (z+allOnes (2*h))≠h := by omega
    constructor
    · rw [evenPath_mass h t ht0 ht1 u q hu hq,evenPath_mass h t ht0 ht1 u q hu hq,if_pos hz,if_neg hc,if_neg hne]
      ring
    · simp only [evenPathState,hz,if_pos,hc,if_neg,if_false,hne,hp,map_mul,Complex.conj_ofReal]
      have he : (((Real.sqrt (1+t):ℝ):ℂ)*(starRingEnd ℂ) (u (weight z))*
        (Complex.I*alt (h-1) (weight z)*((Real.sqrt (1-t):ℝ):ℂ)*u (weight z))) =
        Complex.I*alt (h-1) (weight z)*((Real.sqrt (1+t):ℝ):ℂ)*((Real.sqrt (1-t):ℝ):ℂ) := by
        calc
          _ = (Complex.I*alt (h-1) (weight z)*((Real.sqrt (1+t):ℝ):ℂ)*((Real.sqrt (1-t):ℝ):ℂ))*
            ((starRingEnd ℂ) (u (weight z))*u (weight z)) := by ring
          _ = _ := by rw [hu,mul_one]
      rw [he]
      have ha : ∀ w, (alt (h-1) w).im=0 := fun w => Complex.conj_eq_iff_im.mp (alt_conj (h-1) w)
      simp [Complex.mul_re,Complex.mul_im,ha]
  · by_cases he : weight z=h
    · have hc : weight (z+allOnes (2*h))=h := by omega
      norm_num [evenPath_mass h t ht0 ht1 u q hu hq,hz,he,hc,evenPathState,(hq z he).2]
    · have hc : weight (z+allOnes (2*h))<h := by omega
      have hp' : 2*h-weight z=weight (z+allOnes (2*h)) := by omega
      constructor
      · rw [evenPath_mass h t ht0 ht1 u q hu hq,evenPath_mass h t ht0 ht1 u q hu hq,if_neg hz,if_neg he,if_pos hc]
        ring
      · simp only [evenPathState,hz,if_neg,if_false,he,hc,if_pos,hp',map_mul,Complex.conj_ofReal,Complex.conj_I,alt_conj]
        have he' : (-Complex.I*alt (h-1) (weight (z+allOnes (2*h)))*((Real.sqrt (1-t):ℝ):ℂ)*
          (starRingEnd ℂ) (u (weight (z+allOnes (2*h)))))*
          (((Real.sqrt (1+t):ℝ):ℂ)*u (weight (z+allOnes (2*h)))) =
          -Complex.I*alt (h-1) (weight (z+allOnes (2*h)))*((Real.sqrt (1-t):ℝ):ℂ)*((Real.sqrt (1+t):ℝ):ℂ) := by
          calc
            _ = (-Complex.I*alt (h-1) (weight (z+allOnes (2*h)))*((Real.sqrt (1-t):ℝ):ℂ)*((Real.sqrt (1+t):ℝ):ℂ))*
              ((starRingEnd ℂ) (u (weight (z+allOnes (2*h))))*u (weight (z+allOnes (2*h)))) := by ring
            _ = _ := by rw [hu,mul_one]
        rw [he']
        have ha : ∀ w, (alt (h-1) w).im=0 := fun w => Complex.conj_eq_iff_im.mp (alt_conj (h-1) w)
        simp [Complex.mul_re,Complex.mul_im,ha]

theorem evenPath_Z (h : ℕ) (hh : 1≤h) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (hu : unitPhases u) (hq : tieCondition h q) (j : Fin (2*h)) :
    (inner (evenPathState h t u q) (Z (unit j) (evenPathState h t u q))).re=t*coeff h := by
  have he : ∀ z : Q (2*h), mass (evenPathState h t u q) z=t*mass (evenState h u q) z+(1-t) := by
    intro z
    rw [evenPath_mass h t ht0 ht1 u q hu hq,evenState_mass h u q hu hq]
    split
    · ring
    · split <;> ring
  rw [Z_mean]
  simp_rw [he,mul_add]
  rw [Finset.sum_add_distrib]
  have hzero : ∑ z : Q (2*h),(char (unit j) z:ℝ)*(1-t)=0 := by
    rw [← Finset.sum_mul]
    have hh := char_sum_of_ne_zero (unit j) (unit_nonzero j)
    have hh' : ∑ z : Q (2*h),(char (unit j) z:ℝ)=0 := by exact_mod_cast hh
    rw [hh',zero_mul]
  rw [hzero,add_zero]
  have hh : ∑ z : Q (2*h),(char (unit j) z:ℝ)*(t*mass (evenState h u q) z) =
      t*(∑ z : Q (2*h),(char (unit j) z:ℝ)*mass (evenState h u q) z) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro z hz
    ring
  rw [hh,mul_div_assoc,← Z_mean,Z_even_exact h ‹1≤h› u q hu hq]

theorem continuous_evenPathState {α : Type*} [TopologicalSpace α] (h : ℕ) (t : α→ℝ)
    (u : ℕ→α→ℂ) (q : Q (2*h)→ℂ) (ht : Continuous t) (hu : ∀ k,Continuous (u k)) (z : Q (2*h)) :
    Continuous (fun a => evenPathState h (t a) (fun k => u k a) q z) := by
  unfold evenPathState
  split
  · exact (Complex.continuous_ofReal.comp (continuous_const.add ht).sqrt).mul (hu _)
  · split
    · exact continuous_const
    · exact (continuous_const.mul (Complex.continuous_ofReal.comp (continuous_const.sub ht).sqrt)).mul (hu _)

theorem even_flipEdge_weight (h : ℕ) (j : Fin (2*h)) (z : Q (2*h)) (hz : z j=0) :
    weight (flipEdge j z)=2*h-1-weight z := by
  have hh := weight_complement (z+unit j)
  rw [weight_flip_other z j hz] at hh
  unfold flipEdge
  omega

def evenEdge (h : ℕ) (t : ℝ) (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (j : Fin (2*h)) (z : Q (2*h)) : ℂ :=
  (starRingEnd ℂ) (evenPathState h t u q z)*evenPathState h t u q (z+unit j)

theorem even_edge_pair_low (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (j : Fin (2*h)) (z : Q (2*h)) (hz : z j=0) (hw : weight z<h-1) :
    evenEdge h t u q j z+evenEdge h t u q j (flipEdge j z)=
      ((1+t:ℝ):ℂ)*(starRingEnd ℂ) (u (weight z))*u (weight z+1)-
        ((1-t:ℝ):ℂ)*(starRingEnd ℂ) (u (weight z+1))*u (weight z) := by
  have h1 : weight z<h := by omega
  have h2 : weight (z+unit j)<h := by rw [weight_flip_other z j hz]; omega
  have h3 : ¬weight (flipEdge j z)<h := by rw [even_flipEdge_weight h j z hz]; omega
  have h4 : ¬weight (flipEdge j z+unit j)<h := by rw [weight_flip_other _ _ (by rw [flipEdge_bit,hz]),even_flipEdge_weight h j z hz]; omega
  have h3' : weight (flipEdge j z)≠h := by rw [even_flipEdge_weight h j z hz]; omega
  have h4' : weight (flipEdge j z+unit j)≠h := by rw [weight_flip_other _ _ (by rw [flipEdge_bit,hz]),even_flipEdge_weight h j z hz]; omega
  have he3 : 2*h-weight (flipEdge j z)=weight z+1 := by rw [even_flipEdge_weight h j z hz]; omega
  have he4 : 2*h-weight (flipEdge j z+unit j)=weight z := by rw [weight_flip_other _ _ (by rw [flipEdge_bit,hz]),even_flipEdge_weight h j z hz]; omega
  have hsplus : (((Real.sqrt (1+t):ℝ):ℂ))^2=1+(t:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  have hsminus : (((Real.sqrt (1-t):ℝ):ℂ))^2=1-(t:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  unfold evenEdge evenPathState
  simp only [h1,h2,h3,h4,h3',h4',if_pos,if_neg,if_false,he3,he4,weight_flip_other z j hz,show weight z+1<h by omega,
    map_mul,Complex.conj_ofReal,Complex.conj_I,alt_conj]
  have halt : alt (h-1) (weight z+1)*alt (h-1) (weight z)=-1 := by
    rw [alt_next (h-1) (weight z) hw,mul_neg,alt_sq]
  calc
    _ = (((Real.sqrt (1+t):ℝ):ℂ))^2*(starRingEnd ℂ) (u (weight z))*u (weight z+1)+
      (-Complex.I*Complex.I)*(alt (h-1) (weight z+1)*alt (h-1) (weight z))*
        (((Real.sqrt (1-t):ℝ):ℂ))^2*(starRingEnd ℂ) (u (weight z+1))*u (weight z) := by ring
    _ = _ := by rw [hsplus,hsminus,neg_mul,Complex.I_mul_I,neg_neg,one_mul,halt,neg_one_mul]; push_cast; ring

theorem even_edge_pair_boundary (h : ℕ) (hh : 1≤h) (t : ℝ) (u : ℕ→ℂ) (q : Q (2*h)→ℂ)
    (j : Fin (2*h)) (z : Q (2*h)) (hz : z j=0) (hw : weight z=h-1) :
    evenEdge h t u q j z+evenEdge h t u q j (flipEdge j z)=
      ((Real.sqrt (1+t):ℝ):ℂ)*(starRingEnd ℂ) (u (h-1))*q (z+unit j)+
      Complex.I*((Real.sqrt (1-t):ℝ):ℂ)*u (h-1)*(starRingEnd ℂ) (q (flipEdge j z)) := by
  have h1 : weight z<h := by omega
  have h2 : weight (z+unit j)=h := by rw [weight_flip_other z j hz,hw]; omega
  have h3 : weight (flipEdge j z)=h := by rw [even_flipEdge_weight h j z hz]; omega
  have h4 : weight (flipEdge j z+unit j)=h+1 := by rw [weight_flip_other _ _ (by rw [flipEdge_bit,hz]),h3]
  have hn : ¬weight (flipEdge j z+unit j)<h := by omega
  have hn' : weight (flipEdge j z+unit j)≠h := by omega
  have he4 : 2*h-weight (flipEdge j z+unit j)=h-1 := by omega
  unfold evenEdge evenPathState
  simp only [h1,hw,h2,h3,lt_self_iff_false,if_false,if_pos,if_neg,hn,hn',he4,alt_center,mul_one,map_mul,Complex.conj_ofReal]
  have hlt : h-1<h := by omega
  simp only [hlt,if_pos,map_mul,Complex.conj_ofReal]
  ring

theorem even_edge_reindex (h : ℕ) (hh : 1≤h) (j : Fin (2*h)) (F : Q (2*h)→ℂ) :
    ∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ h≤weight z),F z =
      ∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z<h),F (flipEdge j z) := by
  apply Finset.sum_bij' (fun z _ => flipEdge j z) (fun z _ => flipEdge j z)
  · intro z hz
    have hh := (Finset.mem_filter.mp hz).2
    simp [flipEdge_bit,hh.1,even_flipEdge_weight h j z hh.1]
    omega
  · intro z hz
    have hh := (Finset.mem_filter.mp hz).2
    simp [flipEdge_bit,hh.1,even_flipEdge_weight h j z hh.1]
    omega
  · intro z hz
    exact flipEdge_self j z
  · intro z hz
    exact flipEdge_self j z
  · intro z hz
    rw [flipEdge_self]

theorem boundary_zero_reindex (h : ℕ) (hh : 1≤h) (j : Fin (2*h)) (q : Q (2*h)→ℂ) :
    ∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z=h-1),q (flipEdge j z) =
      ∑ y ∈ Finset.univ.filter (fun y : Q (2*h) => weight y=h ∧ y j=0),q y := by
  apply Finset.sum_bij' (fun z _ => flipEdge j z) (fun y _ => flipEdge j y)
  · intro z hz
    have hp := (Finset.mem_filter.mp hz).2
    simp [flipEdge_bit,hp.1,even_flipEdge_weight h j z hp.1,hp.2,show 2*h-1-(h-1)=h by omega]
  · intro y hy
    have hp := (Finset.mem_filter.mp hy).2
    simp [flipEdge_bit,hp.2,even_flipEdge_weight h j y hp.2,hp.1,show 2*h-1-h=h-1 by omega]
  · intro z hz
    exact flipEdge_self j z
  · intro y hy
    exact flipEdge_self j y
  · intro z hz
    rfl

theorem tieBalanced_zero_bit (h : ℕ) (hh : 1≤h) (q : Q (2*h)→ℂ) (T : ℂ)
    (hb : tieBalanced h q T) (j : Fin (2*h)) :
    ∑ y ∈ Finset.univ.filter (fun y : Q (2*h) => weight y=h ∧ y j=0),q y=T := by
  let S : Finset (Q (2*h)) := Finset.univ.filter (fun y => weight y=h)
  have htotal : (h:ℂ)*(∑ y ∈ S,q y)=(2*h:ℂ)*T := by
    have hsum : (∑ i : Fin (2*h),∑ y ∈ S,(if y i=1 then q y else 0))=(2*h:ℂ)*T := by
      simp_rw [← Finset.sum_filter]
      have he : ∀ i : Fin (2*h), (∑ y ∈ S.filter (fun y => y i=1),q y)=T := by
        intro i
        simpa [S,Finset.filter_filter] using hb i
      simp_rw [he]
      simp [nsmul_eq_mul]
    rw [Finset.sum_comm] at hsum
    have he : ∀ y ∈ S, (∑ i : Fin (2*h), if y i=1 then q y else 0)=(h:ℂ)*q y := by
      intro y hy
      rw [← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]
      change ((ones y).card:ℂ)*q y=_
      rw [← weight_card,(Finset.mem_filter.mp hy).2]
    rw [Finset.sum_congr rfl he,← Finset.mul_sum] at hsum
    exact hsum
  have hn : (h:ℂ)≠0 := by exact_mod_cast (show h≠0 by omega)
  have ht : ∑ y ∈ S,q y=2*T := mul_left_cancel₀ hn (by rw [htotal]; ring)
  have hsplit := Finset.sum_filter_add_sum_filter_not S (fun y => y j=1) q
  have h0 : ∀ y : Q (2*h), ¬y j=1 ↔ y j=0 := by
    intro y
    have h : ∀ x : ZMod 2,x=0 ∨ x=1 := by decide +kernel
    exact ⟨fun hh => (h _).resolve_right hh,fun he hh => zero_ne_one (he.symm.trans hh)⟩
  simp only [h0,ht] at hsplit
  have h1 : (∑ y ∈ S.filter (fun y => y j=1),q y)=T := by simpa [S,Finset.filter_filter] using hb j
  rw [h1] at hsplit
  have he : (∑ y ∈ S.filter (fun y => y j=0),q y)=T := by linear_combination hsplit
  simpa [S,Finset.filter_filter] using he

theorem evenPath_XY (h : ℕ) (hh : 1≤h) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (q : Q (2*h)→ℂ) (T : ℂ) (hb : tieBalanced h q T) (j : Fin (2*h)) :
    inner (evenPathState h t u q) (physical j Axis.X (evenPathState h t u q))+
      Complex.I*inner (evenPathState h t u q) (physical j Axis.Y (evenPathState h t u q)) =
    (2*(∑ w ∈ Finset.range (h-1),(Nat.choose (2*h-1) w:ℂ)*
      (((1+t:ℝ):ℂ)*(starRingEnd ℂ) (u w)*u (w+1)-((1-t:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1))*u w))+
      2*(((Real.sqrt (1+t):ℝ):ℂ)*(starRingEnd ℂ) (u (h-1))*T+
      Complex.I*((Real.sqrt (1-t):ℝ):ℂ)*u (h-1)*(starRingEnd ℂ) T))/(2^(2*h):ℂ) := by
  rw [XY_sum,card_cube]
  push_cast
  congr 1
  simp_rw [show ∀ z : Q (2*h),2*(starRingEnd ℂ) (evenPathState h t u q z)*evenPathState h t u q (z+unit j)=
      2*evenEdge h t u q j z by intro z; unfold evenEdge; ring]
  rw [← Finset.sum_filter,← Finset.mul_sum]
  let S : Finset (Q (2*h)) := Finset.univ.filter (fun z => z j=0)
  let F := evenEdge h t u q j
  have hs := Finset.sum_filter_add_sum_filter_not S (fun z => weight z<h) F
  have hr : (∑ z ∈ S.filter (fun z => ¬weight z<h),F z)=
      ∑ z ∈ S.filter (fun z => weight z<h),F (flipEdge j z) := by
    simpa [S,Finset.filter_filter] using even_edge_reindex h hh j F
  rw [hr,← Finset.sum_add_distrib] at hs
  change 2*(∑ z ∈ S,F z)=_
  rw [← hs]
  have hsplit := Finset.sum_filter_add_sum_filter_not (S.filter (fun z => weight z<h))
    (fun z => weight z<h-1) (fun z => F z+F (flipEdge j z))
  have h1 : (fun z : Q (2*h) => (z j=0 ∧ weight z<h) ∧ weight z<h-1)=
      fun z => z j=0 ∧ weight z<h-1 := by
    funext z; apply propext
    constructor
    · rintro ⟨⟨hz,_⟩,hw⟩; exact ⟨hz,hw⟩
    · rintro ⟨hz,hw⟩; exact ⟨⟨hz,by omega⟩,hw⟩
  have h2 : (fun z : Q (2*h) => (z j=0 ∧ weight z<h) ∧ ¬weight z<h-1)=
      fun z => z j=0 ∧ weight z=h-1 := by
    funext z; apply propext
    constructor
    · rintro ⟨⟨hz,h1⟩,h2⟩; exact ⟨hz,by omega⟩
    · rintro ⟨hz,hw⟩; exact ⟨⟨hz,by omega⟩,by omega⟩
  simp only [S,Finset.filter_filter,h1,h2] at hsplit
  change 2*(∑ z ∈ S.filter (fun z => weight z<h),(F z+F (flipEdge j z)))=_
  simp only [S,Finset.filter_filter]
  rw [← hsplit]
  have hlow : (∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z<h-1),
      (F z+F (flipEdge j z))) =
      ∑ w ∈ Finset.range (h-1),(Nat.choose (2*h-1) w:ℂ)*
      (((1+t:ℝ):ℂ)*(starRingEnd ℂ) (u w)*u (w+1)-((1-t:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1))*u w) := by
    let A : ℕ→ℂ := fun w => ((1+t:ℝ):ℂ)*(starRingEnd ℂ) (u w)*u (w+1)-((1-t:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1))*u w
    have he : (∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z<h-1), (F z+F (flipEdge j z))) =
        ∑ z ∈ S.filter (fun z => weight z<h-1),A (weight z) := by
      simp only [S,Finset.filter_filter]
      apply Finset.sum_congr rfl
      intro z hz
      have hp := (Finset.mem_filter.mp hz).2
      exact even_edge_pair_low h t ht0 ht1 u q j z hp.1 hp.2
    rw [he]
    have hf := Finset.sum_fiberwise_eq_sum_filter S (Finset.range (h-1)) weight (fun z => A (weight z))
    simp only [Finset.mem_range] at hf
    rw [← hf]
    apply Finset.sum_congr rfl
    intro w hw
    have hp : (∑ z ∈ S.filter (fun z => weight z=w),A (weight z)) =
        ∑ z ∈ S.filter (fun z => weight z=w),A w := by
      apply Finset.sum_congr rfl
      intro z hz
      rw [(Finset.mem_filter.mp hz).2]
    rw [hp,Finset.sum_const,nsmul_eq_mul]
    simp only [S,Finset.filter_filter,card_zero_weight]
    rfl
  have hboundary : (∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z=h-1), (F z+F (flipEdge j z))) =
      ((Real.sqrt (1+t):ℝ):ℂ)*(starRingEnd ℂ) (u (h-1))*T+
      Complex.I*((Real.sqrt (1-t):ℝ):ℂ)*u (h-1)*(starRingEnd ℂ) T := by
    have he : (∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z=h-1), (F z+F (flipEdge j z))) =
        ∑ z ∈ Finset.univ.filter (fun z : Q (2*h) => z j=0 ∧ weight z=h-1),
        (((Real.sqrt (1+t):ℝ):ℂ)*(starRingEnd ℂ) (u (h-1))*q (z+unit j)+
        Complex.I*((Real.sqrt (1-t):ℝ):ℂ)*u (h-1)*(starRingEnd ℂ) (q (flipEdge j z))) := by
      apply Finset.sum_congr rfl
      intro z hz
      have hp := (Finset.mem_filter.mp hz).2
      exact even_edge_pair_boundary h hh t u q j z hp.1 hp.2
    rw [he,Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,← map_sum,tie_edge_sum h hh q j,
      boundary_zero_reindex h hh j q,hb j,tieBalanced_zero_bit h hh q T hb j]
  rw [hlow,hboundary,mul_add]
  push_cast
  simp only [mul_assoc]

theorem coeff_8 : coeff 8=6435/32768 := by norm_num [coeff,central,Nat.choose]

theorem even_lower_simple (h : ℕ) (hh : 4≤h) :
    coeff h*(1+4*(h-1:ℝ)/(h+1))≤1 := by
  by_cases h4 : h=4
  · subst h; rw [coeff_4]; norm_num
  · by_cases h5 : h=5
    · subst h; rw [EJMEven.coeff_5]; norm_num
    · by_cases h6 : h=6
      · subst h; rw [EJMEven.coeff_6]; norm_num
      · by_cases h7 : h=7
        · subst h; rw [EJMEven.coeff_7]; norm_num
        · have hc := coeff_antitone 8 h (by omega)
          rw [coeff_8] at hc
          have hfrac : 4*(h-1:ℝ)/(h+1)≤4 := (div_le_iff₀ (by positivity)).mpr (by nlinarith)
          have hp := coeff_nonneg h
          calc
            _ ≤ coeff h*5 := mul_le_mul_of_nonneg_left (by linarith) hp
            _ ≤ 1 := by linarith

def evenTarget (h : ℕ) (a : Param) : ℂ :=
  ((central h/4:ℝ):ℂ)*(1+Complex.I*(par a:ℂ))

theorem evenTarget_norm_bounds (h : ℕ) (a : Param) :
    central h/4≤‖evenTarget h a‖ ∧ ‖evenTarget h a‖≤Real.sqrt 2*central h/4 := by
  have ha0 : 0≤par a := a.property.1
  have ha1 : par a≤1 := a.property.2
  have he : ‖(1+Complex.I*(par a:ℂ))‖=Real.sqrt (1+(par a)^2) := by
    rw [Complex.norm_def,Complex.normSq_apply]
    congr 1
    simp [Complex.mul_re,Complex.mul_im]
    ring
  have hc := central_pos h
  unfold evenTarget
  rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (by positivity),he]
  have hlow : 1≤Real.sqrt (1+(par a)^2) := by
    have hh : Real.sqrt 1≤Real.sqrt (1+(par a)^2) := Real.sqrt_le_sqrt (by nlinarith)
    simpa using hh
  have hhigh : Real.sqrt (1+(par a)^2)≤Real.sqrt 2 := Real.sqrt_le_sqrt (by nlinarith)
  exact ⟨by nlinarith,by nlinarith⟩

theorem evenTarget_continuous (h : ℕ) : Continuous (evenTarget h) := by
  unfold evenTarget
  exact continuous_const.mul (continuous_const.add (continuous_const.mul (Complex.continuous_ofReal.comp continuous_subtype_val)))

theorem evenTarget_polygon_bounds (h : ℕ) (hh : 4≤h) (a : Param) :
    2*maxLen (evenLengths h) (h-1)-sumLen (evenLengths h) (h-1)≤‖evenTarget h a‖ ∧
      ‖evenTarget h a‖≤sumLen (evenLengths h) (h-1) := by
  have hn := evenTarget_norm_bounds h a
  have hmax := even_precentral_bound h (by omega)
  rw [even_precentral_ratio h (by omega)] at hmax
  have hs := even_length_sum h (by omega)
  have hu := even_coeff_upper h hh
  have hl := even_lower_simple h hh
  let M : ℝ := 2^(2*h)
  have hM : 0<M := by dsimp [M]; positivity
  have hu' : Real.sqrt 2*central h≤M-2*central h := by
    unfold coeff at hu
    change Real.sqrt 2*(central h/M)≤1-2*(central h/M) at hu
    have hm := mul_le_mul_of_nonneg_right hu hM.le
    field_simp at hm
    nlinarith
  have hl' : central h*(1+4*(h-1:ℝ)/(h+1))≤M := by
    unfold coeff at hl
    change central h/M*(1+4*(h-1:ℝ)/(h+1))≤1 at hl
    rw [div_mul_eq_mul_div] at hl
    simpa using (div_le_iff₀ hM).mp hl
  dsimp [M] at hl' hu'
  have he : central h*(1+4*(h-1:ℝ)/(h+1)) =
       central h+8*(central h*(h-1:ℝ)/(2*(h+1))) := by field_simp; ring
  rw [he] at hl'
  exact ⟨by linarith [hn.1],by linarith [hn.2]⟩

theorem continuous_even_phase_path (h : ℕ) (hh : 4≤h) :
    ∃ u : ℕ→Param→ℂ, (∀ k,Continuous (u k)) ∧
      (∀ a, unitPhases (fun k => u k a)) ∧
      ∀ a, ∑ w ∈ Finset.range (h-1),(Nat.choose (2*h-1) w:ℂ)*(starRingEnd ℂ) (u w a)*u (w+1) a=evenTarget h a := by
  let L : ℕ→ℝ := fun k => if k<h-1 then evenLengths h k else 1
  have hL : ∀ k,0<L k := by
    intro k
    unfold L
    by_cases hk : k<h-1
    · rw [if_pos hk]
      unfold evenLengths
      exact_mod_cast Nat.choose_pos (by omega : k≤2*h-1)
    · simp [hk]
  have hmax : maxLen L (h-1)=maxLen (evenLengths h) (h-1) := maxLen_congr _ _ _ (by intro k hk; simp [L,hk])
  have hsum : sumLen L (h-1)=sumLen (evenLengths h) (h-1) := by
    unfold sumLen
    apply Finset.sum_congr rfl
    intro k hk
    simp [L,Finset.mem_range.mp hk]
  have hnz : ∀ a,evenTarget h a≠0 := by
    intro a he
    have hn := (evenTarget_norm_bounds h a).1
    rw [he,norm_zero] at hn
    linarith [central_pos h]
  have hb := evenTarget_polygon_bounds h hh
  obtain ⟨q,hqc,hqn,hqs⟩ := continuous_polygon L (h-1) (by omega) hL (evenTarget h)
    (evenTarget_continuous h) hnz (fun a => by rw [hmax,hsum]; exact (hb a).1)
    (fun a => by rw [hsum]; exact (hb a).2)
  let d : ℕ→Param→ℂ := fun k a => evenIncrements h (fun i => q i a) k
  have hdu : ∀ a,unitPhases (fun k => d k a) := by
    intro a
    exact evenIncrements_unit h (fun i => q i a) (fun k hk => by simpa [L,hk] using hqn k hk a)
  have hdc : ∀ k,Continuous (d k) := by
    intro k
    unfold d evenIncrements
    by_cases hk : k<h-1
    · simp only [hk,if_pos]
      exact (hqc k).div_const _
    · simp only [hk,if_false]
      exact continuous_const
  let u : ℕ→Param→ℂ := fun k a => phaseSeq (fun i => d i a) k
  refine ⟨u,?_,fun a => phaseSeq_unit _ (hdu a),?_⟩
  · intro k
    unfold u phaseSeq
    exact continuous_finset_prod _ (fun i _ => hdc i)
  · intro a
    rw [← hqs a]
    apply Finset.sum_congr rfl
    intro w hw
    change (Nat.choose (2*h-1) w:ℂ)*(starRingEnd ℂ) (phaseSeq (fun i => d i a) w)*phaseSeq (fun i => d i a) (w+1)=_
    rw [mul_assoc,phaseSeq_increment _ (hdu a)]
    have hk := Finset.mem_range.mp hw
    have hn : (evenLengths h w:ℂ)≠0 := by
      unfold evenLengths
      exact_mod_cast (Nat.choose_pos (by omega : w≤2*h-1)).ne'
    change (Nat.choose (2*h-1) w:ℂ)*evenIncrements h (fun i => q i a) w=q w a
    simp only [evenIncrements,if_pos hk]
    have he : (Nat.choose (2*h-1) w:ℂ)=(evenLengths h w:ℂ) := by unfold evenLengths; push_cast; rfl
    rw [he]
    field_simp

theorem even_XY_path_target (h : ℕ) (hh : 1≤h) (a : Param) (u : ℕ→ℂ) (q : Q (2*h)→ℂ)
    (hb : tieBalanced h q 0)
    (hs : ∑ w ∈ Finset.range (h-1),(Nat.choose (2*h-1) w:ℂ)*(starRingEnd ℂ) (u w)*u (w+1)=evenTarget h a)
    (j : Fin (2*h)) :
    inner (evenPathState h (par a) u q) (physical j Axis.X (evenPathState h (par a) u q))+
      Complex.I*inner (evenPathState h (par a) u q) (physical j Axis.Y (evenPathState h (par a) u q)) =
      ((par a*coeff h:ℝ):ℂ)*(1+Complex.I) := by
  rw [evenPath_XY h hh (par a) a.property.1 a.property.2 u q 0 hb]
  have hc : ∑ w ∈ Finset.range (h-1),(Nat.choose (2*h-1) w:ℂ)*(starRingEnd ℂ) (u (w+1))*u w =
      (starRingEnd ℂ) (evenTarget h a) := by
    rw [← hs,map_sum]
    apply Finset.sum_congr rfl
    intro w hw
    rw [map_mul,map_mul,map_natCast,Complex.conj_conj]
    ring
  have hp : (∑ w ∈ Finset.range (h-1),(Nat.choose (2*h-1) w:ℂ)*
      (((1+par a:ℝ):ℂ)*(starRingEnd ℂ) (u w)*u (w+1)-((1-par a:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1))*u w)) =
      ((1+par a:ℝ):ℂ)*(evenTarget h a)-((1-par a:ℝ):ℂ)*(starRingEnd ℂ) (evenTarget h a) := by
    rw [← hc,← hs,Finset.mul_sum,Finset.mul_sum,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro w hw
    ring
  rw [hp]
  unfold evenTarget coeff central
  simp only [map_mul,map_add,map_one,Complex.conj_I,Complex.conj_ofReal,map_zero,mul_zero,add_zero]
  push_cast
  ring

theorem even_continuous_radius_large (h : ℕ) (hh : 4≤h) :
    ∃ f : Param→Amp (2*h), (∀ z,Continuous (fun a => f a z)) ∧
      ∀ a, Flat (f a) ∧ ∀ j : Fin (2*h), ∀ axis : Axis,
        (inner (U (by omega) (f a)) (physical j axis (U (by omega) (f a)))).re=par a*coeff h := by
  let m := 2*h-1
  have hm : m+1=2*h := by dsimp [m]; omega
  letI : NeZero m := ⟨by dsimp [m]; omega⟩
  have hc : 2*m≤Nat.choose m h := enough_reps h (by omega)
  have hgeneric := generic_zero_tie m h hm hc
  rw [hm] at hgeneric
  obtain ⟨q,hq,hb⟩ := hgeneric
  obtain ⟨u,huc,hu,hp⟩ := continuous_even_phase_path h hh
  let g : Param→Amp (2*h) := fun a => evenPathState h (par a) (fun k => u k a) q
  let f : Param→Amp (2*h) := fun a => Udag (by omega) (g a)
  refine ⟨f,?_,?_⟩
  · intro z
    apply continuous_Udag (by omega) g
    intro y
    exact continuous_evenPathState h par u q continuous_subtype_val huc y
  · intro a
    have h0 : 0≤par a := a.property.1
    have h1 : par a≤1 := a.property.2
    refine ⟨pair_flat_inverse (by omega) _ (evenPath_pair h (par a) h0 h1 _ q (hu a) hq),?_⟩
    intro j axis
    have he : U (by omega : 2≤2*h) (f a)=g a := U_Udag _ _
    rw [he]
    have hz : (inner (g a) (physical j Axis.Z (g a))).re=par a*coeff h :=
      evenPath_Z h (by omega) (par a) h0 h1 _ q (hu a) hq j
    have hxy := even_XY_path_target h (by omega) a (fun k => u k a) q hb (hp a) j
    have hx0 := X_mean_real (g a) j
    have hy0 := Y_mean_real (g a) j
    have hx := congrArg Complex.re hxy
    have hy := congrArg Complex.im hxy
    simp only [Complex.add_re,Complex.mul_re,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_sub,
      Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,zero_add,sub_zero,mul_one] at hx
    simp only [Complex.add_im,Complex.mul_im,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_add,
      Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,mul_one] at hy
    change (inner (g a) (physical j Axis.X (g a))).re+(-(inner (g a) (physical j Axis.Y (g a))).im)=_ at hx
    change (inner (g a) (physical j Axis.X (g a))).im+(inner (g a) (physical j Axis.Y (g a))).re=_ at hy
    rw [hy0,neg_zero,add_zero] at hx
    rw [hx0,zero_add] at hy
    cases axis
    · exact hx
    · exact hz
    · exact hy

def last6Phase (a : Param) : ℂ :=
  (-((Real.sqrt (1-par a):ℝ):ℂ)-Complex.I*((Real.sqrt (1+par a):ℝ):ℂ))/((Real.sqrt 2:ℝ):ℂ)

theorem last6Phase_unit (a : Param) : (starRingEnd ℂ) (last6Phase a)*last6Phase a=1 := by
  have h0 : 0≤par a := a.property.1
  have h1 : par a≤1 := a.property.2
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  have hp : (((Real.sqrt (1+par a):ℝ):ℂ))^2=1+(par a:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  have hm : (((Real.sqrt (1-par a):ℝ):ℂ))^2=1-(par a:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  have hn : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hs; norm_num at hs
  unfold last6Phase
  simp only [map_div₀,map_sub,map_neg,map_mul,Complex.conj_I,Complex.conj_ofReal]
  field_simp
  linear_combination hm+hp-hs-((Real.sqrt (1+par a):ℝ):ℂ)^2*Complex.I_sq

theorem last6Phase_continuous : Continuous last6Phase := by
  have ht : Continuous par := continuous_subtype_val
  have hc : Continuous (fun a : Param => ((Real.sqrt (1+par a):ℝ):ℂ)) := Complex.continuous_ofReal.comp ((continuous_const.add ht).sqrt)
  have hd : Continuous (fun a : Param => ((Real.sqrt (1-par a):ℝ):ℂ)) := Complex.continuous_ofReal.comp ((continuous_const.sub ht).sqrt)
  unfold last6Phase
  exact (hd.neg.sub (continuous_const.mul hc)).div_const _

theorem last6_boundary (a : Param) :
    ((Real.sqrt (1+par a):ℝ):ℂ)*(starRingEnd ℂ) (last6Phase a)*(5*((Real.sqrt 2:ℝ):ℂ))+
    Complex.I*((Real.sqrt (1-par a):ℝ):ℂ)*last6Phase a*(starRingEnd ℂ) (5*((Real.sqrt 2:ℝ):ℂ)) =
      10*Complex.I*(par a:ℂ) := by
  have h0 : 0≤par a := a.property.1
  have h1 : par a≤1 := a.property.2
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  have hp : (((Real.sqrt (1+par a):ℝ):ℂ))^2=1+(par a:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  have hm : (((Real.sqrt (1-par a):ℝ):ℂ))^2=1-(par a:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  have hn : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hs; norm_num at hs
  unfold last6Phase
  simp only [map_div₀,map_sub,map_neg,map_mul,Complex.conj_I,Complex.conj_ofReal,map_ofNat]
  field_simp
  linear_combination 5*Complex.I*(hp-hm)-5*((Real.sqrt (1+par a):ℝ):ℂ)*((Real.sqrt (1-par a):ℝ):ℂ)*Complex.I_sq

theorem six_continuous_phase_path :
    ∃ u : ℕ→Param→ℂ, (∀ k,Continuous (u k)) ∧
      (∀ a,unitPhases (fun k => u k a)) ∧ (∀ a,u 2 a=last6Phase a) ∧
      (∀ a,(∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*(starRingEnd ℂ) (u w a)*u (w+1) a)=5) := by
  obtain ⟨x,y,hx,hy,hxy⟩ := two_vectors (5:ℂ) 1 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  let d0 := x
  let d1 := y/5
  have hd0 : (starRingEnd ℂ) d0*d0=1 := unit_of_norm hx
  have hd1 : (starRingEnd ℂ) d1*d1=1 := by apply unit_of_norm; simp [d1,norm_div,hy]
  let u2 := last6Phase
  let u1 : Param→ℂ := fun a => u2 a*(starRingEnd ℂ) d1
  let u0 : Param→ℂ := fun a => u1 a*(starRingEnd ℂ) d0
  let u : ℕ→Param→ℂ := fun k => if k=0 then u0 else if k=1 then u1 else if k=2 then u2 else fun _ => 1
  have hu2 : ∀ a,(starRingEnd ℂ) (u2 a)*u2 a=1 := last6Phase_unit
  have hu1 : ∀ a,(starRingEnd ℂ) (u1 a)*u1 a=1 := by
    intro a
    change (starRingEnd ℂ) (u2 a*(starRingEnd ℂ) d1)*_ = _
    simp only [map_mul,Complex.conj_conj]
    calc
      _ = ((starRingEnd ℂ) (u2 a)*u2 a)*((starRingEnd ℂ) d1*d1) := by ring
      _ = _ := by rw [hu2,hd1,one_mul]
  have hu0 : ∀ a,(starRingEnd ℂ) (u0 a)*u0 a=1 := by
    intro a
    change (starRingEnd ℂ) (u1 a*(starRingEnd ℂ) d0)*_ = _
    simp only [map_mul,Complex.conj_conj]
    calc
      _ = ((starRingEnd ℂ) (u1 a)*u1 a)*((starRingEnd ℂ) d0*d0) := by ring
      _ = _ := by rw [hu1,hd0,one_mul]
  have huc2 : Continuous u2 := last6Phase_continuous
  have huc1 : Continuous u1 := huc2.mul continuous_const
  have huc0 : Continuous u0 := huc1.mul continuous_const
  refine ⟨u,?_,?_,fun a => rfl,?_⟩
  · intro k
    unfold u
    split
    · exact huc0
    · split
      · exact huc1
      · split <;> first | exact huc2 | exact continuous_const
  · intro a k
    change (starRingEnd ℂ) (u k a)*u k a=1
    unfold u
    split
    · exact hu0 a
    · split
      · exact hu1 a
      · split
        · exact hu2 a
        · simp
  · intro a
    have hinc0 : (starRingEnd ℂ) (u 0 a)*u 1 a=d0 := by
      change (starRingEnd ℂ) (u1 a*(starRingEnd ℂ) d0)*u1 a=_
      simp only [map_mul,Complex.conj_conj]
      calc
        _ = d0*((starRingEnd ℂ) (u1 a)*u1 a) := by ring
        _ = _ := by rw [hu1,mul_one]
    have hinc1 : (starRingEnd ℂ) (u 1 a)*u 2 a=d1 := by
      change (starRingEnd ℂ) (u2 a*(starRingEnd ℂ) d1)*u2 a=_
      simp only [map_mul,Complex.conj_conj]
      calc
        _ = d1*((starRingEnd ℂ) (u2 a)*u2 a) := by ring
        _ = _ := by rw [hu2,mul_one]
    rw [Finset.sum_range_succ,Finset.sum_range_succ,Finset.sum_range_zero]
    norm_num
    rw [hinc0,mul_assoc,hinc1]
    dsimp [d0,d1]
    linear_combination hxy

theorem six_continuous_radius :
    ∃ f : Param→Amp 6, (∀ z,Continuous (fun a => f a z)) ∧
      ∀ a, Flat (f a) ∧ ∀ j : Fin 6, ∀ axis : Axis,
        (inner (U (by decide) (f a)) (physical j axis (U (by decide) (f a)))).re=par a*coeff 3 := by
  obtain ⟨u,huc,hu,hulast,hp⟩ := six_continuous_phase_path
  let g : Param→Amp 6 := fun a => evenPathState 3 (par a) (fun k => u k a) q6
  let f : Param→Amp 6 := fun a => Udag (by decide) (g a)
  refine ⟨f,?_,?_⟩
  · intro z
    apply continuous_Udag (by decide) g
    intro y
    exact continuous_evenPathState 3 par u q6 continuous_subtype_val huc y
  · intro a
    have h0 : 0≤par a := a.property.1
    have h1 : par a≤1 := a.property.2
    refine ⟨pair_flat_inverse (by decide) _ (evenPath_pair 3 (par a) h0 h1 _ q6 (hu a) q6_condition),?_⟩
    intro j axis
    have he : U (by decide : 2≤6) (f a)=g a := U_Udag _ _
    rw [he]
    have hz : (inner (g a) (physical j Axis.Z (g a))).re=par a*coeff 3 :=
      evenPath_Z 3 (by decide) (par a) h0 h1 _ q6 (hu a) q6_condition j
    have hxy : inner (g a) (physical j Axis.X (g a))+
      Complex.I*inner (g a) (physical j Axis.Y (g a))=((par a*coeff 3:ℝ):ℂ)*(1+Complex.I) := by
      dsimp [g]
      rw [evenPath_XY 3 (by decide) (par a) h0 h1 _ q6 _ q6_balanced j]
      have hs := hp a
      have hc : ∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*(starRingEnd ℂ) (u (w+1) a)*u w a=5 := by
        calc
          _ = (starRingEnd ℂ) (∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*(starRingEnd ℂ) (u w a)*u (w+1) a) := by
            rw [map_sum]
            apply Finset.sum_congr rfl
            intro w hw
            rw [map_mul,map_mul,map_natCast,Complex.conj_conj]
            ring
          _ = _ := by rw [hs]; exact map_natCast (starRingEnd ℂ) 5
      have hlow : (∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*
          (((1+par a:ℝ):ℂ)*(starRingEnd ℂ) (u w a)*u (w+1) a-((1-par a:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1) a)*u w a)) =
          10*(par a:ℂ) := by
        have he : (∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*
          (((1+par a:ℝ):ℂ)*(starRingEnd ℂ) (u w a)*u (w+1) a-((1-par a:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1) a)*u w a)) =
          ((1+par a:ℝ):ℂ)*(∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*(starRingEnd ℂ) (u w a)*u (w+1) a)-
          ((1-par a:ℝ):ℂ)*(∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*(starRingEnd ℂ) (u (w+1) a)*u w a) := by
          rw [Finset.mul_sum,Finset.mul_sum,← Finset.sum_sub_distrib]
          apply Finset.sum_congr rfl
          intro w hw
          ring
        rw [he,hs,hc]
        push_cast
        ring
      change (2*(∑ w ∈ Finset.range 2,(Nat.choose 5 w:ℂ)*
          (((1+par a:ℝ):ℂ)*(starRingEnd ℂ) (u w a)*u (w+1) a-((1-par a:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1) a)*u w a))+
        2*(((Real.sqrt (1+par a):ℝ):ℂ)*(starRingEnd ℂ) (u 2 a)*(5*((Real.sqrt 2:ℝ):ℂ))+
        Complex.I*((Real.sqrt (1-par a):ℝ):ℂ)*u 2 a*(starRingEnd ℂ) (5*((Real.sqrt 2:ℝ):ℂ))))/(2^6:ℂ)=_
      rw [hlow,hulast a,last6_boundary a,coeff_3]
      push_cast
      ring
    have hx0 := X_mean_real (g a) j
    have hy0 := Y_mean_real (g a) j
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

end
end EJMContinuousEven

#print axioms EJMContinuousEven.evenPath_mass
#print axioms EJMContinuousEven.evenPath_pair
#print axioms EJMContinuousEven.evenPath_Z
#print axioms EJMContinuousEven.continuous_evenPathState
#print axioms EJMContinuousEven.even_flipEdge_weight
#print axioms EJMContinuousEven.even_edge_pair_low
#print axioms EJMContinuousEven.even_edge_pair_boundary
#print axioms EJMContinuousEven.even_edge_reindex
#print axioms EJMContinuousEven.boundary_zero_reindex
#print axioms EJMContinuousEven.tieBalanced_zero_bit
#print axioms EJMContinuousEven.evenPath_XY
#print axioms EJMContinuousEven.coeff_8
#print axioms EJMContinuousEven.even_lower_simple
#print axioms EJMContinuousEven.evenTarget_norm_bounds
#print axioms EJMContinuousEven.evenTarget_continuous
#print axioms EJMContinuousEven.evenTarget_polygon_bounds
#print axioms EJMContinuousEven.continuous_even_phase_path
#print axioms EJMContinuousEven.even_XY_path_target
#print axioms EJMContinuousEven.even_continuous_radius_large
#print axioms EJMContinuousEven.last6Phase_unit
#print axioms EJMContinuousEven.last6Phase_continuous
#print axioms EJMContinuousEven.last6_boundary
#print axioms EJMContinuousEven.six_continuous_phase_path
#print axioms EJMContinuousEven.six_continuous_radius
