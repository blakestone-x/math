import StrictPD
import Mathlib.Topology.NhdsWithin
import Mathlib.Topology.Algebra.Order.Archimedean
open scoped BigOperators Matrix ComplexOrder Topology
open Filter
namespace HornPatterns
noncomputable section
def RationalEntries {ι : Type*} (A : Matrix ι ι C) : Prop :=
  ∀ i j, ∃ q : ℚ, A i j=(q:C)
theorem rational_rankOne (u : Two→ℚ) : RationalEntries (rankOne (fun j => (u j:C))) := by
  intro i j
  refine ⟨u i*u j,?_⟩
  simp [rankOne,Matrix.vecMulVec]
theorem rational_add {ι : Type*} (A B : Matrix ι ι C) (hA : RationalEntries A) (hB : RationalEntries B) :
  RationalEntries (A+B) := by
  intro i j
  obtain ⟨a,ha⟩ := hA i j
  obtain ⟨b,hb⟩ := hB i j
  exact ⟨a+b,by simp [ha,hb]⟩
theorem rational_embed {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ] (e : ι↪κ)
  (A : Matrix ι ι C) (hA : RationalEntries A) : RationalEntries (embedMatrix e A) := by
  classical
  intro i j
  by_cases hi : i∈Set.range e
  · by_cases hj : j∈Set.range e
    · obtain ⟨u,rfl⟩ := hi
      obtain ⟨v,rfl⟩ := hj
      simpa only [embed_entry] using hA u v
    · exact ⟨0,by simpa using embed_entry_zero_right e A i j hj⟩
  · exact ⟨0,by simpa using embed_entry_zero_left e A i j hi⟩
variable {n : ℕ} [NeZero n]
omit [NeZero n] in theorem oddMat_continuous : Continuous (oddMat (n:=n)) := by
  apply continuous_pi
  intro p
  apply continuous_pi
  intro q
  unfold oddMat rankOne Matrix.vecMulVec
  split_ifs <;> fun_prop
omit [NeZero n] in theorem dense_rational_vectors : DenseRange (fun u : ZMod n→Two→ℚ => fun i j => (u i j:ℝ)) := by
  exact DenseRange.piMap (fun i : ZMod n => DenseRange.piMap (fun j : Two => Rat.denseRange_cast (𝕜:=ℝ)))
omit [NeZero n] in theorem oddMat_rational (u : ZMod n→Two→ℚ) :
  RationalEntries (oddMat (fun i j => (u i j:ℝ))) := by
  rintro ⟨i,p⟩ ⟨j,q⟩
  have hr (k : ZMod n) : ∃ r : ℚ, rankOne (fun s => ((u k s:ℝ):C)) p q = (r:C) := by
    refine ⟨u k p*u k q,?_⟩
    simp [rankOne,Matrix.vecMulVec]
  by_cases h1 : j=i-1 <;> by_cases h2 : j=i+1
  · obtain ⟨a,ha⟩ := hr (i-1)
    obtain ⟨b,hb⟩ := hr i
    exact ⟨a+b,by simp only [oddMat,if_pos h1,if_pos h2,ha,hb,Rat.cast_add]⟩
  · simpa only [oddMat,if_pos h1,if_neg h2,add_zero] using hr (i-1)
  · simpa only [oddMat,if_neg h1,if_pos h2,zero_add] using hr i
  · exact ⟨0,by simp only [oddMat,if_neg h1,if_neg h2,zero_add,Rat.cast_zero]⟩
theorem rational_odd_cycle_counterexample (hn : 3≤n) (ho : Odd n) :
  ∃ u : ZMod n→Two→ℚ, (oddMat (fun i j => (u i j:ℝ))).IsHermitian ∧
    BlockFamily oddSupport (oddMat (fun i j => (u i j:ℝ))) ∧
    RationalEntries (oddMat (fun i j => (u i j:ℝ))) ∧
    ¬Perron _ (oddMat (fun i j => (u i j:ℝ))) := by
  let U := oddMat (n:=n) ⁻¹' {A : Matrix (ZMod n×Two) (ZMod n×Two) C | ¬Perron _ A}
  have hU : IsOpen U := perron_closed.isOpen_compl.preimage oddMat_continuous
  have hnU : U.Nonempty := ⟨trigVec,(actual_odd_cycle_counterexample hn ho).2.2⟩
  obtain ⟨u,hu⟩ := dense_rational_vectors.exists_mem_open hU hnU
  exact ⟨u,oddMat_hermitian _,odd_family _,oddMat_rational u,hu⟩
theorem rational_star : RationalEntries (blockStar (15/8)) := by
  rintro ⟨i,p⟩ ⟨j,q⟩
  have h1 := rational_rankOne (![1,0] : Two→ℚ) p q
  have h2 := rational_rankOne (![0,1] : Two→ℚ) p q
  have h3 := rational_rankOne (![1,15/8] : Two→ℚ) p q
  have h4 := rational_rankOne (![-(15/8),1] : Two→ℚ) p q
  have H1 : (fun k : Two => ((![1,0] : Two→ℚ) k:C)) = ![1,0] := by funext k; fin_cases k <;> norm_num
  have H2 : (fun k : Two => ((![0,1] : Two→ℚ) k:C)) = ![0,1] := by funext k; fin_cases k <;> norm_num
  have H3 : (fun k : Two => ((![1,15/8] : Two→ℚ) k:C)) = ![1,((15/8:ℝ):C)] := by funext k; fin_cases k <;> norm_num
  have H4 : (fun k : Two => (( ![-(15/8),1] : Two→ℚ) k:C)) = ![-((15/8:ℝ):C),1] := by funext k; fin_cases k <;> norm_num
  rw [H1] at h1; rw [H2] at h2; rw [H3] at h3; rw [H4] at h4
  unfold blockStar
  split_ifs <;> first | exact h1 | exact h2 | exact h3 | exact h4 | exact ⟨0,by simp⟩
theorem rational_loop : RationalEntries loopMat := by
  rintro ⟨i,p⟩ ⟨j,q⟩
  have h1 := rational_rankOne (![1,-1] : Two→ℚ) p q
  have h2 := rational_rankOne (![4,0] : Two→ℚ) p q
  have h3 := rational_rankOne (![1,4] : Two→ℚ) p q
  have H1 : (fun k : Two => ((![1,-1] : Two→ℚ) k:C)) = ![1,-1] := by funext k; fin_cases k <;> norm_num
  have H2 : (fun k : Two => ((![4,0] : Two→ℚ) k:C)) = ![4,0] := by funext k; fin_cases k <;> norm_num
  have H3 : (fun k : Two => ((![1,4] : Two→ℚ) k:C)) = ![1,4] := by funext k; fin_cases k <;> norm_num
  rw [H1] at h1; rw [H2] at h2; rw [H3] at h3
  unfold loopMat
  split_ifs <;> first | exact h1 | exact h2 | exact h3 | exact ⟨0,by simp⟩
omit [NeZero n] in theorem rational_cycle : RationalEntries (cycleMat (n:=n)) := by
  rintro ⟨i,p⟩ ⟨j,q⟩
  have h1 := rational_rankOne (![1,1] : Two→ℚ) p q
  have h2 := rational_rankOne (![-1,2] : Two→ℚ) p q
  have h3 := rational_rankOne (![1,0] : Two→ℚ) p q
  have H1 : (fun k : Two => ((![1,1] : Two→ℚ) k:C)) = ![1,1] := by funext k; fin_cases k <;> norm_num
  have H2 : (fun k : Two => (( ![-1,2] : Two→ℚ) k:C)) = ![-1,2] := by funext k; fin_cases k <;> norm_num
  have H3 : (fun k : Two => ((![1,0] : Two→ℚ) k:C)) = ![1,0] := by funext k; fin_cases k <;> norm_num
  rw [H1] at h1; rw [H2] at h2; rw [H3] at h3
  unfold cycleMat cycleVec
  split_ifs <;> first | exact h1 | exact h2 | exact h3 | exact ⟨0,by simp⟩
variable {V W V' W' : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
  [Fintype V'] [DecidableEq V'] [Fintype W'] [DecidableEq W']
def UniversalRationalPSD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, BlockFamily R A→RationalEntries A→Perron _ A
def UniversalRationalHermitianPSD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, A.IsHermitian→BlockFamily R A→RationalEntries A→Perron _ A
theorem rational_bad_transfer [Nonempty V] [Nonempty W] (R : V→V→Prop) (R' : V'→V'→Prop)
  (e : V ↪ V') (f : W ↪ W') (he : ∀ i j, R i j→R' (e i) (e j))
  (A : Matrix (V×W) (V×W) C) (hA : BlockFamily R A) (hQ : RationalEntries A) (hbad : ¬Perron _ A) :
  ¬UniversalRationalPSD (W:=W') R' := by
  intro H
  exact embed_nonperron (productEmbed e f) A hbad (H _ (embed_blockFamily R R' e f he A hA)
    (rational_embed _ A hQ))
theorem rational_bad_star (R : V→V→Prop) (f : Two ↪ W) (a b c : V)
  (hab : a≠b) (hbc : b≠c) (hac : a≠c)
  (h1 : R b a) (h2 : R a b) (h3 : R a c) (h4 : R c a) : ¬UniversalRationalPSD (W:=W) R := by
  let e : Fin 3 ↪ V := ⟨![a,b,c],by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all⟩
  have he : ∀ i j, starSupport i j → R (e i) (e j) := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp [starSupport,e] at h ⊢ <;> assumption
  exact rational_bad_transfer starSupport R e f he (blockStar (15/8)) star_family rational_star explicit_star_fails
theorem rational_bad_loop (R : V→V→Prop) (f : Two ↪ W) (a b : V)
  (hab : a≠b) (ha : R a a) (h1 : R a b) (h2 : R b a) : ¬UniversalRationalPSD (W:=W) R := by
  let e : Two ↪ V := ⟨![a,b],by intro i j h; fin_cases i <;> fin_cases j <;> simp_all⟩
  have he : ∀ i j, loopSupport i j → R (e i) (e j) := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp [loopSupport,e] at h ⊢ <;> assumption
  exact rational_bad_transfer loopSupport R e f he loopMat loop_family rational_loop explicit_loop_fails
theorem rational_bad_cycle (R : V→V→Prop) (f : Two ↪ W) {n : ℕ} [NeZero n] (hn : 3≤n)
  (e : ZMod n ↪ V) (he : ∀ i, R (e i) (e (i+1))) : ¬UniversalRationalPSD (W:=W) R := by
  exact rational_bad_transfer cycleSupport R e f
    (fun i j h => by change j=i+1 at h; subst j; exact he i)
    cycleMat cycle_family rational_cycle (directed_cycle_fails hn)
theorem rational_bad_long_path (R : V→V→Prop) (f : Two ↪ W) {a b : V} {l : List V} (p : HornSCC.SPath R a b l)
  (hl : 3≤l.length) (hclose : R b a) : ¬UniversalRationalPSD (W:=W) R := by
  letI : NeZero l.length := ⟨by omega⟩
  let e : ZMod l.length ↪ V := ⟨fun i => l.get ⟨i.val,ZMod.val_lt i⟩,by
    intro i j h
    apply ZMod.val_injective l.length
    have he := (List.nodup_iff_injective_get.mp (HornSCC.path_nodup R p)) h
    exact congrArg Fin.val he⟩
  have he : ∀ i, R (e i) (e (i+1)) := by
    intro i
    have Hnext := successor_val hl i
    by_cases h : i.val+1<l.length
    · rw [if_pos h] at Hnext
      have hc := (List.isChain_iff_getElem.mp (HornSCC.path_chain R p)) i.val h
      simpa [e,Hnext] using hc
    · rw [if_neg h] at Hnext
      have hv := ZMod.val_lt i
      have hlast : i.val=l.length-1 := by omega
      have hn : l≠[] := by intro he; rw [he] at hl; contradiction
      have h0 : e (i+1)=a := by
        change l.get _ = _
        rw [← path_head_val R p hn,List.head_eq_getElem_zero]
        congr 1
        exact Fin.ext Hnext
      have h1 : e i=b := by
        change l.get _ = _
        rw [← path_last_val R p hn,List.getLast_eq_getElem]
        congr 1
        exact Fin.ext hlast
      rw [h0,h1]
      exact hclose
  exact rational_bad_cycle R f hl e he
theorem rational_directed_necessity (R : V→V→Prop) (f : Two ↪ W) :
  UniversalRationalPSD (W:=W) R → HornSCC.SafeComponents R := by
  intro HU
  apply (HornSCC.exact_scc_obstruction_iff R).mpr
  constructor
  · intro a b l p hl hclose
    exact rational_bad_long_path R f p hl hclose HU
  · constructor
    · intro a b c hab hbc hac h1 h2 h3 h4
      exact rational_bad_star R f b a c hab.symm hac hbc h1 h2 h3 h4 HU
    · intro a b hab h1 h2
      constructor
      · intro ha
        exact rational_bad_loop R f a b hab ha h1 h2 HU
      · intro hb
        exact rational_bad_loop R f b a hab.symm hb h2 h1 HU
theorem rational_relaxed_directed [Nonempty V] [Nonempty W] (R : V→V→Prop) (f : Two↪W) :
  UniversalRationalPSD (W:=W) R ↔ HornSCC.SafeComponents R :=
  ⟨rational_directed_necessity R f,fun H A hA _ => relaxed_directed_suff R H A hA⟩
theorem rational_bad_odd_cycle (R : V→V→Prop) (f : Two ↪ W) {n : ℕ} [NeZero n]
  (hn : 3≤n) (ho : Odd n) (e : ZMod n ↪ V)
  (he : ∀ i, R (e i) (e (i+1)) ∧ R (e (i+1)) (e i)) : ¬UniversalRationalHermitianPSD (W:=W) R := by
  have he' : ∀ i j, oddSupport i j → R (e i) (e j) := by
    intro i j h
    rcases h with h|h
    · subst j
      have H := (he (i-1)).2
      simpa using H
    · subst j
      exact (he i).1
  obtain ⟨u,hH,hFam,hQ,hbad⟩ := rational_odd_cycle_counterexample hn ho
  let A := oddMat (fun i j => (u i j:ℝ))
  let e' := productEmbed e f
  have hB := embed_blockFamily oddSupport R e f he' A hFam
  exact fun H => embed_nonperron e' A hbad (H (embedMatrix e' A) (embed_hermitian e' A hH) hB (rational_embed e' A hQ))
theorem rational_relaxed_hermitian [Nonempty V] [Nonempty W] (R : V→V→Prop)
  (hsym : ∀ i j, i≠j → (R i j ↔ R j i)) (f : Two ↪ W) :
  UniversalRationalHermitianPSD (W:=W) R ↔ OffBipartite R := by
  constructor
  · intro HU
    by_contra h
    let G := offGraph R hsym
    have hnocol : ¬∃ c : V→Bool, ∀ i j, G.Adj i j → c i≠c j := by
      rintro ⟨c,hc⟩
      apply h
      exact ⟨c,fun i j hne hsame hR => hc i j ⟨hne,hR⟩ hsame⟩
    obtain ⟨n,hn,ho,e,he⟩ := odd_cycle_embedding G hnocol
    letI : NeZero n := ⟨by omega⟩
    have he' : ∀ i, R (e i) (e (i+1)) ∧ R (e (i+1)) (e i) := by
      intro i
      have h1 : e i≠e (i+1) ∧ R (e i) (e (i+1)) := he i
      exact ⟨h1.2,(hsym _ _ h1.1).mp h1.2⟩
    exact rational_bad_odd_cycle R f hn ho e he' HU
  · rintro ⟨c,hc⟩
    exact fun A hH hA _ => bipartite_pattern_perron R c hc A hH hA
omit [Fintype V] [DecidableEq V] [Fintype W] in theorem rational_perturb (R : V→V→Prop) [DecidableRel R] (A : Matrix (V×W) (V×W) C)
  (hA : RationalEntries A) (eps : ℚ) : RationalEntries (perturb R A (eps:ℝ)) := by
  intro i j
  obtain ⟨q,hq⟩ := hA i j
  by_cases h : R i.1 j.1
  · by_cases h' : i.2=j.2
    · refine ⟨q+eps,?_⟩
      simp only [perturb,Matrix.add_apply,Matrix.smul_apply,perturbMask,if_pos h,if_pos h',smul_eq_mul,hq,mul_one]
      push_cast
      rfl
    · exact ⟨q,by simp only [perturb,Matrix.add_apply,Matrix.smul_apply,perturbMask,if_pos h,if_neg h',smul_zero,add_zero,hq]⟩
  · exact ⟨q,by simp only [perturb,Matrix.add_apply,Matrix.smul_apply,perturbMask,if_neg h,smul_zero,add_zero,hq]⟩
def UniversalRationalExactPD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, ExactPDFamily R A→RationalEntries A→Perron _ A
def UniversalRationalHermitianExactPD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, A.IsHermitian→ExactPDFamily R A→RationalEntries A→Perron _ A
theorem rational_exactPD_relaxed [Nonempty V] [Nonempty W] (R : V→V→Prop) :
  UniversalRationalExactPD (W:=W) R ↔ UniversalRationalPSD (W:=W) R := by
  classical
  constructor
  · intro H A hA hQ
    by_contra hbad
    obtain ⟨eps,he,hPD,hno⟩ := exactPD_perturbation_exists R A hA hbad
    exact hno (H _ hPD (rational_perturb R A hQ eps))
  · intro H A hA hQ
    exact H A (exactPD_to_blockFamily R A hA) hQ
theorem rational_hermitian_exactPD_relaxed [Nonempty V] [Nonempty W] (R : V→V→Prop)
  (hsym : ∀ i j, i≠j→(R i j↔R j i)) :
  UniversalRationalHermitianExactPD (W:=W) R ↔ UniversalRationalHermitianPSD (W:=W) R := by
  classical
  constructor
  · intro H A hH hA hQ
    by_contra hbad
    obtain ⟨eps,he,hPD,hno⟩ := exactPD_perturbation_exists R A hA hbad
    exact hno (H _ (perturb_hermitian R A hH hsym eps) hPD (rational_perturb R A hQ eps))
  · intro H A hH hA hQ
    exact H A hH (exactPD_to_blockFamily R A hA) hQ
theorem full_rational_exactPD_directed [Nonempty V] [Nonempty W] (R : V→V→Prop) (f : Two↪W) :
  UniversalRationalExactPD (W:=W) R ↔ HornSCC.SafeComponents R :=
  (rational_exactPD_relaxed R).trans (rational_relaxed_directed R f)
theorem full_rational_exactPD_hermitian [Nonempty V] [Nonempty W] (R : V→V→Prop)
  (hsym : ∀ i j, i≠j→(R i j↔R j i)) (f : Two↪W) :
  UniversalRationalHermitianExactPD (W:=W) R ↔ OffBipartite R :=
  (rational_hermitian_exactPD_relaxed R hsym).trans (rational_relaxed_hermitian R hsym f)
theorem exists_rational_exactPD_bad_directed [Nonempty V] [Nonempty W] (R : V→V→Prop)
  (f : Two↪W) (H : ¬HornSCC.SafeComponents R) :
  ∃ A : Matrix (V×W) (V×W) C, ExactPDFamily R A ∧ RationalEntries A ∧ ¬Perron _ A := by
  classical
  by_contra hnone
  apply H
  apply (full_rational_exactPD_directed R f).mp
  intro A hA hQ
  by_contra hbad
  exact hnone ⟨A,hA,hQ,hbad⟩
theorem exists_rational_exactPD_bad_hermitian [Nonempty V] [Nonempty W] (R : V→V→Prop)
  (hsym : ∀ i j, i≠j→(R i j↔R j i)) (f : Two↪W) (H : ¬OffBipartite R) :
  ∃ A : Matrix (V×W) (V×W) C, A.IsHermitian ∧ ExactPDFamily R A ∧ RationalEntries A ∧ ¬Perron _ A := by
  classical
  by_contra hnone
  apply H
  apply (full_rational_exactPD_hermitian R hsym f).mp
  intro A hH hA hQ
  by_contra hbad
  exact hnone ⟨A,hH,hA,hQ,hbad⟩
end
end HornPatterns
#print axioms HornPatterns.RationalEntries
#print axioms HornPatterns.rational_rankOne
#print axioms HornPatterns.rational_add
#print axioms HornPatterns.rational_embed
#print axioms HornPatterns.oddMat_continuous
#print axioms HornPatterns.dense_rational_vectors
#print axioms HornPatterns.oddMat_rational
#print axioms HornPatterns.rational_odd_cycle_counterexample
#print axioms HornPatterns.rational_star
#print axioms HornPatterns.rational_loop
#print axioms HornPatterns.rational_cycle
#print axioms HornPatterns.UniversalRationalPSD
#print axioms HornPatterns.UniversalRationalHermitianPSD
#print axioms HornPatterns.rational_bad_transfer
#print axioms HornPatterns.rational_bad_star
#print axioms HornPatterns.rational_bad_loop
#print axioms HornPatterns.rational_bad_cycle
#print axioms HornPatterns.rational_bad_long_path
#print axioms HornPatterns.rational_directed_necessity
#print axioms HornPatterns.rational_relaxed_directed
#print axioms HornPatterns.rational_bad_odd_cycle
#print axioms HornPatterns.rational_relaxed_hermitian
#print axioms HornPatterns.rational_perturb
#print axioms HornPatterns.UniversalRationalExactPD
#print axioms HornPatterns.UniversalRationalHermitianExactPD
#print axioms HornPatterns.rational_exactPD_relaxed
#print axioms HornPatterns.rational_hermitian_exactPD_relaxed
#print axioms HornPatterns.full_rational_exactPD_directed
#print axioms HornPatterns.full_rational_exactPD_hermitian
#print axioms HornPatterns.exists_rational_exactPD_bad_directed
#print axioms HornPatterns.exists_rational_exactPD_bad_hermitian
