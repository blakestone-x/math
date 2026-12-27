import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic

open Polynomial Finset Matrix
namespace RadixCauchy
noncomputable section
open scoped BigOperators

variable {K I : Type*} [Field K] [Fintype I] [DecidableEq I]

def cauchy (x y : I→K) : Matrix I I K := fun i j => (x i+y j)⁻¹

def numerator (y c : I→K) : K[X] :=
  ∑ b : I, C (c b)*∏ j ∈ univ.erase b, (X+C (y j))

theorem numerator_degree (y c : I→K) :
    (numerator y c).natDegree ≤ Fintype.card I-1 := by
  unfold numerator
  apply natDegree_sum_le_of_forall_le
  intro b hb
  apply (natDegree_mul_le).trans
  rw [natDegree_C,zero_add]
  apply (natDegree_prod_le _ _).trans
  simp [card_erase_of_mem (mem_univ b)]

theorem numerator_eval (y c : I→K) (z : K) (h : ∀ j, z+y j≠0) :
    (numerator y c).eval z = (∑ b : I, c b/(z+y b)) * ∏ j : I, (z+y j) := by
  unfold numerator
  rw [sum_mul]
  simp only [eval_finset_sum,eval_mul,eval_C,eval_prod,eval_add,eval_X]
  apply sum_congr rfl
  intro b hb
  have hp := mul_prod_erase univ (fun j => z+y j) (mem_univ b)
  rw [← hp]
  field_simp [h b]

theorem numerator_eval_pole (y c : I→K) (_hy : Function.Injective y) (b : I) :
    (numerator y c).eval (-y b)=c b*∏ j ∈ univ.erase b, (-y b+y j) := by
  unfold numerator
  simp only [eval_finset_sum,eval_mul,eval_C,eval_prod,eval_add,eval_X]
  apply sum_eq_single b
  · intro j hj hjne
    have hb : b∈univ.erase j := mem_erase.mpr ⟨Ne.symm hjne,mem_univ b⟩
    rw [Finset.prod_eq_zero hb (by simp),mul_zero]
  · simp

theorem numerator_zero_of_roots (x y c : I→K) (hx : Function.Injective x)
    (he : ∀ i, (numerator y c).eval (x i)=0) : numerator y c=0 := by
  classical
  by_contra h
  have hdeg := numerator_degree y c
  have hcard : Fintype.card I ≤ (numerator y c).natDegree := by
    have hs : (univ.image x) ⊆ (numerator y c).roots.toFinset := by
      intro z hz
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hz
      rw [Multiset.mem_toFinset,mem_roots h]
      exact he i
    calc Fintype.card I = (univ.image x).card := by rw [card_image_of_injective _ hx,card_univ]
      _ ≤ (numerator y c).roots.toFinset.card := card_le_card hs
      _ ≤ (numerator y c).roots.card := Multiset.toFinset_card_le _
      _ ≤ (numerator y c).natDegree := card_roots' _
  have hpos : 0<Fintype.card I := by
    by_contra hn
    have hh : IsEmpty I := Fintype.card_eq_zero_iff.mp (by omega)
    letI := hh
    exact h (by simp [numerator])
  omega

theorem cauchy_kernel_zero (x y : I→K) (hx : Function.Injective x) (hy : Function.Injective y)
    (hxy : ∀ i j, x i+y j≠0) (c : I→K)
    (h : (cauchy x y).mulVec c=0) : c=0 := by
  have hz (i : I) : (numerator y c).eval (x i)=0 := by
    rw [numerator_eval y c _ (hxy i)]
    have hh := congrFun h i
    change ∑ b : I, (x i+y b)⁻¹*c b=0 at hh
    have hh' : ∑ b : I, c b/(x i+y b)=0 := by
      convert hh using 1
      apply sum_congr rfl
      intro j hj
      rw [div_eq_mul_inv,mul_comm]
    rw [hh',zero_mul]
  have hp := numerator_zero_of_roots x y c hx hz
  funext b
  have hb := numerator_eval_pole y c hy b
  rw [hp,eval_zero] at hb
  have hprod : (∏ j ∈ univ.erase b, (-y b+y j))≠0 := by
    apply prod_ne_zero_iff.mpr
    intro j hj
    have hjne : j≠b := (mem_erase.mp hj).1
    intro he
    apply hjne
    apply hy
    exact (neg_add_eq_zero.mp he).symm
  exact (mul_eq_zero.mp hb.symm).resolve_right hprod

theorem cauchy_mv_injective (x y : I→K) (hx : Function.Injective x) (hy : Function.Injective y)
    (hxy : ∀ i j, x i+y j≠0) : Function.Injective (cauchy x y).mulVec := by
  intro c₁ c₂ h
  apply sub_eq_zero.mp
  apply cauchy_kernel_zero x y hx hy hxy
  rw [mulVec_sub,h,sub_self]

theorem cauchy_det_ne_zero (x y : I→K) (hx : Function.Injective x) (hy : Function.Injective y)
    (hxy : ∀ i j, x i+y j≠0) : (cauchy x y).det≠0 := by
  have hu := Matrix.mulVec_injective_iff_isUnit.mp (cauchy_mv_injective x y hx hy hxy)
  exact (Matrix.isUnit_iff_isUnit_det _).mp hu |>.ne_zero

theorem cauchy_rank (x y : I→K) (hx : Function.Injective x) (hy : Function.Injective y)
    (hxy : ∀ i j, x i+y j≠0) : (cauchy x y).rank=Fintype.card I := by
  exact Matrix.rank_of_isUnit _ (Matrix.mulVec_injective_iff_isUnit.mp (cauchy_mv_injective x y hx hy hxy))

variable {R Cc J : Type*} [Fintype R] [Fintype Cc] [Fintype J] [DecidableEq J]

def rectCauchy (x : R→K) (y : Cc→K) : Matrix R Cc K := fun i j => (x i+y j)⁻¹

omit [Fintype R] [Fintype Cc] in
theorem all_square_minors (x : R→K) (y : Cc→K) (hx : Function.Injective x) (hy : Function.Injective y)
    (hxy : ∀ i j, x i+y j≠0) (r : J↪R) (c : J↪Cc) :
    ((rectCauchy x y).submatrix r c).det≠0 :=
  cauchy_det_ne_zero (x ∘ r) (y ∘ c) (hx.comp r.injective) (hy.comp c.injective)
    (fun i j=>hxy (r i) (c j))

theorem rectCauchy_rank (x : R→K) (y : Cc→K) (hx : Function.Injective x) (hy : Function.Injective y)
    (hxy : ∀ i j, x i+y j≠0) :
    (rectCauchy x y).rank=min (Fintype.card R) (Fintype.card Cc) := by
  classical
  let n := min (Fintype.card R) (Fintype.card Cc)
  have hr : n≤Fintype.card R := min_le_left _ _
  have hc : n≤Fintype.card Cc := min_le_right _ _
  let r : Fin n ↪ R := (Fin.castLEEmb hr).trans (Fintype.equivFin R).symm.toEmbedding
  let c : Fin n ↪ Cc := (Fin.castLEEmb hc).trans (Fintype.equivFin Cc).symm.toEmbedding
  have he : ((rectCauchy x y).submatrix r c).rank=n := by
    simpa using cauchy_rank (x ∘ r) (y ∘ c) (hx.comp r.injective) (hy.comp c.injective)
      (fun i j=>hxy (r i) (c j))
  have hle := Matrix.rank_submatrix_le (rectCauchy x y) r c
  rw [he] at hle
  exact le_antisymm (le_min (Matrix.rank_le_card_height _) (Matrix.rank_le_card_width _)) hle

def place : {m : ℕ} → (Fin m→ℕ) → Fin m → ℕ
  | 0, _, j => Fin.elim0 j
  | m+1, d, j => Fin.cases 1 (fun i : Fin m => d 0*place (fun j=>d j.succ) i) j

@[simp] theorem place_zero {m : ℕ} (d : Fin (m+1)→ℕ) : place d 0=1 := rfl
@[simp] theorem place_succ {m : ℕ} (d : Fin (m+1)→ℕ) (i : Fin m) :
    place d i.succ=d 0*place (fun j=>d j.succ) i := by simp [place]

def digitSum {m : ℕ} (d : Fin m→ℕ) (a : ∀ i, Fin (d i)) : ℕ :=
  ∑ j : Fin m, place d j*(a j).val

theorem digitSum_succ {m : ℕ} (d : Fin (m+1)→ℕ) (a : ∀ i, Fin (d i)) :
    digitSum d a=(a 0).val+d 0*digitSum (fun j=>d j.succ) (fun j=>a j.succ) := by
  unfold digitSum
  rw [Fin.sum_univ_succ,mul_sum]
  simp only [place_zero,one_mul,place_succ,mul_assoc]

theorem digitSum_bound {m : ℕ} (d : Fin m→ℕ) (a : ∀ i, Fin (d i)) :
    digitSum d a < ∏ j : Fin m, d j := by
  induction m with
  | zero => simp [digitSum]
  | succ m ih =>
    rw [digitSum_succ,Fin.prod_univ_succ]
    have h := ih (fun j=>d j.succ) (fun j=>a j.succ)
    have ha := (a 0).isLt
    have hpos : 0<d 0 := by omega
    have hm := Nat.mul_le_mul_left (d 0) (Nat.succ_le_of_lt h)
    rw [Nat.mul_succ] at hm
    omega

theorem radix_split_unique (B a b c e : ℕ) (ha : a<B) (hb : b<B)
    (h : a+B*c=b+B*e) : a=b ∧ c=e := by
  have hB : 0<B := by omega
  have hh := congrArg (fun z : ℕ => z%B) h
  simp only [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] at hh
  have hc : B*c=B*e := by omega
  exact ⟨hh, Nat.eq_of_mul_eq_mul_left hB hc⟩

theorem digitSum_injective {m : ℕ} (d : Fin m→ℕ) : Function.Injective (digitSum d) := by
  induction m with
  | zero => intro a b h; funext j; exact Fin.elim0 j
  | succ m ih =>
    intro a b h
    rw [digitSum_succ,digitSum_succ] at h
    obtain ⟨h₀,h₁⟩ := radix_split_unique (d 0) (a 0).val (b 0).val _ _ (a 0).isLt (b 0).isLt h
    have ht := ih (fun j=>d j.succ) h₁
    funext j
    refine Fin.cases ?_ (fun i=>?_ ) j
    · exact Fin.ext h₀
    · exact congrFun ht i

def partialTuple {m : ℕ} (d : Fin m→ℕ) (S : Finset (Fin m)) :=
  (j : {i : Fin m // i∈S}) → Fin (d j.val)

def zeroFill {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) (S : Finset (Fin m))
    (a : partialTuple d S) (j : Fin m) : Fin (d j) :=
  if h : j∈S then a ⟨j,h⟩ else ⟨0,hd j⟩

theorem zeroFill_injective {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) (S : Finset (Fin m)) :
    Function.Injective (zeroFill d hd S) := by
  intro a b h
  funext j
  have hh := congrFun h j.val
  simpa [zeroFill,j.prop] using hh

def partialSum {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) (S : Finset (Fin m))
    (a : partialTuple d S) : ℕ := digitSum d (zeroFill d hd S a)

theorem partialSum_injective {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) (S : Finset (Fin m)) :
    Function.Injective (partialSum d hd S) :=
  (digitSum_injective d).comp (zeroFill_injective d hd S)

def mergeTuple {m : ℕ} (d : Fin m→ℕ) (S : Finset (Fin m))
    (a : partialTuple d S) (b : partialTuple d Sᶜ) (j : Fin m) : Fin (d j) :=
  if h : j∈S then a ⟨j,h⟩ else b ⟨j,mem_compl.mpr h⟩

theorem merge_sum {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) (S : Finset (Fin m))
    (a : partialTuple d S) (b : partialTuple d Sᶜ) :
    digitSum d (mergeTuple d S a b)=partialSum d hd S a+partialSum d hd Sᶜ b := by
  unfold partialSum digitSum
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro j hj
  by_cases h : j∈S
  · have h' : j∉Sᶜ := by simpa using h
    simp [mergeTuple,zeroFill,h,h']
  · have h' : j∈Sᶜ := mem_compl.mpr h
    simp [mergeTuple,zeroFill,h,h']

theorem place_formula {m : ℕ} (d : Fin m→ℕ) (j : Fin m) :
    place d j=∏ i : Fin m, if i.val<j.val then d i else 1 := by
  induction m with
  | zero => exact Fin.elim0 j
  | succ m ih =>
    refine Fin.cases ?_ (fun j=>?_) j
    · simp
    · rw [place_succ,Fin.prod_univ_succ]
      simp only [Fin.val_zero,Fin.val_succ,Nat.zero_lt_succ,if_true,Nat.add_lt_add_iff_right]
      rw [ih]

theorem place_exact_prefix {m : ℕ} (d : Fin m→ℕ) (j : Fin m) :
    place d j=∏ i ∈ (univ : Finset (Fin m)).filter (fun i=>i.val<j.val), d i := by
  rw [place_formula,prod_filter]

instance {m : ℕ} (d : Fin m→ℕ) (S : Finset (Fin m)) : Fintype (partialTuple d S) := by
  unfold partialTuple; infer_instance

def tensor (K : Type*) [Field K] {m : ℕ} (d : Fin m→ℕ) (a : ∀ i, Fin (d i)) : K :=
    ((1+digitSum d a : ℕ):K)⁻¹

def flatten (K : Type*) [Field K] {m : ℕ} (d : Fin m→ℕ) (S : Finset (Fin m)) :
    Matrix (partialTuple d S) (partialTuple d Sᶜ) K :=
  fun a b=>tensor K d (mergeTuple d S a b)

theorem tensor_denominator_bound {m : ℕ} (d : Fin m→ℕ) (a : ∀ i, Fin (d i)) :
    1≤1+digitSum d a ∧ 1+digitSum d a≤∏ i : Fin m, d i := by
  have h := digitSum_bound d a
  omega

theorem flatten_eq_cauchy {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) (S : Finset (Fin m)) :
    flatten K d S = rectCauchy (fun a => (partialSum d hd S a : K))
      (fun b => ((1+partialSum d hd Sᶜ b : ℕ):K)) := by
  ext a b
  unfold flatten tensor rectCauchy
  rw [merge_sum d hd S]
  push_cast
  ring_nf

theorem partial_cast_injective [CharZero K] {m : ℕ} (d : Fin m→ℕ)
    (hd : ∀ i, 0<d i) (S : Finset (Fin m)) :
    Function.Injective (fun a : partialTuple d S=> (partialSum d hd S a : K)) :=
  Nat.cast_injective.comp (partialSum_injective d hd S)

theorem partial_add_one_cast_injective [CharZero K] {m : ℕ} (d : Fin m→ℕ)
    (hd : ∀ i, 0<d i) (S : Finset (Fin m)) :
    Function.Injective (fun a : partialTuple d S=>((1+partialSum d hd S a : ℕ):K)) := by
  intro a b h
  have h' := Nat.cast_injective h
  apply partialSum_injective d hd S
  omega

theorem flatten_all_minors [CharZero K] {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) (S : Finset (Fin m))
    (r : J↪partialTuple d S) (c : J↪partialTuple d Sᶜ) :
    ((flatten K d S).submatrix r c).det≠0 := by
  rw [flatten_eq_cauchy d hd S]
  apply all_square_minors _ _ (partial_cast_injective d hd S)
    (partial_add_one_cast_injective d hd Sᶜ) _ r c
  intro a b
  rw [← Nat.cast_add]
  exact Nat.cast_ne_zero.mpr (by omega)

theorem flatten_rank [CharZero K] {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) (S : Finset (Fin m)) :
    (flatten K d S).rank=min (Fintype.card (partialTuple d S)) (Fintype.card (partialTuple d Sᶜ)) := by
  rw [flatten_eq_cauchy d hd S]
  apply rectCauchy_rank _ _ (partial_cast_injective d hd S)
    (partial_add_one_cast_injective d hd Sᶜ)
  intro a b
  rw [← Nat.cast_add]
  exact Nat.cast_ne_zero.mpr (by omega)

theorem partial_card {m : ℕ} (d : Fin m→ℕ) (S : Finset (Fin m)) :
    Fintype.card (partialTuple d S)=∏ i ∈ S, d i := by
  unfold partialTuple
  calc Fintype.card ((j : ↥S) → Fin (d j.val)) = ∏ j : ↥S, Fintype.card (Fin (d j.val)) := by
        exact Fintype.card_pi
    _ = ∏ i ∈ S, d i := by simp only [Fintype.card_fin]; exact (Finset.prod_subtype S (fun i => Iff.rfl) d).symm

theorem all_flattenings_max_rank [CharZero K] {m : ℕ} (d : Fin m→ℕ) (hd : ∀ i, 0<d i) :
    ∀ S : Finset (Fin m),
      (flatten K d S).rank=min (∏ i ∈ S, d i) (∏ i ∈ Sᶜ, d i) := by
  intro S
  rw [flatten_rank d hd S,partial_card,partial_card]

theorem balanced_rank [CharZero K] (N k : ℕ) (hk : 0<k)
    (S : Finset (Fin (2*N))) (hS : S.card=N) :
    (flatten K (fun _ : Fin (2*N)=>k) S).rank=k^N := by
  have hSc : Sᶜ.card=N := by
    rw [card_compl,Fintype.card_fin,hS]
    omega
  rw [all_flattenings_max_rank (fun _ : Fin (2*N)=>k) (fun _=>hk) S]
  simp [hS,hSc]

theorem charP_cast_injective_bounded (p : ℕ) [CharP K p] {a b : ℕ}
    (ha : a<p) (hb : b<p) (h : (a:K)=b) : a=b := by
  have hh := (CharP.cast_eq_iff_mod_eq K p).mp h
  rwa [Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] at hh

theorem partial_cast_large_char (p : ℕ) [CharP K p] {m : ℕ} (d : Fin m→ℕ)
    (hd : ∀ i, 0<d i) (hp : (∏ i : Fin m, d i)<p) (S : Finset (Fin m)) :
    Function.Injective (fun a : partialTuple d S => (partialSum d hd S a : K)) := by
  intro a b h
  apply partialSum_injective d hd S
  have ha := digitSum_bound d (zeroFill d hd S a)
  have hb := digitSum_bound d (zeroFill d hd S b)
  unfold partialSum at h ⊢
  exact charP_cast_injective_bounded p (ha.trans hp) (hb.trans hp) h

theorem partial_plus_large_char (p : ℕ) [CharP K p] {m : ℕ} (d : Fin m→ℕ)
    (hd : ∀ i, 0<d i) (hp : (∏ i : Fin m, d i)<p) (S : Finset (Fin m)) :
    Function.Injective (fun a : partialTuple d S => ((1+partialSum d hd S a : ℕ):K)) := by
  intro a b h
  apply partialSum_injective d hd S
  have ha := digitSum_bound d (zeroFill d hd S a)
  have hb := digitSum_bound d (zeroFill d hd S b)
  unfold partialSum at h ⊢
  have hh := charP_cast_injective_bounded p (show 1+digitSum d (zeroFill d hd S a)<p by omega)
    (show 1+digitSum d (zeroFill d hd S b)<p by omega) h
  omega

theorem large_char_denominator_nonzero (p : ℕ) [CharP K p] {m : ℕ} (d : Fin m→ℕ)
    (hd : ∀ i, 0<d i) (hp : (∏ i : Fin m, d i)<p) (S : Finset (Fin m))
    (a : partialTuple d S) (b : partialTuple d Sᶜ) :
    (partialSum d hd S a : K)+((1+partialSum d hd Sᶜ b : ℕ):K)≠0 := by
  have hb := (tensor_denominator_bound d (mergeTuple d S a b)).2
  rw [merge_sum d hd S] at hb
  rw [← Nat.cast_add]
  intro he
  have hp' : 0<p := by omega
  have hz := charP_cast_injective_bounded p (show partialSum d hd S a+(1+partialSum d hd Sᶜ b)<p by omega) hp' (by simpa using he)
  omega

theorem all_flattenings_large_char (p : ℕ) [CharP K p] {m : ℕ} (d : Fin m→ℕ)
    (hd : ∀ i, 0<d i) (hp : (∏ i : Fin m, d i)<p) :
    ∀ S : Finset (Fin m),
      (flatten K d S).rank=min (∏ i ∈ S, d i) (∏ i ∈ Sᶜ, d i) := by
  intro S
  rw [flatten_eq_cauchy d hd S,rectCauchy_rank _ _
    (partial_cast_large_char p d hd hp S) (partial_plus_large_char p d hd hp Sᶜ)
    (large_char_denominator_nonzero p d hd hp S),partial_card,partial_card]

theorem all_minors_large_char (p : ℕ) [CharP K p] {m : ℕ} (d : Fin m→ℕ)
    (hd : ∀ i, 0<d i) (hp : (∏ i : Fin m, d i)<p) (S : Finset (Fin m))
    (r : J↪partialTuple d S) (c : J↪partialTuple d Sᶜ) :
    ((flatten K d S).submatrix r c).det≠0 := by
  rw [flatten_eq_cauchy d hd S]
  exact all_square_minors _ _ (partial_cast_large_char p d hd hp S)
    (partial_plus_large_char p d hd hp Sᶜ) (large_char_denominator_nonzero p d hd hp S) r c

end
end RadixCauchy

#print axioms RadixCauchy.numerator_degree
#print axioms RadixCauchy.numerator_eval
#print axioms RadixCauchy.numerator_eval_pole
#print axioms RadixCauchy.numerator_zero_of_roots
#print axioms RadixCauchy.cauchy_kernel_zero
#print axioms RadixCauchy.cauchy_mv_injective
#print axioms RadixCauchy.cauchy_det_ne_zero
#print axioms RadixCauchy.cauchy_rank
#print axioms RadixCauchy.all_square_minors
#print axioms RadixCauchy.rectCauchy_rank
#print axioms RadixCauchy.place_zero
#print axioms RadixCauchy.place_succ
#print axioms RadixCauchy.digitSum_succ
#print axioms RadixCauchy.digitSum_bound
#print axioms RadixCauchy.radix_split_unique
#print axioms RadixCauchy.digitSum_injective
#print axioms RadixCauchy.zeroFill_injective
#print axioms RadixCauchy.partialSum_injective
#print axioms RadixCauchy.merge_sum
#print axioms RadixCauchy.place_formula
#print axioms RadixCauchy.place_exact_prefix
#print axioms RadixCauchy.tensor_denominator_bound
#print axioms RadixCauchy.flatten_eq_cauchy
#print axioms RadixCauchy.partial_cast_injective
#print axioms RadixCauchy.partial_add_one_cast_injective
#print axioms RadixCauchy.flatten_all_minors
#print axioms RadixCauchy.flatten_rank
#print axioms RadixCauchy.partial_card
#print axioms RadixCauchy.all_flattenings_max_rank
#print axioms RadixCauchy.balanced_rank
#print axioms RadixCauchy.charP_cast_injective_bounded
#print axioms RadixCauchy.partial_cast_large_char
#print axioms RadixCauchy.partial_plus_large_char
#print axioms RadixCauchy.large_char_denominator_nonzero
#print axioms RadixCauchy.all_flattenings_large_char
#print axioms RadixCauchy.all_minors_large_char
