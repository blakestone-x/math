import Cube
import Mathlib.Data.Fintype.Card
namespace Grouped
open Finset
variable {I:Type*} [Fintype I] [DecidableEq I]

abbrev Literal (I:Type*):=I×Bool
def negLit (a:Literal I):Literal I:=(a.1,!a.2)
def Truth (x:Assignment I) (a:Literal I):Prop:=x a.1=a.2
def ImpSat (E:Literal I→Literal I→Prop) (x:Assignment I):Prop:=
  ∀ a b,E a b→ Truth x a→Truth x b

omit [Fintype I] [DecidableEq I] in theorem not_truth_neg (x:Assignment I) (a:Literal I):
    Truth x (negLit a) ↔ ¬Truth x a:=by
  rcases a with ⟨i,b⟩
  unfold Truth negLit
  cases b <;> cases hi:x i <;> simp

omit [Fintype I] in theorem flip_to_target_truth (x y:Assignment I) (i:I) (hxy:x i≠y i):
    Truth (flip x i) (i,y i):=by
  unfold Truth
  rw [flip_self]
  cases hx:x i <;> cases hy:y i <;> simp_all

omit [Fintype I] in theorem flip_sat_sink (E:Literal I→Literal I→Prop)
    (rank:Literal I→ℕ)
    (hcontra:∀ a b,E a b→E (negLit b) (negLit a))
    (hrank:∀ a b,E a b→a≠b→ rank a<rank b)
    (x y:Assignment I) (hx:ImpSat E x) (hy:ImpSat E y)
    (i:I) (hi:x i≠y i)
    (hmax:∀ j,x j≠y j→ rank (j,y j)≤rank (i,y i)):
    ImpSat E (flip x i):=by
  have htruth:=flip_to_target_truth x y i hi
  have hout (a:Literal I) (ha:a.1≠i):Truth (flip x i) a ↔ Truth x a:=by
    unfold Truth
    rw [flip_other _ _ _ ha]
  have hnew (a:Literal I) (ha:a.1=i) (ht:Truth (flip x i) a):a=(i,y i):=by
    obtain ⟨j,b⟩:=a
    dsimp at ha
    subst j
    unfold Truth at ht htruth
    exact Prod.ext rfl (ht.symm.trans htruth)
  have hnewout (b:Literal I) (he:E (i,y i) b):Truth (flip x i) b:=by
    have hyb:Truth y b:=hy (i,y i) b he rfl
    by_cases hb:b.1=i
    · unfold Truth at *
      have hbi:y i=b.2:=by simpa [hb] using hyb
      rw [hb,htruth,hbi]
    · have hb':b≠(i,y i):=by intro hh; exact hb (congrArg Prod.fst hh)
      have hr:=hrank (i,y i) b he (Ne.symm hb')
      have hxy':x b.1=y b.1:=by
        by_contra h
        have hma:=hmax b.1 h
        have heq:(b.1,y b.1)=b:=Prod.ext rfl hyb
        rw [heq] at hma
        omega
      apply (hout b hb).2
      unfold Truth at *
      exact hxy'.trans hyb
  intro a b he ha
  by_cases hai:a.1=i
  · have heq:=hnew a hai ha
    rw [heq] at he
    exact hnewout b he
  · have hxa:Truth x a:=(hout a hai).1 ha
    have hxb:Truth x b:=hx a b he hxa
    by_cases hbi:b.1=i
    · by_contra hbfalse
      have hneg:Truth (flip x i) (negLit b):=(not_truth_neg _ _).2 hbfalse
      have hneg_eq:=hnew (negLit b) hbi hneg
      have hcont:=hcontra a b he
      rw [hneg_eq] at hcont
      have hna:=hnewout (negLit a) hcont
      exact (not_truth_neg _ _).1 hna ha
    · exact (hout b hbi).2 hxb

theorem exists_flippable_from_distinct (E:Literal I→Literal I→Prop)
    (rank:Literal I→ℕ)
    (hcontra:∀ a b,E a b→E (negLit b) (negLit a))
    (hrank:∀ a b,E a b→a≠b→ rank a<rank b)
    (x y:Assignment I) (hx:ImpSat E x) (hy:ImpSat E y) (hne:x≠y):
    ∃ i:I,ImpSat E (flip x i):=by
  let s:Finset I:=univ.filter (fun i=>x i≠y i)
  have hs:s.Nonempty:=by
    by_contra h
    apply hne
    funext i
    by_contra hi
    exact h ⟨i,mem_filter.mpr ⟨mem_univ i,hi⟩⟩
  obtain ⟨i,hi,hmax⟩:=Finset.exists_max_image s (fun j=>rank (j,y j)) hs
  exact ⟨i,flip_sat_sink E rank hcontra hrank x y hx hy i (mem_filter.mp hi).2
    (fun j hj=>hmax j (mem_filter.mpr ⟨mem_univ j,hj⟩))⟩

theorem coverage_from_rank (E:Literal I→Literal I→Prop)
    (rank:Literal I→ℕ)
    (hcontra:∀ a b,E a b→E (negLit b) (negLit a))
    (hrank:∀ a b,E a b→a≠b→ rank a<rank b)
    (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (heq:∀ x:Assignment I,Sat U R x ↔ ImpSat E x)
    (hmodels:∃ x y:Assignment I,Sat U R x ∧ Sat U R y ∧ x≠y):
    ∀ x:Assignment I,Sat U R x → ∃ i:I,Flippable U R i x:=by
  obtain ⟨u,v,hu,hv,hne⟩:=hmodels
  intro x hx
  by_cases hxu:x=u
  · subst x
    obtain ⟨i,hi⟩:=exists_flippable_from_distinct E rank hcontra hrank u v ((heq u).1 hu) ((heq v).1 hv) hne
    exact ⟨i,hu,(heq _).2 hi⟩
  · obtain ⟨i,hi⟩:=exists_flippable_from_distinct E rank hcontra hrank x u ((heq x).1 hx) ((heq u).1 hu) hxu
    exact ⟨i,hx,(heq _).2 hi⟩

end Grouped

#print axioms Grouped.not_truth_neg
#print axioms Grouped.flip_to_target_truth
#print axioms Grouped.flip_sat_sink
#print axioms Grouped.exists_flippable_from_distinct
#print axioms Grouped.coverage_from_rank
