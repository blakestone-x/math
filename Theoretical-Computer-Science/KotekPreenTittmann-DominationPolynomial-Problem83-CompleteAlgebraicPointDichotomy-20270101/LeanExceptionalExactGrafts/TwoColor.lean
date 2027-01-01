import GraftCount
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
namespace Domination
open scoped BigOperators
variable {α:Type*} [Fintype α] [DecidableEq α]
variable {R:Type*} [CommRing R]
attribute [local instance] Classical.propDecidable

def pairOK (G:SimpleGraph α) (s t:Selection α):Prop:=∀v,t v=true→¬domAt G s v
def pairSupport (p:Selection α×Selection α):Finset α:=selected p.1∪selected p.2

def GoodPair (G:SimpleGraph α):Type _ := {p:Selection α×Selection α // pairOK G p.1 p.2}
def GoodPairOn (G:SimpleGraph α) (I:Finset α):Type _ :=
  {p:Selection α×Selection α // pairOK G p.1 p.2 ∧ pairSupport p=I}

noncomputable instance (G:SimpleGraph α):Fintype (GoodPair G):=by
  classical
  unfold GoodPair
  infer_instance
noncomputable instance (G:SimpleGraph α) (I:Finset α):Fintype (GoodPairOn G I):=by
  classical
  unfold GoodPairOn
  infer_instance

def induced (G:SimpleGraph α) (I:Finset α):SimpleGraph I:=G.induce (I:Set α)

noncomputable def Q (G:SimpleGraph α) (x:R):R:=
  ∑I:Finset α,x^I.card * (2:R)^Fintype.card (induced G I).ConnectedComponent

theorem sum_second_color (G:SimpleGraph α) (x:R) (s:Selection α):
    (∑t:Selection α,if pairOK G s t then weight x t else 0)=(1+x)^U G s:=by
  classical
  calc
    _ = ∑t:Selection α,if ∀v,t v=true→¬domAt G s v then ∏v,vertexWeight x (t v) else 0:=by
      apply Finset.sum_congr rfl
      intro t _
      by_cases h:∀v,t v=true→¬domAt G s v <;> simp [pairOK,weight,h]
    _ = ∏v:α,∑b:Bool,if b=true→¬domAt G s v then vertexWeight x b else 0:=
      independent_sum (fun v b=>b=true→¬domAt G s v) (fun v b=>vertexWeight x b)
    _ = _ := ?_
  have H(v:α):(∑b:Bool,if b=true→¬domAt G s v then vertexWeight x b else 0)=
      if ¬domAt G s v then 1+x else 1:=by
    rw [Fintype.sum_bool]
    by_cases hd:domAt G s v <;> simp [vertexWeight,hd,add_comm]
  simp_rw [H,Finset.prod_ite,Finset.prod_const,one_pow,mul_one]
  rw [uncovered_card G s]

omit [DecidableEq α] in
theorem pair_disjoint (G:SimpleGraph α) (p:Selection α×Selection α) (hp:pairOK G p.1 p.2):
    Disjoint (selected p.1) (selected p.2):=by
  apply Finset.disjoint_left.mpr
  intro v hs ht
  exact hp v (Finset.mem_filter.mp ht).2 (Or.inl (Finset.mem_filter.mp hs).2)

theorem pair_weight (G:SimpleGraph α) (x:R) (p:Selection α×Selection α) (hp:pairOK G p.1 p.2):
    weight x p.1*weight x p.2=x^(pairSupport p).card:=by
  rw [weight_card,weight_card,←pow_add,pairSupport,Finset.card_union_of_disjoint (pair_disjoint G p hp)]

theorem pair_color_adj (G:SimpleGraph α) (I:Finset α) (p:GoodPairOn G I) (i j:I)
    (h:(induced G I).Adj i j):p.val.1 i.val=p.val.1 j.val:=by
  have hi:i.val∈pairSupport p.val:=p.property.2.symm ▸ i.property
  have hj:j.val∈pairSupport p.val:=p.property.2.symm ▸ j.property
  have H1:p.val.1 i.val=true∨p.val.2 i.val=true:=by simpa [pairSupport,selected] using hi
  have H2:p.val.1 j.val=true∨p.val.2 j.val=true:=by simpa [pairSupport,selected] using hj
  change G.Adj i.val j.val at h
  cases hs:p.val.1 i.val <;> cases ht:p.val.1 j.val <;> try rfl
  · exact False.elim (p.property.1 i.val (H1.resolve_left (by simp [hs])) (Or.inr ⟨j.val,ht,h⟩))
  · exact False.elim (p.property.1 j.val (H2.resolve_left (by simp [ht])) (Or.inr ⟨i.val,hs,G.symm h⟩))

def colorOf (G:SimpleGraph α) (I:Finset α) (p:GoodPairOn G I):
    (induced G I).ConnectedComponent→Bool :=
  Quot.lift (fun i:I=>p.val.1 i.val) (by
    intro i j h
    obtain ⟨walk⟩:=h
    induction walk with
    | nil=>rfl
    | cons adj _ ih=>exact (pair_color_adj G I p _ _ adj).trans ih)

noncomputable def fromColorPair (G:SimpleGraph α) (I:Finset α) (c:(induced G I).ConnectedComponent→Bool):
    Selection α×Selection α :=
  (fun i=>if hi:i∈I then c ((induced G I).connectedComponentMk ⟨i,hi⟩) else false,
   fun i=>if hi:i∈I then !(c ((induced G I).connectedComponentMk ⟨i,hi⟩)) else false)

theorem fromColorSupport (G:SimpleGraph α) (I:Finset α) (c:(induced G I).ConnectedComponent→Bool):
    pairSupport (fromColorPair G I c)=I:=by
  ext i
  by_cases hi:i∈I
  · cases h:c ((induced G I).connectedComponentMk ⟨i,hi⟩) <;> simp [pairSupport,selected,fromColorPair,hi,h]
  · simp [pairSupport,selected,fromColorPair,hi]

omit [Fintype α] in
theorem fromColorOK (G:SimpleGraph α) (I:Finset α) (c:(induced G I).ConnectedComponent→Bool):
    pairOK G (fromColorPair G I c).1 (fromColorPair G I c).2:=by
  intro v hv
  by_cases hvi:v∈I
  · have H:c ((induced G I).connectedComponentMk ⟨v,hvi⟩)=false:=by simpa [fromColorPair,hvi] using hv
    rintro (h|⟨u,hu,he⟩)
    · simp [fromColorPair,hvi,H] at h
    · by_cases hui:u∈I
      · have HH:c ((induced G I).connectedComponentMk ⟨u,hui⟩)=true:=by simpa [fromColorPair,hui] using hu
        have he':(induced G I).Adj ⟨v,hvi⟩ ⟨u,hui⟩:=he
        rw [←SimpleGraph.ConnectedComponent.connectedComponentMk_eq_of_adj he',H] at HH
        contradiction
      · simp [fromColorPair,hui] at hu
  · simp [fromColorPair,hvi] at hv

noncomputable def pairOnEquiv (G:SimpleGraph α) (I:Finset α):
    GoodPairOn G I≃((induced G I).ConnectedComponent→Bool) where
  toFun:=colorOf G I
  invFun c:=⟨fromColorPair G I c,fromColorOK G I c,fromColorSupport G I c⟩
  left_inv p:=by
    apply Subtype.ext
    apply Prod.ext <;> funext i
    · by_cases hi:i∈I
      · simp [fromColorPair,hi,colorOf,SimpleGraph.connectedComponentMk]
      · have hn:i∉pairSupport p.val:=by rw [p.property.2]; exact hi
        have H:p.val.1 i=false:=by simpa [pairSupport,selected] using (fun hh=>hn (Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hh⟩)) : ¬p.val.1 i=true)
        simp [fromColorPair,hi,H]
    · by_cases hi:i∈I
      · have hm:i∈pairSupport p.val:=by rw [p.property.2]; exact hi
        have H:p.val.1 i=true∨p.val.2 i=true:=by simpa [pairSupport,selected] using hm
        have Hn:¬(p.val.1 i=true ∧ p.val.2 i=true):=fun h=>p.property.1 i h.2 (Or.inl h.1)
        cases h1:p.val.1 i <;> cases h2:p.val.2 i <;> simp_all [fromColorPair,colorOf,SimpleGraph.connectedComponentMk]
      · have hn:i∉pairSupport p.val:=by rw [p.property.2]; exact hi
        have H:p.val.2 i=false:=by simpa [pairSupport,selected] using (fun hh=>hn (Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hh⟩)) : ¬p.val.2 i=true)
        simp [fromColorPair,hi,H]
  right_inv c:=by
    funext cc
    refine Quot.inductionOn cc ?_
    intro i
    have hi:i.val∈I:=i.property
    simp [colorOf,fromColorPair,SimpleGraph.connectedComponentMk,hi]

noncomputable def pairSigmaEquiv (G:SimpleGraph α):GoodPair G≃ΣI:Finset α,GoodPairOn G I where
  toFun p:=⟨pairSupport p.val,p.val,p.property,rfl⟩
  invFun p:=⟨p.2.val,p.2.property.1⟩
  left_inv p:=Subtype.ext rfl
  right_inv p:=by
    rcases p with ⟨I,p,hp,he⟩
    subst I
    rfl

theorem two_color_transform (G:SimpleGraph α) (x:R):
    (∑s:Selection α,x^(selected s).card*(1+x)^U G s)=Q G x:=by
  classical
  calc
    _ = ∑s:Selection α,∑t:Selection α,if pairOK G s t then weight x s*weight x t else 0:=by
      apply Finset.sum_congr rfl
      intro s _
      rw [←weight_card,←sum_second_color G x s,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro t _
      split_ifs <;> simp
    _ = ∑p:Selection α×Selection α,if pairOK G p.1 p.2 then weight x p.1*weight x p.2 else 0:=by rw [Fintype.sum_prod_type]
    _ = ∑p:GoodPair G,weight x p.val.1*weight x p.val.2:=by
      rw [Finset.sum_ite]
      simp only [Finset.sum_const_zero,add_zero]
      exact (Finset.sum_subtype (Finset.univ.filter (fun p:Selection α×Selection α=>pairOK G p.1 p.2)) (by simp) _)
    _ = ∑p:GoodPair G,x^(pairSupport p.val).card:=Finset.sum_congr rfl (fun p _=>pair_weight G x p.val p.property)
    _ = ∑I:Finset α,∑p:GoodPairOn G I,x^I.card:=by
      rw [←Equiv.sum_comp (pairSigmaEquiv G).symm]
      rw [Fintype.sum_sigma]
      apply Finset.sum_congr rfl
      intro I _
      apply Finset.sum_congr rfl
      intro p _
      change x^(pairSupport p.val).card=x^I.card
      rw [p.property.2]
    _ = _:=by
      unfold Q
      apply Finset.sum_congr rfl
      intro I _
      rw [Finset.sum_const,Finset.card_univ,Fintype.card_congr (pairOnEquiv G I),Fintype.card_fun,Fintype.card_bool,nsmul_eq_mul,Nat.cast_pow,Nat.cast_ofNat,mul_comm]

end Domination
#print axioms Domination.sum_second_color
#print axioms Domination.pair_disjoint
#print axioms Domination.pair_weight
#print axioms Domination.pair_color_adj
#print axioms Domination.fromColorSupport
#print axioms Domination.fromColorOK
#print axioms Domination.two_color_transform
