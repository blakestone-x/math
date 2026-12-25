module

public import Mathlib.Data.Real.Archimedean
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Tauto
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Push

/-! Lian--Xue index-104 counterexample: finite certificates and geometric
covering in explicit coordinates. Exact finite and geometric component. -/

@[expose] public section

namespace LX104

abbrev NTriple := ℕ × ℕ × ℕ
abbrev ZTriple := ℤ × ℤ × ℤ
abbrev RTriple := ℝ × ℝ × ℝ
def resN (p : NTriple) : ℕ := (p.1 + 32*p.2.1 + 57*p.2.2)%104
def resZ (p : ZTriple) : ℤ := (p.1 + 32*p.2.1 + 57*p.2.2)%104
def castN (p : NTriple) : RTriple := ((p.1:ℝ),(p.2.1:ℝ),(p.2.2:ℝ))
def castZ (p : ZTriple) : RTriple := ((p.1:ℝ),(p.2.1:ℝ),(p.2.2:ℝ))

def missing : List ℕ := [0,1,8,40,48,56,87,96]
def wholeTable : List NTriple := [(0,0,0), (0,0,0), (0,3,2), (1,3,2), (2,3,2), (0,1,5), (1,1,5), (2,1,5), (0,0,0), (0,5,1), (1,5,1), (1,0,2), (2,0,2), (3,0,2), (4,0,2), (5,0,2), (6,0,2), (0,2,1), (1,2,1), (2,2,1), (3,2,1), (1,0,4), (2,0,4), (3,0,4), (4,0,4), (1,4,0), (2,4,0), (0,2,3), (1,2,3), (2,2,3), (3,2,3), (1,0,6), (2,0,6), (1,1,0), (2,1,0), (3,1,0), (4,1,0), (5,1,0), (6,1,0), (7,1,0), (0,0,0), (0,6,1), (0,1,2), (1,1,2), (2,1,2), (3,1,2), (4,1,2), (5,1,2), (0,0,0), (0,3,1), (1,3,1), (2,3,1), (0,1,4), (1,1,4), (2,1,4), (3,1,4), (0,0,0), (1,5,0), (1,0,1), (2,0,1), (3,0,1), (4,0,1), (5,0,1), (6,0,1), (7,0,1), (1,2,0), (2,2,0), (3,2,0), (1,0,3), (2,0,3), (3,0,3), (4,0,3), (5,0,3), (0,7,1), (0,2,2), (1,2,2), (2,2,2), (3,2,2), (1,0,5), (2,0,5), (3,0,5), (0,4,1), (1,4,1), (2,4,1), (0,2,4), (1,2,4), (2,2,4), (0,0,0), (1,0,7), (0,1,1), (1,1,1), (2,1,1), (3,1,1), (4,1,1), (5,1,1), (6,1,1), (0,0,0), (1,3,0), (2,3,0), (0,1,3), (1,1,3), (2,1,3), (3,1,3), (4,1,3)]
def wholeRep (r : Fin 104) : NTriple := wholeTable.getD r.val (0,0,0)
def wholeGood (p : NTriple) : Prop :=
  p.1+p.2.1+p.2.2≤8 ∧ 2≤p.1+p.2.1+p.2.2 ∧
  1≤p.1+p.2.1 ∧ 1≤p.1+p.2.2 ∧ 1≤p.2.1+p.2.2
instance (p : NTriple) : Decidable (wholeGood p) := by unfold wholeGood; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem whole_table_cert : ∀ r : Fin 104, r.val ∉ missing →
    resN (wholeRep r)=r.val ∧ wholeGood (wholeRep r) := by decide

def insideH (x y z : ℝ) : Prop :=
  0≤x ∧ x≤9 ∧ 0≤y ∧ y≤9 ∧ 0≤z ∧ z≤9 ∧
  1≤x+y ∧ x+y≤10 ∧ 1≤x+z ∧ x+z≤10 ∧
  1≤y+z ∧ y+z≤10 ∧ 2≤x+y+z ∧ x+y+z≤11

def H : Set RTriple := {p | insideH p.1 p.2.1 p.2.2}
def L : Set RTriple := {p | ∃ z : ZTriple, resZ z = 0 ∧ p=castZ z}

theorem whole_real_cube (q : NTriple) (hq : wholeGood q)
    (a b c : ℝ) (ha : a∈Set.Icc 0 1) (hb : b∈Set.Icc 0 1) (hc : c∈Set.Icc 0 1) :
    insideH (q.1+a) (q.2.1+b) (q.2.2+c) := by
  obtain ⟨h1,h2,h3,h4,h5⟩:=hq
  have h1' : (q.1:ℝ)+(q.2.1:ℝ)+(q.2.2:ℝ)≤8 := by exact_mod_cast h1
  have h2' : 2≤(q.1:ℝ)+(q.2.1:ℝ)+(q.2.2:ℝ) := by exact_mod_cast h2
  have h3' : 1≤(q.1:ℝ)+(q.2.1:ℝ) := by exact_mod_cast h3
  have h4' : 1≤(q.1:ℝ)+(q.2.2:ℝ) := by exact_mod_cast h4
  have h5' : 1≤(q.2.1:ℝ)+(q.2.2:ℝ) := by exact_mod_cast h5
  have hx : 0≤(q.1:ℝ) := by positivity
  have hy : 0≤(q.2.1:ℝ) := by positivity
  have hz : 0≤(q.2.2:ℝ) := by positivity
  rcases ha with ⟨ha₀,ha₁⟩
  rcases hb with ⟨hb₀,hb₁⟩
  rcases hc with ⟨hc₀,hc₁⟩
  unfold insideH
  repeat' (first | apply And.intro | linarith)

/-- Every fractional unit cube is covered in every one of the 104 residues.
The eight exceptional rows are proved over the reals, not by a grid test. -/
theorem cover_fraction (r : Fin 104)
    (a b c : ℝ) (ha : a∈Set.Icc 0 1) (hb : b∈Set.Icc 0 1) (hc : c∈Set.Icc 0 1) :
    ∃ q : NTriple, resN q=r.val ∧ insideH (q.1+a) (q.2.1+b) (q.2.2+c) := by
  by_cases hm : r.val∈missing
  · rcases ha with ⟨ha₀,ha₁⟩
    rcases hb with ⟨hb₀,hb₁⟩
    rcases hc with ⟨hc₀,hc₁⟩
    simp [missing] at hm
    rcases hm with hr|hr|hr|hr|hr|hr|hr|hr
    · by_cases hc : a+b+c≤2
      · refine ⟨(5,1,3), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
      · refine ⟨(0,0,0), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
    · by_cases hc : b+c≤1
      · refine ⟨(0,8,1), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
      · refine ⟨(1,0,0), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
    · by_cases hc : a+b+c≤2
      · refine ⟨(3,1,5), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
      · refine ⟨(8,0,0), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
    · by_cases hc : a+b≤1
      · refine ⟨(8,1,0), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
      · refine ⟨(0,0,8), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
    · by_cases hc : a+b+c≤2
      · refine ⟨(6,1,2), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
      · refine ⟨(0,8,0), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
    · by_cases hc : a+b+c≤2
      · refine ⟨(4,1,4), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
      · refine ⟨(0,5,0), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
    · by_cases hc : a+b+c≤2
      · refine ⟨(3,2,4), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
      · refine ⟨(0,0,7), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
    · by_cases hc : a+b+c≤2
      · refine ⟨(7,1,1), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
      · refine ⟨(0,3,0), by norm_num [resN,hr], ?_⟩
        norm_num [insideH]
        repeat' (first | apply And.intro | linarith)
  · obtain ⟨hr,hq⟩ := whole_table_cert r hm
    exact ⟨wholeRep r,hr,whole_real_cube _ hq a b c ha hb hc⟩

/-- The real covering property, in the exact additive subgroup represented
by integer coordinate triples with residue zero. -/
theorem cover_H : ∀ p : RTriple, ∃ h∈H,∃ l∈L,p=h+l := by
  intro p
  let i : ℤ := ⌊p.1⌋
  let j : ℤ := ⌊p.2.1⌋
  let k : ℤ := ⌊p.2.2⌋
  let a := p.1-(i:ℝ)
  let b := p.2.1-(j:ℝ)
  let c := p.2.2-(k:ℝ)
  have ha : a∈Set.Icc 0 1 := by
    unfold a i; exact ⟨by linarith [Int.floor_le p.1],by linarith [Int.lt_floor_add_one p.1]⟩
  have hb : b∈Set.Icc 0 1 := by
    unfold b j; exact ⟨by linarith [Int.floor_le p.2.1],by linarith [Int.lt_floor_add_one p.2.1]⟩
  have hc : c∈Set.Icc 0 1 := by
    unfold c k; exact ⟨by linarith [Int.floor_le p.2.2],by linarith [Int.lt_floor_add_one p.2.2]⟩
  let z := resZ (i,j,k)
  have hz0 : 0≤z := Int.emod_nonneg _ (by norm_num)
  have hz1 : z<104 := Int.emod_lt_of_pos _ (by norm_num)
  let r : Fin 104 := ⟨z.toNat,by omega⟩
  have hr : (r.val:ℤ)=z := Int.toNat_of_nonneg hz0
  obtain ⟨q,hq,hx⟩ := cover_fraction r a b c ha hb hc
  let qz : ZTriple := ((q.1:ℤ),(q.2.1:ℤ),(q.2.2:ℤ))
  have hqr : resZ qz=z := by
    unfold resZ qz
    rw [←hr,←hq]
    unfold resN
    push_cast
    rfl
  let d : ZTriple := (i-qz.1,j-qz.2.1,k-qz.2.2)
  have hd : resZ d=0 := by
    unfold z resZ at hqr
    unfold resZ d
    change (qz.1+32*qz.2.1+57*qz.2.2)%104=(i+32*j+57*k)%104 at hqr
    change (i-qz.1+32*(j-qz.2.1)+57*(k-qz.2.2))%104=0
    omega
  refine ⟨((q.1:ℝ)+a,(q.2.1:ℝ)+b,(q.2.2:ℝ)+c),hx,castZ d,⟨d,hd,rfl⟩,?_⟩
  apply Prod.ext
  · change p.1=(q.1:ℝ)+a+((i-qz.1:ℤ):ℝ)
    unfold a qz
    push_cast
    ring
  · apply Prod.ext
    · change p.2.1=(q.2.1:ℝ)+b+((j-qz.2.1:ℤ):ℝ)
      unfold b qz
      push_cast
      ring
    · change p.2.2=(q.2.2:ℝ)+c+((k-qz.2.2:ℤ):ℝ)
      unfold c qz
      push_cast
      ring

/-- Exact unique nonnegative representatives of the four forced cosets,
bounded coordinate sum eight. All variables are integers. -/
theorem forced_residue_unique (i j k : ℤ) (hi : 0≤i) (hj : 0≤j) (hk : 0≤k)
    (hs : i+j+k≤8) :
    (resZ (i,j,k)=0 → i=0 ∧ j=0 ∧ k=0) ∧
    (resZ (i,j,k)=8 → i=8 ∧ j=0 ∧ k=0) ∧
    (resZ (i,j,k)=48 → i=0 ∧ j=8 ∧ k=0) ∧
    (resZ (i,j,k)=40 → i=0 ∧ j=0 ∧ k=8) := by
  unfold resZ
  change ((i+32*j+57*k)%104=0 → _) ∧ ((i+32*j+57*k)%104=8 → _) ∧ ((i+32*j+57*k)%104=48 → _) ∧ ((i+32*j+57*k)%104=40 → _)
  have hj8 : j≤8 := by omega
  have hk8 : k≤8 := by omega
  interval_cases j <;> interval_cases k <;> omega

def p0 : ZTriple := (2,1,7)
def p1 : ZTriple := (0,2,1)
def p2 : ZTriple := (1,7,0)
def p3 : ZTriple := (7,0,2)

def det3 (u v w : ZTriple) : ℤ :=
  u.1*(v.2.1*w.2.2-v.2.2*w.2.1)
  -u.2.1*(v.1*w.2.2-v.2.2*w.1)
  +u.2.2*(v.1*w.2.1-v.2.1*w.1)

def strictH (x y z : ℝ) : Prop :=
  0<x ∧ x<9 ∧ 0<y ∧ y<9 ∧ 0<z ∧ z<9 ∧
  1<x+y ∧ x+y<10 ∧ 1<x+z ∧ x+z<10 ∧
  1<y+z ∧ y+z<10 ∧ 2<x+y+z ∧ x+y+z<11

theorem tetrahedron_arithmetic :
    resZ p0=17 ∧ resZ p1=17 ∧ resZ p2=17 ∧ resZ p3=17 ∧
    resZ (p1-p0)=0 ∧ resZ (p2-p0)=0 ∧ resZ (p3-p0)=0 ∧
    |det3 (p1-p0) (p2-p0) (p3-p0)|=208 := by decide

def shiftedStrict (p : ZTriple) : Prop :=
  strictH ((p.1:ℝ)+1/4) ((p.2.1:ℝ)+1/4) ((p.2.2:ℝ)+1/4)

theorem tetrahedron_strict : shiftedStrict p0 ∧ shiftedStrict p1 ∧ shiftedStrict p2 ∧ shiftedStrict p3 := by
  norm_num [shiftedStrict,strictH,p0,p1,p2,p3]

#print axioms whole_table_cert
#print axioms cover_fraction
#print axioms cover_H
#print axioms forced_residue_unique
#print axioms tetrahedron_arithmetic
#print axioms tetrahedron_strict

end LX104
