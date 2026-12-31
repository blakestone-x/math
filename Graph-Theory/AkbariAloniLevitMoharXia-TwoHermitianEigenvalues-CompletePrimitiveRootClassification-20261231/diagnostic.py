#!/usr/bin/env python3
"""Exact small-order check for Akbari et al. primitive root classification.
Uses integer polynomial arithmetic in Q[z]/Phi_k(z), never floating eigenvalues.
Enumerates all labeled oriented simple connected graphs, n=2,3,4."""
from itertools import combinations, product
from math import gcd

# Ascending coefficient order, all monic.
PHI = {
    1: (-1,1), 2:(1,1), 3:(1,1,1), 4:(1,0,1),
    5:(1,1,1,1,1), 6:(1,-1,1), 7:(1,1,1,1,1,1,1),
    8:(1,0,0,0,1), 9:(1,0,0,1,0,0,1),
    10:(1,-1,1,-1,1), 11:(1,)*11, 12:(1,0,-1,0,1)
}
def ring(k):
    p=PHI[k]; d=len(p)-1
    def rem(c):
        c=list(c)+[0]*max(0,d-len(c))
        for j in range(len(c)-1,d-1,-1):
            q=c[j]
            for i,v in enumerate(p):
                c[j-d+i]-=q*v
        return tuple(c[:d])
    def mon(j):
        return rem([0]*(j%k)+[1])
    def mul(a,b):
        C=[0]*(2*d-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                C[i+j]+=x*y
        return rem(C)
    return mon,mul,(0,)*d

def connected(A):
    S={0}; todo=[0]
    while todo:
        u=todo.pop()
        for v,x in enumerate(A[u]):
            if x and v not in S:
                S.add(v); todo.append(v)
    return len(S)==len(A)

def two(A,k,g):
    n=len(A)
    deg=[sum(x!=0 for x in row) for row in A]
    if len(set(deg))!=1:return False
    mon,mul,Z=ring(k)
    # H²_uv consists of signed exponents -2,0,2; compute in field.
    H2={}
    for i in range(n):
        for j in range(n):
            if i==j:continue
            s=[0]*len(Z)
            for w in range(n):
                if A[i][w] and A[w][j]:
                    a=mon(g*(A[i][w]+A[w][j]))
                    s=[x+y for x,y in zip(s,a)]
            H2[i,j]=tuple(s)
    i,j=next((i,j) for i in range(n) for j in range(n) if A[i][j])
    mu=mul(H2[i,j],mon(-g*A[i][j]))
    return all(v==(mul(mu,mon(g*A[i][j])) if A[i][j] else Z)
               for (i,j),v in H2.items())

def main():
    total=0
    for n in range(2,5):
        E=list(combinations(range(n),2)); counts={k:0 for k in PHI}
        for W in product((-1,0,1),repeat=len(E)):
            A=[[0]*n for _ in range(n)]
            for (i,j),w in zip(E,W):A[i][j]=w;A[j][i]=-w
            if not connected(A):continue
            total+=1
            for k in PHI:
                vals=[two(A,k,g) for g in range(max(k,1)) if gcd(k,g)==1]
                assert len(set(vals))==1,(n,k,W)
                good=vals[0]; counts[k]+=good
                if k in (1,2):
                    expected=all(W)
                elif k in (5,7,9,10,11,12):
                    expected=n==2
                elif k==8:
                    expected=n==2 or (n==4 and all(sum(v==1 for v in row)==sum(v==-1 for v in row)==1 for row in A))
                else:
                    continue
                assert good==expected,(n,k,W,good,expected)
        print('n',n,'counts',counts,flush=True)
    print('PASS',total,'connected oriented labeled graphs; all primitive conjugates and exact identities.')
if __name__=='__main__': main()
