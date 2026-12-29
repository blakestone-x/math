import Mathlib.Tactic
namespace TemporalCompiler
abbrev Col := Fin 3
abbrev Row (α : Type) := Sum α Bool
abbrev V (α : Type) := Sum (Row α) Col
def old (x : α) : V α := .inl (.inl x)
def bridge : V α := .inl (.inr false)
def anti : V α := .inl (.inr true)
def col (j : Col) : V α := .inr j
def N (p : ℕ) := 2*p+10
def offset (p : ℕ) (j : Col) : ℕ :=
  match j.val with
  | 0 => N p
  | 1 => 2*N p+1
  | _ => 3*N p
def brTime (p : ℕ) (j : Col) : ℕ :=
  match j.val with
  | 0 => 2*N p-1
  | 1 => 2*N p+1
  | _ => 4*N p-1
def anTime (p : ℕ) (j : Col) : ℕ :=
  match j.val with
  | 0 => 5*N p+3
  | 1 => 5*N p+2
  | _ => 1
def endpoint (p : ℕ) (rank : α → Col → ℕ) : Row α → Col → ℕ
  | .inl x, j => offset p j + rank x j
  | .inr false, j => brTime p j
  | .inr true, j => anTime p j

def cmp (strict : Bool) (x y : ℕ) : Prop := if strict then x < y else x ≤ y
theorem cmp_of_lt {strict : Bool} {x y : ℕ} (h : x < y) : cmp strict x y := by
  cases strict <;> simp [cmp] <;> omega
theorem cmp_mono {strict : Bool} {a b c d : ℕ} (h : cmp strict b c)
    (hab : a ≤ b) (hcd : c ≤ d) : cmp strict a d := by
  cases strict <;> simp [cmp] at * <;> omega
theorem cmp_iff_lt_of_ne {strict : Bool} {x y : ℕ} (h : x ≠ y) :
    cmp strict x y ↔ x < y := by
  cases strict <;> simp [cmp]
  omega
theorem cmp_add_left (strict : Bool) (a x y : ℕ) :
    cmp strict (a+x) (a+y) ↔ cmp strict x y := by
  cases strict <;> simp [cmp]

def timeSet (p : ℕ) (l h : α → Col → ℕ) (r : Row α) (j : Col) (t : ℕ) : Prop :=
  t = endpoint p l r j ∨ t = endpoint p h r j

def E (p : ℕ) (l h : α → Col → ℕ) : V α → V α → ℕ → Prop
  | .inl r, .inr j, t => timeSet p l h r j t
  | .inr j, .inl r, t => timeSet p l h r j t
  | _, _, _ => False

def Walk (edge : V α → V α → ℕ → Prop) (strict : Bool) :
    ℕ → V α → V α → ℕ → Prop
  | 0, u, v, _ => u = v
  | n+1, u, v, b => ∃ w t, edge u w t ∧ cmp strict b t ∧ Walk edge strict n w v t

def exactDist (edge : V α → V α → ℕ → Prop) (strict : Bool) (u v : V α) (d : ℕ) : Prop :=
  Walk edge strict d u v 0 ∧ ∀ n < d, ¬ Walk edge strict n u v 0

section
variable {α : Type} (p : ℕ) (l h : α → Col → ℕ)
variable (bounds : ∀ x j, 1 ≤ l x j ∧ l x j ≤ h x j ∧ h x j ≤ 2*p)
include bounds in
theorem endpoint_order (r : Row α) (j : Col) : endpoint p l r j ≤ endpoint p h r j := by
  cases r with
  | inl x => simp [endpoint, (bounds x j).2.1]
  | inr b => cases b <;> simp [endpoint]
include bounds in
theorem endpoint_pos (r : Row α) (j : Col) : 0 < endpoint p l r j := by
  cases r with
  | inl x => have hb := (bounds x j).1; simp [endpoint]; omega
  | inr b => cases b <;> fin_cases j <;> simp [endpoint, brTime, anTime, N] <;> omega
include bounds in
theorem time_between {r : Row α} {j : Col} {t : ℕ} (ht : timeSet p l h r j t) :
    endpoint p l r j ≤ t ∧ t ≤ endpoint p h r j := by
  rcases ht with he | he
  · rw [he]; exact ⟨le_rfl, endpoint_order p l h bounds r j⟩
  · rw [he]; exact ⟨endpoint_order p l h bounds r j, le_rfl⟩
include bounds in
theorem twoRow (strict : Bool) (r s : Row α) :
    Walk (E p l h) strict 2 (.inl r) (.inl s) 0 ↔
      ∃ j : Col, cmp strict (endpoint p l r j) (endpoint p h s j) := by
  constructor
  · rintro ⟨w,t, hw, _, z,t', hz, hcmp, he⟩
    cases w with
    | inl a => exact False.elim hw
    | inr j =>
      change z = Sum.inl s at he
      subst z
      exact ⟨j, cmp_mono hcmp (time_between p l h bounds hw).1
        (time_between p l h bounds hz).2⟩
  · rintro ⟨j,hcmp⟩
    exact ⟨.inr j, endpoint p l r j, Or.inl rfl,
      cmp_of_lt (endpoint_pos p l h bounds r j), .inl s, endpoint p h s j,
      Or.inr rfl,hcmp,rfl⟩

include bounds in
theorem twoCol (strict : Bool) (i j : Col) :
    Walk (E p l h) strict 2 (.inr i) (.inr j) 0 ↔
      ∃ r : Row α, cmp strict (endpoint p l r i) (endpoint p h r j) := by
  constructor
  · rintro ⟨w,t, hw, _, z,t', hz, hcmp, he⟩
    cases w with
    | inr k => exact False.elim hw
    | inl r =>
      change z = Sum.inr j at he
      subst z
      exact ⟨r, cmp_mono hcmp (time_between p l h bounds hw).1
        (time_between p l h bounds hz).2⟩
  · rintro ⟨r,hcmp⟩
    exact ⟨.inl r, endpoint p l r i, Or.inl rfl,
      cmp_of_lt (endpoint_pos p l h bounds r i), .inr j, endpoint p h r j,
      Or.inr rfl,hcmp,rfl⟩
end
section
variable {α : Type} (p : ℕ) (l h : α → Col → ℕ)
variable (bounds : ∀ x j, 1 ≤ l x j ∧ l x j ≤ h x j ∧ h x j ≤ 2*p)

include bounds in
theorem old_col_inc (x : α) (i j : Col) (hij : i < j) :
    endpoint p h (.inl x) i < endpoint p l (.inl x) j := by
  have hi := bounds x i
  have hj := bounds x j
  fin_cases i <;> fin_cases j <;> simp [endpoint,offset,N] at * <;> omega

theorem anti_col_dec (i j : Col) (hij : j < i) :
    endpoint p h (.inr true) i < endpoint p l (.inr true) j := by
  fin_cases i <;> fin_cases j <;> simp [endpoint,anTime,N] at *

include bounds in
theorem old_to_bridge (x : α) :
    endpoint p h (.inl x) 0 < endpoint p l (.inr false) 0 := by
  have hx := bounds x 0
  simp [endpoint,brTime,offset,N]
  omega
include bounds in
theorem bridge_to_old (x : α) :
    endpoint p h (.inr false) 1 < endpoint p l (.inl x) 1 := by
  have hx := bounds x 1
  simp [endpoint,brTime,offset,N]
  omega
theorem bridge_advance :
    endpoint p h (.inr false) 0 < endpoint p l (.inr false) 1 := by
  simp [endpoint,brTime,N]

include bounds in
theorem row_to_anti (r : Row α) (hr : r ≠ .inr true) :
    endpoint p h r 0 < endpoint p l (.inr true) 0 := by
  cases r with
  | inl x =>
    have hx := bounds x 0
    simp [endpoint,offset,anTime,N]
    omega
  | inr b =>
    cases b
    · simp [endpoint,brTime,anTime,N]; omega
    · exact False.elim (hr rfl)
include bounds in
theorem anti_to_row (r : Row α) (hr : r ≠ .inr true) :
    endpoint p h (.inr true) 2 < endpoint p l r 2 := by
  cases r with
  | inl x =>
    have hx := bounds x 2
    simp [endpoint,offset,anTime,N]
    omega
  | inr b =>
    cases b
    · simp [endpoint,brTime,anTime,N]; omega
    · exact False.elim (hr rfl)

include bounds in
theorem fourOld (strict : Bool) (x y : α) :
    Walk (E p l h) strict 4 (old x) (old y) 0 := by
  refine ⟨col 0, endpoint p l (.inl x) 0, Or.inl rfl, cmp_of_lt (endpoint_pos p l h bounds _ _),
    bridge, endpoint p l (.inr false) 0, Or.inl rfl, ?_,
    col 1, endpoint p l (.inr false) 1, Or.inl rfl, ?_,
    old y, endpoint p l (.inl y) 1, Or.inl rfl, ?_, rfl⟩
  · exact cmp_of_lt (lt_of_le_of_lt (endpoint_order p l h bounds _ _) (old_to_bridge p l h bounds x))
  · exact cmp_of_lt (lt_of_le_of_lt (endpoint_order p l h bounds _ _) (bridge_advance p l h))
  · exact cmp_of_lt (lt_of_le_of_lt (endpoint_order p l h bounds _ _) (bridge_to_old p l h bounds y))

end

def side : V α → Bool
  | .inl _ => false
  | .inr _ => true

theorem edge_side {u v : V α} {p : ℕ} {l h : α → Col → ℕ} {t : ℕ}
    (he : E p l h u v t) : side u ≠ side v := by
  cases u <;> cases v <;> simp [E,side] at *

theorem one_same {u v : V α} {p : ℕ} {l h : α → Col → ℕ} {b : ℕ} {strict : Bool}
    (hs : side u = side v) : ¬ Walk (E p l h) strict 1 u v b := by
  rintro ⟨w,t,hw,_,he⟩
  change w = v at he
  subst w
  exact edge_side hw hs

theorem three_same {u v : V α} {p : ℕ} {l h : α → Col → ℕ} {b : ℕ} {strict : Bool}
    (hs : side u = side v) : ¬ Walk (E p l h) strict 3 u v b := by
  rintro ⟨w,t,hw,_,z,t',hz,_,a,t'',ha,_,he⟩
  change a = v at he
  subst a
  have h1 := edge_side hw
  have h2 := edge_side hz
  have h3 := edge_side ha
  cases hu : side u <;> cases hv : side v <;>
    cases hw' : side w <;> cases hz' : side z <;> simp_all

theorem exact_two {u v : V α} {p : ℕ} {l h : α → Col → ℕ} {strict : Bool}
    (hne : u ≠ v) (hs : side u = side v)
    (hw : Walk (E p l h) strict 2 u v 0) : exactDist (E p l h) strict u v 2 := by
  refine ⟨hw, ?_⟩
  intro n hn
  interval_cases n
  · exact hne
  · exact one_same hs

theorem exact_four {u v : V α} {p : ℕ} {l h : α → Col → ℕ} {strict : Bool}
    (hne : u ≠ v) (hs : side u = side v)
    (hw : Walk (E p l h) strict 4 u v 0)
    (h2 : ¬ Walk (E p l h) strict 2 u v 0) : exactDist (E p l h) strict u v 4 := by
  refine ⟨hw, ?_⟩
  intro n hn
  interval_cases n
  · exact hne
  · exact one_same hs
  · exact h2
  · exact three_same hs

theorem exact_zero (edge : V α → V α → ℕ → Prop) (strict : Bool) (v : V α) :
    exactDist edge strict v v 0 := by simp [exactDist,Walk]

section
variable {α : Type} (p : ℕ) (l h : α → Col → ℕ)
variable (bounds : ∀ x j, 1 ≤ l x j ∧ l x j ≤ h x j ∧ h x j ≤ 2*p)
include bounds in
theorem cross1 (strict : Bool) (r : Row α) (j : Col) :
    exactDist (E p l h) strict (.inl r) (.inr j) 1 ∧
    exactDist (E p l h) strict (.inr j) (.inl r) 1 := by
  constructor
  · refine ⟨⟨.inr j, endpoint p l r j, Or.inl rfl,
      cmp_of_lt (endpoint_pos p l h bounds r j), rfl⟩, ?_⟩
    intro n hn
    interval_cases n
    simp [Walk]
  · refine ⟨⟨.inl r, endpoint p l r j, Or.inl rfl,
      cmp_of_lt (endpoint_pos p l h bounds r j), rfl⟩, ?_⟩
    intro n hn
    interval_cases n
    simp [Walk]

include bounds in
theorem col2 (strict : Bool) (x0 : α) (i j : Col) (hne : i ≠ j) :
    exactDist (E p l h) strict (.inr i) (.inr j) 2 := by
  apply exact_two (u := Sum.inr i) (v := Sum.inr j) (by simpa) rfl
  apply (twoCol p l h bounds strict i j).mpr
  rcases lt_or_gt_of_ne hne with hij | hji
  · exact ⟨.inl x0, cmp_of_lt
      (lt_of_le_of_lt (endpoint_order p l h bounds _ _) (lt_of_lt_of_le
        (old_col_inc p l h bounds x0 i j hij) (endpoint_order p l h bounds _ _)))⟩
  · exact ⟨.inr true, cmp_of_lt (anti_col_dec p l h i j hji)⟩

include bounds in
theorem bridgeOld2 (strict : Bool) (x : α) :
    exactDist (E p l h) strict (old x) bridge 2 ∧
    exactDist (E p l h) strict bridge (old x) 2 := by
  constructor
  · apply exact_two (u := old x) (v := bridge) (by simp [old,bridge]) rfl
    apply (twoRow p l h bounds strict (.inl x) (.inr false)).mpr
    exact ⟨0, cmp_of_lt (lt_of_le_of_lt (endpoint_order p l h bounds _ _)
      (lt_of_lt_of_le (old_to_bridge p l h bounds x) (endpoint_order p l h bounds _ _)))⟩
  · apply exact_two (u := bridge) (v := old x) (by simp [old,bridge]) rfl
    apply (twoRow p l h bounds strict (.inr false) (.inl x)).mpr
    exact ⟨1, cmp_of_lt (lt_of_le_of_lt (endpoint_order p l h bounds _ _)
      (lt_of_lt_of_le (bridge_to_old p l h bounds x) (endpoint_order p l h bounds _ _)))⟩

include bounds in
theorem antiRow2 (strict : Bool) (r : Row α) (hne : r ≠ .inr true) :
    exactDist (E p l h) strict (.inl r) anti 2 ∧
    exactDist (E p l h) strict anti (.inl r) 2 := by
  constructor
  · apply exact_two (u := Sum.inl r) (v := anti) (by simpa [anti]) rfl
    apply (twoRow p l h bounds strict r (.inr true)).mpr
    exact ⟨0, cmp_of_lt (lt_of_le_of_lt (endpoint_order p l h bounds _ _)
      (lt_of_lt_of_le (row_to_anti p l h bounds r hne) (endpoint_order p l h bounds _ _)))⟩
  · apply exact_two (u := anti) (v := Sum.inl r) (by simpa [anti] using Ne.symm hne) rfl
    apply (twoRow p l h bounds strict (.inr true) r).mpr
    exact ⟨2, cmp_of_lt (lt_of_le_of_lt (endpoint_order p l h bounds _ _)
      (lt_of_lt_of_le (anti_to_row p l h bounds r hne) (endpoint_order p l h bounds _ _)))⟩

variable (prec : α → α → Prop)
variable (rankRealizer : ∀ x y, x ≠ y → ((∃ j, l x j < h y j) ↔ ¬ prec y x))
variable (sep : ∀ x y, x ≠ y → ∀ j, l x j ≠ h y j)

include bounds rankRealizer sep in
theorem old_two_iff (strict : Bool) (x y : α) (hne : x ≠ y) :
    Walk (E p l h) strict 2 (old x) (old y) 0 ↔ ¬ prec y x := by
  rw [old,old,twoRow p l h bounds strict]
  rw [← rankRealizer x y hne]
  simp only [endpoint, cmp_add_left]
  exact exists_congr (fun j => cmp_iff_lt_of_ne (sep x y hne j))

include bounds rankRealizer sep in
theorem old_exact (strict : Bool) (x y : α) (hne : x ≠ y) :
    (¬ prec y x → exactDist (E p l h) strict (old x) (old y) 2) ∧
    (prec y x → exactDist (E p l h) strict (old x) (old y) 4) := by
  constructor
  · intro hp
    exact exact_two (by simpa [old]) rfl ((old_two_iff p l h bounds prec rankRealizer sep strict x y hne).mpr hp)
  · intro hp
    refine exact_four (by simpa [old]) rfl (fourOld p l h bounds strict x y) ?_
    exact fun hw => (old_two_iff p l h bounds prec rankRealizer sep strict x y hne).mp hw hp

end

def D [DecidableEq α] (prec : α → α → Prop) [DecidableRel prec] (u v : V α) : ℕ :=
  if u = v then 0 else
  match u,v with
  | .inl (.inl x), .inl (.inl y) => if prec y x then 4 else 2
  | .inl _, .inl _ => 2
  | .inr _, .inr _ => 2
  | _, _ => 1

theorem full_matrix {α : Type} [DecidableEq α] (p : ℕ) (l h : α → Col → ℕ)
    (bounds : ∀ x j, 1 ≤ l x j ∧ l x j ≤ h x j ∧ h x j ≤ 2*p)
    (prec : α → α → Prop) [DecidableRel prec]
    (rankRealizer : ∀ x y, x ≠ y → ((∃ j, l x j < h y j) ↔ ¬ prec y x))
    (sep : ∀ x y, x ≠ y → ∀ j, l x j ≠ h y j)
    (x0 : α) (strict : Bool) (u v : V α) :
    exactDist (E p l h) strict u v (D prec u v) := by
  by_cases he : u = v
  · subst v
    simpa [D] using exact_zero (E p l h) strict u
  cases u with
  | inr i =>
    cases v with
    | inr j =>
      simpa [D,he] using col2 p l h bounds strict x0 i j (by simpa using he)
    | inl r => simpa [D,he] using (cross1 p l h bounds strict r i).2
  | inl r =>
    cases v with
    | inr j => simpa [D,he] using (cross1 p l h bounds strict r j).1
    | inl s =>
      cases r with
      | inl x =>
        cases s with
        | inl y =>
          have hx : x ≠ y := by simpa using he
          by_cases hp : prec y x
          · simpa [D,he,hp,old] using (old_exact p l h bounds prec rankRealizer sep strict x y hx).2 hp
          · simpa [D,he,hp,old] using (old_exact p l h bounds prec rankRealizer sep strict x y hx).1 hp
        | inr b =>
          cases b
          · simpa [D,he,old,bridge] using (bridgeOld2 p l h bounds strict x).1
          · simpa [D,he,anti] using (antiRow2 p l h bounds strict (.inl x) (by simp)).1
      | inr b =>
        cases s with
        | inl y =>
          cases b
          · simpa [D,he,old,bridge] using (bridgeOld2 p l h bounds strict y).2
          · simpa [D,he,anti] using (antiRow2 p l h bounds strict (.inl y) (by simp)).2
        | inr c =>
          cases b <;> cases c
          · exact False.elim (he rfl)
          · simpa [D,he,anti] using (antiRow2 p l h bounds strict (.inr false) (by simp)).1
          · simpa [D,he,anti] using (antiRow2 p l h bounds strict (.inr false) (by simp)).2
          · exact False.elim (he rfl)

theorem realizer_from_intersection {α : Type} (l h : α → Col → ℕ)
    (prec : α → α → Prop)
    (inter : ∀ x y, x ≠ y → (prec x y ↔ ∀ j, h x j < l y j))
    (sep : ∀ x y, x ≠ y → ∀ j, l x j ≠ h y j)
    (x y : α) (hne : x ≠ y) :
    (∃ j, l x j < h y j) ↔ ¬prec y x := by
  rw [inter y x (Ne.symm hne)]
  push Not
  exact exists_congr (fun j => by have hn := sep x y hne j; omega)

theorem full_from_intersection {α : Type} [DecidableEq α] (p : ℕ) (l h : α → Col → ℕ)
    (bounds : ∀ x j, 1 ≤ l x j ∧ l x j ≤ h x j ∧ h x j ≤ 2*p)
    (prec : α → α → Prop) [DecidableRel prec]
    (inter : ∀ x y, x ≠ y → (prec x y ↔ ∀ j, h x j < l y j))
    (sep : ∀ x y, x ≠ y → ∀ j, l x j ≠ h y j)
    (x0 : α) (strict : Bool) (u v : V α) :
    exactDist (E p l h) strict u v (D prec u v) :=
  full_matrix p l h bounds prec (realizer_from_intersection l h prec inter sep) sep x0 strict u v

section
variable {α : Type} (p : ℕ) (l h : α → Col → ℕ)
variable (bounds : ∀ x j, 1 ≤ l x j ∧ l x j ≤ h x j ∧ h x j ≤ 2*p)

include bounds in
theorem endpoint_upper (r : Row α) (j : Col) : endpoint p h r j ≤ 5*N p+3 := by
  cases r with
  | inl x =>
    have hx := bounds x j
    fin_cases j <;> simp [endpoint,offset,N] at * <;> omega
  | inr b =>
    cases b <;> fin_cases j <;> simp [endpoint,brTime,anTime,N] <;> omega

include bounds in
theorem appearance_bound (r : Row α) (j : Col) (t : ℕ) (ht : timeSet p l h r j t) :
    0 < t ∧ t ≤ 5*N p+3 := by
  have hb := time_between p l h bounds ht
  exact ⟨lt_of_lt_of_le (endpoint_pos p l h bounds r j) hb.1,
    le_trans hb.2 (endpoint_upper p l h bounds r j)⟩

theorem labels_single (heq : ∀ x j, l x j = h x j) (r : Row α) (j : Col) (t : ℕ) :
    timeSet p l h r j t ↔ t = endpoint p l r j := by
  cases r with
  | inl x => simp [timeSet,endpoint,heq]
  | inr b => cases b <;> simp [timeSet,endpoint]

theorem every_cross_edge (r : Row α) (j : Col) :
    ∃ t, E p l h (.inl r) (.inr j) t ∧ E p l h (.inr j) (.inl r) t :=
  ⟨endpoint p l r j, Or.inl rfl, Or.inl rfl⟩

variable (rankDisjoint : ∀ x y j, x ≠ y → ∀ a b : ℕ,
  (a = l x j ∨ a = h x j) → (b = l y j ∨ b = h y j) → a ≠ b)

set_option maxHeartbeats 2000000 in
include bounds rankDisjoint in
theorem appearance_unique (r s : Row α) (i j : Col) (t : ℕ)
    (hr : timeSet p l h r i t) (hs : timeSet p l h s j t) :
    r = s ∧ i = j := by
  cases r with
  | inl x =>
    cases s with
    | inl y =>
      by_cases hij : i = j
      · subst j
        refine ⟨?_, rfl⟩
        congr 1
        by_contra hne
        rcases hr with hr|hr <;> rcases hs with hs|hs
        · exact rankDisjoint x y i hne (l x i) (l y i) (Or.inl rfl) (Or.inl rfl) (by simp [endpoint] at hr hs; omega)
        · exact rankDisjoint x y i hne (l x i) (h y i) (Or.inl rfl) (Or.inr rfl) (by simp [endpoint] at hr hs; omega)
        · exact rankDisjoint x y i hne (h x i) (l y i) (Or.inr rfl) (Or.inl rfl) (by simp [endpoint] at hr hs; omega)
        · exact rankDisjoint x y i hne (h x i) (h y i) (Or.inr rfl) (Or.inr rfl) (by simp [endpoint] at hr hs; omega)
      · have hx := bounds x i
        have hy := bounds y j
        have hx' := time_between p l h bounds hr
        have hy' := time_between p l h bounds hs
        fin_cases i <;> fin_cases j <;>
          simp [endpoint,offset,N] at hx hy hx' hy' hij ⊢ <;> omega
    | inr b =>
      have hx := bounds x i
      have hx' := time_between p l h bounds hr
      have hy' := time_between p l h bounds hs
      cases b <;> fin_cases i <;> fin_cases j <;>
        simp [endpoint,offset,brTime,anTime,N] at hx hx' hy' ⊢ <;> omega
  | inr b =>
    cases s with
    | inl y =>
      have hy := bounds y j
      have hx' := time_between p l h bounds hr
      have hy' := time_between p l h bounds hs
      cases b <;> fin_cases i <;> fin_cases j <;>
        simp [endpoint,offset,brTime,anTime,N] at hy hx' hy' ⊢ <;> omega
    | inr c =>
      have hx' := time_between p l h bounds hr
      have hy' := time_between p l h bounds hs
      cases b <;> cases c <;> fin_cases i <;> fin_cases j <;>
        simp [endpoint,brTime,anTime,N] at hx' hy' ⊢ <;> omega
end

#print axioms cmp_of_lt
#print axioms cmp_mono
#print axioms cmp_iff_lt_of_ne
#print axioms cmp_add_left
#print axioms endpoint_order
#print axioms endpoint_pos
#print axioms time_between
#print axioms twoRow
#print axioms twoCol
#print axioms old_col_inc
#print axioms anti_col_dec
#print axioms old_to_bridge
#print axioms bridge_to_old
#print axioms bridge_advance
#print axioms row_to_anti
#print axioms anti_to_row
#print axioms fourOld
#print axioms edge_side
#print axioms one_same
#print axioms three_same
#print axioms exact_two
#print axioms exact_four
#print axioms exact_zero
#print axioms cross1
#print axioms col2
#print axioms bridgeOld2
#print axioms antiRow2
#print axioms old_two_iff
#print axioms old_exact
#print axioms full_matrix
#print axioms realizer_from_intersection
#print axioms full_from_intersection
#print axioms endpoint_upper
#print axioms appearance_bound
#print axioms labels_single
#print axioms every_cross_edge
#print axioms appearance_unique
end TemporalCompiler
