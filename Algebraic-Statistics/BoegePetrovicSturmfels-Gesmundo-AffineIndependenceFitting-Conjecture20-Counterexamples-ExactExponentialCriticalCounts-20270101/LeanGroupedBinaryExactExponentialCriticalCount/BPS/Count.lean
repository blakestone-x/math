import BPS.GroupedObjective
import Mathlib.Data.Fintype.Card
open scoped BigOperators
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def code (x : ι→ℝ) (i : ι) : Fin 3 := by
  classical
  exact if x i=0 then 0 else if 0<x i then 1 else 2
noncomputable def codeCount (c : ι→Fin 3) := (Finset.univ.filter (fun j=>c j≠0)).card
noncomputable def chooseQ (t : ℝ) (ht : 1/2<t) (ht1 : t<1) (m : ℕ) : ℝ :=
  Classical.choose (scalar_exists_unique ht ht1 m)
theorem chooseQ_spec (t : ℝ) (ht : 1/2<t) (ht1 : t<1) (m : ℕ) :
    1<chooseQ t ht ht1 m ∧ (chooseQ t ht ht1 m)^2=2*t*(R t (chooseQ t ht ht1 m))^m :=
  (Classical.choose_spec (scalar_exists_unique ht ht1 m)).1

noncomputable def decode (t : ℝ) (ht : 1/2<t) (ht1 : t<1) (c : ι→Fin 3) (i : ι) : ℝ :=
  if c i=0 then 0 else if c i=1 then Real.sqrt (chooseQ t ht ht1 (codeCount c-1)-1) else
       -Real.sqrt (chooseQ t ht ht1 (codeCount c-1)-1)

omit [DecidableEq ι] in
theorem decode_zero_iff (t : ℝ) (ht : 1/2<t) (ht1 : t<1) (c : ι→Fin 3) (i : ι) :
    decode t ht ht1 c i=0 ↔ c i=0 := by
  have hp := Real.sqrt_pos.2 (sub_pos.mpr (chooseQ_spec t ht ht1 (codeCount c-1)).1)
  unfold decode
  by_cases h0 : c i=0
  · simp [h0]
  · by_cases h1 : c i=1
    · simp [h1,hp.ne']
    · simp [h0,h1,hp.ne']

omit [DecidableEq ι] in
theorem decode_code_identity (t : ℝ) (ht : 1/2<t) (ht1 : t<1) (c : ι→Fin 3) :
    code (decode t ht ht1 c)=c := by
  classical
  funext i
  have hp := Real.sqrt_pos.2 (sub_pos.mpr (chooseQ_spec t ht ht1 (codeCount c-1)).1)
  unfold code decode
  by_cases h0 : c i=0
  · simp [h0]
  · by_cases h1 : c i=1
    · simp [h1,hp.ne',hp]
    · have he : c i=2 := by omega
      simp [hp.ne',not_lt_of_ge (neg_nonpos.mpr hp.le),he]

omit [DecidableEq ι] in
theorem decode_active_count (t : ℝ) (ht : 1/2<t) (ht1 : t<1) (c : ι→Fin 3) :
    activeCount (decode t ht ht1 c)=codeCount c := by
  classical
  unfold activeCount codeCount
  congr 1
  apply Finset.filter_congr
  intro i _
  exact not_congr (decode_zero_iff t ht ht1 c i)

theorem decode_is_stationary (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) (c : ι→Fin 3) :
    let x := decode t ht (by linarith) c
    groupStationary t x x x := by
  classical
  dsimp
  let ht1 : t<1 := by linarith
  let x := decode t ht ht1 c
  change groupStationary t x x x
  rw [exact_group_characterization ht ht2]
  refine ⟨⟨rfl,rfl⟩,?_⟩
  by_cases H : ∀j,x j=0
  · exact Or.inl H
  · push Not at H
    let u := chooseQ t ht ht1 (codeCount c-1)
    have hu := chooseQ_spec t ht ht1 (codeCount c-1)
    refine Or.inr ⟨u,hu.1,H,?_,?_⟩
    · intro j
      unfold x decode
      by_cases h0 : c j=0
      · simp [h0]
      · right
        have hs := Real.sq_sqrt (sub_nonneg.mpr hu.1.le)
        by_cases h1 : c j=1
        · simp [h1,q,hs]; linarith
        · simp [h0,h1,q,hs]; linarith
    · rw [show activeCount x=codeCount c from decode_active_count t ht ht1 c]
      exact hu.2

theorem code_injective_stationary {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (x y : ι→ℝ) (hx : groupStationary t x x x) (hy : groupStationary t y y y)
    (he : code x=code y) : x=y := by
  classical
  have hcode0 (v : ι→ℝ) (i : ι) : code v i=0 ↔ v i=0 := by unfold code; split_ifs <;> simp_all
  have hcode1 (v : ι→ℝ) (i : ι) : code v i=1 ↔ 0<v i := by unfold code; split_ifs <;> simp_all
  have hz (i : ι) : x i=0 ↔ y i=0 := by rw [←hcode0 x,←hcode0 y,he]
  have hsgn (i : ι) : 0<x i ↔ 0<y i := by rw [←hcode1 x,←hcode1 y,he]
  rw [exact_group_characterization ht ht2] at hx hy
  rcases hx.2 with hall|⟨u,hu,hn,hq,hs⟩
  · funext i; rw [hall i,(hz i).1 (hall i)]
  · rcases hy.2 with hall|⟨v,hv,hn',hq',hs'⟩
    · obtain ⟨i,hi⟩ := hn
      exact (hi ((hz i).2 (hall i))).elim
    · have hc : activeCount x=activeCount y := by
        unfold activeCount; congr 1
        apply Finset.filter_congr; intro i _; exact not_congr (hz i)
      rw [hc] at hs
      obtain ⟨w,hw,hwuniq⟩ := scalar_exists_unique ht (by linarith) (activeCount y-1)
      have huv : u=v := (hwuniq u ⟨hu,hs⟩).trans (hwuniq v ⟨hv,hs'⟩).symm
      funext i
      by_cases hi : x i=0
      · rw [hi,(hz i).1 hi]
      · have hj : y i≠0 := fun h=>hi ((hz i).2 h)
        have H1 := (hq i).resolve_left hi
        have H2 := (hq' i).resolve_left hj
        rw [huv,←H2] at H1
        unfold q at H1
        have hf : (x i-y i)*(x i+y i)=0 := by nlinarith
        rcases mul_eq_zero.mp hf with h|h
        · linarith
        · by_cases hpos : 0<x i
          · have hpos' := (hsgn i).1 hpos; linarith
          · have hnpos' : ¬0<y i := fun H=>hpos ((hsgn i).2 H)
            have hneg : x i<0 := lt_of_le_of_ne (le_of_not_gt hpos) hi
            have hneg' : y i<0 := lt_of_le_of_ne (le_of_not_gt hnpos') hj
            linarith

noncomputable def stationaryEquiv (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    {x : ι→ℝ // groupStationary t x x x} ≃ (ι→Fin 3) := by
  classical
  let decode' : (ι→Fin 3)→ι→ℝ := decode t ht (show t<1 by linarith)
  refine
    { toFun := fun x=>code x.1
      invFun := fun c=>⟨decode' c,decode_is_stationary t ht ht2 c⟩
      left_inv := ?_
      right_inv := fun c=>decode_code_identity t ht _ c }
  intro x
  apply Subtype.ext
  apply code_injective_stationary ht ht2 _ _ (decode_is_stationary t ht ht2 _) x.2
  exact decode_code_identity t ht _ (code x.1)

noncomputable def fullStationaryEquiv (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    {p : (ι→ℝ)×(ι→ℝ)×(ι→ℝ) // groupCritical t p.1 p.2.1 p.2.2} ≃ (ι→Fin 3) := by
  classical
  let e : {p : (ι→ℝ)×(ι→ℝ)×(ι→ℝ) // groupCritical t p.1 p.2.1 p.2.2} ≃ {x : ι→ℝ // groupStationary t x x x} :=
    { toFun := fun p=>⟨p.1.1,by
        have h := (group_critical_iff _ _ _ _).1 p.2
        have H := group_all_equal (by linarith : 0<t) ht2 _ _ _ h
        have h1 : p.1.2.1=p.1.1 := funext (fun i=>(H i).1.symm)
        have h2 : p.1.2.2=p.1.1 := funext (fun i=>((H i).1.trans (H i).2).symm)
        rw [h1,h2] at h; exact h⟩
      invFun := fun x=>⟨(x.1,x.1,x.1),(group_critical_iff _ _ _ _).2 x.2⟩
      left_inv := fun p=>by
        apply Subtype.ext
        have h := (group_critical_iff _ _ _ _).1 p.2
        have H := group_all_equal (by linarith : 0<t) ht2 _ _ _ h
        exact Prod.ext rfl (Prod.ext (funext (fun i=>(H i).1)) (funext (fun i=>(H i).1.trans (H i).2)))
      right_inv := fun x=>Subtype.ext rfl }
  exact e.trans (stationaryEquiv t ht ht2)

theorem exact_exponential_critical_count (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    Nat.card {p : (ι→ℝ)×(ι→ℝ)×(ι→ℝ) // groupCritical t p.1 p.2.1 p.2.2}=3^(Fintype.card ι) := by
  rw [Nat.card_congr (fullStationaryEquiv t ht ht2)]
  simp [Nat.card_eq_fintype_card]
end BPS

#print axioms BPS.chooseQ_spec
#print axioms BPS.decode_zero_iff
#print axioms BPS.decode_code_identity
#print axioms BPS.decode_active_count
#print axioms BPS.decode_is_stationary
#print axioms BPS.code_injective_stationary
#print axioms BPS.exact_exponential_critical_count
