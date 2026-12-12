#!/usr/bin/env python3
# Exact radial rank ledger for b>a symmetric four-anchor stars, three revealed novel labels.
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
import sympy as S
l,m=S.symbols('l m')
W=(1,-l,l,-1); U=(1,-m,-m,1); C=(-1,0,0,1)
def row(ix,ws):return [sum(ws[j] for j in range(4) if ix[j]==i) for i in (1,2,3)]
def co(a,b):return [S.expand(a[1]*b[2]-a[2]*b[1]),S.expand(a[2]*b[0]-a[0]*b[2]),S.expand(a[0]*b[1]-a[1]*b[0])]
def dot(a,b):return S.expand(sum(x*y for x,y in zip(a,b)))
def radial(a,i):return [x-(2-2*m)*int(j+1==i) for j,x in enumerate(a)]
def templates():
    out=[]
    for k in range(1,4):
        for slots in combinations(range(4),k):
            for labels in combinations(range(1,4),k):
                p=[0]*4
                for i,j in zip(slots,labels):p[i]=j
                out.append(tuple(p))
    assert len(out)==34
    return [(p,q[::-1]) for p,q in product(out,repeat=2) if len(set(p+q))==4]
# Every listed nonconstant factor is positive at geometric phases.
BB={l,l-1,l+1,m,l-m,l+m,l+m-2,l-m+2,2*l*m-l-m,2*l*m-l+m}
def pol(x):return S.Poly(x,l,domain=S.QQ)
def sgn(p,f,a,b):
    if not p:return 0
    if a==b:return S.sign(p.eval(a))
    for _ in range(16):
        if p.eval(a)*p.eval(b)>0 and p.count_roots(a,b)==0:return S.sign(p.eval(a))
        a,b=f.refine_root(a,b,eps=(b-a)/16)
    raise AssertionError(('sign',p,f,a,b))
@lru_cache(None)
def phase_cells(f):
    return [(a,b) for (a,b),_ in f.intervals(eps=S.Rational(1,2**25),inf=1,sup=3) if a!=b or a not in (1,3)]
@lru_cache(None)
def check(p,q):
    g=S.gcd(p,q)
    assert g
    for f,_ in S.factor_list(g)[1]: assert f in BB or -f in BB,(p,q,g,f)
    p,q=S.cancel(p/g),S.cancel(q/g)
    if p in (1,-1) or q in (1,-1):return (0,0,0,0)
    assert p and q
    if S.degree(p,m)==0 and S.degree(q,m)==0:
        assert S.gcd(p,q) in (1,-1)
        return (0,0,0,0)
    R=S.resultant(p,q,m)
    assert R
    cells=consistent=box=actual=0
    for f0,_ in S.factor_list(R)[1]:
        f=pol(f0)
        iv=phase_cells(f)
        if not iv:continue
        cells+=len(iv)
        a,b,c,d=[pol(x).rem(f) for x in [p.subs(m,0),S.diff(p,m),q.subs(m,0),S.diff(q,m)]]
        if not b and not d:
            assert a or c, ('vertical rank drop',p,q,f)
            continue
        x=(-a*b.invert(f) if b else -c*d.invert(f)).rem(f)
        if (a+b*x).rem(f) or (c+d*x).rem(f):continue
        consistent+=len(iv)
        for aa,bb in iv:
            sign=lambda u:sgn(u.rem(f),f,aa,bb)
            if sign(x)<=0 or sign(pol(1)-x)<=0:continue
            box+=1
            # H=(1-mu^2)/(lambda^2-mu^2)>0 in this box.
            # c<pi/6 iff lambda^2 H<1/4; b>a iff c<3d iff lambda<3-4H.
            n=pol(1)-x*x
            d2=pol(l*l)-x*x
            if sign(d2-4*pol(l*l)*n)>0 and sign((pol(3)-pol(l))*d2-4*n)>0:
                actual+=1
    return (cells,consistent,box,actual)
def full_labels():
    out=set()
    for oldslots in combinations(range(7),4):
        a,b=1,6
        L=[]
        for i in range(7):
            if i in oldslots:L.append(a);a+=1
            else:L.append(b);b+=1
        L.append(5)
        rows=[r for r in combinations(L,4) if 1<=sum(i>=6 for i in r)<=3]
        for p,q in product(rows,repeat=2):
            if len(set(j for j in p+q if j>=6))==3:out.add((p,q[::-1]))
    return out
def main():
    tally=Counter()
    fs=full_labels()
    reflected=sum(1 for p,q in fs if p==q[::-1] and sum(i>=6 for i in p)==3)
    assert len(fs)==17269 and reflected==17
    print("full directed arc labels",len(fs),"reflected labels",reflected)
    for p,q in templates():
        w1,w2=row(p,W),row(q,W)
        cross=co(w1,w2)
        if not any(cross):
            assert p==q[::-1] and p.count(0)==1
            tally['reflected arc placements']+=1
            for j in range(4):
                M=S.Matrix([w1,row(p,C),radial(row(p,U),j)])
                det=S.factor(S.det(M))
                assert det in (2*l,-2*l,2*l*m,-2*l*m)
                tally['reflected radial placements']+=1
            continue
        for f,_ in S.factor_list(S.gcd_list(cross))[1]:
            assert f in (l,l-1,l+1), (p,q,cross,f)
        tally['independent arc placements']+=1
        for j,k in product(range(4),repeat=2):
            tally['radial templates']+=1
            data=check(dot(cross,radial(row(p,U),j)),dot(cross,radial(row(q,U),k)))
            for key,value in zip(('resultant phase roots','common determinant roots','lambda-mu box roots','geometric rank drops'),data):
                tally[key]+=value
    assert tally['reflected arc placements']==4 and tally['independent arc placements']==612
    assert tally['radial templates']==9792 and tally['reflected radial placements']==16
    assert tally['geometric rank drops']==0,tally
    for k,v in tally.items():print(k,v)
if __name__=='__main__':main()
