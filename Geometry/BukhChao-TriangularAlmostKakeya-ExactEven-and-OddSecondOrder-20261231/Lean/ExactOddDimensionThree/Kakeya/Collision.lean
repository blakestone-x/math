import Kakeya.Tree
import Mathlib.Tactic.LinearCombination
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

omit [Fintype F] [DecidableEq F] in
theorem line_eq_iff (f : F→F) (u v s : F) (h : u≠v) :
    line F f s u=line F f s v ↔ s=(f v-f u)/(u-v) := by
  rw [line,line,eq_div_iff (sub_ne_zero.mpr h)]
  constructor <;> intro he <;> linear_combination he

theorem fibreSize_indicator (f : F→F) (s u : F) :
    fibreSize F f s u=∑ v : F, if line F f s u=line F f s v then 1 else 0 := by
  unfold fibreSize fibre
  rw [Finset.sum_ite]
  simp [eq_comm]

theorem one_collision_count (f : F→F) (u v : F) :
    (∑ s : F, if line F f s u=line F f s v then (1:ℕ) else 0) =
      if u=v then Fintype.card F else 1 := by
  by_cases he : u=v
  · simp [he]
  · simp only [line_eq_iff F f u v _ he,if_neg he]
    simp

theorem collision_total (f : F→F) :
    ∑ s : F, ∑ u : F, fibreSize F f s u=Fintype.card F*(2*Fintype.card F-1) := by
  simp_rw [fibreSize_indicator]
  rw [Finset.sum_comm]
  calc _ = ∑ u : F, ∑ v : F, ∑ s : F, if line F f s u=line F f s v then (1:ℕ) else 0 := by
        apply Finset.sum_congr rfl
        intro u _
        rw [Finset.sum_comm]
    _ = ∑ u : F, ∑ v : F, if u=v then Fintype.card F else 1 := by simp_rw [one_collision_count]
    _ = _ := by
      have hq : 0<Fintype.card F := Fintype.card_pos
      have h (u : F) : (∑ v : F, if u=v then Fintype.card F else 1)=2*Fintype.card F-1 := by
        rw [←Finset.sum_erase_add _ _ (Finset.mem_univ u)]
        simp only [ite_true]
        have he : (∑ v ∈ (Finset.univ.erase u), if u=v then Fintype.card F else 1)=Fintype.card F-1 := by
          calc _ = ∑ _v ∈ (Finset.univ.erase u), 1 := Finset.sum_congr rfl (fun v hv=>if_neg (Finset.ne_of_mem_erase hv).symm)
            _=_:=by simp
        rw [he]
        omega
      simp_rw [h]
      simp

def deficit : (n : ℕ)→Offsets F n→F→Space F n→ℤ
| 0,_,_,_ => 0
| n+1,f,s,x => deficit n f.1 s x.1 + (2-(fibreSize F (f.2 x.1) s x.2 : ℤ))

theorem fibre_deficit_sum (f : F→F) :
    ∑ s : F, ∑ u : F, (2-(fibreSize F f s u:ℤ))=Fintype.card F := by
  have hq : 0<Fintype.card F := Fintype.card_pos
  have h := congrArg (fun n : ℕ=>(n:ℤ)) (collision_total F f)
  change (↑(∑ s : F, ∑ u : F, fibreSize F f s u):ℤ)=_ at h
  simp only [Nat.cast_sum,Nat.cast_mul,Nat.cast_sub (by omega : 1≤2*Fintype.card F),Nat.cast_ofNat, Nat.cast_one] at h
  simp only [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul] 
  linarith

omit [Field F] [DecidableEq F] in
theorem sum_space_succ {R : Type*} [AddCommMonoid R] (n : ℕ) (h : Space F (n+1)→R) :
    ∑ x : Space F (n+1), h x=∑ x : Space F n, ∑ v : F, h (x,v) := by
  change ∑ x : Space F n×F,h x=_
  rw [←Finset.univ_product_univ,Finset.sum_product]

theorem deficit_total (n : ℕ) (f : Offsets F n) :
    ∑ s : F, ∑ x : Space F n, deficit F n f s x=(n:ℤ)*(Fintype.card F:ℤ)^n := by
  induction n with
  | zero => simp [deficit]
  | succ n ih =>
    simp_rw [sum_space_succ F n,deficit,Finset.sum_add_distrib]
    have h1 : (∑ s : F, ∑ x : Space F n, ∑ v : F, deficit F n f.1 s x)=
        (Fintype.card F:ℤ)*(∑ s : F, ∑ x : Space F n, deficit F n f.1 s x) := by
      simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,Finset.mul_sum]
    rw [h1,ih f.1,Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ) (f:=fun s x=>∑ v : F,(2-(fibreSize F (f.2 x) s v:ℤ)))]
    simp_rw [fibre_deficit_sum]
    simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,space_card,Nat.cast_pow,Nat.cast_succ,pow_succ]
    ring

end Kakeya

#print axioms Kakeya.line_eq_iff
#print axioms Kakeya.fibreSize_indicator
#print axioms Kakeya.one_collision_count
#print axioms Kakeya.collision_total
#print axioms Kakeya.deficit
#print axioms Kakeya.fibre_deficit_sum
#print axioms Kakeya.sum_space_succ
#print axioms Kakeya.deficit_total
