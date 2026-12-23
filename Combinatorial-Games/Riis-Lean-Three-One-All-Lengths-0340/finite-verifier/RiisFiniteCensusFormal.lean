import Mathlib
import RiisFiniteIntegerRankFormal
open Finset Classical
namespace RiisFiniteCensus
open RiisFiniteProfile RiisFiniteIntegerRank
set_option maxHeartbeats 2000000

def pureCandidates (z : Nat) : List Shape :=
  (List.range (z/2+1)).map (fun t=>⟨t,none,none⟩)

def mixedTwoCandidates (z : Nat) : List Shape :=
  (List.range (z/2+1)).flatMap (fun t=>
    ((List.range ((z+t)/2+1)).filter (fun s=>decide (2*t ≤ s))).map (fun s=>⟨t,some s,none⟩))

def mixedThreeCandidates (z : Nat) : List Shape :=
  (List.range (z/2+1)).flatMap (fun s=>
    (List.range (s/2+1)).flatMap (fun t=>
      if (z+s)%2=0 ∧ 3*s ≤ z+2*t then [⟨t,some s,none⟩,⟨t,some s,some ((z+s)/2)⟩]
      else [⟨t,some s,none⟩]))

def candidates (n o : Nat) : List Shape :=
  let z:=n-o
  pureCandidates z ++ if o=2 then mixedTwoCandidates z else mixedThreeCandidates z

def candidateCheck (n o : Nat) (P : Shape) : Bool :=
  let z:=n-o
  decide (2*P.t ≤ z) && match P.s,P.r with
  | none,none => true
  | some s,none => decide (2*P.t ≤ s ∧ (if o=2 then 2*s ≤ z+P.t else 2*s ≤ z))
  | some s,some r => decide (o=3 ∧ 2*P.t ≤ s ∧ 2*s ≤ z ∧ 2*r=z+s ∧ 3*s ≤ z+2*P.t)
  | none,some _=>false

theorem candidateData_mem (n o : Nat) (P : Shape) (Ho : o=2∨o=3) (H : candidateData n o P) :
    P∈candidates n o := by
  let z:=n-o
  dsimp only [candidateData] at H
  have ht : P.t < z/2+1 := by omega
  rcases P with ⟨t,s,r⟩
  dsimp only at H ht
  rcases Ho with rfl|rfl
  · unfold candidates
    simp only [if_true]
    rw [List.mem_append]
    obtain ⟨Hr,Hs⟩:=H.2.2.1 rfl
    subst r
    cases s with
    | none =>
      left
      exact List.mem_map.mpr ⟨t,List.mem_range.mpr ht,rfl⟩
    | some v =>
      right
      apply List.mem_flatMap.mpr
      refine ⟨t,List.mem_range.mpr ht,?_⟩
      apply List.mem_map.mpr
      refine ⟨v,List.mem_filter.mpr ⟨List.mem_range.mpr (by have := Hs v rfl;omega),by simp [H.2.1 v rfl]⟩,rfl⟩
  · unfold candidates
    simp only [show (3:Nat)≠2 by omega,if_false]
    rw [List.mem_append]
    have ⟨Hs,Hr⟩:=H.2.2.2 rfl
    cases s with
    | none =>
      cases r with
      | none =>
        left
        exact List.mem_map.mpr ⟨t,List.mem_range.mpr ht,rfl⟩
      | some v =>
        obtain ⟨u,hu,_,_⟩:=Hr v rfl
        simp at hu
    | some v =>
      right
      have hv : v < (n-3)/2+1 := by have := Hs v rfl;omega
      have htv : t < v/2+1 := by have := H.2.1 v rfl;omega
      apply List.mem_flatMap.mpr
      refine ⟨v,List.mem_range.mpr hv,?_⟩
      apply List.mem_flatMap.mpr
      refine ⟨t,List.mem_range.mpr htv,?_⟩
      cases r with
      | none =>
        split <;> simp
      | some u =>
        obtain ⟨v',hv',E,HC⟩:=Hr u rfl
        have he:=Option.some.inj hv'
        subst v'
        have hpar : (n-3+v)%2=0 := by omega
        have hu : u=(n-3+v)/2 := by omega
        rw [if_pos ⟨hpar,HC⟩,←hu]
        simp

theorem check_mem (n o : Nat) (P : Shape) (Ho : o=2∨o=3) (H : candidateCheck n o P=true) :
    P∈candidates n o := by
  apply candidateData_mem n o P Ho
  unfold candidateCheck at H
  dsimp only [candidateData]
  rcases P with ⟨t,s,r⟩
  dsimp only at H ⊢
  rw [Bool.and_eq_true] at H
  have ht := of_decide_eq_true H.1
  refine ⟨ht,?_,?_,?_⟩
  · intro v hv
    subst s
    cases r <;> simp at H
    · exact H.2.1
    · exact H.2.2.1
  · intro ho
    subst o
    cases s <;> cases r <;> simp at H ⊢ <;> tauto
  · intro ho
    subst o
    cases s <;> cases r <;> simp at H ⊢ <;> tauto

theorem word_in_candidates (w : RiisUnequal.Bits) (n o : Nat) (P : Shape) (H : wordMatches w n o P) :
    P∈candidates n o :=
  candidateData_mem n o P H.2.1 H.2.2.1

theorem Anum_pos_data (n o : Nat) (P : Shape) (Ht : P.t ≤ n-o) : 0 < Anum n o P := by
  have Dpos : (0:Real) < (D n o:Real) := by unfold D;positivity
  have Lpos : (0:Real) < (L n:Real) := by unfold L;positivity
  have HB : (D n o:Real) ≤ (bp (n-o) P.t:Real) := by
    rw [bp_cast _ _ Ht]
    have HD : (D n o:Real)=(15:Real)^(n-o) := by unfold D;push_cast;rfl
    rw [←HD]
    exact le_mul_of_one_le_right Dpos.le (one_le_pow₀ RiisSparseUnscaled.beta_ge_one)
  have Hcast : (D n o:Int) ≤ bp (n-o) P.t := by exact_mod_cast HB
  have HP1 : 0 ≤ optP (n-o) 1 P.s := by cases P.s <;> unfold optP bp <;> positivity
  have HP2 : 0 ≤ optP (n-o) 2 P.r := by cases P.r <;> unfold optP bp <;> positivity
  have HL : 0 < L n := by exact_mod_cast Lpos
  unfold Anum Pnum
  omega

theorem Anum_pos_check (n o : Nat) (P : Shape) (H : candidateCheck n o P=true) :
    0 < Anum n o P := by
  unfold candidateCheck at H
  rw [Bool.and_eq_true] at H
  have Ht := of_decide_eq_true H.1
  exact Anum_pos_data n o P (by omega)

def key (n o : Nat) (P : Shape) : Rat := (Rnum n o P:Rat)/(Anum n o P:Rat)
def factor (n o : Nat) : Rat := 1-52*(n:Rat)^2*((D n o:Rat)/(L n:Rat))^2

theorem rankLess_key (n o : Nat) (P Q : Shape) (HP : 0 < Anum n o P) (HQ : 0 < Anum n o Q) :
    rankLess n o P Q ↔ key n o P < key n o Q := by
  unfold rankLess key
  rw [div_lt_div_iff₀ (by exact_mod_cast HP : (0:Rat) < Anum n o P) (by exact_mod_cast HQ : (0:Rat) < Anum n o Q)]
  exact_mod_cast Iff.rfl

theorem farGate_key (n o : Nat) (P Q : Shape) (HP : 0 < Anum n o P) (HQ : 0 < Anum n o Q) :
    farGate n o P Q ↔ key n o P < factor n o*key n o Q := by
  unfold farGate key factor
  have hP : (0:Rat) < Anum n o P := by exact_mod_cast HP
  have hQ : (0:Rat) < Anum n o Q := by exact_mod_cast HQ
  have hL : (0:Rat) < L n := by unfold L;positivity
  rw [div_lt_iff₀ hP]
  have E : (1-52*(n:Rat)^2*((D n o:Rat)/(L n:Rat))^2)*((Rnum n o Q:Rat)/(Anum n o Q:Rat))*(Anum n o P:Rat)=
     ((Rnum n o Q:Rat)*(Anum n o P:Rat)*((L n:Rat)^2-52*(n:Rat)^2*(D n o:Rat)^2))/((Anum n o Q:Rat)*(L n:Rat)^2) := by field_simp;ring
  rw [E,lt_div_iff₀ (by positivity)]
  push_cast
  constructor <;> intro H
  · have H' : (Rnum n o P:Rat)*(Anum n o Q:Rat)*(L n:Rat)^2<
      (Rnum n o Q:Rat)*(Anum n o P:Rat)*((L n:Rat)^2-52*(n:Rat)^2*(D n o:Rat)^2) := by exact_mod_cast H
    simpa [mul_assoc] using H'
  · have H' : (Rnum n o P:Rat)*(Anum n o Q:Rat)*(L n:Rat)^2<
      (Rnum n o Q:Rat)*(Anum n o P:Rat)*((L n:Rat)^2-52*(n:Rat)^2*(D n o:Rat)^2) := by simpa [mul_assoc] using H
    exact_mod_cast H'

end RiisFiniteCensus
#print axioms RiisFiniteCensus.word_in_candidates
#print axioms RiisFiniteCensus.farGate_key

