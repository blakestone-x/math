import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.List.Nodup
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Degree.Support

noncomputable section
open BigOperators Finset
namespace LL
variable {V : Type*} [Fintype V] [DecidableEq V]
set_option linter.unusedSectionVars false

def finish (i : V) : List V → V
  | [] => i
  | j::l => finish j l

def wt (A : Matrix V V ℝ) (i : V) : List V → ℝ
  | [] => 1
  | j::l => A i j * wt A j l

theorem finish_append (i : V) (l r : List V) :
    finish i (l++r) = finish (finish i l) r := by
  induction l generalizing i with
  | nil => rfl
  | cons j l ih => exact ih j

theorem wt_append (A : Matrix V V ℝ) (i : V) (l r : List V) :
    wt A i (l++r) = wt A i l * wt A (finish i l) r := by
  induction l generalizing i with
  | nil => simp [wt,finish]
  | cons j l ih => simp only [List.cons_append,wt,finish,ih]; ring

theorem finish_snoc (i j : V) (l : List V) : finish i (l++[j])=j := by simp [finish_append,finish]

theorem wt_nonneg (A : Matrix V V ℝ) (hA : ∀ i j,0≤A i j) (i : V) (l : List V) :
    0≤wt A i l := by
  induction l generalizing i with
  | nil => simp [wt]
  | cons j l ih => exact mul_nonneg (hA i j) (ih j)

def ShortCycle (i : V) (c : List V) : Prop :=
  0<c.length ∧ c.length≤Fintype.card V ∧ finish i c=i

theorem repeat_cycle (A : Matrix V V ℝ) (i : V) (c : List V) (hc : finish i c=i) (q : ℕ) :
    ∃ l : List V, l.length=q*c.length ∧ finish i l=i ∧ wt A i l=(wt A i c)^q := by
  induction q with
  | zero => exact ⟨[],by simp, rfl, by simp [wt]⟩
  | succ q ih =>
    obtain ⟨l,hl,he,hw⟩ := ih
    refine ⟨l++c, ?_, ?_, ?_⟩
    · simp [hl,Nat.succ_mul]
    · simp [finish_append,he,hc]
    · simp [wt_append,he,hw,pow_succ]

theorem insert_cycle (A : Matrix V V ℝ) (i : V) (l : List V) (v : V)
    (hv : v ∈ i::l) (c : List V) (hc : finish v c=v) :
    ∃ r : List V, r.length=l.length+c.length ∧ finish i r=finish i l ∧
      wt A i r=wt A i l*wt A v c := by
  induction l generalizing i with
  | nil =>
    have h : v=i := by simpa using hv
    subst v
    exact ⟨c,by simp,hc,by simp [wt]⟩
  | cons j l ih =>
    rcases List.mem_cons.mp hv with h|h
    · subst v
      refine ⟨c++j::l, ?_, ?_, ?_⟩
      · simp; omega
      · simp [finish_append,hc]
      · rw [wt_append,hc]; ring
    · obtain ⟨r,hr,he,hw⟩ := ih j h
      refine ⟨j::r, ?_, ?_, ?_⟩
      · simp [hr]; omega
      · simpa [finish] using he
      · simp [wt,hw]; ring

theorem erase_one (A : Matrix V V ℝ) (hA : ∀ i j,0≤A i j)
    (i : V) (l : List V) (hn : ¬(i::l).Nodup)
    (hsmall : ∀ v ∈ i::l,∀ c,ShortCycle v c → wt A v c≤1) :
    ∃ r : List V, r.length<l.length ∧ finish i r=finish i l ∧
      (∀ v ∈ i::r,v∈i::l) ∧ wt A i l≤wt A i r := by
  induction l generalizing i with
  | nil => simp at hn
  | cons j l ih =>
    by_cases hj : (j::l).Nodup
    · have hm : i ∈ j::l := by by_contra h; exact hn (List.nodup_cons.mpr ⟨h,hj⟩)
      obtain ⟨u,v,huv⟩ := List.mem_iff_append.mp hm
      have hu : (u++[i]).Nodup := by
        apply List.Nodup.sublist (List.sublist_append_left _ v)
        simpa [List.append_assoc,huv] using hj
      have hcycle : ShortCycle i (u++[i]) := by
        exact ⟨by simp,hu.length_le_card,finish_snoc i i u⟩
      have hwt := hsmall i (by simp) _ hcycle
      refine ⟨v,?_,?_,?_,?_⟩
      · rw [huv]; simp; omega
      · rw [huv]; rw [show u++i::v=(u++[i])++v by simp [List.append_assoc]]; rw [finish_append,finish_snoc]
      · intro x hx
        rcases List.mem_cons.mp hx with h|h
        · subst x; simp
        · exact List.mem_cons_of_mem _ (by rw [huv]; simp [h])
      · rw [huv]; rw [show u++i::v=(u++[i])++v by simp [List.append_assoc]]
        rw [wt_append,finish_snoc]
        nlinarith [wt_nonneg A hA i v]
    · obtain ⟨r,hr,he,hs,hw⟩ := ih j hj (fun v hv c hc=>hsmall v (List.mem_cons_of_mem _ hv) c hc)
      refine ⟨j::r,?_,?_,?_,?_⟩
      · simpa using hr
      · simpa [finish] using he
      · intro v hv
        rcases List.mem_cons.mp hv with h|h
        · simp [h]
        · exact List.mem_cons_of_mem _ (hs v h)
      · simpa [wt] using mul_le_mul_of_nonneg_left hw (hA i j)

theorem erase_to_simple (A : Matrix V V ℝ) (hA : ∀ i j,0≤A i j)
    (i : V) (l : List V)
    (hsmall : ∀ v ∈ i::l,∀ c,ShortCycle v c → wt A v c≤1) :
    ∃ r : List V, (i::r).Nodup ∧ finish i r=finish i l ∧ wt A i l≤wt A i r := by
  by_cases hn : (i::l).Nodup
  · exact ⟨l,hn,rfl,le_rfl⟩
  · obtain ⟨r,hr,he,hs,hw⟩ := erase_one A hA i l hn hsmall
    obtain ⟨s,hn',he',hw'⟩ := erase_to_simple A hA i r (fun v hv c hc=>hsmall v (hs v hv) c hc)
    exact ⟨s,hn',he'.trans he,hw.trans hw'⟩
termination_by l.length

end LL

namespace LL
variable {V : Type*} [Fintype V] [DecidableEq V]

def Residue (n m : ℕ) (E : Finset ℕ) : Prop :=
  ∀ l, 0<l → l≤n → ∃ e∈E, m<e ∧ Nat.ModEq l m e

theorem residue_multiple {n m : ℕ} {E : Finset ℕ} (h : Residue n m E)
    {l : ℕ} (hl : 0<l) (hln : l≤n) :
    ∃ q : ℕ, 0<q ∧ m+q*l∈E := by
  obtain ⟨e,he,hm,hmod⟩ := h l hl hln
  obtain ⟨q,hq⟩ := (Nat.modEq_iff_dvd' hm.le).mp hmod
  refine ⟨q,?_,?_⟩
  · by_contra H; have : q=0 := by omega
    simp [this] at hq; omega
  · have : e=m+q*l := by rw [mul_comm] at hq; omega
    simpa [← this] using he

theorem walk_dominated (A : Matrix V V ℝ) (hA : ∀ i j,0≤A i j)
    (i : V) (l : List V) (E : Finset ℕ)
    (hinit : ∀ k<Fintype.card V,k∈E)
    (hres : Residue (Fintype.card V) l.length E) :
    ∃ r : List V,r.length∈E ∧ finish i r=finish i l ∧ wt A i l≤wt A i r := by
  by_cases h : ∀ v ∈ i::l,∀ c,ShortCycle v c → wt A v c≤1
  · obtain ⟨r,hr,he,hw⟩ := erase_to_simple A hA i l h
    refine ⟨r,hinit _ ?_,he,hw⟩
    have := hr.length_le_card
    simp at this
    omega
  · push Not at h
    obtain ⟨v,hv,c,hc,hw⟩ := h
    obtain ⟨q,hq,hE⟩ := residue_multiple hres hc.1 hc.2.1
    obtain ⟨s,hs,he,hsw⟩ := repeat_cycle A v c hc.2.2 q
    obtain ⟨r,hr,he',hw'⟩ := insert_cycle A i l v hv s he
    refine ⟨r,by simpa [hr,hs] using hE,he',?_⟩
    rw [hw',hsw]
    have hp : 1≤(wt A v c)^q := one_le_pow₀ hw.le
    nlinarith [wt_nonneg A hA i l]

end LL

namespace LL
open BigOperators Finset
variable {V : Type*} [Fintype V] [DecidableEq V]

def allWalks : ℕ → Finset (List V)
  | 0 => {[]}
  | m+1 => (Finset.univ : Finset V).biUnion (fun j=>(allWalks m).image (List.cons j))

theorem mem_allWalks (m : ℕ) (l : List V) :
    l∈allWalks m ↔ l.length=m := by
  induction m generalizing l with
  | zero => simp [allWalks]
  | succ m ih =>
    cases l with
    | nil => simp [allWalks]
    | cons j l => simp [allWalks,ih]

theorem walks_disjoint (m : ℕ) :
    ((Finset.univ : Finset V) : Set V).PairwiseDisjoint
      (fun j=>(allWalks m).image (List.cons j)) := by
  intro i hi j hj hij
  apply Finset.disjoint_left.mpr
  intro l hl hr
  obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hl
  obtain ⟨v,hv,he⟩ := Finset.mem_image.mp hr
  exact hij (List.cons.inj he).1.symm

theorem card_allWalks (m : ℕ) :
    (allWalks (V:=V) m).card=(Fintype.card V)^m := by
  induction m with
  | zero => simp [allWalks]
  | succ m ih =>
    rw [allWalks,Finset.card_biUnion (walks_disjoint m)]
    have hh (j : V) : ((allWalks m).image (List.cons j)).card=(allWalks (V:=V) m).card :=
      Finset.card_image_of_injective _ (fun _ _ h=> (List.cons.inj h).2)
    simp [hh,ih,pow_succ']

def endWt (A : Matrix V V ℝ) (i j : V) (l : List V) : ℝ :=
  if finish i l=j then wt A i l else 0

theorem endWt_nonneg (A : Matrix V V ℝ) (hA : ∀ i j,0≤A i j)
    (i j : V) (l : List V) : 0≤endWt A i j l := by
  unfold endWt; split <;> simp [wt_nonneg A hA]

omit [Fintype V] in
theorem endWt_cons (A : Matrix V V ℝ) (i j k : V) (l : List V) :
    endWt A i k (j::l)=A i j*endWt A j k l := by
  unfold endWt; simp only [finish,wt]; split <;> simp_all

theorem pow_walk_sum (A : Matrix V V ℝ) (m : ℕ) (i j : V) :
    (A^m) i j=∑ l∈allWalks m,endWt A i j l := by
  induction m generalizing i with
  | zero => simp [allWalks,endWt,finish,wt,Matrix.one_apply]
  | succ m ih =>
    rw [pow_succ',Matrix.mul_apply,allWalks,Finset.sum_biUnion (walks_disjoint m)]
    apply Finset.sum_congr rfl
    intro k hk
    rw [ih k,Finset.mul_sum,Finset.sum_image]
    · apply Finset.sum_congr rfl
      intro l hl
      exact (endWt_cons A i k j l).symm
    · intro x hx y hy h
      exact (List.cons.inj h).2

theorem pow_entry_nonneg (A : Matrix V V ℝ) (hA : ∀ i j,0≤A i j) (m : ℕ) (i j : V) :
    0≤(A^m) i j := by
  rw [pow_walk_sum]
  exact Finset.sum_nonneg (fun l _ => endWt_nonneg A hA i j l)

theorem walk_le_power (A : Matrix V V ℝ) (hA : ∀ i j,0≤A i j) (i : V) (l : List V) :
    wt A i l≤(A^l.length) i (finish i l) := by
  rw [pow_walk_sum]
  simpa [endWt] using Finset.single_le_sum
    (f:=endWt A i (finish i l)) (fun r _=>endWt_nonneg A hA i (finish i l) r)
    ((mem_allWalks l.length l).mpr rfl)

theorem power_bound (A : Matrix V V ℝ) (hA : ∀ i j,0≤A i j)
    (m : ℕ) (E : Finset ℕ)
    (hinit : ∀ k<Fintype.card V,k∈E)
    (hres : Residue (Fintype.card V) m E) (i j : V) :
    (A^m) i j≤(Fintype.card V : ℝ)^m * ∑ e∈E,(A^e) i j := by
  rw [pow_walk_sum]
  have hn : 0≤∑ e∈E,(A^e) i j :=
    Finset.sum_nonneg (fun e _=>pow_entry_nonneg A hA e i j)
  calc
    _ ≤ ∑ l∈allWalks (V:=V) m,∑ e∈E,(A^e) i j := by
      apply Finset.sum_le_sum
      intro l hl
      have hlen := (mem_allWalks m l).mp hl
      unfold endWt
      split
      next he =>
        obtain ⟨r,hr,he',hw⟩ := walk_dominated A hA i l E hinit (by simpa [hlen] using hres)
        have hle := walk_le_power A hA i r
        rw [he',he] at hle
        exact hw.trans (hle.trans (Finset.single_le_sum (fun e _=>pow_entry_nonneg A hA e i j) hr))
      next => exact hn
    _ = _ := by simp [card_allWalks,nsmul_eq_mul,Nat.cast_pow]

end LL

namespace LL
open BigOperators Finset Polynomial
variable {V : Type*} [Fintype V] [DecidableEq V]

def signedPoly (E F : Finset ℕ) (c b : ℕ→ℝ) : Polynomial ℝ :=
  (∑ e∈E,monomial e (c e)) - ∑ m∈F,monomial m (b m)

def Preserver (V : Type*) [Fintype V] [DecidableEq V] (p : Polynomial ℝ) : Prop :=
  ∀ A : Matrix V V ℝ, (∀ i j,0≤A i j) → ∀ i j,0≤(aeval A p) i j

theorem signedPoly_coeff (E F : Finset ℕ) (c b : ℕ→ℝ) (m : ℕ) :
    (signedPoly E F c b).coeff m = (if m∈E then c m else 0)-(if m∈F then b m else 0) := by
  classical
  simp [signedPoly,coeff_monomial]

theorem signedPoly_eval (E F : Finset ℕ) (c b : ℕ→ℝ) (A : Matrix V V ℝ) (i j : V) :
    (aeval A (signedPoly E F c b)) i j =
      (∑ e∈E,c e*(A^e) i j)-(∑ m∈F,b m*(A^m) i j) := by
  simp [signedPoly,map_sub,map_sum,aeval_def,eval₂_monomial,← Algebra.smul_def,Matrix.sub_apply,Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul]

theorem sufficient_prescribed (E F : Finset ℕ) (c : ℕ→ℝ)
    (hn : 0<Fintype.card V)
    (hc : ∀ e∈E,0<c e)
    (hinit : ∀ k<Fintype.card V,k∈E)
    (hres : ∀ m∈F,Residue (Fintype.card V) m E) :
    ∃ b : ℕ→ℝ, (∀ m∈F,0<b m) ∧ Preserver V (signedPoly E F c b) := by
  obtain ⟨e,he,hmin⟩ := Finset.exists_min_image E c ⟨0,hinit 0 hn⟩
  let C : ℝ := c e
  have hC : 0<C := hc e he
  let D : ℝ := (F.card:ℝ)+1
  have hD : 0<D := by dsimp [D]; positivity
  let b : ℕ→ℝ := fun m=>C/(D*((Fintype.card V:ℝ)^m+1))
  have hb (m : ℕ) : 0<b m := by dsimp [b]; positivity
  refine ⟨b,fun m _=>hb m,?_⟩
  intro A hA i j
  rw [signedPoly_eval]
  apply sub_nonneg.mpr
  let S : ℝ := ∑ e∈E,(A^e) i j
  have hS : 0≤S := Finset.sum_nonneg (fun e _=>pow_entry_nonneg A hA e i j)
  have hlow : C*S≤∑ e∈E,c e*(A^e) i j := by
    dsimp [S]
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun x hx=>mul_le_mul_of_nonneg_right (hmin x hx) (pow_entry_nonneg A hA x i j))
  apply le_trans _ hlow
  calc
    _ ≤ ∑ _m∈F,(C*S)/D := by
      apply Finset.sum_le_sum
      intro m hm
      have hp := power_bound A hA m E hinit (hres m hm) i j
      have hp' := mul_le_mul_of_nonneg_left hp (hb m).le
      apply hp'.trans
      dsimp [b]
      have hN : 0≤(Fintype.card V:ℝ)^m := by positivity
      have hNN : 0<(Fintype.card V:ℝ)^m+1 := by positivity
      change C / (D*((Fintype.card V:ℝ)^m+1)) * ((Fintype.card V:ℝ)^m*S) ≤ C*S/D
      apply (le_div_iff₀ hD).mpr
      rw [div_mul_eq_mul_div]
      rw [div_mul_eq_mul_div]
      apply (div_le_iff₀ (mul_pos hD hNN)).mpr
      nlinarith [mul_nonneg (mul_nonneg hC.le hS) hD.le]
    _ ≤ C*S := by
      rw [Finset.sum_const,nsmul_eq_mul]
      rw [← mul_div_assoc]
      apply (div_le_iff₀ hD).mpr
      dsimp [D]
      nlinarith [mul_nonneg hC.le hS]

end LL

namespace LL
open BigOperators Finset Polynomial

def cycleMatrix (n l : ℕ) (t : ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  fun i j=> if i.val<l ∧ j.val=(i.val+1)%l then t else 0

theorem cycleMatrix_nonneg (n l : ℕ) (t : ℝ) (ht : 0≤t) :
    ∀ i j,0≤cycleMatrix n l t i j := by intro i j; unfold cycleMatrix; split <;> simp_all

theorem cycleMatrix_pow (n l : ℕ) (hl : 0<l) (hln : l≤n) (t : ℝ)
    (m : ℕ) (i j : Fin n) (hi : i.val<l) :
    (cycleMatrix n l t ^ m) i j = if j.val=(i.val+m)%l then t^m else 0 := by
  induction m generalizing i with
  | zero =>
    rw [pow_zero,Matrix.one_apply]
    simp [Nat.mod_eq_of_lt hi,Fin.ext_iff,eq_comm]
  | succ m ih =>
    let k : Fin n := ⟨(i.val+1)%l,lt_of_lt_of_le (Nat.mod_lt _ hl) hln⟩
    have hk : k.val<l := Nat.mod_lt _ hl
    rw [pow_succ',Matrix.mul_apply]
    have hs (u : Fin n) : cycleMatrix n l t i u = if u=k then t else 0 := by
      simp [cycleMatrix,hi,Fin.ext_iff,k]
    simp only [hs,ite_mul,zero_mul,Finset.sum_ite_eq',Finset.mem_univ,if_true]
    rw [ih k hk]
    have he : (k.val+m)%l=(i.val+(m+1))%l := by
      dsimp [k]
      rw [Nat.add_mod ((i.val+1)%l),Nat.mod_mod]
      rw [← Nat.add_mod]
      congr 1; omega
    rw [he,pow_succ']
    split <;> simp_all

theorem aeval_support (p : Polynomial ℝ) {V : Type*} [Fintype V] [DecidableEq V]
    (A : Matrix V V ℝ) (i j : V) :
    (aeval A p) i j=∑ e∈p.support,p.coeff e*(A^e) i j := by
  conv_lhs => rw [p.as_sum_support]
  simp [map_sum,aeval_def,eval₂_monomial,← Algebra.smul_def,Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul]

theorem cycle_residue_nonneg (n l m : ℕ) (hl : 0<l) (hln : l≤n)
    (p : Polynomial ℝ) (hp : Preserver (Fin n) p) (t : ℝ) (ht : 0≤t) :
    0≤∑ e∈p.support,if Nat.ModEq l m e then p.coeff e*t^e else 0 := by
  let i : Fin n := ⟨0,by omega⟩
  let j : Fin n := ⟨m%l,lt_of_lt_of_le (Nat.mod_lt _ hl) hln⟩
  have h := hp (cycleMatrix n l t) (cycleMatrix_nonneg n l t ht) i j
  rw [aeval_support] at h
  simpa [cycleMatrix_pow n l hl hln t _ i j (by simpa [i] using hl),i,j,Nat.ModEq,mul_ite] using h

end LL

namespace LL
open Finset BigOperators

theorem positive_above (S : Finset ℕ) (a : ℕ→ℝ) (m : ℕ)
    (hm : m∈S) (ha : a m<0)
    (h : ∀ t : ℝ, 0<t → 0≤∑ e∈S,a e*t^e) :
    ∃ e∈S,m<e ∧ 0<a e := by
  by_contra H
  push Not at H
  let C : ℝ := ∑ e∈S.erase m,|a e|
  have hC : 0≤C := Finset.sum_nonneg (fun e _=>abs_nonneg _)
  let t : ℝ := C/(-a m)+1
  have ht : 0<t := by dsimp [t]; have := div_nonneg hC (neg_nonneg.mpr ha.le); linarith
  have ht1 : 1≤t := by dsimp [t]; have := div_nonneg hC (neg_nonneg.mpr ha.le); linarith
  have hCt : C+t*a m<0 := by
    dsimp [t]
    have hdiv : (C/(-a m))*(-a m)=C := div_mul_cancel₀ _ (by linarith)
    nlinarith
  have hbound : t*(∑ e∈S.erase m,a e*t^e) ≤ C*t^m := by
    dsimp [C]
    rw [Finset.mul_sum,Finset.sum_mul]
    apply Finset.sum_le_sum
    intro e he
    have hne := (Finset.mem_erase.mp he).1
    have heS := (Finset.mem_erase.mp he).2
    by_cases hpos : 0<a e
    · have hlt : e<m := by
        by_contra hh
        exact (not_lt_of_ge (H e heS (by omega))) hpos
      have hp := pow_le_pow_right₀ ht1 (show e+1≤m by omega)
      rw [pow_succ] at hp
      rw [abs_of_pos hpos]
      nlinarith [mul_le_mul_of_nonneg_left hp hpos.le]
    · exact le_trans (mul_nonpos_of_nonneg_of_nonpos ht.le (mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hpos) (pow_nonneg ht.le _))) (by positivity)
  have hnon := h t ht
  rw [← Finset.sum_erase_add S (fun e=>a e*t^e) hm] at hnon
  have hh := mul_nonneg ht.le hnon
  have hp : 0<t^m := pow_pos ht _
  nlinarith [mul_neg_of_neg_of_pos hCt hp]

theorem positive_below (S : Finset ℕ) (a : ℕ→ℝ) (m : ℕ)
    (hm : m∈S) (ha : a m<0)
    (h : ∀ t : ℝ, 0<t → 0≤∑ e∈S,a e*t^e) :
    ∃ e∈S,e<m ∧ 0<a e := by
  by_contra H
  push Not at H
  let C : ℝ := ∑ e∈S.erase m,|a e|
  have hC : 0≤C := Finset.sum_nonneg (fun e _=>abs_nonneg _)
  let t : ℝ := min (1/2) ((-a m)/(2*(C+1)))
  have ht : 0<t := lt_min (by norm_num) (div_pos (neg_pos.mpr ha) (by positivity))
  have ht1 : t≤1 := (min_le_left _ _).trans (by norm_num)
  have hCt : C*t+a m<0 := by
    have hle : t≤(-a m)/(2*(C+1)) := min_le_right _ _
    have hmul := (le_div_iff₀ (show 0<2*(C+1) by positivity)).mp hle
    nlinarith
  have hbound : (∑ e∈S.erase m,a e*t^e) ≤ C*t^(m+1) := by
    dsimp [C]
    rw [Finset.sum_mul]
    apply Finset.sum_le_sum
    intro e he
    have hne := (Finset.mem_erase.mp he).1
    have heS := (Finset.mem_erase.mp he).2
    by_cases hpos : 0<a e
    · have hlt : m<e := by
        by_contra hh
        exact (not_lt_of_ge (H e heS (by omega))) hpos
      exact (mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one ht.le ht1 (show m+1≤e by omega)) hpos.le).trans_eq (by rw [abs_of_pos hpos])
    · exact le_trans (mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hpos) (pow_nonneg ht.le _)) (by positivity)
  have hnon := h t ht
  rw [← Finset.sum_erase_add S (fun e=>a e*t^e) hm] at hnon
  rw [pow_succ] at hbound
  have hp : 0<t^m := pow_pos ht _
  nlinarith [mul_neg_of_neg_of_pos hCt hp]

end LL

namespace LL
open BigOperators Finset Polynomial

theorem residue_positive_above (n l m : ℕ) (hl : 0<l) (hln : l≤n)
    (p : Polynomial ℝ) (hp : Preserver (Fin n) p) (hm : p.coeff m<0) :
    ∃ e, m<e ∧ Nat.ModEq l m e ∧ 0<p.coeff e := by
  let S := p.support.filter (fun e=>Nat.ModEq l m e)
  have hmem : m∈S := by simp [S,mem_support_iff,ne_of_lt hm,Nat.ModEq]
  have hnon (t : ℝ) (ht : 0<t) : 0≤∑ e∈S,p.coeff e*t^e := by
    rw [show S=p.support.filter (fun e=>Nat.ModEq l m e) from rfl,Finset.sum_filter]
    exact cycle_residue_nonneg n l m hl hln p hp t ht.le
  obtain ⟨e,he,he',hepos⟩ := positive_above S p.coeff m hmem hm hnon
  exact ⟨e,he',(Finset.mem_filter.mp he).2,hepos⟩

theorem residue_positive_below (n l m : ℕ) (hl : 0<l) (hln : l≤n)
    (p : Polynomial ℝ) (hp : Preserver (Fin n) p) (hm : p.coeff m<0) :
    ∃ e, e<m ∧ Nat.ModEq l e m ∧ 0<p.coeff e := by
  let S := p.support.filter (fun e=>Nat.ModEq l m e)
  have hmem : m∈S := by simp [S,mem_support_iff,ne_of_lt hm,Nat.ModEq]
  have hnon (t : ℝ) (ht : 0<t) : 0≤∑ e∈S,p.coeff e*t^e := by
    rw [show S=p.support.filter (fun e=>Nat.ModEq l m e) from rfl,Finset.sum_filter]
    exact cycle_residue_nonneg n l m hl hln p hp t ht.le
  obtain ⟨e,he,he',hepos⟩ := positive_below S p.coeff m hmem hm hnon
  exact ⟨e,he',(Finset.mem_filter.mp he).2.symm,hepos⟩

def SignPattern (E F : Finset ℕ) (p : Polynomial ℝ) : Prop :=
  ∀ m, (0<p.coeff m ↔ m∈E) ∧ (p.coeff m<0 ↔ m∈F)

theorem signedPoly_signs (E F : Finset ℕ) (c b : ℕ→ℝ)
    (hdisj : Disjoint E F) (hc : ∀ e∈E,0<c e) (hb : ∀ m∈F,0<b m) :
    SignPattern E F (signedPoly E F c b) := by
  intro m
  rw [signedPoly_coeff]
  by_cases he : m∈E
  · have hf : m∉F := Finset.disjoint_left.mp hdisj he
    simp [he,hf,hc m he,not_lt_of_ge (hc m he).le]
  · by_cases hf : m∈F
    · simp [he,hf,hb m hf,not_lt_of_ge (hb m hf).le]
    · simp [he,hf]

theorem exact_sign_pattern (n : ℕ) (hn : 0<n) (E F : Finset ℕ)
    (hdisj : Disjoint E F) (hinit : ∀ k<n,k∈E) :
    (∃ p : Polynomial ℝ,Preserver (Fin n) p ∧ SignPattern E F p) ↔
      ∀ m∈F,Residue n m E := by
  constructor
  · rintro ⟨p,hp,hs⟩ m hm l hl hln
    obtain ⟨e,he,hmod,hpos⟩ := residue_positive_above n l m hl hln p hp ((hs m).2.mpr hm)
    exact ⟨e,(hs e).1.mp hpos,he,hmod⟩
  · intro h
    obtain ⟨b,hb,hpres⟩ := sufficient_prescribed (V:=Fin n) E F (fun _=>1)
      (by simpa using hn) (by simp) (by simpa using hinit) (by simpa using h)
    exact ⟨signedPoly E F (fun _=>1) b,hpres,signedPoly_signs E F _ b hdisj (by simp) hb⟩

theorem neg_coeff_middle (n d : ℕ) (hn : 0<n) (p : Polynomial ℝ)
    (hp : Preserver (Fin n) p) (hd : p.natDegree≤d)
    {m : ℕ} (hm : p.coeff m<0) :
    n≤m ∧ m+n≤d := by
  obtain ⟨e,he,hmod,hpos⟩ := residue_positive_below n n m hn le_rfl p hp hm
  obtain ⟨f,hf,hmod',hfpos⟩ := residue_positive_above n n m hn le_rfl p hp hm
  obtain ⟨q,hq⟩ := (Nat.modEq_iff_dvd' he.le).mp hmod
  obtain ⟨r,hr⟩ := (Nat.modEq_iff_dvd' hf.le).mp hmod'
  have hq0 : 0<q := by
    by_contra h
    have hz : q=0 := by omega
    rw [hz,mul_zero] at hq
    omega
  have hr0 : 0<r := by
    by_contra h
    have hz : r=0 := by omega
    rw [hz,mul_zero] at hr
    omega
  have hq1 : n≤n*q := by simpa using Nat.mul_le_mul_left n hq0
  have hr1 : n≤n*r := by simpa using Nat.mul_le_mul_left n hr0
  have hfd := (le_natDegree_of_ne_zero (ne_of_gt hfpos)).trans hd
  omega

def negatives (p : Polynomial ℝ) : Finset ℕ := p.support.filter (fun m=>p.coeff m<0)

theorem mem_negatives (p : Polynomial ℝ) (m : ℕ) :
    m∈negatives p ↔ p.coeff m<0 := by
  unfold negatives; rw [Finset.mem_filter,mem_support_iff]
  exact ⟨fun h=>h.2,fun h=>⟨ne_of_lt h,h⟩⟩

theorem sharp_upper_count (n d : ℕ) (hn : 0<n) (p : Polynomial ℝ)
    (hp : Preserver (Fin n) p) (hd : p.natDegree≤d) :
    (negatives p).card ≤ d+1-2*n := by
  by_cases h : 2*n≤d
  · have hsub : negatives p ⊆ Finset.Icc n (d-n) := by
      intro m hm
      have H := neg_coeff_middle n d hn p hp hd ((mem_negatives p m).mp hm)
      rw [Finset.mem_Icc]; omega
    have := Finset.card_le_card hsub
    rw [Nat.card_Icc] at this
    omega
  · have he : negatives p=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro m hm
      have := neg_coeff_middle n d hn p hp hd ((mem_negatives p m).mp hm)
      omega
    simp [he]

theorem last_block_residue (n d m l : ℕ) (hm : m+n≤d) (hl : 0<l) (hln : l≤n) :
    ∃ e, d-n<e ∧ e≤d ∧ m<e ∧ Nat.ModEq l m e := by
  let e := d-(d-m)%l
  have hmod := Nat.mod_lt (d-m) hl
  have hmd := Nat.mod_add_div (d-m) l
  have he : m≤e := by dsimp [e]; omega
  refine ⟨e,by dsimp [e]; omega,by dsimp [e]; omega,by dsimp [e]; omega,?_⟩
  apply (Nat.modEq_iff_dvd' he).mpr
  exact ⟨(d-m)/l,by dsimp [e]; omega⟩

theorem all_middle_signs (n d : ℕ) (hn : 0<n) (E F : Finset ℕ)
    (hdisj : Disjoint E F) (hinit : ∀ k<n,k∈E)
    (hfinal : ∀ e, d-n<e → e≤d → e∈E)
    (hF : ∀ m∈F,m+n≤d) :
    ∃ p : Polynomial ℝ, Preserver (Fin n) p ∧ SignPattern E F p := by
  apply (exact_sign_pattern n hn E F hdisj hinit).mpr
  intro m hm l hl hln
  obtain ⟨e,he,hd,hm',hmod⟩ := last_block_residue n d m l (hF m hm) hl hln
  exact ⟨e,hfinal e he hd,hm',hmod⟩

end LL

namespace LL
open BigOperators Finset Polynomial

theorem pattern_degree_bound (E F : Finset ℕ) (p : Polynomial ℝ) (hs : SignPattern E F p)
    (d : ℕ) (hE : ∀ e∈E,e≤d) (hF : ∀ m∈F,m≤d) : p.natDegree≤d := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro m hm
  by_contra H
  rcases lt_or_gt_of_ne H with hneg|hpos
  · have := hF m ((hs m).2.mp hneg); omega
  · have := hE m ((hs m).1.mp hpos); omega

theorem sharp_count_attained (n d : ℕ) (hn : 0<n) :
    ∃ p : Polynomial ℝ,Preserver (Fin n) p ∧ p.natDegree=d ∧
      (negatives p).card=d+1-2*n := by
  by_cases h : 2*n≤d
  · let E := Finset.range n ∪ Finset.Icc (d-n+1) d
    let F := Finset.Icc n (d-n)
    have hdisj : Disjoint E F := by
      apply Finset.disjoint_left.mpr
      intro m hm hf
      simp [E,F,Finset.mem_Icc] at hm hf
      omega
    have hinit : ∀ k<n,k∈E := by intro k hk; simp [E,hk]
    have hfinal : ∀ e, d-n<e → e≤d → e∈E := by
      intro e he hd; simp only [E,Finset.mem_union,Finset.mem_range,Finset.mem_Icc]; omega
    have hF : ∀ m∈F,m+n≤d := by intro m hm; simp [F] at hm; omega
    obtain ⟨p,hp,hs⟩ := all_middle_signs n d hn E F hdisj hinit hfinal hF
    have hd' : p.natDegree≤d := by
      apply pattern_degree_bound E F p hs d
      · intro m hm; simp [E] at hm; omega
      · intro m hm; have := hF m hm; omega
    have hdeg : d≤p.natDegree := by
      apply le_natDegree_of_ne_zero
      exact ne_of_gt ((hs d).1.mpr (hfinal d (by omega) le_rfl))
    have hneg : negatives p=F := by ext m; exact (mem_negatives p m).trans (hs m).2
    refine ⟨p,hp,le_antisymm hd' hdeg,?_⟩
    rw [hneg,show F=Finset.Icc n (d-n) from rfl,Nat.card_Icc]
    omega
  · let p : Polynomial ℝ := X^d
    have hp : Preserver (Fin n) p := by
      intro A hA i j
      rw [show p=X^d from rfl,aeval_X_pow]
      exact pow_entry_nonneg A hA d i j
    have hd' : p.natDegree=d := natDegree_X_pow d
    have hc := sharp_upper_count n d hn p hp hd'.le
    exact ⟨p,hp,hd',by omega⟩

theorem sharp_maximum_count (n d : ℕ) (hn : 0<n) :
    (∀ p : Polynomial ℝ, Preserver (Fin n) p → p.natDegree≤d →
      (negatives p).card≤d+1-2*n) ∧
      ∃ p : Polynomial ℝ,Preserver (Fin n) p ∧ p.natDegree=d ∧
        (negatives p).card=d+1-2*n :=
  ⟨fun p hp hd=>sharp_upper_count n d hn p hp hd,sharp_count_attained n d hn⟩

end LL

namespace LL
open BigOperators Finset Polynomial

theorem exact_sign_pattern_prescribed (n : ℕ) (hn : 0<n) (E F : Finset ℕ)
    (hdisj : Disjoint E F) (hinit : ∀ k<n,k∈E)
    (c : ℕ→ℝ) (hc : ∀ e∈E,0<c e) :
    (∃ p : Polynomial ℝ,Preserver (Fin n) p ∧ SignPattern E F p ∧
       ∀ e∈E,p.coeff e=c e) ↔ ∀ m∈F,Residue n m E := by
  constructor
  · rintro ⟨p,hp,hs,_⟩
    exact (exact_sign_pattern n hn E F hdisj hinit).mp ⟨p,hp,hs⟩
  · intro h
    obtain ⟨b,hb,hpres⟩ := sufficient_prescribed (V:=Fin n) E F c
      (by simpa using hn) hc (by simpa using hinit) (by simpa using h)
    refine ⟨signedPoly E F c b,hpres,signedPoly_signs E F c b hdisj hc hb,?_⟩
    intro e he
    have hF : e∉F := Finset.disjoint_left.mp hdisj he
    simp [signedPoly_coeff,he,hF]

theorem all_middle_signs_exact_degree (n d : ℕ) (hn : 0<n) (hnd : 2*n≤d)
    (E F : Finset ℕ) (hdisj : Disjoint E F)
    (hinit : ∀ k<n,k∈E)
    (hfinal : ∀ e, d-n<e → e≤d → e∈E)
    (hE : ∀ e∈E,e≤d) (hF : ∀ m∈F,m+n≤d) :
    ∃ p : Polynomial ℝ,Preserver (Fin n) p ∧ SignPattern E F p ∧ p.natDegree=d := by
  obtain ⟨p,hp,hs⟩ := all_middle_signs n d hn E F hdisj hinit hfinal hF
  have hd : p.natDegree≤d := pattern_degree_bound E F p hs d hE (fun m hm=>by have := hF m hm; omega)
  have hd' : d≤p.natDegree := le_natDegree_of_ne_zero
    (ne_of_gt ((hs d).1.mpr (hfinal d (by omega) le_rfl)))
  exact ⟨p,hp,hs,le_antisymm hd hd'⟩

end LL

#print axioms LL.finish_append
#print axioms LL.wt_append
#print axioms LL.finish_snoc
#print axioms LL.wt_nonneg
#print axioms LL.repeat_cycle
#print axioms LL.insert_cycle
#print axioms LL.erase_one
#print axioms LL.erase_to_simple
#print axioms LL.residue_multiple
#print axioms LL.walk_dominated
#print axioms LL.mem_allWalks
#print axioms LL.walks_disjoint
#print axioms LL.card_allWalks
#print axioms LL.endWt_nonneg
#print axioms LL.endWt_cons
#print axioms LL.pow_walk_sum
#print axioms LL.pow_entry_nonneg
#print axioms LL.walk_le_power
#print axioms LL.power_bound
#print axioms LL.signedPoly_coeff
#print axioms LL.signedPoly_eval
#print axioms LL.sufficient_prescribed
#print axioms LL.cycleMatrix_nonneg
#print axioms LL.cycleMatrix_pow
#print axioms LL.aeval_support
#print axioms LL.cycle_residue_nonneg
#print axioms LL.positive_above
#print axioms LL.positive_below
#print axioms LL.residue_positive_above
#print axioms LL.residue_positive_below
#print axioms LL.signedPoly_signs
#print axioms LL.exact_sign_pattern
#print axioms LL.neg_coeff_middle
#print axioms LL.mem_negatives
#print axioms LL.sharp_upper_count
#print axioms LL.last_block_residue
#print axioms LL.all_middle_signs
#print axioms LL.pattern_degree_bound
#print axioms LL.sharp_count_attained
#print axioms LL.sharp_maximum_count
#print axioms LL.exact_sign_pattern_prescribed
#print axioms LL.all_middle_signs_exact_degree
