import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
open scoped BigOperators

namespace RectangleContact
variable {I R S : Type*} [Fintype I] [Fintype R] [Fintype S]
  [DecidableEq I]

def mass (U : R → Finset I) (r : R → ℝ) (i : I) : ℝ :=
  ∑ u, if i ∈ U u then r u else 0

def weight (r : R → ℝ) : Prop := (∀ u,r u≥0) ∧ ∑ u,r u=1

omit [Fintype I] in
theorem mass_nonneg (U : R → Finset I) (r : R → ℝ) (hr : weight r) (i : I) :
    0 ≤ mass U r i := Finset.sum_nonneg fun u _ => by split_ifs <;> simp [hr.1]

theorem cross_mass (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ) :
    ∑ i, mass U r i * mass V s i =
      ∑ u, ∑ v, r u * s v * ((U u ∩ V v).card : ℝ) := by
  classical
  calc
    _ = ∑ i, ∑ u, ∑ v, (if i ∈ U u then r u else 0) * (if i ∈ V v then s v else 0) := by
      refine Finset.sum_congr rfl (fun i _ => ?_)
      rw [mass,mass,Finset.sum_mul]
      exact Finset.sum_congr rfl (fun u _ => by rw [Finset.mul_sum])
    _ = ∑ u, ∑ v, ∑ i, (if i ∈ U u then r u else 0) * (if i ∈ V v then s v else 0) := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl (fun u _ => Finset.sum_comm)
    _ = _ := by
      refine Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => ?_))
      simp only [ite_mul,zero_mul,mul_ite,mul_zero]
      rw [← Finset.sum_filter, ← Finset.sum_filter]
      have hh : (V v).filter (fun a => a ∈ U u) = U u ∩ V v := by ext a; simp [and_comm]
      simp [hh,mul_comm]

theorem cross_one (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (hr : weight r) (hs : weight s) (hc : ∀ u v, (U u ∩ V v).card=1) :
    ∑ i, mass U r i * mass V s i = 1 := by
  rw [cross_mass]
  simp only [hc, Nat.cast_one,mul_one,← Finset.mul_sum,hs.2,mul_one,hr.2]

theorem cross_le_one (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (hr : weight r) (hs : weight s) (hc : ∀ u v, (U u ∩ V v).card≤1) :
    ∑ i, mass U r i * mass V s i ≤ 1 := by
  rw [cross_mass]
  calc
    _ ≤ ∑ u, ∑ v, r u*s v := by
      refine Finset.sum_le_sum (fun u _ => Finset.sum_le_sum (fun v _ => ?_))
      have h : ((U u ∩ V v).card : ℝ) ≤ 1 := by exact_mod_cast hc u v
      exact mul_le_of_le_one_right (mul_nonneg (hr.1 u) (hs.1 v)) h
    _ = 1 := by simp [← Finset.mul_sum,hs.2,hr.2]

omit [DecidableEq I] in
theorem positive_ratio_unique (p a b a' b' : I → ℝ)
    (hp : ∀ i, 0<p i) (hp1 : ∑ i,p i=1)
    (ha : ∀ i, 0<a i) (ha' : ∀ i, 0<a' i)
    (h : ∀ i, a i*b i=p i) (h' : ∀ i, a' i*b' i=p i)
    (hc : ∑ i,a i*b' i=1) (hc' : ∑ i,a' i*b i=1) :
    a=a' ∧ b=b' := by
  have hb (i : I) : b i = p i/a i := by
    apply (eq_div_iff (ne_of_gt (ha i))).2
    simpa [mul_comm] using h i
  have hb' (i : I) : b' i = p i/a' i := by
    apply (eq_div_iff (ne_of_gt (ha' i))).2
    simpa [mul_comm] using h' i
  have he (i : I) :
      a i*b' i+a' i*b i-2*p i = p i*(a i-a' i)^2/(a i*a' i) := by
    rw [hb,hb']
    field_simp [ne_of_gt (ha i),ne_of_gt (ha' i)]
    ring
  have hn (i : I) : 0 ≤ a i*b' i+a' i*b i-2*p i := by
    rw [he]
    exact div_nonneg (mul_nonneg (hp i).le (sq_nonneg _)) (mul_nonneg (ha i).le (ha' i).le)
  have hs : ∑ i, (a i*b' i+a' i*b i-2*p i) = 0 := by
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum,hc,hc',hp1]
    ring
  have hh : a=a' := by
    funext i
    have hz := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => hn j)).mp hs i (Finset.mem_univ i)
    rw [he] at hz
    have hd := (div_eq_zero_iff.mp hz).resolve_right (mul_ne_zero (ne_of_gt (ha i)) (ne_of_gt (ha' i)))
    exact sub_eq_zero.mp (eq_zero_of_pow_eq_zero ((mul_eq_zero.mp hd).resolve_left (ne_of_gt (hp i))))
  exact ⟨hh,funext fun i => by rw [hb,hb',hh]⟩
theorem rectangle_marginal_unique (p : I → ℝ) (hp : ∀ i, 0<p i) (hp1 : ∑ i,p i=1)
    (U : R → Finset I) (V : S → Finset I)
    (r r' : R → ℝ) (s s' : S → ℝ)
    (hr : weight r) (hr' : weight r') (hs : weight s) (hs' : weight s')
    (hc : ∀ u v,(U u ∩ V v).card=1)
    (h : ∀ i, mass U r i*mass V s i=p i)
    (h' : ∀ i, mass U r' i*mass V s' i=p i) :
    mass U r = mass U r' ∧ mass V s = mass V s' := by
  have hpos (i : I) : 0 < mass U r i := by
    have hprod : 0 < mass U r i*mass V s i := h i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.left (fun hh => False.elim ((not_lt_of_ge (mass_nonneg U r hr i)) hh.1))
  have hpos' (i : I) : 0 < mass U r' i := by
    have hprod : 0 < mass U r' i*mass V s' i := h' i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.left (fun hh => False.elim ((not_lt_of_ge (mass_nonneg U r' hr' i)) hh.1))
  exact positive_ratio_unique p _ _ _ _ hp hp1 hpos hpos' h h'
    (cross_one U V r s' hr hs' hc) (cross_one U V r' s hr' hs hc)

noncomputable def entropy (p : I → ℝ) : ℝ := -∑ i,p i * Real.log (p i)

noncomputable def contactValue (p a : I → ℝ) : ℝ := entropy p + ∑ i,p i * Real.log (a i)

noncomputable def contacts (p : I → ℝ) (U : Finset (Finset I)) (V : Finset (Finset I)) : Set ℝ :=
  {x | ∃ (r : U → ℝ) (s : V → ℝ), weight r ∧ weight s ∧
    (∀ u : U, ∀ v : V,(u.val ∩ v.val).card=1) ∧
    (∀ i,mass (fun u : U => u.val) r i * mass (fun v : V => v.val) s i=p i) ∧
    x=contactValue p (mass (fun u : U => u.val) r)}

theorem contacts_subsingleton (p : I → ℝ) (hp : ∀ i, 0<p i) (hp1 : ∑ i,p i=1)
    (U V : Finset (Finset I)) :
    (contacts p U V).Subsingleton := by
  rintro x ⟨r,s,hr,hs,hc,h,rfl⟩ y ⟨r',s',hr',hs',_,h',rfl⟩
  rw [(rectangle_marginal_unique p hp hp1 _ _ r r' s s' hr hr' hs hs' hc h h').1]

theorem contacts_finite (p : I → ℝ) (hp : ∀ i, 0<p i) (hp1 : ∑ i,p i=1) :
    (⋃ (U : Finset (Finset I)) (V : Finset (Finset I)), contacts p U V).Finite := by
  classical
  exact Set.finite_iUnion fun U => Set.finite_iUnion fun V => (contacts_subsingleton p hp hp1 U V).finite

def joint (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (i : I) (u : R) (v : S) : ℝ :=
  if i ∈ U u ∩ V v then r u*s v else 0

omit [Fintype R] [Fintype S] in
theorem joint_sum_i (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (u : R) (v : S) :
    ∑ i, joint U V r s i u v = ((U u ∩ V v).card : ℝ)*r u*s v := by
  have hh : (Finset.univ.filter fun a : I => a ∈ U u ∧ a ∈ V v) = U u ∩ V v := by ext a; simp
  simp [joint,← Finset.sum_filter,mul_assoc,hh]

omit [Fintype I] [Fintype R] in
theorem joint_sum_v (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (i : I) (u : R) :
    ∑ v, joint U V r s i u v = if i∈U u then r u*mass V s i else 0 := by
  by_cases hi : i∈U u
  · simp [joint,hi,mass,Finset.mul_sum,mul_ite]
  · simp [joint,hi]

omit [Fintype I] [Fintype S] in
theorem joint_sum_u (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (i : I) (v : S) :
    ∑ u, joint U V r s i u v = if i∈V v then mass U r i*s v else 0 := by
  by_cases hi : i∈V v
  · simp [joint,hi,mass,Finset.sum_mul,ite_mul]
  · simp [joint,hi]

omit [Fintype I] in
theorem joint_Z (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (i : I) :
    ∑ u, ∑ v, joint U V r s i u v = mass U r i*mass V s i := by
  simp only [joint_sum_v,mass,Finset.sum_mul,ite_mul,zero_mul]

omit [Fintype I] [Fintype R] [Fintype S] in
theorem joint_reconstruct (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (hc : ∀ u v,(U u ∩ V v).card≤1) (i j : I) (u : R) (v : S)
    (hi : joint U V r s i u v ≠ 0) (hj : joint U V r s j u v ≠ 0) : i=j := by
  have hi' : i∈U u∩V v := by by_contra h; simp [joint,h] at hi
  have hj' : j∈U u∩V v := by by_contra h; simp [joint,h] at hj
  exact Finset.card_le_one.mp (hc u v) i hi' j hj'

omit [Fintype I] in
theorem joint_condIndependent (U : R → Finset I) (V : S → Finset I) (r : R → ℝ) (s : S → ℝ)
    (i : I) (u : R) (v : S) :
    joint U V r s i u v * (∑ u',∑ v',joint U V r s i u' v') =
      (∑ v',joint U V r s i u v')*(∑ u',joint U V r s i u' v) := by
  rw [joint_Z,joint_sum_v,joint_sum_u]
  by_cases hu : i∈U u <;> by_cases hv : i∈V v <;> simp [joint,hu,hv]; ring

theorem rectangle_joint_law (p : I → ℝ) (U : R → Finset I) (V : S → Finset I)
    (r : R → ℝ) (s : S → ℝ) (hr : weight r) (hs : weight s)
    (hc : ∀ u v,(U u ∩ V v).card=1)
    (hp : ∀ i,mass U r i*mass V s i=p i) :
    (∀ i u v,0≤joint U V r s i u v) ∧
    (∑ i,∑ u,∑ v,joint U V r s i u v)=1 ∧
    (∀ i,∑ u,∑ v,joint U V r s i u v=p i) ∧
    (∀ u v,∑ i,joint U V r s i u v=r u*s v) ∧
    (∀ u,∑ i,∑ v,joint U V r s i u v=r u) ∧
    (∀ v,∑ i,∑ u,joint U V r s i u v=s v) ∧
    (∀ i j u v,joint U V r s i u v≠0 → joint U V r s j u v≠0 → i=j) ∧
    (∀ i u v,joint U V r s i u v*p i =
      (∑ v',joint U V r s i u v')*(∑ u',joint U V r s i u' v)) := by
  have him (u : R) (v : S) : ∑ i,joint U V r s i u v=r u*s v := by
    simp [joint_sum_i,hc]
  refine ⟨?_,?_,fun i => (joint_Z U V r s i).trans (hp i),him,?_,?_,?_,?_⟩
  · intro i u v
    simp only [joint]; split_ifs <;> simp [mul_nonneg (hr.1 u) (hs.1 v)]
  · simp only [joint_Z]
    exact cross_one U V r s hr hs hc
  · intro u
    rw [Finset.sum_comm]
    simp [him,← Finset.mul_sum,hs.2]
  · intro v
    rw [Finset.sum_comm]
    simp [him,← Finset.sum_mul,hr.2]
  · exact joint_reconstruct U V r s (fun u v => le_of_eq (hc u v))
  · intro i u v
    rw [← hp i,← joint_Z U V r s i]
    exact joint_condIndependent U V r s i u v

def leftMarg (J : I → R → S → ℝ) (i : I) (u : R) : ℝ := ∑ v,J i u v
def rightMarg (J : I → R → S → ℝ) (i : I) (v : S) : ℝ := ∑ u,J i u v

noncomputable def rowSupport (J : I → R → S → ℝ) (u : R) : Finset I := by
  classical exact Finset.univ.filter (fun i => 0<leftMarg J i u)
noncomputable def colSupport (J : I → R → S → ℝ) (v : S) : Finset I := by
  classical exact Finset.univ.filter (fun i => 0<rightMarg J i v)

omit [Fintype R] [DecidableEq I] in
theorem rowSupport_iff (J : I → R → S → ℝ) (i : I) (u : R) :
    i ∈ rowSupport J u ↔ 0<leftMarg J i u := by
  classical simp [rowSupport]
omit [Fintype S] [DecidableEq I] in
theorem colSupport_iff (J : I → R → S → ℝ) (i : I) (v : S) :
    i ∈ colSupport J v ↔ 0<rightMarg J i v := by
  classical simp [colSupport]

theorem finite_law_rectangle (J : I → R → S → ℝ) (p : I → ℝ) (r : R → ℝ) (s : S → ℝ)
    (hp : ∀ i,0<p i) (hr : ∀ u,0<r u) (hs : ∀ v,0<s v)
    (hJ : ∀ i u v,0≤J i u v)
    (hZ : ∀ i,∑ u,∑ v,J i u v=p i)
    (hCD : ∀ u v,∑ i,J i u v=r u*s v)
    (hCI : ∀ i u v,J i u v*p i=leftMarg J i u*rightMarg J i v)
    (hrec : ∀ i j u v,J i u v≠0 → J j u v≠0 → i=j) :
    let U := rowSupport J
    let V := colSupport J
    (∀ u v,(U u∩V v).card=1) ∧ (∀ i u v,J i u v=joint U V r s i u v) ∧
       ∀ i,mass U r i*mass V s i=p i := by
  classical
  dsimp
  have hL (i : I) (u : R) : 0≤leftMarg J i u := Finset.sum_nonneg fun v _=>hJ i u v
  have hR (i : I) (v : S) : 0≤rightMarg J i v := Finset.sum_nonneg fun u _=>hJ i u v
  have hpos (i : I) (u : R) (v : S) :
      i ∈ rowSupport J u ∩ colSupport J v ↔ 0<J i u v := by
    rw [Finset.mem_inter,rowSupport_iff,colSupport_iff]
    have h := hCI i u v
    constructor
    · rintro ⟨hl,hr'⟩
      have hp' := mul_pos hl hr'
      by_contra hn
      have hj : J i u v = 0 := le_antisymm (le_of_not_gt hn) (hJ i u v)
      rw [hj,zero_mul] at h; linarith
    · intro hj
      have hp' : 0<leftMarg J i u*rightMarg J i v := h ▸ mul_pos hj (hp i)
      rcases mul_pos_iff.mp hp' with h | h
      · exact h
      · exact False.elim ((not_lt_of_ge (hL i u)) h.1)
  have hex (u : R) (v : S) : ∃ i,0<J i u v := by
    by_contra hn
    push Not at hn
    have hh : ∀ i,J i u v=0 := fun i => le_antisymm (hn i) (hJ i u v)
    have h := hCD u v
    simp [hh] at h
    exact h.elim (ne_of_gt (hr u)) (ne_of_gt (hs v))
  have hsingle (u : R) (v : S) : (rowSupport J u∩colSupport J v).card=1 := by
    obtain ⟨i,hi⟩ := hex u v
    have he : rowSupport J u∩colSupport J v={i} := by
      ext j
      rw [Finset.mem_singleton,hpos]
      exact ⟨fun hj => hrec j i u v (ne_of_gt hj) (ne_of_gt hi), fun h=>h.symm ▸ hi⟩
    simp [he]
  have he (i : I) (u : R) (v : S) : J i u v=joint (rowSupport J) (colSupport J) r s i u v := by
    by_cases hmem : i ∈ rowSupport J u∩colSupport J v
    · have hi := (hpos i u v).mp hmem
      have hs' : ∀ j, j≠i → J j u v=0 := by
        intro j hj
        by_contra hne
        exact hj (hrec j i u v hne (ne_of_gt hi))
      have hsum : ∑ j,J j u v=J i u v := Finset.sum_eq_single i (fun j _ hj => hs' j hj) (by simp)
      simp [joint,hmem,← hCD u v,hsum]
    · have hi : ¬0<J i u v := fun h=>(hmem ((hpos i u v).mpr h))
      simpa [joint,hmem] using le_antisymm (le_of_not_gt hi) (hJ i u v)
  exact ⟨hsingle,he,fun i=>by rw [← joint_Z (rowSupport J) (colSupport J) r s i, ← hZ i]; simp only [← he]⟩

noncomputable def conditionalLeft (J : I → R → S → ℝ) (r : R → ℝ) : ℝ :=
  -∑ i,∑ u,leftMarg J i u * Real.log (leftMarg J i u/r u)
noncomputable def conditionalRight (J : I → R → S → ℝ) (s : S → ℝ) : ℝ :=
  -∑ i,∑ v,rightMarg J i v * Real.log (rightMarg J i v/s v)

omit [DecidableEq I] in
theorem entropy_split (p a b : I → ℝ) (ha : ∀ i,0<a i)
    (hb : ∀ i,0<b i) (hab : ∀ i,a i*b i=p i) :
    -∑ i,p i*Real.log (b i) = contactValue p a := by
  simp only [contactValue, entropy]
  have h (i : I) : p i*Real.log (b i) = p i*Real.log (p i)-p i*Real.log (a i) := by
    have hlog : Real.log (p i) = Real.log (a i)+Real.log (b i) :=
      hab i ▸ Real.log_mul (ne_of_gt (ha i)) (ne_of_gt (hb i))
    rw [hlog]; ring
  simp_rw [h,Finset.sum_sub_distrib]
  ring

theorem rectangle_entropy_left (p : I → ℝ) (U : R → Finset I) (V : S → Finset I)
    (r : R → ℝ) (s : S → ℝ) (hr : ∀ u,0<r u) (hs : weight s)
    (hp : ∀ i,0<p i) (hab : ∀ i,mass U r i*mass V s i=p i) :
    conditionalLeft (joint U V r s) r = contactValue p (mass U r) := by
  have ha (i : I) : 0<mass U r i := by
    have hprod : 0<mass U r i*mass V s i := hab i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.left (fun h=>False.elim ((not_lt_of_ge (mass_nonneg V s hs i)) h.2))
  have hb (i : I) : 0<mass V s i := by
    have hprod : 0<mass U r i*mass V s i := hab i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.right (fun h=>False.elim ((not_lt_of_ge (ha i).le) h.1))
  rw [conditionalLeft, ← entropy_split p _ _ ha hb hab]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [← hab i,show mass U r i = ∑ u, if i∈U u then r u else 0 from rfl,Finset.sum_mul,Finset.sum_mul]
  refine Finset.sum_congr rfl (fun u _ => ?_)
  rw [leftMarg,joint_sum_v]
  by_cases hi : i∈U u
  · simp [hi,mul_div_cancel_left₀ _ (ne_of_gt (hr u))]
  · simp [hi]

theorem rectangle_entropy_right (p : I → ℝ) (U : R → Finset I) (V : S → Finset I)
    (r : R → ℝ) (s : S → ℝ) (hr : weight r) (hs : ∀ v,0<s v)
    (hp : ∀ i,0<p i) (hab : ∀ i,mass U r i*mass V s i=p i) :
    conditionalRight (joint U V r s) s = contactValue p (mass V s) := by
  have hb (i : I) : 0<mass V s i := by
    have hprod : 0<mass U r i*mass V s i := hab i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.right (fun h=>False.elim ((not_lt_of_ge (mass_nonneg U r hr i)) h.1))
  have ha (i : I) : 0<mass U r i := by
    have hprod : 0<mass U r i*mass V s i := hab i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.left (fun h=>False.elim ((not_lt_of_ge (hb i).le) h.2))
  rw [conditionalRight, ← entropy_split p _ _ hb ha (fun i=>by rw [mul_comm]; exact hab i)]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [← hab i,mul_comm (mass U r i) (mass V s i),show mass V s i = ∑ v, if i∈V v then s v else 0 from rfl,Finset.sum_mul,Finset.sum_mul]
  refine Finset.sum_congr rfl (fun v _ => ?_)
  rw [rightMarg,joint_sum_u]
  by_cases hi : i∈V v
  · simp [hi,mul_div_cancel_left₀ _ (ne_of_gt (hs v)),mul_comm (mass U r i) (s v)]
  · simp [hi]

noncomputable def family (U : R → Finset I) : Finset (Finset I) := by
  classical exact Finset.univ.image U

noncomputable def pushed (U : R → Finset I) (r : R → ℝ) (u : family U) : ℝ := by
  classical exact ∑ a,if U a=u.val then r a else 0

omit [Fintype I] in
theorem sum_pushed (U : R → Finset I) (r : R → ℝ) :
    ∑ u,pushed U r u = ∑ a,r a := by
  classical
  simp only [pushed]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun a _=> ?_)
  have hmem : U a ∈ family U := by simp [family]
  let u : family U := ⟨U a,hmem⟩
  rw [Finset.sum_eq_single u]
  · simp [u]
  · intro v _ hne
    have h : U a≠v.val := fun h=>hne (Subtype.ext h.symm)
    simp [h]
  · simp

omit [Fintype I] in
theorem pushed_weight (U : R → Finset I) (r : R → ℝ) (hr : weight r) :
    weight (pushed U r) := by
  refine ⟨fun u=>Finset.sum_nonneg (fun a _=>by split_ifs <;> simp [hr.1]),?_⟩
  rw [sum_pushed,hr.2]

omit [Fintype I] in
theorem pushed_mass (U : R → Finset I) (r : R → ℝ) :
    mass (fun u : family U=>u.val) (pushed U r) = mass U r := by
  classical
  funext i
  simp only [mass,pushed]
  have hsum : ∑ u : family U, (if i ∈ u.val then (∑ a, if U a=u.val then r a else 0) else 0) =
      ∑ u : family U, ∑ a, if i∈u.val then (if U a=u.val then r a else 0) else 0 := by
    refine Finset.sum_congr rfl (fun u _=>?_); split_ifs <;> simp
  rw [hsum,Finset.sum_comm]
  refine Finset.sum_congr rfl (fun a _=> ?_)
  have hmem : U a ∈ family U := by simp [family]
  let u : family U := ⟨U a,hmem⟩
  rw [Finset.sum_eq_single u]
  · simp [u]
  · intro v _ hne
    have h : U a≠v.val := fun h=>hne (Subtype.ext h.symm)
    simp [h]
  · simp

theorem family_contact (p : I → ℝ) (U : R → Finset I) (V : S → Finset I)
    (r : R → ℝ) (s : S → ℝ) (hr : weight r) (hs : weight s)
    (hc : ∀ u v,(U u∩V v).card=1)
    (h : ∀ i,mass U r i*mass V s i=p i) :
    contactValue p (mass U r) ∈ ⋃ (A : Finset (Finset I)) (B : Finset (Finset I)),contacts p A B := by
  classical
  apply Set.mem_iUnion.mpr
  refine ⟨family U, Set.mem_iUnion.mpr ⟨family V,?_⟩⟩
  refine ⟨pushed U r,pushed V s,pushed_weight U r hr,pushed_weight V s hs,?_,?_,?_⟩
  · intro u v
    have hu := u.property
    have hv := v.property
    simp only [family,Finset.mem_image,Finset.mem_univ,true_and] at hu hv
    obtain ⟨i,hi⟩ := hu
    obtain ⟨j,hj⟩ := hv
    rw [← hi,← hj,hc]
  · intro i; rw [pushed_mass,pushed_mass]; exact h i
  · rw [pushed_mass]

theorem finite_contact_membership (J : I → R → S → ℝ) (p : I → ℝ) (r : R → ℝ) (s : S → ℝ)
    (hp : ∀ i,0<p i) (hr : ∀ u,0<r u) (hs : ∀ v,0<s v)
    (hr1 : ∑ u,r u=1) (hs1 : ∑ v,s v=1)
    (hJ : ∀ i u v,0≤J i u v)
    (hZ : ∀ i,∑ u,∑ v,J i u v=p i)
    (hCD : ∀ u v,∑ i,J i u v=r u*s v)
    (hCI : ∀ i u v,J i u v*p i=leftMarg J i u*rightMarg J i v)
    (hrec : ∀ i j u v,J i u v≠0 → J j u v≠0 → i=j) :
    conditionalLeft J r ∈ ⋃ (A : Finset (Finset I)) (B : Finset (Finset I)),contacts p A B := by
  obtain ⟨hcard,he,hprod⟩ := finite_law_rectangle J p r s hp hr hs hJ hZ hCD hCI hrec
  have hj : J=joint (rowSupport J) (colSupport J) r s := funext fun i=>funext fun u=>funext fun v=>he i u v
  rw [hj,rectangle_entropy_left p _ _ r s hr ⟨fun v=>(hs v).le,hs1⟩ hp hprod]
  exact family_contact p _ _ r s ⟨fun u=>(hr u).le,hr1⟩ ⟨fun v=>(hs v).le,hs1⟩ hcard hprod

omit [DecidableEq I] in
theorem contactValues_sum (p a b : I → ℝ) (ha : ∀ i,0<a i)
    (hb : ∀ i,0<b i) (hab : ∀ i,a i*b i=p i) :
    contactValue p a+contactValue p b=entropy p := by
  rw [← entropy_split p a b ha hb hab]
  simp [contactValue]

theorem rectangle_entropy_left_nonneg (p : I → ℝ) (U : R → Finset I) (V : S → Finset I)
    (r : R → ℝ) (s : S → ℝ) (_hr : weight r) (hs : weight s)
    (hp : ∀ i,0<p i) (hab : ∀ i,mass U r i*mass V s i=p i) :
    conditionalLeft (joint U V r s) r = contactValue p (mass U r) := by
  have ha (i : I) : 0<mass U r i := by
    have hprod : 0<mass U r i*mass V s i := hab i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.left (fun h=>False.elim ((not_lt_of_ge (mass_nonneg V s hs i)) h.2))
  have hb (i : I) : 0<mass V s i := by
    have hprod : 0<mass U r i*mass V s i := hab i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.right (fun h=>False.elim ((not_lt_of_ge (ha i).le) h.1))
  rw [conditionalLeft, ← entropy_split p _ _ ha hb hab]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [← hab i,show mass U r i = ∑ u, if i∈U u then r u else 0 from rfl,Finset.sum_mul,Finset.sum_mul]
  refine Finset.sum_congr rfl (fun u _ => ?_)
  rw [leftMarg,joint_sum_v]
  by_cases hi : i∈U u
  · by_cases h : r u=0
    · simp [hi,h]
    · simp [hi,mul_div_cancel_left₀ _ h]
  · simp [hi]

theorem rectangle_entropy_right_nonneg (p : I → ℝ) (U : R → Finset I) (V : S → Finset I)
    (r : R → ℝ) (s : S → ℝ) (hr : weight r) (_hs : weight s)
    (hp : ∀ i,0<p i) (hab : ∀ i,mass U r i*mass V s i=p i) :
    conditionalRight (joint U V r s) s = contactValue p (mass V s) := by
  have hb (i : I) : 0<mass V s i := by
    have hprod : 0<mass U r i*mass V s i := hab i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.right (fun h=>False.elim ((not_lt_of_ge (mass_nonneg U r hr i)) h.1))
  have ha (i : I) : 0<mass U r i := by
    have hprod : 0<mass U r i*mass V s i := hab i ▸ hp i
    exact (mul_pos_iff.mp hprod).elim And.left (fun h=>False.elim ((not_lt_of_ge (hb i).le) h.2))
  rw [conditionalRight, ← entropy_split p _ _ hb ha (fun i=>by rw [mul_comm]; exact hab i)]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [← hab i,mul_comm (mass U r i) (mass V s i),show mass V s i = ∑ v, if i∈V v then s v else 0 from rfl,Finset.sum_mul,Finset.sum_mul]
  refine Finset.sum_congr rfl (fun v _ => ?_)
  rw [rightMarg,joint_sum_u]
  by_cases hi : i∈V v
  · by_cases h : s v=0
    · simp [hi,h]
    · simp [hi,mul_div_cancel_left₀ _ h,mul_comm (mass U r i) (s v)]
  · simp [hi]

theorem contact_witness (p : I → ℝ) (hp : ∀ i,0<p i) {x : ℝ}
    (hx : x ∈ ⋃ (A : Finset (Finset I)) (B : Finset (Finset I)), contacts p A B) :
    ∃ (A B : Finset (Finset I)) (J : I → A → B → ℝ) (r : A → ℝ) (s : B → ℝ),
      weight r ∧ weight s ∧ (∀ i u v,0≤J i u v) ∧
      (∑ i,∑ u,∑ v,J i u v)=1 ∧
      (∀ i,∑ u,∑ v,J i u v=p i) ∧ (∀ u v,∑ i,J i u v=r u*s v) ∧
      (∀ u,∑ i,∑ v,J i u v=r u) ∧ (∀ v,∑ i,∑ u,J i u v=s v) ∧
      (∀ i j u v,J i u v≠0 → J j u v≠0 → i=j) ∧
      (∀ i u v,J i u v*p i=leftMarg J i u*rightMarg J i v) ∧
      conditionalLeft J r=x ∧ conditionalRight J s=entropy p-x := by
  obtain ⟨A,hA⟩ := Set.mem_iUnion.mp hx
  obtain ⟨B,hB⟩ := Set.mem_iUnion.mp hA
  obtain ⟨r,s,hr,hs,hc,hprod,hx⟩ := hB
  let U : A → Finset I := fun a=>a.val
  let V : B → Finset I := fun b=>b.val
  obtain ⟨hn,hm,hZ,hCD,hR,hS,hrec,hCI⟩ := rectangle_joint_law p U V r s hr hs hc hprod
  refine ⟨A,B,joint U V r s,r,s,hr,hs,hn,hm,hZ,hCD,hR,hS,hrec,hCI,?_,?_⟩
  · rw [rectangle_entropy_left_nonneg p U V r s hr hs hp hprod]
    exact hx.symm
  · rw [rectangle_entropy_right_nonneg p U V r s hr hs hp hprod,hx]
    have ha (i : I) : 0<mass U r i := by
      have hprod' : 0<mass U r i*mass V s i := hprod i ▸ hp i
      exact (mul_pos_iff.mp hprod').elim And.left (fun h=>False.elim ((not_lt_of_ge (mass_nonneg U r hr i)) h.1))
    have hb (i : I) : 0<mass V s i := by
      have hprod' : 0<mass U r i*mass V s i := hprod i ▸ hp i
      exact (mul_pos_iff.mp hprod').elim And.right (fun h=>False.elim ((not_lt_of_ge (mass_nonneg V s hs i)) h.2))
    linarith [contactValues_sum p _ _ ha hb hprod]

theorem finite_law_at_most_one (J : I → R → S → ℝ) (p : I → ℝ)
    (hCI : ∀ i u v,J i u v*p i=leftMarg J i u*rightMarg J i v)
    (hrec : ∀ i j u v,J i u v≠0 → J j u v≠0 → i=j) :
    ∀ u v,(rowSupport J u∩colSupport J v).card≤1 := by
  classical
  intro u v
  apply Finset.card_le_one.mpr
  have h (i : I) (hi : i∈rowSupport J u∩colSupport J v) : J i u v≠0 := by
    rw [Finset.mem_inter,rowSupport_iff,colSupport_iff] at hi
    intro hz
    have hci := hCI i u v
    rw [hz,zero_mul] at hci
    exact (ne_of_gt (mul_pos hi.1 hi.2)) hci.symm
  exact fun i hi j hj=>hrec i j u v (h i hi) (h j hj)

section Variational

noncomputable def KL (q r : R → ℝ) : ℝ := ∑ u,q u*Real.log (q u/r u)

omit [Fintype I] [DecidableEq I] in
theorem KL_nonneg (q r : R → ℝ) (hq : weight q) (hr : weight r)
    (hs : ∀ u,0<q u → 0<r u) : 0≤KL q r := by
  have h (u : R) : q u-r u ≤ q u*Real.log (q u/r u) := by
    by_cases hz : q u=0
    · simp [hz,hr.1 u]
    · have hq' := lt_of_le_of_ne (hq.1 u) (Ne.symm hz)
      have hr' := hs u hq'
      have hlog := Real.log_le_sub_one_of_pos (div_pos hr' hq')
      have hmul := mul_le_mul_of_nonneg_left hlog hq'.le
      rw [Real.log_div (ne_of_gt hr') hz] at hmul
      rw [Real.log_div hz (ne_of_gt hr')]
      have hc : q u*(r u/q u-1)= r u-q u := by field_simp
      rw [hc] at hmul
      linarith
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun u _=>h u)
  rwa [Finset.sum_sub_distrib,hq.2,hr.2,sub_self,← KL] at hsum

noncomputable def conditionWeight (U : R → Finset I) (r : R → ℝ) (i : I) : R → ℝ :=
  fun u=>if i∈U u then r u/mass U r i else 0

omit [Fintype I] in
theorem condition_weight (U : R → Finset I) (r : R → ℝ) (hr : weight r) (i : I)
    (ha : 0<mass U r i) : weight (conditionWeight U r i) := by
  refine ⟨fun u=>by simp only [conditionWeight]; split_ifs <;> simp [div_nonneg (hr.1 u) ha.le],?_⟩
  simp only [conditionWeight]
  have hh : ∑ u, (if i∈U u then r u/mass U r i else 0) =
      (∑ u,if i∈U u then r u else 0)/mass U r i := by
    rw [Finset.sum_div]
    refine Finset.sum_congr rfl (fun u _=>by split_ifs <;> simp)
  rw [hh,← mass,div_self (ne_of_gt ha)]

omit [Fintype I] in
theorem support_KL_bound (U : R → Finset I) (i : I) (q r : R → ℝ)
    (hq : weight q) (hr : weight r) (ha : 0<mass U r i)
    (hU : ∀ u,0<q u → i∈U u) (hS : ∀ u,0<q u → 0<r u) :
    -Real.log (mass U r i) ≤ KL q r := by
  let t := conditionWeight U r i
  have ht : weight t := condition_weight U r hr i ha
  have hpos (u : R) (hq' : 0<q u) : 0<t u := by
    simp [t,conditionWeight,hU u hq',div_pos (hS u hq') ha]
  have hnon := KL_nonneg q t hq ht hpos
  have he (u : R) : q u*Real.log (q u/t u) =
      q u*Real.log (q u/r u)+q u*Real.log (mass U r i) := by
    by_cases hz : q u=0
    · simp [hz]
    · have hq' := lt_of_le_of_ne (hq.1 u) (Ne.symm hz)
      have hp' := hS u hq'
      have ht' := hpos u hq'
      have hlog : Real.log (q u/t u) = Real.log (q u/r u)+Real.log (mass U r i) := by
        simp only [t,conditionWeight,hU u hq',if_true,div_div_eq_mul_div]
        have heq : q u*mass U r i/r u = (q u/r u)*mass U r i := by ring
        rw [heq,Real.log_mul (div_ne_zero hz (ne_of_gt hp')) (ne_of_gt ha)]
      rw [hlog]; ring
  simp only [KL,he,Finset.sum_add_distrib,← Finset.sum_mul,hq.2,one_mul] at hnon
  exact neg_le_iff_add_nonneg.mpr (by simpa [KL,add_comm] using hnon)

noncomputable def incidenceObjective (p a : I → ℝ) : ℝ := ∑ i,p i*Real.log (a i)

omit [DecidableEq I] in
theorem log_tangent_bound (p a b : I → ℝ) (hp : ∀ i,0≤p i)
    (ha : ∀ i,0<a i) (hb : ∀ i,0<b i) (hp1 : ∑ i,p i=1) :
    incidenceObjective p b-incidenceObjective p a ≤ (∑ i,p i*b i/a i)-1 := by
  have h (i : I) : p i*Real.log (b i)-p i*Real.log (a i) ≤ p i*b i/a i-p i := by
    have hh := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (div_pos (hb i) (ha i))) (hp i)
    rw [Real.log_div (ne_of_gt (hb i)) (ne_of_gt (ha i)),mul_sub,mul_sub,mul_one] at hh
    simpa [mul_div_assoc] using hh
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun i _=>h i)
  simpa [Finset.sum_sub_distrib,incidenceObjective,hp1] using hs

def directional (p a : I → ℝ) (U : R → Finset I) : Prop :=
  ∀ u, ∑ i ∈ U u, p i/a i ≤ 1

theorem cross_directional_eq (p a : I → ℝ) (U : R → Finset I) (r : R → ℝ) :
    ∑ i,p i*mass U r i/a i = ∑ u,r u*(∑ i∈U u,p i/a i) := by
  simp only [mass,Finset.mul_sum,Finset.sum_div]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun u _=> ?_)
  have hf : Finset.univ.filter (fun i : I=>i∈U u)=U u := by ext i; simp
  rw [← hf]
  simp only [Finset.sum_filter,Finset.mem_filter,Finset.mem_univ,true_and]
  refine Finset.sum_congr rfl (fun i _=> ?_)
  split_ifs <;> ring
theorem cross_directional (p a : I → ℝ) (U : R → Finset I) (r : R → ℝ)
    (hr : weight r) (hd : directional p a U) :
    ∑ i,p i*mass U r i/a i ≤ 1 := by
  rw [cross_directional_eq]
  calc
    _ ≤ ∑ u,r u*1 := Finset.sum_le_sum (fun u _=>mul_le_mul_of_nonneg_left (hd u) (hr.1 u))
    _ = 1 := by simp [hr.2]

theorem directional_global_max (p : I → ℝ) (hp : ∀ i,0≤p i)
    (hp1 : ∑ i,p i=1) (U : R → Finset I) (a : I → ℝ) (ha : ∀ i,0<a i)
    (hd : directional p a U) (r : R → ℝ) (hr : weight r) (hb : ∀ i,0<mass U r i) :
    incidenceObjective p (mass U r) ≤ incidenceObjective p a := by
  linarith [log_tangent_bound p a (mass U r) hp ha hb hp1,cross_directional p a U r hr hd]

theorem directional_tight (p : I → ℝ) (hp1 : ∑ i,p i=1)
    (U : R → Finset I) (r : R → ℝ) (hr : weight r) (ha : ∀ i,0<mass U r i)
    (hd : directional p (mass U r) U) (u : R) (hu : r u≠0) :
    ∑ i∈U u,p i/mass U r i = 1 := by
  have hsum := cross_directional_eq p (mass U r) U r
  have hh : ∑ i,p i*mass U r i/mass U r i = 1 := by
    simp [ne_of_gt (ha _),hp1]
  have hsum' : ∑ j,r j*(∑ i∈U j,p i/mass U r i) = ∑ j,r j*1 := by
    rw [← hsum,hh]; simp [hr.2]
  have he := (Finset.sum_eq_sum_iff_of_le (fun j _=>mul_le_mul_of_nonneg_left (hd j) (hr.1 j))).mp hsum' u (Finset.mem_univ u)
  exact mul_left_cancel₀ hu he

theorem candidate_marginal (p : I → ℝ) (hp1 : ∑ i,p i=1)
    (U : R → Finset I) (r : R → ℝ) (hr : weight r) (ha : ∀ i,0<mass U r i)
    (hd : directional p (mass U r) U) (u : R) :
    ∑ i,p i*conditionWeight U r i u = r u := by
  have he : ∑ i,p i*conditionWeight U r i u = r u*(∑ i∈U u,p i/mass U r i) := by
    simp only [conditionWeight,Finset.mul_sum]
    have hf : Finset.univ.filter (fun i : I=>i∈U u)=U u := by ext i; simp
    rw [← hf]
    simp only [Finset.sum_filter,Finset.mem_filter,Finset.mem_univ,true_and]
    refine Finset.sum_congr rfl (fun i _=> ?_)
    split_ifs <;> ring
  rw [he]
  by_cases h : r u=0
  · simp [h]
  · rw [directional_tight p hp1 U r hr ha hd u h,mul_one]

omit [Fintype I] in
theorem candidate_KL (U : R → Finset I) (r : R → ℝ) (hr : weight r) (i : I)
    (ha : 0<mass U r i) :
    KL (conditionWeight U r i) r = -Real.log (mass U r i) := by
  have h (u : R) : conditionWeight U r i u * Real.log (conditionWeight U r i u/r u) =
      conditionWeight U r i u * (-Real.log (mass U r i)) := by
    by_cases hu : i∈U u
    · by_cases hz : r u=0
      · simp [conditionWeight,hu,hz]
      · have he : r u/mass U r i/r u = (mass U r i)⁻¹ := by field_simp
        simp [conditionWeight,hu,he,Real.log_inv]
    · simp [conditionWeight,hu]
  simp only [KL,h,← Finset.sum_mul,(condition_weight U r hr i ha).2,one_mul]

noncomputable def channelMI (p : I → ℝ) (q : I → R → ℝ) (r : R → ℝ) : ℝ :=
  ∑ i,p i*KL (q i) r

theorem channelMI_bound (p : I → ℝ) (hp : ∀ i,0≤p i) (U : R → Finset I)
    (q : I → R → ℝ) (r : R → ℝ) (hr : weight r) (hq : ∀ i,weight (q i))
    (ha : ∀ i,0<mass U r i) (hU : ∀ i u,0<q i u → i∈U u)
    (hS : ∀ i u,0<q i u → 0<r u) :
    -incidenceObjective p (mass U r) ≤ channelMI p q r := by
  simp only [incidenceObjective,channelMI,← Finset.sum_neg_distrib,← mul_neg]
  exact Finset.sum_le_sum (fun i _=>mul_le_mul_of_nonneg_left (support_KL_bound U i (q i) r (hq i) hr (ha i) (hU i) (hS i)) (hp i))

theorem candidate_optimal (p : I → ℝ) (hp : ∀ i,0≤p i) (hp1 : ∑ i,p i=1)
    (U : R → Finset I) (r : R → ℝ) (hr : weight r) (ha : ∀ i,0<mass U r i)
    (hd : directional p (mass U r) U) :
    let q := conditionWeight U r
    (∀ i,weight (q i)) ∧ (∀ i u,0<q i u → i∈U u) ∧
    (∀ u,∑ i,p i*q i u=r u) ∧
    channelMI p q r = -incidenceObjective p (mass U r) ∧
    ∀ (q' : I → R → ℝ) (r' : R → ℝ), weight r' → (∀ i,weight (q' i)) →
      (∀ i,0<mass U r' i) → (∀ i u,0<q' i u → i∈U u) →
      (∀ i u,0<q' i u → 0<r' u) →
      channelMI p q r ≤ channelMI p q' r' := by
  refine ⟨fun i=>condition_weight U r hr i (ha i),?_,candidate_marginal p hp1 U r hr ha hd,?_,?_⟩
  · intro i u h
    by_contra hn
    simp [conditionWeight,hn] at h
  · simp [channelMI,candidate_KL U r hr _ (ha _),incidenceObjective,Finset.sum_neg_distrib]
  · intro q' r' hr' hq' hb hU hS
    have he : channelMI p (conditionWeight U r) r = -incidenceObjective p (mass U r) := by
      simp [channelMI,candidate_KL U r hr _ (ha _),incidenceObjective,Finset.sum_neg_distrib]
    rw [he]
    exact le_trans (neg_le_neg (directional_global_max p hp hp1 U _ ha hd r' hr' hb))
      (channelMI_bound p hp U q' r' hr' hq' hb hU hS)

end Variational
end RectangleContact

#print axioms RectangleContact.mass_nonneg
#print axioms RectangleContact.cross_mass
#print axioms RectangleContact.cross_one
#print axioms RectangleContact.cross_le_one
#print axioms RectangleContact.positive_ratio_unique
#print axioms RectangleContact.rectangle_marginal_unique
#print axioms RectangleContact.contacts_subsingleton
#print axioms RectangleContact.contacts_finite
#print axioms RectangleContact.joint_sum_i
#print axioms RectangleContact.joint_sum_v
#print axioms RectangleContact.joint_sum_u
#print axioms RectangleContact.joint_Z
#print axioms RectangleContact.joint_reconstruct
#print axioms RectangleContact.joint_condIndependent
#print axioms RectangleContact.rectangle_joint_law
#print axioms RectangleContact.rowSupport_iff
#print axioms RectangleContact.colSupport_iff
#print axioms RectangleContact.finite_law_rectangle
#print axioms RectangleContact.entropy_split
#print axioms RectangleContact.rectangle_entropy_left
#print axioms RectangleContact.rectangle_entropy_right
#print axioms RectangleContact.sum_pushed
#print axioms RectangleContact.pushed_weight
#print axioms RectangleContact.pushed_mass
#print axioms RectangleContact.family_contact
#print axioms RectangleContact.finite_contact_membership
#print axioms RectangleContact.contactValues_sum
#print axioms RectangleContact.rectangle_entropy_left_nonneg
#print axioms RectangleContact.rectangle_entropy_right_nonneg
#print axioms RectangleContact.contact_witness
#print axioms RectangleContact.finite_law_at_most_one
#print axioms RectangleContact.KL_nonneg
#print axioms RectangleContact.condition_weight
#print axioms RectangleContact.support_KL_bound
#print axioms RectangleContact.log_tangent_bound
#print axioms RectangleContact.cross_directional_eq
#print axioms RectangleContact.cross_directional
#print axioms RectangleContact.directional_global_max
#print axioms RectangleContact.directional_tight
#print axioms RectangleContact.candidate_marginal
#print axioms RectangleContact.candidate_KL
#print axioms RectangleContact.channelMI_bound
#print axioms RectangleContact.candidate_optimal
