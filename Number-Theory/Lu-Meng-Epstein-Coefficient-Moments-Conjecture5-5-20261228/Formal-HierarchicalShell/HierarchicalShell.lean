import Mathlib.Data.Int.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
namespace HierarchicalShell
open scoped BigOperators

theorem small_multiple (m k v : ℤ) (hm : 0<m) (hv : -m<v ∧ v<m)
    (he : v=m*k) : v=0 := by
  by_cases hk : k=0
  · simp [hk] at he
    exact he
  · rcases lt_or_gt_of_ne hk with hh|hh
    · have h1 : k≤ -1 := by omega
      have := mul_le_mul_of_nonneg_left h1 hm.le
      nlinarith
    · have h1 : 1≤k := by omega
      have := mul_le_mul_of_nonneg_left h1 hm.le
      nlinarith

def packed (m : ℤ) (D : ℕ) (f : Fin D → ℤ) (A : ℤ) : ℤ :=
  m^D*A + ∑ j, m^j.val * f j

theorem packed_succ (m : ℤ) (D : ℕ) (f : Fin (D+1) → ℤ) (A : ℤ) :
    packed m (D+1) f A = f 0 + m*packed m D (fun j => f j.succ) A := by
  rw [packed,packed,Fin.sum_univ_succ]
  simp only [Fin.val_zero,pow_zero,one_mul,Fin.val_succ,pow_succ]
  rw [mul_add,Finset.mul_sum]
  have he : (∑ j : Fin D, m ^ j.val * m * f j.succ) =
      ∑ j : Fin D, m*(m^j.val*f j.succ) := by
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he]
  ring

theorem all_digits (m : ℤ) (hm : 0<m) (D : ℕ) (f g : Fin D → ℤ) (A B : ℤ)
    (hsmall : ∀ j, |f j-g j|<m) (he : packed m D f A = packed m D g B) :
    f=g ∧ A=B := by
  induction D with
  | zero =>
    constructor
    · funext j
      exact Fin.elim0 j
    · simpa [packed] using he
  | succ D ih =>
    rw [packed_succ,packed_succ] at he
    have h0 : f 0-g 0=0 := by
      apply small_multiple m (packed m D (fun j => g j.succ) B -
        packed m D (fun j => f j.succ) A) _ hm (abs_lt.mp (hsmall 0))
      nlinarith
    have ht : packed m D (fun j => f j.succ) A =
        packed m D (fun j => g j.succ) B := by
      have hp : m*(packed m D (fun j => f j.succ) A -
        packed m D (fun j => g j.succ) B)=0 := by nlinarith
      exact sub_eq_zero.mp ((mul_eq_zero.mp hp).resolve_left hm.ne')
    obtain ⟨hf,hA⟩ := ih _ _ (fun j => hsmall j.succ) ht
    refine ⟨?_,hA⟩
    funext j
    refine Fin.cases ?_ (fun i => ?_) j
    · exact sub_eq_zero.mp h0
    · exact congrFun hf i

abbrev Vec (n : ℕ) := Fin n → ℤ
def neg {n : ℕ} (z : Vec n) : Vec n := fun i => -z i
def sqNorm {n : ℕ} (z : Vec n) : ℤ := ∑ i, z i ^ 2

theorem rank_one_sign {n : ℕ} (z w : Vec n)
    (h : ∀ i j, z i*z j=w i*w j) :
    w=z ∨ w=neg z := by
  by_cases hz : ∀ i, z i=0
  · left
    funext i
    have hi := h i i
    rw [hz i,zero_mul] at hi
    exact (mul_eq_zero.mp hi.symm).elim id id |>.trans (hz i).symm
  · push Not at hz
    obtain ⟨j,hj⟩ := hz
    have hh : (w j-z j)*(w j+z j)=0 := by nlinarith [h j j]
    rcases mul_eq_zero.mp hh with hsame|hopp
    · have hj' := sub_eq_zero.mp hsame
      left
      funext i
      have hi := h i j
      rw [hj'] at hi
      have hh : (w i-z i)*z j=0 := by nlinarith
      exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hj)
    · have hj' : w j= -z j := by linarith
      right
      funext i
      have hi := h i j
      rw [hj'] at hi
      have hh : (w i+z i)*z j=0 := by nlinarith
      have hh' := (mul_eq_zero.mp hh).resolve_right hj
      dsimp [neg]
      omega

def Covers {n D : ℕ} (e : Fin D → Fin n × Fin n) : Prop :=
  ∀ i j, ∃ k, e k=(i,j) ∨ e k=(j,i)
def monoValue {n D : ℕ} (e : Fin D → Fin n × Fin n) (z : Vec n) (j : Fin D) :=
  z (e j).1 * z (e j).2

def approx {n D : ℕ} (m : ℤ) (e : Fin D → Fin n × Fin n) (a : Fin D → ℤ) (z : Vec n) : ℤ :=
  packed m D (monoValue e z) (∑ j, a j*monoValue e z j)

theorem approx_formula {n D : ℕ} (m : ℤ) (e : Fin D → Fin n × Fin n) (a : Fin D → ℤ) (z : Vec n) :
    approx m e a z = m^D*(∑ j, a j*monoValue e z j) +
      ∑ j, m^j.val*monoValue e z j := rfl

theorem monomials_determine {n D : ℕ} (e : Fin D → Fin n × Fin n) (he : Covers e)
    (z w : Vec n) (h : monoValue e z = monoValue e w) :
    w=z ∨ w=neg z := by
  apply rank_one_sign
  intro i j
  obtain ⟨k,hk|hk⟩ := he i j
  · have hh := congrFun h k
    simp [monoValue,hk] at hh
    exact hh
  · have hh := congrFun h k
    simp [monoValue,hk] at hh
    simpa [mul_comm] using hh

theorem coord_sq_le {n : ℕ} (z : Vec n) (i : Fin n) : z i^2 ≤ sqNorm z := by
  exact Finset.single_le_sum (fun j _ => sq_nonneg (z j)) (Finset.mem_univ i)

theorem abs_product_le_norm {n : ℕ} (z : Vec n) (i j : Fin n) :
    |z i*z j| ≤ sqNorm z := by
  have hi := coord_sq_le z i
  have hj := coord_sq_le z j
  rw [abs_mul]
  have h1 : |z i|^2 = z i^2 := by rw [sq_abs]
  have h2 : |z j|^2 = z j^2 := by rw [sq_abs]
  nlinarith [sq_nonneg (|z i|-|z j|)]

theorem digit_diff_le {n D : ℕ} (e : Fin D → Fin n × Fin n) (z w : Vec n) (j : Fin D) :
    |monoValue e z j-monoValue e w j| ≤ sqNorm z+sqNorm w := by
  calc
    _ ≤ |monoValue e z j|+|monoValue e w j| := abs_sub _ _
    _ ≤ _ := add_le_add (abs_product_le_norm z _ _) (abs_product_le_norm w _ _)

theorem bounded_shell_sign {n D : ℕ} (m : ℤ) (hm : 0<m)
    (e : Fin D → Fin n × Fin n) (he : Covers e) (a : Fin D → ℤ) (z w : Vec n)
    (hsmall : sqNorm z+sqNorm w<m) (h : approx m e a z=approx m e a w) :
    w=z ∨ w=neg z := by
  apply monomials_determine e he
  exact (all_digits m hm D (monoValue e z) (monoValue e w) _ _
    (fun j => (digit_diff_le e z w j).trans_lt hsmall) h).1

theorem approx_neg {n D : ℕ} (m : ℤ) (e : Fin D → Fin n × Fin n)
    (a : Fin D → ℤ) (z : Vec n) : approx m e a (neg z)=approx m e a z := by
  have hh : monoValue e (neg z)=monoValue e z := by
    funext j
    simp [monoValue,neg]
  simp [approx,hh]

theorem neg_ne_zero {n : ℕ} (z : Vec n) (hz : ∃ i, z i≠0) : z≠neg z := by
  intro he
  obtain ⟨i,hi⟩ := hz
  have hh := congrFun he i
  dsimp [neg] at hh
  omega

noncomputable def scaled {n D : ℕ} (m : ℤ) (e : Fin D → Fin n × Fin n)
    (a : Fin D → ℤ) (lam : ℝ) (z : Vec n) : ℝ := lam*(approx m e a z:ℝ)

theorem exact_scaled_shell {n D : ℕ} (m : ℤ) (hm : 0<m)
    (e : Fin D → Fin n × Fin n) (he : Covers e) (a : Fin D → ℤ)
    (lam κ : ℝ) (hlam : 0<lam) (hκ : 0<κ)
    (hell : ∀ z, κ*(sqNorm z:ℝ) ≤ scaled m e a lam z)
    (z : Vec n) (hlow : 2*scaled m e a lam z < κ*(m:ℝ)) :
    {w : Vec n | scaled m e a lam w=scaled m e a lam z} = {z,neg z} := by
  ext w
  simp only [Set.mem_setOf_eq,Set.mem_insert_iff,Set.mem_singleton_iff]
  constructor
  · intro h
    have hz := hell z
    have hw := hell w
    rw [h] at hw
    have hsum : (sqNorm z:ℝ)+(sqNorm w:ℝ)<m := by
      by_contra! hh
      have hh' := mul_le_mul_of_nonneg_left hh hκ.le
      linarith
    have hsmall : sqNorm z+sqNorm w<m := by exact_mod_cast hsum
    have heq : approx m e a z=approx m e a w := by
      dsimp [scaled] at h
      have hh : lam*((approx m e a z:ℝ)-(approx m e a w:ℝ))=0 := by nlinarith
      have hh' := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left hlam.ne')
      exact_mod_cast hh'
    exact bounded_shell_sign m hm e he a z w hsmall heq
  · rintro (rfl|rfl)
    · rfl
    · simp [scaled,approx_neg]

theorem exact_scaled_multiplicity {n D : ℕ} (m : ℤ) (hm : 0<m)
    (e : Fin D → Fin n × Fin n) (he : Covers e) (a : Fin D → ℤ)
    (lam κ : ℝ) (hlam : 0<lam) (hκ : 0<κ)
    (hell : ∀ z, κ*(sqNorm z:ℝ) ≤ scaled m e a lam z)
    (z : Vec n) (hz : ∃ i, z i≠0) (hlow : 2*scaled m e a lam z < κ*(m:ℝ)) :
    {w : Vec n | scaled m e a lam w=scaled m e a lam z}.ncard=2 := by
  rw [exact_scaled_shell m hm e he a lam κ hlam hκ hell z hlow,Set.ncard_pair (neg_ne_zero z hz)]

abbrev MonomialIndex (n : ℕ) := Σ j : Fin n, Fin (j.val+1)
def D (n : ℕ) : ℕ := Fintype.card (MonomialIndex n)

theorem double_sum (n : ℕ) : 2*(∑ j : Fin n, (j.val+1)) = n*(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Fin.sum_univ_castSucc]
    simp only [Fin.val_castSucc,Fin.val_last]
    nlinarith

theorem count_monomials (n : ℕ) : D n = n*(n+1)/2 := by
  have h := double_sum n
  simp only [D,Fintype.card_sigma,Fintype.card_fin]
  omega

def indexPair {n : ℕ} (p : MonomialIndex n) : Fin n × Fin n :=
  (⟨p.2.val,by have h:=p.2.isLt; have h' := p.1.isLt; omega⟩,p.1)

noncomputable def canonicalEnum (n : ℕ) : Fin (D n) → Fin n × Fin n :=
  fun j => indexPair ((Fintype.equivFin (MonomialIndex n)).symm j)

theorem indexPair_injective (n : ℕ) : Function.Injective (@indexPair n) := by
  intro p q hh
  obtain ⟨j,i⟩ := p
  obtain ⟨j',i'⟩ := q
  have hj := congrArg Prod.snd hh
  change j=j' at hj
  subst j'
  have hi := congrArg (fun p : Fin n × Fin n => p.1.val) hh
  change i.val=i'.val at hi
  have he : i=i' := Fin.ext hi
  subst i'
  rfl

theorem canonical_injective (n : ℕ) : Function.Injective (canonicalEnum n) :=
  (indexPair_injective n).comp (Fintype.equivFin (MonomialIndex n)).symm.injective

theorem canonical_covers (n : ℕ) : Covers (canonicalEnum n) := by
  intro i j
  by_cases h : i.val≤j.val
  · let p : MonomialIndex n := ⟨j,⟨i.val,by omega⟩⟩
    refine ⟨(Fintype.equivFin (MonomialIndex n)) p,Or.inl ?_⟩
    unfold canonicalEnum
    rw [Equiv.symm_apply_apply]
    rfl
  · let p : MonomialIndex n := ⟨i,⟨j.val,by omega⟩⟩
    refine ⟨(Fintype.equivFin (MonomialIndex n)) p,Or.inr ?_⟩
    unfold canonicalEnum
    rw [Equiv.symm_apply_apply]
    rfl

theorem canonical_exact_multiplicity (n : ℕ) (m : ℤ) (hm : 0<m)
    (a : Fin (D n) → ℤ) (lam κ : ℝ) (hlam : 0<lam) (hκ : 0<κ)
    (hell : ∀ z, κ*(sqNorm z:ℝ) ≤ scaled m (canonicalEnum n) a lam z)
    (z : Vec n) (hz : ∃ i, z i≠0)
    (hlow : 2*scaled m (canonicalEnum n) a lam z < κ*(m:ℝ)) :
    {w : Vec n | scaled m (canonicalEnum n) a lam w =
      scaled m (canonicalEnum n) a lam z}.ncard=2 :=
  exact_scaled_multiplicity m hm (canonicalEnum n) (canonical_covers n) a lam κ hlam hκ hell z hz hlow

def Delta (a b h : ℤ) := 4*a*h-b^2
def linX (a b e x y : ℤ) := 2*a*x+b*y+e
def linL (a b e f : ℤ) := 4*a*f-2*b*e
def binary (a b h e f g x y : ℤ) := a*x^2+b*x*y+h*y^2+e*x+f*y+g
def completed (a b h e f : ℤ) (p : ℤ×ℤ) : ℤ×ℤ :=
  (2*Delta a b h*p.2+linL a b e f,2*linX a b e p.1 p.2)
def targetNorm (a b h e f g N : ℤ) :=
  4*Delta a b h*(4*a*(N-g)+e^2)+(linL a b e f)^2

theorem binary_norm_identity (a b h e f g x y : ℤ) :
    (completed a b h e f (x,y)).1^2 +
    Delta a b h*(completed a b h e f (x,y)).2^2 =
    targetNorm a b h e f g (binary a b h e f g x y) := by
  simp [completed,Delta,linL,linX,targetNorm,binary]
  ring

theorem completed_injective (a b h e f : ℤ) (ha : a≠0) (hD : Delta a b h≠0) :
    Function.Injective (completed a b h e f) := by
  intro p q he
  have h1 := congrArg Prod.fst he
  have h2 := congrArg Prod.snd he
  dsimp [completed] at h1 h2
  have hh : Delta a b h*(p.2-q.2)=0 := by nlinarith
  have hy := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left hD)
  dsimp [linX] at h2
  rw [hy] at h2
  have hx : a*(p.1-q.1)=0 := by nlinarith
  exact Prod.ext (sub_eq_zero.mp ((mul_eq_zero.mp hx).resolve_left ha)) hy

theorem norm_nonnegative (d U V : ℤ) (hd : 0<d) : 0≤U^2+d*V^2 := by positivity

theorem norm_zero_unique (d U V : ℤ) (hd : 0<d) (h : U^2+d*V^2=0) :
    U=0 ∧ V=0 := by
  have hv : V=0 := by
    by_contra hne
    have hpos : 0<d*V^2 := mul_pos hd (sq_pos_of_ne_zero hne)
    nlinarith [sq_nonneg U]
  rw [hv,zero_pow (by decide),mul_zero,add_zero] at h
  exact ⟨by nlinarith,hv⟩

noncomputable def target {n D : ℕ} (e : Fin D → Fin n × Fin n)
    (α : Fin D → ℝ) (z : Vec n) : ℝ :=
  ∑ j, α j*(monoValue e z j:ℝ)

theorem normalized_formula {n D : ℕ} (m : ℤ) (hm : 0<m)
    (e : Fin D → Fin n × Fin n) (a : Fin D → ℤ) (z : Vec n) :
    (approx m e a z:ℝ)/(m:ℝ)^(D+1) =
      ∑ j, ((a j:ℝ)/(m:ℝ)+(m:ℝ)^j.val/(m:ℝ)^(D+1))*(monoValue e z j:ℝ) := by
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  rw [approx_formula]
  push_cast
  rw [add_div,Finset.sum_div]
  have hsum : (m:ℝ)^D*(∑ j, (a j:ℝ)*(monoValue e z j:ℝ))/(m:ℝ)^(D+1) =
      ∑ j, (a j:ℝ)/(m:ℝ)*(monoValue e z j:ℝ) := by
    rw [Finset.mul_sum,Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    rw [pow_succ]
    field_simp
  rw [hsum,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem coefficient_error {D : ℕ} (m : ℤ) (hm : 2≤m)
    (a : Fin D → ℤ) (α : Fin D → ℝ)
    (hround : ∀ j, |(a j:ℝ)-(m:ℝ)*α j| ≤ 1/2) (j : Fin D) :
    |(a j:ℝ)/(m:ℝ)+(m:ℝ)^j.val/(m:ℝ)^(D+1)-α j| ≤ 2/(m:ℝ) := by
  have hm' : (1:ℝ)<m := by exact_mod_cast (show 1<m by omega)
  have hm0 : (0:ℝ)<m := by linarith
  have hpow : (m:ℝ)^j.val ≤ (m:ℝ)^D := pow_le_pow_right₀ hm'.le j.isLt.le
  have hfrac : (m:ℝ)^j.val/(m:ℝ)^(D+1) ≤ 1/(m:ℝ) := by
    rw [div_le_div_iff₀ (by positivity) hm0,pow_succ]
    nlinarith [mul_le_mul_of_nonneg_right hpow hm0.le]
  have hnon : 0≤(m:ℝ)^j.val/(m:ℝ)^(D+1) := by positivity
  have hround' : |(a j:ℝ)/(m:ℝ)-α j| ≤ (1/2)/(m:ℝ) := by
    have he : (a j:ℝ)/(m:ℝ)-α j = ((a j:ℝ)-(m:ℝ)*α j)/(m:ℝ) := by field_simp
    rw [he,abs_div,abs_of_pos hm0]
    exact div_le_div_of_nonneg_right (hround j) hm0.le
  have he : (a j:ℝ)/(m:ℝ)+(m:ℝ)^j.val/(m:ℝ)^(D+1)-α j =
      ((a j:ℝ)/(m:ℝ)-α j)+(m:ℝ)^j.val/(m:ℝ)^(D+1) := by ring
  rw [he]
  calc
    _ ≤ |(a j:ℝ)/(m:ℝ)-α j|+|(m:ℝ)^j.val/(m:ℝ)^(D+1)| := abs_add_le _ _
    _ ≤ (1/2)/(m:ℝ)+1/(m:ℝ) := by rw [abs_of_nonneg hnon]; exact add_le_add hround' hfrac
    _ ≤ 2/(m:ℝ) := by rw [← add_div]; exact div_le_div_of_nonneg_right (by norm_num) hm0.le

theorem normalized_approx_error {n D : ℕ} (m : ℤ) (hm : 2≤m)
    (e : Fin D → Fin n × Fin n) (a : Fin D → ℤ) (α : Fin D → ℝ)
    (hround : ∀ j, |(a j:ℝ)-(m:ℝ)*α j|≤1/2) (z : Vec n) :
    |(approx m e a z:ℝ)/(m:ℝ)^(D+1)-target e α z| ≤
      (D:ℝ)*(2/(m:ℝ))*(sqNorm z:ℝ) := by
  have hm' : (0:ℝ)<m := by exact_mod_cast (show 0<m by omega)
  have he : (approx m e a z:ℝ)/(m:ℝ)^(D+1)-target e α z =
      ∑ j, ((a j:ℝ)/(m:ℝ)+(m:ℝ)^j.val/(m:ℝ)^(D+1)-α j)*(monoValue e z j:ℝ) := by
    rw [normalized_formula m (by omega),target,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he]
  calc
    _ ≤ ∑ j : Fin D, |((a j:ℝ)/(m:ℝ)+(m:ℝ)^j.val/(m:ℝ)^(D+1)-α j)*(monoValue e z j:ℝ)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j : Fin D, (2/(m:ℝ))*(sqNorm z:ℝ) := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      have h1 := coefficient_error m hm a α hround j
      have h2 : |(monoValue e z j:ℝ)|≤(sqNorm z:ℝ) := by
        exact_mod_cast abs_product_le_norm z (e j).1 (e j).2
      exact mul_le_mul h1 h2 (abs_nonneg _) (by positivity)
    _ = _ := by simp; ring

theorem scaled_positivity_from_target {n D : ℕ} (m : ℤ) (hm : 2≤m)
    (e : Fin D → Fin n × Fin n) (a : Fin D → ℤ) (α : Fin D → ℝ)
    (hround : ∀ j, |(a j:ℝ)-(m:ℝ)*α j|≤1/2)
    (κ : ℝ) (hell : ∀ z, κ*(sqNorm z:ℝ) ≤ target e α z)
    (hmLarge : (D:ℝ)*(2/(m:ℝ)) ≤ κ/2) (z : Vec n) :
    (κ/2)*(sqNorm z:ℝ) ≤ (approx m e a z:ℝ)/(m:ℝ)^(D+1) := by
  have he := abs_le.mp (normalized_approx_error m hm e a α hround z)
  have hn : 0≤(sqNorm z:ℝ) := by
    have hn' : 0≤sqNorm z := by unfold sqNorm; positivity
    exact_mod_cast hn'
  have hmul := mul_le_mul_of_nonneg_right hmLarge hn
  linarith [hell z,he.1]

theorem recovery_scaled_low_shell {n D : ℕ} (m : ℤ) (hm : 2≤m)
    (e : Fin D → Fin n × Fin n) (he : Covers e) (a : Fin D → ℤ) (α : Fin D → ℝ)
    (hround : ∀ j, |(a j:ℝ)-(m:ℝ)*α j|≤1/2)
    (κ : ℝ) (hκ : 0<κ) (hell : ∀ z, κ*(sqNorm z:ℝ) ≤ target e α z)
    (hmLarge : (D:ℝ)*(2/(m:ℝ)) ≤ κ/2) (z : Vec n) (hz : ∃ i, z i≠0)
    (hlow : 4*((approx m e a z:ℝ)/(m:ℝ)^(D+1)) < κ*(m:ℝ)) :
    {w : Vec n | approx m e a w=approx m e a z}.ncard=2 := by
  let lam : ℝ := 1/(m:ℝ)^(D+1)
  have hm' : (0:ℝ)<m := by exact_mod_cast (show 0<m by omega)
  have hlam : 0<lam := by dsimp [lam]; positivity
  have hnorm (w : Vec n) : scaled m e a lam w = (approx m e a w:ℝ)/(m:ℝ)^(D+1) := by
    dsimp [scaled,lam]
    ring
  have hell' : ∀ w, (κ/2)*(sqNorm w:ℝ) ≤ scaled m e a lam w := by
    intro w
    rw [hnorm]
    exact scaled_positivity_from_target m hm e a α hround κ hell hmLarge w
  have hlow' : 2*scaled m e a lam z < (κ/2)*(m:ℝ) := by rw [hnorm]; linarith
  have hcard := exact_scaled_multiplicity m (by omega) e he a lam (κ/2) hlam
    (by positivity) hell' z hz hlow'
  have hset : {w : Vec n | scaled m e a lam w=scaled m e a lam z} =
      {w : Vec n | approx m e a w=approx m e a z} := by
    ext w
    simp only [Set.mem_setOf_eq,scaled]
    constructor
    · intro hh
      have hh' : lam*((approx m e a w:ℝ)-(approx m e a z:ℝ))=0 := by nlinarith
      have heq := sub_eq_zero.mp ((mul_eq_zero.mp hh').resolve_left hlam.ne')
      exact_mod_cast heq
    · intro hh
      rw [hh]
  rwa [hset] at hcard

end HierarchicalShell

#print axioms HierarchicalShell.small_multiple
#print axioms HierarchicalShell.packed
#print axioms HierarchicalShell.packed_succ
#print axioms HierarchicalShell.all_digits
#print axioms HierarchicalShell.Vec
#print axioms HierarchicalShell.neg
#print axioms HierarchicalShell.sqNorm
#print axioms HierarchicalShell.rank_one_sign
#print axioms HierarchicalShell.Covers
#print axioms HierarchicalShell.monoValue
#print axioms HierarchicalShell.approx
#print axioms HierarchicalShell.approx_formula
#print axioms HierarchicalShell.monomials_determine
#print axioms HierarchicalShell.coord_sq_le
#print axioms HierarchicalShell.abs_product_le_norm
#print axioms HierarchicalShell.digit_diff_le
#print axioms HierarchicalShell.bounded_shell_sign
#print axioms HierarchicalShell.approx_neg
#print axioms HierarchicalShell.neg_ne_zero
#print axioms HierarchicalShell.scaled
#print axioms HierarchicalShell.exact_scaled_shell
#print axioms HierarchicalShell.exact_scaled_multiplicity
#print axioms HierarchicalShell.MonomialIndex
#print axioms HierarchicalShell.D
#print axioms HierarchicalShell.double_sum
#print axioms HierarchicalShell.count_monomials
#print axioms HierarchicalShell.indexPair
#print axioms HierarchicalShell.canonicalEnum
#print axioms HierarchicalShell.indexPair_injective
#print axioms HierarchicalShell.canonical_injective
#print axioms HierarchicalShell.canonical_covers
#print axioms HierarchicalShell.canonical_exact_multiplicity
#print axioms HierarchicalShell.Delta
#print axioms HierarchicalShell.linX
#print axioms HierarchicalShell.linL
#print axioms HierarchicalShell.binary
#print axioms HierarchicalShell.completed
#print axioms HierarchicalShell.targetNorm
#print axioms HierarchicalShell.binary_norm_identity
#print axioms HierarchicalShell.completed_injective
#print axioms HierarchicalShell.norm_nonnegative
#print axioms HierarchicalShell.norm_zero_unique
#print axioms HierarchicalShell.target
#print axioms HierarchicalShell.normalized_formula
#print axioms HierarchicalShell.coefficient_error
#print axioms HierarchicalShell.normalized_approx_error
#print axioms HierarchicalShell.scaled_positivity_from_target
#print axioms HierarchicalShell.recovery_scaled_low_shell
