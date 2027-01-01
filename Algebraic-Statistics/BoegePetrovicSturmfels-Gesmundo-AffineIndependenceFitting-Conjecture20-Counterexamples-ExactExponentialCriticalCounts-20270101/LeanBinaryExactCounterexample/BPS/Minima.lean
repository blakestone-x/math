import BPS.Binary
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.MetricSpace.ProperSpace.Real
open scoped BigOperators
namespace BPS

noncomputable def dist3 (p : ℝ×ℝ×ℝ) := distance p.1 p.2.1 p.2.2

theorem distance_nonneg (x y z : ℝ) : 0≤distance x y z := by unfold distance; positivity

theorem product_norm (x y z : ℝ) : ∑ i : Bool,∑ j : Bool,∑ k : Bool,(product x y z i j k)^2 = q x*q y*q z/8 := by
  unfold product factor q
  simp
  ring

theorem data_norm : (∑ i : Bool,∑ j : Bool,∑ k : Bool,(data i j k)^2)=499/2048 := by
  norm_num [data,Fintype.sum_bool]

theorem norm_bound (x y z : ℝ) : q x*q y*q z≤16*distance x y z+16*(499/2048) := by
  have h (i j k : Bool) : (product x y z i j k)^2≤2*(product x y z i j k-data i j k)^2+2*(data i j k)^2 := by
    nlinarith [sq_nonneg (product x y z i j k-2*data i j k)]
  have H := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => Finset.sum_le_sum (s:=Finset.univ) (fun j _ =>
    Finset.sum_le_sum (s:=Finset.univ) (fun k _ =>h i j k)))
  simp only [Finset.sum_add_distrib,←Finset.mul_sum,product_norm,data_norm] at H
  change q x*q y*q z/8≤2*distance x y z+2*(499/2048) at H
  linarith

theorem coordinate_bound_of_distance (x y z : ℝ) (h : distance x y z≤distance 0 0 0) :
    |x|≤10 ∧ |y|≤10 ∧ |z|≤10 := by
  have h0 := norm_bound x y z
  have h1 : distance 0 0 0=243/2048 := by
    have he := distance_formula 0 0 0
    norm_num [reduced,q] at he
    linarith
  have hb : q x*q y*q z≤16 := by linarith
  have nx (a b c : ℝ) : a^2≤q a*q b*q c := by
    have H1 := mul_le_mul_of_nonneg_left (q_ge_one b) (q_pos a).le
    have H2 := mul_le_mul_of_nonneg_left (q_ge_one c) (mul_nonneg (q_pos a).le (q_pos b).le)
    unfold q at H1 H2 ⊢
    linarith
  have hx := nx x y z
  have hy := nx y x z
  have hz := nx z x y
  rw [mul_comm (q y) (q x)] at hy
  have hz' : z^2≤q x*q y*q z := by convert hz using 1 ; ring
  constructor
  · rw [abs_le]; constructor <;> nlinarith
  constructor
  · rw [abs_le]; constructor <;> nlinarith
  · rw [abs_le]; constructor <;> nlinarith

theorem global_min_exists : ∃p : ℝ×ℝ×ℝ,∀r,dist3 p≤dist3 r := by
  let S : Set (ℝ×ℝ×ℝ) := Set.Icc (-10) 10 ×ˢ (Set.Icc (-10) 10 ×ˢ Set.Icc (-10) 10)
  have hs : IsCompact S := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  have h0 : (0,0,0) ∈ S := by norm_num [S]
  have hc : Continuous dist3 := by
    have he : dist3=fun p=>(reduced (9/16) p.1 p.2.1 p.2.2+499/256)/8 := by funext p; unfold dist3; linarith [distance_formula p.1 p.2.1 p.2.2]
    rw [he]
    unfold reduced q
    fun_prop
  obtain ⟨p,hp,hmin⟩ := hs.exists_isMinOn ⟨(0,0,0),h0⟩ hc.continuousOn
  refine ⟨p,fun r=>?_⟩
  by_cases hr : r∈S
  · exact hmin hr
  · have ht : dist3 (0,0,0)<dist3 r := by
      by_contra! H
      have H' := coordinate_bound_of_distance r.1 r.2.1 r.2.2 H
      exact hr ⟨abs_le.mp H'.1,abs_le.mp H'.2.1,abs_le.mp H'.2.2⟩
    exact (hmin h0).trans ht.le

theorem minimum_is_critical (p : ℝ×ℝ×ℝ) (hp : ∀r,dist3 p≤dist3 r) : critical p.1 p.2.1 p.2.2 := by
  have hx : IsLocalMin (fun a=>distance a p.2.1 p.2.2) p.1 := Filter.Eventually.of_forall (fun a=>hp (a,p.2))
  have hy : IsLocalMin (fun a=>distance p.1 a p.2.2) p.2.1 := Filter.Eventually.of_forall (fun a=>hp (p.1,a,p.2.2))
  have hz : IsLocalMin (fun a=>distance p.1 p.2.1 a) p.2.2 := Filter.Eventually.of_forall (fun a=>hp (p.1,p.2.1,a))
  exact ⟨hx.deriv_eq_zero,hy.deriv_eq_zero,hz.deriv_eq_zero⟩

noncomputable def r : ℝ := root (9/16)
theorem r_pos : 0<r := root_pos (by norm_num)
theorem r_lt_one : r<1 := by
  have H := root_sq (t:=9/16) (by norm_num)
  have H2 := Real.sq_sqrt (show 0≤2*(9/16:ℝ) by norm_num)
  unfold r
  nlinarith [Real.sqrt_nonneg (2*(9/16:ℝ)),root_pos (t:=9/16) (by norm_num)]

theorem all_positive_factors_at_critical {x y z : ℝ} (h : critical x y z) :
    ∀i j k,0<factor x i ∧ 0<factor y j ∧ 0<factor z k := by
  rw [exact_critical_points] at h
  have H1 := r_pos
  have H2 := r_lt_one
  unfold r at H1 H2
  have hp (a : ℝ) (ha : -1<a ∧ a<1) (i : Bool) : 0<factor a i := by
    cases i <;> simp [factor] <;> linarith [ha.1,ha.2]
  intro i j k
  rcases h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩
  · exact ⟨hp 0 (by norm_num) i,hp 0 (by norm_num) j,hp 0 (by norm_num) k⟩
  · exact ⟨hp _ (by constructor <;> linarith) i,hp _ (by constructor <;> linarith) j,hp _ (by constructor <;> linarith) k⟩
  · exact ⟨hp _ (by constructor <;> linarith) i,hp _ (by constructor <;> linarith) j,hp _ (by constructor <;> linarith) k⟩

theorem equal_both_values : distance r r r=distance (-r) (-r) (-r) := by
  have H1 := distance_formula r r r
  have H2 := distance_formula (-r) (-r) (-r)
  unfold reduced q at *
  nlinarith

theorem strictly_better_than_origin : distance r r r<distance 0 0 0 := by
  have hr := root_sq (t:=9/16) (by norm_num)
  change r^2=Real.sqrt (2*(9/16:ℝ))-1 at hr
  have hq : q r=Real.sqrt (2*(9/16:ℝ)) := by unfold q; linarith
  have hq2 : (q r)^2=2*(9/16:ℝ) := by rw [hq]; exact Real.sq_sqrt (by norm_num)
  have hp : 0<(q r-1)^2*(2*q r+1) := by
    have hs : 0<r^2 := sq_pos_of_pos r_pos
    have H : 0<q r-1 := by unfold q; linarith
    exact mul_pos (sq_pos_of_pos H) (by linarith [q_pos r])
  have hfreq : reduced (9/16) r r r+1=-(q r-1)^2*(2*q r+1) := by
    unfold reduced
    have hr2 : r*r=q r-1 := by unfold q; ring
    rw [hr2]
    -- reduce the three identical terms
    have hA : 3*(9/16:ℝ)=(3/2)*(q r)^2 := by linarith
    have hM := congrArg (fun v : ℝ => v*(q r-1)) hq2
    nlinarith [hM]
  have H1 := distance_formula r r r
  have H2 := distance_formula 0 0 0
  norm_num [reduced,q] at H2
  linarith

theorem exact_global_minimizers (p : ℝ×ℝ×ℝ) :
    (∀s,dist3 p≤dist3 s) ↔ p=(r,r,r) ∨ p=(-r,-r,-r) := by
  obtain ⟨u,hu⟩ := global_min_exists
  have hcrit := minimum_is_critical u hu
  rw [exact_critical_points] at hcrit
  have hnot : ¬(u.1=0 ∧ u.2.1=0 ∧ u.2.2=0) := by
    rintro ⟨h1,h2,h3⟩
    have H := hu (r,r,r)
    unfold dist3 at H
    rw [h1,h2,h3] at H
    exact (not_le_of_gt strictly_better_than_origin) H
  have hu' : dist3 (r,r,r)=dist3 u := by
    rcases hcrit with h|⟨h1,h2,h3⟩|⟨h1,h2,h3⟩
    · exact (hnot h).elim
    · unfold dist3; rw [h1,h2,h3]; rfl
    · unfold dist3; rw [h1,h2,h3]; exact equal_both_values
  have hpos : ∀s,dist3 (r,r,r)≤dist3 s := by intro s; rw [hu']; exact hu s
  have hneg : ∀s,dist3 (-r,-r,-r)≤dist3 s := by intro s; exact (show dist3 (-r,-r,-r)=dist3 (r,r,r) from equal_both_values.symm).le.trans (hpos s)
  constructor
  · intro hp
    have hc := minimum_is_critical p hp
    rw [exact_critical_points] at hc
    rcases hc with ⟨h1,h2,h3⟩|⟨h1,h2,h3⟩|⟨h1,h2,h3⟩
    · have H := hp (r,r,r); unfold dist3 at H; rw [h1,h2,h3] at H
      exact (not_le_of_gt strictly_better_than_origin H).elim
    · exact Or.inl (Prod.ext h1 (Prod.ext h2 h3))
    · exact Or.inr (Prod.ext h1 (Prod.ext h2 h3))
  · rintro (rfl|rfl)
    · exact hpos
    · exact hneg

end BPS

#print axioms BPS.distance_nonneg
#print axioms BPS.product_norm
#print axioms BPS.data_norm
#print axioms BPS.norm_bound
#print axioms BPS.coordinate_bound_of_distance
#print axioms BPS.global_min_exists
#print axioms BPS.minimum_is_critical
#print axioms BPS.r_pos
#print axioms BPS.r_lt_one
#print axioms BPS.all_positive_factors_at_critical
#print axioms BPS.equal_both_values
#print axioms BPS.strictly_better_than_origin
#print axioms BPS.exact_global_minimizers
