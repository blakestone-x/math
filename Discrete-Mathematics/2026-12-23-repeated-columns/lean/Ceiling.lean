import Price

/-! A finite upper bound for cyclic lifts with repeated columns allowed.
The hypothesis about two-step coverage is the ordinary one, with the
identity adjoined. No two paths or distinct summands are required. -/
namespace Column
open Finset
set_option maxHeartbeats 1800000

private theorem arithmetic {n p L M D : ℕ} (ord : M=n*(2*p)*L)
    (size : n+1=2*p) (bill : 3164*p*(Nat.sqrt L+1)+1000 ≤ 1000*(D+1)) :
    2502724*M < 1000000*D^2 := by
  have a : 3164*p*(Nat.sqrt L+1) ≤ 1000*D := by omega
  have b := Nat.mul_self_le_mul_self a
  have le := Nat.lt_succ_sqrt L
  have h : M < 4*p*p*((Nat.sqrt L+1)*(Nat.sqrt L+1)) := by
    rw [ord]
    have d : n*(2*p) < 4*p*p := by nlinarith
    exact Nat.mul_lt_mul_of_lt_of_lt d le
  nlinarith

variable {n p M L : ℕ} [NeZero n] [NeZero p] [NeZero M]

theorem ceiling (hp : 100000 ≤ p) (large : 100000000000000 ≤ L)
    (size : n+1=2*p) (ord : M=n*(2*p)*L)
    (q : ZMod M →+ Labels n p) (sur : Function.Surjective q)
    (f : ZMod n → ZMod p) (a : ZMod p) (base : f 0=0) (sym : ∀ i, f (-i)= -f i)
    (T : Finset (ZMod M)) (no : 0 ∉ T)
    (support : Shape q (insert 0 T) f a)
    (cover : ∀ t, ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=t) :
    2502724*M < 1000000*T.card^2 := by
  have h : Model q (insert 0 T) f a L := ⟨size,sym,base,support,uniform q sur ord,cover⟩
  have g := h.cost hp (Nat.le_sqrt.mpr large : 10000000 ≤ L.sqrt) (Nat.sqrt_le L)
  rw [card_insert_of_notMem no] at g
  exact arithmetic ord size g

omit [NeZero n] [NeZero p] [NeZero M] in
private theorem cp (size : n+1=2*p) : n.Coprime (2*p) := by
  rw [← size]
  exact Nat.coprime_self_add_right.mpr (Nat.coprime_one_right n)

def project (size : n+1=2*p) (ord : M=n*(2*p)*L) : ZMod M →+ Labels n p :=
  ((ZMod.chineseRemainder (cp size)).toAddEquiv.toAddMonoidHom).comp
    (ZMod.castHom (show n*(2*p) ∣ M from ⟨L,ord⟩) (ZMod (n*(2*p)))).toAddMonoidHom

theorem canonical (hp : 100000 ≤ p) (large : 100000000000000 ≤ L)
    (size : n+1=2*p) (ord : M=n*(2*p)*L)
    (f : ZMod n → ZMod p) (a : ZMod p) (base : f 0=0) (sym : ∀ i, f (-i)= -f i)
    (T : Finset (ZMod M)) (no : 0 ∉ T)
    (support : Shape (project size ord) (insert 0 T) f a)
    (cover : ∀ t, ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=t) :
    2502724*M < 1000000*T.card^2 := by
  apply ceiling hp large size ord (project size ord) _ f a base sym T no support cover
  exact (ZMod.chineseRemainder (cp size)).surjective.comp
    (ZMod.castHom_surjective (show n*(2*p) ∣ M from ⟨L,ord⟩))

#print axioms ceiling
#print axioms canonical
end Column
