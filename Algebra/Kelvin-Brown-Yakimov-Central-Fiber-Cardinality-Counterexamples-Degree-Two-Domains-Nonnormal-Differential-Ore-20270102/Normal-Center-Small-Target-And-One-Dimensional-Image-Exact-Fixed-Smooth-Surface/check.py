#!/usr/bin/env python3
"""Exact integer-exponent checks of the shared-index construction.
This diagnostic is not a proof of the normal-center obstructions.
"""
import json

def divides(u,v):
    return all(a <= b for a,b in zip(u,v))

def antichain(S):
    return len(set(S)) == len(S) and all(
        not divides(u,v) for i,u in enumerate(S) for j,v in enumerate(S) if i!=j)

def in_ideal(u,S):
    return any(divides(v,u) for v in S)

def in_mideal(u,S):
    return any(divides(v,u) and v!=u for v in S)

fixtures=products=diagonal=offdiag=gens=0
for w in range(3,13):
    for r in range(1,11):
        for s in range(1,11):
            for q in range(min(r,s)+1):
                t=w-2
                a=t*(r+s-q+1)+3
                N=a+t
                assert N>2*t+1 and 2*a>N
                g=(a,a)
                K=[(N,0),(0,N),g]+[(a+j,a-j) for j in range(1,w-2)]
                A=set(range(r))
                B=set(range(q))|set(range(r,r+s-q))
                assert len(A)==r and len(B)==s and len(A&B)==q
                I=[(i*t,a-i*t) for i in sorted(A)]
                J=[(a-j*t,j*t) for j in sorted(B)]
                assert min(x for p in K+I+J for x in p)>=0
                assert len(K)==w and antichain(K) and antichain(I) and antichain(J)
                gens+=len(K)+len(I)+len(J)
                for i,u in zip(sorted(A),I):
                    for j,v in zip(sorted(B),J):
                        p=(u[0]+v[0],u[1]+v[1])
                        assert in_ideal(p,K)
                        if i==j:
                            assert p==g and not in_mideal(p,K)
                            diagonal+=1
                        else:
                            assert in_mideal(p,K)
                            offdiag+=1
                        products+=1
                fixtures+=1
# Simultaneous sets with one common target and a shared global N.
simultaneous=simultaneous_products=0
for w in range(3,9):
    for Bsize in range(2,9):
        specs=[(b+1,(b*3)%9+1,b%min(b+2,(b*3)%9+2)) for b in range(Bsize)]
        t=w-2
        a=t*(max(r+s-q for r,s,q in specs)+1)+3
        N=a+t;g=(a,a)
        K=[(N,0),(0,N),g]+[(a+j,a-j) for j in range(1,w-2)]
        assert antichain(K)
        for r,s,q in specs:
            A=set(range(r));B=set(range(q))|set(range(r,r+s-q))
            I=[(i*t,a-i*t) for i in sorted(A)]
            J=[(a-j*t,j*t) for j in sorted(B)]
            assert antichain(I) and antichain(J)
            assert len(I)==r and len(J)==s and len(A&B)==q
            for i,u in zip(sorted(A),I):
                for j,v in zip(sorted(B),J):
                    p=(u[0]+v[0],u[1]+v[1])
                    assert (p==g and not in_mideal(p,K)) if i==j else in_mideal(p,K)
                    simultaneous_products+=1
        simultaneous+=1
print(json.dumps(dict(status="PASS",single_component_fixtures=fixtures,
      generator_antichain_elements=gens,products=products,diagonal=diagonal,
      killed_offdiagonal=offdiag,simultaneous_fixtures=simultaneous,
      simultaneous_products=simultaneous_products),indent=2))
