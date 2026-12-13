# A reflected before-radial comparison in a diameter window

This local lemma does not assume any global multiplicity statement.
In the plane put

    Q=(0,0),     U=(D,0),   P=D(1−cos α,sin α),   V=D(cos β,sin β)
    x=PQ,        y=UV,      ω=acos(D/2),          0<α,β<ω.

Thus PU=UQ=QV=D. Assume

    1<D≤1.054,      p=D²−1,     0<δ≤p,     d=√(1−δ),
    PV=d,          .28≤x≤d,    y≤d.

Let C=(cos θ,sin θ) with β/2≤θ<β, PC=d and ρ=VC<1.
For **every** Y with

    VY=1,    QY≤1,    UY≤d,    PY≤d,

on the U side of the line VQ (the closed half-plane suffices),

    CY² < d² − (D−1)/5.                                 (1)

In particular no assumption is needed that the point used for
the extremal comparison is an actual site.

## 1. The whole comparison interval

P is on the opposite side of VQ from U since the argument of
QP is π/2−α/2>β. The rays VC and VY are on the U side.
All three rays VP,VC,VY are acute to VQ by their Q-distances
< D. Since ρ>0 and PV=PC=d,

    cos ∠PVY ≥ 1/(2d) > ρ/(2d) = cos ∠PVC.

Both angles are sums of the respective acute tilts about VQ,
so t=∠QVY is strictly less than t_C=∠QVC. Also t≤ω since
QY≤1. The ray VU is tilted π/2−β/2>ω toward that same side.
Consequently

    UY²=1+y²−2y sin(t+β/2) ≤ d²,
    t ≥ φ = asin((δ+y²)/(2y))−β/2 > 0,

where the last sign uses y/(2D)=sin(β/2). If no Y exists,
there is nothing to prove. Otherwise φ is defined on the
increasing branch and φ≤t<t_C. Distance to C on the unit
circle centered at V decreases from tilt φ to t_C. It is
therefore enough to use the point at tilt φ, whether feasible
for the other constraints or not.

Reflect about the angle bisector of UQV. This exchanges U,V
and maps C and the comparison point to

    C′=(cos a,sin a),     W=(D−cos φ,sin φ),     a=β−θ.

Write σ=D−1, k=δ/p and T=sin(a/2)/σ. Expanding gives

    (d²−C′W²)/σ
      = 2 cos φ−σ + 4T cos(a/2) sin φ
        − 4(D−cos φ)σT² − k(D+1).                      (2)

## 2. Exact certificate, including the small-σ end

The accompanying [integer verifier](verify.py) proves that (2)
exceeds 1/5. Here are its substitutions, with lowercase letters
inside the code listed on the left. Put cs(z)=√(1−z²).

    a = x/(2D)               = sin(α/2)
    b = (p+δ+x²)/(2Dx)       = sin(β+α/2)
    c = (δ+x²)/(2x)          = sin(θ+α/2)
    g = √((1+cs(a)cs(b)−ab)/2) = cos((α+β)/2)
    r = (1+k)/(2xg)          = y/p
    m = √((1+cs(b)cs(c)−bc)/2) = cos((β+θ+α)/2)
    t = (1+D−x²−δ)/(4Dxm)    = T
    f = (k/r+y)/2            = sin(φ+β/2)
    u = y/(2D)               = sin(β/2).

Thus the code variable a is not the angle a in (2), nor is t
the actual tilt. The first three lines follow from PQ=x and
PV=PC=d. The arguments of the three sines are acute since
α,β<π/3 and θ<β. The half-angle signs in g,m are positive.
The value r follows by expanding
D²−PV²=2xy cos((α+β)/2); t follows from b−c=2m sin((β−θ)/2).
The code uses y=rp, sf=f cs(u)−cs(f)u and cf=cs(f)cs(u)+fu.
Finally cs(σt)=cos((β−θ)/2). All divisions by the potentially
vanishing σ,p,y in (2) and the geometric definitions have now
been removed. At σ=0, x≥.28, k∈[0,1], the limiting values
satisfy a=b=c=x/2, g=m=√(1−x²/4)>0, r>0, y=u=0 and
f=kxg/(1+k)≤1/2. This is a continuous extension of the
normalized formula, not an assertion of a diameter window
at D=1. The strict test is on this extended expression.

The verifier starts at the closed box
[0,.054] × [0,1] × [.28,1] in (σ,k,x). Every endpoint is an
integer divided by B=10¹². Addition and negation are exact,
products take the extreme corner products and round outward,
positive reciprocals reverse and round outward, and square
roots use integer floors on B times the scaled endpoints,
adding one to the upper floor. A failed domain or positivity
test in division or square root requests subdivision, never
a deletion. An excluded box must have a certified lower bound
strictly above one on x²+δ or on y²+δ using the displayed
expression for y, contradicting the hypotheses. All other
leaves have a lower bound strictly above 1/5 on (2).
A split uses the integer midpoint of the largest scaled
width (weights 20,1,2), retaining the shared endpoint.
Neither the depth guard nor the unsplittable-box guard can
declare success. In particular no equality face or limiting
ratio is silently removed.

Run `python3 verify.py` in this directory, without optimization.
The [transcript](replay.txt) has 485 strict and 34 infeasible
leaves, maximum depth 20. Together with §1 this proves (1).
