"""Rational finite diagnostics for the additive smallest-fit envelope.
Zero is an internal absence marker, never a free offer. No asymptotic claim
is inferred from finite examples. Run using python3 -IB verify.py.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement as rows, product
from math import prod, floor, comb
from collections import Counter

Z,O=F(0),F(1)


def positive(x):
    return max(x,Z)


def events(laws):
    for draw in product(*(tuple(law.items()) for law in laws)):
        yield tuple(x for x,p in draw),prod(p for x,p in draw)


def atoms(laws):
    m=Counter()
    for l in laws:
        for x,p in l.items():
            if x:
                m[x]+=p
    return m


def slopes(m):
    cut=sorted({Z}|{1/x for x in m})
    return [(v,v-u) for u,v in zip(cut,cut[1:])]


def dual(m):
    # Independent piecewise-linear dual check, reward units indexed by size.
    return min(z+sum(c*positive(1-x*z) for x,c in m.items())
               for z in [Z]+[1/x for x in m])


def max_integer(pairs):
    return max(sum(u for (x,u),b in zip(pairs,bits) if b)
               for bits in product((0,1),repeat=len(pairs))
               if sum(x for (x,u),b in zip(pairs,bits) if b)<=1)


def moments(laws,z):
    p=q=t=v=Z
    for l in laws:
        mu=sum(x*w for x,w in l.items() if z*x<=1)
        s2=sum(x*x*w for x,w in l.items() if z*x<=1)
        p+=mu; q+=s2
        t+=sum(x**3*w for x,w in l.items() if z*x<=1)
        v+=s2-mu*mu
    return p,q,t,v


def profile(scenarios,z):
    pmf=Counter()
    for vec,w in scenarios:
        pmf[sum(x for x in vec if z*x<=1)]+=w
    p=sum(x*w for x,w in pmf.items())
    left=sum(positive(1-x)*w for x,w in pmf.items())
    right=sum(positive(x-1)*w for x,w in pmf.items())
    sat=sum(min(1,x)*w for x,w in pmf.items())
    assert min(1,p)-sat==min(left,right)
    return p,right,sat


def inspect(laws,total):
    n=len(laws)
    m=atoms(laws)
    H=dual(m)
    cut=O
    rho={}
    for x,c in sorted(m.items()):
        rho[x]=min(O,cut/(x*c))
        cut-=x*c*rho[x]
    thin=[]
    for l in laws:
        d=Counter({x:w*rho[x] for x,w in l.items() if x and rho[x]})
        if sum(d.values())<1:
            d[Z]=1-sum(d.values())
        thin.append(d)
    assert sum(atoms(thin).values())==H
    total["arrays"]+=1
    total["split"]+=any(0<r<1 for r in rho.values())
    raw=list(events(laws))
    retained=list(events(thin))
    expected=Z
    for vec,w in raw:
        mm=Counter(x for x in vec if x)
        p=dual(mm)
        assert floor(p)==max_integer([(x,O) for x in vec if x])
        expected+=w*p
        total["sample LPs"]+=1
    md={}
    A=B=C=E=Z
    prices=slopes(m)
    for z,dz in prices:
        p,_,sat=profile(raw,z)
        p0,K,_=profile(retained,z)
        md[z]=moments(thin,z)
        pm,q,t,v=md[z]
        assert p0==pm and 0<=min(1,p)-sat<=K
        assert p0*p0<=H*q and z*q<=p0<=1
        assert v<=q-p0*p0/n
        A+=dz*min(p,1)
        B+=dz*sat
        C+=dz*p0
        E+=dz*K
        total["price profiles"]+=1
    assert A==C==H and B==expected and H-expected<=E
    for z0,_ in prices:
        p,q,_,_=md[z0]
        if not p:
            continue
        e=1-z0*q/p
        assert 0<=e<=1 and z0*p<=p*p/q<=H
        for z,_ in prices:
            if z>z0:
                pp=md[z][0]
                assert e*p>=(1-z0/z)*pp
                if e<=F(1,4) and pp>F(1,2):
                    assert z-z0<=4*e*z0
        for clip,_ in prices:
            if clip>z0:
                continue
            # Delete sizes above 1/clip. Integrate both moment surpluses.
            Q=T=Z
            for z,dz in prices:
                if z>z0:
                    break
                u,v,t,var=md[max(z,clip)]
                Q+=dz*(v-q)
                T+=dz*t
                assert var<=v-p*p/n
            assert 0<=Q<=1-p and T<=q+(1-p)/clip
            total["endpoint clips"]+=1


def unit():
    total=Counter()
    xs=(Z,F(1,6),F(1,2),F(3,4),F(3,2))
    fixtures=[{x:F(pair.count(x),2) for x in set(pair)} for pair in rows(xs,2)]
    fixtures += [{F(1,6):F(1,5),F(1,2):F(2,5),F(3,2):F(2,5)},
                 {Z:F(2,9),F(3,4):F(1,9),F(3,2):F(2,3)}]
    for n in (1,2,3):
        for laws in rows(fixtures,n):
            inspect(laws,total)
    print("unit",sorted(total.items()))


def bounded():
    # Conditional thinning at R, including ties in W/R at different rewards.
    support=((Z,Z),(F(1,4),F(1,2)),(F(1,3),F(2,3)),
             (F(1,2),F(1,3)),(F(2,3),O),(F(3,2),O))
    tests=checks=0
    for n in range(1,6):
        for pairs in rows(support,n):
            measure=Counter(); laws=[]
            for x,u in pairs:
                law=Counter()
                if u:
                    measure[x/u]+=u
                    law[x/u]+=u
                if u<1:
                    law[Z]=1-u
                laws.append(law)
            assert atoms(laws)==measure
            v=dual(measure)
            p=max_integer(pairs)
            assert p<=v<=p+1
            new=list(events(laws))
            value=Z
            for z,dz in slopes(measure):
                mass=sum(x for x,u in pairs if u and z*x<=u)
                pm,right,sat=profile(new,z)
                assert mass==pm and sat<=min(1,mass)
                value+=dz*min(1,mass)
                checks+=1
            assert value==v
            tests+=1
    print("bounded rewards: joint states",tests,"conditional prices",checks)


def finite():
    tests=0
    for n in range(1,31):
        for j in range(1,2*n+1):
            H=F(j,2); k=min(H,F(n,2))
            e=F(1,n**3); w=(1-(H-k)*e)/k
            law=Counter()
            law[w]+=k/n
            if H>k:
                law[e]+=(H-k)/n
            if H<n:
                law[Z]+=1-H/n
            assert dual(atoms([law]*n))==H and 0<=1/w-k<=F(1,n)
            a=k/n
            loss=sum(comb(n,x)*a**x*(1-a)**(n-x)*positive(k-x) for x in range(n+1))
            # Binomial shortfall telescopes to a single boundary mass.
            t=floor(k)
            point=comb(n-1,t)*a**t*(1-a)**(n-1-t)
            assert loss==k*(1-a)*point
            tests+=1
    print("finite lower constructions and binomial identities",tests)


if __name__=="__main__":
    unit()
    bounded()
    finite()

