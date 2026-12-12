# The three-piece square minimum with two equal smaller areas

Let three measurable sets partition the open unit square modulo null sets. Each internal interface is counted once, as half the sum of the relative perimeters. Write m for the smallest prescribed area, and assume m≥1/π.

**Theorem.** The internal length is at least

    2m + π/6 + √3/4.

For prescribed areas a,a,1−2a with 1/π≤a≤1/3 this bound is exact. In particular the 32%, 32%, 36% allocation has minimum internal length 1.596611477490… and minimum summed planar perimeter 7.193222954981…. When the two smallest areas differ, this proves only a lower bound. No uniqueness claim is made.

The proof uses the off-center unit-field calibration of the [equal-thirds theorem](../three-equal-areas-minimum-perimeter-1468/theorem.md), with a uniform area-deficit bound in its repair argument.

## The attaining Y for two equal smaller areas

In the Y of the equal-thirds proof replace the height of its vertical trunk by h=2a−π/6+√3/4. Keep the radius-one arcs, translated vertically with their junction. The graph on the left is `v=h+sqrt(1−u²)−√3/2` for `0≤u≤1/2`, and the right graph is its reflection. The trunk goes from `(1/2,0)` to `(1/2,h)`. The inequalities `h>0` and `h+1−√3/2<1` hold throughout the stated interval (check the lower and upper endpoint, respectively). Integrating beneath an arc gives each bottom area `h/2+π/12−√3/8=a`. The arcs have total length π/3, so the internal length is `h+π/3=2a+π/6+√3/4`.

## A uniform repair for the lower bound

First use the finite networks of the equal-thirds proof. Let the three prescribed areas be mᵢ≥m≥1/π; in particular mᵢ≤1−2/π. It suffices to consider a competitor of length at most the claimed lower bound, hence L≤2/3+π/6+√3/4<1.624. For each label i let δᵢ be the area outside its largest face, and δ their sum. By the [sharp relative profile of the square](https://www.numdam.org/item/CRMATH_2021__359_9_1191_0/), every label costs perimeter at least one. If all faces of label i had area at most mᵢ/2, their total perimeter would be at least `√(2πmᵢ)≥√2`: for each face use `P≥√(πv)` and `√v≥v/√(mᵢ/2)`. The sum of their perimeters equals that label's perimeter because its faces share no interface of positive length. Adding the other two labels contradicts 2L<3.248. Thus δᵢ<mᵢ/2.

Separating each core and its satellites strengthens its perimeter lower bound to `1+fᵢ(δᵢ)`, where

    fᵢ(d) = min(1, √(π(mᵢ−d))) + √(πd) − 1,     0≤d≤mᵢ/2.

Here every satellite area is at most d<mᵢ/2<1/π and the core area is at most `1−2/π`; the two candidates for the first term are sufficient by the same sharp profile. Each fᵢ is increasing and concave on its indicated interval, with fᵢ(0)=0: the uncapped two-square-root expression is increasing until mᵢ/2, and both expressions in the minimum are concave. If δ≥.03, trim the three arguments to have sum .03. On `[0,.03]` replace each mᵢ by 1/π, weakening the bound to a common increasing concave f with f(0)=0. Concavity yields `Σ f(dᵢ)≥f(.03)=√(1−.03π)+√(.03π)−1>.2586`, contradicting 2L<3.248. Therefore δ<.03.

Apply the three-core repair of the equal-thirds proof. It gives three connected repaired chambers, uses no added length, and erases at least `√(πδ)/3` of the original interface. The relative perimeter of each repaired chamber is at least `p=√(1−.03π)>.9517` (each chamber has area at least 1/π−.03, and its complement at least twice this). The topological exclusions from the equal-thirds proof apply with this p: an off-wall chamber gives `2L′≥4p`, two components of the interface give `L′≥2p`, and a cornerless wall interval gives `2L′≥(2+√2)p>3.249`. Here L′ is repaired length; all three inequalities are impossible under L′≤L<1.624. Thus the repaired network is a Y meeting three distinct walls, with two terminal corner faces.

The off-center calibration (1) in the equal-thirds proof was geometric and used only this topology and `L′<1.624` for its bounds on the arms. It yields `L′≥αA+βB+π/6+√3/4`, where A,B are the two terminal areas, α+β=2 and `0<α,β≤3/2`. These are two distinct labels and A,B can have lost at most their separate satellite areas. Hence `αA+βB≥2m−(3/2)δ`. For δ>0, the repair saving `√(πδ)/3` strictly exceeds `(3/2)δ` on δ<.03; δ=0 requires no repair. Consequently the original length satisfies the claimed lower bound.

The [exact-area density bridge](../four-equal-areas-minimum-perimeter-1453/density.md) applies to any fixed triple of positive areas, by the same finite-label approximation and exact area transfers. It proves the bound for arbitrary finite-perimeter partitions; infinite perimeter is immediate. The rational guard checker is supplementary to the analytic proof.
