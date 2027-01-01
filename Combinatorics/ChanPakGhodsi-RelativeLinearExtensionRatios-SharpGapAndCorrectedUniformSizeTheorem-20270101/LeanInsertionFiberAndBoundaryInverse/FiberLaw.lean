import Caps
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakGap ChanPakInsertion

@[implicit_reducible] noncomputable def validOrdersFintype {α:Type*} [Fintype α] (r:α→α→Prop) (n:ℕ):
    Fintype (Orders r n) := inferInstance

noncomputable def fiberCompositionEquiv {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i):
    Orders (fiberRel ell right) (M+k) ≃ {u:Sym (Option (Fin M)) k // caps s ell right (off u.val)} := by
  let e: Gaps M k ≃ Sym (Option (Fin M)) k := (gapsSymEquiv M k).trans (reindex s)
  exact (fiberEquiv ell right).symm.trans (e.subtypeEquiv fun g=>(bounded_iff_caps s ell right hs g))

def fiberGaps {M k:ℕ} (ell right:Fin k→Fin (M+1))
    (q:Orders (fiberRel ell right) (M+k)):Gaps M k :=
  recoverGaps ⟨q.val,fun _ _ h=>q.property _ _ h,fun _ _ hi=>q.property _ _ hi⟩

def J {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (q:Orders (fiberRel ell right) (M+k)):ℕ :=
  markedCount s (fiberGaps ell right q)

theorem J_actual_gap_count {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (q:Orders (fiberRel ell right) (M+k)):
    @Fintype.card {t:Fin (M+k+1) // validGap (DL s) (DU s) q.val t}
      (gapFintype q.val)=1+J s ell right q := by
  have H:shuffleRank (fiberGaps ell right q)=q.val:=shuffle_recover _
  rw [←H,gap_count_exact]
  rfl

theorem J_composition {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i) (q:Orders (fiberRel ell right) (M+k)):
    J s ell right q=central ((fiberCompositionEquiv s ell right hs q).val.val) :=
  markedCount_multiset s (fiberGaps ell right q)

theorem fiber_sum {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i) (f:ℕ→ℚ):
    (∑q:Orders (fiberRel ell right) (M+k), f (J s ell right q))=
      ∑u:Sym (Option (Fin M)) k,if caps s ell right (off u.val) then f (central u.val) else 0 := by
  classical
  let e:=fiberCompositionEquiv s ell right hs
  simp_rw [J_composition s ell right hs]
  change (∑q,f (central (e q).val.val))=_
  rw [Equiv.sum_comp e (fun u : {u:Sym (Option (Fin M)) k // caps s ell right (off u.val)}=>f (central u.val.val))]
  rw [←Finset.sum_subtype (Finset.univ.filter (fun u:Sym (Option (Fin M)) k=>caps s ell right (off u.val))) (by simp) (fun u=>f (central u.val))]
  rw [Finset.sum_ite]
  simp

theorem fiber_count {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i):
    (Fintype.card (Orders (fiberRel ell right) (M+k)):ℚ)=
      ∑u:Sym (Option (Fin M)) k,if caps s ell right (off u.val) then (1:ℚ) else 0 := by
  simpa using fiber_sum s ell right hs (fun _=>1)

theorem fiber_nonempty {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i):Nonempty (Orders (fiberRel ell right) (M+k)) := by
  let g:Gaps M k:=⟨fun _=>s,by intro i j hij; rfl⟩
  exact ⟨⟨shuffleRank g,(fiber_valid_iff _ _ _).2 hs⟩⟩

theorem fiber_stochastic_tail {M k:ℕ} (hM:0<M) (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i) (j:ℕ) (hj:j≤k):
    ((M+k-j).choose (k-j):ℚ)*(Fintype.card (Orders (fiberRel ell right) (M+k)):ℚ) ≤
      ((M+k).choose k:ℚ)*∑q:Orders (fiberRel ell right) (M+k),if j≤J s ell right q then (1:ℚ) else 0 := by
  classical
  letI:Nonempty (Fin M):=⟨⟨0,hM⟩⟩
  have H:=central_tail_domination k j (caps s ell right) (caps_downward _ _ _)
  have Hcard:Fintype.card (Sym (Option (Fin M)) k)=(M+k).choose k:=by
    rw [Sym.card_sym_eq_choose,Fintype.card_option,Fintype.card_fin]
    congr 1
    omega
  have Htail:(∑u:Sym (Option (Fin M)) k,if j≤central u.val then 1 else 0)=(M+k-j).choose (k-j):=by
    rw [central_tail_card k j hj,Fintype.card_fin]
    congr 1
    omega
  have Hsum:=fiber_sum s ell right hs (fun x=>if j≤x then (1:ℚ) else 0)
  have Hsplit(u:Sym (Option (Fin M)) k):
      (if caps s ell right (off u.val) then if j≤central u.val then (1:ℚ) else 0 else 0)=
      if caps s ell right (off u.val) ∧ j≤central u.val then 1 else 0:=by
    split_ifs <;> (simp_all <;> omega)
  simp_rw [Hsplit] at Hsum
  rw [←Hsum,Hcard,←fiber_count s ell right hs] at H
  have HH: (∑u:Sym (Option (Fin M)) k,if j≤central u.val then (1:ℚ) else 0)=(M+k-j).choose (k-j):=by
    exact_mod_cast Htail
  rwa [HH] at H

end ChanPakShuffle
#print axioms ChanPakShuffle.J_actual_gap_count
#print axioms ChanPakShuffle.J_composition
#print axioms ChanPakShuffle.fiber_sum
#print axioms ChanPakShuffle.fiber_count
#print axioms ChanPakShuffle.fiber_nonempty
#print axioms ChanPakShuffle.fiber_stochastic_tail
