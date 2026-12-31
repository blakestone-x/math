import SMI.Prune
import Mathlib.Data.ZMod.Basic
namespace SMI
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
abbrev Bit := ZMod 2

structure Formula (I C : Type*) where
  var : C→Fin 3→I
  neg : C→Fin 3→Bit
  distinct : ∀ c,Function.Injective (var c)
  occurs : ∀ i,∃ c j,var c j=i

inductive Vertex (I C : Type*)
| global : Bit → Vertex I C
| var : I → Bit → Bit → Vertex I C
| clause : C → (Fin 3→Bit) → Vertex I C

variable {I C : Type*}
def color : Vertex I C→Unit⊕(I⊕C)
| .global _ => .inl ()
| .var i _ _ => .inr (.inl i)
| .clause c _ => .inr (.inr c)

def ClauseAdj (F : Formula I C) (c : C) (z : Fin 3→Bit) (i : I) (a b : Bit) : Prop :=
  ∃ j,F.var c j=i ∧ z j=b+F.neg c j*a

def coloredAdj (F : Formula I C) : Vertex I C→Vertex I C→Prop
| .global a,.global b => a≠b
| .var i a b,.var j c d => i=j ∧ (a,b)≠(c,d)
| .clause c x,.clause d y => c=d ∧ x≠y
| .global a,.var _ b _ => a=b
| .var _ b _,.global a => a=b
| .clause c z,.var i a b => ClauseAdj F c z i a b
| .var i a b,.clause c z => ClauseAdj F c z i a b
| _,_ => False

def coloredGraph (F : Formula I C) : Graph (Vertex I C) where
  Adj := coloredAdj F
  symm u v := by cases u <;> cases v <;> simp [coloredAdj,eq_comm]
  loopless u := by cases u <;> simp [coloredAdj]

def ColorPreserving (f : Vertex I C→Vertex I C) : Prop := ∀ u,color (f u)=color u

def Translation (F : Formula I C) (g : Bit) (x : I→Bit) : Vertex I C→Vertex I C
| .global a => .global (a+g)
| .var i a b => .var i (a+g) (b+x i)
| .clause c z => .clause c (fun j=>z j+x (F.var c j)+F.neg c j*g)

theorem bit_add_self (x : Bit) : x+x=0 := by fin_cases x <;> decide
theorem bit_cancel_twice (a b : Bit) : a+b+b=a := by rw [add_assoc,bit_add_self,add_zero]
theorem bit_eq_zero_or_one (x : Bit) : x=0 ∨ x=1 := by fin_cases x <;> first | exact Or.inl rfl | exact Or.inr rfl

theorem translation_involutive (F : Formula I C) (g : Bit) (x : I→Bit) :
    Function.Involutive (Translation F g x) := by
  intro u
  cases u with
  | global a => simp [Translation,bit_cancel_twice]
  | var i a b => simp [Translation,bit_cancel_twice]
  | clause c z =>
    simp only [Translation,Vertex.clause.injEq,true_and]
    funext j
    calc
      _ = z j+(x (F.var c j)+x (F.var c j))+(F.neg c j*g+F.neg c j*g) := by ring
      _ = _ := by simp [bit_add_self]

theorem clause_translation_iff (F : Formula I C) (g : Bit) (x : I→Bit)
    (c : C) (z : Fin 3→Bit) (i : I) (a b : Bit) :
    ClauseAdj F c (fun j=>z j+x (F.var c j)+F.neg c j*g) i (a+g) (b+x i) ↔ ClauseAdj F c z i a b := by
  unfold ClauseAdj
  constructor <;> rintro ⟨j,hj,he⟩ <;> refine ⟨j,hj,?_⟩
  · dsimp at he
    rw [hj] at he
    linear_combination he
  · dsimp
    rw [hj]
    linear_combination he

theorem translation_auto (F : Formula I C) (g : Bit) (x : I→Bit) :
    Automorphism (coloredGraph F) (Translation F g x) := by
  refine ⟨(translation_involutive F g x).bijective,?_⟩
  intro u v
  cases u <;> cases v <;> simp only [coloredGraph,Translation,coloredAdj]
  all_goals try solve | exact not_congr add_right_cancel_iff | exact add_right_cancel_iff | exact clause_translation_iff F g x _ _ _ _ _
  case var.var i a b j c d =>
    by_cases he : i=j
    · subst j
      simp [Prod.mk.injEq]
    · simp [he]
  case clause.clause c z d y =>
    by_cases he : c=d
    · subst d
      simp only [true_and]
      constructor
      · intro h hzy; exact h (by rw [hzy])
      · intro h hzy
        apply h; funext j
        have hh := congrFun hzy j
        exact add_right_cancel (add_right_cancel hh)
    · simp [he]

theorem translation_color (F : Formula I C) (g : Bit) (x : I→Bit) :
    ColorPreserving (Translation F g x) := by intro u; cases u <;> rfl

theorem color_same_clique (F : Formula I C) (u v : Vertex I C)
    (hc : color u=color v) (hn : u≠v) : (coloredGraph F).Adj u v := by
  cases u <;> cases v <;> simp [color,coloredGraph,coloredAdj] at hc hn ⊢
  · exact hn
  · subst_vars; tauto
  · subst_vars; tauto

theorem translated_matched (F : Formula I C) (g : Bit) (x : I→Bit)
    (hfree : ∀ u,Translation F g x u≠u) : Matched (coloredGraph F) (Translation F g x) :=
  ⟨translation_involutive F g x,(translation_auto F g x).2,
    fun u hu=>color_same_clique F _ _ ((translation_color F g x u).symm) hu.symm,
    fun u v hu _ _=>False.elim (hfree u hu)⟩


#print axioms SMI.bit_add_self
#print axioms SMI.bit_cancel_twice
#print axioms SMI.bit_eq_zero_or_one
#print axioms SMI.translation_involutive
#print axioms SMI.clause_translation_iff
#print axioms SMI.translation_auto
#print axioms SMI.translation_color
#print axioms SMI.color_same_clique
#print axioms SMI.translated_matched

end SMI
