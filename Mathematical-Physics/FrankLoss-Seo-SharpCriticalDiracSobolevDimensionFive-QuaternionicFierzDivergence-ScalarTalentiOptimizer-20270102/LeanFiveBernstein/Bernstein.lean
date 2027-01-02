import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Data.Fin.VecNotation

noncomputable section
namespace DiracBernstein

variable {A : Type*} [AddCommMonoid A]

def evalPower (f : A →+ ℝ) (x : ℝ) : List A → ℝ
  | [] => 0
  | a::as => f a + x*evalPower f x as

def evalBern (f : A →+ ℝ) (x : ℝ) : List A → ℝ
  | [] => 0
  | a::as => f a*(1-x)^as.length + x*evalBern f x as

def addFirst (a:A) : List A → List A
  | [] => [a]
  | b::bs => (a+b)::bs

def elevate : List A → List A
  | [] => [0]
  | a::as => a::addFirst a (elevate as)

theorem elevate_length (as : List A) : (elevate as).length=as.length+1 := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    have hn : elevate as ≠ [] := by intro h; rw [h] at ih; simp at ih
    cases h : elevate as with
    | nil => exact (hn h).elim
    | cons b bs => simp [elevate,addFirst,h] at *; omega

theorem elevate_nonempty (as : List A) : elevate as ≠ [] := by
  intro h
  have he:=elevate_length as
  rw [h] at he
  simp at he

theorem evalBern_addFirst (f:A→+ℝ) (x:ℝ) (a:A) (b:List A) (hb:b≠[]) :
    evalBern f x (addFirst a b)=f a*(1-x)^(b.length-1)+evalBern f x b := by
  cases b with
  | nil => exact (hb rfl).elim
  | cons b bs => simp [addFirst,evalBern]; ring

theorem evalBern_elevate (f:A→+ℝ) (x:ℝ) (as:List A) :
    evalBern f x (elevate as)=evalBern f x as := by
  induction as with
  | nil => simp [elevate,evalBern]
  | cons a as ih =>
    have he : (addFirst a (elevate as)).length=as.length+1 := by
      have hl:=elevate_length as
      cases h:elevate as with
      | nil => exact (elevate_nonempty as h).elim
      | cons b bs => simp [addFirst,h] at *; omega
    rw [elevate,evalBern,he,evalBern_addFirst f x a _ (elevate_nonempty as),elevate_length]
    simp only [Nat.add_sub_cancel,ih,evalBern,pow_succ]
    ring

def addRows : List A → List A → List A
  | [],bs => bs
  | a::as,[] => a::as
  | a::as,b::bs => (a+b)::addRows as bs

theorem addRows_length (as bs:List A) (h:as.length=bs.length) :
    (addRows as bs).length=as.length := by
  induction as generalizing bs with
  | nil => simpa [addRows] using h.symm
  | cons a as ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at h
      simp [addRows,ih bs h]

theorem evalBern_addRows (f:A→+ℝ) (x:ℝ) (as bs:List A) (h:as.length=bs.length) :
    evalBern f x (addRows as bs)=evalBern f x as+evalBern f x bs := by
  induction as generalizing bs with
  | nil => simp [addRows,evalBern]
  | cons a as ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at h
      simp [addRows,evalBern,addRows_length as bs h,ih bs h,← h]
      ring

def constBern (a:A) : Nat → List A
  | 0 => [a]
  | n+1 => elevate (constBern a n)

theorem constBern_length (a:A) (n:Nat) : (constBern a n).length=n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [constBern,elevate_length,ih]

theorem evalBern_constBern (f:A→+ℝ) (x:ℝ) (a:A) (n:Nat) :
    evalBern f x (constBern a n)=f a := by
  induction n with
  | zero => simp [constBern,evalBern]
  | succ n ih => rw [constBern,evalBern_elevate,ih]

def toBern : List A → List A
  | [] => []
  | a::as => addRows (constBern a as.length) (0::toBern as)

theorem toBern_length (as:List A) : (toBern as).length=as.length := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    rw [toBern,addRows_length]
    · simp [constBern_length]
    · simp [constBern_length,ih]

theorem evalBern_toBern (f:A→+ℝ) (x:ℝ) (as:List A) :
    evalBern f x (toBern as)=evalPower f x as := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    rw [toBern,evalBern_addRows]
    · simp [evalBern_constBern,evalBern,evalPower,ih]
    · simp [constBern_length,toBern_length]

theorem evalBern_nonneg (f:A→+ℝ) (x:ℝ) (hx:0≤x) (hxx:x≤1) (as:List A)
    (h:∀ a∈as,0≤f a) : 0≤evalBern f x as := by
  induction as with
  | nil => simp [evalBern]
  | cons a as ih =>
    have ha:=h a (by simp)
    have hb:=ih (fun b hb=>h b (by simp [hb]))
    have hx' : 0≤1-x:=sub_nonneg.mpr hxx
    rw [evalBern]
    positivity

theorem evalPower_nonneg_of_certificate (f:A→+ℝ) (x:ℝ) (hx:0≤x) (hxx:x≤1) (as:List A)
    (h:∀ a∈toBern as,0≤f a) : 0≤evalPower f x as := by
  rw [← evalBern_toBern]
  exact evalBern_nonneg f x hx hxx _ h

end DiracBernstein

namespace DiracBernstein

def ratHom : ℚ →+ ℝ := (Rat.castHom ℝ).toAddMonoidHom

def coordEval {n:Nat} (u:ℝ) (c:Fin n→ℚ) : ℝ := ∑ i, (c i:ℝ)*u^i.val

def coordHom {n:Nat} (u:ℝ) : (Fin n→ℚ) →+ ℝ where
  toFun := coordEval u
  map_zero' := by simp [coordEval]
  map_add' a b := by simp [coordEval,Rat.cast_add,add_mul,Finset.sum_add_distrib]

theorem ratPower_ofFn (u:ℝ) (n:Nat) (c:Fin n→ℚ) :
    evalPower ratHom u (List.ofFn c)=coordEval u c := by
  induction n with
  | zero => simp [evalPower,coordEval]
  | succ n ih =>
    rw [List.ofFn_succ,evalPower,ih]
    unfold coordEval
    rw [Fin.sum_univ_succ]
    change (c 0:ℝ) + u * (∑ i:Fin n, (c i.succ:ℝ)*u^i.val) = _
    simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ]
    rw [Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl; intro i _
    rw [pow_succ]
    ring

def ratCertificate (as:List ℚ) : Bool :=
  (toBern as).all (fun a=>decide (0≤a))

theorem ratCertificate_sound (as:List ℚ) (h:ratCertificate as=true)
    (x:ℝ) (hx:0≤x) (hxx:x≤1) : 0≤evalPower ratHom x as := by
  apply evalPower_nonneg_of_certificate _ x hx hxx
  intro a ha
  have h' := (List.all_eq_true.mp h) a ha
  change 0≤(a:ℝ)
  have hq : 0≤a := of_decide_eq_true h'
  exact_mod_cast hq

def biCertificate {n:Nat} (rows:List (Fin n→ℚ)) : Bool :=
  (toBern rows).all (fun a=>ratCertificate (List.ofFn a))

theorem biCertificate_sound {n:Nat} (rows:List (Fin n→ℚ)) (h:biCertificate rows=true)
    (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) :
    0≤evalPower (coordHom u) x rows := by
  apply evalPower_nonneg_of_certificate _ x hx hxx
  intro a ha
  have hc := (List.all_eq_true.mp h) a ha
  change 0≤coordEval u a
  rw [← ratPower_ofFn]
  exact ratCertificate_sound _ hc u hu huu

end DiracBernstein

#print axioms DiracBernstein.evalPower
#print axioms DiracBernstein.evalBern
#print axioms DiracBernstein.addFirst
#print axioms DiracBernstein.elevate
#print axioms DiracBernstein.elevate_length
#print axioms DiracBernstein.elevate_nonempty
#print axioms DiracBernstein.evalBern_addFirst
#print axioms DiracBernstein.evalBern_elevate
#print axioms DiracBernstein.addRows
#print axioms DiracBernstein.addRows_length
#print axioms DiracBernstein.evalBern_addRows
#print axioms DiracBernstein.constBern
#print axioms DiracBernstein.constBern_length
#print axioms DiracBernstein.evalBern_constBern
#print axioms DiracBernstein.toBern
#print axioms DiracBernstein.toBern_length
#print axioms DiracBernstein.evalBern_toBern
#print axioms DiracBernstein.evalBern_nonneg
#print axioms DiracBernstein.evalPower_nonneg_of_certificate
#print axioms DiracBernstein.ratHom
#print axioms DiracBernstein.coordEval
#print axioms DiracBernstein.coordHom
#print axioms DiracBernstein.ratPower_ofFn
#print axioms DiracBernstein.ratCertificate
#print axioms DiracBernstein.ratCertificate_sound
#print axioms DiracBernstein.biCertificate
#print axioms DiracBernstein.biCertificate_sound
