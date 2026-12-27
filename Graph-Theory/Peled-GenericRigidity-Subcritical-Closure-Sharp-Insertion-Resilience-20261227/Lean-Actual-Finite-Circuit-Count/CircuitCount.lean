import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

open Finset
open scoped BigOperators

namespace CircuitCount

noncomputable section
set_option linter.unusedSectionVars false

variable {K I : Type*} [Field K] [Fintype I] [DecidableEq I]

/-- Actual coordinate support of a dependence vector. -/
def support (x : I → K) : Finset I := by
  classical
  exact univ.filter fun i => x i ≠ 0

theorem mem_support (x : I → K) (i : I) : i∈support x ↔ x i≠0 := by
  classical
  simp [support]

theorem support_nonempty (x : I → K) (hx : x≠0) : (support x).Nonempty := by
  classical
  by_contra! h
  apply hx
  funext i
  have hi := h
  have hn : i ∉ support x := by simp [hi]
  by_contra hnz
  exact hn ((mem_support x i).mpr hnz)

/-- A nonzero vector in S with inclusion-minimal support. -/
def Minimal (S : Submodule K (I → K)) (x : I → K) : Prop :=
  x∈S ∧ x≠0 ∧ ∀ y∈S, y≠0 → support y⊆support x → support y=support x

/-- Actual dependence space subject to vanishing on selected coordinates. -/
def zeroOn (S : Submodule K (I → K)) (T : Finset I) : Submodule K (I → K) where
  carrier := {x | x∈S ∧ ∀ i∈T, x i=0}
  zero_mem' := ⟨S.zero_mem,by simp⟩
  add_mem' hx hy := ⟨S.add_mem hx.1 hy.1,fun i hi => by simp [Pi.add_apply,hx.2 i hi,hy.2 i hi]⟩
  smul_mem' a x hx := ⟨S.smul_mem a hx.1,fun i hi => by simp [Pi.smul_apply,smul_eq_mul,hx.2 i hi]⟩

theorem mem_zeroOn (S : Submodule K (I → K)) (T : Finset I) (x : I → K) :
    x∈zeroOn S T ↔ x∈S ∧ ∀ i∈T,x i=0 := Iff.rfl

theorem zeroOn_mono (S : Submodule K (I → K)) {T U : Finset I} (h : T⊆U) :
    zeroOn S U ≤ zeroOn S T := by
  intro x hx
  exact ⟨hx.1,fun i hi => hx.2 i (h hi)⟩

theorem minimal_scalar (S : Submodule K (I → K)) (x : I → K) (hx : Minimal S x)
    (y : I → K) (hy : y∈S) (hsub : support y⊆support x) :
    y∈ K ∙ x := by
  classical
  obtain ⟨i,hi⟩ := support_nonempty x hx.2.1
  have hix := (mem_support x i).mp hi
  let a := y i/x i
  let z := y-a•x
  have hz : z∈S := S.sub_mem hy (S.smul_mem _ hx.1)
  have hzi : z i=0 := by
    change y i-(y i/x i)*x i=0
    rw [div_mul_cancel₀ _ hix,sub_self]
  have hzs : support z⊆support x := by
    intro k hk
    by_contra hn
    have hxk : x k=0 := by simpa [mem_support] using hn
    have hyk : y k=0 := by
      by_contra hny
      exact hn (hsub ((mem_support y k).mpr hny))
    have hz0 : z k=0 := by simp [z,Pi.sub_apply,Pi.smul_apply,hxk,hyk]
    exact ((mem_support z k).mp hk) hz0
  have hzero : z=0 := by
    by_contra hn
    have heq := hx.2.2 z hz hn hzs
    have hmem : i∈support z := heq ▸ hi
    exact ((mem_support z i).mp hmem) hzi
  exact Submodule.mem_span_singleton.mpr ⟨a,(sub_eq_zero.mp hzero).symm⟩

theorem zeroOn_outside_eq_line (S : Submodule K (I → K)) (x : I → K)
    (hx : Minimal S x) : zeroOn S (univ \ support x)=K ∙ x := by
  classical
  apply le_antisymm
  · intro y hy
    apply minimal_scalar S x hx y hy.1
    intro i hi
    by_contra hn
    exact ((mem_support y i).mp hi) (hy.2 i (mem_sdiff.mpr ⟨mem_univ _,hn⟩))
  · apply Submodule.span_le.mpr
    intro y hy
    simp only [Set.mem_singleton_iff] at hy
    subst y
    refine ⟨hx.1,?_⟩
    intro i hi
    have hn := (mem_sdiff.mp hi).2
    simpa [mem_support] using hn

theorem line_le_zeroOn (S : Submodule K (I → K)) (x : I → K) (hx : Minimal S x)
    (T : Finset I) (hT : T⊆univ \ support x) : K ∙ x ≤ zeroOn S T := by
  rw [←zeroOn_outside_eq_line S x hx]
  exact zeroOn_mono S hT

/-- A nonzero coordinate functional cuts the true dependence-space dimension
by exactly one. -/
theorem insert_zeroOn_finrank (S : Submodule K (I → K)) (T : Finset I) (i : I)
    (hn : ∃ y∈zeroOn S T, y i≠0) :
    Module.finrank K (zeroOn S (insert i T))+1 = Module.finrank K (zeroOn S T) := by
  classical
  let D := zeroOn S T
  let D' := zeroOn S (insert i T)
  have hle : D'≤D := zeroOn_mono S (subset_insert i T)
  let f : D →ₗ[K] K := (LinearMap.proj i).comp D.subtype
  have hf : Function.Surjective f := by
    obtain ⟨y,hy,hy0⟩ := hn
    intro a
    refine ⟨(a/y i) • (⟨y,hy⟩ : D),?_⟩
    change (a/y i)*y i=a
    exact div_mul_cancel₀ _ hy0
  have hker : f.ker = D'.comap D.subtype := by
    ext y
    rw [LinearMap.mem_ker,Submodule.mem_comap]
    change y.1 i=0 ↔ y.1∈zeroOn S (insert i T)
    constructor
    · intro hy
      refine ⟨y.2.1,?_⟩
      intro j hj
      rcases mem_insert.mp hj with h|h
      · subst j; exact hy
      · exact y.2.2 j h
    · intro h
      exact h.2 i (mem_insert_self _ _)
  have heq : Module.finrank K f.ker = Module.finrank K D' := by
    rw [hker]
    exact (Submodule.comapSubtypeEquivOfLe hle).finrank_eq
  have hd := f.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hf,finrank_top,Module.finrank_self,heq] at hd
  simpa [D,D',Nat.add_comm] using hd

/-- Choose exactly one new independent coordinate at each descent of
dimension until the minimal-support line remains. -/
theorem coordinate_certificate_aux (S : Submodule K (I → K)) (x : I → K)
    (hx : Minimal S x) :
    ∀ (n : ℕ) (A : Finset I), Module.finrank K (zeroOn S A)=n →
      A⊆univ \ support x →
      ∃ T : Finset I, A⊆T ∧ T⊆univ \ support x ∧
        zeroOn S T=K ∙ x ∧ T.card=A.card+(n-1) := by
  classical
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro A hn hA
    have hline := line_le_zeroOn S x hx A hA
    have h1 : 1≤n := by
      rw [←hn,←finrank_span_singleton (K:=K) hx.2.1]
      exact Submodule.finrank_mono hline
    by_cases heq : zeroOn S A=K ∙ x
    · have hn1 : n=1 := by rw [←hn,heq,finrank_span_singleton (K:=K) hx.2.1]
      exact ⟨A,subset_rfl,hA,heq,by simp [hn1]⟩
    · have hn2 : 1<n := by
        by_contra! h
        apply heq
        symm
        apply Submodule.eq_of_le_of_finrank_le hline
        rw [hn,finrank_span_singleton (K:=K) hx.2.1]
        exact h
      have hnew : ∃ i∈univ \ support x, ∃ y∈zeroOn S A,y i≠0 := by
        by_contra! hnone
        apply heq
        apply le_antisymm _ hline
        intro y hy
        apply minimal_scalar S x hx y hy.1
        intro i hi
        by_contra hix
        exact ((mem_support y i).mp hi)
          (hnone i (mem_sdiff.mpr ⟨mem_univ _,hix⟩) y hy)
      obtain ⟨i,hi,y,hy,hyi⟩ := hnew
      have hiA : i∉A := fun h => hyi (hy.2 i h)
      have hdim := insert_zeroOn_finrank S A i ⟨y,hy,hyi⟩
      have hd : Module.finrank K (zeroOn S (insert i A))=n-1 := by omega
      obtain ⟨T,hAT,hTout,hTeq,hTcard⟩ :=
        ih (n-1) (by omega) (insert i A) hd (insert_subset hi hA)
      refine ⟨T,(subset_insert i A).trans hAT,hTout,hTeq,?_⟩
      rw [hTcard,card_insert_of_notMem hiA]
      omega

theorem zeroOn_empty (S : Submodule K (I → K)) : zeroOn S ∅=S := by
  ext x
  simp [mem_zeroOn]

/-- Actual finite coordinate certificate of size r−1 for every circuit line. -/
theorem coordinate_certificate (S : Submodule K (I → K)) (x : I → K)
    (hx : Minimal S x) :
    ∃ T : Finset I, T⊆univ \ support x ∧ zeroOn S T=K ∙ x ∧
      T.card=Module.finrank K S-1 := by
  obtain ⟨T,_,hsub,heq,hcard⟩ := coordinate_certificate_aux S x hx
    (Module.finrank K S) ∅ (by rw [zeroOn_empty]) (empty_subset _)
  exact ⟨T,hsub,heq,by simpa using hcard⟩

/-- Distinct inclusion-minimal supports give distinct one-dimensional spaces. -/
theorem same_line_same_support (S : Submodule K (I → K)) (x y : I → K)
    (hx : Minimal S x) (hy : Minimal S y) (heq : K ∙ x=K ∙ y) :
    support x=support y := by
  have hyspan : y∈K ∙ x := heq.symm ▸ Submodule.mem_span_singleton_self y
  obtain ⟨a,ha⟩ := Submodule.mem_span_singleton.mp hyspan
  have hsub : support y⊆support x := by
    intro i hi
    by_contra hn
    have hxi : x i=0 := by simpa [mem_support] using hn
    have hyi : y i=0 := by rw [←ha]; simp [Pi.smul_apply,hxi]
    exact ((mem_support y i).mp hi) hyi
  exact (hx.2.2 y hy.1 hy.2.1 hsub).symm

/-- The actual set of circuit supports of the finite coordinate subspace. -/
def circuits (S : Submodule K (I → K)) : Finset (Finset I) := by
  classical
  exact univ.powerset.filter fun C => ∃ x, Minimal S x ∧ support x=C

theorem mem_circuits (S : Submodule K (I → K)) (C : Finset I) :
    C∈circuits S ↔ ∃ x, Minimal S x ∧ support x=C := by
  classical
  simp [circuits]

/-- Peled's circuit-count lemma: exact choose(M,r−1) upper bound for
all support-minimal nonzero dependency lines in an r-dimensional space. -/
theorem circuit_count (S : Submodule K (I → K)) :
    (circuits S).card ≤ (Fintype.card I).choose (Module.finrank K S-1) := by
  classical
  have hcert (C : Finset I) (hC : C∈circuits S) :
      ∃ T : Finset I, (∃ x, Minimal S x ∧ support x=C ∧ zeroOn S T=K ∙ x) ∧
        T.card=Module.finrank K S-1 := by
    obtain ⟨x,hx,hs⟩ := (mem_circuits S C).mp hC
    obtain ⟨T,_,heq,hcard⟩ := coordinate_certificate S x hx
    exact ⟨T,⟨x,hx,hs,heq⟩,hcard⟩
  let f (C : Finset I) := if hC : C∈circuits S then Classical.choose (hcert C hC) else ∅
  have hf (C : Finset I) (hC : C∈circuits S) :
      (∃ x, Minimal S x ∧ support x=C ∧ zeroOn S (f C)=K ∙ x) ∧
        (f C).card=Module.finrank K S-1 := by
    simp only [f,dif_pos hC]
    exact Classical.choose_spec (hcert C hC)
  rw [←Finset.card_univ,←card_powersetCard]
  apply card_le_card_of_injOn f
  · intro C hC
    exact mem_powersetCard.mpr ⟨subset_univ _,(hf C hC).2⟩
  · intro C hC D hD he
    obtain ⟨x,hx,hs,hxline⟩ := (hf C hC).1
    obtain ⟨y,hy,ht,hyline⟩ := (hf D hD).1
    have hline : K ∙ x=K ∙ y := hxline.symm.trans (he ▸ hyline)
    exact hs.symm.trans ((same_line_same_support S x y hx hy hline).trans ht)

/-- If only the q designated new coordinates can detect every dependence,
the stress dimension is at most q. This is precisely the independent-old
rows premise, expressed as no nonzero dependence vanishing there. -/
theorem nullity_le_insertions (S : Submodule K (I → K)) (T : Finset I)
    (h : zeroOn S T=⊥) : Module.finrank K S≤T.card := by
  let f : S →ₗ[K] (T → K) :=
    { toFun := fun x i => x.1 i.1
      map_add' := by intro x y; rfl
      map_smul' := by intro a x; rfl }
  have hinj : Function.Injective f := by
    apply LinearMap.ker_eq_bot.mp
    apply (Submodule.eq_bot_iff _).mpr
    intro x hx
    have hmem : x.1∈zeroOn S T := by
      refine ⟨x.2,?_⟩
      intro i hi
      exact congrFun (LinearMap.mem_ker.mp hx) ⟨i,hi⟩
    rw [h,Submodule.mem_bot] at hmem
    exact Subtype.ext hmem
  have hh := LinearMap.finrank_le_finrank_of_injective hinj
  simpa [Module.finrank_pi,Fintype.card_coe] using hh

theorem no_circuits_zero_space (S : Submodule K (I → K)) (h : S=⊥) :
    circuits S=∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro C hC
  obtain ⟨x,hx,_⟩ := (mem_circuits S C).mp hC
  exact hx.2.1 ((Submodule.mem_bot K).mp (h ▸ hx.1))

section Rigidity

variable {V E : Type*} [Fintype E] [DecidableEq E] [DecidableEq V]

/-- Actual Euclidean rigidity row at a vertex, with an arbitrary orientation
of edge endpoints. The coefficient space uses one coordinate per edge. -/
def rigidityAt (p : V → Fin d → ℝ) (u v : E → V) (e : E) (w : V) : Fin d → ℝ :=
  if w=u e then p (u e)-p (v e) else
    if w=v e then p (v e)-p (u e) else 0

def stressMap (p : V → Fin d → ℝ) (u v : E → V) :
    (E → ℝ) →ₗ[ℝ] (V → Fin d → ℝ) where
  toFun x := fun w => ∑ e, x e • rigidityAt p u v e w
  map_add' x y := by
    ext w i
    simp [Pi.add_apply,Pi.smul_apply,smul_eq_mul,add_mul,sum_add_distrib]
  map_smul' a x := by
    ext w i
    simp [Pi.smul_apply,smul_eq_mul,mul_assoc,Finset.mul_sum]

def activeIncident (x : E → ℝ) (u v : E → V) (w : V) : Finset E :=
  (support x).filter fun e => w=u e ∨ w=v e

theorem activeIncident_mem (x : E → ℝ) (u v : E → V) (w : V) (e : E) :
    e ∈ activeIncident x u v w ↔ x e≠0 ∧ (w=u e ∨ w=v e) := by
  simp [activeIncident,mem_support]

/-- Exact vertex equilibrium is a linear combination of the incident
nonzero-stress edges only. -/
theorem active_equilibrium (p : V → Fin d → ℝ) (u v : E → V) (x : E → ℝ)
    (hx : x∈LinearMap.ker (stressMap p u v)) (w : V) :
    (∑ e ∈ activeIncident x u v w,x e • rigidityAt p u v e w)=0 := by
  classical
  have hforce : (∑ e,x e • rigidityAt p u v e w)=0 :=
    congrFun (LinearMap.mem_ker.mp hx) w
  have heq : (∑ e ∈ activeIncident x u v w, x e • rigidityAt p u v e w)=
      ∑ e,x e • rigidityAt p u v e w := by
    apply Finset.sum_subset (subset_univ _)
    intro e he hnot
    by_cases hxe : x e=0
    · simp [hxe]
    · have hn : ¬(w=u e ∨ w=v e) := fun h => hnot ((activeIncident_mem x u v w e).mpr ⟨hxe,h⟩)
      simp [rigidityAt,not_or.mp hn]
  rwa [heq]

/-- Local independent vertex directions exclude any incident nonzero stress. -/
theorem independent_directions_no_stress (p : V → Fin d → ℝ) (u v : E → V)
    (x : E → ℝ) (hx : x∈LinearMap.ker (stressMap p u v)) (w : V)
    (hlin : LinearIndependent ℝ (fun e : activeIncident x u v w => rigidityAt p u v e.1 w)) :
    activeIncident x u v w = ∅ := by
  classical
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro e he
  have hsum := active_equilibrium p u v x hx w
  rw [Finset.sum_subtype (p:=fun e => e∈activeIncident x u v w) _ (fun _ => Iff.rfl)] at hsum
  have hzero := (Fintype.linearIndependent_iff.mp hlin) (fun e => x e.1) hsum ⟨e,he⟩
  exact ((activeIncident_mem x u v w e).mp he).1 hzero

/-- Min degree of the nonzero-stress subgraph under the standard generic
local independence premise (the genericity proof is algebraic geometry,
not assumed to be formalized here). -/
theorem stress_min_degree (p : V → Fin d → ℝ) (u v : E → V) (x : E → ℝ)
    (hx : x∈LinearMap.ker (stressMap p u v))
    (hgeneric : ∀ w, (activeIncident x u v w).card≤d →
      LinearIndependent ℝ (fun e : activeIncident x u v w => rigidityAt p u v e.1 w))
    (w : V) (hinc : (activeIncident x u v w).Nonempty) :
    d+1≤(activeIncident x u v w).card := by
  by_contra! hh
  have he := independent_directions_no_stress p u v x hx w (hgeneric w (by omega))
  rw [he] at hinc
  exact (Finset.not_nonempty_empty) hinc

/-- The circuit-count theorem instantiated at the actual rigidity stress
map, with no combinatorial sparsity surrogate. -/
theorem rigidity_circuit_count (p : V → Fin d → ℝ) (u v : E → V) :
    (circuits (LinearMap.ker (stressMap p u v))).card ≤
      (Fintype.card E).choose (Module.finrank ℝ (LinearMap.ker (stressMap p u v))-1) :=
  circuit_count _

end Rigidity

#print axioms mem_support
#print axioms support_nonempty
#print axioms mem_zeroOn
#print axioms zeroOn_mono
#print axioms minimal_scalar
#print axioms zeroOn_outside_eq_line
#print axioms line_le_zeroOn
#print axioms insert_zeroOn_finrank
#print axioms coordinate_certificate_aux
#print axioms zeroOn_empty
#print axioms coordinate_certificate
#print axioms same_line_same_support
#print axioms mem_circuits
#print axioms circuit_count
#print axioms nullity_le_insertions
#print axioms no_circuits_zero_space
#print axioms activeIncident_mem
#print axioms active_equilibrium
#print axioms independent_directions_no_stress
#print axioms stress_min_degree
#print axioms rigidity_circuit_count

end
end CircuitCount
