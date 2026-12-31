import CubicFarey
import QuarticStrip
open scoped BigOperators
namespace CubicCount
open CubicFarey QuarticStrip
noncomputable section
theorem interval_fiber_count (B J : ℝ) (hB : 0<B) (hJ : 0<J) (S : Finset (ℕ×ℕ))
    (i j : ℕ)
    (hS : ∀ v∈S, B≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*B ∧ Nat.Coprime v.1 v.2 ∧
      |ratio v-((1+((j:ℝ)+1)/((i:ℝ)+1))^3-1)|≤27*J/(B*((i:ℝ)+1)*Real.sqrt ((i:ℝ)+1))) :
    (S.card:ℝ)≤1+216*B*J/(((i:ℝ)+1)*Real.sqrt ((i:ℝ)+1)) := by
  let c := (1+((j:ℝ)+1)/((i:ℝ)+1))^3-1
  let r := 27*J/(B*((i:ℝ)+1)*Real.sqrt ((i:ℝ)+1))
  have hr : 0<r := by dsimp [r]; positivity
  have hdelta : 0<1/(4*B^2) := by positivity
  have hbox : ∀ v∈S,c-r≤ratio v ∧ ratio v≤c+r := by
    intro v hv
    have h := abs_le.mp (hS v hv).2.2.2
    exact ⟨by linarith only [h.1],by linarith only [h.2]⟩
  have hgap : ∀ v∈S,∀ w∈S,v≠w→1/(4*B^2)≤|ratio v-ratio w| := by
    intro v hv w hw hne
    have hv' : 0<v.1 := by exact_mod_cast hB.trans_le (hS v hv).1
    have hw' : 0<w.1 := by exact_mod_cast hB.trans_le (hS w hw).1
    exact reduced_ratio_spacing v w B hB hv' hw' (hS v hv).2.1 (hS w hw).2.1
      (hS v hv).2.2.1 (hS w hw).2.2.1 hne
  have h := spaced_finite_card S ratio (c-r) (c+r) (1/(4*B^2)) hdelta (by linarith) hbox hgap
  have he : (c+r-(c-r))/(1/(4*B^2))=216*B*J/(((i:ℝ)+1)*Real.sqrt ((i:ℝ)+1)) := by
    dsimp [r]
    field_simp [hB.ne', (show ((i:ℝ)+1)≠0 by positivity), (Real.sqrt_pos.2 (show 0<(i:ℝ)+1 by positivity)).ne']
    ring
  rwa [he] at h

theorem witness_interval_count (B J : ℝ) (hB : 1≤B) (hJ : 1≤J) (S : Finset (ℕ×ℕ))
    (hS : ∀ v∈S, B≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*B ∧ Nat.Coprime v.1 v.2 ∧
      ∃ m n : ℤ, 0<n ∧ (n:ℝ)≤J^2 ∧ 1≤m ∧ (m:ℝ)≤2*n*J/B ∧
      |ratio v-((1+(m:ℝ)/n)^3-1)|≤27*J/(B*(n:ℝ)*Real.sqrt n)) :
    (S.card:ℝ)≤2*J^5/B+864*J^3 := by
  classical
  have Bpos : 0<B := by linarith
  have Jpos : 0<J := by linarith
  let D := ⌊J^2⌋₊
  let M (i : ℕ) := ⌊2*((i:ℝ)+1)*J/B⌋₊
  let F (i j : ℕ) := S.filter (fun v =>
    |ratio v-((1+((j:ℝ)+1)/((i:ℝ)+1))^3-1)|≤27*J/(B*((i:ℝ)+1)*Real.sqrt ((i:ℝ)+1)))
  let G (i : ℕ) := (Finset.range (M i)).biUnion (F i)
  have hcov : S ⊆ (Finset.range D).biUnion G := by
    intro v hv
    obtain ⟨m,n,hn,hn2,hm,hm2,habs⟩ := (hS v hv).2.2.2
    let i := n.toNat-1
    let j := m.toNat-1
    have hi : (i:ℤ)+1=n := by dsimp [i]; omega
    have hj : (j:ℤ)+1=m := by dsimp [j]; omega
    have hiR : (i:ℝ)+1=n := by exact_mod_cast hi
    have hjR : (j:ℝ)+1=m := by exact_mod_cast hj
    have hiD : i<D := by
      have hh : ((i+1:ℕ):ℝ)≤J^2 := by push_cast; rwa [hiR]
      have hi' := (Nat.le_floor_iff (sq_nonneg J)).2 hh
      omega
    have hjM : j<M i := by
      have hh : ((j+1:ℕ):ℝ)≤2*((i:ℝ)+1)*J/B := by push_cast; rwa [hiR,hjR]
      have hj' := (Nat.le_floor_iff (by positivity : 0≤2*((i:ℝ)+1)*J/B)).2 hh
      change j < ⌊2*((i:ℝ)+1)*J/B⌋₊
      omega
    apply Finset.mem_biUnion.2
    refine ⟨i,Finset.mem_range.2 hiD,?_⟩
    apply Finset.mem_biUnion.2
    refine ⟨j,Finset.mem_range.2 hjM,Finset.mem_filter.2 ⟨hv,?_⟩⟩
    rw [hiR,hjR]
    exact habs
  have hF : ∀ i j,((F i j).card:ℝ)≤1+216*B*J/(((i:ℝ)+1)*Real.sqrt ((i:ℝ)+1)) := by
    intro i j
    apply interval_fiber_count B J Bpos Jpos
    intro v hv
    obtain ⟨hvS,hvI⟩ := Finset.mem_filter.1 hv
    have h := hS v hvS
    exact ⟨h.1,h.2.1,h.2.2.1,hvI⟩
  have hG : ∀ i,((G i).card:ℝ)≤2*((i:ℝ)+1)*J/B+432*J^2/Real.sqrt ((i:ℝ)+1) := by
    intro i
    have hc : ((G i).card:ℝ)≤∑ j∈Finset.range (M i),((F i j).card:ℝ) := by exact_mod_cast (Finset.card_biUnion_le : (G i).card ≤ ∑ j∈Finset.range (M i),(F i j).card)
    have hs := Finset.sum_le_sum (s:=Finset.range (M i)) (fun j _=>hF i j)
    rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul] at hs
    have hM : (M i:ℝ)≤2*((i:ℝ)+1)*J/B := Nat.floor_le (by positivity)
    have hm := mul_le_mul_of_nonneg_right hM (show 0≤1+216*B*J/(((i:ℝ)+1)*Real.sqrt ((i:ℝ)+1)) by positivity)
    have he : 2*((i:ℝ)+1)*J/B*(1+216*B*J/(((i:ℝ)+1)*Real.sqrt ((i:ℝ)+1)))=
        2*((i:ℝ)+1)*J/B+432*J^2/Real.sqrt ((i:ℝ)+1) := by
      field_simp [Bpos.ne',(show ((i:ℝ)+1)≠0 by positivity),(Real.sqrt_pos.2 (show 0<(i:ℝ)+1 by positivity)).ne']
      ring
    exact hc.trans (hs.trans (he ▸ hm))
  have ht : (S.card:ℝ)≤∑ i∈Finset.range D,((G i).card:ℝ) := by
    exact_mod_cast (Finset.card_le_card hcov).trans (Finset.card_biUnion_le : ((Finset.range D).biUnion G).card ≤ ∑ i∈Finset.range D,(G i).card)
  have hD : (D:ℝ)≤J^2 := Nat.floor_le (sq_nonneg J)
  have hsum := Finset.sum_le_sum (s:=Finset.range D) (fun i _=>hG i)
  rw [Finset.sum_add_distrib] at hsum
  have hfirst : (∑ i∈Finset.range D,2*((i:ℝ)+1)*J/B)≤2*J^5/B := by
    have hh := Finset.sum_le_sum (s:=Finset.range D) (fun i hi=>show 2*((i:ℝ)+1)*J/B≤2*J^3/B by
      have h1 : i+1≤D := Nat.succ_le_of_lt (Finset.mem_range.1 hi)
      have h1r : (i:ℝ)+1≤(D:ℝ) := by exact_mod_cast h1
      apply div_le_div_of_nonneg_right _ Bpos.le
      nlinarith only [mul_le_mul_of_nonneg_right (h1r.trans hD) Jpos.le])
    rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul] at hh
    have hm := mul_le_mul_of_nonneg_right hD (show 0≤2*J^3/B by positivity)
    calc
      _ ≤ _ := hh
      _ ≤ _ := hm
      _ = _ := by ring
  have hsqrt : Real.sqrt (D:ℝ)≤J := by
    calc
      _ ≤ Real.sqrt (J^2) := Real.sqrt_le_sqrt hD
      _ = _ := by rw [Real.sqrt_sq Jpos.le]
  have hsecond : (∑ i∈Finset.range D,432*J^2/Real.sqrt ((i:ℝ)+1))≤864*J^3 := by
    have he : (∑ i∈Finset.range D,432*J^2/Real.sqrt ((i:ℝ)+1))=
      432*J^2*(∑ i∈Finset.range D,1/Real.sqrt ((i:ℝ)+1)) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he]
    have hm := mul_le_mul_of_nonneg_left (inverse_sqrt_sum D) (show 0≤432*J^2 by positivity)
    have hm' := mul_le_mul_of_nonneg_left hsqrt (show 0≤864*J^2 by positivity)
    nlinarith only [hm,hm']
  linarith only [ht,hsum,hfirst,hsecond]
theorem actual_bad_count (B J : ℝ) (hB : 1≤B) (hJ : 1≤J) (hJB : J^2≤B)
    (S : Finset (ℕ×ℕ))
    (hS : ∀ v∈S, B≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*B ∧ Nat.Coprime v.1 v.2 ∧
      J≤(v.2:ℝ) ∧ (v.2:ℝ)≤2*J ∧
      ∃ (Q:ℝ) (x y z:ℤ), 0≤Q ∧ (v.1:ℝ)*(Q^3-1)=v.2 ∧ (y≠0∨z≠0) ∧
        H ((v.1:ℝ)*Q) ((v.1:ℝ)*Q^2) x y z < B*J^2/100000) :
    (S.card:ℝ)≤2*J^5/B+864*J^3 := by
  apply witness_interval_count B J hB hJ S
  intro v hv
  obtain ⟨hb,hb2,hcop,hh,hh2,Q,x,y,z,hQ,hCube,hn,hH⟩ := hS v hv
  refine ⟨hb,hb2,hcop,?_⟩
  obtain ⟨m,n,h1,h2,h3,h4,h5⟩ := rational_bad B J v.1 v.2 Q x y z hB hJ hJB hb hb2 hh hh2 hQ hCube hn hH
  have hn' : 0<(n:ℝ) := (div_pos (by linarith) (by positivity : 0<2*J)).trans_le h1
  have hn'' : 0<n := by exact_mod_cast hn'
  exact ⟨m,n,hn'',h2,h3,h4,h5⟩
theorem positive_proportion (B J κ : ℝ) (hB : 1≤B) (hJ : 1≤J) (hJB : J^2≤B)
    (hκ : 0<κ) (hsmall : J^2/B≤κ/2000) (S : Finset (ℕ×ℕ))
    (hS : ∀ v∈S, B≤(v.1:ℝ) ∧ (v.1:ℝ)≤2*B ∧ Nat.Coprime v.1 v.2 ∧
      J≤(v.2:ℝ) ∧ (v.2:ℝ)≤2*J)
    (hdensity : κ*B*J≤(S.card:ℝ)) :
    ∃ G : Finset (ℕ×ℕ), G⊆S ∧ κ*B*J/2≤(G.card:ℝ) ∧
      ∀ v∈G, ∀ (Q:ℝ) (x y z:ℤ), 0≤Q → (v.1:ℝ)*(Q^3-1)=v.2 → (y≠0∨z≠0) →
        B*J^2/100000≤H ((v.1:ℝ)*Q) ((v.1:ℝ)*Q^2) x y z := by
  classical
  let P (v:ℕ×ℕ) := ∃ (Q:ℝ) (x y z:ℤ), 0≤Q ∧ (v.1:ℝ)*(Q^3-1)=v.2 ∧ (y≠0∨z≠0) ∧
        H ((v.1:ℝ)*Q) ((v.1:ℝ)*Q^2) x y z < B*J^2/100000
  let A := S.filter P
  let G := S.filter (fun v=>¬ P v)
  have hA := actual_bad_count B J hB hJ hJB A (by
    intro v hv
    obtain ⟨hvS,hvP⟩ := Finset.mem_filter.1 hv
    obtain ⟨h1,h2,h3,h4,h5⟩ := hS v hvS
    exact ⟨h1,h2,h3,h4,h5,hvP⟩)
  have Bpos : 0<B := by linarith
  have Jpos : 0<J := by linarith
  have h1 : J^2/B≤1 := (div_le_iff₀ Bpos).2 (by simpa using hJB)
  have h2 : J^2≤κ*B/2000 := by
    have h := (div_le_iff₀ Bpos).1 hsmall
    linarith
  have h3 : J^5/B≤J^3 := by
    have h := mul_le_mul_of_nonneg_right h1 (show 0≤J^3 by positivity)
    calc
      J^5/B = J^2/B*J^3 := by ring
      _ ≤ _ := by simpa using h
  have h4 : 866*J^3≤κ*B*J/2 := by
    have hm := mul_le_mul_of_nonneg_right h2 Jpos.le
    nlinarith only [hm,mul_pos (mul_pos hκ Bpos) Jpos]
  have hA' : (A.card:ℝ)≤κ*B*J/2 := by
    calc
      _ ≤ 2*J^5/B+864*J^3 := hA
      _ = 2*(J^5/B)+864*J^3 := by ring
      _ ≤ 866*J^3 := by linarith only [h3]
      _ ≤ _ := h4
  have hcard : (A.card:ℝ)+(G.card:ℝ)=S.card := by
    exact_mod_cast Finset.card_filter_add_card_filter_not (s:=S) P
  refine ⟨G,Finset.filter_subset _ _,by linarith only [hA',hcard,hdensity],?_⟩
  intro v hv Q x y z hQ hCube hn
  have hnot := (Finset.mem_filter.1 hv).2
  by_contra! hbad
  exact hnot ⟨Q,x,y,z,hQ,hCube,hn,hbad⟩
end
end CubicCount

#print axioms CubicCount.interval_fiber_count
#print axioms CubicCount.witness_interval_count
#print axioms CubicCount.actual_bad_count
#print axioms CubicCount.positive_proportion
