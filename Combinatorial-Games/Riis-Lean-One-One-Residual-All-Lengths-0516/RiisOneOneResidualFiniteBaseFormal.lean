import Mathlib
import RiisP16CatalogFormal
import RiisActualDescriptorsFormal
open RiisP16FiniteGates RiisActualDescriptors
namespace RiisOneOneResidualFinite
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
def H (z o : Nat) : Int := 16^(z+o)*15^(130-z)
def pure (r : Nat) : Int := 16*(H r 0-15^130)
def P (z r : Nat) : List Comp := (z,1)::pureEntries r 0
def knownTuples : List (Nat × Nat × Nat × Nat) := [(18,3,19,0),(19,4,20,1),(20,5,21,2),(21,6,22,3),(22,7,23,4),(23,4,24,0),(23,8,24,5),(24,5,25,1),(25,6,26,2),(26,7,27,3),(27,5,28,0),(27,8,28,4),(28,6,29,1),(28,9,29,5),(29,7,30,2),(29,10,30,6),(30,8,31,3),(30,11,31,7),(31,9,32,4),(31,12,32,8),(32,10,33,5),(32,13,33,9),(33,11,34,6),(33,14,34,10),(34,12,35,7),(34,15,35,11),(35,13,36,8),(36,14,37,9),(37,15,38,10),(38,16,39,11),(39,17,40,12),(40,18,41,13),(41,19,42,14),(42,20,43,15),(43,21,44,16),(44,22,45,17)]
def known (z r w s : Nat) : Bool := knownTuples.contains (z,r,w,s)
def rowExists (t : Nat × Nat × Nat × Nat) : Bool :=
  catalog.any (fun row=>decide (row.A=P t.1 t.2.1 ∧ row.B=P t.2.2.1 t.2.2.2))
theorem knownTuplesSound : knownTuples.all rowExists=true := by decide +kernel
theorem known_sound (z r w s : Nat) (H : known z r w s=true) :
    ∃ row∈catalog,row.A=P z r ∧ row.B=P w s := by
  have E:=List.all_eq_true.mp knownTuplesSound (z,r,w,s) (List.contains_iff_mem.mp H)
  obtain ⟨row,hr,HE⟩:=List.any_eq_true.mp E
  exact ⟨row,hr,of_decide_eq_true HE⟩
def rootGate (z w : Nat) : Bool :=
  decide ((H w 1-H z 1-pure (z/2))*16^16>
    2*16*15^12*(H z 1+H w 1+pure (z/2)+pure (w/2)))
def leafGate (z r w s : Nat) : Bool :=
  let Z:=max 12 (max (2*z-r) (2*w-s))
  let n:=Z+4
  decide (|(H w 1+pure s)-(H z 1+pure r)| * 16^n >
    2*(n:Int)*15^Z*(H z 1+H w 1+|(pure r)-(pure s)|))
def rootCheck (z w : Nat) : Bool :=
  rootGate z w || (List.range (z/2+1)).all (fun r=>
    (List.range (w/2+1)).all (fun s=>leafGate z r w s || known z r w s))
def blockCheck (k : Nat) : Bool :=
  (List.range 10).all (fun j=>
    let z:=10*k+j
    (List.range 16).all (fun d=>rootCheck z (z+d+1)))
def zCheck (z : Nat) : Bool := (List.range 16).all (fun d=>rootCheck z (z+d+1))
end RiisOneOneResidualFinite
#print axioms RiisOneOneResidualFinite.knownTuplesSound
#print axioms RiisOneOneResidualFinite.known_sound
