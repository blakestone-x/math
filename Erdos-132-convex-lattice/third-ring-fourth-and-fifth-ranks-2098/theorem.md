# The fourth and fifth distances of the three-ring obstruction

For the family in [2089](https://github.com/blakestone-x/math/blob/54effdb79b7f6666da1aac424e5e4148122fd1bb/Erdos-132-convex-lattice/top-three-rank-obstruction-2089/theorem.md), the fourth-largest length occurs on exactly h pairs and the fifth-largest on exactly 2t pairs. In particular both are rare, for every odd h≥7 and every nonempty proper selection of t inner vertices. This proves two explicit later witnesses in that family, not a fourth- or fifth-rank theorem for arbitrary planar sets or arbitrary odd diameter cycles.

## Proof

Use the notation α=π/h, c=cos α, C=cos 3α, x=cos 2α, with outer radius 1, middle radius r and inner radius q from 2089. Thus 0<q<r<1. Write L,B for the second and third lengths and f(s)=1+s²+2cs. Then f(r)=L²=2+2C, B²=1+r²+2Cr and f(q)=B². Put λ=1−r and P=2(c−C)=λ(1+r+2c). Let M=2r²(1+c) be the squared middle diameter and J=1+q²+2Cq=B²−qP be the squared outer-inner chord at the offset immediately below its maximum.

We first distinguish M and J. By 2089, B²−M=λ²(1+r). Hence
```
M−J = λ[q(1+r+2c)−λ(1+r)].
```
For completeness, c>0.9 by the π/7 bound in 2089. With C=4c³−3c the positive solution r as a function of c obeys
```
dr/dc = (12c²−3−r)/(r+c) > 0
```
on 0.9≤c<1. At c=0.9, f(0.59)=2.4101<2.432=L²; thus r>0.59. Also C>0.216 and B²>1+0.59²+2(0.59)(0.216)>1.60, whereas f(0.25)≤1.5625. Thus q>0.25. The positive term in the brackets is greater than 0.25·3.39=0.8475, and λ(1+r)=1−r²<0.6519. In particular B²>M>J.

All other possible lengths below B have squares below J except M itself, as follows.

* The largest candidate using two outer sites is the outer third squared length K=2+2cos 5α. The comparison in 2089 gives B²−K=P(2x−r). Since f(x)−L²=4c(1−c)²(1+c)>0 and f is increasing, we have r<x. Therefore J−K=P(2x−r−q)>0.
* Using one outer and one middle site, the largest remaining candidate is 1+r²+2r cos 5α. It is smaller than K, the difference being (1−r)(1+r+2cos 5α)>0: because 5α≤5π/7<3π/4, the bracket is greater than 1.59−√2.
* The largest middle-inner squared length is at most r²+q²+2crq. The difference from J is exactly (1−r²)(1−q)>0, using 2C=r²+2cr−1. The same-circle inner maximum is smaller by q<r.

The remaining middle-middle chord class has squared maximum r²L². Since L²=2+2C, the difference M−r²L² is r²P. Thus
```
J−r²L² = P(r²−q) + λ²(1+r).
```
Here r²>q: substituting at r² in f and using 2C=r²+2cr−1 gives
```
f(r²)−B²
= r⁴+2cr²−r²−2Cr
= r(1−r)²(1+r) > 0.
```
Monotonicity of f proves that comparison and hence J>r²L².

Thus M and J are the fourth and fifth squared lengths. The h middle sites form a full regular odd polygon, whose largest chord has two neighbors per site and therefore exactly h pairs. For each retained inner site the indicated outer-inner offset gives exactly two pairs, with no other contributors at J; its multiplicity is 2t. Both are at most n=2h+t. □
