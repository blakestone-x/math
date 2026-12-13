"""Finite checks for the growing-shell argument, not an asymptotic proof.
We use a 12-ray group, encoding squared lengths as a+b*sqrt(3).
Small fixtures take the trim parameters tau and delta independently; the
prescribed asymptotic parameters are checked separately by exponent algebra.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement as cwr


T=12
cos2=[(2,0),(0,1),(1,0),(0,0),(-1,0),(0,-1),
      (-2,0),(0,-1),(-1,0),(0,0),(1,0),(0,1)]
report=Counter()

def sq(i,j,u):
    a,b=cos2[u%T]
    x,y=i+1,j+1
    return x*x+y*y-a*x*y,-b*x*y

def dif(A,B):
    return {(a-b)%T for a in A for b in B}

def full_gate(A,B,U,V,two):
    # U,V are retained subsets, while both pin sets are untrimmed.
    if 4*two >= 3*min(len(U),len(V)):
        return
    for X,Y in [(U,B),(V,A)]:
        for s in dif(Y,Y):
            starts={x for x in X if (x+s)%T in X}
            assert len(starts)>=2*len(X)-2*two
            assert 2*len(starts)>len(X)
    H=dif(U,U)
    assert H==dif(A,A)==dif(V,V)==dif(B,B)==dif(H,H)
    assert 2*min(len(U),len(V))>len(H)
    assert all((2*(a-b))%T in H for a in A for b in B)
    report['full-group implications']+=1

def case(sets,tau,delta):
    k=len(sets)
    pop=list(map(len,sets))
    n=sum(pop)
    ids=range(k)
    labels=list(cwr(ids,2))
    oriented={(i,j):Counter((a-b)%T for a in sets[i] for b in sets[j])
              for i in ids for j in ids}
    popular={ij:{t for t,c in ct.items() if c>=tau}
             for ij,ct in oriented.items()}
    weights={}
    lows={}
    for i,j in labels:
        w,l=Counter(),Counter()
        for t,r in oriented[i,j].items():
            z=sq(i,j,t)
            w[z]+=r
            if r<tau:
                l[z]+=r
        assert sum(w.values())==pop[i]*pop[j]
        assert all(x<=2*tau for x in l.values())
        weights[i,j]=w
        lows[i,j]=l
    S=sum(sum(l.values()) for l in lows.values())
    D0=len(set().union(*(w.keys() for w in weights.values())))
    collision=0
    for x,y in combinations(labels,2):
        i,j=x
        a,b=y
        w,v=weights[x],weights[y]
        expected=sum(w[z]*v[z] for z in w.keys()&v.keys())
        # Count point-shift incidence from the original Cartesian factors.
        actual=sum(sq(i,j,u-q)==sq(a,b,vv-p)
                   for u in sets[i] for vv in sets[a]
                   for q in sets[j] for p in sets[b])
        assert actual==expected
        collision+=2*actual
        report['different-label incidence tests']+=1
    assert S*S<=D0*(2*tau*S+collision)
    Fh=[sum(r for i in ids for r in oriented[i,j].values() if r<tau)
        for j in ids]
    assert sum(Fh)<=2*S
    Q=[]
    size=0
    for j in sorted(ids,key=pop.__getitem__):
        Q.append(j)
        size+=pop[j]
        if size>=delta*n:break
    if size>delta*n: report['overshooting quantiles']+=1
    h=min(Q,key=lambda j:F(Fh[j],pop[j]))
    mh=pop[h]
    assert delta*n*Fh[h]<=2*S*mh
    held=[i for i in ids if pop[i]>=mh]
    assert sum(pop[i] for i in ids if i not in held)<delta*n
    trim=[]
    for i in ids:
        U={u for u in sets[i] if i in held and
           2*sum((u-w)%T in popular[i,h] for w in sets[h])>=mh}
        trim.append(U)
    assert n-sum(map(len,trim))<=delta*n+F(2*Fh[h],mh)
    assert sum(len(popular[i,h]) for i in held)*tau<=n*mh
    if any(0<len(trim[i])<pop[i] for i in ids): report['partial targets']+=1
    if any(not U for U in trim): report['empty targets']+=1
    chosen={}
    for i,j in labels:
        lists=[]
        for a,b in sorted({(i,j),(j,i)}):
            for v in sorted(sets[b]):
                L={sq(a,b,u-v):u for u in sorted(trim[a])}
                lists.append((L,a,v))
        best=max(cwr(lists,2),key=lambda xy:len(xy[0][0].keys()|xy[1][0].keys()))
        V=len(best[0][0].keys()|best[1][0].keys())
        assert 2*V>=max(len(trim[i]),len(trim[j]))
        if i!=j: full_gate(sets[i],sets[j],trim[i],trim[j],V)
        chosen[i,j]=best
    for label,other in combinations(labels,2):
        for W,i,v in chosen[label]:
            for Z,j,u in chosen[other]:
                used=set()
                for z in W.keys()&Z.keys():
                    # Pin angles need not be among the retained targets.
                    inc={((W[z]-s)%T,(Z[z]-t)%T,(s-v)%T,(t-u)%T)
                         for s in sets[h] for t in sets[h]
                         if (W[z]-s)%T in popular[i,h]
                         and (Z[z]-t)%T in popular[j,h]}
                    assert 4*len(inc)>=mh*mh and not used&inc
                    assert all(sq(*label,p+x)==sq(*other,q+y)==z for p,q,x,y in inc)
                    used.update(inc)
                    report['popular-shift injections']+=1
    report['finite cases']+=1

def powers():
    # Exponent vectors of k and eta; N=k^7 eta^(-6).
    def terms(a,b,c):
        return F(a+7*b),F(c-6*b)
    assert terms(F(7,6),F(-1,6),0)==(0,1)
    assert terms(F(3,2),F(-1,2),0)==(-2,3)
    assert terms(F(7,3),F(-1,3),F(-4,3))==(0,F(2,3))
    assert terms(3,-1,-2)==(-4,4)
    assert terms(5,-1,0)==(-2,6)
    print('normalized powers and downstream absorption: PASS')

if __name__=='__main__':
    seed=2053
    def draw(mod):
        global seed
        seed=seed*48271%2147483647
        return seed%mod
    def sample():
        pool=list(range(T))
        return {pool.pop(draw(len(pool))) for _ in range(1+draw(T))}
    for j in range(96):
        k=2+draw(4)
        sets=[sample() for i in range(k)]
        case(sets,F(1+j%7),F(1,2+j%4))
    for h in [3,4,6,12]:
        H=set(range(0,T,T//h))
        H2={(u+(T//h)//2)%T for u in H}
        for t in [1,2,3]:
            case([H,H,H2],F(t),F(1,4))
    # One off-grid *pin* defeats the test that would pass on trimmed pins.
    E=set(range(0,T,2))
    def max_two(B):
        data=[{sq(0,1,u-v) for u in E} for v in B]
        return max(len(x|y) for x,y in cwr(data,2))
    assert max_two(E)==4 and max_two(E|{1})>4
    assert all(report[x]>0 for x in ('partial targets','empty targets',
                'overshooting quantiles','full-group implications','popular-shift injections'))
    for key in sorted(report):
        print(key+':',report[key])
    print('full-pin outlier sensitivity: PASS')
    powers()
