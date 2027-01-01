#!/usr/bin/env python3
"""Exact rational Schur and two-label domination diagnostics; Python stdlib only."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
import json

def graphs(n):
    edge_list=list(combinations(range(n),2))
    for bits in range(1<<len(edge_list)):
        nbr=[0]*n
        for j,(v,w) in enumerate(edge_list):
            if bits>>j&1:
                nbr[v]|=1<<w
                nbr[w]|=1<<v
        seen=1
        while True:
            grown=seen
            for v in range(n):
                if seen>>v&1: grown|=nbr[v]
            if grown==seen: break
            seen=grown
        if seen==(1<<n)-1: yield nbr

def vertices(x,n): return [v for v in range(n) if x>>v&1]
def occupancy(x,nbr,v): return (x&nbr[v]).bit_count()
def indep(x,nbr):
    return all(not (x>>v&1 and x&k) for v,k in enumerate(nbr))

def verify(nbr,phi):
    n=len(nbr)
    states=range(1,1<<n)
    independent=[x for x in states if indep(x,nbr)]
    transient=[x for x in states if not indep(x,nbr)]
    d0={x:sum(phi(occupancy(x,nbr,v)) for v in vertices(x,n)) for x in transient}
    d1={x:sum(phi(occupancy(x,nbr,v)) for v in range(n) if not x>>v&1) for x in independent}
    fact={}
    for x in independent:
        fact[x]={x|(1<<v):phi(occupancy(x,nbr,v)) for v in range(n) if not x>>v&1 and occupancy(x,nbr,v)}
    counts={"entries":0,"killing_destinations":0,"pair_local_bounds":0,"absorption_rows":0,"star_outcomes":0}
    @lru_cache(None)
    def absorb(a):
        if indep(a,nbr): return {a:F(1)}
        p={}
        for v in vertices(a,n):
            d=phi(occupancy(a,nbr,v))
            if d:
                for t,w in absorb(a^(1<<v)).items():
                    p[t]=p.get(t,F(0))+F(d,d0[a])*w
        assert sum(p.values())==1
        return p
    for x in independent:
        krow={}
        for a,mrate in fact[x].items():
            v=(a^x).bit_length()-1
            leaves=vertices(x&nbr[v],n)
            m=len(leaves)
            expected={}
            surv=F(1)
            for r in range(m):
                j=m-r
                pr=surv*F(phi(j),phi(j)+j)
                choices=list(combinations(leaves,r))
                for deleted in choices:
                    t=x^sum(1<<w for w in deleted)
                    expected[t]=pr/len(choices)
                surv*=F(j,phi(j)+j)
            t=(x^(x&nbr[v]))|(1<<v)
            expected[t]=surv
            actual=absorb(a)
            assert expected==actual,(nbr,x,a,expected,actual)
            counts['star_outcomes']+=len(expected)
            for y,p in actual.items(): krow[y]=krow.get(y,F(0))+mrate*p
            krow[x]=krow.get(x,F(0))-mrate
        assert sum(krow.values())==0
        counts['absorption_rows']+=1
        for y in independent:
            schur=F(d1[x] if x==y else 0)
            for a in fact[x].keys()&fact[y].keys():
                schur-=F(fact[x][a]*fact[y][a],d0[a])
            if x==y:
                expected=F(0)
                for v in range(n):
                    if not x>>v&1:
                        m=occupancy(x,nbr,v)
                        if m:
                            expected+=F(m*phi(m),phi(m)+m)
                            if m>=2: counts["killing_destinations"]+=1
            else:
                diff=x^y
                moved=vertices(diff,n)
                expected=-F(1,2) if len(moved)==2 and x.bit_count()==y.bit_count() and nbr[moved[0]]>>moved[1]&1 else F(0)
            assert schur==expected,(nbr,x,y,schur,expected)
            if x.bit_count()==y.bit_count(): assert krow.get(y,0)==-schur
            elif y.bit_count()>x.bit_count(): assert krow.get(y,0)==0
            counts["entries"]+=1
        if x.bit_count()>=2:
            for pair in combinations(vertices(x,n),2):
                b=(1<<pair[0])|(1<<pair[1])
                for v in range(n):
                    if x>>v&1: continue
                    m=occupancy(x,nbr,v)
                    mp=occupancy(b,nbr,v)
                    if m>=2 and mp:
                        pair_cost=F(1,2) if mp==1 else F(2*phi(2),phi(2)+2)
                        assert F(m*phi(m),phi(m)+m)>=pair_cost
                        counts["pair_local_bounds"]+=1
    return counts

def main():
    laws={"indicator":lambda m:int(m>0),"count":lambda m:m,"quadratic":lambda m:m*m}
    report={"connected_graphs":{},"laws":{}}
    for law in laws: report["laws"][law]={"entries":0,"killing_destinations":0,"pair_local_bounds":0,"absorption_rows":0,"star_outcomes":0}
    for n in range(2,6):
        report["connected_graphs"][str(n)]=0
        for nbr in graphs(n):
            report["connected_graphs"][str(n)]+=1
            for law,phi in laws.items():
                counters=verify(nbr,phi)
                for tag,c in counters.items(): report["laws"][law][tag]+=c
    print(json.dumps(report,indent=2,sort_keys=True))
if __name__=="__main__": main()
