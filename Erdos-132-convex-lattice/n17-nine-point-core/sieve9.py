"""Mod-prime prefilter for the exact three-anchor candidate calculation."""
from functools import lru_cache
from itertools import combinations,product
from fractions import Fraction
import fewdist as fd

def chooser(K,old):
    F=fd.field_of(K.A) or fd.field_of(K.B) or fd.field_of(K.C) or next((fd.field_of(x) for q in K.points for x in q if fd.field_of(x)),None)
    for P in [1009,1013,1019,1021,1031,1033,1039,1049,1051,1061,1063,1069,1087,1091,1093,1097]:
        @lru_cache(None)
        def conv(c):
            q=Fraction(c); return q.numerator*pow(q.denominator,-1,P)%P
        def horner(v,s):
            a=0
            for x in reversed(v): a=(s*a+conv(x))%P
            return a
        try:
            S=(0 if F is None else next((a for a in range(P) if not horner(F.f,a)),None))
            if S is None: continue
            def ev(x): return horner(x.c,S) if isinstance(x,fd.Alg) else conv(x)
            A,B,C=map(ev,(K.A,K.B,K.C))
            pts=[tuple(map(ev,p)) for p in K.points]
            L={x:ev(x) for x in old}
            return P,A,B,C,pts,L
        except ValueError:
            pass
    return None

def candidate_points(K,b,exhaustive=False):
    pts=K.points; n=len(pts)
    old=K.distances()
    # Fail closed to the same upstream collinear fallback.
    anchors=fd.anchor_triples(K,n-2*b)
    noncol=[t for t in combinations(range(n),3) if not K.collinear(*(pts[j] for j in t))]
    if exhaustive: anchors=noncol
    good={}; seen=set(pts)
    def consider(y):
        if y in seen: return
        seen.add(y)
        new=frozenset(K.d2(y,p) for p in pts)-old
        if len(new)<=b: good[y]=new
    z=next(iter(old))*0
    for t in noncol: consider(fd._locate(K,t,z,z,z))
    mod=chooser(K,old)
    for t in anchors:
        if mod:
            P,A,B,C,Q,L=mod
            u,v,w=(Q[j] for j in t)
            def pair(e):
                x,y=e[0]-u[0],e[1]-u[1]; return (2*(A*x+C*y),2*(C*x+B*y))
            def quad(x,y): return A*x*x+2*C*x*y+B*y*y
            a,c=pair(v); d,e=pair(w); det=(a*e-c*d)%P
            inv=pow(det,-1,P) if det else None
            q1=quad(*v)-quad(*u); q2=quad(*w)-quad(*u)
            mods=set(L.values())
        for r,s,h in product(old,repeat=3):
            if mod and inv is not None:
                t1=q1+L[r]-L[s]; t2=q2+L[r]-L[h]
                x=(e*t1-c*t2)*inv%P; y=(a*t2-d*t1)*inv%P
                if quad(x-u[0],y-u[1])%P!=L[r]: continue
                if len({quad(x-j,y-k)%P for j,k in Q}-mods)>b: continue
            y=fd._locate(K,t,r,s,h)
            if K.d2(y,pts[t[0]])==r: consider(y)
    return good
