"""Exact finite diagnostics for the additive lattice theorem.
Python 3.10+, standard library only. No downloaded tables or random inputs.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cache
from itertools import combinations, permutations, product
from math import factorial

if not __debug__:
    raise SystemExit("assertions must be enabled")

def compositions(n,a):
    for cuts in combinations(range(1,n),a-1):
        yield tuple(y-x for x,y in zip((0,)+cuts,cuts+(n,)))

@cache
def axis(edges,items,reverse):
    # All orders of the slots in each run. Name repeated occurrences in
    # increasing first-axis order, so first-axis words need no permutations
    # of the different copies of the same edge. No symmetry quotient otherwise.
    rows=[]
    for row in range(max(e[reverse] for e in edges)+1):
        here=tuple(i for i,e in enumerate(edges) if e[reverse]==row)
        if not here: return ()
        slots=tuple(s for i in here for s in items[i])
        if reverse:
            rows.append(tuple(permutations(slots)))
        else:
            rows.append(tuple(p for p in permutations(slots)
                              if all(tuple(x for x in p if x in items[i])==items[i] for i in here)))
    return tuple(product(*rows))

def trees(cost):
    weights=Counter(); types=0
    for a in range(1,cost+1):
        for v in range(1,a+1):
            w=a+1-v
            for edges in combinations(product(range(v),range(w)),a):
                linked={0}
                for _ in range(a):
                    for i,j in edges:
                        if i in linked or v+j in linked:
                            linked.update([i,v+j])
                if len(linked)!=a+1: continue
                # A connected graph with a edges and a+1 vertices is a tree.
                for sizes in compositions(cost,a):
                    items=tuple(tuple((i,j) for j in range(n+1)) for i,n in enumerate(sizes))
                    X=axis(edges,items,0);Y=axis(edges,items,1)
                    for x,y in product(X,Y):
                        # Group choices by their induced mark order at every run.
                        # A group is active iff it uses every slot. Its size counts
                        # both the allowed choices and the possible active markings.
                        tests=defaultdict(list)
                        for choice in product(*items):
                            local=tuple(tuple(s[0] for s in run if s in choice) for run in x+y)
                            tests[local].append(choice)
                        for group in tests.values():
                            if len({s for z in group for s in z})<a+cost: continue
                            d=len(group)
                            assert 2<=d<=2**cost
                            weights[d]+=F(d,factorial(v)*factorial(w))
                            types+=d
    return types,weights

def short_scale():
    # For every selected permutation and every pair of insertion ranks,
    # compare literal pattern-preserving swaps with the spacing rectangles.
    perms=placements=success=ambiguous=non_direct=0
    for k in range(1,7):
        for pi in permutations(range(k)):
            perms+=1
            tab={}
            for gx,gy in product(range(k+1),repeat=2):
                host=[2*z for z in pi]
                host.insert(gx,2*gy-1)
                actual=[]
                for i in range(k):
                    drop=i+int(i>=gx)
                    a=host[:drop]+host[drop+1:]
                    rank={v:j for j,v in enumerate(sorted(a))}
                    if tuple(rank[v] for v in a)==pi:
                        # Keeping all other arrows fixed is stronger than keeping
                        # those points in the mask. Exclude rank-shifting moves.
                        if a[i]==2*gy-1:actual.append(i)
                        else:non_direct+=1
                predicted=[i for i in range(k) if gx in (i,i+1) and gy in (pi[i],pi[i]+1)]
                assert actual==predicted and len(actual)<=2
                if actual: tab[gx,gy]=len(actual)
                placements+=1
                success+=len(actual)
                ambiguous+=int(len(actual)>1)
            assert sum(tab.values())==4*k
            # Two fresh targets in a common gap can be ordered both ways.
            literal=sum(h*j*(1+(x==u))*(1+(y==v))
                        for (x,y),h in tab.items() for (u,v),j in tab.items())
            def overlap(i,j):return max(0,2-abs(i-j))
            formula=sum((4+overlap(i,j))*(4+overlap(pi[i],pi[j]))
                        for i in range(k) for j in range(k))
            assert literal==formula
    print("spacing: permutations, gap pairs, direct swaps, ambiguous pairs, nondirect masks:",
          perms,placements,success,ambiguous,non_direct)

def vec(d):
    x=y=0
    for p,(u,v) in [(2,(2,0)),(3,(0,3)),(5,(1,1))]:
        while d%p==0:
            d//=p
            x+=u;y+=v
    assert d==1
    return x,y

def total(rows,W):
    return tuple(sum(q*u[i] for u,q in zip(rows,W)) for i in (0,1))

def lattice(weights):
    jumps=sorted(weights)
    assert jumps==[(1,2),(2,3),(2,4),(3,4),(3,5),(3,6),(3,8)]
    # Representatives varied by arbitrary lower charges.
    probes=relations=0
    for h,r,s in product(range(-1,2),range(-2,3),range(-2,3)):
        U=((2,0),(2*h,3),(1+2*r,1+3*s))
        def lift(z):
            x,y=z
            t=(3*x+4*y)%6 # t=x mod 2, t=y mod 3
            assert (x-t)%2==(y-t)%3==0
            q=(y-U[2][1]*t)//3
            p=(x-U[2][0]*t)//2-h*q
            assert total(U,(p,q,t))==z
            return p,q,t
        # The third jump lifts the whole order-six quotient, not just the
        # real span. For earlier lattices solve with no later charges.
        for x,y in product(range(-7,8),repeat=2):
            p,q,t=lift((x,y))
            assert (t==0)==(x%2==0 and y%3==0)
            assert max(abs(p),abs(q),abs(t))<=30*(abs(x)+abs(y))
            probes+=1
        A=Counter()
        carry=[]
        for (b,d),weight in sorted(weights.items()):
            x,y=vec(d)
            new=(b==1 and (x,y)!=(0,0)) or (b==2 and (x%2 or y)) or (b==3 and (x%2 or y%3))
            if new:
                A[b]+=weight
                x-=U[b-1][0];y-=U[b-1][1]
            p,q,t=lift((x,y))
            assert not any((p,q,t)[b-1:])
            carry.append((p,q,t))
        assert A=={1:4,2:42,3:320}
        # Vary the lifted representative and the split/augmented arrivals.
        for N in product(range(2),repeat=7):
            Np=(N[0],N[1],N[4])
            M=tuple((2*N[i]+N[3+i])%3 for i in range(3))
            ac=tuple(Np[i]-M[i]+sum(v[i]*c for v,c in zip(carry,N)) for i in range(3))
            original=total([vec(d) for b,d in jumps],N)
            target=total(U,M)
            assert total(U,ac)==tuple(x-y for x,y in zip(original,target))
            relations+=1
        # A synthetic exact mean correction, allowing genuinely nonprimitive jumps.
        rates=[F(400)+F(h,7),F(42)+F(r,11),F(8,25)]
        mu=total(U,rates)
        lam3=F(8,25)
        lam2=(mu[1]-U[2][1]*lam3)/3
        lam1=(mu[0]-U[2][0]*lam3-2*h*lam2)/2
        assert [lam1,lam2,lam3]==rates
    print("index-six lattice lifts, Poisson carry identities:",probes,relations)
    U=((2,0),(0,3),(1,1))
    blocks=(4,3,3)
    box=Counter(total(U,t) for t in product(*(range(-j,j+1) for j in blocks)))
    assert max(box.values())>1
    tests=0
    for a in product(range(-3,4),repeat=3):
        x,y=total(U,a)
        common=sum(min(c,box[p-x,q-y]) for (p,q),c in box.items())
        tv=1-F(common,sum(box.values()))
        assert tv<=sum(F(abs(z),2*h+1) for h,z in zip(blocks,a))
        tests+=1
    print("noninjective smoothing: lattice atoms, shifts:",len(box),tests)

if __name__=="__main__":
    weights={}
    for b,expected in enumerate([(4,{2:4}),(130,{3:42,4:32}),(7360,{4:480,5:320,6:864,8:384})],1):
        n,V=trees(b)
        assert (n,V)==expected
        print("cost",b,"marked trees",n,"factor weights",[(d,int(q)) for d,q in sorted(V.items())])
        for d,w in V.items():weights[b,d]=w
    short_scale()
    lattice(weights)
    print("PASS")
