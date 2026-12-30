import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Lattice.Fold

namespace PackingPW

-- Explicit intervals and slot labels yield a literal path decomposition.
structure Layout {V : Type*} (adj : V→V→Prop) (B : ℕ) where
  len : ℕ
  lo : V→ℕ
  hi : V→ℕ
  slot : V→ℕ
  lo_le : ∀ x,lo x≤hi x
  hi_le : ∀ x,hi x≤len
  slot_le : ∀ x,slot x<B
  edge : ∀ x y,adj x y→lo x≤hi y ∧ lo y≤hi x
  separate : ∀ x y,lo x≤hi y→lo y≤hi x→slot x=slot y→x=y

variable {V : Type*} {adj : V→V→Prop} {B : ℕ}

def bag [Fintype V] [DecidableEq V] (D : Layout adj B) (t : ℕ) : Finset V :=
  Finset.univ.filter (fun x=>D.lo x≤t ∧ t≤D.hi x)

theorem bag_card [Fintype V] [DecidableEq V] (D : Layout adj B) (t : ℕ) :
    (bag D t).card≤B := by
  classical
  let f : bag D t→Fin B := fun x=>⟨D.slot x.val,D.slot_le x.val⟩
  have hi : Function.Injective f := by
    intro x y he
    obtain ⟨hx1,hx2⟩ := (Finset.mem_filter.mp x.property).2
    obtain ⟨hy1,hy2⟩ := (Finset.mem_filter.mp y.property).2
    exact Subtype.ext (D.separate x.val y.val (hx1.trans hy2) (hy1.trans hx2) (congrArg Fin.val he))
  simpa using Fintype.card_le_of_injective f hi

theorem vertex_coverage [Fintype V] [DecidableEq V] (D : Layout adj B) (x : V) :
    ∃ t≤D.len,x∈bag D t :=
  ⟨D.lo x,(D.lo_le x).trans (D.hi_le x),Finset.mem_filter.mpr ⟨Finset.mem_univ _,le_rfl,D.lo_le x⟩⟩

theorem edge_coverage [Fintype V] [DecidableEq V] (D : Layout adj B) {x y : V} (h : adj x y) :
    ∃ t≤D.len,x∈bag D t ∧ y∈bag D t := by
  obtain ⟨h1,h2⟩ := D.edge x y h
  refine ⟨max (D.lo x) (D.lo y),?_,?_,?_⟩
  · exact max_le ((D.lo_le x).trans (D.hi_le x)) ((D.lo_le y).trans (D.hi_le y))
  · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,le_max_left _ _,max_le (D.lo_le x) h2⟩
  · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,le_max_right _ _,max_le h1 (D.lo_le y)⟩

theorem contiguous_bags [Fintype V] [DecidableEq V] (D : Layout adj B) {x : V} {i j k : ℕ}
    (hi : i≤j) (hj : j≤k) (hx : x∈bag D i) (hy : x∈bag D k) : x∈bag D j :=
  Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hx).2.1.trans hi,
    hj.trans (Finset.mem_filter.mp hy).2.2⟩

-- Literal standard path-decomposition predicate on finite bag sequence.
def PathDecomp [Fintype V] [DecidableEq V] (adj : V→V→Prop) (B : ℕ) : Prop :=
  ∃ (l : ℕ) (bags : Fin (l+1)→Finset V),
    (∀ i,(bags i).card≤B) ∧
    (∀ x,∃ i,x∈bags i) ∧
    (∀ x y,adj x y→∃ i,x∈bags i ∧ y∈bags i) ∧
    (∀ x i j k,i≤j→j≤k→x∈bags i→x∈bags k→x∈bags j)

theorem layout_decomp [Fintype V] [DecidableEq V] (D : Layout adj B) : PathDecomp adj B := by
  refine ⟨D.len,fun i=>bag D i.val,fun i=>bag_card D i.val,?_,?_,?_⟩
  · intro x
    obtain ⟨t,ht,hx⟩ := vertex_coverage D x
    exact ⟨⟨t,by omega⟩,hx⟩
  · intro x y h
    obtain ⟨t,ht,hx,hy⟩ := edge_coverage D h
    exact ⟨⟨t,by omega⟩,hx,hy⟩
  · intro x i j k hi hj hx hy
    exact contiguous_bags D hi hj hx hy

section Join

variable {p m : ℕ} (W : Fin m→Type*) {inner : ∀ i,W i→W i→Prop}
    (attach : Fin m→Fin p) (root : ∀ i,W i)

abbrev Joined := Fin p ⊕ (Σ j : Fin m,W j)

-- Actual disjoint union of the spine and components with one attachment
-- edge each (no other edges).
def joinAdj (inner : ∀ i,W i→W i→Prop) : Joined (p:=p) W→Joined (p:=p) W→Prop
  | .inl i,.inl j => i.val+1=j.val ∨ j.val+1=i.val
  | .inl i,.inr ⟨j,x⟩ => i=attach j ∧ x=root j
  | .inr ⟨j,x⟩,.inl i => i=attach j ∧ x=root j
  | .inr ⟨j,x⟩,.inr ⟨k,y⟩ => ∃ e : j=k,inner k (e ▸ x) y

variable {B : ℕ} (D : ∀ j,Layout (inner j) B) (L : ℕ)

def stride := (m+1)*(L+1)+1
def spineLo (i : Fin p) := i.val*stride (m:=m) L
def spineHi (i : Fin p) := (i.val+1)*stride (m:=m) L

def offset (j : Fin m) := spineLo (m:=m) L (attach j)+j.val*(L+1)+1

theorem stride_pos : 0<stride (m:=m) L := by simp [stride]

theorem offset_gt_spine (j : Fin m) : spineLo (m:=m) L (attach j)<offset attach L j := by
  simp [offset]
  omega

theorem offset_end_before_spine (j : Fin m) :
    offset attach L j+L<spineHi (m:=m) L (attach j) := by
  have hj : j.val+1≤m := by omega
  have hh := Nat.mul_le_mul_right (L+1) hj
  simp only [offset,spineLo,spineHi,stride,Nat.add_mul,Nat.one_mul] at ⊢ hh
  omega

theorem spine_order (i j : Fin p) (h : i.val+1≤j.val) :
    spineHi (m:=m) L i≤spineLo (m:=m) L j := Nat.mul_le_mul_right _ h

theorem spine_strict (i j : Fin p) (h : i.val+1<j.val) :
    spineHi (m:=m) L i<spineLo (m:=m) L j :=
  Nat.mul_lt_mul_of_pos_right h (stride_pos (m:=m) L)

theorem same_spine_of_interior_overlap (i j : Fin p) (a b : ℕ)
    (ha : spineLo (m:=m) L j<a) (hb : b<spineHi (m:=m) L j)
    (h1 : spineLo (m:=m) L i≤b) (h2 : a≤spineHi (m:=m) L i) : i=j := by
  by_contra! h
  have hh : i.val≠j.val := fun he=>h (Fin.ext he)
  rcases lt_or_gt_of_ne hh with hlt|hgt
  · have hle := spine_order (m:=m) L i j (by omega)
    omega
  · have hle := spine_order (m:=m) L j i (by omega)
    omega

theorem component_blocks_disjoint (j k : Fin m) (h : j.val<k.val) (he : attach j=attach k) :
    offset attach L j+L<offset attach L k := by
  have hh := Nat.mul_le_mul_right (L+1) (Nat.succ_le_of_lt h)
  rw [Nat.succ_mul] at hh
  unfold offset
  rw [he]
  omega

def joinLo (x : Joined (p:=p) W) : ℕ :=
  match x with
  | .inl i=>spineLo (m:=m) L i
  | .inr ⟨j,x⟩=>offset attach L j+(D j).lo x

def joinHi (x : Joined (p:=p) W) : ℕ :=
  match x with
  | .inl i=>spineHi (m:=m) L i
  | .inr ⟨j,x⟩=>offset attach L j+(D j).hi x

def spineSlot (i : Fin p) := i.val%2

def componentSlot (j : Fin m) (x : W j) :=
  if (D j).slot x<spineSlot (attach j) then (D j).slot x else (D j).slot x+1

def joinSlot (x : Joined (p:=p) W) : ℕ :=
  match x with
  | .inl i=>spineSlot i
  | .inr ⟨j,x⟩=>componentSlot W attach D j x

theorem component_slot_avoids (j : Fin m) (x : W j) :
    componentSlot W attach D j x≠spineSlot (attach j) := by
  unfold componentSlot
  split <;> omega

theorem component_slot_inj (j : Fin m) (x y : W j)
    (h : componentSlot W attach D j x=componentSlot W attach D j y) :
    (D j).slot x=(D j).slot y := by
  unfold componentSlot at h
  split at h <;> split at h <;> omega

theorem join_lo_le (x : Joined (p:=p) W) : joinLo W attach D L x≤joinHi W attach D L x := by
  rcases x with i|⟨j,x⟩
  · exact Nat.mul_le_mul_right _ (by omega)
  · exact Nat.add_le_add_left ((D j).lo_le x) _

theorem join_hi_bound (hL : ∀ j,(D j).len≤L) (x : Joined (p:=p) W) :
    joinHi W attach D L x≤p*stride (m:=m) L := by
  rcases x with i|⟨j,x⟩
  · exact Nat.mul_le_mul_right _ (by have := i.isLt; omega)
  · have hh := (D j).hi_le x
    have h1 := offset_end_before_spine attach L j
    have h2 : spineHi (m:=m) L (attach j)≤p*stride (m:=m) L :=
      Nat.mul_le_mul_right _ (by have := (attach j).isLt; omega)
    change offset attach L j+(D j).hi x≤_
    have h3 := hL j
    omega

theorem join_slot_bound (x : Joined (p:=p) W) : joinSlot W attach D x<max 2 (B+1) := by
  rcases x with i|⟨j,x⟩
  · have hh : i.val%2<2 := Nat.mod_lt _ (by decide)
    exact hh.trans_le (le_max_left _ _)
  · have hh := (D j).slot_le x
    have h : componentSlot W attach D j x<B+1 := by unfold componentSlot; split <;> omega
    exact h.trans_le (le_max_right _ _)

theorem join_edge (hL : ∀ j,(D j).len≤L) (x y : Joined (p:=p) W)
    (he : joinAdj W attach root inner x y) :
    joinLo W attach D L x≤joinHi W attach D L y ∧
    joinLo W attach D L y≤joinHi W attach D L x := by
  rcases x with i|⟨j,x⟩ <;> rcases y with k|⟨k,y⟩
  · change i.val+1=k.val ∨ k.val+1=i.val at he
    change spineLo (m:=m) L i≤spineHi (m:=m) L k ∧ spineLo (m:=m) L k≤spineHi (m:=m) L i
    rcases he with h|h
    · exact ⟨Nat.mul_le_mul_right _ (by omega),Nat.mul_le_mul_right _ (by omega)⟩
    · exact ⟨Nat.mul_le_mul_right _ (by omega),Nat.mul_le_mul_right _ (by omega)⟩
  · rcases he with ⟨rfl,rfl⟩
    change spineLo (m:=m) L (attach k)≤offset attach L k+(D k).hi (root k) ∧
      offset attach L k+(D k).lo (root k)≤spineHi (m:=m) L (attach k)
    have h1 := offset_gt_spine attach L k
    have h2 := offset_end_before_spine attach L k
    have h3 := ((D k).lo_le (root k)).trans (((D k).hi_le (root k)).trans (hL k))
    omega
  · rcases he with ⟨rfl,rfl⟩
    change offset attach L j+(D j).lo (root j)≤spineHi (m:=m) L (attach j) ∧
      spineLo (m:=m) L (attach j)≤offset attach L j+(D j).hi (root j)
    have h1 := offset_gt_spine attach L j
    have h2 := offset_end_before_spine attach L j
    have h3 := ((D j).lo_le (root j)).trans (((D j).hi_le (root j)).trans (hL j))
    omega
  · obtain ⟨e,he⟩ := he
    subst k
    obtain ⟨h1,h2⟩ := (D j).edge x y he
    exact ⟨Nat.add_le_add_left h1 _,Nat.add_le_add_left h2 _⟩

theorem join_separate (hL : ∀ j,(D j).len≤L) (x y : Joined (p:=p) W)
    (h1 : joinLo W attach D L x≤joinHi W attach D L y)
    (h2 : joinLo W attach D L y≤joinHi W attach D L x)
    (h3 : joinSlot W attach D x=joinSlot W attach D y) : x=y := by
  rcases x with i|⟨j,x⟩ <;> rcases y with k|⟨k,y⟩
  · apply congrArg Sum.inl
    apply Fin.ext
    change i.val%2=k.val%2 at h3
    change spineLo (m:=m) L i≤spineHi (m:=m) L k at h1
    change spineLo (m:=m) L k≤spineHi (m:=m) L i at h2
    by_contra! hn
    rcases lt_or_gt_of_ne hn with hh|hh
    · have hh' : k.val≤i.val+1 := by
        by_contra! hh'
        exact (not_le_of_gt (spine_strict (m:=m) L i k hh')) h2
      omega
    · have hh' : i.val≤k.val+1 := by
        by_contra! hh'
        exact (not_le_of_gt (spine_strict (m:=m) L k i hh')) h1
      omega
  · have he : i=attach k := same_spine_of_interior_overlap (m:=m) L i (attach k)
      (offset attach L k+(D k).lo y) (offset attach L k+(D k).hi y)
      (by have hh := offset_gt_spine attach L k; omega)
      (by have hh := offset_end_before_spine attach L k
          have hh' := ((D k).hi_le y).trans (hL k)
          omega) h1 h2
    subst i
    exact False.elim (component_slot_avoids W attach D k y h3.symm)
  · have he : k=attach j := same_spine_of_interior_overlap (m:=m) L k (attach j)
      (offset attach L j+(D j).lo x) (offset attach L j+(D j).hi x)
      (by have hh := offset_gt_spine attach L j; omega)
      (by have hh := offset_end_before_spine attach L j
          have hh' := ((D j).hi_le x).trans (hL j)
          omega) h2 h1
    subst k
    exact False.elim (component_slot_avoids W attach D j x h3)
  · change offset attach L j+(D j).lo x≤offset attach L k+(D k).hi y at h1
    change offset attach L k+(D k).lo y≤offset attach L j+(D j).hi x at h2
    have hj := ((D j).hi_le x).trans (hL j)
    have hk := ((D k).hi_le y).trans (hL k)
    have he : attach j=attach k := by
      by_contra! hn
      have hh := fun he=>hn (Fin.ext he)
      rcases lt_or_gt_of_ne hh with hlt|hgt
      · have hle := spine_order (m:=m) L (attach j) (attach k) (by omega)
        have hJ := offset_end_before_spine attach L j
        have hK := offset_gt_spine attach L k
        omega
      · have hle := spine_order (m:=m) L (attach k) (attach j) (by omega)
        have hJ := offset_gt_spine attach L j
        have hK := offset_end_before_spine attach L k
        omega
    have hjk : j=k := by
      apply Fin.ext
      by_contra! hn
      rcases lt_or_gt_of_ne hn with hh|hh
      · have hh' := component_blocks_disjoint attach L j k hh he
        omega
      · have hh' := component_blocks_disjoint attach L k j hh he.symm
        omega
    subst k
    have hxy := (D j).separate x y (by omega) (by omega) (component_slot_inj W attach D j x y h3)
    subst y
    rfl

def glueLayout (hL : ∀ j,(D j).len≤L) : Layout (joinAdj W attach root inner) (max 2 (B+1)) where
  len := p*stride (m:=m) L
  lo := joinLo W attach D L
  hi := joinHi W attach D L
  slot := joinSlot W attach D
  lo_le := join_lo_le W attach D L
  hi_le := join_hi_bound W attach D L hL
  slot_le := join_slot_bound W attach D
  edge := join_edge W attach root D L hL
  separate := join_separate W attach D L hL

end Join
section Recursive

-- Base family: a star with any number of leaves, rooted at its center.
def starAdj (k : ℕ) : (Unit⊕Fin k)→(Unit⊕Fin k)→Prop
  | .inl _,.inr _=>True
  | .inr _,.inl _=>True
  | _,_=>False

def starLayout (k : ℕ) : Layout (starAdj k) 2 where
  len := k
  lo := fun x=>match x with | .inl _=>0 | .inr i=>i.val
  hi := fun x=>match x with | .inl _=>k | .inr i=>i.val
  slot := fun x=>match x with | .inl _=>0 | .inr _=>1
  lo_le := by intro x; cases x <;> simp
  hi_le := by
    intro x
    rcases x with ⟨⟩|i
    · rfl
    · exact Nat.le_of_lt i.isLt
  slot_le := by intro x; cases x <;> simp
  edge := by
    intro x y h
    rcases x with ⟨⟩|i <;> rcases y with ⟨⟩|j <;> simp [starAdj] at h ⊢
  separate := by
    intro x y h1 h2 h3
    rcases x with ⟨⟩|i <;> rcases y with ⟨⟩|j <;> simp at h1 h2 h3 ⊢
    exact Fin.ext (le_antisymm h1 h2)

-- A recursive finite spine tree.  Level zero is a star.  At each
-- successor level the graph consists of one nonempty path with any
-- number of disjoint preceding-level trees attached by one edge.
-- The root is the first vertex of the path.
def Spec : ℕ→Type
  | 0=>ℕ
  | d+1=>Σ p : ℕ,Σ m : ℕ,(Fin m→Spec d)×(Fin m→Fin (p+1))

def verts : (d : ℕ)→Spec d→Type
  | 0,k=>Unit⊕Fin k
  | d+1,⟨p,m,children,_⟩=>Fin (p+1)⊕(Σ j : Fin m,verts d (children j))

def specRoot : (d : ℕ)→(s : Spec d)→verts d s
  | 0,_=>.inl ()
  | _+1,⟨_,_,_,_⟩=>.inl 0

def specAdj : (d : ℕ)→(s : Spec d)→verts d s→verts d s→Prop
  | 0,k=>starAdj k
  | d+1,⟨_,_,children,attach⟩=>
    joinAdj (fun j=>verts d (children j)) attach (fun j=>specRoot d (children j))
      (fun j=>specAdj d (children j))

@[reducible] def specFintype : (d : ℕ)→(s : Spec d)→Fintype (verts d s)
  | 0,k=>by change Fintype (Unit⊕Fin k); infer_instance
  | d+1,⟨p,m,children,attach⟩=>by
    change Fintype (Fin (p+1)⊕(Σ j : Fin m,verts d (children j)))
    letI (j : Fin m) : Fintype (verts d (children j)) := specFintype d (children j)
    infer_instance

def specDecEq : (d : ℕ)→(s : Spec d)→DecidableEq (verts d s)
  | 0,k=>by change DecidableEq (Unit⊕Fin k); infer_instance
  | d+1,⟨p,m,children,attach⟩=>by
    change DecidableEq (Fin (p+1)⊕(Σ j : Fin m,verts d (children j)))
    letI (j : Fin m) : DecidableEq (verts d (children j)) := specDecEq d (children j)
    infer_instance

def specLayout : (d : ℕ)→(s : Spec d)→Layout (specAdj d s) (d+2)
  | 0,k=>starLayout k
  | d+1,⟨p,m,children,attach⟩=>by
    let D := fun j : Fin m=>specLayout d (children j)
    let L := (Finset.univ : Finset (Fin m)).sup (fun j=>(D j).len)
    have hL : ∀ j,(D j).len≤L := by
      intro j
      exact Finset.le_sup (f:=fun j=>(D j).len) (Finset.mem_univ j)
    have hB : max 2 ((d+2)+1)=d+1+2 := by omega
    rw [←hB]
    exact glueLayout (fun j=>verts d (children j)) attach
      (fun j=>specRoot d (children j)) D L hL

theorem recursive_pathwidth (d : ℕ) (s : Spec d) :
    @PathDecomp (verts d s) (specFintype d s) (specDecEq d s) (specAdj d s) (d+2) := by
  letI := specFintype d s
  letI := specDecEq d s
  exact layout_decomp (specLayout d s)

theorem four_level_width_five (s : Spec 4) :
    @PathDecomp (verts 4 s) (specFintype 4 s) (specDecEq 4 s) (specAdj 4 s) 6 :=
  recursive_pathwidth 4 s

-- Extend the rooted spine by an initial handle of length H, with the
-- old root at the endpoint of the handle.
def prepend (d : ℕ) (H : ℕ) (s : Spec (d+1)) : Spec (d+1) :=
  match s with
  | ⟨p,m,children,attach⟩=>⟨H+p,m,children,fun j=>⟨H+(attach j).val,by have := (attach j).isLt; omega⟩⟩

def oldEmbed (d H : ℕ) (s : Spec (d+1)) : verts (d+1) s→verts (d+1) (prepend d H s) :=
  match s with
  | ⟨p,m,children,attach⟩=>fun x=>match x with
    | .inl i=>.inl ⟨H+i.val,by have := i.isLt; omega⟩
    | .inr y=>.inr y

def handleVertex (d H : ℕ) (s : Spec (d+1)) (i : Fin H) : verts (d+1) (prepend d H s) :=
  match s with
  | ⟨p,m,children,attach⟩=>.inl ⟨i.val,by have := i.isLt; omega⟩

theorem oldEmbed_injective (d H : ℕ) (s : Spec (d+1)) : Function.Injective (oldEmbed d H s) := by
  rcases s with ⟨p,m,children,attach⟩
  intro x y he
  rcases x with i|x <;> rcases y with j|y
  · have hh : H+i.val=H+j.val := congrArg Fin.val (Sum.inl.inj he)
    exact congrArg Sum.inl (Fin.ext (Nat.add_left_cancel hh))
  · contradiction
  · contradiction
  · exact congrArg Sum.inr (Sum.inr.inj he)

theorem handleVertex_injective (d H : ℕ) (s : Spec (d+1)) : Function.Injective (handleVertex d H s) := by
  rcases s with ⟨p,m,children,attach⟩
  intro x y he
  have hh : x.val=y.val := congrArg (fun z : Fin (H+p+1)=>z.val) (Sum.inl.inj he)
  exact Fin.ext hh

theorem old_handle_disjoint (d H : ℕ) (s : Spec (d+1)) (x : verts (d+1) s) (i : Fin H) :
    oldEmbed d H s x≠handleVertex d H s i := by
  rcases s with ⟨p,m,children,attach⟩
  rcases x with j|x
  · intro he
    have hh : H+j.val=i.val := congrArg Fin.val (Sum.inl.inj he)
    have := i.isLt
    omega
  · intro he
    contradiction

theorem old_edges_preserved (d H : ℕ) (s : Spec (d+1)) (x y : verts (d+1) s) :
    specAdj (d+1) (prepend d H s) (oldEmbed d H s x) (oldEmbed d H s y) ↔ specAdj (d+1) s x y := by
  rcases s with ⟨p,m,children,attach⟩
  rcases x with i|⟨j,x⟩ <;> rcases y with k|⟨k,y⟩ <;>
    simp [specAdj,prepend,oldEmbed,joinAdj,Fin.ext_iff,Nat.add_assoc]

theorem handle_edges (d H : ℕ) (s : Spec (d+1)) (i j : Fin H) :
    specAdj (d+1) (prepend d H s) (handleVertex d H s i) (handleVertex d H s j) ↔
      i.val+1=j.val ∨ j.val+1=i.val := by
  rcases s with ⟨p,m,children,attach⟩
  rfl

theorem handle_cross_edges (d H : ℕ) (s : Spec (d+1)) (x : verts (d+1) s) (i : Fin H) :
    specAdj (d+1) (prepend d H s) (handleVertex d H s i) (oldEmbed d H s x) ↔
    i.val+1=H ∧ x=specRoot (d+1) s := by
  rcases s with ⟨p,m,children,attach⟩
  rcases x with j|⟨j,x⟩
  · change (i.val+1=H+j.val ∨ H+j.val+1=i.val) ↔
      i.val+1=H ∧ (Sum.inl j : Fin (p+1)⊕(Σ j : Fin m,verts d (children j)))=Sum.inl 0
    rw [Sum.inl.injEq,Fin.ext_iff]
    simp only [Fin.val_zero]
    have := i.isLt
    omega
  · constructor
    · intro he
      have h : (⟨i.val,by have := i.isLt; omega⟩ : Fin (H+p+1))=
          ⟨H+(attach j).val,by have := (attach j).isLt; omega⟩ := he.1
      have hh := congrArg Fin.val h
      change i.val=H+(attach j).val at hh
      have := i.isLt
      omega
    · rintro ⟨_,he⟩
      contradiction

theorem handle_exhaustive (d H : ℕ) (s : Spec (d+1)) (x : verts (d+1) (prepend d H s)) :
    (∃ y,oldEmbed d H s y=x) ∨ ∃ i,handleVertex d H s i=x := by
  rcases s with ⟨p,m,children,attach⟩
  rcases x with i|x
  · by_cases hi : i.val<H
    · exact Or.inr ⟨⟨i.val,hi⟩,rfl⟩
    · have hh : i.val-H<p+1 := by have := i.isLt; omega
      refine Or.inl ⟨Sum.inl ⟨i.val-H,hh⟩,congrArg Sum.inl (Fin.ext ?_)⟩
      change H+(i.val-H)=i.val
      omega
  · exact Or.inl ⟨Sum.inr x,rfl⟩

theorem arbitrary_handle_width (d H : ℕ) (s : Spec (d+1)) :
    @PathDecomp (verts (d+1) (prepend d H s)) (specFintype _ _) (specDecEq _ _)
      (specAdj (d+1) (prepend d H s)) (d+3) :=
  recursive_pathwidth _ _

-- Literal depth-two tree with marked leaf and handle.  It has spine
-- [handle, marked leaf, its parent, center].  The b other branch
-- centers carry sizes(j) leaves each; l other leaves share the marked
-- leaf's parent.  Thus the regular source S_t is obtained by taking
-- all sizes=k-1 and l=k-2.
def depthChildren (b l : ℕ) (sizes : Fin b→ℕ) : Fin (b+l)→Spec 0 :=
  fun j=>if hj : j.val<b then sizes ⟨j.val,hj⟩ else (0:ℕ)

def depthAttach (H b l : ℕ) : Fin (b+l)→Fin (H+2+1) :=
  fun j=>if j.val<b then ⟨H+2,by omega⟩ else ⟨H+1,by omega⟩

def depthSpec (H b l : ℕ) (sizes : Fin b→ℕ) : Spec 1 :=
  ⟨H+2,b+l,depthChildren b l sizes,depthAttach H b l⟩

theorem depthSpine_edges (H b l : ℕ) (sizes : Fin b→ℕ) (i j : Fin (H+2+1)) :
    specAdj 1 (depthSpec H b l sizes) (Sum.inl i) (Sum.inl j) ↔
      i.val+1=j.val ∨ j.val+1=i.val := Iff.rfl

theorem depth_other_branch (H b l : ℕ) (sizes : Fin b→ℕ) (j : Fin (b+l)) (hj : j.val<b) :
    depthChildren b l sizes j=sizes ⟨j.val,hj⟩ ∧ (depthAttach H b l j).val=H+2 := by
  simp [depthChildren,depthAttach,hj]

theorem depth_parent_leaf (H b l : ℕ) (sizes : Fin b→ℕ) (j : Fin (b+l)) (hj : ¬j.val<b) :
    depthChildren b l sizes j=(0:ℕ) ∧ (depthAttach H b l j).val=H+1 := by
  simp [depthChildren,depthAttach,hj]

theorem depth_attachment_exact (H b l : ℕ) (sizes : Fin b→ℕ)
    (i : Fin (H+2+1)) (j : Fin (b+l)) (x : verts 0 (depthChildren b l sizes j)) :
    specAdj 1 (depthSpec H b l sizes) (Sum.inl i) (Sum.inr ⟨j,x⟩) ↔
      i=depthAttach H b l j ∧ x=specRoot 0 (depthChildren b l sizes j) := Iff.rfl

theorem exact_depth_tree_width_two (H b l : ℕ) (sizes : Fin b→ℕ) :
    @PathDecomp (verts 1 (depthSpec H b l sizes)) (specFintype _ _) (specDecEq _ _)
      (specAdj 1 (depthSpec H b l sizes)) 3 :=
  recursive_pathwidth 1 _

-- A single-root final assembly over level-three handled gadgets has
-- exactly the source's fourth-level upper bound.
def finalAssembly (m : ℕ) (children : Fin m→Spec 3) : Spec 4 :=
  ⟨0,m,children,fun _=>0⟩

theorem final_assembly_width_five (m : ℕ) (children : Fin m→Spec 3) :
    @PathDecomp (verts 4 (finalAssembly m children)) (specFintype _ _) (specDecEq _ _)
      (specAdj 4 (finalAssembly m children)) 6 := four_level_width_five _

-- A singleton can be used at any recursive level, without adding edges.
def singletonSpec : (d : ℕ)→Spec d
  | 0=>(0:ℕ)
  | _+1=>⟨0,0,fun j=>Fin.elim0 j,fun j=>Fin.elim0 j⟩

theorem singleton_vertices (d : ℕ) (x : verts d (singletonSpec d)) :
    x=specRoot d (singletonSpec d) := by
  cases d with
  | zero =>
    rcases x with ⟨⟩|i
    · rfl
    · exact Fin.elim0 i
  | succ d =>
    rcases x with i|⟨j,x⟩
    · exact congrArg Sum.inl (Fin.ext (by have := i.isLt; omega))
    · exact Fin.elim0 j

theorem singleton_edgeless (d : ℕ) (x y : verts d (singletonSpec d)) :
    ¬specAdj d (singletonSpec d) x y := by
  rw [singleton_vertices d x,singleton_vertices d y]
  cases d <;> simp [specAdj,singletonSpec,specRoot,starAdj,joinAdj]

-- Residual stars can be represented at each higher level.
def starAt (d k : ℕ) : Spec (d+1) :=
  ⟨0,k,fun _=>singletonSpec d,fun _=>0⟩

def starAtMap (d k : ℕ) : Unit⊕Fin k→verts (d+1) (starAt d k)
  | .inl _=>.inl 0
  | .inr j=>.inr ⟨j,specRoot d (singletonSpec d)⟩

theorem starAtMap_bijective (d k : ℕ) : Function.Bijective (starAtMap d k) := by
  constructor
  · intro x y he
    rcases x with ⟨⟩|i <;> rcases y with ⟨⟩|j
    · rfl
    · contradiction
    · contradiction
    · exact congrArg Sum.inr (congrArg Sigma.fst (Sum.inr.inj he))
  · intro x
    rcases x with i|⟨j,y⟩
    · exact ⟨Sum.inl (),congrArg Sum.inl (Fin.ext (by have := i.isLt; omega))⟩
    · rw [singleton_vertices d y]
      exact ⟨Sum.inr j,rfl⟩

theorem starAt_edges (d k : ℕ) (x y : Unit⊕Fin k) :
    specAdj (d+1) (starAt d k) (starAtMap d k x) (starAtMap d k y) ↔ starAdj k x y := by
  rcases x with ⟨⟩|i <;> rcases y with ⟨⟩|j
  · simp [specAdj,starAt,starAtMap,joinAdj,starAdj]
  · exact ⟨fun _=>trivial,fun _=>⟨rfl,rfl⟩⟩
  · exact ⟨fun _=>trivial,fun _=>⟨rfl,rfl⟩⟩
  · constructor
    · rintro ⟨e,he⟩
      subst j
      exact singleton_edgeless d _ _ he
    · exact False.elim

-- Exact source topology schema: the initial/final S_i remnants are
-- stars, attached S_j with private paths are marked-depth trees with
-- handles, and the next level attaches handled T_i to the spine.
structure DepthData where
  H : ℕ
  b : ℕ
  l : ℕ
  sizes : Fin b→ℕ

def DepthData.tree (D : DepthData) : Spec 1 := depthSpec D.H D.b D.l D.sizes

structure SecondData where
  p : ℕ
  r : ℕ
  s : ℕ
  residual : Fin r→ℕ
  side : Fin s→DepthData
  attach : Fin (r+s)→Fin (p+1)

def SecondData.children (D : SecondData) (j : Fin (D.r+D.s)) : Spec 1 :=
  if hj : j.val<D.r then starAt 0 (D.residual ⟨j.val,hj⟩)
  else (D.side ⟨j.val-D.r,by have := j.isLt; omega⟩).tree

def SecondData.tree (D : SecondData) : Spec 2 :=
  ⟨D.p,D.r+D.s,D.children,D.attach⟩

theorem second_tree_width_three (D : SecondData) :
    @PathDecomp (verts 2 D.tree) (specFintype _ _) (specDecEq _ _) (specAdj 2 D.tree) 4 :=
  recursive_pathwidth 2 _

-- T_k is the exceptional unextended S_k.  Promote its residual
-- stars by their actual bijective star embeddings, keeping its spine.
def promoteOne (s : Spec 1) : Spec 2 :=
  match s with
  | ⟨p,m,child,attach⟩=>⟨p,m,fun j=>starAt 0 (child j),attach⟩

def promoteOneMap (s : Spec 1) : verts 1 s→verts 2 (promoteOne s) :=
  match s with
  | ⟨_,_,child,_⟩=>fun x=>match x with
    | .inl i=>.inl i
    | .inr ⟨j,y⟩=>.inr ⟨j,starAtMap 0 (child j) y⟩

theorem promoteOneMap_bijective (s : Spec 1) : Function.Bijective (promoteOneMap s) := by
  rcases s with ⟨p,m,child,attach⟩
  constructor
  · intro x y he
    rcases x with i|⟨j,x⟩ <;> rcases y with k|⟨k,y⟩
    · exact congrArg Sum.inl (Sum.inl.inj he)
    · contradiction
    · contradiction
    · have hh := Sum.inr.inj he
      have hj : j=k := congrArg Sigma.fst hh
      subst k
      have hh' : starAtMap 0 (child j) x=starAtMap 0 (child j) y := by
        exact eq_of_heq (Sigma.mk.inj hh).2
      have hxy := (starAtMap_bijective 0 (child j)).1 hh'
      subst y
      rfl
  · intro x
    rcases x with i|⟨j,x⟩
    · exact ⟨Sum.inl i,rfl⟩
    · obtain ⟨y,hy⟩ := (starAtMap_bijective 0 (child j)).2 x
      exact ⟨Sum.inr ⟨j,y⟩,congrArg Sum.inr (congrArg (Sigma.mk j) hy)⟩

theorem promoteOne_root (s : Spec 1) :
    promoteOneMap s (specRoot 1 s)=specRoot 2 (promoteOne s) := by rcases s with ⟨p,m,child,attach⟩; rfl

theorem promoteOne_edges (s : Spec 1) (x y : verts 1 s) :
    specAdj 2 (promoteOne s) (promoteOneMap s x) (promoteOneMap s y) ↔ specAdj 1 s x y := by
  rcases s with ⟨p,m,child,attach⟩
  rcases x with i|⟨j,x⟩ <;> rcases y with k|⟨k,y⟩
  · rfl
  · change (i=attach k ∧ starAtMap 0 (child k) y=starAtMap 0 (child k) (specRoot 0 (child k))) ↔
      i=attach k ∧ y=specRoot 0 (child k)
    exact and_congr_right (fun _=>⟨fun he=>(starAtMap_bijective 0 (child k)).1 he,congrArg _⟩)
  · change (k=attach j ∧ starAtMap 0 (child j) x=starAtMap 0 (child j) (specRoot 0 (child j))) ↔
      k=attach j ∧ x=specRoot 0 (child j)
    exact and_congr_right (fun _=>⟨fun he=>(starAtMap_bijective 0 (child j)).1 he,congrArg _⟩)
  · constructor
    · rintro ⟨e,he⟩
      subst k
      exact ⟨rfl,(starAt_edges 0 (child j) x y).1 he⟩
    · rintro ⟨e,he⟩
      subst k
      exact ⟨rfl,(starAt_edges 0 (child j) x y).2 he⟩

def secondGadgetTree (D : SecondData⊕DepthData) : Spec 2 :=
  match D with
  | .inl T=>T.tree
  | .inr S=>promoteOne S.tree

structure ThirdData where
  p : ℕ
  r : ℕ
  s : ℕ
  residual : Fin r→ℕ
  side : Fin s→(SecondData⊕DepthData)
  handles : Fin s→ℕ
  attach : Fin (r+s)→Fin (p+1)

def ThirdData.children (D : ThirdData) (j : Fin (D.r+D.s)) : Spec 2 :=
  if hj : j.val<D.r then starAt 1 (D.residual ⟨j.val,hj⟩)
  else let i : Fin D.s := ⟨j.val-D.r,by have := j.isLt; omega⟩
       prepend 1 (D.handles i) (secondGadgetTree (D.side i))

def ThirdData.tree (D : ThirdData) : Spec 3 :=
  ⟨D.p,D.r+D.s,D.children,D.attach⟩

theorem third_tree_width_four (D : ThirdData) :
    @PathDecomp (verts 3 D.tree) (specFintype _ _) (specDecEq _ _) (specAdj 3 D.tree) 5 :=
  recursive_pathwidth 3 _

def sourceSchema (m : ℕ) (D : Fin m→ThirdData) (H : Fin m→ℕ) : Spec 4 :=
  finalAssembly m (fun j=>prepend 2 (H j) (D j).tree)

theorem source_schema_width_five (m : ℕ) (D : Fin m→ThirdData) (H : Fin m→ℕ) :
    @PathDecomp (verts 4 (sourceSchema m D H)) (specFintype _ _) (specDecEq _ _)
      (specAdj 4 (sourceSchema m D H)) 6 := four_level_width_five _

-- Explicit source regular depth-two parameters (t-1 branch centers,
-- k-1 leaves at each); the marked leaf lies at depth two.
def regularSourceS (t k H : ℕ) : Spec 1 :=
  depthSpec H (t-2) (k-2) (fun _=>k-1)

theorem regular_source_S_width_two (t k H : ℕ) :
    @PathDecomp (verts 1 (regularSourceS t k H)) (specFintype _ _) (specDecEq _ _)
      (specAdj 1 (regularSourceS t k H)) 3 := recursive_pathwidth 1 _

end Recursive

-- Restrict a decomposition to a subgraph or pull it back along an
-- injective edge-preserving relabelling; no inducedness assumption.
def pullLayout {X : Type*} {rel : X→X→Prop} (D : Layout adj B)
    (f : X→V) (hf : Function.Injective f) (he : ∀ x y,rel x y→adj (f x) (f y)) : Layout rel B where
  len := D.len
  lo := D.lo ∘ f
  hi := D.hi ∘ f
  slot := D.slot ∘ f
  lo_le := fun x=>D.lo_le (f x)
  hi_le := fun x=>D.hi_le (f x)
  slot_le := fun x=>D.slot_le (f x)
  edge := fun x y h=>D.edge _ _ (he x y h)
  separate := fun x y h1 h2 h3=>hf (D.separate (f x) (f y) h1 h2 h3)

theorem subgraph_pathwidth {X : Type*} [Fintype X] [DecidableEq X] {rel : X→X→Prop}
    (D : Layout adj B) (f : X→V) (hf : Function.Injective f)
    (he : ∀ x y,rel x y→adj (f x) (f y)) : PathDecomp rel B :=
  layout_decomp (pullLayout D f hf he)

end PackingPW

#print axioms PackingPW.bag_card
#print axioms PackingPW.vertex_coverage
#print axioms PackingPW.edge_coverage
#print axioms PackingPW.contiguous_bags
#print axioms PackingPW.layout_decomp
#print axioms PackingPW.stride_pos
#print axioms PackingPW.offset_gt_spine
#print axioms PackingPW.offset_end_before_spine
#print axioms PackingPW.spine_order
#print axioms PackingPW.spine_strict
#print axioms PackingPW.same_spine_of_interior_overlap
#print axioms PackingPW.component_blocks_disjoint
#print axioms PackingPW.component_slot_avoids
#print axioms PackingPW.component_slot_inj
#print axioms PackingPW.join_lo_le
#print axioms PackingPW.join_hi_bound
#print axioms PackingPW.join_slot_bound
#print axioms PackingPW.join_edge
#print axioms PackingPW.join_separate
#print axioms PackingPW.recursive_pathwidth
#print axioms PackingPW.four_level_width_five
#print axioms PackingPW.oldEmbed_injective
#print axioms PackingPW.handleVertex_injective
#print axioms PackingPW.old_handle_disjoint
#print axioms PackingPW.old_edges_preserved
#print axioms PackingPW.handle_edges
#print axioms PackingPW.handle_cross_edges
#print axioms PackingPW.handle_exhaustive
#print axioms PackingPW.arbitrary_handle_width
#print axioms PackingPW.depthSpine_edges
#print axioms PackingPW.depth_other_branch
#print axioms PackingPW.depth_parent_leaf
#print axioms PackingPW.depth_attachment_exact
#print axioms PackingPW.exact_depth_tree_width_two
#print axioms PackingPW.final_assembly_width_five
#print axioms PackingPW.singleton_vertices
#print axioms PackingPW.singleton_edgeless
#print axioms PackingPW.starAtMap_bijective
#print axioms PackingPW.starAt_edges
#print axioms PackingPW.second_tree_width_three
#print axioms PackingPW.promoteOneMap_bijective
#print axioms PackingPW.promoteOne_root
#print axioms PackingPW.promoteOne_edges
#print axioms PackingPW.third_tree_width_four
#print axioms PackingPW.source_schema_width_five
#print axioms PackingPW.regular_source_S_width_two
#print axioms PackingPW.subgraph_pathwidth
