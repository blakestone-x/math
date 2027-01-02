#!/usr/bin/env python3
"""Exact diagnostic: antisymmetrizer scalar and all pairings through d=5."""
import itertools, math, json

def pairings(seq):
    if not seq:
        yield ()
        return
    a=seq[0]
    for j in range(1,len(seq)):
        b=seq[j]
        for tail in pairings(seq[1:j]+seq[j+1:]):
            yield ((a,b),)+tail

def sign(p):
    return -1 if sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))%2 else 1

def q_functional(P,d,ps):
    # C applied to a cross-matching monomial = d! sign(rho) Delta.
    # Return the scalar divided by d!. Internal matching monomials cancel.
    acc=0
    for mask in range(1<<d):
        rows=tuple(pair[(mask>>i)&1] for i,pair in enumerate(P))
        cols=tuple(pair[1-((mask>>i)&1)] for i,pair in enumerate(P))
        for perm,s in ps:
            rho=[-1]*d
            for i,j in enumerate(perm):
                a,b=rows[i],cols[j]
                if (a<d)==(b<d):
                    break
                if a>=d: a,b=b,a
                rho[a]=b-d
            else:
                acc+=s*sign(rho)
    return acc

counts=[]
for d in range(1,6):
    ps=[(p,sign(p)) for p in itertools.permutations(range(d))]
    n=0; crossing=0; internal=0
    for P in pairings(tuple(range(2*d))):
        q=q_functional(P,d,ps)
        if all((a<d)!=(b<d) for a,b in P):
            rho=tuple(b-d for a,b in P)
            assert q==(d+1)*math.factorial(d)*sign(rho),(d,P,q)
            crossing+=1
        else:
            assert q==0,(d,P,q)
            internal+=1
        n+=1
    counts.append(dict(d=d,pairings=n,cross_pairings=crossing,internal_pairings=internal))
out=dict(status="PASS",total_pairings=sum(x["pairings"] for x in counts),cases=counts)
print(json.dumps(out,indent=2))
