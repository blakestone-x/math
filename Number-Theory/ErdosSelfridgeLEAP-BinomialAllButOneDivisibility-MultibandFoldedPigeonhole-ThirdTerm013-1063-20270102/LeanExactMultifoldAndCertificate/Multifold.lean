import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Push
import Mathlib.Data.Int.DivMod
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Finset.Max
import Mathlib.Order.Interval.Finset.Nat

namespace Multifold
open scoped BigOperators
def box (p m B a : ℤ) : ℤ := B*(m*a % p)/p

theorem box_lt (p m B a : ℤ) (hp:0<p) (hB:0<B) : 0≤box p m B a ∧ box p m B a<B := by
  have h := Int.emod_nonneg (m*a) (ne_of_gt hp)
  have h' := Int.emod_lt_of_pos (m*a) hp
  have hrem := Int.ediv_mul_add_emod (B*(m*a%p)) p
  have hreml := Int.emod_nonneg (B*(m*a%p)) (ne_of_gt hp)
  have hremu := Int.emod_lt_of_pos (B*(m*a%p)) hp
  unfold box
  constructor
  · by_contra hn
    push Not at hn
    have hb : B*(m*a%p)≥0 := mul_nonneg hB.le h
    nlinarith [mul_nonneg hp.le (show 0≤-((B*(m*a%p))/p+1) by omega)]
  · by_contra hn
    push Not at hn
    nlinarith [mul_pos hB (show p-m*a%p>0 by omega),mul_nonneg hp.le (show (B*(m*a%p))/p-B≥0 by omega)]

theorem box_difference (p m B w a b : ℤ) (hp:0<p) (hB:0<B)
    (hpB:p≤B*m*w) (h:box p m B a=box p m B b) :
    -(m*w)<m*a%p-m*b%p ∧ m*a%p-m*b%p<m*w := by
  have ha := Int.ediv_mul_add_emod (B*(m*a%p)) p
  have hb := Int.ediv_mul_add_emod (B*(m*b%p)) p
  have ha0 := Int.emod_nonneg (B*(m*a%p)) (ne_of_gt hp)
  have hb0 := Int.emod_nonneg (B*(m*b%p)) (ne_of_gt hp)
  have ha1 := Int.emod_lt_of_pos (B*(m*a%p)) hp
  have hb1 := Int.emod_lt_of_pos (B*(m*b%p)) hp
  unfold box at h
  have hd : B*(m*a%p-m*b%p) = (B*(m*a%p))%p-(B*(m*b%p))%p := by
    calc
      _ = B*(m*a%p)-B*(m*b%p) := by ring
      _ = _ := by rw [h] at ha; linarith
  constructor
  · by_contra hn
    push Not at hn
    nlinarith [mul_nonneg hB.le (show -(m*w)-(m*a%p-m*b%p)≥0 by omega)]
  · by_contra hn
    push Not at hn
    nlinarith [mul_nonneg hB.le (show (m*a%p-m*b%p)-m*w≥0 by omega)]

theorem same_box_carry (p m B w r s a b : ℤ)
    (hp:0<p) (hm:0<m) (hB:0<B) (hr:0≤r) (_hs:r<s) (hsp:s<p)
    (hpB:p≤B*m*w)
    (hnarrow:m=1 → w≤r+1 ∧ w≤s-r)
    (hwide:2≤m → w=r+1 ∧ m*(p-s+2*r+2)≤p)
    (h:box p m B a=box p m B b) :
    (r+a-b)%p<s := by
  obtain ⟨hlo,hhi⟩ := box_difference p m B w a b hp hB hpB h
  let z := m*a/p-m*b/p
  let j := z%m
  let q := z/m
  let v := a-b-q*p
  have hj0 : 0≤j := Int.emod_nonneg z (ne_of_gt hm)
  have hjm : j<m := Int.emod_lt_of_pos z hm
  have hz : q*m+j=z := Int.ediv_mul_add_emod z m
  have ha := Int.ediv_mul_add_emod (m*a) p
  have hb := Int.ediv_mul_add_emod (m*b) p
  have he : m*v-j*p=m*a%p-m*b%p := by
    dsimp [v]
    calc
      _ = m*a-m*b-(q*m+j)*p := by ring
      _ = _ := by rw [hz]; dsimp [z]; nlinarith
  have hvmod : (r+a-b)%p = (r+v)%p := by
    dsimp [v]
    rw [show r+(a-b-q*p)=r+a-b-q*p by ring,Int.sub_mul_emod_self_right]
  rw [hvmod]
  have hvl : -(m*w)<m*v-j*p := he.symm ▸ hlo
  have hvu : m*v-j*p<m*w := he.symm ▸ hhi
  have hfinal : 0≤r+v ∧ r+v<s := by
    by_cases hj:j=0
    · have hvlo : -w<v := by
        by_contra hn
        push Not at hn
        rw [hj,zero_mul,sub_zero] at hvl
        nlinarith [mul_nonneg hm.le (show -w-v≥0 by omega)]
      have hvhi : v<w := by
        by_contra hn
        push Not at hn
        rw [hj,zero_mul,sub_zero] at hvu
        nlinarith [mul_nonneg hm.le (show v-w≥0 by omega)]
      have hw : w≤r+1 ∧ w≤s-r := by
        by_cases hh:m=1
        · exact hnarrow hh
        · obtain ⟨hw,hf⟩ := hwide (by omega)
          constructor
          · omega
          · have hg : p≥m*(p-s+2*r+2) := hf
            nlinarith [mul_nonneg (show m-1≥0 by omega) (show p-s+2*r+2≥0 by omega)]
      omega
    · have hm2:2≤m := by omega
      obtain ⟨hw,hf⟩ := hwide hm2
      have hlow : m*(p-s+2*r+2)≤j*p := by
        nlinarith [mul_nonneg (show j-1≥0 by omega) hp.le]
      have hhigh : j*p≤m*p-m*(p-s+2*r+2) := by
        nlinarith [mul_nonneg (show m-j-1≥0 by omega) hp.le]
      have hvL : p-s+r+1<v := by
        by_contra hn
        push Not at hn
        rw [hw] at hvl
        nlinarith [mul_nonneg hm.le (show p-s+r+1-v≥0 by omega)]
      have hvU : v<s-r-1 := by
        by_contra hn
        push Not at hn
        rw [hw] at hvu
        nlinarith [mul_nonneg hm.le (show v-(s-r-1)≥0 by omega)]
      omega
  rw [Int.emod_eq_of_lt hfinal.1 (hfinal.2.trans hsp)]
  exact hfinal.2

#print axioms box_lt
#print axioms box_difference
#print axioms same_box_carry


theorem simultaneous_fold {P : Type*} [Fintype P] (G r : ℤ)
    (p m w s : P→ℤ) (B : P→ℕ)
    (hp:∀i,0<p i) (hm:∀i,0<m i) (hB:∀i,0<B i) (hr:0≤r)
    (hs:∀i,r<s i) (hsp:∀i,s i<p i)
    (hpB:∀i,p i≤(B i:ℤ)*m i*w i)
    (hnarrow:∀i,m i=1 → w i≤r+1 ∧ w i≤s i-r)
    (hwide:∀i,2≤m i → w i=r+1 ∧ m i*(p i-s i+2*r+2)≤p i) :
    ∃u : ℕ, 0<u ∧ u≤∏i,B i ∧ ∀i,(r+G*u)%p i<s i := by
  classical
  let N := ∏i,B i
  let f : Fin (N+1) → ∀ i,Fin (B i) := fun t i =>
    ⟨(box (p i) (m i) (B i) (G*t.val)).toNat, by
      have h := box_lt (p i) (m i) (B i) (G*t.val) (hp i) (by exact_mod_cast hB i)
      omega⟩
  have hh : Fintype.card (∀ i,Fin (B i)) < Fintype.card (Fin (N+1)) := by
    simp [Fintype.card_pi,N]
  obtain ⟨a,b,hab,he⟩ := Fintype.exists_ne_map_eq_of_card_lt f hh
  have aux (a b : Fin (N+1)) (he : f a=f b) (hle : b.val<a.val) :
      ∃u : ℕ, 0<u ∧ u≤∏i,B i ∧ ∀i,(r+G*u)%p i<s i := by
    refine ⟨a.val-b.val,by omega,by omega,?_⟩
    intro i
    have hf := congrArg (fun (q : ∀ i,Fin (B i)) => (q i).val) he
    have ha := (box_lt (p i) (m i) (B i) (G*a.val) (hp i) (by exact_mod_cast hB i)).1
    have hb := (box_lt (p i) (m i) (B i) (G*b.val) (hp i) (by exact_mod_cast hB i)).1
    change (box (p i) (m i) (B i) (G*a.val)).toNat = (box (p i) (m i) (B i) (G*b.val)).toNat at hf
    have he' : box (p i) (m i) (B i) (G*a.val) = box (p i) (m i) (B i) (G*b.val) := by omega
    have hc := same_box_carry (p i) (m i) (B i) (w i) r (s i) (G*a.val) (G*b.val)
      (hp i) (hm i) (by exact_mod_cast hB i) hr (hs i) (hsp i) (hpB i) (hnarrow i) (hwide i) he'
    rw [Nat.cast_sub hle.le, mul_sub, ←add_sub_assoc]
    exact hc
  
  by_cases hle:b.val<a.val
  · exact aux a b he hle
  · apply aux b a he.symm
    have hn : a.val≠b.val := fun h=>hab (Fin.ext h)
    omega

#print axioms simultaneous_fold


def admissible (p r s : ℤ) (M : ℕ) : Finset ℕ :=
  (Finset.Icc 1 M).filter (fun m => m=1 ∨ (m:ℤ)*(p-s+2*r+2)≤p)

theorem admissible_one (p r s : ℤ) (M : ℕ) (hM:1≤M) : 1∈admissible p r s M := by
  simp [admissible,hM]

def foldCount (p r s : ℤ) (M : ℕ) (hM:1≤M) : ℕ :=
  if s≤2*r then 1 else (admissible p r s M).max' ⟨1,admissible_one p r s M hM⟩

def foldWidth (r s : ℤ) : ℤ := if s≤2*r then s-r else r+1

theorem foldCount_bounds (p r s : ℤ) (M : ℕ) (hM:1≤M) :
    1≤foldCount p r s M hM ∧ foldCount p r s M hM≤M := by
  unfold foldCount
  split
  · exact ⟨le_rfl,hM⟩
  · have h := Finset.max'_mem (admissible p r s M) ⟨1,admissible_one p r s M hM⟩
    exact Finset.mem_Icc.mp (Finset.mem_filter.mp h).1

theorem foldWidth_pos (r s : ℤ) (hr:0≤r) (hs:r<s) : 0<foldWidth r s := by
  unfold foldWidth
  split <;> omega

theorem fold_narrow (r s : ℤ) :
    foldWidth r s≤r+1 ∧ foldWidth r s≤s-r := by
  unfold foldWidth
  split <;> omega

theorem fold_wide (p r s : ℤ) (M : ℕ) (hM:1≤M)
    (hm:2≤foldCount p r s M hM) :
    foldWidth r s=r+1 ∧ (foldCount p r s M hM:ℤ)*(p-s+2*r+2)≤p := by
  unfold foldCount at hm ⊢
  unfold foldWidth
  split at hm
  · omega
  · rename_i hn
    rw [if_neg hn,if_neg hn]
    have hh := Finset.max'_mem (admissible p r s M) ⟨1,admissible_one p r s M hM⟩
    obtain h|h := (Finset.mem_filter.mp hh).2
    · omega
    · exact ⟨rfl,h⟩

def ceilingBoxes (p m w : ℤ) : ℕ := (-((-p)/(m*w))).toNat

theorem ceilingBoxes_ge (p m w : ℤ) (hp:0<p) (hm:0<m) (hw:0<w) :
    0<ceilingBoxes p m w ∧ p≤(ceilingBoxes p m w:ℤ)*m*w := by
  have h := Int.ediv_mul_add_emod (-p) (m*w)
  have h0 := Int.emod_nonneg (-p) (ne_of_gt (mul_pos hm hw))
  have hq : (-p)/(m*w)<0 := by
    by_contra hn
    push Not at hn
    nlinarith [mul_nonneg hn (mul_nonneg hm.le hw.le)]
  unfold ceilingBoxes
  have hc : (↑(((-((-p)/(m*w))).toNat)):ℤ)= -((-p)/(m*w)) := Int.toNat_of_nonneg (by omega)
  constructor
  · omega
  · rw [hc]
    nlinarith

theorem simultaneous_exact_boxes {P : Type*} [Fintype P] (G r : ℤ) (p s : P→ℤ)
    (M : ℕ) (hM:1≤M) (hr:0≤r) (hs:∀i,r<s i) (hsp:∀i,s i<p i) :
    ∃u : ℕ, 0<u ∧ u≤∏i,ceilingBoxes (p i) (foldCount (p i) r (s i) M hM) (foldWidth r (s i))
      ∧ ∀i,(r+G*u)%p i<s i := by
  let m : P→ℤ := fun i=>foldCount (p i) r (s i) M hM
  let w : P→ℤ := fun i=>foldWidth r (s i)
  let B : P→ℕ := fun i=>ceilingBoxes (p i) (m i) (w i)
  have hp : ∀i,0<p i := fun i=>hr.trans_lt ((hs i).trans (hsp i))
  have hm : ∀i,0<m i := by
    intro i
    dsimp [m]
    have h := (foldCount_bounds (p i) r (s i) M hM).1
    omega
  have hW : ∀i,0<w i := fun i=>foldWidth_pos r (s i) hr (hs i)
  have hB : ∀i,0<B i ∧ p i≤(B i:ℤ)*m i*w i := fun i=>ceilingBoxes_ge (p i) (m i) (w i) (hp i) (hm i) (hW i)
  exact simultaneous_fold G r p m w s B hp hm (fun i=>(hB i).1) hr hs hsp (fun i=>(hB i).2)
    (fun i _=>fold_narrow r (s i))
    (fun i hi=>fold_wide (p i) r (s i) M hM (by dsimp [m] at hi; exact_mod_cast hi))

#print axioms admissible_one
#print axioms foldCount_bounds
#print axioms foldWidth_pos
#print axioms fold_narrow
#print axioms fold_wide
#print axioms ceilingBoxes_ge
#print axioms simultaneous_exact_boxes


theorem ceilingBoxes_minimal (p m w : ℤ) (hp:0<p) (hm:0<m) (hw:0<w) :
    ((ceilingBoxes p m w:ℤ)-1)*m*w<p := by
  have h := Int.ediv_mul_add_emod (-p) (m*w)
  have h0 := Int.emod_nonneg (-p) (ne_of_gt (mul_pos hm hw))
  have h1 := Int.emod_lt_of_pos (-p) (mul_pos hm hw)
  have hq : (-p)/(m*w)<0 := by
    by_contra hn
    push Not at hn
    nlinarith [mul_nonneg hn (mul_nonneg hm.le hw.le)]
  unfold ceilingBoxes
  have hc : (↑(((-((-p)/(m*w))).toNat)):ℤ)= -((-p)/(m*w)) := Int.toNat_of_nonneg (by omega)
  rw [hc]
  nlinarith

theorem fold_threshold (p r s : ℤ) (M : ℕ) (hM:1≤M)
    (hr:0≤r) (hs:s<p) (m : ℕ) (hm:2≤m) (hmM:m≤M) :
    m≤foldCount p r s M hM ↔ (m:ℤ)*(p-s+2*r+2)≤p := by
  have hb : 0<p-s+2*r+2 := by omega
  constructor
  · intro h
    obtain ⟨_,hh⟩ := fold_wide p r s M hM (hm.trans h)
    have h' : (m:ℤ)≤(foldCount p r s M hM:ℤ) := by exact_mod_cast h
    exact (mul_le_mul_of_nonneg_right h' hb.le).trans hh
  · intro h
    have hn : ¬s≤2*r := by
      intro hc
      have hm' : (1:ℤ)≤m := by omega
      have h1 : p-s+2*r+2≤(m:ℤ)*(p-s+2*r+2) := by
        nlinarith [mul_nonneg (show (m:ℤ)-1≥0 by omega) hb.le]
      omega
    rw [foldCount,if_neg hn]
    have hmem : m∈admissible p r s M := by
      exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by omega,hmM⟩,Or.inr h⟩
    exact Finset.le_max' _ m hmem

#print axioms ceilingBoxes_minimal
#print axioms fold_threshold

end Multifold
