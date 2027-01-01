import BorderDet

namespace SP71
open Matrix
variable {I R:Type*} [Fintype I] [DecidableEq I] [CommRing R] [IsDomain R]
theorem bordered_det_domain (D:Matrix I I R) (v:Matrix I Unit R) (u:Matrix Unit I R) (a:Matrix Unit Unit R)
    (hD:D.det≠0) :
    (Matrix.fromBlocks D v u a).det=D.det*a () ()-(u*D.adjugate*v) () () := by
  let f : R→+*FractionRing R:=algebraMap R (FractionRing R)
  have hf : Function.Injective f:=IsFractionRing.injective R (FractionRing R)
  apply hf
  rw [map_sub,map_mul,f.map_det,f.map_det]
  have hD' : (f.mapMatrix D).det≠0 := by
    rw [←f.map_det]
    exact fun h=>hD (hf (by simpa using h))
  have h:=bordered_det_field (f.mapMatrix D) (v.map f) (u.map f) (f.mapMatrix a) hD'
  change ((Matrix.fromBlocks D v u a).map f).det =
    (D.map f).det * (a.map f) () ()-((u*D.adjugate*v).map f) () ()
  have hadj : D.adjugate.map f=(D.map f).adjugate:=f.map_adjugate D
  rw [Matrix.fromBlocks_map,Matrix.map_mul,Matrix.map_mul,hadj]
  exact h
end SP71

#print axioms SP71.bordered_det_domain
