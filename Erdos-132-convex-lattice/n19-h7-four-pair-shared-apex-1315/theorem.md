# Two full marked trapezoids sharing just one apex

**Theorem.** In the [seven-active, four-pair, sixteen-spoke sector of
batch 1311](../n19-h7-strict-shorter-spoke-residuals-1311/theorem.md),
the 63 necessary labels reduce to **35**. This is a partial exclusion,
not a closure of this sector or the nineteen-point case.

The local result uses only seven distances below the second length
and the following incidence pattern. Normalize that second length
to one and write D>1 for the diameter, R<1 for the third length.
Say a pair is low if its length is at most R. Take seven distinct
hull vertices in cyclic order B,P,C,A,F,Q,d or its reverse (lowercase
d names a **site**), and four distinct inner sites X,Y,Z,W. Require
```
 BF=BA=PQ=Cd=D,
 BQ=FP=BC=Ad=BX=PX=QY=FY=BW=dW=AZ=CZ=1,
 XY=WZ=R.
```
Require all remaining pairs among the eleven sites to be low except
for Pd and QC, on which only the universal diameter bound is imposed.
We prove that these data are impossible. In particular, no junction
between the two diameter partners A and F is needed.

## An unordered-width invariant

Write a=BP, b=FQ and p=D²−1. By the
[full trapezoid formulas](../n19-h7-three-pair-seven-rank-chains-1290/theorem.md),
```
 l(z)=sqrt(1−z²/4),   L=l(a−b),   p=ab,   R=l(a)+l(b)−L.
```
Indeed reflection in the perpendicular bisector of BP exchanges
F,Q since they have exchanged radii and lie on the same side of
BP. Consequently Q=F−be where B is the origin and e=P/a, and
expanding the lengths gives ab=p. In the orthonormal basis starting
with e and pointing second toward F, the remaining unit-circle
intersections have coordinates X=(a/2,l(a)) and
Y=((a+b)/2−b/2,L−l(b)). The discarded signs violate FX<=R
and BY<=R, respectively. This gives the stated R.

**Claim.** For fixed D,R the unordered pair {a,b} is unique.
With S=l(a)+l(b), U=l(a)l(b), one has
```
 U²=L²−p/2+p²/16,       S²=1+L²−p/2+2U.
```
Here U<L since 0<p<1, and S<1+L since max(a,b)>|a−b|.
As a function of L at fixed p,
```
 d(S−L)/dL = (L+L/U)/S − 1 > 0.
```
These inequalities hold throughout the intermediate range: for
fixed product p the larger width varies continuously in [sqrt(p),1)
and its difference from the smaller increases continuously. Thus R
determines L, which determines |a−b| and therefore both widths up
to exchange. In particular (Bd,AC) is either (a,b) or (b,a).

## Bisector coordinates

Put g=FA. Take the internal bisector at B of the rays BF, BA as
positive horizontal axis, with F below and A above. The cyclic order
places P on A's side of BF and d on F's side of BA. Define
```
 s=g/(2D), c=sqrt(1−s²), F=D(c,−s), A=D(c,s),
 H=(a+b)/(2D), k=L/D,
 u=Hc+ks, v=kc−Hs, e=(u,v), f=(v,−u).
```
Thus F=((a+b)/2)e+L f. In the checker X,Y,W,Z in vector expressions
denote the offsets X₀,Y₀,W₀,Z₀ below, not actual positions.
```
 tₓ=(2a−b)/(4(L+l(a))),          tᵧ=(2b−a)/(4(L+l(b))),
 X₀=e/2+tₓ f,                   Y₀=e/2+tᵧ f,
 P=ae, Q=F−be, X=F−bX₀, Y=aY₀.
```
These follow by rationalizing the vertical differences in the
preceding basis. Reflect vectors in the horizontal axis by a bar,
and let E=bar(e). For (r,w)=(Bd,AC), use
```
 (W₀,Z₀) = (bar(X₀),bar(Y₀))  when (r,w)=(a,b),
           (bar(Y₀),bar(X₀))  when (r,w)=(b,a);
 d=rE, C=A−wE, W=A−wW₀, Z=rZ₀.
```
Indeed the second trapezoid exchanges the roles of F and A and
uses the same H,k; interchanging the widths exchanges the two
coefficients tₓ,tᵧ.

## Low-length tests

Let h=max(a,b,g). On the closed unit cube in x,y,h use three charts
for (α,β,γ)=(a,b,g)/h:
```
 (1,y,x),     (x,1,y),     (x,y,1).
```
Also put τ=r/h and χ=w/h. These five positive ratios are named
A,B,G,T,C in scalar code. As in the seven-rank chains proof,
```
 K=(1−R²)/p
  =(1+R)(1/2−p/(8(1+l(a))(1+l(b))))/(L+l(a)+l(b)−1).
```
This follows by multiplying 1−R by the conjugate
L+l(a)+l(b)−1. We use R²=1−pK.

The checker stores two blocks n of squared-length data:
```
 BP FQ FX PY FA AQ AX FC FW QW CX XW PZ Yd YZ     distance²/h²
 XY AP AY Fd FZ PW dX YW XZ CY QZ                 (1−distance²)/h²
```
The first block is obtained directly by subtraction of normalized
offsets, with J=(A−F)/h=(0,γ) in actual site notation. In the
second block
```
 n[XY]=αβK,
 n[AP]=2αγv,      n[AY]=2αγ(Y₀)y,
 n[Fd]=2τγv,      n[FZ]=−2τγ(Z₀)y.
```
Here (V)y denotes the vertical coordinate of V. For D₁ in {P,Y}
and D₂ in {W,C}, use
```
 n[D₁ D₂] = αβ+n[A D₁]−2(D₁/h)·((A−D₂)/h)
```
by |A|²=1+p and |D₂|²=1. The reflected identity similarly gives
the other entries. Reject a certified violation of the R ceiling,
including 2γ(Y₀)y>=Kβ and −2γ(Z₀)y>=Kχ from AY and FZ.

Strict orders follow by disjoint absolute intervals, or by differences
within a block (reversed in the second block). A directed walk of
seven comparisons would give eight strictly ordered low lengths.
The bitset check starts with all immediate predecessors and takes
six more predecessor steps.

For close cases the following are extra strict comparison tests.
Always FX<FQ and PY<BP since |tₓ|,|tᵧ|<=1/(2sqrt(3)).
The five `compare` calls after these edges use the following
differences (left squared length minus right squared length)
divided by the listed positive factors:
```
 AP:AY     2αγh²           (Y₀)y−v
 AX:AQ     βh²             β(|X₀|²−1)+2γ((X₀)y−v)
 FA:AX     βh²             −β|X₀|²−2γ(X₀)y
 QW:XW     βh²             2(J−χW₀)·(e−X₀)+β(1−|X₀|²)
 AX:XW     χh²             2(J+βX₀)·W₀−χ|W₀|².
```
Thus AX<XW and XW<QW can also be certified when every summand
after expansion has the required sign. Specifically, (W₀)y<0 and
X₀·W₀<0 suffice for AX<XW in either assignment, while (X₀)y<v,
|X₀|²<1 and W₀·(e−X₀)<0 suffice for XW<QW. Likewise (X₀)y>0 implies
FX<AX, and e·Z₀<0 implies BP<PZ. Since QC<=D, we have QW<XY
whenever
```
 τ(1+K) < 2γ((W₀)y+v)+2β e·(W₀−E)+χ(1−|W₀|²):
```
the right side equals (QC²−QW²)/(χh²), the left side
(D²−R²)/(χh²). This does not presume QC is low.

## Boundary near a=g=1, b=0

For the unswapped assignment with b<a we use one more sufficient
test. Put m=|X₀|², L₄=4−(a−b)². Since l(a)<=L,
tₓ>=(a−b)/(4L), hence m>=1/L₄. The components of X₀ along
(c,−s),(s,c) are
```
 mₓ=(a+bm)/(2D),   mᵧ=k/2−Htₓ.
```
The first follows by |F−bX₀|=1. Therefore
```
 4D² (X₀)y (c mᵧ+s mₓ)
   =(4D²−g²)m−(a+bm)²
   >= (4+4ab−g²−L₄(a+bm)²)/L₄.
```
The numerator on the last line is at least b times
```
 T₀=Ka(4−a²)+2gv+4a−2a³−L₄(2am+b m²).
```
Indeed expand 4−g²−L₄a² as
(1−a²)(3−a²)+(1−g²)−2a³b+a²b², and use
1−a²>=Kab and 1−g²>=Kab+b²+2gbv from AQ<=R.
Now mᵧ>0 (k>sqrt(3/8), H<1 and |tₓ|<=1/(2sqrt(3))).
If T₀>L₄D²(c mᵧ+s mₓ), we get (X₀)y>b/4. Hence FA<AX;
also AX<XW when 2X₀·W₀−|W₀|²<g/2 by the last factored
comparison and W₀=bar(X₀), χ=β.

## Replay

Actual ratios are positive even when a box touches zero.
Each unresolved box is bisected in all three coordinates,
including shared faces. A box is closed only by the common
bounds or by rejecting **both** assignments. The interval
engine uses integer endpoints scaled by 2^34, signed 128-bit
products, positive denominators, and a square-root seed
corrected by exact integer comparisons before outward rounding.
Depth ten suffices: the three charts have 3,382, 484 and 820
leaves respectively and no unresolved box.

The incidence checker pins the 63 original sixteen-spoke lines,
not the subsequent fifteen-spoke output. It checks the prescribed
diameter and second-length data in both cyclic orientations.
All four inner sites have R-neighbors, hence are not smooth and
absence from a contact list really excludes that unit distance.
This rejects 28 of the 50 full labels. The 35 left consist of
22 full, ten one-mark and three with neither; they are necessary
patterns only.

Run with Python 3.10+, GCC C++20 and assertions enabled:
```sh
python3 ../n19-h7-five-pair-all-strict-fifteen-1310/verify.py --residual > rows.txt
python3 ../n19-h7-strict-shorter-spoke-residuals-1311/verify.py rows.txt --residual > all.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
(./ranks && python3 verify.py all.txt) | diff -u receipt.txt -
```
Use `--ledger` for selected (B,P,C,A,F,Q,d,X,Y,Z,W) witnesses
or `--residual` to print the 35 remaining labels.
