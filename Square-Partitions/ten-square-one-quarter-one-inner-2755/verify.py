#!/usr/bin/env python3
"""Exact weighted-octagon static witness check with a guaranteed quarter-pocket trace."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations,product
from math import isqrt
from pathlib import Path
import argparse,json,hashlib,sys

D=10**6
R0=356824 # guaranteed owner trace length scaled by D
PI0=Q("3.141592653589");PI1=Q("3.141592653590")
N=9;B=8;THRESHOLD=4230000
NORMALS=((0,-1),(1,0),(0,1),(-1,0))
def atan(x,n):
    return sum(((-1)**i*x**(2*i+1)/Q(2*i+1) for i in range(n)), Q(0))
assert PI0<16*atan(Q(1,5),12)-4*atan(Q(1,239),11)
assert PI1>16*atan(Q(1,5),11)-4*atan(Q(1,239),12)
assert Q(R0,D)**2*PI1<Q(2,5)
base=PI0*D*D/10
POCKET=isqrt(base.numerator//base.denominator)
dihedral=tuple(tuple((d*i+t)%B for i in range(B)) for d,t in product((1,-1),range(B)))
pair=tuple(combinations(range(N),2))
bit={e:1<<j for j,e in enumerate(pair)}
def m(i,j):return bit[tuple(sorted((i,j)))]
def wordlist():
    X=set()
    for h in range(B):
      for O in combinations((j for j in range(B) if j!=h),3):
        w=tuple(2 if j==h else int(j in O) for j in range(B))
        X.add(min(tuple(w[j] for j in z) for z in dihedral))
    return tuple(sorted(X))
W=wordlist()
assert len(W)==19
@lru_cache(None)
def triang(P):
    if len(P)==2:return (m(*P),)
    return tuple(m(P[0],P[-1])|a|b
                 for k in range(1,len(P)-1) for a in triang(P[:k+1]) for b in triang(P[k:]))
def graphs():
    S=[]
    for n in range(3,B+1):
      for C in combinations(range(B),n):
        windows=tuple(tuple(i%B for i in range(a,b+1))
                      for a,b in zip(C,C[1:]+(C[0]+B,)))
        rays=sum(m(i,B) for i in C)
        for g in product(*(triang(w) for w in windows)):
            z=rays
            for e in g:z|=e
            S.append(z)
    return tuple(S)
G=graphs()
assert len(G)==len(set(G))==1287 and all(g.bit_count()==16 for g in G)
def targets(w):
    st=tuple(z+(B,) for z in dihedral if tuple(w[i] for i in z)==w)
    assert len(st) in (1,2)
    transp=tuple(tuple(m(z[i],z[j]) for i,j in pair) for z in st)
    ans=tuple(g for g in G if g==min(sum(t[i] for i in range(len(pair)) if (g>>i)&1) for t in transp))
    assert len(ans)==(1287 if len(st)==1 else 659)
    return ans
def walls(w):
    p=[[] for j in range(4)];q=0
    for i,z in enumerate(w):
        p[q%4].append(i)
        if z:
            q+=1
            p[q%4].append(i)
    assert q==4 and all(p)
    return p
def hull(points):
    V=sorted(set(tuple(v) for v in points))
    assert V and all(len(x)==2 and all(type(s) is int for s in x) for x in V)
    if len(V)<=2:return V
    def cross(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    def chain(s):
        Q=[]
        for p in s:
            while len(Q)>=2 and cross(Q[-2],Q[-1],p)<=0:Q.pop()
            Q.append(p)
        return Q[:-1]
    return chain(V)+chain(reversed(V))
def certify(w, rows):
    remain=set(targets(w));nt=len(remain)
    sides=walls(w);j=w.index(2);lowest=10**20
    count=0
    for b in rows:
        K=tuple(hull(p) for p in json.loads(b))
        assert len(K)==N
        area=[sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(A,A[1:]+A[:1])) for A in K]
        assert all(a>=0 for a in area)
        wall=[max(x*u+y*v for i in seen for x,y in K[i]) for (u,v),seen in zip(NORMALS,sides)]
        rebate=0;ns=0
        for t,((u,v),seen) in enumerate(zip(NORMALS,sides)):
          if j in seen:
            z=wall[t]-max(u*x+v*y for x,y in K[j])
            assert z>=0
            rebate+=R0*z//D;ns+=1
        assert ns==2
        f=sum(isqrt((max(1,k)*a)//5) for k,a in zip(w+(1,),area))-sum(wall)+POCKET+rebate
        assert f>=THRESHOLD
        c=sum(bit[i,j] for i,j in pair
              if all((x-u)**2+(y-v)**2<=D*D for x,y in K[i] for u,v in K[j]))
        remain={g for g in remain if g&c!=g}
        lowest=min(lowest,f);count+=1
    assert not remain and count>0,(w,len(remain))
    return nt,count,lowest
def main():
    p=argparse.ArgumentParser()
    p.add_argument("--base",type=Path,default=Path(__file__).resolve().parent if '__file__' in globals() else Path.cwd())
    p.add_argument("--stream",action="store_true",help="one stripped word and complete body rows, then one end marker")
    z=p.parse_args()
    if z.stream:
        a=[]
        for l in sys.stdin:
            if l.strip()=="END":
                st=a[0].strip();i=W.index(tuple(map(int,st)))
                raw="".join(a)
                print("verified",i,st,*certify(W[i],a[1:]),hashlib.sha256(raw.encode("ascii")).hexdigest(),flush=True)
                a=[]
            elif l.strip()=="STOP":break
            else:a.append(l)
        assert not a
    else:
        total=closed=witnesses=0;lo=10**20
        for i,w in enumerate(W):
            word="".join(map(str,w))
            pp=sorted(z.base.glob(f"word-{i:02d}-[0-9][0-9].txt"))
            assert pp and [p.name for p in pp]==[f"word-{i:02d}-{j:02d}.txt" for j in range(len(pp))]
            t="".join(p.read_bytes().decode("ascii") for p in pp)
            assert t.endswith("\n") and "\r" not in t
            ls=t.splitlines()
            assert ls[0]==word
            a,b,c=certify(w,ls[1:])
            print("verified",i,word,a,b,c,hashlib.sha256(t.encode("ascii")).hexdigest())
            total+=1;closed+=a;witnesses+=b;lo=min(lo,c)
        assert total==19 and closed==22569
        print("words",total,"graphs",closed,"bodies",witnesses,"minimum",lo)
if __name__=="__main__":main()
