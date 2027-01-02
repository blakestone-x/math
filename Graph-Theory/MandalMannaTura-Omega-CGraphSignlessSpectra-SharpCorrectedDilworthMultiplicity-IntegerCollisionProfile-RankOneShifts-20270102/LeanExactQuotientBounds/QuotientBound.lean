import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic.FieldSimp
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped Matrix BigOperators
namespace CGraphTrace
noncomputable section
variable {m : ℕ}
def semi (b g : ℕ → ℝ) : Matrix (Fin m) (Fin m) ℝ :=
  fun i j => if i=j then b i.val else g (max i.val j.val)
def pref (v : Fin m → ℝ) (t : ℕ) : ℝ :=
  ∑ j : Fin m, if j.val < t then v j else 0
theorem pref_zero (v : Fin m → ℝ) : pref v 0 = 0 := by simp [pref]
theorem pref_step (v : Fin m → ℝ) (i : Fin m) :
    pref v (i.val+1) = pref v i.val + v i := by
  unfold pref
  have he : ∀ j : Fin m, (if j.val < i.val+1 then v j else 0) =
      (if j.val < i.val then v j else 0) + (if j=i then v j else 0) := by
    intro j
    by_cases h : j=i
    · subst j; simp
    · have hne : j.val ≠ i.val := fun e => h (Fin.ext e)
      by_cases hlt : j.val < i.val
      · simp [h,hlt,show j.val < i.val+1 by omega]
      · simp [h,hlt,show ¬ (j.val < i.val+1) by omega]
  simp_rw [he,Finset.sum_add_distrib]
  simp
theorem row_diff (b g : ℕ → ℝ) (v : Fin m → ℝ) (i j : Fin m) (hij : j.val = i.val+1) :
    ((semi b g) *ᵥ v) i - ((semi b g) *ᵥ v) j =
      (g i.val-g j.val)*pref v i.val + (b i.val-g j.val)*v i + (g j.val-b j.val)*v j := by
  have he : ∀ t : Fin m,
      ((semi b g) i t * v t - (semi b g) j t * v t) =
        (g i.val-g j.val)*(if t.val < i.val then v t else 0) +
        (b i.val-g j.val)*(if t=i then v t else 0) +
        (g j.val-b j.val)*(if t=j then v t else 0) := by
    intro t
    have hne : i≠j := fun e => by subst j; omega
    by_cases ht : t=i
    · subst t
      have hlt : i.val < j.val := by omega
      simp [semi,hne,Ne.symm hne,max_eq_left hlt.le]
      ring
    · by_cases htj : t=j
      · subst t
        have hlt : i.val < j.val := by omega
        simp [semi,hne,Ne.symm hne,max_eq_right hlt.le,show ¬ (j.val < i.val) by omega]
        ring
      · have ht1 : t.val ≠ i.val := fun e => ht (Fin.ext e)
        have ht2 : t.val ≠ j.val := fun e => htj (Fin.ext e)
        by_cases hlt : t.val < i.val
        · simp [semi,ht,htj,Ne.symm ht,Ne.symm htj,hlt,max_eq_left hlt.le,
            max_eq_left (show t.val≤j.val by omega)]
          ring
        · have hgi : i.val ≤ t.val := by omega
          have hgj : j.val ≤ t.val := by omega
          simp [semi,ht,htj,Ne.symm ht,Ne.symm htj,hlt,max_eq_right hgi,max_eq_right hgj]
  unfold Matrix.mulVec dotProduct
  rw [←Finset.sum_sub_distrib]
  simp_rw [he,Finset.sum_add_distrib,←Finset.mul_sum]
  simp [pref]
def start (b g : ℕ→ℝ) (i : Fin m) : Prop := i.val=0 ∨ g i.val=b i.val
noncomputable def startSet (b g : ℕ→ℝ) : Finset (Fin m) := by
  classical
  exact Finset.univ.filter (start b g)
def nullity (M : Matrix (Fin m) (Fin m) ℝ) :=
  Module.finrank ℝ (LinearMap.ker M.mulVecLin)
theorem kernel_trace_zero (b g : ℕ→ℝ) (v : Fin m → ℝ)
    (hv : (semi b g) *ᵥ v = 0) (hstart : ∀ i : Fin m, start b g i → pref v (i.val+1)=0) :
    v = 0 := by
  have hp : ∀ n : ℕ, n ≤ m → pref v n=0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro hn
      by_cases h0 : n=0
      · subst n; exact pref_zero v
      · let i : Fin m := ⟨n-1,by omega⟩
        have hi : i.val+1=n := by dsimp [i]; omega
        by_cases hs : start b g i
        · simpa [hi] using hstart i hs
        · have hns : i.val ≠ 0 ∧ g i.val ≠ b i.val := by simpa [start] using hs
          let j : Fin m := ⟨i.val-1, by omega⟩
          have hji : i.val=j.val+1 := by dsimp [j]; omega
          have hpj : pref v j.val=0 := ih _ (by omega) (by omega)
          have hpi : pref v i.val=0 := ih _ (by omega) (by omega)
          have hvj : v j=0 := by
            have e := pref_step v j
            rw [←hji,hpi,hpj] at e
            linarith
          have e := row_diff b g v j i hji
          rw [hv,hpj,hvj] at e
          simp only [Pi.zero_apply, sub_self,mul_zero,zero_add] at e
          have hvi : v i=0 := (mul_eq_zero.mp e.symm).resolve_left (sub_ne_zero.mpr hns.2)
          rw [←hi,pref_step,hpi,hvi,add_zero]
  funext i
  have h0 := hp i.val i.isLt.le
  have h1 := hp (i.val+1) (by omega)
  rw [pref_step,h0] at h1
  simpa using h1
noncomputable def traceMap (b g : ℕ→ℝ) (S : Finset (Fin m)) :
    LinearMap.ker (semi (m:=m) b g).mulVecLin →ₗ[ℝ] (↥S → ℝ) where
  toFun v i := pref v.val (i.val.val+1)
  map_add' v w := by
    ext i
    unfold pref
    change (∑ j : Fin m, if j.val < i.val.val+1 then v.val j+w.val j else 0) =
      (∑ j : Fin m, if j.val < i.val.val+1 then v.val j else 0) + (∑ j : Fin m, if j.val < i.val.val+1 then w.val j else 0)
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    by_cases h : j.val < i.val.val+1 <;> simp [h]
  map_smul' r v := by
    ext i
    unfold pref
    change (∑ j : Fin m, if j.val < i.val.val+1 then r*v.val j else 0) =
      r*∑ j : Fin m, if j.val < i.val.val+1 then v.val j else 0
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    by_cases h : j.val < i.val.val+1 <;> simp [h]
theorem nullity_le_trace_card (b g : ℕ→ℝ) (S : Finset (Fin m))
    (hdrop : ∀ v : Fin m→ℝ, (semi b g) *ᵥ v=0 → ∀ i : Fin m,
      start b g i → i ∉ S → pref v (i.val+1)=0) :
    nullity (semi b g : Matrix (Fin m) (Fin m) ℝ) ≤ S.card := by
  have hinj : Function.Injective (traceMap b g S) := by
    apply (LinearMap.ker_eq_bot.mp ?_)
    rw [Submodule.eq_bot_iff]
    intro v hv
    have htrace : traceMap b g S v=0 := hv
    have hker : (semi b g) *ᵥ v.val=0 := v.property
    have hstart : ∀ i : Fin m, start b g i → pref v.val (i.val+1)=0 := by
      intro i hi
      by_cases hm : i∈S
      · exact congrFun htrace ⟨i,hm⟩
      · exact hdrop v.val hker i hi hm
    apply Subtype.ext
    exact kernel_trace_zero b g v.val hker hstart
  have hd := LinearMap.finrank_le_finrank_of_injective (f:=traceMap b g S) hinj
  simpa [nullity, Module.finrank_fintype_fun_eq_card] using hd
theorem force_first (b g : ℕ→ℝ) (v : Fin m→ℝ) (hm : 1<m)
    (hv : (semi b g) *ᵥ v=0) (hs : g 1=b 1) (hne : b 0≠g 1) : pref v 1=0 := by
  let i : Fin m := ⟨0,by omega⟩
  let j : Fin m := ⟨1,hm⟩
  have e := row_diff b g v i j rfl
  change ((semi b g)*ᵥv) i - ((semi b g)*ᵥv) j =
    (g 0-g 1)*pref v 0+(b 0-g 1)*v i+(g 1-b 1)*v j at e
  rw [hv,pref_zero,hs] at e
  simp at e
  have hvi : v i=0 := by
    apply e.resolve_left
    simpa [hs] using sub_ne_zero.mpr hne
  have he : pref v 1 = pref v 0 + v i := pref_step v i
  rw [pref_zero,hvi,add_zero] at he
  exact he
theorem force_second (b g : ℕ→ℝ) (v : Fin m→ℝ) (hm : 2<m)
    (hv : (semi b g)*ᵥv=0) (h1 : g 1=b 1) (h2 : g 2=b 2) (hne : g 1≠g 2) :
    pref v 2=0 := by
  let i : Fin m := ⟨1,by omega⟩
  let j : Fin m := ⟨2,hm⟩
  have e := row_diff b g v i j rfl
  change ((semi b g)*ᵥv) i - ((semi b g)*ᵥv) j =
    (g 1-g 2)*pref v 1+(b 1-g 2)*v i+(g 2-b 2)*v j at e
  rw [hv,←h1,←h2] at e
  simp only [Pi.zero_apply,sub_self,zero_mul,add_zero] at e
  rw [←mul_add] at e
  have hz := (mul_eq_zero.mp e.symm).resolve_left (sub_ne_zero.mpr hne)
  have hstep : pref v 2=pref v 1+v i := pref_step v i
  rw [hstep,hz]
end
end CGraphTrace

open scoped BigOperators
namespace CGraphSeq
noncomputable section
def pre (f : ℕ→ℕ) (t : ℕ) : ℕ := ∑ p ∈ Finset.range t, f p
theorem pre_zero (f : ℕ→ℕ) : pre f 0=0 := by simp [pre]
theorem pre_succ (f : ℕ→ℕ) (p : ℕ) : pre f (p+1)=pre f p+f p := by simp [pre,Finset.sum_range_succ]
theorem pre_mono (f : ℕ→ℕ) : Monotone (pre f) := by
  intro p q h
  exact Finset.sum_le_sum_of_subset (Finset.range_subset_range.mpr h)
theorem pre_strict (f : ℕ→ℕ) (k p q : ℕ) (hf : ∀ i<k, 0<f i)
    (hpq : p<q) (hq : q≤k) : pre f p<pre f q := by
  have h := pre_mono f (show p+1≤q by omega)
  rw [pre_succ] at h
  have hh := hf p (by omega)
  omega
theorem pre_ge (f : ℕ→ℕ) (k p : ℕ) (hf : ∀ i<k,0<f i) (hp : p≤k) : p≤pre f p := by
  induction p with
  | zero => omega
  | succ p ih =>
    rw [pre_succ]
    have h := ih (by omega)
    have hh := hf p (by omega)
    omega
def α (a b : ℕ→ℕ) (i : ℕ) : ℕ := if i%2=0 then a (i/2) else b (i/2)
def h (i : ℕ) : ℝ := if i%2=0 then 0 else 1
def z (k : ℕ) (a b : ℕ→ℕ) (i : ℕ) : ℤ :=
  if i%2=0 then 2*(a (i/2):ℤ)-2+(pre b k:ℤ)-(pre b (i/2):ℤ)
  else (pre b k:ℤ)+(pre a (i/2+1):ℤ)-2*(b (i/2):ℤ)
theorem α_pos (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (i : ℕ) (hi : i<2*k) : 0<α a b i := by
  have hh : i/2<k := by omega
  unfold α
  split
  · exact ha _ hh
  · exact hb _ hh
theorem odd_singleton_unique (k : ℕ) (a b : ℕ→ℕ) (hb : ∀ p<k,0<b p)
    (i j : ℕ) (hi : i<2*k) (hj : j<2*k) (hoi : i%2=0) (hoj : j%2=0)
    (hsi : α a b i=1) (hsj : α a b j=1) (he : z k a b i=z k a b j) : i=j := by
  simp [α,hoi,hoj] at hsi hsj
  simp [z,hoi,hoj,hsi,hsj] at he
  by_contra hn
  have hne : i/2 ≠ j/2 := by omega
  rcases lt_or_gt_of_ne hne with hlt|hgt
  · have hh := pre_strict b k (i/2) (j/2) hb hlt (by omega)
    omega
  · have hh := pre_strict b k (j/2) (i/2) hb hgt (by omega)
    omega
theorem even_singleton_unique (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p)
    (i j : ℕ) (hi : i<2*k) (hj : j<2*k) (hei : i%2≠0) (hej : j%2≠0)
    (hsi : α a b i=1) (hsj : α a b j=1) (he : z k a b i=z k a b j) : i=j := by
  simp [α,hei,hej] at hsi hsj
  simp [z,hei,hej,hsi,hsj] at he
  by_contra hn
  have hne : i/2 ≠ j/2 := by omega
  rcases lt_or_gt_of_ne hne with hlt|hgt
  · have hh := pre_strict a k (i/2+1) (j/2+1) ha (by omega) (by omega)
    omega
  · have hh := pre_strict a k (j/2+1) (i/2+1) ha (by omega) (by omega)
    omega
theorem mixed_singleton_boundary (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (i j : ℕ) (hi : i<2*k) (hj : j<2*k) (hi0 : 0 < i)
    (hoi : i%2=0) (hej : j%2≠0)
    (hsi : α a b i=1) (hsj : α a b j=1)
    (he : z k a b i=z k a b j) : i=2 ∧ j=1 ∧ a 0=1 ∧ b 0=1 ∧ a 1=1 := by
  simp [α,hoi,hej] at hsi hsj
  simp [z,hoi,hej,hsi,hsj] at he
  have hA := pre_ge a k (j/2+1) ha (by omega)
  have hB := pre_ge b k (i/2) hb (by omega)
  have hi2 : i=2 := by omega
  have hj1 : j=1 := by omega
  subst i
  subst j
  norm_num [pre_succ,pre_zero] at he hsi hsj
  omega
def g (s : ℝ) (i : ℕ) : ℝ := h i+s
def d (k : ℕ) (a b : ℕ→ℕ) (x s : ℝ) (i : ℕ) : ℝ :=
  g s i+((z k a b i:ℝ)-x)/(α a b i:ℝ)
theorem split_iff (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (x s : ℝ) (i : ℕ) (hi : i<2*k) :
    g s i=d k a b x s i ↔ (z k a b i:ℝ)=x := by
  have hp : (0:ℝ)<α a b i := by exact_mod_cast α_pos k a b ha hb i hi
  unfold d
  constructor
  · intro h'
    have h0 : ((z k a b i:ℝ)-x)/(α a b i:ℝ)=0 := by linarith
    have h1 := (div_eq_zero_iff.mp h0).resolve_right hp.ne'
    linarith
  · intro h'; rw [h',sub_self,zero_div,add_zero]
theorem first_nonsingular (k : ℕ) (a b : ℕ→ℕ)
    (ha : 0<a 0) (hb : 2≤b 0) (s : ℝ) :
    d k a b (z k a b 1:ℝ) s 0 ≠ g s 1 := by
  have hap : (0:ℝ)<a 0 := by exact_mod_cast ha
  have hbp : (2:ℝ)≤b 0 := by exact_mod_cast hb
  unfold d
  norm_num [g,h,z,α,pre_succ,pre_zero]
  intro he
  have hh : ((2*(a 0:ℝ)-2+(pre b k:ℝ)) - ((pre b k:ℝ)+(a 0:ℝ)-2*(b 0:ℝ)))/(a 0:ℝ)=1 := by linarith
  have hmul := (div_eq_iff hap.ne').mp hh
  linarith
end
end CGraphSeq

namespace CGraphBound
open CGraphSeq CGraphTrace
noncomputable section
def largeSet (k : ℕ) (a b : ℕ→ℕ) : Finset (Fin (2*k)) := by
  classical
  exact Finset.univ.filter fun i => 2 ≤ i.val ∧ 2≤α a b i.val
def singles (k : ℕ) (a b : ℕ→ℕ) (x : ℝ) : Finset (Fin (2*k)) := by
  classical
  exact Finset.univ.filter fun i => 0 < i.val ∧ α a b i.val=1 ∧ (z k a b i.val:ℝ)=x
theorem mem_large {k : ℕ} {a b : ℕ→ℕ} {i : Fin (2*k)} :
    i∈largeSet k a b ↔ 2 ≤ i.val ∧ 2≤α a b i.val := by
  classical
  simp [largeSet]
theorem mem_singles {k : ℕ} {a b : ℕ→ℕ} {x : ℝ} {i : Fin (2*k)} :
    i∈singles k a b x ↔ 0 < i.val ∧ α a b i.val=1 ∧ (z k a b i.val:ℝ)=x := by
  classical
  simp [singles]
theorem same_single (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (x : ℝ) (i j : Fin (2*k)) (hi : i∈singles k a b x) (hj : j∈singles k a b x)
    (hp : i.val%2=j.val%2) : i=j := by
  rw [mem_singles] at hi hj
  have hz : z k a b i.val=z k a b j.val := by
    exact_mod_cast hi.2.2.trans hj.2.2.symm
  apply Fin.ext
  by_cases h0 : i.val%2=0
  · exact odd_singleton_unique k a b hb _ _ i.isLt j.isLt h0 (hp.symm.trans h0) hi.2.1 hj.2.1 hz
  · exact even_singleton_unique k a b ha _ _ i.isLt j.isLt h0 (by omega) hi.2.1 hj.2.1 hz
theorem mixed_boundary (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (x : ℝ) (i j : Fin (2*k)) (hi : i∈singles k a b x) (hj : j∈singles k a b x)
    (hoi : i.val%2=0) (hej : j.val%2≠0) : i.val=2 ∧ j.val=1 ∧ a 0=1 ∧ b 0=1 ∧ a 1=1 := by
  rw [mem_singles] at hi hj
  have hz : z k a b i.val=z k a b j.val := by exact_mod_cast hi.2.2.trans hj.2.2.symm
  exact mixed_singleton_boundary k a b ha hb _ _ i.isLt j.isLt hi.1 hoi hej hi.2.1 hj.2.1 hz
theorem start_iff (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (x s : ℝ) (i : Fin (2*k)) :
    start (d k a b x s) (g s) i ↔ i.val=0 ∨ (z k a b i.val:ℝ)=x := by
  unfold start
  rw [split_iff k a b ha hb x s i.val i.isLt]
theorem normalized_sharp_bound (k : ℕ) (a b : ℕ→ℕ) (hk : 0<k)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) (x s : ℝ) :
    nullity (semi (m:=2*k) (d k a b x s) (g s)) ≤ (largeSet k a b).card+2 := by
  classical
  let L := largeSet k a b
  let S := singles k a b x
  let o : Fin (2*k) := ⟨0,by omega⟩
  let e : Fin (2*k) := ⟨1,by omega⟩
  by_cases hmix : ∃ i j : Fin (2*k), i∈S ∧ j∈S ∧ i.val%2=0 ∧ j.val%2≠0
  · obtain ⟨i,j,hi,hj,hoi,hej⟩ := hmix
    have hboundary := mixed_boundary k a b ha hb x i j hi hj hoi hej
    have hival := hboundary.1
    have hjval := hboundary.2.1
    have hsubset : ∀ t∈S, t=i ∨ t=j := by
      intro t ht
      by_cases ht0 : t.val%2=0
      · exact Or.inl (same_single k a b ha hb x t i ht hi (ht0.trans hoi.symm))
      · exact Or.inr (same_single k a b ha hb x t j ht hj (by omega))
    let T := insert o (insert i L)
    have hcard : T.card≤L.card+2 := by
      exact (Finset.card_insert_le _ _).trans (by have hh := Finset.card_insert_le i L; omega)
    apply le_trans (nullity_le_trace_card _ _ T ?_) hcard
    intro v hv t ht hnot
    rw [start_iff k a b ha hb x s] at ht
    have ht0 : t.val≠0 := by
      intro h0
      have hto : t=o := Fin.ext h0
      exact hnot (by simp [T,hto])
    have hz := ht.resolve_left ht0
    have hp := α_pos k a b ha hb t.val t.isLt
    have htj : t=j := by
      by_cases hl : 2≤α a b t.val
      · by_cases ht2 : 2 ≤ t.val
        · exact False.elim (hnot (by simp [T,L,mem_large.mpr ⟨ht2,hl⟩]))
        · have heq : t=j := Fin.ext (by omega)
          have hsj := (mem_singles.mp hj).2.1
          rw [heq,hsj] at hl
          omega
      · have htS : t∈S := mem_singles.mpr ⟨by omega,by omega,hz⟩
        rcases hsubset t htS with hti|htj
        · exact False.elim (hnot (by simp [T,hti]))
        · exact htj
    have h1 : g s 1=d k a b x s 1 := by
      have hh := (split_iff k a b ha hb x s j.val j.isLt).mpr (mem_singles.mp hj).2.2
      simpa [hjval] using hh
    have h2 : g s 2=d k a b x s 2 := by
      have hh := (split_iff k a b ha hb x s i.val i.isLt).mpr (mem_singles.mp hi).2.2
      simpa [hival] using hh
    have hn : g s 1≠g s 2 := by norm_num [g,h]
    have hforce := force_second (d k a b x s) (g s) v (show 2<2*k by omega) hv h1 h2 hn
    simpa [htj,hjval] using hforce
  · have hS : S.card≤1 := by
      rw [Finset.card_le_one]
      intro i hi j hj
      by_cases hh : i.val%2=j.val%2
      · exact same_single k a b ha hb x i j hi hj hh
      · by_cases h0 : i.val%2=0
        · exact False.elim (hmix ⟨i,j,hi,hj,h0,by omega⟩)
        · exact False.elim (hmix ⟨j,i,hj,hi,by omega,h0⟩)
    by_cases hB : 2≤α a b 1 ∧ (z k a b 1:ℝ)=x
    · let T := insert e (L∪S)
      have hcard : T.card≤L.card+2 := by
        have h1 := Finset.card_insert_le e (L∪S)
        have h2 := Finset.card_union_le L S
        dsimp [T]
        omega
      apply le_trans (nullity_le_trace_card _ _ T ?_) hcard
      intro v hv t ht hnot
      rw [start_iff k a b ha hb x s] at ht
      have ht0 : t.val=0 := by
        by_contra hs
        have hz := ht.resolve_left hs
        have hp := α_pos k a b ha hb t.val t.isLt
        by_cases hl : 2≤α a b t.val
        · by_cases ht2 : 2 ≤ t.val
          · exact hnot (by simp [T,L,mem_large.mpr ⟨ht2,hl⟩])
          · have hte : t=e := Fin.ext (by dsimp [e]; omega)
            exact hnot (by simp [T,hte])
        · have htS : t∈S := mem_singles.mpr ⟨by omega,by omega,hz⟩
          exact hnot (by simp [T,htS])
      have h1 := (split_iff k a b ha hb x s 1 (by omega)).mpr hB.2
      have hb0 : 2≤b 0 := by simpa [α] using hB.1
      have ha0 := ha 0 hk
      have hne : d k a b x s 0≠g s 1 := by rw [←hB.2]; exact first_nonsingular k a b ha0 hb0 s
      have hh := force_first (d k a b x s) (g s) v (by omega) hv h1 hne
      simpa [ht0] using hh
    · let T := insert o (L∪S)
      have hcard : T.card≤L.card+2 := by
        have h1 := Finset.card_insert_le o (L∪S)
        have h2 := Finset.card_union_le L S
        dsimp [T]
        omega
      apply le_trans (nullity_le_trace_card _ _ T ?_) hcard
      intro v hv t ht hnot
      rw [start_iff k a b ha hb x s] at ht
      have ht0 : t.val≠0 := fun h0 => hnot (by simp [T,show t=o from Fin.ext h0])
      have hz := ht.resolve_left ht0
      have hp := α_pos k a b ha hb t.val t.isLt
      by_cases hl : 2≤α a b t.val
      · by_cases ht2 : 2 ≤ t.val
        · exact False.elim (hnot (by simp [T,L,mem_large.mpr ⟨ht2,hl⟩]))
        · have heq : t.val=1 := by omega
          exact False.elim (hB ⟨by simpa [heq] using hl,by simpa [heq] using hz⟩)
      · have htS : t∈S := mem_singles.mpr ⟨by omega,by omega,hz⟩
        exact False.elim (hnot (by simp [T,htS]))
theorem normalized_simple_outside_integer (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) (x s : ℝ)
    (hx : ∀ i : Fin (2*k), 0 < i.val → (z k a b i.val:ℝ)≠x) :
    nullity (semi (m:=2*k) (d k a b x s) (g s))≤1 := by
  classical
  let T : Finset (Fin (2*k)) := Finset.univ.filter fun i => i.val=0
  have hcard : T.card≤1 := by
    rw [Finset.card_le_one]
    intro i hi j hj
    simp [T] at hi hj
    exact Fin.ext (hi.trans hj.symm)
  apply le_trans (nullity_le_trace_card _ _ T ?_) hcard
  intro v hv i hi hn
  rw [start_iff k a b ha hb x s] at hi
  have hn0 : i.val≠0 := by simpa [T] using hn
  exact False.elim (hx i (by omega) (hi.resolve_left hn0))
end
end CGraphBound

namespace CGraphQuotient
open CGraphSeq CGraphTrace CGraphBound
noncomputable section
def quotient (k : ℕ) (a b : ℕ→ℕ) (s : ℝ) : Matrix (Fin (2*k)) (Fin (2*k)) ℝ :=
  fun i j => if i=j then (z k a b i.val:ℝ)+(α a b i.val:ℝ)*g s i.val
    else (α a b j.val:ℝ)*g s (max i.val j.val)
def scaling (k : ℕ) (a b : ℕ→ℕ) : Matrix (Fin (2*k)) (Fin (2*k)) ℝ :=
  Matrix.diagonal (fun i => (α a b i.val:ℝ))
theorem scaled_identity (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (x s : ℝ) :
    quotient k a b s-x•1 = semi (d k a b x s) (g s) * scaling k a b := by
  ext i j
  by_cases he : i=j
  · subst j
    have hp : (α a b i.val:ℝ)≠0 := by exact_mod_cast (α_pos k a b ha hb i.val i.isLt).ne'
    simp [quotient,scaling,Matrix.mul_diagonal,semi,d]
    rw [add_mul,div_mul_cancel₀ _ hp]
    ring
  · simp [quotient,scaling,Matrix.mul_diagonal,semi,he,mul_comm]
theorem rank_eq_normalized (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (x s : ℝ) :
    (quotient k a b s-x•1).rank = (semi (m:=2*k) (d k a b x s) (g s)).rank := by
  rw [scaled_identity k a b ha hb x s]
  apply Matrix.rank_mul_eq_left_of_isUnit_det
  rw [scaling,Matrix.det_diagonal]
  apply isUnit_iff_ne_zero.mpr
  exact Finset.prod_ne_zero_iff.mpr (fun i _ => by exact_mod_cast (α_pos k a b ha hb i.val i.isLt).ne')
theorem nullity_eq_rank (M : Matrix (Fin m) (Fin m) ℝ) :
    M.rank + nullity M=m := by
  have h := M.mulVecLin.finrank_range_add_finrank_ker
  simpa [Matrix.rank,nullity,Module.finrank_fintype_fun_eq_card] using h
theorem quotient_nullity_eq (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p)
    (x s : ℝ) : nullity (quotient k a b s-x•1) =
      nullity (semi (m:=2*k) (d k a b x s) (g s)) := by
  have h := rank_eq_normalized k a b ha hb x s
  have h1 := nullity_eq_rank (quotient k a b s-x•1)
  have h2 := nullity_eq_rank (semi (m:=2*k) (d k a b x s) (g s))
  omega
theorem quotient_sharp_bound (k : ℕ) (a b : ℕ→ℕ) (hk : 0<k)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) (x s : ℝ) :
    nullity (quotient k a b s-x•1) ≤ (largeSet k a b).card+2 := by
  rw [quotient_nullity_eq k a b ha hb]
  exact normalized_sharp_bound k a b hk ha hb x s
theorem quotient_simple_outside_candidate (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) (x s : ℝ)
    (hx : ∀ i : Fin (2*k), 0 < i.val → (z k a b i.val:ℝ)≠x) :
    nullity (quotient k a b s-x•1)≤1 := by
  rw [quotient_nullity_eq k a b ha hb]
  exact normalized_simple_outside_integer k a b ha hb x s hx
end
end CGraphQuotient

namespace CGraphHalf
open CGraphSeq CGraphTrace CGraphQuotient
noncomputable section
def M (k : ℕ) (s : ℝ) : Matrix (Fin k) (Fin k) ℝ :=
  fun i j => if i.val≤j.val then 1+s else s
theorem adjacent_row_diff (k : ℕ) (s : ℝ) (v : Fin k→ℝ) (i j : Fin k)
    (he : j.val=i.val+1) : (M k s*ᵥv) i-(M k s*ᵥv) j=v i := by
  unfold Matrix.mulVec dotProduct
  rw [←Finset.sum_sub_distrib]
  have hh : ∀ t : Fin k, M k s i t*v t-M k s j t*v t=if t=i then v t else 0 := by
    intro t
    by_cases hti : t=i
    · subst t
      simp [M,show ¬ (j.val ≤ i.val) by omega]
      ring
    · have hne : t.val≠i.val := fun h=>hti (Fin.ext h)
      by_cases hlt : t.val < i.val
      · simp only [M,if_neg (show ¬ (i.val ≤ t.val) by omega),if_neg (show ¬ (j.val ≤ t.val) by omega),if_neg hti,sub_self]
      · simp only [M,if_pos (show i.val ≤ t.val by omega),if_pos (show j.val ≤ t.val by omega),if_neg hti,sub_self]
  simp_rw [hh]
  simp
theorem kernel_zero (k : ℕ) (hk : 0<k) (s : ℝ) (hs : s≠-1) (v : Fin k→ℝ)
    (hv : M k s*ᵥv=0) : v=0 := by
  have hprev (i : Fin k) (hi : i.val+1<k) : v i=0 := by
    have he := adjacent_row_diff k s v i ⟨i.val+1,hi⟩ rfl
    rw [hv] at he
    simpa using he.symm
  let last : Fin k := ⟨k-1,by omega⟩
  have hlast : v last=0 := by
    have hh := congrFun hv last
    change (∑ j, M k s last j*v j)=0 at hh
    rw [Finset.sum_eq_single last] at hh
    · change (if last.val≤last.val then 1+s else s)*v last=0 at hh
      rw [if_pos le_rfl] at hh
      exact (mul_eq_zero.mp hh).resolve_left (by intro h; apply hs; linarith)
    · intro j _ hj
      have hj' : j.val≠last.val := fun h=>hj (Fin.ext h)
      rw [hprev j (by dsimp [last] at hj'; omega),mul_zero]
    · simp
  funext i
  by_cases hi : i.val+1<k
  · exact hprev i hi
  · have he : i=last := Fin.ext (by dsimp [last]; omega)
    simpa [he] using hlast
theorem rank_M (k : ℕ) (hk : 0<k) (s : ℝ) (hs : s≠-1) : (M k s).rank=k := by
  have hz : (M k s).mulVecLin.ker=⊥ := by
    rw [Submodule.eq_bot_iff]
    exact fun v hv => kernel_zero k hk s hs v hv
  have h := nullity_eq_rank (M k s)
  unfold nullity at h
  rw [hz,finrank_bot,add_zero] at h
  exact h
def oddIndex {k : ℕ} (p : Fin k) : Fin (2*k) := ⟨2*p.val,by omega⟩
def evenIndex {k : ℕ} (p : Fin k) : Fin (2*k) := ⟨2*p.val+1,by omega⟩
theorem odd_even_submatrix (k : ℕ) (b : ℕ→ℝ) (s : ℝ) :
    (semi (m:=2*k) b (g s)).submatrix oddIndex evenIndex = M k s := by
  ext p q
  have he : 2*p.val ≠ 2*q.val+1 := by omega
  by_cases hle : p.val≤q.val
  · have hmax : max (2*p.val) (2*q.val+1)=2*q.val+1 := max_eq_right (by omega)
    simp [Matrix.submatrix_apply,semi,he,oddIndex,evenIndex,M,hle,hmax,g,h]
  · have hmax : max (2*p.val) (2*q.val+1)=2*p.val := max_eq_left (by omega)
    simp [Matrix.submatrix_apply,semi,he,oddIndex,evenIndex,M,hle,hmax,g,h]
theorem normalized_half (k : ℕ) (hk : 0<k) (b : ℕ→ℝ) (s : ℝ) (hs : s≠-1) :
    nullity (semi (m:=2*k) b (g s))≤k := by
  have h := Matrix.rank_submatrix_le (semi (m:=2*k) b (g s)) oddIndex evenIndex
  rw [odd_even_submatrix,rank_M k hk s hs] at h
  have hn := nullity_eq_rank (semi (m:=2*k) b (g s))
  omega
theorem quotient_half (k : ℕ) (a b : ℕ→ℕ) (hk : 0<k)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) (x s : ℝ) (hs : s≠-1) :
    nullity (quotient k a b s-x•1)≤k := by
  rw [quotient_nullity_eq k a b ha hb]
  exact normalized_half k hk _ s hs
end
end CGraphHalf

#print axioms CGraphTrace.pref_zero
#print axioms CGraphTrace.pref_step
#print axioms CGraphTrace.row_diff
#print axioms CGraphTrace.kernel_trace_zero
#print axioms CGraphTrace.nullity_le_trace_card
#print axioms CGraphTrace.force_first
#print axioms CGraphTrace.force_second
#print axioms CGraphSeq.pre_zero
#print axioms CGraphSeq.pre_succ
#print axioms CGraphSeq.pre_mono
#print axioms CGraphSeq.pre_strict
#print axioms CGraphSeq.pre_ge
#print axioms CGraphSeq.odd_singleton_unique
#print axioms CGraphSeq.even_singleton_unique
#print axioms CGraphSeq.mixed_singleton_boundary
#print axioms CGraphSeq.split_iff
#print axioms CGraphSeq.first_nonsingular
#print axioms CGraphBound.mem_large
#print axioms CGraphBound.mem_singles
#print axioms CGraphBound.same_single
#print axioms CGraphBound.mixed_boundary
#print axioms CGraphBound.start_iff
#print axioms CGraphBound.normalized_sharp_bound
#print axioms CGraphBound.normalized_simple_outside_integer
#print axioms CGraphQuotient.scaled_identity
#print axioms CGraphQuotient.rank_eq_normalized
#print axioms CGraphQuotient.nullity_eq_rank
#print axioms CGraphQuotient.quotient_nullity_eq
#print axioms CGraphQuotient.quotient_sharp_bound
#print axioms CGraphQuotient.quotient_simple_outside_candidate
#print axioms CGraphHalf.adjacent_row_diff
#print axioms CGraphHalf.kernel_zero
#print axioms CGraphHalf.rank_M
#print axioms CGraphHalf.odd_even_submatrix
#print axioms CGraphHalf.normalized_half
#print axioms CGraphHalf.quotient_half
