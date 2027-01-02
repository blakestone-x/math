import BranchProfile
import Mathlib.Logic.Equiv.Sum

namespace TreeGraphBridge
open TreeProfile Matrix
noncomputable section

def forestAppendEquiv {K:Type*} : (cs ds:List (Child K))→
    ForestIndex (cs++ds) ≃ ForestIndex cs ⊕ ForestIndex ds
  | [],ds=>
    {toFun:=Sum.inr,
     invFun:=fun w=>match w with | .inl v=>PEmpty.elim v | .inr v=>v,
     left_inv:=fun _=>rfl,
     right_inv:=fun w=>by cases w with | inl v=>exact PEmpty.elim v | inr v=>rfl}
  | c::cs,ds=>
    (Equiv.sumCongr (Equiv.refl (Fin c.n)) (forestAppendEquiv cs ds)).trans
      (Equiv.sumAssoc (Fin c.n) (ForestIndex cs) (ForestIndex ds)).symm

theorem forestMatrix_append_reindex {K:Type*} [Zero K] (cs ds:List (Child K)) :
    Matrix.reindex (forestAppendEquiv cs ds) (forestAppendEquiv cs ds) (forestMatrix (cs++ds)) =
      Matrix.fromBlocks (forestMatrix cs) 0 0 (forestMatrix ds) := by
  induction cs with
  | nil=>
    ext i j
    cases i with
    | inl v=>exact PEmpty.elim v
    | inr i=>
      cases j with
      | inl v=>exact PEmpty.elim v
      | inr j=>rfl
  | cons c cs ih=>
    ext i j
    rw [Matrix.reindex_apply,Matrix.submatrix_apply]
    cases i with
    | inl i=>
      cases i with
      | inl i=>
        cases j with
        | inl j=>cases j <;> rfl
        | inr j=>rfl
      | inr i=>
        cases j with
        | inl j=>
          cases j with
          | inl j=>rfl
          | inr j=>
            exact congrArg (fun M:Matrix (ForestIndex cs⊕ForestIndex ds) (ForestIndex cs⊕ForestIndex ds) K=>
              M (.inl i) (.inl j)) ih
        | inr j=>
          exact congrArg (fun M:Matrix (ForestIndex cs⊕ForestIndex ds) (ForestIndex cs⊕ForestIndex ds) K=>
            M (.inl i) (.inr j)) ih
    | inr i=>
      cases j with
      | inl j=>
        cases j with
        | inl j=>rfl
        | inr j=>
          exact congrArg (fun M:Matrix (ForestIndex cs⊕ForestIndex ds) (ForestIndex cs⊕ForestIndex ds) K=>
            M (.inr i) (.inl j)) ih
      | inr j=>
        exact congrArg (fun M:Matrix (ForestIndex cs⊕ForestIndex ds) (ForestIndex cs⊕ForestIndex ds) K=>
          M (.inr i) (.inr j)) ih

theorem forestRow_append_reindex {K:Type*} [Zero K] (cs ds:List (Child K)) :
    (fun i j=>forestRow (cs++ds) i ((forestAppendEquiv cs ds).symm j)) =
      concatRow (forestRow cs) (forestRow ds) := by
  induction cs with
  | nil=>
    funext i j
    cases j with
    | inl v=>exact PEmpty.elim v
    | inr j=>rfl
  | cons c cs ih=>
    funext i j
    cases j with
    | inl j=>
      cases j with
      | inl j=>rfl
      | inr j=>exact congrFun (congrFun ih i) (.inl j)
    | inr j=>exact congrFun (congrFun ih i) (.inr j)

#print axioms forestMatrix_append_reindex
#print axioms forestRow_append_reindex

def forestSingleEquiv {K:Type*} (c:Child K) : ForestIndex [c] ≃ Fin c.n where
  toFun v:=match v with | .inl i=>i | .inr x=>PEmpty.elim x
  invFun i:=.inl i
  left_inv v:=by cases v with | inl i=>rfl | inr x=>exact PEmpty.elim x
  right_inv _:=rfl

def appendChildEquiv {K U V:Type*} (cs:List (Child K)) (c:Child K)
    (e:ForestIndex cs≃U) (f:Fin c.n≃V) : ForestIndex (cs++[c])≃U⊕V :=
  (forestAppendEquiv cs [c]).trans (Equiv.sumCongr e ((forestSingleEquiv c).trans f))

theorem forestMatrix_append_child {K U V:Type*} [Zero K] (cs:List (Child K)) (c:Child K)
    (e:ForestIndex cs≃U) (f:Fin c.n≃V) :
    Matrix.reindex (appendChildEquiv cs c e f) (appendChildEquiv cs c e f) (forestMatrix (cs++[c]))=
      Matrix.fromBlocks (Matrix.reindex e e (forestMatrix cs)) 0 0 (Matrix.reindex f f c.mat) := by
  have h:=forestMatrix_append_reindex cs [c]
  ext i j
  cases i <;> cases j
  · rename_i u v
    exact congrArg (fun M:Matrix (ForestIndex cs⊕ForestIndex [c]) (ForestIndex cs⊕ForestIndex [c]) K=>
      M (.inl (e.symm u)) (.inl (e.symm v))) h
  · rename_i u v
    exact congrArg (fun M:Matrix (ForestIndex cs⊕ForestIndex [c]) (ForestIndex cs⊕ForestIndex [c]) K=>
      M (.inl (e.symm u)) (.inr (.inl (f.symm v)))) h
  · rename_i u v
    exact congrArg (fun M:Matrix (ForestIndex cs⊕ForestIndex [c]) (ForestIndex cs⊕ForestIndex [c]) K=>
      M (.inr (.inl (f.symm u))) (.inl (e.symm v))) h
  · rename_i u v
    exact congrArg (fun M:Matrix (ForestIndex cs⊕ForestIndex [c]) (ForestIndex cs⊕ForestIndex [c]) K=>
      M (.inr (.inl (f.symm u))) (.inr (.inl (f.symm v)))) h

theorem forestRow_append_child {K U V:Type*} [Zero K] (cs:List (Child K)) (c:Child K)
    (e:ForestIndex cs≃U) (f:Fin c.n≃V) (i:Unit) (j:U⊕V) :
    forestRow (cs++[c]) i ((appendChildEquiv cs c e f).symm j)=
      match j with | .inl u=>forestRow cs i (e.symm u) | .inr v=>c.row i (f.symm v) := by
  have h:=forestRow_append_reindex cs [c]
  cases j with
  | inl u=>exact congrFun (congrFun h i) (.inl (e.symm u))
  | inr v=>exact congrFun (congrFun h i) (.inr (.inl (f.symm v)))

#print axioms forestMatrix_append_child
#print axioms forestRow_append_child

end
end TreeGraphBridge
