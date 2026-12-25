module

public import LianXue104
public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Algebra.Ring.Real

@[expose] public section

namespace LX104

open Set Filter
open scoped BigOperators Topology

def root (i : Fin 4) : ZTriple := ![(0,0,0),(8,0,0),(0,8,0),(0,0,8)] i

theorem root_res_unique (s : Fin 4) (q : ZTriple)
    (ha : 0≤q.1) (hb : 0≤q.2.1) (hc : 0≤q.2.2)
    (hs : q.1+q.2.1+q.2.2≤8) (hr : resZ q=resZ (root s)) : q=root s := by
  obtain ⟨h0,h1,h2,h3⟩ := forced_residue_unique q.1 q.2.1 q.2.2 ha hb hc hs
  fin_cases s
  · have hh : resZ (root ⟨0,by decide⟩)=0 := by decide
    have h := h0 (hr.trans hh)
    exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2)
  · have hh : resZ (root ⟨1,by decide⟩)=8 := by decide
    have h := h1 (hr.trans hh)
    exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2)
  · have hh : resZ (root ⟨2,by decide⟩)=48 := by decide
    have h := h2 (hr.trans hh)
    exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2)
  · have hh : resZ (root ⟨3,by decide⟩)=40 := by decide
    have h := h3 (hr.trans hh)
    exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2)

theorem castZ_sub (p q : ZTriple) : castZ (p-q)=castZ p-castZ q := by
  unfold castZ
  apply Prod.ext
  · simp
  · apply Prod.ext <;> simp

/-- The exact forced-coset argument: every convex covering subbody must
contain each interior point of the four inverted unit tetrahedra. -/
theorem forced_open (C : Set RTriple) (hsub : C⊆H)
    (hcover : ∀ p : RTriple,∃ x∈C,∃ l∈L,p=x+l)
    (s : Fin 4) (a b c : ℝ) (ha0 : 0<a) (ha1 : a<1)
    (hb0 : 0<b) (hb1 : b<1) (hc0 : 0<c) (hc1 : c<1) (hs : 2<a+b+c) :
    castZ (root s)+(a,b,c)∈C := by
  obtain ⟨x,hx,l,hl,he⟩ := hcover (castZ (root s)+(a,b,c))
  obtain ⟨z,hz,rfl⟩:=hl
  let q := root s-z
  have hq : castZ q+(a,b,c)=x := by
    unfold q
    rw [castZ_sub]
    rw [sub_add_eq_add_sub,he,add_sub_cancel_right]
  have hH := hsub hx
  rw [←hq] at hH
  change insideH ((q.1:ℝ)+a) ((q.2.1:ℝ)+b) ((q.2.2:ℝ)+c) at hH
  obtain ⟨h0,_,h1,_,h2,_,_,_,_,_,_,_,_,h3⟩:=hH
  have hqa : 0≤q.1 := by
    by_contra hn
    have hneg : q.1≤-1 := by omega
    have hneg' : (q.1:ℝ)≤-1 := by exact_mod_cast hneg
    linarith
  have hqb : 0≤q.2.1 := by
    by_contra hn
    have hneg : q.2.1≤-1 := by omega
    have hneg' : (q.2.1:ℝ)≤-1 := by exact_mod_cast hneg
    linarith
  have hqc : 0≤q.2.2 := by
    by_contra hn
    have hneg : q.2.2≤-1 := by omega
    have hneg' : (q.2.2:ℝ)≤-1 := by exact_mod_cast hneg
    linarith
  have hqs : q.1+q.2.1+q.2.2≤8 := by
    by_contra hn
    have hh : 9≤q.1+q.2.1+q.2.2 := by omega
    have hh' : 9≤(q.1:ℝ)+(q.2.1:ℝ)+(q.2.2:ℝ) := by exact_mod_cast hh
    linarith
  have hr : resZ q=resZ (root s) := by
    unfold q resZ
    change ((root s).1-z.1+32*((root s).2.1-z.2.1)+57*((root s).2.2-z.2.2))%104=_
    unfold resZ at hz
    omega
  have hqr := root_res_unique s q hqa hqb hqc hqs hr
  rwa [←hq,hqr] at hx

/-- Closure upgrades the strict fractional inequalities to the entire closed
inverted unit tetrahedron. -/
theorem forced_closed (C : Set RTriple) (hsub : C⊆H) (hclosed : IsClosed C)
    (hcover : ∀ p : RTriple,∃ x∈C,∃ l∈L,p=x+l)
    (s : Fin 4) (a b c : ℝ) (ha : a∈Icc 0 1) (hb : b∈Icc 0 1)
    (hc : c∈Icc 0 1) (hs : 2≤a+b+c) :
    castZ (root s)+(a,b,c)∈C := by
  let f : ℝ→RTriple := fun t=>castZ (root s)+((1-t)*a+t*3/4,(1-t)*b+t*3/4,(1-t)*c+t*3/4)
  have hf : Continuous f := by
    change Continuous (fun t:ℝ=>((castZ (root s)).1+((1-t)*a+t*3/4),(castZ (root s)).2.1+((1-t)*b+t*3/4),(castZ (root s)).2.2+((1-t)*c+t*3/4)))
    fun_prop
  have hC : IsClosed (f ⁻¹' C) := hclosed.preimage hf
  have hh : Ioo (0:ℝ) 1⊆f ⁻¹' C := by
    intro t ht
    rcases ha with ⟨ha0,ha1⟩
    rcases hb with ⟨hb0,hb1⟩
    rcases hc with ⟨hc0,hc1⟩
    obtain ⟨ht0,ht1⟩:=ht
    have ho : 0≤1-t := by linarith
    change castZ (root s)+((1-t)*a+t*3/4,(1-t)*b+t*3/4,(1-t)*c+t*3/4)∈C
    apply forced_open C hsub hcover s
    · nlinarith [mul_nonneg ho ha0]
    · nlinarith [mul_nonneg ho (sub_nonneg.mpr ha1)]
    · nlinarith [mul_nonneg ho hb0]
    · nlinarith [mul_nonneg ho (sub_nonneg.mpr hb1)]
    · nlinarith [mul_nonneg ho hc0]
    · nlinarith [mul_nonneg ho (sub_nonneg.mpr hc1)]
    · nlinarith [mul_nonneg ho (sub_nonneg.mpr hs)]
  have h0 : (0:ℝ)∈closure (Ioo (0:ℝ) 1) := by
    rw [closure_Ioo (by norm_num : (0:ℝ)≠1)]
    exact ⟨le_rfl,by norm_num⟩
  have hmem := (hC.closure_subset_iff.mpr hh) h0
  simpa [f] using hmem

/-- Actual inclusion minimality among all closed convex covering subsets. -/
theorem H_minimal (C : Set RTriple) (hsub : C⊆H) (hclosed : IsClosed C)
    (hconv : Convex ℝ C) (hcover : ∀ p : RTriple,∃ x∈C,∃ l∈L,p=x+l) :
    C=H := by
  apply Set.Subset.antisymm hsub
  intro x hx
  let a := min x.1 1
  let b := min x.2.1 1
  let c := min x.2.2 1
  let A := x.1-a
  let B := x.2.1-b
  let D := x.2.2-c
  have hx' : insideH x.1 x.2.1 x.2.2 := hx
  unfold insideH at hx'
  obtain ⟨hx0,hx1,hy0,hy1,hz0,hz1,hxy0,hxy1,hxz0,hxz1,hyz0,hyz1,hs0,hs1⟩:=hx'
  have ha : a∈Icc 0 1 := ⟨le_min hx0 (by norm_num),min_le_right _ _⟩
  have hb : b∈Icc 0 1 := ⟨le_min hy0 (by norm_num),min_le_right _ _⟩
  have hc : c∈Icc 0 1 := ⟨le_min hz0 (by norm_num),min_le_right _ _⟩
  have hA : 0≤A := sub_nonneg.mpr (min_le_left _ _)
  have hB : 0≤B := sub_nonneg.mpr (min_le_left _ _)
  have hD : 0≤D := sub_nonneg.mpr (min_le_left _ _)
  have hS : 2≤a+b+c := by
    unfold a b c
    rcases le_total x.1 1 with h1|h1 <;>
      rcases le_total x.2.1 1 with h2|h2 <;>
      rcases le_total x.2.2 1 with h3|h3 <;>
      simp only [min_eq_left, min_eq_right, h1,h2,h3] <;> linarith
  have hT : A+B+D≤8 := by
    unfold A B D a b c
    rcases le_total x.1 1 with h1|h1 <;>
      rcases le_total x.2.1 1 with h2|h2 <;>
      rcases le_total x.2.2 1 with h3|h3 <;>
      simp only [min_eq_left, min_eq_right, h1,h2,h3] <;> linarith
  let w : Fin 4→ℝ := ![1-(A+B+D)/8,A/8,B/8,D/8]
  let v : Fin 4→RTriple := fun i=>castZ (root i)+(a,b,c)
  have hw0 : ∀ i∈(Finset.univ : Finset (Fin 4)),0≤w i := by
    intro i hi
    fin_cases i <;> simp [w] <;> linarith
  have hw1 : ∑ i : Fin 4,w i=1 := by
    simp [Fin.sum_univ_succ,w]
    ring
  have hv : ∀ i∈(Finset.univ : Finset (Fin 4)),v i∈C := by
    intro i hi
    exact forced_closed C hsub hclosed hcover i a b c ha hb hc hS
  have hsum : (∑ i : Fin 4,w i • v i)∈C := hconv.sum_mem hw0 hw1 hv
  have he : (∑ i : Fin 4,w i • v i)=x := by
    simp [Fin.sum_univ_succ,w,v,root,castZ]
    apply Prod.ext
    · change (1-(A+B+D)/8)*a + (A/8*(8+a)+(B/8*a+D/8*a))=x.1
      unfold A B D
      ring
    · apply Prod.ext
      · change (1-(A+B+D)/8)*b + (A/8*b+(B/8*(8+b)+D/8*b))=x.2.1
        unfold A B D
        ring
      · change (1-(A+B+D)/8)*c + (A/8*c+(B/8*c+D/8*(8+c)))=x.2.2
        unfold A B D
        ring
  rwa [he] at hsum

#print axioms root_res_unique
#print axioms forced_open
#print axioms forced_closed
#print axioms H_minimal

end LX104
