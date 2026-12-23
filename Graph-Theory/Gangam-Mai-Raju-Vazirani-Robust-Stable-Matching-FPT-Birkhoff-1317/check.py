# Supplemental independent finite replay: checks branch filtering and local thresholds,
# not rotation-poset construction. Python 3, deterministic seed.
import itertools, random
rng=random.Random(1317)
def inv(m):
    n=len(m); x=[None]*n
    for u,v in enumerate(m): x[v]=u
    return tuple(x)
def ranks(P):
    return tuple(tuple(row.index(j) for j in range(len(row))) for row in P)
def stable(m,C):
    U,V=C; w=inv(m); n=len(m)
    return not any(U[u][v]<U[u][m[u]] and V[v][u]<V[v][w[v]] for u in range(n) for v in range(n))
def partners(m):
    return tuple(m)+inv(m)
def values(n,profile):
    return ranks(profile[:n])+ranks(profile[n:])
def random_profile(n):
    return [rng.sample(range(n),n) for _ in range(2*n)]
def trial(n,profiles):
    A=values(n,profiles[0]); Cs=[values(n,P) for P in profiles]
    S={a for a in range(2*n) if any(C[a]!=A[a] for C in Cs)}
    def isstable(m,C):return stable(m,(C[:n],C[n:]))
    M=[m for m in itertools.permutations(range(n)) if isstable(m,A)]
    R={m for m in M if all(isstable(m,C) for C in Cs)}
    P=[sorted({partners(m)[a] for m in M},key=lambda x:A[a][x],reverse=a>=n) for a in range(2*n)]
    def branch(m):
        return tuple((u,v) for u,v in enumerate(m) if u in S and n+v in S)
    # Every possible base-stable branch; omitted branches are automatically empty.
    counts=[0,0,0]
    for B in set(map(branch,M)):
        fixed=dict(B); fixed.update({n+v:u for u,v in B})
        Q=[]
        for a,pa in enumerate(P):
            if a not in S: Q.append(pa);continue
            if a in fixed: Q.append([fixed[a]] if fixed[a] in pa else []);continue
            z=[x for x in pa if (n+x if a<n else x) not in S]
            Q.append([x for x in z if all(C[a][x]<C[a][y] for C in Cs for y in z if A[a][x]<A[a][y])])
        valid=set()
        if all(Q):
            for C in Cs:
                for a in range(2*n):
                    for x,y in zip(Q[a],Q[a][1:]):
                        assert (C[a][x]<C[a][y]) == (A[a][x]<A[a][y])
            for m in M:
                z=partners(m)
                if not all(z[a] in Q[a] for a in range(2*n)):continue
                assert branch(m)==B
                counts[0]+=1
                for C in Cs:
                    for a in range(2*n):
                        for y in range(n):
                            desire=[C[a][y]<C[a][x] for x in Q[a]]
                            assert desire==sorted(desire,reverse=a>=n)
                            idx=P[a].index(z[a])
                            if a<n:
                                predicted=any(P[a].index(x)<=idx for x,d in zip(Q[a],desire) if d)
                            else:
                                predicted=any(P[a].index(x)>=idx for x,d in zip(Q[a],desire) if d)
                            assert predicted==(C[a][y]<C[a][z[a]])
                            counts[1]+=1
                if all(isstable(m,C) for C in Cs):valid.add(m)
        assert valid=={m for m in R if branch(m)==B}
        counts[2]+=len(valid)
        for m in valid:
            for m2 in valid:
                for fun in (min,max):
                    j=tuple(fun((m[u],m2[u]),key=lambda x:A[u][x]) for u in range(n))
                    assert j in valid
    return len(M),len(R),counts
tot=[0]*5
for n in range(2,7):
    for t in range(300):
        base=random_profile(n); profiles=[base]
        for _ in range(rng.randint(1,3)):
            C=[row[:] for row in base]
            for a in rng.sample(range(2*n),rng.randrange(2*n+1)):
                C[a]=rng.sample(range(n),n)
            profiles.append(C)
        m,r,cts=trial(n,profiles)
        for i,x in enumerate([m,r]+cts):tot[i]+=x
print("PASS 1500 profile ensembles; base stable, common stable, permitted assignments, desire tests, branch outputs:",*tot)
