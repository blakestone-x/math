/- Exact finite first-block noncrossing-moment recurrence and cubic/quartic negative
fourth free-cumulant certificates for Ejsmont–Lehner Conjecture 5.2.
All integer evaluations use ordinary Lean kernel decide, not native_decide.
The stochastic noncommutative input/cancellation and FID criterion remain prose. -/
import Mathlib.Tactic
import Mathlib.Data.List.Basic

set_option maxRecDepth 20000
set_option maxHeartbeats 8000000
namespace FreeCumulantCert

inductive Letter
| a | t
deriving DecidableEq, Repr
open Letter

def Choices (x : Letter) : List Letter → List (List Letter × List (List Letter))
| [] => [([],[])]
| y::ys =>
  let tail := Choices x ys
  (tail.map (fun z => (y::z.1,z.2))) ++
    (if y=x then tail.map (fun z => ([],z.1::z.2)) else [])

def intervals (z : List Letter × List (List Letter)) : List (List Letter) := z.1::z.2

inductive FirstBlock (x : Letter) : List Letter → (List Letter × List (List Letter)) → Prop
| empty : FirstBlock x [] ([],[])
| skip {y : Letter} {ys : List Letter} {g : List Letter} {gs : List (List Letter)} :
    FirstBlock x ys (g,gs) → FirstBlock x (y::ys) (y::g,gs)
| select {ys : List Letter} {g : List Letter} {gs : List (List Letter)} :
    FirstBlock x ys (g,gs) → FirstBlock x (x::ys) ([],g::gs)

theorem choices_exact (x : Letter) (w : List Letter) (z : List Letter × List (List Letter)) :
    z∈Choices x w ↔ FirstBlock x w z := by
  induction w generalizing z with
  | nil =>
    constructor
    · intro h; simp [Choices] at h; subst z; exact .empty
    · intro h; cases h; simp [Choices]
  | cons y ys ih =>
    constructor
    · intro h
      simp only [Choices,List.mem_append,List.mem_map] at h
      rcases h with ⟨⟨g,gs⟩,hg,rfl⟩|h
      · exact .skip ((ih _).mp hg)
      · split at h
        · rename_i he
          subst y
          obtain ⟨⟨g,gs⟩,hg,rfl⟩ := List.mem_map.mp h
          exact .select ((ih _).mp hg)
        · contradiction
    · intro h
      cases h with
      | skip h =>
        apply List.mem_append_left
        exact List.mem_map.mpr ⟨_,(ih _).mpr h,rfl⟩
      | select h =>
        apply List.mem_append_right
        simp only
        exact List.mem_map.mpr ⟨_,(ih _).mpr h,rfl⟩

theorem firstBlock_interval_length (x : Letter) {w : List Letter}
    {z : List Letter × List (List Letter)} (h : FirstBlock x w z) :
    ∀ g∈intervals z,g.length≤w.length := by
  induction h with
  | empty => simp [intervals]
  | @skip y ys g gs h ih =>
    intro l hl
    simp only [intervals,List.mem_cons] at hl
    rcases hl with rfl|hl
    · have hh := ih g (by simp [intervals])
      simp; omega
    · have hh := ih l (by simp [intervals,hl])
      simp; omega
  | @select ys g gs h ih =>
    intro l hl
    simp only [intervals,List.mem_cons] at hl
    rcases hl with rfl|hl
    · simp
    · have hh := ih l (by simpa [intervals] using hl)
      simp; omega

theorem choices_nodup (x : Letter) (w : List Letter) : (Choices x w).Nodup := by
  induction w with
  | nil => simp [Choices]
  | cons y ys ih =>
    simp only [Choices]
    apply List.Nodup.append
    · exact ih.map (by intro a b h; cases a; cases b; simp_all)
    · split
      · exact ih.map (by intro a b h; cases a; cases b; simp_all)
      · simp
    · intro a ha hb
      obtain ⟨p,_,rfl⟩ := List.mem_map.mp ha
      split at hb
      · obtain ⟨q,_,he⟩ := List.mem_map.mp hb
        have hh := congrArg Prod.fst he
        change ([] : List Letter) = y::p.1 at hh
        contradiction
      · contradiction


def rejoin (x : Letter) (z : List Letter × List (List Letter)) : List Letter :=
  z.1 ++ z.2.flatMap (fun g=>x::g)

theorem firstBlock_reconstruct (x : Letter) {w : List Letter}
    {z : List Letter × List (List Letter)} (h : FirstBlock x w z) :
    rejoin x z = w := by
  induction h with
  | empty => rfl
  | @skip y ys g gs h ih => simpa [rejoin] using congrArg (List.cons y) ih
  | select h ih => simpa [rejoin] using congrArg (List.cons x) ih

theorem firstBlock_size_identity (x : Letter) {w : List Letter}
    {z : List Letter × List (List Letter)} (h : FirstBlock x w z) :
    (intervals z).length + ((intervals z).map List.length).sum = w.length+1 := by
  induction h with
  | empty => simp [intervals]
  | skip h ih => simp [intervals] at ih ⊢; omega
  | select h ih => simp [intervals] at ih ⊢; omega

def cumulant (m : ℤ) (poissonA : Bool) (x : Letter) (r : ℕ) : ℤ :=
  match x with
  | a => if poissonA then 1 else if r=2 then 1 else 0
  | t => m

def momentFuel (m : ℤ) (poissonA : Bool) (fuel : ℕ) (w : List Letter) : ℤ :=
  match fuel,w with
  | _,[] => 1
  | 0,_::_ => 0
  | n+1,x::xs =>
    ((Choices x xs).map fun z =>
      cumulant m poissonA x (intervals z).length *
        ((intervals z).map (momentFuel m poissonA n)).prod).sum


def fastMomentFuel (m : ℤ) (poissonA : Bool) (fuel : ℕ) (w : List Letter) : ℤ :=
  match fuel,w with
  | _,[] => 1
  | 0,_::_ => 0
  | n+1,x::xs =>
    ((Choices x xs).map fun z =>
      let c := cumulant m poissonA x (intervals z).length
      if c=0 then 0 else c * ((intervals z).map (fastMomentFuel m poissonA n)).prod).sum

theorem fast_eq (m : ℤ) (poissonA : Bool) (n : ℕ) (w : List Letter) :
    fastMomentFuel m poissonA n w = momentFuel m poissonA n w := by
  induction n generalizing w with
  | zero => cases w <;> rfl
  | succ n ih =>
    cases w with
    | nil => rfl
    | cons x xs =>
      simp only [fastMomentFuel,momentFuel]
      congr 1
      apply List.map_congr_left
      intro z _
      dsimp
      split_ifs with h
      · rw [h,zero_mul]
      · congr 1
        congr 1
        exact List.map_congr_left fun l _ => ih l

def moment (m : ℤ) (poissonA : Bool) (w : List Letter) : ℤ :=
  momentFuel m poissonA w.length w

theorem momentFuel_stable (m : ℤ) (poissonA : Bool) (w : List Letter)
    (f g : ℕ) (hf : w.length≤f) (hg : w.length≤g) :
    momentFuel m poissonA f w = momentFuel m poissonA g w := by
  generalize hn : w.length = n
  induction n using Nat.strong_induction_on generalizing w f g with
  | h n ih =>
    cases w with
    | nil => cases f <;> cases g <;> rfl
    | cons x xs =>
      cases f with
      | zero => simp at hf
      | succ f =>
        cases g with
        | zero => simp at hg
        | succ g =>
          simp only [momentFuel]
          congr 1
          apply List.map_congr_left
          intro z hz
          congr 1
          congr 1
          apply List.map_congr_left
          intro l hl
          have hh := firstBlock_interval_length x ((choices_exact x xs z).mp hz) l hl
          exact ih l.length (by simp at hn; omega) l f g (by simp at hf; omega) (by simp at hg; omega) rfl

theorem moment_first_block (m : ℤ) (poissonA : Bool) (x : Letter) (xs : List Letter) :
    moment m poissonA (x::xs) =
    ((Choices x xs).map fun z => cumulant m poissonA x (intervals z).length *
      ((intervals z).map (moment m poissonA)).prod).sum := by
  unfold moment
  simp only [momentFuel]
  congr 1
  apply List.map_congr_left
  intro z hz
  congr 1
  congr 1
  apply List.map_congr_left
  intro l hl
  exact momentFuel_stable m poissonA l xs.length l.length
    (firstBlock_interval_length x ((choices_exact x xs z).mp hz) l hl) le_rfl

abbrev Poly := List (ℤ × List Letter)

def multiply (p q : Poly) : Poly :=
  p.flatMap fun u=>q.map fun v=>(u.1*v.1,u.2++v.2)

def power (p : Poly) : ℕ → Poly
| 0 => [(1,[])]
| n+1 => multiply p (power p n)

def evalMoment (m : ℤ) (poissonA : Bool) (p : Poly) : ℤ :=
  (p.map fun t=>t.1*moment m poissonA t.2).sum

def cubic : Poly := [(2,[a,t]),(2,[t,a]),(-8,[a,a,a])]
def quartic : Poly := [(2,[a,t]),(2,[t,a]),(-50,[a,a])]

def mCubic (r : ℕ) := evalMoment 8 false (power cubic r)
def mQuartic (r : ℕ) := evalMoment 50 true (power quartic r)

def fastEvalMoment (m : ℤ) (poissonA : Bool) (p : Poly) : ℤ :=
  (p.map fun t=>t.1*fastMomentFuel m poissonA t.2.length t.2).sum

theorem eval_fast_eq (m : ℤ) (poissonA : Bool) (p : Poly) :
    evalMoment m poissonA p = fastEvalMoment m poissonA p := by
  simp [evalMoment,fastEvalMoment,moment,fast_eq]


def fourthCumulant (m1 m2 m3 m4 : ℤ) : ℤ :=
  m4 - 4*m1*m3 + 6*m1^2*m2 - 3*m1^4 - 2*(m2-m1^2)^2

theorem cubic_m1 : mCubic 1=0 := by unfold mCubic; rw [eval_fast_eq]; decide +kernel
theorem cubic_m2 : mCubic 2=384 := by unfold mCubic; rw [eval_fast_eq]; decide +kernel
theorem cubic_m3 : mCubic 3=0 := by unfold mCubic; rw [eval_fast_eq]; decide +kernel
theorem cubic_m4 : mCubic 4=289024 := by unfold mCubic; rw [eval_fast_eq]; decide +kernel

theorem quartic_m1 : mQuartic 1=100 := by unfold mQuartic; rw [eval_fast_eq]; decide +kernel
theorem quartic_m2 : mQuartic 2=16200 := by unfold mQuartic; rw [eval_fast_eq]; decide +kernel
theorem quartic_m3 : mQuartic 3=2985600 := by unfold mQuartic; rw [eval_fast_eq]; decide +kernel
theorem quartic_m4 : mQuartic 4=591527200 := by unfold mQuartic; rw [eval_fast_eq]; decide +kernel

theorem cubic_negative : fourthCumulant (mCubic 1) (mCubic 2) (mCubic 3) (mCubic 4) = -5888 := by
  rw [cubic_m1,cubic_m2,cubic_m3,cubic_m4]
  decide

theorem quartic_negative : fourthCumulant (mQuartic 1) (mQuartic 2) (mQuartic 3) (mQuartic 4) = -7592800 := by
  rw [quartic_m1,quartic_m2,quartic_m3,quartic_m4]
  decide

end FreeCumulantCert

#print axioms FreeCumulantCert.Letter
#print axioms FreeCumulantCert.Choices
#print axioms FreeCumulantCert.intervals
#print axioms FreeCumulantCert.FirstBlock
#print axioms FreeCumulantCert.choices_exact
#print axioms FreeCumulantCert.firstBlock_interval_length
#print axioms FreeCumulantCert.choices_nodup
#print axioms FreeCumulantCert.rejoin
#print axioms FreeCumulantCert.firstBlock_reconstruct
#print axioms FreeCumulantCert.firstBlock_size_identity
#print axioms FreeCumulantCert.cumulant
#print axioms FreeCumulantCert.momentFuel
#print axioms FreeCumulantCert.fastMomentFuel
#print axioms FreeCumulantCert.fast_eq
#print axioms FreeCumulantCert.moment
#print axioms FreeCumulantCert.momentFuel_stable
#print axioms FreeCumulantCert.moment_first_block
#print axioms FreeCumulantCert.Poly
#print axioms FreeCumulantCert.multiply
#print axioms FreeCumulantCert.power
#print axioms FreeCumulantCert.evalMoment
#print axioms FreeCumulantCert.cubic
#print axioms FreeCumulantCert.quartic
#print axioms FreeCumulantCert.mCubic
#print axioms FreeCumulantCert.mQuartic
#print axioms FreeCumulantCert.fastEvalMoment
#print axioms FreeCumulantCert.eval_fast_eq
#print axioms FreeCumulantCert.fourthCumulant
#print axioms FreeCumulantCert.cubic_m1
#print axioms FreeCumulantCert.cubic_m2
#print axioms FreeCumulantCert.cubic_m3
#print axioms FreeCumulantCert.cubic_m4
#print axioms FreeCumulantCert.quartic_m1
#print axioms FreeCumulantCert.quartic_m2
#print axioms FreeCumulantCert.quartic_m3
#print axioms FreeCumulantCert.quartic_m4
#print axioms FreeCumulantCert.cubic_negative
#print axioms FreeCumulantCert.quartic_negative
