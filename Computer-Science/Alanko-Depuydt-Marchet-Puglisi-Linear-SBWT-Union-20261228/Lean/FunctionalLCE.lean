import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Nat.ModEq
import Lean.Elab.Tactic.Omega

namespace FunctionalLCE
variable {A : Type*}
def Word (A : Type*) := ℕ → A
def shift (x : Word A) (d : ℕ) : Word A := fun i => x (d+i)
def agrees (x y : Word A) (n : ℕ) : Prop := ∀ i < n, x i = y i
def period (x : Word A) (p : ℕ) : Prop := ∀ i, x (p+i) = x i
def validLCE (x y : Word A) (m r : ℕ) : Prop :=
  r ≤ m ∧ agrees x y r ∧ (r < m → x r ≠ y r)

theorem agrees_mono {x y : Word A} {n m : ℕ} (h : agrees x y n) (hm : m ≤ n) :
    agrees x y m := fun i hi => h i (lt_of_lt_of_le hi hm)

theorem agrees_add {x y : Word A} {d n : ℕ} :
    agrees x y (d+n) ↔ agrees x y d ∧ agrees (shift x d) (shift y d) n := by
  constructor
  · intro h
    refine ⟨agrees_mono h (by omega), ?_⟩
    intro i hi
    exact h (d+i) (by omega)
  · rintro ⟨h,k⟩ i hi
    by_cases hd : i < d
    · exact h i hd
    · have hh := k (i-d) (by omega)
      simpa [shift, show d+(i-d)=i by omega] using hh

theorem period_shift {x : Word A} {p : ℕ} (h : period x p) (d : ℕ) :
    period (shift x d) p := by
  intro i
  simpa [shift, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using h (d+i)

theorem period_mod {x : Word A} {p : ℕ} (hp : 0 < p) (h : period x p) (i : ℕ) :
    x i = x (i%p) := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_cases hi : i < p
    · rw [Nat.mod_eq_of_lt hi]
    · have hh : p+(i-p)=i := by omega
      calc
        x i = x (i-p) := (congrArg x hh).symm.trans (h (i-p))
        _ = x ((i-p)%p) := ih _ (by omega)
        _ = x (i%p) := by congr 1; exact (Nat.add_mod_right (i-p) p).symm.trans (congrArg (· % p) (Nat.sub_add_cancel (show p ≤ i by omega)))

theorem shift_period_from_window {y : Word A} {p q : ℕ} (hq : 0 < q)
    (hy : period y q) (h : agrees y (shift y p) q) : period y p := by
  intro i
  have h1 := period_mod hq hy i
  have h2 := period_mod hq (period_shift hy p) i
  exact h2.trans ((h (i%q) (Nat.mod_lt _ hq)).symm.trans h1.symm)

theorem shift_extend {x y : Word A} {p j : ℕ} (hp : 0 < p) (hx : period x p)
    (h0 : agrees x y p) (hs : agrees y (shift y p) j) : agrees x y (p+j) := by
  intro i hi
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_cases h : i < p
    · exact h0 i h
    · have he : p+(i-p)=i := by omega
      calc
        x i = x (i-p) := (congrArg x he).symm.trans (hx (i-p))
        _ = y (i-p) := ih _ (by omega) (by omega)
        _ = y i := by simpa [shift, he] using hs (i-p) (by omega)

theorem shift_first_mismatch {x y : Word A} {p j : ℕ} (hp : 0 < p) (hx : period x p)
    (h0 : agrees x y p) (hs : agrees y (shift y p) j)
    (hm : y j ≠ y (p+j)) :
    agrees x y (p+j) ∧ x (p+j) = y j ∧ x (p+j) ≠ y (p+j) := by
  have h := shift_extend hp hx h0 hs
  have he : x (p+j) = y j := (hx j).trans (h j (by omega))
  exact ⟨h, he, by rw [he]; exact hm⟩

theorem period_equal {x y : Word A} {p : ℕ} (hp : 0 < p)
    (hx : period x p) (hy : period y p) (h : agrees x y p) : x = y := by
  funext i
  exact (period_mod hp hx i).trans ((h _ (Nat.mod_lt _ hp)).trans (period_mod hp hy i).symm)


def Oracle (A : Type*) := Word A → Word A → ℕ → ℕ
def Correct (o : Oracle A) : Prop := ∀ x y m, validLCE x y m (o x y m)

def periodicAgainst (o : Oracle A) (x y : Word A) (p m cap : ℕ) : ℕ :=
  let first := o x y (min p m)
  if first < min p m then first
  else if m ≤ p then m
  else
    let second := o y (shift y p) (min (m-p) cap)
    if second < min (m-p) cap then p+second else m

theorem periodicAgainst_correct (o : Oracle A) (ho : Correct o)
    (x y : Word A) (p m cap : ℕ) (hp : 0 < p) (hx : period x p)
    (hc : cap < m-p → 0 < cap ∧ period y cap) :
    validLCE x y m (periodicAgainst o x y p m cap) := by
  simp only [periodicAgainst]
  have hfirst := ho x y (min p m)
  have hb := hfirst.1
  split
  · rename_i hlt
    exact ⟨le_trans hfirst.1 (Nat.min_le_right _ _), hfirst.2.1,
      fun _ => hfirst.2.2 hlt⟩
  · rename_i hnot
    have he : o x y (min p m) = min p m := by omega
    have h0 : agrees x y (min p m) := by simpa [he] using hfirst.2.1
    split
    · rename_i hm
      exact ⟨le_rfl, by simpa [Nat.min_eq_right hm] using h0, by omega⟩
    · rename_i hm
      have hp' : p ≤ m := by omega
      have h0' : agrees x y p := by simpa [Nat.min_eq_left hp'] using h0
      have hsecond := ho y (shift y p) (min (m-p) cap)
      have hb2 := hsecond.1
      split
      · rename_i hlt
        have hmis := shift_first_mismatch hp hx h0' hsecond.2.1
          (hsecond.2.2 hlt)
        exact ⟨by omega, hmis.1, fun _ => hmis.2.2⟩
      · rename_i hnot
        have he2 : o y (shift y p) (min (m-p) cap) = min (m-p) cap := by omega
        have hs : agrees y (shift y p) (min (m-p) cap) := by
          simpa [he2] using hsecond.2.1
        refine ⟨le_rfl, ?_, by omega⟩
        by_cases hcap : cap < m-p
        · obtain ⟨hcpos, hcp⟩ := hc hcap
          have hy := shift_period_from_window hcpos hcp (by
            simpa [Nat.min_eq_right (le_of_lt hcap)] using hs)
          rw [period_equal hp hx hy h0']
          exact fun _ _ => rfl
        · have ht := shift_extend hp hx h0' (by
            simpa [Nat.min_eq_left (show m-p ≤ cap by omega)] using hs)
          simpa [show p+(m-p)=m by omega] using ht

theorem valid_unique {x y : Word A} {m r s : ℕ}
    (hr : validLCE x y m r) (hs : validLCE x y m s) : r = s := by
  have hrb := hr.1
  have hsb := hs.1
  by_contra h
  rcases lt_or_gt_of_ne h with hlt | hgt
  · exact hr.2.2 (by omega) (hs.2.1 r hlt)
  · exact hs.2.2 (by omega) (hr.2.1 s hgt)

theorem valid_swap {x y : Word A} {m r : ℕ}
    (h : validLCE x y m r) : validLCE y x m r :=
  ⟨h.1, fun i hi => (h.2.1 i hi).symm, fun hi => Ne.symm (h.2.2 hi)⟩

theorem valid_prepend {x y : Word A} {d n r : ℕ} (h : agrees x y d)
    (h' : validLCE (shift x d) (shift y d) n r) :
    validLCE x y (d+n) (d+r) :=
  ⟨Nat.add_le_add_left h'.1 d, agrees_add.mpr ⟨h,h'.2.1⟩, fun hi => h'.2.2 (by omega)⟩

def bothPeriodic (o : Oracle A) (x y : Word A) (p q m : ℕ) : ℕ :=
  if p ≤ q then periodicAgainst o x y p m q
  else periodicAgainst o y x q m p

theorem bothPeriodic_correct (o : Oracle A) (ho : Correct o)
    (x y : Word A) (p q m : ℕ) (hp : 0 < p) (hq : 0 < q)
    (hx : period x p) (hy : period y q) :
    validLCE x y m (bothPeriodic o x y p q m) := by
  unfold bothPeriodic
  split
  · exact periodicAgainst_correct o ho x y p m q hp hx (fun _ => ⟨hq,hy⟩)
  · exact valid_swap (periodicAgainst_correct o ho y x q m p hq hy (fun _ => ⟨hp,hx⟩))

def onePeriodic (o : Oracle A) (x y : Word A) (p q d m : ℕ) : ℕ :=
  let r := min d m
  let j := periodicAgainst o x y p r r
  if j < r then j else r + bothPeriodic o (shift x r) (shift y r) p q (m-r)

theorem onePeriodic_correct (o : Oracle A) (ho : Correct o)
    (x y : Word A) (p q d m : ℕ) (hp : 0 < p) (hq : 0 < q)
    (hx : period x p) (hy : period (shift y d) q) :
    validLCE x y m (onePeriodic o x y p q d m) := by
  simp only [onePeriodic]
  have hj := periodicAgainst_correct o ho x y p (min d m) (min d m) hp hx
    (by omega)
  have hjb := hj.1
  split
  · rename_i hlt
    exact ⟨by omega, hj.2.1, fun _ => hj.2.2 hlt⟩
  · rename_i hnot
    have he : periodicAgainst o x y p (min d m) (min d m) = min d m := by omega
    have h0 : agrees x y (min d m) := by simpa [he] using hj.2.1
    by_cases hd : d ≤ m
    · simp only [Nat.min_eq_left hd]
      have h0' : agrees x y d := by simpa [Nat.min_eq_left hd] using h0
      have h := valid_prepend h0' (bothPeriodic_correct o ho (shift x d) (shift y d)
        p q (m-d) hp hq (period_shift hx d) hy)
      simpa [show d+(m-d)=m by omega] using h
    · simp only [Nat.min_eq_right (show m ≤ d by omega), Nat.sub_self]
      have hz (a b : Word A) : periodicAgainst o a b p 0 q = 0 := by
        unfold periodicAgainst
        simp
      have hz' (a b : Word A) : periodicAgainst o a b q 0 p = 0 := by
        unfold periodicAgainst
        simp
      simp [bothPeriodic, hz, hz']
      exact ⟨le_rfl, by simpa [Nat.min_eq_right (show m ≤ d by omega)] using h0, by omega⟩

def eventual (x : Word A) (d p : ℕ) : Prop := period (shift x d) p

theorem shift_add (x : Word A) (d e : ℕ) : shift (shift x d) e = shift x (d+e) := by
  funext i
  simp [shift, Nat.add_assoc]

def threePhase (o : Oracle A) (x y : Word A) (dx dy p q m : ℕ) : ℕ :=
  let t := min (min dx dy) m
  let j := o x y t
  if j < t then j
  else if m ≤ min dx dy then m
  else if dx ≤ dy then t + onePeriodic o (shift x t) (shift y t) p q (dy-t) (m-t)
  else t + onePeriodic o (shift y t) (shift x t) q p (dx-t) (m-t)

theorem eventual_after_shift {x : Word A} {d p t : ℕ} (h : eventual x d p) (ht : t ≤ d) :
    eventual (shift x t) (d-t) p := by
  unfold eventual at *
  rw [shift_add, show t+(d-t)=d by omega]
  exact h

theorem threePhase_correct (o : Oracle A) (ho : Correct o)
    (x y : Word A) (dx dy p q m : ℕ) (hp : 0 < p) (hq : 0 < q)
    (hx : eventual x dx p) (hy : eventual y dy q) :
    validLCE x y m (threePhase o x y dx dy p q m) := by
  simp only [threePhase]
  have hj := ho x y (min (min dx dy) m)
  have hjb := hj.1
  split
  · rename_i hlt
    exact ⟨by omega, hj.2.1, fun _ => hj.2.2 hlt⟩
  · rename_i hnot
    have he : o x y (min (min dx dy) m) = min (min dx dy) m := by omega
    have h0 : agrees x y (min (min dx dy) m) := by rw [← he]; exact hj.2.1
    split
    · rename_i hm
      exact ⟨le_rfl, by simpa [Nat.min_eq_right hm] using h0, by omega⟩
    · rename_i hm
      have hmt : min dx dy ≤ m := by omega
      simp only [Nat.min_eq_left hmt] at h0 ⊢
      split
      · rename_i hd
        simp only [Nat.min_eq_left hd] at h0 ⊢
        have h := valid_prepend h0 (onePeriodic_correct o ho (shift x dx) (shift y dx)
          p q (dy-dx) (m-dx) hp hq hx (eventual_after_shift hy hd))
        simpa [show dx+(m-dx)=m by omega] using h
      · rename_i hd
        have hd' : dy ≤ dx := by omega
        simp only [Nat.min_eq_right hd'] at h0 ⊢
        have h := valid_prepend h0 (valid_swap (onePeriodic_correct o ho (shift y dy) (shift x dy)
          q p (dx-dy) (m-dy) hq hp hy (eventual_after_shift hx hd')))
        simpa [show dy+(m-dy)=m by omega] using h

def scan [DecidableEq A] (x y : Word A) : ℕ → ℕ
  | 0 => 0
  | n+1 => if x 0 = y 0 then 1 + scan (shift x 1) (shift y 1) n else 0

theorem scan_correct [DecidableEq A] : Correct (scan : Oracle A) := by
  intro x y m
  induction m generalizing x y with
  | zero => rw [scan]; exact ⟨le_rfl, fun _ h => by omega, by omega⟩
  | succ n ih =>
    rw [scan]
    split
    · rename_i h
      have h0 : agrees x y 1 := by
        intro i hi
        simpa [show i=0 by omega] using h
      simpa [Nat.add_comm] using valid_prepend h0 (ih (shift x 1) (shift y 1))
    · rename_i h
      exact ⟨by omega, fun _ hi => by omega, fun _ => h⟩

theorem actual_threePhase_scan [DecidableEq A] (x y : Word A)
    (dx dy p q m : ℕ) (hp : 0 < p) (hq : 0 < q)
    (hx : eventual x dx p) (hy : eventual y dy q) :
    threePhase scan x y dx dy p q m = scan x y m :=
  valid_unique (threePhase_correct scan scan_correct x y dx dy p q m hp hq hx hy)
    (scan_correct x y m)

theorem period_window_equal {x y : Word A} {p q : ℕ} (hp : 0 < p) (hq : 0 < q)
    (hx : period x p) (hy : period y q) (h : agrees x y (p+q)) : x = y := by
  have h0 := agrees_mono h (show p ≤ p+q by omega)
  have hs : agrees y (shift y p) q := by
    intro i hi
    exact (h i (by omega)).symm.trans ((hx i).symm.trans (h (p+i) (by omega)))
  exact period_equal hp hx (shift_period_from_window hq hy hs) h0

theorem eventual_window_equal {x y : Word A} {dx dy p q : ℕ} (hp : 0 < p) (hq : 0 < q)
    (hx : eventual x dx p) (hy : eventual y dy q) :
    agrees x y (max dx dy+p+q) ↔ x = y := by
  constructor
  · intro h
    let d := max dx dy
    have h' : agrees x y (d+(p+q)) := by simpa [d, Nat.add_assoc] using h
    obtain ⟨h0,h1⟩ := agrees_add.mp h'
    have hx' : period (shift x d) p := by
      have ht := period_shift hx (d-dx)
      rwa [shift_add, show dx+(d-dx)=d by dsimp [d]; omega] at ht
    have hy' : period (shift y d) q := by
      have ht := period_shift hy (d-dy)
      rwa [shift_add, show dy+(d-dy)=d by dsimp [d]; omega] at ht
    have he := period_window_equal hp hq hx' hy' h1
    funext i
    by_cases hi : i < d
    · exact h0 i hi
    · have ht := congrFun he (i-d)
      simpa [shift, show d+(i-d)=i by omega] using ht
  · rintro rfl i _
    rfl

section Graph
variable {V : Type*}

def orbitWord (f : V → V) (label : V → A) (x : V) : Word A :=
  fun i => label (f^[i] x)

theorem orbitWord_shift (f : V → V) (label : V → A) (x : V) (d : ℕ) :
    shift (orbitWord f label x) d = orbitWord f label (f^[d] x) := by
  funext i
  simp [shift, orbitWord, Nat.add_comm d i, Function.iterate_add_apply]

theorem orbitWord_eventual (f : V → V) (label : V → A) (x : V) {d p : ℕ}
    (h : f^[p] (f^[d] x) = f^[d] x) : eventual (orbitWord f label x) d p := by
  unfold eventual
  rw [orbitWord_shift]
  intro i
  simp [orbitWord, Nat.add_comm p i, Function.iterate_add_apply, h]

theorem orbit_period_exists [Fintype V] (f : V → V) (x : V) :
    ∃ d p : ℕ, 0 < p ∧ d+p ≤ Fintype.card V ∧ f^[p] (f^[d] x) = f^[d] x := by
  obtain ⟨i,j,hne,he⟩ :=
    Fintype.exists_ne_map_eq_of_card_lt (fun a : Fin (Fintype.card V+1) => f^[a.val] x)
      (by simp)
  have hne' : i.val ≠ j.val := fun hh => hne (Fin.ext hh)
  wlog hlt : i.val < j.val generalizing i j
  · exact this j i (Ne.symm hne) he.symm (Ne.symm hne') (by omega)
  refine ⟨i.val,j.val-i.val,by omega,by omega,?_⟩
  rw [← Function.iterate_add_apply, show j.val-i.val+i.val=j.val by omega]
  exact he.symm

theorem orbit_comparator [DecidableEq A] [Fintype V] (f : V → V) (label : V → A) (x y : V) :
    ∃ dx dy p q : ℕ, 0 < p ∧ 0 < q ∧ dx+p ≤ Fintype.card V ∧
      dy+q ≤ Fintype.card V ∧
      (∀ m, threePhase scan (orbitWord f label x) (orbitWord f label y) dx dy p q m =
        scan (orbitWord f label x) (orbitWord f label y) m) ∧
      (agrees (orbitWord f label x) (orbitWord f label y) (max dx dy+p+q) ↔
        orbitWord f label x = orbitWord f label y) := by
  obtain ⟨dx,p,hp,hxp,hx⟩ := orbit_period_exists f x
  obtain ⟨dy,q,hq,hyq,hy⟩ := orbit_period_exists f y
  have hx' := orbitWord_eventual f label x hx
  have hy' := orbitWord_eventual f label y hy
  exact ⟨dx,dy,p,q,hp,hq,hxp,hyq,
    fun m => actual_threePhase_scan _ _ _ _ _ _ _ hp hq hx' hy',
    eventual_window_equal hp hq hx' hy'⟩


theorem orbitLabel_mod {f : V → V} {label : V → A} {x : V} {q : ℕ}
    (hq : 0 < q) (h : f^[q] x = x) (i : ℕ) :
    orbitWord f label x i = orbitWord f label x (i%q) := by
  have ht := orbitWord_eventual f label x (d:=0) (p:=q) (by simpa using h)
  have hh : period (orbitWord f label x) q := by
    have e : shift (orbitWord f label x) 0 = orbitWord f label x := by funext i; simp [shift]
    unfold eventual at ht
    rwa [e] at ht
  exact period_mod hq hh i

def tripleCycle (f : V → V) (label : V → A) (x : V) (q : ℕ) :
    Fin (3*q) → A :=
  fun i => orbitWord f label x (i.val%q)

theorem tripleCycle_exact {f : V → V} {label : V → A} {x : V} {q : ℕ}
    (hq : 0 < q) (h : f^[q] x = x) (phase : Fin q)
    (j : ℕ) (hj : j < 2*q) :
    tripleCycle f label x q ⟨phase.val+j, by omega⟩ =
      orbitWord f label (f^[phase.val] x) j := by
  unfold tripleCycle
  rw [← orbitLabel_mod hq h, ← orbitWord_shift]
  rfl

theorem tripleCycle_shift_exact {f : V → V} {label : V → A} {x : V} {q p : ℕ}
    (hq : 0 < q) (h : f^[q] x = x) (phase : Fin q) (hpq : p ≤ q)
    (j : ℕ) (hj : j < q) :
    tripleCycle f label x q ⟨phase.val+p+j, by omega⟩ =
      shift (orbitWord f label (f^[phase.val] x)) p j := by
  have hh := tripleCycle_exact (label:=label) hq h phase (p+j) (by omega)
  simpa [Nat.add_assoc, shift] using hh

-- A transient prefix followed by the designated first copy of its cycle.
def unrolled (f : V → V) (label : V → A) (x : V) (d q phase : ℕ) :
    Fin (d+3*q-phase) → A :=
  fun i => if i.val < d then orbitWord f label x i.val
    else orbitWord f label (f^[d] x) ((i.val-d)%q)

theorem unrolled_exact {f : V → V} {label : V → A} {x : V} {d q phase : ℕ}
    (hq : 0 < q) (h : f^[q] (f^[d] x) = f^[d] x)
    (i : Fin (d+3*q-phase)) :
    unrolled f label x d q phase i = orbitWord f label x i.val := by
  unfold unrolled
  split
  · rfl
  · rename_i hi
    rw [← orbitLabel_mod hq h, ← orbitWord_shift]
    simp [shift, show d+(i.val-d)=i.val by omega]

theorem designated_capacity {d q phase : ℕ} (hp : phase < q) :
    d+2*q+1 ≤ d+3*q-phase := by omega

end Graph

def window (x : Word A) (m : ℕ) : Fin m → A := fun i => x i.val


def padded (m : ℕ) (x : Fin m → A) : Word (Option A) :=
  fun i => if h : i < m then some (x ⟨i,h⟩) else none

def finiteScan [DecidableEq A] (m : ℕ) (x y : Fin m → A) : ℕ :=
  scan (padded m x) (padded m y) m

theorem finiteScan_correct [DecidableEq A] (x y : Word A) (m : ℕ) :
    finiteScan m (window x m) (window y m) = scan x y m := by
  apply valid_unique (m := m) _ (scan_correct x y m)
  have h := scan_correct (padded m (window x m)) (padded m (window y m)) m
  refine ⟨h.1, ?_, ?_⟩
  · intro i hi
    have hi' : i < m := lt_of_lt_of_le hi h.1
    have hh := h.2.1 i hi
    simpa [padded, window, hi'] using hh
  · intro hi he
    change scan (padded m (window x m)) (padded m (window y m)) m < m at hi
    change x (scan (padded m (window x m)) (padded m (window y m)) m) =
      y (scan (padded m (window x m)) (padded m (window y m)) m) at he
    apply h.2.2 hi
    simp [padded,window,hi,he]

def finiteOracle [DecidableEq A] : Oracle A :=
  fun x y m => finiteScan m (window x m) (window y m)

theorem finiteOracle_correct [DecidableEq A] : Correct (finiteOracle : Oracle A) := by
  intro x y m
  rw [finiteOracle, finiteScan_correct]
  exact scan_correct x y m

theorem finite_window_comparator [DecidableEq A] (x y : Word A)
    (dx dy p q m : ℕ) (hp : 0 < p) (hq : 0 < q)
    (hx : eventual x dx p) (hy : eventual y dy q) :
    threePhase finiteOracle x y dx dy p q m = scan x y m :=
  valid_unique (threePhase_correct _ finiteOracle_correct _ _ _ _ _ _ _ hp hq hx hy)
    (scan_correct x y m)


-- Charges exactly the two possible bounded window queries in the periodic stage.
def periodicCaps (o : Oracle A) (x y : Word A) (p m cap : ℕ) : List ℕ :=
  if o x y (min p m) < min p m then [min p m]
  else if m ≤ p then [min p m] else [min p m, min (m-p) cap]

theorem periodicCaps_length (o : Oracle A) (x y : Word A) (p m cap : ℕ) :
    (periodicCaps o x y p m cap).length ≤ 2 := by
  unfold periodicCaps
  split
  · simp
  · split <;> simp

theorem periodicCaps_bound (o : Oracle A) (x y : Word A) (p m cap b : ℕ)
    (hp : p ≤ b) (hc : cap ≤ b) :
    ∀ z ∈ periodicCaps o x y p m cap, z ≤ b := by
  unfold periodicCaps
  split
  · simp; omega
  · split
    · simp; omega
    · simp; omega

def bothCaps (o : Oracle A) (x y : Word A) (p q m : ℕ) : List ℕ :=
  if p ≤ q then periodicCaps o x y p m q else periodicCaps o y x q m p

theorem bothCaps_length (o : Oracle A) (x y : Word A) (p q m : ℕ) :
    (bothCaps o x y p q m).length ≤ 2 := by
  unfold bothCaps
  split <;> exact periodicCaps_length ..

theorem bothCaps_bound (o : Oracle A) (x y : Word A) (p q m b : ℕ)
    (hp : p ≤ b) (hq : q ≤ b) :
    ∀ z ∈ bothCaps o x y p q m, z ≤ b := by
  unfold bothCaps
  split
  · exact periodicCaps_bound _ _ _ _ _ _ _ hp hq
  · exact periodicCaps_bound _ _ _ _ _ _ _ hq hp

def oneCaps (o : Oracle A) (x y : Word A) (p q d m : ℕ) : List ℕ :=
  let r := min d m
  periodicCaps o x y p r r ++
    if periodicAgainst o x y p r r < r then [] else
      bothCaps o (shift x r) (shift y r) p q (m-r)

theorem oneCaps_length (o : Oracle A) (x y : Word A) (p q d m : ℕ) :
    (oneCaps o x y p q d m).length ≤ 4 := by
  simp only [oneCaps,List.length_append]
  have h := periodicCaps_length o x y p (min d m) (min d m)
  split
  · simp; omega
  · have h' := bothCaps_length o (shift x (min d m)) (shift y (min d m)) p q (m-min d m)
    omega

theorem oneCaps_bound (o : Oracle A) (x y : Word A) (p q d m b : ℕ)
    (hp : p ≤ b) (hq : q ≤ b) (hd : d ≤ b) :
    ∀ z ∈ oneCaps o x y p q d m, z ≤ b := by
  intro z hz
  simp only [oneCaps,List.mem_append] at hz
  rcases hz with hz | hz
  · exact periodicCaps_bound _ _ _ _ _ _ _ hp (by omega) z hz
  · split at hz
    · simp at hz
    · exact bothCaps_bound _ _ _ _ _ _ _ hp hq z hz

def threeCaps (o : Oracle A) (x y : Word A) (dx dy p q m : ℕ) : List ℕ :=
  let t := min (min dx dy) m
  t :: if o x y t < t then []
       else if m ≤ min dx dy then []
       else if dx ≤ dy then oneCaps o (shift x t) (shift y t) p q (dy-t) (m-t)
       else oneCaps o (shift y t) (shift x t) q p (dx-t) (m-t)

theorem threeCaps_length (o : Oracle A) (x y : Word A) (dx dy p q m : ℕ) :
    (threeCaps o x y dx dy p q m).length ≤ 5 := by
  simp only [threeCaps,List.length_cons]
  split
  · simp
  · split
    · simp
    · split <;> have h := oneCaps_length (o:=o)
      all_goals apply Nat.succ_le_succ; exact oneCaps_length ..

theorem threeCaps_bound (o : Oracle A) (x y : Word A) (dx dy p q m b : ℕ)
    (hx : dx ≤ b) (hy : dy ≤ b) (hp : p ≤ b) (hq : q ≤ b) :
    ∀ z ∈ threeCaps o x y dx dy p q m, z ≤ b := by
  intro z hz
  simp only [threeCaps,List.mem_cons] at hz
  rcases hz with rfl | hz
  · omega
  · split at hz
    · simp at hz
    · split at hz
      · simp at hz
      · split at hz
        · exact oneCaps_bound _ _ _ _ _ _ _ _ hp hq (by omega) z hz
        · exact oneCaps_bound _ _ _ _ _ _ _ _ hq hp (by omega) z hz

def lexLT [LT A] (x y : Word A) (m : ℕ) : Prop :=
  ∃ j < m, agrees x y j ∧ x j < y j

theorem lexLT_iff [LinearOrder A] {x y : Word A} {m r : ℕ}
    (h : validLCE x y m r) :
    lexLT x y m ↔ r < m ∧ x r < y r := by
  constructor
  · rintro ⟨j,hj,h0,hlt⟩
    have hr : r = j := valid_unique h ⟨by omega,h0,fun _ => ne_of_lt hlt⟩
    simpa [hr] using And.intro hj hlt
  · rintro ⟨hr,hlt⟩
    exact ⟨r,hr,h.2.1,hlt⟩

theorem actual_lexLT [LinearOrder A] [DecidableEq A] (x y : Word A)
    (dx dy p q m : ℕ) (hp : 0 < p) (hq : 0 < q)
    (hx : eventual x dx p) (hy : eventual y dy q) :
    lexLT x y m ↔
      threePhase finiteOracle x y dx dy p q m < m ∧
      x (threePhase finiteOracle x y dx dy p q m) <
        y (threePhase finiteOracle x y dx dy p q m) :=
  lexLT_iff (threePhase_correct _ finiteOracle_correct _ _ _ _ _ _ _ hp hq hx hy)


theorem full_finite_functional_comparison [Fintype V] [LinearOrder A] [DecidableEq A]
    (f : V → V) (label : V → A) (x y : V) :
    ∃ dx dy p q : ℕ, 0 < p ∧ 0 < q ∧ dx+p ≤ Fintype.card V ∧
      dy+q ≤ Fintype.card V ∧
      (∀ m, let r := threePhase finiteOracle (orbitWord f label x) (orbitWord f label y) dx dy p q m
        validLCE (orbitWord f label x) (orbitWord f label y) m r ∧
        (lexLT (orbitWord f label x) (orbitWord f label y) m ↔
          r < m ∧ orbitWord f label x r < orbitWord f label y r) ∧
        (threeCaps finiteOracle (orbitWord f label x) (orbitWord f label y) dx dy p q m).length ≤ 5 ∧
        (∀ z ∈ threeCaps finiteOracle (orbitWord f label x) (orbitWord f label y) dx dy p q m,
          z ≤ Fintype.card V)) ∧
      (agrees (orbitWord f label x) (orbitWord f label y) (max dx dy+p+q) ↔
        orbitWord f label x = orbitWord f label y) := by
  obtain ⟨dx,p,hp,hxp,hx⟩ := orbit_period_exists f x
  obtain ⟨dy,q,hq,hyq,hy⟩ := orbit_period_exists f y
  have hx' := orbitWord_eventual f label x hx
  have hy' := orbitWord_eventual f label y hy
  refine ⟨dx,dy,p,q,hp,hq,hxp,hyq,?_,eventual_window_equal hp hq hx' hy'⟩
  intro m
  dsimp only
  have h := threePhase_correct finiteOracle finiteOracle_correct _ _ dx dy p q m hp hq hx' hy'
  exact ⟨h,lexLT_iff h,threeCaps_length ..,threeCaps_bound _ _ _ _ _ _ _ _ _
    (by omega) (by omega) (by omega) (by omega)⟩


def fullLCE [DecidableEq A] (x y : Word A) (dx dy p q : ℕ) : Option ℕ :=
  let b := max dx dy+p+q
  let r := threePhase finiteOracle x y dx dy p q b
  if r < b then some r else none

theorem fullLCE_none [DecidableEq A] (x y : Word A) (dx dy p q : ℕ)
    (hp : 0 < p) (hq : 0 < q) (hx : eventual x dx p) (hy : eventual y dy q) :
    fullLCE x y dx dy p q = none ↔ x = y := by
  have hr := threePhase_correct finiteOracle finiteOracle_correct x y dx dy p q
    (max dx dy+p+q) hp hq hx hy
  have hrb := hr.1
  simp only [fullLCE]
  constructor
  · intro h
    split at h
    · contradiction
    · rename_i hnot
      have he : threePhase finiteOracle x y dx dy p q (max dx dy+p+q) =
          max dx dy+p+q := by omega
      exact (eventual_window_equal hp hq hx hy).mp (he ▸ hr.2.1)
  · intro h
    subst y
    split
    · rename_i hlt
      exact False.elim (hr.2.2 hlt rfl)
    · rfl

theorem fullLCE_some [DecidableEq A] (x y : Word A) (dx dy p q r : ℕ)
    (hp : 0 < p) (hq : 0 < q) (hx : eventual x dx p) (hy : eventual y dy q)
    (h : fullLCE x y dx dy p q = some r) :
    agrees x y r ∧ x r ≠ y r ∧ r < max dx dy+p+q := by
  have hr := threePhase_correct finiteOracle finiteOracle_correct x y dx dy p q
    (max dx dy+p+q) hp hq hx hy
  simp only [fullLCE] at h
  split at h
  · rename_i hlt
    have he := Option.some.inj h
    exact he ▸ ⟨hr.2.1,hr.2.2 hlt,hlt⟩
  · contradiction

theorem cutoff_bound {N dx dy p q : ℕ} (hx : dx+p ≤ N) (hy : dy+q ≤ N) :
    max dx dy+p+q ≤ 2*N := by omega

end FunctionalLCE

#print axioms FunctionalLCE.Word
#print axioms FunctionalLCE.shift
#print axioms FunctionalLCE.agrees
#print axioms FunctionalLCE.period
#print axioms FunctionalLCE.validLCE
#print axioms FunctionalLCE.agrees_mono
#print axioms FunctionalLCE.agrees_add
#print axioms FunctionalLCE.period_shift
#print axioms FunctionalLCE.period_mod
#print axioms FunctionalLCE.shift_period_from_window
#print axioms FunctionalLCE.shift_extend
#print axioms FunctionalLCE.shift_first_mismatch
#print axioms FunctionalLCE.period_equal
#print axioms FunctionalLCE.Oracle
#print axioms FunctionalLCE.Correct
#print axioms FunctionalLCE.periodicAgainst
#print axioms FunctionalLCE.periodicAgainst_correct
#print axioms FunctionalLCE.valid_unique
#print axioms FunctionalLCE.valid_swap
#print axioms FunctionalLCE.valid_prepend
#print axioms FunctionalLCE.bothPeriodic
#print axioms FunctionalLCE.bothPeriodic_correct
#print axioms FunctionalLCE.onePeriodic
#print axioms FunctionalLCE.onePeriodic_correct
#print axioms FunctionalLCE.eventual
#print axioms FunctionalLCE.shift_add
#print axioms FunctionalLCE.threePhase
#print axioms FunctionalLCE.eventual_after_shift
#print axioms FunctionalLCE.threePhase_correct
#print axioms FunctionalLCE.scan
#print axioms FunctionalLCE.scan_correct
#print axioms FunctionalLCE.actual_threePhase_scan
#print axioms FunctionalLCE.period_window_equal
#print axioms FunctionalLCE.eventual_window_equal
#print axioms FunctionalLCE.orbitWord
#print axioms FunctionalLCE.orbitWord_shift
#print axioms FunctionalLCE.orbitWord_eventual
#print axioms FunctionalLCE.orbit_period_exists
#print axioms FunctionalLCE.orbit_comparator
#print axioms FunctionalLCE.orbitLabel_mod
#print axioms FunctionalLCE.tripleCycle
#print axioms FunctionalLCE.tripleCycle_exact
#print axioms FunctionalLCE.tripleCycle_shift_exact
#print axioms FunctionalLCE.unrolled
#print axioms FunctionalLCE.unrolled_exact
#print axioms FunctionalLCE.designated_capacity
#print axioms FunctionalLCE.window
#print axioms FunctionalLCE.padded
#print axioms FunctionalLCE.finiteScan
#print axioms FunctionalLCE.finiteScan_correct
#print axioms FunctionalLCE.finiteOracle
#print axioms FunctionalLCE.finiteOracle_correct
#print axioms FunctionalLCE.finite_window_comparator
#print axioms FunctionalLCE.periodicCaps
#print axioms FunctionalLCE.periodicCaps_length
#print axioms FunctionalLCE.periodicCaps_bound
#print axioms FunctionalLCE.bothCaps
#print axioms FunctionalLCE.bothCaps_length
#print axioms FunctionalLCE.bothCaps_bound
#print axioms FunctionalLCE.oneCaps
#print axioms FunctionalLCE.oneCaps_length
#print axioms FunctionalLCE.oneCaps_bound
#print axioms FunctionalLCE.threeCaps
#print axioms FunctionalLCE.threeCaps_length
#print axioms FunctionalLCE.threeCaps_bound
#print axioms FunctionalLCE.lexLT
#print axioms FunctionalLCE.lexLT_iff
#print axioms FunctionalLCE.actual_lexLT
#print axioms FunctionalLCE.full_finite_functional_comparison
#print axioms FunctionalLCE.fullLCE
#print axioms FunctionalLCE.fullLCE_none
#print axioms FunctionalLCE.fullLCE_some
#print axioms FunctionalLCE.cutoff_bound
