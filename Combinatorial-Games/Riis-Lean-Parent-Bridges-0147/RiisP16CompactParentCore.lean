import RiisP16CatalogFormal
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace RiisP16FiniteGates

/-- Exact, outward-rounding-free version of b(C) necessary inequality.
    The separate monotonicity theorem justifies bounding all future
    supercompositions by the minimal O0,Z0. -/
def boundOK (r : Row) (C : Comp) : Bool :=
  let O := max C.2 4
  let Z := max (max C.1 1) (16-O)
  let n := Z+O
  decide ((16:Int)^n < 2^56*15^Z ∧
    (Int.ofNat (r.mb-r.ma).natAbs)*16^n ≤ 2*(n:Int)*15^Z*r.S)

/-- Necessary parent composition test, assuming the proved long-period
    border chain identity. No claim of sufficiency/realizability. -/
def admissible (A : List Comp) (C : Comp) : Bool :=
  match A with
  | [] => false
  | top::_ =>
    let Z := C.1; let O := C.2
    let z := top.1; let o := top.2
    let N := Z+O; let n := z+o
    if N ≤ n ∨ Z < z ∨ O < o then false else
      let d := N-n
      if n ≤ d then decide (2*z ≤ Z ∧ 2*o ≤ O) else
        let dz := Z-z; let doo := O-o
        let k := N/d
        let rz := Z-k*dz; let ro := O-k*doo
        decide (0 < dz ∧ 0 < doo ∧ k*dz ≤ Z ∧ k*doo ≤ O ∧ rz ≤ dz ∧ ro ≤ doo) &&
        ((List.range (k-1)).map (fun i => (Z-(i+1)*dz,O-(i+1)*doo))) ==
           (A.filter (fun c => decide (d ≤ len c))) &&
        (N%d==0 || A.contains (rz,ro))

def grid : List Comp := (List.range 103).flatMap (fun z => (List.range 6).map (fun o => (z,o)))

def maxCommonPure (r : Row) : Nat :=
  (((r.A.filter (fun c => c.2==0 && r.B.contains c)).map Prod.fst).foldl max 0)


def candidate (r : Row) (C : Comp) : Bool :=
  boundOK r C && admissible r.A C && admissible r.B C

def parentCore (r : Row) : Bool :=
  let Zmin := max ((r.A.head?).getD (0,0)).1 ((r.B.head?).getD (0,0)).1
  let t := maxCommonPure r
  !(r.A.isEmpty) && !(r.B.isEmpty) &&
  r.A.all (fun c => !r.B.contains c || c.2==0) &&
  !boundOK r (103,1) && !boundOK r (Zmin,6) &&
  r.parents.all (fun C => decide (C.1 ≤ 102 ∧ C.2 ≤ 5) && candidate r C) &&
  r.parents.all (fun C => !boundOK r (2*C.1-t,2*C.2))


theorem parentCore0 : parentCore r0=true := by decide
theorem parentCore1 : parentCore r1=true := by decide
theorem parentCore2 : parentCore r2=true := by decide
theorem parentCore3 : parentCore r3=true := by decide
theorem parentCore4 : parentCore r4=true := by decide
theorem parentCore5 : parentCore r5=true := by decide
theorem parentCore6 : parentCore r6=true := by decide
theorem parentCore7 : parentCore r7=true := by decide
theorem parentCore8 : parentCore r8=true := by decide
theorem parentCore9 : parentCore r9=true := by decide
theorem parentCore10 : parentCore r10=true := by decide
theorem parentCore11 : parentCore r11=true := by decide
theorem parentCore12 : parentCore r12=true := by decide
theorem parentCore13 : parentCore r13=true := by decide
theorem parentCore14 : parentCore r14=true := by decide
theorem parentCore15 : parentCore r15=true := by decide
theorem parentCore16 : parentCore r16=true := by decide
theorem parentCore17 : parentCore r17=true := by decide
theorem parentCore18 : parentCore r18=true := by decide
theorem parentCore19 : parentCore r19=true := by decide
theorem parentCore20 : parentCore r20=true := by decide
theorem parentCore21 : parentCore r21=true := by decide
theorem parentCore22 : parentCore r22=true := by decide
theorem parentCore23 : parentCore r23=true := by decide
theorem parentCore24 : parentCore r24=true := by decide
theorem parentCore25 : parentCore r25=true := by decide
theorem parentCore26 : parentCore r26=true := by decide
theorem parentCore27 : parentCore r27=true := by decide
theorem parentCore28 : parentCore r28=true := by decide
theorem parentCore29 : parentCore r29=true := by decide
theorem parentCore30 : parentCore r30=true := by decide
theorem parentCore31 : parentCore r31=true := by decide
theorem parentCore32 : parentCore r32=true := by decide
theorem parentCore33 : parentCore r33=true := by decide
theorem parentCore34 : parentCore r34=true := by decide
theorem parentCore35 : parentCore r35=true := by decide

theorem all_parent_core : catalog.all parentCore=true := by simp [catalog,parentCore0,parentCore1,parentCore2,parentCore3,parentCore4,parentCore5,parentCore6,parentCore7,parentCore8,parentCore9,parentCore10,parentCore11,parentCore12,parentCore13,parentCore14,parentCore15,parentCore16,parentCore17,parentCore18,parentCore19,parentCore20,parentCore21,parentCore22,parentCore23,parentCore24,parentCore25,parentCore26,parentCore27,parentCore28,parentCore29,parentCore30,parentCore31,parentCore32,parentCore33,parentCore34,parentCore35]
theorem parent_core_exact (r : Row) (hr : r∈catalog) : parentCore r=true :=
  List.all_eq_true.mp all_parent_core r hr

end RiisP16FiniteGates
#print axioms RiisP16FiniteGates.parent_core_exact

