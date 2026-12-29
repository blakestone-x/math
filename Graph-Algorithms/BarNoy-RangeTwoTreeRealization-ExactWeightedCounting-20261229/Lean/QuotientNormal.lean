import Cube
namespace Grouped
variable {O I G:Type*}

def oriented (s b:Bool):Bool:=if s then !b else b

theorem oriented_inv (s b:Bool):oriented s (oriented s b)=b:=by cases s <;> cases b <;> rfl

def encode (q:O→I) (s:O→Bool) (x:Assignment I):Assignment O:=fun o=>oriented (s o) (x (q o))
def reducedU (q:O→I) (s:O→Bool) (U:O→Bool→Prop) (i:I) (a:Bool):Prop:=
  ∀ o,q o=i→U o (oriented (s o) a)
def reducedR (q:O→I) (s:O→Bool) (R:O→O→Bool→Bool→Prop) (i j:I) (a b:Bool):Prop:=
  ∀ o p,q o=i→q p=j→R o p (oriented (s o) a) (oriented (s p) b)

theorem reduced_sat_iff (q:O→I) (s:O→Bool) (U:O→Bool→Prop) (R:O→O→Bool→Bool→Prop)
    (x:Assignment I):Sat (reducedU q s U) (reducedR q s R) x ↔ Sat U R (encode q s x):=by
  constructor
  · intro h
    exact ⟨fun o=>h.1 (q o) o rfl,fun o p=>h.2 (q o) (q p) o p rfl rfl⟩
  · intro h
    refine ⟨?_,?_⟩
    · intro i o ho
      simpa [encode,ho] using h.1 o
    · intro i j o p ho hp
      simpa [encode,ho,hp] using h.2 o p

theorem encode_injective (q:O→I) (s:O→Bool) (hq:Function.Surjective q):
    Function.Injective (encode q s):=by
  intro x y h
  funext i
  obtain ⟨o,ho⟩:=hq i
  have he:=congrFun h o
  change oriented (s o) (x (q o))=oriented (s o) (y (q o)) at he
  rw [ho] at he
  have hh:=congrArg (oriented (s o)) he
  simpa only [oriented_inv] using hh

def OneGroup (q:O→I) (g:O→G) (i:I) (a:G):Prop:=∀ o,q o=i→g o=a
noncomputable def region (q:O→I) (g:O→G) (i:I):G⊕I:=by
  classical
  exact if h:∃ a,OneGroup q g i a then Sum.inl (Classical.choose h) else Sum.inr i

theorem singleton_region (q:O→I) (g:O→G) (hq:Function.Surjective q)
    (i:I) (a:G) (h:OneGroup q g i a):region q g i=Sum.inl a:=by
  classical
  unfold region
  rw [dif_pos ⟨a,h⟩]
  congr 1
  obtain ⟨o,ho⟩:=hq i
  exact ((Classical.choose_spec (show ∃ a,OneGroup q g i a from ⟨a,h⟩)) o ho).symm.trans (h o ho)

theorem same_region_same_original_group (q:O→I) (g:O→G) (i j:I) (hij:i≠j)
    (hr:region q g i=region q g j) (o p:O) (ho:q o=i) (hp:q p=j):g o=g p:=by
  classical
  unfold region at hr
  split at hr
  · rename_i hi
    split at hr
    · rename_i hj
      have he:=Sum.inl.inj hr
      exact ((Classical.choose_spec hi) o ho).trans (he.trans ((Classical.choose_spec hj) p hp).symm)
    · contradiction
  · split at hr
    · contradiction
    · exact False.elim (hij (Sum.inr.inj hr))

theorem different_region_cross_pair (q:O→I) (g:O→G) (hq:Function.Surjective q)
    (i j:I) (hr:region q g i≠region q g j):
    ∃ o p:O,q o=i ∧ q p=j ∧ g o≠g p:=by
  classical
  by_contra h
  have hall:∀ o p:O,q o=i→q p=j→g o=g p:=by
    intro o p ho hp
    by_contra hh
    exact h ⟨o,p,ho,hp,hh⟩
  obtain ⟨o,ho⟩:=hq i
  obtain ⟨p,hp⟩:=hq j
  have hi:OneGroup q g i (g p):=fun x hx=>hall x p hx hp
  have hj:OneGroup q g j (g p):=by
    intro y hy
    exact (hall o y ho hy).symm.trans (hall o p ho hp)
  exact hr ((singleton_region q g hq i (g p) hi).trans (singleton_region q g hq j (g p) hj).symm)

-- This is exactly the source's post-SCC condition: equality/disequality
-- constraints within an original group already identify complementary SCC pairs.
theorem reduced_normal (q:O→I) (s:O→Bool) (g:O→G) (hq:Function.Surjective q)
    (R:O→O→Bool→Bool→Prop)
    (hsame:∀ o p,q o≠q p→g o=g p→∀ a b,R o p a b)
    (hcross:∀ o p,g o≠g p→∃ a b,¬R o p a b):
    Normal (region q g) (reducedR q s R):=by
  constructor
  · intro i j hij hr a b o p ho hp
    have hqne:q o≠q p:=by rw [ho,hp]; exact hij
    exact hsame o p hqne (same_region_same_original_group q g i j hij hr o p ho hp) _ _
  · intro i j hr
    obtain ⟨o,p,ho,hp,hg⟩:=different_region_cross_pair q g hq i j hr
    obtain ⟨a,b,hab⟩:=hcross o p hg
    refine ⟨oriented (s o) a,oriented (s p) b,?_⟩
    intro h
    have hh:=h o p ho hp
    rw [oriented_inv,oriented_inv] at hh
    exact hab hh

end Grouped

#print axioms Grouped.oriented_inv
#print axioms Grouped.reduced_sat_iff
#print axioms Grouped.encode_injective
#print axioms Grouped.singleton_region
#print axioms Grouped.same_region_same_original_group
#print axioms Grouped.different_region_cross_pair
#print axioms Grouped.reduced_normal
