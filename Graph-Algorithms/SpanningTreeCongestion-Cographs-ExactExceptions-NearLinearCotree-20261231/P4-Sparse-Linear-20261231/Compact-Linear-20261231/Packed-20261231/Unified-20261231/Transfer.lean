import Tariff
namespace Compact.Engine
open List

inductive ZipR (r : Int → Int → Prop) : Bag → Bag → Prop
| nil : ZipR r [] []
| add {x y a b} : r x y → ZipR r a b → ZipR r (x::a) (y::b)

variable {r s : Int → Int → Prop} {A B C D : Bag}
theorem catR (a : ZipR r A B) (b : ZipR r C D) : ZipR r (A++C) (B++D) := by
  induction a with
  | nil => exact b
  | add t _ ih => exact .add t ih

theorem permR (p : Perm A B) (a : ZipR r A C) : ∃ D, Perm C D ∧ ZipR r B D := by
  induction p generalizing C with
  | nil => exact ⟨_,.refl _,a⟩
  | cons _ _ ih =>
    cases a with
    | add u v =>
      obtain ⟨d,h,z⟩ := ih v
      exact ⟨_,h.cons _,.add u z⟩
  | swap =>
    cases a with
    | add u v =>
      cases v with
      | add h k => exact ⟨_,.swap _ _ _,.add h (.add u k)⟩
  | trans _ _ i j =>
    obtain ⟨_,p,h⟩ := i a
    obtain ⟨_,q,k⟩ := j h
    exact ⟨_,p.trans q,k⟩

def Safe (r s : Int → Int → Prop) :=
  ∀ {x y a b}, r x y → s a b → x ≤ a → y ≤ b

theorem payR {V : Bag} (z : Safe r s) (p : Pay false A C V)
    (a : ZipR r A B) (b : ZipR s C D) :
    ∃ W, Pay false B D W ∧ ZipR s V W := by
  induction p generalizing B D with
  | done => cases a;exact ⟨_,.done _,b⟩
  | use m e _ _ ih =>
    obtain ⟨_,p,k⟩ := permR m b
    cases a with
    | add u v =>
      cases k with
      | add l j =>
        obtain ⟨w,h,t⟩ := ih v j
        exact ⟨w,.use p (z u l e) (by simp) h,t⟩

theorem countR {x y : Int} (z : Safe r s) (h : r x y) (a : ZipR s A B) :
    qty A x ≤ qty B y := by
  induction a with
  | nil => exact Int.le_refl _
  | add u _ ih =>
    have := z h u
    rw [qty,qty];split <;> split <;> omega

variable {f g : Rate} {T U : Int}
def Close (r : Int → Int → Prop) (f g : Rate) := ∀ t d, r (f t d) (g t d)
theorem descendR (p : Close r f g) (d : Bool) : Close r (sub f d) (sub g d) :=
  fun t => p (d::t)

theorem billR (p : Close r f g) (x : Input) (v : Int) :
    ZipR r (bill f x v) (bill g x v) := by
  induction x generalizing f g v with
  | v => exact .add (p [] v) .nil
  | split d a b ia ib =>
    rw [bill,bill]
    exact catR (ia (descendR p _) _) (ib (descendR p _) _)
  | spider =>
    rw [bill,bill]
    generalize degrees _ _ = L
    induction L with
    | nil => exact .nil
    | cons x _ ih => exact .add (p [] x) ih

def GiveR (r s : Int → Int → Prop) (T U : Int) :=
  ∀ {x y}, r x y → s (T-x) (U-y)

theorem offerR (w : GiveR r s T U) (a : ZipR r A B) :
    ZipR s (offers T A) (offers U B) := by
  induction a with
  | nil => exact .nil
  | add u _ ih => exact .add (w u) ih

theorem useR (z : Safe r s) (w : GiveR r s T U) (d : Bool)
    (a : ZipR r A B) (b : ZipR s C D) {k l : Bag → Prop}
    (ih : ∀ {X Y}, ZipR s X Y → k X → l Y) :
    useSide T d A C k → useSide U d B D l := by
  cases d with
  | true => exact ih (catR (offerR w a) b)
  | false =>
    rintro ⟨v,o,h⟩
    obtain ⟨y,u,m⟩ := payR z o a b
    exact ⟨y,u,ih m h⟩

theorem transfer (z : Safe r s) (w : GiveR r s T U) (p : Close r f g)
    (x : Input) (v : Int) (a : ZipR s A B) :
    admitRate f T x v A → admitRate g U x v B := by
  induction x generalizing f g v A B with
  | v => exact id
  | split d l h il ir =>
    rw [admitRate,admitRate]
    exact Or.imp (useR z w d (billR (descendR p _) _ _) a (il (descendR p _) _))
      (useR z w d (billR (descendR p _) _ _) a (ir (descendR p _) _))
  | spider thick e b t _ =>
    rw [admitRate,admitRate]
    let head := if b then degrees t (v+(e+2:Nat)) else []
    have l := p [] (legs v (e+2) thick)
    have u := z l (w (p [] (bodies v (e+2) thick head)))
    have k := countR z l a
    unfold head at u
    omega

def closeBy (a b e x y : Int) := b*y ≤ a*x+e

theorem transport {a b e : Int} (pa : 0<a) (pb : 0<b)
    (c : Close (closeBy a b e) f g) (limit : a*T+2*e ≤ b*U) (x : Input) :
    admitRate f T x 0 [] → admitRate g U x 0 [] := by
  let s := fun x y => a*x+e ≤ b*y
  have z : Safe (closeBy a b e) s := by
    intro i j l h u v d
    change a*l+e ≤ b*h at v
    unfold closeBy at u
    have := Int.mul_le_mul_of_nonneg_left d (Int.le_of_lt pa)
    exact Int.le_of_mul_le_mul_left (by omega) pb
  have w : GiveR (closeBy a b e) s T U := by
    intro i j u
    unfold closeBy at u
    unfold s
    rw [Int.mul_sub,Int.mul_sub];omega
  exact transfer z w c x 0 .nil
end Compact.Engine
#print axioms Compact.Engine.transport
