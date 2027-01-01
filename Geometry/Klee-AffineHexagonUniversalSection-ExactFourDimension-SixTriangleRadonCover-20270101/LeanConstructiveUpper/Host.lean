import Balance
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.Instances.Real.Lemmas
noncomputable section
namespace KleeHexagon
abbrev W := Fin 4→ℝ
def rows (y:W):Fin 6→ℝ :=
    ![y 0+y 1-(y 2+y 3)/6,-y 0+y 1-(y 2+y 3)/6,-y 0-y 1-(y 2+y 3)/6,y 0-y 1-(y 2+y 3)/6,
      (5*y 2-y 3)/6,(5*y 3-y 2)/6]
def decode (z:Fin 6→ℝ):W :=
    ![(z 0-z 1)/2,(z 1-z 2)/2,(5*z 4+z 5)/4,(z 4+5*z 5)/4]
theorem rows_sum (y:W) : sumSix (rows y)=0 := by
  change y 0+y 1-(y 2+y 3)/6+(-y 0+y 1-(y 2+y 3)/6)+(-y 0-y 1-(y 2+y 3)/6)+
    (y 0-y 1-(y 2+y 3)/6)+(5*y 2-y 3)/6+(5*y 3-y 2)/6=0
  ring
theorem rows_circuit (y:W) : circuit (rows y)=0 := by
  change (y 0+y 1-(y 2+y 3)/6)-(-y 0+y 1-(y 2+y 3)/6)+(-y 0-y 1-(y 2+y 3)/6)-
    (y 0-y 1-(y 2+y 3)/6)=0
  ring
theorem rows_decode {z:Fin 6→ℝ} (hs:sumSix z=0) (hc:circuit z=0) :
    rows (decode z)=z := by
  unfold sumSix at hs
  unfold circuit at hc
  funext i
  fin_cases i
  · change (z 0-z 1)/2+(z 1-z 2)/2-((5*z 4+z 5)/4+(z 4+5*z 5)/4)/6=z 0
    linarith
  · change -((z 0-z 1)/2)+(z 1-z 2)/2-((5*z 4+z 5)/4+(z 4+5*z 5)/4)/6=z 1
    linarith
  · change -((z 0-z 1)/2)-(z 1-z 2)/2-((5*z 4+z 5)/4+(z 4+5*z 5)/4)/6=z 2
    linarith
  · change (z 0-z 1)/2-(z 1-z 2)/2-((5*z 4+z 5)/4+(z 4+5*z 5)/4)/6=z 3
    linarith
  · change (5*((5*z 4+z 5)/4)-(z 4+5*z 5)/4)/6=z 4
    ring
  · change (5*((z 4+5*z 5)/4)-(5*z 4+z 5)/4)/6=z 5
    ring
theorem decode_rows (y:W) : decode (rows y)=y := by
  funext i
  fin_cases i
  · change ((y 0+y 1-(y 2+y 3)/6)-(-y 0+y 1-(y 2+y 3)/6))/2=y 0
    ring
  · change ((-y 0+y 1-(y 2+y 3)/6)-(-y 0-y 1-(y 2+y 3)/6))/2=y 1
    ring
  · change (5*((5*y 2-y 3)/6)+(5*y 3-y 2)/6)/4=y 2
    ring
  · change ((5*y 2-y 3)/6+5*((5*y 3-y 2)/6))/4=y 3
    ring
def host : Set W := {y|∀ i:Fin 6, rows y i≤1}
theorem host_lower {y:W} (h:y∈host) (i:Fin 6) : -5≤rows y i := by
  have H:=rows_sum y
  unfold sumSix at H
  have H0:=h 0
  have H1:=h 1
  have H2:=h 2
  have H3:=h 3
  have H4:=h 4
  have H5:=h 5
  fin_cases i
  · change -5≤rows y 0;linarith
  · change -5≤rows y 1;linarith
  · change -5≤rows y 2;linarith
  · change -5≤rows y 3;linarith
  · change -5≤rows y 4;linarith
  · change -5≤rows y 5;linarith
theorem host_bounds {y:W} (h:y∈host) (i:Fin 4) : -10≤y i ∧ y i≤10 := by
  have H:=decode_rows y
  have H0:=host_lower h 0
  have H1:=host_lower h 1
  have H2:=host_lower h 2
  have H3:=host_lower h 3
  have H4:=host_lower h 4
  have H5:=host_lower h 5
  have U0:=h 0
  have U1:=h 1
  have U2:=h 2
  have U3:=h 3
  have U4:=h 4
  have U5:=h 5
  fin_cases i
  · change -10≤y 0 ∧ y 0≤10
    have he:=congrFun H 0
    change (rows y 0-rows y 1)/2=y 0 at he
    constructor <;> linarith
  · change -10≤y 1 ∧ y 1≤10
    have he:=congrFun H 1
    change (rows y 1-rows y 2)/2=y 1 at he
    constructor <;> linarith
  · change -10≤y 2 ∧ y 2≤10
    have he:=congrFun H 2
    change (5*rows y 4+rows y 5)/4=y 2 at he
    constructor <;> linarith
  · change -10≤y 3 ∧ y 3≤10
    have he:=congrFun H 3
    change (rows y 4+5*rows y 5)/4=y 3 at he
    constructor <;> linarith
theorem row_continuous (i:Fin 6) : Continuous (fun y:W=>rows y i) := by
  fin_cases i
  · change Continuous (fun y:W=>y 0+y 1-(y 2+y 3)/6);fun_prop
  · change Continuous (fun y:W=> -y 0+y 1-(y 2+y 3)/6);fun_prop
  · change Continuous (fun y:W=> -y 0-y 1-(y 2+y 3)/6);fun_prop
  · change Continuous (fun y:W=>y 0-y 1-(y 2+y 3)/6);fun_prop
  · change Continuous (fun y:W=>(5*y 2-y 3)/6);fun_prop
  · change Continuous (fun y:W=>(5*y 3-y 2)/6);fun_prop
theorem host_closed : IsClosed host := by
  have H : host=⋂ i:Fin 6,{y|rows y i≤1}:=by ext y;simp [host]
  rw [H]
  exact isClosed_iInter (fun i=>isClosed_le (row_continuous i) continuous_const)
theorem host_compact : IsCompact host := by
  apply (isCompact_Icc : IsCompact (Set.Icc (fun _ :Fin 4=> (-10:ℝ)) (fun _ :Fin 4=> (10:ℝ)))).of_isClosed_subset host_closed
  intro y hy
  exact ⟨fun i=>(host_bounds hy i).1,fun i=>(host_bounds hy i).2⟩
theorem interior_of_strict {y:W} (h:∀ i:Fin 6,rows y i<1) : y∈interior host := by
  let U : Set W:=⋂ i:Fin 6,{x|rows x i<1}
  have hu:IsOpen U:=isOpen_iInter_of_finite (fun i=>isOpen_lt (row_continuous i) continuous_const)
  have hsub:U⊆host:=by intro x hx; exact fun i=>(Set.mem_iInter.mp hx i).le
  exact interior_maximal hsub hu (Set.mem_iInter.mpr h)
theorem host_has_interior : (interior host).Nonempty := by
  refine ⟨0,interior_of_strict ?_⟩
  intro i
  fin_cases i <;> norm_num [rows]
theorem host_dimension : Module.finrank ℝ W=4 := by simp [W]
theorem rows_linear (p q:ℝ) (x y:W) (i:Fin 6) :
    rows (p•x+q•y) i=p*rows x i+q*rows y i := by
  fin_cases i
  · change (p•x+q•y) 0+(p•x+q•y) 1-((p•x+q•y) 2+(p•x+q•y) 3)/6=p*(x 0+x 1-(x 2+x 3)/6)+q*(y 0+y 1-(y 2+y 3)/6)
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring
  · change -(p•x+q•y) 0+(p•x+q•y) 1-((p•x+q•y) 2+(p•x+q•y) 3)/6=p*(-x 0+x 1-(x 2+x 3)/6)+q*(-y 0+y 1-(y 2+y 3)/6)
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring
  · change -(p•x+q•y) 0-(p•x+q•y) 1-((p•x+q•y) 2+(p•x+q•y) 3)/6=p*(-x 0-x 1-(x 2+x 3)/6)+q*(-y 0-y 1-(y 2+y 3)/6)
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring
  · change (p•x+q•y) 0-(p•x+q•y) 1-((p•x+q•y) 2+(p•x+q•y) 3)/6=p*(x 0-x 1-(x 2+x 3)/6)+q*(y 0-y 1-(y 2+y 3)/6)
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring
  · change (5*(p•x+q•y) 2-(p•x+q•y) 3)/6=p*((5*x 2-x 3)/6)+q*((5*y 2-y 3)/6)
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring
  · change (5*(p•x+q•y) 3-(p•x+q•y) 2)/6=p*((5*x 3-x 2)/6)+q*((5*y 3-y 2)/6)
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring
theorem host_convex : Convex ℝ host := by
  intro x hx y hy p q hp hq hpq i
  rw [rows_linear]
  calc
    p*rows x i+q*rows y i≤p*1+q*1:=add_le_add (mul_le_mul_of_nonneg_left (hx i) hp) (mul_le_mul_of_nonneg_left (hy i) hq)
    _=1:=by simpa using hpq
end KleeHexagon

#print axioms KleeHexagon.W
#print axioms KleeHexagon.rows
#print axioms KleeHexagon.decode
#print axioms KleeHexagon.rows_sum
#print axioms KleeHexagon.rows_circuit
#print axioms KleeHexagon.rows_decode
#print axioms KleeHexagon.decode_rows
#print axioms KleeHexagon.host
#print axioms KleeHexagon.host_lower
#print axioms KleeHexagon.host_bounds
#print axioms KleeHexagon.row_continuous
#print axioms KleeHexagon.host_closed
#print axioms KleeHexagon.host_compact
#print axioms KleeHexagon.interior_of_strict
#print axioms KleeHexagon.host_has_interior
#print axioms KleeHexagon.host_dimension
#print axioms KleeHexagon.rows_linear
#print axioms KleeHexagon.host_convex
