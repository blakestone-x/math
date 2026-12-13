"""Rational margins plus finite cyclic array and corner checks."""
from fractions import Fraction as F
from itertools import product
r=lambda z: F(str(z))

def endpoints():
    P,D,c=r(.172),r(1.084),r(1.732)
    # sec(pi/8)^2 = 4-2 sqrt(2)
    assert r(1.414)**2<2 and 3-2*r(1.414)==P
    assert 1+P < D**2 and c*c<3
    assert 2*D-c==r(.436)
    assert (1+D)/c<r(1.204)
    assert (c-P/r(.436))/r(.436)>3
    assert r(1.204)*(c-r(1.204))>3*P
    print("rational circumradius and chord margins: pass")

def array(f):
    n=2*f
    A=lambda i:i%n
    J=lambda i:n+i%n
    edge=lambda i,j: tuple(sorted([i,j]))
    arrays=[tuple(edge(row,col) for row in (A(i+f),J(i))
                 for col in (A(i+2),J(i+f+1))) for i in range(n)]
    aa={edge(A(k+f),A(k+s)) for k in range(n) for s in (-2,2)}
    aj={edge(J(k),A(k+s)) for k in range(n) for s in (-1,2)}
    jj={edge(J(k),J(k+f+s)) for k in range(n) for s in (-1,1)}
    all_edges={x for ar in arrays for x in ar}
    assert all_edges==aa|aj|jj and len(all_edges)==4*n
    return arrays

def finite():
    axes=0
    for f in range(3,121):
        axes+=len(array(f))
    print("index arrays, 3<=f<=120:",axes)
    labels=0
    for f in range(3,10):
        n=2*f
        arrays=array(f)
        for L in product(range(3),repeat=f):
            chosen={n+i+(v-1)*f for i,v in enumerate(L) if v}
            tops=set()
            for ar in arrays:
                feasible=[pair for pair in ar if all(v<n or v in chosen for v in pair)]
                last=feasible[-1]
                for y in feasible:
                    assert all(v<n or v in last for v in y)
                tops.add(last)
            assert len(tops)==n
            labels+=1
    print("no-opposite selections, 3<=f<=9:",labels)

if __name__=="__main__":
    assert __debug__
    endpoints()
    finite()
