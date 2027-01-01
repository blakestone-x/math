import Composition
namespace ChanPakGap
open scoped BigOperators
variable {α:Type*} [Fintype α] [DecidableEq α] [Nonempty α]

omit [Nonempty α] in
theorem composition_sum (k:ℕ) (D:Multiset α→Prop) [DecidablePred D] (f:ℕ→ℚ):
    (∑v:Sym (Option α) k,if D (off v.val) then f ((off v.val).card) else 0)=
      ∑m:Fin (k+1),(acceptedCount D m.val:ℚ)*f m.val := by
  classical
  let e:=separate (α:=α) k
  let F:Sym (Option α) k→ℚ:=fun v=>if D (off v.val) then f ((off v.val).card) else 0
  change (∑v,F v)=_
  rw [←Equiv.sum_comp e.symm,Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro m _
  unfold F
  have H (u:Sym α m.val):off (e.symm ⟨m,u⟩).val=u.val:=separate_off k m u
  simp_rw [H,show ∀u:Sym α m.val,u.val.card=m.val from fun u=>u.property]
  unfold acceptedCount
  rw [Nat.cast_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro u _
  by_cases h:D u.val <;> simp_all

theorem layer_weight_prob (k:ℕ) (D:Multiset α→Prop) [DecidablePred D] (f:ℕ→ℚ):
    (∑v:Sym (Option α) k,if D (off v.val) then f ((off v.val).card) else 0)=
      ∑m:Fin (k+1),(layerCard (α:=α) m.val:ℚ)*f m.val*layerProb D m.val := by
  rw [composition_sum]
  apply Finset.sum_congr rfl
  intro m _
  have H:(layerCard (α:=α) m.val:ℚ)≠0:=by exact_mod_cast (layerCard_pos (α:=α) m.val).ne'
  unfold layerProb
  field_simp

theorem composition_antitone_reweight (k:ℕ) (D:Multiset α→Prop) [DecidablePred D]
    (hD:∀u v:Multiset α,u≤v→D v→D u) (f:ℕ→ℚ) (hf:Monotone f):
    (Fintype.card (Sym (Option α) k):ℚ)*
      (∑v:Sym (Option α) k,if D (off v.val) then f ((off v.val).card) else 0) ≤
      (∑v:Sym (Option α) k,f ((off v.val).card))*
      (∑v:Sym (Option α) k,if D (off v.val) then (1:ℚ) else 0) := by
  let w:Fin (k+1)→ℚ:=fun m=>layerCard (α:=α) m.val
  let p:Fin (k+1)→ℚ:=fun m=>layerProb D m.val
  let g:Fin (k+1)→ℚ:=fun m=>f m.val
  have H:=weighted_antitone_reweight w p g (fun i=>by dsimp [w]; positivity)
    (fun i j hij=>layerProb_antitone D hD hij) (fun i j hij=>hf hij)
  have Hcard:(Fintype.card (Sym (Option α) k):ℚ)=∑m:Fin (k+1),w m:=by
    rw [Fintype.card_congr (separate (α:=α) k),Fintype.card_sigma,Nat.cast_sum]
    rfl
  have Hf:(∑v:Sym (Option α) k,f ((off v.val).card))=∑m:Fin (k+1),w m*g m:=by
    have H0:=composition_sum k (fun _:Multiset α=>True) f
    simp [acceptedCount] at H0
    exact H0
  have Hp:(∑v:Sym (Option α) k,if D (off v.val) then (1:ℚ) else 0)=∑m:Fin (k+1),w m*p m:=by
    simpa [w,p] using layer_weight_prob k D (fun _=>1)
  rw [Hcard,Hf,Hp,layer_weight_prob]
  exact H

theorem composition_strict_mean (k:ℕ) (D:Multiset α→Prop) [DecidablePred D]
    (hD:∀u v:Multiset α,u≤v→D v→D u)
    (h0:D 0) (hk:layerProb D k<1) (hkpos:0<k):
    (Fintype.card (Sym (Option α) k):ℚ)*
      (∑v:Sym (Option α) k,if D (off v.val) then ((off v.val).card:ℚ) else 0) <
      (∑v:Sym (Option α) k,((off v.val).card:ℚ))*
      (∑v:Sym (Option α) k,if D (off v.val) then (1:ℚ) else 0) := by
  let w:Fin (k+1)→ℚ:=fun m=>layerCard (α:=α) m.val
  let p:Fin (k+1)→ℚ:=fun m=>layerProb D m.val
  let g:Fin (k+1)→ℚ:=fun m=>m.val
  have H:=strict_reweight w p g (fun i=>by dsimp [w]; positivity)
    (fun i j hij=>layerProb_antitone D hD hij) (fun i j hij=>by dsimp [g]; exact_mod_cast (show i.val≤j.val from hij))
    0 (Fin.last k) (by dsimp [w]; exact_mod_cast layerCard_pos (α:=α) 0)
    (by dsimp [w]; exact_mod_cast layerCard_pos (α:=α) k)
    (by dsimp [g]; exact_mod_cast hkpos)
    (by dsimp [p]; rw [layerProb_zero D h0]; exact hk)
  have Hcard:(Fintype.card (Sym (Option α) k):ℚ)=∑m:Fin (k+1),w m:=by
    rw [Fintype.card_congr (separate (α:=α) k),Fintype.card_sigma,Nat.cast_sum]; rfl
  have Hf:(∑v:Sym (Option α) k,((off v.val).card:ℚ))=∑m:Fin (k+1),w m*g m:=by
    have H0:=composition_sum k (fun _:Multiset α=>True) (fun m=>(m:ℚ))
    simp [acceptedCount] at H0
    exact H0
  have Hp:(∑v:Sym (Option α) k,if D (off v.val) then (1:ℚ) else 0)=∑m:Fin (k+1),w m*p m:=by
    simpa [w,p] using layer_weight_prob k D (fun _=>1)
  rw [Hcard,Hf,Hp,layer_weight_prob k D (fun m=>(m:ℚ))]
  exact H
end ChanPakGap
#print axioms ChanPakGap.composition_sum
#print axioms ChanPakGap.layer_weight_prob
#print axioms ChanPakGap.composition_antitone_reweight
#print axioms ChanPakGap.composition_strict_mean
