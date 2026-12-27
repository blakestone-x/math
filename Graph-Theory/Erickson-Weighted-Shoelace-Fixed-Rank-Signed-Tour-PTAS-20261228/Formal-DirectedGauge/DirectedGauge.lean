import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace DirectedGauge

variable {V : Type*} [Fintype V] [DecidableEq V]

def score (W : V → V → ℝ) (s : V ≃ V) : ℝ := ∑ i : V, W i (s i)

def gauge (W : V → V → ℝ) (p q : V → ℝ) (i j : V) : ℝ := W i j-p i-q j

theorem score_gauge (W : V → V → ℝ) (p q : V → ℝ) (s : V ≃ V) :
    score (gauge W p q) s = score W s - (∑ i : V, p i) - (∑ i : V, q i) := by
  unfold score gauge
  simp_rw [Finset.sum_sub_distrib]
  rw [s.sum_comp q]

theorem range_invariant (W : V → V → ℝ) (p q : V → ℝ) (s t : V ≃ V) :
    score (gauge W p q) s-score (gauge W p q) t = score W s-score W t := by
  rw [score_gauge,score_gauge]
  ring

theorem nonnegative_budget (e f : V → ℝ) (hn : 3 ≤ Fintype.card V)
    (h : ∀ i j, i ≠ j → 0 ≤ e i+f j) :
    ∃ E F : V → ℝ, (∀ i, 0 ≤ E i) ∧ (∀ i, 0 ≤ F i) ∧
      (∀ i j, e i+f j ≤ E i+F j) ∧
      (∑ i : V, E i)+(∑ i : V, F i) ≤ 2*((∑ i : V, e i)+(∑ i : V, f i)) := by
  classical
  have hne : (Finset.univ : Finset V).Nonempty := by
    apply Finset.card_pos.mp
    simp
    omega
  obtain ⟨i0,hi0,hm⟩ := Finset.exists_min_image (Finset.univ : Finset V) e hne
  let m := e i0
  let E : V → ℝ := fun i => e i-m
  let f' : V → ℝ := fun i => f i+m
  let F : V → ℝ := fun i => max (f' i) 0
  have hE : ∀ i, 0 ≤ E i := fun i => sub_nonneg.mpr (hm i (Finset.mem_univ i))
  have hF : ∀ i, 0 ≤ F i := fun i => le_max_right _ _
  have hE0 : E i0=0 := by simp [E,m]
  have hpair : ∀ i j, E i+f' j=e i+f j := by intro i j; dsimp [E,f']; ring
  have hsum : (∑ i : V, E i)+(∑ i : V, f' i)=(∑ i : V, e i)+(∑ i : V, f i) := by
    unfold E f'
    simp_rw [Finset.sum_sub_distrib,Finset.sum_add_distrib]
    ring
  have hfp : ∀ j, j ≠ i0 → 0 ≤ f' j := by
    intro j hj
    have hh := h i0 j (Ne.symm hj)
    rw [← hpair, hE0, zero_add] at hh
    exact hh
  refine ⟨E,F,hE,hF,fun i j => by rw [← hpair]; change E i+f' j ≤ E i+max (f' j) 0; gcongr; exact le_max_left _ _,?_⟩
  by_cases h0 : 0 ≤ f' i0
  · have hf' : ∀ i, 0 ≤ f' i := by
      intro i
      by_cases he : i=i0
      · simpa [he] using h0
      · exact hfp i he
    have hFE : F=f' := funext fun i => max_eq_left (hf' i)
    rw [hFE,hsum]
    have hse := Finset.sum_nonneg (s := (Finset.univ : Finset V)) (fun i _ => hE i)
    have hsf := Finset.sum_nonneg (s := (Finset.univ : Finset V)) (fun i _ => hf' i)
    linarith
  · have hf0 : f' i0 < 0 := lt_of_not_ge h0
    let L := -f' i0
    have hL : 0 ≤ L := by dsimp [L]; linarith
    let S := (Finset.univ : Finset V).erase i0
    have hsc : 2 ≤ S.card := by
      have hcard := Finset.card_erase_add_one (Finset.mem_univ i0)
      change S.card+1=Fintype.card V at hcard
      omega
    have hsE : (S.card : ℝ)*L ≤ ∑ i ∈ S, E i := by
      have hh := Finset.sum_le_sum (s := S) (f := fun _ => L) (g := E) (fun i hi => by
        have he := (Finset.mem_erase.mp hi).1
        have hh := h i i0 he
        rw [← hpair] at hh
        dsimp [L]
        linarith)
      simpa [nsmul_eq_mul] using hh
    have hsF : 0 ≤ ∑ i ∈ S, f' i := Finset.sum_nonneg (fun i hi => hfp i (Finset.mem_erase.mp hi).1)
    have heqE : (∑ i ∈ S,E i)+E i0=∑ i : V,E i :=
      Finset.sum_erase_add (s:=Finset.univ) E (Finset.mem_univ i0)
    have heqF : (∑ i ∈ S,f' i)+f' i0=∑ i : V,f' i :=
      Finset.sum_erase_add (s:=Finset.univ) f' (Finset.mem_univ i0)
    have heqF2 : (∑ i ∈ S,F i)+F i0=∑ i : V,F i :=
      Finset.sum_erase_add (s:=Finset.univ) F (Finset.mem_univ i0)
    have hsame : ∑ i ∈ S,F i=∑ i ∈ S,f' i :=
      Finset.sum_congr rfl (fun i hi => max_eq_left (hfp i (Finset.mem_erase.mp hi).1))
    have hF0 : F i0=0 := max_eq_right hf0.le
    have h2L : 2*L ≤ (S.card : ℝ)*L := mul_le_mul_of_nonneg_right (by exact_mod_cast hsc) hL
    dsimp [L] at h2L hsE
    linarith

theorem assignment_dual_gauge (W : V → V → ℝ) (u v l q : V → ℝ)
    (hn : 3 ≤ Fintype.card V)
    (hu : ∀ i j, i ≠ j → W i j ≤ u i+v j)
    (hl : ∀ i j, i ≠ j → l i+q j ≤ W i j) :
    ∃ a : V → ℝ, (∀ i, 0 ≤ a i) ∧
      (∑ i : V,a i) ≤ ((∑ i : V,u i)+(∑ i : V,v i))-((∑ i : V,l i)+(∑ i : V,q i)) ∧
      (∀ i j, i ≠ j → |gauge W (fun i => (u i+l i)/2) (fun j => (v j+q j)/2) i j| ≤ a i+a j) := by
  let e : V → ℝ := fun i => (u i-l i)/2
  let f : V → ℝ := fun i => (v i-q i)/2
  have hpair (i j : V) (hij : i≠j) : 0 ≤ e i+f j := by
    dsimp [e,f]
    linarith [hu i j hij,hl i j hij]
  obtain ⟨E,F,hE,hF,hdom,hsum⟩ := nonnegative_budget e f hn hpair
  let a : V → ℝ := fun i => E i+F i
  refine ⟨a,fun i => add_nonneg (hE i) (hF i),?_,?_⟩
  · have he : ∑ i : V,e i = ((∑ i : V,u i)-(∑ i : V,l i))/2 := by
      unfold e
      rw [← Finset.sum_div,Finset.sum_sub_distrib]
    have hf : ∑ i : V,f i = ((∑ i : V,v i)-(∑ i : V,q i))/2 := by
      unfold f
      rw [← Finset.sum_div,Finset.sum_sub_distrib]
    unfold a
    rw [Finset.sum_add_distrib]
    rw [he,hf] at hsum
    linarith
  · intro i j hij
    have h₁ : |gauge W (fun i => (u i+l i)/2) (fun j => (v j+q j)/2) i j| ≤ e i+f j := by
      rw [abs_le]
      unfold gauge e f
      constructor <;> linarith [hu i j hij,hl i j hij]
    exact h₁.trans ((hdom i j).trans (by dsimp [a]; linarith [hF i,hE j]))

def offdiag (W : V → V → ℝ) (i j : V) : ℝ := if i=j then 0 else W i j

def row (W : V → V → ℝ) (i : V) : ℝ := ∑ j ∈ Finset.univ.erase i,W i j
def col (W : V → V → ℝ) (j : V) : ℝ := ∑ i ∈ Finset.univ.erase j,W i j

theorem row_offdiag (W : V → V → ℝ) (i : V) :
    ∑ j : V, offdiag W i j = row W i := by
  unfold row
  rw [← Finset.sum_erase_add (s:=Finset.univ) (f:=offdiag W i) (Finset.mem_univ i)]
  simp only [offdiag, if_true,add_zero]
  apply Finset.sum_congr rfl
  intro j hj
  simp [Ne.symm (Finset.mem_erase.mp hj).1]

theorem col_offdiag (W : V → V → ℝ) (j : V) :
    ∑ i : V, offdiag W i j = col W j := by
  unfold col
  rw [← Finset.sum_erase_add (s:=Finset.univ) (f:=fun i => offdiag W i j) (Finset.mem_univ j)]
  simp only [offdiag,if_true,add_zero]
  apply Finset.sum_congr rfl
  intro i hi
  simp [(Finset.mem_erase.mp hi).1]

theorem sum_row_col (W : V → V → ℝ) : (∑ i : V,row W i) = ∑ j : V,col W j := by
  simp_rw [←row_offdiag,←col_offdiag]
  exact Finset.sum_comm

theorem erase_card_real (i : V) (hn : 1 ≤ Fintype.card V) :
    ((Finset.univ.erase i : Finset V).card : ℝ) = (Fintype.card V : ℝ)-1 := by
  have hh := Finset.card_erase_add_one (Finset.mem_univ i)
  have hh' : ((Finset.univ.erase i : Finset V).card : ℝ)+1=(Fintype.card V : ℝ) := by exact_mod_cast hh
  linarith

theorem row_gauge (W : V → V → ℝ) (p q : V → ℝ) (i : V) (hn : 1 ≤ Fintype.card V) :
    row (gauge W p q) i = row W i-((Fintype.card V : ℝ)-1)*p i-((∑ j : V,q j)-q i) := by
  unfold row gauge
  simp_rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,erase_card_real i hn]
  have h := Finset.sum_erase_add (s:=Finset.univ) (f:=q) (Finset.mem_univ i)
  linarith

theorem col_gauge (W : V → V → ℝ) (p q : V → ℝ) (j : V) (hn : 1 ≤ Fintype.card V) :
    col (gauge W p q) j = col W j-((∑ i : V,p i)-p j)-((Fintype.card V : ℝ)-1)*q j := by
  unfold col gauge
  simp_rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,erase_card_real j hn]
  have h := Finset.sum_erase_add (s:=Finset.univ) (f:=p) (Finset.mem_univ j)
  linarith

theorem center_matrix (W : V → V → ℝ) (hn : 3 ≤ Fintype.card V) :
    ∃ p q : V → ℝ,
      (∀ i, ∑ j : V, offdiag (gauge W p q) i j=0) ∧
      (∀ j, ∑ i : V, offdiag (gauge W p q) i j=0) ∧
      (∀ s : V ≃ V, (∀ i, s i ≠ i) →
        score (offdiag (gauge W p q)) s=score W s-(∑ i : V,p i)-(∑ i : V,q i)) ∧
      (∀ i, let n : ℝ := Fintype.card V; let t := (∑ i : V,row W i)/(2*(n-1));
        p i=((n-1)*(row W i-t)+(col W i-t))/(n*(n-2)) ∧
        q i=((row W i-t)+(n-1)*(col W i-t))/(n*(n-2))) := by
  let n : ℝ := Fintype.card V
  have hn' : 3 ≤ n := by dsimp [n]; exact_mod_cast hn
  have hne0 : n ≠ 0 := by linarith
  have hne2 : n-2 ≠ 0 := by linarith
  have hne1 : n-1 ≠ 0 := by linarith
  let S := ∑ i : V,row W i
  let t := S/(2*(n-1))
  let p : V → ℝ := fun i => ((n-1)*(row W i-t)+(col W i-t))/(n*(n-2))
  let q : V → ℝ := fun i => ((row W i-t)+(n-1)*(col W i-t))/(n*(n-2))
  have hp (i : V) : (n-1)*p i-q i=row W i-t := by
    dsimp [p,q]
    field_simp
    ring
  have hq (i : V) : -p i+(n-1)*q i=col W i-t := by
    dsimp [p,q]
    field_simp
    ring
  have hSt : S = 2*(n-1)*t := by dsimp [t]; field_simp
  let P := ∑ i : V,p i
  let Q := ∑ i : V,q i
  have hh1 : (n-1)*P-Q=S-n*t := by
    have h := congrArg (fun f : V → ℝ => ∑ i : V,f i) (funext hp)
    dsimp at h
    simp_rw [Finset.sum_sub_distrib,← Finset.mul_sum,Finset.sum_const,nsmul_eq_mul] at h
    exact h
  have hh2 : -P+(n-1)*Q=S-n*t := by
    have h := congrArg (fun f : V → ℝ => ∑ i : V,f i) (funext hq)
    dsimp at h
    simp_rw [Finset.sum_add_distrib,Finset.sum_neg_distrib,← Finset.mul_sum,
      Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,←sum_row_col W] at h
    exact h
  have hh3 : n*(P-Q)=0 := by linear_combination hh1-hh2
  have he : P=Q := sub_eq_zero.mp ((mul_eq_zero.mp hh3).resolve_left hne0)
  have hh4 : (n-2)*(P-t)=0 := by
    rw [←he] at hh1
    linear_combination hh1+hSt
  have hPt : P=t := sub_eq_zero.mp ((mul_eq_zero.mp hh4).resolve_left hne2)
  have hQt : Q=t := he.symm.trans hPt
  have h1n : 1 ≤ Fintype.card V := by omega
  refine ⟨p,q,?_,?_,?_,fun i => ⟨rfl,rfl⟩⟩
  · intro i
    rw [row_offdiag,row_gauge W p q i h1n]
    change row W i-(n-1)*p i-(Q-q i)=0
    linarith [hp i]
  · intro j
    rw [col_offdiag,col_gauge W p q j h1n]
    change col W j-(P-p j)-(n-1)*q j=0
    linarith [hq j]
  · intro s hs
    rw [←score_gauge W p q s]
    unfold score
    apply Finset.sum_congr rfl
    intro i hi
    simp [offdiag,Ne.symm (hs i)]

theorem rectangular_complement (Z : V → V → ℝ)
    (hr : ∀ i, ∑ j : V,Z i j=0) (hc : ∀ j, ∑ i : V,Z i j=0)
    (O T : Finset V) :
    ∑ i ∈ (Finset.univ \ O), ∑ j ∈ (Finset.univ \ T), Z i j =
    ∑ i ∈ O, ∑ j ∈ T, Z i j := by
  classical
  have hr' (i : V) : (∑ j ∈ (Finset.univ \ T),Z i j)=-(∑ j ∈ T,Z i j) := by
    have h := Finset.sum_sdiff (s₁:=T) (s₂:=Finset.univ) (f:=fun j => Z i j) (Finset.subset_univ T)
    rw [hr i] at h
    linarith
  have hc' (j : V) : (∑ i ∈ (Finset.univ \ O),Z i j)=-(∑ i ∈ O,Z i j) := by
    have h := Finset.sum_sdiff (s₁:=O) (s₂:=Finset.univ) (f:=fun i => Z i j) (Finset.subset_univ O)
    rw [hc j] at h
    linarith
  simp_rw [hr',Finset.sum_neg_distrib]
  rw [Finset.sum_comm]
  simp_rw [hc',Finset.sum_neg_distrib,neg_neg]
  exact Finset.sum_comm


theorem rect_abs_bound (Z : V → V → ℝ) (b : V → ℝ)
    (hZ : ∀ i j, |Z i j| ≤ b i+b j)
    (O T : Finset V) (hj : O.card=T.card) :
    |∑ i ∈ O, ∑ j ∈ T,Z i j| ≤
      (O.card : ℝ)*((∑ i ∈ O,b i)+(∑ j ∈ T,b j)) := by
  calc
    _ ≤ ∑ i ∈ O, |∑ j ∈ T, Z i j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ O, ∑ j ∈ T, |Z i j| := Finset.sum_le_sum (fun i _ => Finset.abs_sum_le_sum_abs _ _)
    _ ≤ ∑ i ∈ O, ∑ j ∈ T, (b i+b j) := Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => hZ i j))
    _ = _ := by simp [Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,←Finset.mul_sum,hj]; ring

def origins (M : Finset (V × V)) := M.image Prod.fst
def targets (M : Finset (V × V)) := M.image Prod.snd

theorem correction_bound (Z : V → V → ℝ) (b : V → ℝ)
    (hZ : ∀ i j, |Z i j| ≤ b i+b j)
    (hr : ∀ i, ∑ j : V,Z i j=0) (hc : ∀ j, ∑ i : V,Z i j=0)
    (M : Finset (V × V))
    (hO : Set.InjOn Prod.fst (↑M : Set (V × V)))
    (hT : Set.InjOn Prod.snd (↑M : Set (V × V))) :
    |(∑ i ∈ (Finset.univ \ origins M), ∑ j ∈ (Finset.univ \ targets M), Z i j)-
      (∑ p ∈ M,Z p.2 p.1)| ≤
      ((M.card : ℝ)+1)*((∑ i ∈ origins M,b i)+(∑ j ∈ targets M,b j)) := by
  have hOC : (origins M).card=M.card := Finset.card_image_iff.mpr hO
  have hTC : (targets M).card=M.card := Finset.card_image_iff.mpr hT
  have h1 := rect_abs_bound Z b hZ (origins M) (targets M) (hOC.trans hTC.symm)
  rw [hOC] at h1
  have hsumO : ∑ i ∈ origins M,b i=∑ p ∈ M,b p.1 := by
    unfold origins
    rw [Finset.sum_image (fun _ hx _ hy h => hO hx hy h)]
  have hsumT : ∑ i ∈ targets M,b i=∑ p ∈ M,b p.2 := by
    unfold targets
    rw [Finset.sum_image (fun _ hx _ hy h => hT hx hy h)]
  have h2 : |∑ p ∈ M,Z p.2 p.1| ≤ (∑ i ∈ origins M,b i)+(∑ j ∈ targets M,b j) := by
    calc
      _ ≤ ∑ p ∈ M, |Z p.2 p.1| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ p ∈ M, (b p.2+b p.1) := Finset.sum_le_sum (fun p _ => hZ p.2 p.1)
      _ = _ := by rw [Finset.sum_add_distrib,hsumO,hsumT]; ring
  rw [rectangular_complement Z hr hc]
  exact (abs_sub _ _).trans (by nlinarith)


theorem row_bound (U : V → V → ℝ) (a : V → ℝ) (ha : ∀ i,0 ≤ a i)
    (hU : ∀ i j, i≠j → |U i j| ≤ a i+a j)
    (i : V) (hn : 1 ≤ Fintype.card V) :
    |row U i| ≤ ((Fintype.card V : ℝ)-2)*a i+∑ j : V,a j := by
  unfold row
  calc
    _ ≤ ∑ j ∈ Finset.univ.erase i, |U i j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j ∈ Finset.univ.erase i, (a i+a j) :=
      Finset.sum_le_sum (fun j hj => hU i j (Ne.symm (Finset.mem_erase.mp hj).1))
    _ = _ := by
      simp_rw [Finset.sum_add_distrib, Finset.sum_const,nsmul_eq_mul,erase_card_real i hn]
      have h := Finset.sum_erase_add (s:=Finset.univ) a (Finset.mem_univ i)
      linarith

theorem col_bound (U : V → V → ℝ) (a : V → ℝ) (ha : ∀ i,0 ≤ a i)
    (hU : ∀ i j, i≠j → |U i j| ≤ a i+a j)
    (i : V) (hn : 1 ≤ Fintype.card V) :
    |col U i| ≤ ((Fintype.card V : ℝ)-2)*a i+∑ j : V,a j := by
  have h := row_bound (fun i j => U j i) a ha (fun i j hij => (hU j i (Ne.symm hij)).trans_eq (add_comm _ _)) i hn
  exact h

theorem center_time_bound (U : V → V → ℝ) (a : V → ℝ) (ha : ∀ i,0 ≤ a i)
    (hU : ∀ i j, i≠j → |U i j| ≤ a i+a j)
    (hn : 3 ≤ Fintype.card V) :
    |(∑ i : V,row U i)/(2*((Fintype.card V : ℝ)-1))| ≤ ∑ i : V,a i := by
  let n : ℝ := Fintype.card V
  let A := ∑ i : V,a i
  have hn' : 3 ≤ n := by dsimp [n]; exact_mod_cast hn
  have h1n : 1 ≤ Fintype.card V := by omega
  have hS : |∑ i : V,row U i| ≤ 2*(n-1)*A := by
    calc
      _ ≤ ∑ i : V, |row U i| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i : V,((n-2)*a i+A) := Finset.sum_le_sum (fun i _ => row_bound U a ha hU i h1n)
      _ = _ := by simp [Finset.sum_add_distrib,←Finset.mul_sum,A,n]; ring
  change |(∑ i : V,row U i)/(2*(n-1))| ≤ A
  have hden : 0 < 2*(n-1) := by linarith
  rw [abs_div,abs_of_pos hden]
  exact (div_le_iff₀ hden).mpr (by linarith)

theorem inverse_budget_scalar (n a A r c t : ℝ) (hn : 3 ≤ n) (ha : 0 ≤ a) (hA : 0 ≤ A)
    (hr : |r| ≤ (n-2)*a+A) (hc : |c| ≤ (n-2)*a+A) (ht : |t| ≤ A) :
    |((n-1)*(r-t)+(c-t))/(n*(n-2))| ≤ 2*a+6*A/n := by
  let B := (n-1)*a+2*A
  have hn0 : 0 < n := by linarith
  have hn2 : 0 < n-2 := by linarith
  have hn1 : 0 ≤ n-1 := by linarith
  have hrt : |r-t| ≤ B := (abs_sub _ _).trans (by dsimp [B]; linarith)
  have hct : |c-t| ≤ B := (abs_sub _ _).trans (by dsimp [B]; linarith)
  have hnum : |(n-1)*(r-t)+(c-t)| ≤ n*B := by
    calc
      _ ≤ |(n-1)*(r-t)|+|c-t| := abs_add_le _ _
      _ = (n-1)*|r-t|+|c-t| := by rw [abs_mul,abs_of_nonneg hn1]
      _ ≤ (n-1)*B+B := add_le_add (mul_le_mul_of_nonneg_left hrt hn1) hct
      _ = _ := by ring
  have hfirst : |((n-1)*(r-t)+(c-t))/(n*(n-2))| ≤ B/(n-2) := by
    rw [abs_div,abs_of_pos (mul_pos hn0 hn2)]
    apply (div_le_iff₀ (mul_pos hn0 hn2)).mpr
    have he : B/(n-2)*(n*(n-2))=n*B := by field_simp
    rw [he]; exact hnum
  have hlast : B/(n-2) ≤ 2*a+6*A/n := by
    apply (div_le_iff₀ hn2).mpr
    have h1 : (n-1)*a ≤ 2*a*(n-2) := by nlinarith [mul_nonneg (show 0 ≤ n-3 by linarith) ha]
    have h2 : 2*A ≤ 6*A/n*(n-2) := by
      have h3 := mul_nonneg (show 0 ≤ n-3 by linarith) hA
      have h4 : 2*A*n ≤ 6*A*(n-2) := by nlinarith
      apply (mul_le_mul_iff_right₀ hn0).mp
      convert h4 using 1 <;> field_simp
    dsimp [B]
    linarith
  exact hfirst.trans hlast


theorem centered_budget (U : V → V → ℝ) (a : V → ℝ) (ha : ∀ i,0 ≤ a i)
    (hU : ∀ i j, i≠j → |U i j| ≤ a i+a j)
    (hn : 3 ≤ Fintype.card V) :
    ∃ p q b : V → ℝ,
      (∀ i, 0 ≤ b i) ∧ (∑ i : V,b i)=9*(∑ i : V,a i) ∧
      (∀ i j, |offdiag (gauge U p q) i j| ≤ b i+b j) ∧
      (∀ i, ∑ j : V,offdiag (gauge U p q) i j=0) ∧
      (∀ j, ∑ i : V,offdiag (gauge U p q) i j=0) ∧
      (∀ s : V ≃ V, (∀ i, s i ≠ i) →
        score (offdiag (gauge U p q)) s=score U s-(∑ i : V,p i)-(∑ i : V,q i)) := by
  obtain ⟨p,q,hr,hc,hs,hformula⟩ := center_matrix U hn
  let n : ℝ := Fintype.card V
  let A := ∑ i : V,a i
  let t := (∑ i : V,row U i)/(2*(n-1))
  let b : V → ℝ := fun i => 3*a i+6*A/n
  have hn' : 3 ≤ n := by dsimp [n]; exact_mod_cast hn
  have hn0 : 0 < n := by linarith
  have hA : 0 ≤ A := Finset.sum_nonneg (fun i _ => ha i)
  have hbn (i : V) : 0 ≤ b i := by dsimp [b]; exact add_nonneg (mul_nonneg (by norm_num) (ha i)) (div_nonneg (mul_nonneg (by norm_num) hA) hn0.le)
  have ht : |t| ≤ A := center_time_bound U a ha hU hn
  have h1n : 1 ≤ Fintype.card V := by omega
  have hbP (i : V) : |p i| ≤ 2*a i+6*A/n := by
    rw [(hformula i).1]
    exact inverse_budget_scalar n (a i) A (row U i) (col U i) t hn' (ha i) hA
      (row_bound U a ha hU i h1n) (col_bound U a ha hU i h1n) ht
  have hbQ (i : V) : |q i| ≤ 2*a i+6*A/n := by
    rw [(hformula i).2,add_comm]
    exact inverse_budget_scalar n (a i) A (col U i) (row U i) t hn' (ha i) hA
      (col_bound U a ha hU i h1n) (row_bound U a ha hU i h1n) ht
  refine ⟨p,q,b,hbn,?_,?_,hr,hc,hs⟩
  · unfold b
    rw [Finset.sum_add_distrib,←Finset.mul_sum,Finset.sum_const,nsmul_eq_mul]
    change 3*A+n*(6*A/n)=9*A
    field_simp
    ring
  · intro i j
    by_cases hij : i=j
    · simp [offdiag,hij,hbn j]
    · rw [offdiag,if_neg hij]
      unfold gauge
      calc
        _ ≤ |U i j-p i|+|q j| := abs_sub _ _
        _ ≤ |U i j|+|p i|+|q j| := add_le_add_left (abs_sub _ _) _
        _ ≤ b i+b j := by dsimp [b]; linarith [hU i j hij,hbP i,hbQ j]


def retained (Z : V → V → ℝ) (M : Finset (V × V)) : ℝ := ∑ p ∈ M,Z p.1 p.2
def endBudget (b : V → ℝ) (M : Finset (V × V)) : ℝ :=
  (∑ i ∈ origins M,b i)+(∑ j ∈ targets M,b j)

noncomputable def patchMean (Z : V → V → ℝ) (M : Finset (V × V)) : ℝ :=
  retained Z M +
  ((∑ i ∈ (Finset.univ \ origins M), ∑ j ∈ (Finset.univ \ targets M), Z i j) -
      (∑ p ∈ M,Z p.2 p.1)) / ((Fintype.card V : ℝ)-(M.card : ℝ)-1)

theorem patch_mean_lower (Z : V → V → ℝ) (b : V → ℝ)
    (hb : ∀ i,0 ≤ b i) (hZ : ∀ i j, |Z i j| ≤ b i+b j)
    (hr : ∀ i, ∑ j : V,Z i j=0) (hc : ∀ j, ∑ i : V,Z i j=0)
    (M : Finset (V × V))
    (hO : Set.InjOn Prod.fst (↑M : Set (V × V)))
    (hT : Set.InjOn Prod.snd (↑M : Set (V × V)))
    (hn : 512 ≤ Fintype.card V) (hM : 256*M.card ≤ Fintype.card V) :
    retained Z M - endBudget b M/128 ≤ patchMean Z M := by
  let n : ℝ := Fintype.card V
  let j : ℝ := M.card
  let e := endBudget b M
  have hn' : 512 ≤ n := by dsimp [n]; exact_mod_cast hn
  have hj : 256*j ≤ n := by dsimp [n,j]; exact_mod_cast hM
  have he : 0 ≤ e := add_nonneg (Finset.sum_nonneg (fun i _ => hb i)) (Finset.sum_nonneg (fun i _ => hb i))
  have hden : 0 < n-j-1 := by linarith
  have hratio : j+1 ≤ (n-j-1)/128 := by linarith
  have h := correction_bound Z b hZ hr hc M hO hT
  have h0 := (abs_le.mp h).1
  change -( (j+1)*e) ≤
    (∑ i ∈ (Finset.univ \ origins M), ∑ j ∈ (Finset.univ \ targets M), Z i j) -
      (∑ p ∈ M,Z p.2 p.1) at h0
  have he2 := mul_le_mul_of_nonneg_right hratio he
  have hL : -(e/128) ≤
    ((∑ i ∈ (Finset.univ \ origins M), ∑ j ∈ (Finset.univ \ targets M), Z i j) -
      (∑ p ∈ M,Z p.2 p.1)) / (n-j-1) := by
    apply (le_div_iff₀ hden).mpr
    nlinarith
  unfold patchMean
  change retained Z M-e/128 ≤ retained Z M+_
  linarith

theorem grouped_patch_lower {I : Type*} [Fintype I] [Nonempty I]
    (Z : V → V → ℝ) (b : V → ℝ) (R : ℝ) (hR : 0 ≤ R)
    (hb : ∀ i,0 ≤ b i) (hZ : ∀ i j, |Z i j| ≤ b i+b j)
    (hr : ∀ i, ∑ j : V,Z i j=0) (hc : ∀ j, ∑ i : V,Z i j=0)
    (M : I → Finset (V × V))
    (hO : ∀ i, Set.InjOn Prod.fst (↑(M i) : Set (V × V)))
    (hT : ∀ i, Set.InjOn Prod.snd (↑(M i) : Set (V × V)))
    (hn : 512 ≤ Fintype.card V) (hM : ∀ i, 256*(M i).card ≤ Fintype.card V)
    (hI : Fintype.card I ≤ 768)
    (hret : R/2 ≤ ∑ i : I, retained Z (M i))
    (hbudget : (∑ i : I,endBudget b (M i)) ≤ 18*R) :
    ∃ i : I, R/3072 ≤ patchMean Z (M i) := by
  classical
  have hsum := Finset.sum_le_sum (s := (Finset.univ : Finset I))
    (fun i _ => patch_mean_lower Z b hb hZ hr hc (M i) (hO i) (hT i) hn (hM i))
  rw [Finset.sum_sub_distrib,←Finset.sum_div] at hsum
  have hl : R/4 ≤ ∑ i : I,patchMean Z (M i) := by linarith
  obtain ⟨i,hi,hm⟩ := Finset.exists_max_image (Finset.univ : Finset I) (fun i => patchMean Z (M i)) Finset.univ_nonempty
  have hh := Finset.sum_le_sum (s:=Finset.univ) (fun j hj => hm j hj)
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at hh
  have hIR : (Fintype.card I : ℝ) ≤ 768 := by exact_mod_cast hI
  have hIp : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
  have hpos : 0 ≤ patchMean Z (M i) := by
    by_contra hn
    have hh' := mul_neg_of_pos_of_neg hIp (lt_of_not_ge hn)
    linarith
  have htop := mul_le_mul_of_nonneg_right hIR hpos
  exact ⟨i,by linarith⟩


end DirectedGauge

#print axioms DirectedGauge.score
#print axioms DirectedGauge.gauge
#print axioms DirectedGauge.score_gauge
#print axioms DirectedGauge.range_invariant
#print axioms DirectedGauge.nonnegative_budget
#print axioms DirectedGauge.assignment_dual_gauge
#print axioms DirectedGauge.offdiag
#print axioms DirectedGauge.row
#print axioms DirectedGauge.col
#print axioms DirectedGauge.row_offdiag
#print axioms DirectedGauge.col_offdiag
#print axioms DirectedGauge.sum_row_col
#print axioms DirectedGauge.erase_card_real
#print axioms DirectedGauge.row_gauge
#print axioms DirectedGauge.col_gauge
#print axioms DirectedGauge.center_matrix
#print axioms DirectedGauge.rectangular_complement
#print axioms DirectedGauge.rect_abs_bound
#print axioms DirectedGauge.origins
#print axioms DirectedGauge.targets
#print axioms DirectedGauge.correction_bound
#print axioms DirectedGauge.row_bound
#print axioms DirectedGauge.col_bound
#print axioms DirectedGauge.center_time_bound
#print axioms DirectedGauge.inverse_budget_scalar
#print axioms DirectedGauge.centered_budget
#print axioms DirectedGauge.retained
#print axioms DirectedGauge.endBudget
#print axioms DirectedGauge.patchMean
#print axioms DirectedGauge.patch_mean_lower
#print axioms DirectedGauge.grouped_patch_lower
