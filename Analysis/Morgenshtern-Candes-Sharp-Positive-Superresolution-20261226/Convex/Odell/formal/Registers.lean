import Blocks

/-!
# Finite records and ordinal parameterization

A record is a finite set of natural labels.  The reader of a record sees
only a fixed finite prefix of the membership bits at each input coordinate.
Merging records with even and odd tags permits any pointwise binary operation.
The set of readings of size at most m is parametrized on [0, ω^m].
-/

open Set Filter Topology
noncomputable section
namespace Predictor
set_option maxHeartbeats 1000000

def Visible (G : Finset ℕ → Seq) : Prop :=
  ∀ k, ∃ N : ℕ, ∀ S T, (∀ i < N, i ∈ S ↔ i ∈ T) → G S k = G T k

def Recorded (A : Set Seq) : Prop :=
  ∃ m : ℕ, ∃ G : Finset ℕ → Seq, Visible G ∧
    ∀ z ∈ A, ∃ S, S.card ≤ m ∧ G S = z

def branch (i : ℕ) (T : Finset ℕ) := insert i (T.filter (i < ·))

theorem branchVisible {G : Finset ℕ → Seq} (h : Visible G) (i : ℕ) :
    Visible (fun T => G (branch i T)) := by
  intro k
  obtain ⟨N,hN⟩ := h k
  refine ⟨N, ?_⟩
  intro S T hst
  apply hN
  intro j hj
  simp only [branch, Finset.mem_insert, Finset.mem_filter, hst j hj]

theorem readOrdinal (m : ℕ) (G : Finset ℕ → Seq) (hg : Visible G) :
    ∃ f : O → Seq, Continuous f ∧
      (∀ S, S.card ≤ m → ∃ u ≤ height m, f u = G S) ∧
      (∀ u, ∃ S, f u = G S) := by
  induction m generalizing G with
  | zero =>
    refine ⟨fun _ => G ∅, continuous_const, ?_, fun _ => ⟨∅,rfl⟩⟩
    intro S hS
    have hs := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hS)
    exact ⟨0,zero_le,by rw [hs]⟩
  | succ m ih =>
    choose f hf hm hv using fun i =>
      ih (fun T => G (branch i T)) (branchVisible hg i)
    obtain ⟨a, ha⟩ := successorBlocks m
    have tail : ∀ k, ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, ∀ u ≤ height m,
        |f n u k - G ∅ k| < ε := by
      intro k ε hε
      obtain ⟨N,hN⟩ := hg k
      refine ⟨N, ?_⟩
      intro n hn u _
      obtain ⟨T,ht⟩ := hv n u
      have he : G (branch n T) k = G ∅ k := by
        apply hN
        intro j hj
        have hlt : j < n := hj.trans_le hn
        simp [branch, hlt.ne, not_lt_of_ge hlt.le]
      rwa [ht,he,sub_self,abs_zero]
    obtain ⟨F,hF,hzero,himage,hrange⟩ := assemble ha _ f hf tail
    refine ⟨F,hF,?_,?_⟩
    · intro S hS
      rcases S.eq_empty_or_nonempty with rfl|hn
      · exact ⟨0,zero_le,hzero⟩
      let i := S.min' hn
      have hi : i ∈ S := S.min'_mem hn
      have hc : (S.erase i).card ≤ m := by
        rw [Finset.card_erase_of_mem hi]
        omega
      have he : branch i (S.erase i) = S := by
        ext j
        simp only [branch, Finset.mem_insert, Finset.mem_filter, Finset.mem_erase]
        constructor
        · rintro (rfl|⟨⟨_,hj⟩,_⟩)
          · exact hi
          · exact hj
        · intro hj
          rcases eq_or_ne j i with h|h
          · exact Or.inl h
          · exact Or.inr ⟨⟨h,hj⟩,lt_of_le_of_ne (S.min'_le _ hj) h.symm⟩
      obtain ⟨u,hu,hu'⟩ := hm i _ hc
      obtain ⟨v,hv,hv'⟩ := himage i u hu
      exact ⟨v,hv,by rw [hv',hu',he]⟩
    · intro v
      rcases hrange v with h|⟨n,u,_,h⟩
      · exact ⟨∅,h⟩
      · obtain ⟨T,ht⟩ := hv n u
        exact ⟨branch n T,h.trans ht⟩

def decode (i : ℕ) (S : Finset ℕ) := (S.filter fun j => j%2=i).image (fun j => j/2)

theorem memDecode {i : ℕ} (hi : i < 2) (j : ℕ) (S : Finset ℕ) :
    j ∈ decode i S ↔ 2*j+i ∈ S := by
  simp only [decode,Finset.mem_image,Finset.mem_filter]
  constructor
  · rintro ⟨a, ⟨ha,he⟩,he'⟩
    rwa [show 2*j+i=a by omega]
  · intro h
    exact ⟨2*j+i,⟨h,by omega⟩,by omega⟩

theorem decodeBoth (S T : Finset ℕ) :
    ∃ U, U.card ≤ S.card+T.card ∧ decode 0 U = S ∧ decode 1 U = T := by
  let U := S.image (fun n => 2*n) ∪ T.image (fun n => 2*n+1)
  refine ⟨U, (Finset.card_union_le _ _).trans (Nat.add_le_add
    Finset.card_image_le Finset.card_image_le),?_,?_⟩
  · ext j
    rw [memDecode (by decide)]
    simp only [U,Finset.mem_union,Finset.mem_image]
    constructor
    · rintro (⟨k,hk,e⟩|⟨k,hk,e⟩)
      · rwa [show j=k by omega]
      · omega
    · exact fun h => Or.inl ⟨j,h,rfl⟩
  · ext j
    rw [memDecode (by decide)]
    simp only [U,Finset.mem_union,Finset.mem_image]
    constructor
    · rintro (⟨k,hk,e⟩|⟨k,hk,e⟩)
      · omega
      · rwa [show j=k by omega]
    · exact fun h => Or.inr ⟨j,h,rfl⟩

theorem joinRecords {A B : Set Seq} (ha : Recorded A) (hb : Recorded B)
    (f : Seq × Seq → Seq) (hf : ∀ k, ∀ z w, z.1 k = w.1 k → z.2 k = w.2 k →
      f z k = f w k) : Recorded (f '' (A ×ˢ B)) := by
  obtain ⟨m,G,hG,hg⟩ := ha
  obtain ⟨n,H,hH,hh⟩ := hb
  refine ⟨m+n,fun S => f (G (decode 0 S),H (decode 1 S)),?_,?_⟩
  · intro k
    obtain ⟨r,hr⟩ := hG k
    obtain ⟨s,hs⟩ := hH k
    refine ⟨2*(r+s),?_⟩
    intro S T h
    apply hf
    · apply hr
      intro j hj
      rw [memDecode (by decide), memDecode (by decide)]
      exact h _ (by omega)
    · apply hs
      intro j hj
      rw [memDecode (by decide), memDecode (by decide)]
      exact h _ (by omega)
  · rintro _ ⟨⟨x,y⟩, ⟨hx,hy⟩,rfl⟩
    obtain ⟨S,hS,hs⟩ := hg x hx
    obtain ⟨T,hT,ht⟩ := hh y hy
    obtain ⟨U,hU,h0,h1⟩ := decodeBoth S T
    exact ⟨U,hU.trans (Nat.add_le_add hS hT),by simp only [h0,h1,hs,ht]⟩

theorem singleRecord (z : Seq) : Recorded {z} :=
  ⟨0,fun _ => z,fun _ => ⟨0,fun _ _ _ => rfl⟩,
    fun _ hz => ⟨∅,le_rfl,(Set.mem_singleton_iff.mp hz).symm⟩⟩

theorem subRecord {A B : Set Seq} (h : Recorded B) (he : A ⊆ B) : Recorded A := by
  obtain ⟨m,G,hG,hg⟩ := h
  exact ⟨m,G,hG,fun z hz => hg z (he hz)⟩

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (y : ℕ → H)

theorem updateRecord (t : ℝ) : Recorded (insert 0 (Set.range (update y t))) := by
  refine ⟨1, fun S k => ∑ i ∈ S, update y t i k, ?_, ?_⟩
  · intro k
    refine ⟨k+1,?_⟩
    intro S T h
    have eq (U : Finset ℕ) : ∑ i ∈ U.filter (· ≤ k), update y t i k =
        ∑ i ∈ U, update y t i k := by
      apply Finset.sum_subset (Finset.filter_subset _ _)
      intro i hi hnot
      have hp : ¬ i ≤ k := fun hle => hnot (Finset.mem_filter.mpr ⟨hi,hle⟩)
      simp [update,hp]
    have he : S.filter (· ≤ k) = T.filter (· ≤ k) := by
      ext i
      simp only [Finset.mem_filter]
      by_cases hi : i ≤ k
      · rw [h i (Nat.lt_succ_of_le hi)]
      · simp [hi]
    simp only [← eq S,← eq T,he]
  · intro z hz
    rcases Set.mem_insert_iff.mp hz with rfl|⟨i,rfl⟩
    · exact ⟨∅,by simp,by ext; simp⟩
    · exact ⟨{i},by simp,by ext; simp⟩

theorem recordSum {A B : Set Seq} (ha : Recorded A) (hb : Recorded B) :
    Recorded ((fun z : Seq × Seq => z.1+z.2) '' (A ×ˢ B)) :=
  joinRecords ha hb _ (fun _ _ _ h₁ h₂ => congrArg₂ (· + ·) h₁ h₂)

theorem codesRecorded (δ : ℝ) (m : ℕ) : Recorded (codes y δ m) := by
  induction m with
  | zero => exact singleRecord _
  | succ _ ih =>
    apply recordSum _ ih
    apply subRecord (recordSum (updateRecord y δ) (updateRecord y (-δ)))
    intro z hz
    rcases hz with hp|hn
    · exact ⟨(z,0),⟨hp,Set.mem_insert _ _⟩,add_zero _⟩
    · exact ⟨(0,z),⟨Set.mem_insert _ _,hn⟩,zero_add _⟩

theorem rowsRecorded {A : ℕ → Set Seq} (h : ∀ i, Recorded (A i)) (n : ℕ) :
    Recorded (rows A n) := by
  have hs (j : ℕ) : Recorded (states A j) := by
    induction j with
    | zero => exact singleRecord _
    | succ j ih =>
      apply joinRecords ih (h j) (advance j)
      intro k u v hu hv
      simp only [advance, digit, hu, hv]
  apply joinRecords (hs n) (h n) (digit n)
  intro k u v hu hv
  simp only [digit, hu, hv]

end Predictor

#print axioms Predictor.branchVisible
#print axioms Predictor.readOrdinal
#print axioms Predictor.memDecode
#print axioms Predictor.decodeBoth
#print axioms Predictor.joinRecords
#print axioms Predictor.singleRecord
#print axioms Predictor.subRecord
#print axioms Predictor.updateRecord
#print axioms Predictor.recordSum
#print axioms Predictor.codesRecorded
#print axioms Predictor.rowsRecorded
