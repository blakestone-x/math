import SimpleInflation
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.CardEmbedding

noncomputable section
namespace FringeSurgery
open SimpleInflation
open scoped BigOperators

-- A terminal mark suppresses all descendant marking; branches may mark
-- independent child fringes. Thus this is the disjoint (antichain) model.
inductive Marked : Tree → Type
  | ordinaryLeaf : Marked .leaf
  | here (T : Tree) : Marked T
  | branch (r : ℕ) (α : Equiv.Perm (Fin r)) (child : Fin r → Tree)
      (mark : ∀ i, Marked (child i)) : Marked (.node r α child)

-- A decorated tree stores the entire fringe at a terminal marked node.
inductive Decorated : Type
  | ordinaryLeaf : Decorated
  | marked (T : Tree) : Decorated
  | branch (r : ℕ) (α : Equiv.Perm (Fin r)) (child : Fin r → Decorated) : Decorated

def Decorated.flatten : Decorated → Tree
  | .ordinaryLeaf => .leaf
  | .marked T => T
  | .branch r α child => .node r α (fun i => (child i).flatten)

def Decorated.marking : (D : Decorated) → Marked D.flatten
  | .ordinaryLeaf => .ordinaryLeaf
  | .marked T => .here T
  | .branch r α child => .branch r α _ (fun i => (child i).marking)

def Marked.decorate : {T : Tree} → Marked T → Decorated
  | _, .ordinaryLeaf => .ordinaryLeaf
  | _, .here T => .marked T
  | _, .branch r α _ mark => .branch r α (fun i => (mark i).decorate)

theorem decorate_flatten (D : Decorated) :
    D.marking.decorate = D := by
  induction D with
  | ordinaryLeaf => rfl
  | marked T => rfl
  | branch r α child IH =>
    change Decorated.branch r α (fun i => (child i).marking.decorate) =
      Decorated.branch r α child
    congr
    funext i
    exact IH i

theorem flatten_decorate_marking {T : Tree} (m : Marked T) :
    (⟨m.decorate.flatten,m.decorate.marking⟩ : Σ T, Marked T) = ⟨T,m⟩ := by
  induction m with
  | ordinaryLeaf => rfl
  | here T => rfl
  | branch r α child mark IH =>
    let g : (Fin r → Σ T, Marked T) → Σ T, Marked T :=
      fun s => ⟨SimpleInflation.Tree.node r α (fun i => (s i).1),
        Marked.branch r α _ (fun i => (s i).2)⟩
    have h : (fun i : Fin r => (⟨(mark i).decorate.flatten,(mark i).decorate.marking⟩ : Σ T, Marked T)) =
        (fun i => ⟨child i,mark i⟩) := funext IH
    exact congrArg g h

def decoratedEquiv : Decorated ≃ Σ T, Marked T where
  toFun D := ⟨D.flatten,D.marking⟩
  invFun p := p.2.decorate
  left_inv := decorate_flatten
  right_inv p := flatten_decorate_marking p.2

-- Skeleton with distinct holes, carrying no inserted subtree data.
inductive Skeleton : Type
  | ordinaryLeaf : Skeleton
  | hole : Skeleton
  | branch (r : ℕ) (α : Equiv.Perm (Fin r)) (child : Fin r → Skeleton) : Skeleton

def Filled : Skeleton → Type
  | .ordinaryLeaf => Unit
  | .hole => Tree
  | .branch _ _ child => ∀ i, Filled (child i)

def unpack : Decorated → Σ S : Skeleton, Filled S
  | .ordinaryLeaf => ⟨.ordinaryLeaf,()⟩
  | .marked T => ⟨.hole,T⟩
  | .branch r α child =>
    let data := fun i => unpack (child i)
    ⟨.branch r α (fun i => (data i).1),fun i => (data i).2⟩

def pack : (S : Skeleton) → Filled S → Decorated
  | .ordinaryLeaf, _ => .ordinaryLeaf
  | .hole, T => .marked T
  | .branch r α child, f => .branch r α (fun i => pack (child i) (f i))

theorem pack_unpack (D : Decorated) : pack (unpack D).1 (unpack D).2 = D := by
  induction D with
  | ordinaryLeaf => rfl
  | marked T => rfl
  | branch r α child IH =>
    change Decorated.branch r α (fun i => pack (unpack (child i)).1 (unpack (child i)).2) =
      Decorated.branch r α child
    congr
    funext i
    exact IH i

theorem unpack_pack (S : Skeleton) (f : Filled S) : unpack (pack S f) = ⟨S,f⟩ := by
  induction S with
  | ordinaryLeaf => cases f; rfl
  | hole => rfl
  | branch r α child IH =>
    let g : (Fin r → Σ S : Skeleton, Filled S) → Σ S : Skeleton, Filled S :=
      fun d => ⟨.branch r α (fun i => (d i).1),fun i => (d i).2⟩
    have h : (fun i => unpack (pack (child i) (f i))) =
        (fun i => ⟨child i,f i⟩) := funext (fun i => IH i (f i))
    exact congrArg g h

def fillEquiv : Decorated ≃ Σ S : Skeleton, Filled S where
  toFun := unpack
  invFun p := pack p.1 p.2
  left_inv := pack_unpack
  right_inv p := unpack_pack p.1 p.2

def surgeryEquiv : (Σ T, Marked T) ≃ Σ S, Filled S :=
  decoratedEquiv.symm.trans fillEquiv

def Skeleton.erase : Skeleton → Tree
  | .ordinaryLeaf => .leaf
  | .hole => .leaf
  | .branch r α child => .node r α (fun i => (child i).erase)

def Holes : Skeleton → Type
  | .ordinaryLeaf => Empty
  | .hole => Unit
  | .branch _ _ child => Σ i, Holes (child i)

@[reducible] def holeFintype : (S : Skeleton) → Fintype (Holes S)
  | .ordinaryLeaf => inferInstanceAs (Fintype Empty)
  | .hole => inferInstanceAs (Fintype Unit)
  | .branch _ _ child => by
    letI : ∀ i, Fintype (Holes (child i)) := fun i => holeFintype (child i)
    exact inferInstanceAs (Fintype (Σ i, Holes (child i)))

instance (S : Skeleton) : Fintype (Holes S) := holeFintype S

def attach : (S : Skeleton) → Filled S ≃ (Holes S → Tree)
  | .ordinaryLeaf => {
    toFun := fun _ h => Empty.elim h
    invFun := fun _ => ()
    left_inv := fun f => by cases f; rfl
    right_inv := fun f => funext (fun h => Empty.elim h) }
  | .hole => {
    toFun := fun T _ => T
    invFun := fun f => f ()
    left_inv := fun _ => rfl
    right_inv := fun f => funext (fun h => by cases h; rfl) }
  | .branch _ _ child => {
    toFun := fun f p => attach (child p.1) (f p.1) p.2
    invFun := fun f i => (attach (child i)).symm (fun h => f ⟨i,h⟩)
    left_inv := fun f => funext (fun i => (attach (child i)).symm_apply_apply (f i))
    right_inv := fun f => funext (fun p => by
      rcases p with ⟨i,h⟩
      exact congrFun ((attach (child i)).apply_symm_apply (fun h => f ⟨i,h⟩)) h) }

def holeAssignmentEquiv : (Σ T, Marked T) ≃ Σ S : Skeleton, Holes S → Tree :=
  surgeryEquiv.trans (Equiv.sigmaCongrRight attach)


theorem size_surgery (S : Skeleton) (f : Filled S) :
    (pack S f).flatten.eval.1 + Fintype.card (Holes S) =
      S.erase.eval.1 + ∑ h : Holes S, ((attach S f h).eval).1 := by
  classical
  induction S with
  | ordinaryLeaf =>
    change 1 + Fintype.card Empty = 1 + ∑ h : Empty, _
    simp
  | hole =>
    change f.eval.1 + Fintype.card Unit = 1 + ∑ h : Unit, f.eval.1
    simp [Nat.add_comm]
  | branch r α child IH =>
    change (∑ i, (pack (child i) (f i)).flatten.eval.1) +
      Fintype.card (Σ i, Holes (child i)) =
      (∑ i, (child i).erase.eval.1) +
        ∑ h : (Σ i, Holes (child i)), ((attach (child h.1) (f h.1) h.2).eval).1
    rw [Fintype.card_sigma,Fintype.sum_sigma,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun i _ => IH i (f i))

theorem hole_card_le_leaves (S : Skeleton) : Fintype.card (Holes S) ≤ S.erase.eval.1 := by
  classical
  induction S with
  | ordinaryLeaf =>
    change Fintype.card Empty ≤ 1
    simp
  | hole =>
    change Fintype.card Unit ≤ 1
    simp
  | branch r α child IH =>
    change Fintype.card (Σ i, Holes (child i)) ≤ ∑ i, (child i).erase.eval.1
    rw [Fintype.card_sigma]
    exact Finset.sum_le_sum (fun i _ => IH i)

theorem surgery_size_exact (S : Skeleton) (f : Filled S) :
    S.erase.eval.1 =
      (pack S f).flatten.eval.1 -
        (∑ h : Holes S, ((attach S f h).eval).1) + Fintype.card (Holes S) := by
  have h := size_surgery S f
  have hh := hole_card_le_leaves S
  omega

def RootPlus : Tree → Prop
  | .leaf => False
  | .node _ α _ => StrictMono α

def RootMinus : Tree → Prop
  | .leaf => False
  | .node _ α _ => StrictAnti α

variable (Allowed : ∀ r : ℕ, Equiv.Perm (Fin r) → Prop)

def Canonical : Tree → Prop
  | .leaf => True
  | .node r α child => 2 ≤ r ∧
      (StrictMono α ∨ StrictAnti α ∨ (4 ≤ r ∧ Allowed r α ∧ Simple α)) ∧
      ∀ i, Canonical (child i) ∧
        (StrictMono α → ¬RootPlus (child i)) ∧ (StrictAnti α → ¬RootMinus (child i))

def Good (T : Tree) : Prop :=
  Canonical Allowed T ∧ ¬RootPlus T ∧ ¬RootMinus T

theorem rootPlus_surgery (S : Skeleton) (f : Filled S)
    (h : ∀ h : Holes S, Good Allowed (attach S f h)) :
    RootPlus (pack S f).flatten ↔ RootPlus S.erase := by
  cases S with
  | ordinaryLeaf => rfl
  | hole => exact iff_false_intro (h ()).2.1
  | branch r α child => rfl

theorem rootMinus_surgery (S : Skeleton) (f : Filled S)
    (h : ∀ h : Holes S, Good Allowed (attach S f h)) :
    RootMinus (pack S f).flatten ↔ RootMinus S.erase := by
  cases S with
  | ordinaryLeaf => rfl
  | hole => exact iff_false_intro (h ()).2.2
  | branch r α child => rfl

theorem canonical_surgery (S : Skeleton) (f : Filled S)
    (h : ∀ h : Holes S, Good Allowed (attach S f h)) :
    Canonical Allowed (pack S f).flatten ↔ Canonical Allowed S.erase := by
  induction S with
  | ordinaryLeaf => rfl
  | hole => exact iff_true_intro (h ()).1
  | branch r α child IH =>
    have hc : ∀ i (h' : Holes (child i)), Good Allowed (attach (child i) (f i) h') :=
      fun i h' => h ⟨i,h'⟩
    simp only [pack,Decorated.flatten,Skeleton.erase,Canonical]
    constructor <;> rintro ⟨hr,hα,hm⟩ <;> refine ⟨hr,hα,fun i => ?_⟩
    · have hh := hm i
      rwa [IH i (f i) (hc i),rootPlus_surgery Allowed (child i) (f i) (hc i),
        rootMinus_surgery Allowed (child i) (f i) (hc i)] at hh
    · rw [IH i (f i) (hc i),rootPlus_surgery Allowed (child i) (f i) (hc i),
        rootMinus_surgery Allowed (child i) (f i) (hc i)]
      exact hm i

theorem simple_root_good {r : ℕ} (α : Equiv.Perm (Fin r)) (child : Fin r → Tree)
    (hr : 4 ≤ r) (hs : Simple α) (hc : Canonical Allowed (.node r α child)) :
    Good Allowed (.node r α child) :=
  ⟨hc,simple_not_strictMono hs (by omega),simple_not_strictAnti hs (by omega)⟩


def Leaves : Tree → Type
  | .leaf => Unit
  | .node _ _ child => Σ i, Leaves (child i)

@[reducible] def leafFintype : (T : Tree) → Fintype (Leaves T)
  | .leaf => inferInstanceAs (Fintype Unit)
  | .node _ _ child => by
    letI : ∀ i, Fintype (Leaves (child i)) := fun i => leafFintype (child i)
    exact inferInstanceAs (Fintype (Σ i, Leaves (child i)))

instance (T : Tree) : Fintype (Leaves T) := leafFintype T

theorem leaf_card (T : Tree) : Fintype.card (Leaves T) = T.eval.1 := by
  induction T with
  | leaf => rfl
  | node r α child IH =>
    change Fintype.card (Σ i, Leaves (child i)) = ∑ i, (child i).eval.1
    rw [Fintype.card_sigma]
    exact Finset.sum_congr rfl (fun i _ => IH i)

def Skeleton.color : (S : Skeleton) → Leaves S.erase → Bool
  | .ordinaryLeaf => fun _ => false
  | .hole => fun _ => true
  | .branch _ _ child => fun x => (child x.1).color x.2

def fromColor : (T : Tree) → (Leaves T → Bool) → Skeleton
  | .leaf, b => if b () then .hole else .ordinaryLeaf
  | .node r α child, b => .branch r α (fun i => fromColor (child i) (fun x => b ⟨i,x⟩))

theorem fromColor_color (S : Skeleton) : fromColor S.erase S.color = S := by
  induction S with
  | ordinaryLeaf => rfl
  | hole => rfl
  | branch r α child IH =>
    change Skeleton.branch r α (fun i => fromColor (child i).erase (child i).color) =
      Skeleton.branch r α child
    congr
    funext i
    exact IH i

theorem color_fromColor (T : Tree) (b : Leaves T → Bool) :
    (⟨(fromColor T b).erase,(fromColor T b).color⟩ : Σ T, Leaves T → Bool) = ⟨T,b⟩ := by
  induction T with
  | leaf =>
    have h : b = fun _ => b () := by funext x; cases x; rfl
    rw [h]
    cases b () <;> rfl
  | node r α child IH =>
    let g : (Fin r → Σ T : Tree, Leaves T → Bool) → Σ T : Tree, Leaves T → Bool :=
      fun d => ⟨.node r α (fun i => (d i).1),fun x => (d x.1).2 x.2⟩
    have h : (fun i : Fin r => (⟨(fromColor (child i) (fun x => b ⟨i,x⟩)).erase,
          (fromColor (child i) (fun x => b ⟨i,x⟩)).color⟩ : Σ T : Tree, Leaves T → Bool)) =
        (fun i => ⟨child i,fun x => b ⟨i,x⟩⟩) := funext (fun i => IH i _)
    exact congrArg g h

def colorEquiv : Skeleton ≃ Σ T : Tree, Leaves T → Bool where
  toFun S := ⟨S.erase,S.color⟩
  invFun p := fromColor p.1 p.2
  left_inv := fromColor_color
  right_inv p := color_fromColor p.1 p.2

def holeToLeaf : (S : Skeleton) → Holes S → Leaves S.erase
  | .ordinaryLeaf => fun h => Empty.elim h
  | .hole => id
  | .branch _ _ child => fun h => ⟨h.1,holeToLeaf (child h.1) h.2⟩

theorem hole_color (S : Skeleton) (h : Holes S) : S.color (holeToLeaf S h)=true := by
  induction S with
  | ordinaryLeaf => exact Empty.elim h
  | hole => rfl
  | branch r α child IH =>
    exact IH h.1 h.2

theorem holeToLeaf_injective (S : Skeleton) : Function.Injective (holeToLeaf S) := by
  induction S with
  | ordinaryLeaf => intro h; exact Empty.elim h
  | hole => exact Function.injective_id
  | branch r α child IH =>
    intro a b h
    rcases a with ⟨i,x⟩
    rcases b with ⟨j,y⟩
    have he := congrArg Sigma.fst h
    change i=j at he
    subst j
    have hh := (Sigma.ext_iff.mp h).2
    exact congrArg (Sigma.mk i) (IH i (eq_of_heq hh))

theorem holeToLeaf_surj_color (S : Skeleton) (x : Leaves S.erase) (hx : S.color x=true) :
    ∃ h : Holes S, holeToLeaf S h=x := by
  induction S with
  | ordinaryLeaf => contradiction
  | hole => exact ⟨x,rfl⟩
  | branch r α child IH =>
    rcases x with ⟨i,x⟩
    obtain ⟨h,hh⟩ := IH i x hx
    exact ⟨⟨i,h⟩,congrArg (Sigma.mk i) hh⟩

def holeColorEquiv (S : Skeleton) : Holes S ≃ {x : Leaves S.erase // S.color x=true} :=
  Equiv.ofBijective (fun h => ⟨holeToLeaf S h,hole_color S h⟩)
    ⟨fun a b h => holeToLeaf_injective S (congrArg Subtype.val h),
      fun x => by
        obtain ⟨h,hh⟩ := holeToLeaf_surj_color S x.val x.property
        exact ⟨h,Subtype.ext hh⟩⟩


def orderedColorMap {X : Type} (r : ℕ)
    (p : Σ b : X → Bool, Fin r ≃ {x : X // b x=true}) : Fin r ↪ X :=
  p.2.toEmbedding.trans (Function.Embedding.subtype _)

theorem orderedColor_range {X : Type} (r : ℕ)
    (p : Σ b : X → Bool, Fin r ≃ {x : X // b x=true}) (x : X) :
    p.1 x=true ↔ x ∈ Set.range (orderedColorMap r p) := by
  constructor
  · intro hx
    let z : {x : X // p.1 x=true} := ⟨x,hx⟩
    exact ⟨p.2.symm z, congrArg Subtype.val (p.2.apply_symm_apply z)⟩
  · rintro ⟨i,rfl⟩
    exact (p.2 i).property

theorem orderedColor_inj {X : Type} (r : ℕ) : Function.Injective (orderedColorMap (X:=X) r) := by
  intro a b h
  rcases a with ⟨a,ea⟩
  rcases b with ⟨b,eb⟩
  have hb : a=b := by
    funext x
    have he := (orderedColor_range r ⟨a,ea⟩ x).trans
      (h ▸ (orderedColor_range r ⟨b,eb⟩ x).symm)
    cases ha : a x <;> cases hb : b x <;> simp_all
  subst b
  have he : ea=eb := by
    ext i
    exact congrArg (fun f : Fin r ↪ X => f i) h
  subst eb
  rfl

theorem orderedColor_surj {X : Type} (r : ℕ) : Function.Surjective (orderedColorMap (X:=X) r) := by
  classical
  intro f
  let b : X → Bool := fun x => decide (x ∈ Set.range f)
  let e : Fin r ≃ {x : X // b x=true} :=
    (Equiv.ofInjective f f.injective).trans
      (Equiv.subtypeEquivRight (fun x => by simp [b]))
  refine ⟨⟨b,e⟩,?_⟩
  ext i
  rfl

def orderedColorEquiv (X : Type) (r : ℕ) :
    (Σ b : X → Bool, Fin r ≃ {x : X // b x=true}) ≃ (Fin r ↪ X) :=
  Equiv.ofBijective (orderedColorMap r) ⟨orderedColor_inj r,orderedColor_surj r⟩

def orderedSkeletonEquiv (r : ℕ) :
    (Σ S : Skeleton, Fin r ≃ Holes S) ≃ (Σ T : Tree, Fin r ↪ Leaves T) :=
  (Equiv.sigmaCongr colorEquiv (fun S => Equiv.equivCongr (Equiv.refl _) (holeColorEquiv S))).trans
    ((Equiv.sigmaAssoc (fun T b => Fin r ≃ {x : Leaves T // b x=true})).trans
      (Equiv.sigmaCongrRight (fun T => orderedColorEquiv (Leaves T) r)))

theorem orderedSkeleton_tree (r : ℕ) (S : Skeleton) (e : Fin r ≃ Holes S) :
    (orderedSkeletonEquiv r ⟨S,e⟩).1 = S.erase := rfl

theorem ordered_leaf_count (T : Tree) (r : ℕ) :
    Fintype.card (Fin r ↪ Leaves T) = T.eval.1.descFactorial r := by
  classical
  rw [Fintype.card_embedding_eq,leaf_card,Fintype.card_fin]


def reorderAssignments (S : Skeleton) (r : ℕ) :
    (Σ _f : Holes S → Tree, Fin r ≃ Holes S) ≃ (Σ _e : Fin r ≃ Holes S, Fin r → Tree) where
  toFun p := ⟨p.2,p.1 ∘ p.2⟩
  invFun p := ⟨p.2 ∘ p.1.symm,p.1⟩
  left_inv p := by
    rcases p with ⟨f,e⟩
    have h : (f ∘ e) ∘ e.symm = f := by funext i; simp
    change (⟨(f ∘ e) ∘ e.symm,e⟩ : Σ f : Holes S → Tree, Fin r ≃ Holes S) = ⟨f,e⟩
    exact Sigma.ext h (heq_of_eq rfl)
  right_inv p := by
    rcases p with ⟨e,f⟩
    have h : (f ∘ e.symm) ∘ e = f := by funext i; simp
    exact congrArg (Sigma.mk e) h

def OrderedMarked (r : ℕ) :=
  Σ p : (Σ T : Tree, Marked T), Fin r ≃ Holes (holeAssignmentEquiv p).1

def OrderedFilled (r : ℕ) :=
  Σ S : Skeleton, Σ _e : Fin r ≃ Holes S, Fin r → Tree

def orderedSurgery (r : ℕ) : OrderedMarked r ≃ OrderedFilled r :=
  (Equiv.sigmaCongr holeAssignmentEquiv (fun _ => Equiv.refl _)).trans
    ((Equiv.sigmaAssoc (fun S _ => Fin r ≃ Holes S)).trans
      (Equiv.sigmaCongrRight (fun S => reorderAssignments S r)))

def OrderedData (r : ℕ) :=
  Σ T : Tree, Σ _e : Fin r ↪ Leaves T, Fin r → Tree

def orderedDataEquiv (r : ℕ) : OrderedFilled r ≃ OrderedData r :=
  (Equiv.sigmaAssoc (fun _ _ => Fin r → Tree)).symm.trans
    ((Equiv.sigmaCongr (orderedSkeletonEquiv r) (fun _ => Equiv.refl _)).trans
      (Equiv.sigmaAssoc (fun _ _ => Fin r → Tree)))

theorem orderedData_tree {r : ℕ} (p : OrderedFilled r) :
    (orderedDataEquiv r p).1 = p.1.erase := rfl

theorem orderedData_fills {r : ℕ} (p : OrderedFilled r) :
    (orderedDataEquiv r p).2.2 = p.2.2 := rfl

def orderedOriginal (r : ℕ) (p : OrderedFilled r) : Tree := (orderedSurgery r).symm p |>.1.1

theorem orderedOriginal_eq {r : ℕ} (p : OrderedFilled r) :
    orderedOriginal r p = (pack p.1 ((attach p.1).symm (p.2.2 ∘ p.2.1.symm))).flatten := rfl

theorem ordered_size {r : ℕ} (p : OrderedFilled r) :
    (orderedOriginal r p).eval.1 + r =
      p.1.erase.eval.1 + ∑ i : Fin r, (p.2.2 i).eval.1 := by
  classical
  have h := size_surgery p.1 ((attach p.1).symm (p.2.2 ∘ p.2.1.symm))
  have hc : Fintype.card (Holes p.1) = r := by
    rw [← Fintype.card_congr p.2.1,Fintype.card_fin]
  rw [hc] at h
  rw [Equiv.apply_symm_apply] at h
  have he : (∑ h : Holes p.1, (p.2.2 (p.2.1.symm h)).eval.1) =
      ∑ i : Fin r, (p.2.2 i).eval.1 := Equiv.sum_comp p.2.1.symm (fun i => (p.2.2 i).eval.1)
  simp only [Function.comp_apply] at h
  rw [he] at h
  exact h

theorem ordered_size_fixed {r m : ℕ} (q : Fin r → ℕ) (hq : ∑ i, q i ≤ m)
    (p : OrderedFilled r) (hp : ∀ i, (p.2.2 i).eval.1=q i) :
    (orderedOriginal r p).eval.1=m ↔ p.1.erase.eval.1=m-(∑ i,q i)+r := by
  have h := ordered_size p
  simp_rw [hp] at h
  omega

theorem ordered_canonical {r : ℕ} (p : OrderedFilled r)
    (h : ∀ i, Good Allowed (p.2.2 i)) :
    Canonical Allowed (orderedOriginal r p) ↔ Canonical Allowed p.1.erase := by
  rw [orderedOriginal_eq]
  apply canonical_surgery
  intro i
  rw [Equiv.apply_symm_apply]
  exact h (p.2.1.symm i)


def SizedCanonical (m : ℕ) := {T : Tree // Canonical Allowed T ∧ T.eval.1=m}

def ValidMarked {r : ℕ} (m : ℕ) (A : Fin r → Tree → Prop) :=
  {p : OrderedMarked r // Canonical Allowed p.1.1 ∧ p.1.1.eval.1=m ∧
      ∀ i, A i ((orderedSurgery r p).2.2 i)}

def ValidData {r : ℕ} (m' : ℕ) (A : Fin r → Tree → Prop) :=
  {p : OrderedData r // Canonical Allowed p.1 ∧ p.1.eval.1=m' ∧
      ∀ i, A i (p.2.2 i)}

def Family {r : ℕ} (A : Fin r → Tree → Prop) := ∀ i, {T : Tree // A i T}

def fixedSizeEquiv {r m : ℕ} (q : Fin r → ℕ) (hq : ∑ i,q i ≤ m)
    (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T ∧ T.eval.1=q i) :
    ValidMarked Allowed m A ≃ ValidData Allowed (m-(∑ i,q i)+r) A := by
  apply Equiv.subtypeEquiv ((orderedSurgery r).trans (orderedDataEquiv r))
  intro p
  let z := orderedSurgery r p
  have he : orderedOriginal r z = p.1.1 :=
    congrArg (fun t : OrderedMarked r => t.1.1) ((orderedSurgery r).symm_apply_apply p)
  change (Canonical Allowed p.1.1 ∧ p.1.1.eval.1=m ∧ ∀ i,A i (z.2.2 i)) ↔
    Canonical Allowed (orderedDataEquiv r z).1 ∧
      (orderedDataEquiv r z).1.eval.1=m-(∑ i,q i)+r ∧ ∀ i,A i ((orderedDataEquiv r z).2.2 i)
  rw [orderedData_fills,orderedData_tree,← he]
  constructor
  · rintro ⟨hc,hm,hA⟩
    have hg := fun i => hGood i (z.2.2 i) (hA i)
    exact ⟨(ordered_canonical Allowed z (fun i => (hg i).1)).mp hc,
      (ordered_size_fixed q hq z (fun i => (hg i).2)).mp hm,hA⟩
  · rintro ⟨hc,hm,hA⟩
    have hg := fun i => hGood i (z.2.2 i) (hA i)
    exact ⟨(ordered_canonical Allowed z (fun i => (hg i).1)).mpr hc,
      (ordered_size_fixed q hq z (fun i => (hg i).2)).mpr hm,hA⟩

def dataProductEquiv {r : ℕ} (m' : ℕ) (A : Fin r → Tree → Prop) :
    ValidData Allowed m' A ≃ (Σ T : SizedCanonical Allowed m',
      (Fin r ↪ Leaves T.val) × Family A) where
  toFun x := ⟨⟨x.val.1,x.property.1,x.property.2.1⟩,
    x.val.2.1,fun i => ⟨x.val.2.2 i,x.property.2.2 i⟩⟩
  invFun x := ⟨⟨x.1.val,x.2.1,fun i => (x.2.2 i).val⟩,
    x.1.property.1,x.1.property.2,fun i => (x.2.2 i).property⟩
  left_inv x := by
    rcases x with ⟨⟨T,e,g⟩,h⟩
    rfl
  right_inv x := by
    rcases x with ⟨⟨T,h⟩,e,g⟩
    rfl

theorem disjoint_mark_count {r m : ℕ} (q : Fin r → ℕ) (hq : ∑ i,q i ≤ m)
    (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T ∧ T.eval.1=q i)
    [Finite (SizedCanonical Allowed (m-(∑ i,q i)+r))]
    [∀ i, Finite {T : Tree // A i T}] :
    Nat.card (ValidMarked Allowed m A) =
      Nat.card (SizedCanonical Allowed (m-(∑ i,q i)+r)) *
      (m-(∑ i,q i)+r).descFactorial r *
      ∏ i, Nat.card {T : Tree // A i T} := by
  classical
  let m' := m-(∑ i,q i)+r
  letI : Fintype (SizedCanonical Allowed m') := Fintype.ofFinite _
  letI : ∀ i, Fintype {T : Tree // A i T} := fun _ => Fintype.ofFinite _
  letI : Fintype (Family A) := by unfold Family; infer_instance
  rw [Nat.card_congr ((fixedSizeEquiv Allowed q hq A hGood).trans
    (dataProductEquiv Allowed m' A))]
  simp only [Nat.card_eq_fintype_card,Fintype.card_sigma,Fintype.card_prod,ordered_leaf_count]
  have he : Fintype.card (Family A) = ∏ i, Fintype.card {T : Tree // A i T} := by
    unfold Family
    exact Fintype.card_pi
  simp_rw [he]
  have hh : ∀ T : SizedCanonical Allowed m', T.val.eval.1=m' := fun T => T.property.2
  simp_rw [hh,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  simp [m',Nat.mul_assoc]


theorem canonical_positive {T : Tree} (h : Canonical Allowed T) : 0<T.eval.1 := by
  induction T with
  | leaf => exact Nat.zero_lt_succ 0
  | node r α child IH =>
    change 2≤r ∧ _ ∧ _ at h
    let i : Fin r := ⟨0,by omega⟩
    have hi := IH i (h.2.2 i).1
    change 0<∑ i, (child i).eval.1
    exact hi.trans_le (Finset.single_le_sum (f:=fun t => (child t).eval.1) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i))

theorem canonical_arity_le {r : ℕ} {α : Equiv.Perm (Fin r)} {child : Fin r → Tree}
    (h : Canonical Allowed (.node r α child)) : r ≤ (SimpleInflation.Tree.node r α child).eval.1 := by
  change 2≤r ∧ _ ∧ _ at h
  change r ≤ ∑ i, (child i).eval.1
  calc
    r = ∑ _ : Fin r, 1 := by simp
    _ ≤ _ := Finset.sum_le_sum (fun i _ => canonical_positive Allowed (h.2.2 i).1)

theorem canonical_child_lt {r : ℕ} {α : Equiv.Perm (Fin r)} {child : Fin r → Tree}
    (h : Canonical Allowed (.node r α child)) (i : Fin r) :
    (child i).eval.1 < (SimpleInflation.Tree.node r α child).eval.1 := by
  change 2≤r ∧ _ ∧ _ at h
  let a : Fin r := ⟨0,by omega⟩
  let b : Fin r := ⟨1,by omega⟩
  have hab : a≠b := by intro e; have he := congrArg Fin.val e; simp [a,b] at he
  obtain ⟨j,hj⟩ : ∃ j : Fin r, j≠i := by
    by_cases ha : a=i
    · exact ⟨b,fun hb => hab (ha.trans hb.symm)⟩
    · exact ⟨a,ha⟩
  have hjpos := canonical_positive Allowed (h.2.2 j).1
  have hjle : (child j).eval.1 ≤ ∑ t ∈ Finset.univ.erase i, (child t).eval.1 :=
    Finset.single_le_sum (f:=fun t => (child t).eval.1) (fun _ _ => Nat.zero_le _) (Finset.mem_erase.mpr ⟨hj,Finset.mem_univ _⟩)
  change (child i).eval.1 < ∑ t,(child t).eval.1
  have he : (∑ t ∈ Finset.univ.erase i, (child t).eval.1) + (child i).eval.1 = ∑ t, (child t).eval.1 :=
    Finset.sum_erase_add Finset.univ (fun t => (child t).eval.1) (Finset.mem_univ i)
  omega

def BoundedCanonical (n : ℕ) := {T : Tree // Canonical Allowed T ∧ T.eval.1≤n}

def BoundedCode (n : ℕ) :=
  Unit ⊕ (Σ r : Fin (n+2), Equiv.Perm (Fin r.val) × (Fin r.val → BoundedCanonical Allowed n))

def decodeBounded {n : ℕ} : BoundedCode Allowed n → Tree
  | .inl _ => .leaf
  | .inr p => .node p.1.val p.2.1 (fun i => (p.2.2 i).val)

def encodeBounded (n : ℕ) (T : BoundedCanonical Allowed (n+1)) : BoundedCode Allowed n := by
  rcases T with ⟨T,hc,hsize⟩
  cases T with
  | leaf => exact Sum.inl ()
  | node r α child =>
    have hr := canonical_arity_le Allowed hc
    have hchild : ∀ i, Canonical Allowed (child i) ∧ (child i).eval.1≤n := by
      intro i
      have hlt := canonical_child_lt Allowed hc i
      exact ⟨hc.2.2 i |>.1,by omega⟩
    exact Sum.inr ⟨⟨r,by omega⟩,α,fun i => ⟨child i,hchild i⟩⟩

theorem decode_encodeBounded (n : ℕ) (T : BoundedCanonical Allowed (n+1)) :
    decodeBounded Allowed (encodeBounded Allowed n T)=T.val := by
  rcases T with ⟨T,hc,hn⟩
  cases T <;> rfl

theorem finite_boundedCanonical (n : ℕ) : Finite (BoundedCanonical Allowed n) := by
  classical
  induction n with
  | zero =>
    letI : IsEmpty (BoundedCanonical Allowed 0) := ⟨fun T =>
      (not_lt_of_ge T.property.2) (canonical_positive Allowed T.property.1)⟩
    infer_instance
  | succ n IH =>
    letI : Finite (BoundedCanonical Allowed n) := IH
    haveI : Finite (BoundedCode Allowed n) := by unfold BoundedCode; infer_instance
    apply Finite.of_injective (encodeBounded Allowed n)
    intro a b h
    apply Subtype.ext
    exact (decode_encodeBounded Allowed n a).symm.trans
      ((congrArg (decodeBounded Allowed) h).trans (decode_encodeBounded Allowed n b))

instance (m : ℕ) : Finite (SizedCanonical Allowed m) := by
  letI : Finite (BoundedCanonical Allowed m) := finite_boundedCanonical Allowed m
  apply Finite.of_injective (β:=BoundedCanonical Allowed m) (fun T : SizedCanonical Allowed m =>
    (⟨T.val,T.property.1,T.property.2.le⟩ : BoundedCanonical Allowed m))
  intro T U h
  exact Subtype.ext (congrArg (fun x : BoundedCanonical Allowed m => x.val) h)

theorem disjoint_mark_count_exact {r m : ℕ} (q : Fin r → ℕ) (hq : ∑ i,q i ≤ m)
    (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T ∧ T.eval.1=q i) :
    Nat.card (ValidMarked Allowed m A) =
      Nat.card (SizedCanonical Allowed (m-(∑ i,q i)+r)) *
      (m-(∑ i,q i)+r).descFactorial r *
      ∏ i, Nat.card {T : Tree // A i T} := by
  letI : ∀ i, Finite {T : Tree // A i T} := fun i => by
    apply Finite.of_injective (β:=SizedCanonical Allowed (q i)) (fun T : {T : Tree // A i T} =>
      (⟨T.val,(hGood i T.val T.property).1.1,(hGood i T.val T.property).2⟩ :
        SizedCanonical Allowed (q i)))
    intro T U h
    exact Subtype.ext (congrArg (fun x : SizedCanonical Allowed (q i) => x.val) h)
  exact disjoint_mark_count Allowed q hq A hGood


theorem one_mark_count {m q : ℕ} (hq : q≤m) (A : Tree → Prop)
    (hGood : ∀ T, A T → Good Allowed T ∧ T.eval.1=q) :
    Nat.card (ValidMarked Allowed (r:=1) m (fun _ => A)) =
      Nat.card (SizedCanonical Allowed (m-q+1)) * (m-q+1) * Nat.card {T : Tree // A T} := by
  have h := disjoint_mark_count_exact Allowed (r:=1) (m:=m) (fun _ => q)
    (by simpa using hq) (fun _ => A) (fun _ => hGood)
  simpa only [Fin.sum_univ_one,Fin.prod_univ_one,Nat.descFactorial_one] using h

theorem ordered_marks_size_le {r : ℕ} (p : OrderedMarked r) :
    (∑ i, ((orderedSurgery r p).2.2 i).eval.1) ≤ p.1.1.eval.1 := by
  let z := orderedSurgery r p
  have he : orderedOriginal r z = p.1.1 :=
    congrArg (fun t : OrderedMarked r => t.1.1) ((orderedSurgery r).symm_apply_apply p)
  have h := ordered_size z
  rw [he] at h
  have hh := hole_card_le_leaves z.1
  have hc : Fintype.card (Holes z.1) = r := by
    rw [← Fintype.card_congr z.2.1,Fintype.card_fin]
  rw [hc] at hh
  change (∑ i, (z.2.2 i).eval.1) ≤ p.1.1.eval.1
  omega

def Profile (r m : ℕ) := {q : Fin r → Fin (m+1) // (∑ i, (q i).val) ≤ m}

instance (r m : ℕ) : Fintype (Profile r m) := by
  unfold Profile
  exact Fintype.ofFinite _

def ProfileFamily {r m : ℕ} (A : Fin r → Tree → Prop) (q : Profile r m)
    (i : Fin r) (T : Tree) : Prop := A i T ∧ T.eval.1=(q.val i).val

def forgetProfile {r m : ℕ} (A : Fin r → Tree → Prop) :
    (Σ q : Profile r m, ValidMarked Allowed m (ProfileFamily A q)) → ValidMarked Allowed m A :=
  fun p => ⟨p.2.val,p.2.property.1,p.2.property.2.1,fun i => (p.2.property.2.2 i).1⟩

theorem forgetProfile_inj {r m : ℕ} (A : Fin r → Tree → Prop) :
    Function.Injective (forgetProfile Allowed (m:=m) A) := by
  intro p q h
  rcases p with ⟨a,⟨p,hp⟩⟩
  rcases q with ⟨b,⟨q,hq⟩⟩
  have he : p=q := congrArg (fun x : ValidMarked Allowed m A => x.val) h
  subst q
  have hab : a=b := by
    apply Subtype.ext
    funext i
    apply Fin.ext
    exact (hp.2.2 i).2.symm.trans (hq.2.2 i).2
  subst b
  rfl

theorem forgetProfile_surj {r m : ℕ} (A : Fin r → Tree → Prop) :
    Function.Surjective (forgetProfile Allowed (m:=m) A) := by
  intro p
  have h := ordered_marks_size_le p.val
  rw [p.property.2.1] at h
  have hi : ∀ i : Fin r, ((orderedSurgery r p.val).2.2 i).eval.1 < m+1 := by
    intro i
    have hh : ((orderedSurgery r p.val).2.2 i).eval.1 ≤
        ∑ j, ((orderedSurgery r p.val).2.2 j).eval.1 :=
      Finset.single_le_sum (f:=fun j => ((orderedSurgery r p.val).2.2 j).eval.1)
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
    omega
  let q : Profile r m := ⟨fun i => ⟨_,hi i⟩,h⟩
  exact ⟨⟨q,⟨p.val,p.property.1,p.property.2.1,fun i => ⟨p.property.2.2 i,rfl⟩⟩⟩,rfl⟩

def profileEquiv {r m : ℕ} (A : Fin r → Tree → Prop) :
    (Σ q : Profile r m, ValidMarked Allowed m (ProfileFamily A q)) ≃ ValidMarked Allowed m A :=
  Equiv.ofBijective (forgetProfile Allowed A)
    ⟨forgetProfile_inj Allowed A,forgetProfile_surj Allowed A⟩

theorem finite_fixedMarked {r m : ℕ} (q : Fin r → ℕ) (hq : ∑ i,q i ≤ m)
    (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T ∧ T.eval.1=q i) :
    Finite (ValidMarked Allowed m A) := by
  letI : ∀ i, Finite {T : Tree // A i T} := fun i => by
    apply Finite.of_injective (β:=SizedCanonical Allowed (q i)) (fun T : {T : Tree // A i T} =>
      (⟨T.val,(hGood i T.val T.property).1.1,(hGood i T.val T.property).2⟩ :
        SizedCanonical Allowed (q i)))
    intro T U h
    exact Subtype.ext (congrArg (fun x : SizedCanonical Allowed (q i) => x.val) h)
  letI : Finite (Family A) := by unfold Family; infer_instance
  let e := (fixedSizeEquiv Allowed q hq A hGood).trans
    (dataProductEquiv Allowed (m-(∑ i,q i)+r) A)
  exact Finite.of_equiv _ e.symm

theorem all_disjoint_mark_count {r m : ℕ} (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T) :
    Nat.card (ValidMarked Allowed m A) =
      ∑ q : Profile r m,
        Nat.card (SizedCanonical Allowed (m-(∑ i,(q.val i).val)+r)) *
        (m-(∑ i,(q.val i).val)+r).descFactorial r *
        ∏ i, Nat.card {T : Tree // A i T ∧ T.eval.1=(q.val i).val} := by
  classical
  letI : ∀ q : Profile r m, Finite (ValidMarked Allowed m (ProfileFamily A q)) :=
    fun q => finite_fixedMarked Allowed (fun i => (q.val i).val) q.property
      (ProfileFamily A q) (fun i T h => ⟨hGood i T h.1,h.2⟩)
  rw [← Nat.card_congr (profileEquiv Allowed A),Nat.card_sigma]
  apply Finset.sum_congr rfl
  intro q _
  exact disjoint_mark_count_exact Allowed (fun i => (q.val i).val) q.property
    (ProfileFamily A q) (fun i T h => ⟨hGood i T h.1,h.2⟩)


def profileOneEquiv (m : ℕ) : Profile 1 m ≃ Fin (m+1) where
  toFun q := q.val 0
  invFun q := ⟨fun _ => q,by simpa using Nat.le_of_lt_succ q.isLt⟩
  left_inv q := by
    apply Subtype.ext
    funext i
    have h : i=0 := Subsingleton.elim _ _
    subst i
    rfl
  right_inv q := rfl

theorem all_one_mark_count (m : ℕ) (A : Tree → Prop)
    (hGood : ∀ T, A T → Good Allowed T) :
    Nat.card (ValidMarked Allowed (r:=1) m (fun _ => A)) =
      ∑ q : Fin (m+1),
        Nat.card (SizedCanonical Allowed (m-q.val+1)) * (m-q.val+1) *
        Nat.card {T : Tree // A T ∧ T.eval.1=q.val} := by
  classical
  have h := all_disjoint_mark_count Allowed (r:=1) (m:=m) (fun _ => A) (fun _ => hGood)
  simp only [Fin.sum_univ_one,Fin.prod_univ_one,Nat.descFactorial_one] at h
  rw [h]
  exact (Equiv.sum_comp (profileOneEquiv m)
    (fun q => Nat.card (SizedCanonical Allowed (m-q.val+1)) * (m-q.val+1) *
      Nat.card {T : Tree // A T ∧ T.eval.1=q.val}))

instance (m : ℕ) : Fintype (SizedCanonical Allowed m) := Fintype.ofFinite _

def MarkOptions (r : ℕ) (T : Tree) :=
  Σ mark : Marked T, Fin r ≃ Holes (holeAssignmentEquiv ⟨T,mark⟩).1

def ValidOptions {r : ℕ} (T : Tree) (A : Fin r → Tree → Prop) :=
  {p : MarkOptions r T //
    ∀ i, A i ((orderedSurgery r ⟨⟨T,p.1⟩,p.2⟩).2.2 i)}

def perTreeEquiv {r m : ℕ} (A : Fin r → Tree → Prop) :
    ValidMarked Allowed m A ≃ Σ T : SizedCanonical Allowed m, ValidOptions T.val A where
  toFun p := ⟨⟨p.val.1.1,p.property.1,p.property.2.1⟩,
    ⟨⟨p.val.1.2,p.val.2⟩,p.property.2.2⟩⟩
  invFun p := ⟨⟨⟨p.1.val,p.2.val.1⟩,p.2.val.2⟩,
    p.1.property.1,p.1.property.2,p.2.property⟩
  left_inv p := by rcases p with ⟨⟨⟨T,mark⟩,e⟩,h⟩; rfl
  right_inv p := by rcases p with ⟨⟨T,h⟩,⟨⟨mark,e⟩,hp⟩⟩; rfl

theorem finite_valid_marked {r m : ℕ} (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T) :
    Finite (ValidMarked Allowed m A) := by
  letI : ∀ q : Profile r m, Finite (ValidMarked Allowed m (ProfileFamily A q)) :=
    fun q => finite_fixedMarked Allowed (fun i => (q.val i).val) q.property
      (ProfileFamily A q) (fun i T h => ⟨hGood i T h.1,h.2⟩)
  exact Finite.of_equiv _ (profileEquiv Allowed A)

theorem total_marks_sum {r m : ℕ} (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T) :
    Nat.card (ValidMarked Allowed m A) =
      ∑ T : SizedCanonical Allowed m, Nat.card (ValidOptions T.val A) := by
  letI : Finite (ValidMarked Allowed m A) := finite_valid_marked Allowed A hGood
  letI : Finite (Σ T : SizedCanonical Allowed m, ValidOptions T.val A) :=
    Finite.of_equiv _ (perTreeEquiv Allowed A)
  letI : ∀ T : SizedCanonical Allowed m, Finite (ValidOptions T.val A) := fun T =>
    Finite.of_injective (fun a : ValidOptions T.val A =>
      (⟨T,a⟩ : Σ U : SizedCanonical Allowed m, ValidOptions U.val A))
      (fun a b h => eq_of_heq (Sigma.ext_iff.mp h).2)
  rw [Nat.card_congr (perTreeEquiv Allowed A),Nat.card_sigma]

-- The exact uniform finite-tree average, i.e. total marked count / tree count.
def uniformAverage {r : ℕ} (m : ℕ) (A : Fin r → Tree → Prop) : ℚ :=
  (∑ T : SizedCanonical Allowed m, (Nat.card (ValidOptions T.val A) : ℚ)) /
      (Nat.card (SizedCanonical Allowed m) : ℚ)

theorem uniform_average_eq {r m : ℕ} (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T) :
    uniformAverage Allowed m A =
      (Nat.card (ValidMarked Allowed m A) : ℚ) /
      (Nat.card (SizedCanonical Allowed m) : ℚ) := by
  unfold uniformAverage
  rw [total_marks_sum Allowed A hGood,Nat.cast_sum]

theorem uniform_one_mark {m : ℕ} (A : Tree → Prop)
    (hGood : ∀ T, A T → Good Allowed T) :
    uniformAverage Allowed (r:=1) m (fun _ => A) =
      (∑ q : Fin (m+1), (Nat.card (SizedCanonical Allowed (m-q.val+1)) : ℚ) *
        (m-q.val+1 : ℕ) * Nat.card {T : Tree // A T ∧ T.eval.1=q.val}) /
        (Nat.card (SizedCanonical Allowed m) : ℚ) := by
  rw [uniform_average_eq Allowed _ (fun _ => hGood),all_one_mark_count Allowed m A hGood]
  simp only [Nat.cast_sum,Nat.cast_mul]

theorem uniform_disjoint_marks {r m : ℕ} (A : Fin r → Tree → Prop)
    (hGood : ∀ i T, A i T → Good Allowed T) :
    uniformAverage Allowed m A =
      (∑ q : Profile r m,
        (Nat.card (SizedCanonical Allowed (m-(∑ i,(q.val i).val)+r)) : ℚ) *
        (m-(∑ i,(q.val i).val)+r).descFactorial r *
        ∏ i, (Nat.card {T : Tree // A i T ∧ T.eval.1=(q.val i).val} : ℚ)) /
        (Nat.card (SizedCanonical Allowed m) : ℚ) := by
  rw [uniform_average_eq Allowed A hGood,all_disjoint_mark_count Allowed A hGood]
  simp only [Nat.cast_sum,Nat.cast_mul,Nat.cast_prod]


theorem canonical_count_positive {m : ℕ} (hm : 0<m) :
    0 < Nat.card (SizedCanonical Allowed m) := by
  have h : Nonempty (SizedCanonical Allowed m) := by
    by_cases h1 : m=1
    · subst m
      exact ⟨⟨.leaf,trivial,rfl⟩⟩
    · have h2 : 2≤m := by omega
      refine ⟨⟨.node m (Equiv.refl _) (fun _ => .leaf),?_,?_⟩⟩
      · change 2≤m ∧ (StrictMono (Equiv.refl (Fin m)) ∨ _ ∨ _) ∧ _
        refine ⟨h2,Or.inl (fun _ _ h => h),fun _ => ⟨trivial,?_,?_⟩⟩
        · intro _; exact not_false
        · intro _; exact not_false
      · change (∑ _ : Fin m, 1)=m
        simp
  rw [Nat.card_eq_fintype_card]
  exact Fintype.card_pos_iff.mpr h

end FringeSurgery

#print axioms FringeSurgery.decorate_flatten
#print axioms FringeSurgery.flatten_decorate_marking
#print axioms FringeSurgery.pack_unpack
#print axioms FringeSurgery.unpack_pack
#print axioms FringeSurgery.size_surgery
#print axioms FringeSurgery.hole_card_le_leaves
#print axioms FringeSurgery.surgery_size_exact
#print axioms FringeSurgery.rootPlus_surgery
#print axioms FringeSurgery.rootMinus_surgery
#print axioms FringeSurgery.canonical_surgery
#print axioms FringeSurgery.simple_root_good
#print axioms FringeSurgery.leaf_card
#print axioms FringeSurgery.fromColor_color
#print axioms FringeSurgery.color_fromColor
#print axioms FringeSurgery.hole_color
#print axioms FringeSurgery.holeToLeaf_injective
#print axioms FringeSurgery.holeToLeaf_surj_color
#print axioms FringeSurgery.orderedColor_range
#print axioms FringeSurgery.orderedColor_inj
#print axioms FringeSurgery.orderedColor_surj
#print axioms FringeSurgery.orderedSkeleton_tree
#print axioms FringeSurgery.ordered_leaf_count
#print axioms FringeSurgery.orderedData_tree
#print axioms FringeSurgery.orderedData_fills
#print axioms FringeSurgery.orderedOriginal_eq
#print axioms FringeSurgery.ordered_size
#print axioms FringeSurgery.ordered_size_fixed
#print axioms FringeSurgery.ordered_canonical
#print axioms FringeSurgery.disjoint_mark_count
#print axioms FringeSurgery.canonical_positive
#print axioms FringeSurgery.canonical_arity_le
#print axioms FringeSurgery.canonical_child_lt
#print axioms FringeSurgery.decode_encodeBounded
#print axioms FringeSurgery.finite_boundedCanonical
#print axioms FringeSurgery.disjoint_mark_count_exact
#print axioms FringeSurgery.one_mark_count
#print axioms FringeSurgery.ordered_marks_size_le
#print axioms FringeSurgery.forgetProfile_inj
#print axioms FringeSurgery.forgetProfile_surj
#print axioms FringeSurgery.finite_fixedMarked
#print axioms FringeSurgery.all_disjoint_mark_count
#print axioms FringeSurgery.all_one_mark_count
#print axioms FringeSurgery.finite_valid_marked
#print axioms FringeSurgery.total_marks_sum
#print axioms FringeSurgery.uniform_average_eq
#print axioms FringeSurgery.uniform_one_mark
#print axioms FringeSurgery.uniform_disjoint_marks
#print axioms FringeSurgery.canonical_count_positive
