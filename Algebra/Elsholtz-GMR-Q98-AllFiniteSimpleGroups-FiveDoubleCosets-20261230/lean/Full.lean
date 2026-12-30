import Mathlib.Tactic
import Mathlib.GroupTheory.OrderOfElement
namespace FiveCosets
open Finset
variable {G : Type*} [Group G]

def residue {r : ℕ} (u v : Fin r) : Fin r :=
  ⟨(u.val + r - v.val) % r, Nat.mod_lt _ u.pos⟩

theorem residue_pow {r : ℕ} (a : G) (ha : orderOf a = r) (u v : Fin r) :
    a ^ (residue u v).val * a ^ v.val = a ^ u.val := by
  change a ^ ((u.val+r-v.val)%r) * a^v.val = a^u.val
  have hm := pow_mod_orderOf a (u.val+r-v.val)
  rw [ha] at hm
  rw [hm, ← pow_add]
  have h : u.val + r - v.val + v.val = u.val+r := by omega
  have hr := pow_orderOf_eq_one a
  rw [ha] at hr
  rw [h,pow_add,hr,mul_one]

theorem residue_eq_zero {r : ℕ} (u v : Fin r) :
    (residue u v).val = 0 ↔ u = v := by
  change (u.val+r-v.val)%r = 0 ↔ u = v
  constructor
  · intro h
    have he := Nat.mod_add_div (u.val+r-v.val) r
    rw [h,zero_add] at he
    have hlt : u.val+r-v.val < 2*r := by omega
    have hpos : 0 < u.val+r-v.val := by omega
    have hge : r ≤ u.val+r-v.val := by
      by_contra hh
      have hh' : u.val+r-v.val < r := by omega
      rw [Nat.mod_eq_of_lt hh'] at h
      omega
    have hq : (u.val+r-v.val)/r = 1 := by
      apply Nat.div_eq_of_lt_le <;> omega
    rw [hq,mul_one] at he
    apply Fin.ext
    omega
  · rintro rfl
    have h : u.val+r-u.val = r := by omega
    rw [h,Nat.mod_self]

def word {r : ℕ} (a b : G) (R : Fin 5 → G) (i : Fin 5) (u v : Fin r) : G :=
  a^u.val * R i * b^v.val

def ReducedChecks {r : ℕ} (a b : G) (R : Fin 5 → G) : Prop :=
  ∀ (i j : Fin 5) (u v : Fin r), i ≤ j →
    word a b R i u v = R j → i = j ∧ u.val = 0 ∧ v.val = 0

theorem collision_reduce {r : ℕ} (a b : G) (R : Fin 5 → G)
    (ha : orderOf a = r) (hb : orderOf b = r)
    (i j : Fin 5) (u v u' v' : Fin r)
    (h : word a b R i u v = word a b R j u' v') :
    word a b R i (residue u u') (residue v v') = R j := by
  have hA := residue_pow a ha u u'
  have hB := residue_pow b hb v v'
  have hA' : a^u'.val * a^(residue u u').val = a^u.val := by
    rw [← pow_add,add_comm,pow_add,hA]
  unfold word at h ⊢
  apply mul_left_cancel (a := a^u'.val)
  apply mul_right_cancel (b := b^v'.val)
  calc
    a^u'.val * (a^(residue u u').val * R i * b^(residue v v').val) * b^v'.val
      = (a^u'.val * a^(residue u u').val) * R i *
          (b^(residue v v').val * b^v'.val) := by group
    _ = a^u.val * R i * b^v.val := by rw [hA',hB]
    _ = a^u'.val * R j * b^v'.val := h

theorem wordsInjective {r : ℕ} (a b : G) (R : Fin 5 → G)
    (ha : orderOf a = r) (hb : orderOf b = r) (hcheck : ReducedChecks (r:=r) a b R) :
    Function.Injective (fun x : Fin 5 × Fin r × Fin r => word a b R x.1 x.2.1 x.2.2) := by
  have hl : ∀ (i j : Fin 5) (u v u' v' : Fin r), i ≤ j →
      word a b R i u v = word a b R j u' v' →
      i = j ∧ u = u' ∧ v = v' := by
    intro i j u v u' v' hij h
    have hc := hcheck i j (residue u u') (residue v v') hij
      (collision_reduce a b R ha hb i j u v u' v' h)
    exact ⟨hc.1,(residue_eq_zero u u').mp hc.2.1,(residue_eq_zero v v').mp hc.2.2⟩
  rintro ⟨i,u,v⟩ ⟨j,u',v'⟩ h
  rcases le_total i j with hij|hji
  · obtain ⟨rfl,rfl,rfl⟩ := hl i j u v u' v' hij h
    rfl
  · obtain ⟨rfl,rfl,rfl⟩ := hl j i u' v' u v hji h.symm
    rfl

variable [DecidableEq G]

def doubleCoset {r : ℕ} (a b : G) (R : Fin 5 → G) (i : Fin 5) : Finset G :=
  (univ : Finset (Fin r × Fin r)).image (fun x => word a b R i x.1 x.2)

theorem fullCosets {r : ℕ} (a b : G) (R : Fin 5 → G)
    (ha : orderOf a = r) (hb : orderOf b = r) (hcheck : ReducedChecks (r:=r) a b R) :
    (∀ i, (doubleCoset (r:=r) a b R i).card = r*r) ∧
    (∀ i j, i ≠ j → Disjoint (doubleCoset (r:=r) a b R i) (doubleCoset (r:=r) a b R j)) := by
  have hinj := wordsInjective a b R ha hb hcheck
  constructor
  · intro i
    unfold doubleCoset
    rw [card_image_of_injective _ (show Function.Injective (fun x : Fin r × Fin r => word a b R i x.1 x.2) from
      fun u v h => congrArg Prod.snd (hinj (a₁:=⟨i,u⟩) (a₂:=⟨i,v⟩) h)), card_univ,Fintype.card_prod,Fintype.card_fin]
  · intro i j hij
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨u,_,hu⟩ := mem_image.mp hx
    obtain ⟨v,_,hv⟩ := mem_image.mp hy
    exact hij (congrArg Prod.fst (hinj (a₁:=⟨i,u⟩) (a₂:=⟨j,v⟩) (hu.trans hv.symm)))

def checkIndices (r : ℕ) : Finset (Fin 5 × Fin 5 × Fin r × Fin r) :=
  univ.filter (fun x => x.1 < x.2.1 ∨
    (x.1 = x.2.1 ∧ (x.2.2.1.val ≠ 0 ∨ x.2.2.2.val ≠ 0)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkCount3 : (checkIndices 3).card = 130 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkCount5 : (checkIndices 5).card = 370 := by decide

theorem allWordsCard {r : ℕ} (a b : G) (R : Fin 5 → G)
    (ha : orderOf a = r) (hb : orderOf b = r) (hcheck : ReducedChecks (r:=r) a b R) :
    ((univ : Finset (Fin 5 × Fin r × Fin r)).image
      (fun x => word a b R x.1 x.2.1 x.2.2)).card = 5*r*r := by
  rw [card_image_of_injective _ (wordsInjective a b R ha hb hcheck),card_univ]
  simp [Fintype.card_prod,mul_assoc]

omit [DecidableEq G] in
theorem checkIndicesSufficient {r : ℕ} (a b : G) (R : Fin 5 → G)
    (h : ∀ x ∈ checkIndices r, word a b R x.1 x.2.2.1 x.2.2.2 ≠ R x.2.1) :
    ReducedChecks (r:=r) a b R := by
  intro i j u v hij he
  by_cases hi : i = j
  · refine ⟨hi,?_⟩
    by_contra hn
    have hn' : u.val ≠ 0 ∨ v.val ≠ 0 := by tauto
    exact h (i,j,u,v) (mem_filter.mpr ⟨mem_univ _,Or.inr ⟨hi,hn'⟩⟩) he
  · exact False.elim (h (i,j,u,v) (mem_filter.mpr ⟨mem_univ _,Or.inl (lt_of_le_of_ne hij hi)⟩) he)

omit [DecidableEq G] in
/-- Literal finite-word injection is preserved by any injective group embedding. -/
theorem embeddingPreserves {r : ℕ} {H : Type*} [Group H]
    (φ : G →* H) (hφ : Function.Injective φ) (a b : G) (R : Fin 5 → G)
    (h : Function.Injective (fun x : Fin 5 × Fin r × Fin r => word a b R x.1 x.2.1 x.2.2)) :
    Function.Injective (fun x : Fin 5 × Fin r × Fin r =>
      word (φ a) (φ b) (fun i => φ (R i)) x.1 x.2.1 x.2.2) := by
  intro x y he
  apply h
  apply hφ
  simpa [word,map_mul,map_pow] using he

/-- Suzuki root count comparison: all odd exponents m=27+2k. -/
theorem suzukiBound (k : ℕ) : 2960*(2^(14+k)+1) < (2:ℕ)^(27+2*k)-1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h1 : 14+(k+1)=14+k+1 := by omega
    have h2 : 27+2*(k+1)=27+2*k+2 := by omega
    rw [h1,h2,pow_add (2:ℕ) (14+k) 1,pow_add (2:ℕ) (27+2*k) 2]
    norm_num
    omega

end FiveCosets

namespace FiveCosetsIntegral
structure M2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R
deriving DecidableEq

def mul {R : Type*} [Semiring R] (X Y : M2 R) : M2 R :=
  ⟨X.a*Y.a+X.b*Y.c, X.a*Y.b+X.b*Y.d, X.c*Y.a+X.d*Y.c, X.c*Y.b+X.d*Y.d⟩

def one {R : Type*} [Semiring R] : M2 R := ⟨1,0,0,1⟩

def A : M2 ℤ := ⟨0,-1,1,-1⟩
def B : M2 ℤ := ⟨-1,-1,1,0⟩

def power3 {R : Type*} [Semiring R] (X : M2 R) (u : Fin 3) : M2 R :=
  ![one,X,mul X X] u

def reps : Fin 5 → M2 ℤ :=
  ![one,mul B A,mul B (mul A A),mul (mul B B) A,mul (mul B B) (mul A A)]

def word (x : Fin 5 × Fin 3 × Fin 3) : M2 ℤ :=
  mul (mul (power3 A x.2.1) (reps x.1)) (power3 B x.2.2)

def minorGcd (X Y : M2 ℤ) : ℕ :=
  (((((X.a*Y.b-X.b*Y.a).natAbs.gcd (X.a*Y.c-X.c*Y.a).natAbs).gcd
    (X.a*Y.d-X.d*Y.a).natAbs).gcd (X.b*Y.c-X.c*Y.b).natAbs).gcd
    (X.b*Y.d-X.d*Y.b).natAbs).gcd (X.c*Y.d-X.d*Y.c).natAbs

theorem cubeA : mul (mul A A) A = one := by decide
theorem cubeB : mul (mul B B) B = one := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pairCertificate : ∀ x y : Fin 5 × Fin 3 × Fin 3, x ≠ y →
    minorGcd (word x) (word y) ∣ 24 := by decide

def castBlock (F : Type*) [Ring F] (X : M2 ℤ) : M2 F :=
  ⟨X.a,X.b,X.c,X.d⟩

def projectivelyProportional {F : Type*} [Field F] (X Y : M2 F) : Prop :=
  ∃ z : F, X.a=z*Y.a ∧ X.b=z*Y.b ∧ X.c=z*Y.c ∧ X.d=z*Y.d

theorem cast_zero_abs {F : Type*} [Field F] {p : ℕ} [CharP F p] {n : ℤ}
    (h : (n : F) = 0) : p ∣ n.natAbs := by
  have hd := (CharP.intCast_eq_zero_iff F p n).mp h
  exact Int.natAbs_dvd_natAbs.mpr hd

theorem gcd_divides_of_prop {F : Type*} [Field F] {p : ℕ} [CharP F p] (X Y : M2 ℤ)
    (h : projectivelyProportional (castBlock F X) (castBlock F Y)) :
    p ∣ minorGcd X Y := by
  obtain ⟨z,ha,hb,hc,hd⟩ := h
  change (X.a:F)=z*(Y.a:F) at ha
  change (X.b:F)=z*(Y.b:F) at hb
  change (X.c:F)=z*(Y.c:F) at hc
  change (X.d:F)=z*(Y.d:F) at hd
  have hab : p ∣ (X.a*Y.b-X.b*Y.a).natAbs := by
    apply cast_zero_abs (F:=F)
    push_cast
    rw [ha,hb]
    ring
  have hac : p ∣ (X.a*Y.c-X.c*Y.a).natAbs := by
    apply cast_zero_abs (F:=F)
    push_cast
    rw [ha,hc]
    ring
  have had : p ∣ (X.a*Y.d-X.d*Y.a).natAbs := by
    apply cast_zero_abs (F:=F)
    push_cast
    rw [ha,hd]
    ring
  have hbc : p ∣ (X.b*Y.c-X.c*Y.b).natAbs := by
    apply cast_zero_abs (F:=F)
    push_cast
    rw [hb,hc]
    ring
  have hbd : p ∣ (X.b*Y.d-X.d*Y.b).natAbs := by
    apply cast_zero_abs (F:=F)
    push_cast
    rw [hb,hd]
    ring
  have hcd : p ∣ (X.c*Y.d-X.d*Y.c).natAbs := by
    apply cast_zero_abs (F:=F)
    push_cast
    rw [hc,hd]
    ring
  exact Nat.dvd_gcd (Nat.dvd_gcd (Nat.dvd_gcd (Nat.dvd_gcd (Nat.dvd_gcd hab hac) had) hbc) hbd) hcd

theorem prime_not_dvd24 {p : ℕ} (hp : Nat.Prime p) (h5 : 5 ≤ p) : ¬p ∣ 24 := by
  intro h
  have h' : p ∣ 2*2*2*3 := h
  rcases hp.dvd_mul.mp h' with h'|h'
  · rcases hp.dvd_mul.mp h' with h'|h'
    · rcases hp.dvd_mul.mp h' with h'|h'
      · have := Nat.le_of_dvd (by decide : 0 < 2) h'
        omega
      · have := Nat.le_of_dvd (by decide : 0 < 2) h'
        omega
    · have := Nat.le_of_dvd (by decide : 0 < 2) h'
      omega
  · have := Nat.le_of_dvd (by decide : 0 < 3) h'
    omega

theorem projectiveDistinct {F : Type*} [Field F] {p : ℕ} [CharP F p]
    (hp : Nat.Prime p) (h5 : 5 ≤ p) {x y : Fin 5 × Fin 3 × Fin 3} (hxy : x ≠ y) :
    ¬ projectivelyProportional (castBlock F (word x)) (castBlock F (word y)) := by
  intro h
  exact prime_not_dvd24 hp h5 ((gcd_divides_of_prop _ _ h).trans (pairCertificate x y hxy))

theorem cast_mul {F : Type*} [Ring F] (X Y : M2 ℤ) :
    castBlock F (mul X Y) = mul (castBlock F X) (castBlock F Y) := by
  cases X
  cases Y
  simp [castBlock,mul]

theorem cast_one {F : Type*} [Ring F] : castBlock F one = one := by simp [castBlock,one]

def determinant {F : Type*} [CommRing F] (X : M2 F) : F := X.a*X.d-X.b*X.c

theorem detA : determinant A = 1 := by decide
theorem detB : determinant B = 1 := by decide

theorem det_mul {F : Type*} [CommRing F] (X Y : M2 F) :
    determinant (mul X Y) = determinant X * determinant Y := by
  simp [determinant,mul]
  ring

theorem det_one {F : Type*} [CommRing F] : determinant (one : M2 F) = 1 := by simp [determinant,one]

theorem det_word (x : Fin 5 × Fin 3 × Fin 3) : determinant (word x) = 1 := by
  rcases x with ⟨i,u,v⟩
  fin_cases i <;> fin_cases u <;> fin_cases v <;> decide

def matrix {F : Type*} (X : M2 F) : Matrix (Fin 2) (Fin 2) F :=
  !![X.a,X.b;X.c,X.d]

theorem matrix_mul {F : Type*} [Semiring F] (X Y : M2 F) :
    matrix (mul X Y) = matrix X * matrix Y := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [matrix,mul,Matrix.mul_apply,Fin.sum_univ_two]

theorem matrix_one {F : Type*} [Semiring F] : matrix (one : M2 F) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [matrix,one]

theorem matrix_det {F : Type*} [CommRing F] (X : M2 F) :
    (matrix X).det = determinant X := by
  simp [Matrix.det_fin_two,matrix,determinant]

theorem det_cast {F : Type*} [CommRing F] (X : M2 ℤ) :
    determinant (castBlock F X) = ((determinant X : ℤ) : F) := by
  simp [determinant,castBlock]

theorem matrix_power3 {F : Type*} [Semiring F] (X : M2 F) (u : Fin 3) :
    matrix (power3 X u) = (matrix X)^u.val := by
  fin_cases u
  · exact matrix_one
  · simp [power3]
  · simp [power3,matrix_mul,pow_two]

theorem cast_power3 {F : Type*} [Ring F] (X : M2 ℤ) (u : Fin 3) :
    castBlock F (power3 X u) = power3 (castBlock F X) u := by
  fin_cases u
  · exact cast_one
  · rfl
  · exact cast_mul X X

def AA (F : Type*) [Ring F] : Matrix (Fin 2) (Fin 2) F := matrix (castBlock F A)
def BB (F : Type*) [Ring F] : Matrix (Fin 2) (Fin 2) F := matrix (castBlock F B)

theorem matrix_word {F : Type*} [Ring F] (i : Fin 5) (u v : Fin 3) :
    matrix (castBlock F (word (i,u,v))) =
      AA F ^ u.val * (![1,BB F * AA F,BB F * AA F^2,BB F^2*AA F,BB F^2*AA F^2] i) * BB F ^ v.val := by
  unfold word
  simp only [cast_mul,matrix_mul,cast_power3,matrix_power3]
  unfold AA BB
  fin_cases i <;> simp [reps,cast_one,matrix_one,cast_mul,matrix_mul,pow_two]

theorem matrix_cubes {F : Type*} [Ring F] : AA F^3=1 ∧ BB F^3=1 := by
  constructor
  · have h := congrArg (fun X => matrix (castBlock F X)) cubeA
    simpa [cast_mul,matrix_mul,cast_one,matrix_one,AA,pow_succ] using h
  · have h := congrArg (fun X => matrix (castBlock F X)) cubeB
    simpa [cast_mul,matrix_mul,cast_one,matrix_one,BB,pow_succ] using h

theorem matrixsProjectivelyDistinct {F : Type*} [Field F] {p : ℕ} [CharP F p]
    (hp : Nat.Prime p) (h5 : 5 ≤ p) {x y : Fin 5 × Fin 3 × Fin 3} (hxy : x ≠ y) (z : F) :
    matrix (castBlock F (word x)) ≠ z • matrix (castBlock F (word y)) := by
  intro h
  apply projectiveDistinct (F:=F) hp h5 hxy
  refine ⟨z,?_,?_,?_,?_⟩
  · have h' := congrFun (congrFun h 0) 0
    simpa [matrix,Matrix.smul_apply] using h'
  · have h' := congrFun (congrFun h 0) 1
    simpa [matrix,Matrix.smul_apply] using h'
  · have h' := congrFun (congrFun h 1) 0
    simpa [matrix,Matrix.smul_apply] using h'
  · have h' := congrFun (congrFun h 1) 1
    simpa [matrix,Matrix.smul_apply] using h'

theorem word_matrix_det {F : Type*} [CommRing F] (x : Fin 5 × Fin 3 × Fin 3) :
    (matrix (castBlock F (word x))).det = 1 := by
  rw [matrix_det,det_cast,det_word]
  simp

def actualWord (F : Type*) [Ring F] (i : Fin 5) (u v : Fin 3) :=
  AA F ^ u.val * (![1,BB F * AA F,BB F * AA F^2,BB F^2*AA F,BB F^2*AA F^2] i) * BB F ^ v.val

theorem actualWordsCertificate {F : Type*} [Field F] {p : ℕ} [CharP F p]
    (hp : Nat.Prime p) (h5 : 5 ≤ p) :
    (∀ i u v, (actualWord F i u v).det = 1) ∧
    (∀ (i j : Fin 5) (u v u' v' : Fin 3),
      (i,u,v) ≠ (j,u',v') → ∀ z : F, actualWord F i u v ≠ z • actualWord F j u' v') := by
  constructor
  · intro i u v
    rw [actualWord,← matrix_word]
    exact word_matrix_det (i,u,v)
  · intro i j u v u' v' hij z
    unfold actualWord
    rw [← matrix_word,← matrix_word]
    exact matrixsProjectivelyDistinct hp h5 hij z

theorem nonScalarPowers {F : Type*} [Field F] {p : ℕ} [CharP F p]
    (hp : Nat.Prime p) (h5 : 5 ≤ p) (u : Fin 3) (hu : u ≠ 0) (z : F) :
    AA F^u.val ≠ z • (1 : Matrix (Fin 2) (Fin 2) F) ∧
    BB F^u.val ≠ z • (1 : Matrix (Fin 2) (Fin 2) F) := by
  have h := (actualWordsCertificate (F:=F) hp h5).2
  constructor
  · have hp' : ((0,u,0) : Fin 5 × Fin 3 × Fin 3) ≠ (0,0,0) :=
      fun he => hu (congrArg (fun x => x.2.1) he)
    simpa [actualWord] using h 0 0 u 0 0 0 hp' z
  · have hp' : ((0,0,u) : Fin 5 × Fin 3 × Fin 3) ≠ (0,0,0) :=
      fun he => hu (congrArg (fun x => x.2.2) he)
    simpa [actualWord] using h 0 0 0 u 0 0 hp' z

end FiveCosetsIntegral

namespace FiveCosetsLeading
variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

def corner (i j : n) : Matrix n n F := fun x y => if x=i ∧ y=j then 1 else 0

omit [Fintype n] in
theorem corner_nonzero (i j : n) : (corner i j : Matrix n n F) ≠ 0 := by
  intro h
  have h' := congrFun (congrFun h i) j
  simp [corner] at h'

theorem corner_mul (i j : n) (M : Matrix n n F) (x y : n) :
    ((corner i j : Matrix n n F) * M) x y = if x=i then M j y else 0 := by
  by_cases hx : x=i
  · subst x
    simp [Matrix.mul_apply,corner]
  · simp [Matrix.mul_apply,corner,hx]

theorem sandwich_corner (i j : n) (M : Matrix n n F) :
    corner i j * M * corner i j = M j i • corner i j := by
  ext x y
  rw [Matrix.mul_apply]
  simp only [corner_mul]
  by_cases hx : x=i <;> by_cases hy : y=j <;>
    simp [corner,hx,hy]

def coreProduct (i j : n) : List (Matrix n n F) → Matrix n n F
  | [] => corner i j
  | M :: L => corner i j * M * coreProduct i j L

theorem coreProduct_eq (i j : n) (L : List (Matrix n n F)) :
    coreProduct i j L = (L.map (fun M => M j i)).prod • corner i j := by
  induction L with
  | nil => simp [coreProduct]
  | cons M L ih =>
    rw [coreProduct, ih, Matrix.mul_smul, sandwich_corner]
    simp [List.prod_cons,smul_smul,mul_comm]

theorem coreProduct_nonzero (i j : n) (L : List (Matrix n n F))
    (h : ∀ M ∈ L, M j i ≠ 0) : coreProduct i j L ≠ 0 := by
  rw [coreProduct_eq]
  have hprod : (L.map (fun M => M j i)).prod ≠ 0 := by
    intro hz
    obtain ⟨M,hM,hzM⟩ := List.mem_map.mp (List.prod_eq_zero_iff.mp hz)
    exact h M hM hzM
  intro he
  have hentry := congrFun (congrFun he i) j
  exact hprod (by simpa [corner,Matrix.smul_apply] using hentry)

theorem endpointProduct_nonzero (i j : n) (L : List (Matrix n n F))
    (h : ∀ M ∈ L, M j i ≠ 0)
    (A B AI BI : Matrix n n F) (hA : AI*A=1) (hB : B*BI=1) :
    A * coreProduct i j L * B ≠ 0 := by
  intro he
  apply coreProduct_nonzero i j L h
  have he' : AI * (A * coreProduct i j L * B) * BI = 0 := by rw [he,mul_zero,zero_mul]
  calc
    coreProduct i j L = (AI*A) * coreProduct i j L * (B*BI) := by rw [hA,hB,one_mul,mul_one]
    _ = AI * (A * coreProduct i j L * B) * BI := by noncomm_ring
    _ = 0 := he'

end FiveCosetsLeading

#print axioms FiveCosets.residue_pow
#print axioms FiveCosets.residue_eq_zero
#print axioms FiveCosets.collision_reduce
#print axioms FiveCosets.wordsInjective
#print axioms FiveCosets.fullCosets
#print axioms FiveCosets.checkCount3
#print axioms FiveCosets.checkCount5
#print axioms FiveCosets.allWordsCard
#print axioms FiveCosets.checkIndicesSufficient
#print axioms FiveCosets.embeddingPreserves
#print axioms FiveCosets.suzukiBound
#print axioms FiveCosetsIntegral.cubeA
#print axioms FiveCosetsIntegral.cubeB
#print axioms FiveCosetsIntegral.pairCertificate
#print axioms FiveCosetsIntegral.cast_zero_abs
#print axioms FiveCosetsIntegral.gcd_divides_of_prop
#print axioms FiveCosetsIntegral.prime_not_dvd24
#print axioms FiveCosetsIntegral.projectiveDistinct
#print axioms FiveCosetsIntegral.cast_mul
#print axioms FiveCosetsIntegral.cast_one
#print axioms FiveCosetsIntegral.detA
#print axioms FiveCosetsIntegral.detB
#print axioms FiveCosetsIntegral.det_mul
#print axioms FiveCosetsIntegral.det_one
#print axioms FiveCosetsIntegral.det_word
#print axioms FiveCosetsIntegral.matrix_mul
#print axioms FiveCosetsIntegral.matrix_one
#print axioms FiveCosetsIntegral.matrix_det
#print axioms FiveCosetsIntegral.det_cast
#print axioms FiveCosetsIntegral.matrix_power3
#print axioms FiveCosetsIntegral.cast_power3
#print axioms FiveCosetsIntegral.matrix_word
#print axioms FiveCosetsIntegral.matrix_cubes
#print axioms FiveCosetsIntegral.matrixsProjectivelyDistinct
#print axioms FiveCosetsIntegral.word_matrix_det
#print axioms FiveCosetsIntegral.actualWordsCertificate
#print axioms FiveCosetsIntegral.nonScalarPowers
#print axioms FiveCosetsLeading.corner_nonzero
#print axioms FiveCosetsLeading.corner_mul
#print axioms FiveCosetsLeading.sandwich_corner
#print axioms FiveCosetsLeading.coreProduct_eq
#print axioms FiveCosetsLeading.coreProduct_nonzero
#print axioms FiveCosetsLeading.endpointProduct_nonzero
