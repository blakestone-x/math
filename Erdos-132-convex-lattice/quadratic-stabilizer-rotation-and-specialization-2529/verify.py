"""Exact auxiliary calculations for the quadratic-stabilizer classification."""
from fractions import Fraction as F
from itertools import combinations, product


# Four cubic leading rows of (3), including y times the first equation
# minus x times the second, in order x^3,x^2y,xy^2,y^3.
# The affine coefficients of A,C are supplied as Ax,Ay,Cx,Cy.
def leading(c,f,Ax,Ay,Cx,Cy):
    return [[1,0,0,0],[0,1,0,0],[0,0,1,0],
            [Cx,Cy-Ax,-Ay-c*f,c*c]]


cnt=0
for c,f,Ax,Ay,Cx,Cy in product(range(-2,3),repeat=6):
    if not c:
        continue
    M=leading(c,f,Ax,Ay,Cx,Cy)
    # Check the leading cancellation in y*(first) - x*(second).
    for x,y in [(1,0),(0,1),(1,2),(-3,5)]:
        lhs=y*(x**3+c*c*y*y-x*(Ax*x+Ay*y))
        lhs-=x*(x*x*y+c*f*y*y-x*(Cx*x+Cy*y))
        assert lhs==sum(r*s for r,s in zip(M[-1],[x**3,x*x*y,x*y*y,y**3]))
    assert M[-1][-1]>0
    cnt+=1
print("Full leading cubic reductions:",cnt)


# Sym^2 F on the basis x^2,xy,y^2 with F(x)=ax+by,F(y)=cx+dy.
count=0
for a,b,c,d in product(range(-4,5),repeat=4):
    if a*d==b*c:
        continue
    for B in range(1,7):
        Q=[[a*a+B,a*c,c*c],[2*a*b,a*d+b*c+B,2*c*d],[b*b,b*d,d*d+B]]
        low=all(Q[i][u]*Q[j][v]==Q[i][v]*Q[j][u]
                for i,j in combinations(range(3),2) for u,v in combinations(range(3),2))
        assert low==(a+d==0 and a*d-b*c==B)
        if low:
            assert a*a+b*c==d*d+b*c==-B and b*(a+d)==c*(a+d)==0
            assert any(x for row in Q for x in row)
            count+=1
print("Symmetric-square rank-one examples:",count)

# Rational angles, B=4, rho=9. Each label polynomial is evaluated exactly
# at multiple angles, and its values reconstruct the coefficient partition.
def coefficients(p):
    a,e,c,d=p
    return a*a+4*e*e+9*(c*c+4*d*d),2*(a*c-4*e*d),2*(a*d+e*c)


def params(t):
    return F(3*(1-t*t),1+t*t),F(12*t,1+t*t)


values={}
probes=[params(t) for t in range(-5,6)]
for p in product(range(-2,3),repeat=4):
    k=coefficients(p)
    vals=[]
    for x,y in probes:
        assert x*x+y*y/4==9
        a,e,c,d=p
        dist=(a+c*x+d*y)**2+(2*e+c*y/2-2*d*x)**2
        assert dist==k[0]+k[1]*x+k[2]*y
        vals.append(dist)
    assert values.setdefault(k,vals)==vals
assert len(set(tuple(v) for v in values.values()))==len(values)
print("Exact rotation differences:",5**4,"coefficients:",len(values),"parameters:",len(probes))
