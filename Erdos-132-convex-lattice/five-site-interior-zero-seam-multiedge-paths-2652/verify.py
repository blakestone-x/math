from fractions import Fraction as F
from math import isqrt
Q=10**12


def mul(u,v):
    x,y=u; a,b=v
    q=(x*a,x*b,y*a,y*b)
    return min(q),max(q)


def add(u,v):
    return u[0]+v[0],u[1]+v[1]


def sub(u,v):
    return u[0]-v[1],u[1]-v[0]


def scale(u,s):
    return mul(u,(s,s))


def sq(u):
    x,y=u
    return (F(0) if x<=0<=y else min(x*x,y*y),max(x*x,y*y))


def root_interval(u):
    l,r=u
    assert F(0)<=l<=r
    a,b=l*Q*Q,r*Q*Q
    k=isqrt(a.numerator//a.denominator)
    j=isqrt(b.numerator//b.denominator)+1
    return F(k,Q),F(j,Q)


def s(x):
    return 2*x/(1+x*x)


def c(x):
    return (1-x*x)/(1+x*x)


def tangent(x,y,z):
    one = (x+z)/(1-x*z)
    two = 2*y/(1-y*y)
    assert one*two < 1
    return (one+two)/(1-one*two)


def exclusion(box):
    (al,ah),(bl,bh),(cl,ch)=box
    if ah<cl:
        return 1
    a=(s(al),min(F(1,2),s(ah)))
    b=(s(bl),min(F(1,2),s(bh)))
    g=(s(cl),min(F(1,2),s(ch)))
    if any(v[0]>v[1] for v in (a,b,g)):
        return 1
    ca=(c(ah),c(al))
    cb=(c(bh),c(bl))
    cc=(c(ch),c(cl))
    bg=mul(b,g)
    q0=scale(mul(bg,sub(mul(cb,cc),bg)),8)
    if q0[0]>F(1,4):
        return 2
    q0=(max(F(0),q0[0]),min(F(1,4),q0[1]))
    assert q0[0]<=q0[1]
    r0=tangent(al,bl,cl);r1=tangent(ah,bh,ch)
    assert r0<=r1
    si=(min(s(r0),s(r1)),F(1) if r0<=1<=r1 else max(s(r0),s(r1)))
    co=(c(r1),c(r0))
    rad=sub(sub((F(1),F(1)),q0),sq(a))
    if rad[1]<=0:
        return 3
    den=add(ca,root_interval((max(F(0),rad[0]),rad[1])))
    assert den[0]>0
    S=mul(scale(mul(g,si),4),(1/den[1],1/den[0]))
    if S[1]<F(61,200):
        return 4
    rhs=add(sub((F(1),F(1)),scale(q0,2)),mul(q0,S))
    if 4*max(sq(a)[0],sq(b)[0],sq(g)[0])>rhs[1]:
        return 5
    row=scale(add(add(sq(a),sq(g)),scale(mul(mul(a,g),co),2)),4)
    if row[0]>rhs[1]:
        return 6
    return 0


def run():
    U=F(67,250)
    assert (2-U)**2<3 and U<1  # U > 2-sqrt(3) = tan(pi/12)
    stack=[(((F(0),U),)*3,0)]
    hist=[0]*7
    nodes=depth=0
    while stack:
        box,d=stack.pop()
        nodes+=1
        depth=max(depth,d)
        why=exclusion(box)
        if why:
            hist[why]+=1
            continue
        assert d<32,(box,d)
        j=max(range(3),key=lambda k:box[k][1]-box[k][0])
        a,b=box[j]
        m=(a+b)/2
        stack.append((box[:j]+((a,m),)+box[j+1:],d+1))
        stack.append((box[:j]+((m,b),)+box[j+1:],d+1))
    assert nodes==2*sum(hist)-1
    assert (nodes,depth,hist)==(2733,28,[0,182,150,0,490,10,535])
    print(f"Exact closed half-tangent cover: {nodes} nodes, depth {depth}, {sum(hist)} rejected leaves, no open boxes.")
    print("Leaf counts (angle, diameter, radical, S, two-step, same-row):", hist[1:])
    print("Every admissible five-site far flank satisfies S < 61/200.")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('assertions must be enabled')
    run()
