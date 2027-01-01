import Actual
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion ChanPakGap

theorem caps_full_iff {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i ≤ s ∧ s ≤ right i):
    (∀u:Sym (Fin M) k,caps s ell right u.val)  ↔ 
    (∀i,ell i=0 ∧ right i=Fin.last M) := by
  classical
  constructor
  · intro H i
    constructor
    · by_contra h
      have Hpos:0 < (ell i).val:=by exact Nat.pos_of_ne_zero (fun he=>h (Fin.ext he))
      let j:Fin M:=⟨0,by have HE:=(ell i).isLt; omega⟩
      have Hs:0 < s.val:=Hpos.trans_le (hs i).1
      have Hj:s.succAbove j=Fin.castSucc j:=Fin.succAbove_of_castSucc_lt _ _ Hs
      let u:Sym (Fin M) k:=⟨Multiset.replicate k j,by simp⟩
      have HC:= (H u i).1
      change ((Multiset.replicate k j).filter (fun j=>s.succAbove j < ell i)).card ≤ i.val at HC
      have HH:s.succAbove j < ell i:=by rw [Hj]; exact Hpos
      rw [Multiset.filter_eq_self.mpr (fun x hx=>by have he:=Multiset.eq_of_mem_replicate hx; simpa [he] using HH),Multiset.card_replicate] at HC
      have HI:=i.isLt
      omega
    · by_contra h
      have Hlt:(right i).val < M:=by have HH:=(right i).isLt; have Hne:(right i).val≠M:=fun he=>h (Fin.ext he); omega
      let j:Fin M:=⟨M-1,by omega⟩
      have Hj:s.val ≤ j.val:=by have H:= (hs i).2; change s.val ≤ (right i).val at H; dsimp [j]; omega
      have Hsucc:s.succAbove j=j.succ:=Fin.succAbove_of_le_castSucc _ _ Hj
      let u:Sym (Fin M) k:=⟨Multiset.replicate k j,by simp⟩
      have HC:=(H u i).2
      change ((Multiset.replicate k j).filter (fun j=>right i < s.succAbove j)).card ≤ k-1-i.val at HC
      have HH:right i < s.succAbove j:=by rw [Hsucc]; change (right i).val < M-1+1; omega
      rw [Multiset.filter_eq_self.mpr (fun x hx=>by have he:=Multiset.eq_of_mem_replicate hx; simpa [he] using HH),Multiset.card_replicate] at HC
      have HI:=i.isLt
      omega
  · intro H u i
    rw [(H i).1,(H i).2]
    have H0:(u.val.filter (fun j=>Fin.last M < s.succAbove j))=0 :=
      Multiset.filter_eq_nil.mpr (fun x _=>not_lt_of_ge (Fin.le_last _))
    rw [H0]
    simp [Fin.not_lt_zero]

theorem layerProb_lt_one_of_forbidden {α:Type*} [Fintype α] [DecidableEq α] [Nonempty α]
    (D:Multiset α→Prop) [DecidablePred D] (k:ℕ)
    (h:∃u:Sym α k,¬D u.val):
    layerProb D k < 1 := by
  obtain ⟨u,hu⟩:=h
  classical
  have H:acceptedCount D k < layerCard (α:=α) k := by
    unfold acceptedCount layerCard
    rw [←Finset.card_univ,Finset.card_eq_sum_ones]
    apply Finset.sum_lt_sum (fun v _=>by split_ifs <;> omega)
    refine ⟨u,Finset.mem_univ _,?_⟩
    split_ifs with h
    · exact False.elim (hu h)
    · decide
  unfold layerProb
  apply (div_lt_one (by exact_mod_cast layerCard_pos (α:=α) k)).2
  exact_mod_cast H

theorem fiber_mean_strict {M k:ℕ} (hM:0 < M) (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i ≤ s ∧ s ≤ right i) (h:∃i,ell i≠0∨right i≠Fin.last M):
    k*Fintype.card (Orders (fiberRel ell right) (M+k)) < 
      (M+1)*∑q:Orders (fiberRel ell right) (M+k),J s ell right q := by
  classical
  letI:Nonempty (Fin M):=⟨⟨0,hM⟩⟩
  have hk:0 < k:=by obtain ⟨i,_⟩:=h; have H:=i.isLt; omega
  have hforbid:∃v:Sym (Fin M) k,¬caps s ell right v.val := by
    by_contra hn
    push Not at hn
    obtain ⟨i,hi⟩:=h
    have H:=((caps_full_iff s ell right hs).1 hn) i
    exact hi.elim (fun hh=>hh H.1) (fun hh=>hh H.2)
  have Hp:=layerProb_lt_one_of_forbidden (caps s ell right) k hforbid
  have H:=composition_strict_mean k (caps s ell right) (caps_downward _ _ _) (caps_empty _ _ _) Hp hk
  let N:ℚ:=Fintype.card (Sym (Option (Fin M)) k)
  let A:ℚ:=Fintype.card (Orders (fiberRel ell right) (M+k))
  let B:ℚ:=∑q:Orders (fiberRel ell right) (M+k),(J s ell right q:ℚ)
  let S:ℚ:=∑u:Sym (Option (Fin M)) k,(central u.val:ℚ)
  have Hc:(M+1:ℚ)*S=k*N:=by
    have HE:=central_mean_exact (α:=Fin M) k
    rw [Fintype.card_fin] at HE
    dsimp [S,N]
    exact_mod_cast HE
  have Hrel (u:Sym (Option (Fin M)) k):((off u.val).card:ℚ)=(k:ℚ)-(central u.val:ℚ):=by
    have H0:=off_card u.val
    rw [u.property] at H0
    have HC:((off u.val).card:ℚ)+(central u.val:ℚ)=k:=by exact_mod_cast H0
    linarith
  have HA: A = ∑u:Sym (Option (Fin M)) k,if caps s ell right (off u.val) then (1:ℚ) else 0 :=
    fiber_count s ell right hs
  have HB:B = ∑u:Sym (Option (Fin M)) k,if caps s ell right (off u.val) then (central u.val:ℚ) else 0 :=
    fiber_sum s ell right hs _
  have Hsplit (u:Sym (Option (Fin M)) k):
      (if caps s ell right (off u.val) then ((off u.val).card:ℚ) else 0)=
      (k:ℚ)*(if caps s ell right (off u.val) then 1 else 0)-
        (if caps s ell right (off u.val) then (central u.val:ℚ) else 0):=by
    split_ifs <;> simp_all
  simp_rw [Hsplit,Finset.sum_sub_distrib,←Finset.mul_sum,←HA,←HB] at H
  simp_rw [Hrel,Finset.sum_sub_distrib,Finset.sum_const] at H
  change N*(k*A-B) < (N*k-S)*A at H
  have Hineq:S*A < N*B:=by nlinarith
  have HN:0 < N:=by dsimp [N]; exact_mod_cast layerCard_pos (α:=Option (Fin M)) k
  have Hfin:(k:ℚ)*A < (M+1:ℚ)*B:=by
    apply lt_of_mul_lt_mul_left (a:=N) _ HN.le
    calc
      N*((k:ℚ)*A) = ((M+1:ℚ)*S)*A:=by rw [Hc]; ring
      _  <  (M+1:ℚ)*(N*B):=by rw [mul_assoc]; exact mul_lt_mul_of_pos_left Hineq (by positivity)
      _ = N*((M+1:ℚ)*B):=by ring
  dsimp [A,B] at Hfin
  exact_mod_cast Hfin

end ChanPakShuffle
#print axioms ChanPakShuffle.caps_full_iff
#print axioms ChanPakShuffle.layerProb_lt_one_of_forbidden
#print axioms ChanPakShuffle.fiber_mean_strict
