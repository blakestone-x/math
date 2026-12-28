import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

open Finset Matrix
open scoped BigOperators ComplexConjugate
namespace FermionCut
variable {X : Type*} [Fintype X] [DecidableEq X]

def samples (N : ℕ) : Finset (Finset X) := (univ : Finset X).powersetCard N

omit [DecidableEq X] in
theorem samples_card (N : ℕ) :
    (samples (X:=X) N).card = (Fintype.card X).choose N := by
  simp [samples,card_powersetCard]

omit [DecidableEq X] in
theorem samples_card_pos {N : ℕ} (hN : N≤Fintype.card X) :
    0<(samples (X:=X) N).card := by rw [samples_card]; exact Nat.choose_pos hN

/-- Exactly the finite uniform average over N distinct occupied sites. -/
noncomputable def avg (N : ℕ) (f : Finset X → ℝ) : ℝ :=
  (∑ I ∈ samples N, f I)/(samples (X:=X) N).card

def eta (I : Finset X) (x : X) : ℝ := if x∈I then 1 else 0

omit [Fintype X] in
theorem eta_sq (I : Finset X) (x : X) : eta I x * eta I x = eta I x := by
  by_cases h : x∈I <;> simp [eta,h]

/-- General finite count of N-subsets containing every forced site. -/
theorem count_contains (N : ℕ) (G : Finset X) (hG : G.card≤N) :
    ((samples N).filter (fun I => G⊆I)).card =
      (Fintype.card X-G.card).choose (N-G.card) := by
  let B := ((univ : Finset X) \ G).powersetCard (N-G.card)
  have hB : B.card = (Fintype.card X-G.card).choose (N-G.card) := by
    simp [B,card_powersetCard,card_sdiff_of_subset]
  rw [←hB]
  apply card_bij' (fun I _ => I \ G) (fun J _ => J ∪ G)
  · intro I hI
    obtain ⟨hi,hgi⟩ := mem_filter.1 hI
    have hc := (mem_powersetCard.1 hi).2
    apply mem_powersetCard.2
    exact ⟨by
      intro x hx
      exact mem_sdiff.2 ⟨mem_univ _,(mem_sdiff.1 hx).2⟩,
      by rw [card_sdiff_of_subset hgi,hc]⟩
  · intro J hJ
    obtain ⟨hsub,hc⟩ := mem_powersetCard.1 hJ
    have hd : Disjoint J G := by
      rw [disjoint_left]
      intro x hx hg
      exact (mem_sdiff.1 (hsub hx)).2 hg
    apply mem_filter.2
    exact ⟨mem_powersetCard.2 ⟨subset_univ _,by rw [card_union_of_disjoint hd,hc,Nat.sub_add_cancel hG]⟩,
      subset_union_right⟩
  · intro I hi
    exact sdiff_union_of_subset (mem_filter.1 hi).2
  · intro J hj
    ext x
    have hsub := (mem_powersetCard.1 hj).1
    simp only [mem_sdiff,mem_union]
    constructor
    · rintro ⟨h|h,hng⟩
      · exact h
      · exact (hng h).elim
    · intro h
      exact ⟨Or.inl h,(mem_sdiff.1 (hsub h)).2⟩

theorem sum_eta (N : ℕ) (x : X) (hN : 0<N) :
    (∑ I ∈ samples N, eta I x) = ((Fintype.card X-1).choose (N-1):ℝ) := by
  have hh := count_contains N ({x} : Finset X) (by simp; omega)
  have h : (∑ I ∈ samples N, eta I x) =
      (((samples N).filter (fun I => ({x}:Finset X)⊆I)).card:ℝ) := by
    calc
      _ = ∑ I ∈ (samples N).filter (fun I => ({x}:Finset X)⊆I), (1:ℝ) := by
        rw [sum_filter]
        simp [eta]
      _ = _ := by simp
  rw [h,hh,card_singleton]

theorem sum_eta_pair (N : ℕ) (x y : X) (hxy : x≠y) (hN : 2≤N) :
    (∑ I ∈ samples N, eta I x*eta I y) = ((Fintype.card X-2).choose (N-2):ℝ) := by
  have hh := count_contains N ({x,y} : Finset X) (by simpa [card_pair hxy] using hN)
  have h : (∑ I ∈ samples N, eta I x*eta I y) =
      (((samples N).filter (fun I => ({x,y}:Finset X)⊆I)).card:ℝ) := by
    calc
      _ = ∑ I ∈ (samples N).filter (fun I => ({x,y}:Finset X)⊆I), (1:ℝ) := by
        rw [sum_filter]
        apply sum_congr rfl
        intro I _
        have hsub : ({x,y}:Finset X)⊆I ↔ x∈I ∧ y∈I := by simp [insert_subset_iff]
        by_cases hx : x∈I <;> by_cases hy : y∈I <;> simp [eta,hx,hy,hsub]
      _ = _ := by simp
  rw [h,hh,card_pair hxy]

noncomputable def firstProb (N L : ℕ) : ℝ := (N:ℝ)/L
noncomputable def secondProb (N L : ℕ) : ℝ := (N:ℝ)*((N:ℝ)-1)/((L:ℝ)*((L:ℝ)-1))
noncomputable def kappa (N L : ℕ) : ℝ := (N:ℝ)*((L:ℝ)-N)/((L:ℝ)*((L:ℝ)-1))

theorem first_sub_second (N L : ℕ) (hL2 : 2≤L) :
    firstProb N L-secondProb N L=kappa N L := by
  have hL : (L:ℝ)≠0 := by exact_mod_cast (show L≠0 by omega)
  have hL1 : (L:ℝ)-1≠0 := by
    intro h
    have hh : L=1 := by exact_mod_cast (show (L:ℝ)=1 by linarith)
    omega
  unfold firstProb secondProb kappa
  field_simp
  ring

theorem choose_ratio_one (N L : ℕ) (hn : 0<N) (hL : N≤L) :
    ((L-1).choose (N-1):ℝ)/(L.choose N:ℝ)=(N:ℝ)/L := by
  have hl : 0<L := by omega
  have hh := Nat.add_one_mul_choose_eq (L-1) (N-1)
  rw [Nat.sub_add_cancel (by omega : 1≤L),Nat.sub_add_cancel (by omega : 1≤N)] at hh
  have hc : 0<L.choose N := Nat.choose_pos hL
  have hLc : (L:ℝ)≠0 := by exact_mod_cast hl.ne'
  have hCc : (L.choose N:ℝ)≠0 := by exact_mod_cast hc.ne'
  have hh' : (L:ℝ)*((L-1).choose (N-1):ℝ)=(L.choose N:ℝ)*N := by exact_mod_cast hh
  apply (div_eq_div_iff hCc hLc).2
  nlinarith

theorem choose_ratio_two (N L : ℕ) (hN : 2≤N) (hL : N≤L) :
    ((L-2).choose (N-2):ℝ)/(L.choose N:ℝ)=secondProb N L := by
  have hN1 : 0<N := by omega
  have hL2 : 2≤L := by omega
  have h1 := choose_ratio_one N L hN1 hL
  have h2 := choose_ratio_one (N-1) (L-1) (by omega) (by omega)
  have hc1 : (L.choose N:ℝ)≠0 := by exact_mod_cast (Nat.choose_pos hL).ne'
  have hc2 : ((L-1).choose (N-1):ℝ)≠0 := by
    exact_mod_cast (Nat.choose_pos (show N-1≤L-1 by omega)).ne'
  have h' : ((L-2).choose (N-2):ℝ)/(L.choose N:ℝ) =
      (((L-2).choose (N-2):ℝ)/((L-1).choose (N-1):ℝ)) *
        (((L-1).choose (N-1):ℝ)/(L.choose N:ℝ)) := by
    field_simp
  rw [h',h1]
  rw [show L-2=L-1-1 by omega,show N-2=N-1-1 by omega,h2]
  rw [Nat.cast_sub (show 1≤N by omega),Nat.cast_sub (show 1≤L by omega)]
  unfold secondProb
  simp only [Nat.cast_one]
  have hl0 : (L:ℝ)≠0 := by exact_mod_cast (show L≠0 by omega)
  have hl1 : (L:ℝ)-1≠0 := by
    intro h
    have hh : L=1 := by exact_mod_cast (show (L:ℝ)=1 by linarith)
    omega
  field_simp

theorem avg_eta (N : ℕ) (x : X) (hN : 0<N) (hL : N≤Fintype.card X) :
    avg N (fun I => eta I x)=firstProb N (Fintype.card X) := by
  unfold avg firstProb
  rw [sum_eta N x hN,samples_card]
  exact choose_ratio_one N _ hN hL

theorem avg_eta_pair (N : ℕ) (x y : X) (hxy : x≠y) (hN : 0<N)
    (hL : N≤Fintype.card X) :
    avg N (fun I => eta I x*eta I y)=secondProb N (Fintype.card X) := by
  by_cases hN2 : 2≤N
  · unfold avg
    rw [sum_eta_pair N x y hxy hN2,samples_card]
    exact choose_ratio_two N _ hN2 hL
  · have he : N=1 := by omega
    have hs : ∑ I ∈ samples N, eta I x*eta I y=0 := by
      apply sum_eq_zero
      intro I hi
      have hcard := (mem_powersetCard.1 hi).2
      by_cases hx : x∈I <;> by_cases hy : y∈I <;> simp [eta,hx,hy]
      have hsub : ({x,y}:Finset X)⊆I := by simp [insert_subset_iff,hx,hy]
      have hle := card_le_card hsub
      rw [card_pair hxy,hcard,he] at hle
      omega
    rw [avg,hs,zero_div,he]
    simp [secondProb]

omit [DecidableEq X] in
theorem avg_add (N : ℕ) (f g : Finset X→ℝ) :
    avg N (fun I => f I+g I)=avg N f+avg N g := by
  simp [avg,sum_add_distrib,add_div]

omit [DecidableEq X] in
theorem avg_sub (N : ℕ) (f g : Finset X→ℝ) :
    avg N (fun I => f I-g I)=avg N f-avg N g := by
  simp [avg,sum_sub_distrib,sub_div]

omit [DecidableEq X] in
theorem avg_mul_const (N : ℕ) (f : Finset X→ℝ) (a : ℝ) :
    avg N (fun I => f I*a)=avg N f*a := by
  unfold avg
  rw [←sum_mul]
  ring

omit [DecidableEq X] in
theorem avg_sum {Y : Type*} (N : ℕ) (s : Finset Y) (f : Y → Finset X→ℝ) :
    avg N (fun I => ∑ y ∈ s, f y I)=∑ y ∈ s, avg N (f y) := by
  unfold avg
  rw [sum_comm]
  simp_rw [div_eq_mul_inv, sum_mul]

def occupation (I : Finset X) (w : X→ℝ) : ℝ := ∑ x, eta I x*w x

theorem avg_occupation (N : ℕ) (w : X→ℝ) (hn : 0<N) (hL : N≤Fintype.card X) :
    avg N (fun I => occupation I w)=firstProb N (Fintype.card X)*(∑ x, w x) := by
  unfold occupation
  rw [avg_sum,mul_sum]
  apply sum_congr rfl
  intro x _
  rw [avg_mul_const,avg_eta N x hn hL]

theorem avg_eta_product (N : ℕ) (x y : X) (hn : 0<N) (hL : N≤Fintype.card X) :
    avg N (fun I => eta I x*eta I y)=
      if x=y then firstProb N (Fintype.card X) else secondProb N (Fintype.card X) := by
  by_cases h : x=y
  · subst y
    simp only [eta_sq]
    exact avg_eta N x hn hL
  · rw [if_neg h]
    exact avg_eta_pair N x y h hn hL

/-- Exact second moment of a linear statistic under uniformly sampled
fixed-cardinality site occupations, for arbitrary real coefficients. -/
theorem avg_occupation_sq (N : ℕ) (w : X→ℝ) (hn : 0<N) (hL : N≤Fintype.card X)
    (hL2 : 2≤Fintype.card X) :
    avg N (fun I => (occupation I w)^2)=
      secondProb N (Fintype.card X)*(∑ x, w x)^2+
        kappa N (Fintype.card X)*(∑ x, (w x)^2) := by
  let p := firstProb N (Fintype.card X)
  let q := secondProb N (Fintype.card X)
  have hk : p-q=kappa N (Fintype.card X) := first_sub_second N _ hL2
  have he : (fun I => (occupation I w)^2) =
      fun I => ∑ x : X, ∑ y : X, (eta I x*eta I y)*(w x*w y) := by
    funext I
    unfold occupation
    rw [pow_two,sum_mul]
    apply sum_congr rfl
    intro x _
    rw [mul_sum]
    apply sum_congr rfl
    intro y _
    ring
  rw [he,avg_sum]
  simp_rw [avg_sum,avg_mul_const,avg_eta_product N _ _ hn hL]
  change (∑ x : X, ∑ y : X, (if x=y then p else q)*(w x*w y)) =
    q*(∑ x, w x)^2+ kappa N (Fintype.card X)*(∑ x, (w x)^2)
  have h (x y : X) : (if x=y then p else q)*(w x*w y) =
      q*(w x*w y)+(if x=y then (p-q)*(w x*w y) else 0) := by
    split <;> ring
  simp_rw [h,sum_add_distrib,sum_ite_eq,mem_univ,if_true,←mul_sum]
  rw [pow_two,sum_mul]
  simp_rw [mul_sum,←mul_assoc]
  simp [hk,pow_two,mul_assoc]

theorem avg_occupation_variance (N : ℕ) (w : X→ℝ) (hn : 0<N)
    (hL : N≤Fintype.card X) (hL2 : 2≤Fintype.card X) (hw : ∑ x, w x=1) :
    avg N (fun I => occupation I w*(1-occupation I w)) =
      kappa N (Fintype.card X)*(1-∑ x, (w x)^2) := by
  have he : (fun I => occupation I w*(1-occupation I w)) =
      fun I => occupation I w-(occupation I w)^2 := by funext I; ring
  rw [he,avg_sub,avg_occupation N w hn hL,avg_occupation_sq N w hn hL hL2,hw]
  have hk := first_sub_second N (Fintype.card X) hL2
  nlinarith

omit [Fintype X] in
theorem sum_sq_le_sq_sum (s : Finset X) (w : X→ℝ) (hw : ∀ x∈s,0≤w x) :
    ∑ x ∈ s, (w x)^2≤(∑ x ∈ s, w x)^2 := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert x s hx ih =>
    have hx0 := hw x (mem_insert_self _ _)
    have hs := fun y hy => hw y (mem_insert_of_mem hy)
    have h := ih hs
    have hp : 0≤∑ y∈s, w y := sum_nonneg hs
    rw [sum_insert hx,sum_insert hx]
    nlinarith

def cutMass (A : Finset X) (w : X→ℝ) : ℝ := ∑ x∈A,w x

theorem cut_complement (A : Finset X) (w : X→ℝ) (hw : ∑ x, w x=1) :
    cutMass Aᶜ w=1-cutMass A w := by
  have h := Finset.sum_add_sum_compl A w
  unfold cutMass
  linarith

theorem ipr_cut_bound (A : Finset X) (w : X→ℝ) (hw : ∀ x,0≤w x)
    (hs : ∑ x, w x=1) :
    ∑ x, (w x)^2 ≤ (cutMass A w)^2+(1-cutMass A w)^2 := by
  have h := Finset.sum_add_sum_compl A (fun x => (w x)^2)
  have h1 := sum_sq_le_sq_sum A w (fun x _=>hw x)
  have h2 := sum_sq_le_sq_sum Aᶜ w (fun x _=>hw x)
  have h3 := cut_complement A w hs
  unfold cutMass at h3 ⊢
  rw [h3] at h2
  linarith

theorem kappa_nonneg (N L : ℕ) (hL : N≤L) (hL2 : 2≤L) : 0≤kappa N L := by
  unfold kappa
  have h1 : (N:ℝ)≤L := by exact_mod_cast hL
  have h2 : (1:ℝ)≤L := by exact_mod_cast (show 1≤L by omega)
  exact div_nonneg (mul_nonneg (by positivity) (sub_nonneg.mpr h1))
    (mul_nonneg (by positivity) (sub_nonneg.mpr h2))

theorem avg_occupation_cut_lower (N : ℕ) (A : Finset X) (w : X→ℝ)
    (hn : 0<N) (hL : N≤Fintype.card X) (hL2 : 2≤Fintype.card X)
    (hw : ∀ x,0≤w x) (hs : ∑ x, w x=1) :
    2*kappa N (Fintype.card X)*cutMass A w*(1-cutMass A w) ≤
      avg N (fun I => occupation I w*(1-occupation I w)) := by
  rw [avg_occupation_variance N w hn hL hL2 hs]
  have h := ipr_cut_bound A w hw hs
  have h' := mul_le_mul_of_nonneg_left
    (show 2*cutMass A w*(1-cutMass A w)≤1-∑ x,(w x)^2 by nlinarith)
    (kappa_nonneg N _ hL hL2)
  nlinarith

def occupiedComplex (I : Finset X) (z : X→ℂ) : ℂ := ∑ x, (eta I x:ℂ)*z x

theorem occupiedComplex_re (I : Finset X) (z : X→ℂ) :
    (occupiedComplex I z).re=occupation I (fun x => (z x).re) := by
  unfold occupiedComplex occupation
  change Complex.reAddGroupHom (∑ x, (eta I x:ℂ)*z x) = _
  rw [map_sum]
  simp [Complex.mul_re]

theorem occupiedComplex_im (I : Finset X) (z : X→ℂ) :
    (occupiedComplex I z).im=occupation I (fun x => (z x).im) := by
  unfold occupiedComplex occupation
  change Complex.imAddGroupHom (∑ x, (eta I x:ℂ)*z x) = _
  rw [map_sum]
  simp [Complex.mul_im]

theorem normSq_decompose (z : ℂ) : Complex.normSq z=z.re^2+z.im^2 := by
  simp [Complex.normSq,pow_two]

/-- Exact complex covariance for any coefficients; no independence assumption.
This is applicable to a cross entry of a propagated occupation projection. -/
theorem avg_occupiedComplex_normSq (N : ℕ) (z : X→ℂ) (hn : 0<N)
    (hL : N≤Fintype.card X) (hL2 : 2≤Fintype.card X) :
    avg N (fun I => Complex.normSq (occupiedComplex I z)) =
      secondProb N (Fintype.card X)*Complex.normSq (∑ x, z x)+
        kappa N (Fintype.card X)*(∑ x, Complex.normSq (z x)) := by
  simp_rw [normSq_decompose,occupiedComplex_re,occupiedComplex_im]
  rw [avg_add,avg_occupation_sq N _ hn hL hL2,avg_occupation_sq N _ hn hL hL2,sum_add_distrib]
  have hr : (∑ x,z x).re=∑ x,(z x).re := map_sum Complex.reAddGroupHom _ _
  have hi : (∑ x,z x).im=∑ x,(z x).im := map_sum Complex.imAddGroupHom _ _
  rw [hr,hi]
  ring

theorem avg_zero_sum_complex (N : ℕ) (z : X→ℂ) (hn : 0<N)
    (hL : N≤Fintype.card X) (hL2 : 2≤Fintype.card X) (hz : ∑ x,z x=0) :
    avg N (fun I => Complex.normSq (occupiedComplex I z)) =
      kappa N (Fintype.card X)*(∑ x, Complex.normSq (z x)) := by
  rw [avg_occupiedComplex_normSq N z hn hL hL2,hz]
  simp

def occupiedProjection (U : Matrix X X ℂ) (I : Finset X) : Matrix X X ℂ :=
  U * Matrix.diagonal (fun x => (eta I x:ℂ)) * Uᴴ

theorem occupiedProjection_apply (U : Matrix X X ℂ) (I : Finset X) (i j : X) :
    occupiedProjection U I i j=occupiedComplex I (fun x => U i x * conj (U j x)) := by
  unfold occupiedProjection occupiedComplex
  rw [Matrix.mul_apply]
  apply sum_congr rfl
  intro x _
  rw [Matrix.mul_diagonal,Matrix.conjTranspose_apply]
  change U i x * (eta I x:ℂ) * conj (U j x) = _
  ring

theorem row_orthogonality (U : Matrix X X ℂ) (hU : U * Uᴴ = 1)
    {i j : X} (hij : i≠j) :
    ∑ x, U i x * conj (U j x)=0 := by
  have h := congrArg (fun M : Matrix X X ℂ => M i j) hU
  change (U*Uᴴ) i j=(1:Matrix X X ℂ) i j at h
  rw [Matrix.mul_apply,Matrix.one_apply,if_neg hij] at h
  exact h

theorem avg_cross_entry (N : ℕ) (U : Matrix X X ℂ) (hU : U * Uᴴ=1)
    (i j : X) (hij : i≠j) (hn : 0<N) (hL : N≤Fintype.card X) (hL2 : 2≤Fintype.card X) :
    avg N (fun I => Complex.normSq (occupiedProjection U I i j)) =
      kappa N (Fintype.card X)*(∑ x, Complex.normSq (U i x)*Complex.normSq (U j x)) := by
  simp_rw [occupiedProjection_apply]
  rw [avg_zero_sum_complex N _ hn hL hL2 (row_orthogonality U hU hij)]
  simp [Complex.normSq_mul,Complex.normSq_conj]

def cutVariance (A : Finset X) (C : Matrix X X ℂ) : ℝ :=
  ∑ i∈A, ∑ j∈Aᶜ, Complex.normSq (C i j)

def columnMass (A : Finset X) (U : Matrix X X ℂ) (x : X) : ℝ :=
  ∑ i∈A, Complex.normSq (U i x)

theorem avg_cut_variance (N : ℕ) (A : Finset X) (U : Matrix X X ℂ)
    (hU : U*Uᴴ=1) (hn : 0<N) (hL : N≤Fintype.card X) (hL2 : 2≤Fintype.card X) :
    avg N (fun I => cutVariance A (occupiedProjection U I)) =
      kappa N (Fintype.card X)*(∑ x, columnMass A U x*columnMass Aᶜ U x) := by
  unfold cutVariance columnMass
  rw [avg_sum,mul_sum]
  simp_rw [avg_sum]
  have he (i : X) (hi : i∈A) (j : X) (hj : j∈Aᶜ) :
    avg N (fun I => Complex.normSq (occupiedProjection U I i j)) =
      kappa N (Fintype.card X)*(∑ x, Complex.normSq (U i x)*Complex.normSq (U j x)) :=
    avg_cross_entry N U hU i j (fun he => (mem_compl.1 hj) (he ▸ hi)) hn hL hL2
  calc
    _ = ∑ i∈A, ∑ j∈Aᶜ, kappa N (Fintype.card X)*
        (∑ x, Complex.normSq (U i x)*Complex.normSq (U j x)) := by
      apply sum_congr rfl
      intro i hi
      exact sum_congr rfl (he i hi)
    _ = _ := by
      simp_rw [←mul_sum]
      congr 1
      simp_rw [sum_comm (s:=Aᶜ) (t:=univ)]
      rw [sum_comm (s:=A) (t:=univ)]
      apply sum_congr rfl
      intro x _
      rw [sum_mul]
      simp_rw [mul_sum]

omit [DecidableEq X] in
/-- Genuine matrix projection row-square identity, not an assumed scalar
normalization. The Hermitian idempotent conditions are explicit. -/
theorem projection_row_sq (M : Matrix X X ℂ) (hH : Mᴴ=M) (hM : M*M=M) (i : X) :
    ∑ j, Complex.normSq (M i j)=(M i i).re := by
  have h := congrArg (fun Q : Matrix X X ℂ => Q i i) hM
  change (M*M) i i=M i i at h
  rw [Matrix.mul_apply] at h
  have he (j : X) : M j i=conj (M i j) := by
    have hh := congrArg (fun Q : Matrix X X ℂ => Q j i) hH
    change Mᴴ j i=M j i at hh
    rw [Matrix.conjTranspose_apply] at hh
    exact hh.symm
  have hh : (∑ j, ((Complex.normSq (M i j)):ℂ))=M i i := by
    calc
      _ = ∑ j, M i j * M j i := by
        apply sum_congr rfl
        intro j _
        rw [he j,Complex.normSq_eq_conj_mul_self,mul_comm]
      _ = _ := h
  have hr := congrArg Complex.reAddGroupHom hh
  rw [map_sum] at hr
  exact hr

theorem unitary_col_sq (U : Matrix X X ℂ) (hU : Uᴴ*U=1) (i : X) :
    ∑ j, Complex.normSq (U j i)=1 := by
  have h := congrArg (fun M : Matrix X X ℂ => M i i) hU
  change (Uᴴ*U) i i=(1:Matrix X X ℂ) i i at h
  rw [Matrix.mul_apply,Matrix.one_apply,if_pos rfl] at h
  simp_rw [Matrix.conjTranspose_apply] at h
  have hh : (∑ j, (Complex.normSq (U j i):ℂ))=1 := by
    simpa only [Complex.normSq_eq_conj_mul_self] using h
  have hr := congrArg Complex.reAddGroupHom hh
  rw [map_sum] at hr
  simpa using hr

theorem unitary_row_sq (U : Matrix X X ℂ) (hU : U*Uᴴ=1) (i : X) :
    ∑ j, Complex.normSq (U i j)=1 := by
  have h := congrArg (fun M : Matrix X X ℂ => M i i) hU
  change (U*Uᴴ) i i=(1:Matrix X X ℂ) i i at h
  rw [Matrix.mul_apply,Matrix.one_apply,if_pos rfl] at h
  simp_rw [Matrix.conjTranspose_apply] at h
  have hh : (∑ j, (Complex.normSq (U i j):ℂ))=1 := by
    calc
      _ = ∑ j, U i j * conj (U i j) := by
        apply sum_congr rfl
        intro j _
        rw [Complex.normSq_eq_conj_mul_self,mul_comm]
      _ = _ := h
  have hr := congrArg Complex.reAddGroupHom hh
  rw [map_sum] at hr
  simpa using hr

omit [Fintype X] [DecidableEq X] in
theorem columnMass_nonneg (A : Finset X) (U : Matrix X X ℂ) (x : X) :
    0≤columnMass A U x := sum_nonneg (fun _ _=>Complex.normSq_nonneg _)

theorem columnMass_compl (A : Finset X) (U : Matrix X X ℂ) (hU : Uᴴ*U=1) (x : X) :
    columnMass Aᶜ U x=1-columnMass A U x := by
  have h := Finset.sum_add_sum_compl A (fun i => Complex.normSq (U i x))
  rw [unitary_col_sq U hU x] at h
  unfold columnMass
  linarith

theorem columnMass_le_one (A : Finset X) (U : Matrix X X ℂ) (hU : Uᴴ*U=1) (x : X) :
    columnMass A U x≤1 := by
  have h := columnMass_nonneg Aᶜ U x
  rw [columnMass_compl A U hU x] at h
  linarith

theorem cut_norm_symmetry (A : Finset X) (U : Matrix X X ℂ)
    (hU : U*Uᴴ=1) (hV : Uᴴ*U=1) :
    cutVariance A U=cutVariance Aᶜ U := by
  let f : X→X→ℝ := fun i j=>Complex.normSq (U i j)
  have hr : ∑ i∈A, ∑ j, f i j = A.card := by
    simp [f,unitary_row_sq U hU]
  have hc : ∑ j∈A, ∑ i, f i j = A.card := by
    simp [f,unitary_col_sq U hV]
  have hr' : ∑ i∈A, ∑ j∈A, f i j + cutVariance A U=A.card := by
    unfold cutVariance
    change (∑ i∈A, ∑ j∈A, f i j)+(∑ i∈A, ∑ j∈Aᶜ, f i j)=_
    rw [←sum_add_distrib]
    simp_rw [Finset.sum_add_sum_compl]
    exact hr
  have hc' : ∑ i∈A, ∑ j∈A, f i j + cutVariance Aᶜ U=A.card := by
    unfold cutVariance
    change (∑ i∈A, ∑ j∈A, f i j)+(∑ i∈Aᶜ, ∑ j∈Aᶜᶜ, f i j)=_
    rw [compl_compl]
    rw [sum_comm (s:=A) (t:=A),sum_comm (s:=Aᶜ) (t:=A),←sum_add_distrib]
    simp_rw [Finset.sum_add_sum_compl]
    exact hc
  exact add_left_cancel (hr'.trans hc'.symm)

/-- Finite all-time random-product variance upper bound in terms of the
actual cut propagator Hilbert-Schmidt mass. -/
theorem avg_cut_upper (N : ℕ) (A : Finset X) (U : Matrix X X ℂ)
    (hU : U*Uᴴ=1) (hV : Uᴴ*U=1) (hn : 0<N) (hL : N≤Fintype.card X)
    (hL2 : 2≤Fintype.card X) :
    avg N (fun I => cutVariance A (occupiedProjection U I)) ≤
      2*kappa N (Fintype.card X)*cutVariance A U := by
  rw [avg_cut_variance N A U hU hn hL hL2]
  have hsum : (∑ x, columnMass A U x*columnMass Aᶜ U x) ≤
      (∑ x∈A, columnMass Aᶜ U x)+(∑ x∈Aᶜ,columnMass A U x) := by
    rw [←Finset.sum_add_sum_compl A (fun x=>columnMass A U x*columnMass Aᶜ U x)]
    apply add_le_add
    · exact sum_le_sum (fun x _=>mul_le_of_le_one_left (columnMass_nonneg Aᶜ U x) (columnMass_le_one A U hV x))
    · exact sum_le_sum (fun x _=>mul_le_of_le_one_right (columnMass_nonneg A U x) (columnMass_le_one Aᶜ U hV x))
  have h1 : ∑ x∈A,columnMass Aᶜ U x=cutVariance Aᶜ U := by
    unfold columnMass cutVariance
    rw [compl_compl,sum_comm]
  have h2 : ∑ x∈Aᶜ,columnMass A U x=cutVariance A U := by
    unfold columnMass cutVariance
    rw [sum_comm]
  rw [h1,h2,←cut_norm_symmetry A U hU hV] at hsum
  have h := mul_le_mul_of_nonneg_left hsum (kappa_nonneg N _ hL hL2)
  nlinarith

def offSq (M : Matrix X X ℂ) (i j : X) : ℝ :=
  if i=j then 0 else Complex.normSq (M i j)

omit [Fintype X] in
theorem offSq_nonneg (M : Matrix X X ℂ) (i j : X) : 0≤offSq M i j := by
  unfold offSq
  split
  · rfl
  · exact Complex.normSq_nonneg _

omit [Fintype X] [DecidableEq X] in
theorem hermitian_entry (M : Matrix X X ℂ) (hH : Mᴴ=M) (i j : X) :
    M j i=conj (M i j) := by
  have h := congrArg (fun Q : Matrix X X ℂ => Q j i) hH
  change Mᴴ j i=M j i at h
  rw [Matrix.conjTranspose_apply] at h
  exact h.symm

omit [Fintype X] in
theorem offSq_symm (M : Matrix X X ℂ) (hH : Mᴴ=M) (i j : X) :
    offSq M i j=offSq M j i := by
  by_cases he : i=j
  · subst j; rfl
  · simp only [offSq,if_neg he,if_neg (Ne.symm he)]
    rw [hermitian_entry M hH i j,Complex.normSq_conj]

def diagonalReal (M : Matrix X X ℂ) (i : X) : ℝ := (M i i).re

omit [Fintype X] [DecidableEq X] in
theorem diagonal_normSq (M : Matrix X X ℂ) (hH : Mᴴ=M) (i : X) :
    Complex.normSq (M i i)=(diagonalReal M i)^2 := by
  have h := congrArg Complex.im (hermitian_entry M hH i i)
  simp at h
  have hi : (M i i).im=0 := by linarith
  rw [normSq_decompose,hi]
  simp [diagonalReal]

theorem offSq_row (M : Matrix X X ℂ) (hH : Mᴴ=M) (hM : M*M=M) (i : X) :
    ∑ j, offSq M i j=diagonalReal M i*(1-diagonalReal M i) := by
  have h : ∀ j, offSq M i j = Complex.normSq (M i j) -
      (if i=j then Complex.normSq (M i i) else 0) := by
    intro j
    unfold offSq
    split
    · next he => subst j; simp
    · simp
  simp_rw [h,sum_sub_distrib,sum_ite_eq,mem_univ,if_true]
  rw [projection_row_sq M hH hM i,diagonal_normSq M hH i]
  unfold diagonalReal
  ring

theorem diagonalReal_mem (M : Matrix X X ℂ) (hH : Mᴴ=M) (hM : M*M=M) (i : X) :
    0≤diagonalReal M i ∧ diagonalReal M i≤1 := by
  have h0 : 0≤∑ j, Complex.normSq (M i j) :=
    sum_nonneg (fun _ _ => Complex.normSq_nonneg _)
  rw [projection_row_sq M hH hM i] at h0
  have h0' : 0≤diagonalReal M i := h0
  have h1 : 0≤∑ j,offSq M i j := sum_nonneg (fun _ _=>offSq_nonneg _ _ _)
  rw [offSq_row M hH hM i] at h1
  constructor
  · exact h0'
  · by_contra! hh
    nlinarith

theorem pair_balance {a b : ℝ} (_ha : 0≤a) (_ha' : a≤1) (hb : 0≤b) (hb' : b≤1) :
    min a (1-a) ≤ a*(1-b)+b*(1-a) := by
  by_cases h : a≤1-a
  · rw [min_eq_left h]
    nlinarith [mul_nonneg (sub_nonneg.mpr (show 2*a≤1 by linarith)) hb]
  · rw [min_eq_right (by linarith)]
    nlinarith [mul_nonneg (show 0≤2*a-1 by linarith) (sub_nonneg.mpr hb')]

def weightedOff (M : Matrix X X ℂ) (a : X→ℝ) : ℝ :=
  ∑ i, ∑ j, offSq M i j*a i*(1-a j)

/-- Deterministic nonresonant off-diagonal term bound for the actual
Hermitian projection M in the eigenbasis. The extra coherent zero-gap
block in the variance mean is nonnegative and not needed. -/
theorem weightedOff_lower (M : Matrix X X ℂ) (hH : Mᴴ=M) (hM : M*M=M)
    (a : X→ℝ) (ha : ∀ i,0≤a i) (ha' : ∀ i,a i≤1) :
    (1/2:ℝ)*(∑ i, min (a i) (1-a i)*diagonalReal M i*(1-diagonalReal M i)) ≤
      weightedOff M a := by
  have hs : ∑ i : X,∑ j : X,offSq M i j*a j*(1-a i)=weightedOff M a := by
    unfold weightedOff
    rw [sum_comm]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro j _
    rw [offSq_symm M hH j i]
  have hp :
      (∑ i : X,∑ j : X, offSq M i j*min (a i) (1-a i)) ≤
        ∑ i : X,∑ j : X, offSq M i j*(a i*(1-a j)+a j*(1-a i)) := by
    apply sum_le_sum
    intro i _
    apply sum_le_sum
    intro j _
    exact mul_le_mul_of_nonneg_left (pair_balance (ha i) (ha' i) (ha j) (ha' j)) (offSq_nonneg M i j)
  have hr : (∑ i : X,∑ j : X, offSq M i j*min (a i) (1-a i)) =
      ∑ i : X,min (a i) (1-a i)*diagonalReal M i*(1-diagonalReal M i) := by
    apply sum_congr rfl
    intro i _
    rw [←sum_mul,offSq_row M hH hM i]
    ring
  simp_rw [mul_add,←mul_assoc,sum_add_distrib] at hp
  rw [hr] at hp
  change _≤weightedOff M a+(∑ i : X,∑ j : X,offSq M i j*a j*(1-a i)) at hp
  rw [hs] at hp
  linarith

def occupationDiagonal (I : Finset X) : Matrix X X ℂ :=
  Matrix.diagonal (fun x => (eta I x:ℂ))

omit [Fintype X] in
theorem occupationDiagonal_hermitian (I : Finset X) :
    (occupationDiagonal I)ᴴ=occupationDiagonal I := by
  ext i j
  by_cases he : i=j
  · subst j
    simp [occupationDiagonal,Matrix.conjTranspose_apply]
  · simp [occupationDiagonal,Matrix.conjTranspose_apply,he,Ne.symm he]

theorem occupationDiagonal_idem (I : Finset X) :
    occupationDiagonal I*occupationDiagonal I=occupationDiagonal I := by
  unfold occupationDiagonal
  rw [Matrix.diagonal_mul_diagonal]
  congr 1
  funext i
  exact_mod_cast eta_sq I i

theorem occupiedProjection_hermitian (U : Matrix X X ℂ) (I : Finset X) :
    (occupiedProjection U I)ᴴ=occupiedProjection U I := by
  change (U*occupationDiagonal I*Uᴴ)ᴴ=U*occupationDiagonal I*Uᴴ
  rw [Matrix.conjTranspose_mul,Matrix.conjTranspose_mul,
    Matrix.conjTranspose_conjTranspose,occupationDiagonal_hermitian,Matrix.mul_assoc]

theorem occupiedProjection_idem (U : Matrix X X ℂ) (I : Finset X) (hU : Uᴴ*U=1) :
    occupiedProjection U I*occupiedProjection U I=occupiedProjection U I := by
  change (U*occupationDiagonal I*Uᴴ)*(U*occupationDiagonal I*Uᴴ)=U*occupationDiagonal I*Uᴴ
  calc
    _ = U*occupationDiagonal I*(Uᴴ*U)*occupationDiagonal I*Uᴴ := by
      simp only [Matrix.mul_assoc]
    _ = _ := by rw [hU,mul_one,Matrix.mul_assoc U,occupationDiagonal_idem]

/-- Exact trace-of-number-variance compression identity for the full
Hermitian idempotent covariance matrix. -/
theorem cut_variance_trace (A : Finset X) (C : Matrix X X ℂ) (hH : Cᴴ=C) (hM : C*C=C) :
    cutVariance A C= ∑ i∈A, ((C i i).re-∑ j∈A, Complex.normSq (C i j)) := by
  unfold cutVariance
  apply sum_congr rfl
  intro i _
  have h := Finset.sum_add_sum_compl A (fun j=>Complex.normSq (C i j))
  rw [projection_row_sq C hH hM i] at h
  linarith

theorem eigenbasis_diag (U : Matrix X X ℂ) (I : Finset X) (i : X) :
    diagonalReal (occupiedProjection Uᴴ I) i =
      occupation I (fun x=>Complex.normSq (U x i)) := by
  unfold diagonalReal
  rw [occupiedProjection_apply,occupiedComplex_re]
  unfold occupation
  apply sum_congr rfl
  intro x _
  congr 1
  change (conj (U x i)*conj (conj (U x i))).re=Complex.normSq (U x i)
  simp only [Complex.conj_conj]
  rw [←Complex.normSq_eq_conj_mul_self,Complex.ofReal_re]

omit [DecidableEq X] in
theorem avg_mono (N : ℕ) (f g : Finset X→ℝ) (hg : ∀ I∈samples N,f I≤g I) :
    avg N f≤avg N g := by
  unfold avg
  exact div_le_div_of_nonneg_right (sum_le_sum hg) (by positivity)

omit [DecidableEq X] in
theorem avg_const_mul (N : ℕ) (f : Finset X→ℝ) (a : ℝ) :
    avg N (fun I => a*f I)=a*avg N f := by
  simp_rw [mul_comm a]
  rw [avg_mul_const]

theorem min_mass_nonneg {a : ℝ} (ha : 0≤a) (ha' : a≤1) : 0≤min a (1-a) :=
  le_min ha (sub_nonneg.mpr ha')

theorem min_mass_ge_product {a : ℝ} (_ha : 0≤a) (_ha' : a≤1) :
    a*(1-a)≤min a (1-a) := by
  exact le_min (by nlinarith [sq_nonneg a]) (by nlinarith [sq_nonneg (1-a)])

/-- Actual averaged off-diagonal spectral term in the eigenbasis.  The
columns of U specify the cut weights and uniformly chosen occupied sites
specify the projection M=Uᴴ D_I U. -/
theorem avg_weightedOff_cut_lower (N : ℕ) (A : Finset X) (U : Matrix X X ℂ)
    (hU : U*Uᴴ=1) (hV : Uᴴ*U=1) (hn : 0<N) (hL : N≤Fintype.card X)
    (hL2 : 2≤Fintype.card X) :
    kappa N (Fintype.card X)*(∑ i, (columnMass A U i*(1-columnMass A U i))^2) ≤
      avg N (fun I=>weightedOff (occupiedProjection Uᴴ I) (columnMass A U)) := by
  let a := columnMass A U
  let b (I : Finset X) (i : X) := diagonalReal (occupiedProjection Uᴴ I) i
  have h0 := avg_mono N
    (fun I=> (1/2:ℝ)*(∑ i, min (a i) (1-a i)*b I i*(1-b I i)))
    (fun I=>weightedOff (occupiedProjection Uᴴ I) a)
    (fun I _ => weightedOff_lower _ (occupiedProjection_hermitian _ _)
      (occupiedProjection_idem _ _ (by rw [Matrix.conjTranspose_conjTranspose]; exact hU))
      _ (columnMass_nonneg A U) (columnMass_le_one A U hV))
  rw [avg_const_mul,avg_sum] at h0
  have he (i : X) :
      avg N (fun I=>min (a i) (1-a i)*b I i*(1-b I i)) =
      min (a i) (1-a i)*avg N (fun I=>b I i*(1-b I i)) := by
    rw [←avg_const_mul]
    congr 1
    funext I
    ring
  simp_rw [he] at h0
  have hk := kappa_nonneg N _ hL hL2
  have h1 (i : X) : 2*kappa N (Fintype.card X)*a i*(1-a i) ≤
      avg N (fun I=>b I i*(1-b I i)) := by
    simp only [b,eigenbasis_diag]
    exact avg_occupation_cut_lower N A (fun x=>Complex.normSq (U x i)) hn hL hL2
      (fun x=>Complex.normSq_nonneg _) (unitary_col_sq U hV i)
  have h2 : (∑ i, 2*kappa N (Fintype.card X)*(a i*(1-a i))^2) ≤
      ∑ i, min (a i) (1-a i)*avg N (fun I=>b I i*(1-b I i)) := by
    apply sum_le_sum
    intro i _
    have hp := min_mass_nonneg (columnMass_nonneg A U i) (columnMass_le_one A U hV i)
    have hm := min_mass_ge_product (columnMass_nonneg A U i) (columnMass_le_one A U hV i)
    have hprod : 0≤a i*(1-a i) := mul_nonneg (columnMass_nonneg A U i)
      (sub_nonneg.mpr (columnMass_le_one A U hV i))
    have hh := mul_le_mul_of_nonneg_left (h1 i) hp
    have hj := mul_le_mul_of_nonneg_right hm (mul_nonneg (mul_nonneg (show (0:ℝ)≤2 by norm_num) hk) hprod)
    nlinarith
  rw [←mul_sum] at h2
  change _ ≤ avg N (fun I=>weightedOff (occupiedProjection Uᴴ I) a)
  nlinarith

def spectralCutMass (A : Finset X) (U : Matrix X X ℂ) : ℝ :=
  ∑ i, columnMass A U i*(1-columnMass A U i)

omit [DecidableEq X] in
theorem sum_sq_lower (f : X→ℝ) (h : 0<Fintype.card X) :
    (∑ i, f i)^2/(Fintype.card X:ℝ)≤∑ i, (f i)^2 := by
  have hL : 0<(Fintype.card X:ℝ) := by exact_mod_cast h
  apply (div_le_iff₀ hL).2
  have hh := sq_sum_le_card_mul_sum_sq (s:=(univ : Finset X)) (f:=f)
  simpa [mul_comm] using hh

theorem avg_weightedOff_mass_lower (N : ℕ) (A : Finset X) (U : Matrix X X ℂ)
    (hU : U*Uᴴ=1) (hV : Uᴴ*U=1) (hn : 0<N) (hL : N≤Fintype.card X)
    (hL2 : 2≤Fintype.card X) :
    kappa N (Fintype.card X)*(spectralCutMass A U)^2/(Fintype.card X:ℝ) ≤
      avg N (fun I=>weightedOff (occupiedProjection Uᴴ I) (columnMass A U)) := by
  have h := sum_sq_lower (fun i=>columnMass A U i*(1-columnMass A U i))
    (show 0<Fintype.card X by omega)
  have hh := mul_le_mul_of_nonneg_left h (kappa_nonneg N _ hL hL2)
  rw [←mul_div_assoc] at hh
  exact hh.trans (avg_weightedOff_cut_lower N A U hU hV hn hL hL2)

/-- The aligned domain wall has b_i=a_i exactly; no random occupation
or extra balance hypothesis is needed for this spectral lower term. -/
theorem domainWall_diag (U : Matrix X X ℂ) (A : Finset X) (i : X) :
    diagonalReal (occupiedProjection Uᴴ A) i=columnMass A U i := by
  rw [eigenbasis_diag]
  unfold occupation columnMass
  simp only [eta]
  simp_rw [ite_mul,one_mul,zero_mul]
  rw [←sum_filter]
  congr 1
  ext x
  simp

theorem domainWall_weightedOff_lower (A : Finset X) (U : Matrix X X ℂ)
    (hU : U*Uᴴ=1) (hV : Uᴴ*U=1) :
    (1/2:ℝ)*(∑ i, (columnMass A U i*(1-columnMass A U i))^2) ≤
      weightedOff (occupiedProjection Uᴴ A) (columnMass A U) := by
  let a := columnMass A U
  have h := weightedOff_lower (occupiedProjection Uᴴ A)
    (occupiedProjection_hermitian _ _)
    (occupiedProjection_idem _ _ (by rw [Matrix.conjTranspose_conjTranspose]; exact hU))
    a (columnMass_nonneg A U) (columnMass_le_one A U hV)
  simp_rw [domainWall_diag] at h
  have h1 : (∑ i : X, (a i*(1-a i))^2) ≤ ∑ i, min (a i) (1-a i)*a i*(1-a i) := by
    apply sum_le_sum
    intro i _
    have hab := min_mass_ge_product (columnMass_nonneg A U i) (columnMass_le_one A U hV i)
    have hp : 0≤a i*(1-a i) := mul_nonneg (columnMass_nonneg A U i)
      (sub_nonneg.mpr (columnMass_le_one A U hV i))
    have hh := mul_le_mul_of_nonneg_right hab hp
    nlinarith
  change _ ≤ weightedOff (occupiedProjection Uᴴ A) a
  nlinarith

end FermionCut
#print axioms FermionCut.samples
#print axioms FermionCut.samples_card
#print axioms FermionCut.samples_card_pos
#print axioms FermionCut.avg
#print axioms FermionCut.eta
#print axioms FermionCut.eta_sq
#print axioms FermionCut.count_contains
#print axioms FermionCut.sum_eta
#print axioms FermionCut.sum_eta_pair
#print axioms FermionCut.firstProb
#print axioms FermionCut.secondProb
#print axioms FermionCut.kappa
#print axioms FermionCut.first_sub_second
#print axioms FermionCut.choose_ratio_one
#print axioms FermionCut.choose_ratio_two
#print axioms FermionCut.avg_eta
#print axioms FermionCut.avg_eta_pair
#print axioms FermionCut.avg_add
#print axioms FermionCut.avg_sub
#print axioms FermionCut.avg_mul_const
#print axioms FermionCut.avg_sum
#print axioms FermionCut.occupation
#print axioms FermionCut.avg_occupation
#print axioms FermionCut.avg_eta_product
#print axioms FermionCut.avg_occupation_sq
#print axioms FermionCut.avg_occupation_variance
#print axioms FermionCut.sum_sq_le_sq_sum
#print axioms FermionCut.cutMass
#print axioms FermionCut.cut_complement
#print axioms FermionCut.ipr_cut_bound
#print axioms FermionCut.kappa_nonneg
#print axioms FermionCut.avg_occupation_cut_lower
#print axioms FermionCut.occupiedComplex
#print axioms FermionCut.occupiedComplex_re
#print axioms FermionCut.occupiedComplex_im
#print axioms FermionCut.normSq_decompose
#print axioms FermionCut.avg_occupiedComplex_normSq
#print axioms FermionCut.avg_zero_sum_complex
#print axioms FermionCut.occupiedProjection
#print axioms FermionCut.occupiedProjection_apply
#print axioms FermionCut.row_orthogonality
#print axioms FermionCut.avg_cross_entry
#print axioms FermionCut.cutVariance
#print axioms FermionCut.columnMass
#print axioms FermionCut.avg_cut_variance
#print axioms FermionCut.projection_row_sq
#print axioms FermionCut.unitary_col_sq
#print axioms FermionCut.unitary_row_sq
#print axioms FermionCut.columnMass_nonneg
#print axioms FermionCut.columnMass_compl
#print axioms FermionCut.columnMass_le_one
#print axioms FermionCut.cut_norm_symmetry
#print axioms FermionCut.avg_cut_upper
#print axioms FermionCut.offSq
#print axioms FermionCut.offSq_nonneg
#print axioms FermionCut.hermitian_entry
#print axioms FermionCut.offSq_symm
#print axioms FermionCut.diagonalReal
#print axioms FermionCut.diagonal_normSq
#print axioms FermionCut.offSq_row
#print axioms FermionCut.diagonalReal_mem
#print axioms FermionCut.pair_balance
#print axioms FermionCut.weightedOff
#print axioms FermionCut.weightedOff_lower
#print axioms FermionCut.occupationDiagonal
#print axioms FermionCut.occupationDiagonal_hermitian
#print axioms FermionCut.occupationDiagonal_idem
#print axioms FermionCut.occupiedProjection_hermitian
#print axioms FermionCut.occupiedProjection_idem
#print axioms FermionCut.cut_variance_trace
#print axioms FermionCut.eigenbasis_diag
#print axioms FermionCut.avg_mono
#print axioms FermionCut.avg_const_mul
#print axioms FermionCut.min_mass_nonneg
#print axioms FermionCut.min_mass_ge_product
#print axioms FermionCut.avg_weightedOff_cut_lower
#print axioms FermionCut.spectralCutMass
#print axioms FermionCut.sum_sq_lower
#print axioms FermionCut.avg_weightedOff_mass_lower
#print axioms FermionCut.domainWall_diag
#print axioms FermionCut.domainWall_weightedOff_lower
