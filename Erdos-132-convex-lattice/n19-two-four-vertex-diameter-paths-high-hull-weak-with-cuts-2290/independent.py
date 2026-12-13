"""Independent third-rank adversary; no import or calls to author's checker.
All integer positions: A=0,...,7; cut ends 8,9,10,...; singles to 16;
ordinary doubles 17,18. Enumerate all pairs then remove polar blockers.
"""
from itertools import combinations_with_replacement as multisets
from collections import Counter
from math import comb
def one(turn,c,path):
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
    high=[0]*19
    for x,y in pairs:
        high[x]|=1<<y; high[y]|=1<<x
    unit=[]
    for x in A:
        hull=[H[(H.index(x)+step)%h] for step in range(1,h)]
        k=hull.index(next(v for v in A if 1<<v&dia[x]))
        hu=(1<<h)-1
        pre=[z for z in hull[:k] if (1<<z) & (high[x]^dia[x])]
        post=[z for z in hull[k+1:] if (1<<z) & (high[x]^dia[x])]
        assert len(pre)<=1 and len(post)<=1
        for ends,y in ((pre,tail[x]),(post,head[x])):
            for z in ends:
                assert (z<8 and (dia[z]&(1<<y))) or (z>=8 and y>=8 and high[z]&(1<<y))
        if x==1 or x==5: post.insert(0,17+(x>>2))
        if x==2 or x==6: pre.append(17+(x>>2))
        unit.append((pre,post))
    for x in range(h):
        assert high[x] and sum(1 for v in H if high[x]&(1<<v) and not high[x]&(1<<tail[v]))==1
    piv=[dia[x]&dia[x^1] for x in A]
    assert all(v.bit_count()==1 for v in piv)
    hist=Counter(); terminals=set()
    al=[(1<<head[x])|(1<<tail[x]) for x in range(h)]
    for src in multisets(A,9-c):
        adj=high[:]; slots=[[] for x in A]
        for p,x in enumerate(src,h): slots[x].append(p)
        ordered=[L+ss+R for (L,R),ss in zip(unit,slots)]
        for x,row in enumerate(ordered):
            for y in row:
                adj[y]|=1<<x; adj[x]|=1<<y
        assert all(deg for deg in adj)
        assert sum(deg.bit_count() for deg in adj)==52
        # Each x-bitmask initially has all NONHIGH, distinct targets
        # satisfying the necessary conditions at the pin x.
        opts=[]
        for x in range(19):
            mask=((1<<19)-1)^adj[x]^(1<<x)
            for y in H:
                if not (al[y]&adj[x]): mask&=~(1<<y)
            if h<=x<17:
                for t in range(h,19):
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
        passed={(x,y) for x in range(19) for y in range(x+1,19) if (opts[x]>>y)&(opts[y]>>x)&1}
        cnt=len(passed); hist[cnt]+=1
        if cnt>=20:
            assert cnt==20 and c==2
            assert {(0,3),(4,7),(17,18)}<=passed
            cen=' '.join(sorted(str(x)+str(y) for x,y in D if y-x!=4))
            tally=''.join(str(len(x)) for x in slots)
            terminals.add((cen,tally))
    return hist,terminals
allterm=set(); total=0
for c in range(2,10):
    hist=Counter()
    for turn in range(4):
        for path in range(1<<(c-2)):
            row,term=one(turn,c,path)
            hist+=row; allterm|=term
    count=sum(hist.values()); total+=count
    assert count==comb(16-c,7)*(1<<c)
    print(c,count,max(hist),sorted(hist.items()))
assert total==65536 and len(allterm)==16
print(total,len(allterm))
for w,entry in sorted(allterm): print(w,entry)
