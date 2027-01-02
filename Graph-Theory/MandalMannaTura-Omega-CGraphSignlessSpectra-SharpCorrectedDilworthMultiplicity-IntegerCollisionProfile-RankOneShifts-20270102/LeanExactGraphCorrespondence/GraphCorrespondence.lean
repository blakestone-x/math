import QuotientBound
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
open scoped Matrix BigOperators
namespace CGraphActual
open CGraphSeq CGraphQuotient CGraphHalf
noncomputable section
abbrev V (k : ℕ) (a b : ℕ→ℕ) := Σ i : Fin (2*k), Fin (α a b i.val)
def graph (k : ℕ) (a b : ℕ→ℕ) : SimpleGraph (V k a b) where
  Adj u v := u≠v ∧ (if u.1=v.1 then u.1.val%2=0 else (max u.1.val v.1.val)%2=1)
  symm := by
    intro u v hv
    rcases hv with ⟨hne,h⟩
    refine ⟨Ne.symm hne,?_⟩
    by_cases he : u.1=v.1
    · simpa [he] using h
    · simpa [he,Ne.symm he,max_comm] using h
  loopless := ⟨by intro u; simp⟩
instance (k : ℕ) (a b : ℕ→ℕ) : DecidableRel (graph k a b).Adj := fun u v =>
  inferInstanceAs (Decidable (u≠v ∧ (if u.1=v.1 then u.1.val%2=0 else (max u.1.val v.1.val)%2=1)))
def countCell (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) (j : Fin (2*k)) : ℕ :=
  ∑ t : Fin (α a b j.val), if (graph k a b).Adj u ⟨j,t⟩ then 1 else 0
theorem countCell_formula (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) (j : Fin (2*k)) :
    countCell k a b u j =
      if u.1=j then (if j.val%2=0 then α a b j.val-1 else 0)
      else if (max u.1.val j.val)%2=1 then α a b j.val else 0 := by
  rcases u with ⟨i,t⟩
  by_cases he : i=j
  · subst j
    by_cases hpar : i.val%2=0
    · simp [countCell,graph,hpar]
      calc
        (∑ x : Fin (α a b i.val), if t=x then (0:ℕ) else 1) = ∑ x, if t≠x then 1 else 0 := by
          apply Finset.sum_congr rfl
          intro x hx
          by_cases h : t=x <;> simp [h]
        _ = _ := by
          rw [Finset.sum_boole,Finset.filter_ne,Finset.card_erase_of_mem (Finset.mem_univ t)]
          simp
    · simp [countCell,graph,hpar]
  · have hne (q : Fin (α a b j.val)) : (⟨i,t⟩ : V k a b) ≠ ⟨j,q⟩ :=
      fun h' => he (congrArg Sigma.fst h')
    by_cases hpar : (max i.val j.val)%2=1 <;>
      simp [countCell,graph,he,hne,hpar]
theorem degree_sum_cells (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) :
    (graph k a b).degree u = ∑ j : Fin (2*k), countCell k a b u j := by
  calc
    (graph k a b).degree u = ∑ v : V k a b, if (graph k a b).Adj u v then 1 else 0 := by
      simpa using (SimpleGraph.degree_eq_sum_if_adj (R:=ℕ) (graph k a b) u)
    _ = _ := by rw [Fintype.sum_sigma]; rfl
def interleave (k : ℕ) : Fin k ⊕ Fin k ≃ Fin (2*k) where
  toFun := Sum.elim oddIndex evenIndex
  invFun i := if i.val%2=0 then Sum.inl ⟨i.val/2,by omega⟩ else Sum.inr ⟨i.val/2,by omega⟩
  left_inv i := by
    cases i with
    | inl i =>
      simp [oddIndex]
    | inr i =>
      simp [evenIndex]
      congr 1
      omega
  right_inv i := by
    by_cases h : i.val%2=0
    · simp only [h,if_pos,Sum.elim_inl,oddIndex]
      apply Fin.ext
      change 2*(i.val/2)=i.val
      omega
    · simp only [h]
      apply Fin.ext
      change 2*(i.val/2)+1=i.val
      omega
theorem α_odd (a b : ℕ→ℕ) {k : ℕ} (p : Fin k) :
    α a b (oddIndex p).val=a p.val := by simp [α,oddIndex]
theorem α_even (a b : ℕ→ℕ) {k : ℕ} (p : Fin k) :
    α a b (evenIndex p).val=b p.val := by
  simp [α,evenIndex,show (2*p.val+1)/2=p.val by omega]
theorem pre_fin (f : ℕ→ℕ) (k p : ℕ) (hp : p≤k) :
    (∑ q : Fin k, if q.val < p then f q.val else 0)=pre f p := by
  unfold pre
  rw [Fin.sum_univ_eq_sum_range (fun q : ℕ => if q<p then f q else 0)]
  rw [← Finset.sum_filter]
  congr 1
  ext i
  simp
  omega
theorem pre_total (f : ℕ→ℕ) (k : ℕ) : (∑ q : Fin k, f q.val)=pre f k := by
  rw [Fin.sum_univ_eq_sum_range]
  rfl
theorem tail_fin (f : ℕ→ℕ) (k p : ℕ) (hp : p≤k) :
    (∑ q : Fin k, if p ≤ q.val then f q.val else 0)=pre f k-pre f p := by
  have he : (∑ q : Fin k, f q.val) =
      (∑ q : Fin k, if q.val < p then f q.val else 0)+(∑ q : Fin k, if p ≤ q.val then f q.val else 0) := by
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro q hq
    by_cases h : q.val < p <;> simp [h,show (p ≤ q.val) ↔ ¬q.val < p by omega]
  rw [pre_fin f k p hp,pre_total] at he
  omega
theorem except_fin (f : ℕ→ℕ) (k : ℕ) (p : Fin k) :
    (∑ q : Fin k, if q≠p then f q.val else 0)=pre f k-f p.val := by
  have he : (∑ q : Fin k, f q.val) =
      (∑ q : Fin k, if q≠p then f q.val else 0)+f p.val := by
    have he' : (∑ q : Fin k, if q=p then f q.val else 0)=f p.val := by simp
    rw [←he',←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro q hq
    by_cases h : q=p <;> simp [h]
  rw [pre_total] at he
  omega
theorem count_odd_odd (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) (p q : Fin k)
    (hu : u.1=oddIndex p) :
    countCell k a b u (oddIndex q) = if q=p then a p.val-1 else 0 := by
  rw [countCell_formula,hu]
  by_cases he : q=p
  · subst q
    simp [oddIndex,α]
  · have hne : p.val≠q.val := fun h=>he (Fin.ext h.symm)
    simp [oddIndex,he,show (2*p.val)≠2*q.val by omega]
theorem count_odd_even (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) (p q : Fin k)
    (hu : u.1=oddIndex p) :
    countCell k a b u (evenIndex q) = if p.val ≤ q.val then b q.val else 0 := by
  rw [countCell_formula,hu]
  have hne : 2*p.val≠2*q.val+1 := by omega
  by_cases hl : p.val ≤ q.val
  · simp [oddIndex,evenIndex,hne,hl,α,show (2*q.val+1)/2=q.val by omega,max_eq_right (show 2*p.val ≤ 2*q.val+1 by omega)]
  · simp [oddIndex,evenIndex,hne,hl,max_eq_left (show 2*q.val+1 ≤ 2*p.val by omega)]
theorem count_even_odd (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) (p q : Fin k)
    (hu : u.1=evenIndex p) :
    countCell k a b u (oddIndex q) = if q.val ≤ p.val then a q.val else 0 := by
  rw [countCell_formula,hu]
  have hne : 2*p.val+1≠2*q.val := by omega
  by_cases hl : q.val ≤ p.val
  · simp [oddIndex,evenIndex,hne,hl,α,max_eq_left (show 2*q.val ≤ 2*p.val+1 by omega)]
  · simp [oddIndex,evenIndex,hne,hl,max_eq_right (show 2*p.val+1 ≤ 2*q.val by omega)]
theorem count_even_even (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) (p q : Fin k)
    (hu : u.1=evenIndex p) :
    countCell k a b u (evenIndex q) = if q≠p then b q.val else 0 := by
  rw [countCell_formula,hu]
  by_cases he : q=p
  · subst q
    simp [evenIndex]
  · have hne : p.val≠q.val := fun h=>he (Fin.ext h.symm)
    by_cases hl : p.val ≤ q.val
    · simp [evenIndex,α,he,hne,show (2*q.val+1)/2=q.val by omega,max_eq_right (show 2*p.val+1 ≤ 2*q.val+1 by omega)]
    · simp [evenIndex,α,he,hne,show (2*q.val+1)/2=q.val by omega,max_eq_left (show 2*q.val+1 ≤ 2*p.val+1 by omega)]
theorem degree_odd (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) (p : Fin k)
    (hu : u.1=oddIndex p) :
    (graph k a b).degree u = a p.val-1+(pre b k-pre b p.val) := by
  rw [degree_sum_cells,←Equiv.sum_comp (interleave k),Fintype.sum_sum_type]
  change (∑ q : Fin k,countCell k a b u (oddIndex q))+(∑ q : Fin k,countCell k a b u (evenIndex q))=_
  simp_rw [count_odd_odd k a b u p _ hu,count_odd_even k a b u p _ hu]
  rw [tail_fin b k p.val p.isLt.le]
  simp
theorem degree_even (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) (p : Fin k)
    (hu : u.1=evenIndex p) :
    (graph k a b).degree u = pre a (p.val+1)+(pre b k-b p.val) := by
  rw [degree_sum_cells,←Equiv.sum_comp (interleave k),Fintype.sum_sum_type]
  change (∑ q : Fin k,countCell k a b u (oddIndex q))+(∑ q : Fin k,countCell k a b u (evenIndex q))=_
  simp_rw [count_even_odd k a b u p _ hu,count_even_even k a b u p _ hu]
  rw [except_fin b k p]
  have hh (q : Fin k) : (q.val ≤ p.val) ↔ q.val < p.val+1 := by omega
  simp_rw [hh]
  rw [pre_fin a k (p.val+1) (by omega)]
def liftConst (k : ℕ) (a b : ℕ→ℕ) (v : Fin (2*k)→ℝ) : V k a b→ℝ :=
  fun u => v u.1
theorem quotient_cellRow (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (_hb : ∀ p<k,0 < b p)
    (s : ℝ) (u : V k a b) (j : Fin (2*k)) :
    quotient k a b s u.1 j =
      (if u.1=j then ((graph k a b).degree u:ℝ) else 0)+(countCell k a b u j:ℝ)+s*(α a b j.val:ℝ) := by
  by_cases he : u.1=j
  · subst j
    let p : Fin k := ⟨u.1.val/2,by have := u.1.isLt; omega⟩
    by_cases hp : u.1.val%2=0
    · have hu : u.1=oddIndex p := Fin.ext (by dsimp [oddIndex,p]; omega)
      have hapos : 1≤a p.val := ha _ p.isLt
      have hpre : pre b p.val≤pre b k := pre_mono b p.isLt.le
      rw [degree_odd k a b u p hu,countCell_formula,hu]
      norm_num [quotient,z,α,g,h,oddIndex,Nat.cast_sub hapos,Nat.cast_sub hpre]
      ring
    · have hu : u.1=evenIndex p := Fin.ext (by dsimp [evenIndex,p]; omega)
      have hbp : b p.val≤pre b k := by
        have hh := pre_mono b (show p.val+1≤k by omega)
        rw [pre_succ] at hh
        omega
      rw [degree_even k a b u p hu,countCell_formula,hu]
      norm_num [quotient,z,α,g,h,evenIndex,Nat.cast_sub hbp,show (2*p.val+1)/2=p.val by omega]
      ring
  · rw [countCell_formula]
    by_cases hp : (max u.1.val j.val)%2=1
    · have hn : (max u.1.val j.val)%2≠0 := by omega
      simp [quotient,g,h,he,hp]
      ring
    · have hn : (max u.1.val j.val)%2=0 := by omega
      simp [quotient,g,h,he,hn]
      ring
def shiftedGraph (k : ℕ) (a b : ℕ→ℕ) (s : ℝ) : Matrix (V k a b) (V k a b) ℝ :=
  (graph k a b).degMatrix ℝ+(graph k a b).adjMatrix ℝ+s • Matrix.of (fun _ _=> (1:ℝ))
theorem adjacency_lift (k : ℕ) (a b : ℕ→ℕ) (v : Fin (2*k)→ℝ) (u : V k a b) :
    ((graph k a b).adjMatrix ℝ*ᵥliftConst k a b v) u =
    ∑ j : Fin (2*k), (countCell k a b u j:ℝ)*v j := by
  change (∑ p : V k a b, (graph k a b).adjMatrix ℝ u p * v p.1)=_
  rw [Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro j hj
  change (∑ t : Fin (α a b j.val), (graph k a b).adjMatrix ℝ u ⟨j,t⟩ * v j)=_
  rw [←Finset.sum_mul]
  congr 1
  unfold countCell
  simp only [SimpleGraph.adjMatrix_apply]
  exact_mod_cast rfl
theorem ones_lift (k : ℕ) (a b : ℕ→ℕ) (v : Fin (2*k)→ℝ) (u : V k a b) :
    ((Matrix.of (fun _ _=>1) : Matrix (V k a b) (V k a b) ℝ)*ᵥliftConst k a b v) u =
    ∑ j : Fin (2*k), (α a b j.val:ℝ)*v j := by
  change (∑ p : V k a b, (1:ℝ)*v p.1)=_
  rw [Fintype.sum_sigma]
  simp [nsmul_eq_mul]
theorem quotient_action (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (s : ℝ) (v : Fin (2*k)→ℝ) :
    shiftedGraph k a b s*ᵥliftConst k a b v =
      liftConst k a b (quotient k a b s*ᵥv) := by
  funext u
  change (shiftedGraph k a b s*ᵥliftConst k a b v) u=(quotient k a b s*ᵥv) u.1
  rw [shiftedGraph,Matrix.add_mulVec,Matrix.add_mulVec,Matrix.smul_mulVec]
  simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  rw [adjacency_lift,ones_lift]
  simp only [SimpleGraph.degMatrix,Matrix.mulVec_diagonal,liftConst]
  unfold Matrix.mulVec dotProduct
  simp_rw [quotient_cellRow k a b ha hb s u, add_mul,Finset.sum_add_distrib, mul_assoc,←Finset.mul_sum]
  simp
def vicinal (k : ℕ) (a b : ℕ→ℕ) (u v : V k a b) : Prop :=
  ∀ w, w≠v → (graph k a b).Adj u w → (graph k a b).Adj v w
theorem adjacent_earlier (k : ℕ) (a b : ℕ→ℕ) (u v : V k a b)
    (h : u.1.val < v.1.val) : (graph k a b).Adj u v ↔ v.1.val%2=1 := by
  have hne : u.1≠v.1 := fun e=>by rw [e] at h; omega
  have huv : u≠v := fun e=>hne (congrArg Sigma.fst e)
  simp [graph,huv,hne,max_eq_right h.le]
theorem adjacent_same (k : ℕ) (a b : ℕ→ℕ) (u v : V k a b)
    (h : u.1=v.1) (hne : u≠v) : (graph k a b).Adj u v ↔ u.1.val%2=0 := by simp [graph,h,hne]
theorem same_cell_vicinal (k : ℕ) (a b : ℕ→ℕ) (u v : V k a b)
    (h : u.1=v.1) : vicinal k a b u v := by
  intro w hw hu
  rcases hu with ⟨_,hh⟩
  exact ⟨hw.symm,by simpa [h] using hh⟩
theorem later_small_comparable (k : ℕ) (a b : ℕ→ℕ) (u v : V k a b)
    (h : u.1.val < v.1.val) (hs : v.1.val=1 ∨ α a b v.1.val=1) :
    vicinal k a b u v ∨ vicinal k a b v u := by
  have hsame (w : V k a b) (he : w.1=v.1) (ha : α a b v.1.val=1) : w=v := by
    rcases w with ⟨w,p⟩
    rcases v with ⟨v,q⟩
    dsimp at he ha
    subst w
    have hp : p.val=0 := by have := p.isLt; omega
    have hq : q.val=0 := by have := q.isLt; omega
    exact congrArg (Sigma.mk v) (Fin.ext (hp.trans hq.symm))
  rcases hs with h1|h1
  · right
    intro w hwu hvw
    by_cases hlt : w.1.val < v.1.val
    · have he : w.1=u.1 := Fin.ext (by omega)
      exact (adjacent_same k a b u w he.symm hwu.symm).mpr (by omega)
    · by_cases he : w.1=v.1
      · have hn : v≠w := (graph k a b).ne_of_adj hvw
        have hp := (adjacent_same k a b v w he.symm hn).mp hvw
        omega
      · have hgt : v.1.val < w.1.val := by have hne := fun h' => he (Fin.ext h'); omega
        exact (adjacent_earlier k a b u w (by omega)).mpr ((adjacent_earlier k a b v w hgt).mp hvw)
  · by_cases hpar : v.1.val%2=0
    · right
      intro w hwu hvw
      by_cases hlt : w.1.val < v.1.val
      · have hp := (adjacent_earlier k a b w v hlt).mp hvw.symm
        omega
      · by_cases he : w.1=v.1
        · have hwv := hsame w he h1
          subst w
          exact False.elim ((graph k a b).ne_of_adj hvw rfl)
        · have hgt : v.1.val < w.1.val := by have hne := fun h' => he (Fin.ext h'); omega
          exact (adjacent_earlier k a b u w (by omega)).mpr ((adjacent_earlier k a b v w hgt).mp hvw)
    · left
      intro w hwv huw
      by_cases hlt : w.1.val < v.1.val
      · exact ((adjacent_earlier k a b w v hlt).mpr (by omega)).symm
      · by_cases he : w.1=v.1
        · exact False.elim (hwv (hsame w he h1))
        · have hgt : v.1.val < w.1.val := by have hne := fun h' => he (Fin.ext h'); omega
          exact (adjacent_earlier k a b v w hgt).mpr ((adjacent_earlier k a b u w (by omega)).mp huw)
def rep (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (i : Fin (2*k)) : V k a b := ⟨i,⟨0,α_pos k a b ha hb i.val i.isLt⟩⟩
theorem later_large_incomparable (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (u v : V k a b) (h : u.1.val < v.1.val) (hj : 2 ≤ v.1.val) (hlarge : 2 ≤ α a b v.1.val) :
    ¬vicinal k a b u v ∧ ¬vicinal k a b v u := by
  let r : Fin (α a b v.1.val) := ⟨if v.2.val=0 then 1 else 0,by split <;> omega⟩
  let w : V k a b := ⟨v.1,r⟩
  have hwv : w≠v := by
    intro he
    have hh : r=v.2 := by
      exact eq_of_heq (Sigma.ext_iff.mp he).2
    have heq := congrArg Fin.val hh
    dsimp [r] at heq
    split at heq <;> omega
  have hwu : w≠u := fun he => by have hh := congrArg (fun z : V k a b => z.1.val) he; dsimp [w] at hh; omega
  let j : Fin (2*k) := ⟨v.1.val-1,by omega⟩
  let l : Fin (2*k) := if u.1=j then ⟨0,by omega⟩ else j
  let t : V k a b := rep k a b ha hb l
  have htl : t.1=l := rfl
  have hlt : l.val < v.1.val := by
    by_cases he : u.1=j
    · simp [l,he]; omega
    · simp [l,he,j]; omega
  have htne : t≠u := by
    intro he
    have hh : l=u.1 := congrArg Sigma.fst he
    by_cases heq : u.1=j
    · have hh' := congrArg Fin.val hh
      have hzero : l.val=0 := by simp [l,heq]
      have h' : u.1.val=v.1.val-1 := congrArg Fin.val heq
      omega
    · have hl : l=j := by simp [l,heq]
      exact heq (hh.symm.trans hl)
  have htv : t≠v := fun he=>by have hh := congrArg (fun z : V k a b => z.1.val) he; change l.val=v.1.val at hh; omega
  have hut : (graph k a b).Adj u t ↔ v.1.val%2=0 := by
    by_cases heq : u.1=j
    · have hl : l.val=0 := by simp [l,heq]
      have huval : u.1.val=v.1.val-1 := congrArg Fin.val heq
      rw [SimpleGraph.adj_comm]
      rw [adjacent_earlier k a b t u (by change l.val < u.1.val; omega)]
      omega
    · have hl : l.val=v.1.val-1 := by simp [l,heq,j]
      have hne : u.1.val≠j.val := fun he => heq (Fin.ext he)
      rw [adjacent_earlier k a b u t (by change u.1.val < l.val; dsimp [j] at hne; omega)]
      omega
  have hvt : (graph k a b).Adj v t ↔ v.1.val%2=1 := by
    rw [SimpleGraph.adj_comm]
    exact adjacent_earlier k a b t v hlt
  have huw : (graph k a b).Adj u w ↔ v.1.val%2=1 := adjacent_earlier k a b u w h
  have hvw : (graph k a b).Adj v w ↔ v.1.val%2=0 :=
    adjacent_same k a b v w rfl hwv.symm
  constructor
  · intro hv
    by_cases hp : v.1.val%2=0
    · have hh := hvt.mp (hv t htv (hut.mpr hp))
      omega
    · have hh := hv w hwv (huw.mpr (by omega))
      exact hp (hvw.mp hh)
  · intro hv
    by_cases hp : v.1.val%2=0
    · have hh := huw.mp (hv w hwu (hvw.mpr hp))
      omega
    · have hh := hv t htne (hvt.mpr (by omega))
      exact hp (hut.mp hh)
def antichain (k : ℕ) (a b : ℕ→ℕ) (S : Finset (V k a b)) : Prop :=
  ∀ u∈S, ∀ v∈S, u≠v → ¬vicinal k a b u v
theorem antichain_upper (k : ℕ) (a b : ℕ→ℕ) (S : Finset (V k a b))
    (hS : antichain k a b S) : S.card ≤ (CGraphBound.largeSet k a b).card+1 := by
  classical
  let T := S.image Sigma.fst
  have hinj : Set.InjOn (Sigma.fst : V k a b→Fin (2*k)) S := by
    intro u hu v hv he
    by_contra hn
    exact hS u hu v hv hn (same_cell_vicinal k a b u v he)
  have hcard : T.card=S.card := Finset.card_image_of_injOn hinj
  by_cases hem : T.Nonempty
  · let i := T.min' hem
    have hi : i∈T := Finset.min'_mem _ _
    obtain ⟨u,hu,heu⟩ := Finset.mem_image.mp hi
    have hsub : T.erase i ⊆ CGraphBound.largeSet k a b := by
      intro j hj
      have hji := Finset.mem_erase.mp hj
      obtain ⟨v,hv,hev⟩ := Finset.mem_image.mp hji.2
      have hij' : i≤j := Finset.min'_le _ _ hji.2
      have hij : i<j := lt_of_le_of_ne hij' hji.1.symm
      have hneq : u≠v := by
        intro e
        apply hji.1
        rw [←hev,←heu,e]
      have hvcard : 2 ≤ α a b j.val := by
        by_contra hbad
        have hpos : 0 < α a b j.val := by
          have hh : 0 < α a b v.1.val := by have ht:=v.2.isLt; omega
          simpa [hev] using hh
        have hc : α a b j.val=1 := by omega
        have hlt : u.1.val < v.1.val := by rw [heu,hev]; exact hij
        rcases later_small_comparable k a b u v hlt (Or.inr (by simpa [hev] using hc)) with h | h
        · exact hS u hu v hv hneq h
        · exact hS v hv u hu hneq.symm h
      have hj2 : 2 ≤ j.val := by
        by_contra hbad
        have hj1 : j.val=1 := by omega
        have hlt : u.1.val < v.1.val := by rw [heu,hev]; exact hij
        rcases later_small_comparable k a b u v hlt (Or.inl (by simpa [hev] using hj1)) with h | h
        · exact hS u hu v hv hneq h
        · exact hS v hv u hu hneq.symm h
      exact CGraphBound.mem_large.mpr ⟨hj2,hvcard⟩
    have hl := Finset.card_le_card hsub
    rw [Finset.card_erase_of_mem hi,hcard] at hl
    omega
  · have hz : T=∅ := Finset.not_nonempty_iff_eq_empty.mp hem
    rw [hz,Finset.card_empty] at hcard
    omega
theorem antichain_attained (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) :
    ∃ S : Finset (V k a b), antichain k a b S ∧ S.card=(CGraphBound.largeSet k a b).card+1 := by
  classical
  let o : Fin (2*k) := ⟨0,by omega⟩
  let T := insert o (CGraphBound.largeSet k a b)
  let f := rep k a b ha hb
  have hfi : Function.Injective f := fun i j h => congrArg Sigma.fst h
  let S := T.image f
  refine ⟨S,?_,?_⟩
  · intro u hu v hv hne
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hv
    have hij : i≠j := fun h=>hne (congrArg f h)
    rcases lt_or_gt_of_ne hij with hlt|hgt
    · have hm : j∈CGraphBound.largeSet k a b := by
        rcases Finset.mem_insert.mp hj with he|hm
        · have hh : j.val=0 := congrArg Fin.val he
          omega
        · exact hm
      have hh := CGraphBound.mem_large.mp hm
      exact (later_large_incomparable k a b ha hb (f i) (f j) hlt hh.1 hh.2).1
    · have hm : i∈CGraphBound.largeSet k a b := by
        rcases Finset.mem_insert.mp hi with he|hm
        · have hh : i.val=0 := congrArg Fin.val he
          omega
        · exact hm
      have hh := CGraphBound.mem_large.mp hm
      exact (later_large_incomparable k a b ha hb (f j) (f i) hgt hh.1 hh.2).2
  · change (T.image f).card=_
    rw [Finset.card_image_of_injective _ hfi]
    have ho : o∉CGraphBound.largeSet k a b := by
      rw [CGraphBound.mem_large]
      simp [o]
    exact Finset.card_insert_of_notMem ho
theorem width_exact (k : ℕ) (a b : ℕ→ℕ) (hk : 0<k)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) :
    ∃ S : Finset (V k a b), antichain k a b S ∧
      (∀ T : Finset (V k a b), antichain k a b T → T.card≤S.card) ∧
      S.card=(CGraphBound.largeSet k a b).card+1 := by
  obtain ⟨S,hS,hcard⟩ := antichain_attained k a b hk ha hb
  refine ⟨S,hS,?_,hcard⟩
  intro T hT
  rw [hcard]
  exact antichain_upper k a b T hT
end
end CGraphActual

#print axioms CGraphActual.countCell_formula
#print axioms CGraphActual.degree_sum_cells
#print axioms CGraphActual.pre_fin
#print axioms CGraphActual.pre_total
#print axioms CGraphActual.tail_fin
#print axioms CGraphActual.except_fin
#print axioms CGraphActual.count_odd_odd
#print axioms CGraphActual.count_odd_even
#print axioms CGraphActual.count_even_odd
#print axioms CGraphActual.count_even_even
#print axioms CGraphActual.degree_odd
#print axioms CGraphActual.degree_even
#print axioms CGraphActual.quotient_cellRow
#print axioms CGraphActual.adjacency_lift
#print axioms CGraphActual.ones_lift
#print axioms CGraphActual.quotient_action
#print axioms CGraphActual.adjacent_earlier
#print axioms CGraphActual.adjacent_same
#print axioms CGraphActual.same_cell_vicinal
#print axioms CGraphActual.later_small_comparable
#print axioms CGraphActual.later_large_incomparable
#print axioms CGraphActual.antichain_upper
#print axioms CGraphActual.antichain_attained
#print axioms CGraphActual.width_exact
