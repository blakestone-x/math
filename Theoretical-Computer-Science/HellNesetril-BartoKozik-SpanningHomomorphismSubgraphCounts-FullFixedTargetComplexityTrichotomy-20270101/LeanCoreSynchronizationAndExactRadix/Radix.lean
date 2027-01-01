import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Order.Group.Unbundled.Int
import Mathlib.Tactic
namespace HRadix

def eval (A B:ℤ) : List ℤ→ℤ
| []=>0
| c::cs=>c*A^cs.length+B*eval A B cs

def digits (B:ℤ) (cs:List ℤ) : Prop := ∀c∈cs,2*|c|<B

theorem unique_residue (A B c d:ℤ) (n:ℕ) (hc:IsCoprime A B)
    (h1:2*|c|<B) (h2:2*|d|<B) (hd:B∣(c-d)*A^n) : c=d := by
  obtain ⟨u,v,huv⟩:=hc.pow_left (m:=n)
  obtain ⟨k,hk⟩:=hd
  have hd' : B∣c-d := by
    refine ⟨u*k+v*(c-d),?_⟩
    linear_combination u*hk-(c-d)*huv
  have H:|c-d|<B := by
    have H0:=abs_sub c d
    linarith
  have H' := Int.eq_zero_of_abs_lt_dvd hd' H
  omega

theorem top_residue (A B c:ℤ) (cs:List ℤ) :
    B∣ eval A B (c::cs)-c*A^cs.length := by
  exact ⟨eval A B cs,by simp [eval]⟩

theorem top_unique (A B c:ℤ) (cs:List ℤ) (d:ℤ) (hc:IsCoprime A B)
    (h1:2*|c|<B) (h2:2*|d|<B)
    (hd:B∣eval A B (c::cs)-d*A^cs.length) : c=d := by
  obtain ⟨k,hk⟩:=hd
  apply unique_residue A B c d cs.length hc h1 h2
  refine ⟨k-eval A B cs,?_⟩
  simp only [eval] at hk
  linear_combination hk

theorem tail_recovery (A B c:ℤ) (cs:List ℤ) (hB:B≠0) :
    (eval A B (c::cs)-c*A^cs.length)/B=eval A B cs := by
  rw [show eval A B (c::cs)-c*A^cs.length=B*eval A B cs by simp [eval]]
  exact Int.mul_ediv_cancel_left _ hB

theorem radix_injective (A B:ℤ) (hc:IsCoprime A B) (hB:0<B)
    (xs ys:List ℤ) (hlen:xs.length=ys.length) (hx:digits B xs) (hy:digits B ys)
    (he:eval A B xs=eval A B ys) : xs=ys := by
  induction xs generalizing ys with
  | nil => simpa using hlen.symm
  | cons c cs ih =>
    cases ys with
    | nil => simp at hlen
    | cons d ds =>
      have hl:cs.length=ds.length:=by simpa using hlen
      have hc1:=hx c (List.mem_cons_self)
      have hd1:=hy d (List.mem_cons_self)
      have H: B∣eval A B (c::cs)-d*A^cs.length := by
        rw [he,hl]
        exact top_residue A B d ds
      have hcd:=top_unique A B c cs d hc hc1 hd1 H
      subst d
      have ht:eval A B cs=eval A B ds := by
        rw [eval,eval,hl] at he
        exact mul_left_cancel₀ hB.ne' (add_left_cancel he)
      have htail:=ih ds hl (fun z hz=>hx z (List.mem_cons_of_mem _ hz))
        (fun z hz=>hy z (List.mem_cons_of_mem _ hz)) ht
      simp [htail]

end HRadix

#print axioms HRadix.unique_residue
#print axioms HRadix.top_residue
#print axioms HRadix.top_unique
#print axioms HRadix.tail_recovery
#print axioms HRadix.radix_injective
