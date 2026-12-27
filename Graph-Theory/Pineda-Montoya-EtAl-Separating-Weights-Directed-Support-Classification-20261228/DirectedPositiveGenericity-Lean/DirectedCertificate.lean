import DirectedSeparation
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.RingTheory.Polynomial.Resultant.Basic

noncomputable section
namespace DirectedCertificate
open Matrix Finset
open scoped BigOperators
open DirectedSeparation DirectedCycleCoeff DirectedConnectivity DirectedMoving

set_option linter.unusedSectionVars false

variable {K : Type*} [Field K] {n : ℕ}

structure Frame (A : Matrix (Fin (n+1)) (Fin (n+1)) K) where
  eigval : Fin (n+1) → K
  v : Fin (n+1) → Fin (n+1) → K
  inj : Function.Injective eigval
  zeroValue : eigval 0 = 0
  onesVector : v 0 = fun _ => 1
  eig : ∀ i, A.mulVec (v i) = eigval i • v i
  nonzero : ∀ i, v i ≠ 0
  exhaustive : ∀ μ, A.charpoly.IsRoot μ → ∃ i, eigval i = μ

def Frame.U {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (f : Frame A) :
    Matrix (Fin (n+1)) (Fin (n+1)) K := fun i j => f.v j i

theorem Frame.det_ne {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (f : Frame A) :
    f.U.det ≠ 0 := by
  let T : Module.End K (Fin (n+1) → K) := A.toLin'
  have h : ∀ i, T.HasEigenvector (f.eigval i) (f.v i) := by
    intro i
    exact ⟨Module.End.mem_eigenspace_iff.mpr (f.eig i),f.nonzero i⟩
  have hl := Module.End.eigenvectors_linearIndependent' T f.eigval f.inj f.v h
  have hu : IsUnit f.U := Matrix.linearIndependent_cols_iff_isUnit.mp hl
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det _).mp hu)

theorem frame_exists [IsAlgClosed K]
    (A : Matrix (Fin (n+1)) (Fin (n+1)) K) (hsep : A.charpoly.Separable)
    (hones : A.mulVec (fun _ => 1) = 0) : Nonempty (Frame A) := by
  classical
  let T : Module.End K (Fin (n+1) → K) := A.toLin'
  have hzero : A.charpoly.IsRoot 0 := by
    have he : T.HasEigenvector 0 (fun _ => 1) := by
      refine ⟨Module.End.mem_eigenspace_iff.mpr (by simpa [T,Matrix.toLin'_apply] using hones),?_⟩
      intro h
      exact one_ne_zero (congrArg (fun f : Fin (n+1) → K => f 0) h)
    have h := (Module.End.hasEigenvalue_iff_isRoot_charpoly T 0).mp (Module.End.hasEigenvalue_of_hasEigenvector he)
    simpa [T,Matrix.charpoly_toLin'] using h
  let S := A.charpoly.roots.toFinset
  have hs : S.card = n+1 := by
    change A.charpoly.roots.toFinset.card = _
    rw [Multiset.toFinset_card_of_nodup (Polynomial.nodup_roots hsep)]
    rw [IsAlgClosed.card_roots_eq_natDegree,Matrix.charpoly_natDegree_eq_dim,Fintype.card_fin]
  have h0 : (0:K) ∈ S := by
    exact Multiset.mem_toFinset.mpr ((Polynomial.mem_roots A.charpoly_monic.ne_zero).mpr hzero)
  have he : (S.erase 0).card = n := by rw [Finset.card_erase_of_mem h0,hs]; simp
  let e : Fin n ≃ (S.erase 0) := (Finset.equivFinOfCardEq he).symm
  let μ : Fin n → K := fun i => (e i).val
  have hμne : ∀ i, μ i ≠ 0 := fun i => (Finset.mem_erase.mp (e i).property).1
  have hμinj : Function.Injective μ := fun i j h => e.injective (Subtype.ext h)
  let eigval : Fin (n+1) → K := Fin.cons 0 μ
  have heigvalinj : Function.Injective eigval := by
    intro i j hij
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i,rfl⟩ <;>
      rcases Fin.eq_zero_or_eq_succ j with rfl | ⟨j,rfl⟩
    · rfl
    · exact (hμne j hij.symm).elim
    · exact (hμne i hij).elim
    · exact congrArg Fin.succ (hμinj hij)
  have heigvalroot : ∀ i, A.charpoly.IsRoot (eigval i) := by
    intro i
    refine Fin.cases hzero (fun i => ?_) i
    exact (Polynomial.mem_roots A.charpoly_monic.ne_zero).mp
      (Multiset.mem_toFinset.mp (Finset.mem_of_mem_erase (e i).property))
  have hx : ∀ i : Fin n, ∃ x : Fin (n+1) → K, T.HasEigenvector (μ i) x := by
    intro i
    have hh : T.charpoly.IsRoot (μ i) := by simpa [T,Matrix.charpoly_toLin',eigval] using heigvalroot i.succ
    exact ((Module.End.hasEigenvalue_iff_isRoot_charpoly T (μ i)).mpr hh).exists_hasEigenvector
  let v : Fin (n+1) → Fin (n+1) → K := Fin.cons (fun _ => 1) (fun i => Classical.choose (hx i))
  refine ⟨⟨eigval,v,heigvalinj,rfl,rfl,?_,?_,?_⟩⟩
  · intro i
    refine Fin.cases ?_ (fun i => ?_) i
    · simpa [eigval,v] using hones
    · exact Module.End.mem_eigenspace_iff.mp (Classical.choose_spec (hx i)).1
  · intro i
    refine Fin.cases ?_ (fun i => (Classical.choose_spec (hx i)).2) i
    intro h
    exact one_ne_zero (congrArg (fun f : Fin (n+1) → K => f 0) h)
  · intro a ha
    have ham : a ∈ S := Multiset.mem_toFinset.mpr ((Polynomial.mem_roots A.charpoly_monic.ne_zero).mpr ha)
    by_cases haz : a=0
    · exact ⟨0,haz.symm⟩
    · let j : (S.erase 0) := ⟨a,Finset.mem_erase.mpr ⟨haz,ham⟩⟩
      exact ⟨(e.symm j).succ,by simp [eigval,μ,j]⟩

def obs {R : Type*} [CommRing R] (A : Matrix (Fin (n+1)) (Fin (n+1)) R)
    (f : Fin (n+1) → R) : Matrix (Fin (n+1)) (Fin (n+1)) R :=
  fun i j => (f ᵥ* A ^ i.val) j

def reducedObs {R : Type*} [CommRing R] (A : Matrix (Fin (n+1)) (Fin (n+1)) R)
    (f : Fin (n+1) → R) : Matrix (Fin n) (Fin n) R :=
  fun i j => (f ᵥ* A ^ i.val) j.succ

theorem eig_pow (A : Matrix (Fin (n+1)) (Fin (n+1)) K) (eigval : K) (v : Fin (n+1) → K)
    (h : A.mulVec v = eigval • v) (k : ℕ) :
    (A ^ k).mulVec v = eigval ^ k • v := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ,← Matrix.mulVec_mulVec,h,Matrix.mulVec_smul,ih,smul_smul,pow_succ,mul_comm]

theorem obs_mul_U {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (F : Frame A)
    (f : Fin (n+1) → K) :
    obs A f * F.U = (Matrix.vandermonde F.eigval)ᵀ *
      Matrix.diagonal (fun j => dotProduct f (F.v j)) := by
  apply Matrix.ext
  intro i j
  change dotProduct (f ᵥ* A ^ i.val) (F.v j) = _
  rw [← Matrix.dotProduct_mulVec,eig_pow A (F.eigval j) (F.v j) (F.eig j),dotProduct_smul,
    Matrix.mul_diagonal,Matrix.transpose_apply,Matrix.vandermonde_apply]
  rfl

theorem obs_det_iff_frame {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (F : Frame A)
    (f : Fin (n+1) → K) :
    (obs A f).det ≠ 0 ↔ ∀ j, dotProduct f (F.v j) ≠ 0 := by
  have h := congrArg Matrix.det (obs_mul_U F f)
  rw [Matrix.det_mul,Matrix.det_mul,Matrix.det_transpose,Matrix.det_diagonal] at h
  have hd := Matrix.det_vandermonde_ne_zero_iff.mpr F.inj
  have hu := F.det_ne
  constructor
  · intro hobs j hz
    have hp : (∏ i, dotProduct f (F.v i)) = 0 := Finset.prod_eq_zero (Finset.mem_univ j) hz
    rw [hp,mul_zero] at h
    exact (mul_ne_zero hobs hu) h
  · intro hf hobs
    rw [hobs,zero_mul] at h
    exact (mul_ne_zero hd (Finset.prod_ne_zero_iff.mpr (fun i _ => hf i))) h.symm


def Frame.reducedU {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (F : Frame A) :
    Matrix (Fin n) (Fin n) K := fun i j => F.v j.succ i.succ - F.v j.succ 0

theorem Frame.reduced_det_ne {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (F : Frame A) :
    F.reducedU.det ≠ 0 := by
  intro hzero
  obtain ⟨y,hy,hy0⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hzero
  let c := -(∑ j : Fin n, F.v j.succ 0 * y j)
  let x : Fin (n+1) → K := Fin.cons c y
  have hx : x ≠ 0 := by
    intro h
    apply hy
    funext i
    exact congrArg (fun f : Fin (n+1) → K => f i.succ) h
  have hu : F.U.mulVec x = 0 := by
    funext i
    have he : F.U.mulVec x i = c + ∑ j : Fin n, F.v j.succ i * y j := by
      simp [Matrix.mulVec,dotProduct,Fin.sum_univ_succ,Frame.U,x,F.onesVector]
    rw [he]
    rcases Fin.eq_zero_or_eq_succ i with rfl|⟨j,rfl⟩
    · simp [c]
    · have hz := congrArg (fun f : Fin n → K => f j) hy0
      change ∑ k : Fin n, (F.v k.succ j.succ - F.v k.succ 0) * y k = 0 at hz
      simp only [sub_mul,Finset.sum_sub_distrib] at hz
      change c + ∑ k : Fin n, F.v k.succ j.succ * y k = 0
      dsimp [c]
      linear_combination hz
  exact F.det_ne (Matrix.exists_mulVec_eq_zero_iff.mp ⟨x,hx,hu⟩)

theorem reducedObs_mul_U {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (F : Frame A)
    (f : Fin (n+1) → K) (hf : dotProduct f (fun _ => 1) = 0) :
    reducedObs A f * F.reducedU =
      (Matrix.vandermonde (fun j : Fin n => F.eigval j.succ))ᵀ *
      Matrix.diagonal (fun j => dotProduct f (F.v j.succ)) := by
  apply Matrix.ext
  intro i j
  let r := f ᵥ* A ^ i.val
  have hrow : dotProduct r (fun _ => 1) = 0 := by
    have ho : A.mulVec (fun _ => 1) = (0:K) • (fun _ : Fin (n+1) => (1:K)) := by
      simpa [F.onesVector,F.zeroValue] using F.eig 0
    change dotProduct (f ᵥ* A ^ i.val) (fun _ => 1) = 0
    rw [← Matrix.dotProduct_mulVec,eig_pow _ 0 _ ho,dotProduct_smul,hf,smul_zero]
  have hsum : ∑ k : Fin n, r k.succ = -r 0 := by
    simp only [dotProduct,mul_one,Fin.sum_univ_succ] at hrow
    linear_combination hrow
  have hcomp :
      ∑ k : Fin n, r k.succ * (F.v j.succ k.succ - F.v j.succ 0) =
      dotProduct r (F.v j.succ) := by
    simp only [mul_sub,Finset.sum_sub_distrib,← Finset.sum_mul,hsum,dotProduct,Fin.sum_univ_succ]
    ring
  change (∑ k : Fin n, r k.succ * (F.v j.succ k.succ - F.v j.succ 0)) = _
  rw [hcomp]
  change dotProduct (f ᵥ* A ^ i.val) (F.v j.succ) = _
  rw [← Matrix.dotProduct_mulVec,eig_pow _ _ _ (F.eig j.succ),dotProduct_smul,
    Matrix.mul_diagonal,Matrix.transpose_apply,Matrix.vandermonde_apply]
  rfl

theorem reducedObs_det_iff_frame {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (F : Frame A)
    (f : Fin (n+1) → K) (hf : dotProduct f (fun _ => 1) = 0) :
    (reducedObs A f).det ≠ 0 ↔ ∀ j : Fin n, dotProduct f (F.v j.succ) ≠ 0 := by
  have h := congrArg Matrix.det (reducedObs_mul_U F f hf)
  rw [Matrix.det_mul,Matrix.det_mul,Matrix.det_transpose,Matrix.det_diagonal] at h
  have hd : (Matrix.vandermonde (fun j : Fin n => F.eigval j.succ)).det ≠ 0 :=
    Matrix.det_vandermonde_ne_zero_iff.mpr (fun i j h => Fin.succ_injective _ (F.inj h))
  have hu := F.reduced_det_ne
  constructor
  · intro hobs j hz
    have hp : (∏ i : Fin n, dotProduct f (F.v i.succ)) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ j) hz
    rw [hp,mul_zero] at h
    exact (mul_ne_zero hobs hu) h
  · intro hf hobs
    rw [hobs,zero_mul] at h
    exact (mul_ne_zero hd (Finset.prod_ne_zero_iff.mpr (fun i _ => hf i))) h.symm


def coord {R : Type*} [CommRing R] (i : Fin (n+1)) : Fin (n+1) → R :=
  fun j => if j=i then 1 else 0

def diff {R : Type*} [CommRing R] (i j : Fin (n+1)) : Fin (n+1) → R :=
  fun k => coord (R:=R) i k - coord (R:=R) j k

theorem dot_coord {R : Type*} [CommRing R] (i : Fin (n+1)) (x : Fin (n+1) → R) :
    dotProduct (coord i) x = x i := by
  simp [dotProduct,coord]

theorem dot_diff {R : Type*} [CommRing R] (i j : Fin (n+1)) (x : Fin (n+1) → R) :
    dotProduct (diff i j) x = x i - x j := by
  change dotProduct (coord i - coord j) x = _
  rw [sub_dotProduct,dot_coord,dot_coord]

theorem Frame.nonzero_succ {A : Matrix (Fin (n+1)) (Fin (n+1)) K} (F : Frame A) (i : Fin n) :
    F.eigval i.succ ≠ 0 := by
  intro h
  have h0 := F.inj (h.trans F.zeroValue.symm)
  exact Fin.succ_ne_zero i h0

theorem Frame.eigenvector_multiple {A : Matrix (Fin (n+1)) (Fin (n+1)) K}
    (F : Frame A) (hsep : A.charpoly.Separable) (z : K) (x : Fin (n+1) → K)
    (hx : x ≠ 0) (he : A.mulVec x = z • x) :
    ∃ (j : Fin (n+1)) (c : K), F.eigval j = z ∧ c ≠ 0 ∧ x = c • F.v j := by
  let T : Module.End K (Fin (n+1) → K) := A.toLin'
  have hTc : T.charpoly = A.charpoly := Matrix.charpoly_toLin' _
  have hx' : T.HasEigenvector z x :=
    ⟨Module.End.mem_eigenspace_iff.mpr he,hx⟩
  have hz : A.charpoly.IsRoot z := by
    rw [← hTc]
    exact (Module.End.hasEigenvalue_iff_isRoot_charpoly T z).mp
      (Module.End.hasEigenvalue_of_hasEigenvector hx')
  obtain ⟨j,hj⟩ := F.exhaustive z hz
  have htsep : T.charpoly.Separable := hTc.symm ▸ hsep
  obtain ⟨c,hc⟩ := eigenspace_proportional T htsep z (F.v j) x (F.nonzero j)
    (by rw [←hj]; exact F.eig j) he
  exact ⟨j,c,hj,fun h => hx (by simpa [h] using hc),hc⟩

def testsNonzero (A : Matrix (Fin (n+1)) (Fin (n+1)) K) : Prop :=
  (∀ i, (obs A (coord i)).det ≠ 0) ∧
    (∀ i j, i<j → (reducedObs A (diff i j)).det ≠ 0)

theorem tests_iff_separating [IsAlgClosed K]
    (A : Matrix (Fin (n+1)) (Fin (n+1)) K) (hsep : A.charpoly.Separable)
    (hones : A.mulVec (fun _ => 1) = 0) :
    testsNonzero A ↔ Separating A := by
  classical
  let F := Classical.choice (frame_exists A hsep hones)
  constructor
  · intro h
    obtain ⟨hcoord,hpair⟩ := h
    refine ⟨hsep,?_,?_⟩
    · intro z x hx he i
      obtain ⟨j,c,hj,hc,hx'⟩ := F.eigenvector_multiple hsep z x hx he
      have hd := (obs_det_iff_frame F (coord i)).mp (hcoord i) j
      rw [dot_coord] at hd
      rw [hx']
      exact mul_ne_zero hc hd
    · intro z x hz hx he i k hik
      obtain ⟨j,c,hj,hc,hx'⟩ := F.eigenvector_multiple hsep z x hx he
      have hj0 : j ≠ 0 := by
        intro h
        subst j
        exact hz (hj.symm.trans F.zeroValue)
      obtain ⟨j,hj'⟩ := Fin.eq_succ_of_ne_zero hj0
      subst hj'
      have htest : ∀ a b : Fin (n+1), a<b → x a ≠ x b := by
        intro a b hab
        have hc' := (reducedObs_det_iff_frame F (diff a b)
          (by rw [dot_diff,sub_self])).mp (hpair a b hab) j
        rw [dot_diff] at hc'
        rw [hx']
        change c * F.v j.succ a ≠ c * F.v j.succ b
        exact fun h => hc' (sub_eq_zero.mpr (mul_left_cancel₀ hc h))
      rcases lt_trichotomy i k with hlt|heq|hgt
      · exact (htest i k hlt hik).elim
      · exact heq
      · exact (htest k i hgt hik.symm).elim
  · intro h
    refine ⟨?_,?_⟩
    · intro i
      apply (obs_det_iff_frame F (coord i)).mpr
      intro j
      rw [dot_coord]
      exact h.2.1 (F.eigval j) (F.v j) (F.nonzero j) (F.eig j) i
    · intro i j hij
      apply (reducedObs_det_iff_frame F (diff i j) (by rw [dot_diff,sub_self])).mpr
      intro a
      rw [dot_diff,sub_ne_zero]
      exact fun he => (ne_of_lt hij)
        (h.2.2 (F.eigval a.succ) (F.v a.succ) (F.nonzero_succ a)
          (F.nonzero _) (F.eig _) he)

def sepDisc {R : Type*} [CommRing R] (A : Matrix (Fin (n+1)) (Fin (n+1)) R) : R :=
  Polynomial.resultant A.charpoly A.charpoly.derivative (n+1) n

theorem sepDisc_ne_iff [CharZero K] (A : Matrix (Fin (n+1)) (Fin (n+1)) K) :
    sepDisc A ≠ 0 ↔ A.charpoly.Separable := by
  let p := A.charpoly
  have hd : p.natDegree = n+1 := by simp [p]
  have hm : p.Monic := A.charpoly_monic
  have hder : p.derivative.natDegree = n := by
    apply le_antisymm
    · exact (Polynomial.natDegree_derivative_le p).trans (by rw [hd]; simp)
    · apply Polynomial.le_natDegree_of_ne_zero
      rw [Polynomial.coeff_derivative,← hd,hm.coeff_natDegree,one_mul]
      exact_mod_cast Nat.succ_ne_zero n
  change p.resultant p.derivative (n+1) n ≠ 0 ↔ p.Separable
  rw [← hd,← hder,← isUnit_iff_ne_zero,
    Polynomial.isUnit_resultant_iff_isCoprime hm,Polynomial.separable_def]

def certificate {R : Type*} [CommRing R] (A : Matrix (Fin (n+1)) (Fin (n+1)) R) : R :=
  sepDisc A * (∏ i : Fin (n+1), (obs A (coord i)).det) *
    ∏ ij ∈ (Finset.univ : Finset (Fin (n+1) × Fin (n+1))).filter (fun ij => ij.1 < ij.2),
      (reducedObs A (diff ij.1 ij.2)).det

theorem certificate_iff [CharZero K] [IsAlgClosed K]
    (A : Matrix (Fin (n+1)) (Fin (n+1)) K) (hones : A.mulVec (fun _ => 1) = 0) :
    certificate A ≠ 0 ↔ Separating A := by
  rw [certificate,mul_ne_zero_iff,mul_ne_zero_iff,Finset.prod_ne_zero_iff,Finset.prod_ne_zero_iff,
    sepDisc_ne_iff]
  constructor
  · rintro ⟨⟨hs,hc⟩,hp⟩
    apply (tests_iff_separating A hs hones).mp
    refine ⟨fun i => hc i (Finset.mem_univ i),?_⟩
    intro i j hij
    exact hp (i,j) (by simp [hij])
  · intro hs
    obtain ⟨hc,hp⟩ := (tests_iff_separating A hs.1 hones).mpr hs
    refine ⟨⟨hs.1,fun i _ => hc i⟩,?_⟩
    rintro ⟨i,j⟩ hij
    exact hp i j (Finset.mem_filter.mp hij).2


section Maps
variable {R C : Type*} [CommRing R] [CommRing C]
variable (φ : R →+* C)

theorem map_obs (A : Matrix (Fin (n+1)) (Fin (n+1)) R) (f : Fin (n+1) → R) :
    (obs A f).map φ = obs (A.map φ) (fun i => φ (f i)) := by
  ext i j
  simp [obs,Matrix.vecMul,dotProduct,map_sum,map_mul]
  apply Finset.sum_congr rfl
  intro k _
  congr 1
  exact congrArg (fun B : Matrix (Fin (n+1)) (Fin (n+1)) C => B k _) (Matrix.map_pow A φ i.val)

theorem map_reducedObs (A : Matrix (Fin (n+1)) (Fin (n+1)) R) (f : Fin (n+1) → R) :
    (reducedObs A f).map φ = reducedObs (A.map φ) (fun i => φ (f i)) := by
  ext i j
  simp [reducedObs,Matrix.vecMul,dotProduct,map_sum,map_mul]
  apply Finset.sum_congr rfl
  intro k _
  congr 1
  exact congrArg (fun B : Matrix (Fin (n+1)) (Fin (n+1)) C => B k _) (Matrix.map_pow A φ i.val)

theorem map_coord (i : Fin (n+1)) : (fun j => φ (coord (R:=R) i j)) = coord i := by
  funext j
  by_cases h : j=i <;> simp [coord,h]

theorem map_diff (i j : Fin (n+1)) :
    (fun k => φ (diff (R:=R) i j k)) = diff i j := by
  funext k
  by_cases hi : k=i <;> by_cases hj : k=j <;> simp [diff,coord,hi,hj]

theorem map_sepDisc (A : Matrix (Fin (n+1)) (Fin (n+1)) R) :
    φ (sepDisc A) = sepDisc (A.map φ) := by
  rw [sepDisc,sepDisc,Matrix.charpoly_map,Polynomial.derivative_map,
    Polynomial.resultant_map_map]

theorem map_certificate (A : Matrix (Fin (n+1)) (Fin (n+1)) R) :
    φ (certificate A) = certificate (A.map φ) := by
  simp only [certificate,map_mul,map_prod,map_sepDisc]
  congr 1
  · congr 1
    apply Finset.prod_congr rfl
    intro i _
    rw [RingHom.map_det]
    change ((obs A (coord i)).map φ).det = _
    rw [map_obs,map_coord]
  · apply Finset.prod_congr rfl
    intro ij _
    rw [RingHom.map_det]
    change ((reducedObs A (diff ij.1 ij.2)).map φ).det = _
    rw [map_reducedObs,map_diff]
end Maps

section PolynomialCertificate
variable {E : Type*} [Fintype E] [DecidableEq E]

theorem laplacian_rows_zero {R : Type*} [CommRing R] (s t : E → Fin (n+1)) (w : E → R) :
    (DirectedCycleCoeff.L s t w).mulVec (fun _ => 1) = 0 := by
  funext i
  simp only [Matrix.mulVec,dotProduct,mul_one,Pi.zero_apply,laplacian_entry]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro e _
  rw [← Finset.mul_sum]
  simp [indicator,Finset.sum_sub_distrib]

def certificatePoly (s t : E → Fin (n+1)) : MvPolynomial E ℤ :=
  certificate (DirectedCycleCoeff.L s t MvPolynomial.X)

theorem eval_certificatePoly {R : Type*} [CommRing R] (s t : E → Fin (n+1)) (w : E → R) :
    MvPolynomial.eval₂Hom (Int.castRingHom R) w (certificatePoly s t) =
      certificate (DirectedCycleCoeff.L s t w) := by
  rw [certificatePoly,map_certificate,map_laplacian]
  simp

theorem eval_certificatePoly_iff [CharZero K] [IsAlgClosed K]
    (s t : E → Fin (n+1)) (w : E → K) :
    MvPolynomial.eval₂Hom (Int.castRingHom K) w (certificatePoly s t) ≠ 0 ↔
      Separating (DirectedCycleCoeff.L s t w) := by
  rw [eval_certificatePoly,certificate_iff _ (laplacian_rows_zero s t w)]


theorem certificatePoly_ne_zero_iff_strong [Nonempty E]
    (s t : E → Fin (n+1)) (hloop : ∀ e, s e ≠ t e) :
    certificatePoly s t ≠ 0 ↔ strong s t := by
  let F := WF E ℚ
  let H := AlgebraicClosure F
  let φ₁ : MvPolynomial E ℤ →+* MvPolynomial E ℚ := MvPolynomial.map (Int.castRingHom ℚ)
  let φ₂ : MvPolynomial E ℚ →+* F := algebraMap _ _
  let φ₃ : F →+* H := algebraMap _ _
  let φ := φ₃.comp (φ₂.comp φ₁)
  have hφ : Function.Injective φ :=
    (RingHom.injective φ₃).comp ((IsFractionRing.injective (MvPolynomial E ℚ) F).comp
      (MvPolynomial.map_injective _ (Int.cast_injective (α:=ℚ))))
  have hmat : (DirectedCycleCoeff.L s t (MvPolynomial.X (R:=ℤ))).map φ =
      (genericA (K:=ℚ) s t).map φ₃ := by
    rw [map_laplacian]
    simp [φ,φ₁,φ₂,φ₃,genericA,symL,map_laplacian,F]
  have hcert : φ (certificatePoly s t) = certificate ((genericA (K:=ℚ) s t).map φ₃) := by
    rw [certificatePoly,map_certificate,hmat]
  have hon : ((genericA (K:=ℚ) s t).map φ₃).mulVec (fun _ => 1) = 0 :=
    generic_rows_zero (K:=ℚ) (H:=H) s t
  rw [← hφ.ne_iff, map_zero, hcert, certificate_iff _ hon]
  exact generic_separating_iff_strong (K:=ℚ) s t hloop

theorem eval_certificatePoly_iff_extension {R H : Type*} [Field R] [Field H]
    [CharZero H] [IsAlgClosed H] (φ : R →+* H)
    (s t : E → Fin (n+1)) (w : E → R) :
    MvPolynomial.eval₂Hom (Int.castRingHom R) w (certificatePoly s t) ≠ 0 ↔
      Separating (DirectedCycleCoeff.L s t (fun e => φ (w e))) := by
  rw [eval_certificatePoly,← φ.injective.ne_iff,map_zero,map_certificate,map_laplacian]
  exact certificate_iff _ (laplacian_rows_zero s t _)

end PolynomialCertificate

end DirectedCertificate

#print axioms DirectedCertificate.Frame.det_ne
#print axioms DirectedCertificate.frame_exists
#print axioms DirectedCertificate.eig_pow
#print axioms DirectedCertificate.obs_mul_U
#print axioms DirectedCertificate.obs_det_iff_frame
#print axioms DirectedCertificate.Frame.reduced_det_ne
#print axioms DirectedCertificate.reducedObs_mul_U
#print axioms DirectedCertificate.reducedObs_det_iff_frame
#print axioms DirectedCertificate.dot_coord
#print axioms DirectedCertificate.dot_diff
#print axioms DirectedCertificate.Frame.nonzero_succ
#print axioms DirectedCertificate.Frame.eigenvector_multiple
#print axioms DirectedCertificate.tests_iff_separating
#print axioms DirectedCertificate.sepDisc_ne_iff
#print axioms DirectedCertificate.certificate_iff
#print axioms DirectedCertificate.map_obs
#print axioms DirectedCertificate.map_reducedObs
#print axioms DirectedCertificate.map_coord
#print axioms DirectedCertificate.map_diff
#print axioms DirectedCertificate.map_sepDisc
#print axioms DirectedCertificate.map_certificate
#print axioms DirectedCertificate.laplacian_rows_zero
#print axioms DirectedCertificate.eval_certificatePoly
#print axioms DirectedCertificate.eval_certificatePoly_iff
#print axioms DirectedCertificate.certificatePoly_ne_zero_iff_strong
#print axioms DirectedCertificate.eval_certificatePoly_iff_extension
