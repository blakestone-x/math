import Mathlib.Tactic
import Mathlib.Data.Nat.Log

namespace FlexPartition
noncomputable section
open scoped BigOperators
open Finset
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def IsSign (s : ℤ) : Prop := s=1 ∨ s= -1
def IsDigit (d : ℤ) : Prop := d= -1 ∨ d=0 ∨ d=1

def Partition {I : Type*} [Fintype I] (w : I→ℤ) : Prop :=
  ∃ s : I→ℤ,(∀ i,IsSign (s i)) ∧ ∑ i,s i*w i=0

def deletedSum {I : Type*} [Fintype I] (w s : I→ℤ) (j : I) : ℤ := by
  classical
  exact ∑ i∈Finset.univ.erase j,s i*w i

def Flex {I : Type*} [Fintype I] (w : I→ℤ) : Prop :=
  ∀ j : I,∃ s : I→ℤ,(∀ i,IsSign (s i)) ∧ deletedSum w s j=0

theorem sign_neg {s : ℤ} (h : IsSign s) : IsSign (-s) := by
  rcases h with rfl|rfl <;> norm_num [IsSign]

theorem sign_abs {s : ℤ} (h : IsSign s) : |s|=1 := by
  rcases h with rfl|rfl <;> norm_num

theorem sign_bound {I : Type*} [Fintype I] (w s : I→ℤ)
    (hw : ∀ i,0≤w i) (hs : ∀ i,IsSign (s i)) :
    |∑ i,s i*w i|≤∑ i,w i := by
  calc
    _ ≤ ∑ i,|s i*w i| := Finset.abs_sum_le_sum_abs _ _
    _ = _ := Finset.sum_congr rfl (fun i _=>by rw [abs_mul,sign_abs (hs i),abs_of_nonneg (hw i),one_mul])

theorem erase_sum {I : Type*} [Fintype I] (w s : I→ℤ) (i : I) :
    deletedSum w s i = (∑ j,s j*w j)-s i*w i := by
  classical
  unfold deletedSum
  have h := Finset.sum_erase_add Finset.univ (fun j=>s j*w j) (Finset.mem_univ i)
  linarith

theorem signed_binary (J : ℕ) (z : ℤ) (hz : |z|≤2^J-1) :
    ∃ d : Fin J→ℤ,(∀ j,IsDigit (d j)) ∧ ∑ j,d j*2^j.val=z := by
  induction J generalizing z with
  | zero =>
    have hz0 : z=0 := by norm_num at hz; omega
    exact ⟨fun j=>Fin.elim0 j,fun j=>Fin.elim0 j,by simp [hz0]⟩
  | succ J ih =>
    rw [pow_succ] at hz
    have hp : (0:ℤ)<2^J := by positivity
    let v : ℤ := if z≥2^J then 1 else if z≤ -(2^J) then -1 else 0
    have hv : IsDigit v := by
      unfold v IsDigit
      split_ifs <;> norm_num
    have hr : |z-v*2^J|≤2^J-1 := by
      unfold v
      rw [abs_le] at hz ⊢
      split <;> rename_i hh
      · simp
        omega
      · split <;> rename_i hh'
        · simp; omega
        · simp; omega
    obtain ⟨d,hd,hs⟩ := ih (z-v*2^J) hr
    refine ⟨Fin.snoc d v,?_ ,?_⟩
    · intro j
      refine Fin.lastCases ?_ (fun i=>?_) j
      · simpa using hv
      · simpa using hd i
    · rw [Fin.sum_univ_castSucc]
      simp [hs]

def pairSign (d : ℤ) (o b : Bool) : ℤ :=
  if d=1 then 1 else if d= -1 then -1 else if b=o then 1 else -1

theorem pairSign_valid (d : ℤ) (o b : Bool) : IsSign (pairSign d o b) := by
  unfold pairSign IsSign
  split_ifs <;> simp

theorem pairSign_sum (d : ℤ) (o : Bool) (hd : IsDigit d) :
    ∑ b : Bool,pairSign d o b=2*d := by
  rcases hd with rfl|rfl|rfl <;> cases o <;> norm_num [Fintype.sum_bool,pairSign]

theorem pairSign_zero (o : Bool) : pairSign 0 o o=1 := by simp [pairSign]

abbrev MI (J : ℕ) := Option (Option (Fin J))
abbrev FI (J : ℕ) := Option (MI J × Bool) ⊕ (Fin J × Bool × Bool)

def bWeight (M : ℤ) (j : Fin J) : ℤ := M+2^(j.val+1)

def bufWeight (M : ℤ) (J : ℕ) : FI J→ℤ
  | .inl _ => M
  | .inr (j,_,_) => bWeight M j

theorem buf_card (J : ℕ) : Fintype.card (FI J)=6*J+5 := by
  simp [FI,MI,Fintype.card_sum,Fintype.card_prod,Fintype.card_option]
  omega

theorem buf_weight_ge (M : ℤ) (J : ℕ) (i : FI J) : M≤bufWeight M J i := by
  cases i with
  | inl _ => rfl
  | inr j =>
    change M≤M+2^(j.1.val+1)
    have h : (0:ℤ)≤2^(j.1.val+1) := by positivity
    linarith

theorem buf_weight_odd (M : ℤ) (J : ℕ) (hM : Odd M) (i : FI J) : Odd (bufWeight M J i) := by
  cases i with
  | inl _ => exact hM
  | inr j =>
    change Odd (M+2^(j.1.val+1))
    rw [pow_succ]
    obtain ⟨k,hk⟩ := hM
    exact ⟨k+2^j.1.val,by omega⟩

def mDigit (r : ℤ) (d : Fin J→ℤ) : MI J→ℤ
  | none => r
  | some none => 0
  | some (some j) => -d j

def bDigit (d : Fin J→ℤ) (choice : Fin J→Bool) (j : Fin J) (p : Bool) : ℤ :=
  if p=choice j then d j else 0

theorem mDigit_valid (r : ℤ) (d : Fin J→ℤ) (hr : IsDigit r) (hd : ∀ j,IsDigit (d j)) :
    ∀ i,IsDigit (mDigit r d i) := by
  intro i
  cases i with
  | none => exact hr
  | some i =>
    cases i with
    | none => simp [mDigit,IsDigit]
    | some j => rcases hd j with h|h|h <;> simp [mDigit,h,IsDigit]

theorem bDigit_valid (d : Fin J→ℤ) (choice : Fin J→Bool) (hd : ∀ j,IsDigit (d j)) :
    ∀ j p,IsDigit (bDigit d choice j p) := by
  intro j p
  unfold bDigit
  split
  · exact hd j
  · simp [IsDigit]

def bufSign (r : ℤ) (d : Fin J→ℤ) (choice : Fin J→Bool)
    (mo : MI J→Bool) (bo : Fin J→Bool→Bool) : FI J→ℤ
  | .inl none => 1
  | .inl (some (i,b)) => pairSign (mDigit r d i) (mo i) b
  | .inr (j,p,b) => pairSign (bDigit d choice j p) (bo j p) b

theorem bufSign_valid (r : ℤ) (d : Fin J→ℤ) (choice : Fin J→Bool)
    (mo : MI J→Bool) (bo : Fin J→Bool→Bool) : ∀ i,IsSign (bufSign r d choice mo bo i) := by
  intro i
  rcases i with (i|⟨j,p,b⟩)
  · rcases i with _|⟨i,b⟩
    · simp [bufSign,IsSign]
    · exact pairSign_valid _ _ _
  · exact pairSign_valid _ _ _

theorem bDigit_sum (d : Fin J→ℤ) (choice : Fin J→Bool) (j : Fin J) :
    ∑ p : Bool,bDigit d choice j p=d j := by
  cases h : choice j <;> simp [Fintype.sum_bool,bDigit,h]

theorem mDigit_sum (r : ℤ) (d : Fin J→ℤ) :
    ∑ i : MI J,mDigit r d i=r-∑ j,d j := by
  rw [Fintype.sum_option,Fintype.sum_option]
  simp [mDigit,Finset.sum_neg_distrib,sub_eq_add_neg]

theorem bufSign_sum (M r : ℤ) (d : Fin J→ℤ) (choice : Fin J→Bool)
    (mo : MI J→Bool) (bo : Fin J→Bool→Bool)
    (hr : IsDigit r) (hd : ∀ j,IsDigit (d j)) :
    (∑ i,bufSign r d choice mo bo i*bufWeight M J i) =
      M+2*(r*M+∑ j,d j*2^(j.val+1)) := by
  rw [Fintype.sum_sum_type,Fintype.sum_option,Fintype.sum_prod_type,Fintype.sum_prod_type]
  change 1*M+(∑ i : MI J,∑ b : Bool,pairSign (mDigit r d i) (mo i) b*M)+
     (∑ j : Fin J,∑ p : Bool×Bool,pairSign (bDigit d choice j p.1) (bo j p.1) p.2*bWeight M j)=_
  simp_rw [Fintype.sum_prod_type]
  simp_rw [←Finset.sum_mul,pairSign_sum _ _ (mDigit_valid r d hr hd _),pairSign_sum _ _ (bDigit_valid d choice hd _ _)]
  rw [←Finset.mul_sum,mDigit_sum]
  have hb : (∑ j : Fin J,(∑ p : Bool,2*bDigit d choice j p)*bWeight M j)=
      ∑ j,2*d j*bWeight M j := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [←Finset.mul_sum,bDigit_sum]
  rw [hb]
  simp_rw [bWeight,mul_add]
  rw [Finset.sum_add_distrib,←Finset.sum_mul,←Finset.mul_sum]
  have he : (∑ j : Fin J,2*d j*2^(j.val+1))=2*(∑ j,d j*2^(j.val+1)) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun j _=>by ring)
  rw [he]
  ring

theorem buffer_digits (M c : ℤ) (J : ℕ) (hM : 0<M) (hodd : Odd M)
    (hJ : M≤2^J-1) (hc : |c|≤M) :
    ∃ r : ℤ,∃ d : Fin J→ℤ, IsDigit r ∧ (∀ j,IsDigit (d j)) ∧
      r*M+∑ j,d j*2^(j.val+1)=c := by
  let r : ℤ := if Even c then 0 else 1
  have hr : IsDigit r := by unfold r IsDigit; split <;> simp
  have he : Even (c-r*M) := by
    unfold r
    split
    · simpa using ‹Even c›
    · have hcodd : Odd c := (Int.even_or_odd c).resolve_left ‹¬Even c›
      obtain ⟨x,hx⟩ := hcodd
      obtain ⟨y,hy⟩ := hodd
      exact ⟨x-y,by simp; omega⟩
  obtain ⟨z,hz⟩ := he
  have hb : |z|≤2^J-1 := by
    have hr' : r=0 ∨ r=1 := by unfold r; split <;> simp
    rw [abs_le] at hc ⊢
    rcases hr' with h|h <;> rw [h] at hz <;> simp at hz <;> omega
  obtain ⟨d,hd,hs⟩ := signed_binary J z hb
  refine ⟨r,d,hr,hd,?_⟩
  have hsum : (∑ j : Fin J,d j*2^(j.val+1))=2*z := by
    rw [←hs,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    rw [pow_succ]
    ring
  rw [hsum]
  linarith

theorem buffer_residual (M r : ℤ) (J : ℕ) (hM : 0<M) (hodd : Odd M)
    (hJ : M≤2^J-1) (hr : |r|<M) (hro : Odd r) :
    ∃ s : FI J→ℤ,(∀ i,IsSign (s i)) ∧ ∑ i,s i*bufWeight M J i=r := by
  obtain ⟨z,hz⟩ : Even (r-M) := by
    obtain ⟨x,hx⟩ := hro
    obtain ⟨y,hy⟩ := hodd
    exact ⟨x-y,by omega⟩
  have hz' : |z|≤M := by rw [abs_lt] at hr; rw [abs_le]; omega
  obtain ⟨r',d,hr',hd,hs⟩ := buffer_digits M z J hM hodd hJ hz'
  let s := bufSign r' d (fun _=>false) (fun _=>false) (fun _ _=>false)
  exact ⟨s,bufSign_valid _ _ _ _ _,by rw [bufSign_sum _ _ _ _ _ _ hr' hd,hs]; omega⟩

theorem buffer_flex (M : ℤ) (J : ℕ) (hM : 0<M) (hodd : Odd M)
    (hJ : M≤2^J-1) (hupper : ∀ j : Fin J,(2:ℤ)^j.val≤M) :
    Flex (bufWeight M J) := by
  intro i
  cases i with
  | inl i =>
    let d : Fin J→ℤ := fun _=>0
    let mo : MI J→Bool := fun h=>match i with
      | none=>false
      | some (j,b)=>if h=j then b else false
    let s := bufSign 0 d (fun _=>false) mo (fun _ _=>false)
    have hd : ∀ j,IsDigit (d j) := by simp [d,IsDigit]
    have hsum := bufSign_sum M 0 d (fun _=>false) mo (fun _ _=>false) (by simp [IsDigit]) hd
    have hsum' : (∑ i,s i*bufWeight M J i)=M := by
      change (∑ i,bufSign 0 d (fun _=>false) mo (fun _ _=>false) i*bufWeight M J i)=M
      rw [hsum]
      simp [d]
    have hsi : s (.inl i)=1 := by
      cases i with
      | none => rfl
      | some p =>
        rcases p with ⟨j,b⟩
        cases j with
        | none => simp [s,mo,bufSign,mDigit,d,pairSign]
        | some j => cases j <;> simp [s,mo,bufSign,mDigit,d,pairSign]
    refine ⟨s,bufSign_valid _ _ _ _ _,?_⟩
    rw [erase_sum,hsum',hsi]
    simp [bufWeight]
  | inr p =>
    rcases p with ⟨j,b,o⟩
    let c : ℤ := 2^j.val
    have hc : |c|≤M := by rw [abs_of_nonneg (by dsimp [c]; positivity)]; exact hupper j
    obtain ⟨r,d,hr,hd,hs⟩ := buffer_digits M c J hM hodd hJ hc
    let choice : Fin J→Bool := fun i=>if i=j then !b else false
    let bo : Fin J→Bool→Bool := fun i p=>if i=j ∧ p=b then o else false
    let s := bufSign r d choice (fun _=>false) bo
    have hsi : s (.inr (j,b,o))=1 := by
      cases b <;> simp [s,bufSign,choice,bo,bDigit,pairSign]
    refine ⟨s,bufSign_valid _ _ _ _ _,?_⟩
    rw [erase_sum,show (∑ i,s i*bufWeight M J i)=M+2*c from
      (bufSign_sum M r d choice (fun _=>false) bo hr hd).trans (by rw [hs]),hsi]
    simp [bufWeight,bWeight,c,pow_succ]
    ring

def bufferJ (M : ℤ) : ℕ := M.toNat.log2+1

theorem buffer_parameters_fixed (M : ℤ) (hM : 0<M) :
    M≤2^(bufferJ M)-1 ∧ ∀ j : Fin (bufferJ M),(2:ℤ)^j.val≤M := by
  let N := M.toNat
  have hN : (N:ℤ)=M := Int.toNat_of_nonneg hM.le
  have hn : N≠0 := by omega
  let J := N.log2+1
  have hlow : 2^N.log2≤N := (Nat.le_log2 hn).1 le_rfl
  have hhi : N<2^J := by
    by_contra h
    have hle := (Nat.le_log2 hn).2 (le_of_not_gt h)
    dsimp [J] at hle
    omega
  change M≤2^J-1 ∧ ∀ j : Fin J,(2:ℤ)^j.val≤M
  refine ⟨?_,?_⟩
  · have hh : (N:ℤ)<2^J := by exact_mod_cast hhi
    omega
  · intro j
    have hj : j.val≤N.log2 := by have hj := j.isLt; dsimp [J] at hj; omega
    have hh : 2^j.val≤N := (Nat.pow_le_pow_right (by decide : 0<2) hj).trans hlow
    have hh' : (2:ℤ)^j.val≤(N:ℤ) := by exact_mod_cast hh
    simpa [hN] using hh'

section Anchors
variable {P F : Type*} [Fintype P] [Fintype F] [DecidableEq P] [DecidableEq F]

abbrev AI (P F : Type*) := (P ⊕ F) ⊕ Bool

def anchorWeight (p : P→ℤ) (f : F→ℤ) : AI P F→ℤ
  | .inl (.inl i) => p i
  | .inl (.inr i) => f i
  | .inr _ => ∑ i,f i

def combine (s : P→ℤ) (t : F→ℤ) (a : Bool→ℤ) : AI P F→ℤ
  | .inl (.inl i) => s i
  | .inl (.inr i) => t i
  | .inr b => a b

def opposite : Bool→ℤ := fun b=>if b then 1 else -1

theorem opposite_valid (b : Bool) : IsSign (opposite b) := by cases b <;> simp [opposite,IsSign]

theorem combine_valid (s : P→ℤ) (t : F→ℤ) (a : Bool→ℤ)
    (hs : ∀ i,IsSign (s i)) (ht : ∀ i,IsSign (t i)) (ha : ∀ i,IsSign (a i)) :
    ∀ i,IsSign (combine s t a i) := by
  rintro ((i|i)|i)
  · exact hs i
  · exact ht i
  · exact ha i

theorem combine_sum (p : P→ℤ) (f : F→ℤ) (s : P→ℤ) (t : F→ℤ) (a : Bool→ℤ) :
    (∑ i,combine s t a i*anchorWeight p f i)=
      (∑ i,s i*p i)+(∑ i,t i*f i)+(a true+a false)*(∑ i,f i) := by
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type,Fintype.sum_bool]
  simp only [combine,anchorWeight]
  ring

theorem calc_anchor_sum (p : P→ℤ) (f : F→ℤ) (s : AI P F→ℤ) :
    (∑ i,s i*anchorWeight p f i)=
      (∑ i,s (.inl (.inl i))*p i)+(∑ i,s (.inl (.inr i))*f i)+
        (s (.inr true)+s (.inr false))*(∑ i,f i) := by
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type,Fintype.sum_bool]
  simp only [anchorWeight]
  ring

theorem sign_mul {x y : ℤ} (hx : IsSign x) (hy : IsSign y) : IsSign (x*y) := by
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;> norm_num [IsSign]

theorem sign_sq {x : ℤ} (hx : IsSign x) : x*x=1 := by
  rcases hx with rfl|rfl <;> norm_num

theorem anchor_forces_partition (p : P→ℤ) (f : F→ℤ)
    (hp : ∀ i,0≤p i) (hf : ∀ i,(∑ j,p j)<f i)
    (h : Flex (anchorWeight p f)) : Partition p := by
  obtain ⟨s,hs,he⟩ := h (.inr true)
  let d := s (.inr false)
  let u : P→ℤ := fun i=>d*s (.inl (.inl i))
  let v : F→ℤ := fun i=>d*s (.inl (.inr i))
  have hu : ∀ i,IsSign (u i) := fun i=>sign_mul (hs _) (hs _)
  have hv : ∀ i,IsSign (v i) := fun i=>sign_mul (hs _) (hs _)
  rw [erase_sum,calc_anchor_sum] at he
  simp only [anchorWeight] at he
  have hsum : (∑ i,u i*p i)+(∑ i,v i*f i)+(∑ i,f i)=0 := by
    have hh : (∑ i,s (.inl (.inl i))*p i)+(∑ i,s (.inl (.inr i))*f i)+d*(∑ i,f i)=0 := by
      dsimp [d]
      linarith
    have hd := congrArg (fun x : ℤ=>d*x) hh
    have hdd : d*d=1 := sign_sq (hs _)
    simp only [mul_add,mul_zero] at hd
    rw [←mul_assoc,hdd,one_mul] at hd
    unfold u v
    simp_rw [mul_assoc]
    rw [←Finset.mul_sum,←Finset.mul_sum]
    exact hd
  let S := ∑ i,p i
  have hS : 0≤S := Finset.sum_nonneg (fun i _=>hp i)
  have hbound : |∑ i,u i*p i|≤S := sign_bound p u hp hu
  have hfpos : ∀ i,0≤f i := fun i=>by have hh := hf i; change S<f i at hh; omega
  have hnon : ∀ i,0≤(v i+1)*f i := by
    intro i
    apply mul_nonneg _ (hfpos i)
    rcases hv i with h|h <;> omega
  have hneg : ∀ i,v i= -1 := by
    intro i
    rcases hv i with hpos|hneg
    · have hh : (v i+1)*f i≤∑ j,(v j+1)*f j :=
        Finset.single_le_sum (fun j _=>hnon j) (Finset.mem_univ i)
      simp only [add_mul,Finset.sum_add_distrib,one_mul] at hh
      rw [hpos] at hh
      have hf' := hf i
      change S<f i at hf'
      rw [abs_le] at hbound
      omega
    · exact hneg
  have hvs : (∑ i,v i*f i)= -(∑ i,f i) := by
    rw [←Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl (fun i _=>by simp [hneg i])
  refine ⟨u,hu,?_⟩
  rw [hvs] at hsum
  linarith

theorem anchors_suffice (p : P→ℤ) (f : F→ℤ) (hp : ∀ i,0≤p i) (hpo : ∀ i,Odd (p i))
    (hflex : Flex f)
    (hres : ∀ r : ℤ,Odd r→|r|≤(∑ i,p i)→∃ t : F→ℤ,(∀ i,IsSign (t i)) ∧ ∑ i,t i*f i=r)
    (hP : Partition p) : Flex (anchorWeight p f) := by
  obtain ⟨s,hs,hzero⟩ := hP
  intro j
  rcases j with (i|b)
  · cases i with
    | inl i =>
      let r := s i*p i
      have hro : Odd r := by
        rcases hs i with h|h
        · simpa [r,h] using hpo i
        · have hh := hpo i
          obtain ⟨l,hl⟩ := hh
          exact ⟨-l-1,by dsimp [r]; rw [h]; omega⟩
      have hrb : |r|≤∑ j,p j := by
        dsimp [r]
        rw [abs_mul,sign_abs (hs i),one_mul,abs_of_nonneg (hp i)]
        exact Finset.single_le_sum (fun j _=>hp j) (Finset.mem_univ i)
      obtain ⟨t,ht,htsum⟩ := hres r hro hrb
      refine ⟨combine s t opposite,combine_valid s t opposite hs ht opposite_valid,?_⟩
      rw [erase_sum,combine_sum,hzero,htsum]
      simp [opposite,combine,anchorWeight,r]
    | inr i =>
      obtain ⟨t,ht,htsum⟩ := hflex i
      rw [erase_sum] at htsum
      refine ⟨combine s t opposite,combine_valid s t opposite hs ht opposite_valid,?_⟩
      rw [erase_sum,combine_sum,hzero]
      simp [opposite,combine,anchorWeight]
      exact htsum
  · let t : F→ℤ := fun _=> -1
    have ht : ∀ i,IsSign (t i) := by simp [t,IsSign]
    have htsum : ∑ i,t i*f i= -(∑ i,f i) := by simp [t,Finset.sum_neg_distrib]
    refine ⟨combine s t (fun _=>1),combine_valid s t _ hs ht (by simp [IsSign]),?_⟩
    rw [erase_sum,combine_sum,hzero,htsum]
    simp [combine,anchorWeight]
    ring

theorem anchor_iff (p : P→ℤ) (f : F→ℤ) (hp : ∀ i,0≤p i) (hpo : ∀ i,Odd (p i))
    (hf : ∀ i,(∑ j,p j)<f i) (hflex : Flex f)
    (hres : ∀ r : ℤ,Odd r→|r|≤(∑ i,p i)→∃ t : F→ℤ,(∀ i,IsSign (t i)) ∧ ∑ i,t i*f i=r) :
    Flex (anchorWeight p f) ↔ Partition p :=
  ⟨anchor_forces_partition p f hp hf,anchors_suffice p f hp hpo hflex hres⟩

end Anchors
section Preprocess
variable {I : Type*} [Fintype I] [DecidableEq I]

def preWeight (a : I→ℤ) : I⊕I→ℤ
  | .inl i => 2*((Fintype.card I:ℤ)+1)*a i+1
  | .inr _ => 1

theorem pre_pos (a : I→ℤ) (ha : ∀ i,0<a i) : ∀ i,0<preWeight a i := by
  rintro (i|i)
  · dsimp [preWeight]
    have hn : 0≤(Fintype.card I:ℤ) := Int.natCast_nonneg _
    have hh : 0≤2*((Fintype.card I:ℤ)+1)*a i := mul_nonneg (by omega) (ha i).le
    linarith
  · simp [preWeight]

theorem pre_odd (a : I→ℤ) (i : I⊕I) : Odd (preWeight a i) := by
  cases i with
  | inl i => exact ⟨((Fintype.card I:ℤ)+1)*a i,by simp [preWeight]; ring⟩
  | inr i => exact ⟨0,by simp [preWeight]⟩

theorem pre_signed_sum (a : I→ℤ) (s : I⊕I→ℤ) :
    ∑ i,s i*preWeight a i =
      2*((Fintype.card I:ℤ)+1)*(∑ i,s (.inl i)*a i)+
      (∑ i,s (.inl i))+(∑ i,s (.inr i)) := by
  rw [Fintype.sum_sum_type]
  simp only [preWeight,mul_one,mul_add]
  rw [Finset.sum_add_distrib]
  have h : (∑ i,s (.inl i)*(2*((Fintype.card I:ℤ)+1)*a i))=
      2*((Fintype.card I:ℤ)+1)*(∑ i,s (.inl i)*a i) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _=>by ring)
  have h' : (∑ i,s (.inl i)*((2*(Fintype.card I:ℤ)+2)*a i))=
      (2*(Fintype.card I:ℤ)+2)*(∑ i,s (.inl i)*a i) := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun i _=>by ring)
  rw [h']

theorem preprocess_iff (a : I→ℤ) : Partition (preWeight a) ↔ Partition a := by
  constructor
  · rintro ⟨s,hs,hzero⟩
    let L : I→ℤ := fun i=>s (.inl i)
    let R : I→ℤ := fun i=>s (.inr i)
    have hL : ∀ i,IsSign (L i) := fun i=>hs _
    have hR : ∀ i,IsSign (R i) := fun i=>hs _
    have hboundL : |∑ i,L i|≤(Fintype.card I:ℤ) := by
      simpa using sign_bound (fun _ : I=>(1:ℤ)) L (by simp) hL
    have hboundR : |∑ i,R i|≤(Fintype.card I:ℤ) := by
      simpa using sign_bound (fun _ : I=>(1:ℤ)) R (by simp) hR
    let z := ∑ i,L i*a i
    have hsum : 2*((Fintype.card I:ℤ)+1)*z+(∑ i,L i)+(∑ i,R i)=0 :=
      (pre_signed_sum a s).symm.trans hzero
    refine ⟨L,hL,?_⟩
    change z=0
    rw [abs_le] at hboundL hboundR
    have hscale : 0≤2*((Fintype.card I:ℤ)+1) := by positivity
    by_contra hn
    rcases lt_or_gt_of_ne hn with hneg|hpos
    · have hm := mul_le_mul_of_nonneg_left (show z≤ -1 by omega) hscale
      linarith
    · have hm := mul_le_mul_of_nonneg_left (show 1≤z by omega) hscale
      linarith
  · rintro ⟨s,hs,hzero⟩
    let t : I⊕I→ℤ := fun i=>match i with | .inl j=>s j | .inr j=> -s j
    refine ⟨t,?_,?_⟩
    · rintro (i|i)
      · exact hs i
      · exact sign_neg (hs i)
    · rw [pre_signed_sum]
      change 2*((Fintype.card I:ℤ)+1)*(∑ i,s i*a i)+(∑ i,s i)+(∑ i,-s i)=0
      rw [hzero,Finset.sum_neg_distrib]
      ring

def preS (a : I→ℤ) : ℤ := ∑ i,preWeight a i

theorem preS_nonneg (a : I→ℤ) (ha : ∀ i,0<a i) : 0≤preS a :=
  Finset.sum_nonneg (fun i _=>(pre_pos a ha i).le)

theorem preS_even (a : I→ℤ) : Even (preS a) := by
  have h := pre_signed_sum a (fun _=>1)
  simp only [one_mul,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at h
  unfold preS
  exact ⟨((Fintype.card I:ℤ)+1)*(∑ i,a i)+(Fintype.card I:ℤ),by linarith⟩

def redM (a : I→ℤ) : ℤ := preS a+1
def redJ (a : I→ℤ) : ℕ := bufferJ (redM a)

def redWeight (a : I→ℤ) : AI (I⊕I) (FI (redJ a))→ℤ :=
  anchorWeight (preWeight a) (bufWeight (redM a) (redJ a))

theorem redM_pos (a : I→ℤ) (ha : ∀ i,0<a i) : 0<redM a := by
  unfold redM
  have hh := preS_nonneg a ha
  omega

theorem redM_odd (a : I→ℤ) : Odd (redM a) := by
  obtain ⟨z,hz⟩ := preS_even a
  exact ⟨z,by unfold redM; omega⟩

theorem reduction_iff (a : I→ℤ) (ha : ∀ i,0<a i) :
    Flex (redWeight a) ↔ Partition a := by
  have hm := redM_pos a ha
  have ho := redM_odd a
  have hp := buffer_parameters_fixed (redM a) hm
  have hJ : redM a≤2^(redJ a)-1 := hp.1
  have hu : ∀ j : Fin (redJ a),(2:ℤ)^j.val≤redM a := hp.2
  unfold redWeight
  rw [anchor_iff,preprocess_iff]
  · exact fun i=>(pre_pos a ha i).le
  · exact pre_odd a
  · intro i
    have he := buf_weight_ge (redM a) (redJ a) i
    change preS a < bufWeight (redM a) (redJ a) i
    exact (show preS a<redM a by unfold redM; omega).trans_le he
  · exact buffer_flex (redM a) (redJ a) hm ho hJ hu
  · intro r hr hro
    apply buffer_residual _ r _ hm ho hJ
    · unfold redM
      change |r|≤preS a at hro
      omega
    · exact hr

theorem sum_odd_of_odd_card {T : Type*} [Fintype T] (w : T→ℤ)
    (hw : ∀ i,Odd (w i)) (hc : Odd (Fintype.card T)) : Odd (∑ i,w i) := by
  choose z hz using hw
  obtain ⟨k,hk⟩ := hc
  have h : (∑ i,w i)=(∑ i,(2*z i+1)) := Finset.sum_congr rfl (fun i _=>hz i)
  rw [Finset.sum_add_distrib,←Finset.mul_sum] at h
  simp at h
  have hk' : (Fintype.card T:ℤ)=2*(k:ℤ)+1 := by exact_mod_cast hk
  exact ⟨(∑ i,z i)+(k:ℤ),by linarith⟩

theorem bufTotal_pos (M : ℤ) (J : ℕ) (hM : 0<M) : 0<∑ i,bufWeight M J i := by
  have h : M≤∑ i,bufWeight M J i := by
    have hh := Finset.single_le_sum (f:=bufWeight M J)
      (fun i _=>hM.le.trans (buf_weight_ge M J i)) (Finset.mem_univ (.inl none))
    exact hh
  omega

theorem bufTotal_odd (M : ℤ) (J : ℕ) (hM : Odd M) : Odd (∑ i,bufWeight M J i) := by
  apply sum_odd_of_odd_card _ (buf_weight_odd M J hM)
  rw [buf_card]
  exact ⟨3*J+2,by omega⟩

theorem reduction_positive_odd (a : I→ℤ) (ha : ∀ i,0<a i) :
    ∀ i,0<redWeight a i ∧ Odd (redWeight a i) := by
  rintro ((i|i)|b)
  · exact ⟨pre_pos a ha i,pre_odd a i⟩
  · exact ⟨(redM_pos a ha).trans_le (buf_weight_ge _ _ _),buf_weight_odd _ _ (redM_odd a) _⟩
  · exact ⟨bufTotal_pos _ _ (redM_pos a ha),bufTotal_odd _ _ (redM_odd a)⟩

theorem reduction_card (a : I→ℤ) :
    Fintype.card (AI (I⊕I) (FI (redJ a)))=2*Fintype.card I+6*redJ a+7 := by
  change Fintype.card (((I⊕I)⊕FI (redJ a))⊕Bool)=_
  rw [Fintype.card_sum,Fintype.card_sum,buf_card,Fintype.card_sum,Fintype.card_bool]
  omega

theorem reduction_odd_length (a : I→ℤ) :
    Odd (Fintype.card (AI (I⊕I) (FI (redJ a)))) := by
  rw [reduction_card]
  exact ⟨Fintype.card I+3*redJ a+3,by omega⟩

end Preprocess

section IndexedLists
variable {I J : Type*} [Fintype I] [Fintype J]

theorem partition_relabel_forward (e : I ≃ J) (w : J→ℤ) :
    Partition (fun i=>w (e i)) → Partition w := by
  rintro ⟨s,hs,hz⟩
  refine ⟨fun j=>s (e.symm j),fun j=>hs _,?_⟩
  have hh := Equiv.sum_comp e.symm (fun i=>s i*w (e i))
  simpa using hh.trans hz

theorem partition_relabel (e : I ≃ J) (w : J→ℤ) :
    Partition (fun i=>w (e i)) ↔ Partition w := by
  refine ⟨partition_relabel_forward e w,?_⟩
  intro h
  exact partition_relabel_forward e.symm (fun i=>w (e i)) (by simpa using h)

theorem flex_relabel_forward (e : I ≃ J) (w : J→ℤ) :
    Flex (fun i=>w (e i)) → Flex w := by
  intro h j
  obtain ⟨s,hs,hz⟩ := h (e.symm j)
  refine ⟨fun j=>s (e.symm j),fun j=>hs _,?_⟩
  rw [erase_sum] at hz ⊢
  have hh := Equiv.sum_comp e.symm (fun i=>s i*w (e i))
  apply sub_eq_zero.mpr
  simpa using hh.trans (show (∑ i,s i*w (e i))=
    s (e.symm j)*w j by simpa using (sub_eq_zero.mp hz))
  
theorem flex_relabel (e : I ≃ J) (w : J→ℤ) :
    Flex (fun i=>w (e i)) ↔ Flex w := by
  refine ⟨flex_relabel_forward e w,?_⟩
  intro h
  exact flex_relabel_forward e.symm (fun i=>w (e i)) (by simpa using h)

def indexedList (w : I→ℤ) : List ℤ :=
  List.ofFn (fun j : Fin (Fintype.card I)=>w ((Fintype.equivFin I).symm j))

theorem indexedList_length (w : I→ℤ) : (indexedList w).length=Fintype.card I :=
  List.length_ofFn

def listEquiv (w : I→ℤ) : Fin (indexedList w).length ≃ I :=
  (finCongr (indexedList_length w)).trans (Fintype.equivFin I).symm

theorem indexedList_get (w : I→ℤ) (i : Fin (indexedList w).length) :
    (indexedList w).get i=w (listEquiv w i) := by
  unfold indexedList listEquiv
  rw [List.get_ofFn]
  rfl

def ListPartition (l : List ℤ) : Prop := Partition l.get
def ListFlex (l : List ℤ) : Prop := Flex l.get

theorem indexedList_partition (w : I→ℤ) : ListPartition (indexedList w) ↔ Partition w := by
  unfold ListPartition
  rw [show (indexedList w).get=fun i=>w (listEquiv w i) from funext (indexedList_get w)]
  exact partition_relabel (listEquiv w) w

theorem indexedList_flex (w : I→ℤ) : ListFlex (indexedList w) ↔ Flex w := by
  unfold ListFlex
  rw [show (indexedList w).get=fun i=>w (listEquiv w i) from funext (indexedList_get w)]
  exact flex_relabel (listEquiv w) w

def listReduce (l : List ℤ) : List ℤ := indexedList (redWeight l.get)

theorem list_reduction (l : List ℤ) (hl : ∀ x∈l,0<x) :
    ListFlex (listReduce l) ↔ ListPartition l := by
  unfold listReduce ListPartition
  rw [indexedList_flex]
  exact reduction_iff l.get (fun i=>hl _ (List.mem_iff_get.mpr ⟨i,rfl⟩))

theorem list_reduction_positive_odd (l : List ℤ) (hl : ∀ x∈l,0<x) :
    ∀ x∈listReduce l,0<x ∧ Odd x := by
  unfold listReduce
  intro x hx
  obtain ⟨i,rfl⟩ := List.mem_iff_get.mp hx
  rw [indexedList_get]
  exact reduction_positive_odd l.get (fun i=>hl _ (List.mem_iff_get.mpr ⟨i,rfl⟩)) _

theorem list_reduction_odd_length (l : List ℤ) : Odd (listReduce l).length := by
  unfold listReduce
  rw [indexedList_length]
  exact reduction_odd_length l.get

theorem list_reduction_length (l : List ℤ) :
    (listReduce l).length=2*l.length+6*redJ l.get+7 := by
  unfold listReduce
  rw [indexedList_length,reduction_card,Fintype.card_fin]

theorem full_indexed_list_theorem (l : List ℤ) (hl : ∀ x∈l,0<x) :
    (∀ x∈listReduce l,0<x ∧ Odd x) ∧ Odd (listReduce l).length ∧
      (ListFlex (listReduce l) ↔ ListPartition l) :=
  ⟨list_reduction_positive_odd l hl,list_reduction_odd_length l,list_reduction l hl⟩

end IndexedLists
end
end FlexPartition





#print axioms FlexPartition.IsSign
#print axioms FlexPartition.IsDigit
#print axioms FlexPartition.Partition
#print axioms FlexPartition.deletedSum
#print axioms FlexPartition.Flex
#print axioms FlexPartition.sign_neg
#print axioms FlexPartition.sign_abs
#print axioms FlexPartition.sign_bound
#print axioms FlexPartition.erase_sum
#print axioms FlexPartition.signed_binary
#print axioms FlexPartition.pairSign
#print axioms FlexPartition.pairSign_valid
#print axioms FlexPartition.pairSign_sum
#print axioms FlexPartition.pairSign_zero
#print axioms FlexPartition.MI
#print axioms FlexPartition.FI
#print axioms FlexPartition.bWeight
#print axioms FlexPartition.bufWeight
#print axioms FlexPartition.buf_card
#print axioms FlexPartition.buf_weight_ge
#print axioms FlexPartition.buf_weight_odd
#print axioms FlexPartition.mDigit
#print axioms FlexPartition.bDigit
#print axioms FlexPartition.mDigit_valid
#print axioms FlexPartition.bDigit_valid
#print axioms FlexPartition.bufSign
#print axioms FlexPartition.bufSign_valid
#print axioms FlexPartition.bDigit_sum
#print axioms FlexPartition.mDigit_sum
#print axioms FlexPartition.bufSign_sum
#print axioms FlexPartition.buffer_digits
#print axioms FlexPartition.buffer_residual
#print axioms FlexPartition.buffer_flex
#print axioms FlexPartition.bufferJ
#print axioms FlexPartition.buffer_parameters_fixed
#print axioms FlexPartition.AI
#print axioms FlexPartition.anchorWeight
#print axioms FlexPartition.combine
#print axioms FlexPartition.opposite
#print axioms FlexPartition.opposite_valid
#print axioms FlexPartition.combine_valid
#print axioms FlexPartition.combine_sum
#print axioms FlexPartition.calc_anchor_sum
#print axioms FlexPartition.sign_mul
#print axioms FlexPartition.sign_sq
#print axioms FlexPartition.anchor_forces_partition
#print axioms FlexPartition.anchors_suffice
#print axioms FlexPartition.anchor_iff
#print axioms FlexPartition.preWeight
#print axioms FlexPartition.pre_pos
#print axioms FlexPartition.pre_odd
#print axioms FlexPartition.pre_signed_sum
#print axioms FlexPartition.preprocess_iff
#print axioms FlexPartition.preS
#print axioms FlexPartition.preS_nonneg
#print axioms FlexPartition.preS_even
#print axioms FlexPartition.redM
#print axioms FlexPartition.redJ
#print axioms FlexPartition.redWeight
#print axioms FlexPartition.redM_pos
#print axioms FlexPartition.redM_odd
#print axioms FlexPartition.reduction_iff
#print axioms FlexPartition.sum_odd_of_odd_card
#print axioms FlexPartition.bufTotal_pos
#print axioms FlexPartition.bufTotal_odd
#print axioms FlexPartition.reduction_positive_odd
#print axioms FlexPartition.reduction_card
#print axioms FlexPartition.reduction_odd_length
#print axioms FlexPartition.partition_relabel_forward
#print axioms FlexPartition.partition_relabel
#print axioms FlexPartition.flex_relabel_forward
#print axioms FlexPartition.flex_relabel
#print axioms FlexPartition.indexedList
#print axioms FlexPartition.indexedList_length
#print axioms FlexPartition.listEquiv
#print axioms FlexPartition.indexedList_get
#print axioms FlexPartition.ListPartition
#print axioms FlexPartition.ListFlex
#print axioms FlexPartition.indexedList_partition
#print axioms FlexPartition.indexedList_flex
#print axioms FlexPartition.listReduce
#print axioms FlexPartition.list_reduction
#print axioms FlexPartition.list_reduction_positive_odd
#print axioms FlexPartition.list_reduction_odd_length
#print axioms FlexPartition.list_reduction_length
#print axioms FlexPartition.full_indexed_list_theorem
