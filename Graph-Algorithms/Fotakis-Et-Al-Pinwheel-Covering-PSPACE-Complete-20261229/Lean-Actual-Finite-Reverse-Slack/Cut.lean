import Rank
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped BigOperators
namespace Pinwheel

theorem telescope_deviation (v : ℕ→ℤ) (B : ℤ) (j : ℕ) :
    |v j-v 0-(j:ℤ)*B|≤∑ k∈Finset.range j,|v (k+1)-v k-B| := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Finset.sum_range_succ]
    have he : v (j+1)-v 0-((j+1:ℕ):ℤ)*B=(v j-v 0-(j:ℤ)*B)+(v (j+1)-v j-B) := by push_cast; ring
    rw [he]
    exact (abs_add_le _ _).trans (by linarith)

theorem bounded_deviation (v : ℕ→ℤ) (B E : ℤ) (m j : ℕ) (hj : j≤m)
    (h : (∑ k∈Finset.range m,|v (k+1)-v k-B|)≤E) : |v j-v 0-(j:ℤ)*B|≤E := by
  have hh := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun k=>|v (k+1)-v k-B|) (Finset.range_subset_range.mpr hj) (fun _ _ _=>abs_nonneg _)
  exact (telescope_deviation v B j).trans (hh.trans h)

noncomputable def forbidden (v E T : ℤ) : Finset ℤ := (Finset.Icc (-E) E).image (fun e=>(v+e)%T)

theorem forbidden_card (v E T : ℤ) : (forbidden v E T).card≤(2*E+1).toNat := by
  have h : (forbidden v E T).card≤(Finset.Icc (-E) E).card := Finset.card_image_le
  rw [Int.card_Icc] at h
  have he : E+1-(-E)=2*E+1 := by ring
  rwa [he] at h

theorem choose_cut {I : Type*} [Fintype I] (v : I→ℤ) (E T : ℤ) (_hT : 0<T)
    (h : Fintype.card I*(2*E+1).toNat<T.toNat) :
    ∃ γ : ℤ,0≤γ ∧ γ<T ∧ ∀ i e,-E≤e→e≤E→(v i+e)%T≠γ := by
  classical
  let B := Finset.univ.biUnion (fun i : I=>forbidden (v i) E T)
  have hc : B.card≤Fintype.card I*(2*E+1).toNat := by
    refine (Finset.card_biUnion_le).trans ?_
    exact (Finset.sum_le_sum (fun i _=>forbidden_card (v i) E T)).trans_eq (by simp)
  have hi : (Finset.Ico (0:ℤ) T).card>B.card := by
    rw [Int.card_Ico,sub_zero]; omega
  obtain ⟨γ,hγ,hγB⟩ : ∃ γ∈Finset.Ico (0:ℤ) T,γ∉B := by
    by_contra! hh
    exact (not_le_of_gt hi) (Finset.card_le_card hh)
  refine ⟨γ,(Finset.mem_Ico.mp hγ).1,(Finset.mem_Ico.mp hγ).2,?_⟩
  intro i e hlo hhi he
  apply hγB
  apply Finset.mem_biUnion.mpr
  exact ⟨i,Finset.mem_univ _,Finset.mem_image.mpr ⟨e,Finset.mem_Icc.mpr ⟨hlo,hhi⟩,he⟩⟩

def day (T γ v : ℤ) : ℤ := (v-γ)/T

theorem cut_avoids_boundary (v E T γ e : ℤ) (hT : 0<T) (hγ0 : 0≤γ) (hγT : γ<T)
    (he0 : -E≤e) (he1 : e≤E)
    (havoid : ∀ z,-E≤z→z≤E→(v+z)%T≠γ) : day T γ (v+e)=day T γ v := by
  unfold day
  let q := (v-γ)/T
  have hqlo : q*T≤v-γ := Int.ediv_mul_le _ (ne_of_gt hT)
  have hqhi : v-γ<(q+1)*T := by
    have hh : (v-γ)/T<q+1 := by omega
    exact (Int.ediv_lt_iff_lt_mul hT).mp hh
  by_contra hne
  rcases lt_or_gt_of_ne hne with hh | hh
  · have hlt : v+e-γ<q*T := (Int.ediv_lt_iff_lt_mul hT).mp hh
    let z := γ+q*T-v
    have hz0 : -E≤z := by dsimp [z]; linarith
    have hz1 : z≤E := by dsimp [z]; linarith
    apply havoid z hz0 hz1
    have heq : v+z=γ+q*T := by dsimp [z]; ring
    rw [heq,Int.add_mul_emod_self_right,Int.emod_eq_of_lt hγ0 hγT]
  · have hge : (q+1)*T≤v+e-γ := (Int.le_ediv_iff_mul_le hT).mp (by omega : q+1≤(v+e-γ)/T)
    let z := γ+(q+1)*T-v
    have hz0 : -E≤z := by dsimp [z]; linarith
    have hz1 : z≤E := by dsimp [z]; linarith
    apply havoid z hz0 hz1
    have heq : v+z=γ+(q+1)*T := by dsimp [z]; ring
    rw [heq,Int.add_mul_emod_self_right,Int.emod_eq_of_lt hγ0 hγT]

theorem day_progression (v : ℕ→ℤ) (T γ E b : ℤ) (hT : 0<T) (hγ0 : 0≤γ) (hγT : γ<T)
    (havoid : ∀ z,-E≤z→z≤E→(v 0+z)%T≠γ) (j : ℕ)
    (h : |v j-v 0-(j:ℤ)*(T*b)|≤E) : day T γ (v j)=day T γ (v 0)+(j:ℤ)*b := by
  let e := v j-v 0-(j:ℤ)*(T*b)
  have hh : -E≤e ∧ e≤E := abs_le.mp h
  have he : v j=v 0+e+((j:ℤ)*b)*T := by dsimp [e]; ring
  have hcut := cut_avoids_boundary (v 0) E T γ e hT hγ0 hγT hh.1 hh.2 havoid
  rw [he,day,show v 0+e+((j:ℤ)*b)*T-γ=v 0+e-γ+((j:ℤ)*b)*T from by ring,Int.add_mul_ediv_right _ _ (ne_of_gt hT)]
  exact congrArg (fun q=>q+(j:ℤ)*b) hcut
end Pinwheel

#print axioms Pinwheel.telescope_deviation
#print axioms Pinwheel.bounded_deviation
#print axioms Pinwheel.forbidden
#print axioms Pinwheel.forbidden_card
#print axioms Pinwheel.choose_cut
#print axioms Pinwheel.day
#print axioms Pinwheel.cut_avoids_boundary
#print axioms Pinwheel.day_progression
