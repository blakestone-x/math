import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
open scoped BigOperators
open Polynomial
namespace AlbaCyclotomic
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false

def momentExp {L n : ℕ} (row col : Fin n→Fin L) : Fin L→ℤ :=
  fun i => ∑ j : Fin n,((if row j=i then 1 else 0)-(if col j=i then 1 else 0))

def rootSum {L : ℕ} (ζ : ℂ) (a : Fin L→ℤ) : ℂ :=
  ∑ i : Fin L,(a i:ℂ)*ζ^i.val

def resonancePoly {L : ℕ} (a : Fin L→ℤ) : ℤ[X] :=
  ∑ i : Fin L,monomial i.val (a i)

theorem poly_eval {L : ℕ} (ζ : ℂ) (a : Fin L→ℤ) :
    aeval ζ (resonancePoly a)=rootSum ζ a := by
  simp [resonancePoly,rootSum]

theorem resonance_iff_cyclotomic {L : ℕ} (hL : 0<L) {ζ : ℂ} (hζ : IsPrimitiveRoot ζ L)
    (a : Fin L→ℤ) : rootSum ζ a=0 ↔ cyclotomic L ℤ ∣ resonancePoly a := by
  rw [← poly_eval,cyclotomic_eq_minpoly hζ hL]
  exact minpoly.isIntegrallyClosed_dvd_iff (hζ.isIntegral hL) (resonancePoly a)

theorem exponent_sum_zero {L n : ℕ} (row col : Fin n→Fin L) :
    ∑ i : Fin L,momentExp row col i=0 := by
  unfold momentExp
  rw [Finset.sum_comm]
  simp [Finset.sum_sub_distrib]

theorem rootSum_exp {L n : ℕ} (ζ : ℂ) (row col : Fin n→Fin L) :
    rootSum ζ (momentExp row col)=∑ j : Fin n,(ζ^(row j).val-ζ^(col j).val) := by
  unfold rootSum momentExp
  push_cast
  simp_rw [Finset.sum_mul,sub_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  simp [Finset.sum_sub_distrib,ite_mul]

theorem prime_balanced {L : ℕ} (hp : Nat.Prime L) {ζ : ℂ} (hζ : IsPrimitiveRoot ζ L)
    (a : Fin L→ℤ) (hs : ∑ i,a i=0) (hz : rootSum ζ a=0) :
    ∀ i,a i=0 := by
  have hsame := (hζ.sum_eq_zero_iff_forall_eq_int hp a).mp hz
  intro i
  have hsum : ∑ j : Fin L,a j=(L:ℤ)*a i := by
    simp_rw [hsame _ i]
    simp
  rw [hs] at hsum
  exact (mul_eq_zero.mp hsum.symm).resolve_left (by exact_mod_cast hp.ne_zero)

def compositeRow (p d : ℕ) (hd : 2≤d) (i : Fin p) : Fin (p*d) :=
  ⟨i.val*d,Nat.mul_lt_mul_of_pos_right i.isLt (by omega)⟩

def compositeCol (p d : ℕ) (hd : 2≤d) (i : Fin p) : Fin (p*d) :=
  ⟨i.val*d+1,by
    have hh : (i.val+1)*d≤p*d := Nat.mul_le_mul_right d i.isLt
    rw [Nat.add_mul,one_mul] at hh
    omega⟩

theorem compositeRow_inj (p d : ℕ) (hd : 2≤d) : Function.Injective (compositeRow p d hd) := by
  intro i j h
  apply Fin.ext
  exact Nat.eq_of_mul_eq_mul_right (by omega : 0<d) (congrArg Fin.val h)

theorem compositeCol_inj (p d : ℕ) (hd : 2≤d) : Function.Injective (compositeCol p d hd) := by
  intro i j h
  apply Fin.ext
  have hh := congrArg Fin.val h
  change i.val*d+1=j.val*d+1 at hh
  exact Nat.eq_of_mul_eq_mul_right (by omega : 0<d) (by omega)

theorem composite_disjoint (p d : ℕ) (hd : 2≤d) (i j : Fin p) :
    compositeRow p d hd i≠compositeCol p d hd j := by
  intro he
  have hh := congrArg (fun i : Fin (p*d) => i.val%d) he
  change (i.val*d)%d=(j.val*d+1)%d at hh
  rw [Nat.add_mod] at hh
  simp [Nat.mod_eq_of_lt (show 1<d by omega)] at hh

theorem composite_root_sum {p d : ℕ} (hp : 2≤p) (hd : 2≤d)
    {ζ : ℂ} (hζ : IsPrimitiveRoot ζ (p*d)) :
    (∑ i : Fin p,ζ^(compositeRow p d hd i).val)=0 ∧
    (∑ i : Fin p,ζ^(compositeCol p d hd i).val)=0 := by
  have hd0 : d≠0 := by omega
  have hpr := hζ.pow_of_dvd hd0 (dvd_mul_left d p)
  rw [Nat.mul_div_cancel p (by omega : 0<d)] at hpr
  have hne : ζ^d≠1 := hpr.ne_one (by omega)
  have hsum : ∑ i : Fin p,(ζ^d)^i.val=0 := by
    rw [Fin.sum_univ_eq_sum_range (fun i : ℕ => (ζ^d)^i)]
    have hh := geom_sum_mul (ζ^d) p
    rw [hpr.pow_eq_one,sub_self] at hh
    exact (mul_eq_zero.mp hh).resolve_right (sub_ne_zero.mpr hne)
  have hr : (∑ i : Fin p,ζ^(compositeRow p d hd i).val)=0 := by
    have he : ∀ i : Fin p,ζ^(compositeRow p d hd i).val=(ζ^d)^i.val := by
      intro i
      change ζ^(i.val*d)=_
      rw [Nat.mul_comm,pow_mul]
    simpa only [he] using hsum
  refine ⟨hr,?_⟩
  have he : ∀ i : Fin p,ζ^(compositeCol p d hd i).val=ζ^(compositeRow p d hd i).val*ζ := by
    intro i
    change ζ^(i.val*d+1)=ζ^(i.val*d)*ζ
    rw [pow_succ]
  simp_rw [he,← Finset.sum_mul,hr,zero_mul]

theorem composite_unbalanced {p d : ℕ} (hp : 2≤p) (hd : 2≤d)
    {ζ : ℂ} (hζ : IsPrimitiveRoot ζ (p*d)) :
    (∑ i,momentExp (compositeRow p d hd) (compositeCol p d hd) i)=0 ∧
    rootSum ζ (momentExp (compositeRow p d hd) (compositeCol p d hd))=0 ∧
    ∃ i,momentExp (compositeRow p d hd) (compositeCol p d hd) i≠0 := by
  refine ⟨exponent_sum_zero _ _,?_,?_⟩
  · rw [rootSum_exp,Finset.sum_sub_distrib,(composite_root_sum hp hd hζ).1,
      (composite_root_sum hp hd hζ).2,sub_self]
  · let i : Fin p := ⟨0,by omega⟩
    refine ⟨compositeRow p d hd i,?_⟩
    unfold momentExp
    have he : ∀ j : Fin p,compositeCol p d hd j≠compositeRow p d hd i :=
      fun j => (composite_disjoint p d hd i j).symm
    simp [he,(compositeRow_inj p d hd).eq_iff]

theorem balanced_iff_prime {L : ℕ} (hL : 2≤L) {ζ : ℂ} (hζ : IsPrimitiveRoot ζ L) :
    (∀ a : Fin L→ℤ,(∑ i,a i)=0 → rootSum ζ a=0→∀ i,a i=0) ↔ Nat.Prime L := by
  constructor
  · intro hh
    by_contra hnp
    obtain ⟨p,d,hp,hd,hpd⟩ := (Nat.not_prime_iff_exists_mul_eq hL).mp hnp
    subst L
    have hp' : 2≤p := by
      by_contra! h
      interval_cases p <;> simp at hd
    have hd' : 2≤d := by
      by_contra! h
      interval_cases d <;> simp at hp
    obtain ⟨he,hr,i,hi⟩ := composite_unbalanced hp' hd' hζ
    exact hi (hh _ he hr i)
  · exact fun hp a hs hz => prime_balanced hp hζ a hs hz

def phaseArg (z w : ℂ) : ℂ := z*w+(starRingEnd ℂ) (z*w)

def phase {L : ℕ} (ζ w : ℂ) (i : Fin L) : ℂ :=
    Complex.exp (-Complex.I*phaseArg (ζ^i.val) w)

theorem phase_conj {L : ℕ} (ζ w : ℂ) (i : Fin L) :
    (starRingEnd ℂ) (phase ζ w i)=Complex.exp (Complex.I*phaseArg (ζ^i.val) w) := by
  unfold phase phaseArg
  rw [← Complex.exp_conj]
  congr 1
  simp
  ring

theorem phase_pair {L : ℕ} (ζ w : ℂ) (i j : Fin L) :
    phase ζ w i*(starRingEnd ℂ) (phase ζ w j)=
      Complex.exp (-Complex.I*phaseArg (ζ^i.val-ζ^j.val) w) := by
  rw [phase_conj,phase,← Complex.exp_add]
  congr 1
  simp [phaseArg,sub_mul,map_sub]
  ring

theorem phaseArg_sum {n : ℕ} (z : Fin n→ℂ) (w : ℂ) :
    (∑ j,phaseArg (z j) w)=phaseArg (∑ j,z j) w := by
  simp [phaseArg,Finset.sum_mul,Finset.sum_add_distrib]

def evolve {L : ℕ} (ζ w : ℂ) (G : Fin L→Fin L→ℂ) (i j : Fin L) : ℂ :=
    phase ζ w i*G i j*(starRingEnd ℂ) (phase ζ w j)

theorem exact_pathwise_moment {L n : ℕ} (ζ w : ℂ) (G : Fin L→Fin L→ℂ)
    (row col : Fin n→Fin L) :
    (∏ j,evolve ζ w G (row j) (col j)) =
      (∏ j,G (row j) (col j))*Complex.exp (-Complex.I*phaseArg (rootSum ζ (momentExp row col)) w) := by
  have he : ∀ j : Fin n,evolve ζ w G (row j) (col j) =
      G (row j) (col j)*Complex.exp (-Complex.I*phaseArg (ζ^(row j).val-ζ^(col j).val) w) := by
    intro j
    unfold evolve
    rw [mul_comm (phase ζ w (row j)),mul_assoc,phase_pair]
  simp_rw [he,Finset.prod_mul_distrib,← Complex.exp_sum,← Finset.mul_sum,phaseArg_sum,rootSum_exp]

theorem surviving_phase_iff (S : ℂ) :
    (∀ w : ℂ,Complex.exp (-Complex.I*phaseArg S w)=1) ↔ S=0 := by
  constructor
  · intro h
    by_contra hn
    let w : ℂ := (Real.pi:ℂ)/(2*S)
    have he : S*w=(Real.pi:ℂ)/2 := by
      unfold w
      field_simp
    have harg : phaseArg S w=(Real.pi:ℂ) := by
      unfold phaseArg
      rw [he]
      rw [map_div₀,Complex.conj_ofReal,map_ofNat]
      ring
    have hh := h w
    rw [harg,show -Complex.I*(Real.pi:ℂ) = -((Real.pi:ℂ)*Complex.I) by ring,
      Complex.exp_neg,Complex.exp_pi_mul_I] at hh
    norm_num at hh
  · intro h w
    simp [h,phaseArg]

theorem all_pathwise_moments_prime_iff {L : ℕ} (hL : 2≤L)
    {ζ : ℂ} (hζ : IsPrimitiveRoot ζ L) :
    (∀ (n : ℕ) (row col : Fin n→Fin L),
      (∀ w : ℂ, (∏ j,evolve ζ w (fun _ _ => (1:ℂ)) (row j) (col j))=1) →
      ∀ i,momentExp row col i=0) ↔ Nat.Prime L := by
  constructor
  · intro hp
    by_contra hnp
    obtain ⟨p,d,hp',hd',hpd⟩ := (Nat.not_prime_iff_exists_mul_eq hL).mp hnp
    subst L
    have hp2 : 2≤p := by by_contra! h; interval_cases p <;> simp at hd'
    have hd2 : 2≤d := by by_contra! h; interval_cases d <;> simp at hp'
    obtain ⟨_,hzero,i,hi⟩ := composite_unbalanced hp2 hd2 hζ
    apply hi
    apply hp p (compositeRow p d hd2) (compositeCol p d hd2)
    intro w
    rw [exact_pathwise_moment,hzero]
    simp [phaseArg]
  · intro hp n row col he
    apply prime_balanced hp hζ _ (exponent_sum_zero row col)
    apply (surviving_phase_iff _).mp
    intro w
    have hh := he w
    rw [exact_pathwise_moment] at hh
    simpa using hh

/-- Every composite factorization furnishes a nonzero unbalanced exponent
and a pathwise constant moment for the actual localized rank-one matrix
with every entry 1/L. -/
theorem composite_rank_one_stationary {p d : ℕ} (hp : 2≤p) (hd : 2≤d)
    {ζ : ℂ} (hζ : IsPrimitiveRoot ζ (p*d)) :
    (∃ i,momentExp (compositeRow p d hd) (compositeCol p d hd) i≠0) ∧
    ∀ w : ℂ,(∏ j,evolve ζ w (fun _ _ => (1:ℂ)/(p*d:ℕ))
        (compositeRow p d hd j) (compositeCol p d hd j)) =
      ((1:ℂ)/(p*d:ℕ))^p := by
  obtain ⟨_,hz,hi⟩ := composite_unbalanced hp hd hζ
  refine ⟨hi,fun w => ?_⟩
  rw [exact_pathwise_moment,hz]
  simp [phaseArg]

end
end AlbaCyclotomic


#print axioms AlbaCyclotomic.poly_eval
#print axioms AlbaCyclotomic.resonance_iff_cyclotomic
#print axioms AlbaCyclotomic.exponent_sum_zero
#print axioms AlbaCyclotomic.rootSum_exp
#print axioms AlbaCyclotomic.prime_balanced
#print axioms AlbaCyclotomic.compositeRow_inj
#print axioms AlbaCyclotomic.compositeCol_inj
#print axioms AlbaCyclotomic.composite_disjoint
#print axioms AlbaCyclotomic.composite_root_sum
#print axioms AlbaCyclotomic.composite_unbalanced
#print axioms AlbaCyclotomic.balanced_iff_prime
#print axioms AlbaCyclotomic.phase_conj
#print axioms AlbaCyclotomic.phase_pair
#print axioms AlbaCyclotomic.phaseArg_sum
#print axioms AlbaCyclotomic.exact_pathwise_moment
#print axioms AlbaCyclotomic.surviving_phase_iff
#print axioms AlbaCyclotomic.all_pathwise_moments_prime_iff
#print axioms AlbaCyclotomic.composite_rank_one_stationary
