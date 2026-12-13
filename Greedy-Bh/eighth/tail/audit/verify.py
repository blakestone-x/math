"""Independent ray exclusion, with no unfinalized-coordinate cutoff.
Usage: python3 -B verify.py path/to/Greedy-Bh/eighth/tail
Only the basis and digit constructors are imported from the target.
"""
import sys
from pathlib import Path
from fractions import Fraction as F
from math import comb
from collections import Counter

if not __debug__: raise RuntimeError("Enable assertions")
ROOT = Path(sys.argv[1]).resolve()
sys.path.insert(0,str(ROOT))
from admissible import basis,candidate,witness

def table(rel,start,n):
    rows=(ROOT/rel).read_text().splitlines()[start:start+n]
    return [tuple(map(int,t.split()[1:])) for t in rows]


six=table('../../sixth/verification.txt',3,30)
seven=table('../../seventh/formula/polynomials.txt',1,300)
eight=table('polynomials.txt',1,600)
five=((5,8,7,6),(5,7,7,9),(4,10,6,4),(7,5,9,3),(6,6,8,8),(6,6,8,6))

def eval_poly(row,h,den):
    q,r=divmod(sum(a*h**j for j,a in enumerate(row[::-1])),den)
    assert not r
    return q

def old(h):
    return (1,h+1,h*h+h+1,
            ((h+1)**3 if h%2 else h**3+2*h*h+3*h+2)//2,
            eval_poly((2,)+five[h%6],h,6),
            eval_poly(six[h%30],h,90),eval_poly(seven[h%300],h,27000))

def period(rows):
    return min(k for k in range(1,601) if rows[k:]+rows[:k]==rows)

def translate(row,H):
    return [sum(row[7-j]*comb(j,i)*H**(j-i) for j in range(i,8)) for i in range(8)]

def check_polys():
    signs=[]
    for r,row in enumerate(eight):
        H=15000+r
        for m in range(11,19):
            h=H+600*m
            w=old(h)
            assert all(sum(a*b for a,b in zip(w,col,strict=True))==0 for col in basis(h))
            assert sum(a*b for a,b in zip(w,candidate(h),strict=True))==eval_poly(row,h,4050000)
        a=translate(row,H)
        b=translate(eight[(r+1)%600],H+1)
        s=1 if a[0]>b[0] else -1
        assert s*(a[0]-b[0])>0 and all(s*(x-y)>=0 for x,y in zip(a,b))
        signs.append(s)
    print('periods:',period(eight),period(signs),[period(list(row)) for row in zip(*eight)])
    print('decrease density:',F(signs.count(1),600))
    base=[r for r in range(30) if all(s==1 for s in signs[r::30])]
    extra=[r for r,s in enumerate(signs[:300]) if s==1 and r%30 not in base]
    print('base mod 30:',base,'extra mod 300:',extra)

K=19
def ray(H,cand,m):
    a,b=basis(H),basis(H+600)
    t=[[ (u,v-u) for u,v in zip(i,j)] for i,j in zip(a,b)]
    data=[(m*u,m*(v-u)) for u,v in zip(cand(H),cand(H+600))]
    def bound(x):
        return max(F(abs(x[0]),H),F(abs(x[1]),600))
    A=[F(0)]*6
    B=A.copy()
    for i in range(5,-1,-1):
        d=min(F(t[i][i][0],H),F(t[i][i][1],600))
        assert d>0
        A[i]=(1+bound(data[i])+sum(bound(t[j][i])*A[j] for j in range(i+1,6)))/d
        B[i]=(F(i>0,H)+sum(bound(t[j][i])*B[j] for j in range(i+1,6)))/d
    assert max(B)<1 and max(A)/(1-max(B))<K

    # Affine functions use tuples for their constant and first-order terms.
    def add(u,v,k=1):
        return (u[0]+k*v[0],u[1]+k*v[1])
    def restrict(lo,hi,z):
        # intersection with {z>=0}
        a,b=z
        if b>0: lo=max(lo,-(a//b))
        elif b<0: hi=a//-b if hi is None else min(hi,a//-b)
        elif a<0: return None
        return (lo,hi) if hi is None or hi>=lo else None
    def debit(v,p,n,domain):
        # split the domain by the sign of a finalized coordinate
        for s in (1,-1):
            d=restrict(*domain,v if s==1 else (-1-v[0],-v[1]))
            if d is None: continue
            pp,nn=(add(p,v,-1),n) if s==1 else (p,add(n,v))
            d=restrict(*d,pp if s==1 else nn)
            if d is not None: yield pp,nn,d

    def descend(i,u,p,n,d):
        if i<0:
            assert not list(debit(u[0],p,n,d)),(H,m,cand,u,d)
            return 1
        count=1
        for k in range(-K,K+1):
            x=add(u[i+1],t[i][i+1],k)
            for pp,nn,dd in debit(x,p,n,d):
                # Earlier column i-1 may still change u_i by at most K.
                v=add(u[i],t[i][i],k)
                e=restrict(*dd,add(add(pp,v,-1),(K,0)))
                if e is not None: e=restrict(*e,add(add(nn,v),(K,0)))
                if e is not None:
                    count+=descend(i-1,[add(x,y,k) for x,y in zip(u,t[i])],pp,nn,e)
        return count
    return descend(5,data,(H,600),(H-m,600),(0,None))

def model_inputs():
    src=iter((ROOT/'models.txt').read_text().splitlines())
    def read(): return tuple(map(int,next(src).split()))
    used=[]
    for model in range(5):
        label,T,*v=read()
        e=v+[T]
        A=tuple(read() for i in range(6))
        assert all(a[i]>0 and not any(a[i+1:]) for i,a in enumerate(A))
        active=[read() for j in range(read()[0])]
        for m,s,*z in active:
            x=[m*d+sum(u*a[j] for u,a in zip(z,A)) for j,d in enumerate(e[:6])]+[m*T]
            assert z[-1]<=m and all(x) and s in (1,-1)
            assert sum(max(s*y,0) for y in x)==600>sum(max(-s*y,0) for y in x)
        errors=[read() for j in range(read()[0])]
        match=[]
        for H in range(15000,15600):
            b=basis(H)
            inc=tuple(tuple(y-x for x,y in zip(s[:6],t[:6]))for s,t in zip(b,basis(H+600)))
            if inc!=A: continue
            used.append(H)
            d=candidate(H)
            assert [y-x for x,y in zip(d,candidate(H+600))]==e
            match.append((600*d[6]-H*T,)+tuple(600*y-H*x for a,c in zip(A,b) for x,y in zip(a,c[:6])))
        assert Counter(match)==Counter(errors)
    assert next(src,None) is None and sorted(used)==list(range(15000,15600))
    print('verified regenerated contact signs, model coverage and exact error hull inputs')

if __name__=='__main__':
    model_inputs()
    check_polys()
    for f,m in ((candidate,1),(candidate,2),(witness,1)):
        print(f.__name__,m,'nodes:',sum(ray(H,f,m) for H in range(15000,15600)),'no collision')
