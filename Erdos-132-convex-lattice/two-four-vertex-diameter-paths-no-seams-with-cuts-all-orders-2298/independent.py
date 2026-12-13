"""Independent variable-size pressure test, 2298; no external files.
All ordered unit tests and polar blocking are directed masks; assign costs only after.
Finite diagnostic only; see audit for the unbounded proof.
"""
from collections import Counter
def one(turn,c,path,pop):
    n=10+c+sum(pop); j=n-2; k=n-1
    D={(0,4),(1,5),(2,6),(3,7)}
    D.add((0,5) if turn%2 else (1,4)); D.add((2,7) if turn//2 else (3,6))
    A=range(8); h=8+c
    xx=[8]; yy=[9]; pairs=[(8,9)]
    for v in range(10,h):
        (xx if path & (1<<(v-10)) else yy).append(v)
        pairs.append((xx[-1],yy[-1]))
    H=[0,1,2,3]+xx+[4,5,6,7]+yy
    tail={H[z]:H[z-1] for z in range(h)}
    head={x:y for y,x in tail.items()}
    pairs.extend([(3,yy[0]),(4,yy[-1]),(7,xx[0]),(0,xx[-1]),(0,4),(0,5),(1,4),(1,5),(1,6),(2,5),(2,6),(2,7),(3,6),(3,7)])
    dia=[0]*8
    for x,y in D:
        dia[x]|=1<<y
        dia[y]|=1<<x
    high=[0]*n
    for x,y in pairs:
        high[x]|=1<<y; high[y]|=1<<x
    unit=[]
    for x in A:
        hull=[H[(H.index(x)+step)%h] for step in range(1,h)]
        pos=hull.index(next(v for v in A if 1<<v&dia[x]))
        pre=[z for z in hull[:pos] if (1<<z) & (high[x]^dia[x])]
        post=[z for z in hull[pos+1:] if (1<<z) & (high[x]^dia[x])]
        assert len(pre)<=1 and len(post)<=1
        for ends,y in ((pre,tail[x]),(post,head[x])):
            for z in ends:
                assert (z<8 and (dia[z]&(1<<y))) or (z>=8 and y>=8 and high[z]&(1<<y))
        if x==1 or x==5: post.insert(0,j+(x>>2))
        if x==2 or x==6: pre.append(j+(x>>2))
        unit.append((pre,post))
    for x in range(h):
        assert high[x] and sum(1 for v in H if high[x]&(1<<v) and not high[x]&(1<<tail[v]))==1
    piv=[dia[x]&dia[x^1] for x in A]
    assert all(v.bit_count()==1 for v in piv)
    al=[(1<<head[x])|(1<<tail[x]) for x in range(h)]
    for src in [tuple(z for z,q in enumerate(pop) for _ in range(q))]:
        adj=high[:]; slots=[[] for x in A]
        for p,x in enumerate(src,h): slots[x].append(p)
        ordered=[L+ss+R for (L,R),ss in zip(unit,slots)]
        for x,row in enumerate(ordered):
            for y in row:
                adj[y]|=1<<x; adj[x]|=1<<y
        assert all(deg for deg in adj)
        assert sum(deg.bit_count() for deg in adj)==2*(n+7)
        # Each x-bitmask initially has all NONHIGH, distinct targets
        # satisfying the necessary conditions at the pin x.
        opts=[]
        for x in range(n):
            mask=((1<<n)-1)^adj[x]^(1<<x)
            for y in H:
                if not (al[y]&adj[x]): mask&=~(1<<y)
            if h<=x<j:
                for t in range(h,n):
                    if not (piv[src[x-h]]&adj[t]): mask&=~(1<<t)
            opts.append(mask)
        # Erase low blocker at each row, using integer side masks.
        for v,row in enumerate(ordered):
            left=0; right=adj[v]^dia[v]
            for y in row:
                right^=1<<y
                trial=opts[y]
                while trial:
                    bt=trial&-trial; trial-=bt
                    endpoint=bt.bit_length()-1
                    survives=(left&~adj[endpoint]==0 and endpoint!=head[v]) or (right&~adj[endpoint]==0 and endpoint!=tail[v])
                    if not survives: opts[y]^=bt
                left|=1<<y
            assert not right
        passed={(x,y) for x in range(n) for y in range(x+1,n) if (opts[x]>>y)&(opts[y]>>x)&1}
        edge=lambda x,y:tuple(sorted((x,y)))
        inside=passed&{edge(x,y) for x in [3]+xx+[4] for y in [7]+yy+[0]}
        assert len(inside)<=c-1+int(c==2)
        seq=[(path>>i)&1 for i in range(c-2)]
        turns=sum(a!=b for a,b in zip(seq,seq[1:]))
        assert len(inside)<=turns+2
        left=passed-inside
        for t,fb in enumerate([(1,xx[-1]),(0,j),(3,j),(2,yy[0]),(5,yy[-1]),(4,k),(7,k),(6,xx[0])]):
            allot={edge(*fb)}|{edge(x,y) for x in slots[t] for y in [tail[t],head[t]]}
            have=left&allot
            assert len(have)<=1+int(bool(slots[t]))
            if slots[t]:assert edge(*fb) not in have
            left-=allot
        assert all(x>=h for x,y in left)
        for clan in [(0,1,4,5),(2,3,6,7)]:
            hits={e for e in left if any(v<j and src[v-h] in clan for v in e)}
            assert len(hits)<=1
            assert all(v>=j or src[v-h] in clan for e in hits for v in e)
            left-=hits
        assert left<={(j,k)}
        if len(passed)>n:assert c==2 and {(0,3),(4,7),(j,k)}<=passed and len(passed)==n+1
        return len(passed)-n
from random import Random
rng=Random(2298)
total=can=0
for c in range(2,14):
    for path in range(1<<(c-2)):
        for turn in range(4):
            pop=[rng.randrange(9) for _ in range(8)]
            k=one(turn,c,path,pop)
            total+=1;can+=int(k>0)
print("all cut words, c=2..13:",total,can)
hi=Counter()
for turn in range(4):
    for pattern in range(256):
        masks=[(pattern>>i)&1 for i in range(8)]
        if one(turn,2,0,masks)>0:hi[turn]+=1
print('c=2 excess, binary rows',sorted(hi.items()))
longest=0
for c in [14,22,40,62,97,127,200,511]:
    for path in [0,(1<<(c-2))-1,sum(1<<j for j in range(0,c-2,2)),rng.getrandbits(c-2)]:
        pop=[rng.randrange(31) for j in range(8)]
        longest=max(longest,10+c+sum(pop))
        assert one(rng.randrange(4),c,path,pop)<=0
print('long and nonuniform examples, largest n',longest)
