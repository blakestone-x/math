"""Rational polynomial arithmetic for the strict eight-anchor AP case."""
from itertools import product
from collections import Counter
from fractions import Fraction as Q

def trim(p):
    p=list(p)
    while p and not p[-1]:p.pop()
    return tuple(p)
def const(a):return (Q(a),) if a else ()
def add(a,b):
    return trim((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def scale(a,s):return trim(x*s for x in a)
def sub(a,b):return add(a,scale(b,-1))
def mul(a,b):
    if not a or not b:return ()
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return trim(out)
def div(a,b):
    assert b
    q=[Q(0)]*max(0,len(a)-len(b)+1)
    while len(a)>=len(b):
        k=len(a)-len(b);q[k]=a[-1]/b[-1]
        a=sub(a,(Q(0),)*k+scale(b,q[k]))
    return trim(q),a
def exact(a,b):
    q,r=div(a,b)
    assert not r
    return q
def rem(a,b):return div(a,b)[1]
def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return scale(a,1/a[-1]) if a else ()
def val(a,x):
    y=Q(0)
    for c in reversed(a):y=y*x+c
    return y
def derivative(a):return trim(Q(i)*a[i] for i in range(1,len(a)))
def variation(seq,x):
    vals=[val(p,x) for p in seq];vals=[a for a in vals if a]
    return sum((a<0)!=(b<0) for a,b in zip(vals,vals[1:]))
def roots(a,x,y):
    assert val(a,x) and val(a,y)
    if len(a)<=1:return 0
    a=exact(a,gcd(a,derivative(a)))
    seq=[a,derivative(a)]
    while seq[-1]:
        t=scale(rem(seq[-2],seq[-1]),-1)
        if not t:break
        seq.append(scale(t,1/abs(t[-1]))) # positive scale, same signs
    return variation(seq,x)-variation(seq,y)
one=const(1);u=(Q(0),Q(1));om=sub(one,u);op=add(one,u)
T=[one,u];S=[(),one]
for j in range(2,10):
    T.append(sub(scale(mul(u,T[-1]),2),T[-2]))
    S.append(sub(scale(mul(u,S[-1]),2),S[-2]))
D=[one,*[scale(sub(one,t),2) for t in T[1:]]]
R=[None]+[exact(sub(one,T[k]),om) for k in range(1,10)]
shapes=[(0,1,2,3,4,5,7),(0,1,2,3,4,6,7),(0,1,2,3,5,6,7),(0,2,3,4,5,6,8)]
for shape in shapes:
    midpoint=next(k for k in shape if (k-1 in shape and k+1 in shape))
    others=[k-midpoint for k in shape if abs(k-midpoint)>1]
    spacings={k-j for k in shape for j in shape if k>j}
    palette=[D[j] for j in sorted({0}|spacings)];assert len(palette)==8
    BND=sub(D[max(spacings)],one)
    stats=Counter();survivors=[];idd=[]
    for ia,ib,ic in product(range(8),repeat=3):
        a,b,c=(palette[i] for i in (ia,ib,ic))
        A=sub(add(a,c),scale(b,2));B=sub(a,c)
        diff=sub(A,scale(om,4))
        H=sub(add(mul(mul(diff,diff),op),mul(mul(B,B),om)),scale(mul(mul(mul(b,om),om),op),16))
        while H and not val(H,1):H=exact(H,om)
        if not H:
            dist2=sub(add(b,scale(exact(A,om),Q(1,2))),one)
            if dist2 not in ((),one):idd.append((ia,ib,ic,dist2))
            else:stats['unit identities']+=1
            continue
        J=H
        for k in others:
            V=one
            distance=add(b,sub(scale(mul(A,R[abs(k)]),Q(1,2)),scale(mul(B,S[abs(k)]),Q(1 if k>0 else -1,2))))
            for delta in palette:V=rem(mul(V,sub(distance,delta)),J)
            J=gcd(J,V)
            if len(J)==1:break
        if len(J)==1:
            stats['constant gcd']+=1
            continue
        while True:
            g=gcd(J,BND)
            if len(g)==1:break
            J=exact(J,g)
        if roots(J,Q(247,250),Q(1)):survivors.append(((ia,ib,ic),J))
        else:stats['no remaining interval root']+=1
    assert not idd and len(survivors)==int(shape!=shapes[-1])
    for triple,J in survivors:assert not rem(scale(sub(T[8],const(Q(1,2))),1),J),triple
    print('PASS',shape,stats,'surviving grid order48 only',len(survivors),flush=True)
