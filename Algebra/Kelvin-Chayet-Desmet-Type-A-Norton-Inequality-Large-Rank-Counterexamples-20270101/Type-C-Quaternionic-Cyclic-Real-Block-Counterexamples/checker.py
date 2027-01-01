from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations

def cyclic(d,r):
    X=defaultdict(int); Y=defaultdict(int)
    for l in range(r):
        W=[2+3*l,3+3*l,4+3*l]
        for j in range(3):
            a,b,c=[W[(j+i)%3] for i in range(3)]
            for s in range(d):
                for t in range(d):
                    for A,h in [(X,0),(Y,1)]:
                        I=[d*h+s,d*a+s,d*b+t,d*c+t]
                        sg=(-1)**sum(i>j for k,i in enumerate(I) for j in I[k+1:])
                        A[tuple(sorted(I))]+=sg
    return X,Y

def con(t,s):
    t=list(t); sg=1
    for i in s:
        j=t.index(i); sg*=(-1)**j; t.pop(j)
    return tuple(t),sg

def mul(A,B):
    S=defaultdict(F); W=defaultdict(F)
    for a,v in A.items():
        for b,w in B.items():
            I=sorted(set(a)&set(b))
            for s in combinations(I,3):
                (i,),k=con(a,s); (j,),l=con(b,s)
                S[tuple(sorted((i,j)))]+=v*w*k*l
            for s in combinations(I,2):
                aa,k=con(a,s); bb,l=con(b,s)
                if set(aa)&set(bb): continue
                sg=(-1)**sum(i>j for i in aa for j in bb)
                W[tuple(sorted(aa+bb))]-=F(v*w*k*l*sg,2)
    return S,W

def ip(A,B):
    return sum(v*B[0].get(k,0)*(1 if k[0]==k[1] else F(1,2))
               for k,v in A[0].items())+4*sum(v*B[1].get(k,0) for k,v in A[1].items())

for d in [1,2,3,4,5]:
    for r in [1,2,3,7,8,9,10]:
        X,Y=cyclic(d,r)
        XX,YY,XY=mul(X,X),mul(Y,Y),mul(X,Y)
        left=ip(XX,YY)
        sym=ip((XY[0],{}),(XY[0],{}))
        ext=ip(({},XY[1]),({},XY[1]))
        assert left == d*(d+2)**2*(6*d+21)*r
        assert sym == F(9*d*(d+2)**2,2)*r*r
        assert ext == 3*d*(d-1)*(d+2)**2*r
        expected=F(3*d*(d+2)**2,2)*r*(2*(d+8)-3*r)
        assert left-sym-ext == expected
        print(d,r,left,sym,ext,left-sym-ext)
print("PASS 35 cases, 140 exact Fraction comparisons")

