import ResetVariation
open Set Filter
open scoped Topology BigOperators
namespace ResetOdds
noncomputable section
open ResetVariation
def logOdds (A B : Finset ℝ) (a t : ℝ) : ℝ :=
  (a/2)*Real.log t+(∑γ∈B,Real.log (1-γ*t))-(∑γ∈A,Real.log (1-γ*t))
theorem pole_nonzero {γ t:ℝ} (hγ:0<γ∧γ<1) (ht:t∈Set.Ioo (0:ℝ) 1) : 1-γ*t≠0 := by
  have h:γ*t<1 := by nlinarith [mul_lt_mul_of_pos_left ht.2 hγ.1]
  linarith
theorem log_term_deriv {γ t:ℝ} (hγ:0<γ∧γ<1) (ht:t∈Ioo 0 1) :
    HasDerivAt (fun x=>Real.log (1-γ*x)) (-(γ/(1-γ*t))) t := by
  have h:HasDerivAt (fun x:ℝ=>1-γ*x) (-γ) t := by
    convert (hasDerivAt_const t (1:ℝ)).sub ((hasDerivAt_id t).const_mul γ) using 1
    simp
  convert (Real.hasDerivAt_log (pole_nonzero hγ ht)).comp t h using 1
  simp [div_eq_mul_inv]
  ring
theorem logOdds_deriv (A B:Finset ℝ) (a t:ℝ) (hA:∀ γ∈A,0<γ∧γ<1) (hB:∀γ∈B,0<γ∧γ<1) (ht:t∈Ioo 0 1) :
    HasDerivAt (logOdds A B a) (spectralF A B a t) t := by
  have h1 := (Real.hasDerivAt_log (ne_of_gt ht.1)).const_mul (a/2)
  have h2 := HasDerivAt.sum (u:=B) (fun γ hγ=>log_term_deriv (hB γ hγ) ht)
  have h3 := HasDerivAt.sum (u:=A) (fun γ hγ=>log_term_deriv (hA γ hγ) ht)
  convert (h1.add h2).sub h3 using 1
  · ext x
    simp [logOdds,Pi.add_apply,Pi.sub_apply,Finset.sum_apply]
  · unfold spectralF
    rw [Finset.sum_neg_distrib,Finset.sum_neg_distrib]
    ring
theorem analytic_sum {ι:Type*} (S:Finset ι) (f:ι→ℝ→ℝ) (t:ℝ)
    (h:∀ i∈S,AnalyticAt ℝ (f i) t) : AnalyticAt ℝ (fun x=>∑i∈S,f i x) t := by
  classical
  induction S using Finset.induction_on with
  | empty=>simpa using (analyticAt_const (𝕜:=ℝ) (v:=(0:ℝ)) (x:=t))
  | @insert i S hi ih =>
    simp only [Finset.sum_insert hi] 
    exact (h i (Finset.mem_insert_self _ _)).add (ih (fun j hj=>h j (Finset.mem_insert_of_mem hj)))
theorem rationalPole_analytic {γ t:ℝ} (hγ:0<γ∧γ<1) (ht:t∈Ioo 0 1) :
    AnalyticAt ℝ (fun x=>γ/(1-γ*x)) t := by
  have hi:AnalyticAt ℝ (fun x:ℝ=>x) t := analyticAt_id
  exact analyticAt_const.div (analyticAt_const.sub (analyticAt_const.mul hi)) (pole_nonzero hγ ht)
theorem spectralF_analytic (A B:Finset ℝ) (a:ℝ) (hA:∀ γ∈A,0<γ∧γ<1) (hB:∀γ∈B,0<γ∧γ<1) :
    AnalyticOnNhd ℝ (spectralF A B a) (Set.Ioo (0:ℝ) 1) := by
  intro t ht
  have hi:AnalyticAt ℝ (fun x:ℝ=>x) t := analyticAt_id
  have h1:AnalyticAt ℝ (fun x:ℝ=>a/(2*x)) t :=
    analyticAt_const.div (analyticAt_const.mul hi) (by change (2:ℝ)*t≠0; exact mul_ne_zero (by norm_num) (ne_of_gt ht.1))
  have h2 := analytic_sum A (fun γ x=>γ/(1-γ*x)) t (fun γ hγ=>rationalPole_analytic (hA γ hγ) ht)
  have h3 := analytic_sum B (fun γ x=>γ/(1-γ*x)) t (fun γ hγ=>rationalPole_analytic (hB γ hγ) ht)
  exact (h1.add h2).sub h3
theorem isolated_zeros {F : ℝ→ℝ} (hF:AnalyticOnNhd ℝ F (Ioo 0 1))
    {v x:ℝ} (hv:v∈Ioo 0 1) (hn:F v≠0) (hx:x∈Ioo 0 1) :
    ∃ ε>0,∀ y:ℝ, y≠x → |y-x|<ε → F y≠0 := by
  rcases (hF x hx).eventually_eq_zero_or_eventually_ne_zero with h|h
  · have eq := hF.eqOn_of_preconnected_of_eventuallyEq (g:=fun _=>0)
      (fun _ _=>analyticAt_const) isPreconnected_Ioo hx h
    exact False.elim (hn (eq hv))
  · rw [eventually_nhdsWithin_iff] at h
    obtain ⟨ε,hε,hh⟩ := Metric.eventually_nhds_iff.mp h
    refine ⟨ε,hε,?_⟩
    intro y hy hdist
    exact hh (by simpa [Real.dist_eq] using hdist) (by simpa using hy)
theorem derivative_moves_right {f:ℝ→ℝ} {x b d:ℝ}
    (h:HasDerivAt f d x) (hd:0<d) (hxb:x<b) : ∃ y∈Ioo x b, f x<f y := by
  have ev := h.tendsto_slope.eventually (Ioi_mem_nhds hd)
  rw [eventually_nhdsWithin_iff] at ev
  obtain ⟨ε,hε,hh⟩ := Metric.eventually_nhds_iff.mp ev
  obtain ⟨y,hxy,hy⟩ := exists_between (lt_min hxb (by linarith : x<x+ε))
  have hyb:=lt_of_lt_of_le hy (min_le_left b (x+ε))
  have hdist:dist y x<ε := by rw [Real.dist_eq,abs_of_pos (by linarith)]; exact by linarith [lt_of_lt_of_le hy (min_le_right b (x+ε))]
  have hsl:0<slope f x y := hh hdist (by simp [ne_of_gt hxy])
  rw [slope_def_field] at hsl
  have hn:0<f y-f x := ((div_pos_iff.mp hsl).resolve_right (by intro h0; linarith [h0.2])).1
  exact ⟨y,⟨hxy,hyb⟩,by linarith⟩
theorem derivative_moves_left {f:ℝ→ℝ} {a x d:ℝ}
    (h:HasDerivAt f d x) (hd:d<0) (hax:a<x) : ∃ y∈Ioo a x, f x<f y := by
  have ev := h.tendsto_slope.eventually (Iio_mem_nhds hd)
  rw [eventually_nhdsWithin_iff] at ev
  obtain ⟨ε,hε,hh⟩ := Metric.eventually_nhds_iff.mp ev
  obtain ⟨y,hy,hxy⟩ := exists_between (max_lt hax (by linarith : x-ε<x))
  have hay:=lt_of_le_of_lt (le_max_left a (x-ε)) hy
  have hdist:dist y x<ε := by rw [Real.dist_eq,abs_of_neg (by linarith)]; exact by linarith [lt_of_le_of_lt (le_max_right a (x-ε)) hy]
  have hsl:slope f x y<0 := hh hdist (by simp [ne_of_lt hxy])
  rw [slope_def_field] at hsl
  have hn:0<f y-f x := ((div_neg_iff.mp hsl).resolve_right (by intro h0; linarith [h0.2])).1
  exact ⟨y,⟨hay,hxy⟩,by linarith⟩
def StrictMax (f:ℝ→ℝ) (x:ℝ) : Prop :=
  ∃ ε>0,∀ y:ℝ, y≠x → |y-x|<ε → f y<f x
def StrictMin (f:ℝ→ℝ) (x:ℝ) : Prop := StrictMax (fun y=> -f y) x
theorem strict_max_between {f F:ℝ→ℝ} {a b:ℝ}
    (ha:a∈Ioo 0 1) (hb:b∈Ioo 0 1) (hab:a<b)
    (hder:∀ x∈Ioo 0 1,HasDerivAt f (F x) x)
    (hF:AnalyticOnNhd ℝ F (Ioo 0 1)) (hp:0<F a) (hn:F b<0) :
    ∃ x∈Ioo a b, StrictMax f x := by
  have hc:∀ u v:ℝ,u∈Icc a b→v∈Icc a b→ContinuousOn f (Icc u v) := by
    intro u v hu hv y hy
    exact (hder y ⟨by linarith [hu.1,hy.1,ha.1],by linarith [hv.2,hy.2,hb.2]⟩).continuousAt.continuousWithinAt
  obtain ⟨x,hx,hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr hab.le)
    (hc a b ⟨le_rfl,hab.le⟩ ⟨hab.le,le_rfl⟩)
  have hx1:a<x := by
    by_contra! h
    have e:x=a := le_antisymm h hx.1
    subst x
    obtain ⟨y,hy,hyf⟩ := derivative_moves_right (hder a ha) hp hab
    exact not_lt_of_ge (hmax ⟨hy.1.le,hy.2.le⟩) hyf
  have hx2:x<b := by
    by_contra! h
    have e:x=b := le_antisymm hx.2 h
    subst x
    obtain ⟨y,hy,hyf⟩ := derivative_moves_left (hder b hb) hn hab
    exact not_lt_of_ge (hmax ⟨hy.1.le,hy.2.le⟩) hyf
  obtain ⟨ε,hε,hiso⟩ := isolated_zeros hF ha (ne_of_gt hp)
    (show x∈Ioo 0 1 from ⟨by linarith [ha.1],by linarith [hb.2]⟩)
  refine ⟨x,⟨hx1,hx2⟩,min ε (min (x-a) (b-x)),lt_min hε (lt_min (by linarith) (by linarith)),?_⟩
  intro y hy hd
  have hsmall:=lt_of_lt_of_le hd (min_le_left ε (min (x-a) (b-x)))
  have hdist:=lt_min_iff.mp (lt_of_lt_of_le hd (min_le_right ε (min (x-a) (b-x))))
  have hymem:y∈Icc a b := by
    have h1:=abs_lt.mp hdist.1
    have h2:=abs_lt.mp hdist.2
    exact ⟨by linarith,by linarith⟩
  have hm:=hmax hymem
  rcases lt_or_gt_of_ne hy with h|h
  · by_contra! hbad
    have eq:f y=f x := le_antisymm hm hbad
    obtain ⟨c,hc',hz⟩ := exists_deriv_eq_zero h (hc y x hymem hx) eq
    have hcm:c∈Ioo 0 1 := ⟨by linarith [hc'.1,hymem.1,ha.1],by linarith [hc'.2,hx.2,hb.2]⟩
    have hcz:= (hder c hcm).deriv
    rw [hz] at hcz
    apply hiso c (ne_of_lt hc'.2) _ hcz.symm
    rw [abs_of_neg (sub_neg.mpr hc'.2)]
    rw [abs_of_neg (sub_neg.mpr h)] at hsmall
    linarith [hc'.1]
  · by_contra! hbad
    have eq:f x=f y := le_antisymm hbad hm
    obtain ⟨c,hc',hz⟩ := exists_deriv_eq_zero h (hc x y hx hymem) eq
    have hcm:c∈Ioo 0 1 := ⟨by linarith [hc'.1,hx.1,ha.1],by linarith [hc'.2,hymem.2,hb.2]⟩
    have hcz:= (hder c hcm).deriv
    rw [hz] at hcz
    apply hiso c (ne_of_gt hc'.1) _ hcz.symm
    rw [abs_of_pos (sub_pos.mpr hc'.1)]
    rw [abs_of_pos (sub_pos.mpr h)] at hsmall
    linarith [hc'.2]
theorem strict_min_between {f F:ℝ→ℝ} {a b:ℝ}
    (ha:a∈Ioo 0 1) (hb:b∈Ioo 0 1) (hab:a<b)
    (hder:∀ x∈Ioo 0 1,HasDerivAt f (F x) x)
    (hF:AnalyticOnNhd ℝ F (Ioo 0 1)) (hp:F a<0) (hn:0<F b) :
    ∃ x∈Ioo a b, StrictMin f x := by
  exact strict_max_between ha hb hab (fun x hx=>(hder x hx).neg)
    (fun x hx=>(hF x hx).neg) (by linarith) (by linarith)
theorem alternating_test_extrema {m : Nat} (f : ℝ→ℝ) (t0 : ℝ) (t : Fin m→ℝ)
    (g : ℝ→ℝ) (hd : ∀x∈Set.Ioo 0 1,HasDerivAt g (f x) x) (hf : AnalyticOnNhd ℝ f (Set.Ioo 0 1)) (ht0 : 0<t0) (hneg : f t0<0) (ht : StrictMono t)
    (hs : ∀ j,t0<t j∧t j<1∧(if j.val%2=0 then 0<f (t j) else f (t j)<0)) :
    ∃ r : Fin m→ℝ,StrictMono r∧∀ j,0<r j∧r j<1∧(StrictMin g (r j) ∨ StrictMax g (r j)) := by
  classical
  let left (j : Fin m) := if h:j.val=0 then t0 else t ⟨j.val-1,by have hh:=j.isLt; omega⟩
  have hleft (j : Fin m) : 0<left j∧left j<t j := by
    unfold left
    split
    · exact ⟨ht0,(hs j).1⟩
    · rename_i h
      have hlt : (⟨j.val-1,by have hh:=j.isLt; omega⟩ : Fin m)<j := by change j.val-1<j.val; omega
      exact ⟨ht0.trans (hs _).1,ht hlt⟩
  have hsign (j : Fin m) : (f (left j)<0∧0<f (t j))∨(0<f (left j)∧f (t j)<0) := by
    have hsj := (hs j).2.2
    unfold left
    split
    · rename_i h
      rw [h] at hsj
      exact Or.inl ⟨hneg,by simpa using hsj⟩
    · rename_i h
      let i : Fin m := ⟨j.val-1,by have hh:=j.isLt; omega⟩
      have hsi := (hs i).2.2
      have hi : i.val=j.val-1 := rfl
      by_cases hp:j.val%2=0
      · have hq : i.val%2≠0 := by omega
        exact Or.inl ⟨by simpa [hq] using hsi,by simpa [hp] using hsj⟩
      · have hq : i.val%2=0 := by omega
        exact Or.inr ⟨by simpa [hq] using hsi,by simpa [hp] using hsj⟩
  have hex (j : Fin m) : ∃ x,left j<x∧x<t j∧(StrictMin g x ∨ StrictMax g x) := by
    have hl : left j∈Ioo 0 1 := ⟨(hleft j).1,(hleft j).2.trans (hs j).2.1⟩
    have hr : t j∈Ioo 0 1 := ⟨ht0.trans (hs j).1,(hs j).2.1⟩
    rcases hsign j with ⟨h1,h2⟩|⟨h1,h2⟩
    · obtain ⟨x,hx,he⟩ := strict_min_between hl hr (hleft j).2 hd hf h1 h2
      exact ⟨x,hx.1,hx.2,Or.inl he⟩
    · obtain ⟨x,hx,he⟩ := strict_max_between hl hr (hleft j).2 hd hf h1 h2
      exact ⟨x,hx.1,hx.2,Or.inr he⟩
  choose r hl hr hz using hex
  refine ⟨r,?_,fun j=>⟨(hleft j).1.trans (hl j),(hr j).trans (hs j).2.1,hz j⟩⟩
  intro i j hij
  have hj : j.val≠0 := by have h : i.val<j.val:=hij; omega
  have hmid : t i≤left j := by
    unfold left
    rw [dif_neg hj]
    apply ht.monotone
    change i.val≤j.val-1
    have h : i.val<j.val:=hij
    omega
  exact (hr i).trans_le (hmid.trans (hl j).le)
theorem adjacent_test_extrema {m : Nat} (f : ℝ→ℝ) (t : Fin m→ℝ)
    (g : ℝ→ℝ) (hd : ∀x∈Set.Ioo 0 1,HasDerivAt g (f x) x) (hf : AnalyticOnNhd ℝ f (Set.Ioo 0 1)) (ht : StrictMono t)
    (hs : ∀ j,0<t j∧t j<1∧(if j.val%2=0 then 0<f (t j) else f (t j)<0)) :
    ∃ r : Fin (m-1)→ℝ,StrictMono r∧∀ j,0<r j∧r j<1∧(StrictMin g (r j) ∨ StrictMax g (r j)) := by
  classical
  let l (j : Fin (m-1)) : Fin m := ⟨j.val,by have h:=j.isLt; omega⟩
  let u (j : Fin (m-1)) : Fin m := ⟨j.val+1,by have h:=j.isLt; omega⟩
  have hex (j : Fin (m-1)) : ∃ x,t (l j)<x∧x<t (u j)∧(StrictMin g x ∨ StrictMax g x) := by
    have hl : t (l j)∈Ioo 0 1 := ⟨(hs (l j)).1,(hs (l j)).2.1⟩
    have hu : t (u j)∈Ioo 0 1 := ⟨(hs (u j)).1,(hs (u j)).2.1⟩
    have hlt:t (l j)<t (u j) := ht (by change j.val<j.val+1; omega)
    have h1 := (hs (l j)).2.2
    have h2 := (hs (u j)).2.2
    change (if j.val%2=0 then 0<f (t (l j)) else f (t (l j))<0) at h1
    change (if (j.val+1)%2=0 then 0<f (t (u j)) else f (t (u j))<0) at h2
    by_cases he:j.val%2=0
    · have hh : (j.val+1)%2≠0 := by omega
      obtain ⟨x,hx,he'⟩ := strict_max_between hl hu hlt hd hf (by simpa [he] using h1) (by simpa [hh] using h2)
      exact ⟨x,hx.1,hx.2,Or.inr he'⟩
    · have hh : (j.val+1)%2=0 := by omega
      obtain ⟨x,hx,he'⟩ := strict_min_between hl hu hlt hd hf (by simpa [he] using h1) (by simpa [hh] using h2)
      exact ⟨x,hx.1,hx.2,Or.inl he'⟩
  choose r hl hr hz using hex
  refine ⟨r,?_,fun j=>⟨(hs (l j)).1.trans (hl j),(hr j).trans (hs (u j)).2.1,hz j⟩⟩
  intro i j hij
  have he : t (u i)≤t (l j) := by
    apply ht.monotone
    change i.val+1≤j.val
    exact hij
  exact (hr i).trans_le (he.trans (hl j).le)
theorem off_midpoint_strict_extrema {m M : Nat} (hm : 0<m) (hM : m-1≤M) (a : ℝ) (ha : a<0) :
    ∃ A B : Finset ℝ,∃ r : Fin m→ℝ,A.card=m∧B.card=M∧
      (∀γ∈A,0<γ∧γ<1)∧(∀γ∈B,0<γ∧γ<1)∧StrictMono r∧
      ∀ j,0<r j∧r j<1∧(StrictMin (logOdds A B a) (r j) ∨ StrictMax (logOdds A B a) (r j)) := by
  obtain ⟨A,B,t0,t,hA,hB,hA0,hB0,ht0,hneg,ht,hs⟩ := off_midpoint_all_spectra hm hM a ha
  obtain ⟨r,hr,hroot⟩ := alternating_test_extrema (spectralF A B a) t0 t (logOdds A B a)
    (fun x hx=>logOdds_deriv A B a x hA0 hB0 hx) (spectralF_analytic A B a hA0 hB0) ht0 hneg ht hs
  exact ⟨A,B,r,hA,hB,hA0,hB0,hr,hroot⟩
theorem midpoint_strict_extrema (m : Nat) :
    ∃ A B : Finset ℝ,∃ r : Fin (m-1)→ℝ,A.card=m∧B.card=m∧
      (∀γ∈A,0<γ∧γ<1)∧(∀γ∈B,0<γ∧γ<1)∧StrictMono r∧
      ∀ j,0<r j∧r j<1∧(StrictMin (logOdds A B 0) (r j) ∨ StrictMax (logOdds A B 0) (r j)) := by
  obtain ⟨A,B,t,hA,hB,hA0,hB0,ht,hs⟩ := midpoint_all_spectra m
  obtain ⟨r,hr,hroot⟩ := adjacent_test_extrema (spectralF A B 0) t (logOdds A B 0)
    (fun x hx=>logOdds_deriv A B 0 x hA0 hB0 hx) (spectralF_analytic A B 0 hA0 hB0) ht hs
  exact ⟨A,B,r,hA,hB,hA0,hB0,hr,hroot⟩
end
end ResetOdds

#print axioms ResetOdds.pole_nonzero
#print axioms ResetOdds.log_term_deriv
#print axioms ResetOdds.logOdds_deriv
#print axioms ResetOdds.analytic_sum
#print axioms ResetOdds.rationalPole_analytic
#print axioms ResetOdds.spectralF_analytic
#print axioms ResetOdds.isolated_zeros
#print axioms ResetOdds.derivative_moves_right
#print axioms ResetOdds.derivative_moves_left
#print axioms ResetOdds.strict_max_between
#print axioms ResetOdds.strict_min_between
#print axioms ResetOdds.alternating_test_extrema
#print axioms ResetOdds.adjacent_test_extrema
#print axioms ResetOdds.off_midpoint_strict_extrema
#print axioms ResetOdds.midpoint_strict_extrema
