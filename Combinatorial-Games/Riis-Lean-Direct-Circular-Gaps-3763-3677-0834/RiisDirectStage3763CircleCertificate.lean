import RiisDirectCircleWitnessFormal
import RiisDirectStage3763CFOne
import RiisDirectStage3763CFTwo
namespace RiisDirectStage3763Full
open RiisDirectNumeric

theorem circleOne : DirectCircleWitness M 21 gOne AF A [0]:=⟨alphaExact,gapOne,fun a b m ha hb hm _ _ hn=>RiisDirectStage3763CFOne.circular a b m ha hb hm hn⟩
theorem circleTwo : DirectCircleWitness M 32 gTwo AF A Bv:=⟨alphaExact,gapTwo,fun a b m ha hb hm _ _ hn=>RiisDirectStage3763CFTwo.circular a b m ha hb hm hn⟩
theorem circleOne3677 : DirectCircleWitness 921 21 gOne AF A [0]:=circleOne.shrink (by decide)
theorem circleTwo3677 : DirectCircleWitness 921 32 gTwo AF A Bv:=circleTwo.shrink (by decide)
#print axioms circleOne
#print axioms circleTwo
#print axioms circleOne3677
#print axioms circleTwo3677
end RiisDirectStage3763Full
