import Mathlib
open Finset
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace AldousKrikun
universe u v
variable {ι : Type u} {X : Type v} [DecidableEq ι] [PseudoMetricSpace X]
inductive RouteKind (X : Type v)
| rooted (root : X)
| closed
noncomputable def routeTo (point : ι→X) (start : X) (terminal : Option X) : List ι→ℝ
| [] => terminal.elim 0 (dist start)
| a::l => dist start (point a)+routeTo point (point a) terminal l
noncomputable def tourLength (point : ι→X) : List ι→ℝ
| [] => 0
| a::l => routeTo point (point a) (some (point a)) l
noncomputable def routeLength (kind : RouteKind X) (point : ι→X) (l : List ι) : ℝ :=
  match kind with
  | .rooted root => routeTo point root none l
  | .closed => tourLength point l

theorem routeTo_nonneg (point : ι→X) (start : X) (terminal : Option X) (l : List ι) :
    0≤routeTo point start terminal l := by
  induction l generalizing start with
  | nil => cases terminal <;> simp [routeTo,dist_nonneg]
  | cons a l ih => exact add_nonneg dist_nonneg (ih (point a))
theorem routeLength_nonneg (kind : RouteKind X) (point : ι→X) (l : List ι) :
    0≤routeLength kind point l := by
  cases kind with
  | rooted root => exact routeTo_nonneg point root none l
  | closed => cases l with
    | nil => simp [routeLength,tourLength]
    | cons a l => exact routeTo_nonneg point (point a) (some (point a)) l

theorem routeTo_change_start (point : ι→X) (x y : X) (terminal : Option X) (l : List ι) :
    routeTo point x terminal l ≤ dist x y+routeTo point y terminal l := by
  cases l with
  | nil =>
    cases terminal with
    | none => simp [routeTo,dist_nonneg]
    | some t => exact dist_triangle x y t
  | cons a l =>
    simp only [routeTo]
    linarith [dist_triangle x y (point a)]
theorem routeTo_change_terminal (point : ι→X) (x a b : X) (l : List ι) :
    routeTo point x (some b) l ≤ routeTo point x (some a) l+dist a b := by
  induction l generalizing x with
  | nil => exact dist_triangle x a b
  | cons i l ih =>
    simp only [routeTo]
    linarith [ih (point i)]
theorem routeTo_filter_le (point : ι→X) (start : X) (terminal : Option X)
    (keep : ι→Bool) (l : List ι) :
    routeTo point start terminal (l.filter keep) ≤ routeTo point start terminal l := by
  induction l generalizing start with
  | nil => rfl
  | cons i l ih =>
    by_cases hk : keep i=true
    · rw [List.filter_cons_of_pos hk]
      exact add_le_add_right (ih (point i)) _
    · rw [List.filter_cons_of_neg hk]
      exact (routeTo_change_start point start (point i) terminal (l.filter keep)).trans
        (add_le_add_right (ih (point i)) _)

theorem tourLength_le_routeTo_closed (point : ι→X) (x : X) (l : List ι) :
    tourLength point l ≤ routeTo point x (some x) l := by
  cases l with
  | nil => simp [tourLength,routeTo]
  | cons i l =>
    simp only [tourLength,routeTo]
    linarith [routeTo_change_terminal point (point i) x (point i) l]
theorem tourLength_filter_le (point : ι→X) (keep : ι→Bool) (l : List ι) :
    tourLength point (l.filter keep) ≤ tourLength point l := by
  cases l with
  | nil => rfl
  | cons i l =>
    by_cases hk : keep i=true
    · rw [List.filter_cons_of_pos hk]
      exact routeTo_filter_le point (point i) (some (point i)) keep l
    · rw [List.filter_cons_of_neg hk]
      exact (tourLength_le_routeTo_closed point (point i) (l.filter keep)).trans
        (routeTo_filter_le point (point i) (some (point i)) keep l)
theorem routeLength_filter_le (kind : RouteKind X) (point : ι→X) (keep : ι→Bool) (l : List ι) :
    routeLength kind point (l.filter keep) ≤ routeLength kind point l := by
  cases kind with
  | rooted root => exact routeTo_filter_le point root none keep l
  | closed => exact tourLength_filter_le point keep l

theorem cost_empty (kind : RouteKind X) (point : ι→X) :
    routeLength kind point []=0 := by cases kind <;> rfl
theorem closed_singleton_zero (point : ι→X) (a : ι) :
    routeLength .closed point [a]=0 := by simp [routeLength,tourLength,routeTo]
theorem closed_pair_double (point : ι→X) (a b : ι) :
    routeLength .closed point [a,b]=2*dist (point a) (point b) := by
  simp [routeLength,tourLength,routeTo,dist_comm (point b) (point a)]
  ring

def Feasible (kind : RouteKind X) (point : ι→X) (B : ℝ) (A : Finset ι) : Prop :=
    ∃ l : List ι, l.Nodup ∧ l.toFinset=A ∧ routeLength kind point l ≤ B
theorem empty_feasible (kind : RouteKind X) (point : ι→X) (B : ℝ) (hB : 0≤B) :
    Feasible kind point B ∅ := ⟨[],by simp,by simp,cost_empty kind point ▸ hB⟩
theorem feasible_subset {kind : RouteKind X} {point : ι→X} {B : ℝ} {A C : Finset ι}
    (hA : Feasible kind point B A) (hC : C⊆A) : Feasible kind point B C := by
  obtain ⟨l,hN,hset,hcost⟩ := hA
  let keep : ι→Bool := fun i=>decide (i∈C)
  refine ⟨l.filter keep,hN.filter keep,?_,(routeLength_filter_le kind point keep l).trans hcost⟩
  ext i
  simp [keep,List.mem_toFinset]
  intro hi
  exact List.mem_toFinset.mp (hset.symm ▸ hC hi)
noncomputable def feasibleSets (kind : RouteKind X) (point : ι→X) (B : ℝ) (S : Finset ι) : Finset (Finset ι) :=
  open Classical in S.powerset.filter (Feasible kind point B)
theorem mem_feasibleSets (kind : RouteKind X) (point : ι→X) (B : ℝ) (S A : Finset ι) :
    A∈feasibleSets kind point B S ↔ A⊆S ∧ Feasible kind point B A := by
  classical
  simp [feasibleSets]
noncomputable def routeMax (kind : RouteKind X) (point : ι→X) (B : ℝ) (S : Finset ι) : ℕ :=
    (feasibleSets kind point B S).sup Finset.card
theorem feasible_card_le_routeMax {kind : RouteKind X} {point : ι→X} {B : ℝ} {S A : Finset ι}
    (hA : A⊆S) (hf : Feasible kind point B A) :
    A.card≤routeMax kind point B S :=
  Finset.le_sup ((mem_feasibleSets kind point B S A).mpr ⟨hA,hf⟩)
theorem routeMax_le (kind : RouteKind X) (point : ι→X) (B : ℝ) (S : Finset ι) (n : ℕ)
    (h : ∀ A⊆S,Feasible kind point B A→A.card≤n) : routeMax kind point B S≤n := by
  apply Finset.sup_le
  intro A hA
  have hh := (mem_feasibleSets kind point B S A).mp hA
  exact h A hh.1 hh.2
theorem routeMax_attained (kind : RouteKind X) (point : ι→X) (B : ℝ) (hB : 0≤B) (S : Finset ι) :
    ∃ A⊆S,Feasible kind point B A ∧ A.card=routeMax kind point B S := by
  have he : (feasibleSets kind point B S).Nonempty := ⟨∅,(mem_feasibleSets kind point B S ∅).mpr ⟨empty_subset _,empty_feasible kind point B hB⟩⟩
  obtain ⟨A,hA,hcard⟩ := Finset.exists_mem_eq_sup (feasibleSets kind point B S) he Finset.card
  exact ⟨A,((mem_feasibleSets kind point B S A).mp hA).1,((mem_feasibleSets kind point B S A).mp hA).2,hcard.symm⟩
theorem routeMax_actual_maximizer (kind : RouteKind X) (point : ι→X) (B : ℝ) (hB : 0≤B) (S : Finset ι) :
    ∃ l : List ι, l.Nodup ∧ l.toFinset⊆S ∧ routeLength kind point l≤B ∧ l.length=routeMax kind point B S := by
  obtain ⟨A,hA,⟨l,hN,hset,hcost⟩,hcard⟩ := routeMax_attained kind point B hB S
  refine ⟨l,hN,hset.symm ▸ hA,hcost,?_⟩
  rw [←List.toFinset_card_of_nodup hN,hset,hcard]
theorem routeMax_card_bound (kind : RouteKind X) (point : ι→X) (B : ℝ) (S : Finset ι) :
    routeMax kind point B S≤S.card :=
  routeMax_le kind point B S S.card (fun _ h _=>card_le_card h)
theorem routeMax_mono {kind : RouteKind X} {point : ι→X} {B : ℝ} {S T : Finset ι} (h : S⊆T) :
    routeMax kind point B S≤routeMax kind point B T :=
  routeMax_le kind point B S _ (fun A hA hf=>feasible_card_le_routeMax (hA.trans h) hf)
theorem routeMax_le_erase_succ (kind : RouteKind X) (point : ι→X) (B : ℝ) (hB : 0≤B) (S : Finset ι) (i : ι) :
    routeMax kind point B S≤routeMax kind point B (S.erase i)+1 := by
  obtain ⟨A,hA,hf,hcard⟩ := routeMax_attained kind point B hB S
  have hsub : A.erase i⊆S.erase i := by
    intro j hj
    exact mem_erase.mpr ⟨(mem_erase.mp hj).1,hA (mem_erase.mp hj).2⟩
  have hfe := feasible_subset hf (erase_subset i A)
  have hh := feasible_card_le_routeMax hsub hfe
  have hc : A.card≤(A.erase i).card+1 := by
    by_cases hi : i∈A
    · have h' := card_erase_of_mem hi
      omega
    · simp [erase_eq_of_notMem hi]
  omega
noncomputable def influence (kind : RouteKind X) (point : ι→X) (B : ℝ) (S : Finset ι) (i : ι) : ℕ :=
    routeMax kind point B S-routeMax kind point B (S.erase i)
theorem influence_le_one (kind : RouteKind X) (point : ι→X) (B : ℝ) (hB : 0≤B) (S : Finset ι) (i : ι) :
    influence kind point B S i≤1 := by
  unfold influence
  have hh := routeMax_le_erase_succ kind point B hB S i
  omega
theorem influence_zero_of_not_in_maximizer {kind : RouteKind X} {point : ι→X} {B : ℝ} {S A : Finset ι} {i : ι}
    (hA : A⊆S) (hf : Feasible kind point B A) (hcard : A.card=routeMax kind point B S) (hi : i∉A) :
    influence kind point B S i=0 := by
  have hsub : A⊆S.erase i := fun j hj=>mem_erase.mpr ⟨fun h=>hi (h ▸ hj),hA hj⟩
  have hh := feasible_card_le_routeMax hsub hf
  unfold influence
  omega
theorem sum_influences_le (kind : RouteKind X) (point : ι→X) (B : ℝ) (hB : 0≤B) (S U : Finset ι) :
    ∑ i ∈ U,influence kind point B S i ≤ routeMax kind point B S := by
  obtain ⟨A,hA,hf,hcard⟩ := routeMax_attained kind point B hB S
  classical
  calc
    _ ≤ ∑ i ∈ U,if i∈A then 1 else 0 := by
      apply Finset.sum_le_sum
      intro i hi
      by_cases hia : i∈A
      · simpa [hia] using influence_le_one kind point B hB S i
      · simp [hia,influence_zero_of_not_in_maximizer hA hf hcard hia]
    _ = (U.filter (·∈A)).card := by simp [Finset.filter_mem_eq_inter]
    _ ≤ A.card := card_le_card (fun i hi=>(mem_filter.mp hi).2)
    _ = _ := hcard
theorem finite_route_self_bounding (kind : RouteKind X) (point : ι→X) (B : ℝ) (hB : 0≤B) (S U : Finset ι) :
    (∀ i, routeMax kind point B (S.erase i)≤routeMax kind point B S ∧
      routeMax kind point B S≤routeMax kind point B (S.erase i)+1) ∧
    (∑ i ∈ U,influence kind point B S i)≤routeMax kind point B S := by
  refine ⟨fun i=>⟨routeMax_mono (erase_subset i S),routeMax_le_erase_succ kind point B hB S i⟩,
    sum_influences_le kind point B hB S U⟩
theorem exact_count_budget_iff (kind : RouteKind X) (point : ι→X) (B : ℝ) (hB : 0≤B)
    (S : Finset ι) (m : ℕ) :
    m≤routeMax kind point B S ↔
      ∃ l : List ι, l.Nodup ∧ l.toFinset⊆S ∧ routeLength kind point l≤B ∧ l.length=m := by
  constructor
  · intro hm
    obtain ⟨A,hA,hf,hcard⟩ := routeMax_attained kind point B hB S
    rw [←hcard] at hm
    obtain ⟨C,hC,hCm⟩ := exists_subset_card_eq hm
    obtain ⟨l,hN,hset,hcost⟩ := feasible_subset hf hC
    refine ⟨l,hN,hset.symm ▸ hC.trans hA,hcost,?_⟩
    rw [←List.toFinset_card_of_nodup hN,hset,hCm]
  · rintro ⟨l,hN,hS,hcost,hm⟩
    rw [←hm,←List.toFinset_card_of_nodup hN]
    exact feasible_card_le_routeMax hS ⟨l,hN,rfl,hcost⟩

theorem routeTo_congr (p q : ι→X) (start : X) (terminal : Option X) (l : List ι)
    (h : ∀ i∈l,p i=q i) : routeTo p start terminal l=routeTo q start terminal l := by
  induction l generalizing start with
  | nil => rfl
  | cons i l ih =>
    have heq := h i (by simp)
    have hh := ih (p i) (fun j hj=>h j (by simp [hj]))
    simp only [routeTo]
    rw [←heq,hh]
theorem routeLength_congr (kind : RouteKind X) (p q : ι→X) (l : List ι)
    (h : ∀ i∈l,p i=q i) : routeLength kind p l=routeLength kind q l := by
  cases kind with
  | rooted root => exact routeTo_congr p q root none l h
  | closed =>
    cases l with
    | nil => rfl
    | cons i l =>
      have heq := h i (by simp)
      simp only [routeLength,tourLength]
      rw [←heq]
      exact routeTo_congr p q (p i) (some (p i)) l (fun j hj=>h j (by simp [hj]))
theorem feasible_congr {kind : RouteKind X} {p q : ι→X} {B : ℝ} {A : Finset ι}
    (h : ∀ i∈A,p i=q i) : Feasible kind p B A ↔ Feasible kind q B A := by
  constructor
  · rintro ⟨l,hN,hset,hcost⟩
    have hh := routeLength_congr kind p q l (fun i hi=>h i (hset ▸ List.mem_toFinset.mpr hi))
    exact ⟨l,hN,hset,hh ▸ hcost⟩
  · rintro ⟨l,hN,hset,hcost⟩
    have hh := routeLength_congr kind p q l (fun i hi=>h i (hset ▸ List.mem_toFinset.mpr hi))
    exact ⟨l,hN,hset,hh.symm ▸ hcost⟩
theorem routeMax_congr {kind : RouteKind X} {p q : ι→X} {B : ℝ} {S : Finset ι}
    (h : ∀ i∈S,p i=q i) : routeMax kind p B S=routeMax kind q B S := by
  unfold routeMax
  congr 1
  ext A
  rw [mem_feasibleSets,mem_feasibleSets]
  constructor
  · intro hA
    exact ⟨hA.1,(feasible_congr (fun i hi=>h i (hA.1 hi))).mp hA.2⟩
  · intro hA
    exact ⟨hA.1,(feasible_congr (fun i hi=>h i (hA.1 hi))).mpr hA.2⟩
section Samples
variable [Fintype ι]
def available (sample : ι→Option X) : Finset ι :=
    Finset.univ.filter (fun i=>(sample i).isSome=true)
def deleteCoord (sample : ι→Option X) (i : ι) (j : ι) : Option X :=
    if j=i then none else sample j
def samplePoint (sample : ι→Option X) (fallback : X) (i : ι) : X :=
    (sample i).getD fallback
noncomputable def sampleMax (kind : RouteKind X) (sample : ι→Option X) (fallback : X) (B : ℝ) : ℕ :=
    routeMax kind (samplePoint sample fallback) B (available sample)
theorem available_delete (sample : ι→Option X) (i : ι) :
    available (deleteCoord sample i)=(available sample).erase i := by
  ext j
  by_cases hj : j=i <;> simp [available,deleteCoord,hj]
theorem samplePoint_delete_of_ne (sample : ι→Option X) (fallback : X) (i j : ι) (hj : j≠i) :
    samplePoint (deleteCoord sample i) fallback j=samplePoint sample fallback j := by
  simp [samplePoint,deleteCoord,hj]
theorem sampleMax_delete_eq_erase (kind : RouteKind X) (sample : ι→Option X) (fallback : X) (B : ℝ) (i : ι) :
    sampleMax kind (deleteCoord sample i) fallback B =
      routeMax kind (samplePoint sample fallback) B ((available sample).erase i) := by
  unfold sampleMax
  rw [available_delete]
  apply routeMax_congr
  intro j hj
  exact samplePoint_delete_of_ne sample fallback i j (mem_erase.mp hj).1
theorem deleted_optimum_independent_coordinate (kind : RouteKind X) (sample sample' : ι→Option X)
    (fallback : X) (B : ℝ) (i : ι) (h : ∀ j≠i,sample j=sample' j) :
    sampleMax kind (deleteCoord sample i) fallback B =
      sampleMax kind (deleteCoord sample' i) fallback B := by
  have he : deleteCoord sample i=deleteCoord sample' i := by
    funext j
    by_cases hj : j=i
    · simp [deleteCoord,hj]
    · simp [deleteCoord,hj,h j hj]
  rw [he]
theorem optional_sample_self_bounding (kind : RouteKind X) (sample : ι→Option X) (fallback : X) (B : ℝ)
    (hB : 0≤B) :
    (∀ i, sampleMax kind (deleteCoord sample i) fallback B ≤ sampleMax kind sample fallback B ∧
      sampleMax kind sample fallback B ≤ sampleMax kind (deleteCoord sample i) fallback B+1) ∧
    (∑ i : ι, (sampleMax kind sample fallback B-sampleMax kind (deleteCoord sample i) fallback B))
      ≤ sampleMax kind sample fallback B := by
  have hh := finite_route_self_bounding kind (samplePoint sample fallback) B hB (available sample) Finset.univ
  constructor
  · intro i
    rw [sampleMax_delete_eq_erase]
    exact hh.1 i
  · simp only [sampleMax_delete_eq_erase]
    simpa [influence,sampleMax] using hh.2
theorem sampleMax_fallback_irrelevant (kind : RouteKind X) (sample : ι→Option X) (x y : X) (B : ℝ) :
    sampleMax kind sample x B=sampleMax kind sample y B := by
  unfold sampleMax
  apply routeMax_congr
  intro i hi
  have hs := (mem_filter.mp hi).2
  cases h : sample i with
  | none => simp [h] at hs
  | some p => simp [samplePoint,h]
theorem optional_sample_real_self_bounding (kind : RouteKind X) (sample : ι→Option X) (fallback : X)
    (B : ℝ) (hB : 0≤B) :
    (∀ i,0≤(sampleMax kind sample fallback B:ℝ)-sampleMax kind (deleteCoord sample i) fallback B ∧
      (sampleMax kind sample fallback B:ℝ)-sampleMax kind (deleteCoord sample i) fallback B≤1) ∧
    (∑ i : ι, ((sampleMax kind sample fallback B:ℝ)-sampleMax kind (deleteCoord sample i) fallback B))
      ≤ (sampleMax kind sample fallback B:ℝ) := by
  let Z := sampleMax kind sample fallback B
  let Zi : ι→ℕ := fun i=>sampleMax kind (deleteCoord sample i) fallback B
  have hh := optional_sample_self_bounding kind sample fallback B hB
  have hm (i : ι) : Zi i≤Z := (hh.1 i).1
  have hu (i : ι) : Z≤Zi i+1 := (hh.1 i).2
  change (∀ i,0≤(Z:ℝ)-Zi i ∧ (Z:ℝ)-Zi i≤1) ∧ (∑ i : ι, ((Z:ℝ)-Zi i))≤Z
  constructor
  · intro i
    have h1 : (Zi i:ℝ)≤(Z:ℝ) := by exact_mod_cast hm i
    have h2 : (Z:ℝ)≤(Zi i:ℝ)+1 := by exact_mod_cast hu i
    constructor <;> linarith
  · calc
      _ = ∑ i : ι,((Z-Zi i:ℕ):ℝ) := by
        apply Finset.sum_congr rfl
        intro i _
        exact (Nat.cast_sub (hm i)).symm
      _ = ((∑ i : ι, (Z-Zi i) : ℕ):ℝ) := by norm_cast
      _ ≤ _ := by exact_mod_cast hh.2
end Samples
#print axioms routeLength_filter_le
#print axioms feasible_subset
#print axioms routeMax_attained
#print axioms routeMax_actual_maximizer
#print axioms routeMax_le_erase_succ
#print axioms sum_influences_le
#print axioms exact_count_budget_iff
#print axioms deleted_optimum_independent_coordinate
#print axioms sampleMax_fallback_irrelevant
#print axioms optional_sample_real_self_bounding
#print axioms optional_sample_self_bounding
#print axioms finite_route_self_bounding
end AldousKrikun
