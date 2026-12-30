from itertools import combinations,permutations,product
from random import Random

# Direct brute force degeneracy of a graph with any chosen neighborhood lists.
def degenerate(n,edges,d):
    adj=[set() for _ in range(n)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    alive=set(range(n))
    while alive:
        v=min(alive,key=lambda u:len(adj[u]&alive))
        if len(adj[v]&alive)>d:return False
        alive.remove(v)
    return True

def brute(B,R,Q,J,lists,d):
    for P in product(*lists):
        E=list(Q)+[(B+i,B+j) for i,j in J]+[(v,B+r) for v in range(B) for r in P[v]]
        if degenerate(B+R,E,d):return True
    return False

def rare_dp(B,R,Q,J,lists,d):
    adj=[set() for _ in range(B)]
    for u,v in Q:adj[u].add(v);adj[v].add(u)
    radj=[set() for _ in range(R)]
    for u,v in J:radj[u].add(v);radj[v].add(u)
    for order in permutations(range(R)):
        limits=[d-len(radj[r]&set(order[j+1:])) for j,r in enumerate(order)]
        if any(x<0 for x in limits):continue
        A=[[set(T) for k in range(L+1) for T in combinations(range(B),k)] for L in limits]
        for allowed in product(*A):
            alive=set(range(B));P=[list(L) for L in lists];good=True;chosen={};deletion=[]
            for j in range(R+1):
                right=set(order[j:])
                while True:
                    pick=None
                    for v in sorted(alive):
                        for p in P[v]:
                            if len(adj[v]&alive)+len(p&right)<=d:
                                pick=(v,p);break
                        if pick is not None:break
                    if pick is None:break
                    v,p=pick;chosen[v]=p;deletion.append(v);alive.remove(v)
                if j==R:break
                r=order[j];deletion.append(B+r)
                for v in alive-allowed[j]:
                    P[v]=[p for p in P[v] if r not in p]
                    if not P[v]:good=False;break
                if not good:break
            if good and not alive:
                E=list(Q)+[(B+i,B+j) for i,j in J]+[(v,B+r) for v in chosen for r in chosen[v]]
                assert degenerate(B+R,E,d)
                return True
    return False
rng=Random(16909);counter=0;yes=0
for _ in range(800):
    B=rng.randrange(0,6);R=rng.randrange(0,4);d=rng.randrange(0,4)
    Q=[e for e in combinations(range(B),2) if rng.randrange(2)]
    J=[e for e in combinations(range(R),2) if rng.randrange(2)]
    patterns=[set(r for r in range(R) if m>>r&1) for m in range(1<<R)]
    P=[rng.sample(patterns,rng.randrange(1,min(4,len(patterns))+1)) for _ in range(B)]
    a=brute(B,R,Q,J,P,d);b=rare_dp(B,R,Q,J,P,d)
    assert a==b,(B,R,Q,J,P,d,a,b)
    counter+=1;yes+=a
print('Rare-interface exact random cases:',counter,'yes:',yes,'no:',counter-yes)

# Verify the local-pivot unary-list history reduction on deterministic random words.
def bit(x,j):return (x>>j)&1
def F(kind,a,b):return (a^b) if kind=='S' else (a&b)
for it in range(600):
    n=rng.randrange(1,8);k=rng.randrange(0,7)
    K=[rng.choice('CSL') for _ in range(k)]
    piv={j:rng.randrange(n) for j in range(k) if K[j]=='L'}
    orig={e for e in combinations(range(n),2) if rng.randrange(2)};E=set(orig);labels=[0]*n
    for j,kind in enumerate(K):
        if kind=='L':
            c=piv[j];S={v for v in range(n) if v!=c and tuple(sorted((v,c))) in E}
        else:S={v for v in range(n) if rng.randrange(2)}
        for v in S:labels[v]|=1<<j
        for u,v in combinations(range(n),2):
            if F(kind,int(u in S),int(v in S)):E.symmetric_difference_update({(u,v)})
    for v,x in enumerate(labels):
        for j,c in piv.items():
            pred=0 if v==c else int(tuple(sorted((v,c))) in orig)
            if v!=c:
                for i in range(j):pred^=F(K[i],bit(x,i),bit(labels[c],i))
            assert bit(x,j)==pred
    H=set(orig)
    for u,v in combinations(range(n),2):
        z=0
        for j in range(k):z^=F(K[j],bit(labels[u],j),bit(labels[v],j))
        if z:H.symmetric_difference_update({(u,v)})
    assert E==H
print('Exact pivot-history and finite-template identities: 600 random mixed words.')
