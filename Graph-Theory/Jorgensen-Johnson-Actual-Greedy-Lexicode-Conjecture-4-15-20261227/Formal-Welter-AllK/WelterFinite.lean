import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

noncomputable section
open scoped BigOperators
open Finset
namespace WelterFinite

abbrev Bits (d : ℕ) := Fin d → ZMod 2

def low {d : ℕ} (j : Fin d) (x : Bits d) : Bits d :=
  fun i => if i < j then x i else 0

def trans {d : ℕ} (t : Bits d) (S : Finset (Bits d)) : Finset (Bits d) :=
  S.map (Equiv.addRight t).toEmbedding

def fiberCount {d : ℕ} (j : Fin d) (S : Finset (Bits d)) (r : Bits d) :=
  (S.filter fun x => low j x = r).card

def correction {d : ℕ} (j : Fin d) (S : Finset (Bits d)) : ZMod 2 :=
  ∑ r : Bits d, ((fiberCount j S r).choose 2 : ZMod 2)

def W {d : ℕ} (S : Finset (Bits d)) : Bits d :=
  fun j => (∑ x ∈ S, x j) + correction j S


theorem low_add {d : ℕ} (j : Fin d) (x y : Bits d) :
    low j (x+y) = low j x + low j y := by
  ext i
  by_cases h : i<j <;> simp [low,h]

theorem trans_card {d : ℕ} (t : Bits d) (S : Finset (Bits d)) :
    (trans t S).card = S.card := card_map _

theorem fiber_trans {d : ℕ} (j : Fin d) (t r : Bits d) (S : Finset (Bits d)) :
    fiberCount j (trans t S) (r+low j t) = fiberCount j S r := by
  unfold fiberCount trans
  rw [filter_map,card_map]
  congr 1
  ext x
  simp [low_add]

theorem correction_trans {d : ℕ} (j : Fin d) (t : Bits d) (S : Finset (Bits d)) :
    correction j (trans t S) = correction j S := by
  unfold correction
  rw [← Equiv.sum_comp (Equiv.addRight (low j t))]
  simp [fiber_trans]

theorem W_trans {d : ℕ} (t : Bits d) (S : Finset (Bits d)) (h : Odd S.card) :
    W (trans t S) = W S + t := by
  ext j
  simp only [W,correction_trans]
  unfold trans
  rw [sum_map]
  change (∑ x ∈ S, (x j+t j))+correction j S = (∑ x ∈ S, x j)+correction j S+t j
  rw [sum_add_distrib,sum_const,nsmul_eq_mul]
  have hc : (S.card : ZMod 2) = 1 := by
    rw [← ZMod.natCast_mod S.card 2,Nat.odd_iff.mp h]
    norm_num
  rw [hc,one_mul]
  ring

theorem trans_mem {d : ℕ} (t x : Bits d) (S : Finset (Bits d)) :
    x+t ∈ trans t S ↔ x ∈ S := by
  simp [trans]

theorem trans_comp {d : ℕ} (t u : Bits d) (S : Finset (Bits d)) :
    trans u (trans t S) = trans (t+u) S := by
  ext x
  simp only [trans,mem_map,Equiv.coe_toEmbedding]
  constructor
  · rintro ⟨y,⟨z,hz,rfl⟩,rfl⟩
    exact ⟨z,hz,by change z+(t+u)=(z+t)+u; abel⟩
  · rintro ⟨z,hz,rfl⟩
    exact ⟨z+t,⟨z,hz,rfl⟩,by change (z+t)+u=z+(t+u); abel⟩

theorem trans_zero {d : ℕ} (S : Finset (Bits d)) : trans 0 S = S := by
  ext x
  simp [trans]

theorem two_add {d : ℕ} (t : Bits d) : t+t=0 := by
  ext j
  change t j+t j=0
  rw [← two_mul]
  rw [show (2:ZMod 2)=0 by exact ZMod.natCast_self 2,zero_mul]

theorem trans_involutive {d : ℕ} (t : Bits d) (S : Finset (Bits d)) :
    trans t (trans t S) = S := by rw [trans_comp,two_add,trans_zero]

def level (d m : ℕ) (v : Bits d) : Finset (Finset (Bits d)) :=
  ((univ : Finset (Bits d)).powersetCard m).filter fun S => W S = v

theorem level_mem {d m : ℕ} {v : Bits d} {S : Finset (Bits d)} :
    S ∈ level d m v ↔ S.card=m ∧ W S=v := by
  simp [level,mem_powersetCard]

theorem level_uniform (d m : ℕ) (hm : Odd m) (v u : Bits d) :
    (level d m v).card=(level d m u).card := by
  apply card_bij' (fun S _ => trans (v+u) S) (fun S _ => trans (v+u) S)
  · intro S hS
    rw [level_mem] at hS ⊢
    refine ⟨by rw [trans_card,hS.1],?_⟩
    rw [W_trans _ _ (hS.1 ▸ hm),hS.2,← add_assoc,two_add,zero_add]
  · intro S hS
    rw [level_mem] at hS ⊢
    refine ⟨by rw [trans_card,hS.1],?_⟩
    rw [W_trans _ _ (hS.1 ▸ hm),hS.2,add_comm v u,← add_assoc,two_add,zero_add]
  · intro S hS
    exact trans_involutive _ _
  · intro S hS
    exact trans_involutive _ _

theorem bits_card (d : ℕ) : Fintype.card (Bits d) = 2^d := by
  simp [Bits,ZMod.card]

theorem level_histogram (d m : ℕ) (hm : Odd m) (v : Bits d) :
    2^d*(level d m v).card=(2^d).choose m := by
  let P := (univ : Finset (Bits d)).powersetCard m
  have h := card_eq_sum_card_fiberwise (s:=P) (t:=univ) (f:=W) (by intro x hx; simp)
  have hp : P.card = (2^d).choose m := by simp [P,card_powersetCard]
  change P.card = ∑ u : Bits d, (level d m u).card at h
  rw [hp] at h
  simp_rw [level_uniform d m hm _ v] at h
  simpa [bits_card] using h.symm

#print axioms W_trans
#print axioms level_uniform
#print axioms level_histogram

def toggle {d : ℕ} (j : Fin d) : Bits d := fun i => if i=j then 1 else 0

theorem low_toggle {d : ℕ} (j : Fin d) : low j (toggle j) = 0 := by
  ext i
  by_cases h : i<j
  · have hne : i ≠ j := ne_of_lt h
    simp [low,toggle,h,hne]
  · simp [low,h]

theorem bit_cases (x : ZMod 2) : x=0 ∨ x=1 := by
  have hx := ZMod.val_lt x
  have h : x.val=0 ∨ x.val=1 := by omega
  exact h.imp (ZMod.val_eq_zero x).1 (ZMod.val_eq_one (by decide) x).1

theorem bit_add_one_ne (x : ZMod 2) : x+1 ≠ x := by
  rcases bit_cases x with h|h <;> rw [h]
  · decide
  · decide

theorem toggle_zero_one (x : ZMod 2) : x+1=0 ↔ x=1 := by
  rcases bit_cases x with h|h <;> rw [h] <;> decide

theorem fiber_even_full {d : ℕ} (j : Fin d) (r : Bits d) :
    Even (fiberCount j univ r) := by
  let F : Finset (Bits d) := univ.filter fun x => low j x=r
  let A := F.filter fun x => x j=0
  let B := F.filter fun x => x j≠0
  have hu : A∪B=F := by ext x; simp [A,B]; tauto
  have hd : Disjoint A B := by rw [Finset.disjoint_left]; intro x hx hy; simp [A,B] at hx hy; exact hy.2 hx.2
  have hc : A.card=B.card := by
    apply card_bij' (fun x _ => x+toggle j) (fun x _ => x+toggle j)
    · intro x hx
      simp [A,F] at hx
      simp [B,F,low_add,low_toggle,toggle,hx.1,hx.2]
    · intro x hx
      simp [B,F] at hx
      have hx1 : x j=1 := (bit_cases _).resolve_left hx.2
      simp [A,F,low_add,low_toggle,toggle,hx.1,hx1,toggle_zero_one]
    · intro x hx
      rw [add_assoc,two_add,add_zero]
    · intro x hx
      rw [add_assoc,two_add,add_zero]
  have hcard : F.card=A.card+B.card := by rw [← card_union_of_disjoint hd,hu]
  exact ⟨A.card,by change F.card=A.card+A.card; omega⟩

theorem choose_add_two (a b : ℕ) :
    (a+b).choose 2 = a.choose 2 + b.choose 2 + a*b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [show a+(b+1)=a+b+1 by omega,Nat.choose_succ_succ,Nat.choose_succ_succ,
        Nat.choose_one_right,Nat.choose_one_right,ih]
    ring

theorem choose_even_cast (q : ℕ) : (( (q+q).choose 2 : ℕ) : ZMod 2) = (q : ZMod 2) := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [show q+1+(q+1)=q+q+2 by omega,choose_add_two]
    push_cast
    rw [ih]
    have h2 : (2:ZMod 2)=0 := ZMod.natCast_self 2
    norm_num at *
    -- arithmetic in characteristic two
    simp [h2]
    
#print axioms fiber_even_full
#print axioms choose_add_two
#print axioms choose_even_cast

theorem full_card_multiple_four (d : ℕ) (hd : 2≤d) : 4 ∣ 2^d := by
  obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le hd
  rw [hr,pow_add]
  norm_num

theorem correction_full_zero {d : ℕ} (hd : 2≤d) (j : Fin d) :
    correction j univ=0 := by
  have hEven (r : Bits d) := fiber_even_full j r
  have htwice (r : Bits d) : 2*(fiberCount j univ r / 2)=fiberCount j univ r := by
    obtain ⟨q,hq⟩ := hEven r
    omega
  have hchoose (r : Bits d) :
      ((fiberCount j univ r).choose 2 : ZMod 2) = (fiberCount j univ r / 2 : ℕ) := by
    obtain ⟨q,hq⟩ := hEven r
    rw [hq,choose_even_cast]
    congr 1
    omega
  have hsum := card_eq_sum_card_fiberwise (s:=(univ : Finset (Bits d))) (t:=univ)
      (f:=low j) (by intro x hx; simp)
  change Fintype.card (Bits d) = ∑ r : Bits d, fiberCount j univ r at hsum
  rw [bits_card] at hsum
  let Q := ∑ r : Bits d, fiberCount j univ r / 2
  have hQ : 2*Q=2^d := by
    dsimp [Q]
    rw [mul_sum]
    simp_rw [htwice]
    exact hsum.symm
  have hQeven : 2 ∣ Q := by
    obtain ⟨r,hr⟩ := full_card_multiple_four d hd
    exact ⟨r,by omega⟩
  unfold correction
  simp_rw [hchoose]
  rw [← Nat.cast_sum]
  exact (ZMod.natCast_eq_zero_iff Q 2).2 hQeven

theorem singleton_full_zero {d : ℕ} (hd : 2≤d) (j : Fin d) :
    (∑ x : Bits d, x j)=0 := by
  let A : Finset (Bits d) := univ.filter fun x => x j=0
  let B : Finset (Bits d) := univ.filter fun x => x j≠0
  have hu : A∪B=univ := by ext x; simp [A,B]; tauto
  have hdis : Disjoint A B := by rw [Finset.disjoint_left]; intro x hx hy; simp [A,B] at hx hy; exact hy hx
  have hcard : A.card=B.card := by
    apply card_bij' (fun x _ => x+toggle j) (fun x _ => x+toggle j)
    · intro x hx
      simp [A] at hx
      simp [B,toggle,hx]
    · intro x hx
      simp [B] at hx
      have hx1 : x j=1 := (bit_cases _).resolve_left hx
      simp [A,toggle,hx1,toggle_zero_one]
    · intro x hx; rw [add_assoc,two_add,add_zero]
    · intro x hx; rw [add_assoc,two_add,add_zero]
  have htotal : 2^d = A.card+B.card := by rw [← card_union_of_disjoint hdis,hu,card_univ,bits_card]
  have hB : 2 ∣ B.card := by
    obtain ⟨r,hr⟩ := full_card_multiple_four d hd
    exact ⟨r,by omega⟩
  rw [← hu,sum_union hdis]
  have hA0 : ∑ x ∈ A,x j=0 := by
    apply sum_eq_zero
    intro x hx
    simpa [A] using hx
  have hB1 : ∑ x ∈ B,x j=(B.card:ZMod 2) := by
    calc
      _ = ∑ x ∈ B,(1:ZMod 2) := by
        apply sum_congr rfl
        intro x hx
        exact (bit_cases _).resolve_left (by simpa [B] using hx)
      _ = _ := by simp
  rw [hA0,hB1,zero_add]
  exact (ZMod.natCast_eq_zero_iff B.card 2).2 hB

#print axioms correction_full_zero
#print axioms singleton_full_zero

theorem fiber_union {d : ℕ} (j : Fin d) (r : Bits d) (A B : Finset (Bits d)) (h : Disjoint A B) :
    fiberCount j (A∪B) r = fiberCount j A r + fiberCount j B r := by
  unfold fiberCount
  rw [filter_union,card_union_of_disjoint]
  exact h.mono (filter_subset _ _) (filter_subset _ _)

theorem missing_pair_fiber {d : ℕ} (j : Fin d) (r c e : Bits d) (hne : c≠e)
    (hlo : low j c=low j e) :
    fiberCount j {c,e} r = if r=low j c then 2 else 0 := by
  unfold fiberCount
  by_cases h : r=low j c
  · subst r
    have hF : ({c,e}:Finset (Bits d)).filter (fun x => low j x=low j c) = {c,e} := by
      ext x; simp only [mem_filter,mem_insert,mem_singleton]; constructor
      · exact fun h=>h.1
      · intro hx; exact ⟨hx,by rcases hx with rfl|rfl <;> simp [hlo]⟩
    rw [hF,if_pos rfl,card_insert_of_notMem (by simpa using hne),card_singleton]
  · have hc : low j c ≠ r := Ne.symm h
    have he : low j e ≠ r := by rwa [← hlo]
    simp [hc,he,h]

theorem pair_bit_sum (x y : ZMod 2) (h : x≠y) : x+y=1 := by
  rcases bit_cases x with hx|hx <;> rcases bit_cases y with hy|hy <;> simp_all

theorem char_two_add_self (x : ZMod 2) : x+x=0 := by
  rw [← two_mul,show (2:ZMod 2)=0 by exact ZMod.natCast_self 2,zero_mul]

theorem square_bit (x : ZMod 2) : x*x=x := by
  rcases bit_cases x with hx|hx <;> simp [hx]

/-- Exact first differing bit obstruction from actual finite disjoint sets and two holes. -/
theorem first_differing_bit {d : ℕ} (hd : 2≤d) (A B : Finset (Bits d)) (c e : Bits d)
    (hAB : Disjoint A B) (hholes : Disjoint (A∪B) {c,e})
    (hfull : (A∪B)∪{c,e}=univ) (ho : Odd A.card)
    (j : Fin d) (hlo : low j c=low j e) (hbit : c j≠e j) :
    W A j + W B j=1 := by
  have hne : c≠e := fun h => hbit (congrFun h j)
  let a := fun r => fiberCount j A r
  let b := fun r => fiberCount j B r
  let h := fun r => if r=low j c then 2 else 0
  have hcounts (r : Bits d) : fiberCount j univ r = a r+b r+h r := by
    rw [← hfull,fiber_union _ _ _ _ hholes,fiber_union _ _ _ _ hAB,
        missing_pair_fiber _ _ _ _ hne hlo]
  have habEven (r : Bits d) : Even (a r+b r) := by
    obtain ⟨q,hq⟩ := fiber_even_full j r
    rw [hcounts] at hq
    by_cases hr : r=low j c
    · subst r
      simp [h] at hq
      exact ⟨q-1,by omega⟩
    · simp [h,hr] at hq
      exact ⟨q,by omega⟩
  have habCast (r : Bits d) : (a r : ZMod 2)+(b r : ZMod 2)=0 := by
    rw [← Nat.cast_add]
    exact (ZMod.natCast_eq_zero_iff _ 2).2 (even_iff_two_dvd.mp (habEven r))
  have hsame (r : Bits d) : (a r : ZMod 2) = (b r : ZMod 2) := by
    have hh := habCast r
    have hb := char_two_add_self (b r : ZMod 2)
    exact add_right_cancel (hh.trans hb.symm)
  have hcross (r : Bits d) : (a r : ZMod 2)*(b r : ZMod 2)=a r := by
    rw [← hsame r,square_bit]
  have hsumA : A.card = ∑ r : Bits d, a r :=
    card_eq_sum_card_fiberwise (f:=low j) (t:=univ) (by intro x hx; simp)
  have hoddCast : (A.card : ZMod 2)=1 := by
    rw [← ZMod.natCast_mod A.card 2,Nat.odd_iff.mp ho]
    norm_num
  have hcrossSum : (∑ r : Bits d, (a r : ZMod 2)*(b r : ZMod 2))=1 := by
    simp_rw [hcross]
    rw [← Nat.cast_sum,← hsumA,hoddCast]
  have hchooseFull (r : Bits d) :
      ( (fiberCount j univ r).choose 2 : ZMod 2) =
      ((a r+b r).choose 2 : ZMod 2)+(if r=low j c then 1 else 0) := by
    rw [hcounts]
    by_cases hr : r=low j c
    · simp [h,hr,choose_add_two,Nat.cast_add,Nat.cast_mul,show (2:ZMod 2)=0 by exact ZMod.natCast_self 2]
    · simp [h,hr]
  have hchooseSum : (∑ r : Bits d, ((a r+b r).choose 2 : ZMod 2))=1 := by
    have hF := correction_full_zero hd j
    unfold correction at hF
    simp_rw [hchooseFull] at hF
    rw [sum_add_distrib] at hF
    simp at hF
    -- sum is the additive inverse of one, itself in ZMod 2
    have h1 := char_two_add_self (1:ZMod 2)
    exact add_right_cancel (hF.trans h1.symm)
  have hPair : correction j A+correction j B=0 := by
    have hS : (∑ r : Bits d, ((a r+b r).choose 2 : ZMod 2)) =
        correction j A+correction j B+∑ r : Bits d, (a r : ZMod 2)*(b r : ZMod 2) := by
      simp_rw [choose_add_two,Nat.cast_add,Nat.cast_mul,sum_add_distrib]
      rfl
    rw [hchooseSum,hcrossSum] at hS
    exact add_right_cancel (show correction j A+correction j B+1=0+1 by simpa using hS.symm)
  have hSingle : (∑ x ∈ A,x j)+(∑ x ∈ B,x j)=1 := by
    have hU := singleton_full_zero hd j
    rw [← hfull,sum_union hholes,sum_union hAB,sum_insert (by simpa : c∉({e}:Finset (Bits d))),sum_singleton] at hU
    rw [pair_bit_sum _ _ hbit] at hU
    exact add_right_cancel (hU.trans (char_two_add_self (1:ZMod 2)).symm)
  unfold W
  calc
    _ = ((∑ x ∈ A,x j)+(∑ x ∈ B,x j))+(correction j A+correction j B) := by ring
    _ = _ := by rw [hSingle,hPair,add_zero]

#print axioms first_differing_bit

theorem first_difference {d : ℕ} (c e : Bits d) (hne : c≠e) :
    ∃ j : Fin d, low j c=low j e ∧ c j≠e j := by
  classical
  let D := (univ : Finset (Fin d)).filter fun j => c j≠e j
  have hD : D.Nonempty := by
    by_contra h
    apply hne
    ext j
    by_contra! hdiff
    exact h ⟨j,by simp [D,hdiff]⟩
  let j := D.min' hD
  have hj : j∈D := min'_mem _ _
  refine ⟨j,?_,(mem_filter.mp hj).2⟩
  ext i
  by_cases hi : i<j
  · have hh : c i=e i := by
      by_contra hn
      have hm : i∈D := by simp [D,hn]
      exact (not_le_of_gt hi) (min'_le _ _ hm)
    simp [low,hi,hh]
  · simp [low,hi]

theorem middle_zero_intersect {d m : ℕ} (hd : 2≤d) (hm : Odd m)
    (hsize : m+m+2=2^d) (A B : Finset (Bits d))
    (hA : A∈level d m 0) (hB : B∈level d m 0) :
    ¬ Disjoint A B := by
  rw [level_mem] at hA hB
  intro hdis
  let D : Finset (Bits d) := univ \ (A∪B)
  have hD : D.card=2 := by
    dsimp [D]
    rw [card_sdiff_of_subset (subset_univ _),card_univ,bits_card,
        card_union_of_disjoint hdis,hA.1,hB.1]
    omega
  obtain ⟨c,e,hne,heq⟩ := card_eq_two.mp hD
  have hh : Disjoint (A∪B) {c,e} := by rw [← heq]; exact disjoint_sdiff
  have hfull : (A∪B)∪{c,e}=univ := by rw [← heq]; exact union_sdiff_of_subset (subset_univ _)
  obtain ⟨j,hlo,hbit⟩ := first_difference c e hne
  have h := first_differing_bit hd A B c e hdis hh hfull (hA.1 ▸ hm) j hlo hbit
  rw [hA.2,hB.2] at h
  simp at h

/-- Literal unordered pair-mask bit: the two distinct labels have
    equal lower j bits (equivalently bit j of the Welter pair mask is one). -/
def pairMaskBit {d : ℕ} (j : Fin d) (P : Finset (Bits d)) : ZMod 2 :=
  if ∀ x ∈ P, ∀ y ∈ P, low j x=low j y then 1 else 0

theorem pair_filter_fiber {d : ℕ} (j : Fin d) (S : Finset (Bits d)) (r : Bits d) :
    (S.filter fun x=>low j x=r).powersetCard 2 =
    (S.powersetCard 2).filter fun P => ∀ x ∈ P, low j x=r := by
  ext P
  simp only [mem_powersetCard,mem_filter,subset_iff]
  constructor
  · rintro ⟨hP,hcard⟩
    exact ⟨⟨fun x hx=>(hP hx).1,hcard⟩,fun x hx=>(hP hx).2⟩
  · rintro ⟨⟨hP,hcard⟩,hr⟩
    exact ⟨fun x hx=>⟨hP hx,hr x hx⟩,hcard⟩

theorem pairMask_fiber_sum {d : ℕ} (j : Fin d) (P : Finset (Bits d)) (hP : P.card=2) :
    (∑ r : Bits d, if ∀ x∈P,low j x=r then (1:ZMod 2) else 0)=pairMaskBit j P := by
  have hne : P.Nonempty := card_pos.mp (by omega)
  obtain ⟨x,hx⟩ := hne
  unfold pairMaskBit
  by_cases h : ∀ y∈P, ∀ z∈P, low j y=low j z
  · rw [if_pos h]
    have hh (r : Bits d) : (∀ y∈P,low j y=r) ↔ r=low j x := by
      constructor
      · intro hr; exact (hr x hx).symm
      · intro hr y hy; rw [hr]; exact h y hy x hx
    simp_rw [hh]
    simp
  · rw [if_neg h]
    apply sum_eq_zero
    intro r hr
    apply if_neg
    intro hall
    apply h
    intro y hy z hz
    rw [hall y hy,hall z hz]

theorem correction_exact_pairs {d : ℕ} (j : Fin d) (S : Finset (Bits d)) :
    correction j S = ∑ P ∈ S.powersetCard 2, pairMaskBit j P := by
  unfold correction fiberCount
  simp_rw [← card_powersetCard, pair_filter_fiber]
  have hterm (r : Bits d) :
      (((S.powersetCard 2).filter fun P=>∀ x∈P,low j x=r).card : ZMod 2) =
      ∑ P ∈ S.powersetCard 2, if ∀ x∈P,low j x=r then (1:ZMod 2) else 0 := by
    rw [← sum_filter]
    simp
  simp_rw [hterm]
  rw [sum_comm]
  apply sum_congr rfl
  intro P hP
  exact pairMask_fiber_sum j P (mem_powersetCard.mp hP).2

theorem W_exact_pairs {d : ℕ} (j : Fin d) (S : Finset (Bits d)) :
    W S j = (∑ x ∈ S,x j)+ ∑ P ∈ S.powersetCard 2,pairMaskBit j P := by
  rw [W,correction_exact_pairs]

#print axioms first_difference
#print axioms middle_zero_intersect
#print axioms correction_exact_pairs
#print axioms W_exact_pairs

/-- Usual unsigned binary integer of a finite bit vector. -/
def value {d : ℕ} (x : Bits d) : ℕ := ∑ i : Fin d, (x i).val * 2^i.val

theorem value_zero {d : ℕ} : value (0:Bits d)=0 := by simp [value]

theorem value_eq_zero {d : ℕ} (x : Bits d) : value x=0 ↔ x=0 := by
  constructor
  · intro h
    ext i
    have hi : (x i).val * 2^i.val ≤ value x := by
      unfold value
      exact single_le_sum (f:=fun i => (x i).val * 2^i.val) (fun _ _ => Nat.zero_le _) (mem_univ i)
    rw [h] at hi
    have hp : (x i).val * 2^i.val = 0 := by omega
    have hz : (x i).val=0 := (mul_eq_zero.mp hp).resolve_right (pow_ne_zero _ (by decide))
    exact (ZMod.val_eq_zero _).1 hz
  · rintro rfl; exact value_zero

/-- Actual decreasing replacement, the legal coin game move. -/
def MoveDown {d : ℕ} (S T : Finset (Bits d)) : Prop :=
  ∃ x∈S, ∃ y∉S, value y<value x ∧ T=insert y (S.erase x)

def priority {d : ℕ} (S : Finset (Bits d)) : ℕ := ∑ x ∈ S,value x

theorem move_rank {d : ℕ} {S T : Finset (Bits d)} (h : MoveDown S T) :
    priority T<priority S := by
  obtain ⟨x,hx,y,hy,hlt,rfl⟩ := h
  have hy' : y ∉ S.erase x := fun h=>hy (mem_of_mem_erase h)
  unfold priority
  rw [sum_insert hy']
  have he := sum_erase_add S (fun x=>value x) hx
  change (∑ z ∈ S.erase x,value z)+value x=∑ z ∈ S,value z at he
  omega

/-- Greedy accept iff no earlier one-element-replacement neighbor was
    accepted. The recursion terminates on the integer total coin value. -/
def Greedy {d : ℕ} (S : Finset (Bits d)) : Prop :=
  ∀ (T : Finset (Bits d)) (_h : MoveDown S T), ¬ Greedy T
termination_by priority S
decreasing_by exact move_rank _h

theorem greedy_eq {d : ℕ} (S : Finset (Bits d)) :
    Greedy S ↔ ∀ T, MoveDown S T → ¬ Greedy T := by
  rw [Greedy]

def nimber {d : ℕ} (S : Finset (Bits d)) : ℕ := value (W S)

/-- Classical Welter theorem's exact local mex conditions. No claim to
    have formally reproved the historical Sprague–Grundy formula. -/
def MexLaw (d : ℕ) : Prop :=
  ∀ S : Finset (Bits d),
    (∀ T, MoveDown S T → nimber T≠nimber S) ∧
    (∀ k<nimber S, ∃ T, MoveDown S T ∧ nimber T=k)

theorem mex_zero_iff {d : ℕ} (hmex : MexLaw d) (S : Finset (Bits d)) :
    W S=0 ↔ ∀ T, MoveDown S T → W T≠0 := by
  obtain ⟨hNo,hAll⟩ := hmex S
  constructor
  · intro hs T hT hzero
    exact hNo T hT (by simp [nimber,hs,hzero])
  · intro h
    by_contra hn
    have hnim : 0<nimber S := Nat.pos_of_ne_zero (fun hz=>hn ((value_eq_zero _).1 hz))
    obtain ⟨T,hT,hz⟩ := hAll 0 hnim
    exact h T hT ((value_eq_zero _).1 hz)

theorem greedy_welter {d : ℕ} (hmex : MexLaw d) (S : Finset (Bits d)) :
    Greedy S ↔ W S=0 := by
  have hwf : WellFounded ((measure (priority (d:=d))).rel) := (measure _).wf
  induction S using hwf.induction with
  | h S ih =>
    rw [greedy_eq,mex_zero_iff hmex]
    constructor
    · intro h T hT hz
      exact h T hT ((ih T (move_rank hT)).2 hz)
    · intro h T hT hg
      exact h T hT ((ih T (move_rank hT)).1 hg)

def greedyLevel (d m : ℕ) : Finset (Finset (Bits d)) := by
  classical
  exact ((univ : Finset (Bits d)).powersetCard m).filter Greedy

theorem greedy_level_eq (d m : ℕ) (hmex : MexLaw d) :
    greedyLevel d m = level d m 0 := by
  classical
  ext S
  simp [greedyLevel,level,greedy_welter hmex]

theorem greedy_middle_conclusions (d m : ℕ) (hd : 2≤d) (hm : Odd m)
    (hmiddle : m+m+2=2^d) (hmex : MexLaw d) :
    2^d*(greedyLevel d m).card=(2^d).choose m ∧
      ∀ A∈greedyLevel d m, ∀ B∈greedyLevel d m, ¬ Disjoint A B := by
  rw [greedy_level_eq d m hmex]
  exact ⟨level_histogram d m hm 0,fun A hA B hB=>middle_zero_intersect hd hm hmiddle A B hA hB⟩

#print axioms value_eq_zero
#print axioms move_rank
#print axioms greedy_eq
#print axioms mex_zero_iff
#print axioms greedy_welter
#print axioms greedy_middle_conclusions

def tail {d : ℕ} (x : Bits (d+1)) : Bits d := fun i=>x i.succ

theorem value_succ {d : ℕ} (x : Bits (d+1)) :
    value x = (x 0).val+2*value (tail x) := by
  unfold value tail
  rw [Fin.sum_univ_succ]
  simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ,pow_succ]
  congr 1
  rw [mul_sum]
  apply sum_congr rfl
  intro i hi
  ring

theorem value_lt {d : ℕ} (x : Bits d) : value x<2^d := by
  induction d with
  | zero => simp [value]
  | succ n ih =>
    rw [value_succ,pow_succ]
    have h0 := ZMod.val_lt (x 0)
    have ht := ih (tail x)
    omega

theorem value_injective (d : ℕ) : Function.Injective (value (d:=d)) := by
  induction d with
  | zero => intro x y h; ext i; exact Fin.elim0 i
  | succ n ih =>
    intro x y h
    rw [value_succ,value_succ] at h
    have hx := ZMod.val_lt (x 0)
    have hy := ZMod.val_lt (y 0)
    have h0 : (x 0).val=(y 0).val := by omega
    have ht : value (tail x)=value (tail y) := by omega
    have hh := ih ht
    ext i
    refine Fin.cases ?_ (fun j=>?_) i
    · exact ZMod.val_injective 2 h0
    · exact congrFun hh j

def encode {d : ℕ} (x : Bits d) : Fin (2^d) := ⟨value x,value_lt x⟩

theorem encode_bijective (d : ℕ) : Function.Bijective (encode (d:=d)) := by
  have hinj : Function.Injective (encode (d:=d)) := fun x y h=>value_injective d (congrArg Fin.val h)
  apply (Fintype.bijective_iff_injective_and_card _).2
  exact ⟨hinj,by rw [bits_card,Fintype.card_fin]⟩

#print axioms value_lt
#print axioms value_injective
#print axioms encode_bijective
end WelterFinite
