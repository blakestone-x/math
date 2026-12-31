import SPR.Heads
namespace SPR
open Complex
open scoped BigOperators ComplexConjugate

theorem source_null_line (z : V) (hz : z≠0) (hq : quad z=0) :
    ∃ ω : ℂ,normSq ω=1 ∧ z.1=ω*z.2 ∧ ∀ w : V,herm z w=0→w.1=ω*w.2 := by
  have he : normSq z.1=normSq z.2 := sub_eq_zero.mp hq
  have hz2 : z.2≠0 := by
    intro h
    have h1 : z.1=0 := normSq_eq_zero.mp (by rw [he,h,map_zero])
    exact hz (Prod.ext h1 h)
  let ω := z.1/z.2
  have hω : normSq ω=1 := by
    rw [Complex.normSq_div,he,div_self (by simpa [normSq_eq_zero] using hz2)]
  have hzω : z.1=ω*z.2 := by dsimp [ω]; field_simp
  refine ⟨ω,hω,hzω,?_⟩
  intro w hw
  have hw' : herm w z=0 := by rw [herm_symm,hw,map_zero]
  have hh : w.1*conj z.1=w.2*conj z.2 := sub_eq_zero.mp hw'
  rw [hzω,map_mul] at hh
  have hc : ω*conj ω=1 := by rw [Complex.mul_conj,hω,Complex.ofReal_one]
  have hz2c : conj z.2≠0 := by simpa using hz2
  apply mul_right_cancel₀ hz2c
  calc
    w.1*conj z.2 = ω*(w.1*(conj ω*conj z.2)) := by calc
      w.1*conj z.2 = (ω*conj ω)*(w.1*conj z.2) := by rw [hc,one_mul]
      _ = _ := by ring
    _ = (ω*w.2)*conj z.2 := by rw [hh]; ring

theorem herm_self_ne (z : V) (hz : quad z≠0) : herm z z≠0 := by
  intro h
  exact hz (by rw [←quad_herm,h]; simp)

noncomputable def det2 (z w : V) : ℂ := z.1*w.2-z.2*w.1

theorem orthogonal_det_ne (z w : V) (hz : quad z≠0) (hw : w≠0)
    (ho : herm z w=0) : det2 z w≠0 := by
  intro hd
  have h := herm_symm z w
  rw [ho,map_zero] at h
  have h' : w.1*conj z.1-w.2*conj z.2=0 := h
  have hd' : z.1*w.2-z.2*w.1=0 := hd
  have hself := herm_self_ne z hz
  have h1 : herm z z*w.1=0 := by
    unfold herm
    linear_combination z.1*h' + conj z.2*hd'
  have h2 : herm z z*w.2=0 := by
    unfold herm
    linear_combination z.2*h' + conj z.1*hd'
  exact hw (Prod.ext ((mul_eq_zero.mp h1).resolve_left hself) ((mul_eq_zero.mp h2).resolve_left hself))

theorem orthogonal_third_zero (z w v : V) (hd : det2 z w≠0)
    (h1 : herm z v=0) (h2 : herm w v=0) : v=0 := by
  have e1 : det2 z w*conj v.1=0 := by
    unfold det2 herm at *
    linear_combination w.2*h1-z.2*h2
  have e2 : det2 z w*conj v.2=0 := by
    unfold det2 herm at *
    linear_combination w.1*h1-z.1*h2
  have hv1 := (mul_eq_zero.mp e1).resolve_left hd
  have hv2 := (mul_eq_zero.mp e2).resolve_left hd
  exact Prod.ext (by simpa using hv1) (by simpa using hv2)

theorem phase_sum {n : ℕ} (z : Fin n→V) (ω : ℂ)
    (h : ∀ i,(z i).1=ω*(z i).2) :
    ∀ x : Fin n→ℂ,(headSum z x).1=ω*(headSum z x).2 := by
  intro x
  simp only [headSum,Prod.fst_sum,Prod.snd_sum,Prod.smul_fst,Prod.smul_snd,smul_eq_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [h]
  ring

theorem quad_headSum {n : ℕ} (z : Fin n→V) (x : Fin n→ℂ)
    (ho : ∀ i j,i≠j→herm (z i) (z j)=0) :
    quad (headSum z x)=∑ i,normSq (x i)*quad (z i) := by
  classical
  have h (s : Finset (Fin n)) : quad (∑ i∈s,x i • z i)=∑ i∈s,normSq (x i)*quad (z i) := by
    induction s using Finset.induction_on with
    | empty => simp [quad]
    | insert i s hi ih =>
      rw [Finset.sum_insert hi,Finset.sum_insert hi,quad_add,quad_smul,ih]
      have hb : bil (x i • z i) (∑ j∈s,x j • z j)=0 := by
        apply Finset.sum_induction _ (fun y=>bil (x i • z i) y=0)
        · intro a b ha hb; rw [bil_add_right,ha,hb,add_zero]
        · exact bil_zero_right _
        · intro j hj
          unfold bil
          rw [herm_smul,ho i j (by intro h; subst j; exact hi hj),mul_zero,Complex.zero_re]
      rw [hb]; ring
  exact h Finset.univ

theorem source_two_radius {n : ℕ} (z : Fin n→V) (S : Fin n→Set ℂ)
    (hne : ∀ i,(S i).Nonempty)
    (hquad : ∀ i,quad (z i)≠0)
    (ho : ∀ i j,i≠j→herm (z i) (z j)=0)
    (hcone : ∀ x : Fin n→ℂ,(∀ i,x i∈S i)→quad (headSum z x)=0) :
    ∀ i,∃ r : ℝ,∀ a∈S i,normSq a=r := by
  classical
  choose x hx using hne
  intro i
  refine ⟨normSq (x i),?_⟩
  intro a ha
  have hmem (k : Fin n) : Function.update x i a k∈S k := by
    by_cases h : k=i
    · subst k; simpa using ha
    · rw [Function.update_of_ne h]; exact hx k
  have h0 := hcone x hx
  have h1 := hcone _ hmem
  rw [quad_headSum _ _ ho] at h0 h1
  rw [←Finset.sum_erase_add _ _ (Finset.mem_univ i)] at h0 h1
  have he : (∑ k ∈ Finset.univ.erase i,normSq (Function.update x i a k)*quad (z k))=
      ∑ k ∈ Finset.univ.erase i,normSq (x k)*quad (z k) := by
    apply Finset.sum_congr rfl
    intro k hk; rw [Function.update_of_ne (Finset.mem_erase.mp hk).1]
  rw [he,Function.update_self] at h1
  have hp : (normSq a-normSq (x i))*quad (z i)=0 := by linarith
  exact sub_eq_zero.mp ((mul_eq_zero.mp hp).resolve_right (hquad i))

theorem source_head_rigidity {n : ℕ} (z : Fin n→V) (S : Fin n→Set ℂ)
    (hz : ∀ i,z i≠0)
    (hne : ∀ i,∃ x∈S i,x≠0)
    (hc : ∀ i,centered (heads z S i))
    (hang : ∀ i j : Fin n,i≠j→
      (z i∈Submodule.span ℝ (diffs (heads z S i)) ∧ I • z i∈Submodule.span ℝ (diffs (heads z S i))) ∨
      (z j∈Submodule.span ℝ (diffs (heads z S j)) ∧ I • z j∈Submodule.span ℝ (diffs (heads z S j))))
    (hcone : ∀ x : Fin n→ℂ,(∀ i,x i∈S i)→quad (headSum z x)=0) :
    (∃ ω : ℂ,normSq ω=1 ∧ ∀ x : Fin n→ℂ,(headSum z x).1=ω*(headSum z x).2) ∨
    (n=2 ∧ (∀ i,quad (z i)≠0) ∧ (∀ i,∃ r : ℝ,0<r ∧ ∀ a∈S i,normSq a=r)) := by
  classical
  have ho := source_pair_hermitian z S hne hc hang hcone
  by_cases hnull : ∃ i,quad (z i)=0
  · obtain ⟨i,hi⟩ := hnull
    obtain ⟨ω,hω,hiω,hw⟩ := source_null_line (z i) (hz i) hi
    exact Or.inl ⟨ω,hω,phase_sum z ω (fun j=>if h : i=j then h ▸ hiω else hw _ (ho i j h))⟩
  · have hq : ∀ i,quad (z i)≠0 := by simpa only [not_exists] using hnull
    by_cases hzero : n=0
    · subst n; exact Or.inl ⟨1,by simp,by intro x; simp [headSum]⟩
    have hn : n≤2 := by
      by_contra! hn
      let i : Fin n := ⟨0,by omega⟩
      let j : Fin n := ⟨1,by omega⟩
      let k : Fin n := ⟨2,by omega⟩
      have hi : i≠j := by intro h; have hh := congrArg Fin.val h; simp [i,j] at hh
      have hik : i≠k := by intro h; have hh := congrArg Fin.val h; simp [i,k] at hh
      have hjk : j≠k := by intro h; have hh := congrArg Fin.val h; simp [j,k] at hh
      exact hz k (orthogonal_third_zero _ _ _ (orthogonal_det_ne _ _ (hq i) (hz j) (ho i j hi)) (ho i k hik) (ho j k hjk))
    have hn1 : n≠1 := by
      intro h
      subst n
      obtain ⟨x,hx,hx0⟩ := hne 0
      have he : ∀ i : Fin 1,x∈S i := by intro i; fin_cases i; exact hx
      have hh := hcone (fun _=>x) he
      rw [quad_headSum _ _ ho,Fin.sum_univ_one] at hh
      exact hq 0 ((mul_eq_zero.mp hh).resolve_left (by simpa [normSq_eq_zero] using hx0))
    right
    refine ⟨by omega,hq,?_⟩
    have hs (i : Fin n) : (S i).Nonempty := by obtain ⟨x,hx,_⟩ := hne i; exact ⟨x,hx⟩
    intro i
    obtain ⟨r,hr⟩ := source_two_radius z S hs hq ho hcone i
    obtain ⟨x,hx,hx0⟩ := hne i
    have he := hr x hx
    exact ⟨r,by rw [←he]; exact lt_of_le_of_ne (normSq_nonneg _) (Ne.symm (mt normSq_eq_zero.mp hx0)),hr⟩

end SPR

#print axioms SPR.source_null_line
#print axioms SPR.herm_self_ne
#print axioms SPR.orthogonal_det_ne
#print axioms SPR.orthogonal_third_zero
#print axioms SPR.phase_sum
#print axioms SPR.quad_headSum
#print axioms SPR.source_two_radius
#print axioms SPR.source_head_rigidity
