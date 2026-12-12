# Congruent nonsquare midpoint rectangles with a shared reflection direction cannot be extended

**Theorem.** Let a planar set determine at most eight distances and have exactly four disjoint diameter edges. Suppose its four diameter edges have two distinct midpoint centers, with two edges at each center. Suppose the two rectangles formed by the endpoint pairs are nonsquare and congruent, and their centered shapes have a reflection axis in a common direction. Then the set consists of the eight diameter endpoints. In particular the configuration cannot occur in the 17-point residual. The centers may be displaced in any direction; in particular the line through them need not be a reflection axis.

For the eight endpoints themselves there are exactly two similarity types satisfying the hypotheses and the eight-distance bound. The last finite extension check is exact in `verify.py` (Python 3 and SymPy). Neither a diameter-spectrum census nor a classification of other midpoint partitions is used.

## 1. The difference grid and the old labels

Equal diameters and equal aspect ratios are equivalent to congruence here. A nonsquare rectangle has two perpendicular reflection directions, so sharing either direction means sharing the unordered pair. If the longer sides point in the same direction, the two centered rectangles coincide. Any repeated diameter direction \(u\) across distinct centers \(0,m\) would give cross differences \(m\pm2u\) with mean squared length \(|m|^2+4|u|^2\) strictly exceeding the squared diameter \(4|u|^2\). Thus the longer sides must point in different directions and the centered rectangles differ by a quarter-turn.

Use aligned coordinates for centered corner sets \((\pm c,\pm d)\) and \((\pm d,\pm c)\), where \(c>d>0\). The sixteen centered cross differences are precisely \(\{\pm(c+d),\pm(c-d)\}^2\). Divide lengths by \(c+d\), put \(r=(c-d)/(c+d)\in(0,1)\), and let the center displacement be \((x,y)\). Both rectangles are invariant under coordinate sign changes, and interchanging the coordinate axes exchanges the two centered shapes. By also swapping the center labels and recentering, we may assume \(x\ge y\ge0\) and \(x>0\). In these scaled units, the two old squared side lengths are
\[
\lambda_-=(1-r)^2,\qquad \lambda_+=(1+r)^2,
\]
and the squared diameter is \(2(1+r^2)\). The cross squares form the real sumset \(X(x)+X(y)\), where
\[
 X(t)=\{(1+t)^2,(1-t)^2,(r+t)^2,(r-t)^2\}.
\]
Strictness for the largest cross square gives
\[
 (1+x)^2+(1+y)^2<2(1+r^2),\qquad
 x+y<r^2,qquad 0\le y\le x<r.
\]
The smallest cross square is therefore \((r-x)^2+(r-y)^2\). In particular if \(r\ge1/2\) then
\[
 (r-x)^2+(r-y)^2\;>\;2(r-r^2/2)^2\;\ge\;9/32\;>\;(1-r)^2.
\tag{1}
\]
Thus the smaller old side label is absent from the cross squares in this range.

## 2. Both displacement coordinates positive

Put \(s=(1-r)/2\). The list \(X(0)\) has size two, \(X(s)\) size three, and every other \(X(t)\) for \(0<t<r\) size four. A four-element \(X(t)\) in this range is never an arithmetic progression. For \(t<s\) its two outside consecutive gaps are \(4rt\) and \(4t\). For \(t>s\) these gaps are \((1-r)(1+r-2t)\) and \((1-r)(1+r+2t)\), again unequal.

For finite subsets \(A,B\subset\mathbb R\), the increasing sums along a maximal monotone path in the index grid give \(|A+B|\ge|A|+|B|-1\). If both sets have at least two members and equality holds, compare two paths differing only in the order of their two moves across an arbitrary adjacent grid square: the intermediate sums must coincide, so every adjacent gap in either set equals every adjacent gap in the other. In particular both sets must be arithmetic progressions.

Consequently if \(y>0\) and neither coordinate equals \(s\), the cross palette has at least eight labels, impossible after adding the diameter. If exactly one coordinate is \(s\), the other list has size four and is not an arithmetic progression. The cross palette has at least seven labels; moreover \(s<r^2\) forces \(r>1/2\), so (1) and the diameter again give at least nine total labels.

It remains in this part that \(x=y=s\). Write the three increasing entries of \(X(s)\) as
\[
 A_0=(3r-1)^2/4,\qquad A_1=(1+r)^2/4,\qquad A_2=(3-r)^2/4.
\]
Their gaps are \(4rs\) and \(4s\), so the sumset contains all six distinct unordered pair sums with repetition. The older smaller label is still missing by (1). The larger old label \(\lambda_+=4A_1\) exceeds \(A_1+A_2\), since \(r>1/2\) implies \(A_2<3A_1\). Its only possible occurrence in the cross palette is therefore \(2A_2\). Equality forces \(r^2+10r-7=0\), the diagonal type.

## 3. Axial displacement

Let \(y=0\) and put \(h=1-r^2>0\). Then the cross palette is the union of \(X(x)+r^2\) and \(X(x)+1\). Its overlap is the number of unordered pairs in \(X(x)\) with positive gap \(h\).

If \(x\ne s\), direct subtraction of the six possible pairs shows that a gap \(h\) requires one of
\[
 x=h/(4r),\qquad x=h/4,qquad x=1-r .
\]
No two can hold in the physical range: the only common value with \(0<r<1\) would have \(r=1/3,x=2/3\), violating \(x<r^2\). Thus at least seven cross labels occur. In either the first or third alternative, \(x<r^2\) forces \(r>1/2\), so (1) excludes the smaller old label. In the second alternative \(x=h/4\), the strict diameter cap gives \(r^4-42r^2+9<0\), equivalently \(r>2\sqrt3-3\) in \((0,1)\). Here the smallest cross square exceeds the old small side, since
\[
16\big[(r-x)^2+r^2-(1-r)^2\big]
 =(r^2+6r-3)(r^2+2r+5)>0 .
\]
So \(x\ne s\) is impossible under the total palette bound.

For \(x=s\), the three pair gaps of \(X(s)\) are \(4rs,4s,2h\), none equal to \(h\) for \(0<r<1\). Hence all six cross entries are distinct. Again \(r>1/2\) and \(\lambda_-\) is absent. In the notation above, \(\lambda_+>A_2+r^2\) and \(\lambda_+>A_1+1\) for \(r>1/2\), so it can coincide with a cross value only at \(A_2+1\). Solving this equality gives \(3r^2+14r-9=0\), the axial type.

## 4. Exact non-extension of both types

Each quadratic has one root in \((0,1)\). In the two root fields the source reconstructs the eight endpoints as
\[
 (\pm(1+r)/2,\pm(1-r)/2),\qquad
 (x\pm(1-r)/2,y\pm(1+r)/2),
\]
where \((x,y)=(s,0)\) or \((s,s)\). It checks the eight distinct squared distances and the four disjoint diameter edges exactly, so the endpoint types are attained. All seven nondiameter squares are already known from those endpoints. Any ninth point would have each distance to the eight endpoints among those seven values, because it is isolated in the diameter graph.

Assign the seven allowed squared radii at three fixed noncollinear vertices of the first rectangle. Subtract the first circle equation from the other two to reconstruct the unique possible point and check the first equation back. All possible ninth points arise this way. Out of 343 assignments in each field, 14 axial and 12 diagonal assignments pass the three chosen anchors, and none passes all eight. Exact root-interval signs are used only for the strict physical order; equality and trilateration are field arithmetic. This completes the theorem.
