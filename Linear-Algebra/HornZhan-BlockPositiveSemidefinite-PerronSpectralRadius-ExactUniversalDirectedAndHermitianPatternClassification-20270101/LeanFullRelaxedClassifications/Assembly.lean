import OddCycle
import SafeEmbedding
import SCC
open scoped BigOperators Matrix ComplexOrder
namespace HornPatterns
noncomputable section
def starSupport (i j : Fin 3) : Prop :=
  (i=0 ∧ j=1) ∨ (i=0 ∧ j=2) ∨ (i=1 ∧ j=0) ∨ (i=2 ∧ j=0)
def loopSupport (i j : Two) : Prop :=
  (i=0 ∧ j=0) ∨ (i=0 ∧ j=1) ∨ (i=1 ∧ j=0)
def cycleSupport {n : ℕ} (i j : ZMod n) : Prop := j=i+1
def oddSupport {n : ℕ} (i j : ZMod n) : Prop := j=i-1 ∨ j=i+1
theorem star_family : BlockFamily starSupport (blockStar (15/8)) := by
  constructor
  · exact star_all_blocks_psd _
  · intro i j H
    ext p q
    have h1 : ¬(i=0 ∧ j=1) := fun h => H (Or.inl h)
    have h2 : ¬(i=0 ∧ j=2) := fun h => H (Or.inr (Or.inl h))
    have h3 : ¬(i=1 ∧ j=0) := fun h => H (Or.inr (Or.inr (Or.inl h)))
    have h4 : ¬(i=2 ∧ j=0) := fun h => H (Or.inr (Or.inr (Or.inr h)))
    simp [blockAt,blockStar,h1,h2,h3,h4]
theorem loop_family : BlockFamily loopSupport loopMat := by
  constructor
  · exact loop_blocks_psd
  · intro i j H
    ext p q
    have h1 : ¬(i=0 ∧ j=0) := fun h => H (Or.inl h)
    have h2 : ¬(i=0 ∧ j=1) := fun h => H (Or.inr (Or.inl h))
    have h3 : ¬(i=1 ∧ j=0) := fun h => H (Or.inr (Or.inr h))
    simp [blockAt,loopMat,h1,h2,h3]
theorem cycle_family {n : ℕ} [NeZero n] : BlockFamily (cycleSupport (n:=n)) (cycleMat (n:=n)) := by
  constructor
  · exact cycle_blocks_psd
  · intro i j H
    ext p q
    change j≠i+1 at H
    simp [blockAt,cycleMat,H]
theorem odd_family {n : ℕ} [NeZero n] (u : ZMod n→Two→ℝ) : BlockFamily oddSupport (oddMat u) := by
  constructor
  · exact odd_blocks_psd u
  · intro i j H
    ext p q
    simp [oddSupport] at H
    simp [blockAt,oddMat,H.1,H.2]
variable {V : Type*} [Fintype V] [DecidableEq V] {W : Type*} [Fintype W] [DecidableEq W]
def UniversalPSD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, BlockFamily R A → Perron _ A
theorem bad_star_pattern (R : V→V→Prop) (f : Two ↪ W) (a b c : V)
  (hab : a≠b) (hbc : b≠c) (hac : a≠c)
  (h1 : R b a) (h2 : R a b) (h3 : R a c) (h4 : R c a) : ¬UniversalPSD (W:=W) R := by
  let e : Fin 3 ↪ V := ⟨![a,b,c],by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all⟩
  have he : ∀ i j, starSupport i j → R (e i) (e j) := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp [starSupport,e] at h ⊢ <;> assumption
  obtain ⟨A,hA,hbad⟩ := support_counterexample_transfer starSupport R e f he (blockStar (15/8)) star_family explicit_star_fails
  exact fun H => hbad (H A hA)
theorem bad_loop_pattern (R : V→V→Prop) (f : Two ↪ W) (a b : V)
  (hab : a≠b) (ha : R a a) (h1 : R a b) (h2 : R b a) : ¬UniversalPSD (W:=W) R := by
  let e : Two ↪ V := ⟨![a,b],by intro i j h; fin_cases i <;> fin_cases j <;> simp_all⟩
  have he : ∀ i j, loopSupport i j → R (e i) (e j) := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp [loopSupport,e] at h ⊢ <;> assumption
  obtain ⟨A,hA,hbad⟩ := support_counterexample_transfer loopSupport R e f he loopMat loop_family explicit_loop_fails
  exact fun H => hbad (H A hA)
theorem bad_cycle_pattern (R : V→V→Prop) (f : Two ↪ W) {n : ℕ} [NeZero n] (hn : 3≤n)
  (e : ZMod n ↪ V) (he : ∀ i, R (e i) (e (i+1))) : ¬UniversalPSD (W:=W) R := by
  obtain ⟨A,hA,hbad⟩ := support_counterexample_transfer cycleSupport R e f
    (fun i j h => by change j=i+1 at h; subst j; exact he i)
    cycleMat cycle_family (directed_cycle_fails hn)
  exact fun H => hbad (H A hA)
omit [Fintype V] [DecidableEq V] in
theorem path_head_val (R : V→V→Prop) {a b : V} {l : List V} (p : HornSCC.SPath R a b l) (h : l≠[]) :
  l.head h=a := by cases p <;> rfl
omit [Fintype V] [DecidableEq V] in
theorem path_last_val (R : V→V→Prop) {a b : V} {l : List V} (p : HornSCC.SPath R a b l) (h : l≠[]) :
  l.getLast h=b := by
  induction p with
  | nil a => rfl
  | cons hab p ha ih =>
    have hn := List.ne_nil_of_mem (HornSCC.path_start R p)
    rw [List.getLast_cons hn]
    exact ih hn
theorem bad_long_path (R : V→V→Prop) (f : Two ↪ W) {a b : V} {l : List V} (p : HornSCC.SPath R a b l)
  (hl : 3≤l.length) (hclose : R b a) : ¬UniversalPSD (W:=W) R := by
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
  exact bad_cycle_pattern R f hl e he
theorem relaxed_directed_necessity (R : V→V→Prop) (f : Two ↪ W) :
  UniversalPSD (W:=W) R → HornSCC.SafeComponents R := by
  intro HU
  apply (HornSCC.exact_scc_obstruction_iff R).mpr
  constructor
  · intro a b l p hl hclose
    exact bad_long_path R f p hl hclose HU
  · constructor
    · intro a b c hab hbc hac h1 h2 h3 h4
      exact bad_star_pattern R f b a c hab.symm hac hbc h1 h2 h3 h4 HU
    · intro a b hab h1 h2
      constructor
      · intro ha
        exact bad_loop_pattern R f a b hab ha h1 h2 HU
      · intro hb
        exact bad_loop_pattern R f b a hab.symm hb h2 h1 HU
theorem singleton_vertex_perron (A : Matrix (V×W) (V×W) C) [Nonempty W]
  (a : V) (ha : ∀ i : V, i=a) (h : (blockAt A a a).PosSemidef) : Perron _ A := by
  let e : V×W ≃ W := ⟨Prod.snd,fun w => (a,w),by intro p; exact Prod.ext (ha p.1).symm rfl,by intro w; rfl⟩
  have H : Matrix.reindex e e A = blockAt A a a := rfl
  exact (perron_reindex e A).mp (H.symm ▸ psd_perron _ h)
theorem pair_vertex_perron [Nonempty W] (R : V→V→Prop) (A : Matrix (V×W) (V×W) C)
  (a b : V) (hab : a≠b) (hall : ∀ i : V, i=a ∨ i=b)
  (ha : ¬R a a) (hb : ¬R b b) (hA : BlockFamily R A) : Perron _ A := by
  let e : V×W ≃ W⊕W := ⟨fun p => if p.1=a then Sum.inl p.2 else Sum.inr p.2,
    Sum.elim (fun w => (a,w)) (fun w => (b,w)),
    by intro p; rcases hall p.1 with h|h <;> simp [h,hab.symm] <;> exact Prod.ext h.symm rfl,
    by intro s; cases s <;> simp [hab.symm]⟩
  have H : Matrix.reindex e e A = twoCycle (blockAt A a b) (blockAt A b a) := by
    ext i j
    cases i <;> cases j
    · exact congrFun (congrFun (hA.2 a a ha) _) _
    · rfl
    · rfl
    · exact congrFun (congrFun (hA.2 b b hb) _) _
  exact (perron_reindex e A).mp (H.symm ▸ loopless_twoCycle_perron _ _ (hA.1 a b) (hA.1 b a))
def restrictBlockMatrix (A : Matrix (V×W) (V×W) C) (p : V→Prop) :
  Matrix ((Subtype p)×W) ((Subtype p)×W) C :=
  fun x y => A (x.1.1,x.2) (y.1.1,y.2)
omit [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] in
theorem blockFamily_restrict (R : V→V→Prop) (A : Matrix (V×W) (V×W) C) (p : V→Prop) [DecidablePred p]
  (hA : BlockFamily R A) : BlockFamily (HornSCC.restrictRel R p) (restrictBlockMatrix A p) :=
  ⟨fun i j => hA.1 i.1 j.1,fun i j h => hA.2 i.1 j.1 h⟩
theorem lower_perron_triangular {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  (A : Matrix ι ι C) (B : Matrix κ ι C) (D : Matrix κ κ C)
  (hA : Perron ι A) (hD : Perron κ D) : Perron (ι⊕κ) (Matrix.fromBlocks A 0 B D) := by
  let e := Equiv.sumComm ι κ
  have H : Matrix.reindex e e (Matrix.fromBlocks A 0 B D) = Matrix.fromBlocks D B 0 A := by
    ext i j
    cases i <;> cases j <;> rfl
  exact (perron_reindex e _).mp (H.symm ▸ perron_triangular D B A hD hA)
theorem sink_component_perron [Nonempty W] (R : V→V→Prop) (A : Matrix (V×W) (V×W) C)
  (hA : BlockFamily R A) (HS : HornSCC.SafeComponents R) (a : V) [DecidablePred (HornSCC.Mutual R a)] :
  Perron _ (restrictBlockMatrix A (HornSCC.Mutual R a)) := by
  classical
  let p := HornSCC.Mutual R a
  let a0 : Subtype p := ⟨a,.refl,.refl⟩
  rcases HS a with H|⟨b,hb,hm,hab,hba,ha,hbl,hall⟩
  · apply singleton_vertex_perron _ a0 _ (hA.1 a a)
    intro i
    exact Subtype.ext (H i.1 i.2)
  · let b0 : Subtype p := ⟨b,hm⟩
    refine pair_vertex_perron (HornSCC.restrictRel R p) _ a0 b0 ?_ ?_ ?_ ?_ ?_
    · intro he
      exact hb (congrArg (fun t : Subtype p => t.val) he.symm)
    · intro i
      exact (hall i.1 i.2).imp Subtype.ext Subtype.ext
    · exact ha
    · exact hbl
    · exact blockFamily_restrict R A p hA
theorem closed_partition_perron (A : Matrix (V×W) (V×W) C) (p : V→Prop) [DecidablePred p]
  (Hzero : ∀ i j, p i → ¬p j → blockAt A i j=0)
  (hp : Perron _ (restrictBlockMatrix A p))
  (hq : Perron _ (restrictBlockMatrix A (fun i => ¬p i))) : Perron _ A := by
  let S := Subtype p
  let T := {i : V // ¬p i}
  let e : (S×W)⊕(T×W) ≃ V×W :=
    (Equiv.sumProdDistrib S T W).symm.trans (Equiv.prodCongr (Equiv.sumCompl p) (Equiv.refl W))
  let B : Matrix (T×W) (S×W) C := fun i j => A (i.1.1,i.2) (j.1.1,j.2)
  have H : Matrix.reindex e.symm e.symm A = Matrix.fromBlocks (restrictBlockMatrix A p) 0 B
    (restrictBlockMatrix A (fun i => ¬p i)) := by
    ext i j
    cases i <;> cases j
    · rfl
    · rename_i i j
      exact congrFun (congrFun (Hzero i.1.1 j.1.1 i.1.2 j.1.2) i.2) j.2
    · rfl
    · rfl
  exact (perron_reindex e.symm A).mp (H.symm ▸ lower_perron_triangular _ B _ hp hq)
theorem full_subset_perron (A : Matrix (V×W) (V×W) C) (p : V→Prop) [DecidablePred p]
  (h : ∀ i, p i) (hp : Perron _ (restrictBlockMatrix A p)) : Perron _ A := by
  let e : V×W ≃ (Subtype p)×W :=
    ⟨fun i => (⟨i.1,h i.1⟩,i.2),fun i => (i.1.1,i.2),by intro i; rfl,by intro i; cases i; rfl⟩
  exact (perron_reindex e A).mp hp
universe u v
theorem relaxed_directed_suff_aux (k : ℕ) (W0 : Type v) [Fintype W0] [DecidableEq W0] [Nonempty W0] :
  ∀ (V0 : Type u) [Fintype V0] [DecidableEq V0] [Nonempty V0], Fintype.card V0=k →
    ∀ (R : V0→V0→Prop) (A : Matrix (V0×W0) (V0×W0) C),
      HornSCC.SafeComponents R → BlockFamily R A → Perron _ A := by
  classical
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro V0 _ _ _ hcard R A HS hA
    obtain ⟨a,ha⟩ := HornSCC.sink_scc_exists R
    let p := HornSCC.Mutual R a
    letI : DecidablePred p := Classical.decPred _
    have hp := sink_component_perron R A hA HS a
    have hZero : ∀ i j, p i → ¬p j → blockAt A i j=0 := by
      intro i j hi hj
      apply hA.2 i j
      intro hij
      exact hj (ha j (hi.1.tail hij))
    by_cases hT : Nonempty {i : V0 // ¬p i}
    · letI := hT
      letI : Nonempty (Subtype p) := ⟨⟨a,.refl,.refl⟩⟩
      have hSpos : 0<Fintype.card (Subtype p) := Fintype.card_pos
      have hlt : Fintype.card {i : V0 // ¬p i}<k := by
        rw [Fintype.card_subtype_compl,hcard]
        have hk : 0<k := by rw [← hcard]; exact Fintype.card_pos
        exact Nat.sub_lt hk hSpos
      have hq := ih _ hlt {i : V0 // ¬p i} rfl (HornSCC.restrictRel R (fun i => ¬p i))
        (restrictBlockMatrix A (fun i => ¬p i)) (HornSCC.safe_restrict R _ HS)
        (blockFamily_restrict R A _ hA)
      exact closed_partition_perron A p hZero hp hq
    · have hall : ∀ i, p i := by
        intro i
        by_contra! hi
        exact hT ⟨⟨i,hi⟩⟩
      exact full_subset_perron A p hall hp
theorem relaxed_directed_suff [Nonempty V] [Nonempty W] (R : V→V→Prop) (HS : HornSCC.SafeComponents R) :
  UniversalPSD (W:=W) R := by
  intro A hA
  exact relaxed_directed_suff_aux (Fintype.card V) W V rfl R A HS hA
theorem full_relaxed_directed [Nonempty V] [Nonempty W] (R : V→V→Prop) (f : Two ↪ W) :
  UniversalPSD (W:=W) R ↔ HornSCC.SafeComponents R :=
  ⟨relaxed_directed_necessity R f,relaxed_directed_suff R⟩
def UniversalHermitianPSD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, A.IsHermitian → BlockFamily R A → Perron _ A
theorem embed_hermitian {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]
  (e : ι ↪ κ) (A : Matrix ι ι C) (hA : A.IsHermitian) : (embedMatrix e A).IsHermitian := by
  change (embedMatrix e A)ᴴ = embedMatrix e A
  unfold embedMatrix
  rw [Matrix.conjTranspose_mul,Matrix.conjTranspose_mul,Matrix.conjTranspose_conjTranspose,hA.eq,Matrix.mul_assoc]
theorem bad_odd_cycle_pattern (R : V→V→Prop) (f : Two ↪ W) {n : ℕ} [NeZero n]
  (hn : 3≤n) (ho : Odd n) (e : ZMod n ↪ V)
  (he : ∀ i, R (e i) (e (i+1)) ∧ R (e (i+1)) (e i)) : ¬UniversalHermitianPSD (W:=W) R := by
  have he' : ∀ i j, oddSupport i j → R (e i) (e j) := by
    intro i j h
    rcases h with h|h
    · subst j
      have H := (he (i-1)).2
      simpa using H
    · subst j
      exact (he i).1
  let A := oddMat (trigVec (n:=n))
  have hA := actual_odd_cycle_counterexample hn ho
  let e' := productEmbed e f
  have hB := embed_blockFamily oddSupport R e f he' A (odd_family trigVec)
  exact fun H => embed_nonperron e' A hA.2.2 (H (embedMatrix e' A) (embed_hermitian e' A hA.1) hB)
theorem bipartite_pattern_perron [Nonempty V] [Nonempty W] (R : V→V→Prop) (c : V→Bool)
  (h : ∀ i j, i≠j → c i=c j → ¬R i j) : UniversalHermitianPSD (W:=W) R := by
  intro A hA hFamily
  apply actual_bipartite_perron A hA c
  · intro u v huv hsame
    exact congrFun (congrFun (hFamily.2 u.1 v.1 (h u.1 v.1 huv hsame)) u.2) v.2
  · exact fun i => hFamily.1 i i
end
end HornPatterns





#print axioms HornPatterns.starSupport
#print axioms HornPatterns.loopSupport
#print axioms HornPatterns.cycleSupport
#print axioms HornPatterns.oddSupport
#print axioms HornPatterns.star_family
#print axioms HornPatterns.loop_family
#print axioms HornPatterns.cycle_family
#print axioms HornPatterns.odd_family
#print axioms HornPatterns.UniversalPSD
#print axioms HornPatterns.bad_star_pattern
#print axioms HornPatterns.bad_loop_pattern
#print axioms HornPatterns.bad_cycle_pattern
#print axioms HornPatterns.path_head_val
#print axioms HornPatterns.path_last_val
#print axioms HornPatterns.bad_long_path
#print axioms HornPatterns.relaxed_directed_necessity
#print axioms HornPatterns.singleton_vertex_perron
#print axioms HornPatterns.pair_vertex_perron
#print axioms HornPatterns.restrictBlockMatrix
#print axioms HornPatterns.blockFamily_restrict
#print axioms HornPatterns.lower_perron_triangular
#print axioms HornPatterns.sink_component_perron
#print axioms HornPatterns.closed_partition_perron
#print axioms HornPatterns.full_subset_perron
#print axioms HornPatterns.relaxed_directed_suff_aux
#print axioms HornPatterns.relaxed_directed_suff
#print axioms HornPatterns.full_relaxed_directed
#print axioms HornPatterns.UniversalHermitianPSD
#print axioms HornPatterns.embed_hermitian
#print axioms HornPatterns.bad_odd_cycle_pattern
#print axioms HornPatterns.bipartite_pattern_perron
