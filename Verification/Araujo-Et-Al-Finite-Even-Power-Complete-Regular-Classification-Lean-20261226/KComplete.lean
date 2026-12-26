import Mathlib.Algebra.Group.WithOne.Basic
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Tactic
open scoped BigOperators
namespace KComplete
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {S : Type*} [Semigroup S] [Fintype S]
local instance : Fintype (WithOne S) := Fintype.ofEquiv (Option S) (Equiv.refl _)
local instance : DecidableEq (WithOne S) := Classical.decEq _

def posPow (x : S) : ℕ→S
  | 0=>x
  | n+1=>posPow x n*x

def kp (x : S) (k : ℕ) : S := posPow x (k-1)

theorem coe_posPow (x : S) (n : ℕ) : (↑(posPow x n):WithOne S)=(↑x:WithOne S)^(n+1) := by
  induction n with
  | zero => simp [posPow]
  | succ n ih => simp only [posPow,WithOne.coe_mul,ih,pow_succ]

theorem coe_kp (x : S) (k : ℕ) (hk : 0<k) :
    (↑(kp x k):WithOne S)=(↑x:WithOne S)^k := by
  rw [kp,coe_posPow]
  congr 1
  omega

def Theta (k : ℕ) (f : S→S) (x : S) : S := x*kp (f x) k

def IsKComplete (k : ℕ) (f : S→S) : Prop := Function.Bijective f ∧ Function.Bijective (Theta k f)

def J (x : WithOne S) : Finset (WithOne S) :=
  Finset.univ.filter fun z=>∃ a b : WithOne S,z=a*x*b

theorem mem_J (x z : WithOne S) : z∈J x ↔ ∃ a b : WithOne S,z=a*x*b := by simp [J]

theorem self_mem_J (x : WithOne S) : x∈J x := by rw [mem_J]; exact ⟨1,1,by simp⟩

theorem J_mul_left (x y : WithOne S) : J (x*y)⊆J x := by
  intro z hz
  obtain ⟨a,b,h⟩ := (mem_J _ _).mp hz
  exact (mem_J _ _).mpr ⟨a,y*b,by rw [h]; simp [mul_assoc]⟩

theorem J_mul_right (x y : WithOne S) : J (x*y)⊆J y := by
  intro z hz
  obtain ⟨a,b,h⟩ := (mem_J _ _).mp hz
  exact (mem_J _ _).mpr ⟨a*x,b,by rw [h]; simp [mul_assoc]⟩

theorem J_pow_le (x : WithOne S) (m n : ℕ) (h : m≤n) : J (x^n)⊆J (x^m) := by
  rw [←Nat.add_sub_of_le h,pow_add]
  exact J_mul_left _ _

theorem sum_eq_implies_all_eq {α : Type*} [Fintype α] (a b : α→ℕ)
    (h : ∀x,a x≤b x) (hs : (∑ x,a x)=∑ x,b x) : ∀x,a x=b x := by
  intro x
  by_contra hn
  have hlt := lt_of_le_of_ne (h x) hn
  have ht : (∑ i,a i)<∑ i,b i := Finset.sum_lt_sum
    (fun i _=>h i) ⟨x,Finset.mem_univ _,hlt⟩
  rw [hs] at ht
  exact (lt_irrefl _ ht)

def weight (x : S) : ℕ := (J (↑x:WithOne S)).card

theorem theta_J_subset (k : ℕ) (f : S→S) (x : S) :
    J (↑(Theta k f x):WithOne S)⊆J (↑x:WithOne S) :=
  by simpa [Theta,WithOne.coe_mul] using J_mul_left (↑x:WithOne S) (↑(kp (f x) k):WithOne S)

theorem theta_J_kp_subset (k : ℕ) (f : S→S) (x : S) :
    J (↑(Theta k f x):WithOne S)⊆J (↑(kp (f x) k):WithOne S) :=
  by simpa [Theta,WithOne.coe_mul] using J_mul_right (↑x:WithOne S) (↑(kp (f x) k):WithOne S)

theorem kp_J_subset (k : ℕ) (hk : 0<k) (x : S) :
    J (↑(kp x k):WithOne S)⊆J (↑x:WithOne S) := by
  rw [coe_kp x k hk]
  simpa using J_pow_le (↑x:WithOne S) 1 k hk

theorem kComplete_preserves_J (k : ℕ) (hk : 0<k) (f : S→S) (hf : IsKComplete k f) :
    ∀ x,J (↑(Theta k f x):WithOne S)=J (↑x:WithOne S) ∧
       J (↑(Theta k f x):WithOne S)=J (↑(kp (f x) k):WithOne S) ∧
       J (↑(kp (f x) k):WithOne S)=J (↑(f x):WithOne S) := by
  let et := Equiv.ofBijective (Theta k f) hf.2
  let ef := Equiv.ofBijective f hf.1
  have htheta : (∑ x,weight (Theta k f x))=∑ x,weight x := et.sum_comp weight
  have hf' : (∑ x,weight (f x))=∑ x,weight x := ef.sum_comp weight
  have h1 : ∀ x,weight (Theta k f x)≤weight x := fun x=>Finset.card_le_card (theta_J_subset k f x)
  have h2 : ∀ x,weight (Theta k f x)≤weight (kp (f x) k) := fun x=>Finset.card_le_card (theta_J_kp_subset k f x)
  have h3 : ∀ x,weight (kp (f x) k)≤weight (f x) := fun x=>Finset.card_le_card (kp_J_subset k hk (f x))
  have he1 := sum_eq_implies_all_eq _ _ h1 htheta
  have he3 := sum_eq_implies_all_eq _ _ (fun x=>(h2 x).trans (h3 x)) (htheta.trans hf'.symm)
  intro x
  refine ⟨Finset.eq_of_subset_of_card_le (theta_J_subset k f x) (le_of_eq (he1 x).symm),?_,?_⟩
  · exact Finset.eq_of_subset_of_card_le (theta_J_kp_subset k f x) (by
      change weight (kp (f x) k)≤weight (Theta k f x)
      rw [he3 x]
      exact h3 x)
  · exact Finset.eq_of_subset_of_card_le (kp_J_subset k hk (f x)) (by
      change weight (f x)≤weight (kp (f x) k)
      rw [←he3 x]
      exact h2 x)

theorem actual_J_square_necessity (k : ℕ) (hk : 2≤k) (f : S→S) (hf : IsKComplete k f) :
    ∀ y : S,J ((↑y:WithOne S)^2)=J (↑y:WithOne S) := by
  intro y
  obtain ⟨x,he⟩ := hf.1.2 y
  have hp := (kComplete_preserves_J k (by omega) f hf x).2.2
  rw [he,coe_kp y k (by omega)] at hp
  apply Finset.Subset.antisymm
  · simpa using J_pow_le (↑y:WithOne S) 1 2 (by norm_num)
  · rw [←hp]; exact J_pow_le (↑y:WithOne S) 2 k hk


theorem finite_monoid_idempotent_power {M : Type*} [Monoid M] [Finite M] (a : M) :
    ∃ n : ℕ,0<n ∧ a^n*a^n=a^n := by
  obtain ⟨m,l,hn,he⟩ := Finite.exists_ne_map_eq_of_infinite (fun n : ℕ=>a^n)
  wlog hm : m<l generalizing m l
  · exact this l m hn.symm he.symm (by omega)
  let d := l-m
  have hd : 0<d := by omega
  have hshift : ∀ j : ℕ,m≤j→a^(j+d)=a^j := by
    intro j hj
    have h1 : j+d=l+(j-m) := by omega
    have h2 : j=m+(j-m) := by omega
    calc
      _ = a^l*a^(j-m) := by rw [h1,pow_add]
      _ = a^m*a^(j-m) := by rw [he]
      _ = _ := by rw [←pow_add,←h2]
  let n := d*(m+1)
  have hnm : m≤n := by dsimp [n]; nlinarith
  have hnpos : 0<n := Nat.mul_pos hd (by omega)
  have hperiod : ∀ t : ℕ,a^(n+d*t)=a^n := by
    intro t; induction t with
    | zero => simp
    | succ t ih =>
      rw [Nat.mul_succ,←Nat.add_assoc,hshift _ (by omega),ih]
  refine ⟨n,hnpos,?_⟩
  rw [←pow_add]
  simpa [n] using hperiod (m+1)

theorem sandwich_iter {M : Type*} [Monoid M] (a u v : M) (he : a=u*a*v) :
    ∀ n : ℕ,a=u^n*a*v^n := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      a = u*a*v := he
      _ = u*(u^n*a*v^n)*v := congrArg (fun z=>u*z*v) ih
      _ = u^(n+1)*a*v^(n+1) := by
        rw [pow_succ',pow_succ]
        simp [mul_assoc]

/-- Actual finite Green stability: a ∈ J(a b) forces a ∈ (a b)M. -/
theorem finite_stability_right {M : Type*} [Monoid M] [Finite M] (a b : M)
    (h : ∃ u v,a=u*(a*b)*v) : ∃ r,a=a*b*r := by
  obtain ⟨u,v,he⟩ := h
  have hu : a=u*a*(b*v) := by simpa [mul_assoc] using he
  obtain ⟨n,hn,hid⟩ := finite_monoid_idempotent_power u
  have hi := sandwich_iter a u (b*v) hu n
  have hl : u^n*a=a := by
    calc
      u^n*a = u^n*(u^n*a*(b*v)^n) := congrArg (fun z=>u^n*z) hi
      _ = (u^n*u^n)*a*(b*v)^n := by simp [mul_assoc]
      _ = a := by rw [hid,←hi]
  have h : a=a*(b*v)^n := by simpa [hl] using hi
  refine ⟨v*(b*v)^(n-1),?_⟩
  calc
    a = a*(b*v)^n := h
    _ = a*(b*v)*(b*v)^(n-1) := by
      conv_lhs => arg 2; rw [show n=(n-1)+1 by omega,pow_succ']
      simp [mul_assoc]
    _ = _ := by simp [mul_assoc]

/-- Actual dual finite Green stability. -/
theorem finite_stability_left {M : Type*} [Monoid M] [Finite M] (a b : M)
    (h : ∃ u v,a=u*(b*a)*v) : ∃ l,a=l*b*a := by
  obtain ⟨u,v,he⟩ := h
  have hv : a=(u*b)*a*v := by simpa [mul_assoc] using he
  obtain ⟨n,hn,hid⟩ := finite_monoid_idempotent_power v
  have hi := sandwich_iter a (u*b) v hv n
  have hr : a*v^n=a := by
    calc
      a*v^n = ((u*b)^n*a*v^n)*v^n := congrArg (fun z=>z*v^n) hi
      _ = (u*b)^n*a*(v^n*v^n) := by simp [mul_assoc]
      _ = a := by rw [hid,←hi]
  have h : a=(u*b)^n*a := by simpa [mul_assoc,hr] using hi
  refine ⟨(u*b)^(n-1)*u,?_⟩
  calc
    a = (u*b)^n*a := h
    _ = (u*b)^(n-1)*(u*b)*a := by
      conv_lhs => arg 1; rw [show n=(n-1)+1 by omega,pow_succ]
    _ = _ := by simp [mul_assoc]

/-- Actual local group membership (identity and inverse in S). -/
def GroupElement (x : S) : Prop :=
  ∃ e y : S,e*e=e ∧ e*x=x ∧ x*e=x ∧ e*y=y ∧ y*e=y ∧ x*y=e ∧ y*x=e

def CompletelyRegular : Prop := ∀ x : S,GroupElement x

theorem coe_mul_withOne (x : S) (a : WithOne S) :
    ∃ y : S,(↑y:WithOne S)=(↑x:WithOne S)*a := by
  induction a using WithOne.recOneCoe with
  | one => exact ⟨x,by simp⟩
  | coe b => exact ⟨x*b,WithOne.coe_mul _ _⟩

theorem withOne_mul_coe (a : WithOne S) (x : S) :
    ∃ y : S,(↑y:WithOne S)=a*(↑x:WithOne S) := by
  induction a using WithOne.recOneCoe with
  | one => exact ⟨x,by simp⟩
  | coe b => exact ⟨b*x,WithOne.coe_mul _ _⟩

/-- The local-group conclusion is proved directly, without assuming Green's
maximal subgroup theorem. -/
theorem two_sided_square_factor_group (x : S) (a b : WithOne S)
    (hl : (↑x:WithOne S)=a*(↑x:WithOne S)*(↑x:WithOne S))
    (hr : (↑x:WithOne S)=(↑x:WithOne S)*(↑x:WithOne S)*b) : GroupElement x := by
  let X : WithOne S := ↑x
  let E := X*b
  have he : E=a*X := by
    calc
      E = X*b := rfl
      _ = (a*X*X)*b := congrArg (fun z=>z*b) hl
      _ = a*(X*X*b) := by simp [mul_assoc]
      _ = a*X := by rw [←hr]
  have hx : E*X=X := by rw [he]; exact hl.symm
  have hX : X*E=X := by simpa [E,mul_assoc] using hr.symm
  have hEE : E*E=E := by
    conv_lhs => arg 2; change X*b
    rw [←mul_assoc,hx]
  let Y := E*b*E
  let Z := E*a*E
  have hy : E*Y=Y := by simp [Y,←mul_assoc,hEE]
  have hY : Y*E=Y := by simp [Y,mul_assoc,hEE]
  have hz : E*Z=Z := by simp [Z,←mul_assoc,hEE]
  have hZ : Z*E=Z := by simp [Z,mul_assoc,hEE]
  have hXY : X*Y=E := by
    calc
      _ = (X*E)*b*E := by simp [Y,mul_assoc]
      _ = E*E := by rw [hX]
      _ = E := hEE
  have hZX : Z*X=E := by
    calc
      _ = E*a*(E*X) := by simp [Z,mul_assoc]
      _ = E*E := by rw [hx,mul_assoc,←he]
      _ = E := hEE
  have hzy : Z=Y := by calc
    Z = Z*E := hZ.symm
    _ = Z*(X*Y) := by rw [hXY]
    _ = (Z*X)*Y := by simp [mul_assoc]
    _ = Y := by rw [hZX,hy]
  have hYX : Y*X=E := by rwa [←hzy]
  obtain ⟨ee,hee⟩ := coe_mul_withOne x b
  have heE : (↑ee:WithOne S)=E := hee
  obtain ⟨yy,hyy⟩ := coe_mul_withOne ee b
  obtain ⟨y,hy'⟩ := withOne_mul_coe (↑yy:WithOne S) ee
  have hyY : (↑y:WithOne S)=Y := by rw [hy',hyy,heE]
  refine ⟨ee,y,?_,?_,?_,?_,?_,?_,?_⟩ <;> apply WithOne.coe_injective <;>
    simp only [WithOne.coe_mul,heE,hyY]
  · exact hEE
  · exact hx
  · exact hX
  · exact hy
  · exact hY
  · exact hXY
  · exact hYX

theorem actual_complete_regular_necessity (k : ℕ) (hk : 2≤k) (f : S→S) (hf : IsKComplete k f) :
    CompletelyRegular (S:=S) := by
  intro x
  have hj := actual_J_square_necessity k hk f hf x
  have hmem : (↑x:WithOne S)∈J ((↑x:WithOne S)^2) := by rw [hj]; exact self_mem_J _
  obtain ⟨u,v,h⟩ := (mem_J _ _).mp hmem
  rw [pow_two] at h
  obtain ⟨a,ha⟩ := finite_stability_left (↑x:WithOne S) (↑x:WithOne S) ⟨u,v,h⟩
  obtain ⟨b,hb⟩ := finite_stability_right (↑x:WithOne S) (↑x:WithOne S) ⟨u,v,h⟩
  exact two_sided_square_factor_group x a b ha hb


end
end KComplete
