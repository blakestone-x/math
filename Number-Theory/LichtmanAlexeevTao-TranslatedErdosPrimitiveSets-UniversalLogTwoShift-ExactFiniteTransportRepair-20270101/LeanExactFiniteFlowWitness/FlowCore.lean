import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
namespace PrimitiveFlow
open scoped BigOperators
structure GArc (N:ℕ) where
  src : Fin N
  dst : Fin N
  mass : ℕ
deriving DecidableEq

instance (N:ℕ):BEq (GArc N):=⟨fun a b=>decide (a=b)⟩
instance (N:ℕ):LawfulBEq (GArc N) where
  eq_of_beq h:=of_decide_eq_true h
  rfl:=decide_eq_true rfl

variable {N:ℕ}

def flow (L:List (GArc N)) (n m:Fin N):ℕ:= (L.map fun a=>if a.src=n ∧ a.dst=m then a.mass else 0).sum
def rowTotal (L:List (GArc N)) (n:Fin N):ℕ:= (L.map fun a=>if a.src=n then a.mass else 0).sum
def colTotal (L:List (GArc N)) (m:Fin N):ℕ:= (L.map fun a=>if a.dst=m then a.mass else 0).sum

theorem rowTotal_exact (L:List (GArc N)) (n:Fin N):∑m:Fin N,flow L n m=rowTotal L n:=by
  induction L with
  | nil=>simp [flow,rowTotal]
  | cons a L ih=>
    simp only [flow,rowTotal,List.map_cons,List.sum_cons] at ih ⊢
    rw [Finset.sum_add_distrib,ih]
    congr 1
    by_cases h:a.src=n
    · simp only [h,true_and,Finset.sum_ite_eq,Finset.mem_univ,if_true]
    · simp only [h,false_and,if_false,Finset.sum_const_zero]

theorem colTotal_exact (L:List (GArc N)) (m:Fin N):∑n:Fin N,flow L n m=colTotal L m:=by
  induction L with
  | nil=>simp [flow,colTotal]
  | cons a L ih=>
    simp only [flow,colTotal,List.map_cons,List.sum_cons] at ih ⊢
    rw [Finset.sum_add_distrib,ih]
    congr 1
    by_cases h:a.dst=m
    · simp only [h,and_true,Finset.sum_ite_eq,Finset.mem_univ,if_true]
    · simp only [h,and_false,if_false,Finset.sum_const_zero]

def goodArc (a:GArc N):Prop:=2≤a.dst.val ∧ a.dst.val<a.src.val ∧ a.dst.val∣a.src.val

instance (a:GArc N):Decidable (goodArc a):=by unfold goodArc; infer_instance

theorem flow_support (L:List (GArc N)) (hL:∀a∈L,goodArc a) (n m:Fin N) (h:flow L n m≠0):
    2≤m.val ∧ m.val<n.val ∧ m.val∣n.val:=by
  induction L with
  | nil=>simp [flow] at h
  | cons a L ih=>
    have ha:=hL a (by simp)
    have ht:∀a∈L,goodArc a:=fun a h=>hL a (by simp [h])
    by_cases he:a.src=n ∧ a.dst=m
    · rcases he with ⟨rfl,rfl⟩
      exact ha
    · apply ih ht
      simpa [flow,he] using h

theorem grouped_total {L:Fin N→List (GArc N)} (key:GArc N→Fin N) (v:Fin N):
    ((List.ofFn L).flatten.map (fun a=>if key a=v then a.mass else 0)).sum=
    ∑k:Fin N,((L k).map (fun a=>if key a=v then a.mass else 0)).sum:=by
  rw [List.map_flatten,List.sum_flatten]
  simp only [List.map_ofFn,Function.comp_def,List.sum_ofFn]

theorem singular_group (L:List (GArc N)) (key:GArc N→Fin N) (k v:Fin N) (h:∀a∈L,key a=k):
    (L.map fun a=>if key a=v then a.mass else 0).sum=if k=v then (L.map GArc.mass).sum else 0:=by
  induction L with
  | nil=>simp
  | cons a L ih=>
    have ha:=h a (by simp)
    have hh:∀a∈L,key a=k:=fun a ha=>h a (by simp [ha])
    by_cases he:k=v
    · simp [ha,he,ih hh]
    · simp [ha,he,ih hh]



theorem arrayOfFn_eq (A:Array β) (hA:A.size=N) [Inhabited β]:
    A.toList=List.ofFn (fun n:Fin N=>A[n.val]!) :=by
  apply List.ext_getElem
  · rw [Array.length_toList,List.length_ofFn,hA]
  · intro n h h'
    rw [Array.getElem_toList,List.getElem_ofFn]
    symm
    exact getElem!_pos A n h

theorem zipped_check_at [Inhabited α] [Inhabited β] (X:Array α) (Y:Array β)
    (hx:X.size=N) (hy:Y.size=N) (f:(α×β)×ℕ→Bool)
    (H:((X.toList.zip Y.toList).zipIdx).all f=true) (n:Fin N):
    f ((X[n.val]!,Y[n.val]!),n.val)=true:=by
  have h:n.val<((X.toList.zip Y.toList).zipIdx).length:=by
    rw [List.length_zipIdx,List.length_zip,Array.length_toList,Array.length_toList,hx,hy,min_self]
    exact n.isLt
  have Hn:=List.all_eq_true.mp H _ (List.getElem_mem h)
  rw [List.getElem_zipIdx,List.getElem_zip] at Hn
  simpa only [getElem!_pos X n.val (by rw [hx]; exact n.isLt),getElem!_pos Y n.val (by rw [hy]; exact n.isLt),Array.getElem_toList,Nat.zero_add] using Hn

theorem grouped_row_data (L:Fin N→List (GArc N)) (n:Fin N)
    (h:∀k,∀a∈L k,a.src=k):
    rowTotal ((List.ofFn L).flatten) n=((L n).map GArc.mass).sum:=by
  rw [rowTotal,grouped_total (L:=L) GArc.src n]
  simp_rw [singular_group _ GArc.src _ n (h _)]
  simp

theorem grouped_col_data (L:Fin N→List (GArc N)) (m:Fin N)
    (h:∀k,∀a∈L k,a.dst=k):
    colTotal ((List.ofFn L).flatten) m=((L m).map GArc.mass).sum:=by
  rw [colTotal,grouped_total (L:=L) GArc.dst m]
  simp_rw [singular_group _ GArc.dst _ m (h _)]
  simp

theorem count_filter_eq {β:Type*} [BEq β] [LawfulBEq β] (a:β) (p:β→Bool)
    (hp:p a=true) (L:List β):
    (L.filter p).count a=L.count a:=by
  induction L with
  | nil=>rfl
  | cons b L ih=>
    by_cases h:b=a
    · subst b; simp [hp,ih]
    · by_cases hh:p b
      · simp [hh,ih,h]
      · simp [hh,ih,h]

theorem perm_by_buckets {β γ:Type*} [BEq β] [LawfulBEq β] [DecidableEq γ]
    (key:β→γ)(L M:List β)
    (h:∀b:γ,(L.filter (fun a=>decide (key a=b))).Perm (M.filter (fun a=>decide (key a=b)))):
    L.Perm M:=by
  apply List.perm_iff_count.mpr
  intro a
  have H:=List.perm_iff_count.mp (h (key a)) a
  rw [count_filter_eq a _ (by simp), count_filter_eq a _ (by simp)] at H
  exact H
end PrimitiveFlow
