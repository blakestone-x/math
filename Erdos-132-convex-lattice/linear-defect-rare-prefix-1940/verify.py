"""Exact finite probes, not a substitute for the asymptotic proof. Python 3.9+."""
from collections import Counter, defaultdict
from itertools import combinations
from math import isqrt
from fractions import Fraction as F


# Axial integral coordinates on the triangular lattice.
W = [(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
def add(x,y):
    return (x[0]+y[0],x[1]+y[1])
def sub(x,y):
    return (x[0]-y[0],x[1]-y[1])
def mul(a,x):
    return (a*x[0],a*x[1])
def norm(x):
    a,b=x
    return a*a+a*b+b*b
def dot2(x,y):
    return norm(add(x,y))-norm(x)-norm(y)
def cross(x,y):
    return x[0]*y[1]-x[1]*y[0]


def hexagon(r):
    return {(a,b) for a in range(-r,r+1) for b in range(-r,r+1)
            if abs(a+b)<=r}


def family():
    for r in range(2,7):
        S=hexagon(r)
        yield S,S
        yield S,{x for x in S if x[0]!=0 or x[1]<0}
        yield S,{x for x in S if (x[0]-x[1])%7!=0}
        S={(a,b) for a in range(2*r+1) for b in range(2*r+1-a)}
        yield S,S
        yield S,{x for x in S if x[0]%5>0}
    # Fan of far-separated crystalline pieces: relative angular
    # exclusions are nontrivial even when g is small.
    for base in (10**6,10**12,10**24):
        for r in (1,2,3):
            S=set()
            for v in [(0,0),(3,1),(4,-1)]:
                S.update(add(mul(base,v),x) for x in hexagon(r))
            yield S,S
            yield S,S-{mul(base,(3,1))}
    # A full site can be low when its partner is a defect.
    for d in range(3,21):
        S=hexagon(1)|{(d,0)}
        yield S,S


def incidences():
    C=Counter()
    for S,V in family():
        C["sets"]+=1
        pairs=defaultdict(list)
        ecc={x:0 for x in S}
        for x,y in combinations(sorted(S),2):
            u=norm(sub(x,y))
            pairs[u].append((x,y))
            ecc[x]=max(ecc[x],u)
            ecc[y]=max(ecc[y],u)
        assert min(pairs)==1
        D=max(pairs)
        full={x for x in V if all(add(x,w) in V for w in W)}
        defect=V-full
        H=len(defect)
        for g,d in enumerate(sorted(pairs,reverse=True)):
            # Here D,d denote squared lengths.
            C["ranks"]+=1
            oriented=[z for x,y in pairs[d] for z in ((x,y),(y,x))]
            starts={x for x,y in oriented if x in V}
            assert len(starts)<=(1+5*g)*H
            for P in (defect,full,V,S,{x for x in S if x[0]>0}):
                E=[(x,y) for x,y in oriented if x in P and y in V]
                lo=Counter(y for x,y in E if ecc[y]<=d)
                shared=Counter(x for x,y in E if lo[y]>1)
                high=Counter(x for x,y in E if ecc[y]>d)
                assert max(shared.values(),default=0)<=2
                assert max(high.values(),default=0)<=3*g+1
                assert len(E)<=(3*g+3)*len(P)+len(starts)
                C["pin sets"]+=1
            de=[(x,y) for x,y in oriented if x in defect and y in V]
            assert len(de)<=(8*g+4)*H
            C["low full targets"]+=sum(y in full and ecc[y]<=d for x,y in de)
            groups=defaultdict(list)
            for x,y in oriented:
                if x not in full or y not in full: continue
                u=sub(x,y)
                w=max(W,key=lambda w:dot2(u,w))
                a=dot2(u,w)
                assert a>0 and a*a>=3*d
                t=0
                while add(x,mul(t,w)) in full:
                    t+=1
                    p=add(x,mul(t,w))
                    assert p in V and norm(sub(p,y))==d+a*t+t*t
                assert t<=g and p in defect
                groups[p,w].append((cross(w,u),u,x,y,a,t))
            assert len(groups)<=5*H
            terminal=set()
            for group in groups.values():
                # Use chord <= delta, a superset of the angular terminal
                # window. Both chord and label oscillations are integral
                # comparisons after squaring the remaining radical.
                top=max(group)[1]
                chosen=[]
                for _,u,x,y,a,t in group:
                    q=norm(sub(top,u))-36*(D-d)
                    if q<=0 or q*q<=(36*g)**2*d:
                        chosen.append((a,t))
                        terminal.add((x,y))
                    else:
                        C["nonterminal"]+=1
                # Greedy labels in bins of width sqrt(d)/g.
                bins=[]
                for a,t in sorted(chosen):
                    if not bins or (a-bins[-1][0][0])**2*g*g>d: bins.append([])
                    bins[-1].append((a,t))
                q=(len(bins)-1)**2*d-144*g*g*(D-d)
                assert q<0 or q*q<(144*g**3)**2*d
                for B in bins:
                    assert max(Counter(B).values())<=2
                    h={}
                    for a,t in B: h[a]=max(t,h.get(a,0))
                    z=[a*k+k*k for a in h for k in range(1,h[a]+1)]
                    assert len(z)==len(set(z))<=g
                    assert all(d+v in pairs for v in z)
                    assert len(B)<=2*g
                    C["bins"]+=1
                    C["progression values"]+=len(z)
            for x,y in pairs[d]:
                if x in full and y in full:
                    assert (x,y) in terminal or (y,x) in terminal
                    C["full pairs"]+=1
    assert C["low full targets"]>0 and C["nonterminal"]>0
    print("Triangular lattice:", sorted(C.items()))


# Fixed-point intervals. Endpoints denote integers divided by scale.
scale=10**40
def up(a,b):
    return -((-a)//b)


class I:
    def __init__(self,a,b=None):
        self.a=a
        self.b=a if b is None else b
        assert self.a<=self.b
    def __add__(x,y):
        return I(x.a+y.a,x.b+y.b)
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+(-y)
    def __mul__(x,y):
        v=(x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b)
        return I(min(v)//scale,up(max(v),scale))
    def __truediv__(x,y):
        assert y.a>0
        return x*I(scale**2//y.b,up(scale**2,y.a))
    def sqrt(x):
        assert x.a>=0
        return I(isqrt(x.a*scale),isqrt(x.b*scale)+1)
    def __lt__(x,y):
        return x.b<y.a


def num(x):
    return I(x*scale)
one=num(1)
two=num(2)
zero=num(0)


def atan1(q):
    t=sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(40))
    u=t+F(1,81*q**81)
    return I(t.numerator*scale//t.denominator,up(u.numerator*scale,u.denominator))


pi=num(16)*atan1(5)-num(4)*atan1(239)  # Machin; alternating brackets
assert num(3)<pi<num(4)


def cos(x):
    assert zero<x<one
    t=y=one
    for i in range(1,21):
        t=-(t*x*x/num(2*i*(2*i-1)))
        y=y+t
    return I((y-t*x*x/num(42*41)).a,y.b)

def rings():
    C=Counter()
    for n in (419,811,1621,3217,6451,12841,25577,51019):
        J=isqrt(n)
        for b in range(4):
            k=2*(3*(n-b)//16)+1
            theta=pi/num(k)
            x=cos(theta)
            R=one/(two*cos(num(3)*theta/two))
            r=(one-R*R*(one-x*x)).sqrt()-R*x
            m=R-r
            assert zero<m
            sinhalf=((one-x)/two).sqrt()
            sin1=(one-x*x).sqrt()
            assert m<two*r*sin1
            patch=num(2*(isqrt(n)+1))*m
            assert patch+R< num(3)/num(4) and m<r-patch
            # Include one extra triple. The squared mixed value uses
            # cos(2v)=2cos(v)^2-1, so every Taylor argument is below 1.
            lengths={}
            for h in range(J+2):
                assert 2*h+1<k
                y=cos(num(2*h+1)*theta/two)
                lengths["A",h]=two*R*y
                lengths["B",h]=two*r*y
                lengths["T",h]=(R*R+r*r+two*R*r*(two*y*y-one)).sqrt()
                C["enclosed lengths"]+=3
            order=[("A",0),("A",1),("T",1),("B",0),("B",1)]
            order.extend((t,h) for h in range(2,J+2) for t in "ATB")
            for tag in [("A",1),("T",0)]:
                assert lengths[tag].a<=scale<=lengths[tag].b
            assert all(lengths[j]<lengths[i] for i,j in zip(order,order[1:]))
            assert num(3)/num(4)<lengths[order[J]]
            for j in range(4,J+1):
                assert {order[i-1][0]=="T" for i in range(max(3,j-3),j+1)}=={True,False}
                if not b: continue
                # For b=1 also test the extra new rank alone.
                for s in ([j] if b==1 else [])+([j-b] if j-b>=3 else []):
                    z=lengths[order[s-1]]
                    prev=lengths[order[s-2]]
                    step=min(m.a,prev.a-z.b)//16
                    assert step>z.b-z.a
                    radii=[]
                    for i in range(1,b+1):
                        f=z+I(i*step)
                        q=f-R
                        assert z<f<prev and zero<q and q+r<z
                        assert f*f-num(4)*R*q*sin1*sin1<z*z
                        assert m*m<num(4)*r*q*sinhalf*sinhalf
                        assert m<q-patch and q+patch<z
                        radii.append(q)
                        C["one-site insertions"]+=1
                    for q,t in combinations(radii,2):
                        assert m*m<num(4)*q*t*sin1*sin1
                        assert t-q+num(4)*theta*t<z
                        C["two-site clearances"]+=1
                    C["perturbed ranks"]+=1
    print("Odd rings:",sorted(C.items()))


if __name__=="__main__":
    if not __debug__: raise RuntimeError("enable assertions")
    incidences()
    rings()
    print("Exact diagnostics: PASS")
