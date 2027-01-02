import AbsKink
import Mathlib.MeasureTheory.Measure.MeasureSpace
import Mathlib.MeasureTheory.Measure.Typeclasses.Finite
noncomputable section
namespace ZCap
open Set Submodule MeasureTheory
open scoped BigOperators ENNReal Classical

theorem finite_disjoint_uniform_mass {α ι : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (S : ι→Set α) (hS:∀i,MeasurableSet (S i))
    (hd:Pairwise fun i j=>Disjoint (S i) (S j)) (δ : ℝ≥0∞) (hδ:δ≠0)
    (hm:∀i,δ≤μ (S i)) : Finite ι := by
  classical
  by_contra hn
  haveI : Infinite ι:=not_finite_iff_infinite.mp hn
  obtain ⟨n,hn⟩:=ENNReal.exists_nat_mul_gt hδ (measure_ne_top μ Set.univ)
  let I := (Finset.range n).map (Infinite.natEmbedding ι)
  have hcard : I.card=n := by simp [I]
  have hsum : (n:ℝ≥0∞)*δ≤∑ j∈I,μ (S j) := by
    calc
      _ = ∑ _j∈I,δ := by simp [hcard,nsmul_eq_mul]
      _ ≤ _ := Finset.sum_le_sum (fun j _=>hm j)
  have hunion : μ (⋃ j∈I,S j)=∑ j∈I,μ (S j):=
    measure_biUnion_finset (fun i _ j _ hij=>hd hij) (fun i _=>hS i)
  rw [← hunion] at hsum
  exact (not_le_of_gt hn) (hsum.trans (measure_mono (Set.subset_univ _)))

section Vector
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem two_planes_intersection_line (a : V) (ha:a≠0) (P Q : Submodule ℝ V)
    (hP:a∈P) (hQ:a∈Q) (hp:Module.finrank ℝ P=2) (hq:Module.finrank ℝ Q=2)
    [FiniteDimensional ℝ P] [FiniteDimensional ℝ Q] (hne:P≠Q) :
    P⊓Q=line a := by
  have hle : line a≤P⊓Q:=le_inf ((Submodule.span_singleton_le_iff_mem _ _).mpr hP)
    ((Submodule.span_singleton_le_iff_mem _ _).mpr hQ)
  have hdim : Module.finrank ℝ ↥(P ⊓ Q)≤1 := by
    by_contra! h
    have h1 : P⊓Q=P:=Submodule.eq_of_le_of_finrank_le inf_le_left (by omega)
    have h2 : P⊓Q=Q:=Submodule.eq_of_le_of_finrank_le inf_le_right (by omega)
    exact hne (h1.symm.trans h2)
  exact (Submodule.eq_of_le_of_finrank_le hle (by rw [show Module.finrank ℝ (line a)=1 from finrank_span_singleton ha]; exact hdim)).symm

theorem plane_pencil_finite {ι : Type*} [MeasurableSpace V] (μ : Measure V) [IsFiniteMeasure μ]
    (a : V) (ha:a≠0) (P : ι→Submodule ℝ V) (hP:∀i,a∈P i)
    (h2:∀i,Module.finrank ℝ (P i)=2) (hfin:∀i,FiniteDimensional ℝ (P i))
    (hinj:Function.Injective P) (hmeas:∀i,MeasurableSet ((P i:Set V)\(line a:Set V)))
    (δ : ℝ≥0∞) (hδ:δ≠0) (hm:∀i,δ≤μ ((P i:Set V)\(line a:Set V))) : Finite ι := by
  apply finite_disjoint_uniform_mass μ (fun i=>(P i:Set V)\(line a:Set V)) hmeas _ δ hδ hm
  intro i j hij
  haveI:=hfin i
  haveI:=hfin j
  have he := two_planes_intersection_line a ha (P i) (P j) (hP i) (hP j) (h2 i) (h2 j) (fun h=>hij (hinj h))
  rw [Set.disjoint_left]
  intro x hx hy
  have hh : x∈P i⊓P j:=⟨hx.1,hy.1⟩
  rw [he] at hh
  exact hx.2 hh

theorem unit_line_finite (P : Submodule ℝ V) [FiniteDimensional ℝ P]
    (hP:Module.finrank ℝ P≤1) : {v : V | v∈P ∧ ‖v‖=1}.Finite := by
  classical
  by_cases hn : ({v : V | v∈P ∧ ‖v‖=1} : Set V).Nonempty
  · obtain ⟨a,ha,han⟩:=hn
    have ha0:a≠0:=fun hz=>by simp [hz] at han
    have hle : line a≤P:=(Submodule.span_singleton_le_iff_mem _ _).mpr ha
    have he : line a=P:=Submodule.eq_of_le_of_finrank_le hle (by rw [finrank_span_singleton ha0]; exact hP)
    apply ((Set.finite_singleton (-a)).insert a).subset
    intro x hx
    obtain ⟨r,hr⟩:=Submodule.mem_span_singleton.mp (he.symm ▸ hx.1)
    have hnrm := hx.2
    rw [← hr,norm_smul,Real.norm_eq_abs,han,mul_one] at hnrm
    have h : r=1 ∨ r= -1 := by
      rcases le_total 0 r with h|h
      · exact Or.inl (by rwa [abs_of_nonneg h] at hnrm)
      · rw [abs_of_nonpos h] at hnrm
        exact Or.inr (by linarith)
    rcases h with rfl|rfl
    · simp [← hr]
    · simp [← hr]
  · rw [Set.not_nonempty_iff_eq_empty.mp hn]
    exact Set.finite_empty

theorem three_pencil_unit_support_finite (a : Fin 3→V) (ha:LinearIndependent ℝ a)
    (κ : Fin 3→Type*) [∀i,Finite (κ i)] (P : (i:Fin 3)→κ i→Submodule ℝ V)
    (hP:∀i j,a i∈P i j) (h2:∀i j,Module.finrank ℝ (P i j)≤2)
    (hfin:∀i j,FiniteDimensional ℝ (P i j))
    (E : Set V) (hunit:∀x∈E,‖x‖=1) (hcover:∀x∈E,∀i,∃j,x∈P i j) : E.Finite := by
  classical
  let Q (f : (i:Fin 3)→κ i) : Submodule ℝ V:=⨅ i,P i (f i)
  have hQfin (f : (i:Fin 3)→κ i) : FiniteDimensional ℝ (Q f) :=
    FiniteDimensional.of_injective (Submodule.inclusion (iInf_le _ (0:Fin 3))) (Submodule.inclusion_injective _)
  have hQ (f : (i:Fin 3)→κ i) : Module.finrank ℝ (Q f)≤1 := by
    by_contra! hh
    have he (i : Fin 3) : Q f=P i (f i) := by
      haveI:=hfin i (f i)
      exact Submodule.eq_of_le_of_finrank_le (iInf_le _ i) ((h2 i (f i)).trans (by omega))
    have hs : Submodule.span ℝ (Set.range a)≤Q f := by
      rw [Submodule.span_le]
      rintro _ ⟨i,rfl⟩
      rw [he i]; exact hP i (f i)
    haveI:=hQfin f
    have hd := Submodule.finrank_mono hs
    rw [finrank_span_eq_card ha] at hd
    norm_num at hd
    have hv := h2 0 (f 0)
    rw [← he 0] at hv
    omega
  have hsub : E⊆⋃ f : (i:Fin 3)→κ i,{x : V | x∈Q f ∧ ‖x‖=1} := by
    intro x hx
    choose f hf using hcover x hx
    exact Set.mem_iUnion.mpr ⟨f,(Submodule.mem_iInf _).mpr hf,hunit x hx⟩
  exact (Set.finite_iUnion (fun f=>by
    haveI:=hQfin f
    exact unit_line_finite _ (hQ f))).subset hsub

end Vector
end ZCap
namespace ZCap
open Set Submodule MeasureTheory
open scoped BigOperators ENNReal Classical
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [MeasurableSpace V]

theorem uniform_three_pencils_finite_support
    (a : Fin 3→V) (ha:LinearIndependent ℝ a)
    (κ : Fin 3→Type*) (P : (i:Fin 3)→κ i→Submodule ℝ V)
    (hP:∀i j,a i∈P i j) (h2:∀i j,Module.finrank ℝ (P i j)=2)
    (hfin:∀i j,FiniteDimensional ℝ (P i j))
    (hinj:∀i,Function.Injective (P i))
    (μ : Measure V) [IsFiniteMeasure μ] (δ : Fin 3→ℝ≥0∞) (hδ:∀i,δ i≠0)
    (hmeas:∀i j,MeasurableSet ((P i j:Set V)\(line (a i):Set V)))
    (hm:∀i j,δ i≤μ ((P i j:Set V)\(line (a i):Set V)))
    (E : Set V) (hunit:∀x∈E,‖x‖=1) (hcover:∀x∈E,∀i,∃j,x∈P i j) : E.Finite := by
  letI : ∀i,Finite (κ i):=fun i=>plane_pencil_finite μ (a i) (ha.ne_zero i) (P i) (hP i)
    (h2 i) (hfin i) (hinj i) (hmeas i) (δ i) (hδ i) (hm i)
  exact three_pencil_unit_support_finite a ha κ P hP (fun i j=>(h2 i j).le) hfin E hunit hcover

end ZCap

#print axioms ZCap.finite_disjoint_uniform_mass
#print axioms ZCap.two_planes_intersection_line
#print axioms ZCap.plane_pencil_finite
#print axioms ZCap.unit_line_finite
#print axioms ZCap.three_pencil_unit_support_finite
#print axioms ZCap.uniform_three_pencils_finite_support
