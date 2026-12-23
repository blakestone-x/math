import RiisDirectCircleWitnessFormal
import RiisDirectStage6430CFOne
import RiisDirectStage6430CFTwo
namespace RiisDirectStage6430Full
open RiisDirectNumeric

theorem circleOne : DirectCircleWitness M 23 gOne AF A [0]:=⟨alphaExact,gapOne,fun a b m ha hb hm _ _ hn=>RiisDirectStage6430CFOne.circular a b m ha hb hm hn⟩
theorem circleTwo : DirectCircleWitness M 32 gTwo AF A Bv:=⟨alphaExact,gapTwo,fun a b m ha hb hm _ _ hn=>RiisDirectStage6430CFTwo.circular a b m ha hb hm hn⟩
#print axioms circleOne
#print axioms circleTwo
end RiisDirectStage6430Full
