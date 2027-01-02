import Allocation
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Data.Fintype.Card

namespace TreeGraphBridge
open TreeAllocation Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def live {L V:Type*} (f:Partial L V) (v:V) : Prop := ¬∃l,f.1 l=some v
def Live {L V:Type*} (f:Partial L V) := {v:V // live f v}

instance {L V:Type*} [Fintype V] (f:Partial L V) : Fintype (Live f) := by unfold Live; infer_instance

theorem live_left {L V W:Type*} (f:Partial L (V⊕W)) (v:V) :
    live f (.inl v) ↔ live (left f) v := by
  unfold live
  constructor
  · intro h ⟨i,hi⟩
    apply h
    exact ⟨i,(left_some _ _).1 hi⟩
  · intro h ⟨i,hi⟩
    apply h
    exact ⟨i,(left_some _ _).2 hi⟩

theorem live_right {L V W:Type*} (f:Partial L (V⊕W)) (v:W) :
    live f (.inr v) ↔ live (right f) v := by
  unfold live
  constructor
  · intro h ⟨i,hi⟩
    apply h
    exact ⟨i,(right_some _ _).1 hi⟩
  · intro h ⟨i,hi⟩
    apply h
    exact ⟨i,(right_some _ _).2 hi⟩

def liveSumEquiv {L V W:Type*} (f:Partial L (V⊕W)) :
    Live f ≃ Live (left f)⊕Live (right f) where
  toFun v:=by
    rcases v with ⟨v,hv⟩
    cases v with
    | inl x=>exact .inl ⟨x,(live_left f x).1 hv⟩
    | inr y=>exact .inr ⟨y,(live_right f y).1 hv⟩
  invFun v:=match v with
    | .inl x=>⟨.inl x.1,(live_left f x.1).2 x.2⟩
    | .inr y=>⟨.inr y.1,(live_right f y.1).2 y.2⟩
  left_inv v:=by rcases v with ⟨v,hv⟩; cases v <;> rfl
  right_inv v:=by cases v <;> rfl

def sumAdj {V W:Type*} (A:V→V→Prop) (B:W→W→Prop) : (V⊕W)→(V⊕W)→Prop
  | .inl u,.inl v=>A u v
  | .inr u,.inr v=>B u v
  | _,_=>False

def sumRoot {V W:Type*} (r:V→Prop) (s:W→Prop) : V⊕W→Prop
  | .inl u=>r u
  | .inr v=>s v

def degree {L V:Type*} [Fintype V] (A:V→V→Prop) (f:Partial L V) (v:Live f) : ℕ :=
  Fintype.card {w:Live f // A v.1 w.1}

def leftNeighborEquiv {L V W:Type*} (A:V→V→Prop) (B:W→W→Prop) (f:Partial L (V⊕W))
    (v:Live (left f)) :
    {w:Live f // sumAdj A B (.inl v.1) w.1} ≃ {w:Live (left f) // A v.1 w.1} where
  toFun w:=by
    rcases w with ⟨⟨u,hu⟩,hA⟩
    cases u with
    | inl x=>exact ⟨⟨x,(live_left f x).1 hu⟩,hA⟩
    | inr y=>exact False.elim hA
  invFun w:=⟨(liveSumEquiv f).symm (.inl w.1),w.2⟩
  left_inv w:=by
    rcases w with ⟨⟨u,hu⟩,hA⟩
    cases u with
    | inl x=>rfl
    | inr y=>exact False.elim hA
  right_inv w:=rfl

def rightNeighborEquiv {L V W:Type*} (A:V→V→Prop) (B:W→W→Prop) (f:Partial L (V⊕W))
    (v:Live (right f)) :
    {w:Live f // sumAdj A B (.inr v.1) w.1} ≃ {w:Live (right f) // B v.1 w.1} where
  toFun w:=by
    rcases w with ⟨⟨u,hu⟩,hA⟩
    cases u with
    | inl x=>exact False.elim hA
    | inr y=>exact ⟨⟨y,(live_right f y).1 hu⟩,hA⟩
  invFun w:=⟨(liveSumEquiv f).symm (.inr w.1),w.2⟩
  left_inv w:=by
    rcases w with ⟨⟨u,hu⟩,hA⟩
    cases u with
    | inl x=>exact False.elim hA
    | inr y=>rfl
  right_inv w:=rfl

theorem degree_left {L V W:Type*} [Fintype V] [Fintype W] (A:V→V→Prop) (B:W→W→Prop)
    (f:Partial L (V⊕W)) (v:Live (left f)) :
    degree (sumAdj A B) f ((liveSumEquiv f).symm (.inl v))=degree A (left f) v :=
  Fintype.card_congr (leftNeighborEquiv A B f v)

theorem degree_right {L V W:Type*} [Fintype V] [Fintype W] (A:V→V→Prop) (B:W→W→Prop)
    (f:Partial L (V⊕W)) (v:Live (right f)) :
    degree (sumAdj A B) f ((liveSumEquiv f).symm (.inr v))=degree B (right f) v :=
  Fintype.card_congr (rightNeighborEquiv A B f v)

def pencil {L V R:Type*} [Fintype V] [CommRing R]
    (A:V→V→Prop) (root:V→Prop) (x:ℕ→R) (z:R) (f:Partial L V) (parent:Bool) :
    Matrix (Live f) (Live f) R :=
  fun i j=>if i=j then x (degree A f i+(if parent && decide (root i.1) then 1 else 0))
    else if A i.1 j.1 then z else 0

theorem pencil_sum {L V W R:Type*} [Fintype V] [Fintype W] [CommRing R]
    (A:V→V→Prop) (B:W→W→Prop) (r:V→Prop) (s:W→Prop) (x:ℕ→R) (z:R)
    (f:Partial L (V⊕W)) (parent:Bool) :
    Matrix.reindex (liveSumEquiv f) (liveSumEquiv f)
      (pencil (sumAdj A B) (sumRoot r s) x z f parent)=
      Matrix.fromBlocks (pencil A r x z (left f) parent) 0 0 (pencil B s x z (right f) parent) := by
  ext i j
  rw [Matrix.reindex_apply,Matrix.submatrix_apply]
  unfold pencil
  have he:(liveSumEquiv f).symm i=(liveSumEquiv f).symm j ↔ i=j := (liveSumEquiv f).symm.injective.eq_iff
  simp only [he]
  cases i <;> cases j
  · simp only [Sum.inl.injEq,fromBlocks_apply₁₁,degree_left]
    rfl
  · simp [sumAdj,liveSumEquiv,fromBlocks_apply₁₂]
  · simp [sumAdj,liveSumEquiv,fromBlocks_apply₂₁]
  · simp only [Sum.inr.injEq,fromBlocks_apply₂₂,degree_right]
    rfl

#print axioms live_left
#print axioms live_right
#print axioms degree_left
#print axioms degree_right
#print axioms pencil_sum

def rootAdj {V:Type*} (A:V→V→Prop) (r:V→Prop) : PUnit.{1}⊕V→PUnit.{1}⊕V→Prop
  | .inl _,.inr v=>r v
  | .inr v,.inl _=>r v
  | .inr v,.inr w=>A v w
  | .inl _,.inl _=>False

def rootPred {V:Type*} : PUnit.{1}⊕V→Prop
  | .inl _=>True
  | .inr _=>False

theorem root_survives_iff {L V:Type*} [Fintype L] (f:Partial L (PUnit.{1}⊕V)) :
    live f (.inl PUnit.unit) ↔ TreeAllocation.support (left f)=∅ := by
  rw [live_left]
  unfold live
  constructor
  · intro h
    ext i
    rw [mem_support]
    unfold active
    cases hf:(left f).1 i with
    | none=>simp
    | some v=>cases v; exact False.elim (h ⟨i,hf⟩)
  · intro h ⟨i,hi⟩
    have hh:i∈TreeAllocation.support (left f) := by rw [mem_support]; unfold active; rw [hi]; rfl
    rw [h] at hh
    exact Finset.notMem_empty _ hh

def aliveEquiv {L V:Type*} (f:Partial L (PUnit.{1}⊕V)) (h:live f (.inl PUnit.unit)) :
    Live f ≃ Unit⊕Live (right f) where
  toFun v:=by
    rcases v with ⟨v,hv⟩
    cases v with
    | inl x=>exact .inl ()
    | inr y=>exact .inr ⟨y,(live_right f y).1 hv⟩
  invFun v:=match v with
    | .inl _=>⟨.inl PUnit.unit,h⟩
    | .inr w=>⟨.inr w.1,(live_right f w.1).2 w.2⟩
  left_inv v:=by
    rcases v with ⟨v,hv⟩
    cases v with
    | inl x=>cases x; rfl
    | inr y=>rfl
  right_inv v:=by cases v with | inl u=>cases u; rfl | inr w=>rfl

def deadEquiv {L V:Type*} (f:Partial L (PUnit.{1}⊕V)) (h:¬live f (.inl PUnit.unit)) :
    Live f ≃ Live (right f) where
  toFun v:=by
    rcases v with ⟨v,hv⟩
    cases v with
    | inl x=>cases x; exact False.elim (h hv)
    | inr y=>exact ⟨y,(live_right f y).1 hv⟩
  invFun w:=⟨.inr w.1,(live_right f w.1).2 w.2⟩
  left_inv v:=by
    rcases v with ⟨v,hv⟩
    cases v with
    | inl x=>cases x; exact False.elim (h hv)
    | inr y=>rfl
  right_inv _:=rfl

def rootDegree {L V:Type*} [Fintype V] (r:V→Prop) (f:Partial L (PUnit.{1}⊕V)) :=
  Fintype.card {w:Live (right f) // r w.1}

def rootNeighborsEquiv {L V:Type*} (A:V→V→Prop) (r:V→Prop) (f:Partial L (PUnit.{1}⊕V))
    (h:live f (.inl PUnit.unit)) :
    {w:Live f // rootAdj A r (.inl PUnit.unit) w.1} ≃ {w:Live (right f) // r w.1} where
  toFun w:=by
    rcases w with ⟨⟨v,hv⟩,hr⟩
    cases v with
    | inl x=>exact False.elim hr
    | inr y=>exact ⟨⟨y,(live_right f y).1 hv⟩,hr⟩
  invFun w:=⟨(aliveEquiv f h).symm (.inr w.1),w.2⟩
  left_inv w:=by
    rcases w with ⟨⟨v,hv⟩,hr⟩
    cases v with
    | inl x=>exact False.elim hr
    | inr y=>rfl
  right_inv _:=rfl

theorem degree_root_alive {L V:Type*} [Fintype V] (A:V→V→Prop) (r:V→Prop) (f:Partial L (PUnit.{1}⊕V))
    (h:live f (.inl PUnit.unit)) :
    degree (rootAdj A r) f ((aliveEquiv f h).symm (.inl ()))=rootDegree r f :=
  Fintype.card_congr (rootNeighborsEquiv A r f h)

def neighborAliveEquiv {L V:Type*} (A:V→V→Prop) (r:V→Prop) (f:Partial L (PUnit.{1}⊕V))
    (h:live f (.inl PUnit.unit)) (v:Live (right f)) :
    {w:Live f // rootAdj A r (.inr v.1) w.1} ≃
      ({_u:Unit // r v.1}⊕{w:Live (right f) // A v.1 w.1}) where
  toFun w:=by
    rcases w with ⟨⟨w,hw⟩,ha⟩
    cases w with
    | inl x=>exact .inl ⟨(),ha⟩
    | inr y=>exact .inr ⟨⟨y,(live_right f y).1 hw⟩,ha⟩
  invFun w:=match w with
    | .inl u=>⟨(aliveEquiv f h).symm (.inl ()),u.2⟩
    | .inr w=>⟨(aliveEquiv f h).symm (.inr w.1),w.2⟩
  left_inv w:=by
    rcases w with ⟨⟨w,hw⟩,ha⟩
    cases w with
    | inl x=>cases x; rfl
    | inr y=>rfl
  right_inv w:=by cases w with | inl u=>rcases u with ⟨u,h⟩; cases u; rfl | inr v=>rfl

theorem card_unit_prop (P:Prop) [Decidable P] :
    Fintype.card {_u:Unit // P} = if P then 1 else 0 := by
  rw [Fintype.card_subtype]
  by_cases h:P <;> simp [h]

theorem degree_child_alive {L V:Type*} [Fintype V] (A:V→V→Prop) (r:V→Prop) (f:Partial L (PUnit.{1}⊕V))
    (h:live f (.inl PUnit.unit)) (v:Live (right f)) :
    degree (rootAdj A r) f ((aliveEquiv f h).symm (.inr v)) =
      degree A (right f) v + if r v.1 then 1 else 0 := by
  unfold degree
  change Fintype.card {w:Live f // rootAdj A r (.inr v.1) w.1}=_
  rw [Fintype.card_congr (neighborAliveEquiv A r f h v),Fintype.card_sum,card_unit_prop,add_comm]

def neighborDeadEquiv {L V:Type*} (A:V→V→Prop) (r:V→Prop) (f:Partial L (PUnit.{1}⊕V))
    (h:¬live f (.inl PUnit.unit)) (v:Live (right f)) :
    {w:Live f // rootAdj A r (.inr v.1) w.1} ≃ {w:Live (right f) // A v.1 w.1} where
  toFun w:=by
    rcases w with ⟨⟨w,hw⟩,ha⟩
    cases w with
    | inl x=>cases x; exact False.elim (h hw)
    | inr y=>exact ⟨⟨y,(live_right f y).1 hw⟩,ha⟩
  invFun w:=⟨(deadEquiv f h).symm w.1,w.2⟩
  left_inv w:=by
    rcases w with ⟨⟨w,hw⟩,ha⟩
    cases w with
    | inl x=>cases x; exact False.elim (h hw)
    | inr y=>rfl
  right_inv _:=rfl

theorem degree_child_dead {L V:Type*} [Fintype V] (A:V→V→Prop) (r:V→Prop) (f:Partial L (PUnit.{1}⊕V))
    (h:¬live f (.inl PUnit.unit)) (v:Live (right f)) :
    degree (rootAdj A r) f ((deadEquiv f h).symm v)=degree A (right f) v :=
  Fintype.card_congr (neighborDeadEquiv A r f h v)

def rootRow {L V R:Type*} [Zero R] (r:V→Prop) (z:R) (f:Partial L (PUnit.{1}⊕V)) :
    Matrix Unit (Live (right f)) R := fun _ v=>if r v.1 then z else 0

theorem pencil_root_alive {L V R:Type*} [Fintype V] [CommRing R]
    (A:V→V→Prop) (r:V→Prop) (x:ℕ→R) (z:R)
    (f:Partial L (PUnit.{1}⊕V)) (h:live f (.inl PUnit.unit)) (parent:Bool) :
    Matrix.reindex (aliveEquiv f h) (aliveEquiv f h) (pencil (rootAdj A r) rootPred x z f parent)=
      Matrix.fromBlocks (fun _ _=>x (rootDegree r f+(if parent then 1 else 0)))
        (rootRow r z f) (rootRow r z f)ᵀ (pencil A r x z (right f) true) := by
  ext i j
  rw [Matrix.reindex_apply,Matrix.submatrix_apply]
  unfold pencil
  have he:(aliveEquiv f h).symm i=(aliveEquiv f h).symm j ↔ i=j := (aliveEquiv f h).symm.injective.eq_iff
  simp only [he]
  cases i <;> cases j
  · rename_i u v
    cases u; cases v
    rw [if_pos rfl,degree_root_alive]
    cases parent <;> simp [rootPred,aliveEquiv,fromBlocks_apply₁₁]
  · simp [rootAdj,aliveEquiv,rootRow,fromBlocks_apply₁₂]
  · simp [rootAdj,aliveEquiv,rootRow,Matrix.transpose_apply,fromBlocks_apply₂₁]
  · simp only [Sum.inr.injEq,fromBlocks_apply₂₂,degree_child_alive]
    rename_i u v
    by_cases hEq:u=v <;> cases parent <;> simp [hEq,rootPred,rootAdj,aliveEquiv]

theorem pencil_root_dead {L V R:Type*} [Fintype V] [CommRing R]
    (A:V→V→Prop) (r:V→Prop) (x:ℕ→R) (z:R)
    (f:Partial L (PUnit.{1}⊕V)) (h:¬live f (.inl PUnit.unit)) (parent:Bool) :
    Matrix.reindex (deadEquiv f h) (deadEquiv f h) (pencil (rootAdj A r) rootPred x z f parent)=
      pencil A r x z (right f) false := by
  ext i j
  rw [Matrix.reindex_apply,Matrix.submatrix_apply]
  unfold pencil
  have he:(deadEquiv f h).symm i=(deadEquiv f h).symm j ↔ i=j := (deadEquiv f h).symm.injective.eq_iff
  simp only [he,degree_child_dead]
  by_cases hEq:i=j <;> cases parent <;> simp [hEq,rootPred,rootAdj,deadEquiv]

#print axioms root_survives_iff
#print axioms degree_root_alive
#print axioms card_unit_prop
#print axioms degree_child_alive
#print axioms degree_child_dead
#print axioms pencil_root_alive
#print axioms pencil_root_dead

structure RootedGraph (V:Type*) where
  adj : V→V→Prop
  root : V

def RootedGraph.rootPred {V:Type*} (g:RootedGraph V) (v:V) : Prop := v=g.root

def forestAdj {V:ℕ→Type*} (g:∀i,RootedGraph (V i)) : ∀n,vertexUnion V n→vertexUnion V n→Prop
  | 0,_,_=>False
  | n+1,u,v=>sumAdj (forestAdj g n) (g n).adj u v

def forestRoots {V:ℕ→Type*} (g:∀i,RootedGraph (V i)) : ∀n,vertexUnion V n→Prop
  | 0,_=>False
  | n+1,v=>sumRoot (forestRoots g n) (g n).rootPred v

def forestRooted {V:ℕ→Type*} (g:∀i,RootedGraph (V i)) (n:ℕ) : RootedGraph (PUnit.{1}⊕vertexUnion V n) :=
  ⟨rootAdj (forestAdj g n) (forestRoots g n),.inl PUnit.unit⟩

theorem forestRooted_rootPred {V:ℕ→Type*} (g:∀i,RootedGraph (V i)) (n:ℕ) :
    (forestRooted g n).rootPred = rootPred := by
  funext v
  apply propext
  cases v with
  | inl u=>cases u; simp [RootedGraph.rootPred,forestRooted,rootPred]
  | inr v=>simp [RootedGraph.rootPred,forestRooted,rootPred]

def rootSubsetSumEquiv {L V W:Type*} (r:V→Prop) (s:W→Prop) (f:Partial L (V⊕W)) :
    {v:Live f // sumRoot r s v.1} ≃
      ({v:Live (left f) // r v.1}⊕{v:Live (right f) // s v.1}) where
  toFun v:=by
    rcases v with ⟨⟨v,hv⟩,hr⟩
    cases v with
    | inl x=>exact .inl ⟨⟨x,(live_left f x).1 hv⟩,hr⟩
    | inr y=>exact .inr ⟨⟨y,(live_right f y).1 hv⟩,hr⟩
  invFun v:=match v with
    | .inl x=>⟨(liveSumEquiv f).symm (.inl x.1),x.2⟩
    | .inr y=>⟨(liveSumEquiv f).symm (.inr y.1),y.2⟩
  left_inv v:=by rcases v with ⟨⟨v,hv⟩,hr⟩; cases v <;> rfl
  right_inv v:=by cases v <;> rfl

def rootCount {L V:Type*} [Fintype V] (r:V→Prop) (f:Partial L V) : ℕ :=
  Fintype.card {v:Live f // r v.1}

theorem rootCount_sum {L V W:Type*} [Fintype V] [Fintype W]
    (r:V→Prop) (s:W→Prop) (f:Partial L (V⊕W)) :
    rootCount (sumRoot r s) f=rootCount r (left f)+rootCount s (right f) := by
  unfold rootCount
  rw [Fintype.card_congr (rootSubsetSumEquiv r s f),Fintype.card_sum]

theorem rootCount_single {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    rootCount g.rootPred f=if live f g.root then 1 else 0 := by
  unfold rootCount
  by_cases h:live f g.root
  · rw [if_pos h]
    let e:{v:Live f // g.rootPred v.1}≃Unit :=
      {toFun:=fun _=>(),invFun:=fun _=>⟨⟨g.root,h⟩,rfl⟩,
       left_inv:=fun v=>by apply Subtype.ext; apply Subtype.ext; exact v.2.symm,
       right_inv:=fun _=>rfl}
    rw [Fintype.card_congr e,Fintype.card_unit]
  · rw [if_neg h]
    letI : IsEmpty {v:Live f // g.rootPred v.1} :=
      ⟨fun v=>h (v.2 ▸ v.1.2)⟩
    exact Fintype.card_eq_zero

theorem forestRootCount_step {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (n:ℕ) (f:Partial L (vertexUnion V (n+1))) :
    rootCount (forestRoots g (n+1)) f=
      rootCount (forestRoots g n) (left f)+(if live (right f) (g n).root then 1 else 0) := by
  change rootCount (sumRoot (forestRoots g n) (g n).rootPred) f=_
  rw [rootCount_sum,rootCount_single]

theorem forestPencil_step {L R:Type*} [CommRing R] {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (x:ℕ→R) (z:R) (n:ℕ) (f:Partial L (vertexUnion V (n+1))) (p:Bool) :
    Matrix.reindex (liveSumEquiv f) (liveSumEquiv f) (pencil (forestAdj g (n+1)) (forestRoots g (n+1)) x z f p)=
      Matrix.fromBlocks (pencil (forestAdj g n) (forestRoots g n) x z (left f) p) 0 0
        (pencil (g n).adj (g n).rootPred x z (right f) p) :=
  by
    exact pencil_sum (forestAdj g n) (g n).adj (forestRoots g n) (g n).rootPred x z f p

#print axioms forestRooted_rootPred
#print axioms rootCount_sum
#print axioms rootCount_single
#print axioms forestRootCount_step
#print axioms forestPencil_step

end
end TreeGraphBridge
