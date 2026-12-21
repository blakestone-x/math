"""Finite graph tests for finite-placement.md. Requires NumPy, g++ and Python 3.10+."""
from collections import defaultdict
from fractions import Fraction as Fr
from itertools import combinations, product
from math import exp, log, pi, e, sqrt
from pathlib import Path
import subprocess
import tempfile

import numpy as np


def extend(law, x, reverse=False):
    # Reachable depths in decreasing order. Reverse uses all suffix vertices.
    out = defaultdict(Fr)
    for state, prob in law.items():
        mass = prob
        for depth in state:
            child = tuple(sorted(state+(depth+1,), reverse=True))
            out[child] += mass*x
            mass *= 1-x
        out[state+(0,) if reverse else state] += mass
    return out


def profile(ps, reverse=False):
    if reverse:
        assert len(set(ps)) <= 1
    law = {() if reverse else (0,): Fr(1)}
    for x in ps:
        law = extend(law, x, reverse)
    assert sum(law.values()) == 1
    return law


def tails(ps):
    v = profile(ps)
    return [sum(w for row,w in v.items() if row[0]>=h) for h in range(1,len(ps)+1)]


def brute(ns, d=10):
    # Direct independent-edge integer enumeration, separate from all rank laws.
    edges = list(combinations(range(len(ns)+1), 2))
    mass = [0]*(len(ns)+1)
    for mask in range(1<<len(edges)):
        w = 1
        cols = [0]+[-1]*len(ns)
        for j,(u,v) in enumerate(edges):
            if (mask>>j)&1:
                w *= ns[v-1]
                if cols[u]>=0:
                    cols[v] = max(cols[v], cols[u]+1)
            else:
                w *= d-ns[v-1]
        mass[max(cols)] += w
    assert sum(mass) == d**len(edges)
    return [Fr(sum(mass[j:]),sum(mass)) for j in range(1,len(mass))]


def product_all(values):
    result=Fr(1)
    for x in values: result*=x
    return result


def count_checks():
    old=brute([9,9,9,5,5])
    new=brute([9,9,5,5,9])
    assert new[1]<old[1] and new[3]>old[3]
    assert sum(new)-sum(old)==Fr('0.013287346875')
    small=brute([2,2,2,1,1])
    changed=brute([2,2,1,1,2])
    assert sum(changed)-sum(small)==Fr('-0.00003750216704')
    for word in [[9,9,9,5,5],[9,9,5,5,9],[2,2,2,1,1],[2,2,1,1,2]]:
        assert tails(tuple(Fr(i,10) for i in word)) == (
            {(9,9,9,5,5):old,(9,9,5,5,9):new,(2,2,2,1,1):small,(2,2,1,1,2):changed}[tuple(word)])
    print('Independent edge enumeration: 4 six-vertex laws, 32768 graphs per law.')
    print('Split minus front mean, exactly +0.013287346875 and -0.00003750216704.')
    p,q=Fr(3,4),Fr(1,4)
    cases=0
    for n in range(2,8):
        for ps in product([p,q],repeat=n):
            survival=tails(ps)
            two=1-product_all(1-x+x*product_all(1-y for y in ps[j+1:])
                              for j,x in enumerate(ps))
            near=product_all(ps)*(1+sum((1-x)/x for x in ps)+sum(
                (1-ps[i])*(1-ps[i+1]) for i in range(1,n-1)))
            assert survival[1]==two and survival[-2]==near
            cases+=1
    print('Exactly checked two extreme thresholds on',cases,'arrival sequences.')
    P,Q=Fr(9,10),Fr(8,10)
    before=tails((Q,)*4+(P,)+(Q,)*5)
    after=tails((Q,)*5+(P,)+(Q,)*4)
    assert after[6]>before[6] and after[1]<before[1]
    print('Centered adjacent swap of one head: opposite signs at thresholds 2 and 7.')


def cut_checks():
    q=Fr(1,4); p=Fr(3,4); s=1-q
    checks=0
    for b in range(1,7):
        old=tails((q,)*b)+[Fr(0)]
        first=tails((p,)+(q,)*b)
        for m in range(b+1):
            left = profile((q,)*m)
            right = profile((q,)*(b-m), True)
            middle = tails((q,)*m+(p,)+(q,)*(b-m))
            for h in range(1,b+2):
                miss=Fr(0)
                coeff=[Fr(0)]*(m+1)
                for L,pl in left.items():
                    if L[0]>=h:continue
                    for R,pr in right.items():
                        pairs=sum(x+1+y>=h for x in L for y in R)
                        w=pl*pr*s**pairs
                        miss+=w
                        for i,d in enumerate(L):
                            f=1 if d+1>=h else 1-s**sum(d+2+y>=h for y in R)
                            coeff[i]+=w*f
                def gain(z):
                    return z*sum(v*(1-z)**i for i,v in enumerate(coeff))
                assert 1-miss==old[h-1]
                assert gain(p)==middle[h-1]-old[h-1]
                assert p*gain(q)==q*(first[h-1]-old[h-1])
                assert (middle[h-1]<first[h-1]) == (m>0 and 2<=h<=b)
                checks+=1
    print('Cut identity, rank polynomial and strict one-head criterion:',checks,'exact cases.')


def packet_bound(k,p,q):
    # Nonnegative arithmetic in fixed point with downward rounding. The final
    # complement is an upper bound on the probability of any unmatched packet.
    r=1
    while (1-q)**r > 1-p: r+=1
    s=1-q
    assert s**r<=1-p<s**(r-1)
    rnd=10**26
    def floor(x):return (x.numerator*rnd)//x.denominator
    def mul(x,y):return x*y//rnd
    stay=[floor(s**(r*m)) for m in range(1,k+1)]
    reach=[]
    no=1-s**r
    orig=[floor(p*(1-p)**i) for i in range(k)]
    ranks=[floor(no*s**i) for i in range(k)]
    for m in range(1,k+1):
        x=floor(s**(m*(r-1)))
        reach.append(sum(min(orig[i],mul(ranks[i],x)) for i in range(m)))
    dp=[rnd]
    for _ in range(k):
        new=[0]*(len(dp)+1)
        for i,v in enumerate(dp):
            new[i]+=mul(stay[i],v)
            new[i+1]+=mul(reach[i],v)
        dp=new
    assert 0<=sum(dp)<=rnd
    upper=((rnd-sum(dp))*10**6+rnd-1)//rnd
    return r,upper


def midpoint(a,b,nm):
    # The conditional excursion midpoint density on (0,b) is the square of
    # the killed kernel entrance profile, up to normalization.
    j=np.arange(1,nm+1,dtype=float)
    v=j*np.exp(-(j**2-1)*(pi/(2*b))**2)
    u=a/b
    ans=u*(np.sinc(u*(j[:,None]-j))-np.sinc(u*(j[:,None]+j)))
    return float((v@ans@v)/(v@v))


def settings():
    for k in [5,18,38]:
        yield k,15000-40*k,Fr(8,100),Fr(2,1000),1200
    for T,reps in [(32,2000),(72,1200),(128,500),(200,180)]:
        k=round(2*exp(.188*sqrt(e*T)))
        b=2*round((T-2)*exp(.36*sqrt(e*T))/2)
        yield k,b,Fr(2,k),Fr(T-2,b),reps


def simulate():
    params=list(settings())
    print('Finite packet coupling. Last column is an upper bound rounded up.')
    print('n k q-heads-per-p-head max_reversal_probability')
    for k,b,p,q,reps in params:
        r,upper=packet_bound(k,p,q)
        print(1+k+b,k,r,f'{upper//10**6}.{upper%10**6:06}')
    data=''.join(f'{k} {b} {float(p):.17g} {float(q):.17g} {reps}\n' for k,b,p,q,reps in params)
    with tempfile.TemporaryDirectory() as folder:
        exe=Path(folder)/'layers'
        src=Path(__file__).with_name('layers.cpp')
        subprocess.run(['g++','-std=c++17','-O3',str(src),'-o',str(exe)],check=True)
        logged=subprocess.run([str(exe)],input=data,capture_output=True,text=True,check=True)
    rows=np.fromstring(logged.stdout,sep=' ').reshape(-1,8)
    assert len(rows)==sum(c[-1] for c in params) and np.isfinite(rows).all()
    detail=[]
    print('Conditional simulations. Each estimate in parentheses gives one cluster SE.')
    print('T n width clusters start_gain middle_gain loss limit_formula')
    for k,b,p,q,n in params:
        base,front,mid,wp,wq,xf,xm,second_base=rows[:n].T
        rows=rows[n:]
        assert np.all(front>=-1e-8) and np.all(mid>=-1e-8)
        assert np.all(wp>=0) and np.all(wp<=wq+1e-8)
        t=float(k*p+b*q);w=float(k*p)
        p,q=float(p),float(q)
        a0=log(1/p)/sqrt(e*t);b0=log(1/q)/sqrt(e*t)
        prob=midpoint(a0,b0,32)
        assert abs(prob-midpoint(a0,b0,64))<1e-12
        def loss(u):return -log(prob+(1-prob)*exp(-e*u))
        def show(z):return f'{z.mean():.4f}({z.std(ddof=1)/sqrt(n):.4f})'
        print(f'{t:g} {1+k+b} {w:g} {n}',show(front),show(mid),show(front-mid),f'{loss(w):.4f}')
        ratio=wp.mean()/wq.mean()
        ratio_se=(wp-ratio*wq).std(ddof=1)/sqrt(n)/wq.mean()
        detail.append((1+k+b,show(wq),show(wp),f'{ratio:.4f}({ratio_se:.4f})',f'{prob:.4f}',
                       show(xf-xm),f'{(loss(w+p)-loss(w))/p:.4f}',show(base-second_base)))
    print('n initial_start_slope initial_mid_slope ratio excursion_fraction final_slope_gap')
    print('  formula_difference_quotient baseline_difference')
    for row in detail:print(*row)
    print('Last model comparison is exploratory. No uniform finite-size rate assumed.')


if __name__=='__main__':
    if not __debug__:raise SystemExit('Assertions must be enabled')
    count_checks()
    cut_checks()
    simulate()
