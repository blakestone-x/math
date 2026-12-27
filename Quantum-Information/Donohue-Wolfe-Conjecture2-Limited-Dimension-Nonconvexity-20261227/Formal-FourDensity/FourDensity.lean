import FourProjection

noncomputable section
open Matrix Finset
open scoped Matrix BigOperators
namespace FourProjection
variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

/-- A supported rank-zero orthogonal projection is exactly the zero matrix. -/
theorem projection_rank_zero_eq_zero (E : Mat ι) (hE : OrthProj E)
    (hr : projectionRank E=0) : E=0 := by
  obtain ⟨J,hJ1,hJ2⟩ := projection_frame E hE
  haveI : IsEmpty (Fin (projectionRank E)) := by rw [hr]; infer_instance
  rw [←hJ2]
  ext i j
  simp [Matrix.mul_apply]

/-- A rank-full orthogonal projection is exactly the identity. -/
theorem projection_rank_full_eq_one (E : Mat ι) (hE : OrthProj E)
    (hr : projectionRank E=Fintype.card ι) : E=1 := by
  have hc := complement_rank E hE
  have hz : projectionRank (1-E)=0 := by omega
  have he := projection_rank_zero_eq_zero _ (complement_projection E hE) hz
  exact (sub_eq_zero.mp he).symm

/-- At local dimension d the four-projection family with exact denominator d
has no nontrivial commuting orthogonal projection. -/
theorem commuting_projection_trivial (d : ℕ) (hd : 0 < d)
    (P : Fin 4→Mat (Fin d)) (hP : ∀ i,OrthProj (P i))
    (hs : ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat (Fin d)))
    (E : Mat (Fin d)) (hE : OrthProj E) (hc : ∀ i,E*P i=P i*E) :
    E=0 ∨ E=1 := by
  let Q : Fin 4→Mat (Fin d) := fun i=>E*P i
  have hQ : ∀ i, OrthProj (Q i) ∧ E*Q i=Q i ∧ Q i*E=Q i := by
    intro i
    refine ⟨⟨?_,?_⟩,?_,?_⟩
    · simp [Q,Matrix.conjTranspose_mul,(hP i).1,hE.1,hc i]
    · change (E*P i)*(E*P i)=E*P i
      calc
        _=E*(P i*E)*P i := by noncomm_ring
        _=E*P i := by rw [←hc i,←Matrix.mul_assoc E E,hE.2,Matrix.mul_assoc,(hP i).2]
    · change E*(E*P i)=E*P i
      rw [←Matrix.mul_assoc,hE.2]
    · change E*P i*E=E*P i
      rw [Matrix.mul_assoc,←hc i,←Matrix.mul_assoc,hE.2]
  have hsum : ∑ i,Q i=(2-1/(d:ℂ)) • E := by
    simp only [Q,←Matrix.mul_sum,hs,Matrix.mul_smul,Matrix.mul_one]
  obtain ⟨R,hR,hRS⟩ := compress_family E Q (2-1/(d:ℂ)) hE hQ hsum
  have hdiv : d ∣ projectionRank E := by
    simpa using scalar_sum_dimension_divisible R d hd (fun i=>(hR i).1) hRS
  have hle : projectionRank E ≤ d := by simpa using rank_le_card E hE
  obtain ⟨k,hk⟩ := hdiv
  have he : projectionRank E=0 ∨ projectionRank E=d := by
    by_cases h0:k=0
    · left; simp [hk,h0]
    · right
      have hk1 : 1 ≤ k := by omega
      have hk2 : k ≤ 1 := by
        by_contra! hnot
        have H := Nat.mul_le_mul_left d hnot
        omega
      have hk' : k=1 := by omega
      simp [hk,hk']
  rcases he with he|he
  · exact Or.inl (projection_rank_zero_eq_zero E hE he)
  · exact Or.inr (projection_rank_full_eq_one E hE (by simpa using he))

/-- A Hermitian matrix commuting with a four-projection family of exact
denominator d in dimension d is scalar. Uses its actual unitary
diagonalization and actual spectral indicator projection. -/
theorem commuting_hermitian_scalar (d : ℕ) (hd : 0 < d)
    (P : Fin 4→Mat (Fin d)) (hP : ∀ i,OrthProj (P i))
    (hs : ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat (Fin d)))
    (M : Mat (Fin d)) (hM : Mᴴ=M) (hc : ∀ i,M*P i=P i*M) :
    ∃ a : ℂ,M=a • (1:Mat (Fin d)) := by
  classical
  have hh : M.IsHermitian := hM
  let U : Mat (Fin d) := hh.eigenvectorUnitary
  let a : Fin d→ℂ := fun i=>hh.eigenvalues i
  have hU1 : Uᴴ*U=1 := Unitary.coe_star_mul_self hh.eigenvectorUnitary
  have hU2 : U*Uᴴ=1 := Unitary.coe_mul_star_self hh.eigenvectorUnitary
  have hdiag : Uᴴ*M*U=diagonal a := by
    simpa [U,a,Unitary.conjStarAlgAut_star_apply,Matrix.star_eq_conjTranspose] using hh.conjStarAlgAut_star_eigenvectorUnitary
  have hspec : M=U*diagonal a*Uᴴ := by
    simpa [U,a,Unitary.conjStarAlgAut_apply,Matrix.star_eq_conjTranspose] using hh.spectral_theorem
  let R : Fin 4→Mat (Fin d) := fun i=>Uᴴ*P i*U
  have hR : ∀ i,OrthProj (R i) := by
    intro i
    constructor
    · simp [R,Matrix.conjTranspose_mul,(hP i).1,Matrix.mul_assoc]
    · change (Uᴴ*P i*U)*(Uᴴ*P i*U)=_
      calc
        _=Uᴴ*P i*(U*Uᴴ)*P i*U := by noncomm_ring
        _=R i := by rw [hU2,mul_one,Matrix.mul_assoc Uᴴ _ _,(hP i).2]
  have hRS : ∑ i,R i=(2-1/(d:ℂ)) • (1:Mat (Fin d)) := by
    simp only [R,←Matrix.sum_mul,←Matrix.mul_sum,hs,Matrix.mul_smul,Matrix.smul_mul,Matrix.mul_one,hU1]
  have hcomm : ∀ i,diagonal a*R i=R i*diagonal a := by
    intro i
    rw [←hdiag]
    change (Uᴴ*M*U)*(Uᴴ*P i*U)=(Uᴴ*P i*U)*(Uᴴ*M*U)
    calc
      _=Uᴴ*M*(U*Uᴴ)*P i*U := by noncomm_ring
      _=Uᴴ*(M*P i)*U := by rw [hU2,mul_one,Matrix.mul_assoc Uᴴ _ _]
      _=Uᴴ*(P i*M)*U := by rw [hc i]
      _=Uᴴ*P i*(U*Uᴴ)*M*U := by rw [hU2,mul_one]; noncomm_ring
      _=_ := by noncomm_ring
  let j : Fin d := ⟨0,hd⟩
  let E : Mat (Fin d) := diagonal (fun l=>if a l=a j then 1 else 0)
  have hE : OrthProj E := by
    constructor
    · ext i l
      by_cases h:i=l
      · subst l
        simp [E,Matrix.conjTranspose_apply]
      · simp [E,Matrix.conjTranspose_apply,Matrix.diagonal_apply_ne,Ne.symm h,h]
    · unfold E
      rw [Matrix.diagonal_mul_diagonal]
      congr 1
      funext l
      by_cases he:a l=a j <;> simp [he]
  have hEC : ∀ i,E*R i=R i*E := by
    intro i
    ext x y
    have he := congrArg (fun A : Mat (Fin d)=>A x y) (hcomm i)
    simp only [Matrix.diagonal_mul,Matrix.mul_diagonal] at he
    have hz : (a x-a y)*R i x y=0 := by linear_combination he
    have key : a x≠a y→R i x y=0 := fun hn=>(mul_eq_zero.mp hz).resolve_left (sub_ne_zero.mpr hn)
    simp only [E,Matrix.diagonal_mul,Matrix.mul_diagonal]
    by_cases hx:a x=a j <;> by_cases hy:a y=a j
    · simp [hx,hy]
    · have hne : a x≠a y := fun h=>hy (h.symm.trans hx)
      simp [hx,hy,key hne]
    · have hne : a x≠a y := fun h=>hx (h.trans hy)
      simp [hx,hy,key hne]
    · simp [hx,hy]
  have hn : E≠0 := by
    intro he
    have he' := congrArg (fun A : Mat (Fin d)=>A j j) he
    simp [E] at he'
  have hI := (commuting_projection_trivial d hd R hR hRS E hE hEC).resolve_left hn
  have hconst : ∀ l,a l=a j := by
    intro l
    have he := congrArg (fun A : Mat (Fin d)=>A l l) hI
    by_contra hn
    simp [E,hn] at he
  refine ⟨a j,?_⟩
  rw [hspec]
  have he : diagonal a=a j • (1:Mat (Fin d)) := by
    ext x y
    by_cases he:x=y
    · subst y; simp [hconst]
    · simp [Matrix.diagonal_apply_ne,Matrix.one_apply,he]
  rw [he,Matrix.mul_smul,Matrix.smul_mul,mul_one,hU2]

/-- The matched Schrödinger/Schmidt matrix forces commutation of density
M²; no additional irreducibility premise is assumed. -/
theorem matching_density_scalar (d : ℕ) (hd : 0 < d)
    (P B : Fin 4→Mat (Fin d)) (hP : ∀ i,OrthProj (P i))
    (hs : ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat (Fin d)))
    (hB : ∀ i,(B i)ᴴ=B i) (M : Mat (Fin d)) (hM : Mᴴ=M)
    (hm : ∀ i,P i*M=M*B i) (ht : (M*M).trace=1) :
    M*M=(1/(d:ℂ)) • (1:Mat (Fin d)) := by
  have hcomm : ∀ i,(M*M)*P i=P i*(M*M) := by
    intro i
    have h := congrArg Matrix.conjTranspose (hm i)
    simp only [Matrix.conjTranspose_mul,hM,(hP i).1,hB i] at h
    calc
      _=M*(M*P i) := by rw [Matrix.mul_assoc]
      _=M*(B i*M) := by rw [h]
      _=(M*B i)*M := by rw [Matrix.mul_assoc]
      _=(P i*M)*M := by rw [hm i]
      _=_ := by rw [Matrix.mul_assoc]
  have hh : (M*M)ᴴ=M*M := by simp [Matrix.conjTranspose_mul,hM]
  obtain ⟨a,ha⟩ := commuting_hermitian_scalar d hd P hP hs (M*M) hh hcomm
  have hdc : (d:ℂ)≠0 := by exact_mod_cast (Nat.ne_of_gt hd)
  have he := congrArg Matrix.trace ha
  rw [ht,Matrix.trace_smul,Matrix.trace_one,Fintype.card_fin,smul_eq_mul] at he
  have he' : a=1/(d:ℂ) := by apply (eq_div_iff hdc).2; exact he.symm
  rw [ha,he']

/-- Four simplex vertices: one coordinate differs from common base. -/
def marginalVertex (b δ : ℂ) (k i : Fin 4) : ℂ :=
  b+if i=k then δ else 0

def marginalBase (d : ℕ) : ℂ := ((d/2:ℕ):ℂ)/(d:ℂ)
def marginalDelta (d : ℕ) : ℂ := if d%2=0 then -(1/(d:ℂ)) else 1/(d:ℂ)

theorem marginalDelta_ne_zero (d : ℕ) (hd : 0 < d) : marginalDelta d≠0 := by
  have hdc : (d:ℂ)≠0 := by exact_mod_cast (Nat.ne_of_gt hd)
  unfold marginalDelta
  split <;> simp [hdc]

theorem rankPattern_marginal (d : ℕ) (hd : 0 < d) (i k : Fin 4) :
    (rankPattern d i k:ℂ)/(d:ℂ)=marginalVertex (marginalBase d) (marginalDelta d) k i := by
  unfold rankPattern marginalVertex marginalBase marginalDelta
  by_cases h:i=k
  · simp only [h,if_true]
    split_ifs with he
    · have hh : 1 ≤ d/2 := by omega
      rw [Nat.cast_sub hh]
      norm_num
      ring
    · push_cast
      ring
  · simp [h]

/-- Actual complex matrix expectation of each Alice projection in the
normalized matched state density lies at one of these four simplex vertices. -/
theorem matching_marginal_vertex (d : ℕ) (hd : 0 < d)
    (P B : Fin 4→Mat (Fin d)) (hP : ∀ i,OrthProj (P i))
    (hs : ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat (Fin d)))
    (hB : ∀ i,(B i)ᴴ=B i) (M : Mat (Fin d)) (hM : Mᴴ=M)
    (hm : ∀ i,P i*M=M*B i) (ht : (M*M).trace=1) :
    ∃ k : Fin 4,∀ i,(P i*(M*M)).trace=marginalVertex (marginalBase d) (marginalDelta d) k i := by
  have hden := matching_density_scalar d hd P B hP hs hB M hM hm ht
  have hclass : ∃ k : Fin 4,∀ i,projectionRank (P i)=rankPattern d i k := by
    obtain ⟨n,rfl⟩ : ∃ n,d=n+1 := ⟨d-1,by omega⟩
    exact four_projections_rank_classification n P hP hs
  obtain ⟨k,hk⟩ := hclass
  refine ⟨k,?_⟩
  intro i
  rw [hden,Matrix.mul_smul,Matrix.mul_one,Matrix.trace_smul,projection_trace_rank _ (hP i),hk i]
  rw [←rankPattern_marginal d hd i k]
  simp [smul_eq_mul,div_eq_mul_inv,mul_comm]

/-- Midpoint of two distinct marginal vertices is not a vertex. -/
theorem midpoint_not_vertex (b δ : ℂ) (hδ : δ≠0) (i j : Fin 4) (hij : i≠j) :
    ¬∃ k : Fin 4,∀ x,
      (marginalVertex b δ i x+marginalVertex b δ j x)/2=marginalVertex b δ k x := by
  rintro ⟨k,h⟩
  have he := h i
  by_cases hik:i=k
  · have hkj : k≠j := fun h=>hij (hik.trans h)
    simp [marginalVertex,hij,hik,hkj] at he
    apply hδ
    linear_combination -2*he
  · simp [marginalVertex,hij,hik] at he
    apply hδ
    linear_combination 2*he

theorem vertex_barycenter (b δ : ℂ) (x : Fin 4) :
    (∑ k : Fin 4,marginalVertex b δ k x)/4=b+δ/4 := by
  simp [marginalVertex,Finset.sum_add_distrib,Finset.sum_ite_eq',nsmul_eq_mul]
  ring

/-- The barycenter cannot be represented by fewer than four labeled vertices,
even allowing arbitrary complex weights that sum to one. -/
theorem barycenter_not_short (b δ : ℂ) (hδ : δ≠0) (l : ℕ) (hl : l < 4)
    (label : Fin l→Fin 4) (w : Fin l→ℂ) (hw : ∑ i,w i=1) :
    ¬(∀ x : Fin 4,(∑ i,w i*marginalVertex b δ (label i) x)=b+δ/4) := by
  intro he
  have hmiss : ∃ x : Fin 4,∀ i,label i≠x := by
    by_contra! hn
    have hsurj : Function.Surjective label := by
      intro x
      obtain ⟨i,hi⟩ := hn x
      exact ⟨i,hi⟩
    have hh := Fintype.card_le_of_surjective label hsurj
    simp at hh
    omega
  obtain ⟨x,hx⟩ := hmiss
  have hh := he x
  simp only [marginalVertex,if_neg (Ne.symm (hx _)),add_zero,←Finset.sum_mul,hw,one_mul] at hh
  apply hδ
  linear_combination -4*hh

/-- Actual matched-state matrix marginal midpoint exclusion, scoped to the
synchronous scalar-sum face assumptions. -/
theorem matching_marginal_midpoint_exclusion (d : ℕ) (hd : 0 < d)
    (P B : Fin 4→Mat (Fin d)) (hP : ∀ i,OrthProj (P i))
    (hs : ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat (Fin d)))
    (hB : ∀ i,(B i)ᴴ=B i) (M : Mat (Fin d)) (hM : Mᴴ=M)
    (hm : ∀ i,P i*M=M*B i) (ht : (M*M).trace=1)
    (i j : Fin 4) (hij : i≠j) :
    ¬∀ x,(P x*(M*M)).trace=
      (marginalVertex (marginalBase d) (marginalDelta d) i x+
       marginalVertex (marginalBase d) (marginalDelta d) j x)/2 := by
  obtain ⟨k,hk⟩ := matching_marginal_vertex d hd P B hP hs hB M hM hm ht
  intro H
  apply midpoint_not_vertex _ _ (marginalDelta_ne_zero d hd) i j hij
  exact ⟨k,fun x=>(H x).symm.trans (hk x)⟩

/-- Finite mixture of l < 4 actual matched-state matrix marginals cannot
attain the four-vertex center under the face premises for every component. -/
theorem matching_marginal_hybrid_exclusion (d : ℕ) (hd : 0 < d) (l : ℕ) (hl : l < 4)
    (P B : Fin l→Fin 4→Mat (Fin d)) (M : Fin l→Mat (Fin d))
    (hP : ∀ t i,OrthProj (P t i))
    (hs : ∀ t, ∑ i,P t i=(2-1/(d:ℂ)) • (1:Mat (Fin d)))
    (hB : ∀ t i,(B t i)ᴴ=B t i) (hM : ∀ t,(M t)ᴴ=M t)
    (hm : ∀ t i,P t i*M t=M t*B t i) (ht : ∀ t,(M t*M t).trace=1)
    (w : Fin l→ℂ) (hw : ∑ i,w i=1) :
    ¬∀ x : Fin 4,(∑ t,w t*(P t x*(M t*M t)).trace)=marginalBase d+marginalDelta d/4 := by
  have he : ∀ t,∃ k : Fin 4,∀ i,(P t i*(M t*M t)).trace=
    marginalVertex (marginalBase d) (marginalDelta d) k i := fun t=>
    matching_marginal_vertex d hd (P t) (B t) (hP t) (hs t) (hB t) (M t) (hM t) (hm t) (ht t)
  choose label hlabel using he
  intro H
  apply barycenter_not_short (marginalBase d) (marginalDelta d) (marginalDelta_ne_zero d hd) l hl label w hw
  intro x
  calc
    _=∑ t,w t*(P t x*(M t*M t)).trace := by
      apply Finset.sum_congr rfl
      intro t ht'
      rw [hlabel t x]
    _=_ := H x

/-- Every vertex is actually attained in the matched-projection matrix
model by the maximally mixed Schmidt density and an input permutation. -/
theorem every_matching_vertex_attained (d : ℕ) (hd : 0<d) (k : Fin 4) :
    ∃ P : Fin 4→Mat (Fin d), ∃ M : Mat (Fin d),
      (∀ i,OrthProj (P i)) ∧
      (∑ i,P i=(2-1/(d:ℂ)) • (1:Mat (Fin d))) ∧
      Mᴴ=M ∧ (∀ i,P i*M=M*P i) ∧ (M*M).trace=1 ∧
      (∀ i,(P i*(M*M)).trace=marginalVertex (marginalBase d) (marginalDelta d) k i) := by
  have hclass : ∃ P : Fin 4→Mat (Fin d),
      (∀ i,OrthProj (P i) ∧ projectionRank (P i)=rankPattern d i 0) ∧
      ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat (Fin d)) := by
    obtain ⟨n,rfl⟩ : ∃ n,d=n+1 := ⟨d-1,by omega⟩
    exact four_projections_all_dimensions n
  obtain ⟨P,hP,hS⟩ := hclass
  let σ := Equiv.swap k (0:Fin 4)
  let Q : Fin 4→Mat (Fin d) := fun i=>P (σ i)
  let a : ℂ := (Real.sqrt (1/(d:ℝ)):ℝ)
  let M : Mat (Fin d) := a • (1:Mat (Fin d))
  have hdc : (d:ℂ)≠0 := by exact_mod_cast (Nat.ne_of_gt hd)
  have hsq : a^2=1/(d:ℂ) := by
    dsimp [a]
    rw [←Complex.ofReal_pow,Real.sq_sqrt (show 0≤1/(d:ℝ) by positivity),Complex.ofReal_div,Complex.ofReal_one,Complex.ofReal_natCast]
  have hM2 : M*M=(1/(d:ℂ)) • (1:Mat (Fin d)) := by
    change (a • (1:Mat (Fin d)))*(a • (1:Mat (Fin d)))=_
    rw [Matrix.smul_mul,Matrix.mul_smul,Matrix.one_mul,smul_smul,←pow_two,hsq]
  refine ⟨Q,M,fun i=>(hP (σ i)).1,?_,?_,?_,?_,?_⟩
  · change (∑ i,P (σ i))=_
    rw [←hS]
    exact Fintype.sum_equiv σ _ _ (by intro i; rfl)
  · change (a • (1:Mat (Fin d)))ᴴ=a • 1
    rw [Matrix.conjTranspose_smul,Matrix.conjTranspose_one]
    have ha : star a=a := Complex.conj_ofReal _
    rw [ha]
  · intro i
    simp [M,Matrix.mul_smul,Matrix.smul_mul]
  · rw [hM2,Matrix.trace_smul,Matrix.trace_one,Fintype.card_fin,smul_eq_mul]
    field_simp
  · intro i
    rw [hM2,Matrix.mul_smul,Matrix.mul_one,Matrix.trace_smul]
    change (1/(d:ℂ)) • (P (σ i)).trace=_
    rw [projection_trace_rank _ (hP (σ i)).1,(hP (σ i)).2]
    have he : σ i=0 ↔ i=k := by
      rw [←Equiv.swap_apply_left k (0:Fin 4)]
      exact σ.apply_eq_iff_eq
    have hpat : rankPattern d (σ i) 0=rankPattern d i k := by
      simp [rankPattern,he]
    rw [hpat,←rankPattern_marginal d hd i k]
    simp [smul_eq_mul,div_eq_mul_inv,mul_comm]

#print axioms every_matching_vertex_attained
#print axioms projection_rank_zero_eq_zero
#print axioms projection_rank_full_eq_one
#print axioms commuting_projection_trivial
#print axioms commuting_hermitian_scalar
#print axioms matching_density_scalar
#print axioms marginalDelta_ne_zero
#print axioms rankPattern_marginal
#print axioms matching_marginal_vertex
#print axioms midpoint_not_vertex
#print axioms vertex_barycenter
#print axioms barycenter_not_short
#print axioms matching_marginal_midpoint_exclusion
#print axioms matching_marginal_hybrid_exclusion

end FourProjection
