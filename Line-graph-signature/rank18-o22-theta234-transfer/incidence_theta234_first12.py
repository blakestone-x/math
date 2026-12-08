#!/usr/bin/env python3
"""Measure only the twelve frozen disjoint-pentagon witness inputs."""
from hashlib import sha256
from pathlib import Path
import sys

def cycles(adj, length):
    def go(root, path):
        if len(path)==length:
            if root in adj[path[-1]] and path[1]<path[-1]:
                yield set(path), {tuple(sorted((a,b))) for a,b in zip(path,path[1:]+path[:1])}
        else:
            for v in adj[path[-1]]:
                if v>root and v not in path:
                    yield from go(root,path+[v])
    for root in range(22):
        yield from go(root,[root])

def main(path):
    data=Path(path).read_bytes()
    assert sha256(data).hexdigest()=="2f59be7a333e3fa481c70e0353483ebf52393e8157bdfca2a39e659ff0e3f4b4"
    all_counts=[]
    for raw in data.splitlines():
        if not raw.startswith(b'seed '):continue
        header, row=raw.split(b" :")
        sid=int(header.split()[1]);assert sid==len(all_counts)
        adj=[set() for _ in range(22)]
        for edge in row.split():
            a,b=map(int,edge.split(b"-"));adj[a].add(b);adj[b].add(a)
        count=0
        for vp,ep in cycles(adj,5):
            for vh,eh in cycles(adj,6):
                common=ep&eh
                if (len(common)!=2 or len(vp&vh)!=3 or
                    len(set().union(*map(set,common)))!=3):
                    continue
                S=vp|vh
                assert len(S)==8 and sum(len(adj[u]&S) for u in S)==18
                out=[next(iter(adj[u]-S)) for u in S if len(adj[u]-S)==1]
                assert len(out)==len(set(out))==6
                count+=1
        all_counts.append(count);print(sid,count)
    assert all_counts==[2,6,8,4,4,4,4,6,7,6,6,2]
    assert sum(all_counts)==59
    print("12 of 12 seeds; 59 clean theta(2,3,4) occurrences")

if __name__=='__main__':
    assert len(sys.argv)==2
    main(sys.argv[1])
