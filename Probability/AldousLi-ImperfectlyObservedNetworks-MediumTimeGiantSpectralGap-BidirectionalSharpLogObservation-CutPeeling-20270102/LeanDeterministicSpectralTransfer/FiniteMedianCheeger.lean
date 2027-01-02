import CheegerPositive

noncomputable section

namespace AldousLi
open Finset
variable {V : Type*} [DecidableEq V] [Fintype V]

omit [DecidableEq V] [Fintype V] in
theorem finite_median (U : Finset V) (f : V→ℝ) (hn : U.Nonempty) :
    ∃ c : ℝ, 2*(U.filter (fun a=>f a<c)).card≤U.card ∧
      2*(U.filter (fun a=>c<f a)).card≤U.card := by
  classical
  let T := U.filter (fun a=>U.card≤2*(U.filter (fun b=>f b≤f a)).card)
  obtain ⟨z,hz,hmax⟩ := Finset.exists_max_image U f hn
  have ht : T.Nonempty := by
    refine ⟨z,Finset.mem_filter.mpr ⟨hz,?_⟩⟩
    have he : U.filter (fun b=>f b≤f z)=U := Finset.filter_true_of_mem (fun b hb=>hmax b hb)
    rw [he]
    omega
  obtain ⟨v,hv,hmin⟩ := Finset.exists_min_image T f ht
  refine ⟨f v,?_,?_⟩
  · by_contra! h
    let S := U.filter (fun a=>f a<f v)
    have hS : S.Nonempty := Finset.card_pos.mp (by change U.card<2*S.card at h; omega)
    obtain ⟨u,hu,hmax'⟩ := Finset.exists_max_image S f hS
    have hsub : S⊆U.filter (fun b=>f b≤f u) := fun b hb=>Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hb).1,hmax' b hb⟩
    have hc := Finset.card_le_card hsub
    have huT : u∈T := Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hu).1,by
      change 2*S.card>U.card at h
      omega⟩
    exact (not_le_of_gt (Finset.mem_filter.mp hu).2) (hmin u huT)
  · have hc := (Finset.mem_filter.mp hv).2
    have hpart := Finset.card_filter_add_card_filter_not (s:=U) (p:=fun a=>f a≤f v)
    simp only [not_le] at hpart
    omega

def positivePart (f : V→ℝ) (c : ℝ) : V→ℝ := fun a=>max (f a-c) 0
def negativePart (f : V→ℝ) (c : ℝ) : V→ℝ := fun a=>max (c-f a) 0

omit [DecidableEq V] [Fintype V] in
theorem split_squared_diff (f : V→ℝ) (c : ℝ) (a b : V) :
    (positivePart f c a-positivePart f c b)^2 +
    (negativePart f c a-negativePart f c b)^2≤(f a-f b)^2 := by
  unfold positivePart negativePart
  by_cases ha : c≤f a <;> by_cases hb : c≤f b
  · rw [max_eq_left (sub_nonneg.mpr ha),max_eq_left (sub_nonneg.mpr hb),
      max_eq_right (sub_nonpos.mpr ha),max_eq_right (sub_nonpos.mpr hb)]
    nlinarith
  · have hb' : f b≤c := le_of_not_ge hb
    rw [max_eq_left (sub_nonneg.mpr ha),max_eq_right (sub_nonpos.mpr hb'),
      max_eq_right (sub_nonpos.mpr ha),max_eq_left (sub_nonneg.mpr hb')]
    nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb')]
  · have ha' : f a≤c := le_of_not_ge ha
    rw [max_eq_right (sub_nonpos.mpr ha'),max_eq_left (sub_nonneg.mpr hb),
      max_eq_left (sub_nonneg.mpr ha'),max_eq_right (sub_nonpos.mpr hb)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr ha')]
  · have ha' : f a≤c := le_of_not_ge ha
    have hb' : f b≤c := le_of_not_ge hb
    rw [max_eq_right (sub_nonpos.mpr ha'),max_eq_right (sub_nonpos.mpr hb'),
      max_eq_left (sub_nonneg.mpr ha'),max_eq_left (sub_nonneg.mpr hb')]
    nlinarith

omit [DecidableEq V] [Fintype V] in
theorem split_square (f : V→ℝ) (c : ℝ) (a : V) :
    (positivePart f c a)^2+(negativePart f c a)^2=(f a-c)^2 := by
  unfold positivePart negativePart
  by_cases ha:c≤f a
  · rw [max_eq_left (sub_nonneg.mpr ha),max_eq_right (sub_nonpos.mpr ha)]
    ring
  · have ha' := le_of_not_ge ha
    rw [max_eq_right (sub_nonpos.mpr ha'),max_eq_left (sub_nonneg.mpr ha')]
    ring

omit [DecidableEq V] [Fintype V] in
theorem split_energy (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (U : Finset V) (f : V→ℝ) (c : ℝ) :
    energy w U (positivePart f c)+energy w U (negativePart f c)≤energy w U f := by
  unfold energy cut
  rw [← add_div,← Finset.sum_add_distrib]
  apply (div_le_div_iff_of_pos_right (by norm_num : (0:ℝ)<2)).mpr
  apply Finset.sum_le_sum
  intro a _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro b _
  rw [← mul_add]
  exact mul_le_mul_of_nonneg_left (split_squared_diff f c a b) (hw a b)

omit [DecidableEq V] [Fintype V] in
theorem split_norm_lower (U : Finset V) (f : V→ℝ) (hf : ∑ a∈U,f a=0) (c : ℝ) :
    ∑ a∈U,(f a)^2 ≤ (∑ a∈U,(positivePart f c a)^2)+(∑ a∈U,(negativePart f c a)^2) := by
  rw [← Finset.sum_add_distrib]
  simp_rw [split_square]
  have he : (∑ a∈U,(f a-c)^2)=(∑ a∈U,(f a)^2)+U.card*c^2 := by
    calc
      _ = ∑ a∈U,((f a)^2-2*c*f a+c^2) := by
        apply Finset.sum_congr rfl
        intro a _
        ring
      _ = _ := by
        rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum,hf,mul_zero,sub_zero]
        simp
  rw [he]
  exact le_add_of_nonneg_right (by positivity)

omit [Fintype V] in
theorem cheeger_lower (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (hsym : ∀ a b,w a b=w b a)
    (U : Finset V) (h D : ℝ) (hh : 0≤h) (hD : 0<D)
    (hdeg : ∀ a∈U,degree w U a≤D) (hex : Expands w U h) :
    GapAtLeast w U (h^2/(2*D)) := by
  intro f hf
  by_cases hn : U.Nonempty
  · obtain ⟨c,hmed1,hmed2⟩ := finite_median U f hn
    have hp : posSupport U (positivePart f c)=U.filter (fun a=>c<f a) := by
      ext a
      simp [posSupport,positivePart]
    have hm : posSupport U (negativePart f c)=U.filter (fun a=>f a<c) := by
      ext a
      simp [posSupport,negativePart]
    have h1 := nonnegative_cheeger w hw hsym U D h hD hdeg hh hex (positivePart f c)
      (fun a _=>le_max_right _ _) (by rwa [hp])
    have h2 := nonnegative_cheeger w hw hsym U D h hD hdeg hh hex (negativePart f c)
      (fun a _=>le_max_right _ _) (by rwa [hm])
    have h3 := split_energy w hw U f c
    have h4 := split_norm_lower U f hf c
    have hh' : 0≤h^2/(2*D) := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h4 hh']
  · have he : U=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
    simp [he,energy,cut]

theorem forward_spectral_deterministic (w : V→V→ℝ) (hw : ∀ a b,0≤w a b)
    (hsym : ∀ a b,w a b=w b a)
    (g L D : ℝ) (hg : 0<g) (hL : g/2≤L) (hD : 0<D) (hcap : 2*L≤6*D)
    (r : ℕ) (hr : 0<r) (hrm : 4*r≤Fintype.card V)
    (hlarge : LargeCuts w r g) (hQ : excess w L≤g*(r:ℝ)/64) :
    ∃ W : Finset V, Fintype.card V-r+1≤W.card ∧ Expands w W (g/64) ∧
      (∀ a∈W,degree w W a≤6*D) ∧ GapAtLeast w W (g^2/(49152*D)) := by
  obtain ⟨W,hW,he,hd⟩ := forward_deterministic w hw g L hg hL r hr hrm hlarge hQ
  have hd' (a : V) (ha : a∈W) := (hd a ha).trans hcap
  have hh := cheeger_lower w hw hsym W (g/64) (6*D) (by positivity) (by positivity) hd' he
  have heq : (g/64)^2/(2*(6*D))=g^2/(49152*D) := by ring
  rw [heq] at hh
  exact ⟨W,hW,he,hd',hh⟩

end AldousLi

#print axioms AldousLi.finite_median
#print axioms AldousLi.positivePart
#print axioms AldousLi.negativePart
#print axioms AldousLi.split_squared_diff
#print axioms AldousLi.split_square
#print axioms AldousLi.split_energy
#print axioms AldousLi.split_norm_lower
#print axioms AldousLi.cheeger_lower
#print axioms AldousLi.forward_spectral_deterministic
