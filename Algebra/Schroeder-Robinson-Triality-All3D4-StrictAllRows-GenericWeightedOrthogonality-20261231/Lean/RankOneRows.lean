import WeightedRows
open scoped BigOperators
namespace RankOneRows
noncomputable def suzukiS (q r : ℝ) :=
  q^2+4*q+(q-2)*(q-1)/2+((q+r)*(q+r+1)+(q-r)*(q-r+1))/4
theorem suzuki_centralizer_sum (q r : ℝ) (hr : r^2=2*q) :
    suzukiS q r=2*q^2+4*q+1 := by unfold suzukiS; nlinarith
theorem suzuki_gap (q : ℝ) (hq : 8≤q) :
    2*q^2+4*q+1<q*(q-1)^2/2 := by
  let t := q-8
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=8+t := by dsimp [t]; ring
  rw [he]
  apply sub_pos.mp
  ring_nf
  positivity
theorem suzuki_min_degree (q r : ℝ) (hq : 8≤q) (hr : 0≤r) (hr2 : r^2=2*q) :
    0<r*(q-1)/2 ∧ (r*(q-1)/2)^2=q*(q-1)^2/2 ∧
    r*(q-1)/2≤q^2 ∧ r*(q-1)/2≤q^2+1 ∧
    r*(q-1)/2≤(q-r+1)*(q-1) ∧ r*(q-1)/2≤(q+r+1)*(q-1) := by
  have hrp : 0<r := by
    by_contra! h
    have he : r=0 := by linarith
    rw [he] at hr2
    nlinarith
  have hhalf : r≤q/2 := by nlinarith [sq_nonneg (r-q/2)]
  have hmul : r*(q-1)/2≤q/2*(q-1)/2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hhalf) (by linarith : 0≤q-1)]
  have hlow : q/2*(q-1)/2≤(q-r+1)*(q-1) := by
    nlinarith [mul_nonneg (by linarith : 0≤q-r+1-q/4) (by linarith : 0≤q-1)]
  have hhigh : (q-r+1)*(q-1)≤(q+r+1)*(q-1) := by
    nlinarith [mul_nonneg hr (by linarith : 0≤q-1)]
  have hqpos : 0<q-1 := by linarith
  refine ⟨by positivity,?_,by nlinarith,by nlinarith,le_trans hmul hlow,le_trans (le_trans hmul hlow) hhigh⟩
  calc
    _ = r^2*(q-1)^2/4 := by ring
    _ = _ := by rw [hr2]; ring
theorem suzuki_all_degree_gap (q r d : ℝ) (hq : 8≤q) (hr : 0≤r) (hr2 : r^2=2*q)
    (hd : d=q^2 ∨ d=q^2+1 ∨ d=(q-r+1)*(q-1) ∨ d=(q+r+1)*(q-1) ∨ d=r*(q-1)/2) :
    0<d ∧ suzukiS q r<d^2 := by
  obtain ⟨hpos,heq,h1,h2,h3,h4⟩ := suzuki_min_degree q r hq hr hr2
  have hh : r*(q-1)/2≤d := by rcases hd with rfl|rfl|rfl|rfl|rfl <;> first | assumption | rfl
  refine ⟨lt_of_lt_of_le hpos hh,?_⟩
  rw [suzuki_centralizer_sum q r hr2]
  have hg := suzuki_gap q hq
  have hsq : (r*(q-1)/2)^2≤d^2 := by nlinarith
  linarith
noncomputable def reeSBound (q : ℝ) := 2*q^3+4*q^2+13*q+(q-2)*(3*q/2)
theorem ree_centralizer_gap (q : ℝ) (hq : 27≤q) :
    reeSBound q<3*q^3 ∧ 3*q^3<(q^2-q+1)^2 := by
  let t := q-27
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=27+t := by dsimp [t]; ring
  rw [he]
  unfold reeSBound
  constructor
  · apply sub_pos.mp; ring_nf; positivity
  · apply sub_pos.mp; ring_nf; positivity
theorem ree_min_degree (q a : ℝ) (hq : 27≤q) (ha : 3≤a) (hqa : 3*a≤q/3) :
    0<q^2-q+1 ∧ q^2-q+1≤q^3 ∧ q^2-q+1≤q*(q^2-q+1) ∧
    q^2-q+1≤(q-1)*a*(q+1-3*a)/2 ∧ q^2-q+1≤(q-1)*a*(q+1+3*a)/2 ∧
    q^2-q+1≤a*(q^2-1) ∧ q^2-q+1≤q^3+1 ∧
    q^2-q+1≤(q-1)*(q^2-q+1) ∧
    q^2-q+1≤(q^2-1)*(q+1-3*a) ∧
    q^2-q+1≤(q^2-1)*(q+1+3*a) := by
  have hq1 : 1≤q := by linarith
  have hq2 : q^2-q+1>0 := by nlinarith
  have hfac : 2*q/3+1≤q+1-3*a := by linarith
  have hp : 0≤q+1-3*a := by linarith
  have hsmall : (q-1)*3*(2*q/3+1)/2 ≤ (q-1)*a*(q+1-3*a)/2 := by
    gcongr <;> first | positivity | linarith | nlinarith
  have hsmall' : q^2-q+1≤(q-1)*3*(2*q/3+1)/2 := by nlinarith
  have hbig : (q-1)*a*(q+1-3*a)/2≤(q-1)*a*(q+1+3*a)/2 := by
    gcongr <;> first | positivity | linarith | nlinarith
  have hA : 3*(q^2-1)≤a*(q^2-1) := mul_le_mul_of_nonneg_right ha (by nlinarith)
  have hQ : 1*(q^2-q+1)≤q*(q^2-q+1) := mul_le_mul_of_nonneg_right hq1 hq2.le
  have hQ' : 1*(q^2-q+1)≤(q-1)*(q^2-q+1) := mul_le_mul_of_nonneg_right (by linarith) hq2.le
  have hM : (q^2-1)*1≤(q^2-1)*(q+1-3*a) := mul_le_mul_of_nonneg_left (by linarith) (by nlinarith)
  have hP : (q^2-1)*(q+1-3*a)≤(q^2-1)*(q+1+3*a) := mul_le_mul_of_nonneg_left (by linarith) (by nlinarith)
  have hc : q^2-q+1≤q^3 := by nlinarith [mul_nonneg (by linarith : 0≤q-1) (sq_nonneg q)]
  exact ⟨hq2,hc,by linarith,le_trans hsmall' hsmall,le_trans (le_trans hsmall' hsmall) hbig,
    by nlinarith,by linarith,by linarith,by nlinarith,by nlinarith⟩

def flag (b : Bool) : ℤ := if b then 1 else 0
theorem flag_nonneg (b : Bool) : 0≤flag b := by cases b <;> simp [flag]
theorem flag_le_one (b : Bool) : flag b≤1 := by cases b <;> simp [flag]
theorem flag_mono (b c : Bool) (h : b=true→c=true) : flag b≤flag c := by
  cases b <;> cases c <;> simp_all [flag]
theorem tiny_linear (b2 b3 b6 b7 b9 : Bool) (h6 : b6=true→b2=true) :
    1≤1+flag b2+flag b3+flag b7+flag b9-(flag b3+flag b6+flag b9) := by
  have h := flag_mono b6 b2 h6
  have h7 := flag_nonneg b7
  omega
theorem tiny_steinberg (b3 b9 : Bool) :
    4≤8-flag b3-flag b9+4*flag b3-2*flag b9 ∧
    4≤8-flag b3-flag b9-2*flag b3+flag b9 := by
  have h31 := flag_le_one b3
  have h30 := flag_nonneg b3
  have h91 := flag_le_one b9
  have h90 := flag_nonneg b9
  omega
theorem cuspidal_outer (a b c : ℝ) (h1 : a+3*b+2*c=0) (h2 : a=c)
    (h3 : a^2+3*b^2+2*c^2=6) :
    (a=1 ∧ b= -1 ∧ c=1) ∨ (a= -1 ∧ b=1 ∧ c= -1) := by
  have hb : b= -a := by linarith
  have ha : a^2=1 := by rw [←h2,hb] at h3; nlinarith
  have h : (a-1)*(a+1)=0 := by nlinarith
  rcases mul_eq_zero.mp h with h|h
  · exact Or.inl ⟨by linarith,by linarith,by linarith⟩
  · exact Or.inr ⟨by linarith,by linarith,by linarith⟩
theorem tiny_cuspidal (b2 b3 b6 b9 : Bool) (h9 : b9=true→b3=true)
    (a b c : ℤ) (h : (a=1 ∧ b= -1 ∧ c=1) ∨ (a= -1 ∧ b=1 ∧ c= -1)) :
    1≤7-flag b2-2*flag b3+flag b9+2*(a*flag b3+b*flag b6+c*flag b9) ∧
    2≤7-flag b2-2*flag b3+flag b9-(a*flag b3+b*flag b6+c*flag b9) := by
  have h21 := flag_le_one b2
  have h20 := flag_nonneg b2
  have h31 := flag_le_one b3
  have h30 := flag_nonneg b3
  have h61 := flag_le_one b6
  have h60 := flag_nonneg b6
  have h91 := flag_le_one b9
  have h90 := flag_nonneg b9
  have h93 := flag_mono b9 b3 h9
  rcases h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;> constructor <;> omega
theorem tiny_degree_squares :
    (3:ℕ)+3*7^2+3*8^2+21^2+27^2=1512 := by decide
theorem tiny_centralizer_mass :
    (24:ℕ)+27+7+9+2*(18+6+9)=133 ∧ 133<21^2 ∧ 21^2<27^2 := by decide

def reeA (Q : ℝ) := Q-1
def reeB (Q : ℝ) := Q+1
def reeC (Q : ℝ) := Q^2+1
def reeD (Q : ℝ) := Q^2-Q+1
def reeE (Q : ℝ) := Q^4-Q^2+1
def reeU (Q x : ℝ) := Q-2*x+1
def reeV (Q x : ℝ) := Q+2*x+1
def reeW (Q x : ℝ) := Q^2-2*x*Q+Q-2*x+1
def reeZ (Q x : ℝ) := Q^2+2*x*Q+Q+2*x+1
theorem large_ree_factor_equalities (Q x : ℝ) (h : Q=2*x^2) :
    reeU Q x*reeV Q x=reeC Q ∧ reeW Q x*reeZ Q x=reeE Q := by
  subst Q
  constructor <;> simp only [reeU,reeV,reeC,reeW,reeZ,reeE] <;> ring
theorem large_ree_factors (Q x : ℝ) (h : Q=2*x^2) (hx : 2≤x) :
    8≤Q ∧ 2*x≤Q/2 ∧ 7*Q/8≤reeA Q ∧ Q≤reeB Q ∧ Q^2≤reeC Q ∧
      7*Q^2/8≤reeD Q ∧ 63*Q^4/64≤reeE Q ∧
      5*Q/8≤reeU Q x ∧ 5*Q/8≤reeV Q x ∧
      Q^2/2≤reeW Q x ∧ Q^2/2≤reeZ Q x := by
  have hQ : 8≤Q := by nlinarith
  have hxQ : 2*x≤Q/2 := by nlinarith
  have hB : Q≤reeB Q := by unfold reeB; linarith
  have hC : Q^2≤reeC Q := by unfold reeC; linarith
  have hD : 7*Q^2/8≤reeD Q := by unfold reeD; nlinarith
  have hE : 63*Q^4/64≤reeE Q := by
    unfold reeE
    have hg : 64≤Q^2 := by nlinarith
    nlinarith [mul_nonneg (sub_nonneg.mpr hg) (sq_nonneg Q)]
  have hu : 5*Q/8≤reeU Q x := by
    unfold reeU
    -- the sharper 2x <= Q/2 alone only yields Q/2+1;
    -- at x=2 the target is exactly 5, and at x>=2 the quadratic gap grows.
    nlinarith
  have hv : 5*Q/8≤reeV Q x := by unfold reeV; linarith
  have hw : Q^2/2≤reeW Q x := by
    unfold reeW
    nlinarith [mul_nonneg (by linarith : 0≤Q/2-2*x) (by linarith : 0≤Q)]
  have hz : Q^2/2≤reeZ Q x := by
    unfold reeZ
    nlinarith [mul_nonneg (by linarith : 0≤x) (by linarith : 0≤Q)]
  exact ⟨hQ,hxQ,by unfold reeA; linarith,hB,hC,hD,hE,hu,hv,hw,hz⟩
theorem large_ree_mass_gap (Q : ℝ) (hQ : 8≤Q) :
    Q^12+4*Q^10+84*Q^8+256*Q^10<6*Q^12 ∧
    Q^15+6*Q^12<2*Q^15 ∧
    2*Q^15≤(Q^8/2)^2 := by
  let t := Q-8
  have ht : 0≤t := by dsimp [t]; linarith
  have he : Q=8+t := by dsimp [t]; ring
  rw [he]
  refine ⟨?_,?_,?_⟩
  · apply sub_pos.mp; ring_nf; positivity
  · apply sub_pos.mp; ring_nf; positivity
  · apply sub_nonneg.mp; ring_nf; positivity
theorem large_ree_low0_gap (Q x : ℝ) (h : Q=2*x^2) (hx : 2≤x) :
    x*Q^2*(Q+82)<x*reeA Q*(reeB Q)^2*reeD Q := by
  subst Q
  let t := x-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : x=2+t := by dsimp [t]; ring
  rw [he]
  unfold reeA reeB reeD
  apply sub_pos.mp
  ring_nf
  positivity
theorem large_ree_low1_gap (Q : ℝ) (hQ : 8≤Q) :
    0<Q*reeD Q*reeE Q ∧ 6*Q^12<(Q*reeD Q*reeE Q)^2 ∧ 0<Q^4-Q^2+Q := by
  let t := Q-8
  have ht : 0≤t := by dsimp [t]; linarith
  have he : Q=8+t := by dsimp [t]; ring
  rw [he]
  unfold reeD reeE
  refine ⟨?_,?_,?_⟩
  · ring_nf; positivity
  · apply sub_pos.mp; ring_nf; positivity
  · ring_nf; positivity

section Apply
variable {ι : Type*} [DecidableEq ι]
theorem suzuki_row (s t : Finset ι) (e : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (hc : ∀ i∈s,0<c i)
    (hnorm : (∑ i ∈ s,‖v i‖^2/c i)=1)
    (q r : ℝ) (hq : 8≤q) (hr : 0≤r) (hr2 : r^2=2*q)
    (hS : (∑ i ∈ s.erase e,c i)≤suzukiS q r)
    (hd : (v e).re=q^2 ∨ (v e).re=q^2+1 ∨ (v e).re=(q-r+1)*(q-1) ∨
      (v e).re=(q+r+1)*(q-1) ∨ (v e).re=r*(q-1)/2) :
    0<(∑ i ∈ t,v i).re := by
  obtain ⟨hpos,hgap⟩ := suzuki_all_degree_gap q r (v e).re hq hr hr2 hd
  exact WeightedRows.row_dominance s t c v e he ht het hc hpos hnorm (le_trans hS hgap.le)
theorem small_ree_degree (q a d : ℝ) (hq : 27≤q) (ha : 3≤a) (hqa : 3*a≤q/3)
    (hd : d=q^2-q+1 ∨ d=q^3 ∨ d=q*(q^2-q+1) ∨
      d=(q-1)*a*(q+1-3*a)/2 ∨ d=(q-1)*a*(q+1+3*a)/2 ∨ d=a*(q^2-1) ∨
      d=q^3+1 ∨ d=(q-1)*(q^2-q+1) ∨ d=(q^2-1)*(q+1-3*a) ∨ d=(q^2-1)*(q+1+3*a)) :
    0<d ∧ reeSBound q<d^2 := by
  obtain ⟨hp,h1,h2,h3,h4,h5,h6,h7,h8,h9⟩ := ree_min_degree q a hq ha hqa
  have hh : q^2-q+1≤d := by rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> first | assumption | rfl
  have hd' : 0<d := lt_of_lt_of_le hp hh
  obtain ⟨hg1,hg2⟩ := ree_centralizer_gap q hq
  have hs : (q^2-q+1)^2≤d^2 := by nlinarith
  exact ⟨hd',lt_of_lt_of_le (lt_trans hg1 hg2) hs⟩
theorem small_ree_row (s t : Finset ι) (e : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (hc : ∀ i∈s,0<c i)
    (hnorm : (∑ i ∈ s,‖v i‖^2/c i)=1)
    (q a : ℝ) (hq : 27≤q) (ha : 3≤a) (hqa : 3*a≤q/3)
    (hS : (∑ i ∈ s.erase e,c i)≤reeSBound q)
    (hd : (v e).re=q^2-q+1 ∨ (v e).re=q^3 ∨ (v e).re=q*(q^2-q+1) ∨
      (v e).re=(q-1)*a*(q+1-3*a)/2 ∨ (v e).re=(q-1)*a*(q+1+3*a)/2 ∨ (v e).re=a*(q^2-1) ∨
      (v e).re=q^3+1 ∨ (v e).re=(q-1)*(q^2-q+1) ∨ (v e).re=(q^2-1)*(q+1-3*a) ∨ (v e).re=(q^2-1)*(q+1+3*a)) :
    0<(∑ i ∈ t,v i).re := by
  obtain ⟨hp,hg⟩ := small_ree_degree q a (v e).re hq ha hqa hd
  exact WeightedRows.row_dominance s t c v e he ht het hc hp hnorm (le_trans hS hg.le)
theorem large_ree_high_row (s t : Finset ι) (e : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (hc : ∀ i∈s,0<c i)
    (hnorm : (∑ i ∈ s,‖v i‖^2/c i)=1) (Q : ℝ) (hQ : 8≤Q)
    (hS : (∑ i ∈ s.erase e,c i)≤2*Q^15) (hd : Q^8/2≤(v e).re) :
    0<(∑ i ∈ t,v i).re := by
  obtain ⟨_,_,hg⟩ := large_ree_mass_gap Q hQ
  have hp : 0<Q^8/2 := by positivity
  apply WeightedRows.row_dominance s t c v e he ht het hc (lt_of_lt_of_le hp hd) hnorm
  exact le_trans hS (le_trans hg (by nlinarith))
theorem large_ree_low1_row (s t : Finset ι) (e u : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u) (hc : ∀ i∈s,0<c i)
    (hnorm : (∑ i ∈ s,‖v i‖^2/c i)=1) (Q : ℝ) (hQ : 8≤Q)
    (hS : (∑ i ∈ (s.erase e).erase u,c i)≤6*Q^12)
    (hd : (v e).re=Q*reeD Q*reeE Q) (hu : (v u).re=Q^4-Q^2+Q) :
    0<(∑ i ∈ t,v i).re := by
  obtain ⟨hp,hg,hp'⟩ := large_ree_low1_gap Q hQ
  have hm : min 0 (v u).re=0 := by rw [hu,min_eq_left hp'.le]
  apply WeightedRows.row_one_exception s t c v e u he ht het heu hc (by simpa [hd] using hp) hnorm
  · simpa [hm,hd] using hp
  · rw [hm,add_zero,hd]
    exact le_trans hS hg.le
theorem large_ree_low0_row (s t : Finset ι) (e : ι) (v : ι → ℂ)
    (ht : t⊆s) (het : e∈t) (Q x : ℝ) (h : Q=2*x^2) (hx : 2≤x)
    (hS : (∑ i ∈ s.erase e,‖v i‖)≤x*Q^2*(Q+82))
    (hd : (v e).re=x*reeA Q*(reeB Q)^2*reeD Q) :
    0<(∑ i ∈ t,v i).re := by
  have hh := large_ree_low0_gap Q x h hx
  have hsub : t.erase e⊆s.erase e := Finset.erase_subset_erase e ht
  have hle := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun i => ‖v i‖) hsub (fun i _ _ => norm_nonneg _)
  have hl := WeightedRows.real_sum_lower (t.erase e) v
  have hsum := congrArg Complex.re (Finset.sum_erase_add t v het)
  simp only [Complex.add_re] at hsum
  rw [hd] at hsum
  linarith
end Apply
end RankOneRows

#print axioms RankOneRows.suzuki_centralizer_sum
#print axioms RankOneRows.suzuki_gap
#print axioms RankOneRows.suzuki_min_degree
#print axioms RankOneRows.suzuki_all_degree_gap
#print axioms RankOneRows.ree_centralizer_gap
#print axioms RankOneRows.ree_min_degree
#print axioms RankOneRows.flag_nonneg
#print axioms RankOneRows.flag_le_one
#print axioms RankOneRows.flag_mono
#print axioms RankOneRows.tiny_linear
#print axioms RankOneRows.tiny_steinberg
#print axioms RankOneRows.cuspidal_outer
#print axioms RankOneRows.tiny_cuspidal
#print axioms RankOneRows.tiny_degree_squares
#print axioms RankOneRows.tiny_centralizer_mass
#print axioms RankOneRows.large_ree_factor_equalities
#print axioms RankOneRows.large_ree_factors
#print axioms RankOneRows.large_ree_mass_gap
#print axioms RankOneRows.large_ree_low0_gap
#print axioms RankOneRows.large_ree_low1_gap
#print axioms RankOneRows.suzuki_row
#print axioms RankOneRows.small_ree_degree
#print axioms RankOneRows.small_ree_row
#print axioms RankOneRows.large_ree_high_row
#print axioms RankOneRows.large_ree_low1_row
#print axioms RankOneRows.large_ree_low0_row
