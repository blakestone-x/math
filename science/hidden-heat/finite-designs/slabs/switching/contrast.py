"""Exact rational witnesses for the contrast term in the uniform order law."""
from fractions import Fraction as F
from collections import Counter
if not __debug__:raise RuntimeError("Use Python with assertions enabled.")

def design(t):
    assert 0<t<=F(1,8)
    w=[t*t,2*t**4,t**4]
    totals=[t+t*t,F(2),F(2)]
    delta=(t+4*t*t)*(t-t*t)
    squares=[delta,-(1/t**2-1)*delta,(1/t**2-2)*delta]
    assert sum(squares)==sum(x*y for x,y in zip(w,squares))==0
    length=t*t
    half=[[],[]]
    for width,total,target in zip(w,totals,squares):
        middle=length+(total+width)/2
        for side,sign in enumerate([1,-1]):
            g=total/2+sign*target/(4*middle)
            assert 0<g<total
            half[side].extend([g,width,total-g,t**4])
        length+=total+width+t**4
    return [[x/(2*length) for x in side[::-1]+[2*t*t]+side] for side in half]

def read(widths,K,r):
    assert len(widths)==25 and sum(widths)==1
    m=[F(0)]*4
    q=[F(0)]*4
    M=F(0)
    x=F(0)
    for i,w in enumerate(widths):
        k=1 if i%2==0 else K
        y=x+w
        for j in range(4):
            m[j]+=(y**(j+1)-x**(j+1))/((j+1)*k)
            if y<1:q[j]+=y**j
        M+=(max(0,F(1,2)-x)**2-max(0,F(1,2)-y)**2)/(2*k)
        if y<1:M+=r*max(0,F(1,2)-y)
        x=y
    assert m[0]==2*m[1] and q[0]==2*q[1]==24
    return (m,q),M

for n in [8,16,32,64,128,256,512,1024]:
    t=F(1,n)
    X,Y=design(t)
    pieces=lambda seq:Counter((i%2,x) for i,x in enumerate(seq))
    assert pieces(X)==pieces(Y) and X[0]==Y[0]==X[-1]==Y[-1]
    for K,r in [(n**4,F(0)),(2*n**4,F(1,2*n**4))]:
        assert F(1,K)+r==t**4
        data,U=read(X,K,r)
        other,V=read(Y,K,r)
        assert data==other and U/V>=F(n,646 if r else 46)
        print("K =",K,"r =",r,"ratio bracket in thousandths",int(1000*U/V),int(1000*U/V)+1)
print("Identical pieces and moment identities verified.")
