import Bernstein

noncomputable section
namespace DiracBernstein
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def concRows : List ℚ := [4,0,0,-120,285,-120,0,-840,1860,-840,0,-2520,5460,-2520,0,-4200,9030,-4200,0,-4200,9030,-4200,0,-2520,5460,-2520,0,-840,1860,-840,0,-120,285,-120,0,0,5]

theorem conc_certificate : ratCertificate concRows = true := by decide +kernel

def concPoly (x:ℝ) := 1 + evalPower ratHom x concRows

theorem conc_positive (x:ℝ) (hx:0≤x) (hxx:x≤1) : 0<concPoly x := by
  unfold concPoly
  have h:=ratCertificate_sound _ conc_certificate x hx hxx
  linarith

def residlowerRows : List ℚ := [81/100,25,-362/5,0,10679/100,3371/25,-3077/10,-724/5,1629/20,23654/25,-14661/20,-3077/5,-181/10,15629/10,-8507/20,-6154/5,-905/4,9293/5,-905/4,-6154/5,-8507/20,15629/10,-181/10,-3077/5,-14661/20,23654/25,1629/20,-724/5,-3077/10,3371/25,10679/100,0,-362/5,25,181/100]

theorem residlower_certificate : ratCertificate residlowerRows = true := by decide +kernel

def residlowerPoly (x:ℝ) := 1 + evalPower ratHom x residlowerRows

theorem residlower_positive (x:ℝ) (hx:0≤x) (hxx:x≤1) : 0<residlowerPoly x := by
  unfold residlowerPoly
  have h:=ratCertificate_sound _ residlower_certificate x hx hxx
  linarith

def residupperRows : List ℚ := [811/1000,25,-1811/25,0,106849/1000,33701/250,-30787/100,-3622/25,16299/200,118287/125,-146691/200,-30787/50,-1811/100,156299/100,-85117/200,-30787/25,-1811/8,92933/50,-1811/8,-30787/25,-85117/200,156299/100,-1811/100,-30787/50,-146691/200,118287/125,16299/200,-3622/25,-30787/100,33701/250,106849/1000,0,-1811/25,25,1811/1000]

theorem residupper_certificate : ratCertificate residupperRows = true := by decide +kernel

def residupperPoly (x:ℝ) := 1 + evalPower ratHom x residupperRows

theorem residupper_positive (x:ℝ) (hx:0≤x) (hxx:x≤1) : 0<residupperPoly x := by
  unfold residupperPoly
  have h:=ratCertificate_sound _ residupper_certificate x hx hxx
  linarith

def E0_CRows : List (Fin 3→ℚ) := [![14,0,0],
  ![0,0,0],
  ![0,-10,0],
  ![0,0,0],
  ![-195,0,-20],
  ![480,0,0],
  ![-225,-20,0],
  ![0,0,0],
  ![-435,-10,-220],
  ![960,0,400],
  ![-435,-10,-220],
  ![0,0,0],
  ![-225,-20,0],
  ![480,0,0],
  ![-195,0,-20],
  ![0,0,0],
  ![0,-10,0],
  ![0,0,0],
  ![15,0,0]]

theorem E0_C_certificate : biCertificate E0_CRows = true := by decide +kernel

def E0_CPoly (x u:ℝ) := 1 + evalPower (coordHom u) x E0_CRows

theorem E0_C_positive (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) : 0<E0_CPoly x u := by
  unfold E0_CPoly
  have h:=biCertificate_sound _ E0_C_certificate x u hx hxx hu huu
  linarith

def E0_ERows : List (Fin 3→ℚ) := [![1,0,0],
  ![8,0,0],
  ![8,0,0],
  ![8,0,0],
  ![-17,0,21],
  ![8,0,0],
  ![8,0,0],
  ![8,0,0],
  ![2,0,0]]

theorem E0_E_certificate : biCertificate E0_ERows = true := by decide +kernel

def E0_EPoly (x u:ℝ) := 1 + evalPower (coordHom u) x E0_ERows

theorem E0_E_positive (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) : 0<E0_EPoly x u := by
  unfold E0_EPoly
  have h:=biCertificate_sound _ E0_E_certificate x u hx hxx hu huu
  linarith

def E0_detRows : List (Fin 5→ℚ) := [![5,0,0,0,0],
  ![24,0,0,0,0],
  ![24,-4,0,0,0],
  ![24,-16,0,0,0],
  ![-129,-16,55,0,0],
  ![-96,-16,-32,0,0],
  ![390,26,-32,-42,0],
  ![120,-48,-32,0,0],
  ![903,-52,-839,0,-84],
  ![-2616,-64,1792,0,0],
  ![1887,44,-777,-84,0],
  ![240,-64,-96,0,0],
  ![2559,-22,-871,-42,-852],
  ![-4992,-96,2112,0,1536],
  ![2559,-22,-871,-42,-852],
  ![240,-64,-96,0,0],
  ![1887,44,-777,-84,0],
  ![-2616,-64,1792,0,0],
  ![903,-52,-839,0,-84],
  ![120,-48,-32,0,0],
  ![390,26,-32,-42,0],
  ![-96,-16,-32,0,0],
  ![-129,-16,55,0,0],
  ![24,-16,0,0,0],
  ![24,-4,0,0,0],
  ![24,0,0,0,0],
  ![6,0,0,0,0]]

theorem E0_det_certificate : biCertificate E0_detRows = true := by decide +kernel

def E0_detPoly (x u:ℝ) := 1 + evalPower (coordHom u) x E0_detRows

theorem E0_det_positive (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) : 0<E0_detPoly x u := by
  unfold E0_detPoly
  have h:=biCertificate_sound _ E0_det_certificate x u hx hxx hu huu
  linarith

def F_WRows : List (Fin 3→ℚ) := [![1889,0,0],
  ![0,0,0],
  ![0,-3622,0],
  ![0,0,0],
  ![20000,0,-7244],
  ![0,0,0],
  ![0,-3622,0],
  ![0,0,0],
  ![18110,0,0]]

theorem F_W_certificate : biCertificate F_WRows = true := by decide +kernel

def F_WPoly (x u:ℝ) := 1 + evalPower (coordHom u) x F_WRows

theorem F_W_positive (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) : 0<F_WPoly x u := by
  unfold F_WPoly
  have h:=biCertificate_sound _ F_W_certificate x u hx hxx hu huu
  linarith

def F_WjRows : List (Fin 3→ℚ) := [![9,0,0],
  ![0,0,0],
  ![0,-2,0],
  ![0,0,0],
  ![20,0,-4],
  ![0,0,0],
  ![0,-2,0],
  ![0,0,0],
  ![10,0,0]]

theorem F_Wj_certificate : biCertificate F_WjRows = true := by decide +kernel

def F_WjPoly (x u:ℝ) := 1 + evalPower (coordHom u) x F_WjRows

theorem F_Wj_positive (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) : 0<F_WjPoly x u := by
  unfold F_WjPoly
  have h:=biCertificate_sound _ F_Wj_certificate x u hx hxx hu huu
  linarith

def F_CRows : List (Fin 3→ℚ) := [![944,0,0],
  ![0,0,0],
  ![0,-1811,0],
  ![0,0,0],
  ![-32519,0,-3622],
  ![144880,0,0],
  ![-63385,-3622,0],
  ![0,0,0],
  ![-125825,-1811,-39842],
  ![347712,0,72440],
  ![-117715,-1811,-39842],
  ![0,0,0],
  ![-63385,-3622,0],
  ![144880,0,0],
  ![-16299,0,-3622],
  ![0,0,0],
  ![0,-1811,0],
  ![0,0,0],
  ![9055,0,0]]

theorem F_C_certificate : biCertificate F_CRows = true := by decide +kernel

def F_CPoly (x u:ℝ) := 1 + evalPower (coordHom u) x F_CRows

theorem F_C_positive (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) : 0<F_CPoly x u := by
  unfold F_CPoly
  have h:=biCertificate_sound _ F_C_certificate x u hx hxx hu huu
  linarith

def F_ERows : List (Fin 3→ℚ) := [![3,0,0],
  ![24,0,0],
  ![-20,0,0],
  ![0,0,0],
  ![-66,0,42],
  ![148,0,-84],
  ![-66,0,42],
  ![0,0,0],
  ![-20,0,0],
  ![24,0,0],
  ![4,0,0]]

theorem F_E_certificate : biCertificate F_ERows = true := by decide +kernel

def F_EPoly (x u:ℝ) := 1 + evalPower (coordHom u) x F_ERows

theorem F_E_positive (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) : 0<F_EPoly x u := by
  unfold F_EPoly
  have h:=biCertificate_sound _ F_E_certificate x u hx hxx hu huu
  linarith

def F_detRows : List (Fin 5→ℚ) := [![1889,0,0,0,0],
  ![11340,0,0,0,0],
  ![-9450,-3622,0,0,0],
  ![0,-21732,0,0,0],
  ![-96223,18110,12601,0,0],
  ![-30538,0,-83154,0,0],
  ![1905795,52519,56065,-38031,0],
  ![-2209420,-177478,0,76062,0],
  ![1445877,92361,-643057,-38031,-76062],
  ![-7990582,-21732,3807026,0,152124],
  ![19083206,152124,-6791402,-76062,-76062],
  ![-14361230,-311492,4502146,152124,0],
  ![7619500,186533,-2289180,-114093,-771486],
  ![-23095434,-177478,7465094,76062,2933820],
  ![38414692,191966,-12133776,-76062,-4324668],
  ![-22300654,-177478,7124474,76062,2933820],
  ![7270770,186533,-2118870,-114093,-771486],
  ![-14458550,-311492,4502146,152124,0],
  ![18466846,152124,-6450782,-76062,-76062],
  ![-6595662,-21732,3125786,0,152124],
  ![845737,92361,-302437,-38031,-76062],
  ![-2209420,-177478,0,76062,0],
  ![1475965,52519,226375,-38031,0],
  ![764242,0,-423774,0,0],
  ![-331413,18110,182911,0,0],
  ![0,-21732,0,0,0],
  ![-90550,-3622,0,0,0],
  ![108660,0,0,0,0],
  ![18110,0,0,0,0]]

theorem F_det_certificate : biCertificate F_detRows = true := by decide +kernel

def F_detPoly (x u:ℝ) := 1 + evalPower (coordHom u) x F_detRows

theorem F_det_positive (x u:ℝ) (hx:0≤x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) : 0<F_detPoly x u := by
  unfold F_detPoly
  have h:=biCertificate_sound _ F_det_certificate x u hx hxx hu huu
  linarith

end DiracBernstein

#print axioms DiracBernstein.concRows
#print axioms DiracBernstein.conc_certificate
#print axioms DiracBernstein.concPoly
#print axioms DiracBernstein.conc_positive
#print axioms DiracBernstein.residlowerRows
#print axioms DiracBernstein.residlower_certificate
#print axioms DiracBernstein.residlowerPoly
#print axioms DiracBernstein.residlower_positive
#print axioms DiracBernstein.residupperRows
#print axioms DiracBernstein.residupper_certificate
#print axioms DiracBernstein.residupperPoly
#print axioms DiracBernstein.residupper_positive
#print axioms DiracBernstein.E0_CRows
#print axioms DiracBernstein.E0_C_certificate
#print axioms DiracBernstein.E0_CPoly
#print axioms DiracBernstein.E0_C_positive
#print axioms DiracBernstein.E0_ERows
#print axioms DiracBernstein.E0_E_certificate
#print axioms DiracBernstein.E0_EPoly
#print axioms DiracBernstein.E0_E_positive
#print axioms DiracBernstein.E0_detRows
#print axioms DiracBernstein.E0_det_certificate
#print axioms DiracBernstein.E0_detPoly
#print axioms DiracBernstein.E0_det_positive
#print axioms DiracBernstein.F_WRows
#print axioms DiracBernstein.F_W_certificate
#print axioms DiracBernstein.F_WPoly
#print axioms DiracBernstein.F_W_positive
#print axioms DiracBernstein.F_WjRows
#print axioms DiracBernstein.F_Wj_certificate
#print axioms DiracBernstein.F_WjPoly
#print axioms DiracBernstein.F_Wj_positive
#print axioms DiracBernstein.F_CRows
#print axioms DiracBernstein.F_C_certificate
#print axioms DiracBernstein.F_CPoly
#print axioms DiracBernstein.F_C_positive
#print axioms DiracBernstein.F_ERows
#print axioms DiracBernstein.F_E_certificate
#print axioms DiracBernstein.F_EPoly
#print axioms DiracBernstein.F_E_positive
#print axioms DiracBernstein.F_detRows
#print axioms DiracBernstein.F_det_certificate
#print axioms DiracBernstein.F_detPoly
#print axioms DiracBernstein.F_det_positive
