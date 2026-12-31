import ArithmeticDefs
namespace ProjectiveArithmetic
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def screenTest (n q k:ℕ) : Bool :=
  needsCertificate q n k == decide ((n,q,k)∈exceptions)

def screenAt (n:ℕ) : Bool :=
  (List.range 54).all (fun q => (List.range 28).all (screenTest n q))

theorem screenAt_sound {n:ℕ} (hn:screenAt n=true) {q k:ℕ} (hq:q<54) (hk:k<28) :
    needsCertificate q n k=true ↔ (n,q,k)∈exceptions := by
  have h1 := (List.all_eq_true.mp hn) q (List.mem_range.mpr hq)
  have h2 := (List.all_eq_true.mp h1) k (List.mem_range.mpr hk)
  simp only [screenTest,beq_iff_eq] at h2
  rw [h2,decide_eq_true_eq]

theorem check0 : screenAt 0=true := by decide
theorem check1 : screenAt 1=true := by decide
theorem check2 : screenAt 2=true := by decide
theorem check3 : screenAt 3=true := by decide
theorem check4 : screenAt 4=true := by decide
theorem check5 : screenAt 5=true := by decide
theorem check6 : screenAt 6=true := by decide
theorem check7 : screenAt 7=true := by decide
theorem check8 : screenAt 8=true := by decide
theorem check9 : screenAt 9=true := by decide
theorem check10 : screenAt 10=true := by decide
theorem check11 : screenAt 11=true := by decide
theorem check12 : screenAt 12=true := by decide
theorem check13 : screenAt 13=true := by decide
theorem check14 : screenAt 14=true := by decide
theorem check15 : screenAt 15=true := by decide
theorem check16 : screenAt 16=true := by decide
theorem check17 : screenAt 17=true := by decide
theorem check18 : screenAt 18=true := by decide
theorem check19 : screenAt 19=true := by decide
theorem check20 : screenAt 20=true := by decide
theorem check21 : screenAt 21=true := by decide
theorem check22 : screenAt 22=true := by decide
theorem check23 : screenAt 23=true := by decide
theorem check24 : screenAt 24=true := by decide
theorem check25 : screenAt 25=true := by decide
theorem check26 : screenAt 26=true := by decide
theorem check27 : screenAt 27=true := by decide
theorem allScreens (n:Fin 28) : screenAt n=true := by
  fin_cases n
  · exact check0
  · exact check1
  · exact check2
  · exact check3
  · exact check4
  · exact check5
  · exact check6
  · exact check7
  · exact check8
  · exact check9
  · exact check10
  · exact check11
  · exact check12
  · exact check13
  · exact check14
  · exact check15
  · exact check16
  · exact check17
  · exact check18
  · exact check19
  · exact check20
  · exact check21
  · exact check22
  · exact check23
  · exact check24
  · exact check25
  · exact check26
  · exact check27
theorem screen (n:Fin 28) (q:Fin 54) (k:Fin 28) : needsCertificate q n k=true ↔ (n.val,q.val,k.val)∈exceptions :=
  screenAt_sound (allScreens n) q.isLt k.isLt
#print axioms screenTest
#print axioms screenAt
#print axioms screenAt_sound
#print axioms allScreens
#print axioms screen
end ProjectiveArithmetic
