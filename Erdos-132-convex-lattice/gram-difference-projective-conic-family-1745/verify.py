"""Finite checks of the projective Gram chart. Standard-library Python 3."""
from fractions import Fraction as F
from itertools import product
from math import comb


def det(G):
    a,b,c = G
    return a*c-b*b


def coeffs(H):
    # Coefficients of 4 det(H) F_H, in x²,xy,y²,x,y,1 order.
    a,b,c = H
    return (c,-2*b,a,2*c*(b-a),2*a*(b-c),a*c*(a+c-2*b))


def chart(G,H):
    # Multiply by det(G) too, constant in H.
    return tuple(det(G)*x-det(H)*y for x,y in zip(coeffs(H),coeffs(G)))


def move(H,j,t):
    return tuple(x+t*(j==i) for i,x in enumerate(H))


def det3(cols):
    (a,b,c),(d,e,f),(g,h,i) = cols
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)


def check(G):
    H = tuple(2*x for x in G)
    p = chart(G,H)
    assert p[0] and p[3]==p[4]==0
    assert F(p[5],p[0]) == -2*F(coeffs(G)[5],coeffs(G)[0])
    cols = []
    for j in range(3):
        def q(t):
            return chart(G,move(H,j,t))
        # Exact derivative at zero for degree at most three.
        d = tuple(F(8*(v-u)-(w-z),12)
                  for z,u,v,w in zip(q(-2),q(-1),q(1),q(2)))
        cols.append(tuple((d[i]*p[0]-p[i]*d[0])/p[0]**2 for i in (1,2,5)))
    assert det3(cols)
    # Euler differentiation along H=cG, at c=2.
    ray = [sum(G[j]*cols[j][k] for j in range(3)) for k in range(3)]
    assert ray == [0,0,-F(coeffs(G)[5],coeffs(G)[0])]


if __name__ == "__main__":
    assert __debug__
    num=0
    for G in product(range(1,10),range(-9,10),range(1,10)):
        if det(G)>0:
            check(G)
            num+=1
    print("positive Gram matrices, projective rank 3:",num)
    for k in (1,2,3,10,100):
        print("Hilbert bounds",k,comb(k+3,3),comb(3*k+3,3))
