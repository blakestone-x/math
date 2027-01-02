import ReverseCut

noncomputable section

namespace AldousLi
open Finset
variable {V : Type*} [DecidableEq V] [Fintype V]

def degree (w : V→V→ℝ) (U : Finset V) (a : V) := ∑ b∈U,w a b

def LargeCuts (w : V→V→ℝ) (r : ℕ) (g : ℝ) : Prop :=
  ∀ A : Finset V, r≤A.card → r≤(complement A).card →
    (g/4)*(min A.card (complement A).card:ℝ)≤cut w A (complement A)

omit [DecidableEq V] [Fintype V] in
theorem degree_mono (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) {A B : Finset V} (h : A⊆B) (a : V) :
    degree w A a≤degree w B a :=
  Finset.sum_le_sum_of_subset_of_nonneg h (fun b _ _=>hw a b)

theorem cut_le_degree_sum (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (A : Finset V) :
    cut w A (complement A)≤∑ a∈A,degree w Finset.univ a :=
  Finset.sum_le_sum (fun a _=>degree_mono w hw (Finset.subset_univ _) a)

theorem forward_peeling (w : V→V→ℝ) (hw : ∀ a b,0≤w a b)
    (g cap : ℝ) (hg : 0<g) (r : ℕ) (hr : 0<r) (hrm : 4*r≤Fintype.card V)
    (hlarge : LargeCuts w r g) (S : Finset V) (hs : S.card<r)
    (hcost : cut w S (complement S)≤g*(r:ℝ)/32)
    (hcap : ∀ a∉S,degree w Finset.univ a≤cap) :
    ∃ W : Finset V, W⊆complement S ∧ Fintype.card V-r+1≤W.card ∧
      Expands w W (g/64) ∧ ∀ a∈W,degree w W a≤cap := by
  have hc : cut w S (complement S)≤g*(r:ℝ)/32+(g/64)*(S.card:ℝ) :=
    hcost.trans (le_add_of_nonneg_right (by positivity))
  obtain ⟨A,hSA,ha,hend⟩ := peel_from w hw (g/64) (g*(r:ℝ)/32) (by positivity) r S hs hc
  rcases hend with ⟨hAr,hExp⟩|⟨hAr,hsize⟩
  · refine ⟨complement A,complement_antitone hSA,?_,hExp,?_⟩
    · have h := card_complement A
      omega
    · intro a ha
      have hna : a∉S := fun hh=>(Finset.mem_sdiff.mp ha).2 (hSA hh)
      exact (degree_mono w hw (Finset.subset_univ _) a).trans (hcap a hna)
  · have hb := card_complement A
    have hrB : r≤(complement A).card := by omega
    have hmin : 3*A.card≤5*min A.card (complement A).card := by omega
    have h1 := hlarge A hAr hrB
    have hminR : (3:ℝ)*A.card≤5*(min A.card (complement A).card:ℝ) := by exact_mod_cast hmin
    have hArR : (r:ℝ)≤A.card := by exact_mod_cast hAr
    have hpos : 0<(A.card:ℝ) := by exact_mod_cast (hr.trans_le hAr)
    exfalso
    nlinarith [mul_le_mul_of_nonneg_left hminR hg.le,mul_le_mul_of_nonneg_left hArR hg.le,mul_pos hg hpos]

def highDegree (w : V→V→ℝ) (L : ℝ) : Finset V :=
  Finset.univ.filter (fun a=>2*L<degree w Finset.univ a)

def excess (w : V→V→ℝ) (L : ℝ) : ℝ :=
  ∑ a, max (degree w Finset.univ a-L) 0

omit [DecidableEq V] in
theorem trim_degree_sum (w : V→V→ℝ) (L : ℝ) :
    ∑ a∈highDegree w L,degree w Finset.univ a ≤ 2*excess w L := by
  unfold excess
  rw [Finset.mul_sum]
  calc
    _ ≤ ∑ a∈highDegree w L,2*max (degree w Finset.univ a-L) 0 := by
      apply Finset.sum_le_sum
      intro a ha
      have h := (Finset.mem_filter.mp ha).2
      have hh := le_max_left (degree w Finset.univ a-L) 0
      linarith
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun a _ _=>by positivity)

omit [DecidableEq V] in
theorem trim_small (w : V→V→ℝ) (g L : ℝ) (hg : 0<g) (hL : g/2≤L)
    (r : ℕ) (hr : 0<r) (hQ : excess w L≤g*(r:ℝ)/64) :
    (highDegree w L).card<r := by
  have hsum := trim_degree_sum w L
  have hlow : g*((highDegree w L).card:ℝ)≤∑ a∈highDegree w L,degree w Finset.univ a := by
    calc
      _ = ∑ _a∈highDegree w L,g := by simp [mul_comm]
      _ ≤ _ := Finset.sum_le_sum (fun a ha=>by
        have hh := (Finset.mem_filter.mp ha).2
        linarith)
  by_contra! h
  have hr' : 0<(r:ℝ) := by exact_mod_cast hr
  have hh : (r:ℝ)≤(highDegree w L).card := by exact_mod_cast h
  nlinarith [mul_le_mul_of_nonneg_left hh hg.le,mul_pos hg hr']

theorem forward_deterministic (w : V→V→ℝ) (hw : ∀ a b,0≤w a b)
    (g L : ℝ) (hg : 0<g) (hL : g/2≤L)
    (r : ℕ) (hr : 0<r) (hrm : 4*r≤Fintype.card V)
    (hlarge : LargeCuts w r g) (hQ : excess w L≤g*(r:ℝ)/64) :
    ∃ W : Finset V, Fintype.card V-r+1≤W.card ∧ Expands w W (g/64) ∧
      ∀ a∈W,degree w W a≤2*L := by
  let S := highDegree w L
  have hs : S.card<r := trim_small w g L hg hL r hr hQ
  have hc := cut_le_degree_sum w hw S
  have hsum := trim_degree_sum w L
  have hcost : cut w S (complement S)≤g*(r:ℝ)/32 := by
    change (∑ a∈S,degree w Finset.univ a)≤_ at hsum
    linarith
  have hcap : ∀ a∉S, degree w Finset.univ a≤2*L := by
    intro a ha
    by_contra! hh
    exact ha (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hh⟩)
  obtain ⟨W,_,hW,he,hc⟩ := forward_peeling w hw g (2*L) hg r hr hrm hlarge S hs hcost hcap
  exact ⟨W,hW,he,hc⟩

end AldousLi

#print axioms AldousLi.degree
#print axioms AldousLi.LargeCuts
#print axioms AldousLi.degree_mono
#print axioms AldousLi.cut_le_degree_sum
#print axioms AldousLi.forward_peeling
#print axioms AldousLi.highDegree
#print axioms AldousLi.excess
#print axioms AldousLi.trim_degree_sum
#print axioms AldousLi.trim_small
#print axioms AldousLi.forward_deterministic
