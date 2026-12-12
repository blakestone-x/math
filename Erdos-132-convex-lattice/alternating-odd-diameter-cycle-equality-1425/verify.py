"""Numerical illustration only; the manuscript gives the exact proof."""
from itertools import combinations
from math import cos, dist, pi, sin

for k in range(5, 66, 2):
    x = pi/(2*k)
    rho = (cos(2*x)+2*cos(x)-1)/2
    points = [(r*cos((2*i+j)*pi/k), r*sin((2*i+j)*pi/k))
              for j,r in enumerate((1,rho)) for i in range(k)]
    for px,py in points:
        dot = sorted((px*qx+py*qy for qx,qy in points), reverse=True)
        assert dot[0] > dot[1] + 1e-10
    pairs = [(dist(points[i], points[j]), i, j)
             for i,j in combinations(range(2*k),2)]
    D,d = 2*cos(x),1+rho
    tol = 1e-10
    top = {(i,j) for z,i,j in pairs if abs(z-D)<tol}
    second = {(i,j) for z,i,j in pairs if abs(z-d)<tol}
    r = (k-1)//2
    assert top == {tuple(sorted((i,(i+r)%k))) for i in range(k)}
    assert second == {(i,k+(i+r)%k) for i in range(k)}
    assert all(z<d-tol for z,i,j in pairs if (i,j) not in top|second)
print("PASS: all 31 odd sizes from 5 through 65; both distance counts, pair types, and strict hull exposure.")
