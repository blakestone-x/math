import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sigma
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic
open scoped BigOperators RealInnerProductSpace
namespace Multisphere
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem weighted_variance {I : Type*} [Fintype I] (w : I→ℝ) (x : I→E) (c : E)
    (hw : ∑ i,w i=1) :
    let m := ∑ i,w i • x i
    ∑ i,w i*‖x i-c‖^2 = (∑ i,w i*‖x i‖^2) - ‖m‖^2 + ‖m-c‖^2 := by
  dsimp
  have h_inner : ⟪∑ i,w i • x i,c⟫ = ∑ i,w i*⟪x i,c⟫ := by simp [sum_inner,real_inner_smul_left]
  rw [norm_sub_sq_real (∑ i,w i • x i) c,h_inner]
  simp_rw [norm_sub_sq_real,mul_add,mul_sub,Finset.sum_add_distrib,Finset.sum_sub_distrib]
  have he : (∑ i,w i*(2*⟪x i,c⟫))=2*∑ i,w i*⟪x i,c⟫ := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun i _=>by ring)
  rw [he,← Finset.sum_mul,hw,one_mul]
  ring

theorem orthogonal_sum_sq {I : Type*} [Fintype I] (x : I→E)
    (hx : ∀ i j,i≠j→⟪x i,x j⟫=0) : ‖∑ i,x i‖^2=∑ i,‖x i‖^2 := by
  classical
  rw [← real_inner_self_eq_norm_sq, sum_inner]
  refine Finset.sum_congr rfl (fun i _=>?_ )
  rw [inner_sum,← real_inner_self_eq_norm_sq]
  exact Finset.sum_eq_single i (fun j _ hj=>hx i j hj.symm) (by simp)

theorem midpoint_identity (x y c : E) :
    (‖x-c‖^2+‖y-c‖^2)/2 = ‖(1/2:ℝ) • (x+y)-c‖^2+‖x-y‖^2/4 := by
  rw [norm_sub_sq_real x c,norm_sub_sq_real y c,norm_sub_sq_real ((1/2:ℝ) • (x+y)) c,
    norm_sub_sq_real x y,norm_smul,Real.norm_eq_abs,abs_of_nonneg (by norm_num : 0≤(1/2:ℝ)),
    mul_pow,norm_add_sq_real,real_inner_smul_left,inner_add_left]
  ring

noncomputable def baseRadiusSq (g : ℕ) : ℝ := ((g:ℝ)-1)/(2*(g:ℝ))
noncomputable def baseRadius (g : ℕ) : ℝ := Real.sqrt (baseRadiusSq g)
noncomputable def centroid {g : ℕ} (x : Fin g→E) : E := (g:ℝ)⁻¹ • (∑ i,x i)

theorem centroid_inner {g : ℕ} (_hg : 0<g) (x : Fin g→E)
    (hx : ∀ i j,i≠j→⟪x i,x j⟫=0) (i : Fin g) :
    ⟪x i,centroid x⟫=(g:ℝ)⁻¹*‖x i‖^2 := by
  classical
  rw [centroid,real_inner_smul_right,inner_sum,← real_inner_self_eq_norm_sq]
  congr 1
  exact Finset.sum_eq_single i (fun j _ hj=>hx i j hj.symm) (by simp)

theorem centroid_norm {g : ℕ} (x : Fin g→E)
    (hx : ∀ i j,i≠j→⟪x i,x j⟫=0) :
    ‖centroid x‖^2=(g:ℝ)⁻¹^2 * ∑ i,‖x i‖^2 := by
  rw [centroid,norm_smul,Real.norm_eq_abs,mul_pow, sq_abs,orthogonal_sum_sq x hx]

theorem transversal_radius {g : ℕ} (hg : 0<g) (x : Fin g→E)
    (hx : ∀ i j,i≠j→⟪x i,x j⟫=0) (hn : ∀ i,‖x i‖^2=1/2) :
    (∀ i,‖x i-centroid x‖^2=baseRadiusSq g) ∧
    (∀ (c : E) (R : ℝ),(∀ i,‖x i-c‖^2≤R) → baseRadiusSq g≤R) := by
  have hgR : 0<(g:ℝ) := by exact_mod_cast hg
  have hnorm : ‖centroid x‖^2=1/(2*(g:ℝ)) := by
    rw [centroid_norm x hx]
    simp [hn,Finset.sum_const,nsmul_eq_mul]
    field_simp
  constructor
  · intro i
    rw [norm_sub_sq_real,centroid_inner hg x hx,hn,hnorm,baseRadiusSq]
    field_simp; ring
  · intro c R hR
    have hw : ∑ _ : Fin g,(g:ℝ)⁻¹=1 := by simp [Finset.sum_const,nsmul_eq_mul,ne_of_gt hgR]
    have hv := weighted_variance (fun _ : Fin g=>(g:ℝ)⁻¹) x c hw
    have hm : (∑ i : Fin g,(g:ℝ)⁻¹ • x i)=centroid x := by simp [centroid,Finset.smul_sum]
    dsimp at hv
    rw [hm,hnorm] at hv
    have hsum : ∑ i : Fin g,(g:ℝ)⁻¹*‖x i‖^2=1/2 := by
      simp_rw [hn]
      rw [← Finset.sum_mul,hw,one_mul]
    rw [hsum] at hv
    have hle : ∑ i : Fin g,(g:ℝ)⁻¹*‖x i-c‖^2≤R := by
      calc
        _≤∑ _ : Fin g,(g:ℝ)⁻¹*R:=Finset.sum_le_sum (fun i _=>mul_le_mul_of_nonneg_left (hR i) (inv_nonneg.mpr hgR.le))
        _=_:=by rw [← Finset.sum_mul,hw,one_mul]
    have hr0 : baseRadiusSq g=1/2-1/(2*(g:ℝ)):=by unfold baseRadiusSq; field_simp
    rw [hr0]
    linarith [sq_nonneg ‖centroid x-c‖]

theorem midpoint_norm_sq (x y : E) (hx : ‖x‖^2=1/2) (hy : ‖y‖^2=1/2) :
    ‖(1/2:ℝ) • (x+y)‖^2=1/2-‖x-y‖^2/4 := by
  simpa [sub_zero,hx,hy] using (show (‖x-(0:E)‖^2+‖y-0‖^2)/2-‖x-y‖^2/4 =
      ‖(1/2:ℝ) • (x+y)-0‖^2 by linarith [midpoint_identity x y (0:E)]).symm

theorem repeated_group_radius {g : ℕ} (hg : 0<g) (x : Fin g→E) (j : Fin g) (y : E)
    (hx : ∀ i k,i≠k→⟪x i,x k⟫=0) (hy : ∀ i,i≠j→⟪y,x i⟫=0)
    (hn : ∀ i,‖x i‖^2=1/2) (hyn : ‖y‖^2=1/2)
    (c : E) (R : ℝ) (hR : ∀ i,‖x i-c‖^2≤R) (hRy : ‖y-c‖^2≤R) :
    baseRadiusSq g+‖x j-y‖^2/(4*(g:ℝ)^2) ≤ R := by
  classical
  have hgR : 0<(g:ℝ) := by exact_mod_cast hg
  let u := ‖x j-y‖^2/4
  let w := fun i : Fin g=>if i=j then (1/2:ℝ) • (x j+y) else x i
  have hw_orth (i k : Fin g) (hik : i≠k) : ⟪w i,w k⟫=0 := by
    by_cases hi : i=j <;> by_cases hk : k=j
    · exact False.elim (hik (hi.trans hk.symm))
    · subst i
      simp [w,hk,real_inner_smul_left,inner_add_left,hx j k hik,hy k hk]
    · subst k
      have hy' : ⟪x i,y⟫=0 := by rw [real_inner_comm]; exact hy i hi
      simp [w,hi,real_inner_smul_right,inner_add_right,hx i j hi,hy']
    · simp [w,hi,hk,hx i k hik]
  have hw_norm (i : Fin g) : ‖w i‖^2=1/2-(if i=j then u else 0) := by
    by_cases hi : i=j
    · subst i
      simp only [w,if_true,u]
      exact midpoint_norm_sq (x j) y (hn j) hyn
    · simp [w,hi,hn]
  have hsum : ∑ i,‖w i‖^2=(g:ℝ)/2-u := by
    simp_rw [hw_norm,Finset.sum_sub_distrib]
    simp [Finset.sum_const,nsmul_eq_mul,Finset.sum_ite_eq']
    ring
  have hcent : ‖centroid w‖^2=(g:ℝ)⁻¹^2*((g:ℝ)/2-u) := by rw [centroid_norm w hw_orth,hsum]
  have hw_bound (i : Fin g) : ‖w i-c‖^2+(if i=j then u else 0)≤R := by
    by_cases hi : i=j
    · subst i
      simp only [w,u,if_true]
      linarith [midpoint_identity (x j) y c,hR j,hRy]
    · simpa [w,hi] using hR i
  have hw1 : ∑ _ : Fin g,(g:ℝ)⁻¹=1 := by simp [Finset.sum_const,nsmul_eq_mul,ne_of_gt hgR]
  have hv := weighted_variance (fun _ : Fin g=>(g:ℝ)⁻¹) w c hw1
  have hm : (∑ i : Fin g,(g:ℝ)⁻¹ • w i)=centroid w := by simp [centroid,Finset.smul_sum]
  dsimp at hv
  rw [hm,hcent] at hv
  simp_rw [← Finset.mul_sum] at hv
  rw [hsum] at hv
  have hle : (∑ i,(g:ℝ)⁻¹*‖w i-c‖^2)+(g:ℝ)⁻¹*u≤R := by
    have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _=>mul_le_mul_of_nonneg_left (hw_bound i) (inv_nonneg.mpr hgR.le))
    simp_rw [mul_add,Finset.sum_add_distrib,← Finset.mul_sum] at h
    rw [Finset.sum_ite_eq'] at h
    simp only [Finset.mem_univ,if_true,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin] at h
    have hg1 : (g:ℝ)⁻¹*(g:ℝ)=1 := inv_mul_cancel₀ (ne_of_gt hgR)
    rw [← mul_assoc,hg1,one_mul] at h
    rwa [Finset.mul_sum] at h
  have hbase : baseRadiusSq g+‖x j-y‖^2/(4*(g:ℝ)^2) =
      (g:ℝ)⁻¹*((g:ℝ)/2-u)-(g:ℝ)⁻¹^2*((g:ℝ)/2-u)+(g:ℝ)⁻¹*u := by
    dsimp [baseRadiusSq,u]
    field_simp; ring
  rw [hbase]
  rw [Finset.mul_sum] at hv
  linarith [sq_nonneg ‖centroid w-c‖]

theorem baseRadius_bounds {g : ℕ} (hg : 2≤g) :
    0≤baseRadius g ∧ baseRadius g≤3/4 ∧ baseRadius g^2=baseRadiusSq g := by
  have hgR : (2:ℝ)≤g := by exact_mod_cast hg
  have h0 : 0≤baseRadiusSq g := by unfold baseRadiusSq; exact div_nonneg (by linarith) (by positivity)
  have hle : baseRadiusSq g≤(3/4:ℝ)^2 := by
    unfold baseRadiusSq
    apply (div_le_iff₀ (by positivity)).2
    linarith
  exact ⟨Real.sqrt_nonneg _,(Real.sqrt_le_iff.mpr ⟨by norm_num,hle⟩),Real.sq_sqrt h0⟩

theorem radius_gap {g : ℕ} (hg : 2≤g) {s : ℝ} (hs : 0<s) (hs1 : s≤1)
    {R : ℝ} (hR : 0≤R) (h : baseRadiusSq g+s^2/(4*(g:ℝ)^2)≤R^2) :
    baseRadius g+s^2/(8*(g:ℝ)^2)≤R := by
  have hgR : (2:ℝ)≤g := by exact_mod_cast hg
  have ⟨hb,hb1,hb2⟩:=baseRadius_bounds hg
  let δ := s^2/(8*(g:ℝ)^2)
  have hδ : 0<δ := by dsimp [δ]; positivity
  have hδ1 : δ≤1/4 := by
    dsimp [δ]
    apply (div_le_iff₀ (by positivity)).2
    nlinarith [sq_nonneg ((g:ℝ)-2),mul_nonneg hs.le (sub_nonneg.mpr hs1)]
  have he : (baseRadius g+δ)^2≤baseRadiusSq g+2*δ := by
    nlinarith [hb2,mul_nonneg hδ.le (show 0≤2-2*baseRadius g-δ by linarith)]
  have h' : baseRadiusSq g+2*δ≤R^2 := by
    convert h using 1; dsimp [δ]; ring
  nlinarith [he.trans h',hb,hδ]

theorem no_duplicate_extension {g : ℕ} (hg : 2≤g) (x : Fin g→E) (j : Fin g) (y : E)
    (hx : ∀ i k,i≠k→⟪x i,x k⟫=0) (hy : ∀ i,i≠j→⟪y,x i⟫=0)
    (hn : ∀ i,‖x i‖^2=1/2) (hyn : ‖y‖^2=1/2)
    (s : ℝ) (hs : 0<s) (hs1 : s≤1) (hsep : s≤‖x j-y‖) :
    ¬∃ c : E, (∀ i,‖x i-c‖≤baseRadius g+s^2/(16*(g:ℝ)^2)) ∧
      ‖y-c‖≤baseRadius g+s^2/(16*(g:ℝ)^2) := by
  rintro ⟨c,hc,hyc⟩
  let r := baseRadius g+s^2/(16*(g:ℝ)^2)
  have hgR : 0<(g:ℝ) := by exact_mod_cast (by omega : 0<g)
  have hr : 0≤r := by dsimp [r,baseRadius]; positivity
  have h1 := repeated_group_radius (by omega : 0<g) x j y hx hy hn hyn c (r^2)
    (fun i=>by nlinarith [norm_nonneg (x i-c),hc i]) (by nlinarith [norm_nonneg (y-c),hyc])
  have h2 : baseRadiusSq g+s^2/(4*(g:ℝ)^2)≤r^2 :=
    le_trans (add_le_add (le_refl _) (div_le_div_of_nonneg_right (pow_le_pow_left₀ hs.le hsep 2) (show 0≤(4:ℝ)*(g:ℝ)^2 by positivity))) h1
  have h3 := radius_gap hg hs hs1 hr h2
  dsimp [r] at h3
  have hd : 0<s^2/(16*(g:ℝ)^2) := by positivity
  linarith [show s^2/(8*(g:ℝ)^2)=2*(s^2/(16*(g:ℝ)^2)) by ring]

section Faces
variable {g : ℕ} {q : Fin g→ℕ}
abbrev Vertex (q : Fin g→ℕ) := Σ i : Fin g, Fin (q i)
abbrev Tuple (q : Fin g→ℕ) := ∀ i : Fin g,Fin (q i)

def siteEmb (u : Tuple q) : Fin g ↪ Vertex q :=
  ⟨fun i=>⟨i,u i⟩,fun {_ _} h=>congrArg Sigma.fst h⟩
def trFace (u : Tuple q) : Finset (Vertex q) := Finset.univ.map (siteEmb u)

theorem trFace_card (u : Tuple q) : (trFace u).card=g := by simp [trFace]
theorem trFace_has (u : Tuple q) (i : Fin g) : siteEmb u i ∈ trFace u :=
  Finset.mem_map.mpr ⟨i,Finset.mem_univ _,rfl⟩
theorem trFace_mem (u : Tuple q) (v : Vertex q) :
    v∈trFace u ↔ v=siteEmb u v.1 := by
  constructor
  · intro hv
    obtain ⟨i,_,he⟩:=Finset.mem_map.mp hv
    have hh : i=v.1 := congrArg Sigma.fst he
    subst i
    exact he.symm
  · intro h
    rw [h]
    exact trFace_has u _

theorem trFace_injective : Function.Injective (trFace (q:=q)) := by
  intro u v h
  funext i
  have hm : siteEmb u i∈trFace v := h ▸ trFace_has u i
  have he := (trFace_mem v _).mp hm
  change (⟨i,u i⟩ : Vertex q)=⟨i,v i⟩ at he
  exact eq_of_heq (Sigma.mk.inj he).2

def cechFace (pos : Vertex q→E) (r : ℝ) (s : Finset (Vertex q)) : Prop :=
  ∃ c : E,∀ v∈s,‖pos v-c‖≤r

theorem transversal_cech {pos : Vertex q→E} (hg : 2≤g)
    (hcross : ∀ a b,a.1≠b.1→⟪pos a,pos b⟫=0)
    (hn : ∀ a,‖pos a‖^2=1/2) (u : Tuple q) :
    cechFace pos (baseRadius g) (trFace u) := by
  let x := fun i=>pos (siteEmb u i)
  have hx (i j : Fin g) (h : i≠j) : ⟪x i,x j⟫=0 := hcross _ _ h
  have hv := (transversal_radius (by omega : 0<g) x hx (fun i=>hn _)).1
  refine ⟨centroid x,?_⟩
  intro v h
  obtain ⟨i,_,rfl⟩:=Finset.mem_map.mp h
  have he := hv i
  obtain ⟨hb,_,hb2⟩:=baseRadius_bounds hg
  change ‖x i-centroid x‖≤baseRadius g
  nlinarith [norm_nonneg (x i-centroid x)]

theorem no_cech_superset {pos : Vertex q→E} (hg : 2≤g)
    (hcross : ∀ a b,a.1≠b.1→⟪pos a,pos b⟫=0)
    (hn : ∀ a,‖pos a‖^2=1/2)
    (s : ℝ) (hs : 0<s) (hs1 : s≤1)
    (hsep : ∀ a b,a.1=b.1→a≠b→s≤‖pos a-pos b‖)
    (u : Tuple q) (S : Finset (Vertex q)) (hsub : trFace u ⊆ S) (hcard : g<S.card) :
    ¬cechFace pos (baseRadius g+s^2/(16*(g:ℝ)^2)) S := by
  classical
  have he : ¬S⊆trFace u := fun h=> Nat.not_lt_of_ge (by simpa [trFace_card] using Finset.card_le_card h) hcard
  have he' : ∃ v∈S,v∉trFace u := by
    by_contra h
    push Not at h
    exact he (fun v hv=>h v hv)
  obtain ⟨v,hv,hnv⟩:=he'
  let j:=v.1
  let x:=fun i=>pos (siteEmb u i)
  have hne : siteEmb u j≠v := fun h=>hnv (h ▸ trFace_has u j)
  have hh : s≤‖x j-pos v‖ := hsep _ _ rfl hne
  apply fun H=>no_duplicate_extension hg x j (pos v) (fun i k h=>hcross _ _ h)
    (fun i hi=>hcross _ _ (Ne.symm hi)) (fun i=>hn _) (hn v) s hs hs1 hh ?_
  obtain ⟨c,hc⟩:=H
  exact ⟨c,fun i=>hc _ (hsub (trFace_has u i)),hc v hv⟩

end Faces

section Chains
variable {g : ℕ} {q : Fin g→ℕ}
variable {K : Type*} [Field K]

def earlier (v w : Vertex q) : Prop := v.1<w.1 ∨ (v.1=w.1 ∧ v.2.val<w.2.val)

noncomputable def vertexRank (S : Finset (Vertex q)) (v : Vertex q) : ℕ := by
  classical exact (S.filter fun w=>earlier w v).card

theorem trFace_rank (u : Tuple q) (i : Fin g) : vertexRank (trFace u) (siteEmb u i)=i.val := by
  classical
  rw [vertexRank,trFace,Finset.filter_map,Finset.card_map]
  have he : Finset.univ.filter (fun j : Fin g=>earlier (siteEmb u j) (siteEmb u i))=Finset.Iio i := by
    ext j
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_Iio,earlier,siteEmb,Function.Embedding.coeFn_mk]
    constructor
    · rintro (h|⟨h,hh⟩)
      · exact h
      · subst j; exact False.elim ((lt_irrefl _) hh)
    · exact Or.inl
  change (Finset.univ.filter (fun j : Fin g=>earlier (siteEmb u j) (siteEmb u i))).card=i.val
  rw [he,Fin.card_Iio]

abbrev Chain (q : Fin g→ℕ) (K : Type*) := Finset (Vertex q)→K

noncomputable def boundaryColumn (S : Finset (Vertex q)) : Chain q K := by
  classical exact fun T=>∑ v∈S,if S.erase v=T then (-1:K)^(vertexRank S v) else 0

noncomputable def boundary (c : Chain q K) : Chain q K := fun T=>∑ S,c S*boundaryColumn S T

theorem trFace_boundary (u : Tuple q) (T : Finset (Vertex q)) :
    boundaryColumn (K:=K) (trFace u) T =
      ∑ i : Fin g,if (trFace u).erase (siteEmb u i)=T then (-1:K)^i.val else 0 := by
  classical
  unfold boundaryColumn
  rw [show trFace u=Finset.univ.map (siteEmb u) from rfl,Finset.sum_map]
  change (∑ i : Fin g,if (trFace u).erase (siteEmb u i)=T then (-1:K)^(vertexRank (trFace u) (siteEmb u i)) else 0)=_
  simp only [trFace_rank]
  rfl

abbrev Choice (base : Tuple q) := ∀ i : Fin g,{v : Fin (q i) // v ≠ base i}

def pick (base : Tuple q) (v : Choice base) (ε : Fin g→Bool) : Tuple q :=
  fun i=>if ε i then (v i).val else base i

def flip (ε : Fin g→Bool) (i : Fin g) : Fin g→Bool := Function.update ε i (!ε i)

theorem flip_self (ε : Fin g→Bool) (i : Fin g) : flip ε i i= !ε i := by simp [flip]
theorem flip_other (ε : Fin g→Bool) (i j : Fin g) (h : j≠i) : flip ε i j=ε j := by simp [flip,Function.update_of_ne h]
theorem flip_involutive (i : Fin g) : Function.Involutive (fun ε=>flip ε i) := by
  intro ε; funext j
  by_cases hj : j=i
  · subst j; simp [flip_self]
  · simp [flip_other, hj]

def sign (ε : Fin g→Bool) : K := ∏ i,if ε i then 1 else (-1:K)

theorem sign_flip (ε : Fin g→Bool) (i : Fin g) : sign (K:=K) (flip ε i)=-sign (K:=K) ε := by
  unfold sign
  rw [← Finset.prod_erase_mul _ _ (Finset.mem_univ i),← Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
  have he : ∏ j∈Finset.univ.erase i,(if flip ε i j then 1 else (-1:K)) =
      ∏ j∈Finset.univ.erase i,(if ε j then 1 else (-1:K)) := by
    refine Finset.prod_congr rfl (fun j hj=> ?_)
    rw [flip_other ε i j (Finset.mem_erase.mp hj).1]
  rw [he,flip_self]
  cases ε i <;> simp

theorem erase_flip_face (base : Tuple q) (v : Choice base) (ε : Fin g→Bool) (i : Fin g) :
    (trFace (pick base v (flip ε i))).erase (siteEmb (pick base v (flip ε i)) i) =
      (trFace (pick base v ε)).erase (siteEmb (pick base v ε) i) := by
  simp only [trFace,← Finset.map_erase]
  ext a
  simp only [Finset.mem_map,Finset.mem_erase,Finset.mem_univ,and_true]
  constructor <;> rintro ⟨j,hj,h⟩
  · exact ⟨j,hj,by simpa [siteEmb,pick,flip_other ε i j hj] using h⟩
  · exact ⟨j,hj,by simpa [siteEmb,pick,flip_other ε i j hj] using h⟩

noncomputable def cycle (base : Tuple q) (v : Choice base) : Chain q K := by
  classical exact fun S=>∑ ε : Fin g→Bool,if trFace (pick base v ε)=S then sign ε else 0

theorem cycle_boundary_expansion (base : Tuple q) (v : Choice base) (T : Finset (Vertex q)) :
    boundary (K:=K) (cycle base v) T =
      ∑ i : Fin g,∑ ε : Fin g→Bool,
        sign ε*(if (trFace (pick base v ε)).erase (siteEmb (pick base v ε) i)=T then (-1:K)^i.val else 0) := by
  classical
  simp only [boundary,cycle,Finset.sum_mul]
  rw [Finset.sum_comm]
  have he (ε : Fin g→Bool) :
      ∑ S : Finset (Vertex q),(if trFace (pick base v ε)=S then sign (K:=K) ε else 0)*boundaryColumn S T =
      sign ε*boundaryColumn (trFace (pick base v ε)) T := by
    simp only [ite_mul,zero_mul,Finset.sum_ite_eq,Finset.mem_univ,if_true]
  simp_rw [he,trFace_boundary,Finset.mul_sum]
  rw [Finset.sum_comm]

theorem cycle_is_cycle (base : Tuple q) (v : Choice base) :
    boundary (K:=K) (cycle base v)=0 := by
  classical
  funext T
  rw [cycle_boundary_expansion]
  apply Finset.sum_eq_zero
  intro i hi
  let f := fun ε : Fin g→Bool=>sign (K:=K) ε*(if (trFace (pick base v ε)).erase (siteEmb (pick base v ε) i)=T then (-1:K)^i.val else 0)
  have hneg (ε : Fin g→Bool) : f (flip ε i) = -f ε := by
    dsimp [f]
    rw [erase_flip_face,sign_flip,neg_mul]
  let S := (Finset.univ : Finset (Fin g→Bool)).filter fun ε=>ε i=true
  let U := (Finset.univ : Finset (Fin g→Bool)).filter fun ε=>¬ε i=true
  have hsum : ∑ ε∈S,f ε = -∑ ε∈U,f ε := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_bij (fun ε _=>flip ε i) ?_ ?_ ?_ ?_
    · intro a ha
      simp only [S,Finset.mem_filter,Finset.mem_univ,true_and] at ha
      simp [U,flip_self,ha]
    · intro a _ b _ hab
      exact (flip_involutive i).injective hab
    · intro a ha
      simp only [U,Finset.mem_filter,Finset.mem_univ,true_and] at ha
      refine ⟨flip a i,?_,flip_involutive i a⟩
      simp [S,flip_self,ha]
    · intro a _
      rw [hneg,neg_neg]
  have hsplit : ∑ ε∈S,f ε+∑ ε∈U,f ε=∑ ε,f ε :=
    Finset.sum_filter_add_sum_filter_not _ _ _
  change ∑ ε,f ε=0
  rw [← hsplit,hsum,neg_add_cancel]

def topFace {base : Tuple q} (v : Choice base) : Finset (Vertex q) :=
  trFace (fun i=>(v i).val)

theorem pick_eq_top_iff {base : Tuple q} (v w : Choice base) (ε : Fin g→Bool) :
    trFace (pick base w ε)=topFace v ↔ w=v ∧ ε=(fun _=>true) := by
  constructor
  · intro h
    have he := trFace_injective h
    have hε (i : Fin g) : ε i=true := by
      have hh := congrFun he i
      by_cases h : ε i=true
      · exact h
      · simp [pick,h] at hh
        exact False.elim ((v i).property hh.symm)
    refine ⟨?_,funext hε⟩
    funext i
    apply Subtype.ext
    simpa [pick,hε i] using congrFun he i
  · rintro ⟨rfl,rfl⟩
    change trFace (pick base w (fun _=>true))=trFace (fun i=>(w i).val)
    rfl

theorem cycle_coord {base : Tuple q} (v w : Choice base) :
    cycle (K:=K) base w (topFace v)=if w=v then 1 else 0 := by
  classical
  simp only [cycle,pick_eq_top_iff]
  by_cases h : w=v
  · subst w
    simp [sign]
  · simp [h]

theorem cycle_independent (base : Tuple q) : LinearIndependent K (cycle (K:=K) base) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro a h v
  have he := congrFun h (topFace v)
  simp only [Finset.sum_apply,Pi.smul_apply,cycle_coord,smul_eq_mul,mul_ite,mul_one,mul_zero,
    Finset.sum_ite_eq',Finset.mem_univ,if_true,Pi.zero_apply] at he
  exact he

theorem choices_card (base : Tuple q) :
    Fintype.card (Choice base)=∏ i : Fin g,(q i-1) := by
  classical
  unfold Choice
  rw [Fintype.card_pi]
  change (∏ i : Fin g,Fintype.card {x : Fin (q i) // x≠base i}) = ∏ i : Fin g,(q i-1)
  refine Finset.prod_congr rfl (fun i _=> ?_)
  rw [Fintype.card_subtype_compl]
  have he : Fintype.card {x : Fin (q i) // x=base i}=1 := by
    rw [Fintype.card_subtype]
    simp [Finset.filter_eq']
  rw [he,Fintype.card_fin]

theorem cycle_support {base : Tuple q} (v : Choice base) (S : Finset (Vertex q))
    (h : cycle (K:=K) base v S≠0) :
    S.card=g ∧ ∃ u : Tuple q,S=trFace u := by
  classical
  have hex : ∃ ε : Fin g→Bool,trFace (pick base v ε)=S := by
    by_contra hn
    push Not at hn
    simp [cycle,hn] at h
  obtain ⟨ε,he⟩:=hex
  rw [← he,trFace_card]
  exact ⟨rfl,⟨pick base v ε,rfl⟩⟩

theorem boundary_no_transversal (S : Finset (Vertex q)) (u : Tuple q)
    (h : ¬ trFace u ⊆ S) : boundaryColumn (K:=K) S (trFace u)=0 := by
  classical
  unfold boundaryColumn
  apply Finset.sum_eq_zero
  intro v hv
  have hn : S.erase v≠trFace u := fun he=>h (he ▸ Finset.erase_subset v S)
  simp [hn]

noncomputable def BoundarySpace (higher : Set (Finset (Vertex q))) : Submodule K (Chain q K) :=
  Submodule.span K (boundaryColumn (K:=K) '' higher)

theorem boundarySpace_coord (higher : Set (Finset (Vertex q))) (u : Tuple q)
    (h : ∀ S∈higher, ¬trFace u⊆S) (f : Chain q K)
    (hf : f∈BoundarySpace (K:=K) higher) : f (trFace u)=0 := by
  have he : BoundarySpace (K:=K) higher ≤ (LinearMap.proj (R:=K) (φ:=fun _ : Finset (Vertex q)=>K) (trFace u)).ker := by
    apply Submodule.span_le.mpr
    rintro _ ⟨S,hS,rfl⟩
    exact LinearMap.mem_ker.mpr (boundary_no_transversal S u (h S hS))
  exact LinearMap.mem_ker.mp (he hf)

theorem independent_mod_boundaries (base : Tuple q) (higher : Set (Finset (Vertex q)))
    (h : ∀ S∈higher,∀ u : Tuple q,¬trFace u⊆S) :
    LinearIndependent K (fun v : Choice base=> (BoundarySpace (K:=K) higher).mkQ (cycle base v)) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro a he v
  have hf : (∑ j,a j • cycle (K:=K) base j)∈BoundarySpace (K:=K) higher := by
    apply (Submodule.Quotient.mk_eq_zero _).mp
    rw [← Submodule.mkQ_apply,map_sum]
    simp_rw [map_smul]
    exact he
  have hz := boundarySpace_coord higher (fun i=>(v i).val) (fun S hS=>h S hS _) _ hf
  change (∑ j,a j • cycle (K:=K) base j) (topFace v)=0 at hz
  simp only [Finset.sum_apply,Pi.smul_apply,cycle_coord,smul_eq_mul,mul_ite,mul_one,mul_zero,
    Finset.sum_ite_eq',Finset.mem_univ,if_true] at hz
  exact hz

noncomputable def laterHigher (pos : Vertex q→E) (r : ℝ) : Set (Finset (Vertex q)) :=
  {S | S.card=g+1 ∧ cechFace pos r S}

theorem multisphere_persistent_cycles (base : Tuple q) (pos : Vertex q→E) (hg : 2≤g)
    (hcross : ∀ a b,a.1≠b.1→⟪pos a,pos b⟫=0)
    (hn : ∀ a,‖pos a‖^2=1/2)
    (s : ℝ) (hs : 0<s) (hs1 : s≤1)
    (hsep : ∀ a b,a.1=b.1→a≠b→s≤‖pos a-pos b‖) :
    (∀ v : Choice base, boundary (K:=K) (cycle base v)=0) ∧
    (∀ (v : Choice base) (S : Finset (Vertex q)),cycle (K:=K) base v S≠0→
      S.card=g ∧ cechFace pos (baseRadius g) S) ∧
    LinearIndependent K (fun v : Choice base=>
      (BoundarySpace (K:=K) (laterHigher pos (baseRadius g+s^2/(16*(g:ℝ)^2)))).mkQ (cycle base v)) ∧
    Fintype.card (Choice base)=∏ i : Fin g,(q i-1) := by
  refine ⟨cycle_is_cycle base,?_,?_,choices_card base⟩
  · intro v S h
    obtain ⟨hcard,u,rfl⟩:=cycle_support v S h
    exact ⟨hcard,transversal_cech hg hcross hn u⟩
  · apply independent_mod_boundaries base
    intro S hS u hs'
    exact no_cech_superset hg hcross hn s hs hs1 hsep u S hs'
      (by have h:=hS.1; omega) hS.2

noncomputable def boundaryLinear : Chain q K →ₗ[K] Chain q K where
  toFun := boundary
  map_add' := by
    intro a b
    funext T
    simp [boundary,Pi.add_apply,add_mul,Finset.sum_add_distrib]
  map_smul' := by
    intro r a
    funext T
    simp only [boundary,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,mul_assoc]
    rfl

def supportedSpace (allowed : Set (Finset (Vertex q))) : Submodule K (Chain q K) where
  carrier := {c | ∀ S, S∉allowed→c S=0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb S hS
    change a S+b S=0
    rw [ha S hS,hb S hS,add_zero]
  smul_mem' := by
    intro a c hc S hS
    change a*c S=0
    rw [hc S hS,mul_zero]

noncomputable def EarlyCycles (pos : Vertex q→E) : Submodule K (Chain q K) :=
  supportedSpace (K:=K) {S | S.card=g ∧ cechFace pos (baseRadius g) S} ⊓
    (boundaryLinear (q:=q) (K:=K)).ker

noncomputable def persistentImageMap (pos : Vertex q→E) (r : ℝ) :
    EarlyCycles (K:=K) pos →ₗ[K] (Chain q K ⧸ BoundarySpace (K:=K) (laterHigher pos r)) :=
  (BoundarySpace (K:=K) (laterHigher pos r)).mkQ.comp (EarlyCycles (K:=K) pos).subtype

theorem actual_persistent_rank_lower (base : Tuple q) (pos : Vertex q→E) (hg : 2≤g)
    (hcross : ∀ a b,a.1≠b.1→⟪pos a,pos b⟫=0)
    (hn : ∀ a,‖pos a‖^2=1/2)
    (s : ℝ) (hs : 0<s) (hs1 : s≤1)
    (hsep : ∀ a b,a.1=b.1→a≠b→s≤‖pos a-pos b‖) :
    let r:=baseRadius g+s^2/(16*(g:ℝ)^2)
    (∏ i : Fin g,(q i-1)) ≤ Module.finrank K (LinearMap.range (persistentImageMap (K:=K) pos r)) := by
  classical
  let r:=baseRadius g+s^2/(16*(g:ℝ)^2)
  obtain ⟨hzero,hsupp,hLI,hcard⟩:=multisphere_persistent_cycles (K:=K) base pos hg hcross hn s hs hs1 hsep
  let early (v : Choice base) : EarlyCycles (K:=K) pos :=
    ⟨cycle base v,by
      refine ⟨?_,?_⟩
      · intro S hS
        by_contra hn
        exact hS (hsupp v S hn)
      · exact LinearMap.mem_ker.mpr (hzero v)⟩
  let im (v : Choice base) : LinearMap.range (persistentImageMap (K:=K) pos r) :=
    ⟨persistentImageMap (K:=K) pos r (early v),⟨early v,rfl⟩⟩
  have hlin : LinearIndependent K im := by
    rw [Fintype.linearIndependent_iff] at hLI ⊢
    intro a h
    apply hLI a
    have h' := congrArg (LinearMap.range (persistentImageMap (K:=K) pos r)).subtype h
    change (LinearMap.range (persistentImageMap (K:=K) pos r)).subtype (∑ j,a j • im j)=
      (LinearMap.range (persistentImageMap (K:=K) pos r)).subtype 0 at h'
    rw [map_sum,map_zero] at h'
    simp only [map_smul] at h'
    exact h'
  rw [← hcard]
  exact hlin.fintype_card_le_finrank

end Chains

section OrthogonalEmbedding
variable {g k : ℕ}

noncomputable def blockEmbed (i : Fin g) (x : EuclideanSpace ℝ (Fin k)) :
    EuclideanSpace ℝ (Fin g×Fin k) :=
  WithLp.toLp 2 (fun a=>if a.1=i then x a.2 else 0)

theorem blockEmbed_inner (i j : Fin g) (x y : EuclideanSpace ℝ (Fin k)) :
    ⟪blockEmbed i x,blockEmbed j y⟫ = if i=j then ⟪x,y⟫ else 0 := by
  classical
  rw [PiLp.inner_apply,Fintype.sum_prod_type,PiLp.inner_apply]
  by_cases h : i=j
  · subst j
    simp only [if_true]
    have he (a : Fin g) : ∑ b : Fin k, ⟪(blockEmbed i x).ofLp (a,b),(blockEmbed i y).ofLp (a,b)⟫ =
        if a=i then ∑ b : Fin k,⟪x.ofLp b,y.ofLp b⟫ else 0 := by
      by_cases ha : a=i
      · simp [blockEmbed,ha]
      · simp [blockEmbed,ha]
    simp_rw [he,Finset.sum_ite_eq',Finset.mem_univ,if_true]
  · simp only [h,if_false]
    apply Finset.sum_eq_zero
    intro a _
    apply Finset.sum_eq_zero
    intro b _
    by_cases ha : a=i
    · subst a; simp [blockEmbed,h]
    · simp [blockEmbed,ha]

theorem blockEmbed_norm (i : Fin g) (x : EuclideanSpace ℝ (Fin k)) :
    ‖blockEmbed i x‖^2=‖x‖^2 := by
  rw [← real_inner_self_eq_norm_sq,blockEmbed_inner,if_pos rfl,real_inner_self_eq_norm_sq]

theorem blockEmbed_dist (i : Fin g) (x y : EuclideanSpace ℝ (Fin k)) :
    ‖blockEmbed i x-blockEmbed i y‖=‖x-y‖ := by
  have he : ‖blockEmbed i x-blockEmbed i y‖^2=‖x-y‖^2 := by
    rw [norm_sub_sq_real,norm_sub_sq_real,blockEmbed_norm,blockEmbed_norm,blockEmbed_inner,if_pos rfl]
  exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) (by decide : 2≠0)).mp he

noncomputable def orthogonalSites {q : Fin g→ℕ}
    (sites : ∀ i : Fin g,Fin (q i)→EuclideanSpace ℝ (Fin k)) (v : Vertex q) :
    EuclideanSpace ℝ (Fin g×Fin k) := blockEmbed v.1 (sites v.1 v.2)

theorem explicit_multisphere_rank {q : Fin g→ℕ} {K : Type*} [Field K]
    (base : Tuple q) (sites : ∀ i : Fin g,Fin (q i)→EuclideanSpace ℝ (Fin k))
    (hg : 2≤g) (hn : ∀ i j,‖sites i j‖^2=1/2)
    (s : ℝ) (hs : 0<s) (hs1 : s≤1)
    (hsep : ∀ i a b,a≠b→s≤‖sites i a-sites i b‖) :
    let r:=baseRadius g+s^2/(16*(g:ℝ)^2)
    (∏ i : Fin g,(q i-1))≤Module.finrank K
      (LinearMap.range (persistentImageMap (K:=K) (orthogonalSites sites) r)) := by
  apply actual_persistent_rank_lower base (orthogonalSites sites) hg
    (fun a b hab=>by simp [orthogonalSites,blockEmbed_inner,hab])
    (fun a=>by rw [orthogonalSites,blockEmbed_norm,hn]) s hs hs1
  intro a b hpart hne
  cases a with
  | mk i a=>
    cases b with
    | mk j b=>
      change i=j at hpart
      subst j
      simp only [orthogonalSites,blockEmbed_dist]
      exact hsep i a b (fun h=>hne (by subst b; rfl))

end OrthogonalEmbedding
end Multisphere

#print axioms Multisphere.weighted_variance
#print axioms Multisphere.orthogonal_sum_sq
#print axioms Multisphere.midpoint_identity
#print axioms Multisphere.centroid_inner
#print axioms Multisphere.centroid_norm
#print axioms Multisphere.transversal_radius
#print axioms Multisphere.midpoint_norm_sq
#print axioms Multisphere.repeated_group_radius
#print axioms Multisphere.baseRadius_bounds
#print axioms Multisphere.radius_gap
#print axioms Multisphere.no_duplicate_extension
#print axioms Multisphere.trFace_card
#print axioms Multisphere.trFace_has
#print axioms Multisphere.trFace_mem
#print axioms Multisphere.trFace_injective
#print axioms Multisphere.transversal_cech
#print axioms Multisphere.no_cech_superset
#print axioms Multisphere.trFace_rank
#print axioms Multisphere.trFace_boundary
#print axioms Multisphere.flip_self
#print axioms Multisphere.flip_other
#print axioms Multisphere.flip_involutive
#print axioms Multisphere.sign_flip
#print axioms Multisphere.erase_flip_face
#print axioms Multisphere.cycle_boundary_expansion
#print axioms Multisphere.cycle_is_cycle
#print axioms Multisphere.pick_eq_top_iff
#print axioms Multisphere.cycle_coord
#print axioms Multisphere.cycle_independent
#print axioms Multisphere.choices_card
#print axioms Multisphere.cycle_support
#print axioms Multisphere.boundary_no_transversal
#print axioms Multisphere.boundarySpace_coord
#print axioms Multisphere.independent_mod_boundaries
#print axioms Multisphere.multisphere_persistent_cycles
#print axioms Multisphere.actual_persistent_rank_lower
#print axioms Multisphere.blockEmbed_inner
#print axioms Multisphere.blockEmbed_norm
#print axioms Multisphere.blockEmbed_dist
#print axioms Multisphere.explicit_multisphere_rank
