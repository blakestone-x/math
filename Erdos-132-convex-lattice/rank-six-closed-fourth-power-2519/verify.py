"""Exact diagnostics for the six-block and final polygon counts."""
from fractions import Fraction as Q

def rem_monomial(k,p):
    a=[0]*max(k+1,len(p))
    a[k]=1
    d=len(p)-1
    for i in range(len(a)-1,d-1,-1):
        for j in range(d):
            a[i-d+j]-=a[i]*p[j]
    return tuple(a[:d])

def rank(rows):
    basis={}
    for initial in rows:
        a=list(map(Q,initial))
        for i in sorted(basis):
            if a[i]:
                m=a[i]
                a=[u-m*v for u,v in zip(a,basis[i])]
        j=next((i for i,x in enumerate(a) if x),None)
        if j is not None:
            basis[j]=[x/a[j] for x in a]
    return len(basis)

for e in range(3):
    r=[2*k-2*(max(e-1,0) if k<5 else e) for k in (3,4,5)]
    assert min(r)>=4
    print("codimension",e,"ranks for three through five active blocks",r)
for n,p in [(18,(1,0,0,-1,0,0,1)),(19,(1,)*19)]:
    chords=[]
    for j in range(1,10):
        a=rem_monomial(j,p);b=rem_monomial(n-j,p)
        chords.append(tuple((2 if i==0 else 0)-u-v for i,(u,v) in enumerate(zip(a,b))))
    s=rank(chords)
    assert s=={18:3,19:9}[n]
    print("polygon order and squared-label rank",n,s)
