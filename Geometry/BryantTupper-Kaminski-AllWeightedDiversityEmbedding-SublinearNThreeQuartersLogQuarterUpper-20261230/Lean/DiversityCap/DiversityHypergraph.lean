import DiversityCap
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped BigOperators
noncomputable section
open Classical
namespace DiversityHypergraph

universe u v
variable {V:Type u} {E:Type v} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

inductive Reach (edges:E→Finset V) (F:Finset E) : V→V→Prop
  | refl (v) : Reach edges F v v
  | step {u v z} (h:Reach edges F u v) (e:E) (he:e∈F)
      (hv:v∈edges e) (hz:z∈edges e) : Reach edges F u z

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem reach_trans {edges:E→Finset V} {F:Finset E} {u v z:V}
    (h:Reach edges F u v) (g:Reach edges F v z) : Reach edges F u z := by
  induction g with
  | refl => exact h
  | step _ e he hv hz ih => exact .step ih e he hv hz

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem reach_symm {edges:E→Finset V} {F:Finset E} {u v:V}
    (h:Reach edges F u v) : Reach edges F v u := by
  induction h with
  | refl => exact .refl _
  | step _ e he hv hz ih =>
    exact reach_trans (.step (.refl _) e he hz hv) ih

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem reach_mono {edges:E→Finset V} {F G:Finset E} (h:F⊆G) {u v:V}
    (hr:Reach edges F u v) : Reach edges G u v := by
  induction hr with
  | refl => exact .refl _
  | step _ e he hv hz ih => exact .step ih e (h he) hv hz

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem reach_redundant {edges:E→Finset V} {F G:Finset E}
    (h:∀ e∈F,∀ u∈edges e,∀ v∈edges e,Reach edges G u v)
    {u v:V} (hr:Reach edges F u v) : Reach edges G u v := by
  induction hr with
  | refl => exact .refl _
  | step _ e he hu hv ih => exact reach_trans ih (h e he _ hu _ hv)

def componentSetoid (edges:E→Finset V) (F:Finset E) : Setoid V :=
  ⟨Reach edges F,⟨Reach.refl,fun h=>reach_symm h,reach_trans⟩⟩

abbrev Component (edges:E→Finset V) (F:Finset E) := Quotient (componentSetoid edges F)

def comp (edges:E→Finset V) (F:Finset E) (v:V) : Component edges F :=
  Quotient.mk (componentSetoid edges F) v

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem comp_eq_iff {edges:E→Finset V} {F:Finset E} {u v:V} :
    comp edges F u=comp edges F v ↔ Reach edges F u v :=
  ⟨Quotient.exact,fun h=>@Quotient.sound V (componentSetoid edges F) u v h⟩

noncomputable instance (edges:E→Finset V) (F:Finset E) : Fintype (Component edges F) :=
  Fintype.ofSurjective (comp edges F) (fun q=>Quotient.exists_rep q)

def compMap {edges:E→Finset V} {F G:Finset E} (h:F⊆G) :
    Component edges F→Component edges G :=
  @Quotient.map V V (componentSetoid edges F) (componentSetoid edges G) id (fun {_ _} hr=>reach_mono h hr)

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem compMap_surjective {edges:E→Finset V} {F G:Finset E} (h:F⊆G) :
    Function.Surjective (compMap (edges:=edges) h) := by
  intro q
  obtain ⟨v,hv⟩:=Quotient.exists_rep q
  exact ⟨comp edges F v,hv⟩

omit [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem comp_card_le (edges:E→Finset V) (F:Finset E) :
    Fintype.card (Component edges F)≤Fintype.card V :=
  Fintype.card_le_of_surjective (comp edges F) (fun q=>Quotient.exists_rep q)

omit [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem comp_card_strict {edges:E→Finset V} {F G:Finset E} (h:F⊆G) {u v:V}
    (hF:¬Reach edges F u v) (hG:Reach edges G u v) :
    Fintype.card (Component edges G)<Fintype.card (Component edges F) := by
  apply Fintype.card_lt_of_surjective_not_injective (compMap h) (compMap_surjective h)
  intro hi
  apply hF
  exact comp_eq_iff.1 (hi (comp_eq_iff.2 hG))

omit [Fintype E] in
/-- Every selected edge family admits a subfamily with identical full
    reachability and at most n edges, by component-count descent. -/
theorem sparse_spanning (edges:E→Finset V) (F:Finset E) :
    ∃ S:Finset E,S⊆F ∧
      S.card+Fintype.card (Component edges S)≤Fintype.card V ∧
      ∀ u v,Reach edges S u v ↔ Reach edges F u v := by
  induction F using Finset.induction_on with
  | empty =>
    exact ⟨∅,Finset.Subset.refl _,by simpa using comp_card_le edges ∅,fun _ _=>Iff.rfl⟩
  | @insert e F he ih =>
    obtain ⟨S,hS,hbound,hsame⟩:=ih
    by_cases hred:∀ u∈edges e,∀ v∈edges e,Reach edges S u v
    · refine ⟨S,hS.trans (Finset.subset_insert _ _),hbound,?_⟩
      intro u v
      constructor
      · exact reach_mono (hS.trans (Finset.subset_insert _ _))
      · intro hr
        apply reach_redundant _ hr
        intro e' he' x hx y hy
        rcases Finset.mem_insert.mp he' with heq|hm
        · subst e'
          exact hred x hx y hy
        · exact (hsame x y).2 (.step (.refl _) e' hm hx hy)
    · push Not at hred
      obtain ⟨u,hu,v,hv,hnr⟩:=hred
      have hm:S⊆insert e S:=Finset.subset_insert _ _
      have hstrict:=comp_card_strict hm hnr
        (Reach.step (Reach.refl u) e (Finset.mem_insert_self _ _) hu hv)
      refine ⟨insert e S,Finset.insert_subset_insert e hS,?_,?_⟩
      · have hh:=Finset.card_insert_le e S
        omega
      · intro x y
        constructor
        · exact reach_mono (Finset.insert_subset_insert e hS)
        · intro hr
          apply reach_redundant _ hr
          intro e' he' a ha b hb
          rcases Finset.mem_insert.mp he' with heq|hmem
          · subst e'
            exact .step (.refl _) e (Finset.mem_insert_self _ _) ha hb
          · exact reach_mono hm ((hsame a b).2 (.step (.refl _) e' hmem ha hb))

def Cover (edges:E→Finset V) (F:Finset E) (A:Finset V) : Prop :=
  ∀ u∈A,∀ v∈A,Reach edges F u v

def cost (w:E→ℝ) (F:Finset E) : ℝ := ∑ e∈F,w e

def cheap (w:E→ℝ) (t B:ℝ) : Finset E :=
  Finset.univ.filter fun e=>w e≤t/B

def middle (w:E→ℝ) (t B:ℝ) : Finset E :=
  Finset.univ.filter fun e=>t/B<w e ∧ w e≤t

def projectedEdges (edges:E→Finset V) (C:Finset E) (e:E) : Finset (Component edges C) :=
  (edges e).image (comp edges C)

def projectedSet (edges:E→Finset V) (C:Finset E) (A:Finset V) : Finset (Component edges C) :=
  A.image (comp edges C)

omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem lift_projected_reach (edges:E→Finset V) {C S F:Finset E}
    (hS:∀u v,Reach edges C u v→Reach edges S u v)
    {x y:Component edges C} (h:Reach (projectedEdges edges C) F x y) :
    ∀ a b:V,comp edges C a=x→comp edges C b=y→Reach edges (S∪F) a b := by
  induction h with
  | refl =>
    intro a b ha hb
    exact reach_mono Finset.subset_union_left (hS _ _ (comp_eq_iff.1 (ha.trans hb.symm)))
  | @step y z h e he hy hz ih =>
    intro a b ha hb
    obtain ⟨u,hu,heu⟩:=Finset.mem_image.mp hy
    obtain ⟨v,hv,hev⟩:=Finset.mem_image.mp hz
    have hh:=ih a u ha heu
    have hstep:Reach edges (S∪F) a v:=.step hh e (Finset.mem_union_right _ he) hu hv
    exact reach_trans hstep (reach_mono Finset.subset_union_left
      (hS _ _ (comp_eq_iff.1 (hev.trans hb.symm))))

omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem lift_projected_cover (edges:E→Finset V) {C S F:Finset E} {A:Finset V}
    (hS:∀u v,Reach edges C u v→Reach edges S u v)
    (h:Cover (projectedEdges edges C) F (projectedSet edges C A)) :
    Cover edges (S∪F) A := by
  intro u hu v hv
  exact lift_projected_reach edges hS (h _ (Finset.mem_image_of_mem _ hu)
    _ (Finset.mem_image_of_mem _ hv)) u v rfl rfl

omit [Fintype E] in
theorem cost_union_le (w:E→ℝ) (hw:∀e,0≤w e) (S F:Finset E) :
    cost w (S∪F)≤cost w S+cost w F := by
  unfold cost
  have he:=Finset.sum_union_inter (s₁:=S) (s₂:=F) (f:=w)
  have hn:0≤∑e∈S∩F,w e:=Finset.sum_nonneg (fun e _=>hw e)
  linarith

omit [Fintype E] [DecidableEq E] in
theorem cost_bound (w:E→ℝ) (F:Finset E) (t:ℝ) (h:∀e∈F,w e≤t) :
    cost w F≤F.card*t := by
  unfold cost
  calc
    _ ≤ ∑ _e∈F,t:=Finset.sum_le_sum h
    _ = _:=by simp [nsmul_eq_mul]

/-- The actual cheap-component quotient lifting estimate. A middle cover
    with fewer than K edges has a lift of cost at most (K+n/B)t. -/
theorem middle_cover_lift (edges:E→Finset V) (w:E→ℝ) (hw:∀e,0≤w e)
    (t B K:ℝ) (ht:0≤t) (hB:0<B)
    (A:Finset V) (F:Finset E) (hF:F⊆middle w t B) (hk:(F.card:ℝ)<K)
    (hcover:Cover (projectedEdges edges (cheap w t B)) F (projectedSet edges (cheap w t B) A)) :
    ∃ G:Finset E,Cover edges G A ∧ cost w G≤K*t+(Fintype.card V:ℝ)*(t/B) := by
  obtain ⟨S,hsub,hcard,hreach⟩:=sparse_spanning edges (cheap w t B)
  refine ⟨S∪F,lift_projected_cover edges (fun u v h=>(hreach u v).2 h) hcover,?_⟩
  have hs:cost w S≤(S.card:ℝ)*(t/B):=cost_bound _ _ _ (fun e he=>(Finset.mem_filter.1 (hsub he)).2)
  have hf:cost w F≤(F.card:ℝ)*t:=cost_bound _ _ _ (fun e he=>(Finset.mem_filter.1 (hF he)).2.2)
  have hsn:(S.card:ℝ)≤Fintype.card V:=by exact_mod_cast (show S.card≤Fintype.card V by omega)
  have h1:=mul_le_mul_of_nonneg_right hsn (div_nonneg ht hB.le)
  have h2:=mul_le_mul_of_nonneg_right hk.le ht
  linarith [cost_union_le w hw S F]

section Local

def basepoint (edges:E→Finset V) (F:Finset E) (C:Component edges F) : V :=
  Classical.choose (Quotient.exists_rep C)

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem basepoint_comp (edges:E→Finset V) (F:Finset E) (C:Component edges F) :
    comp edges F (basepoint edges F C)=C := Classical.choose_spec (Quotient.exists_rep C)

def collapse (edges:E→Finset V) (F:Finset E) (C:Component edges F) (x:V) : V :=
  if comp edges F x=C then x else basepoint edges F C

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem collapse_in (edges:E→Finset V) (F:Finset E) (C:Component edges F) (x:V) :
    comp edges F (collapse edges F C x)=C := by
  unfold collapse
  split
  · assumption
  · exact basepoint_comp edges F C

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem collapse_fix {edges:E→Finset V} {F:Finset E} {C:Component edges F} {x:V}
    (h:comp edges F x=C) : collapse edges F C x=x := by simp [collapse,h]

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem collapse_idempotent (edges:E→Finset V) (F:Finset E) (C:Component edges F) (x:V) :
    collapse edges F C (collapse edges F C x)=collapse edges F C x :=
  collapse_fix (collapse_in edges F C x)

def localEdges (edges:E→Finset V) (F:Finset E) (C:Component edges F) : Option E→Finset V
  | none => insert (basepoint edges F C) (Finset.univ.filter fun x=>comp edges F x≠C)
  | some e => if e∈F then (edges e).image (collapse edges F C) else {basepoint edges F C}

theorem reach_local_project (edges:E→Finset V) (F:Finset E) (C:Component edges F)
    {u v:V} (h:Reach edges F u v) :
    Reach (localEdges edges F C) Finset.univ (collapse edges F C u) (collapse edges F C v) := by
  induction h with
  | refl => exact .refl _
  | step _ e he hv hz ih =>
    exact .step ih (some e) (Finset.mem_univ _)
      (by simp [localEdges,he,Finset.mem_image_of_mem _ hv])
      (by simp [localEdges,he,Finset.mem_image_of_mem _ hz])

theorem local_connected (edges:E→Finset V) (F:Finset E) (C:Component edges F) :
    ∀ u v,Reach (localEdges edges F C) Finset.univ u v := by
  have hbase:∀ x,Reach (localEdges edges F C) Finset.univ (basepoint edges F C) x:=by
    intro x
    by_cases hx:comp edges F x=C
    · have hh:=reach_local_project edges F C
        (comp_eq_iff.1 ((basepoint_comp edges F C).trans hx.symm))
      rwa [collapse_fix (basepoint_comp edges F C),collapse_fix hx] at hh
    · exact .step (.refl _) none (Finset.mem_univ _)
        (by simp [localEdges]) (by simp [localEdges,hx])
  intro u v
  exact reach_trans (reach_symm (hbase u)) (hbase v)

def discardArtificial (F:Finset E) (G:Finset (Option E)) : Finset E :=
  F.filter fun e=>some e∈G

omit [Fintype E] in
theorem discard_subset (F:Finset E) (G:Finset (Option E)) :
    discardArtificial F G⊆F:=Finset.filter_subset _ _

omit [Fintype E] in
theorem discard_card (F:Finset E) (G:Finset (Option E)) :
    (discardArtificial F G).card≤G.card := by
  apply Finset.card_le_card_of_injOn some
  · intro e he
    exact (Finset.mem_filter.1 he).2
  · intro a _ b _ he
    exact Option.some.inj he

omit [Fintype E] in
theorem local_edge_lift (edges:E→Finset V) (F:Finset E) (C:Component edges F)
    (G:Finset (Option E)) {e:Option E} (he:e∈G) {a b:V}
    (ha:a∈localEdges edges F C e) (hb:b∈localEdges edges F C e) :
    Reach edges (discardArtificial F G) (collapse edges F C a) (collapse edges F C b) := by
  cases e with
  | none =>
    have h (x:V) (hx:x∈localEdges edges F C none) : collapse edges F C x=basepoint edges F C:=by
      simp only [localEdges,Finset.mem_insert,Finset.mem_filter,Finset.mem_univ,true_and] at hx
      rcases hx with hx|hx
      · rw [hx,collapse_fix (basepoint_comp edges F C)]
      · simp [collapse,hx]
    rw [h a ha,h b hb]
    exact .refl _
  | some e =>
    by_cases hf:e∈F
    · simp only [localEdges,if_pos hf] at ha hb
      obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp ha
      obtain ⟨y,hy,rfl⟩:=Finset.mem_image.mp hb
      rw [collapse_idempotent,collapse_idempotent]
      have heq:comp edges F x=comp edges F y:=comp_eq_iff.2 (.step (.refl _) e hf hx hy)
      by_cases hc:comp edges F x=C
      · rw [collapse_fix hc,collapse_fix (heq.symm.trans hc)]
        exact .step (.refl _) e (Finset.mem_filter.2 ⟨hf,he⟩) hx hy
      · have hc':comp edges F y≠C:=fun hy=>hc (heq.trans hy)
        simp only [collapse,if_neg hc,if_neg hc']
        exact .refl _
    · simp [localEdges,hf] at ha hb
      rw [ha,hb]
      exact .refl _

omit [Fintype E] in
theorem local_reach_lift (edges:E→Finset V) (F:Finset E) (C:Component edges F)
    (G:Finset (Option E)) {a b:V}
    (h:Reach (localEdges edges F C) G a b) :
    Reach edges (discardArtificial F G) (collapse edges F C a) (collapse edges F C b) := by
  induction h with
  | refl => exact .refl _
  | step _ e he hv hz ih =>
    exact reach_trans ih (local_edge_lift edges F C G he hv hz)

omit [Fintype E] in
theorem local_cover_lift (edges:E→Finset V) (F:Finset E) (C:Component edges F)
    (G:Finset (Option E)) (A:Finset V) (hA:∀x∈A,comp edges F x=C)
    (h:Cover (localEdges edges F C) G A) : Cover edges (discardArtificial F G) A := by
  intro u hu v hv
  have hh:=local_reach_lift edges F C G (h u hu v hv)
  rwa [collapse_fix (hA u hu),collapse_fix (hA v hv)] at hh

end Local

section Assembly
open DiversityCap

/-- Exact finite unweighted input: all unit edges have cut diversity ≤D,
    and every terminal set has a connected unit-edge cover of size at most
    its cut diversity. This is the noncontracting, distortion-D form of the
    unweighted theorem; no weighted conclusion is assumed. -/
def UnweightedInput (n:ℕ) (D:ℝ) : Prop :=
  ∀ (W:Type u) [Fintype W] [DecidableEq W] (J:Type v) [Fintype J] [DecidableEq J]
    (edges:J→Finset W), Fintype.card W≤n →
    (∀ x y,Reach edges Finset.univ x y) →
    ∃ w:(W→Bool)→ℝ, (∀ c,0≤w c) ∧
      (∀ e,cutSum w id (edges e)≤D) ∧
      (∀ A:Finset W,∃ G:Finset J,Cover edges G A ∧ (G.card:ℝ)≤cutSum w id A)

abbrev LocalIndex (edges:E→Finset V) (F:Finset E) :=
  (Component edges F × (V→Bool)) ⊕ Component edges F

def assembledWeight (edges:E→Finset V) (F:Finset E)
    (ww:Component edges F→(V→Bool)→ℝ) (K:ℝ) : LocalIndex edges F→ℝ
  | Sum.inl z => ww z.1 z.2
  | Sum.inr _ => K

def assembledCut (edges:E→Finset V) (F:Finset E) : LocalIndex edges F→V→Bool
  | Sum.inl z => z.2 ∘ collapse edges F z.1
  | Sum.inr C => fun x=>decide (comp edges F x=C)

theorem crossVal_zero_of_const {T:Type*} {A:Finset T} {c:T→Bool}
    (h:∀u∈A,∀v∈A,c u=c v) : crossVal c A=0 := by
  apply if_neg
  rintro ⟨x,hx,y,hy,hxy⟩
  exact hxy (h x hx y hy)

theorem cutSum_cut_const {T J:Type*} [Fintype J] [DecidableEq J]
    (w:J→ℝ) (c:J→T→Bool) (A:Finset T)
    (h:∀j,∀u∈A,∀v∈A,c j u=c j v) : cutSum w c A=0 := by
  unfold cutSum
  apply Finset.sum_eq_zero
  intro j _
  rw [crossVal_zero_of_const (h j),mul_zero]

theorem crossVal_agree {T:Type*} {A:Finset T} {c d:T→Bool}
    (h:∀x∈A,c x=d x) : crossVal c A=crossVal d A := by
  unfold crossVal
  have he:crosses c A↔crosses d A:=by
    constructor <;> rintro ⟨x,hx,y,hy,hxy⟩ <;> refine ⟨x,hx,y,hy,?_⟩
    · rwa [←h x hx,←h y hy]
    · rwa [h x hx,h y hy]
  simp [he]

omit [Fintype E] [DecidableEq E] in
theorem assembly_same_component (edges:E→Finset V) (F:Finset E)
    (ww:Component edges F→(V→Bool)→ℝ) (K:ℝ) (C:Component edges F) (A:Finset V)
    (hA:∀x∈A,comp edges F x=C) :
    cutSum (assembledWeight edges F ww K) (assembledCut edges F) A=cutSum (ww C) id A := by
  unfold cutSum
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type]
  change (∑ z:Component edges F,∑ c:V→Bool,ww z c*crossVal (c ∘ collapse edges F z) A) +
    (∑ z:Component edges F,K*crossVal (fun x=>decide (comp edges F x=z)) A)=_
  have hzero:(∑ z:Component edges F,K*crossVal (fun x=>decide (comp edges F x=z)) A)=0:=by
    apply Finset.sum_eq_zero
    intro z _
    rw [crossVal_zero_of_const (fun x hx y hy=>by rw [hA x hx,hA y hy]),mul_zero]
  rw [hzero,add_zero,Finset.sum_eq_single C]
  · apply Finset.sum_congr rfl
    intro c _
    rw [crossVal_agree (d:=c) (fun x hx=>by simp [collapse_fix (hA x hx)])]
    rfl
  · intro z _ hne
    apply Finset.sum_eq_zero
    intro c _
    rw [crossVal_zero_of_const (fun x hx y hy=>by
      simp [collapse,hA x hx,hA y hy,hne.symm]),mul_zero]
  · simp

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem assembly_nonneg (edges:E→Finset V) (F:Finset E)
    (ww:Component edges F→(V→Bool)→ℝ) (hw:∀ C c,0≤ww C c) (K:ℝ) (hK:0≤K)
    (z:LocalIndex edges F) : 0≤assembledWeight edges F ww K z := by
  cases z with
  | inl i => exact hw i.1 i.2
  | inr _ => exact hK

omit [Fintype E] [DecidableEq E] in
theorem assembly_cross_component (edges:E→Finset V) (F:Finset E)
    (ww:Component edges F→(V→Bool)→ℝ) (hw:∀ C c,0≤ww C c) (K:ℝ) (hK:0≤K)
    (A:Finset V) (x y:V) (hx:x∈A) (hy:y∈A) (hxy:comp edges F x≠comp edges F y) :
    K≤cutSum (assembledWeight edges F ww K) (assembledCut edges F) A := by
  unfold cutSum
  let z:LocalIndex edges F:=Sum.inr (comp edges F x)
  have hc:crosses (assembledCut edges F z) A:=by
    refine ⟨x,hx,y,hy,?_⟩
    simp [assembledCut,z,hxy.symm]
  have he:assembledWeight edges F ww K z*crossVal (assembledCut edges F z) A=K:=by
    rw [crossVal,if_pos hc]
    simp [assembledWeight,z]
  calc
    K = _ := he.symm
    _ ≤ _ := Finset.single_le_sum (f:=fun i:LocalIndex edges F=>assembledWeight edges F ww K i*crossVal (assembledCut edges F i) A) (fun i _=>mul_nonneg (assembly_nonneg edges F ww hw K hK i) (by unfold crossVal; split <;> norm_num)) (Finset.mem_univ z)

omit [Fintype E] [DecidableEq E] in
theorem all_same_or_cross (edges:E→Finset V) (F:Finset E) (A:Finset V) :
    A=∅ ∨ (∃ C:Component edges F,∀x∈A,comp edges F x=C) ∨
      ∃x∈A,∃y∈A,comp edges F x≠comp edges F y := by
  by_cases h:A=∅
  · exact Or.inl h
  · obtain ⟨x,hx⟩:=Finset.nonempty_iff_ne_empty.2 h
    by_cases hh:∀y∈A,comp edges F y=comp edges F x
    · exact Or.inr (Or.inl ⟨_,hh⟩)
    · push Not at hh
      obtain ⟨y,hy,hne⟩:=hh
      exact Or.inr (Or.inr ⟨x,hx,y,hy,hne.symm⟩)

theorem cutSum_empty_generic {J T:Type*} [Fintype J] [DecidableEq J]
    (w:J→ℝ) (c:J→T→Bool) : cutSum w c ∅=0 :=
  cutSum_cut_const _ _ _ (by simp)

def aggregate {T J:Type*} [Fintype T] [DecidableEq T] [Fintype J] [DecidableEq J]
    (w:J→ℝ) (c:J→T→Bool) (d:T→Bool) : ℝ :=
  ∑ j,if c j=d then w j else 0

theorem aggregate_nonneg {T J:Type*} [Fintype T] [DecidableEq T] [Fintype J] [DecidableEq J]
    (w:J→ℝ) (c:J→T→Bool) (h:∀j,0≤w j) (d:T→Bool) :
    0≤aggregate w c d := by
  apply Finset.sum_nonneg
  intro j _
  split
  · exact h j
  · norm_num

theorem aggregate_eq {T J:Type*} [Fintype T] [DecidableEq T] [Fintype J] [DecidableEq J]
    (w:J→ℝ) (c:J→T→Bool) (A:Finset T) :
    cutSum (aggregate w c) id A=cutSum w c A := by
  unfold cutSum aggregate
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  simp_rw [ite_mul,zero_mul]
  simp

omit [Fintype E] in
theorem localEdges_inside (edges:E→Finset V) (F:Finset E) (C:Component edges F)
    (e:E) (he:e∈F) (hA:∀x∈edges e,comp edges F x=C) :
    localEdges edges F C (some e)=edges e := by
  simp only [localEdges,if_pos he]
  ext x
  constructor
  · intro hx
    obtain ⟨y,hy,rfl⟩:=Finset.mem_image.mp hx
    rwa [collapse_fix (hA y hy)]
  · intro hx
    exact Finset.mem_image.2 ⟨x,hx,collapse_fix (hA x hx)⟩

/-- From the unweighted theorem on connected hypergraphs, an arbitrary
    disconnected unit-edge family gets a cap-controlled cut mixture. The
    small-output implication produces an actual selected-edge cover. -/
theorem disconnected_capped (N:ℕ) (D K:ℝ) (hD:0≤D) (hK:0<K)
    (hU:UnweightedInput.{u,v} N D)
    (edges:E→Finset V) (F:Finset E) (hn:Fintype.card V≤N) :
    ∃ w:(V→Bool)→ℝ, (∀ c,0≤w c) ∧
      (∀ A,cutSum w id A≤(2/(1-Real.exp (-1)))*K) ∧
      (∀ e∈F,cutSum w id (edges e)≤(2/(1-Real.exp (-1)))*D) ∧
      (∀ A,cutSum w id A<K→∃ G:Finset E,G⊆F ∧ Cover edges G A ∧ (G.card:ℝ)<K) := by
  have hlocal (C:Component edges F) : ∃ w:(V→Bool)→ℝ, (∀ c,0≤w c) ∧
      (∀ e,cutSum w id (localEdges edges F C e)≤D) ∧
      (∀ A:Finset V,∃ G:Finset (Option E),Cover (localEdges edges F C) G A ∧
        (G.card:ℝ)≤cutSum w id A) :=
    hU V (Option E) (localEdges edges F C) hn (local_connected edges F C)
  choose ww hww hedge hcover using hlocal
  let W:=assembledWeight edges F ww K
  let c:=assembledCut edges F
  have hw:∀ z,0≤W z:=assembly_nonneg edges F ww hww K hK.le
  obtain ⟨hcapW,hcap⟩:=finite_cut_cap W hw K hK c
  let w:=aggregate (capWeight W K) (capCut c)
  have he (A:Finset V):cutSum w id A=cutSum (capWeight W K) (capCut c) A:=aggregate_eq _ _ _
  have hd:0≤2/(1-Real.exp (-1)):=by
    have hh:=Real.exp_lt_one_iff.mpr (show (-1:ℝ)<0 by norm_num)
    exact div_nonneg (by norm_num) (sub_nonneg.mpr hh.le)
  refine ⟨w,aggregate_nonneg _ _ hcapW,?_,?_,?_⟩
  · intro A
    rw [he]
    exact (hcap A).2.trans (mul_le_mul_of_nonneg_left (min_le_left _ _) hd)
  · intro e hmem
    rw [he]
    apply (hcap (edges e)).2.trans
    apply mul_le_mul_of_nonneg_left _ hd
    apply (min_le_right _ _).trans
    by_cases hempty:edges e=∅
    · rw [hempty,cutSum_empty_generic]
      exact hD
    · obtain ⟨x,hx⟩:=Finset.nonempty_iff_ne_empty.2 hempty
      let C:=comp edges F x
      have hA:∀y∈edges e,comp edges F y=C:=fun y hy=>comp_eq_iff.2 (.step (.refl _) e hmem hy hx)
      change cutSum (assembledWeight edges F ww K) (assembledCut edges F) (edges e)≤D
      rw [assembly_same_component edges F ww K C _ hA,
        ←localEdges_inside edges F C e hmem hA]
      exact hedge C (some e)
  · intro A ha
    rw [he] at ha
    have hsmall:cutSum W c A<K := by
      by_contra hh
      push Not at hh
      have hlow:K≤cutSum (capWeight W K) (capCut c) A:=by
        simpa only [min_eq_left hh] using (hcap A).1
      linarith
    rcases all_same_or_cross edges F A with hA|hA|hA
    · subst A
      refine ⟨∅,Finset.empty_subset _,?_,?_⟩
      · intro x hx
        simp at hx
      · simpa using hK
    · obtain ⟨C,hC⟩:=hA
      change cutSum (assembledWeight edges F ww K) (assembledCut edges F) A<K at hsmall
      rw [assembly_same_component edges F ww K C A hC] at hsmall
      obtain ⟨G,hG,hcard⟩:=hcover C A
      refine ⟨discardArtificial F G,discard_subset _ _,local_cover_lift edges F C G A hC hG,?_⟩
      have hh:((discardArtificial F G).card:ℝ)≤G.card:=by exact_mod_cast discard_card F G
      exact hh.trans_lt (hcard.trans_lt hsmall)
    · obtain ⟨x,hx,y,hy,hxy⟩:=hA
      have hlow:=assembly_cross_component edges F ww hww K hK.le A x y hx hy hxy
      exact False.elim (not_lt_of_ge hlow hsmall)

theorem cross_pullback {T U:Type*} [DecidableEq U] (f:T→U) (c:U→Bool) (A:Finset T) :
    crosses (c∘f) A↔crosses c (A.image f) := by
  constructor
  · rintro ⟨x,hx,y,hy,hxy⟩
    exact ⟨f x,Finset.mem_image_of_mem _ hx,f y,Finset.mem_image_of_mem _ hy,hxy⟩
  · rintro ⟨x,hx,y,hy,hxy⟩
    obtain ⟨u,hu,rfl⟩:=Finset.mem_image.mp hx
    obtain ⟨v,hv,rfl⟩:=Finset.mem_image.mp hy
    exact ⟨u,hu,v,hv,hxy⟩

theorem cutSum_pullback {T U J:Type*} [DecidableEq U] [Fintype J] [DecidableEq J]
    (f:T→U) (w:J→ℝ) (c:J→U→Bool) (A:Finset T) :
    cutSum w (fun j=>c j∘f) A=cutSum w c (A.image f) := by
  unfold cutSum
  apply Finset.sum_congr rfl
  intro j _
  unfold crossVal
  simp [cross_pullback]

def capFactor : ℝ := 2/(1-Real.exp (-1))

theorem capFactor_nonneg : 0≤capFactor := by
  unfold capFactor
  have hh:=Real.exp_lt_one_iff.mpr (show (-1:ℝ)<0 by norm_num)
  exact div_nonneg (by norm_num) (sub_nonneg.mpr hh.le)

/-- A single weighted scale: exact cheap contraction, middle unweighted
    control and cap. Small output lifts to a real weighted cover. -/
theorem weighted_scale (N:ℕ) (D K B t:ℝ) (hD:0≤D) (hK:0<K) (hB:0<B) (ht:0≤t)
    (hU:UnweightedInput.{u,v} N D) (edges:E→Finset V) (w:E→ℝ) (hw:∀e,0≤w e)
    (hn:Fintype.card V≤N) :
    ∃ W:(V→Bool)→ℝ, (∀ c,0≤W c) ∧
      (∀ A,cutSum W id A≤capFactor*K) ∧
      (∀ e,w e≤t/B→cutSum W id (edges e)=0) ∧
      (∀ e,t/B<w e→w e≤t→cutSum W id (edges e)≤capFactor*D) ∧
      (∀ A,cutSum W id A<K→∃ G:Finset E,Cover edges G A ∧
        cost w G≤K*t+(Fintype.card V:ℝ)*(t/B)) := by
  let C:=cheap w t B
  let F:=middle w t B
  have hc:Fintype.card (Component edges C)≤N:=(comp_card_le edges C).trans hn
  obtain ⟨Q,hQ,hcap,hmid,hsmall⟩:=disconnected_capped N D K hD hK hU
    (projectedEdges edges C) F hc
  let W:=aggregate Q (fun c:(Component edges C)→Bool=>c∘comp edges C)
  have he (A:Finset V):cutSum W id A=cutSum Q id (projectedSet edges C A):=by
    rw [show cutSum W id A=cutSum Q (fun c=>c∘comp edges C) A from aggregate_eq _ _ _]
    exact cutSum_pullback (comp edges C) Q id A
  refine ⟨W,aggregate_nonneg _ _ hQ,?_,?_,?_,?_⟩
  · intro A
    rw [he]
    exact hcap _
  · intro e hwc
    rw [he]
    apply cutSum_cut_const
    intro c a ha b hb
    obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp ha
    obtain ⟨y,hy,rfl⟩:=Finset.mem_image.mp hb
    have hh:comp edges C x=comp edges C y:=comp_eq_iff.2 (.step (.refl _) e (Finset.mem_filter.2 ⟨Finset.mem_univ _,hwc⟩) hx hy)
    rw [hh]
  · intro e he1 he2
    rw [he]
    exact hmid e (Finset.mem_filter.2 ⟨Finset.mem_univ _,he1,he2⟩)
  · intro A ha
    rw [he] at ha
    obtain ⟨G,hG,hcover,hcard⟩:=hsmall _ ha
    exact middle_cover_lift edges w hw t B K ht hB A G hG hcard hcover

end Assembly

section Dyadic
open DiversityCap

def dyadic (j:ℤ) : ℝ := (2:ℝ)^j

theorem dyadic_pos (j:ℤ) : 0<dyadic j:=zpow_pos (by norm_num) _

theorem dyadic_prev (j:ℤ) : 2*dyadic (j-1)=dyadic j := by
  unfold dyadic
  have hh:=zpow_add_one₀ (by norm_num : (2:ℝ)≠0) (j-1)
  rw [show j-1+1=j by omega] at hh
  linarith

theorem dyadic_sum_bound (J:Finset ℤ) (a:ℝ) (ha:0≤a) (h:∀j∈J,dyadic j≤a) :
    (∑ j∈J,dyadic j)≤2*a := by
  induction J using Finset.induction_on_max generalizing a with
  | empty => simp; linarith
  | insert j S hmax ih =>
    have hj:dyadic j≤a:=h j (Finset.mem_insert_self _ _)
    have hprev:∀i∈S,dyadic i≤dyadic (j-1):=fun i hi=>
      zpow_le_zpow_right₀ (by norm_num : (1:ℝ)≤2) (by have :=hmax i hi;omega)
    have hsum:=ih (dyadic (j-1)) (dyadic_pos _).le hprev
    rw [dyadic_prev] at hsum
    have hn:j∉S:=fun hh=>lt_irrefl _ (hmax j hh)
    rw [Finset.sum_insert hn]
    linarith

theorem dyadic_threshold_sum (J:Finset ℤ) (a:ℝ) (ha:0≤a) :
    (∑ j∈J.filter (fun j=>dyadic j≤a),dyadic j)≤2*a :=
  dyadic_sum_bound _ a ha (fun _ hj=>(Finset.mem_filter.1 hj).2)

theorem dyadic_select (d K:ℝ) (hd:0<d) (hK:0<K) :
    ∃ j:ℤ,d/(8*K)≤dyadic j ∧ dyadic j≤d/(4*K) := by
  have hh:0<d/(4*K):=by positivity
  obtain ⟨j,hlo,hhi⟩:=exists_mem_Ico_zpow hh (by norm_num:(1:ℝ)<2)
  refine ⟨j,?_,hlo⟩
  have he:dyadic (j+1)=2*dyadic j:=by unfold dyadic; rw [zpow_add_one₀ (by norm_num : (2:ℝ)≠0)]; ring
  change d/(4*K)<dyadic (j+1) at hhi
  rw [he] at hhi
  have hh':d/(4*K)=2*(d/(8*K)):=by field_simp; ring
  rw [hh'] at hhi
  linarith

def coverOptions (edges:E→Finset V) (A:Finset V) : Finset (Finset E) :=
  Finset.univ.filter fun G=>Cover edges G A

omit [Fintype V] [DecidableEq V] [DecidableEq E] in
theorem min_cover_exists (edges:E→Finset V) (w:E→ℝ)
    (hconn:∀ x y,Reach edges Finset.univ x y) (A:Finset V) :
    ∃ G:Finset E,Cover edges G A ∧ ∀ H:Finset E,Cover edges H A→cost w G≤cost w H := by
  have hne:(coverOptions edges A).Nonempty:=⟨Finset.univ,by simp [coverOptions,Cover,hconn]⟩
  obtain ⟨G,hG,hmin⟩:=Finset.exists_min_image (coverOptions edges A) (cost w) hne
  exact ⟨G,(Finset.mem_filter.1 hG).2,fun H hH=>hmin H (Finset.mem_filter.2 ⟨Finset.mem_univ _,hH⟩)⟩

omit [Fintype E] [DecidableEq E] in
theorem cost_nonneg (w:E→ℝ) (hw:∀e,0≤w e) (F:Finset E) : 0≤cost w F :=
  Finset.sum_nonneg (fun e _=>hw e)

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem crossing_reach (edges:E→Finset V) (F:Finset E) (c:V→Bool) {u v:V}
    (h:Reach edges F u v) (hne:c u≠c v) :
    ∃e∈F,crosses c (edges e) := by
  induction h with
  | refl => exact False.elim (hne rfl)
  | @step y z h e he hy hz ih =>
    by_cases h':c y=c z
    · exact ih (fun hh=>hne (hh.trans h'))
    · exact ⟨e,he,y,hy,z,hz,h'⟩

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem crossVal_cover_le (edges:E→Finset V) (F:Finset E) (c:V→Bool) (A:Finset V)
    (h:Cover edges F A) : crossVal c A≤∑ e∈F,crossVal c (edges e) := by
  unfold crossVal
  split
  · rename_i hc
    obtain ⟨x,hx,y,hy,hxy⟩:=hc
    obtain ⟨e,he,hec⟩:=crossing_reach edges F c (h _ hx _ hy) hxy
    have hh:=Finset.single_le_sum (f:=fun e=>if crosses c (edges e) then (1:ℝ) else 0)
      (fun i _=>by dsimp; split <;> norm_num) he
    simpa [hec] using hh
  · apply Finset.sum_nonneg
    intro e _
    split <;> norm_num

omit [Fintype E] [DecidableEq E] in
theorem cutSum_cover_le (edges:E→Finset V) (F:Finset E) (W:(V→Bool)→ℝ)
    (hW:∀c,0≤W c) (A:Finset V) (h:Cover edges F A) :
    cutSum W id A≤∑ e∈F,cutSum W id (edges e) := by
  unfold cutSum
  rw [Finset.sum_comm]
  apply Finset.sum_le_sum
  intro c _
  rw [←Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left (crossVal_cover_le edges F (id c) A h) (hW c)

def combinedWeight (J:Finset ℤ) (W:ℤ→(V→Bool)→ℝ) (c:V→Bool) : ℝ :=
  8*∑j∈J,dyadic j*W j c

omit [Fintype V] [DecidableEq V] in
theorem combined_nonneg (J:Finset ℤ) (W:ℤ→(V→Bool)→ℝ) (hW:∀j c,0≤W j c)
    (c:V→Bool) : 0≤combinedWeight J W c := by
  unfold combinedWeight
  exact mul_nonneg (by norm_num) (Finset.sum_nonneg (fun j _=>mul_nonneg (dyadic_pos j).le (hW j c)))

theorem combined_cutSum (J:Finset ℤ) (W:ℤ→(V→Bool)→ℝ) (A:Finset V) :
    cutSum (combinedWeight J W) id A=8*∑ j∈J,dyadic j*cutSum (W j) id A := by
  unfold combinedWeight cutSum
  simp_rw [mul_assoc,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro c _
  ring

theorem combined_edge_bound (J:Finset ℤ) (W:ℤ→(V→Bool)→ℝ)
    (K D B w:ℝ) (hK:0<K) (hD:0≤D) (hB:0<B) (hw:0≤w) (A:Finset V)
    (hW0:∀j, w≤dyadic j/B→cutSum (W j) id A=0)
    (hW1:∀j, dyadic j/B<w→w≤dyadic j→cutSum (W j) id A≤capFactor*D)
    (hW2:∀j,cutSum (W j) id A≤capFactor*K) :
    cutSum (combinedWeight J W) id A≤16*capFactor*(K+B*D)*w := by
  rw [combined_cutSum]
  have hpoint (j:ℤ) :
      dyadic j*cutSum (W j) id A ≤
        (if dyadic j≤w then (capFactor*K)*dyadic j else 0)+
        (if dyadic j≤B*w then (capFactor*D)*dyadic j else 0) := by
    have hpos:0≤dyadic j:=(dyadic_pos j).le
    have h0:0≤capFactor*K*dyadic j:=mul_nonneg (mul_nonneg capFactor_nonneg hK.le) hpos
    have h1:0≤capFactor*D*dyadic j:=mul_nonneg (mul_nonneg capFactor_nonneg hD) hpos
    by_cases hcheap:w≤dyadic j/B
    · rw [hW0 j hcheap,mul_zero]
      split <;> split <;> linarith
    · have hn:dyadic j/B<w:=lt_of_not_ge hcheap
      have hb:dyadic j≤B*w:=by
        have hh:dyadic j < w*B:=(div_lt_iff₀ hB).1 hn
        nlinarith
      rw [if_pos hb]
      by_cases hh:w≤dyadic j
      · have hm:=mul_le_mul_of_nonneg_left (hW1 j hn hh) hpos
        split <;> nlinarith
      · rw [if_pos (le_of_not_ge hh)]
        have hm:=mul_le_mul_of_nonneg_left (hW2 j) hpos
        nlinarith
  have hsum:=Finset.sum_le_sum (s:=J) (fun j _=>hpoint j)
  rw [Finset.sum_add_distrib,←Finset.sum_filter,←Finset.sum_filter,←Finset.mul_sum,←Finset.mul_sum] at hsum
  have hlow:=mul_le_mul_of_nonneg_left (dyadic_threshold_sum J w hw) (mul_nonneg capFactor_nonneg hK.le)
  have hmid:=mul_le_mul_of_nonneg_left (dyadic_threshold_sum J (B*w) (mul_nonneg hB.le hw)) (mul_nonneg capFactor_nonneg hD)
  nlinarith only [hsum,hlow,hmid]

/-- Complete finite weighted-to-unweighted transfer with actual hyperedges
    and finite cut weights; the only input is the connected unweighted
    theorem. The finite dyadic grid selects one scale per terminal set. -/
theorem weighted_transfer_param (K B D:ℝ) (hK:0<K) (hB:0<B) (hD:0≤D)
    (hKB:K*B=(Fintype.card V:ℝ)) (hU:UnweightedInput.{u,v} (Fintype.card V) D)
    (edges:E→Finset V) (w:E→ℝ) (hw:∀e,0≤w e)
    (hconn:∀x y,Reach edges Finset.univ x y) :
    ∃ W:(V→Bool)→ℝ,(∀c,0≤W c) ∧
      (∀ A:Finset V,∃ F:Finset E,Cover edges F A ∧ cost w F≤cutSum W id A) ∧
      (∀ A:Finset V,∀ F:Finset E,Cover edges F A→cutSum W id A≤
        16*capFactor*(K+B*D)*cost w F) := by
  choose opt hopt hmin using (fun A:Finset V=>min_cover_exists edges w hconn A)
  have hsel (A:Finset V) : ∃j:ℤ,0<cost w (opt A)→
      cost w (opt A)/(8*K)≤dyadic j ∧ dyadic j≤cost w (opt A)/(4*K):=by
    by_cases hd:0<cost w (opt A)
    · obtain ⟨j,hlo,hhi⟩:=dyadic_select _ _ hd hK
      exact ⟨j,fun _=>⟨hlo,hhi⟩⟩
    · exact ⟨0,fun h=>False.elim (hd h)⟩
  choose pick hpick using hsel
  let J:Finset ℤ:=(Finset.univ:Finset (Finset V)).image pick
  have hscale (j:ℤ):=weighted_scale (Fintype.card V) D K B (dyadic j) hD hK hB
    (dyadic_pos j).le hU edges w hw (Nat.le_refl _)
  choose Ws hWs hcap hcheap hmiddle hsmall using hscale
  let W:=combinedWeight J Ws
  have hW:=combined_nonneg J Ws hWs
  refine ⟨W,hW,?_,?_⟩
  · intro A
    refine ⟨opt A,hopt A,?_⟩
    by_cases hd:0<cost w (opt A)
    · let j:=pick A
      have hj:j∈J:=Finset.mem_image_of_mem _ (Finset.mem_univ A)
      obtain ⟨hlo,hhi⟩:=hpick A hd
      have hbig:K≤cutSum (Ws j) id A:=by
        by_contra hh
        push Not at hh
        obtain ⟨G,hG,hcost⟩:=hsmall j A hh
        have he:(Fintype.card V:ℝ)*(dyadic j/B)=K*dyadic j:=by
          rw [←hKB]
          field_simp
        rw [he] at hcost
        have hhi':4*K*dyadic j≤cost w (opt A):=by
          have :=(le_div_iff₀ (by positivity:0<4*K)).1 hhi
          linarith
        linarith [hmin A G hG]
      change cost w (opt A)≤cutSum (combinedWeight J Ws) id A
      rw [combined_cutSum]
      have hsum:=Finset.single_le_sum (f:=fun j=>dyadic j*cutSum (Ws j) id A)
        (fun i _=>mul_nonneg (dyadic_pos i).le (cutSum_nonneg _ (hWs i) _ _)) hj
      have hlo':cost w (opt A)≤8*K*dyadic j:=by
        have :=(div_le_iff₀ (by positivity:0<8*K)).1 hlo
        linarith
      have hb:=mul_le_mul_of_nonneg_left hbig (dyadic_pos j).le
      nlinarith only [hlo',hb,hsum]
    · have hz:=cost_nonneg w hw (opt A)
      have hle:=cutSum_nonneg W hW id A
      linarith
  · intro A F hF
    have h1:=cutSum_cover_le edges F W hW A hF
    have h2:(∑ e∈F,cutSum W id (edges e))≤∑ e∈F,16*capFactor*(K+B*D)*w e:=by
      apply Finset.sum_le_sum
      intro e _
      exact combined_edge_bound J Ws K D B (w e) hK hD hB (hw e) (edges e)
        (fun j=>hcheap j e) (fun j=>hmiddle j e) (fun j=>hcap j (edges e))
    unfold cost
    rw [Finset.mul_sum]
    exact h1.trans h2

/-- Exact optimized weighted transfer: noncontracting cut diversity with
    distortion at most 32 c sqrt(n D), c=2/(1-exp(-1)). The minimum-cover
    characterization is expressed by one achieving cover and every-cover
    upper inequality. The unweighted theorem is the sole embedding premise. -/
theorem weighted_transfer (D:ℝ) (hD:0<D) (hn:0<Fintype.card V)
    (hU:UnweightedInput.{u,v} (Fintype.card V) D)
    (edges:E→Finset V) (w:E→ℝ) (hw:∀e,0≤w e)
    (hconn:∀x y,Reach edges Finset.univ x y) :
    ∃ W:(V→Bool)→ℝ,(∀c,0≤W c) ∧
      (∀ A:Finset V,∃ F:Finset E,Cover edges F A ∧ cost w F≤cutSum W id A) ∧
      (∀ A:Finset V,∀ F:Finset E,Cover edges F A→cutSum W id A≤
        32*capFactor*Real.sqrt ((Fintype.card V:ℝ)*D)*cost w F) := by
  let n:ℝ:=Fintype.card V
  let K:=Real.sqrt (n*D)
  let B:=n/K
  have hn':0<n:=by dsimp [n]; exact_mod_cast hn
  have hK:0<K:=Real.sqrt_pos.2 (mul_pos hn' hD)
  have hB:0<B:=div_pos hn' hK
  have hKB:K*B=n:=by dsimp [B]; field_simp
  have hs:K^2=n*D:=Real.sq_sqrt (mul_nonneg hn'.le hD.le)
  have he:B*D=K:=by
    dsimp [B]
    rw [div_mul_eq_mul_div,(div_eq_iff hK.ne')]
    nlinarith only [hs]
  obtain ⟨W,hW,hlo,hhi⟩:=weighted_transfer_param K B D hK hB hD.le hKB hU edges w hw hconn
  refine ⟨W,hW,hlo,?_⟩
  intro A F hF
  have hh:=hhi A F hF
  rw [he] at hh
  change cutSum W id A≤32*capFactor*K*cost w F
  convert hh using 1; ring

end Dyadic

end DiversityHypergraph

#print axioms DiversityHypergraph.reach_trans
#print axioms DiversityHypergraph.reach_symm
#print axioms DiversityHypergraph.reach_mono
#print axioms DiversityHypergraph.reach_redundant
#print axioms DiversityHypergraph.comp_eq_iff
#print axioms DiversityHypergraph.compMap_surjective
#print axioms DiversityHypergraph.comp_card_le
#print axioms DiversityHypergraph.comp_card_strict
#print axioms DiversityHypergraph.sparse_spanning
#print axioms DiversityHypergraph.lift_projected_reach
#print axioms DiversityHypergraph.lift_projected_cover
#print axioms DiversityHypergraph.cost_union_le
#print axioms DiversityHypergraph.cost_bound
#print axioms DiversityHypergraph.middle_cover_lift
#print axioms DiversityHypergraph.basepoint_comp
#print axioms DiversityHypergraph.collapse_in
#print axioms DiversityHypergraph.collapse_fix
#print axioms DiversityHypergraph.collapse_idempotent
#print axioms DiversityHypergraph.reach_local_project
#print axioms DiversityHypergraph.local_connected
#print axioms DiversityHypergraph.discard_subset
#print axioms DiversityHypergraph.discard_card
#print axioms DiversityHypergraph.local_edge_lift
#print axioms DiversityHypergraph.local_reach_lift
#print axioms DiversityHypergraph.local_cover_lift
#print axioms DiversityHypergraph.crossVal_zero_of_const
#print axioms DiversityHypergraph.cutSum_cut_const
#print axioms DiversityHypergraph.crossVal_agree
#print axioms DiversityHypergraph.assembly_same_component
#print axioms DiversityHypergraph.assembly_nonneg
#print axioms DiversityHypergraph.assembly_cross_component
#print axioms DiversityHypergraph.all_same_or_cross
#print axioms DiversityHypergraph.cutSum_empty_generic
#print axioms DiversityHypergraph.aggregate_nonneg
#print axioms DiversityHypergraph.aggregate_eq
#print axioms DiversityHypergraph.localEdges_inside
#print axioms DiversityHypergraph.disconnected_capped
#print axioms DiversityHypergraph.cross_pullback
#print axioms DiversityHypergraph.cutSum_pullback
#print axioms DiversityHypergraph.capFactor_nonneg
#print axioms DiversityHypergraph.weighted_scale
#print axioms DiversityHypergraph.dyadic_pos
#print axioms DiversityHypergraph.dyadic_prev
#print axioms DiversityHypergraph.dyadic_sum_bound
#print axioms DiversityHypergraph.dyadic_threshold_sum
#print axioms DiversityHypergraph.dyadic_select
#print axioms DiversityHypergraph.min_cover_exists
#print axioms DiversityHypergraph.cost_nonneg
#print axioms DiversityHypergraph.crossing_reach
#print axioms DiversityHypergraph.crossVal_cover_le
#print axioms DiversityHypergraph.cutSum_cover_le
#print axioms DiversityHypergraph.combined_nonneg
#print axioms DiversityHypergraph.combined_cutSum
#print axioms DiversityHypergraph.combined_edge_bound
#print axioms DiversityHypergraph.weighted_transfer_param
#print axioms DiversityHypergraph.weighted_transfer
