import RiisCFResidueT57GroupedG0
import RiisCFResidueT57GroupedG1
import RiisCFResidueT57GroupedG2
import RiisCFResidueT57GroupedG3
import RiisCFResidueT57GroupedG4
import RiisCFResidueT57GroupedG5
import RiisCFResidueT57GroupedG6
import RiisCFResidueT57GroupedG7
import RiisCFResidueT57GroupedG8
import RiisCFResidueT57GroupedG9
import RiisCFResidueT57GroupedG10
open RiisDyadicNumeric RiisCFResidueT57Grouped
namespace RiisCFResidueT57Grouped
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
def R : List ResRow := RiisCFResidueT57GroupedG0.R++RiisCFResidueT57GroupedG1.R++RiisCFResidueT57GroupedG2.R++RiisCFResidueT57GroupedG3.R++RiisCFResidueT57GroupedG4.R++RiisCFResidueT57GroupedG5.R++RiisCFResidueT57GroupedG6.R++RiisCFResidueT57GroupedG7.R++RiisCFResidueT57GroupedG8.R++RiisCFResidueT57GroupedG9.R++RiisCFResidueT57GroupedG10.R++[]
theorem allValid : R.all (resValid 57 Q)=true := by
  simp only [R,List.all_append,List.all_nil,RiisCFResidueT57GroupedG0.allValid,RiisCFResidueT57GroupedG1.allValid,RiisCFResidueT57GroupedG2.allValid,RiisCFResidueT57GroupedG3.allValid,RiisCFResidueT57GroupedG4.allValid,RiisCFResidueT57GroupedG5.allValid,RiisCFResidueT57GroupedG6.allValid,RiisCFResidueT57GroupedG7.allValid,RiisCFResidueT57GroupedG8.allValid,RiisCFResidueT57GroupedG9.allValid,RiisCFResidueT57GroupedG10.allValid,Bool.true_and]
theorem allRange : R.all (resRange g)=true := by
  simp only [R,List.all_append,List.all_nil,RiisCFResidueT57GroupedG0.allRange,RiisCFResidueT57GroupedG1.allRange,RiisCFResidueT57GroupedG2.allRange,RiisCFResidueT57GroupedG3.allRange,RiisCFResidueT57GroupedG4.allRange,RiisCFResidueT57GroupedG5.allRange,RiisCFResidueT57GroupedG6.allRange,RiisCFResidueT57GroupedG7.allRange,RiisCFResidueT57GroupedG8.allRange,RiisCFResidueT57GroupedG9.allRange,RiisCFResidueT57GroupedG10.allRange,Bool.true_and]
theorem masks_eq : rowMask 57 R=expectedMask 57 := by
  simp only [R,rowMask_append,RiisCFResidueT57GroupedG0.maskR,RiisCFResidueT57GroupedG1.maskR,RiisCFResidueT57GroupedG2.maskR,RiisCFResidueT57GroupedG3.maskR,RiisCFResidueT57GroupedG4.maskR,RiisCFResidueT57GroupedG5.maskR,RiisCFResidueT57GroupedG6.maskR,RiisCFResidueT57GroupedG7.maskR,RiisCFResidueT57GroupedG8.maskR,RiisCFResidueT57GroupedG9.maskR,RiisCFResidueT57GroupedG10.maskR]
  decide +kernel
def tail11 : List ResRow := []
theorem tailGap11 : adjacentResGap g tail11=true := by rfl
def tail10 : List ResRow := RiisCFResidueT57GroupedG10.R++tail11
theorem tailGap10 : adjacentResGap g tail10=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG10.R tail11 _ tailGap11
  exact RiisCFResidueT57GroupedG10.allAdjBoundary
def tail9 : List ResRow := RiisCFResidueT57GroupedG9.R++tail10
theorem tailGap9 : adjacentResGap g tail9=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG9.R tail10 _ tailGap10
  exact RiisCFResidueT57GroupedG9.allAdjBoundary
def tail8 : List ResRow := RiisCFResidueT57GroupedG8.R++tail9
theorem tailGap8 : adjacentResGap g tail8=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG8.R tail9 _ tailGap9
  exact RiisCFResidueT57GroupedG8.allAdjBoundary
def tail7 : List ResRow := RiisCFResidueT57GroupedG7.R++tail8
theorem tailGap7 : adjacentResGap g tail7=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG7.R tail8 _ tailGap8
  exact RiisCFResidueT57GroupedG7.allAdjBoundary
def tail6 : List ResRow := RiisCFResidueT57GroupedG6.R++tail7
theorem tailGap6 : adjacentResGap g tail6=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG6.R tail7 _ tailGap7
  exact RiisCFResidueT57GroupedG6.allAdjBoundary
def tail5 : List ResRow := RiisCFResidueT57GroupedG5.R++tail6
theorem tailGap5 : adjacentResGap g tail5=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG5.R tail6 _ tailGap6
  exact RiisCFResidueT57GroupedG5.allAdjBoundary
def tail4 : List ResRow := RiisCFResidueT57GroupedG4.R++tail5
theorem tailGap4 : adjacentResGap g tail4=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG4.R tail5 _ tailGap5
  exact RiisCFResidueT57GroupedG4.allAdjBoundary
def tail3 : List ResRow := RiisCFResidueT57GroupedG3.R++tail4
theorem tailGap3 : adjacentResGap g tail3=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG3.R tail4 _ tailGap4
  exact RiisCFResidueT57GroupedG3.allAdjBoundary
def tail2 : List ResRow := RiisCFResidueT57GroupedG2.R++tail3
theorem tailGap2 : adjacentResGap g tail2=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG2.R tail3 _ tailGap3
  exact RiisCFResidueT57GroupedG2.allAdjBoundary
def tail1 : List ResRow := RiisCFResidueT57GroupedG1.R++tail2
theorem tailGap1 : adjacentResGap g tail1=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG1.R tail2 _ tailGap2
  exact RiisCFResidueT57GroupedG1.allAdjBoundary
def tail0 : List ResRow := RiisCFResidueT57GroupedG0.R++tail1
theorem tailGap0 : adjacentResGap g tail0=true := by
  apply adjacentResGap_join g RiisCFResidueT57GroupedG0.R tail1 _ tailGap1
  exact RiisCFResidueT57GroupedG0.allAdjBoundary
theorem allAdj : adjacentResGap g R=true := tailGap0
theorem certificate : CFResidueCertificate 57 5221 72 P Q g true R := by
  refine ⟨approx,gapBound,?_,?_,?_,masks_eq⟩
  · exact fun r Hr=>List.all_eq_true.mp allValid r Hr
  · exact fun r Hr=>List.all_eq_true.mp allRange r Hr
  · intro H
    exact allAdj
#print axioms certificate
end RiisCFResidueT57Grouped
