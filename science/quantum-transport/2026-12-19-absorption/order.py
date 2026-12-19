"""Power-only determinant degree tests, using exact rational arithmetic."""
from fractions import Fraction as F
from pathlib import Path
import json
from math import prod
if not __debug__:raise RuntimeError("Run with assertions enabled")

DATA=json.loads(Path(__file__).with_name("data.json").read_text(),parse_int=F,parse_float=F)

# Compact witness: x coordinates in thousandths, ascending integer polynomial, tolerance.
SHORT=[
 ([444,829,911,1169,1266,1594,2117,2396,2715,3654,4693,5106,5956,7468,13371],
  [785584,-1000000,-137714,21420],".001"),
 ([1252,1575,1756,1916,2782,4033,4395,4894,6129,13278],
  [835052,-1000000,110001],".003"),
 ([409,816,929,1168,1263,1592,2118,2397,2714,3657,4713,5153,5356,7405,13759],
  [628374,-169374,-1000000,94155],".001")]
# Wide witness: x coordinates in hundredths, first sign, anchor in hundredths, tolerance.
LONG=[
 ([-800,-452,-164,-41,19,49,68,82,101,112,121,151,211,238,275,380,496,530,601,748,953,1259],-1,275,".0017"),
 ([-800,-246,-35,45,91,140,169,193,280,404,454,544,829,1600],1,404,".007"),
 ([-800,-450,-162,-39,20,50,68,84,102,112,121,150,210,237,274,379,495,529,600,748,952,1311],-1,274,".0018")]

def product(z,w):
    return z[0]*w[0]-z[1]*w[1],z[1]*w[0]+z[0]*w[1]
def target(x,row):
    # s |u-w|^2/4, for the noiseless nominal mixers
    g=row["gain"]
    u,w=(1,g),(1,-g)
    for c,b,h in row["poles"]:
        t=abs(b)
        r=product((x-c,h-t),(x-c,-h-t))
        a=tuple(z/((x-c)**2+(h+t)**2) for z in r)
        if b>0:u=product(u,a)
        else:w=product(w,a)
    value=row["survival"]*sum((i-j)**2 for i,j in zip(u,w))/(4*(1+g*g))
    assert 0<=value<=1
    return F(round(value*10**8),10**8)
def chol(A):
    pivots=[]
    while A:
        a=A[0][0]
        assert a>0
        pivots.append(a)
        A=[[x-u[0]*y/a for x,y in zip(u[1:],A[0][1:])] for u in A[1:]]
    return len(pivots)
def solve(A,b):
    n=len(A)
    R=[list(row)+[rhs] for row,rhs in zip(A,b)]
    for j in range(n):
        k=next(k for k in range(j,n) if R[k][j])
        R[j],R[k]=R[k],R[j]
        t=R[j][j]
        R[j]=[v/t for v in R[j]]
        for k in range(n):
            if k==j:continue
            R[k]=[x-R[k][j]*y for x,y in zip(R[k],R[j])]
    return [u[-1] for u in R]
def endpoint(r,s,e):
    return max(0,r-2*s*e)**2
def report(i,X,T,e,kind):
    print("row",i,"grid",kind,"count",len(X),"absolute error",float(e))
    for x,t in zip(X,T):
        print("%7.3f %.8f"%(float(x),float(t)))
def test(i):
    row=DATA[i]
    d=2*len(row["poles"])-1
    assert d==(3 if i==1 else 5)
    x,p,e=SHORT[i]
    X=[F(t,1000) for t in x]
    T=[target(t,row) for t in X]
    e=F(e)
    assert len(p)-1<=len(X)-2*d-2 and len(X)==(10 if i==1 else 15)
    report(i,X,T,e,"compact")
    w=[sum(t**k*c for k,c in enumerate(p))/prod(t-r for r in X if r!=t) for t in X]
    assert all(sum(a*t**j for t,a in zip(X,w))==0 for j in range(2*d+1))
    z=[a*endpoint(r,1 if a>0 else -1,e) for r,a in zip(T,w)]
    H=[sum(a*t**j for t,a in zip(X,z)) for j in range(2*d+1)]
    size=chol([[H[j+k] for j in range(d+1)] for k in range(d+1)])
    print("positive pivots",size,"degree at least",d+1)
    x,first,anchor,e=LONG[i]
    X=[F(t,100) for t in x]; a=F(anchor,100); e=F(e)
    T=[target(t,row) for t in X]
    report(i,X,T,e,"wide")
    signs=[first*(-1)**k for k in range(len(X))]
    z=[endpoint(r,s,e) for r,s in zip(T,signs)]
    B=[[t**j for t in X] for j in range(2*d+1)]
    A=B+[[u*v for u,v in zip(z,r)] for r in B]
    b=[F(0)]*len(B)+[a**k for k in range(len(B))]
    assert len(A)==len(X)==4*d+2
    w=solve(A,b)
    assert all(sum(k*h for k,h in zip(r,w))==v for r,v in zip(A,b))
    assert all(u*s>0 for u,s in zip(w,signs))
    print("signs verified",len(X),"degree at least",d+1)

if __name__=="__main__":
    for i in range(3):test(i)
    for k in ["v","survival","poles","gain"]:
        assert DATA[2][k]==DATA[3][k]
    print("Row 3 has the same off-diagonal powers as row 2.")
