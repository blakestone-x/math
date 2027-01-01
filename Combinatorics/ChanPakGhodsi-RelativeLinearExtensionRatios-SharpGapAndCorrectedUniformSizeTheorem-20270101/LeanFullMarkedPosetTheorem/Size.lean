import OriginalLaw
namespace ChanPakOriginal
open scoped BigOperators
open ChanPakInsertion ChanPakShuffle
variable {P:Type*} [PartialOrder P] [Fintype P]

theorem fullCount_pos (x:P):0<fullCount x := by
  letI : Nonempty (Orders (fun a b:P=>a<b) (Fintype.card P)) :=
    orders_nonempty _ (fun _=>lt_irrefl _) (fun _ _ _ h₁ h₂=>h₁.trans h₂)
  exact Fintype.card_pos

theorem deletedCount_pos (x:P):0<deletedCount x := by
  letI : Nonempty (Orders (fun a b:Others x=>a.val<b.val) (Fintype.card (Others x))) :=
    orders_nonempty _ (fun _=>lt_irrefl _) (fun _ _ _ h₁ h₂=>h₁.trans h₂)
  exact Fintype.card_pos

theorem actual_ratio_bounds (x:P):
    (Fintype.card P:ℚ)/(Fintype.card P-Fintype.card (Far x):ℕ) ≤ (fullCount x:ℚ)/deletedCount x ∧
    (fullCount x:ℚ)/deletedCount x ≤ (Fintype.card (Far x)+1:ℕ) := by
  have H:=exact_marked_ratio_bounds x
  have hdel:0<(deletedCount x:ℚ):=by exact_mod_cast deletedCount_pos x
  have hn:0<(Fintype.card P-Fintype.card (Far x):ℕ):=by have H:=full_card x; omega
  refine ⟨(div_le_div_iff₀ (by exact_mod_cast hn) hdel).2 ?_,(div_le_iff₀ hdel).2 ?_⟩
  · have HH:=H.1
    rw [mul_comm (Fintype.card P-Fintype.card (Far x))] at HH
    exact_mod_cast HH
  · exact_mod_cast H.2

theorem sharp_size_obstruction (x:P) (c d:ℕ) (_hc:0<c) (hd:c<d)
    (h:fullCount x*c=deletedCount x*d):
    d ≤ c*Fintype.card P ∧ d ≤ (d-c)*Fintype.card P := by
  let n:=Fintype.card P
  let k:=Fintype.card (Far x)
  let a:=fullCount x
  let b:=deletedCount x
  have hn:k<n:=by dsimp [n,k]; have H:=full_card x; omega
  have hb:0<b:=deletedCount_pos x
  have h0:a*c=b*d:=h
  have H:=exact_marked_ratio_bounds x
  change n*b ≤ (n-k)*a ∧ a ≤ (k+1)*b at H
  have hk:0<k:=by
    by_contra! hkn
    have hk0:k=0:=by omega
    have Ha:=H.2
    rw [hk0,zero_add,one_mul] at Ha
    have HH:=Nat.mul_le_mul_right c Ha
    rw [h0] at HH
    have Hbad:=Nat.le_of_mul_le_mul_left HH hb
    omega
  refine ⟨?_,?_⟩
  · have HH: b*d ≤ b*(c*n):=by
      calc
        b*d=a*c:=h0.symm
        _  ≤  ((k+1)*b)*c:=Nat.mul_le_mul_right c H.2
        _ = b*(c*(k+1)):=by ring
        _  ≤  b*(c*n):=Nat.mul_le_mul_left b (Nat.mul_le_mul_left c (by omega))
    exact Nat.le_of_mul_le_mul_left HH hb
  · have HH:n*b*c ≤ (n-k)*a*c:=Nat.mul_le_mul_right c H.1
    have HI:n*c ≤ (n-k)*d:=by
      apply Nat.le_of_mul_le_mul_left (c:=b) _ hb
      calc
        b*(n*c)=n*b*c:=by ring
        _  ≤  (n-k)*a*c:=HH
        _ = b*((n-k)*d):=by rw [mul_assoc,h0]; ring
    have Hk1:1 ≤ k:=by omega
    have Hdiff:(n-k)*d+k*d=n*d:=by rw [←Nat.add_mul,Nat.sub_add_cancel hn.le]
    have Hkc:d ≤ k*d:=by simpa using Nat.mul_le_mul_right d Hk1
    have Hdc:(d-c)*n+c*n=d*n:=by rw [←Nat.add_mul,Nat.sub_add_cancel hd.le]
    nlinarith

end ChanPakOriginal
#print axioms ChanPakOriginal.fullCount_pos
#print axioms ChanPakOriginal.deletedCount_pos
#print axioms ChanPakOriginal.actual_ratio_bounds
#print axioms ChanPakOriginal.sharp_size_obstruction
