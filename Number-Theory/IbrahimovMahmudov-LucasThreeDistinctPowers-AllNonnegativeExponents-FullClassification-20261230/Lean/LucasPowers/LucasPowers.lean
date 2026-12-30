import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Log
import Mathlib.Data.Int.DivMod
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace LucasPowers
open Int

def L : ℕ → ℤ
  | 0 => 2
  | 1 => 1
  | n+2 => L (n+1)+L n

def P (x σ : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => x
  | n+2 => x*P x σ (n+1)-σ*P x σ n

theorem L_pos (n : ℕ) : 0<L n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ n =>
        rw [L]
        exact add_pos (ih _ (by omega)) (ih _ (by omega))

theorem L_strict_step (n : ℕ) (hn : 1≤n) : L n<L (n+1) := by
  obtain ⟨k,rfl⟩ : ∃ k,n=k+1 := ⟨n-1,by omega⟩
  rw [L]
  have := L_pos k
  omega

theorem L_lt (i m : ℕ) (h : i<m) (hm : 2≤m) : L i<L m := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h2 : m=1
    · subst m
      have hi : i=0 ∨ i=1 := by omega
      rcases hi with rfl|rfl <;> decide
    · have hm2 : 2≤m := by omega
      by_cases he : i=m
      · subst i; exact L_strict_step m (by omega)
      · exact lt_trans (ih (by omega) hm2) (L_strict_step m (by omega))

noncomputable def α : ℝ := (1+Real.sqrt 5)/2
noncomputable def β : ℝ := (1-Real.sqrt 5)/2

theorem alpha_beta_add : α+β=1 := by unfold α β; ring

theorem alpha_beta_mul : α*β=-1 := by
  unfold α β
  have hh := Real.sq_sqrt (by norm_num : 0≤(5:ℝ))
  nlinarith only [hh]

theorem alpha_sq : α^2=α+1 := by
  unfold α
  have hh := Real.sq_sqrt (by norm_num : 0≤(5:ℝ))
  nlinarith only [hh]

theorem beta_sq : β^2=β+1 := by
  unfold β
  have hh := Real.sq_sqrt (by norm_num : 0≤(5:ℝ))
  nlinarith only [hh]

theorem binet (n : ℕ) : (L n:ℝ)=α^n+β^n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => norm_num [L]
    | succ n =>
      cases n with
      | zero => simpa [L] using alpha_beta_add.symm
      | succ n =>
        rw [L,Int.cast_add,ih (n+1) (by omega),ih n (by omega)]
        rw [pow_succ α (n+1),pow_succ β (n+1),pow_succ α n,pow_succ β n]
        calc _ = α^n*(α+1)+β^n*(β+1) := by ring
             _ = _ := by rw [←alpha_sq,←beta_sq]; ring

theorem addition (a b : ℕ) :
    L (a+b)*L b=L (a+2*b)+(-1:ℤ)^b*L a := by
  apply Int.cast_injective (α:=ℝ)
  simp only [Int.cast_mul,Int.cast_add,Int.cast_pow,Int.cast_neg,Int.cast_one,binet]
  rw [pow_add α a b,pow_add β a b,pow_add α a (2*b),pow_add β a (2*b)]
  have hh : α^b*β^b=(-1:ℝ)^b := by rw [←mul_pow,alpha_beta_mul]
  rw [show 2*b=b+b by omega,pow_add α b b,pow_add β b b]
  rw [←hh]
  ring

theorem trace_eval (m t : ℕ) : P (L m) ((-1:ℤ)^m) t=L (m*t) := by
  induction t using Nat.strong_induction_on with
  | h t ih =>
    cases t with
    | zero => simp [P,L]
    | succ t =>
      cases t with
      | zero => simp [P]
      | succ t =>
        rw [P,ih (t+1) (by omega),ih t (by omega)]
        have hh := addition (m*t) m
        rw [show m*t+m=m*(t+1) by ring,show m*t+2*m=m*(t+1+1) by ring] at hh
        linarith

theorem sign_sq (m : ℕ) : (((-1:ℤ)^m)^2)=1 := by
  rw [←pow_mul, Nat.mul_comm, pow_mul]
  norm_num

theorem sign_dvd_iff (m : ℕ) (x y : ℤ) :
    x∣(-1:ℤ)^m*y ↔ x∣y := by
  constructor
  · intro h
    have hh := dvd_mul_of_dvd_right h ((-1:ℤ)^m)
    have he : (-1:ℤ)^m*((-1:ℤ)^m*y)=y := by
      rw [←mul_assoc,←pow_two,sign_sq,one_mul]
    rw [he] at hh
    exact hh
  · intro h
    exact dvd_mul_of_dvd_right h _

theorem dvd_period (i m : ℕ) : L m∣L (i+2*m) ↔ L m∣L i := by
  have he := addition i m
  rw [←sign_dvd_iff m (L m) (L i)]
  constructor
  · intro h
    have hh := dvd_sub (dvd_mul_left (L m) (L (i+m))) h
    rwa [he,add_sub_cancel_left] at hh
  · intro h
    have hh := dvd_sub (dvd_mul_left (L m) (L (i+m))) h
    rwa [he,add_sub_cancel_right] at hh

theorem dvd_mod (m r : ℕ) (hm : 0<m) :
    L m∣L r ↔ L m∣L (r%(2*m)) := by
  induction r using Nat.strong_induction_on with
  | h r ih =>
    by_cases h : r<2*m
    · rw [Nat.mod_eq_of_lt h]
    · have he : r-2*m+2*m=r := by omega
      rw [←he,dvd_period]
      rw [he]
      have hsmall : r-2*m<r := by omega
      rw [ih _ hsmall]
      have hmod : (r-2*m)%(2*m)=r%(2*m) := by
        conv_rhs => rw [←he]
        rw [Nat.add_mod_right]
      rw [hmod]

theorem small_residue (m i : ℕ) (hm : 2≤m) (hi : i<2*m) :
    L m∣L i ↔ i=m := by
  constructor
  · intro hd
    by_contra hne
    by_cases h : i<m
    · have hh := Int.le_of_dvd (L_pos i) hd
      have hl := L_lt i m h hm
      omega
    · have hs : m < i := by omega
      let s := i-m
      have hsm : s<m := by dsimp [s]; omega
      have hsp : 0<s := by dsimp [s]; omega
      have ha := addition (m-s) s
      have he1 : m-s+s=m := by omega
      have he2 : m-s+2*s=i := by dsimp [s] at *; omega
      rw [he1,he2] at ha
      have hh := dvd_sub (dvd_mul_right (L m) (L s)) hd
      rw [ha,add_sub_cancel_left,sign_dvd_iff] at hh
      have hle := Int.le_of_dvd (L_pos (m-s)) hh
      have hlt := L_lt (m-s) m (by omega) hm
      omega
  · rintro rfl; exact dvd_rfl

theorem lucas_divisibility (m r : ℕ) (hm : 2≤m) :
    L m∣L r ↔ ∃ v : ℕ,r=m*(2*v+1) := by
  rw [dvd_mod m r (by omega),small_residue m _ hm (Nat.mod_lt _ (by omega))]
  constructor
  · intro h
    refine ⟨r/(2*m),?_⟩
    have hh := Nat.mod_add_div r (2*m)
    rw [h] at hh
    nlinarith
  · rintro ⟨v,rfl⟩
    rw [show m*(2*v+1)=m+(2*m)*v by ring, Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt (by omega : m<2*m)]

theorem trace_expansion (x σ : ℤ) (v : ℕ) :
    ∃ a b : ℤ, P x σ (2*v)=2*(-σ)^v+x^2*a ∧
      P x σ (2*v+1)=((2*v+1:ℕ):ℤ)*(-σ)^v*x+x^3*b := by
  induction v with
  | zero => exact ⟨0,0,by simp [P],by simp [P]⟩
  | succ v ih =>
    obtain ⟨a,b,ha,hb⟩ := ih
    let a' := ((2*v+1:ℕ):ℤ)*(-σ)^v+x^2*b-σ*a
    let b' := a'-σ*b
    have he : P x σ (2*(v+1))=2*(-σ)^(v+1)+x^2*a' := by
      rw [show 2*(v+1)=2*v+2 by omega,P,hb,ha,pow_succ]
      dsimp [a']
      ring
    refine ⟨a',b',he,?_⟩
    rw [show 2*(v+1)+1=(2*v+1)+2 by omega,P,
      show 2*v+1+1=2*(v+1) by omega,he,hb]
    push_cast
    rw [pow_succ]
    dsimp [b']
    ring

theorem odd_trace_congruence (x σ : ℤ) (v : ℕ) :
    x^3 ∣ P x σ (2*v+1)-((2*v+1:ℕ):ℤ)*(-σ)^v*x := by
  obtain ⟨a,b,ha,hb⟩ := trace_expansion x σ v
  exact ⟨b,by rw [hb,add_sub_cancel_left]⟩

theorem odd_trace_div_quotient (x σ : ℤ) (hx : x≠0) (v : ℕ) (y : ℤ)
    (hy : P x σ (2*v+1)=x*y) : x^2∣y-((2*v+1:ℕ):ℤ)*(-σ)^v := by
  obtain ⟨b,hb⟩ := odd_trace_congruence x σ v
  rw [hy] at hb
  refine ⟨b,?_⟩
  apply mul_left_cancel₀ hx
  nlinarith only [hb]

theorem power_quotient_congruence (x : ℤ) (k l : ℕ) (hk : 1≤k)
    (hl : 1≤l) : x ∣ (x^(k+l)+x^k+1)-1 := by
  obtain ⟨a,rfl⟩ : ∃ a,k=a+1 := ⟨k-1,by omega⟩
  obtain ⟨b,rfl⟩ : ∃ b,l=b+1 := ⟨l-1,by omega⟩
  refine ⟨x^(a+b+1)+x^a,?_⟩
  rw [show a+1+(b+1)=a+b+1+1 by omega,pow_succ,pow_succ x a]
  ring

theorem equation_divisibility (m r k l : ℕ) (hm : 2≤m) (hk : 1≤k) (hl : 1≤l)
    (he : L r=(L m)^(1+k+l)+(L m)^(1+k)+L m) :
    ∃ v : ℕ,r=m*(2*v+1) ∧ 1≤v ∧
      L m ∣ ((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v-1 := by
  let x := L m
  have hx : 0<x := L_pos _
  have hfac : L r=x*(x^(k+l)+x^k+1) := by
    rw [he,show 1+k+l=k+l+1 by omega,show 1+k=k+1 by omega,pow_succ,pow_succ]
    dsimp [x]
    ring
  have hd : x∣L r := ⟨_,hfac⟩
  obtain ⟨v,hr⟩ := (lucas_divisibility m r hm).mp hd
  have hv : 1≤v := by
    by_contra h
    have hv0 : v=0 := by omega
    rw [hv0] at hr
    simp at hr
    subst r
    have hp1 : 0<x^(k+l) := pow_pos hx _
    have hp2 : 0<x^k := pow_pos hx _
    nlinarith only [hfac, mul_pos hx hp1,mul_pos hx hp2]
  have ht : P x ((-1:ℤ)^m) (2*v+1)=x*(x^(k+l)+x^k+1) := by
    rw [trace_eval,←hr,hfac]
  have hh := odd_trace_div_quotient x ((-1:ℤ)^m) (ne_of_gt hx) v _ ht
  have hh' : x ∣ (x^(k+l)+x^k+1)-((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v :=
    dvd_trans (by exact ⟨x,by ring⟩ : x∣x^2) hh
  have hfinal := dvd_sub (power_quotient_congruence x k l hk hl) hh'
  have hsub : ((x^(k+l)+x^k+1)-1)-((x^(k+l)+x^k+1)-((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v)=
      ((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v-1 := by ring
  rw [hsub] at hfinal
  exact ⟨v,hr,hv,hfinal⟩

theorem signed_multiple_bound (x t s : ℤ) (_hx : 0<x) (ht : 3≤t)
    (hs : s^2=1) (hd : x∣t*s-1) : x≤t+1 := by
  have hmul : (s-1)*(s+1)=0 := by nlinarith only [hs]
  rcases mul_eq_zero.mp hmul with h|h
  · have he : s=1 := by omega
    rw [he,mul_one] at hd
    have hh := Int.le_of_dvd (by omega : 0<t-1) hd
    omega
  · have he : s=-1 := by omega
    rw [he,mul_neg_one] at hd
    have hh : x∣t+1 := by
      have hneg := dvd_neg.mpr hd
      convert hneg using 1; ring
    exact Int.le_of_dvd (by omega) hh

theorem exponent_sign_sq (m v : ℕ) : ((-((-1:ℤ)^m))^v)^2=1 := by
  rw [show -((-1:ℤ)^m)=(-1:ℤ)^(m+1) by rw [pow_succ,mul_neg_one],←pow_mul (-1:ℤ) (m+1) v,sign_sq]

theorem equation_index_bound (m r k l : ℕ) (hm : 2≤m) (hk : 1≤k) (hl : 1≤l)
    (he : L r=(L m)^(1+k+l)+(L m)^(1+k)+L m) :
    ∃ v : ℕ,r=m*(2*v+1) ∧ 1≤v ∧ L m≤((2*v+1:ℕ):ℤ)+1 ∧ L m≤(r:ℤ)+1 := by
  obtain ⟨v,hr,hv,hd⟩ := equation_divisibility m r k l hm hk hl he
  have hbound := signed_multiple_bound (L m) ((2*v+1:ℕ):ℤ) ((-((-1:ℤ)^m))^v)
    (L_pos m) (by omega) (exponent_sign_sq m v) hd
  refine ⟨v,hr,hv,hbound,?_⟩
  have ht : 2*v+1≤r := by rw [hr]; exact Nat.le_mul_of_pos_left _ (by omega)
  omega

theorem power_quotient_congruence_square (x : ℤ) (k l : ℕ)
    (hk : 2≤k) : x^2 ∣ (x^(k+l)+x^k+1)-1 := by
  obtain ⟨a,rfl⟩ : ∃ a,k=a+2 := ⟨k-2,by omega⟩
  refine ⟨x^(a+l)+x^a,?_⟩
  rw [show a+2+l=a+l+2 by omega,pow_add,pow_add x a 2]
  ring

theorem equation_divisibility_square (m r k l : ℕ) (hm : 2≤m) (hk : 2≤k) (hl : 1≤l)
    (he : L r=(L m)^(1+k+l)+(L m)^(1+k)+L m) :
    ∃ v : ℕ,r=m*(2*v+1) ∧ 1≤v ∧
      (L m)^2 ∣ ((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v-1 := by
  obtain ⟨v,hr,hv,hd⟩ := equation_divisibility m r k l hm (by omega) hl he
  let x := L m
  have hx : 0<x := L_pos _
  have hfac : L r=x*(x^(k+l)+x^k+1) := by
    rw [he,show 1+k+l=k+l+1 by omega,show 1+k=k+1 by omega,pow_succ,pow_succ]
    dsimp [x]
    ring
  have ht : P x ((-1:ℤ)^m) (2*v+1)=x*(x^(k+l)+x^k+1) := by
    rw [trace_eval,←hr,hfac]
  have hh := odd_trace_div_quotient x ((-1:ℤ)^m) (ne_of_gt hx) v _ ht
  have hfinal := dvd_sub (power_quotient_congruence_square x k l hk) hh
  have hsub : ((x^(k+l)+x^k+1)-1)-((x^(k+l)+x^k+1)-((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v)=
      ((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v-1 := by ring
  rw [hsub] at hfinal
  exact ⟨v,hr,hv,hfinal⟩

theorem equation_index_bound_square (m r k l : ℕ) (hm : 2≤m) (hk : 2≤k) (hl : 1≤l)
    (he : L r=(L m)^(1+k+l)+(L m)^(1+k)+L m) :
    ∃ v : ℕ,r=m*(2*v+1) ∧ 1≤v ∧ (L m)^2≤((2*v+1:ℕ):ℤ)+1 ∧ (L m)^2≤(r:ℤ)+1 := by
  obtain ⟨v,hr,hv,hd⟩ := equation_divisibility_square m r k l hm hk hl he
  have hbound := signed_multiple_bound ((L m)^2) ((2*v+1:ℕ):ℤ) ((-((-1:ℤ)^m))^v)
    (pow_pos (L_pos m) 2) (by omega) (exponent_sign_sq m v) hd
  refine ⟨v,hr,hv,hbound,?_⟩
  have ht : 2*v+1≤r := by rw [hr]; exact Nat.le_mul_of_pos_left _ (by omega)
  omega

theorem finite_m_bound (m r k l : ℕ) (hm : 2≤m) (hk : 1≤k) (hl : 1≤l)
    (he : L r=(L m)^(1+k+l)+(L m)^(1+k)+L m)
    (hemax : 1+k+l≤120) (hrmax : r≤3+(m+1)*(1+k+l)) : m≤10 := by
  obtain ⟨v,hr,hv,hx,_⟩ := equation_index_bound m r k l hm hk hl he
  let e := 1+k+l
  let t := 2*v+1
  have hrt : r=m*t := hr
  have hte : m*t≤3+(m+1)*e := by rw [←hrt]; exact hrmax
  have he120 : e≤120 := hemax
  have hlin : 2*t≤3*e+3 := by
    by_cases h : t≤e
    · omega
    · have hm2 : 2*(t-e)≤m*(t-e) := Nat.mul_le_mul_right _ hm
      have heq : m*(t-e)=m*t-m*e := Nat.mul_sub_left_distrib ..
      rw [heq] at hm2
      have ht' : m*t≤3+m*e+e := by simpa [Nat.add_mul,add_assoc] using hte
      omega
  have hxb : L m≤182 := by
    have hlin' : (2:ℤ)*(t:ℤ)≤3*(e:ℤ)+3 := by exact_mod_cast hlin
    have he120' : (e:ℤ)≤120 := by exact_mod_cast he120
    change L m≤(t:ℤ)+1 at hx
    omega
  by_contra h
  have h11 : 11≤m := by omega
  have hLm : 199≤L m := by
    have he : L 11=199 := by decide
    by_cases hm11 : m=11
    · simp [hm11,he]
    · have hh := L_lt 11 m (by omega) hm
      omega
  omega

theorem equation_divisibility_square_k1 (m r l : ℕ) (hm : 2≤m) (hl : 1≤l)
    (he : L r=(L m)^(1+1+l)+(L m)^(1+1)+L m) :
    ∃ v : ℕ,r=m*(2*v+1) ∧ 1≤v ∧
      (L m)^2 ∣ ((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v-1-L m := by
  obtain ⟨v,hr,hv,hd⟩ := equation_divisibility m r 1 l hm (by omega) hl he
  let x := L m
  have hx : 0<x := L_pos _
  have hfac : L r=x*(x^(1+l)+x+1) := by
    rw [he,show 1+1+l=1+l+1 by omega,pow_succ]
    dsimp [x]
    ring
  have ht : P x ((-1:ℤ)^m) (2*v+1)=x*(x^(1+l)+x+1) := by
    rw [trace_eval,←hr,hfac]
  have hh := odd_trace_div_quotient x ((-1:ℤ)^m) (ne_of_gt hx) v _ ht
  have hp : x^2 ∣ (x^(1+l)+x+1)-1-x := by
    obtain ⟨l',rfl⟩ : ∃ a,l=a+1 := ⟨l-1,by omega⟩
    refine ⟨x^l',?_⟩
    rw [show 1+(l'+1)=l'+2 by omega,pow_add]
    ring
  have hfinal := dvd_sub hp hh
  have hsub : ((x^(1+l)+x+1)-1-x)-((x^(1+l)+x+1)-((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v)=
      ((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v-1-x := by ring
  rw [hsub] at hfinal
  exact ⟨v,hr,hv,hfinal⟩

def Lpair : ℕ → ℤ×ℤ
  | 0 => (2,1)
  | n+1 => ((Lpair n).2,(Lpair n).1+(Lpair n).2)

theorem Lpair_correct (n : ℕ) : Lpair n=(L n,L (n+1)) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Lpair,ih,L]; simp [add_comm]

def Lfast (n : ℕ) : ℤ := (Lpair n).1

theorem Lfast_correct (n : ℕ) : Lfast n=L n := by
  rw [Lfast,Lpair_correct]

def res (x : ℤ) (m v k : ℕ) : Prop :=
  x^2 ∣ ((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v-1-(if k=1 then x else 0)

instance resDecidable (x : ℤ) (m v k : ℕ) : Decidable (res x m v k) := by
  unfold res
  infer_instance

def test (m v k l : ℕ) : Prop :=
  let x := Lfast m
  ¬ (Lfast (m*(2*v+1)))%1000000007 =
      (x^(1+k+l)+x^(1+k)+x)%1000000007

instance testDecidable (m v k l : ℕ) : Decidable (test m v k l) := by
  unfold test
  infer_instance

theorem equation_degree_log (m r k l : ℕ) (hm : 2≤m) (hk : 1≤k) (hl : 1≤l)
    (he : L r=(L m)^(1+k+l)+(L m)^(1+k)+L m) :
    Nat.log (L m).toNat (L r).toNat=1+k+l := by
  let x := L m
  let e := 1+k+l
  have hx : 3≤x := by
    have h2 : L 2=3 := by decide
    by_cases h : m=2
    · simp [x,h,h2]
    · have hh := L_lt 2 m (by omega) hm
      omega
  have hpos : 0<x := by omega
  have h1 : x^e≤L r := by
    have hpp := pow_pos hpos (1+k)
    dsimp [x,e] at *
    omega
  have h2 : L r<x^(e+1) := by
    have hbase : 1<x := by omega
    have hh1 : x^(1+k)<x^e := pow_lt_pow_right₀ hbase (by dsimp [e]; omega)
    have hh2 : x^1<x^e := pow_lt_pow_right₀ hbase (by dsimp [e]; omega)
    rw [pow_one] at hh2
    have hh3 : 3*x^e≤x^e*x := by
      simpa [mul_comm] using (mul_le_mul_of_nonneg_left hx (le_of_lt (pow_pos hpos e)))
    rw [pow_succ]
    dsimp [x,e] at *
    linarith
  apply Nat.log_eq_of_pow_le_of_lt_pow
  · have hh : (((L m).toNat^(1+k+l):ℕ):ℤ)≤((L r).toNat:ℤ) := by
      push_cast
      rw [Int.toNat_of_nonneg (le_of_lt (L_pos m)),Int.toNat_of_nonneg (le_of_lt (L_pos r))]
      exact h1
    exact_mod_cast hh
  · have hh : ((L r).toNat:ℤ)<(((L m).toNat^(1+k+l+1):ℕ):ℤ) := by
      push_cast
      rw [Int.toNat_of_nonneg (le_of_lt (L_pos m)),Int.toNat_of_nonneg (le_of_lt (L_pos r))]
      exact h2
    exact_mod_cast hh

def boundedCheck (m : ℕ) : Prop :=
  ∀ v : Fin 92, 1≤v.val →
    let x := Lfast m
    let r := m*(2*v.val+1)
    let y := Lfast r
    let e := Nat.log x.toNat y.toNat
    e≤120 →
    (res x m v.val 1 → 3≤e → e≤60 →
      y%1000000007 ≠ (x^e+x^2+x)%1000000007) ∧
    (res x m v.val 2 → ∀ k : Fin 62, 2≤k.val → k.val+2≤e → e≤k.val+59 →
      y%1000000007 ≠ (x^e+x^(1+k.val)+x)%1000000007)

instance boundedCheckDec (m : ℕ) : Decidable (boundedCheck m) := by
  unfold boundedCheck
  infer_instance

set_option maxHeartbeats 1000000 in
theorem check2 : boundedCheck 2 := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem check3 : boundedCheck 3 := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem check4 : boundedCheck 4 := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem check5 : boundedCheck 5 := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem check6 : boundedCheck 6 := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem check7 : boundedCheck 7 := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem check8 : boundedCheck 8 := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem check9 : boundedCheck 9 := by decide +kernel

set_option maxHeartbeats 1000000 in
theorem check10 : boundedCheck 10 := by decide +kernel

theorem boundedCheck_all (m : ℕ) (hm : 2≤m) (hm' : m≤10) : boundedCheck m := by
  have he : m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 ∨ m=9 ∨ m=10 := by omega
  rcases he with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact check2
  · exact check3
  · exact check4
  · exact check5
  · exact check6
  · exact check7
  · exact check8
  · exact check9
  · exact check10

theorem finite_v_bound (m v : ℕ) (hm : 2≤m)
    (hr : m*(2*v+1)≤3+(m+1)*120) : v<92 := by
  let t := 2*v+1
  have ht : m*t≤3+m*120+120 := by simpa [t,Nat.add_mul,add_assoc] using hr
  by_cases h : t≤120
  · dsimp [t] at *; omega
  · have hh := Nat.mul_le_mul_right (t-120) hm
    have heq : m*(t-120)=m*t-m*120 := Nat.mul_sub_left_distrib ..
    rw [heq] at hh
    dsimp [t] at *
    omega

theorem no_bounded_equation (m r k l : ℕ) (hm : 2≤m) (hk : 1≤k) (hl : 1≤l)
    (hkmax : k≤61) (hlmax : l≤58)
    (hrmax : r≤3+(m+1)*(1+k+l)) :
    L r≠(L m)^(1+k+l)+(L m)^(1+k)+L m := by
  intro he
  have hemax : 1+k+l≤120 := by omega
  have hm' := finite_m_bound m r k l hm hk hl he hemax hrmax
  have hcheck := boundedCheck_all m hm hm'
  have ⟨v,hr,hv,hres⟩ : ∃ v : ℕ,r=m*(2*v+1) ∧ 1≤v ∧ res (L m) m v k := by
    by_cases h : k=1
    · subst k
      obtain ⟨v,hr,hv,hh⟩ := equation_divisibility_square_k1 m r l hm hl he
      exact ⟨v,hr,hv,by simpa [res] using hh⟩
    · obtain ⟨v,hr,hv,hh⟩ := equation_divisibility_square m r k l hm (by omega) hl he
      exact ⟨v,hr,hv,by simpa [res,h] using hh⟩
  have hrv : m*(2*v+1)≤3+(m+1)*120 := by
    rw [←hr]
    exact hrmax.trans (Nat.add_le_add_left (Nat.mul_le_mul_left _ hemax) _)
  let vv : Fin 92 := ⟨v,finite_v_bound m v hm hrv⟩
  have hc := hcheck vv hv
  dsimp [vv] at hc
  rw [Lfast_correct, Lfast_correct,←hr,equation_degree_log m r k l hm hk hl he] at hc
  have hh := hc hemax
  change (res (L m) m v 1 → 3≤1+k+l → 1+k+l≤60 →
      L r%1000000007≠(L m^(1+k+l)+L m^2+L m)%1000000007) ∧
    (res (L m) m v 2 → ∀ a : Fin 62,2≤a.val → a.val+2≤1+k+l → 1+k+l≤a.val+59 →
      L r%1000000007 ≠ (L m^(1+k+l)+L m^(1+a.val)+L m)%1000000007) at hh
  by_cases h : k=1
  · subst k
    have hne := hh.1 hres (by omega) (by omega)
    exact hne (congrArg (fun x : ℤ=>x%1000000007) he)
  · have hres' : res (L m) m v 2 := by simpa [res,h] using hres
    let kk : Fin 62 := ⟨k,by omega⟩
    have hne := hh.2 hres' kk (by change 2≤k; omega) (by change k+2≤1+k+l; omega)
      (by change 1+k+l≤k+59; omega)
    exact hne (congrArg (fun x : ℤ=>x%1000000007) he)

theorem alpha_gt_one : 1<α := by
  unfold α
  have h := Real.sq_sqrt (by norm_num : 0≤(5:ℝ))
  have hh := Real.sqrt_nonneg 5
  nlinarith

theorem alpha_cube_gt_three : 3<α^3 := by
  have h := alpha_sq
  have hh := alpha_gt_one
  have he : α^3=2*α+1 := by calc
    α^3=α*α^2 := by ring
    _=α*(α+1) := by rw [h]
    _=2*α+1 := by nlinarith only [h]
  linarith

theorem beta_abs_lt_one : |β|<1 := by
  unfold β
  rw [abs_lt]
  have hh := Real.sqrt_nonneg 5
  have h := Real.sq_sqrt (by norm_num : 0≤(5:ℝ))
  constructor <;> nlinarith

theorem lucas_real_bounds (n : ℕ) (hn : 2≤n) :
    α^(n-1)<(L n:ℝ) ∧ (L n:ℝ)<α^(n+1) := by
  have ha := alpha_gt_one
  have hap : 0<α := by linarith
  have hb : |β^n|<1 := by
    rw [abs_pow]
    exact pow_lt_one₀ (abs_nonneg _) beta_abs_lt_one (by omega)
  rw [abs_lt] at hb
  have he1 : α^n-α^(n-1)=α^(n-2) := by
    obtain ⟨k,rfl⟩ : ∃ k,n=k+2 := ⟨n-2,by omega⟩
    rw [Nat.add_sub_cancel,show k+2-1=k+1 by omega,pow_add,pow_succ α k,alpha_sq]
    ring
  have he2 : α^(n+1)-α^n=α^(n-1) := by
    obtain ⟨k,rfl⟩ : ∃ k,n=k+1 := ⟨n-1,by omega⟩
    rw [Nat.add_sub_cancel,pow_add α k 2,pow_succ α k,alpha_sq]
    ring
  have hlow : 1≤α^(n-2) := one_le_pow₀ (le_of_lt ha)
  have hup : 1≤α^(n-1) := one_le_pow₀ (le_of_lt ha)
  rw [binet]
  constructor <;> linarith

theorem equation_r_bound (m r k l : ℕ) (hm : 2≤m) (hk : 1≤k) (hl : 1≤l)
    (he : L r=(L m)^(1+k+l)+(L m)^(1+k)+L m) :
    r≤3+(m+1)*(1+k+l) := by
  let x := (L m:ℝ)
  let e := 1+k+l
  have hx : 3≤L m := by
    have h2 : L 2=3 := by decide
    by_cases h : m=2
    · simp [h,h2]
    · have hh := L_lt 2 m (by omega) hm
      omega
  have hx' : (3:ℝ)≤x := by dsimp [x]; exact_mod_cast hx
  have hxp : 0<x := by linarith
  have hxa : x<α^(m+1) := (lucas_real_bounds m hm).2
  have ha := alpha_gt_one
  have hap : 0<α := by linarith
  have hr2 : 2≤r := by
    have hrpos : 3≤L r := by
      have h1 : 0<(L m)^e := pow_pos (L_pos _) _
      have h2 : 0<(L m)^(1+k) := pow_pos (L_pos _) _
      dsimp [e] at h1
      omega
    by_contra hn
    have hh : r=0 ∨ r=1 := by omega
    rcases hh with rfl|rfl <;> norm_num [L] at hrpos
  have hL := (lucas_real_bounds r hr2).1
  have he' : (L r:ℝ)=x^e+x^(1+k)+x := by
    dsimp [x,e]
    exact_mod_cast he
  have hsmall : x^(1+k)<x^e := pow_lt_pow_right₀ (by linarith : 1<x) (by dsimp [e]; omega)
  have hxsmall : x^1<x^e := pow_lt_pow_right₀ (by linarith : 1<x) (by dsimp [e]; omega)
  rw [pow_one] at hxsmall
  have hepow : x^e<α^((m+1)*e) := by
    rw [pow_mul]
    exact pow_lt_pow_left₀ hxa (le_of_lt hxp) (by dsimp [e]; omega)
  have hmul : 3*α^((m+1)*e)<α^((m+1)*e+3) := by
    rw [pow_add]
    simpa [mul_comm] using mul_lt_mul_of_pos_left alpha_cube_gt_three (pow_pos hap ((m+1)*e))
  have hlt : α^(r-1)<α^((m+1)*e+3) := by linarith
  have hindex : r-1<(m+1)*e+3 := (pow_lt_pow_iff_right₀ ha).mp hlt
  dsimp [e] at hindex
  omega

theorem no_equation_under_exponent_caps (m r k l : ℕ) (hm : 2≤m)
    (hk : 1≤k) (hl : 1≤l) (hkmax : k≤61) (hlmax : l≤58) :
    L r≠(L m)^(1+k+l)+(L m)^(1+k)+L m := by
  intro he
  exact no_bounded_equation m r k l hm hk hl hkmax hlmax (equation_r_bound m r k l hm hk hl he) he

end LucasPowers

#print axioms LucasPowers.L_pos
#print axioms LucasPowers.L_strict_step
#print axioms LucasPowers.L_lt
#print axioms LucasPowers.alpha_beta_add
#print axioms LucasPowers.alpha_beta_mul
#print axioms LucasPowers.alpha_sq
#print axioms LucasPowers.beta_sq
#print axioms LucasPowers.binet
#print axioms LucasPowers.addition
#print axioms LucasPowers.trace_eval
#print axioms LucasPowers.sign_sq
#print axioms LucasPowers.sign_dvd_iff
#print axioms LucasPowers.dvd_period
#print axioms LucasPowers.dvd_mod
#print axioms LucasPowers.small_residue
#print axioms LucasPowers.lucas_divisibility
#print axioms LucasPowers.trace_expansion
#print axioms LucasPowers.odd_trace_congruence
#print axioms LucasPowers.odd_trace_div_quotient
#print axioms LucasPowers.power_quotient_congruence
#print axioms LucasPowers.equation_divisibility
#print axioms LucasPowers.signed_multiple_bound
#print axioms LucasPowers.exponent_sign_sq
#print axioms LucasPowers.equation_index_bound
#print axioms LucasPowers.power_quotient_congruence_square
#print axioms LucasPowers.equation_divisibility_square
#print axioms LucasPowers.equation_index_bound_square
#print axioms LucasPowers.finite_m_bound
#print axioms LucasPowers.equation_divisibility_square_k1
#print axioms LucasPowers.Lpair_correct
#print axioms LucasPowers.Lfast_correct
#print axioms LucasPowers.equation_degree_log
#print axioms LucasPowers.check2
#print axioms LucasPowers.check3
#print axioms LucasPowers.check4
#print axioms LucasPowers.check5
#print axioms LucasPowers.check6
#print axioms LucasPowers.check7
#print axioms LucasPowers.check8
#print axioms LucasPowers.check9
#print axioms LucasPowers.check10
#print axioms LucasPowers.boundedCheck_all
#print axioms LucasPowers.finite_v_bound
#print axioms LucasPowers.no_bounded_equation
#print axioms LucasPowers.alpha_gt_one
#print axioms LucasPowers.alpha_cube_gt_three
#print axioms LucasPowers.beta_abs_lt_one
#print axioms LucasPowers.lucas_real_bounds
#print axioms LucasPowers.equation_r_bound
#print axioms LucasPowers.no_equation_under_exponent_caps
