#!/usr/bin/env python3
"""Independent induced six-vertex subset audit of the order-20 hexagon gate."""
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import sys

raw=Path(sys.argv[1]).read_bytes()
assert sha256(raw).hexdigest()=="16501751d96d0f86104dfaaab21ce92d30673bcb4497ef498d5f2b6e82f1f738"
rows=raw.decode().splitlines()
assert len(rows)==32
masks=[(sum(1<<i for i in c),c) for c in combinations(range(20),6)]
full=(1<<20)-1

def flood(allowed, adj):
    seen=allowed&-allowed
    q=seen
    while q:
        b=q&-q
        q^=b
        new=adj[b.bit_length()-1]&allowed&~seen
        seen|=new
        q|=new
    return seen

num=minslack=0
minslack=200
for seed,line in enumerate(rows):
    _,s,*tt=line.split()
    assert int(s)==seed
    ed=[tuple(map(int,x.split("-"))) for x in tt]
    assert len(ed)==len(set(ed))==30 and all(0<=a<b<20 for a,b in ed)
    adj=[0]*20
    for a,b in ed:
        adj[a]|=1<<b
        adj[b]|=1<<a
    assert all(h.bit_count()==3 for h in adj) and flood(full,adj)==full
    inc=[0]*30
    cnt=0
    for mask,c in masks:
        if not all((adj[v]&mask).bit_count()==2 for v in c) or flood(mask,adj)!=mask:
            continue
        assert flood(full^mask,adj)==full^mask
        ports=0
        for v in c:
            w=adj[v]&~mask
            assert w.bit_count()==1 and not w&ports
            ports|=w
        chosen=[j for j,(a,b) in enumerate(ed) if mask>>a&1 and mask>>b&1]
        assert len(chosen)==6
        for j in chosen:
            inc[j]+=1
        cnt+=1
    cap=sum(sorted(inc,reverse=True)[:9])
    slack=3*cnt-cap
    assert slack>0
    print(seed,cnt,cap,3*cnt,slack)
    num+=cnt
    minslack=min(minslack,slack)
assert num==473 and minslack==2
print("seeds",len(rows),"hexagons",num,"minimum-slack",minslack)
