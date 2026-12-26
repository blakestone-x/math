import BISTNamedGroups
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.GroupTheory.Abelianization.Finite

namespace BISTHybrid
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
set_option maxRecDepth 4096
set_option maxHeartbeats 400000
noncomputable def cyclicUnitEquiv (m : ℕ) [NeZero m] :
    Multiplicative (ZMod m) ≃* Subgroup.zpowers ((Complex.isPrimitiveRoot_exp m (NeZero.ne m)).toRootsOfUnity.val) :=
  AddEquiv.toMultiplicativeLeft ((IsPrimitiveRoot.coe_units_iff.mp
    (Complex.isPrimitiveRoot_exp m (NeZero.ne m))).zmodEquivZPowers)
noncomputable def cyclicHom (m : ℕ) [NeZero m] : Multiplicative (ZMod m) →* ℂ :=
  (Units.coeHom ℂ).comp ((Subgroup.subtype _).comp (cyclicUnitEquiv m).toMonoidHom)
theorem cyclicHom_injective (m : ℕ) [NeZero m] : Function.Injective (cyclicHom m) :=
  Units.val_injective.comp (Subtype.val_injective.comp (cyclicUnitEquiv m).injective)
noncomputable def cyclicMatrix (m : ℕ) [NeZero m] : Multiplicative (ZMod m) →* Matrix Unit Unit ℂ :=
  (Matrix.scalar Unit).toMonoidHom.comp (cyclicHom m)
theorem cyclicMatrix_injective (m : ℕ) [NeZero m] : Function.Injective (cyclicMatrix m) := by
  intro x y h
  apply cyclicHom_injective m
  have hc := congrArg (fun a : Matrix Unit Unit ℂ => a () ()) h
  simpa [cyclicMatrix,Matrix.scalar_apply] using hc

abbrev PPIndex (n : ℕ) := {d : Fin (n+1) // 0<d.val ∧ d.val ∣ n ∧ ∃ p a : ℕ, p.Prime ∧ d.val=p^a}
instance ppNeZero (n : ℕ) (d : PPIndex n) : NeZero d.1.val := ⟨Nat.ne_of_gt d.2.1⟩
noncomputable instance ppFintype (n : ℕ) : Fintype (PPIndex n) := Fintype.ofFinite _
noncomputable instance ppDecEq (n : ℕ) : DecidableEq (PPIndex n) := Classical.decEq _
abbrev PPGroup {n : ℕ} (d : PPIndex n) := Multiplicative (ZMod d.1.val)
theorem pp_card_le (n : ℕ) : Fintype.card (PPIndex n) ≤ n+1 := by
  have hc : Fintype.card (PPIndex n) ≤ Fintype.card (Fin (n+1)) :=
    @Fintype.card_le_of_injective (PPIndex n) (Fin (n+1)) (ppFintype n) inferInstance Subtype.val Subtype.val_injective
  rwa [Fintype.card_fin] at hc

variable {G : Type*} [Group G] [Fintype G]
theorem abelianization_separation (g : G) (hg : g ∉ commutator G) :
    ∃ d : PPIndex (Fintype.card G), ∃ f : G→*PPGroup d, f g≠1 := by
  classical
  let B := Abelianization G
  have hx : Abelianization.of g ≠ (1 : B) := by
    intro h
    apply hg
    rw [← Abelianization.ker_of G]
    exact h
  obtain ⟨ι, hi, p, hp, a,⟨e⟩⟩ := AddCommGroup.equiv_directSum_zmod_of_finite (Additive B)
  let e' : Additive B ≃+ ((i : ι) → ZMod (p i ^ a i)) := e.trans (DirectSum.addEquivProd _)
  let E : B ≃* ((i : ι) → Multiplicative (ZMod (p i ^ a i))) :=
    (AddEquiv.toMultiplicativeRight e').trans (MulEquiv.piMultiplicative _)
  have hn : E (Abelianization.of g) ≠ 1 := by simpa using hx
  obtain ⟨i,hi⟩ : ∃ i, E (Abelianization.of g) i ≠ 1 := by
    by_contra! hh
    exact hn (funext hh)
  let m := p i ^ a i
  have hm : 0<m := Nat.pow_pos (hp i).pos
  have hdivB : m ∣ Nat.card B := by
    have hh : m = orderOf (E.symm (Pi.mulSingle i (Multiplicative.ofAdd (1 : ZMod m)))) := by
      simpa only [MulEquiv.orderOf_eq,orderOf_piMulSingle,orderOf_ofAdd_eq_addOrderOf] using (ZMod.addOrderOf_one m).symm
    rw [hh]
    exact orderOf_dvd_natCard _
  have hdvd : m ∣ Fintype.card G := by
    rw [← Nat.card_eq_fintype_card]
    exact hdivB.trans (Subgroup.card_quotient_dvd_card (commutator G))
  have hle := Nat.le_of_dvd (Fintype.card_pos : 0<Fintype.card G) hdvd
  let d : PPIndex (Fintype.card G) := ⟨⟨m,by omega⟩,hm,hdvd,⟨p i,a i,hp i,rfl⟩⟩
  let f : G→*PPGroup d := ((Pi.evalMonoidHom (fun i => Multiplicative (ZMod (p i ^ a i))) i).comp E).comp Abelianization.of
  exact ⟨d,f,hi⟩
theorem cyclic_abelian_kernel (g : G) :
    (∀ d : PPIndex (Fintype.card G), ∀ f : G→*PPGroup d, f g=1) ↔ g ∈ commutator G := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨d,f,hf⟩ := abelianization_separation g hn
    exact hf (h d f)
  · intro hg d f
    have hf : g ∈ Abelianization.of.ker := by rwa [Abelianization.ker_of]
    have h : Abelianization.of g=1 := hf
    have he := (Abelianization.lift f).map_one
    simpa [h] using (show (Abelianization.lift f) (Abelianization.of g) = f g from rfl).symm.trans
      (by rw [h,map_one])

variable {J : Type*} [Fintype J] [DecidableEq J]
variable (T : J → Type) [∀ j,Group (T j)] [∀ j,Fintype (T j)]
abbrev HybridIndex (J : Type*) (n : ℕ) := J ⊕ PPIndex n
def hybridTarget (n : ℕ) (j : HybridIndex J n) : Type _ :=
  match j with
  | .inl j => T j
  | .inr d => PPGroup d
instance hybridGroup (n : ℕ) (j : HybridIndex J n) : Group (hybridTarget T n j) := by
  cases j <;> dsimp [hybridTarget] <;> infer_instance
instance hybridFinite (n : ℕ) (j : HybridIndex J n) : Fintype (hybridTarget T n j) := by
  cases j <;> dsimp [hybridTarget] <;> infer_instance

theorem hybrid_residual_eq :
    BISTIntegrated.residual (G:=G) (hybridTarget T (Fintype.card G)) =
      (BISTIntegrated.residual (G:=G) T) ⊓ commutator G := by
  classical
  ext g
  simp only [BISTIntegrated.residual,Subgroup.mem_iInf,MonoidHom.mem_ker,Subgroup.mem_inf]
  constructor
  · intro h
    refine ⟨fun j f => h (.inl j) f, ?_⟩
    exact (cyclic_abelian_kernel g).mp (fun d f => h (.inr d) f)
  · rintro ⟨hT,hC⟩ j
    cases j with
    | inl j => exact hT j
    | inr d => exact (cyclic_abelian_kernel g).mpr hC d

theorem hybrid_index_card (n ell : ℕ) (hL : Fintype.card J ≤ 2^ell) :
    Fintype.card (HybridIndex J n) ≤ 2^(ell+n+1) := by
  rw [Fintype.card_sum]
  have hc := pp_card_le n
  have hn : n+1 ≤ 2^n := by
    exact Nat.succ_le_of_lt (Nat.lt_two_pow_self (n:=n))
  have ha : 2^ell ≤ 2^(ell+n) := Nat.pow_le_pow_right (by decide) (by omega)
  have hb : 2^n ≤ 2^(ell+n) := Nat.pow_le_pow_right (by decide) (by omega)
  rw [pow_succ]
  omega

variable {E Aidx : J → Type} [∀ j,Field (E j)] [∀ j,Fintype (Aidx j)] [∀ j,DecidableEq (Aidx j)]
def hybridField (n : ℕ) (j : HybridIndex J n) : Type _ :=
  match j with | .inl j => E j | .inr _ => ℂ
def hybridDim (n : ℕ) (j : HybridIndex J n) : Type _ :=
  match j with | .inl j => Aidx j | .inr _ => Unit
instance hybridFieldInst (n : ℕ) (j : HybridIndex J n) : Field (hybridField (E:=E) n j) := by
  cases j <;> dsimp [hybridField] <;> infer_instance
instance hybridDimFintype (n : ℕ) (j : HybridIndex J n) : Fintype (hybridDim (Aidx:=Aidx) n j) := by
  cases j <;> dsimp [hybridDim] <;> infer_instance
instance hybridDimDecEq (n : ℕ) (j : HybridIndex J n) : DecidableEq (hybridDim (Aidx:=Aidx) n j) := by
  cases j <;> dsimp [hybridDim] <;> infer_instance
noncomputable def hybridRep (e : (j : J) → T j → Matrix (Aidx j) (Aidx j) (E j))
    (n : ℕ) (j : HybridIndex J n) :
    hybridTarget T n j → Matrix (hybridDim (Aidx:=Aidx) n j) (hybridDim (Aidx:=Aidx) n j) (hybridField (E:=E) n j) :=
  match j with | .inl j => e j | .inr d => cyclicMatrix d.1.val

theorem hybrid_rep_spec (e : (j : J) → T j → Matrix (Aidx j) (Aidx j) (E j))
    (hrepr : ∀ j, (Function.Injective (e j) ∧ ∀ x y, e j (x*y)=e j x*e j y) ∨
      ((∀ x, IsUnit (e j x)) ∧ ∀ x y z : T j, x*y=z ↔
          ∃ c : E j, c≠0 ∧ e j x*e j y=c • e j z))
    (n : ℕ) (j : HybridIndex J n) :
    (Function.Injective (hybridRep T e n j) ∧ ∀ x y : hybridTarget T n j,
        hybridRep T e n j (x*y)=hybridRep T e n j x*hybridRep T e n j y) ∨
      ((∀ x : hybridTarget T n j, IsUnit (hybridRep T e n j x)) ∧ ∀ x y z : hybridTarget T n j, x*y=z ↔
          ∃ c : hybridField (E:=E) n j, c≠0 ∧ hybridRep T e n j x*hybridRep T e n j y=c • hybridRep T e n j z) := by
  cases j with
  | inl j => exact hrepr j
  | inr d => exact Or.inl ⟨cyclicMatrix_injective _,map_mul _⟩
theorem hybrid_dim_bound (D n : ℕ) (hD : ∀ j, 0 < Fintype.card (Aidx j) ∧ Fintype.card (Aidx j) ≤ D)
    (j : HybridIndex J n) :
    0 < Fintype.card (hybridDim (Aidx:=Aidx) n j) ∧ Fintype.card (hybridDim (Aidx:=Aidx) n j) ≤ max D 1 := by
  cases j with
  | inl j => exact ⟨(hD j).1,(hD j).2.trans (le_max_left _ _)⟩
  | inr d => change 0 < Fintype.card Unit ∧ Fintype.card Unit ≤ max D 1; simp

theorem hybrid_recovery (e : (j : J) → T j → Matrix (Aidx j) (Aidx j) (E j))
    (D ell : ℕ) (hN : 36 ≤ Fintype.card G) (hL : Fintype.card J ≤ 2^ell)
    (hD : ∀ j, 0 < Fintype.card (Aidx j) ∧ Fintype.card (Aidx j) ≤ D)
    (hrepr : ∀ j, (Function.Injective (e j) ∧ ∀ x y, e j (x*y)=e j x*e j y) ∨
      ((∀ x, IsUnit (e j x)) ∧ ∀ x y z : T j, x*y=z ↔
          ∃ c : E j, c≠0 ∧ e j x*e j y=c • e j z)) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget (Fintype.card G) (max D 1) (ell+Fintype.card G+1)) → G×G =>
      ¬ BISTEndToEnd.Recovered (hybridTarget T (Fintype.card G)) s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card G) (max D 1) (ell+Fintype.card G+1)) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G :=
  BISTEndToEnd.represented_family_recovery _ (hybridRep T e (Fintype.card G)) _ _ hN
    (hybrid_index_card _ _ hL) (hybrid_dim_bound _ _ hD) (hybrid_rep_spec T e hrepr _)


theorem pp_residual_eq_commutator :
    BISTIntegrated.residual (G:=G) (fun d : PPIndex (Fintype.card G) => PPGroup d) = commutator G := by
  ext g
  simpa only [BISTIntegrated.residual,Subgroup.mem_iInf,MonoidHom.mem_ker] using cyclic_abelian_kernel g
theorem pp_recovery (hN : 36 ≤ Fintype.card G) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget (Fintype.card G) 1 (Fintype.card G)) → G×G =>
      ¬ BISTEndToEnd.Recovered (fun d : PPIndex (Fintype.card G) => PPGroup d) s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card G) 1 (Fintype.card G)) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G := by
  exact BISTEndToEnd.represented_family_recovery (G:=G) (J:=PPIndex (Fintype.card G))
    (E:=fun _ => ℂ) (Aidx:=fun _ => Unit) (fun d => PPGroup d) (fun d => cyclicMatrix d.1.val)
    1 (Fintype.card G) hN ((pp_card_le _).trans (Nat.succ_le_of_lt Nat.lt_two_pow_self))
    (fun d => by simp) (fun d => Or.inl ⟨cyclicMatrix_injective _,map_mul _⟩)

noncomputable def hybrid_quotient_equiv :
    G ⧸ ((BISTIntegrated.residual (G:=G) T) ⊓ commutator G) ≃*
    G ⧸ BISTIntegrated.residual (G:=G) (hybridTarget T (Fintype.card G)) :=
  QuotientGroup.quotientMulEquivOfEq (hybrid_residual_eq (G:=G) T).symm

def HybridRecovered {r : ℕ} (s : Fin (2560*r) → G×G) : Prop :=
    ∃ (c : BISTIntegrated.StopConditions (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G))
      (hit : ∀ j, BISTIntegrated.Hit (BISTSampling.sampleSet s) (hybridTarget T (Fintype.card G) j)),
      Nonempty (G ⧸ ((BISTIntegrated.residual (G:=G) T) ⊓ commutator G) ≃*
        ↥(Subgroup.closure (↑(BISTOverlap.retainedRows (BISTOverlap.combinedRows
          (BISTIntegrated.familyRows (hybridTarget T (Fintype.card G)) (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit))) :
          Set ((i : BISTIntegrated.ClusterIndex (hybridTarget T (Fintype.card G)) (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit) →
            BISTIntegrated.ClusterTarget (hybridTarget T (Fintype.card G)) (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit i))))

theorem hybrid_recovered_quotient {r : ℕ} (s : Fin (2560*r) → G×G)
    (hs : BISTEndToEnd.Recovered (hybridTarget T (Fintype.card G)) s) : HybridRecovered T s := by
  obtain ⟨c,hit,_,_,⟨he⟩⟩ := hs
  exact ⟨c,hit,⟨(hybrid_quotient_equiv T).trans he⟩⟩

abbrev PPFamily (G : Type*) [Fintype G] : PPIndex (Fintype.card G) → Type := fun d => PPGroup d

def AbelianRecovered {r : ℕ} (s : Fin (2560*r) → G×G) : Prop :=
    ∃ (c : BISTIntegrated.StopConditions (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G))
      (hit : ∀ j, BISTIntegrated.Hit (BISTSampling.sampleSet s) (PPFamily G j)),
      Nonempty (Abelianization G ≃*
        ↥(Subgroup.closure (↑(BISTOverlap.retainedRows (BISTOverlap.combinedRows
          (BISTIntegrated.familyRows (PPFamily G) (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit))) :
          Set ((i : BISTIntegrated.ClusterIndex (PPFamily G) (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit) →
            BISTIntegrated.ClusterTarget (PPFamily G) (BISTSampling.sampleSet s) (BISTEndToEnd.k0 G) c hit i))))

theorem pp_recovered_abelianization {r : ℕ} (s : Fin (2560*r) → G×G)
    (hs : BISTEndToEnd.Recovered (PPFamily G) s) : AbelianRecovered s := by
  obtain ⟨c,hit,_,_,⟨he⟩⟩ := hs
  have h : G ⧸ commutator G ≃* G ⧸ BISTIntegrated.residual (PPFamily G) :=
    QuotientGroup.quotientMulEquivOfEq (pp_residual_eq_commutator (G:=G)).symm
  exact ⟨c,hit,⟨h.trans he⟩⟩

theorem abelianization_probability (hN : 36 ≤ Fintype.card G) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget (Fintype.card G) 1 (Fintype.card G)) → G×G =>
      ¬ AbelianRecovered s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card G) 1 (Fintype.card G)) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G := by
  classical
  apply le_trans _ (pp_recovery (G:=G) hN)
  apply div_le_div_of_nonneg_right
  · apply Nat.cast_le.mpr
    apply Finset.card_le_card
    intro s hs
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,fun h => ?_⟩
    exact (Finset.mem_filter.mp hs).2 (pp_recovered_abelianization s h)
  · positivity


theorem hybrid_quotient_probability (e : (j : J) → T j → Matrix (Aidx j) (Aidx j) (E j))
    (D ell : ℕ) (hN : 36 ≤ Fintype.card G) (hL : Fintype.card J ≤ 2^ell)
    (hD : ∀ j, 0 < Fintype.card (Aidx j) ∧ Fintype.card (Aidx j) ≤ D)
    (hrepr : ∀ j, (Function.Injective (e j) ∧ ∀ x y, e j (x*y)=e j x*e j y) ∨
      ((∀ x, IsUnit (e j x)) ∧ ∀ x y z : T j, x*y=z ↔
          ∃ c : E j, c≠0 ∧ e j x*e j y=c • e j z)) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget (Fintype.card G) (max D 1) (ell+Fintype.card G+1)) → G×G =>
      ¬ HybridRecovered T s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card G) (max D 1) (ell+Fintype.card G+1)) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G := by
  classical
  apply le_trans _ (hybrid_recovery T e D ell hN hL hD hrepr)
  apply div_le_div_of_nonneg_right
  · apply Nat.cast_le.mpr
    apply Finset.card_le_card
    intro s hs
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,fun h => ?_⟩
    exact (Finset.mem_filter.mp hs).2 (hybrid_recovered_quotient T s h)
  · positivity

theorem named_hybrid_quotient_probability (K : J→BISTNamedGroups.Kind)
    [∀ j,Nonempty (Aidx j)] [∀ j,Fintype (E j)]
    (D ell : ℕ) (hN : 36 ≤ Fintype.card G) (hL : Fintype.card J ≤ 2^ell)
    (hD : ∀ j, Fintype.card (Aidx j) ≤ D) :
    ((Finset.univ.filter (fun s : Fin (2560*BISTEndToEnd.budget (Fintype.card G) (max D 1) (ell+Fintype.card G+1)) → G×G =>
      ¬ HybridRecovered (fun j => BISTNamedGroups.namedGroup (K j) (Aidx j) (E j)) s)).card : ℚ) /
    (Fintype.card (Fin (2560*BISTEndToEnd.budget (Fintype.card G) (max D 1) (ell+Fintype.card G+1)) → G×G) : ℚ) ≤
      2*(1/2:ℚ)^Fintype.card G :=
  hybrid_quotient_probability _ (fun j => BISTNamedGroups.namedRep (K j)) D ell hN hL
    (fun j => ⟨Fintype.card_pos,hD j⟩) (fun j => BISTNamedGroups.namedRep_spec (K j))

theorem abelianity_card_iff : Nat.card (Abelianization G) = Nat.card G ↔ IsMulCommutative G := by
  rw [←commutator_eq_bot_iff,←Subgroup.card_eq_one]
  have hc := Subgroup.card_eq_card_quotient_mul_card_subgroup (commutator G)
  change Nat.card G = Nat.card (Abelianization G)*Nat.card (commutator G) at hc
  have hp : 0 < Nat.card (Abelianization G) := Nat.card_pos
  constructor
  · intro he
    rw [←he] at hc
    exact Nat.eq_of_mul_eq_mul_left hp (by simpa using hc.symm)
  · intro he
    rw [he,mul_one] at hc
    exact hc.symm

theorem abelianity_output_card_iff {B : Type*} [Group B] (e : Abelianization G ≃* B) :
    Nat.card B = Nat.card G ↔ IsMulCommutative G := by
  rw [← Nat.card_congr e.toEquiv,abelianity_card_iff]
#print axioms cyclicHom_injective
#print axioms cyclicMatrix_injective
#print axioms pp_card_le
#print axioms abelianization_separation
#print axioms cyclic_abelian_kernel
#print axioms hybrid_residual_eq
#print axioms hybrid_index_card
#print axioms hybrid_rep_spec
#print axioms hybrid_dim_bound
#print axioms hybrid_recovery
#print axioms pp_residual_eq_commutator
#print axioms pp_recovery
#print axioms hybrid_quotient_equiv
#print axioms hybrid_recovered_quotient
#print axioms pp_recovered_abelianization
#print axioms abelianization_probability
#print axioms hybrid_quotient_probability
#print axioms named_hybrid_quotient_probability
#print axioms abelianity_card_iff
#print axioms abelianity_output_card_iff
end
end BISTHybrid
