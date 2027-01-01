import Decompose
import Boundary
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion

variable {B C:Type*} [Fintype B] [Fintype C]

noncomputable instance {M k:ℕ}:Fintype (chainShuffle M k) := by
  classical
  unfold chainShuffle
  infer_instance

noncomputable instance {M k:ℕ} (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop):Fintype (actualFiber r) := by
  classical
  unfold actualFiber
  infer_instance

def lowerMark (D:B→Prop):Sum B C→Prop
| .inl x=>D x
| .inr _=>False

def upperMark (D:B→Prop):Sum B C→Prop
| .inl x=>¬D x
| .inr _=>False

theorem actual_fiber_equiv_rank {M k:ℕ}
    (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop)
    (hB:∀j l,r (.inl j) (.inl l)→j<l)
    (hC:∀i h,r (.inr i) (.inr h)→i<h)
    (p:actualFiber r):
    (actual_fiber_equiv r hB hC p).val=p.val.val := shuffle_recover p.val

theorem normalized_internalB (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C)):
    ∀j l,normalizedRel r b.val c.val (.inl j) (.inl l)→j<l := by
  intro j l h
  have H:=b.property (b.val.symm j) (b.val.symm l) h
  simpa using H

theorem normalized_internalC (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C)):
    ∀i j,normalizedRel r b.val c.val (.inr i) (.inr j)→i<j := by
  intro i j h
  have H:=c.property (c.val.symm i) (c.val.symm j) h
  simpa using H

omit [Fintype C] in
theorem boundaryRank_iff (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B))
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y)) (x:B):
    D x↔(b.val x).val<(boundaryRank D b.val).val := by
  have H:=boundaryRank_valid (rB r) D b hord
  exact ⟨H.1 x,fun h=>by by_contra hx; exact h.not_ge (H.2 x hx)⟩

theorem normalized_caps (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (hcL:∀x y,r (.inl x) (.inr y)→D x)
    (hcU:∀x y,r (.inr y) (.inl x)→¬D x):
    ∀i,lowerCap (normalizedRel r b.val c.val) i≤boundaryRank D b.val ∧
      boundaryRank D b.val≤upperCap (normalizedRel r b.val c.val) i := by
  apply actual_fiber_caps
  · intro j i h
    have H:=(boundaryRank_iff D r b hord (b.val.symm j)).1 (hcL _ _ h)
    simpa using H
  · intro i j h
    have H:=(boundaryRank_iff D r b hord (b.val.symm j)).not.mp (hcU _ _ h)
    simpa [not_lt] using H

theorem denormalize_gap_iff (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (p:actualFiber (normalizedRel r b.val c.val)) (t:Fin (Fintype.card B+Fintype.card C+1)):
    validGap (lowerMark D) (upperMark D) (denormalize r b c p).val t ↔
      validGap (DL (boundaryRank D b.val)) (DU (boundaryRank D b.val)) p.val.val t := by
  constructor
  · rintro ⟨hL,hU⟩
    constructor
    · rintro (j|i) hj
      · have Hd:D (b.val.symm j):=(boundaryRank_iff D r b hord _).2 (by simpa using hj)
        have H:=hL (.inl (b.val.symm j)) Hd
        change (p.val.val (.inl (b.val (b.val.symm j)))).val<t.val at H
        simpa using H
      · exact False.elim hj
    · rintro (j|i) hj
      · have Hd:¬D (b.val.symm j):=fun h=>by
          have H:=(boundaryRank_iff D r b hord _).1 h
          simp at H
          exact (not_lt_of_ge hj) H
        have H:=hU (.inl (b.val.symm j)) Hd
        change t.val≤(p.val.val (.inl (b.val (b.val.symm j)))).val at H
        simpa using H
      · exact False.elim hj
  · rintro ⟨hL,hU⟩
    constructor
    · rintro (x|y) hx
      · have H:=hL (.inl (b.val x)) ((boundaryRank_iff D r b hord x).1 hx)
        exact H
      · exact False.elim hx
    · rintro (x|y) hx
      · have H:=hU (.inl (b.val x)) (not_lt.mp (fun hh=>hx ((boundaryRank_iff D r b hord x).2 hh)))
        exact H
      · exact False.elim hx

noncomputable def gapNumber {α:Type*} {n:ℕ} (L U:α→Prop) (q:α≃Fin n):ℕ :=
  @Fintype.card {t:Fin (n+1) // validGap L U q t} (gapFintype q)

theorem gapNumber_denormalize (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (p:actualFiber (normalizedRel r b.val c.val)):
    gapNumber (lowerMark D) (upperMark D) (denormalize r b c p).val =
      gapNumber (DL (boundaryRank D b.val)) (DU (boundaryRank D b.val)) p.val.val := by
  unfold gapNumber
  exact @Fintype.card_congr _ _ (gapFintype (denormalize r b c p).val) (gapFintype p.val.val) (Equiv.subtypeEquivRight (denormalize_gap_iff D r b c hord p))

theorem normalized_gapNumber_eq (D:B→Prop) (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (hord:∀x y,D x → ¬D y → r (.inl x) (.inl y))
    (p:actualFiber (normalizedRel r b.val c.val)):
    gapNumber (lowerMark D) (upperMark D) (denormalize r b c p).val =
      1+J (boundaryRank D b.val) _ _ (actual_fiber_equiv _ (normalized_internalB r b c) (normalized_internalC r b c) p) := by
  rw [gapNumber_denormalize D r b c hord p,←actual_fiber_equiv_rank _ (normalized_internalB r b c) (normalized_internalC r b c) p]
  exact J_actual_gap_count _ _ _ _

end ChanPakShuffle
#print axioms ChanPakShuffle.actual_fiber_equiv_rank
#print axioms ChanPakShuffle.normalized_internalB
#print axioms ChanPakShuffle.normalized_internalC
#print axioms ChanPakShuffle.boundaryRank_iff
#print axioms ChanPakShuffle.normalized_caps
#print axioms ChanPakShuffle.denormalize_gap_iff
#print axioms ChanPakShuffle.gapNumber_denormalize
#print axioms ChanPakShuffle.normalized_gapNumber_eq
