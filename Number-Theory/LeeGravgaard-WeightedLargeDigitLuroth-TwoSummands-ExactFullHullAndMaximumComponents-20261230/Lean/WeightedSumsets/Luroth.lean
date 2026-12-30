import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

open Set
namespace Luroth
noncomputable section

def A (k:ℝ) : ℝ := (k-1)/(k*(k-1)-1)
def r (k:ℝ) : ℝ := 1/(k*(k-1))
def b (k:ℝ) : ℝ := 1/(k+1)+A k/(k*(k+1))
def w (k:ℝ) : ℝ := A k*r k
def g (k:ℝ) : ℝ := (1-A k)/(k*(k+1))
def lower (k:ℝ) : ℝ := k*(k-2)/(k+1)
def upper (k:ℝ) : ℝ := (k^2-1)/(k-2)
def coreLo (k:ℝ) : ℝ := (k-1)^2/(k+1)
def coreHi (k:ℝ) : ℝ := k*(k+1)/(k-1)

variable {k : ℝ}

theorem denom_pos (hk:3≤k) : 0<k*(k-1)-1 := by nlinarith

theorem A_pos (hk:3≤k) : 0<A k := div_pos (by linarith) (denom_pos hk)

theorem A_lt_one (hk:3≤k) : A k<1 := by
  rw [A,div_lt_iff₀ (denom_pos hk),one_mul]
  nlinarith

theorem r_pos (hk:3≤k) : 0<r k := one_div_pos.mpr (mul_pos (by linarith) (by linarith))
theorem r_lt_one (hk:3≤k) : r k<1 := by
  rw [r,div_lt_iff₀ (show 0<k*(k-1) from mul_pos (by linarith) (by linarith)),one_mul]
  nlinarith

theorem A_fixed (hk:3≤k) : 1/k+r k*A k=A k := by
  unfold A r
  have hk0:k≠0:=by linarith
  have hk1:k-1≠0:=by linarith
  have hd:k*(k-1)-1≠0:=ne_of_gt (denom_pos hk)
  field_simp
  ring

theorem w_identity (hk:3≤k) : A k-1/k=w k := by
  have h:=A_fixed hk
  unfold w
  rw [mul_comm]
  linarith

theorem g_pos (hk:3≤k) : 0<g k := by
  exact div_pos (sub_pos.mpr (A_lt_one hk)) (by positivity)

theorem g_identity (hk:3≤k) : 1/k-b k=g k := by
  unfold b g
  have hk0:k≠0:=by linarith
  have hk1:k+1≠0:=by linarith
  field_simp
  ring

theorem w_pos (hk:3≤k) : 0<w k := mul_pos (A_pos hk) (r_pos hk)

theorem ratio_lower (hk:3≤k) : g k=lower k*w k := by
  unfold g lower w A r
  have hk0:k≠0:=by linarith
  have hk1:k-1≠0:=by linarith
  have hk2:k+1≠0:=by linarith
  have hd:k*(k-1)-1≠0:=ne_of_gt (denom_pos hk)
  field_simp
  ring

theorem ratio_upper (hk:3≤k) : A k=upper k*g k := by
  unfold upper g A
  have hk0:k≠0:=by linarith
  have hk1:k-2≠0:=by linarith
  have hk2:k+1≠0:=by linarith
  have hd:k*(k-1)-1≠0:=ne_of_gt (denom_pos hk)
  field_simp
  ring

theorem lo_le_hi (hk:3≤k) : coreLo k≤coreHi k := by
  unfold coreLo coreHi
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  have h : 0≤(k-1)^2 := sq_nonneg _
  nlinarith [mul_nonneg (show 0≤k-3 by linarith) (show 0≤k by linarith)]

theorem lower_lt_lo (hk:3≤k) : lower k<coreLo k := by
  unfold lower coreLo
  apply (div_lt_div_iff_of_pos_right (by linarith)).2
  nlinarith

theorem hi_lt_upper (hk:3≤k) : coreHi k<upper k := by
  unfold coreHi upper
  apply (div_lt_div_iff₀ (by linarith) (by linarith)).2
  nlinarith

theorem lo_ge_one (hk:3≤k) : 1≤coreLo k := by
  unfold coreLo
  rw [le_div_iff₀ (by linarith),one_mul]
  nlinarith

theorem next_upper_bound (hk:3≤k) : upper k≤(k+1)*(k+2)/(k-1) := by
  unfold upper
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith

theorem upper_inverse_lo (hk:3≤k) : coreLo k≤k*(k+1)/upper k := by
  have hu:0<upper k:=lt_trans (lt_of_lt_of_le zero_lt_one (lo_ge_one hk)) (lt_of_le_of_lt (lo_le_hi hk) (hi_lt_upper hk))
  rw [le_div_iff₀ hu]
  unfold coreLo upper
  have hk1:0<k-2:=by linarith
  have hk2:0<k+1:=by linarith
  field_simp
  apply le_of_lt
  nlinarith

theorem upper_inverse_hi (hk:3≤k) : k*(k+1)/coreHi k = k-1 := by
  unfold coreHi
  have hk0:k≠0:=by linarith
  have hk1:k-1≠0:=by linarith
  have hk2:k+1≠0:=by linarith
  field_simp

theorem lower_inverse_upper (hk:3≤k) : 1/r k=upper k*lower k := by
  unfold r upper lower
  have hk0:k≠0:=by linarith
  have hk1:k-1≠0:=by linarith
  have hk2:k-2≠0:=by linarith
  have hk3:k+1≠0:=by linarith
  field_simp
  ring

theorem lo_inverse_hi (hk:3≤k) : 1/r k=coreHi k*coreLo k := by
  unfold r coreHi coreLo
  have hk0:k≠0:=by linarith
  have hk1:k-1≠0:=by linarith
  have hk2:k+1≠0:=by linarith
  field_simp

def weighted (B D:Set ℝ) (X Y:ℝ) : Set ℝ :=
  {t|∃ x∈B,∃y∈D,t=X*x+Y*y}

def full (B:Set ℝ) (k X Y:ℝ) : Prop :=
  weighted B B X Y=Ioc 0 (A k*(X+Y))

structure SourceHyp (B:Set ℝ) (k:ℝ) : Prop where
  bounds : B ⊆ Ioc 0 (A k)
  maxmem : A k ∈ B
  top : ∀ x∈B,1/k+r k*x∈B
  next : ∀ x∈B,1/(k+1)+x/(k*(k+1))∈B
  first_gap : ∀ x∈B,x≤b k ∨ 1/k<x
  admissible : ∀ X Y t:ℝ,0<X→0<Y→0<t→(k-1)*t≤X→
    (k-1)*t^2≤Y*(X+t)→t∈weighted B B X Y

theorem weighted_swap (B D:Set ℝ) (X Y:ℝ) :
    weighted B D X Y=weighted D B Y X := by
  ext t
  constructor <;> rintro ⟨x,hx,y,hy,ht⟩ <;>
    exact ⟨y,hy,x,hx,by linarith⟩

theorem weighted_bound {B:Set ℝ} (H:SourceHyp B k) {X Y:ℝ} (hX:0<X) (hY:0<Y) :
    weighted B B X Y⊆Ioc 0 (A k*(X+Y)) := by
  rintro t ⟨x,hx,y,hy,rfl⟩
  have hx' := H.bounds hx
  have hy' := H.bounds hy
  exact ⟨add_pos (mul_pos hX hx'.1) (mul_pos hY hy'.1),
    by nlinarith [mul_le_mul_of_nonneg_left hx'.2 hX.le,mul_le_mul_of_nonneg_left hy'.2 hY.le]⟩

theorem weighted_max {B:Set ℝ} (H:SourceHyp B k) (X Y:ℝ) :
    A k*(X+Y)∈weighted B B X Y := by
  exact ⟨A k,H.maxmem,A k,H.maxmem,by ring⟩

theorem top_translate {B:Set ℝ} (H:SourceHyp B k) {X Y t:ℝ}
    (ht:t∈weighted B B (X*r k) Y) :
    X/k+t∈weighted B B X Y := by
  obtain ⟨x,hx,y,hy,e⟩:=ht
  refine ⟨1/k+r k*x,H.top x hx,y,hy,?_⟩
  rw [e]
  ring

theorem next_translate {B:Set ℝ} (H:SourceHyp B k) {X Y t:ℝ}
    (ht:t∈weighted B B (X/(k*(k+1))) Y) :
    X/(k+1)+t∈weighted B B X Y := by
  obtain ⟨x,hx,y,hy,e⟩:=ht
  refine ⟨1/(k+1)+x/(k*(k+1)),H.next x hx,y,hy,?_⟩
  rw [e]
  ring

theorem top_both {B:Set ℝ} (H:SourceHyp B k) {X Y t:ℝ}
    (ht:t∈weighted B B X Y) :
    (X+Y)/k+r k*t∈weighted B B X Y := by
  obtain ⟨x,hx,y,hy,e⟩:=ht
  refine ⟨1/k+r k*x,H.top x hx,1/k+r k*y,H.top y hy,?_⟩
  rw [e]
  ring

theorem top_interval_fill {B:Set ℝ} (hk:3≤k) (H:SourceHyp B k)
    {X Y:ℝ} (hX:0<X) (hY:0<Y)
    (hinit:Ioc 0 ((X+Y)/k)⊆weighted B B X Y) : full B k X Y := by
  apply Set.Subset.antisymm (weighted_bound H hX hY)
  let M:=A k*(X+Y)
  let c:=(X+Y)/k
  have hM:0<M:=mul_pos (A_pos hk) (add_pos hX hY)
  have hc:0<c:=div_pos (add_pos hX hY) (by linarith)
  have hfix:M=c+r k*M := by
    dsimp [M,c]
    linear_combination (X+Y)*(A_fixed hk).symm
  have hp:0<r k:=r_pos hk
  have hl:r k<1:=r_lt_one hk
  have Hn:∀n:ℕ,Ioc 0 (M*(1-r k^n))⊆weighted B B X Y := by
    intro n
    induction n with
    | zero =>
      intro t ht
      simp at ht
    | succ n ih =>
      intro t ht
      obtain ⟨ht0,htb⟩:=ht
      by_cases htc:t≤c
      · exact hinit ⟨ht0,htc⟩
      · let s:=(t-c)/r k
        have hs:0<s:=div_pos (by linarith) hp
        have hsb:s≤M*(1-r k^n) := by
          dsimp [s]
          rw [div_le_iff₀ hp]
          rw [pow_succ] at htb
          nlinarith
        have e:=top_both H (ih ⟨hs,hsb⟩)
        have he:c+r k*s=t := by dsimp [s]; field_simp; ring
        change c+r k*s∈_ at e
        rwa [he] at e
  intro t ht
  change 0<t ∧ t≤M at ht
  by_cases e:t=M
  · rw [e]; exact weighted_max H X Y
  · have hsmall:0<1-t/M := sub_pos.mpr ((div_lt_iff₀ hM).mpr (by simpa using lt_of_le_of_ne ht.2 e))
    obtain ⟨n,hn⟩:=exists_pow_lt_of_lt_one hsmall hl
    have hnt:t<M*(1-r k^n) := by
      have h1: t/M<1-r k^n := by linarith
      have e:= (div_lt_iff₀ hM).mp h1
      nlinarith
    exact Hn n ⟨ht.1,hnt.le⟩

-- Monotonicity of the admissibility condition below a checked endpoint.
theorem endpoint_admissible {X Y t u K:ℝ} (hX:0<X) (hY:0<Y)
    (ht:0<t) (htu:t≤u) (hK:0≤K) (h1:K*u≤X) (h2:K*u^2≤Y*(X+u)) :
    K*t≤X ∧ K*t^2≤Y*(X+t) := by
  have hu:0<u:=lt_of_lt_of_le ht htu
  refine ⟨(mul_le_mul_of_nonneg_left htu hK).trans h1,?_⟩
  have e1 : 0≤(u-t)*(X*(u+t)+u*t) := mul_nonneg (sub_nonneg.mpr htu) (by positivity)
  have e2 : (X+u)*t^2≤(X+t)*u^2 := by nlinarith
  have e3 := mul_le_mul_of_nonneg_right h2 (sq_nonneg t)
  have e4 := mul_le_mul_of_nonneg_left e2 hY.le
  have hh : (K*t^2)*u^2≤(Y*(X+t))*u^2 := by nlinarith
  exact le_of_mul_le_mul_right hh (sq_pos_of_pos hu)

theorem endpoint_fill {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k)
    {X Y u:ℝ} (hX:0<X) (hY:0<Y)
    (h1:(k-1)*u≤X) (h2:(k-1)*u^2≤Y*(X+u)) :
    Ioc 0 u⊆weighted B B X Y := by
  intro t ht
  obtain ⟨ha,hb⟩:=endpoint_admissible hX hY ht.1 ht.2 (by linarith : 0≤k-1) h1 h2
  exact H.admissible X Y t hX hY ht.1 ha hb

theorem endpoint_ratio {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k)
    {X Y d:ℝ} (hX:0<X) (hY:0<Y) (hd:k-1≤d)
    (hr:(k-1)*X≤d*(d+1)*Y) :
    Ioc 0 (X/d)⊆weighted B B X Y := by
  have hd0:0<d:=by linarith
  apply endpoint_fill H hk hX hY
  · rw [← mul_div_assoc,div_le_iff₀ hd0]
    nlinarith [mul_le_mul_of_nonneg_right hd hX.le]
  · have he:=mul_le_mul_of_nonneg_right hr hX.le
    have hd2:0<d^2:=sq_pos_of_pos hd0
    apply le_of_mul_le_mul_left _ hd2
    calc
      d^2*((k-1)*(X/d)^2)=(k-1)*X^2 := by field_simp
      _ ≤ d*(d+1)*Y*X := by nlinarith
      _ = d^2*(Y*(X+X/d)) := by field_simp

theorem initial_top {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hh:X≤coreHi k*Y) :
    Ioc 0 (X/k)⊆weighted B B X Y := by
  have he:=mul_le_mul_of_nonneg_left hh (show 0≤k-1 by linarith)
  have heq:(k-1)*(coreHi k*Y)=k*(k+1)*Y := by
    unfold coreHi
    have hk1:k-1≠0:=by linarith
    field_simp
  rw [heq] at he
  exact endpoint_ratio H hk hX hY (by linarith) he

theorem initial_next {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hh:X≤upper k*Y) :
    Ioc 0 (X/(k+1))⊆weighted B B X Y := by
  have h1:=hh.trans (mul_le_mul_of_nonneg_right (next_upper_bound hk) hY.le)
  have he:=mul_le_mul_of_nonneg_left h1 (show 0≤k-1 by linarith)
  have heq:(k-1)*((k+1)*(k+2)/(k-1)*Y)=(k+1)*(k+2)*Y := by
    have hk1:k-1≠0:=by linarith
    field_simp
  rw [heq] at he
  exact endpoint_ratio H hk hX hY (by linarith) (by convert he using 1; ring)

theorem top_residual {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hh:coreLo k*Y≤X) :
    Ioc 0 (Y/k)⊆weighted B B (X*r k) Y := by
  have he:=mul_le_mul_of_nonneg_left hh (show 0≤k+1 by linarith)
  have heq:(k+1)*(coreLo k*Y)=(k-1)^2*Y := by
    unfold coreLo
    field_simp
  rw [heq] at he
  have he' : (k-1)*Y≤k*(k+1)*(X*r k) := by
    apply le_of_mul_le_mul_left _ (show 0<k-1 by linarith)
    calc
      (k-1)*((k-1)*Y)=(k-1)^2*Y := by ring
      _ ≤ (k+1)*X := he
      _ = (k-1)*(k*(k+1)*(X*r k)) := by
        unfold r
        have hk0:k≠0:=by linarith
        have hk1:k-1≠0:=by linarith
        field_simp
  rw [weighted_swap]
  exact endpoint_ratio H hk hY (mul_pos hX (r_pos hk)) (by linarith) he'

theorem join_top {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hh:coreLo k*Y≤X)
    (hinit:Ioc 0 (X/k)⊆weighted B B X Y) :
    full B k X Y := by
  apply top_interval_fill hk H hX hY
  intro t ht
  by_cases htc:t≤X/k
  · exact hinit ⟨ht.1,htc⟩
  · have hs:0<t-X/k := by linarith
    have hs':t-X/k≤Y/k := by
      have he:(X+Y)/k=X/k+Y/k:=add_div _ _ _
      linarith [ht.2]
    have e:=top_translate H (top_residual H hk hX hY hh ⟨hs,hs'⟩)
    simpa only [add_sub_cancel] using (show X/k+(t-X/k)∈weighted B B X Y from e)

theorem full_core {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hl:coreLo k*Y≤X) (hh:X≤coreHi k*Y) :
    full B k X Y :=
  join_top H hk hX hY hl (initial_top H hk hX hY hh)

theorem hi_ge_ksub (hk:3≤k) : k-1≤coreHi k := by
  unfold coreHi
  rw [le_div_iff₀ (by linarith)]
  nlinarith

theorem next_tail_core (hk:3≤k) {X Y:ℝ} (_hX:0<X) (hY:0<Y)
    (hl:coreHi k*Y<X) (hh:X≤upper k*Y) :
    coreLo k*(X/(k*(k+1)))≤Y ∧ Y≤coreHi k*(X/(k*(k+1))) := by
  have hd:0<k*(k+1):=mul_pos (by linarith) (by linarith)
  have hL:0<coreLo k:=lt_of_lt_of_le zero_lt_one (lo_ge_one hk)
  have hU:0<upper k:=lt_trans (lt_of_lt_of_le zero_lt_one (lo_ge_one hk)) (lt_of_le_of_lt (lo_le_hi hk) (hi_lt_upper hk))
  have h1:coreLo k*upper k≤k*(k+1) :=
    (le_div_iff₀ hU).mp (upper_inverse_lo hk)
  constructor
  · rw [← mul_div_assoc,div_le_iff₀ hd]
    calc
      coreLo k*X≤coreLo k*(upper k*Y) := mul_le_mul_of_nonneg_left hh hL.le
      _ ≤ Y*(k*(k+1)) := by nlinarith [mul_le_mul_of_nonneg_right h1 hY.le]
  · rw [← mul_div_assoc,le_div_iff₀ hd]
    have h2:coreHi k*(k-1)=k*(k+1) := by
      unfold coreHi
      have hk1:k-1≠0:=by linarith
      field_simp
    have h3:(k-1)*Y≤X :=
      (mul_le_mul_of_nonneg_right (hi_ge_ksub hk) hY.le).trans hl.le
    have hhi:0≤coreHi k:=le_trans (by linarith :0≤k-1) (hi_ge_ksub hk)
    nlinarith [mul_le_mul_of_nonneg_left h3 hhi]

theorem full_swap {B:Set ℝ} {X Y:ℝ} :
    full B k X Y ↔ full B k Y X := by
  unfold full
  rw [weighted_swap B B X Y,add_comm X Y]

theorem full_upper_strip {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hl:coreHi k*Y<X) (hh:X≤upper k*Y) :
    full B k X Y := by
  let T:=X/(k*(k+1))
  have hT:0<T:=div_pos hX (mul_pos (by linarith) (by linarith))
  have hcore:=next_tail_core hk hX hY hl hh
  have ht:full B k T Y := full_swap.mpr (full_core H hk hY hT hcore.1 hcore.2)
  have hinit:Ioc 0 (X/k)⊆weighted B B X Y := by
    intro t ht'
    by_cases hsmall:t≤X/(k+1)
    · exact initial_next H hk hX hY hh ⟨ht'.1,hsmall⟩
    · have hg:=g_pos hk
      have hAX:X*g k≤A k*Y := by
        have e:=mul_le_mul_of_nonneg_right hh hg.le
        rw [ratio_upper hk] -- convert below
        rw [mul_assoc, mul_comm Y (g k), ← mul_assoc] at e
        exact e
      have he:X/(k+1)+A k*T=X*b k := by
        dsimp [T]
        unfold b
        ring
      have hmax:X/k≤X/(k+1)+A k*(T+Y) := by
        calc
          X/k = X*b k+X*g k := by rw [← g_identity hk]; ring
          _ ≤ X*b k+A k*Y := add_le_add_right hAX _
          _ = X/(k+1)+A k*(T+Y) := by rw [← he]; ring
      have hs:0<t-X/(k+1):=by linarith
      have hs':t-X/(k+1)≤A k*(T+Y):=by linarith [ht'.2]
      have hmem:t-X/(k+1)∈weighted B B T Y := by
        rw [ht]
        exact ⟨hs,hs'⟩
      have hfinal:=next_translate H hmem
      rwa [show X/(k+1)+(t-X/(k+1))=t by ring] at hfinal
  have hlow:coreLo k*Y≤X := (mul_le_mul_of_nonneg_right (lo_le_hi hk) hY.le).trans hl.le
  exact join_top H hk hX hY hlow hinit

theorem lower_tail_upper (hk:3≤k) {X Y:ℝ} (_hX:0<X) (_hY:0<Y)
    (hl:lower k*Y≤X) (hh:X<coreLo k*Y) :
    coreHi k*(X*r k)<Y ∧ Y≤upper k*(X*r k) := by
  have hp:=r_pos hk
  have he1:coreHi k*coreLo k*r k=1 := by
    rw [← lo_inverse_hi hk]
    field_simp [ne_of_gt hp]
  have he2:upper k*lower k*r k=1 := by
    rw [← lower_inverse_upper hk]
    field_simp [ne_of_gt hp]
  have hhi:0<coreHi k:=lt_of_lt_of_le (by linarith :0<k-1) (hi_ge_ksub hk)
  have hu:0<upper k:=lt_trans hhi (hi_lt_upper hk)
  constructor
  · calc
      coreHi k*(X*r k)<coreHi k*((coreLo k*Y)*r k) :=
        mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_right hh hp) hhi
      _ =Y := by linear_combination Y*he1
  · calc
      Y=upper k*((lower k*Y)*r k) := by linear_combination -Y*he2
      _ ≤ upper k*(X*r k) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hl hp.le) hu.le

theorem full_lower_strip {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hl:lower k*Y≤X) (hh:X<coreLo k*Y) :
    full B k X Y := by
  let T:=X*r k
  have hT:0<T:=mul_pos hX (r_pos hk)
  have htail:=lower_tail_upper hk hX hY hl hh
  have hfull:full B k T Y := full_swap.mpr (full_upper_strip H hk hY hT htail.1 htail.2)
  have hinit:=initial_top H hk hX hY
    (hh.le.trans (mul_le_mul_of_nonneg_right (lo_le_hi hk) hY.le))
  apply top_interval_fill hk H hX hY
  intro t ht
  by_cases hsmall:t≤X/k
  · exact hinit ⟨ht.1,hsmall⟩
  · have hs:0<t-X/k := by linarith
    have he:(X+Y)/k=X/k+Y/k:=add_div _ _ _
    have hsb:t-X/k≤Y/k := by linarith [ht.2]
    have hA:1/k≤A k := by linarith [w_identity hk,w_pos hk]
    have hmax:Y/k≤A k*(T+Y) := by
      calc
        Y/k=(1/k)*Y := by ring
        _ ≤ A k*Y := mul_le_mul_of_nonneg_right hA hY.le
        _ ≤ A k*(T+Y) := mul_le_mul_of_nonneg_left (by linarith) (A_pos hk).le
    have hmem:t-X/k∈weighted B B T Y := by
      rw [hfull]; exact ⟨hs,hsb.trans hmax⟩
    have hfinal:=top_translate H hmem
    rwa [show X/k+(t-X/k)=t by ring] at hfinal

theorem full_sufficient {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hl:lower k*Y≤X) (hh:X≤upper k*Y) :
    full B k X Y := by
  by_cases e:X<coreLo k*Y
  · exact full_lower_strip H hk hX hY hl e
  · by_cases e':X≤coreHi k*Y
    · exact full_core H hk hX hY (le_of_not_gt e) e'
    · exact full_upper_strip H hk hX hY (lt_of_not_ge e') hh

theorem full_necessary {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hXY:Y≤X) (hfull:full B k X Y) :
    lower k*Y≤X ∧ X≤upper k*Y := by
  have hA:1/k<A k := by linarith [w_identity hk,w_pos hk]
  have hbA:b k≤A k := by linarith [g_identity hk,g_pos hk]
  have hAp:0<A k:=A_pos hk
  have hg:=g_pos hk
  have hw:=w_pos hk
  have hmem1:(X+Y)/k∈weighted B B X Y := by
    rw [hfull]
    refine ⟨div_pos (add_pos hX hY) (by linarith),?_⟩
    calc
      (X+Y)/k=(1/k)*(X+Y) := by ring
      _ ≤ A k*(X+Y) := mul_le_mul_of_nonneg_right hA.le (by positivity)
  have hmem2:X/k∈weighted B B X Y := by
    rw [hfull]
    refine ⟨div_pos hX (by linarith),?_⟩
    calc
      X/k=(1/k)*X := by ring
      _ ≤ A k*X := mul_le_mul_of_nonneg_right hA.le hX.le
      _ ≤ A k*(X+Y) := mul_le_mul_of_nonneg_left (by linarith) hAp.le
  constructor
  · by_contra hn
    have hineq:X*w k<Y*g k := calc
      X*w k<(lower k*Y)*w k := mul_lt_mul_of_pos_right (lt_of_not_ge hn) hw
      _=Y*g k := by rw [ratio_lower hk]; ring
    have he:X*A k+Y*b k<(X+Y)/k := by
      calc
        X*A k+Y*b k=(X+Y)/k+X*w k-Y*g k := by
          rw [← w_identity hk,← g_identity hk]
          ring
        _ < (X+Y)/k := by linarith
    obtain ⟨x,hx,y,hy,e⟩:=hmem1
    have hxA: x≤A k:=(H.bounds hx).2
    have hyA: y≤A k:=(H.bounds hy).2
    rcases H.first_gap x hx with hxb|hxt
    · have hbound:X*x+Y*y≤X*b k+Y*A k :=
        add_le_add (mul_le_mul_of_nonneg_left hxb hX.le) (mul_le_mul_of_nonneg_left hyA hY.le)
      have e2:X*b k+Y*A k≤X*A k+Y*b k := by
        have h := mul_nonneg (sub_nonneg.mpr hXY) (sub_nonneg.mpr hbA)
        nlinarith
      linarith
    · rcases H.first_gap y hy with hyb|hyt
      · have hbound:X*x+Y*y≤X*A k+Y*b k :=
          add_le_add (mul_le_mul_of_nonneg_left hxA hX.le) (mul_le_mul_of_nonneg_left hyb hY.le)
        linarith
      · have hbound:X*(1/k)+Y*(1/k)<X*x+Y*y :=
          add_lt_add (mul_lt_mul_of_pos_left hxt hX) (mul_lt_mul_of_pos_left hyt hY)
        have heq:X*(1/k)+Y*(1/k)=(X+Y)/k := by ring
        linarith
  · by_contra hn
    have hineq:Y*A k<X*g k := calc
      Y*A k=(upper k*Y)*g k := by rw [ratio_upper hk]; ring
      _ < X*g k := mul_lt_mul_of_pos_right (lt_of_not_ge hn) hg
    have he:X*b k+Y*A k<X/k := by
      calc
        X*b k+Y*A k=X/k-X*g k+Y*A k := by rw [←g_identity hk]; ring
        _ < X/k := by linarith
    obtain ⟨x,hx,y,hy,e⟩:=hmem2
    rcases H.first_gap x hx with hxb|hxt
    · have hbound:X*x+Y*y≤X*b k+Y*A k :=
        add_le_add (mul_le_mul_of_nonneg_left hxb hX.le)
          (mul_le_mul_of_nonneg_left (H.bounds hy).2 hY.le)
      linarith
    · have hbound:X*(1/k)<X*x := mul_lt_mul_of_pos_left hxt hX
      have hypos:0<Y*y:=mul_pos hY (H.bounds hy).1
      have heq:X*(1/k)=X/k := by ring
      linarith

theorem equal_bounds_iff {B:Set ℝ} (H:SourceHyp B k) (hk:3≤k) {X Y:ℝ}
    (hX:0<X) (hY:0<Y) (hXY:Y≤X) :
    full B k X Y ↔ lower k*Y≤X ∧ X≤upper k*Y :=
  ⟨full_necessary H hk hX hY hXY,fun h=>full_sufficient H hk hX hY h.1 h.2⟩

def FirstSplit (B:Set ℝ) (k:ℝ) : Prop :=
  ∀x∈B,x≤b k ∨ ∃z∈B,x=1/k+r k*z

theorem deficit_nested_gap {B:Set ℝ} (H:SourceHyp B k) (hs:FirstSplit B k)
    (hk:3≤k) (n:ℕ) (x:ℝ) (hx:x∈B) :
    A k-x≤w k*r k^n ∨ (w k+g k)*r k^n≤A k-x := by
  induction n generalizing x with
  | zero =>
    rcases hs x hx with hlow|⟨z,hz,rfl⟩
    · right
      simp only [pow_zero,mul_one]
      linarith [w_identity hk,g_identity hk]
    · left
      simp only [pow_zero,mul_one]
      have hz0:0<z:=(H.bounds hz).1
      have he:=mul_pos (r_pos hk) hz0
      linarith [w_identity hk]
  | succ n ih =>
    rcases hs x hx with hlow|⟨z,hz,rfl⟩
    · right
      have hpow:r k^(n+1)≤1:=pow_le_one₀ (r_pos hk).le (r_lt_one hk).le
      have hδ:0≤w k+g k:=add_nonneg (w_pos hk).le (g_pos hk).le
      have he:=mul_le_mul_of_nonneg_left hpow hδ
      linarith [w_identity hk,g_identity hk]
    · have hiden:A k-(1/k+r k*z)=r k*(A k-z) := by linarith [A_fixed hk]
      rw [hiden,pow_succ]
      rcases ih z hz with hlo|hhi
      · left
        nlinarith [mul_le_mul_of_nonneg_left hlo (r_pos hk).le]
      · right
        nlinarith [mul_le_mul_of_nonneg_left hhi (r_pos hk).le]

theorem lower_monotone {k l:ℝ} (hk:3≤k) (hl:k<l) : lower k<lower l := by
  have h1:0<k+1:=by linarith
  have h2:0<l+1:=by linarith
  have he:lower l-lower k=(l-k)*(1-3/((k+1)*(l+1))) := by
    unfold lower
    field_simp
    ring
  have hp:3<(k+1)*(l+1) := by nlinarith
  have hf:0<1-3/((k+1)*(l+1)) :=
    sub_pos.mpr ((div_lt_iff₀ (mul_pos h1 h2)).mpr (by linarith))
  have hh:=mul_pos (sub_pos.mpr hl) hf
  linarith

theorem distinct_lower_product (k l:ℕ) (hk:3≤k) (hl:3≤l) (hne:k≠l) :
    1<lower k*lower l := by
  have mono : ∀ a b:ℕ,3≤a→a≤b→lower a≤lower b := by
    intro a b ha hab
    rcases lt_or_eq_of_le hab with hlt|rfl
    · exact (lower_monotone (by exact_mod_cast ha) (by exact_mod_cast hlt)).le
    · exact le_rfl
  have e3:lower 3=3/4 := by norm_num [lower]
  have e4:lower 4=8/5 := by norm_num [lower]
  rcases lt_or_gt_of_ne hne with h|h
  · have h1:=mono 3 k (by decide) hk
    have h2:=mono 4 l (by decide) (by omega)
    norm_num at h1 h2
    rw [e3] at h1; rw [e4] at h2
    have e:=mul_le_mul h1 h2 (by norm_num : 0≤(8/5:ℝ)) (by linarith : 0≤lower (k:ℝ))
    norm_num at e
    linarith
  · have h1:=mono 3 l (by decide) hl
    have h2:=mono 4 k (by decide) (by omega)
    norm_num at h1 h2
    rw [e3] at h1; rw [e4] at h2
    have e:=mul_le_mul h1 h2 (by norm_num : 0≤(8/5:ℝ)) (by linarith : 0≤lower (l:ℝ))
    norm_num at e
    rw [mul_comm]
    linarith

theorem ratio_window_nonempty (k l:ℕ) (hk:3≤k) (hl:3≤l) (hne:k≠l) :
    w l/g k < g l/w k := by
  have hk':3≤(k:ℝ):=by exact_mod_cast hk
  have hl':3≤(l:ℝ):=by exact_mod_cast hl
  have h:=distinct_lower_product k l hk hl hne
  have hwk:=w_pos hk'
  have hwl:=w_pos hl'
  have hgk:=g_pos hk'
  have hgl:=g_pos hl'
  apply (div_lt_div_iff₀ hgk hwk).mpr
  have e:=mul_lt_mul_of_pos_right h (mul_pos hwk hwl)
  rw [ratio_lower hk',ratio_lower hl']
  nlinarith

theorem deficit_window_gap {B D:Set ℝ} {k l X Y:ℝ}
    (HB:SourceHyp B k) (HD:SourceHyp D l) (hB:FirstSplit B k) (hD:FirstSplit D l)
    (hk:3≤k) (hl:3≤l) (hX:0<X) (hY:0<Y) (n m:ℕ)
    (hlo:w l/g k < (X*r k^n)/(Y*r l^m))
    (hhi:(X*r k^n)/(Y*r l^m)<g l/w k) :
    let L:=X*w k*r k^n+Y*w l*r l^m
    let U:=min (X*(w k+g k)*r k^n) (Y*(w l+g l)*r l^m)
    L<U ∧
      ∀ t∈Ioo (X*A k+Y*A l-U) (X*A k+Y*A l-L), t∉weighted B D X Y := by
  dsimp
  have hx:0<X*r k^n:=mul_pos hX (pow_pos (r_pos hk) _)
  have hy:0<Y*r l^m:=mul_pos hY (pow_pos (r_pos hl) _)
  have h1 := (div_lt_div_iff₀ (g_pos hk) hy).mp hlo
  have h2 := (div_lt_div_iff₀ hy (w_pos hk)).mp hhi
  constructor
  · rw [lt_min_iff]
    constructor <;> nlinarith
  · intro t ht hmem
    obtain ⟨x,hxB,y,hyD,e⟩:=hmem
    have dx:0≤A k-x:=sub_nonneg.mpr (HB.bounds hxB).2
    have dy:0≤A l-y:=sub_nonneg.mpr (HD.bounds hyD).2
    have hdef:X*A k+Y*A l-t=X*(A k-x)+Y*(A l-y) := by rw [e]; ring
    have hlow:X*w k*r k^n+Y*w l*r l^m < X*(A k-x)+Y*(A l-y) := by
      rw [←hdef]; linarith [ht.2]
    have hhigh:X*(A k-x)+Y*(A l-y) < min (X*(w k+g k)*r k^n) (Y*(w l+g l)*r l^m) := by
      rw [←hdef]; linarith [ht.1]
    rcases deficit_nested_gap HB hB hk n x hxB with hxb|hxb
    · rcases deficit_nested_gap HD hD hl m y hyD with hyb|hyb
      · nlinarith [mul_le_mul_of_nonneg_left hxb hX.le,mul_le_mul_of_nonneg_left hyb hY.le]
      · have hhh:=hhigh.trans_le (min_le_right _ _)
        nlinarith [mul_le_mul_of_nonneg_left hyb hY.le,mul_nonneg hX.le dx]
    · have hhh:=hhigh.trans_le (min_le_left _ _)
      nlinarith [mul_le_mul_of_nonneg_left hxb hX.le,mul_nonneg hY.le dy]

structure GapHyp (B:Set ℝ) (k:ℝ) : Prop where
  tiny : ∀e:ℝ,0<e→∃x∈B,0<x ∧ x<e
  gap_length : ∀u v:ℝ,0≤u→u<v→v≤A k→(¬∃x∈B,u<x ∧ x<v)→
    v-u≤g k ∧ (v-u=g k→u∈B)

theorem thickening_iff {B:Set ℝ} (H:SourceHyp B k) (G:GapHyp B k)
    (hk:3≤k) {V Q:ℝ} (hV:0<V) (hQ:0<Q) :
    weighted (Ioc 0 V) B 1 Q=Ioc 0 (V+Q*A k) ↔ Q*g k≤V := by
  constructor
  · intro h
    by_contra hn
    have hmem:Q/k∈weighted (Ioc 0 V) B 1 Q := by
      rw [h]
      refine ⟨div_pos hQ (by linarith),?_⟩
      have ha:1/k≤A k := by linarith [w_identity hk,w_pos hk]
      have e:=mul_le_mul_of_nonneg_left ha hQ.le
      have e1:Q/k=Q*(1/k):=by ring
      linarith
    obtain ⟨x,hx,y,hy,e⟩:=hmem
    rcases H.first_gap y hy with hyb|hyt
    · have h1:=mul_le_mul_of_nonneg_left hyb hQ.le
      have h2:Q*(1/k-b k)=Q*g k := congrArg (fun z:ℝ=>Q*z) (g_identity hk)
      have he:Q/k=Q*(1/k):=by ring
      have h3: x≤V:=hx.2
      nlinarith
    · have h1:=mul_lt_mul_of_pos_left hyt hQ
      have he:Q/k=Q*(1/k):=by ring
      have h3:0<x:=hx.1
      nlinarith
  · intro h
    apply Set.Subset.antisymm
    · rintro t ⟨x,hx,y,hy,rfl⟩
      have hy' := H.bounds hy
      refine ⟨by simp only [one_mul]; exact add_pos hx.1 (mul_pos hQ hy'.1),?_⟩
      simp only [one_mul]
      exact add_le_add hx.2 (mul_le_mul_of_nonneg_left hy'.2 hQ.le)
    · intro t ht
      have ht0:0<t:=ht.1
      have htmax:t≤V+Q*A k:=ht.2
      by_cases htv:t≤V
      · obtain ⟨y,hy,hy0,hylt⟩:=G.tiny (t/Q) (div_pos ht0 hQ)
        have hQy:Q*y<t := by
          have e: y*Q<t := (lt_div_iff₀ hQ).mp hylt
          rwa [mul_comm] at e
        refine ⟨t-Q*y,⟨by linarith,?_⟩,y,hy,by ring⟩
        have :=mul_pos hQ hy0
        linarith
      · by_cases htA:Q*A k<t
        · exact ⟨t-Q*A k,⟨by linarith,by linarith⟩,A k,H.maxmem,by ring⟩
        · let u:ℝ:=(t-V)/Q
          let v:ℝ:=t/Q
          have hu:0<u:=div_pos (by linarith) hQ
          have huv:u<v := by dsimp [u,v]; exact div_lt_div_of_pos_right (by linarith) hQ
          have hv:v≤A k := by dsimp [v]; rw [div_le_iff₀ hQ]; nlinarith
          have hlen:v-u=V/Q := by dsimp [v,u]; ring
          have hlg:g k≤v-u := by
            rw [hlen,le_div_iff₀ hQ]
            nlinarith
          have hex:∃y∈B,u≤y ∧ y<v := by
            by_cases he:∃y∈B,u<y ∧ y<v
            · obtain ⟨y,hy,huy,hyv⟩:=he
              exact ⟨y,hy,huy.le,hyv⟩
            · obtain ⟨hh,hh'⟩:=G.gap_length u v hu.le huv hv he
              exact ⟨u,hh' (le_antisymm hh hlg),le_rfl,huv⟩
          obtain ⟨y,hy,huy,hyv⟩:=hex
          refine ⟨t-Q*y,⟨?_,?_⟩,y,hy,by ring⟩
          · dsimp [v] at hyv
            have he: y*Q<t := (lt_div_iff₀ hQ).mp hyv
            nlinarith
          · dsimp [u] at huy
            have he:t-V≤y*Q := (div_le_iff₀ hQ).mp huy
            nlinarith

theorem two_intervals (X Y:ℝ) (hX:0<X) (hY:0<Y) :
    weighted (Ioc 0 1) (Ioc 0 1) X Y=Ioc 0 (X+Y) := by
  apply Set.Subset.antisymm
  · rintro t ⟨x,hx,y,hy,rfl⟩
    exact ⟨add_pos (mul_pos hX hx.1) (mul_pos hY hy.1),
      by nlinarith [mul_le_mul_of_nonneg_left hx.2 hX.le,mul_le_mul_of_nonneg_left hy.2 hY.le]⟩
  · intro t ht
    let u:=t/(X+Y)
    have hu:u∈Ioc 0 1 := by
      refine ⟨div_pos ht.1 (add_pos hX hY),?_⟩
      dsimp [u]
      rw [div_le_iff₀ (add_pos hX hY),one_mul]
      exact ht.2
    refine ⟨u,hu,u,hu,?_⟩
    dsimp [u]
    field_simp

end
end Luroth

#print axioms Luroth.denom_pos
#print axioms Luroth.A_pos
#print axioms Luroth.A_lt_one
#print axioms Luroth.r_pos
#print axioms Luroth.r_lt_one
#print axioms Luroth.A_fixed
#print axioms Luroth.w_identity
#print axioms Luroth.g_pos
#print axioms Luroth.g_identity
#print axioms Luroth.w_pos
#print axioms Luroth.ratio_lower
#print axioms Luroth.ratio_upper
#print axioms Luroth.lo_le_hi
#print axioms Luroth.lower_lt_lo
#print axioms Luroth.hi_lt_upper
#print axioms Luroth.lo_ge_one
#print axioms Luroth.next_upper_bound
#print axioms Luroth.upper_inverse_lo
#print axioms Luroth.upper_inverse_hi
#print axioms Luroth.lower_inverse_upper
#print axioms Luroth.lo_inverse_hi
#print axioms Luroth.weighted_swap
#print axioms Luroth.weighted_bound
#print axioms Luroth.weighted_max
#print axioms Luroth.top_translate
#print axioms Luroth.next_translate
#print axioms Luroth.top_both
#print axioms Luroth.top_interval_fill
#print axioms Luroth.endpoint_admissible
#print axioms Luroth.endpoint_fill
#print axioms Luroth.endpoint_ratio
#print axioms Luroth.initial_top
#print axioms Luroth.initial_next
#print axioms Luroth.top_residual
#print axioms Luroth.join_top
#print axioms Luroth.full_core
#print axioms Luroth.hi_ge_ksub
#print axioms Luroth.next_tail_core
#print axioms Luroth.full_swap
#print axioms Luroth.full_upper_strip
#print axioms Luroth.lower_tail_upper
#print axioms Luroth.full_lower_strip
#print axioms Luroth.full_sufficient
#print axioms Luroth.full_necessary
#print axioms Luroth.equal_bounds_iff
#print axioms Luroth.deficit_nested_gap
#print axioms Luroth.lower_monotone
#print axioms Luroth.distinct_lower_product
#print axioms Luroth.ratio_window_nonempty
#print axioms Luroth.deficit_window_gap
#print axioms Luroth.thickening_iff
#print axioms Luroth.two_intervals
