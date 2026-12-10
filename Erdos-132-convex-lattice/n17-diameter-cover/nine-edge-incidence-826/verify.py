from collections import Counter
from itertools import combinations
n=14
V=list(range(n))
lines=list(combinations(V,2))
def signs(i,j,k):
    if k in (i,j):return 0
    return 1 if (k-i)%n>(j-i)%n else -1
def cert(poly,i,j):
    s=[signs(i,j,k) for k in poly]
    q=set(s)-{0}
    if len(q)==2 or s.count(0)>1: q.add(0)
    return q
def ps(U,N,a):
    R=N[a]
    q,=[i for i in R if (i-1)%n not in R]
    e,=[i for i in R if (i+1)%n not in R]
    before=(q-1)%n; after=(e+1)%n
    ear=[before,*R,after]
    es=[sorted(((u-a)%n,(v-a)%n)) for u,v in U if a not in (u,v)]
    l=max(v[0] for v in es);r=min(v[1] for v in es)
    if l>r: return [set()]*len(lines)
    wedge=[a,*((a+d)%n for d in range(l,r+1))]
    p=[]
    for i,j in lines:
        m=cert(ear,i,j)&cert(wedge,i,j)
        if set((i,j))=={before,after}: m&={signs(i,j,q)}
        p.append(m)
    return p
counts=Counter()
def opposite(e,f):
    u=sorted((*e,*f))
    if len(set(u))!=4:return []
    di=[(u[0],u[2]),(u[1],u[3])]
    return [] if e in di else di
I={(5,12),(6,13)}
possible_far=set()
remaining=Counter()
surviving_words=[]
for hs in combinations(range(8),4):
    x=y=0; U=[(0,7)]
    for i in range(8):
        if i in hs:x+=1
        else:y+=1
        U.append((x,y+7))
    N={k:{v if u==k else u for u,v in U if k in (u,v)} for k in V}
    A=[a for a in V if N[a]]
    P={a:ps(U,N,a) for a in A}
    C={frozenset((a,b)) for a,b in combinations(A,2) if all(p&q for p,q in zip(P[a],P[b]))}
    unrelated=sum(not (N[a]&N[b]) for a,b in map(tuple,C))
    maxd=1
    for k in range(2,len(A)+1):
        for S in combinations(A,k):
            if all(frozenset((a,b)) in C for a,b in combinations(S,2)) and all(len(N[q].intersection(S))<=2 for q in A):
                maxd=k;break
        else: break
    word=''.join('A' if i in hs else 'B' for i in range(8));T=sum(a!=b for a,b in zip(word,word[1:]))
    assert unrelated==0 and maxd==2
    UU=set(U)
    candidate={e for e in lines if e not in UU and (set(e)&set(A))
        and all(set(opposite(e,u))<=UU for u in U)
        and all(not (o:=opposite(e,d)) or (set(o)&UU) for d in I)}
    active={e for e in candidate if set(e)<=set(A)}
    external=candidate-active
    possible_far.update(external)
    assert len(active)==T
    assert external=={(0,6),(4,12),(5,11),(7,13)}
    cand=sorted(candidate)
    survivors=[]
    for k in range(10,len(cand)+1):
        for S in combinations(cand,k):
            if all(not (o:=opposite(e,f)) or (set(o)&UU) for e,f in combinations(S,2)):
                survivors.append((k,len(set(S)&external)))
    if survivors:
        surviving_words.append(word)
        remaining.update(survivors)
        print(word,dict(sorted(Counter(survivors).items())))
    counts[T,maxd,unrelated]+=1
assert sum(counts.values())==70
assert len(surviving_words)==8
assert remaining==Counter({(10,4):20,(10,3):8,(11,4):2})
print("turn counts:",{t:counts[t,2,0] for t in range(1,8)})
print("relaxed patterns:",dict(sorted(remaining.items())))
print("possible far:",sorted(possible_far))
