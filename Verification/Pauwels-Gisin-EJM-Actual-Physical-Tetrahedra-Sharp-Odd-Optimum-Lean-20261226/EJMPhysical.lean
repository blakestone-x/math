import EJMFinite
open scoped BigOperators
namespace EJMPhysical
open EJMFinite
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

def next {n : ℕ} (i : Fin n) (hi : i.val+1<n) : Fin n := ⟨i.val+1,hi⟩
def sigma {n : ℕ} (z : Q n) : Q n := fun i => dot (suffix i) z
def tau {n : ℕ} (z : Q n) : Q n := fun i =>
  z i + if hi : i.val+1<n then z (next i hi) else 0

theorem sigma_step {n : ℕ} (z : Q n) (i : Fin n) :
    sigma z i = z i + if hi : i.val+1<n then sigma z (next i hi) else 0 := by
  unfold sigma dot suffix
  by_cases hi : i.val+1<n
  · rw [dif_pos hi]
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
    simp only [le_refl,if_pos,one_mul]
    congr 1
    rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i)]
    simp only [next,show ¬(i.val+1 ≤ i.val) by omega,if_false,zero_mul,add_zero]
    apply Finset.sum_congr rfl
    intro j hj
    have hne : j≠i := Finset.ne_of_mem_erase hj
    have hval : j.val≠i.val := fun h => hne (Fin.ext h)
    have he : i.val≤j.val ↔ i.val+1≤j.val := by omega
    simp [he]
  · rw [dif_neg hi,add_zero]
    rw [Finset.sum_eq_single i]
    · simp
    · intro j _ hne
      have hval : j.val≠i.val := fun h => hne (Fin.ext h)
      have hj := j.isLt
      simp [show ¬i.val≤j.val by omega]
    · simp

theorem tau_sigma {n : ℕ} (z : Q n) : tau (sigma z)=z := by
  funext i
  unfold tau
  rw [sigma_step z i]
  by_cases hi : i.val+1<n
  · rw [dif_pos hi,add_assoc,f2_add_self,add_zero]
  · simp [hi]

theorem sigma_injective {n : ℕ} : Function.Injective (@sigma n) := by
  intro x y h
  exact (tau_sigma x).symm.trans ((congrArg tau h).trans (tau_sigma y))

theorem tau_injective {n : ℕ} : Function.Injective (@tau n) := by
  intro x y h
  have haux : ∀ k : ℕ, ∀ i : Fin n, n-i.val=k → x i=y i := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro i hk
      have hh := congrFun h i
      unfold tau at hh
      by_cases hi : i.val+1<n
      · rw [dif_pos hi,dif_pos hi] at hh
        have hrec := ih (n-(next i hi).val) (by unfold next; simp; omega) (next i hi) rfl
        rw [hrec] at hh
        exact add_right_cancel hh
      · simpa [hi] using hh
  funext i
  exact haux _ i rfl

theorem sigma_tau {n : ℕ} (z : Q n) : sigma (tau z)=z := by
  apply tau_injective
  rw [tau_sigma]

def suffixEquiv (n : ℕ) : Q n ≃ Q n where
  toFun := sigma
  invFun := tau
  left_inv := tau_sigma
  right_inv := sigma_tau

theorem sigma_add {n : ℕ} (z t : Q n) : sigma (z+t)=sigma z+sigma t := by
  funext i
  exact dot_add_right _ _ _

theorem tau_add {n : ℕ} (z t : Q n) : tau (z+t)=tau z+tau t := by
  funext i
  unfold tau
  by_cases hi : i.val+1<n
  · simp only [hi,dif_pos,Pi.add_apply]
    ring
  · simp [hi]

def Amp (n : ℕ) := Q n → ℂ
def X {n : ℕ} (a : Q n) (f : Amp n) : Amp n := fun z => f (z+a)
def Z {n : ℕ} (b : Q n) (f : Amp n) : Amp n := fun z => (char b z:ℂ)*f z
def scalar {n : ℕ} (c : ℂ) (f : Amp n) : Amp n := fun z => c*f z
def H {n : ℕ} (l : Fin n) (f : Amp n) : Amp n := fun z =>
  ((Real.sqrt 2:ℝ):ℂ)⁻¹*(X (unit l) f z+Z (unit l) f z)
def P {n : ℕ} (r : Row n) (f : Amp n) : Amp n :=
  scalar (Complex.I^r.k) (X r.a (Z r.b f))

theorem dot_comm {n : ℕ} (a b : Q n) : dot a b=dot b a := by
  unfold dot
  apply Finset.sum_congr rfl
  intro i hi
  ring
theorem char_unit {n : ℕ} (j : Fin n) (z : Q n) :
    char (unit j) z=sign2 (z j) := by
  unfold char sign2
  rw [dot_comm,dot_unit]

theorem sign_square (x : ZMod 2) : (sign2 x:ℂ)*(sign2 x:ℂ)=1 := by
  by_cases h : x=0 <;> simp [sign2,h]

theorem char_self_unit {n : ℕ} (j : Fin n) : char (unit j) (unit j)=-1 := by
  rw [char_unit,unit_self]
  decide

theorem X_shift {n : ℕ} (a b : Q n) (f : Amp n) :
    X a (X b f)=X (a+b) f := by
  funext z
  simp [X,add_assoc]

theorem Z_comp {n : ℕ} (a b : Q n) (f : Amp n) :
    Z a (Z b f)=Z (a+b) f := by
  funext z
  simp [Z,char_add_left,mul_assoc]

theorem XZ_swap {n : ℕ} (a b : Q n) (f : Amp n) :
    X a (Z b f)=scalar (char b a:ℂ) (Z b (X a f)) := by
  funext z
  simp [X,Z,scalar,char_add]
  ring

theorem H_scalar {n : ℕ} (l : Fin n) (c : ℂ) (f : Amp n) :
    H l (scalar c f)=scalar c (H l f) := by
  funext z
  simp [H,scalar,X,Z]
  ring

theorem H_X_last {n : ℕ} (l : Fin n) (f : Amp n) :
    H l (X (unit l) f)=Z (unit l) (H l f) := by
  funext z
  have hsq := sign_square (z l)
  have hshift : z+unit l+unit l=z := by rw [add_assoc,cube_add_self,add_zero]
  simp only [H,X,Z,hshift,char_unit]
  linear_combination -(((Real.sqrt 2:ℝ):ℂ)⁻¹ * f z)*hsq

theorem H_Z_last {n : ℕ} (l : Fin n) (f : Amp n) :
    H l (Z (unit l) f)=X (unit l) (H l f) := by
  funext z
  have hsq := sign_square (z l)
  have hshift : z+unit l+unit l=z := by rw [add_assoc,cube_add_self,add_zero]
  simp only [H,X,Z,hshift,char_unit]
  linear_combination (((Real.sqrt 2:ℝ):ℂ)⁻¹ * f z)*hsq

theorem H_X_other {n : ℕ} (l : Fin n) (a : Q n) (f : Amp n) (ha : a l=0) :
    H l (X a f)=X a (H l f) := by
  funext z
  simp only [H,X,Z,char_add,char_unit,ha,sign2,if_pos,mul_one]
  rw [show z+unit l+a=z+a+unit l by abel]

theorem H_Z_other {n : ℕ} (l : Fin n) (b : Q n) (f : Amp n) (hb : b l=0) :
    H l (Z b f)=Z b (H l f) := by
  funext z
  have hchar : char b (unit l)=1 := by simp [char,dot_unit,hb]
  simp only [H,X,Z,char_add,hchar,mul_one,Int.cast_mul]
  ring

theorem H_involutive {n : ℕ} (l : Fin n) (f : Amp n) : H l (H l f)=f := by
  funext z
  have hsq : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by
    norm_cast
    exact Real.sq_sqrt (by norm_num)
  have hnon : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hsq; norm_num at hsq
  have hsign := sign_square (z l)
  have hshift : z+unit l+unit l=z := by rw [add_assoc,cube_add_self,add_zero]
  simp only [H,X,Z,hshift,char_add,char_self_unit,Int.cast_mul,Int.cast_neg,Int.cast_one,
    mul_neg_one,char_unit]
  have hone : sign2 (unit l l) = -1 := by rw [unit_self]; decide
  rw [hone]
  push_cast
  field_simp
  linear_combination f z * hsign - f z * hsq

def S {n : ℕ} (f : Amp n) : Amp n := fun z => f (tau z)
def Sdag {n : ℕ} (f : Amp n) : Amp n := fun z => f (sigma z)
def U {n : ℕ} (hn : 2 ≤ n) (f : Amp n) : Amp n := S (H (lastN n hn) f)
def Udag {n : ℕ} (hn : 2 ≤ n) (f : Amp n) : Amp n := H (lastN n hn) (Sdag f)

theorem Sdag_S {n : ℕ} (f : Amp n) : Sdag (S f)=f := by
  funext z
  simp [Sdag,S,tau_sigma]
theorem S_Sdag {n : ℕ} (f : Amp n) : S (Sdag f)=f := by
  funext z
  simp [Sdag,S,sigma_tau]

theorem Udag_U {n : ℕ} (hn : 2 ≤ n) (f : Amp n) : Udag hn (U hn f)=f := by
  simp [Udag,U,Sdag_S,H_involutive]
theorem U_Udag {n : ℕ} (hn : 2 ≤ n) (f : Amp n) : U hn (Udag hn f)=f := by
  simp [Udag,U,S_Sdag,H_involutive]

theorem Sdag_X {n : ℕ} (a : Q n) (f : Amp n) :
    Sdag (X a (S f))=X (tau a) f := by
  funext z
  simp [Sdag,X,S,tau_add,tau_sigma]
theorem Sdag_Z_unit {n : ℕ} (j : Fin n) (f : Amp n) :
    Sdag (Z (unit j) (S f))=Z (suffix j) f := by
  funext z
  simp only [Sdag,Z,S,tau_sigma,char_unit,sigma,sign2]
  rfl

theorem tau_unit {n : ℕ} (hn : 2 ≤ n) (j : Fin n) :
    tau (unit j)=v n hn j + if j.val+1=n then unit (lastN n hn) else 0 := by
  funext i
  have hj := j.isLt
  have hi := i.isLt
  unfold tau v
  by_cases h0 : j.val=0
  · have hnot : j.val+1≠n := by omega
    have h1n : 1≠n := by omega
    simp only [h0,if_pos,if_neg hnot,if_neg h1n,Pi.add_apply,Pi.zero_apply,add_zero]
    by_cases h : i.val+1<n
    · rw [dif_pos h]
      have hne : next i h≠j := by intro he; have hv := congrArg Fin.val he; unfold next at hv; simp at hv; omega
      simp [unit_other hne]
    · simp [h]
  · by_cases hl : j.val+1=n
    · have hej : j=lastN n hn := Fin.ext (by unfold lastN; simp; omega)
      rw [if_neg h0,if_pos hl,if_pos hl,← hej]
      by_cases h : i.val+1<n
      · rw [dif_pos h]
        have he : next i h=j ↔ i=penultN n hn := by
          constructor <;> intro hh
          · apply Fin.ext
            have hv := congrArg Fin.val hh
            unfold next at hv; simp at hv
            unfold penultN; simp; omega
          · apply Fin.ext
            have hv := congrArg Fin.val hh
            unfold penultN at hv; simp at hv
            unfold next; simp; omega
        simp only [unit,Pi.add_apply,he]
        ring
      · rw [dif_neg h]
        have hne : i≠penultN n hn := by intro hh; have hv := congrArg Fin.val hh; unfold penultN at hv; simp at hv; omega
        simp [unit_other hne]
    · rw [if_neg h0,if_neg hl,if_neg hl]
      by_cases h : i.val+1<n
      · rw [dif_pos h]
        have he : next i h=j ↔ i=(⟨j.val-1,by omega⟩:Fin n) := by
          constructor <;> intro hh
          · apply Fin.ext
            have hv := congrArg Fin.val hh
            unfold next at hv; simp at hv
            simp; omega
          · apply Fin.ext
            have hv := congrArg Fin.val hh
            simp at hv
            unfold next; simp; omega
        simp only [unit,Pi.add_apply,Pi.zero_apply,he,add_zero]
        ring
      · rw [dif_neg h]
        have hne : i≠(⟨j.val-1,by omega⟩:Fin n) := by intro hh; have hv := congrArg Fin.val hh; simp at hv; omega
        simp [unit_other hne]

theorem v_last_zero {n : ℕ} (hn : 2 ≤ n) (j : Fin n) : v n hn j (lastN n hn)=0 := by
  have hj := j.isLt
  unfold v
  by_cases h0 : j.val=0
  · rw [if_pos h0]
    apply unit_other
    intro he
    have hv := congrArg Fin.val he
    unfold lastN at hv; simp at hv; omega
  · rw [if_neg h0]
    by_cases hl : j.val+1=n
    · rw [if_pos hl]
      apply unit_other
      intro he
      have hv := congrArg Fin.val he
      unfold lastN penultN at hv; simp at hv; omega
    · rw [if_neg hl]
      have h1 : lastN n hn≠j := by intro he; have hv := congrArg Fin.val he; unfold lastN at hv; simp at hv; omega
      have h2 : lastN n hn≠(⟨j.val-1,by omega⟩:Fin n) := by intro he; have hv := congrArg Fin.val he; unfold lastN at hv; simp at hv; omega
      simp [unit_other h1,unit_other h2]

theorem suffix_decomp {n : ℕ} (hn : 2 ≤ n) (j : Fin n) :
    suffix j=w j+unit (lastN n hn) := by
  funext i
  have hi := i.isLt
  have hj := j.isLt
  by_cases h : i=lastN n hn
  · subst i
    simp [suffix,w,unit,lastN,show j.val≤n-1 by omega,show ¬(n-1+1<n) by omega]
  · have hv : i.val+1<n := by
      by_contra hh
      apply h
      apply Fin.ext
      unfold lastN; simp; omega
    simp [suffix,w,hv,unit_other h]

theorem w_last_zeroN {n : ℕ} (hn : 2 ≤ n) (j : Fin n) :
    w j (lastN n hn)=0 := by
  simp [w,lastN,show ¬(n-1+1<n) by omega]

theorem S_X_phys {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (f : Amp n) :
    Udag hn (X (unit j) (U hn f))=P (row n hn j Axis.X) f := by
  rw [Udag,U,Sdag_X,tau_unit hn]
  by_cases hl : j.val+1=n
  · simp only [hl,if_pos,row,P,Int.reduceNeg, zpow_zero, scalar,one_mul]
    rw [← X_shift,H_X_other _ _ _ (v_last_zero hn j),H_X_last,H_involutive]
    funext z
    simp [scalar]
  · simp only [hl,if_false,add_zero,row,P,zpow_zero,scalar,one_mul]
    rw [H_X_other _ _ _ (v_last_zero hn j),H_involutive]
    funext z
    simp [scalar,X,Z,char_zero_left]

theorem S_Z_phys {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (f : Amp n) :
    Udag hn (Z (unit j) (U hn f))=P (row n hn j Axis.Z) f := by
  rw [Udag,U,Sdag_Z_unit,suffix_decomp hn,← Z_comp,H_Z_other _ _ _ (w_last_zeroN hn j),H_Z_last,H_involutive]
  simp only [row,P,zpow_zero,scalar,one_mul]
  have hchar : char (w j) (unit (lastN n hn))=1 := by simp [char,dot_unit,w_last_zeroN]
  rw [XZ_swap,hchar]
  funext z
  simp [scalar]

def physical {n : ℕ} (j : Fin n) (axis : Axis) (f : Amp n) : Amp n :=
  match axis with
  | Axis.X => X (unit j) f
  | Axis.Z => Z (unit j) f
  | Axis.Y => scalar Complex.I (X (unit j) (Z (unit j) f))

theorem Sdag_scalar {n : ℕ} (c : ℂ) (f : Amp n) : Sdag (scalar c f)=scalar c (Sdag f) := rfl
theorem Udag_scalar {n : ℕ} (hn : 2 ≤ n) (c : ℂ) (f : Amp n) :
    Udag hn (scalar c f)=scalar c (Udag hn f) := by
  rw [Udag,Sdag_scalar,H_scalar]
  rfl

theorem P_Y_comp {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (f : Amp n) :
    scalar Complex.I (P (row n hn j Axis.X) (P (row n hn j Axis.Z) f)) =
      P (row n hn j Axis.Y) f := by
  by_cases hl : j.val+1=n
  · have hj : j=lastN n hn := Fin.ext (by unfold lastN; simp; omega)
    have hw : w j=0 := by
      subst j
      funext i
      have hi := i.isLt
      simp [w,lastN,show ¬(n-1 ≤ i.val ∧ i.val+1 < n) by omega]
    have hI : Complex.I^(-1:ℤ) = -Complex.I := by
      rw [zpow_neg_one]
      field_simp
      rw [Complex.I_sq]
      ring
    funext z
    simp only [P,row,hl,if_pos,zpow_zero,hw,scalar,one_mul,X,Z,char_zero_left,Int.cast_one,mul_one,
      hI,char_add,char_self_unit,Int.cast_mul]
    ring
  · funext z
    simp only [P,row,hl,if_false,zpow_zero,zpow_one,scalar,one_mul,X,Z,char_zero_left,Int.cast_one,mul_one,add_assoc]

theorem physical_pullback {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (axis : Axis) (f : Amp n) :
    Udag hn (physical j axis (U hn f))=P (row n hn j axis) f := by
  cases axis
  · exact S_X_phys hn j f
  · exact S_Z_phys hn j f
  · change Udag hn (scalar Complex.I (X (unit j) (Z (unit j) (U hn f))))=_
    rw [Udag_scalar]
    have hz : Z (unit j) (U hn f)=U hn (P (row n hn j Axis.Z) f) := by
      rw [← S_Z_phys hn j f,U_Udag]
    rw [hz,S_X_phys,P_Y_comp]

/-- CNOT with the higher neighbouring bit as control, lower as target. -/
def cnot {n : ℕ} (j : Fin n) (hj : j.val+1<n) (z : Q n) : Q n :=
  fun i => z i + if i=j then z (next j hj) else 0

def chain {n : ℕ} : ℕ → Q n → Q n
  | 0,z => z
  | k+1,z => if hk : k+2≤n then
      cnot (⟨n-2-k,by omega⟩ : Fin n) (by simp; omega) (chain k z)
      else chain k z

theorem chain_partial {n : ℕ} (k : ℕ) (hk : k<n) (z : Q n) (i : Fin n) :
    chain k z i = if n-1-k ≤ i.val then sigma z i else z i := by
  induction k generalizing i with
  | zero =>
    simp only [chain,Nat.sub_zero]
    split
    · rename_i hi
      rw [sigma_step]
      have hnot : ¬i.val+1<n := by have hh := i.isLt; omega
      simp [hnot]
    · rfl
  | succ k ih =>
    have hkn : k<n := by omega
    have hbound : k+2≤n := by omega
    simp only [chain,dif_pos hbound,cnot]
    let j : Fin n := ⟨n-2-k,by omega⟩
    change chain k z i + (if i=j then chain k z (next j (by dsimp [j]; omega)) else 0) = _
    by_cases he : i=j
    · subst i
      have hj : ¬(n-1-k ≤ j.val) := by dsimp [j]; omega
      have hj' : n-1-(k+1) ≤ j.val := by dsimp [j]; omega
      have hnext : n-1-k ≤ (next j (by dsimp [j]; omega)).val := by dsimp [next,j]; omega
      rw [if_pos rfl,ih hkn j,if_neg hj,if_pos hj',ih hkn (next j (by dsimp [j]; omega)),if_pos hnext]
      rw [sigma_step z j]
      have hnextj : j.val+1<n := by dsimp [j]; omega
      rw [dif_pos hnextj]
    · rw [if_neg he,add_zero,ih hkn i]
      have hnval : i.val≠j.val := fun h => he (Fin.ext h)
      have hiff : (n-1-k ≤ i.val) ↔ n-1-(k+1) ≤ i.val := by dsimp [j] at hnval; omega
      simp [hiff]

theorem chain_eq_sigma {n : ℕ} (hn : 2 ≤ n) (z : Q n) : chain (n-1) z=sigma z := by
  funext i
  rw [chain_partial _ (by omega),Nat.sub_self]
  simp

/-- Amplitude permutation induced by the actual ordered CNOT chain,
    with rightmost gate first. -/
theorem S_chain {n : ℕ} (hn : 2 ≤ n) (f : Amp n) (z : Q n) :
    S f (chain (n-1) z)=f z := by
  rw [chain_eq_sigma hn]
  exact congrArg f (tau_sigma z)

def inner {n : ℕ} (f g : Amp n) : ℂ :=
  (∑ z,(starRingEnd ℂ) (f z)*g z)/(Fintype.card (Q n):ℂ)

theorem S_inner {n : ℕ} (f g : Amp n) : inner (S f) (S g)=inner f g := by
  unfold inner S
  have hh := Equiv.sum_comp (suffixEquiv n).symm (fun z => (starRingEnd ℂ) (f z)*g z)
  exact congrArg (fun x : ℂ => x/(Fintype.card (Q n):ℂ)) hh

theorem H_inner {n : ℕ} (l : Fin n) (f g : Amp n) : inner (H l f) (H l g)=inner f g := by
  let a : Q n := unit l
  let α : ℂ := ((Real.sqrt 2:ℝ):ℂ)⁻¹
  have hreal : (starRingEnd ℂ) α=α := by simp [α]
  have hhalf : α*α=1/2 := by
    have hsq : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
    have hnon : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hsq; norm_num at hsq
    dsimp [α]
    field_simp
    linear_combination -hsq
  have hchar : ∀ z : Q n, (char a (z+a):ℂ) = -(char a z:ℂ) := by
    intro z
    rw [char_add]
    simp [a,char_self_unit]
  have hh : ∀ z : Q n, (starRingEnd ℂ) (H l f z)*H l g z =
      (1/2:ℂ)*((starRingEnd ℂ) (f (z+a))*g (z+a)+(starRingEnd ℂ) (f z)*g z+
      (char a z:ℂ)*((starRingEnd ℂ) (f (z+a))*g z+(starRingEnd ℂ) (f z)*g (z+a))) := by
    intro z
    change (starRingEnd ℂ) (α*(f (z+a)+(char a z:ℂ)*f z))*
      (α*(g (z+a)+(char a z:ℂ)*g z))=_
    rw [map_mul,hreal,map_add,map_mul]
    simp only [map_intCast]
    have hsq : (char a z:ℂ)*(char a z:ℂ)=1 := by rw [show a=unit l from rfl,char_unit]; exact sign_square _
    calc
      _ = (α*α)*((starRingEnd ℂ) (f (z+a))*g (z+a)+
        ((char a z:ℂ)*(char a z:ℂ))*((starRingEnd ℂ) (f z)*g z)+
        (char a z:ℂ)*((starRingEnd ℂ) (f (z+a))*g z+(starRingEnd ℂ) (f z)*g (z+a))) := by ring
      _ = _ := by rw [hhalf,hsq,one_mul]
  let d : Q n → ℂ := fun z => (starRingEnd ℂ) (f z)*g z
  let cross : Q n → ℂ := fun z =>
    (char a z:ℂ)*((starRingEnd ℂ) (f (z+a))*g z+(starRingEnd ℂ) (f z)*g (z+a))
  have hc : ∀ z, cross (z+a) = -cross z := by
    intro z
    have he : z+a+a=z := by rw [add_assoc,cube_add_self,add_zero]
    dsimp [cross]
    rw [hchar,he]
    ring
  have hzero : ∑ z,cross z=0 := by
    have ht := Equiv.sum_comp (Equiv.addRight a) cross
    change (∑ z,cross (z+a))=∑ z,cross z at ht
    simp_rw [hc] at ht
    rw [Finset.sum_neg_distrib] at ht
    linear_combination -(1/2:ℂ)*ht
  have hd := Equiv.sum_comp (Equiv.addRight a) d
  change (∑ z,d (z+a))=∑ z,d z at hd
  unfold inner
  congr 1
  simp_rw [hh]
  rw [← Finset.mul_sum,Finset.sum_add_distrib,Finset.sum_add_distrib]
  change (1/2:ℂ)*((∑ z,d (z+a))+(∑ z,d z)+∑ z,cross z)=∑ z,d z
  rw [hd,hzero]
  ring

theorem U_inner {n : ℕ} (hn : 2 ≤ n) (f g : Amp n) : inner (U hn f) (U hn g)=inner f g := by
  rw [U,U,S_inner,H_inner]

theorem P_rawExpectation {n : ℕ} (r : Row n) (s : Q n → Bool) (θ : ℝ) :
    inner (perturbedAmp s θ) (P r (perturbedAmp s θ))=rawExpectation r s θ := by
  unfold inner rawExpectation
  congr 1
  apply Finset.sum_congr rfl
  intro z hz
  have hphase :
      (starRingEnd ℂ) (Complex.exp (((bit (s z):ℝ)*θ:ℝ)*Complex.I))*
      Complex.exp (((bit (s (z+r.a)):ℝ)*θ:ℝ)*Complex.I) = phase s r.a z θ := by
    rw [← Complex.exp_conj,← Complex.exp_add]
    congr 1
    simp [phase,delta,Complex.conj_I]
    ring
  simp only [P,scalar,X,Z,perturbedAmp,rawTerm,map_mul]
  calc
    _ = ((starRingEnd ℂ) (uZero z)*Complex.I^r.k*(char r.b (z+r.a):ℂ)*uZero (z+r.a))*
      ((starRingEnd ℂ) (Complex.exp (((bit (s z):ℝ)*θ:ℝ)*Complex.I))*
        Complex.exp (((bit (s (z+r.a)):ℝ)*θ:ℝ)*Complex.I)) := by ring
    _ = _ := by rw [hphase]

theorem physical_expectation_eq {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (axis : Axis)
    (s : Q n → Bool) (θ : ℝ) :
    inner (U hn (perturbedAmp s θ)) (physical j axis (U hn (perturbedAmp s θ))) =
      rawExpectation (row n hn j axis) s θ := by
  have he : physical j axis (U hn (perturbedAmp s θ)) =
      U hn (P (row n hn j axis) (perturbedAmp s θ)) := by
    rw [← physical_pullback hn j axis,U_Udag]
  rw [he,U_inner,P_rawExpectation]

theorem physical_all_n_cosine (n : ℕ) (hn : 5 ≤ n) :
    ∃ s : Q n → Bool, s 0=false ∧ ∀ (j : Fin n) (axis : Axis),
      ∃ η : ℝ, (η=1 ∨ η=-1) ∧ ∀ θ : ℝ,
      inner (U (by omega) (perturbedAmp s θ)) (physical j axis (U (by omega) (perturbedAmp s θ))) =
        (((2*η*Real.cos θ)/(2^n):ℝ):ℂ) := by
  obtain ⟨s,h0,h⟩ := all_n_normalized_signed_cosine n hn
  exact ⟨s,h0,fun j axis => by
    obtain ⟨η,hη,hθ⟩ := h j axis
    exact ⟨η,hη,fun θ => (physical_expectation_eq (by omega) j axis s θ).trans (hθ θ)⟩⟩

theorem physical_orbit_orthogonal {n : ℕ} (hn : 2 ≤ n) (s : Q n → Bool) (θ : ℝ) (c d : Q n) :
    inner (U hn (orbitAmp s θ c)) (U hn (orbitAmp s θ d)) = if c=d then 1 else 0 := by
  rw [U_inner]
  exact normalized_phase_orbit_orthogonal s θ c d

theorem suffix_adjacent {n : ℕ} (j : Fin n) (hj : j.val+1<n) :
    suffix j+suffix (next j hj)=unit j := by
  funext i
  have hi := i.isLt
  by_cases he : i=j
  · subst i
    simp [suffix,next,unit]
  · have hneq : i.val≠j.val := fun h => he (Fin.ext h)
    by_cases hh : j.val ≤ i.val
    · have hh' : j.val+1 ≤ i.val := by omega
      simp [suffix,next,unit,he,hh,hh',f2_add_self]
    · have hh' : ¬(j.val+1 ≤ i.val) := by omega
      simp [suffix,next,unit,he,hh,hh']

theorem adjacent_Z_generator {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (hj : j.val+1<n) (f : Amp n) :
    Udag hn (Z (unit j) (Z (unit (next j hj)) (U hn f)))=Z (unit j) f := by
  rw [Udag,U]
  have hz : Z (unit (next j hj)) (S (H (lastN n hn) f)) =
      S (Z (suffix (next j hj)) (H (lastN n hn) f)) := by
    rw [← Sdag_Z_unit,S_Sdag]
  rw [hz,Sdag_Z_unit,Z_comp,suffix_adjacent]
  have hne : lastN n hn≠j := by intro he; have hv := congrArg Fin.val he; unfold lastN at hv; simp at hv; omega
  rw [H_Z_other _ _ _ (unit_other hne),H_involutive]

def allOnes (n : ℕ) : Q n := fun _ => 1

theorem tau_allOnes {n : ℕ} (hn : 2 ≤ n) :
    tau (allOnes n)=unit (lastN n hn) := by
  funext i
  have hi := i.isLt
  by_cases h : i.val+1<n
  · have hne : i≠lastN n hn := by intro he; have hv := congrArg Fin.val he; unfold lastN at hv; simp at hv; omega
    simp [tau,allOnes,h,f2_add_self,unit_other hne]
  · have he : i=lastN n hn := Fin.ext (by unfold lastN; simp; omega)
    simp [tau,allOnes,h,he,unit_self,lastN,show ¬(n-1+1<n) by omega]

theorem global_X_generator {n : ℕ} (hn : 2 ≤ n) (f : Amp n) :
    Udag hn (X (allOnes n) (U hn f))=Z (unit (lastN n hn)) f := by
  rw [Udag,U,Sdag_X,tau_allOnes hn,H_X_last,H_involutive]

/-- The n physical generators from the source, one indexed by each bit. -/
def generator {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (f : Amp n) : Amp n :=
  if hj : j.val+1<n then Z (unit j) (Z (unit (next j hj)) f)
  else X (allOnes n) f

theorem generator_pullback {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (f : Amp n) :
    Udag hn (generator hn j (U hn f)) = Z (unit j) f := by
  unfold generator
  by_cases hj : j.val+1<n
  · rw [dif_pos hj,adjacent_Z_generator hn j hj]
  · rw [dif_neg hj,global_X_generator]
    have he : j=lastN n hn := Fin.ext (by have hi := j.isLt; unfold lastN; simp; omega)
    rw [he]

def generatorWord {n : ℕ} (hn : 2 ≤ n) : List (Fin n) → Amp n → Amp n
  | [],f => f
  | j::js,f => generator hn j (generatorWord hn js f)

theorem generatorWord_pullback {n : ℕ} (hn : 2 ≤ n) (js : List (Fin n)) (f : Amp n) :
    Udag hn (generatorWord hn js (U hn f)) =
      Z (js.map unit |>.sum) f := by
  induction js with
  | nil =>
    rw [generatorWord,Udag_U]
    funext z
    simp [Z,char_zero_left]
  | cons j js ih =>
    rw [generatorWord]
    have he : generatorWord hn js (U hn f)=U hn (Z (js.map unit |>.sum) f) := by
      rw [← ih,U_Udag]
    rw [he,generator_pullback,Z_comp]
    rfl

def activeIndices {n : ℕ} (c : Q n) : Finset (Fin n) :=
  Finset.univ.filter (fun j => c j=1)

theorem active_sum {n : ℕ} (c : Q n) :
    ((activeIndices c).toList.map unit).sum=c := by
  classical
  rw [← List.sum_toFinset unit (activeIndices c).nodup_toList,Finset.toList_toFinset]
  funext i
  rw [Finset.sum_apply]
  by_cases h : c i=1
  · rw [Finset.sum_eq_single i]
    · rw [unit_self,h]
    · intro j hj hne
      exact unit_other (Ne.symm hne)
    · simp [activeIndices,h]
  · have h0 : c i=0 := by
      have hh : ∀ x : ZMod 2,x=0 ∨ x=1 := by decide +kernel
      exact (hh (c i)).resolve_right h
    rw [h0]
    apply Finset.sum_eq_zero
    intro j hj
    have hne : i≠j := by intro he; subst j; exact h ((Finset.mem_filter.mp hj).2)
    exact unit_other hne

theorem physical_orbit_is_generatorWord {n : ℕ} (hn : 2 ≤ n) (s : Q n → Bool) (θ : ℝ) (c : Q n) :
    generatorWord hn (activeIndices c).toList (U hn (perturbedAmp s θ)) =
      U hn (orbitAmp s θ c) := by
  have he := generatorWord_pullback hn (activeIndices c).toList (perturbedAmp s θ)
  rw [active_sum] at he
  have hh := congrArg (U hn) he
  simpa [U_Udag,Z,orbitAmp] using hh

theorem physical_generator_orbit_orthogonal {n : ℕ} (hn : 2 ≤ n)
    (s : Q n → Bool) (θ : ℝ) (c d : Q n) :
    inner (generatorWord hn (activeIndices c).toList (U hn (perturbedAmp s θ)))
      (generatorWord hn (activeIndices d).toList (U hn (perturbedAmp s θ))) =
      if c=d then 1 else 0 := by
  rw [physical_orbit_is_generatorWord,physical_orbit_is_generatorWord]
  exact physical_orbit_orthogonal hn s θ c d

end
end EJMPhysical

#print axioms EJMPhysical.sigma_step
#print axioms EJMPhysical.tau_sigma
#print axioms EJMPhysical.sigma_injective
#print axioms EJMPhysical.tau_injective
#print axioms EJMPhysical.sigma_tau
#print axioms EJMPhysical.sigma_add
#print axioms EJMPhysical.tau_add
#print axioms EJMPhysical.dot_comm
#print axioms EJMPhysical.char_unit
#print axioms EJMPhysical.sign_square
#print axioms EJMPhysical.char_self_unit
#print axioms EJMPhysical.X_shift
#print axioms EJMPhysical.Z_comp
#print axioms EJMPhysical.XZ_swap
#print axioms EJMPhysical.H_scalar
#print axioms EJMPhysical.H_X_last
#print axioms EJMPhysical.H_Z_last
#print axioms EJMPhysical.H_X_other
#print axioms EJMPhysical.H_Z_other
#print axioms EJMPhysical.H_involutive
#print axioms EJMPhysical.Sdag_S
#print axioms EJMPhysical.S_Sdag
#print axioms EJMPhysical.Udag_U
#print axioms EJMPhysical.U_Udag
#print axioms EJMPhysical.Sdag_X
#print axioms EJMPhysical.Sdag_Z_unit
#print axioms EJMPhysical.tau_unit
#print axioms EJMPhysical.v_last_zero
#print axioms EJMPhysical.suffix_decomp
#print axioms EJMPhysical.w_last_zeroN
#print axioms EJMPhysical.S_X_phys
#print axioms EJMPhysical.S_Z_phys
#print axioms EJMPhysical.Sdag_scalar
#print axioms EJMPhysical.Udag_scalar
#print axioms EJMPhysical.P_Y_comp
#print axioms EJMPhysical.physical_pullback
#print axioms EJMPhysical.chain_partial
#print axioms EJMPhysical.chain_eq_sigma
#print axioms EJMPhysical.S_chain
#print axioms EJMPhysical.S_inner
#print axioms EJMPhysical.H_inner
#print axioms EJMPhysical.U_inner
#print axioms EJMPhysical.P_rawExpectation
#print axioms EJMPhysical.physical_expectation_eq
#print axioms EJMPhysical.physical_all_n_cosine
#print axioms EJMPhysical.physical_orbit_orthogonal
#print axioms EJMPhysical.suffix_adjacent
#print axioms EJMPhysical.adjacent_Z_generator
#print axioms EJMPhysical.tau_allOnes
#print axioms EJMPhysical.global_X_generator
#print axioms EJMPhysical.generator_pullback
#print axioms EJMPhysical.generatorWord_pullback
#print axioms EJMPhysical.active_sum
#print axioms EJMPhysical.physical_orbit_is_generatorWord
#print axioms EJMPhysical.physical_generator_orbit_orthogonal
