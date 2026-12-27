import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Combinatorics.SimpleGraph.Maps
import Mathlib.Tactic
open Finset SimpleGraph
namespace DecoratedGI
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
variable {V W : Type*} [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W]
abbrev Dart (V : Type*) := {p : V×V // p.1≠p.2}
abbrev Mark (G : SimpleGraph V) := {p : V×V // G.Adj p.1 p.2}
abbrev Vertex (G : SimpleGraph V) := V ⊕ (Dart V ⊕ Mark G)
def branch (G : SimpleGraph V) (v : V) : Vertex G := .inl v
def inner (G : SimpleGraph V) (p : Dart V) : Vertex G := .inr (.inl p)
def leaf (G : SimpleGraph V) (p : Mark G) : Vertex G := .inr (.inr p)
def rev (p : Dart V) : Dart V := ⟨p.val.swap,p.property.symm⟩
def markDart (G : SimpleGraph V) (p : Mark G) : Dart V := ⟨p.val,p.property.ne⟩
def JAdj (G : SimpleGraph V) : Vertex G→Vertex G→Prop
  | .inl u,.inr (.inl p) => p.val.1=u
  | .inr (.inl p),.inl u => p.val.1=u
  | .inr (.inl p),.inr (.inl q) => q=rev p
  | .inr (.inl p),.inr (.inr m) => m.val=p.val
  | .inr (.inr m),.inr (.inl p) => m.val=p.val
  | _,_ => False
theorem rev_rev (p : Dart V) : rev (rev p)=p := by rfl
theorem rev_ne (p : Dart V) : rev p≠p := by intro h; exact p.property (congrArg (fun p : Dart V => p.val.1) h).symm
def J (G : SimpleGraph V) : SimpleGraph (Vertex G) where
  Adj := JAdj G
  symm := by
    intro a b h
    rcases a with a|⟨a|a⟩ <;> rcases b with b|⟨b|b⟩ <;> try exact h
    change b=rev a at h
    change a=rev b
    rw [h,rev_rev]
  loopless := by
    constructor
    intro a h
    rcases a with a|⟨a|a⟩
    · exact h
    · exact rev_ne a h.symm
    · exact h
instance JDecidable (G : SimpleGraph V) : DecidableRel (J G).Adj := by
  intro a b
  rcases a with a|⟨a|a⟩ <;> rcases b with b|⟨b|b⟩ <;> unfold J JAdj <;> infer_instance

variable (G : SimpleGraph V) [DecidableRel G.Adj]
theorem branch_neighbors (u : V) :
    (J G).degree (branch G u)=Fintype.card V-1 := by
  classical
  let N := (J G).neighborSet (branch G u)
  let e : {v : V // v≠u} ≃ N := {
    toFun := fun v => ⟨inner G ⟨(u,v.val),v.property.symm⟩,rfl⟩
    invFun := fun z => by
      rcases z with ⟨z,hz⟩
      rcases z with w|⟨p|m⟩
      · exact False.elim hz
      · exact ⟨p.val.2,fun h => p.property (hz.trans h.symm)⟩
      · exact False.elim hz
    left_inv := by intro v; rfl
    right_inv := by
      intro z
      rcases z with ⟨z,hz⟩
      rcases z with w|⟨p|m⟩
      · exact False.elim hz
      · apply Subtype.ext
        change inner G _ = inner G p
        congr 1
        apply Subtype.ext
        have hz' : p.val.1=u := hz
        exact Prod.ext hz'.symm rfl
      · exact False.elim hz }
  rw [← SimpleGraph.card_neighborSet_eq_degree]
  have h := Fintype.card_congr e
  rw [← h]
  simp
theorem inner_neighbors (p : Dart V) :
    (J G).neighborFinset (inner G p) =
      if h : G.Adj p.val.1 p.val.2 then
        {branch G p.val.1,inner G (rev p),leaf G ⟨p.val,h⟩}
      else {branch G p.val.1,inner G (rev p)} := by
  classical
  split <;> rename_i hh
  · ext z
    rcases z with u|⟨q|m⟩
    · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf,eq_comm]
    · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf]
    · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf,Subtype.ext_iff]
  · ext z
    rcases z with u|⟨q|m⟩
    · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf,eq_comm]
    · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf]
    · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf]
      intro he
      apply hh
      rw [← he]
      exact m.property
theorem inner_degree (p : Dart V) :
    (J G).degree (inner G p)=if G.Adj p.val.1 p.val.2 then 3 else 2 := by
  rw [← card_neighborFinset_eq_degree,inner_neighbors]
  split <;> simp [branch,inner,leaf]
theorem leaf_neighbors (p : Mark G) :
    (J G).neighborFinset (leaf G p)={inner G (markDart G p)} := by
  classical
  ext z
  rcases z with u|⟨q|m⟩
  · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf]
  · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf,markDart,Subtype.ext_iff,eq_comm]
  · simp [SimpleGraph.mem_neighborFinset,J,JAdj,branch,inner,leaf]
theorem leaf_degree (p : Mark G) : (J G).degree (leaf G p)=1 := by
  rw [← card_neighborFinset_eq_degree,leaf_neighbors,card_singleton]
theorem branch_iff_degree (h : 5≤Fintype.card V) (z : Vertex G) :
    (∃ u,z=branch G u) ↔ 4≤(J G).degree z := by
  rcases z with u|⟨p|m⟩
  · change (∃ v,branch G u=branch G v) ↔ 4≤(J G).degree (branch G u)
    rw [branch_neighbors]
    exact ⟨fun _ => by omega,fun _ => ⟨u,rfl⟩⟩
  · change (∃ v,inner G p=branch G v) ↔ 4≤(J G).degree (inner G p)
    rw [inner_degree]
    simp [inner,branch]
    split <;> omega
  · change (∃ v,leaf G m=branch G v) ↔ 4≤(J G).degree (leaf G m)
    rw [leaf_degree]
    simp [leaf,branch]
theorem inner_iff_degree (h : 5≤Fintype.card V) (z : Vertex G) :
    (∃ p,z=inner G p) ↔ 2≤(J G).degree z ∧ (J G).degree z≤3 := by
  rcases z with u|⟨p|m⟩
  · change (∃ p,branch G u=inner G p) ↔ 2≤(J G).degree (branch G u) ∧ (J G).degree (branch G u)≤3
    rw [branch_neighbors]
    simp [branch,inner]
    omega
  · change (∃ q,inner G p=inner G q) ↔ 2≤(J G).degree (inner G p) ∧ (J G).degree (inner G p)≤3
    rw [inner_degree]
    simp only [inner,Sum.inr.injEq,Sum.inl.injEq,exists_eq']
    split <;> simp
  · change (∃ p,leaf G m=inner G p) ↔ 2≤(J G).degree (leaf G m) ∧ (J G).degree (leaf G m)≤3
    rw [leaf_degree]
    simp [leaf,inner]

theorem leaf_iff_degree (h : 5≤Fintype.card V) (z : Vertex G) :
    (∃ m,z=leaf G m) ↔ (J G).degree z=1 := by
  rcases z with u|⟨p|m⟩
  · change (∃ m,branch G u=leaf G m) ↔ (J G).degree (branch G u)=1
    rw [branch_neighbors]
    simp [branch,leaf]
    omega
  · change (∃ m,inner G p=leaf G m) ↔ (J G).degree (inner G p)=1
    rw [inner_degree]
    simp [inner,leaf]
    split <;> omega
  · change (∃ n,leaf G m=leaf G n) ↔ (J G).degree (leaf G m)=1
    rw [leaf_degree]
    exact ⟨fun _ => rfl,fun _ => ⟨m,rfl⟩⟩

variable (H : SimpleGraph W) [DecidableRel H.Adj]
theorem degree_iso (e : J G ≃g J H) (z : Vertex G) :
    (J H).degree (e z)=(J G).degree z := by
  classical
  let e' : (J G).neighborSet z ≃ (J H).neighborSet (e z) := {
    toFun := fun q => ⟨e q.val,e.map_rel_iff.mpr q.property⟩
    invFun := fun q => ⟨e.symm q.val,by
      apply e.map_rel_iff.mp
      rw [e.apply_symm_apply]
      exact q.property⟩
    left_inv := fun q => Subtype.ext (e.symm_apply_apply q.val)
    right_inv := fun q => Subtype.ext (e.apply_symm_apply q.val) }
  rw [← card_neighborSet_eq_degree,← card_neighborSet_eq_degree,Fintype.card_congr e']

noncomputable def branchMap (e : J G ≃g J H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) (u : V) : W :=
  Classical.choose ((branch_iff_degree H hW (e (branch G u))).mpr
    (by rw [degree_iso G H e,branch_neighbors]; omega))
theorem branchMap_spec (e : J G ≃g J H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) (u : V) :
    e (branch G u)=branch H (branchMap G H e hV hW u) := by
  unfold branchMap
  exact Classical.choose_spec ((branch_iff_degree H hW (e (branch G u))).mpr
    (by rw [degree_iso G H e,branch_neighbors]; omega))

noncomputable def branchEquiv (e : J G ≃g J H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) : V≃W where
  toFun := branchMap G H e hV hW
  invFun := branchMap H G e.symm hW hV
  left_inv := by
    intro u
    have hh := branchMap_spec H G e.symm hW hV (branchMap G H e hV hW u)
    rw [← branchMap_spec G H e hV hW u,e.symm_apply_apply] at hh
    exact (Sum.inl.inj hh).symm
  right_inv := by
    intro u
    have hh := branchMap_spec G H e hV hW (branchMap H G e.symm hW hV u)
    rw [← branchMap_spec H G e.symm hW hV u,e.apply_symm_apply] at hh
    exact (Sum.inl.inj hh).symm

def dartMap (f : V≃W) (p : Dart V) : Dart W :=
    ⟨(f p.val.1,f p.val.2),fun h => p.property (f.injective h)⟩
theorem innerMap_spec (e : J G ≃g J H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) (p : Dart V) :
    e (inner G p)=inner H (dartMap (branchEquiv G H e hV hW) p) := by
  have ep : ∃ q,e (inner G p)=inner H q := by
    apply (inner_iff_degree H hW (e (inner G p))).mpr
    rw [degree_iso G H e,inner_degree]
    split <;> omega
  have er : ∃ q,e (inner G (rev p))=inner H q := by
    apply (inner_iff_degree H hW (e (inner G (rev p)))).mpr
    rw [degree_iso G H e,inner_degree]
    split <;> omega
  obtain ⟨q,hq⟩ := ep
  obtain ⟨r,hr⟩ := er
  have h1 : (J G).Adj (inner G p) (branch G p.val.1) := rfl
  have h2 : (J G).Adj (inner G (rev p)) (branch G p.val.2) := rfl
  have h3 : (J G).Adj (inner G p) (inner G (rev p)) := rfl
  have h1' := e.map_rel_iff.mpr h1
  have h2' := e.map_rel_iff.mpr h2
  have h3' := e.map_rel_iff.mpr h3
  rw [hq,branchMap_spec G H e hV hW] at h1'
  rw [hr,branchMap_spec G H e hV hW] at h2'
  rw [hq,hr] at h3'
  change q.val.1 = branchMap G H e hV hW p.val.1 at h1'
  change r.val.1 = branchMap G H e hV hW p.val.2 at h2'
  change r=rev q at h3'
  rw [h3'] at h2'
  change q.val.2 = branchMap G H e hV hW p.val.2 at h2'
  rw [hq]
  congr 1
  apply Subtype.ext
  exact Prod.ext h1' h2'

theorem adj_branchMap (e : J G ≃g J H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) (u v : V) :
    H.Adj (branchEquiv G H e hV hW u) (branchEquiv G H e hV hW v) ↔ G.Adj u v := by
  by_cases huv : u=v
  · subst v
    simp
  let p : Dart V := ⟨(u,v),huv⟩
  have hd := degree_iso G H e (inner G p)
  rw [innerMap_spec G H e hV hW, inner_degree,inner_degree] at hd
  change ((if H.Adj (branchEquiv G H e hV hW u) (branchEquiv G H e hV hW v) then 3 else 2 : ℕ) =
    if G.Adj u v then 3 else 2) at hd
  by_cases h1 : H.Adj (branchEquiv G H e hV hW u) (branchEquiv G H e hV hW v) <;>
    by_cases h2 : G.Adj u v <;> simp_all

noncomputable def restrictIso (e : J G ≃g J H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) :
    G ≃g H :=
  ⟨branchEquiv G H e hV hW,fun {u v} => adj_branchMap G H e hV hW u v⟩

def dartEquiv (f : V≃W) : Dart V≃Dart W where
  toFun := dartMap f
  invFun := dartMap f.symm
  left_inv := by
    intro p; apply Subtype.ext; exact Prod.ext (f.symm_apply_apply _) (f.symm_apply_apply _)
  right_inv := by
    intro p; apply Subtype.ext; exact Prod.ext (f.apply_symm_apply _) (f.apply_symm_apply _)
def markEquiv (f : G≃g H) : Mark G≃Mark H where
  toFun p := ⟨(f p.val.1,f p.val.2),f.map_rel_iff.mpr p.property⟩
  invFun p := ⟨(f.symm p.val.1,f.symm p.val.2),f.symm.map_rel_iff.mpr p.property⟩
  left_inv := by intro p; apply Subtype.ext; exact Prod.ext (f.symm_apply_apply _) (f.symm_apply_apply _)
  right_inv := by intro p; apply Subtype.ext; exact Prod.ext (f.apply_symm_apply _) (f.apply_symm_apply _)

def extendEquiv (f : G≃g H) : Vertex G≃Vertex H :=
  Equiv.sumCongr f.toEquiv (Equiv.sumCongr (dartEquiv f.toEquiv) (markEquiv G H f))
def extendIso (f : G≃g H) : J G≃g J H := by
  refine ⟨extendEquiv G H f,?_⟩
  intro a b
  rcases a with a|⟨a|a⟩ <;> rcases b with b|⟨b|b⟩ <;>
    simp [extendEquiv,J,JAdj,dartEquiv,dartMap,markEquiv,rev,Subtype.ext_iff,Prod.ext_iff]
  
theorem extend_branch (f : G≃g H) (u : V) :
    extendIso G H f (branch G u)=branch H (f u) := rfl
theorem extend_inner (f : G≃g H) (p : Dart V) :
    extendIso G H f (inner G p)=inner H (dartMap f.toEquiv p) := rfl
theorem extend_leaf (f : G≃g H) (m : Mark G) :
    extendIso G H f (leaf G m)=leaf H (markEquiv G H f m) := rfl

theorem restrict_extend (f : G≃g H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) :
    restrictIso G H (extendIso G H f) hV hW=f := by
  ext u
  change branchMap G H (extendIso G H f) hV hW u = f u
  have hh := branchMap_spec G H (extendIso G H f) hV hW u
  rw [extend_branch] at hh
  exact (Sum.inl.inj hh).symm

theorem leafMap_spec (e : J G≃g J H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) (p : Mark G) :
    e (leaf G p)=leaf H (markEquiv G H (restrictIso G H e hV hW) p) := by
  obtain ⟨q,hq⟩ : ∃ q,e (leaf G p)=leaf H q := by
    apply (leaf_iff_degree H hW (e (leaf G p))).mpr
    rw [degree_iso G H e,leaf_degree]
  have hh : (J G).Adj (leaf G p) (inner G (markDart G p)) := rfl
  have hh' := e.map_rel_iff.mpr hh
  rw [hq,innerMap_spec G H e hV hW] at hh'
  change q.val=(dartMap (branchEquiv G H e hV hW) (markDart G p)).val at hh'
  rw [hq]
  congr 1
  exact Subtype.ext hh'

theorem extend_restrict (e : J G≃g J H) (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) :
    extendIso G H (restrictIso G H e hV hW)=e := by
  ext z
  rcases z with u|⟨p|m⟩
  · change extendIso G H (restrictIso G H e hV hW) (branch G u)=e (branch G u)
    rw [extend_branch,branchMap_spec G H e hV hW]
    rfl
  · change extendIso G H (restrictIso G H e hV hW) (inner G p)=e (inner G p)
    rw [extend_inner,innerMap_spec G H e hV hW]
    rfl
  · change extendIso G H (restrictIso G H e hV hW) (leaf G m)=e (leaf G m)
    rw [extend_leaf,leafMap_spec G H e hV hW]

/-- Fully faithful length-three encoding: literal equivalence of all graph
isomorphism types, with restriction to branches and unique extension. -/
noncomputable def isoEquiv (hV : 5≤Fintype.card V) (hW : 5≤Fintype.card W) :
    (J G≃g J H) ≃ (G≃g H) where
  toFun e := restrictIso G H e hV hW
  invFun := extendIso G H
  left_inv e := extend_restrict G H e hV hW
  right_inv f := restrict_extend G H f hV hW

end DecoratedGI

#print axioms DecoratedGI.Dart
#print axioms DecoratedGI.Mark
#print axioms DecoratedGI.Vertex
#print axioms DecoratedGI.branch
#print axioms DecoratedGI.inner
#print axioms DecoratedGI.leaf
#print axioms DecoratedGI.rev
#print axioms DecoratedGI.markDart
#print axioms DecoratedGI.JAdj
#print axioms DecoratedGI.rev_rev
#print axioms DecoratedGI.rev_ne
#print axioms DecoratedGI.J
#print axioms DecoratedGI.branch_neighbors
#print axioms DecoratedGI.inner_neighbors
#print axioms DecoratedGI.inner_degree
#print axioms DecoratedGI.leaf_neighbors
#print axioms DecoratedGI.leaf_degree
#print axioms DecoratedGI.branch_iff_degree
#print axioms DecoratedGI.inner_iff_degree
#print axioms DecoratedGI.leaf_iff_degree
#print axioms DecoratedGI.degree_iso
#print axioms DecoratedGI.branchMap
#print axioms DecoratedGI.branchMap_spec
#print axioms DecoratedGI.branchEquiv
#print axioms DecoratedGI.dartMap
#print axioms DecoratedGI.innerMap_spec
#print axioms DecoratedGI.adj_branchMap
#print axioms DecoratedGI.restrictIso
#print axioms DecoratedGI.dartEquiv
#print axioms DecoratedGI.markEquiv
#print axioms DecoratedGI.extendEquiv
#print axioms DecoratedGI.extendIso
#print axioms DecoratedGI.extend_branch
#print axioms DecoratedGI.extend_inner
#print axioms DecoratedGI.extend_leaf
#print axioms DecoratedGI.restrict_extend
#print axioms DecoratedGI.leafMap_spec
#print axioms DecoratedGI.extend_restrict
#print axioms DecoratedGI.isoEquiv
