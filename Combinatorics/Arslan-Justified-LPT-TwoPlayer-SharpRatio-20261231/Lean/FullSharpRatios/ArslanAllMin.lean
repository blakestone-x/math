import ArslanMin00
import ArslanMin01
import ArslanMin02
import ArslanMin03
import ArslanMin04
import ArslanMin05
import ArslanMin06
import ArslanMin07
import ArslanMin08
import ArslanMin09
import ArslanMin10
import ArslanMin11
import ArslanMin12
import ArslanMin13
import ArslanMin14
import ArslanMin15
import ArslanMin16
import ArslanMin17
import ArslanMin18
import ArslanMin19
import ArslanMin20
import ArslanMin21
import ArslanMin22
import ArslanMin23
import ArslanMin24
import ArslanMin25
import ArslanMin26
import ArslanMin27
import ArslanMin28
import ArslanMin29
import ArslanMin30
import ArslanMin31
import ArslanMin32
import ArslanMin33
import ArslanMin34
import ArslanCoverage
open scoped BigOperators
namespace ArslanCert
open ArslanTwo ArslanDualRows
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem allMinCodes (lidx : Fin 128) (jidx : Fin 35) (p : Bool) :
    ∃ y:MinloadRow→ℝ,(∀ i,0≤y i)∧
      (∀ a,minC a≤∑ i:MinloadRow,y i*minA (wordExtend (word lidx.val)) (wordExtend (word (jMask jidx))) p i a)∧
      (∑ i:MinloadRow,y i*minB i)≤(10/9:ℝ) := by
  fin_cases jidx
  · exact check_min_sound _ _ _ _ (checkedMin00 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin01 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin02 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin03 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin04 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin05 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin06 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin07 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin08 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin09 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin10 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin11 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin12 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin13 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin14 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin15 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin16 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin17 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin18 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin19 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin20 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin21 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin22 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin23 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin24 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin25 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin26 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin27 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin28 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin29 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin30 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin31 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin32 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin33 lidx p)
  · exact check_min_sound _ _ _ _ (checkedMin34 lidx p)
theorem completeMinFamily : FiniteMinloadDualFamily := by
  intro l j p hl hj hb
  obtain ⟨li,rfl⟩ := l_cover l hl
  obtain ⟨ji,rfl⟩ := j_cover j hj hb
  exact allMinCodes li ji p

theorem sharp_minload (n:ℕ) (x:ℕ→ℝ) (l j:ℕ→Bool)
    (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    low x j n≤(10/9:ℝ)*low x l n :=
  all_minload_finite_duals completeMinFamily n x l j hx hd hl hj

end ArslanCert

#print axioms ArslanCert.allMinCodes
#print axioms ArslanCert.completeMinFamily
#print axioms ArslanCert.sharp_minload
