import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
namespace QuadTorus
open Matrix
def det3p {F : Type*} [CommRing F] (M : Matrix (Fin 3) (Fin 3) F) : F :=
  M 0 0 * M 1 1 * M 2 2 - M 0 0 * M 1 2 * M 2 1 -
  M 0 1 * M 1 0 * M 2 2 + M 0 1 * M 1 2 * M 2 0 +
  M 0 2 * M 1 0 * M 2 1 - M 0 2 * M 1 1 * M 2 0

theorem det3_eq {F : Type*} [CommRing F] (M : Matrix (Fin 3) (Fin 3) F) :
    det3p M = M.det := by rw [Matrix.det_fin_three]; rfl

def det4p {F : Type*} [CommRing F] (M : Matrix (Fin 4) (Fin 4) F) : F :=
  M 0 0 * det3p (M.submatrix (0 : Fin 4).succAbove (0 : Fin 4).succAbove) -
  M 0 1 * det3p (M.submatrix (0 : Fin 4).succAbove (1 : Fin 4).succAbove) +
  M 0 2 * det3p (M.submatrix (0 : Fin 4).succAbove (2 : Fin 4).succAbove) -
  M 0 3 * det3p (M.submatrix (0 : Fin 4).succAbove (3 : Fin 4).succAbove)

theorem det4_eq {F : Type*} [CommRing F] (M : Matrix (Fin 4) (Fin 4) F) :
    det4p M = M.det := by
  rw [Matrix.det_succ_row M 0]
  simp [det4p,det3_eq,Fin.sum_univ_succ]
  ring

def directionU {F : Type*} [Ring F] (i : Fin 3) : F := ![1,-1,-1] i
def directionV {F : Type*} [Ring F] (i : Fin 3) : F := ![0,1,-1] i

def vertex {F : Type*} [Field F] (δ : F) (i : Fin 3) (j : Fin 4) : Fin 3 → F :=
  let u := directionU i
  let v := directionV i
  let eps := δ^2
  let t := δ*v/u
  let l0 := eps/u
  let l := 6/(3+t)
  let w := 4/((3+t)/(3-l0)+(1-t)/(1-l0))
  let zr := (-3-t)*(1-w/(3-l0))
  ![![3*u,3*v,t],![l*u,l*v,-1+(1+t)*l],![u,v,t],
    ![eps+w*u,eps*v/u+w*v+δ*zr,t+zr]] j

def idx (i : Fin 3) (j : Fin 4) : Fin 12 := ⟨4*i.val+j.val,by omega⟩
def iOf (v : Fin 12) : Fin 3 := ⟨v.val/4,by omega⟩
def jOf (v : Fin 12) : Fin 4 := ⟨v.val%4,by omega⟩
def point {F : Type*} [Field F] (δ : F) (v : Fin 12) : Fin 3 → F :=
  vertex δ (iOf v) (jOf v)

def face (v : Fin 12) (h : Fin 4) : Fin 12 :=
  let i := iOf v
  let j := jOf v
  ![idx i j,idx (i+1) j,idx (i+1) (j+1),idx i (j+1)] h

def homogeneous {F : Type*} [Field F] (δ : F) (f : Fin 12) : Matrix (Fin 4) (Fin 4) F :=
  fun h c => let p := point δ (face f h); ![p 0,p 1,p 2,1] c

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem planar_base (f : Fin 12) : (homogeneous (1/10 : ℚ) f).det = 0 := by
  rw [← det4_eq]
  fin_cases f <;> decide +kernel

def cofactor {F : Type*} [CommRing F] (H : Matrix (Fin 4) (Fin 4) F) (h c : Fin 4) : F :=
  (-1)^(h.val+c.val) * det3p (H.submatrix h.succAbove c.succAbove)

theorem cofactor_det {F : Type*} [CommRing F] (H : Matrix (Fin 4) (Fin 4) F) (h c : Fin 4) :
    cofactor H h c = (-1)^(h.val+c.val) * (H.submatrix h.succAbove c.succAbove).det := by
  rw [cofactor,det3_eq]

def selected (c : Fin 12) : Fin 36 := ![0,1,2,3,4,5,6,7,12,13,15,18] c
def colVertex (c : Fin 36) : Fin 12 := ⟨c.val/3,by omega⟩
def colCoord (c : Fin 36) : Fin 4 := ⟨c.val%3,by omega⟩
def jacEntry {F : Type*} [Field F] (δ : F) (f : Fin 12) (c : Fin 36) : F :=
  ∑ h : Fin 4, if face f h = colVertex c then cofactor (homogeneous δ f) h (colCoord c) else 0

def baseMinor {F : Type*} [Field F] (δ : F) : Matrix (Fin 12) (Fin 12) F :=
  fun f c => jacEntry δ f (selected c)

def rationalTable : Matrix (Fin 12) (Fin 12) ℚ := !![(54 / 29),(549 / 145),(54 / 29),(-81 / 29),(-1647 / 290),(-81 / 29),0,0,(-60 / 29),(-122 / 29),3,0;
  0,0,0,(-31 / 29),(-589 / 290),(31 / 29),(62 / 29),(589 / 145),0,0,1,(-60 / 29);
  0,0,0,0,0,0,(-67367 / 35760),(-1400033 / 357600),0,0,0,(30401 / 15496);
  (-327789 / 154960),(-6425463 / 1549600),(390951 / 154960),0,0,0,0,0,(30401 / 15496),(1787801 / 464880),0,0;
  0,0,0,0,0,0,0,0,(-3960 / 899),(132 / 899),(198 / 31),0;
  0,0,0,0,0,0,0,0,0,0,(58 / 31),(-120 / 31);
  0,0,0,0,0,0,0,0,0,0,0,(942431 / 227760);
  0,0,0,0,0,0,0,0,(273609 / 75920),(91203 / 759200),0,0;
  (-66 / 31),(649 / 155),(-66 / 31),(99 / 31),(-1947 / 310),(99 / 31),0,0,0,0,0,0;
  0,0,0,(29 / 31),(-609 / 310),(-29 / 31),(-58 / 31),(609 / 155),0,0,0,0;
  0,0,0,0,0,0,(936169 / 435080),(-17620369 / 4350800),0,0,0,0;
  (804573 / 435080),(-16304409 / 4350800),(-638847 / 435080),0,0,0,0,0,0,0,0,0]
def rationalInverse : Matrix (Fin 12) (Fin 12) ℚ := !![(8671 / 6480),(-8671 / 2480),(-5811 / 1450),(925886 / 983367),(1165574177 / 173072592),(-1830429343 / 78669360),(-322733843524417 / 14931061561185),(2283504867800 / 269058061503),(9269 / 7920),(-9269 / 2320),(-10877 / 3100),(3904843 / 2413719);
  (29 / 216),(-87 / 248),(-1341 / 3335),0,(4495 / 2376),(-467 / 72),(-3804653858 / 628601477),(5883800 / 2462481),(31 / 264),(-93 / 232),(-32631 / 92690),0;
  (145 / 108),(-435 / 124),(-2682 / 667),(3874 / 3267),(3150995 / 862488),(-37025 / 2904),(-895616754180 / 76060778717),(4103457020 / 893880603),(155 / 132),(-465 / 116),(-32631 / 9269),(10877 / 8019);
  (29 / 36),(-9599 / 3720),(-4932049 / 1684175),(77480 / 109263),(10684615 / 4807572),(-21851153 / 2913680),(-791867424012402 / 114471471969085),(83493020000 / 29895340167),(31 / 36),(-8401 / 3480),(-294777577 / 140425350),(217540 / 219429);
  0,(-29 / 124),(-894 / 3335),0,0,(1 / 8),(2628 / 20677),0,0,(-31 / 116),(-10877 / 46345),0;
  (29 / 36),(-1943 / 930),(-4082302 / 1684175),(77480 / 109263),(10684615 / 4807572),(-11307997 / 1456840),(-819251358276396 / 114471471969085),(83493020000 / 29895340167),(31 / 36),(-1271 / 435),(-181635023 / 70212675),(217540 / 219429);
  0,0,(-849747 / 3368350),0,0,0,(1248957 / 10441885),0,0,0,(22830823 / 93616900),0;
  0,0,(-447 / 3335),0,0,0,(1314 / 20677),0,0,0,(-10877 / 92690),0;
  0,0,0,0,(-899 / 7920),(31 / 80),(341640 / 942431),(37960 / 273609),0,0,0,0;
  0,0,0,0,(899 / 264),(-93 / 8),(-10249200 / 942431),(379600 / 91203),0,0,0,0;
  0,0,0,0,0,(31 / 58),(13665600 / 27330499),0,0,0,0,0;
  0,0,0,0,0,0,(227760 / 942431),0,0,0,0,0]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rationalTable_exact : baseMinor (1/10 : ℚ) = rationalTable := by
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rationalInverse_exact : rationalTable * rationalInverse = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

theorem baseMinor_det_nonzero : (baseMinor (1/10 : ℚ)).det ≠ 0 := by
  rw [rationalTable_exact]
  intro h
  have hdet := congrArg Matrix.det rationalInverse_exact
  rw [Matrix.det_mul,h,zero_mul,Matrix.det_one] at hdet
  norm_num at hdet


/-- Exact single-coordinate perturbation, so the cofactor is the linear coefficient. -/
theorem det_coordinate_bump {F : Type*} [CommRing F] (H : Matrix (Fin 4) (Fin 4) F)
    (h c : Fin 4) (t : F) :
    (H.updateRow h (H h+t • Pi.single (M:=fun _ : Fin 4 => F) c (1:F))).det = H.det+t*cofactor H h c := by
  rw [Matrix.det_updateRow_add,Matrix.updateRow_eq_self,Matrix.det_updateRow_smul]
  congr 2
  rw [cofactor_det, Matrix.det_succ_row _ h]
  rw [Finset.sum_eq_single c]
  · rw [Matrix.updateRow_self,Pi.single_eq_same,mul_one]
    congr 2
    ext i j
    simp [Matrix.submatrix_apply]
  · intro j _ hj
    rw [Matrix.updateRow_self,Pi.single_eq_of_ne hj,mul_zero,zero_mul]
  · simp

theorem baseRows_independent :
    LinearIndependent ℚ (fun f : Fin 12 => fun c : Fin 36 => jacEntry (1/10 : ℚ) f c) := by
  apply LinearIndependent.of_comp (LinearMap.funLeft ℚ ℚ selected)
  exact Matrix.linearIndependent_rows_of_det_ne_zero baseMinor_det_nonzero

def rowMatrix {F : Type*} (a b c d : Fin 4 → F) : Matrix (Fin 4) (Fin 4) F :=
  Matrix.of ![a,b,c,d]

def midpoint {F : Type*} [Field F] (a b : Fin 4 → F) : Fin 4 → F :=
  fun x => (a x+b x)/2

theorem upper_split_det {F : Type*} [Field F] [CharZero F] (a b c d : Fin 4 → F) :
    (rowMatrix a b (midpoint b c) (midpoint a d)).det = (rowMatrix a b c d).det / 4 := by
  rw [← det4_eq,← det4_eq]
  simp [det4p,det3p,rowMatrix,midpoint,Matrix.submatrix_apply,Fin.succAbove]
  ring

theorem lower_split_det {F : Type*} [Field F] [CharZero F] (a b c d : Fin 4 → F) :
    (rowMatrix (midpoint a d) (midpoint b c) c d).det = (rowMatrix a b c d).det / 4 := by
  rw [← det4_eq,← det4_eq]
  simp [det4p,det3p,rowMatrix,midpoint,Matrix.submatrix_apply,Fin.succAbove]
  ring


/-- A common-center perspective quadrilateral is coplanar. -/
theorem perspective_det {F : Type*} [Field F] (a b o : Fin 4 → F) (s t : F) :
    (Matrix.of ![a,b,fun k => o k+t*(b k-o k),fun k => o k+s*(a k-o k)]).det = 0 := by
  rw [← det4_eq]
  simp [det4p,det3p,Matrix.submatrix_apply,Fin.succAbove]
  ring


def tval {F : Type*} [Field F] (δ : F) (i : Fin 3) : F := δ * directionV i / directionU i

def lzero {F : Type*} [Field F] (δ : F) (i : Fin 3) : F := δ^2 / directionU i

def lv {F : Type*} [Field F] (δ : F) (i : Fin 3) : F := 6/(3+tval δ i)

def den {F : Type*} [Field F] (δ : F) (i : Fin 3) : F :=
  (3+tval δ i)/(3-lzero δ i)+(1-tval δ i)/(1-lzero δ i)

def wv {F : Type*} [Field F] (δ : F) (i : Fin 3) : F := 4/den δ i

def affine3 {F : Type*} [Field F] (o a : Fin 3 → F) (s : F) : Fin 3 → F := fun k => o k+s*(a k-o k)

def admissible {F : Type*} [Field F] (δ : F) (i : Fin 3) : Prop :=
  (3+tval δ i ≠ 0) ∧ (3-lzero δ i ≠ 0) ∧ (1-lzero δ i ≠ 0) ∧ den δ i ≠ 0

theorem perspectiveAB {F : Type*} [Field F] [CharZero F] (δ : F) (i : Fin 3)
    (h : admissible δ i) :
    vertex δ i 1 = affine3 ![0,0,3] (vertex δ i 0) (lv δ i/3) := by
  funext k
  fin_cases k <;> simp [vertex,affine3,lv,tval]
  · ring
  · ring
  · have hn := h.1
    dsimp [tval] at hn
    field_simp [hn]
    ring

theorem perspectiveCB {F : Type*} [Field F] (δ : F) (i : Fin 3) :
    vertex δ i 1 = affine3 ![0,0,-1] (vertex δ i 2) (lv δ i) := by
  funext k
  fin_cases k <;> simp [vertex,affine3,lv,tval]; ring


theorem dirU_nonzero {F : Type*} [Field F] (i : Fin 3) : directionU (F:=F) i ≠ 0 := by
  fin_cases i <;> simp [directionU]


def zrval {F : Type*} [Field F] (δ : F) (i : Fin 3) : F :=
    (-3-tval δ i)*(1-wv δ i/(3-lzero δ i))

theorem affineD {F : Type*} [Field F] (u v δ t l0 w zr a h s : F)
    (he : δ^2 = l0*u) (ht : δ^2*v/u = δ*t) (ht' : l0*v = δ*t)
    (hw : w = s*(a-l0)) (hz : t+zr = h+s*(t-h)) :
    ![δ^2+w*u,δ^2*v/u+w*v+δ*zr,t+zr] =
      affine3 ![δ^2,δ*h,h] ![a*u,a*v,t] s := by
  funext k
  fin_cases k
  · simp [affine3]
    linear_combination he * s + hw * u
  · simp [affine3]
    linear_combination ht + hw*v + hz*δ - ht'*s
  · simpa [affine3] using hz

theorem perspectiveAD {F : Type*} [Field F] [CharZero F] (δ : F) (i : Fin 3)
    (h : admissible δ i) :
    vertex δ i 3 = affine3 ![δ^2,-3*δ,-3] (vertex δ i 0) (wv δ i/(3-lzero δ i)) := by
  have hu := dirU_nonzero (F:=F) i
  have he : δ^2 = lzero δ i * directionU i := by unfold lzero; field_simp
  have ht : δ^2 * directionV i / directionU i = δ*tval δ i := by unfold tval; ring
  have ht' : lzero δ i * directionV i = δ*tval δ i := by unfold tval lzero; ring
  have hw : wv δ i = (wv δ i/(3-lzero δ i))*(3-lzero δ i) := by
    rw [div_mul_cancel₀ _ h.2.1]
  have hz : tval δ i + zrval δ i = -3+(wv δ i/(3-lzero δ i))*(tval δ i-(-3)) := by
    unfold zrval
    ring
  have hh := affineD (directionU i) (directionV i) δ (tval δ i) (lzero δ i)
    (wv δ i) (zrval δ i) 3 (-3) (wv δ i/(3-lzero δ i)) he ht ht' hw hz
  simpa [vertex, tval,lzero,wv,den,zrval,mul_comm (-3:F) δ] using hh

theorem perspectiveCD {F : Type*} [Field F] [CharZero F] (δ : F) (i : Fin 3)
    (h : admissible δ i) :
    vertex δ i 3 = affine3 ![δ^2,δ,1] (vertex δ i 2) (wv δ i/(1-lzero δ i)) := by
  have hu := dirU_nonzero (F:=F) i
  have he : δ^2 = lzero δ i * directionU i := by unfold lzero; field_simp
  have ht : δ^2 * directionV i / directionU i = δ*tval δ i := by unfold tval; ring
  have ht' : lzero δ i * directionV i = δ*tval δ i := by unfold tval lzero; ring
  have hw : wv δ i = (wv δ i/(1-lzero δ i))*(1-lzero δ i) := by
    rw [div_mul_cancel₀ _ h.2.2.1]
  have hd : wv δ i * den δ i = 4 := by unfold wv; rw [div_mul_cancel₀ _ h.2.2.2]
  have hz : tval δ i + zrval δ i = 1+(wv δ i/(1-lzero δ i))*(tval δ i-1) := by
    unfold zrval
    unfold den at hd
    linear_combination hd
  have hh := affineD (directionU i) (directionV i) δ (tval δ i) (lzero δ i)
    (wv δ i) (zrval δ i) 1 1 (wv δ i/(1-lzero δ i)) he ht ht' hw hz
  simpa [vertex,tval,lzero,wv,den,zrval] using hh

def liftRow {F : Type*} [One F] (a : Fin 3 → F) : Fin 4 → F := ![a 0,a 1,a 2,1]

theorem lift_affine {F : Type*} [Field F] (o a : Fin 3 → F) (s : F) :
    liftRow (affine3 o a s) = fun k => liftRow o k+s*(liftRow a k-liftRow o k) := by
  funext k
  fin_cases k <;> simp [liftRow,affine3]

theorem iOf_idx (i : Fin 3) (j : Fin 4) : iOf (idx i j) = i := by
  apply Fin.ext
  simp [iOf,idx]
  omega

theorem jOf_idx (i : Fin 3) (j : Fin 4) : jOf (idx i j) = j := by
  apply Fin.ext
  simp [jOf,idx]

theorem idx_of (v : Fin 12) : idx (iOf v) (jOf v) = v := by
  apply Fin.ext
  simp [idx,iOf,jOf]
  omega

def faceH {F : Type*} [Field F] (δ : F) (i : Fin 3) (j : Fin 4) : Matrix (Fin 4) (Fin 4) F :=
  rowMatrix (liftRow (vertex δ i j)) (liftRow (vertex δ (i+1) j))
    (liftRow (vertex δ (i+1) (j+1))) (liftRow (vertex δ i (j+1)))

theorem homogeneous_faceH {F : Type*} [Field F] (δ : F) (i : Fin 3) (j : Fin 4) :
    homogeneous δ (idx i j) = faceH δ i j := by
  ext h c
  fin_cases h <;> simp [homogeneous,point,face,iOf_idx,jOf_idx,faceH,rowMatrix,liftRow]

theorem perspective_det_reverse {F : Type*} [Field F] (a b o : Fin 4 → F) (s t : F) :
    (Matrix.of ![fun k => o k+s*(a k-o k),fun k => o k+t*(b k-o k),b,a]).det = 0 := by
  rw [← det4_eq]
  simp [det4p,det3p,Matrix.submatrix_apply,Fin.succAbove]
  ring

theorem allParameterFace {F : Type*} [Field F] [CharZero F]
    (δ : F) (h : ∀ i, admissible δ i) (i : Fin 3) (j : Fin 4) :
    (faceH δ i j).det = 0 := by
  fin_cases j
  · change (rowMatrix (liftRow (vertex δ i 0)) (liftRow (vertex δ (i+1) 0))
      (liftRow (vertex δ (i+1) 1)) (liftRow (vertex δ i 1))).det = 0
    rw [perspectiveAB δ i (h i),perspectiveAB δ (i+1) (h (i+1)),lift_affine,lift_affine]
    exact perspective_det _ _ _ _ _
  · change (rowMatrix (liftRow (vertex δ i 1)) (liftRow (vertex δ (i+1) 1))
      (liftRow (vertex δ (i+1) 2)) (liftRow (vertex δ i 2))).det = 0
    rw [perspectiveCB δ i,perspectiveCB δ (i+1),lift_affine,lift_affine]
    exact perspective_det_reverse _ _ _ _ _
  · change (rowMatrix (liftRow (vertex δ i 2)) (liftRow (vertex δ (i+1) 2))
      (liftRow (vertex δ (i+1) 3)) (liftRow (vertex δ i 3))).det = 0
    rw [perspectiveCD δ i (h i),perspectiveCD δ (i+1) (h (i+1)),lift_affine,lift_affine]
    exact perspective_det _ _ _ _ _
  · change (rowMatrix (liftRow (vertex δ i 3)) (liftRow (vertex δ (i+1) 3))
      (liftRow (vertex δ (i+1) 0)) (liftRow (vertex δ i 0))).det = 0
    rw [perspectiveAD δ i (h i),perspectiveAD δ (i+1) (h (i+1)),lift_affine,lift_affine]
    exact perspective_det_reverse _ _ _ _ _

theorem allParameterPlanarity {F : Type*} [Field F] [CharZero F]
    (δ : F) (h : ∀ i, admissible δ i) (f : Fin 12) : (homogeneous δ f).det = 0 := by
  rw [← idx_of f, homogeneous_faceH]
  exact allParameterFace δ h _ _


set_option maxRecDepth 100000 in
theorem admissibleAtBase (i : Fin 3) : admissible (1/10 : ℚ) i := by
  unfold admissible
  fin_cases i <;> decide +kernel

end QuadTorus

#print axioms QuadTorus.det3_eq
#print axioms QuadTorus.det4_eq
#print axioms QuadTorus.planar_base
#print axioms QuadTorus.cofactor_det
#print axioms QuadTorus.rationalTable_exact
#print axioms QuadTorus.rationalInverse_exact
#print axioms QuadTorus.baseMinor_det_nonzero
#print axioms QuadTorus.det_coordinate_bump
#print axioms QuadTorus.baseRows_independent
#print axioms QuadTorus.upper_split_det
#print axioms QuadTorus.lower_split_det
#print axioms QuadTorus.perspective_det
#print axioms QuadTorus.perspectiveAB
#print axioms QuadTorus.perspectiveCB
#print axioms QuadTorus.dirU_nonzero
#print axioms QuadTorus.affineD
#print axioms QuadTorus.perspectiveAD
#print axioms QuadTorus.perspectiveCD
#print axioms QuadTorus.lift_affine
#print axioms QuadTorus.iOf_idx
#print axioms QuadTorus.jOf_idx
#print axioms QuadTorus.idx_of
#print axioms QuadTorus.homogeneous_faceH
#print axioms QuadTorus.perspective_det_reverse
#print axioms QuadTorus.allParameterFace
#print axioms QuadTorus.allParameterPlanarity
#print axioms QuadTorus.admissibleAtBase
