import Raw
namespace Compact.Jump
open List Engine

-- Equivalence is contextual in the entire incoming multiset.
structure Same (T : Int) (a b : Tree) : Prop where
  bag : (labels a).Perm (labels b)
  ok : ∀ i j R, someRoute T a i R ↔ someRoute T b j R

variable {T : Int} {a b c u v : Tree}
theorem Same.trans (x : Same T a b) (y : Same T b c) : Same T a c :=
  ⟨x.bag.trans y.bag, fun i j R => (x.ok i 0 R).trans (y.ok 0 j R)⟩

theorem Same.symm (x : Same T a b) : Same T b a :=
  ⟨x.bag.symm,fun i j R => (x.ok j i R).symm⟩

theorem sameTree (T : Int) (a : Tree) : Same T a a := by
  refine ⟨.refl _,?_⟩
  induction a with
  | tip => intro i j R;rw [tip_routes,tip_routes]
  | fork d l r il ir =>
    intro i j R
    rw [fork_routes,fork_routes]
    exact or_congr (side_congr d R (.refl _) (il _ _)) (side_congr d R (.refl _) (ir _ _))

theorem pair (d : Bool) (x : Same T a u) (y : Same T b v) :
    Same T (.fork d a b) (.fork d u v) := by
  refine ⟨x.bag.append y.bag,?_⟩
  intro i j R
  rw [fork_routes,fork_routes]
  exact or_congr (side_congr d R y.bag (x.ok _ _)) (side_congr d R x.bag (y.ok _ _))

theorem swap (d : Bool) (a b : Tree) (T : Int) :
    Same T (.fork d a b) (.fork d b a) := by
  refine ⟨perm_append_comm,?_⟩
  intro i j R
  rw [fork_routes,fork_routes,or_comm]
  exact or_congr (side_congr d R (.refl _) ((sameTree T _).ok _ _))
    (side_congr d R (.refl _) ((sameTree T _).ok _ _))

theorem pay_cat (x y R S : Bag) :
    Pay false (x++y) R S ↔ ∃ U, Pay false x R U ∧ Pay false y U S := by
  induction x generalizing R with
  | nil =>
    constructor
    · exact fun h => ⟨_,.done _,h⟩
    · rintro ⟨_,p,h⟩;cases p;exact h
  | cons i x ih =>
    constructor
    · intro h
      cases h with
      | use a b c p =>
        obtain ⟨_,d,e⟩ := (ih _).mp p
        exact ⟨_,.use a b c d,e⟩
    · rintro ⟨_,h,q⟩
      cases h with
      | use a b c p => exact .use a b c ((ih _).mpr ⟨_,p,q⟩)

theorem twice (d : Bool) (T : Int) (A B R : Bag) (t : Tree) (i j : Nat) :
    useSide T d A R (fun S => useSide T d B S (someRoute T t i)) ↔
    useSide T d (A++B) R (someRoute T t j) := by
  cases d with
  | false =>
    simp only [useSide,Bool.false_eq_true,if_false,pay_cat]
    constructor
    · rintro ⟨U,p,S,q,k⟩;exact ⟨S,⟨U,p,q⟩,((sameTree T t).ok i j S).mp k⟩
    · rintro ⟨S,⟨U,p,q⟩,k⟩;exact ⟨U,p,S,q,((sameTree T t).ok i j S).mpr k⟩
  | true =>
    rw [←side_congr true R (perm_append_comm (l₁:=B) (l₂:=A)) ((sameTree T t).ok i j)]
    simp only [useSide,if_true,offers,map_append,append_assoc]

theorem distribute (d : Bool) (T : Int) (A R : Bag) (f g : Bag → Prop) :
    useSide T d A R (fun S => f S ∨ g S) ↔ useSide T d A R f ∨ useSide T d A R g := by
  cases d
  · simp only [useSide,Bool.false_eq_true,if_false,and_or_left,exists_or]
  · rfl

theorem rotate (d : Bool) (T : Int) (x y z : Tree) :
    Same T (.fork d x (.fork d y z)) (.fork d (.fork d x y) z) := by
  refine ⟨by simp only [labels,append_assoc,Perm.refl],?_⟩
  intro i j R
  rw [fork_routes,fork_routes]
  have h (p q : Tree) (m : Nat) :
      someRoute T (.fork d p q) m = (fun S =>
        useSide T d (labels q) S (someRoute T p m) ∨
        useSide T d (labels p) S (someRoute T q (m+size p))) :=
    funext fun _ => propext (fork_routes ..)
  rw [h,h,distribute,distribute,twice d T _ _ _ _ _ 0,twice d T _ _ _ _ _ 0,
    twice d T _ _ _ _ _ 0,twice d T _ _ _ _ _ 0,labels,labels]
  have e (p q : Tree) (r : Tree) (m n : Nat) :
      useSide T d (labels p++labels q) R (someRoute T r m) ↔
      useSide T d (labels q++labels p) R (someRoute T r n) :=
    side_congr _ _ perm_append_comm ((sameTree T r).ok m n)
  rw [e y z x i 0,e x z y 0 0,or_assoc]
  exact or_congr Iff.rfl (or_congr Iff.rfl (
    side_congr _ _ (.refl _) ((sameTree T z).ok _ _)))

end Compact.Jump
