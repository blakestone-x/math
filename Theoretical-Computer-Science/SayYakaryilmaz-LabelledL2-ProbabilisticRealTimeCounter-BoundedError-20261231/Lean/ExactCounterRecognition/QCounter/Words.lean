import Mathlib.Tactic
namespace QCounter
inductive Sym
| a | b | z0 | z1 | z2 | z3 | z4 | z5
deriving DecidableEq, Fintype, Repr
inductive Side
| A | B
deriving DecidableEq, Fintype, Repr
inductive Local
| plus | minus | mark | tail
deriving DecidableEq, Fintype, Repr
inductive Kind
| one | two | three
deriving DecidableEq, Fintype, Repr
abbrev Word := List Sym

def readLocal : Side→Sym→Option Local
| .A,.z0 => some .plus
| .A,.z1 => some .minus
| .A,.a => some .mark
| .A,.z2 => some .tail
| .B,.z3 => some .plus
| .B,.z4 => some .minus
| .B,.b => some .mark
| .B,.z5 => some .tail
| _,_ => none

def projection (s : Side) (w : Word) : List Local := w.filterMap (readLocal s)

def preWord (w : List Local) : Prop := ∀ c∈w,c=.plus ∨ c=.minus
def tailWord (w : List Local) : Prop := ∀ c∈w,c=.tail
def Valid (w : List Local) : Prop := ∃ x y,preWord x ∧ tailWord y ∧ w=x++[.mark]++y
def delta (w : List Local) : ℤ := (w.count .plus : ℤ)-(w.count .minus : ℤ)
def tails (w : List Local) : ℕ := w.count .tail

def d (s : Side) (w : Word) : ℤ :=
  match s with
  | .A => (w.count .z0 : ℤ)-(w.count .z1 : ℤ)
  | .B => (w.count .z3 : ℤ)-(w.count .z4 : ℤ)
def e (s : Side) (w : Word) : ℕ :=
  match s with
  | .A => w.count .z2
  | .B => w.count .z5

theorem projection_counts (s : Side) (w : Word) :
    delta (projection s w)=d s w ∧ tails (projection s w)=e s w := by
  induction w with
  | nil => cases s <;> simp [delta,tails,projection,d,e]
  | cons l w ih =>
    cases s <;> cases l <;>
      simp [projection,readLocal,delta,tails,d,e] at ih ⊢ <;> omega

def Type1 (s : Side) (w : Word) : Prop := Valid (projection s w) ∧ d s w=0
def Type2 (s : Side) (w : Word) : Prop := Valid (projection s w) ∧ 0<e s w ∧ d s w=e s w
def Type3 (s : Side) (w : Word) : Prop := ¬Type1 s w ∧ ¬Type2 s w

def L1 (w : Word) : Prop := (Type1 .A w ∧ Type2 .B w) ∨ (Type2 .A w ∧ Type1 .B w)
def D0 (w : Word) : Prop := d .A w=d .B w
def D2 (w : Word) : Prop := 0<e .A w ∧ 0<e .B w ∧ d .A w-e .A w=d .B w-e .B w

theorem type_disjoint (s : Side) (w : Word) : ¬(Type1 s w ∧ Type2 s w) := by
  rintro ⟨⟨_,h1⟩,⟨_,hp,h2⟩⟩; omega

theorem source_L1_complement (w : Word) :
    ¬L1 w ↔ Type3 .A w ∨ Type3 .B w ∨ D0 w ∨ D2 w := by
  constructor
  · intro hn
    classical
    by_cases ha : Type1 .A w
    · by_cases hb : Type1 .B w
      · exact Or.inr (Or.inr (Or.inl (ha.2.trans hb.2.symm)))
      · exact Or.inr (Or.inl ⟨hb,fun h=>hn (Or.inl ⟨ha,h⟩)⟩)
    · by_cases ha2 : Type2 .A w
      · by_cases hb2 : Type2 .B w
        · exact Or.inr (Or.inr (Or.inr ⟨ha2.2.1,hb2.2.1,by rw [ha2.2.2,hb2.2.2]; ring⟩))
        · exact Or.inr (Or.inl ⟨fun h=>hn (Or.inr ⟨ha2,h⟩),hb2⟩)
      · exact Or.inl ⟨ha,ha2⟩
  · rintro (ha|hb|h0|h2) (h|h)
    · exact ha.1 h.1
    · exact ha.2 h.1
    · exact hb.2 h.2
    · exact hb.1 h.2
    · have := h.1.2; have := h.2.2.1; have := h.2.2.2; unfold D0 at h0; omega
    · have := h.1.2.1; have := h.1.2.2; have := h.2.2; unfold D0 at h0; omega
    · have := h.1.2; have := h.2.2.2; rcases h2 with ⟨hA,hB,he⟩; omega
    · have := h.1.2.2; have := h.2.2; rcases h2 with ⟨hA,hB,he⟩; omega


#print axioms QCounter.projection_counts
#print axioms QCounter.type_disjoint
#print axioms QCounter.source_L1_complement

end QCounter
