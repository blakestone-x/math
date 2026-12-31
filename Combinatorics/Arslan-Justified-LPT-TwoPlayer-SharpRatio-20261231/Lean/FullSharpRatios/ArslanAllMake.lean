import ArslanMake00
import ArslanMake01
import ArslanMake02
import ArslanMake03
import ArslanMake04
import ArslanMake05
import ArslanMake06
import ArslanMake07
import ArslanMake08
import ArslanMake09
import ArslanMake10
import ArslanMake11
import ArslanMake12
import ArslanMake13
import ArslanMake14
import ArslanMake15
import ArslanMake16
import ArslanMake17
import ArslanMake18
import ArslanMake19
import ArslanMake20
import ArslanMake21
import ArslanMake22
import ArslanMake23
import ArslanMake24
import ArslanMake25
import ArslanMake26
import ArslanMake27
import ArslanMake28
import ArslanMake29
import ArslanMake30
import ArslanMake31
import ArslanMake32
import ArslanMake33
import ArslanMake34
import ArslanCoverage
open scoped BigOperators
namespace ArslanCert
open ArslanTwo ArslanDualRows
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem allMakeCodes (lidx : Fin 128) (jidx : Fin 35) (p : Bool) :
    ∃ y:MakespanRow→ℝ,(∀ i,0≤y i)∧
      (∀ a,makeC (wordExtend (word lidx.val)) p a≤∑ i:MakespanRow,y i*makeA (wordExtend (word lidx.val)) (wordExtend (word (jMask jidx))) i a)∧
      (∑ i:MakespanRow,y i*makeB i)≤(11/10:ℝ) := by
  fin_cases jidx
  · exact check_make_sound _ _ _ _ (checkedMake00 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake01 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake02 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake03 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake04 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake05 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake06 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake07 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake08 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake09 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake10 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake11 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake12 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake13 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake14 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake15 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake16 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake17 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake18 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake19 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake20 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake21 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake22 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake23 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake24 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake25 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake26 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake27 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake28 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake29 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake30 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake31 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake32 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake33 lidx p)
  · exact check_make_sound _ _ _ _ (checkedMake34 lidx p)
theorem completeMakeFamily : FiniteMakespanDualFamily := by
  intro l j p hl hj hb
  obtain ⟨li,rfl⟩ := l_cover l hl
  obtain ⟨ji,rfl⟩ := j_cover j hj hb
  exact allMakeCodes li ji p

theorem sharp_makespan (n:ℕ) (x:ℕ→ℝ) (l j:ℕ→Bool)
    (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    high x l n≤(11/10:ℝ)*high x j n :=
  all_makespan_finite_duals completeMakeFamily n x l j hx hd hl hj

end ArslanCert

#print axioms ArslanCert.allMakeCodes
#print axioms ArslanCert.completeMakeFamily
#print axioms ArslanCert.sharp_makespan
