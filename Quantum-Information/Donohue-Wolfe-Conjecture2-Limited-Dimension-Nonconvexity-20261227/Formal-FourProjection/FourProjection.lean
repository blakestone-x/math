import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic

noncomputable section
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
open Matrix Finset
open scoped Matrix BigOperators
namespace FourProjection

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
abbrev Mat (ι : Type*) := Matrix ι ι ℂ

def OrthProj (P : Mat ι) : Prop := Pᴴ=P ∧ P*P=P

/-- Blocks indexed by original projection labels, entries by local basis. -/
def blockMatrix (B : κ→κ→Mat ι) : Mat (κ×ι) :=
  fun a b=>B a.1 b.1 a.2 b.2

theorem block_mul (B C : κ→κ→Mat ι) :
    blockMatrix B*blockMatrix C=blockMatrix (fun i j=>∑ k,B i k*C k j) := by
  ext a b
  simp [blockMatrix,Matrix.sum_apply,Matrix.mul_apply,Fintype.sum_prod_type]

def gram (P : κ→Mat ι) : Mat (κ×ι) :=
  blockMatrix (fun i j=>P i*P j)

def blockD (P : κ→Mat ι) : Mat (κ×ι) :=
  blockMatrix (fun i j=>if i=j then P i else 0)

def singleD (P : κ→Mat ι) (k : κ) : Mat (κ×ι) :=
  blockMatrix (fun i j=>if i=k ∧ j=k then P k else 0)

theorem gram_hermitian (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) :
    (gram P)ᴴ=gram P := by
  ext a b
  change ((P b.1*P a.1)ᴴ) a.2 b.2=(P a.1*P b.1) a.2 b.2
  rw [Matrix.conjTranspose_mul,(hP a.1).1,(hP b.1).1]

theorem gram_square (P : κ→Mat ι) (β : ℂ) (hP : ∀ i,OrthProj (P i))
    (hs : ∑ i,P i=β • (1:Mat ι)) : gram P*gram P=β • gram P := by
  unfold gram
  rw [block_mul]
  have he : ∀ i j, (∑ k,(P i*P k)*(P k*P j))=β • (P i*P j) := by
    intro i j
    calc
      ∑ k,(P i*P k)*(P k*P j) = ∑ k,P i*(P k*P j) := by
        apply sum_congr rfl
        intro k hk
        rw [Matrix.mul_assoc,← Matrix.mul_assoc (P k),(hP k).2]
      _=P i*((∑ k,P k)*P j) := by rw [Matrix.sum_mul,Matrix.mul_sum]
      _=β • (P i*P j) := by rw [hs,Matrix.smul_mul,one_mul,Matrix.mul_smul]
  ext a b
  change (∑ k,(P a.1*P k)*(P k*P b.1)) a.2 b.2=_
  rw [he]
  rfl

theorem blockD_hermitian (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) :
    (blockD P)ᴴ=blockD P := by
  ext a b
  by_cases h : a.1=b.1
  · have he : b.1=a.1 := h.symm
    change star ((if b.1=a.1 then P b.1 else 0) b.2 a.2)=_
    simp only [he,if_true]
    change (P a.1)ᴴ a.2 b.2=_
    rw [(hP a.1).1]
    simp [blockD,blockMatrix,h]
  · simp [blockD,blockMatrix,Matrix.conjTranspose_apply,h,Ne.symm h]

theorem blockD_idempotent (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) :
    blockD P*blockD P=blockD P := by
  unfold blockD
  rw [block_mul]
  ext a b
  change (∑ k,(if a.1=k then P a.1 else 0)*(if k=b.1 then P k else 0)) a.2 b.2=_
  simp [ite_mul,Finset.sum_ite_eq',blockMatrix]
  split_ifs with h
  · rw [←h,(hP a.1).2]
  · rfl

theorem blockD_mul_gram (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) :
    blockD P*gram P=gram P := by
  unfold blockD gram
  rw [block_mul]
  ext a b
  change (∑ k,(if a.1=k then P a.1 else 0)*(P k*P b.1)) a.2 b.2=_
  simp [ite_mul,Finset.sum_ite_eq',←Matrix.mul_assoc,(hP a.1).2,blockMatrix]

theorem gram_mul_blockD (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) :
    gram P*blockD P=gram P := by
  have h := congrArg Matrix.conjTranspose (blockD_mul_gram P hP)
  rwa [Matrix.conjTranspose_mul,gram_hermitian P hP,blockD_hermitian P hP] at h

theorem singleD_hermitian (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) (k : κ) :
    (singleD P k)ᴴ=singleD P k := by
  ext a b
  by_cases h1 : a.1=k <;> by_cases h2 : b.1=k
  · change star ((if b.1=k ∧ a.1=k then P k else 0) b.2 a.2)=_
    simp only [h1,h2,true_and,if_true]
    change (P k)ᴴ a.2 b.2=_
    rw [(hP k).1]
    simp [singleD,blockMatrix,h1,h2]
  all_goals simp [singleD,blockMatrix,Matrix.conjTranspose_apply,h1,h2]

theorem singleD_idempotent (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) (k : κ) :
    singleD P k*singleD P k=singleD P k := by
  unfold singleD
  rw [block_mul]
  ext a b
  change (∑ j,(if a.1=k ∧ j=k then P k else 0)*(if j=k ∧ b.1=k then P k else 0)) a.2 b.2=_
  by_cases h1:a.1=k <;> by_cases h2:b.1=k
  · simp [h1,h2,ite_mul,mul_ite,(hP k).2,blockMatrix]
  all_goals simp [h1,h2,blockMatrix]

theorem singleD_mul_D (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) (k : κ) :
    singleD P k*blockD P=singleD P k := by
  unfold singleD blockD
  rw [block_mul]
  ext a b
  change (∑ j,(if a.1=k ∧ j=k then P k else 0)*(if j=b.1 then P j else 0)) a.2 b.2=_
  by_cases h1:a.1=k <;> by_cases h2:b.1=k
  · simp [h1,h2,ite_mul,mul_ite,(hP k).2,blockMatrix]
  · simp [h1,h2,ite_mul,mul_ite,blockMatrix]
  all_goals simp [h1,h2,blockMatrix]

theorem D_mul_singleD (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) (k : κ) :
    blockD P*singleD P k=singleD P k := by
  have h := congrArg Matrix.conjTranspose (singleD_mul_D P hP k)
  rwa [Matrix.conjTranspose_mul,blockD_hermitian P hP,singleD_hermitian P hP k] at h

theorem singleD_gram_singleD (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) (k : κ) :
    singleD P k*gram P*singleD P k=singleD P k := by
  unfold singleD gram
  rw [block_mul,block_mul]
  ext a b
  change (∑ l,(∑ j,(if a.1=k ∧ j=k then P k else 0)*(P j*P l))*
      (if l=k ∧ b.1=k then P k else 0)) a.2 b.2=_
  by_cases ha:a.1=k <;> by_cases hb:b.1=k
  · simp [ha,hb,ite_mul,mul_ite,←Matrix.mul_assoc,(hP k).2,blockMatrix]
  all_goals simp [ha,hb,blockMatrix]

theorem sum_singleD (P : κ→Mat ι) :
    ∑ k,singleD P k=blockD P := by
  ext a b
  change (∑ k,singleD P k) a b=_
  simp only [Matrix.sum_apply,singleD,blockD,blockMatrix]
  by_cases h:a.1=b.1
  · rw [if_pos h]
    rw [Finset.sum_eq_single a.1]
    · simp [h]
    · intro j hj hjne
      simp [Ne.symm hjne]
    · simp
  · have he : ∀ k, ¬(a.1=k ∧ b.1=k) := by rintro k ⟨ha,hb⟩; exact h (ha.trans hb.symm)
    simp [he,h]

/-- Ambient projection onto the reflection space. The Gram square relation
allows the stacked isometry complement without square root choices. -/
def reflectionSpace (P : κ→Mat ι) (β : ℂ) : Mat (κ×ι) :=
  blockD P-β⁻¹ • gram P

def reflected (P : κ→Mat ι) (β : ℂ) (k : κ) : Mat (κ×ι) :=
  (β/(β-1)) • (reflectionSpace P β*singleD P k*reflectionSpace P β)

theorem reflectionSpace_hermitian (P : κ→Mat ι) (β : ℂ)
    (hP : ∀ i,OrthProj (P i)) (hb : star β=β) :
    (reflectionSpace P β)ᴴ=reflectionSpace P β := by
  simp [reflectionSpace,blockD_hermitian P hP,gram_hermitian P hP,Matrix.conjTranspose_smul,star_inv₀,hb]

theorem reflectionSpace_idempotent (P : κ→Mat ι) (β : ℂ)
    (hP : ∀ i,OrthProj (P i)) (hβ : β≠0)
    (hs : ∑ i,P i=β • (1:Mat ι)) :
    reflectionSpace P β*reflectionSpace P β=reflectionSpace P β := by
  unfold reflectionSpace
  simp only [sub_mul,mul_sub,Matrix.mul_smul,Matrix.smul_mul,blockD_idempotent P hP,
    blockD_mul_gram P hP,gram_mul_blockD P hP,gram_square P β hP hs,smul_smul]
  have he : β⁻¹*(β⁻¹*β)=β⁻¹ := by field_simp
  rw [he]
  abel

theorem reflectionSpace_mul_D (P : κ→Mat ι) (β : ℂ) (hP : ∀ i,OrthProj (P i)) :
    reflectionSpace P β*blockD P=reflectionSpace P β := by
  simp [reflectionSpace,sub_mul,Matrix.smul_mul,blockD_idempotent P hP,gram_mul_blockD P hP]

theorem singleD_compression (P : κ→Mat ι) (β : ℂ) (hP : ∀ i,OrthProj (P i)) (k : κ) :
    singleD P k*reflectionSpace P β*singleD P k=
    (1-β⁻¹) • singleD P k := by
  simp only [reflectionSpace,mul_sub,sub_mul,Matrix.mul_smul,Matrix.smul_mul,
    singleD_mul_D P hP k,singleD_idempotent P hP k,singleD_gram_singleD P hP k,sub_smul,one_smul]

theorem reflected_projection (P : κ→Mat ι) (β : ℂ)
    (hP : ∀ i,OrthProj (P i)) (hβ : β≠0) (hβ1 : β≠1)
    (hb : star β=β) (hs : ∑ i,P i=β • (1:Mat ι)) (k : κ) :
    OrthProj (reflected P β k) := by
  have hPi := reflectionSpace_idempotent P β hP hβ hs
  have hPh := reflectionSpace_hermitian P β hP hb
  have hcoef : (β/(β-1))*(β/(β-1))*(1-β⁻¹)=β/(β-1) := by
    field_simp [sub_ne_zero.mpr hβ1]
  constructor
  · unfold reflected
    simp [Matrix.conjTranspose_smul,Matrix.conjTranspose_mul,star_div,hb,hPh,singleD_hermitian P hP k,Matrix.mul_assoc]
  · unfold reflected
    rw [Matrix.smul_mul,Matrix.mul_smul,smul_smul]
    have he : (reflectionSpace P β*singleD P k*reflectionSpace P β)*
        (reflectionSpace P β*singleD P k*reflectionSpace P β)
        = (1-β⁻¹) • (reflectionSpace P β*singleD P k*reflectionSpace P β) := by
      calc
        _ = reflectionSpace P β*(singleD P k*(reflectionSpace P β*reflectionSpace P β)*singleD P k)*reflectionSpace P β := by noncomm_ring
        _ = _ := by rw [hPi,singleD_compression P β hP k,Matrix.mul_smul,Matrix.smul_mul]
    rw [he,smul_smul,hcoef]

theorem reflected_sum (P : κ→Mat ι) (β : ℂ)
    (hP : ∀ i,OrthProj (P i)) (hβ : β≠0)
    (hs : ∑ i,P i=β • (1:Mat ι)) :
    ∑ k,reflected P β k=(β/(β-1)) • reflectionSpace P β := by
  unfold reflected
  rw [←smul_sum,←Matrix.sum_mul,←Matrix.mul_sum,sum_singleD,
    reflectionSpace_mul_D P β hP,reflectionSpace_idempotent P β hP hβ hs]

/-- Trace of the diagonal block exactly equals the original projection trace. -/
theorem singleD_trace (P : κ→Mat ι) (k : κ) :
    (singleD P k).trace=(P k).trace := by
  simp [Matrix.trace,singleD,blockMatrix,Fintype.sum_prod_type]
  rw [Finset.sum_eq_single k]
  · simp
  · intro b hb hbne
    simp [hbne]
  · simp

theorem gram_trace (P : κ→Mat ι) (hP : ∀ i,OrthProj (P i)) :
    (gram P).trace=∑ k,(P k).trace := by
  simp [Matrix.trace,gram,blockMatrix,Fintype.sum_prod_type,(fun i=>(hP i).2)]

theorem blockD_trace (P : κ→Mat ι) :
    (blockD P).trace=∑ k,(P k).trace := by
  simp [Matrix.trace,blockD,blockMatrix,Fintype.sum_prod_type]

theorem reflectionSpace_trace (P : κ→Mat ι) (β : ℂ)
    (hP : ∀ i,OrthProj (P i)) (hβ : β≠0)
    (hs : ∑ i,P i=β • (1:Mat ι)) :
    (reflectionSpace P β).trace=(β-1)*(Fintype.card ι:ℂ) := by
  have ht : (∑ i,(P i).trace)=β*(Fintype.card ι:ℂ) := by
    have hh := congrArg Matrix.trace hs
    simpa [Matrix.trace_sum,Matrix.trace_smul,Matrix.trace_one,smul_eq_mul] using hh
  simp [reflectionSpace,Matrix.trace_sub,Matrix.trace_smul,blockD_trace,gram_trace P hP,smul_eq_mul,ht]
  field_simp

theorem reflected_trace (P : κ→Mat ι) (β : ℂ) (hP : ∀ i,OrthProj (P i))
    (hβ : β≠0) (hβ1 : β≠1) (hs : ∑ i,P i=β • (1:Mat ι)) (k : κ) :
    (reflected P β k).trace=(P k).trace := by
  have hi := singleD_idempotent P hP k
  have hpi := reflectionSpace_idempotent P β hP hβ hs
  have he : (reflectionSpace P β*singleD P k*reflectionSpace P β).trace=
      ((1-β⁻¹) • singleD P k).trace := by
    calc
      _=(reflectionSpace P β*reflectionSpace P β*singleD P k).trace := Matrix.trace_mul_cycle _ _ _
      _=(reflectionSpace P β*singleD P k).trace := by rw [hpi]
      _=(singleD P k*reflectionSpace P β*singleD P k).trace := by
        rw [Matrix.trace_mul_cycle,hi,Matrix.trace_mul_comm]
      _=_ := by rw [singleD_compression P β hP k]
  unfold reflected
  rw [Matrix.trace_smul,he,Matrix.trace_smul,singleD_trace]
  simp only [smul_eq_mul]
  field_simp [sub_ne_zero.mpr hβ1]

/-- The trace of any idempotent matrix is exactly the dimension of its range. -/
def projectionRank (P : Mat ι) : ℕ :=
  Module.finrank ℂ (LinearMap.range P.toLin')

theorem projection_trace_rank (P : Mat ι) (hP : OrthProj P) :
    P.trace=(projectionRank P:ℂ) := by
  have hid : IsIdempotentElem P.toLin' := by
    change P.toLin' * P.toLin'=P.toLin'
    change P.toLin' ∘ₗ P.toLin'=P.toLin'
    rw [←Matrix.toLin'_mul,hP.2]
  have hp : LinearMap.IsProj (LinearMap.range P.toLin') P.toLin' :=
    (LinearMap.isProj_range_iff_isIdempotentElem _).2 hid
  have ht := hp.trace
  simpa [projectionRank] using ht

theorem reflection_rank_formula (P : κ→Mat ι) (β : ℂ) (hP : ∀ i,OrthProj (P i))
    (hβ : β≠0) (hb : star β=β) (hs : ∑ i,P i=β • (1:Mat ι)) :
    (projectionRank (reflectionSpace P β):ℂ)=(β-1)*(Fintype.card ι:ℂ) := by
  have hp : OrthProj (reflectionSpace P β) :=
    ⟨reflectionSpace_hermitian P β hP hb,reflectionSpace_idempotent P β hP hβ hs⟩
  rw [←projection_trace_rank _ hp,reflectionSpace_trace P β hP hβ hs]

theorem reflected_rank_preserved (P : κ→Mat ι) (β : ℂ) (hP : ∀ i,OrthProj (P i))
    (hβ : β≠0) (hβ1 : β≠1) (hb : star β=β) (hs : ∑ i,P i=β • (1:Mat ι)) (k : κ) :
    projectionRank (reflected P β k)=projectionRank (P k) := by
  have hp := reflected_projection P β hP hβ hβ1 hb hs k
  have ht := reflected_trace P β hP hβ hβ1 hs k
  rw [projection_trace_rank _ hp,projection_trace_rank _ (hP k)] at ht
  exact_mod_cast ht

/-- Exact denominator obstruction from projection trace integrality. -/
theorem scalar_sum_dimension_divisible (P : κ→Mat ι) (d : ℕ) (hd : 0<d)
    (hP : ∀ i,OrthProj (P i)) (hs : ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat ι)) :
    d ∣ Fintype.card ι := by
  have hc : (d:ℂ)≠0 := by exact_mod_cast (Nat.ne_of_gt hd)
  have ht := congrArg Matrix.trace hs
  simp only [Matrix.trace_sum,Matrix.trace_smul,Matrix.trace_one,smul_eq_mul,projection_trace_rank _ (hP _)] at ht
  have hh : (2*d*Fintype.card ι : ℕ)=d*(∑ i,projectionRank (P i))+Fintype.card ι := by
    exact_mod_cast (show (2:ℂ)*(d:ℂ)*Fintype.card ι=(d:ℂ)*(∑ i,(projectionRank (P i):ℂ))+Fintype.card ι by
      field_simp at ht
      linear_combination -ht)
  apply Nat.dvd_of_mod_eq_zero
  have H := congrArg (fun x : ℕ=>x%d) hh
  simpa [Nat.add_mod,Nat.mul_mod] using H.symm

/-- Complement is a projection and its rank is the complementary dimension. -/
theorem complement_projection (P : Mat ι) (hP : OrthProj P) : OrthProj (1-P) := by
  constructor
  · simp [hP.1]
  · noncomm_ring [hP.2]

theorem complement_rank (P : Mat ι) (hP : OrthProj P) :
    projectionRank (1-P)+projectionRank P=Fintype.card ι := by
  have h := projection_trace_rank (1-P) (complement_projection P hP)
  rw [Matrix.trace_sub,Matrix.trace_one,projection_trace_rank P hP] at h
  exact_mod_cast (show (projectionRank (1-P):ℂ)+(projectionRank P:ℂ)=(Fintype.card ι:ℂ) by linear_combination -h)

/-- A subprojection of the reflection space, on both sides. -/
theorem reflected_supported (P : κ→Mat ι) (β : ℂ)
    (hP : ∀ i,OrthProj (P i)) (hβ : β≠0)
    (hs : ∑ i,P i=β • (1:Mat ι)) (k : κ) :
    reflectionSpace P β*reflected P β k=reflected P β k ∧
    reflected P β k*reflectionSpace P β=reflected P β k := by
  have hPi := reflectionSpace_idempotent P β hP hβ hs
  unfold reflected
  constructor
  · rw [Matrix.mul_smul,←Matrix.mul_assoc (reflectionSpace P β),←Matrix.mul_assoc (reflectionSpace P β),hPi]
  · rw [Matrix.smul_mul,Matrix.mul_assoc, hPi]

/-- Ambient reflection step for the exact four-projection family at
d=dim H. The support rank increases from d to d+1 and all individual ranks
become d minus the input ranks. -/
theorem four_projection_advance (P : Fin 4→Mat ι) (d : ℕ) (hd : 0<d)
    (hcard : Fintype.card ι=d) (hP : ∀ i,OrthProj (P i))
    (hs : ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat ι)) :
    ∃ E : Mat (Fin 4×ι), ∃ Q : Fin 4→Mat (Fin 4×ι),
      OrthProj E ∧ projectionRank E=d+1 ∧
      (∀ i,OrthProj (Q i) ∧ E*Q i=Q i ∧ Q i*E=Q i ∧ projectionRank (Q i)+projectionRank (P i)=d) ∧
      ∑ i,Q i=(2-1/((d+1:ℕ):ℂ)) • E := by
  let R : Fin 4→Mat ι := fun i=>1-P i
  let β : ℂ := 2+1/(d:ℂ)
  have hdc : (d:ℂ)≠0 := by exact_mod_cast (Nat.ne_of_gt hd)
  have hd1c : ((d:ℂ)+1)≠0 := by exact_mod_cast (show d+1≠0 by omega)
  have hβ : β≠0 := by
    dsimp [β]
    intro he
    field_simp at he
    have hnat : 2*d+1=0 := by exact_mod_cast he
    omega
  have hβ1 : β≠1 := by
    dsimp [β]
    intro he
    field_simp at he
    have hnat : 2*d+1=d := by exact_mod_cast he
    omega
  have hb : star β=β := by simp [β]
  have hR : ∀ i,OrthProj (R i) := fun i=>complement_projection _ (hP i)
  have hsum : ∑ i,R i=β • (1:Mat ι) := by
    simp only [R,sum_sub_distrib,hs,sum_const,card_univ,Fintype.card_fin]
    change (4:ℕ) • (1:Mat ι) - (2-1/(d:ℂ)) • (1:Mat ι)=_
    rw [←Nat.cast_smul_eq_nsmul ℂ]
    rw [←sub_smul]
    congr 1
    norm_num [β]
    ring
  let E := reflectionSpace R β
  let Q := reflected R β
  refine ⟨E,Q,⟨reflectionSpace_hermitian R β hR hb,reflectionSpace_idempotent R β hR hβ hsum⟩,?_,?_,?_⟩
  · have he := reflection_rank_formula R β hR hβ hb hsum
    rw [hcard] at he
    have ht : (projectionRank E:ℂ)=((d+1:ℕ):ℂ) := by
      change (projectionRank (reflectionSpace R β):ℂ)=_
      rw [he]
      push_cast
      dsimp [β]
      field_simp
      ring
    exact_mod_cast ht
  · intro i
    have hp := reflected_projection R β hR hβ hβ1 hb hsum i
    have hsup := reflected_supported R β hR hβ hsum i
    have hrank := reflected_rank_preserved R β hR hβ hβ1 hb hsum i
    refine ⟨hp,hsup.1,hsup.2,?_⟩
    change projectionRank (reflected R β i)+projectionRank (P i)=d
    rw [hrank,show R i=1-P i by rfl,complement_rank _ (hP i),hcard]
  · have he := reflected_sum R β hR hβ hsum
    change ∑ i,reflected R β i=_
    rw [he]
    congr 1
    have hadd : 1+(d:ℂ)≠0 := by simpa [add_comm] using hd1c
    apply (div_eq_iff (sub_ne_zero.mpr hβ1)).2
    dsimp [β]
    push_cast
    field_simp [hdc,hd1c,hadd] <;> ring

/-- An orthogonal projection admits an actual isometric coordinate frame with
exactly rank E columns, from Hermitian diagonalization. -/
theorem projection_frame (E : Mat ι) (hE : OrthProj E) :
    ∃ J : Matrix ι (Fin (projectionRank E)) ℂ,Jᴴ*J=1 ∧ J*Jᴴ=E := by
  classical
  have hh : E.IsHermitian := hE.1
  let U : Mat ι := hh.eigenvectorUnitary
  let a : ι→ℂ := fun i=>hh.eigenvalues i
  have hU1 : Uᴴ*U=1 := Unitary.coe_star_mul_self hh.eigenvectorUnitary
  have hU2 : U*Uᴴ=1 := Unitary.coe_mul_star_self hh.eigenvectorUnitary
  have hdiag : Uᴴ*E*U=diagonal a := by
    simpa [U,a,Unitary.conjStarAlgAut_star_apply,Matrix.star_eq_conjTranspose] using hh.conjStarAlgAut_star_eigenvectorUnitary
  have hspec : E=U*diagonal a*Uᴴ := by
    simpa [U,a,Unitary.conjStarAlgAut_apply,Matrix.star_eq_conjTranspose] using hh.spectral_theorem
  have hid : diagonal a*diagonal a=diagonal a := by
    rw [←hdiag]
    calc
      _=Uᴴ*E*(U*Uᴴ)*E*U := by noncomm_ring
      _=Uᴴ*E*U := by rw [hU2,mul_one,Matrix.mul_assoc Uᴴ E E,hE.2]
  have ha : ∀ i,a i=0 ∨ a i=1 := by
    rw [Matrix.diagonal_mul_diagonal] at hid
    have he := Matrix.diagonal_injective hid
    intro i
    have hi := congrFun he i
    have H : a i*(a i-1)=0 := by linear_combination hi
    rcases mul_eq_zero.mp H with h|h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  let σ := {i : ι // a i=1}
  let K : Matrix ι σ ℂ := fun i j=>if i=j.val then 1 else 0
  have hK1 : Kᴴ*K=1 := by
    ext i j
    change (∑ k : ι,star (if k=i.val then (1:ℂ) else 0)*(if k=j.val then 1 else 0))=_
    by_cases he:i=j
    · subst j
      simp [Matrix.one_apply,K]
    · have hne : i.val≠j.val := fun h=>he (Subtype.ext h)
      simp [Matrix.one_apply,he,hne,Ne.symm hne,ite_mul,mul_ite]
  have hK2 : K*Kᴴ=diagonal a := by
    ext i j
    change (∑ k : σ,(if i=k.val then (1:ℂ) else 0)*star (if j=k.val then 1 else 0))=_
    by_cases he:i=j
    · subst j
      rcases ha i with h0|h1
      · have hne : ∀ k : σ,i≠k.val := by
          intro k hk
          have hh := k.property
          change a k.val=1 at hh
          rw [←hk,h0] at hh
          norm_num at hh
        simp [hne,h0]
      · let k : σ := ⟨i,h1⟩
        rw [Finset.sum_eq_single k]
        · simp [k,h1]
        · intro l hl hlne
          have hne : i≠l.val := fun h=>hlne (Subtype.ext h.symm)
          simp [hne]
        · simp
    · have he' : ∀ k : σ,(if i=k.val then (1:ℂ) else 0)*star (if j=k.val then 1 else 0)=0 := by
        intro k
        by_cases hi:i=k.val
        · have hj : j≠k.val := fun hh=>he (hi.trans hh.symm)
          simp [hj]
        · simp [hi]
      rw [Matrix.diagonal_apply_ne _ he]
      exact Finset.sum_eq_zero fun k _=>he' k
  let J : Matrix ι σ ℂ := U*K
  have hJ1 : Jᴴ*J=1 := by
    dsimp [J]
    rw [Matrix.conjTranspose_mul]
    calc
      _=Kᴴ*(Uᴴ*U)*K := by simp [Matrix.mul_assoc]
      _=1 := by rw [hU1,Matrix.mul_one,hK1]
  have hJ2 : J*Jᴴ=E := by
    dsimp [J]
    rw [Matrix.conjTranspose_mul]
    calc
      _=U*(K*Kᴴ)*Uᴴ := by simp [Matrix.mul_assoc]
      _=E := by rw [hK2,←hspec]
  have hcard : Fintype.card σ=projectionRank E := by
    have he : (Fintype.card σ:ℂ)=(projectionRank E:ℂ) := by
      rw [←Matrix.trace_one,←hJ1,Matrix.trace_mul_comm,hJ2,projection_trace_rank E hE]
    exact_mod_cast he
  let e := (Fintype.equivFinOfCardEq hcard).symm
  let J' : Matrix ι (Fin (projectionRank E)) ℂ := J.submatrix id e
  refine ⟨J',?_,?_⟩
  · change (J.submatrix id e)ᴴ*J.submatrix id e=1
    rw [Matrix.conjTranspose_submatrix]
    change Jᴴ.submatrix e (Equiv.refl ι)*J.submatrix (Equiv.refl ι) e=1
    rw [Matrix.submatrix_mul_equiv _ _ _ (Equiv.refl ι) _,hJ1,Matrix.submatrix_one_equiv]
  · change J.submatrix id e*(J.submatrix id e)ᴴ=E
    rw [Matrix.conjTranspose_submatrix,Matrix.submatrix_mul_equiv _ _ _ e _,hJ2]
    rfl

/-- Compress supported ambient projections to actual rank-E matrices,
preserving the individual ranks and the scalar sum. -/
theorem compress_family (E : Mat ι) (Q : κ→Mat ι) (γ : ℂ)
    (hE : OrthProj E) (hQ : ∀ i,OrthProj (Q i) ∧ E*Q i=Q i ∧ Q i*E=Q i)
    (hs : ∑ i,Q i=γ • E) :
    ∃ R : κ→Mat (Fin (projectionRank E)),
      (∀ i,OrthProj (R i) ∧ projectionRank (R i)=projectionRank (Q i)) ∧
      ∑ i,R i=γ • (1:Mat (Fin (projectionRank E))) := by
  obtain ⟨J,hJ1,hJ2⟩ := projection_frame E hE
  let R : κ→Mat (Fin (projectionRank E)) := fun i=>Jᴴ*Q i*J
  have hR : ∀ i,OrthProj (R i) := by
    intro i
    constructor
    · simp [R,Matrix.conjTranspose_mul,(hQ i).1.1,Matrix.mul_assoc]
    · change (Jᴴ*Q i*J)*(Jᴴ*Q i*J)=_
      calc
        _=Jᴴ*(Q i*(J*Jᴴ)*Q i)*J := by simp [Matrix.mul_assoc]
        _=R i := by rw [hJ2,(hQ i).2.2,(hQ i).1.2]
  refine ⟨R,?_,?_⟩
  · intro i
    refine ⟨hR i,?_⟩
    have ht : (R i).trace=(Q i).trace := by
      dsimp [R]
      rw [Matrix.trace_mul_cycle, hJ2,(hQ i).2.1]
    rw [projection_trace_rank _ (hR i),projection_trace_rank _ (hQ i).1] at ht
    exact_mod_cast ht
  · dsimp [R]
    rw [←Matrix.sum_mul,←Matrix.mul_sum,hs,Matrix.mul_smul,Matrix.smul_mul]
    have hcomp : Jᴴ*E*J=1 := calc
      Jᴴ*E*J=Jᴴ*(J*Jᴴ)*J := congrArg (fun A : Mat ι=>Jᴴ*A*J) hJ2.symm
      _=(Jᴴ*J)*(Jᴴ*J) := by simp [Matrix.mul_assoc]
      _=1 := by rw [hJ1,mul_one]
    rw [hcomp]

theorem advance_exact (d : ℕ) (hd : 0<d) (P : Fin 4→Mat (Fin d))
    (hP : ∀ i,OrthProj (P i)) (hs : ∑ i,P i=(2-1/(d:ℂ)) • (1:Mat (Fin d))) :
    ∃ Q : Fin 4→Mat (Fin (d+1)), (∀ i,OrthProj (Q i) ∧ projectionRank (Q i)+projectionRank (P i)=d) ∧
      ∑ i,Q i=(2-1/((d+1:ℕ):ℂ)) • (1:Mat (Fin (d+1))) := by
  obtain ⟨E,Q,hE,hEcard,hQ,hS⟩ := four_projection_advance P d hd (by simp) hP hs
  have hcomp := compress_family E Q (2-1/((d+1:ℕ):ℂ)) hE
    (fun i=>⟨(hQ i).1,(hQ i).2.1,(hQ i).2.2.1⟩) hS
  rw [hEcard] at hcomp
  obtain ⟨R,hR,hRS⟩ := hcomp
  exact ⟨R,fun i=>⟨(hR i).1,by rw [(hR i).2]; exact (hQ i).2.2.2⟩,hRS⟩

def rankPattern (d : ℕ) (i k : Fin 4) : ℕ :=
  if i=k then (if d%2=0 then d/2-1 else d/2+1) else d/2

theorem rankPattern_recur (d : ℕ) (hd:0<d) (i k : Fin 4) :
    rankPattern (d+1) i k+rankPattern d i k=d := by
  unfold rankPattern
  by_cases h:i=k
  · simp only [h,if_true]
    split_ifs <;> omega
  · simp [h]
    omega

theorem rank_one (ι : Type*) [Fintype ι] [DecidableEq ι] :
    projectionRank (1:Mat ι)=Fintype.card ι := by
  have h : OrthProj (1:Mat ι) := by constructor <;> simp
  have he := projection_trace_rank (1:Mat ι) h
  rw [Matrix.trace_one] at he
  exact_mod_cast he.symm

theorem rank_zero (ι : Type*) [Fintype ι] [DecidableEq ι] :
    projectionRank (0:Mat ι)=0 := by
  have h : OrthProj (0:Mat ι) := by constructor <;> simp
  have he := projection_trace_rank (0:Mat ι) h
  rw [Matrix.trace_zero] at he
  exact_mod_cast he.symm

/-- Actual construction of four complex orthogonal projections in every
positive dimension, with the precise alternating rank vector. -/
theorem four_projections_all_dimensions (n : ℕ) :
    ∃ P : Fin 4→Mat (Fin (n+1)), (∀ i,OrthProj (P i) ∧ projectionRank (P i)=rankPattern (n+1) i 0) ∧
      ∑ i,P i=(2-1/((n+1:ℕ):ℂ)) • (1:Mat (Fin (n+1))) := by
  induction n with
  | zero =>
    let P : Fin 4→Mat (Fin 1) := fun i=>if i=0 then 1 else 0
    refine ⟨P,?_,?_⟩
    · intro i
      by_cases hi:i=0
      · simp [P,hi,rankPattern,OrthProj,rank_one]
      · simp [P,hi,rankPattern,OrthProj,rank_zero]
    · norm_num [P]
  | succ n ih =>
    obtain ⟨P,hP,hs⟩ := ih
    obtain ⟨Q,hQ,hQS⟩ := advance_exact (n+1) (by omega) P (fun i=>(hP i).1) hs
    refine ⟨Q,?_,hQS⟩
    intro i
    have hprev := (hP i).2
    have hr := (hQ i).2
    have hp := rankPattern_recur (n+1) (by omega) i 0
    refine ⟨(hQ i).1,?_⟩
    omega

/-- Reverse reflection, compressed, and complemented. This proves
exhaustion of possible rank lists, not just existence from one starting tuple. -/
theorem descend_exact (d : ℕ) (hd : 0<d) (P : Fin 4→Mat (Fin (d+1)))
    (hP : ∀ i,OrthProj (P i)) (hs : ∑ i,P i=(2-1/((d+1:ℕ):ℂ)) • (1:Mat (Fin (d+1)))) :
    ∃ Q : Fin 4→Mat (Fin d), (∀ i,OrthProj (Q i) ∧ projectionRank (Q i)+projectionRank (P i)=d) ∧
      ∑ i,Q i=(2-1/(d:ℂ)) • (1:Mat (Fin d)) := by
  let β : ℂ := 2-1/((d+1:ℕ):ℂ)
  have hdc : (d:ℂ)≠0 := by exact_mod_cast (Nat.ne_of_gt hd)
  have hd1c : ((d+1:ℕ):ℂ)≠0 := by exact_mod_cast (show d+1≠0 by omega)
  have hβ : β≠0 := by
    dsimp [β]
    intro he
    field_simp at he
    have H : (2:ℂ)*((d+1:ℕ):ℂ)=1 := by linear_combination he
    have hnat : 2*(d+1)=1 := by exact_mod_cast H
    omega
  have hβ1 : β≠1 := by
    dsimp [β]
    intro he
    field_simp at he
    have H : (2:ℂ)*((d+1:ℕ):ℂ)=((d+1:ℕ):ℂ)+1 := by linear_combination he
    have hnat : 2*(d+1)=d+1+1 := by exact_mod_cast H
    omega
  have hb : star β=β := by simp [β]
  let E := reflectionSpace P β
  let Q := reflected P β
  have hE : OrthProj E :=
    ⟨reflectionSpace_hermitian P β hP hb,reflectionSpace_idempotent P β hP hβ hs⟩
  have hEcard : projectionRank E=d := by
    have he := reflection_rank_formula P β hP hβ hb hs
    rw [Fintype.card_fin] at he
    have ht : (projectionRank E:ℂ)=(d:ℂ) := by
      change (projectionRank (reflectionSpace P β):ℂ)=_
      rw [he]
      dsimp [β]
      field_simp
      push_cast
      ring
    exact_mod_cast ht
  have hQ : ∀ i,OrthProj (Q i) ∧ E*Q i=Q i ∧ Q i*E=Q i := by
    intro i
    have hh := reflected_supported P β hP hβ hs i
    exact ⟨reflected_projection P β hP hβ hβ1 hb hs i,hh.1,hh.2⟩
  have hS : ∑ i,Q i=(2+1/(d:ℂ)) • E := by
    change ∑ i,reflected P β i=_
    rw [reflected_sum P β hP hβ hs]
    congr 1
    apply (div_eq_iff (sub_ne_zero.mpr hβ1)).2
    dsimp [β]
    have hadd : 1+(d:ℂ)≠0 := by exact_mod_cast (show 1+d≠0 by omega)
    have hadd' : (d:ℂ)+1≠0 := by simpa [add_comm] using hadd
    push_cast
    field_simp [hdc,hadd,hadd'] <;> ring
  have hcomp := compress_family E Q (2+1/(d:ℂ)) hE hQ hS
  rw [hEcard] at hcomp
  obtain ⟨R,hR,hRS⟩ := hcomp
  refine ⟨fun i=>1-R i,?_,?_⟩
  · intro i
    refine ⟨complement_projection (R i) (hR i).1,?_⟩
    rw [←reflected_rank_preserved P β hP hβ hβ1 hb hs i,←(hR i).2,complement_rank _ (hR i).1,Fintype.card_fin]
  · simp only [sum_sub_distrib,hRS,sum_const,card_univ,Fintype.card_fin]
    change (4:ℕ) • (1:Mat (Fin d))-(2+1/(d:ℂ)) • (1:Mat (Fin d))=_
    rw [←Nat.cast_smul_eq_nsmul ℂ,←sub_smul]
    congr 1
    norm_num
    ring

theorem rank_le_card (P : Mat ι) (hP : OrthProj P) :
    projectionRank P ≤ Fintype.card ι := by
  have h := complement_rank P hP
  omega

/-- The rank list is forced for every tuple of four projections of scalar
sum 2−1/d in dimension d, up to the choice of the outlier label. -/
theorem four_projections_rank_classification (n : ℕ) (P : Fin 4→Mat (Fin (n+1)))
    (hP : ∀ i,OrthProj (P i))
    (hs : ∑ i,P i=(2-1/((n+1:ℕ):ℂ)) • (1:Mat (Fin (n+1)))) :
    ∃ k : Fin 4,∀ i,projectionRank (P i)=rankPattern (n+1) i k := by
  induction n with
  | zero =>
    have ht := congrArg Matrix.trace hs
    simp only [Matrix.trace_sum,Matrix.trace_smul,Matrix.trace_one,smul_eq_mul,projection_trace_rank _ (hP _)] at ht
    norm_num at ht
    have hsum : ∑ i,projectionRank (P i)=1 := by exact_mod_cast ht
    rw [Fin.sum_univ_four] at hsum
    by_cases h0:projectionRank (P 0)=1
    · refine ⟨0,?_⟩
      intro i
      fin_cases i <;> simp [rankPattern] <;> omega
    · by_cases h1:projectionRank (P 1)=1
      · refine ⟨1,?_⟩
        intro i
        fin_cases i <;> simp [rankPattern] <;> omega
      · by_cases h2:projectionRank (P 2)=1
        · refine ⟨2,?_⟩
          intro i
          fin_cases i <;> simp [rankPattern] <;> omega
        · refine ⟨3,?_⟩
          intro i
          fin_cases i <;> simp [rankPattern] <;> omega
  | succ n ih =>
    obtain ⟨Q,hQ,hQS⟩ := descend_exact (n+1) (by omega) P hP hs
    obtain ⟨k,hk⟩ := ih Q (fun i=>(hQ i).1) hQS
    refine ⟨k,?_⟩
    intro i
    have h := (hQ i).2
    have hq := hk i
    have hr := rankPattern_recur (n+1) (by omega) i k
    omega

#print axioms block_mul
#print axioms gram_hermitian
#print axioms gram_square
#print axioms blockD_hermitian
#print axioms blockD_idempotent
#print axioms blockD_mul_gram
#print axioms gram_mul_blockD
#print axioms singleD_hermitian
#print axioms singleD_idempotent
#print axioms singleD_mul_D
#print axioms D_mul_singleD
#print axioms singleD_gram_singleD
#print axioms sum_singleD
#print axioms reflectionSpace_hermitian
#print axioms reflectionSpace_idempotent
#print axioms reflectionSpace_mul_D
#print axioms singleD_compression
#print axioms reflected_projection
#print axioms reflected_sum
#print axioms singleD_trace
#print axioms gram_trace
#print axioms blockD_trace
#print axioms reflectionSpace_trace
#print axioms reflected_trace
#print axioms projection_trace_rank
#print axioms reflection_rank_formula
#print axioms reflected_rank_preserved
#print axioms scalar_sum_dimension_divisible
#print axioms complement_projection
#print axioms complement_rank
#print axioms reflected_supported
#print axioms four_projection_advance
#print axioms projection_frame
#print axioms compress_family
#print axioms advance_exact
#print axioms rankPattern_recur
#print axioms rank_one
#print axioms rank_zero
#print axioms four_projections_all_dimensions
#print axioms descend_exact
#print axioms rank_le_card
#print axioms four_projections_rank_classification

end FourProjection
