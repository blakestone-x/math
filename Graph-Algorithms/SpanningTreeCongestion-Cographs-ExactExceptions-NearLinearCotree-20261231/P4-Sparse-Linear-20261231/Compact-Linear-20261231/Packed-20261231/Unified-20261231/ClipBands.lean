import LiftTail
namespace Compact.Inside
open List Engine Jump Machine

def near (k a b : Int) := a=b ∨ (k<a ∧ k<b) ∨ (a< -k ∧ b< -k)
variable {k d a b e f : Int}

theorem addSmall (h : near k a b) (s : Int) (p : d+s≤k ∧ d-s≤k) :
    near d (a+s) (b+s) := by unfold near at *;omega
theorem subSmall (h : near k a b) (s : Int) (p : d+s≤k ∧ d-s≤k) :
    near d (a-s) (b-s) := by unfold near at *;omega
theorem lower (h : near k a b) (p : d≤k) : near d a b := by unfold near at *;omega
theorem same (k a : Int) : near k a a := .inl rfl
theorem maximum (h : near k a b) (u : near k e f) : near k (max a e) (max b f) := by
  unfold near at *;omega
theorem minimumN (h : near k a b) (u : near k e f) : near k (min a e) (min b f) := by
  unfold near at *;omega

structure closeB (k : Int) (x y : Band) : Prop where
  gap : near k x.slack y.slack
  peak : near k x.loss y.loss
structure closeR (k : Int) (x y : Reg) : Prop where
  r : near k x.r y.r
  h : near k x.h y.h
  g : near k x.g y.g
  gap : near k x.gap y.gap
  a : closeB k x.a y.a
  b : closeB k x.b y.b

theorem nextClose {x y : Reg} (p : closeR k x y) (s : Shape) (m : Int)
    (pos : 0≤m) (z : d+2*m≤k) :
    closeR d (takeR s x m) (takeR s y m) ∧ closeR d (giveR s x m) (giveR s y m) := by
  let l := if s.test.lh then m else 0
  let u := if s.test.hh then m else 0
  have pl : 0≤l ∧ l≤m := by unfold l;split <;> omega
  have pu : 0≤u ∧ u≤m := by unfold u;split <;> omega
  have downC (a b : Band) (h : closeB k a b) (t : Bool) :
      closeB d (down a t m) (down b t m) := by
    have v : near d (down a t m).slack (down b t m).slack := by
      simp only [down];split
      · exact addSmall h.gap m (by omega)
      · exact same _ _
    exact ⟨v,maximum (lower h.peak (by omega)) v⟩
  have upC (a b : Band) (h : closeB k a b) (t : Bool) (n : Int) (z' : 0≤n ∧ n≤2*m) :
      closeB d (up a t (m+l) n) (up b t (m+l) n) := by
    refine ⟨?_,maximum (same d 0) (subSmall h.peak n (by omega))⟩
    simp only [up];split
    · exact subSmall h.gap _ (by omega)
    · exact same _ _
  have j := subSmall (d:=d) p.r m (by omega)
  exact ⟨⟨j,minimumN (lower p.h (by omega)) j,subSmall p.g l (by omega),lower p.gap (by omega),
          downC _ _ p.a _,downC _ _ p.b _⟩,
         ⟨addSmall p.r l (by omega),addSmall p.h u (by omega),subSmall p.g u (by omega),
          subSmall p.gap (m+l) (by omega),upC _ _ p.a _ (m+m) (by omega),upC _ _ p.b _ m (by omega)⟩⟩

theorem near_sum {t : Int} (u : near k a b) (v : near k e f) (z : 0 ≤ t ∧ t ≤ k) :
    t ≤ max 0 a+max 0 e ↔ t ≤ max 0 b+max 0 f := by
  have small {i j : Int} (r : near k i j) : min k (max 0 i)=min k (max 0 j) := by
    unfold near at r;omega
  have p := small u
  have q := small v
  omega

theorem nearLe {t : Int} (u : near k a b) (h : 0≤t ∧ t≤k) :
    a≤t ↔ b≤t := by unfold near at u;omega

theorem nearGe {t : Int} (u : near k a b) (h : 0≤t ∧ t≤k) :
    t≤a ↔ t≤b := by unfold near at u;omega

theorem sameHit {x y : Reg} (p : closeR k x y) (s : Shape) (u : Micro) (h : 2*(u.size:Int)≤k) :
    hits s u x = hits s u y ∧ enough u.join x u.size=enough u.join y u.size := by
  have w : req s.test u ≤ u.size := Nat.sub_le _ _
  constructor
  · unfold hits;split
    · apply decide_eq_decide.mpr
      apply near_sum p.g p.h;split <;> omega
    · exact decide_eq_decide.mpr (and_congr (nearLe p.gap (by omega))
        (and_congr (nearLe p.a.peak (by omega)) (nearLe p.b.peak (by omega))))
  · unfold enough
    rw [decide_eq_decide.mpr (nearGe (t:=u.size) p.r (by omega))]

theorem clipLaw (s : Shape) (us : List Micro) (x y : Reg)
    (h : closeR (2*(Machine.volume us:Int)) x y) : play s us x = play s us y := by
  induction us generalizing x y with
  | nil => rfl
  | cons u us ih =>
    rw [Machine.volume,map_cons,sum_cons] at h
    change closeR (2*((u.size+Machine.volume us:Nat):Int)) x y at h
    obtain ⟨a,b⟩ := sameHit h s u (by omega)
    obtain ⟨l,r⟩ := nextClose (d:=2*(Machine.volume us:Int)) h s u.size (by omega) (by omega)
    rw [play,play,a,b]
    split
    · rfl
    · split
      · apply ih;split <;> assumption
      · rfl
end Compact.Inside
#print axioms Compact.Inside.clipLaw
