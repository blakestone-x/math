"""Finite diagnostic of the abstract window transition, with artificially tiny ell.
This tests the compressed order state against independent full-order enumeration,
not the general locality lemma or the logspace bound.
"""
from itertools import permutations
from random import Random

def matching(edges):
    if not edges: return 0
    a,b=edges[0]
    return max(matching(edges[1:]),1+matching([(u,v) for u,v in edges[1:] if u!=a and v!=b]))

def check(rows,cols,N,k):
    pos={y:i for i,y in enumerate(cols)}
    E=[(i,y) for i,x in enumerate(rows) for y in N[x]]
    return all(matching([(j,z) for j,z in E if (i-j)*(pos[y]-pos[z])<0])<=k for i,y in E)

def brute(N,m,ell,k):
    for rows in permutations(range(len(N))):
        for cols in permutations(range(m)):
            pos={v:i for i,v in enumerate(cols)}
            if all(max(pos[y] for y in N[rows[i]])<min(pos[y] for y in N[rows[j]]) for i in range(len(N)) for j in range(i+ell+1,len(N))) and check(rows,cols,N,k):
                return True
    return False

def compressed(N,m,ell,k,stats):
    n=len(N); w=2*ell+1
    H=[set(j for j in range(n) if j!=i and N[i]&N[j]) for i in range(n)]
    states={((),frozenset(),(),('none',0))}
    for i in range(n):
        nxt=set()
        for W,D,L,b in states:
            P=set(W)|D
            for x in set(range(n))-P:
                if H[x]&P-set(W[-ell:]): continue
                S=set().union(*(N[z] for z in P)) if P else set()
                if N[x]&(S-set(L)): continue
                T=tuple(sorted(set(L)|N[x]))
                for Ls in permutations(T):
                    if tuple(y for y in Ls if y in L)!=L: continue
                    pos={v:j for j,v in enumerate(Ls)}
                    # marker order uses doubled ranks: named even, gaps odd.
                    if b[0]=='none': B=-1
                    elif b[0]=='named': B=2*pos[b[1]]
                    else:
                        stats['gap']+=1
                        c=b[1]
                        B=2*pos[L[c-1]]+1 if c else -1
                    if any(2*pos[y]<=B for y in N[x]): continue
                    Wt=W+(x,)
                    if i+1-ell>=1:
                        B=max(B,max(2*pos[y] for y in N[Wt[-ell-1]]))
                    Wn=Wt[-w:]; Dn=D|frozenset(Wt[:-w])
                    # Union-of-components test: no edge from Dn to unplaced.
                    if any(H[z]&(set(range(n))-set(Wn)-Dn) for z in Dn): continue
                    Ln=tuple(y for y in Ls if any(y in N[z] for z in Wn))
                    if B==-1 and i+1-ell<1:
                        bn=('none',0)
                    elif B>=0 and B%2==0 and Ls[B//2] in Ln:
                        bn=('named',Ls[B//2])
                    else:
                        bn=('gap',sum(2*pos[y]<B for y in Ln))
                    if not check(Wn,Ln,N,k): continue
                    stats['transitions']+=1
                    if len(Wt)>w: stats['drops']+=1
                    nxt.add((Wn,Dn,Ln,bn))
        states=nxt
        if not states: return False
    return bool(states)

def main():
    rng=Random(392021); stats={'gap':0,'transitions':0,'drops':0}; count=0; positive=0
    cases=[]
    # Connected paths with many rows: explicitly exercise old-row forgetting.
    for n in range(3,8):
        cases.append(([{i,i+1} for i in range(n)],n+1,1,0))
    # Avoid expensive 8! bottom-order enumeration on the paths; the identity
    # orders are explicit successful witnesses, and compressed search is tiny.
    for N,m,l,k in cases:
        assert check(tuple(range(len(N))),tuple(range(m)),N,k)
        assert compressed(N,m,l,k,stats)
        count+=1; positive+=1
    for mask in range(1<<9):
        N=[{j for j in range(3) if mask>>(3*i+j)&1} for i in range(3)]
        if any(not a for a in N) or set.union(*N)!=set(range(3)):continue
        for l in (1,2):
            for k in (0,1,2):
                a=brute(N,3,l,k);b=compressed(N,3,l,k,stats)
                assert a==b,(N,l,k,a,b)
                count+=1;positive+=a
    for _ in range(100):
        n=rng.randrange(2,6);m=rng.randrange(2,5)
        N=[{j for j in range(m) if rng.random()<.48} for i in range(n)]
        if any(not a for a in N) or set.union(*N)!=set(range(m)):continue
        l=rng.randrange(1,3);k=rng.randrange(3)
        a=brute(N,m,l,k);b=compressed(N,m,l,k,stats)
        assert a==b,(N,m,l,k,a,b)
        count+=1;positive+=a
    print('cases',count,'positive',positive,'negative',count-positive)
    print(stats)
if __name__=='__main__':main()
