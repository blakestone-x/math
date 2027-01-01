import Covariance
namespace ChanPakGap
open scoped BigOperators
variable {α:Type*} [Fintype α] [DecidableEq α]

def off (u:Multiset (Option α)):Multiset α := u.filterMap id

def central (u:Multiset (Option α)):ℕ := u.count none

omit [Fintype α] in
theorem off_reconstruct (u:Multiset (Option α)):
    (off u).map some+Multiset.replicate (central u) none=u := by
  induction u using Multiset.induction_on with
  | empty=>simp [off,central]
  | cons j u ih=>
    cases j with
    | none=>
      simp only [off,Multiset.filterMap_cons,id,Option.map_none,Option.getD_none,zero_add,
        central,Multiset.count_cons_self] at *
      rw [Multiset.replicate_succ,Multiset.add_cons]
      simpa using congrArg (Multiset.cons none) ih
    | some j=>
      simp only [off,Multiset.filterMap_cons,id,Option.map_some,Option.getD_some,
        central,Multiset.count_cons] at *
      rw [Multiset.map_add,Multiset.map_singleton,Multiset.singleton_add,Multiset.cons_add]
      exact congrArg (Multiset.cons (some j)) ih

omit [Fintype α] in
theorem off_card (u:Multiset (Option α)): (off u).card+central u=u.card := by
  have H:=congrArg Multiset.card (off_reconstruct u)
  simpa using H

omit [Fintype α] [DecidableEq α] in
theorem off_map_replicate (u:Multiset α) (j:ℕ):
    off (u.map some+Multiset.replicate j none)=u := by
  unfold off
  rw [Multiset.filterMap_add,Multiset.filterMap_map]
  have H:Multiset.filterMap (id∘some) u=u:=by rw [show (id∘some:α→Option α)=some from rfl,show (some:α→Option α)=some∘id from rfl,Multiset.filterMap_eq_map]; simp
  rw [H]
  have H0:Multiset.filterMap (id:Option α→Option α) (Multiset.replicate j none)=0:=by
    induction j with
    | zero=>rfl
    | succ j ih=>rw [Multiset.replicate_succ]; simp [ih]
  rw [H0,add_zero]

omit [Fintype α] in
theorem central_map_replicate (u:Multiset α) (j:ℕ):
    central (u.map some+Multiset.replicate j none)=j := by
  unfold central
  rw [Multiset.count_add,Multiset.count_replicate_self]
  have H:Multiset.count (none:Option α) (u.map some)=0:=by
    apply Multiset.count_eq_zero_of_notMem
    simp
  rw [H,zero_add]

def separate (k:ℕ):Sym (Option α) k ≃ Σ m:Fin (k+1),Sym α m.val where
  toFun u := ⟨⟨(off u.val).card,by
    have H:=off_card u.val
    rw [u.property] at H
    omega⟩, ⟨off u.val,rfl⟩⟩
  invFun z := ⟨z.2.val.map some+Multiset.replicate (k-z.1.val) none,by
    simp; have H:=z.1.isLt; omega⟩
  left_inv u:=by
    apply Sym.coe_injective
    change (off u.val).map some+Multiset.replicate (k-(off u.val).card) none=u.val
    have H:=off_card u.val
    rw [u.property] at H
    rw [show k-(off u.val).card=central u.val by omega,off_reconstruct]
  right_inv z:=by
    obtain ⟨m,u⟩:=z
    have H:off (u.val.map some+Multiset.replicate (k-m.val) none)=u.val:=off_map_replicate _ _
    apply Sigma.ext
    · apply Fin.ext
      exact (congrArg Multiset.card H).trans u.property
    · apply Subtype.heq_iff_coe_eq (fun x=>by change x.card=(off (u.val.map some+Multiset.replicate (k-m.val) none)).card ↔ x.card=m.val; rw [H,u.property]) |>.2
      exact H

omit [Fintype α] in
theorem separate_central (k:ℕ) (m:Fin (k+1)) (u:Sym α m.val):
    central ((separate (α:=α) k).symm ⟨m,u⟩).val=k-m.val := central_map_replicate _ _

omit [Fintype α] in
theorem separate_off (k:ℕ) (m:Fin (k+1)) (u:Sym α m.val):
    off ((separate (α:=α) k).symm ⟨m,u⟩).val=u.val := off_map_replicate _ _

end ChanPakGap
#print axioms ChanPakGap.off_reconstruct
#print axioms ChanPakGap.off_card
#print axioms ChanPakGap.off_map_replicate
#print axioms ChanPakGap.central_map_replicate
#print axioms ChanPakGap.separate_central
#print axioms ChanPakGap.separate_off
