"""Exact necessary incidence test. Python 3, assertions enabled."""
from collections import Counter
from itertools import combinations,combinations_with_replacement

H,C,T = range(9),range(8),8
pairs = list(combinations(H,2))

def disjoint_cross(e,f):
    a,b=e; c,d=f
    return a<c<b<d or c<a<d<b

def enumerate_graphs(G,later):
    N = [{a+b-i for a,b in G if i in (a,b)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in
               sorted(N[i],key=lambda j:(j-i)%9)[1:-1]):
            yield G,N
    for k,(a,b) in enumerate(later):
        if len((N[a]|{b})-{T})>2 or len((N[b]|{a})-{T})>2:
            continue
        e=(a,b)
        tail=[f for f in later[k+1:] if set(e)&set(f) or disjoint_cross(e,f)]
        yield from enumerate_graphs(G+(e,),tail)

def pair(i,j):
    return min(i,j),max(i,j)

def test(N):
    active = [i for i in H if N[i]]
    possible = [(i,j) for i,j in pairs if j-i in (1,8)
                and N[i]==N[j] and len(N[i])==1]
    assert len(possible)<=3
    # The empty hull minimum set gives the bound immediately.
    visits=0
    for mask in range(1,1<<len(possible)):
        M={e for k,e in enumerate(possible) if mask>>k&1}
        allowed={i:{c for c in C if c!=i and pair(i,c) not in M and
                    all(c in N[i] or c in N[v] for v in N[i])}
                 for i in active}
        double={i for i in active
                if any({c,(c+1)%8}<=allowed[i] for c in C)}
        for S in combinations_with_replacement(C,2):
            visits+=1
            option={i:{k for k,c in enumerate(S) if c in allowed[i]}
                    for i in active if i not in double}
            bound=len(M)+len(double)
            bound+=sum(bool(A) for i,A in option.items() if len(N[i])>=2)
            leaves=[i for i,A in option.items() if len(N[i])==1 and A]
            def share(i,j,c):
                a,=N[i]; b,=N[j]
                if a==b:
                    return False
                if not N[T] and len({i,a,c,b,j})==5 and a in N[c] and b in N[c]:
                    return False
                return True
            def maximum(k,used):
                if k==len(leaves): return 0
                i=leaves[k]
                best=maximum(k+1,used)
                for r in option[i]:
                    if all(r!=q or share(i,j,S[r]) for j,q in used):
                        best=max(best,1+maximum(k+1,used+[(i,r)]))
                return best
            bound+=maximum(0,[])
            assert bound<=len(active)-(0 if N[T] else 1)
    return visits

counts=Counter()
residual=[]
for G,N in enumerate_graphs((),pairs):
    if not any(len(n-{T})==2 for n in N):
        residual.append(G)
        continue
    key=('active' if N[T] else 'inactive',max(map(len,N)))
    counts[key,'graphs']+=1
    counts[key,'tests']+=test(N)
for (key,stat),value in sorted(counts.items()):
    print(key,stat,value)
for G in residual:
    print('no occupied flank:', ' '.join(str(i)+str(j) for i,j in G))
assert len(residual)==3
