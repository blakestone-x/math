import HamiltonScreen
import HamiltonLarge
import SharpPartition
open ProjectiveTiling
namespace HamiltonScreen
theorem sqrt_compare (a b:ℝ) (ha:0≤a) (hb:0≤b) (h:a^2<b^2) : a<b := by
  by_contra! hh
  nlinarith [mul_nonneg (sub_nonneg.mpr hh) (add_nonneg ha hb)]

variable {F K : Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
theorem partition_of_cover {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hn:Module.finrank K F=r+2)
    (h:cover (Fintype.card K) (r+2)=true)
    (hd:(r+3)∣((Fintype.card F-1)/(Fintype.card K-1))) :
    hasProjectiveCircuitPartition K F (r+3) := by
  let q:=Fintype.card K
  let n:=r+2
  let k:=r+3
  let Q:=Fintype.card F
  let L:=q^(n-2)
  have hq : (0:ℝ)<q := by positivity
  have hk : (0:ℝ)<k := by positivity
  have hQ : Q=q^n := by
    change Fintype.card F=Fintype.card K^(r+2)
    rw [←hn]
    exact Module.card_eq_pow_finrank (K:=K)
  have hQ0 : (0:ℝ)≤Q := by positivity
  have hs := Real.sq_sqrt hQ0
  have hs0 := Real.sqrt_nonneg (Q:ℝ)
  have hL : Q=L*q^2 := by
    rw [hQ,show L=q^(n-2) from rfl,←pow_add,show n-2+2=n by omega]
  have hLR : (L:ℝ)=(Q:ℝ)/(q:ℝ)^2 := by
    apply (eq_div_iff (by positivity)).mpr
    exact_mod_cast hL.symm
  change cover q n=true at h
  simp only [cover,Bool.or_eq_true,decide_eq_true_eq,HamiltonScreen.Q,HamiltonScreen.L] at h
  rw [←hQ] at h
  change ((16*q^4*k^4<Q) ∨
       ((Q-1)^2>Q*k^2 ∧ k^2*Q<L^2 ∧ (L^2+k^2*Q)^2>(L*(2*k+k^2))^2*Q)) ∨
       ((Q-1)^2>Q*k^2 ∧ 0<A q n ∧ (A q n)^2>n^2*k^2*Q) at h
  rcases h with (h1|⟨hbig,hpos,h2⟩)|⟨hbig,hpos,h3⟩
  · have hR : (16:ℝ)*(q:ℝ)^4*(k:ℝ)^4<(Q:ℝ) := by exact_mod_cast h1
    have ht : (4:ℝ)*(q:ℝ)^2*(k:ℝ)^2<Real.sqrt (Q:ℝ) := by
      apply sqrt_compare _ _ (by positivity) hs0
      rw [hs]
      nlinarith
    exact (high_rank_projective_iff (p:=p) ht).mpr ⟨hd,by omega⟩
  · have hposR : (k:ℝ)^2*(Q:ℝ)<(L:ℝ)^2 := by exact_mod_cast hpos
    have hpos' : (k:ℝ)*Real.sqrt (Q:ℝ)<(L:ℝ) := by
      apply sqrt_compare _ _ (by positivity) (by positivity)
      rwa [mul_pow,hs]
    have hr0 : 0 < (L:ℝ)/(k:ℝ)-Real.sqrt (Q:ℝ) := by
      rw [sub_pos,lt_div_iff₀ hk]
      nlinarith
    have h2R : ((L:ℝ)*(2*(k:ℝ)+(k:ℝ)^2))^2*(Q:ℝ) < ((L:ℝ)^2+(k:ℝ)^2*Q)^2 := by exact_mod_cast h2
    have h2' : (L:ℝ)*(2*(k:ℝ)+(k:ℝ)^2)*Real.sqrt (Q:ℝ) < (L:ℝ)^2+(k:ℝ)^2*Q := by
      apply sqrt_compare _ _ (by positivity) (by positivity)
      rwa [mul_pow,hs]
    have ht : Real.sqrt (Q:ℝ)*(L:ℝ) < ((L:ℝ)/(k:ℝ)-Real.sqrt (Q:ℝ))^2 := by
      rw [show (L:ℝ)/k-Real.sqrt (Q:ℝ)=((L:ℝ)-(k:ℝ)*Real.sqrt (Q:ℝ))/(k:ℝ) by field_simp]
      rw [div_pow,lt_div_iff₀ (by positivity : 0<(k:ℝ)^2)]
      nlinarith [show ((k:ℝ)*Real.sqrt (Q:ℝ))^2=(k:ℝ)^2*(Q:ℝ) by rw [mul_pow,hs]]
    rw [hLR] at hr0 ht
    exact sharp_rank_projective_partition (p:=p) (by rw [point_card]; exact hd) (by omega) hbig hr0 ht
  · have hA0 : 1+n*q^(n-1)≤Q := by
      unfold A HamiltonScreen.Q at hpos
      rw [←hQ] at hpos
      omega
    have hAcast : (A q n:ℝ)=(Q:ℝ)-1-(n:ℝ)*(q:ℝ)^(n-1) := by
      unfold A HamiltonScreen.Q
      rw [←hQ,Nat.cast_sub hA0]
      push_cast
      ring
    have hApos : (0:ℝ)<A q n := by exact_mod_cast hpos
    have hR : (n:ℝ)^2*(k:ℝ)^2*(Q:ℝ)<(A q n:ℝ)^2 := by exact_mod_cast h3
    have hA : (n:ℝ)*(k:ℝ)*Real.sqrt (Q:ℝ)<(A q n:ℝ) := by
      apply sqrt_compare _ _ (by positivity) hApos.le
      rwa [mul_pow,mul_pow,hs]
    rw [hAcast] at hA
    have ht : (Q:ℝ)-1>(n:ℝ)*(q:ℝ)^(r+1)+(n:ℝ)*(k:ℝ)*Real.sqrt (Q:ℝ) := by
      rw [show r+1=n-1 by omega]
      linarith
    exact HamiltonLarge.hamilton_partition (p:=p) hn (by rw [point_card]; exact hd) hbig ht
#print axioms partition_of_cover
end HamiltonScreen
