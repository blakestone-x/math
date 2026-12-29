import AP
namespace FourPoint

theorem degenerate_shape_reduction (L a b c e d:ℝ)
    (hL:0<L) (ha:0<a) (hb:0<b) (hc:0<c) (he:0<e) (hd:0<d)
    (haL:a≤L) (hbL:b≤L) (hcL:c≤L) (heL:e≤L)
    (hPQX:Degenerate L a c) (hPQY:Degenerate L b e)
    (hPXY:Degenerate a b d) (hQXY:Degenerate c e d)
    (four:0<a → a<L → 0<b → b<L → a≠b → ∃ c:ℝ→Color,Poly c (S4 a b L)):
    ∃ color:Point→Color,∀ P Q X Y:Point,
      dist P Q=L → dist P X=a → dist P Y=b →
      dist Q X=c → dist Q Y=e → dist X Y=d →
      ¬∃ k:Color,∀ j:Fin 4,color (points4 P Q X Y j)=k:=by
  have hc':c=L-a:=by linarith [diameter_add L a c ha hc haL hcL hPQX]
  have he':e=L-b:=by linarith [diameter_add L b e hb he hbL heL hPQY]
  have ha':a<L:=by linarith
  have hb':b<L:=by linarith
  rw [hc',he'] at hQXY
  rw [hc',he']
  exact degenerate_four_color L a b d hL ha hb hd ha' hb' hPXY hQXY
    (four ha ha' hb hb') (midpoint_polychromatic a L ha)

end FourPoint

#print axioms FourPoint.degenerate_shape_reduction
