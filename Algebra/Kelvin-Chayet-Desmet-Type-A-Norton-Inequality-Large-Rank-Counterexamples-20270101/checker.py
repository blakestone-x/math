from collections import defaultdict
from itertools import combinations, product
from fractions import Fraction as F

def form(ids):
    d={}
    for bits in product(range(2),repeat=4):
        c=1j**sum(bits[:2])*(-1j)**sum(bits[2:])
        i=tuple(2*j+k for j,k in zip(ids,bits))
        s=(-1)**sum(i[k]>i[l] for k in range(4) for l in range(k+1,4))
        v=int(2*c.real)*s
        if v: d[tuple(sorted(i))]=v
    return d

def contract(t,s):
    r=list(t); sgn=1
    for i in s:
        j=r.index(i); sgn*=(-1)**j; r.pop(j)
    return tuple(r),sgn

def mul(A,B):
    S=defaultdict(F); W=defaultdict(F)
    for a,v in A.items():
        for b,w in B.items():
            if not v or not w: continue
            I=sorted(set(a)&set(b))
            for s in combinations(I,3):
                (i,),k=contract(a,s); (j,),l=contract(b,s)
                S[tuple(sorted((i,j)))]+=v*w*k*l
            for s in combinations(I,2):
                aa,k=contract(a,s); bb,l=contract(b,s)
                if set(aa)&set(bb): continue
                sign=(-1)**sum(i>j for i in aa for j in bb)
                W[tuple(sorted(aa+bb))]-=F(v*w*k*l*sign,2)
    return S,W

def ip(A,B):
    return sum(v*B[0].get(k,0)*(1 if k[0]==k[1] else F(1,2))
               for k,v in A[0].items())+4*sum(v*B[1].get(k,0)
               for k,v in A[1].items())

def assemble(r,cyclic):
    X=defaultdict(int); Y=defaultdict(int)
    for j in range(r):
        W=[2+3*j,3+3*j,4+3*j]
        for k in range(3 if cyclic else 1):
            p=[W[(k+i)%3] for i in range(3)]
            for key,val in form([0]+p).items(): X[key]+=val
            for key,val in form([1]+p).items(): Y[key]+=val
    return X,Y
for cyc in (False,True):
    for r in range(1,16):
        X,Y=assemble(r,cyc)
        XX,YY,XY=mul(X,X),mul(Y,Y),mul(X,Y)
        left,right=ip(XX,YY),ip(XY,XY)
        expected=768*r*(20-3*r) if cyc else 256*r*(12-r)
        assert left-right==expected
        print("cyclic",int(cyc),"r",r,"n",2+3*r,"L",left,"R",right,"N",left-right)
print("PASS 30 exact Fraction comparisons")
