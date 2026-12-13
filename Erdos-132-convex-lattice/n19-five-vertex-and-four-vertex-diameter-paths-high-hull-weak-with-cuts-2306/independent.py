"""Independent order and full-layout checker, 2306."""
from itertools import combinations,permutations
from collections import Counter
D=[(j,j+1) for j in (0,1,2,3,5,6,7)]
def cross(L,a,b,c,d):
    t,u=sorted([L.index(a),L.index(b)])
    return (t<L.index(c)<u)^(t<L.index(d)<u)
maps=Counter()
for tail in permutations(range(1,9)):
    L=(0,)+tail
    if any(not cross(L,a,b,c,d) for (a,b),(c,d) in combinations(D,2)
           if len({a,b,c,d})==4): continue
    for start in range(9):
        T=L[start:]+L[:start]
        if not all((u in T[:5])^(v in T[:5]) for u,v in D): continue
        if T[0]>=5:T=T[:5][::-1]+T[5:][::-1]
        order={x:i+1 for i,x in enumerate(T)}
        basis={tuple(sorted([order[u],order[v]])) for u,v in D}
        assert len(basis)==7
        extra=basis-{(1,6),(2,6),(2,7),(3,7),(4,8),(5,9)}
        assert extra in ({(5,8)},{(4,9)})
        a,b=next(iter(extra));maps[10*a+b]+=1
print("oriented labeled orders and occupied jump",sorted(maps.items()))
assert set(maps)=={49,58}

def push(mat,u,v):
    mat[u] |= 1<<v; mat[v] |= 1<<u
def bits(B):
    while B:
        k=B&-B
        yield k.bit_length()-1
        B-=k

def layout(c,second,word):
    h=9+c
    # Labels 1..9 active, then C sites in step order, E singles and doubles 18,19.
    X=[10];Y=[11]
    guards=[0]*20
    mates=[0]*10
    for e in (16,26,27,37,48,59,second):
        push(mates,*divmod(e,10))
        push(guards,*divmod(e,10))
    for e in (17,36,38,47,107-second):push(guards,*divmod(e,10))
    push(guards,10,11)
    for k in range(12,h+1):
        (X if word>>(k-12)&1 else Y).append(k)
        push(guards,X[-1],Y[-1])
    for u,v in [(1,X[-1]),(9,X[0]),(5,Y[0]),(6,Y[-1])]:push(guards,u,v)
    H=[1,2,3,4,5]+X+[6,7,8,9]+Y
    after={u:v for u,v in zip(H,H[1:]+H[:1])}
    before={u:v for v,u in after.items()}
    adj=[0]*20
    for y in H: push(adj,y,after[y])
    # Determine unit order by extensions' contact with predecessor or successor.
    for v in [3,4]:push(guards,18,v)
    for v in [7,8]:push(guards,19,v)
    at={}
    for v in range(1,10):
        left=[]; right=[]
        for u in bits(guards[v]^mates[v]):
            if u in (18,19):
                if v in (4,8): left.append(u)
                else: right.insert(0,u)
                continue
            each=[s for s in (before[v],after[v]) if (mates[u] if u<=9 else guards[u])>>s&1]
            assert len(each)==1
            if each[0]==before[v]:left.insert(0,u)
            else:right.append(u)
        at[v]=left,right
    allverts=(1<<20)-2
    Hbits=(1<<(h+1))-2
    for walls in combinations(range(16-c),8):
        # Consecutive stars between walls are numbered in order, not truncated.
        sizes=[b-a-1 for a,b in zip((-1,)+walls,walls+(16-c,))]
        seq=list(range(1,10))
        G=guards.copy()
        rows={}
        ctrl={}
        z=h+1
        for v,q in zip(seq,sizes):
            row=list(range(z,z+q));z+=q
            for u in row:push(G,u,v);ctrl[u]=v
            rows[v]=at[v][0]+row+at[v][1]
        assert z==18 and sum(x.bit_count() for x in G)==54
        # Neighbors of each block, found as adjacency union.
        poss=[allverts ^ G[x] ^ (1<<x) for x in range(20)]
        for x in range(1,20):
            near=0
            for y in bits(G[x] & Hbits):near|=adj[y]
            poss[x]&=~Hbits|near
        for x,v in ctrl.items():
            for y,w in ctrl.items():
                if not mates[v]>>w&1:poss[x]&=~(1<<y)
        # For every unit circle and every pin, retain actual end indices of lows.
        for v,row in rows.items():
            if len(row)<2: continue
            for pin in range(1,20):
                lows=[u for u in row if not G[pin]>>u&1]
                for j,u in enumerate(lows):
                    if (j!=0 or pin==after[v]) and (j!=len(lows)-1 or pin==before[v]):
                        poss[pin]&=~(1<<u)
        yield sum(1 for x in range(1,20) for y in bits(poss[x]) if x<y and poss[y]>>x&1)

total=0
for c in range(2,9):
    for diagram in (58,49):
        Ct=Counter(t for j in range(1<<(c-2)) for t in layout(c,diagram,j))
        total+=sum(Ct.values())
        print(c,diagram,sum(Ct.values()),max(Ct),Ct[max(Ct)])
        assert max(Ct)<20
assert total==19898
print("entire layouts",total)
