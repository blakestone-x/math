import Feature
open scoped BigOperators
namespace ForestRank
variable {K : Type*} [Field K]
def active {n : ℕ} (S : Fin n→Bool) : Fin (n+1)→Prop :=
  Fin.cases True (fun i=>S i=true)
def star {n : ℕ} (S : Fin n→Bool) : Setoid (Fin (n+1)) where
  r x y := x=y ∨ active S x ∧ active S y
  iseqv := ⟨fun _=>Or.inl rfl,fun h=>h.elim (fun e=>Or.inl e.symm) (fun h=>Or.inr ⟨h.2,h.1⟩),
    fun h g=>by
      rcases h with rfl|⟨hx,hy⟩
      · exact g
      · rcases g with rfl|⟨hy',hz⟩
        · exact Or.inr ⟨hx,hy⟩
        · exact Or.inr ⟨hx,hz⟩⟩
theorem star_outside_zero {n : ℕ} (S : Fin n→Bool) (i : Fin n)
    (hi : S i=false) (x : Fin (n+1)→₀ K) (hx : x∈incidence (K:=K) (star S)) :
    x i.succ=0 := by
  unfold incidence at hx
  induction hx using Submodule.span_induction with
  | mem z hz =>
    obtain ⟨a,b,hab,rfl⟩ := hz
    rcases hab with rfl|⟨ha,hb⟩
    · simp
    · have hia : i.succ≠a := by
        intro h
        subst a
        simp [active,hi] at ha
      have hib : i.succ≠b := by
        intro h
        subst b
        simp [active,hi] at hb
      simp [hia.symm,hib.symm]
  | zero => simp
  | add x y _ _ hx hy => simp [hx,hy]
  | smul a x _ hx => simp [hx]
theorem star_edge_mem {n : ℕ} (S : Fin n→Bool) (i : Fin n) (h : S i=true) :
    Finsupp.single i.succ (1:K)-Finsupp.single 0 1∈incidence (K:=K) (star S) := by
  apply Submodule.subset_span
  exact ⟨i.succ,0,Or.inr ⟨by simpa [active] using h,by simp [active]⟩,rfl⟩
theorem star_inf_bot_iff {n : ℕ} (S T : Fin n→Bool) :
    incidence (K:=K) (star S)⊓incidence (K:=K) (star T)=⊥ ↔ ∀ i, ¬(S i=true ∧ T i=true) := by
  constructor
  · intro h i hi
    have hm : Finsupp.single i.succ (1:K)-Finsupp.single 0 1∈
        incidence (K:=K) (star S)⊓incidence (K:=K) (star T) :=
      ⟨star_edge_mem S i hi.1,star_edge_mem T i hi.2⟩
    rw [h,Submodule.mem_bot] at hm
    have hh := congrArg (fun x : Fin (n+1)→₀ K=>x i.succ) hm
    simp [Fin.succ_ne_zero] at hh
  · intro h
    apply bot_unique
    intro x hx
    rw [Submodule.mem_bot]
    have hz (i : Fin n) : x i.succ=0 := by
      cases hs : S i with
      | false => exact star_outside_zero S i hs x hx.1
      | true =>
        cases ht : T i with
        | false => exact star_outside_zero T i ht x hx.2
        | true => exact (h i ⟨hs,ht⟩).elim
    have he : x=Finsupp.single 0 (x 0) := by
      ext j
      refine Fin.cases ?_ (fun i=>?_) j
      · simp
      · simp [hz i,Fin.succ_ne_zero]
    have hm := incidence_le_ker (K:=K) (star S) hx.1
    rw [LinearMap.mem_ker,he,quotientMap,Finsupp.lmapDomain_apply,Finsupp.mapDomain_single] at hm
    have h0 := congrArg (fun z : Quotient (star S)→₀ K=>z (Quotient.mk _ 0)) hm
    simp at h0
    rw [he,h0,Finsupp.single_zero]
def disjBit (x y : Bool) : ZMod 2 := if x=true ∧ y=true then 0 else 1
def invBit (x y : Bool) : ZMod 2 := if x=true ∨ y=true then 1 else 0
def disjMat (n : ℕ) : Matrix (Fin n→Bool) (Fin n→Bool) (ZMod 2) :=
  fun S T=>∏ i,disjBit (S i) (T i)
def invMat (n : ℕ) : Matrix (Fin n→Bool) (Fin n→Bool) (ZMod 2) :=
  fun S T=>∏ i,invBit (S i) (T i)
theorem bit_inverse (x z : Bool) :
    (∑ y : Bool,disjBit x y*invBit y z)=if x=z then 1 else 0 := by
  cases x <;> cases z <;> decide
theorem disjMat_mul_inv (n : ℕ) : disjMat n*invMat n=1 := by
  classical
  ext S T
  rw [Matrix.mul_apply]
  change (∑ U : Fin n→Bool,(∏ i,disjBit (S i) (U i))*(∏ i,invBit (U i) (T i))) =
    if S=T then 1 else 0
  simp_rw [←Finset.prod_mul_distrib]
  rw [show (∑ U : Fin n→Bool,∏ i,disjBit (S i) (U i)*invBit (U i) (T i)) =
    ∏ i,∑ b : Bool,disjBit (S i) b*invBit b (T i) by
      simpa using (Finset.prod_univ_sum (fun _ : Fin n=>(Finset.univ : Finset Bool))
        (fun i b=>disjBit (S i) b*invBit b (T i))).symm]
  simp_rw [bit_inverse]
  rw [Fintype.prod_boole]
  simp [funext_iff]
theorem star_submatrix (n : ℕ) :
    (ForestMatrix (ZMod 2) n).submatrix (star (n:=n)) (star (n:=n))=disjMat n := by
  classical
  ext S T
  change (if partitionRank (star S)+partitionRank (star T)=partitionRank (star S⊔star T) then 1 else 0)=
      ∏ i,disjBit (S i) (T i)
  simp only [compatible_iff (K:=ZMod 2),star_inf_bot_iff]
  have he (i : Fin n) : disjBit (S i) (T i) = (if ¬(S i=true ∧ T i=true) then 1 else 0) := by
    unfold disjBit
    by_cases h : S i=true ∧ T i=true <;> simp [h]
  simp_rw [he]
  rw [Fintype.prod_boole]
  split <;> rfl
theorem forest_rank_lower (n : ℕ) : 2^n≤(ForestMatrix (ZMod 2) n).rank := by
  classical
  have h:=Matrix.rank_mul_le_left (disjMat n) (invMat n)
  rw [disjMat_mul_inv,Matrix.rank_one] at h
  have hr : Fintype.card (Fin n→Bool)=2^n := by simp [Fintype.card_bool]
  rw [hr] at h
  have hs:=Matrix.rank_submatrix_le (ForestMatrix (ZMod 2) n) (star (n:=n)) (star (n:=n))
  rw [star_submatrix] at hs
  exact h.trans hs
theorem forest_rank_char_two (n : ℕ) : (ForestMatrix (ZMod 2) n).rank=2^n :=
  le_antisymm (forest_rank_upper n) (forest_rank_lower n)
end ForestRank
#print axioms ForestRank.star_outside_zero
#print axioms ForestRank.star_edge_mem
#print axioms ForestRank.star_inf_bot_iff
#print axioms ForestRank.bit_inverse
#print axioms ForestRank.disjMat_mul_inv
#print axioms ForestRank.star_submatrix
#print axioms ForestRank.forest_rank_lower
#print axioms ForestRank.forest_rank_char_two
