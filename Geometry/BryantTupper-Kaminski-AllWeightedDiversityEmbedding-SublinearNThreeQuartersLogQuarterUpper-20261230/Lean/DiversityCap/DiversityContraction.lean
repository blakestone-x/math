import DiversityHypergraph
open scoped BigOperators
noncomputable section
open Classical
namespace DiversityHypergraph
universe u v
variable {V:Type u} {E:Type v} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

section PairDistance

/-- Pair distance is the exact minimum cost of a selected edge family
    joining the two vertices. For a graph this is its path metric. -/
structure PairDistance (edges:E→Finset V) (w:E→ℝ) (d:V→V→ℝ) : Prop where
  exact_path : ∀x y,∃F:Finset E,Reach edges F x y ∧ cost w F≤d x y
  lower_path : ∀F:Finset E,∀x y,Reach edges F x y→d x y≤cost w F
  nonneg : ∀x y,0≤d x y
  symm : ∀x y,d x y=d y x
  triangle : ∀x y z,d x z≤d x y+d y z

omit [Fintype V] in
theorem pairDistance_exists (edges:E→Finset V) (w:E→ℝ) (hw:∀e,0≤w e)
    (hconn:∀x y,Reach edges Finset.univ x y) :
    ∃d:V→V→ℝ,PairDistance edges w d := by
  choose opt hopt hmin using (fun x y:V=>min_cover_exists edges w hconn ({x,y}:Finset V))
  let d:=fun x y=>cost w (opt x y)
  have hr (x y:V):Reach edges (opt x y) x y:=hopt x y x (by simp) y (by simp)
  have hlow (F:Finset E) (x y:V) (h:Reach edges F x y):d x y≤cost w F:=by
    apply hmin x y F
    intro a ha b hb
    simp only [Finset.mem_insert,Finset.mem_singleton] at ha hb
    rcases ha with rfl|rfl <;> rcases hb with rfl|rfl
    · exact .refl _
    · exact h
    · exact reach_symm h
    · exact .refl _
  refine ⟨d,⟨fun x y=>⟨opt x y,hr x y,le_rfl⟩,hlow,fun x y=>cost_nonneg w hw _,?_,?_⟩⟩
  · intro x y
    exact le_antisymm (hlow _ _ _ (reach_symm (hr y x))) (hlow _ _ _ (reach_symm (hr x y)))
  · intro x y z
    have hh:=reach_trans (reach_mono Finset.subset_union_left (hr x y))
      (reach_mono Finset.subset_union_right (hr y z))
    exact (hlow _ _ _ hh).trans (cost_union_le w hw _ _)

def distRange (d:V→V→ℝ) (y:V) (A:Finset V) : ℝ :=
  if h:A.Nonempty then
    (A.image (d y)).max' (h.image _) - (A.image (d y)).min' (h.image _)
  else 0

omit [Fintype V] [DecidableEq V] in
theorem distRange_nonneg (d:V→V→ℝ) (y:V) (A:Finset V) :
    0≤distRange d y A := by
  unfold distRange
  split
  · exact sub_nonneg.mpr (Finset.min'_le_max' _ _)
  · norm_num

omit [Fintype V] [DecidableEq V] in
theorem distRange_shift (d:V→V→ℝ) (y:V) {A:Finset V} {a b:V}
    (ha:a∈A) (hb:b∈A) : d y a≤d y b+distRange d y A := by
  unfold distRange
  rw [dif_pos ⟨a,ha⟩]
  have hmax:=Finset.le_max' (A.image (d y)) (d y a) (Finset.mem_image_of_mem _ ha)
  have hmin:=Finset.min'_le (A.image (d y)) (d y b) (Finset.mem_image_of_mem _ hb)
  linarith

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem distRange_diameter_le (edges:E→Finset V) (w:E→ℝ) (d:V→V→ℝ)
    (h:PairDistance edges w d) (A:Finset V) (r:ℝ) (hr:0≤r)
    (hd:∀a∈A,∀b∈A,d a b≤r) (y:V) : distRange d y A≤r := by
  unfold distRange
  split
  · rename_i hA
    obtain ⟨a,ha,hea⟩:=Finset.mem_image.1 (Finset.max'_mem (A.image (d y)) (hA.image _))
    obtain ⟨b,hb,heb⟩:=Finset.mem_image.1 (Finset.min'_mem (A.image (d y)) (hA.image _))
    rw [←hea,←heb]
    linarith [h.triangle y b a,hd b hb a ha]
  · exact hr

end PairDistance

section Contraction

def augEdges (edges:E→Finset V) (Y:Finset V) : Option E→Finset V
  | none=>Y
  | some e=>edges e

abbrev Contracted (edges:E→Finset V) (Y:Finset V) :=
  Component (augEdges edges Y) {none}

def contractMap (edges:E→Finset V) (Y:Finset V) (x:V) : Contracted edges Y :=
  comp (augEdges edges Y) {none} x

def contractEdges (edges:E→Finset V) (Y:Finset V) (e:E) : Finset (Contracted edges Y) :=
  (edges e).image (contractMap edges Y)

omit [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem contract_card_le (edges:E→Finset V) (Y:Finset V) :
    Fintype.card (Contracted edges Y)≤Fintype.card V:=comp_card_le _ _

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem contract_edge_card (edges:E→Finset V) (Y:Finset V) (e:E) :
    (contractEdges edges Y e).card≤(edges e).card:=Finset.card_image_le

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem contract_Y (edges:E→Finset V) (Y:Finset V) {x y:V} (hx:x∈Y) (hy:y∈Y) :
    contractMap edges Y x=contractMap edges Y y :=
  comp_eq_iff.2 (.step (.refl _) none (Finset.mem_singleton_self _) hx hy)

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem contract_image_card (edges:E→Finset V) (Y A:Finset V) :
    (A.image (contractMap edges Y)).card≤(A\Y).card+1 := by
  have he:A=(A\Y)∪(A∩Y):=by ext x; simp; tauto
  have hsmall:((A∩Y).image (contractMap edges Y)).card≤1:=by
    apply Finset.card_le_one.2
    intro x hx y hy
    obtain ⟨a,ha,rfl⟩:=Finset.mem_image.1 hx
    obtain ⟨b,hb,rfl⟩:=Finset.mem_image.1 hy
    exact contract_Y edges Y (Finset.mem_inter.1 ha).2 (Finset.mem_inter.1 hb).2
  calc
    _ = (((A\Y).image (contractMap edges Y))∪((A∩Y).image (contractMap edges Y))).card:=by rw [←Finset.image_union,←he]
    _ ≤ _ := (Finset.card_union_le _ _).trans (Nat.add_le_add Finset.card_image_le hsmall)

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem reach_contract (edges:E→Finset V) (Y:Finset V) {F:Finset E} {x y:V}
    (h:Reach edges F x y) : Reach (contractEdges edges Y) F (contractMap edges Y x) (contractMap edges Y y) := by
  induction h with
  | refl => exact .refl _
  | step _ e he hx hy ih =>
    exact .step ih e he (Finset.mem_image_of_mem _ hx) (Finset.mem_image_of_mem _ hy)

omit [Fintype V] [DecidableEq V] [DecidableEq E] in
theorem contract_connected (edges:E→Finset V) (Y:Finset V)
    (hconn:∀x y,Reach edges Finset.univ x y) :
    ∀x y,Reach (contractEdges edges Y) Finset.univ x y := by
  intro x y
  obtain ⟨a,rfl⟩:=Quotient.exists_rep x
  obtain ⟨b,rfl⟩:=Quotient.exists_rep y
  exact reach_contract edges Y (hconn a b)

omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem contract_reach_aug (edges:E→Finset V) (Y:Finset V) (F:Finset E)
    {x y:Contracted edges Y} (h:Reach (contractEdges edges Y) F x y) :
    Reach (projectedEdges (augEdges edges Y) {none}) (F.image some) x y := by
  induction h with
  | refl => exact .refl _
  | step _ e he hx hy ih =>
    exact .step ih (some e) (Finset.mem_image_of_mem _ he) hx hy

omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem contract_reach_lift (edges:E→Finset V) (Y:Finset V) (F:Finset E)
    {u v:V} (h:Reach (contractEdges edges Y) F (contractMap edges Y u) (contractMap edges Y v)) :
    Reach (augEdges edges Y) ({none}∪F.image some) u v :=
  lift_projected_reach (augEdges edges Y) (C:={none}) (S:={none})
    (fun _ _ h=>h) (contract_reach_aug edges Y F h) _ _ rfl rfl

omit [Fintype V] [DecidableEq V] [Fintype E] in
/-- Either a lifted quotient path already reaches the destination in the
    selected original edges, or reaches a contracted vertex along them. -/
theorem aug_reach_hit (edges:E→Finset V) (Y:Finset V) (F:Finset E) {u v:V}
    (h:Reach (augEdges edges Y) ({none}∪F.image some) u v) :
    Reach edges F u v ∨ ∃y∈Y,Reach edges F u y := by
  induction h with
  | refl => exact Or.inl (.refl _)
  | step _ e he hv hz ih =>
    rcases ih with ih|ih
    · cases e with
      | none=>exact Or.inr ⟨_,hv,ih⟩
      | some e=>
        have he':e∈F:=by simpa using he
        exact Or.inl (.step ih e he' hv hz)
    · exact Or.inr ih

def componentEdges (edges:E→Finset V) (F:Finset E) (C:Component edges F) : Finset E :=
  F.filter fun e=>∃x∈edges e,comp edges F x=C

omit [Fintype V] [DecidableEq V] [Fintype E] in
omit [DecidableEq E] in
theorem reach_in_component (edges:E→Finset V) (F:Finset E) (C:Component edges F)
    {x y:V} (hx:comp edges F x=C) (h:Reach edges F x y) :
    Reach edges (componentEdges edges F C) x y := by
  induction h with
  | refl => exact .refl _
  | step h e he hu hv ih =>
    have hh:comp edges F _=C:=(comp_eq_iff.2 h).symm.trans hx
    exact .step ih e (Finset.mem_filter.2 ⟨he,⟨_,hu,hh⟩⟩) hu hv

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem componentEdges_disjoint (edges:E→Finset V) (F:Finset E)
    {C D:Component edges F} (hne:C≠D) : Disjoint (componentEdges edges F C) (componentEdges edges F D) := by
  apply Finset.disjoint_left.2
  intro e he hD
  obtain ⟨hef,x,hx,hC⟩:=Finset.mem_filter.1 he
  obtain ⟨_,y,hy,hD⟩:=Finset.mem_filter.1 hD
  exact hne (hC.symm.trans ((comp_eq_iff.2 (.step (.refl _) e hef hx hy)).trans hD))

omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem componentEdges_sum_le (edges:E→Finset V) (F:Finset E) (w:E→ℝ) (hw:∀e,0≤w e)
    (S:Finset (Component edges F)) :
    (∑ C∈S,cost w (componentEdges edges F C))≤cost w F := by
  unfold cost
  rw [←Finset.sum_biUnion (fun C _ D _ hne=>componentEdges_disjoint edges F hne)]
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · apply Finset.biUnion_subset.2
    intro C _
    exact Finset.filter_subset _ _
  · intro e _ _
    exact hw e

omit [Fintype E] in
theorem cost_biUnion_le {T:Type*} [DecidableEq T] (S:Finset T) (p:T→Finset E) (w:E→ℝ)
    (hw:∀e,0≤w e) : cost w (S.biUnion p)≤∑ x∈S,cost w (p x) := by
  induction S using Finset.induction_on with
  | empty => simp [cost]
  | @insert x S hx ih =>
    rw [Finset.biUnion_insert,Finset.sum_insert hx]
    exact (cost_union_le w hw _ _).trans (add_le_add_right ih _)

omit [Fintype V] [Fintype E] in
/-- Additive contraction for the actual selected original edge family.
    No tree minimality is required: one entrance is charged per terminal
    component not already containing the anchor, so edge budgets and range
    charges are both disjoint. -/
theorem additive_contraction (edges:E→Finset V) (w:E→ℝ) (hw:∀e,0≤w e)
    (d:V→V→ℝ) (hd:PairDistance edges w d) (Y A:Finset V) (F:Finset E)
    (hcover:Cover (contractEdges edges Y) F (A.image (contractMap edges Y))) :
    ∃ G:Finset E,Cover edges G A ∧ cost w G≤2*cost w F+∑ y∈Y,distRange d y A := by
  by_cases hA:A=∅
  · refine ⟨∅,?_,?_⟩
    · rw [hA]
      intro x hx
      simp at hx
    · have hsum:0≤∑ y∈Y,distRange d y A:=Finset.sum_nonneg (fun y _=>distRange_nonneg d y A)
      have hf:=cost_nonneg w hw F
      simp [cost] at hf ⊢
      linarith
  · obtain ⟨a₀,ha₀⟩:=Finset.nonempty_iff_ne_empty.2 hA
    let S:Finset (Component edges F):=(A.image (comp edges F)).erase (comp edges F a₀)
    have hchoose (C:↥S):∃a∈A,∃y∈Y,comp edges F a=C.val ∧ comp edges F y=C.val:=by
      obtain ⟨hn,hm⟩:=Finset.mem_erase.1 C.prop
      obtain ⟨a,ha,haC⟩:=Finset.mem_image.1 hm
      have hq:=hcover _ (Finset.mem_image_of_mem _ ha) _ (Finset.mem_image_of_mem _ ha₀)
      rcases aug_reach_hit edges Y F (contract_reach_lift edges Y F hq) with hr|hr
      · exact False.elim (hn (haC.symm.trans (comp_eq_iff.2 hr)))
      · obtain ⟨y,hy,hyR⟩:=hr
        exact ⟨a,ha,y,hy,haC,(comp_eq_iff.2 hyR).symm.trans haC⟩
    choose a ha y hy haC hyC using hchoose
    have hpath (C:↥S):∃ G:Finset E,Reach edges G (y C) a₀ ∧ cost w G≤d (y C) a₀:=hd.exact_path _ _
    choose p hp hpc using hpath
    let P:Finset E:=(Finset.univ:Finset ↥S).biUnion p
    have hpcost:(∑ C:↥S,cost w (p C))≤cost w F+∑ y∈Y,distRange d y A:=by
      have hpoint(C:↥S):cost w (p C)≤cost w (componentEdges edges F C.val)+distRange d (y C) A:=by
        have hr:Reach edges F (y C) (a C):=comp_eq_iff.1 ((hyC C).trans (haC C).symm)
        have hdist:=hd.lower_path _ _ _ (reach_in_component edges F C.val (hyC C) hr)
        linarith [hpc C,distRange_shift d (y C) ha₀ (ha C)]
      have hs:=Finset.sum_le_sum (s:=(Finset.univ:Finset ↥S)) (fun C _=>hpoint C)
      rw [Finset.sum_add_distrib] at hs
      have hf:(∑ C:↥S,cost w (componentEdges edges F C.val))≤cost w F:=by
        rw [←Finset.sum_subtype S (fun x=>Iff.rfl) (fun C=>cost w (componentEdges edges F C))]
        exact componentEdges_sum_le edges F w hw S
      have hyinj:Function.Injective y:=by
        intro C D he
        apply Subtype.ext
        exact (hyC C).symm.trans ((congrArg (comp edges F) he).trans (hyC D))
      have hyr:(∑ C:↥S,distRange d (y C) A)≤∑ y∈Y,distRange d y A:=by
        rw [←Finset.sum_image (s:=Finset.univ) (g:=y) (f:=fun z=>distRange d z A) hyinj.injOn]
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro b hb
          obtain ⟨C,_,rfl⟩:=Finset.mem_image.1 hb
          exact hy C
        · intro b _ _
          exact distRange_nonneg _ _ _
      linarith
    refine ⟨F∪P,?_,?_⟩
    · have anchor:∀x∈A,Reach edges (F∪P) x a₀:=by
        intro x hx
        by_cases he:comp edges F x=comp edges F a₀
        · exact reach_mono Finset.subset_union_left (comp_eq_iff.1 he)
        · have hs:comp edges F x∈S:=Finset.mem_erase.2 ⟨he,Finset.mem_image_of_mem _ hx⟩
          let C:↥S:=⟨comp edges F x,hs⟩
          have hr:Reach edges F x (y C):=comp_eq_iff.1 (hyC C).symm
          have hsub:p C⊆P:=Finset.subset_biUnion_of_mem p (Finset.mem_univ C)
          exact reach_trans (reach_mono Finset.subset_union_left hr)
            (reach_mono (hsub.trans Finset.subset_union_right) (hp C))
      intro x hx z hz
      exact reach_trans (anchor x hx) (reach_symm (anchor z hz))
    · have hpbound:cost w P≤∑ C:↥S,cost w (p C):=cost_biUnion_le _ _ w hw
      have hu:=cost_union_le w hw F P
      linarith

end Contraction

section RangeCuts
open DiversityCap

def scalarRange (f:V→ℝ) (A:Finset V) : ℝ :=
  if h:A.Nonempty then (A.image f).max' (h.image _) - (A.image f).min' (h.image _) else 0

omit [Fintype V] [DecidableEq V] in
theorem scalarRange_eq (f:V→ℝ) (A:Finset V) (x y:V)
    (hx:x∈A) (hy:y∈A) (hmax:∀v∈A,f v≤f x) (hmin:∀v∈A,f y≤f v) :
    scalarRange f A=f x-f y := by
  unfold scalarRange
  have hA:A.Nonempty:=⟨x,hx⟩
  rw [dif_pos hA]
  have hmx:(A.image f).max' (hA.image f)=f x:=by
    apply le_antisymm
    · apply Finset.max'_le
      intro b hb
      obtain ⟨v,hv,rfl⟩:=Finset.mem_image.1 hb
      exact hmax v hv
    · exact Finset.le_max' _ _ (Finset.mem_image_of_mem _ hx)
  have hmn:(A.image f).min' (hA.image f)=f y:=by
    apply le_antisymm
    · exact Finset.min'_le _ _ (Finset.mem_image_of_mem _ hy)
    · apply Finset.le_min'
      intro b hb
      obtain ⟨v,hv,rfl⟩:=Finset.mem_image.1 hb
      exact hmin v hv
  rw [hmx,hmn]

omit [Fintype V] [DecidableEq V] in
theorem scalarRange_agree (f g:V→ℝ) (A:Finset V) (h:∀x∈A,f x=g x) :
    scalarRange f A=scalarRange g A := by
  unfold scalarRange
  by_cases hA:A.Nonempty
  · rw [dif_pos hA,dif_pos hA]
    have he:A.image f=A.image g:=Finset.image_congr (fun x hx=>h x hx)
    have hm:=congrArg (fun S:Finset ℝ=>if hs:S.Nonempty then S.max' hs else 0) he
    have hn:=congrArg (fun S:Finset ℝ=>if hs:S.Nonempty then S.min' hs else 0) he
    simp only [dif_pos (hA.image f),dif_pos (hA.image g)] at hm hn
    rw [hm,hn]
  · rw [dif_neg hA,dif_neg hA]

omit [Fintype V] [DecidableEq V] in
theorem scalarRange_const (f:V→ℝ) (A:Finset V) (r:ℝ) (h:∀x∈A,f x=r) :
    scalarRange f A=0 := by
  by_cases hA:A.Nonempty
  · obtain ⟨x,hx⟩:=hA
    rw [scalarRange_eq f A x x hx hx (fun v hv=>by rw [h v hv,h x hx])
      (fun v hv=>by rw [h v hv,h x hx]),sub_self]
  · simp [scalarRange,hA]

omit [Fintype V] [DecidableEq V] in
theorem scalarRange_top_step (f:V→ℝ) (m p:ℝ) (hp:p≤m)
    (hmax:∀x,f x≤m) (hbelow:∀x,f x≠m→f x≤p) (A:Finset V) :
    scalarRange f A=scalarRange (fun x=>min (f x) p) A+
      (m-p)*crossVal (fun x=>decide (f x=m)) A := by
  by_cases htop:∃x∈A,f x=m
  · obtain ⟨x,hx,hxm⟩:=htop
    by_cases hbelowA:∃y∈A,f y≠m
    · obtain ⟨y,hy,hym⟩:=hbelowA
      have hA:A.Nonempty:=⟨x,hx⟩
      obtain ⟨b,hb,heb⟩:=Finset.mem_image.1 (Finset.min'_mem (A.image f) (hA.image _))
      have hmin:∀v∈A,f b≤f v:=by
        intro v hv
        rw [heb]
        exact Finset.min'_le _ _ (Finset.mem_image_of_mem _ hv)
      have hbbelow:f b≤p:=(hmin y hy).trans (hbelow y hym)
      have hfmax:∀v∈A,f v≤f x:=fun v _=>hxm.symm ▸ hmax v
      rw [scalarRange_eq f A x b hx hb hfmax hmin]
      have hclipmax:∀v∈A,min (f v) p≤min (f x) p:=fun v _=>min_le_min (hfmax v (by assumption)) le_rfl
      have hclipmin:∀v∈A,min (f b) p≤min (f v) p:=fun v hv=>min_le_min (hmin v hv) le_rfl
      rw [scalarRange_eq (fun x=>min (f x) p) A x b hx hb hclipmax hclipmin]
      have hc:crosses (fun x=>decide (f x=m)) A:=⟨x,hx,y,hy,by simp [hxm,hym]⟩
      simp [crossVal,hc,hxm,min_eq_right hp,min_eq_left hbbelow]
    · have hh:∀v∈A,f v=m:=by
        intro v hv
        by_contra hne
        exact hbelowA ⟨v,hv,hne⟩
      rw [scalarRange_const f A m hh,
        scalarRange_const (fun x=>min (f x) p) A p (fun v hv=>by change min (f v) p=p; rw [hh v hv,min_eq_right hp])]
      have hz:crossVal (fun x=>decide (f x=m)) A=0:=
        crossVal_zero_of_const (fun u hu v hv=>by simp [hh u hu,hh v hv])
      rw [hz,mul_zero,add_zero]
  · have hh:∀v∈A,f v≠m:=fun v hv h=>htop ⟨v,hv,h⟩
    rw [←scalarRange_agree f (fun x=>min (f x) p) A (fun v hv=> (min_eq_left (hbelow v (hh v hv))).symm)]
    have hz:crossVal (fun x=>decide (f x=m)) A=0:=
      crossVal_zero_of_const (fun u hu v hv=>by simp [hh u hu,hh v hv])
    rw [hz,mul_zero,add_zero]

theorem scalarRange_cut_representation (f:V→ℝ) :
    ∃ W:(V→Bool)→ℝ,(∀c,0≤W c) ∧ ∀A,cutSum W id A=scalarRange f A := by
  suffices h:∀ L:Finset ℝ,∀ f:V→ℝ,(∀x,f x∈L)→
      ∃ W:(V→Bool)→ℝ,(∀c,0≤W c) ∧ ∀A,cutSum W id A=scalarRange f A by
    exact h (Finset.univ.image f) f (fun x=>Finset.mem_image_of_mem _ (Finset.mem_univ _))
  intro L
  induction L using Finset.strongInductionOn
  rename_i L ih
  intro f hf
  by_cases hL:L.Nonempty
  · let m:=L.max' hL
    have hm:m∈L:=Finset.max'_mem _ _
    by_cases hE:(L.erase m).Nonempty
    · let p:=(L.erase m).max' hE
      have hp:p∈L.erase m:=Finset.max'_mem _ _
      have hpm:p≤m:=Finset.le_max' L _ (Finset.mem_of_mem_erase hp)
      have hmax:∀x,f x≤m:=fun x=>Finset.le_max' L _ (hf x)
      have hbelow:∀x,f x≠m→f x≤p:=fun x hx=>Finset.le_max' (L.erase m) _ (Finset.mem_erase.2 ⟨hx,hf x⟩)
      have hf':∀x,min (f x) p∈L.erase m:=by
        intro x
        by_cases hx:f x=m
        · rw [hx,min_eq_right hpm]; exact hp
        · rw [min_eq_left (hbelow x hx)]
          exact Finset.mem_erase.2 ⟨hx,hf x⟩
      obtain ⟨W,hW,he⟩:=ih (L.erase m) (Finset.erase_ssubset hm) (fun x=>min (f x) p) hf'
      let c₀:V→Bool:=fun x=>decide (f x=m)
      let Z: (V→Bool)→ℝ:=fun c=>W c+if c=c₀ then m-p else 0
      refine ⟨Z,fun c=>add_nonneg (hW c) (by split <;> linarith),?_⟩
      intro A
      unfold cutSum
      simp only [Z,add_mul,ite_mul,zero_mul,Finset.sum_add_distrib,Finset.sum_ite_eq',Finset.mem_univ,if_true]
      change cutSum W id A+(m-p)*crossVal c₀ A=_
      rw [he,scalarRange_top_step f m p hpm hmax hbelow]
    · have hall:∀x,f x=m:=by
        intro x
        by_contra hne
        exact hE ⟨f x,Finset.mem_erase.2 ⟨hne,hf x⟩⟩
      refine ⟨fun _=>0,by simp,?_⟩
      intro A
      rw [scalarRange_const f A m (fun x _=>hall x)]
      simp [cutSum]
  · have hem:L=∅:=Finset.not_nonempty_iff_eq_empty.1 hL
    refine ⟨fun _=>0,by simp,?_⟩
    intro A
    have hA:A=∅:=by
      apply Finset.not_nonempty_iff_eq_empty.1
      rintro ⟨x,hx⟩
      have hh:=hf x
      rw [hem] at hh
      simp at hh
    rw [hA]
    simp [cutSum,scalarRange]

theorem ranges_cut_representation (d:V→V→ℝ) (Y:Finset V) :
    ∃ W:(V→Bool)→ℝ,(∀c,0≤W c) ∧ ∀A,cutSum W id A=∑y∈Y,distRange d y A := by
  choose Ws hWs hrep using (fun y:V=>scalarRange_cut_representation (d y))
  let W:(V→Bool)→ℝ:=fun c=>∑y∈Y,Ws y c
  refine ⟨W,fun c=>Finset.sum_nonneg (fun y _=>hWs y c),?_⟩
  intro A
  unfold cutSum W
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y _
  exact hrep y A

end RangeCuts

end DiversityHypergraph

#print axioms DiversityHypergraph.pairDistance_exists
#print axioms DiversityHypergraph.distRange_nonneg
#print axioms DiversityHypergraph.distRange_shift
#print axioms DiversityHypergraph.distRange_diameter_le
#print axioms DiversityHypergraph.contract_card_le
#print axioms DiversityHypergraph.contract_edge_card
#print axioms DiversityHypergraph.contract_Y
#print axioms DiversityHypergraph.contract_image_card
#print axioms DiversityHypergraph.reach_contract
#print axioms DiversityHypergraph.contract_connected
#print axioms DiversityHypergraph.contract_reach_aug
#print axioms DiversityHypergraph.contract_reach_lift
#print axioms DiversityHypergraph.aug_reach_hit
#print axioms DiversityHypergraph.reach_in_component
#print axioms DiversityHypergraph.componentEdges_disjoint
#print axioms DiversityHypergraph.componentEdges_sum_le
#print axioms DiversityHypergraph.cost_biUnion_le
#print axioms DiversityHypergraph.additive_contraction
#print axioms DiversityHypergraph.scalarRange_eq
#print axioms DiversityHypergraph.scalarRange_agree
#print axioms DiversityHypergraph.scalarRange_const
#print axioms DiversityHypergraph.scalarRange_top_step
#print axioms DiversityHypergraph.scalarRange_cut_representation
#print axioms DiversityHypergraph.ranges_cut_representation
