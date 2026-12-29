import Rank
import Mathlib.Data.Fintype.EquivFin
namespace Grouped
open Relation
variable {O:Type*}

def SCC (E:Literal O→Literal O→Prop) (a b:Literal O):Prop:=
  ReflTransGen E a b ∧ ReflTransGen E b a

theorem scc_refl (E:Literal O→Literal O→Prop) (a:Literal O):SCC E a a:=⟨.refl,.refl⟩
theorem scc_symm (E:Literal O→Literal O→Prop) {a b:Literal O} (h:SCC E a b):SCC E b a:=⟨h.2,h.1⟩
theorem scc_trans (E:Literal O→Literal O→Prop) {a b c:Literal O}
    (h:SCC E a b) (h':SCC E b c):SCC E a c:=⟨h.1.trans h'.1,h'.2.trans h.2⟩

theorem reverse_neg_path (E:Literal O→Literal O→Prop)
    (hc:∀ a b,E a b→E (negLit b) (negLit a)) {a b:Literal O}
    (h:ReflTransGen E a b):ReflTransGen E (negLit b) (negLit a):=by
  induction h with
  | refl=>exact .refl
  | tail _ he ih=>exact (ReflTransGen.single (hc _ _ he)).trans ih

theorem scc_neg (E:Literal O→Literal O→Prop)
    (hc:∀ a b,E a b→E (negLit b) (negLit a)) {a b:Literal O}
    (h:SCC E a b):SCC E (negLit a) (negLit b):=
  ⟨reverse_neg_path E hc h.2,reverse_neg_path E hc h.1⟩

theorem no_self_complement (E:Literal O→Literal O→Prop) (x:Assignment O)
    (hx:ImpSat E x) (a:Literal O):¬SCC E a (negLit a):=by
  intro h
  by_cases ha:Truth x a
  · have hn:=truth_along_path E x hx h.1 ha
    exact (not_truth_neg x a).1 hn ha
  · have hn:Truth x (negLit a):=(not_truth_neg x a).2 ha
    exact ha (truth_along_path E x hx h.2 hn)

def VarRel (E:Literal O→Literal O→Prop) (o p:O):Prop:=∃ b:Bool,SCC E (o,true) (p,b)

def varSetoid (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a)):Setoid O where
  r:=VarRel E
  iseqv:=⟨
    fun o=>⟨true,scc_refl E _⟩,
    by
      intro o p h
      obtain ⟨b,hb⟩:=h
      cases b
      · exact ⟨false,scc_symm E (scc_neg E hc hb)⟩
      · exact ⟨true,scc_symm E hb⟩,
    by
      intro o p z h1 h2
      obtain ⟨b,hb⟩:=h1
      obtain ⟨c,hc'⟩:=h2
      cases b
      · exact ⟨!c,scc_trans E hb (scc_neg E hc hc')⟩
      · exact ⟨c,scc_trans E hb hc'⟩⟩

abbrev Coord (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a)):=Quotient (varSetoid E hc)
def coord (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a)) (o:O):Coord E hc:=
  Quotient.mk _ o

theorem coord_surjective (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a)):
    Function.Surjective (coord E hc):=by
  intro q
  induction q using Quotient.ind
  exact ⟨_,rfl⟩

noncomputable def rep (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a))
    (q:Coord E hc):O:=Classical.choose (coord_surjective E hc q)

theorem rep_eq (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a))
    (q:Coord E hc):coord E hc (rep E hc q)=q:=Classical.choose_spec (coord_surjective E hc q)

noncomputable def sign (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a)) (o:O):Bool:=by
  classical
  exact if SCC E (o,true) (rep E hc (coord E hc o),true) then false else true

theorem sign_rep_scc (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a))
    (o:O) (b:Bool):SCC E (o,b) (rep E hc (coord E hc o),oriented (sign E hc o) b):=by
  classical
  have hrel:VarRel E o (rep E hc (coord E hc o)):=Quotient.exact (rep_eq E hc _).symm
  have ht:SCC E (o,true) (rep E hc (coord E hc o),oriented (sign E hc o) true):=by
    unfold sign
    split
    · assumption
    · rename_i hn
      obtain ⟨b,hb⟩:=hrel
      cases b
      · exact hb
      · exact False.elim (hn hb)
  cases b
  · have h:=scc_neg E hc ht
    change SCC E (o,false) (rep E hc (coord E hc o),!(oriented (sign E hc o) true)) at h
    cases hs:sign E hc o <;> simpa [oriented,hs] using h
  · exact ht

theorem scc_coord_eq (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a))
    {a b:Literal O} (h:SCC E a b):coord E hc a.1=coord E hc b.1:=by
  rcases a with ⟨o,u⟩
  rcases b with ⟨p,v⟩
  apply Quotient.sound
  change VarRel E o p
  cases u
  · exact ⟨!v,scc_neg E hc h⟩
  · exact ⟨v,h⟩

theorem exact_scc_quotient (E:Literal O→Literal O→Prop) (hc:∀ a b,E a b→E (negLit b) (negLit a))
    (hmodel:∃ x:Assignment O,ImpSat E x) (a b:Literal O):
    literalMap (coord E hc) (sign E hc) a=literalMap (coord E hc) (sign E hc) b ↔ SCC E a b:=by
  rcases a with ⟨o,u⟩
  rcases b with ⟨p,v⟩
  have ho:=sign_rep_scc E hc o u
  have hp:=sign_rep_scc E hc p v
  constructor
  · intro h
    have hq:=congrArg Prod.fst h
    have hs:=congrArg Prod.snd h
    change coord E hc o=coord E hc p at hq
    change oriented (sign E hc o) u=oriented (sign E hc p) v at hs
    rw [hq,hs] at ho
    exact scc_trans E ho (scc_symm E hp)
  · intro hab
    have hq:=scc_coord_eq E hc hab
    change coord E hc o=coord E hc p at hq
    rw [hq] at ho
    have hscc:=scc_trans E (scc_symm E ho) (scc_trans E hab hp)
    obtain ⟨x,hx⟩:=hmodel
    have he:oriented (sign E hc o) u=oriented (sign E hc p) v:=by
      by_contra hne
      have hneg:oriented (sign E hc p) v= !(oriented (sign E hc o) u):=by
        cases h1:oriented (sign E hc o) u <;> cases h2:oriented (sign E hc p) v <;> simp_all
      rw [hneg] at hscc
      exact no_self_complement E x hx (rep E hc (coord E hc p),oriented (sign E hc o) u) hscc
    exact Prod.ext hq he

end Grouped

#print axioms Grouped.scc_refl
#print axioms Grouped.scc_symm
#print axioms Grouped.scc_trans
#print axioms Grouped.reverse_neg_path
#print axioms Grouped.scc_neg
#print axioms Grouped.no_self_complement
#print axioms Grouped.coord_surjective
#print axioms Grouped.rep_eq
#print axioms Grouped.sign_rep_scc
#print axioms Grouped.scc_coord_eq
#print axioms Grouped.exact_scc_quotient
