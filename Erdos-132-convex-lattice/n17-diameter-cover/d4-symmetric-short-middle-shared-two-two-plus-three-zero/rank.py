#!/usr/bin/env python3
# Exact radial rank ledger: short symmetric, shared two, 2+3 incidences, zero contact.
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
from pathlib import Path
import hashlib, json, subprocess
import sympy as S
l,m=S.symbols('l m')
W=(1,-l,l,-1); U=(1,-m,-m,1); C=(-1,0,0,1)
def row(ix,ws):return [sum(ws[j] for j in range(4) if ix[j]==i) for i in (1,2,3)]
def co(a,b):return [S.expand(a[1]*b[2]-a[2]*b[1]),S.expand(a[2]*b[0]-a[0]*b[2]),S.expand(a[0]*b[1]-a[1]*b[0])]
def dot(a,b):return S.expand(sum(x*y for x,y in zip(a,b)))
def radial(a,i):return [x-(2-2*m)*int(j+1==i) for j,x in enumerate(a)]
def templates():
    raw=subprocess.check_output(["node", str(Path(__file__).with_name("profiles.js")), "json"]).strip()
    assert hashlib.sha256(raw).hexdigest()=="4897c74dd10ca4ecb8c34cea06db6f259a8837db68174921a33ffc7441bc7db9"
    data=json.loads(raw)
    placements={}
    radix=(1,2,3,4,6,7,8)
    for p,q,L in data:
        place=tuple(tuple(x-5 if x>=6 else 0 for x in r) for r in (p,q))
        S0=placements.setdefault(place,set())
        for r,s in product(radix,repeat=2):
            if any(O.index(r)<O.index(s) and sg<0 or O.index(r)>O.index(s) and sg>0 or r==s and sg==0 for _,O,sg in L):
                S0.add((r-5 if r>=6 else 0, s-5 if s>=6 else 0))
    return [(p,q,sorted(v)) for (p,q),v in sorted(placements.items())]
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
    return [(a,b) for (a,b),_ in f.intervals(eps=S.Rational(1,2**25) ,inf=1) if a!=b or a!=1]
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
            if sign(d2-4*pol(l*l)*n)>0 and sign((pol(l)-pol(3))*d2+4*n)>0:
                actual+=1
    return (cells,consistent,box,actual)
def main():
    tally=Counter()
    for p,q,choices in templates():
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
        for j,k in choices:
            tally['radial templates']+=1
            data=check(dot(cross,radial(row(p,U),j)),dot(cross,radial(row(q,U),k)))
            for key,value in zip(('resultant phase roots','common determinant roots','lambda-mu box roots','geometric rank drops'),data):
                tally[key]+=value
    assert tally['reflected arc placements']==0 and tally['independent arc placements']==59
    assert tally['radial templates']==526 and tally['reflected radial placements']==0
    assert tally['geometric rank drops']==0,tally
    for k,v in tally.items():print(k,v)
if __name__=='__main__':main()
