import Reznick
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Sigma
open scoped BigOperators
noncomputable section
namespace Reznick

def normQ (q:Fin 4→ℤ) (i:Fin 4):ℤ:=q i-q 0

theorem normQ_inj {q r:Fin 4→ℤ} (hq:∀i,0≤q i) (hr:∀i,0≤r i)
    (hq0:∃i,q i=0) (hr0:∃i,r i=0) (he:normQ q=normQ r):q=r:=by
  obtain ⟨i,hi⟩:=hq0
  obtain ⟨j,hj⟩:=hr0
  have hei:=congrFun he i
  have hej:=congrFun he j
  unfold normQ at hei hej
  have h0:q 0=r 0:=by linarith only [hi,hj,hei,hej,hq j,hr i]
  funext k
  have hk:=congrFun he k
  unfold normQ at hk
  linarith

theorem range_of_pairwise_bound (z:Fin 4→ℤ) (hz:z 0=0) (K:ℤ)
    (h:∀i j,z i-z j≤K):
    rangeEval (z 1) (z 2) (z 3)≤K:=by
  have hm:∃i,z i=maxEval (z 1) (z 2) (z 3):=by
    rcases maxEval_choice (z 1) (z 2) (z 3) with he|he|he|he
    · exact ⟨0,by rw [hz,he]⟩
    · exact ⟨1,he.symm⟩
    · exact ⟨2,he.symm⟩
    · exact ⟨3,he.symm⟩
  have hn:∃i,z i=minEval (z 1) (z 2) (z 3):=by
    rcases minEval_choice (z 1) (z 2) (z 3) with he|he|he|he
    · exact ⟨0,by rw [hz,he]⟩
    · exact ⟨1,he.symm⟩
    · exact ⟨2,he.symm⟩
    · exact ⟨3,he.symm⟩
  obtain ⟨i,hi⟩:=hm
  obtain ⟨j,hj⟩:=hn
  simpa only [hi,hj,rangeEval] using h i j

/-- Actual finite congruence-lattice pigeonhole using an arbitrary canonical
    finite anticode in the range norm. -/
theorem anticode_width {D:Type*} [Fintype D] (q:D→Fin 4→ℤ)
    (hqinj:Function.Injective q) (hqnon:∀x i,0≤q x i) (hqzero:∀x,∃i,q x i=0)
    (K:ℤ) (hdiam:∀ x y:D,∀i j:Fin 4,(q x i-q x j)-(q y i-q y j)≤K)
    (N:ℕ) (hN:0<N) (a b:ℤ) (hcard:N<Fintype.card D):
    ∃r s v:ℤ,Nonzero r s v ∧ widthIn (N:ℤ) a b r s v≤K:=by
  classical
  letI:NeZero N:=⟨by omega⟩
  let f:D→ℤ:=fun x=>normQ (q x) 3-a*normQ (q x) 1-b*normQ (q x) 2
  have hn:¬Function.Injective (fun x:D=>(f x:ZMod N)):=by
    intro hi
    have hh:=Fintype.card_le_of_injective _ hi
    rw [ZMod.card] at hh
    omega
  change ¬∀x y:D, (f x:ZMod N)=(f y:ZMod N)→x=y at hn
  push Not at hn
  obtain ⟨x,y,he,hne⟩:=hn
  let z:Fin 4→ℤ:=fun i=>normQ (q y) i-normQ (q x) i
  have hz:z 0=0:=by simp [z,normQ]
  have hB:∀ i j,z i-z j≤K:=by
    intro i j
    have hh:=hdiam y x i j
    unfold z normQ
    omega
  have hd:(N:ℤ)∣f y-f x:=(ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).1 he
  obtain ⟨v,hv⟩:=hd
  have hrel:z 3=a*z 1+b*z 2+(N:ℤ)*v:=by
    dsimp [f,z] at hv ⊢
    linarith only [hv]
  refine ⟨z 1,z 2,v,?_,?_⟩
  · unfold Nonzero
    by_contra hh
    push Not at hh
    have hz3:z 3=0:=by rw [hrel,hh.1,hh.2.1,hh.2.2]; ring
    have hnorm:normQ (q y)=normQ (q x):=by
      funext i
      have hzi:z i=0:=by fin_cases i <;> first | exact hz | exact hh.1 | exact hh.2.1 | exact hz3
      exact sub_eq_zero.1 hzi
    exact hne ((hqinj (normQ_inj (hqnon y) (hqnon x) (hqzero y) (hqzero x) hnorm)).symm)
  · unfold widthIn
    rw [←hrel]
    exact range_of_pairwise_bound z hz K hB

abbrev EvenCode (m:ℕ):= {q:Fin 4→Fin (m+1) // ∃ i,q i=0}

def evenQ (m:ℕ) (q:EvenCode m) (i:Fin 4):ℤ:=(q.val i).val

theorem evenQ_injective (m:ℕ):Function.Injective (evenQ m):=by
  intro x y he
  apply Subtype.ext
  funext i
  apply Fin.ext
  have hh:=congrFun he i
  unfold evenQ at hh
  exact_mod_cast hh

theorem evenQ_nonneg (m:ℕ) (q:EvenCode m) (i:Fin 4):0≤evenQ m q i:=by unfold evenQ; positivity
theorem evenQ_le (m:ℕ) (q:EvenCode m) (i:Fin 4):evenQ m q i≤m:=by
  unfold evenQ
  exact_mod_cast Nat.le_of_lt_succ (q.val i).isLt
theorem evenQ_zero (m:ℕ) (q:EvenCode m):∃i,evenQ m q i=0:=by
  obtain ⟨i,hi⟩:=q.prop
  exact ⟨i,by simp [evenQ,hi]⟩
theorem evenQ_diameter (m:ℕ) (x y:EvenCode m) (i j:Fin 4):
    (evenQ m x i-evenQ m x j)-(evenQ m y i-evenQ m y j)≤2*(m:ℤ):=by
  have h1:=evenQ_le m x i
  have h2:=evenQ_nonneg m x j
  have h3:=evenQ_nonneg m y i
  have h4:=evenQ_le m y j
  omega

def allPositiveEquiv (m:ℕ):{q:Fin 4→Fin (m+1)// ¬∃i,q i=0}≃(Fin 4→Fin m) where
  toFun q i:=⟨(q.val i).val-1,by
    have h:(q.val i).val≠0:=by
      intro he
      exact q.prop ⟨i,Fin.ext he⟩
    have hi:=(q.val i).isLt
    omega⟩
  invFun f:=⟨fun i=>⟨(f i).val+1,by omega⟩,by
    rintro ⟨i,hi⟩
    have he:=congrArg Fin.val hi
    simp at he⟩
  left_inv q:=by
    apply Subtype.ext
    funext i
    apply Fin.ext
    have h:(q.val i).val≠0:=by
      intro he; exact q.prop ⟨i,Fin.ext he⟩
    change (q.val i).val-1+1=(q.val i).val
    omega
  right_inv f:=by
    funext i
    apply Fin.ext
    change (f i).val+1-1=(f i).val
    omega

theorem evenCode_card (m:ℕ):Fintype.card (EvenCode m)=(m+1)^4-m^4:=by
  classical
  have hb:=Fintype.card_congr (allPositiveEquiv m)
  rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_fin] at hb
  have hc:=Fintype.card_subtype_compl (fun q:Fin 4→Fin (m+1)=>∃i,q i=0)
  rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_fin] at hc
  have hle:Fintype.card (EvenCode m)≤Fintype.card (Fin 4→Fin (m+1)):=
    Fintype.card_le_of_injective Subtype.val Subtype.val_injective
  rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_fin] at hle
  change Fintype.card {q:Fin 4→Fin (m+1)// ¬∃i,q i=0}=(m+1)^4-Fintype.card (EvenCode m) at hc
  omega

theorem even_width_bound (m N:ℕ) (hN:0<N) (a b:ℤ)
    (hcard:N<(m+1)^4-m^4):
    ∃r s v:ℤ,Nonzero r s v ∧ widthIn (N:ℤ) a b r s v≤2*(m:ℤ):=by
  apply anticode_width (evenQ m) (evenQ_injective m) (evenQ_nonneg m) (evenQ_zero m) _ (evenQ_diameter m) N hN a b
  rwa [evenCode_card]

abbrev OddCode (m:ℕ):=Σ i:Fin 4,({j:Fin 4 // j≠i}→Fin (m+1))

/-- Canonical integer representatives obtained by choosing the last zero.
    Coordinates after it are shifted up by one, so every ordered pair has
    diameter 2m+1 rather than 2m+2. -/
def oddQ (m:ℕ) (q:OddCode m) (j:Fin 4):ℤ:=
    if h:j=q.1 then 0 else ((q.2 ⟨j,h⟩).val:ℤ)+(if q.1<j then 1 else 0)

theorem oddQ_at_zero (m:ℕ) (q:OddCode m):oddQ m q q.1=0:=by simp [oddQ]

theorem oddQ_nonneg (m:ℕ) (q:OddCode m) (j:Fin 4):0≤oddQ m q j:=by
  unfold oddQ
  split
  · norm_num
  · split <;> positivity

theorem oddQ_le (m:ℕ) (q:OddCode m) (j:Fin 4):oddQ m q j≤m+1:=by
  unfold oddQ
  split
  · omega
  · rename_i h
    have hh:((q.2 ⟨j,h⟩).val:ℤ)≤m:=by exact_mod_cast Nat.le_of_lt_succ (q.2 ⟨j,h⟩).isLt
    split <;> omega

theorem oddQ_le_before (m:ℕ) (q:OddCode m) (j:Fin 4) (hj:j≤q.1):oddQ m q j≤m:=by
  unfold oddQ
  split
  · omega
  · rename_i h
    rw [if_neg (not_lt_of_ge hj)]
    have hh:((q.2 ⟨j,h⟩).val:ℤ)≤m:=by exact_mod_cast Nat.le_of_lt_succ (q.2 ⟨j,h⟩).isLt
    omega

theorem oddQ_pos_after (m:ℕ) (q:OddCode m) (j:Fin 4) (hj:q.1<j):1≤oddQ m q j:=by
  unfold oddQ
  rw [dif_neg (ne_of_gt hj),if_pos hj]
  omega

theorem oddQ_zero (m:ℕ) (q:OddCode m):∃j,oddQ m q j=0:=⟨q.1,oddQ_at_zero m q⟩

theorem oddQ_injective (m:ℕ):Function.Injective (oddQ m):=by
  intro x y he
  have hi:x.1=y.1:=by
    rcases lt_trichotomy x.1 y.1 with h|h|h
    · have hp:=oddQ_pos_after m x y.1 h
      rw [he,oddQ_at_zero] at hp
      omega
    · exact h
    · have hp:=oddQ_pos_after m y x.1 h
      rw [←he,oddQ_at_zero] at hp
      omega
  obtain ⟨i,f⟩:=x
  obtain ⟨j,g⟩:=y
  change i=j at hi
  subst j
  have hfg:f=g:=by
    funext k
    apply Fin.ext
    have hh:=congrFun he k.val
    change oddQ m ⟨i,f⟩ k.val=oddQ m ⟨i,g⟩ k.val at hh
    change (if h:k.val=i then 0 else ((f ⟨k.val,h⟩).val:ℤ)+(if i<k.val then 1 else 0))=
      (if h:k.val=i then 0 else ((g ⟨k.val,h⟩).val:ℤ)+(if i<k.val then 1 else 0)) at hh
    rw [dif_neg k.prop,dif_neg k.prop] at hh
    have heq:((f k).val:ℤ)=(g k).val:=by linarith only [hh]
    exact_mod_cast heq
  rw [hfg]

theorem oddQ_ordered_diff (m:ℕ) (q:OddCode m) (i j:Fin 4) (h:i<j):
    oddQ m q i-oddQ m q j≤m ∧ oddQ m q j-oddQ m q i≤m+1:=by
  have hn:=oddQ_nonneg m q i
  have hle:=oddQ_le m q j
  refine ⟨?_,by omega⟩
  rcases le_total i q.1 with hi|hi
  · have hb:=oddQ_le_before m q i hi
    have hj:=oddQ_nonneg m q j
    omega
  · by_cases he:i=q.1
    · have hzero:=oddQ_at_zero m q
      rw [he]
      have hj:=oddQ_nonneg m q j
      omega
    · have hgt:q.1<j:=hi.trans_lt h
      have hj:=oddQ_pos_after m q j hgt
      have hb:=oddQ_le m q i
      omega

theorem oddQ_diameter (m:ℕ) (x y:OddCode m) (i j:Fin 4):
    (oddQ m x i-oddQ m x j)-(oddQ m y i-oddQ m y j)≤2*(m:ℤ)+1:=by
  rcases lt_trichotomy i j with h|rfl|h
  · have hx:=oddQ_ordered_diff m x i j h
    have hy:=oddQ_ordered_diff m y i j h
    omega
  · omega
  · have hx:=oddQ_ordered_diff m x j i h
    have hy:=oddQ_ordered_diff m y j i h
    omega

theorem oddCode_card (m:ℕ):Fintype.card (OddCode m)=4*(m+1)^3:=by
  rw [Fintype.card_sigma]
  have hh(i:Fin 4):Fintype.card ({j:Fin 4 // j≠i}→Fin (m+1))=(m+1)^3:=by
    rw [Fintype.card_fun,Fintype.card_fin,
      Fintype.card_subtype_compl (fun j:Fin 4=>j=i),Fintype.card_subtype_eq,Fintype.card_fin]
  simp_rw [hh]
  simp [Fintype.card_fin]

theorem odd_width_bound (m N:ℕ) (hN:0<N) (a b:ℤ)
    (hcard:N<4*(m+1)^3):
    ∃r s v:ℤ,Nonzero r s v ∧ widthIn (N:ℤ) a b r s v≤2*(m:ℤ)+1:=by
  apply anticode_width (oddQ m) (oddQ_injective m) (oddQ_nonneg m) (oddQ_zero m) _ (oddQ_diameter m) N hN a b
  rwa [oddCode_card]

theorem even_count_gt (m:ℕ) (hm:4≤m):72*m<(m+1)^4-m^4:=by
  have h2:16≤m^2:=Nat.pow_le_pow_left hm 2
  have h3:16*m≤m^3:=by
    have hh:=Nat.mul_le_mul_right m h2
    nlinarith only [hh]
  have h4:4*m≤m^2:=by
    have hh:=Nat.mul_le_mul_right m hm
    nlinarith only [hh]
  have hh:m^4+72*m<(m+1)^4:=by nlinarith only [hm,h3,h4]
  omega

theorem odd_count_gt (m:ℕ) (hm:3≤m):36*(2*m+1)<4*(m+1)^3:=by
  have h2:9≤m^2:=Nat.pow_le_pow_left hm 2
  have h3:9*m≤m^3:=by
    have hh:=Nat.mul_le_mul_right m h2
    nlinarith only [hh]
  have h4:3*m≤m^2:=by
    have hh:=Nat.mul_le_mul_right m hm
    nlinarith only [hh]
  nlinarith only [hm,h3,h4]

/-- The source large-k width step, with no appeal to Minkowski's theorem.
    Inputs are only positive determinant and the source volume bound
    N≤36(k+1); no clean-facet or interior-count assumption hidden here. -/
theorem width_bound_of_volume (k N:ℕ) (hk:6≤k) (hN:0<N) (hvol:N≤36*(k+1)) (a b:ℤ):
    ∃r s v:ℤ,Nonzero r s v ∧ widthIn (N:ℤ) a b r s v≤(k:ℤ)+1:=by
  let m:ℕ:=(k+1)/2
  by_cases h:(k+1)%2=0
  · have he:k+1=2*m:=by dsimp [m]; omega
    have hm:4≤m:=by omega
    have hcard:N<(m+1)^4-m^4:=by
      have hh:=even_count_gt m hm
      omega
    obtain ⟨r,s,v,hn,hw⟩:=even_width_bound m N hN a b hcard
    refine ⟨r,s,v,hn,?_⟩
    omega
  · have he:k+1=2*m+1:=by dsimp [m]; omega
    have hm:3≤m:=by omega
    have hcard:N<4*(m+1)^3:=by
      have hh:=odd_count_gt m hm
      omega
    obtain ⟨r,s,v,hn,hw⟩:=odd_width_bound m N hN a b hcard
    refine ⟨r,s,v,hn,?_⟩
    omega

theorem actual_width_bound_of_volume (k N:ℕ) (hk:6≤k) (hN:0<N) (hvol:N≤36*(k+1)) (a b:ℤ):
    ∃w∈latticeWidths (N:ℤ) a b,w≤(k:ℝ)+1:=by
  obtain ⟨r,s,v,hn,hw⟩:=width_bound_of_volume k N hk hN hvol a b
  refine ⟨actual_direction_width (N:ℤ) a b r s v,⟨r,s,v,hn,rfl⟩,?_⟩
  rw [actual_direction_width_eq _ _ _ (by exact_mod_cast hN)]
  exact_mod_cast hw

end Reznick

#print axioms Reznick.normQ_inj
#print axioms Reznick.range_of_pairwise_bound
#print axioms Reznick.anticode_width
#print axioms Reznick.evenQ_injective
#print axioms Reznick.evenQ_nonneg
#print axioms Reznick.evenQ_le
#print axioms Reznick.evenQ_zero
#print axioms Reznick.evenQ_diameter
#print axioms Reznick.evenCode_card
#print axioms Reznick.even_width_bound
#print axioms Reznick.oddQ_at_zero
#print axioms Reznick.oddQ_nonneg
#print axioms Reznick.oddQ_le
#print axioms Reznick.oddQ_le_before
#print axioms Reznick.oddQ_pos_after
#print axioms Reznick.oddQ_zero
#print axioms Reznick.oddQ_injective
#print axioms Reznick.oddQ_ordered_diff
#print axioms Reznick.oddQ_diameter
#print axioms Reznick.oddCode_card
#print axioms Reznick.odd_width_bound
#print axioms Reznick.even_count_gt
#print axioms Reznick.odd_count_gt
#print axioms Reznick.width_bound_of_volume
#print axioms Reznick.actual_width_bound_of_volume
