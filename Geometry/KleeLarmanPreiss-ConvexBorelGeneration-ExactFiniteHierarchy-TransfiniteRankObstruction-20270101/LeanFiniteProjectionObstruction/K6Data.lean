import K6Depth
namespace K6
open Set Classical
noncomputable section
variable {X : Type*} [TopologicalSpace X]
abbrev Fibers (X : Type*) := X → Set ℝ

def domain (S : Fibers X) : Set X := {u | (S u).Nonempty}
def leftSet (S : Fibers X) : Set X := {u | leftFlag (S u)}
def rightSet (S : Fibers X) : Set X := {u | rightFlag (S u)}
def DataDepth (n : ℕ) (S : Fibers X) : Prop :=
  Depth n (domain S) ∧ CutDepth n (fun u => lo (S u)) ∧ CutDepth n (fun u => hi (S u)) ∧
    Depth n (leftSet S) ∧ Depth n (rightSet S)

theorem data_mono {n m : ℕ} {S : Fibers X} (h : n≤m) (hS : DataDepth n S) : DataDepth m S :=
  ⟨depth_mono h hS.1,cut_mono h hS.2.1,cut_mono h hS.2.2.1,depth_mono h hS.2.2.2.1,depth_mono h hS.2.2.2.2⟩

theorem code_depth {n : ℕ} {S : Fibers X} (h : ∀ u,valid (S u)) (hS : DataDepth n S)
    {c : X → ℝ} (hc : CutDepth n c) : Depth (n+1) {u | c u∈S u} := by
  let a := fun u => lo (S u)
  let b := fun u => hi (S u)
  have he : {u | c u∈S u} =
      domain S ∩ ({u | a u<c u}∪({u | a u=c u}∩leftSet S)) ∩
      ({u | c u<b u}∪({u | c u=b u}∩rightSet S)) := by
    ext u
    rw [mem_setOf_eq,code_exact (h u)]
    simp only [mem_inter_iff,mem_union,domain,leftSet,rightSet,mem_setOf_eq,a,b]
    tauto
  rw [he]
  exact Depth.inter (Depth.inter (Depth.lift hS.1)
    (Depth.union (compare_lt hS.2.1 hc) (Depth.inter (compare_eq hS.2.1 hc) (Depth.lift hS.2.2.2.1))))
    (Depth.union (compare_lt hc hS.2.2.1) (Depth.inter (compare_eq hc hS.2.2.1) (Depth.lift hS.2.2.2.2)))

def fUnion (S : ℕ → Fibers X) : Fibers X := fun u => ⋃ j,S j u
def fInter (S : ℕ → Fibers X) : Fibers X := fun u => ⋂ j,S j u

theorem data_union {n : ℕ} {S : ℕ → Fibers X} (h : ∀ j u,valid (S j u)) (hm : ∀ u,Monotone (fun j => S j u))
    (hS : ∀ j,DataDepth n (S j)) : DataDepth (n+4) (fUnion S) := by
  let al := fun u => ⨅ j,lo (S j u)
  let ah := fun u => ⨆ j,hi (S j u)
  have hl : CutDepth (n+2) al := cuts_iInf (fun j => (hS j).2.1) (fun u => (bdd_lo (fun j => h j u)).1)
  have hh : CutDepth (n+2) ah := cuts_iSup (fun j => (hS j).2.2.1) (fun u => (bdd_hi (fun j => h j u)).2)
  have heL : (fun u => lo (fUnion S u))=al := funext (fun u => union_lo (fun j => h j u) (hm u))
  have heH : (fun u => hi (fUnion S u))=ah := funext (fun u => union_hi (fun j => h j u) (hm u))
  have hd : domain (fUnion S)=⋃ j,domain (S j) := by
    ext u
    exact (union_domain (fun j => S j u)).trans (by simp [domain])
  have hL : leftSet (fUnion S)=⋃ j,{u | al u∈S j u} := by
    ext u
    exact ((union_flags (fun j => h j u) (hm u)).1).trans (by simp [al])
  have hR : rightSet (fUnion S)=⋃ j,{u | ah u∈S j u} := by
    ext u
    exact ((union_flags (fun j => h j u) (hm u)).2).trans (by simp [ah])
  refine ⟨?_,?_,?_,?_,?_⟩
  · rw [hd]
    exact depth_mono (by omega) (Depth.countUnion (fun j => (hS j).1))
  · rw [heL]
    exact cut_mono (by omega) hl
  · rw [heH]
    exact cut_mono (by omega) hh
  · rw [hL]
    exact Depth.countUnion (fun j => code_depth (h j) (data_mono (by omega) (hS j)) hl)
  · rw [hR]
    exact Depth.countUnion (fun j => code_depth (h j) (data_mono (by omega) (hS j)) hh)

theorem data_inter {n : ℕ} {S : ℕ → Fibers X} (h : ∀ j u,valid (S j u))
    (hS : ∀ j,DataDepth n (S j)) : DataDepth (n+4) (fInter S) := by
  let al := fun u => rawLo (fun j => S j u)
  let ah := fun u => rawHi (fun j => S j u)
  have hl : CutDepth (n+2) al := cuts_iSup (fun j => (hS j).2.1) (fun u => (bdd_lo (fun j => h j u)).2)
  have hh : CutDepth (n+2) ah := cuts_iInf (fun j => (hS j).2.2.1) (fun u => (bdd_hi (fun j => h j u)).1)
  have hlm : Depth (n+4) (⋂ j,{u | al u∈S j u}) :=
    Depth.countInter (fun j => code_depth (h j) (data_mono (by omega) (hS j)) hl)
  have hhm : Depth (n+4) (⋂ j,{u | ah u∈S j u}) :=
    Depth.countInter (fun j => code_depth (h j) (data_mono (by omega) (hS j)) hh)
  have he : domain (fInter S) = {u | al u<ah u}∪({u | al u=ah u}∩⋂ j,{u | al u∈S j u}) := by
    ext u
    exact (inter_domain (fun j => h j u)).trans (by simp [al,ah])
  have hd : Depth (n+4) (domain (fInter S)) := by
    rw [he]
    exact Depth.union (Depth.lift (compare_lt hl hh)) (Depth.inter (Depth.lift (compare_eq hl hh)) hlm)
  have heL : (fun u => lo (fInter S u)) = (fun u => if u∈domain (fInter S) then al u else 2) :=
    funext (fun u => (inter_endpoints (fun j => h j u)).1)
  have heH : (fun u => hi (fInter S u)) = (fun u => if u∈domain (fInter S) then ah u else -1) :=
    funext (fun u => (inter_endpoints (fun j => h j u)).2)
  have hfL : leftSet (fInter S) = domain (fInter S)∩⋂ j,{u | al u∈S j u} := by
    ext u
    exact ((inter_flags (fun j => h j u)).1).trans (by simp [domain,al,fInter])
  have hfR : rightSet (fInter S) = domain (fInter S)∩⋂ j,{u | ah u∈S j u} := by
    ext u
    exact ((inter_flags (fun j => h j u)).2).trans (by simp [domain,ah,fInter])
  refine ⟨hd,?_,?_,?_,?_⟩
  · rw [heL]
    exact cut_piecewise (cut_mono (by omega) hl) (cut_const _ _) hd
  · rw [heH]
    exact cut_piecewise (cut_mono (by omega) hh) (cut_const _ _) hd
  · rw [hfL]
    exact Depth.inter hd hlm
  · rw [hfR]
    exact Depth.inter hd hhm
end
end K6

#print axioms K6.Fibers
#print axioms K6.domain
#print axioms K6.leftSet
#print axioms K6.rightSet
#print axioms K6.DataDepth
#print axioms K6.data_mono
#print axioms K6.code_depth
#print axioms K6.fUnion
#print axioms K6.fInter
#print axioms K6.data_union
#print axioms K6.data_inter
