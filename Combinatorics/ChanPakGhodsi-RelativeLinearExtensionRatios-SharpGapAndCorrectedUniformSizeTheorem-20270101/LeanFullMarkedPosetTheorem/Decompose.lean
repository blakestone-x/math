import Actual
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion

noncomputable def restrictionRank {β α:Type*} [Fintype β] {n:ℕ}
    (q:α≃Fin n) (f:β↪α):β≃Fin (Fintype.card β) := by
  classical
  let im:Finset (Fin n):=Finset.univ.image (q∘f)
  have hcard:im.card=Fintype.card β:=by
    unfold im; rw [Finset.card_image_of_injective _ (q.injective.comp f.injective),Finset.card_univ]
  let e:β≃im:=Equiv.ofBijective (fun x=>⟨q (f x),Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩⟩) (by
    constructor
    · intro x y h; exact f.injective (q.injective (congrArg Subtype.val h))
    · intro v
      obtain ⟨x,_,hx⟩:=Finset.mem_image.mp v.property
      exact ⟨x,Subtype.ext hx⟩)
  exact e.trans (im.orderIsoOfFin hcard).symm.toEquiv

theorem restrictionRank_order {β α:Type*} [Fintype β] {n:ℕ}
    (q:α≃Fin n) (f:β↪α) (x y:β):
    restrictionRank q f x<restrictionRank q f y ↔ q (f x)<q (f y) := by
  unfold restrictionRank
  exact OrderIso.lt_iff_lt _

variable {B C:Type*} [Fintype B] [Fintype C]

def rB (r:Sum B C→Sum B C→Prop):B→B→Prop:=fun x y=>r (.inl x) (.inl y)
def rC (r:Sum B C→Sum B C→Prop):C→C→Prop:=fun x y=>r (.inr x) (.inr y)

def relabel (b:B≃Fin (Fintype.card B)) (c:C≃Fin (Fintype.card C)):
    Sum (Fin (Fintype.card B)) (Fin (Fintype.card C)) ≃ Sum B C :=
  Equiv.sumCongr b.symm c.symm

def normalizedRel (r:Sum B C→Sum B C→Prop)
    (b:B≃Fin (Fintype.card B)) (c:C≃Fin (Fintype.card C)):
    Sum (Fin (Fintype.card B)) (Fin (Fintype.card C))→Sum (Fin (Fintype.card B)) (Fin (Fintype.card C))→Prop :=
  fun x y=>r (relabel b c x) (relabel b c y)

noncomputable def bRank {n:ℕ} (r:Sum B C→Sum B C→Prop) (q:Orders r n):
    Orders (rB r) (Fintype.card B) :=
  ⟨restrictionRank q.val Function.Embedding.inl,fun _ _ h=>(restrictionRank_order _ _ _ _).2 (q.property _ _ h)⟩

noncomputable def cRank {n:ℕ} (r:Sum B C→Sum B C→Prop) (q:Orders r n):
    Orders (rC r) (Fintype.card C) :=
  ⟨restrictionRank q.val Function.Embedding.inr,fun _ _ h=>(restrictionRank_order _ _ _ _).2 (q.property _ _ h)⟩

omit [Fintype C] in
theorem bRank_order {n:ℕ} (r:Sum B C→Sum B C→Prop) (q:Orders r n) (x y:B):
    (bRank r q).val x<(bRank r q).val y↔q.val (.inl x)<q.val (.inl y) :=
  restrictionRank_order _ _ _ _

omit [Fintype B] in
theorem cRank_order {n:ℕ} (r:Sum B C→Sum B C→Prop) (q:Orders r n) (x y:C):
    (cRank r q).val x<(cRank r q).val y↔q.val (.inr x)<q.val (.inr y) :=
  restrictionRank_order _ _ _ _

noncomputable def normalizedShuffle (r:Sum B C→Sum B C→Prop)
    (q:Orders r (Fintype.card B+Fintype.card C)):
    actualFiber (normalizedRel r (bRank r q).val (cRank r q).val) := by
  let b:=bRank r q
  let c:=cRank r q
  let p:Sum (Fin (Fintype.card B)) (Fin (Fintype.card C))≃Fin (Fintype.card B+Fintype.card C):=
    (relabel b.val c.val).trans q.val
  have hB:StrictMono (p∘Sum.inl):=by
    intro i j h
    change q.val (.inl (b.val.symm i))<q.val (.inl (b.val.symm j))
    exact (bRank_order r q _ _).1 (by simpa [b] using h)
  have hC:StrictMono (p∘Sum.inr):=by
    intro i j h
    change q.val (.inr (c.val.symm i))<q.val (.inr (c.val.symm j))
    exact (cRank_order r q _ _).1 (by simpa [c] using h)
  exact ⟨⟨p,hB,hC⟩,fun x y h=>q.property _ _ h⟩

noncomputable def denormalize (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (p:actualFiber (normalizedRel r b.val c.val)):Orders r (Fintype.card B+Fintype.card C) := by
  refine ⟨(relabel b.val c.val).symm.trans p.val.val,?_⟩
  intro x y h
  apply p.property
  change r (relabel b.val c.val ((relabel b.val c.val).symm x)) (relabel b.val c.val ((relabel b.val c.val).symm y))
  simpa using h

theorem denormalize_b (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (p:actualFiber (normalizedRel r b.val c.val)):
    bRank r (denormalize r b c p)=b := by
  apply Subtype.ext
  apply rank_eq_of_order
  intro x y
  rw [bRank_order]
  change p.val.val (.inl (b.val x))<p.val.val (.inl (b.val y))↔b.val x<b.val y
  exact p.val.property.1.lt_iff_lt

theorem denormalize_c (r:Sum B C→Sum B C→Prop)
    (b:Orders (rB r) (Fintype.card B)) (c:Orders (rC r) (Fintype.card C))
    (p:actualFiber (normalizedRel r b.val c.val)):
    cRank r (denormalize r b c p)=c := by
  apply Subtype.ext
  apply rank_eq_of_order
  intro x y
  rw [cRank_order]
  change p.val.val (.inr (c.val x))<p.val.val (.inr (c.val y))↔c.val x<c.val y
  exact p.val.property.2.lt_iff_lt

theorem sigma₂_ext {A B':Type*} {P:A→B'→Type*} {a a':A} {b b':B'} {x:P a b} {y:P a' b'}
    (ha:a=a') (hb:b=b') (hc:HEq x y):
    (⟨a,b,x⟩:Σ a:A,Σ b:B',P a b) = ⟨a',b',y⟩ := by
  subst a'
  subst b'
  cases hc
  rfl

set_option maxHeartbeats 1000000 in
noncomputable def internalOrdersEquiv (r:Sum B C→Sum B C→Prop):
    Orders r (Fintype.card B+Fintype.card C) ≃
      Σ b:Orders (rB r) (Fintype.card B),Σ c:Orders (rC r) (Fintype.card C),
        actualFiber (normalizedRel r b.val c.val) where
  toFun q:=⟨bRank r q,cRank r q,normalizedShuffle r q⟩
  invFun z:=denormalize r z.1 z.2.1 z.2.2
  left_inv q:=by
    apply Subtype.ext
    apply Equiv.ext
    intro x
    change q.val (relabel (bRank r q).val (cRank r q).val ((relabel (bRank r q).val (cRank r q).val).symm x))=q.val x
    simp
  right_inv z:=by
    obtain ⟨b,c,p⟩:=z
    have Hb:=denormalize_b r b c p
    have Hc:=denormalize_c r b c p
    change (⟨bRank r (denormalize r b c p),cRank r (denormalize r b c p),normalizedShuffle r (denormalize r b c p)⟩ : Σ b:Orders (rB r) (Fintype.card B),Σ c:Orders (rC r) (Fintype.card C),actualFiber (normalizedRel r b.val c.val))=⟨b,c,p⟩
    apply sigma₂_ext (P:=fun b c=>actualFiber (normalizedRel r b.val c.val)) Hb Hc
    have H:normalizedRel r (bRank r (denormalize r b c p)).val (cRank r (denormalize r b c p)).val=normalizedRel r b.val c.val:=by rw [Hb,Hc]
    apply (Subtype.heq_iff_coe_eq (fun x=>by rw [H])).2
    apply Subtype.ext
    apply Equiv.ext
    intro i
    change p.val.val ((relabel b.val c.val).symm (relabel (bRank r (denormalize r b c p)).val (cRank r (denormalize r b c p)).val i))=p.val.val i
    rw [Hb,Hc,Equiv.symm_apply_apply]

end ChanPakShuffle
#print axioms ChanPakShuffle.restrictionRank_order
#print axioms ChanPakShuffle.bRank_order
#print axioms ChanPakShuffle.cRank_order
#print axioms ChanPakShuffle.denormalize_b
#print axioms ChanPakShuffle.denormalize_c
#print axioms ChanPakShuffle.internalOrdersEquiv
