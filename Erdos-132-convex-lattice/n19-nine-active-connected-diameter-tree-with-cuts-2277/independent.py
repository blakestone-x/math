"""Independent finite checks for the 2277 audit (not a geometric search)."""
from itertools import combinations,product
from collections import Counter
from fractions import Fraction as F
from math import comb

def splits(n,z):
    if z==1:
        yield (n,);return
    for t in range(n+1):
        for rest in splits(n-t,z-1):
            yield (t,)+rest
def path_test():
    count=edges=missing=angles=0
    for r in range(6,10):
        for doses in splits(9-r,r-2):
            count+=1
            adj={v:set() for v in range(1,10)}
            graph=[(i,i+1) for i in range(1,r)]
            j=r
            for i,t in enumerate(doses,2):
                for _ in range(t):
                    j+=1;graph.append((i,j))
            for a,b in graph:
                adj[a].add(b);adj[b].add(a)
            for a,b in graph:
                edges+=1
                avoid={a,b}|adj[a]|adj[b]
                exists=any(i not in avoid and i+1 not in avoid for i in range(1,r))
                assert exists or (r==6 and (a,b)==(3,4))
                if not exists:missing+=1
            slots=sum(sum(len(adj[z])>1 for z in ns)
                      for p,ns in adj.items()
                      if any(len(adj[z])==1 for z in ns))
            v=sum(t>0 for t in doses[1:-1])
            assert slots==2+2*v
            assert sum(max(0,sum(len(adj[z])==1 for z in ns)-1)
                       for ns in adj.values())==9-r-v
            H=[*range(1,r+1,2),'a',*range(2,r+1,2),'b']
            for pivot in range(2,r):
                before,after=('b','a') if pivot%2 else ('a','b')
                for pm,C in [(-1,before),(1,after)]:
                    t=pivot+2*pm
                    if t not in adj or t>r:
                        assert pivot in (2,r-1);continue
                    u=pivot+pm
                    seq=H[H.index(u)+1:]+H[:H.index(u)]
                    coords=[seq.index(x) for x in (C,t,pivot)]
                    angles+=1
                    assert coords==sorted(coords,reverse=pm==1)
    print('split paths, diameter witness checks, central misses, directed turn tests',count,edges,missing,angles)

def ledger():
    # Enumerate actual counts of missing turns, arms and noncut singles.
    cases=Counter()
    for r in range(6,10):
        for i,c,g,bj in product(range(9),range(2,11),range(1,6),range(8)):
            singles=10-i-c-bj
            if singles<0 or bj>r-2 or c<2*g:continue
            for arms in range(5):
                for e in range(r-2):
                    if arms+e+c-g+2*bj+singles<20:continue
                    cases[r]+=1
                    b=10-i
                    if r==6:
                        assert (e,bj,i,arms)==(3,4,0,4)
                        assert 3+b-c+b-1<=20
                        continue
                    assert i<=3 and 9-r+b-1+3*i+(i==3)<20
                    assert (9-r)*3+10+30-b-3<40
                    for v in range(10-r):
                        for attached in range(singles+1):
                            for components in range(1,b+1):
                                mixed=attached+bj
                                target=9-r-v+mixed+b-components+3*i+(i==3)
                                if target<20:continue
                                paid=min((2 if v else 1)*attached,2+2*v)
                                occupied=2*(singles-attached)+(2 if c==2 else 4)+paid
                                assert 2*bj-2*components>occupied
    print('exact arm and turn ledger counts',sorted(cases.items()))

def interval():
    m=F(4,25)
    assert F(2,3)**2<3 and F(1732,1000)**2<3
    a=F(355,113)/18+(2/F('1.732')-F(1,2))*m/3
    assert a<F('0.21')
    # kappa acute with sin(kappa)<= m*zeta, so cos(kappa/2)>.99
    assert 1-(m*a)**2>F('.99')**2
    root=F('.916')
    assert root**2<1-m
    u=F('1.14')/root+a/F('.99')
    assert u<F('1.46') and (4*a*u)**2<3
    assert 2*(F('.8')*F('.99'))-F('1.174')*F('.1962')/2>1
    print('independent bounds zeta<.21, PT<1.46m; central clearance OK')

path_test()
ledger()
interval()
