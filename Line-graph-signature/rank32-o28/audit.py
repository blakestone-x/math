#!/usr/bin/env python3
"""Independent tiny literal replay for the rank-32 O28 two-shore inputs."""
from collections import deque
from itertools import combinations, product
from math import ceil

edges=[(u,v) for u in range(3) for v in range(3,6) if (u,v)!=(0,3)]
patterns={
(1,2,4,1,2,4):[(1,8),(3,9),(6,7),(4,5),(10,11)],
(1,2,4,1,4,2):[(3,8),(0,1),(6,7),(4,9),(10,11)],
(1,4,2,1,2,4):[(3,10),(0,1),(6,7),(4,11),(8,9)],
(1,4,2,1,4,2):[(1,8),(3,11),(6,7),(5,9),(4,10)],
}
def build(s):
    seen=[0]*6
    adj=[set() for _ in range(12)]
    def add(a,b):
        adj[a].add(b);adj[b].add(a)
    for u in range(6):add(2*u,2*u+1)
    for a,b in edges:
        u,v=2*a+((s[a]>>seen[a])&1),2*b+((s[b]>>seen[b])&1)
        seen[a]+=1;seen[b]+=1
        add(u,v)
    return adj
def long_cycles(adj):
    for u in range(12):
        for v in adj[u]:
            if v<u:continue
            dist={u:0}; q=deque([u])
            while q:
                a=q.popleft()
                if dist[a]==5:continue
                for b in adj[a]:
                    if (a,b)==(u,v) or (a,b)==(v,u) or b in dist:continue
                    dist[b]=dist[a]+1;q.append(b)
            if v in dist:return False
    return True
def forest(adj,pairs):
    a=set()
    for u,v in pairs:
        assert u not in a and v not in a and v in adj[u]
        a.update([u,v])
    assert len(a)==10
    while a:
        leaves={v for v in a if len(adj[v]&a)<=1}
        if not leaves:return False
        a-=leaves
    return True
survive=[]
for t in product((0,1),(1,2,4),(1,2,4),(0,1),(1,2,4),(1,2,4)):
    adj=build(t)
    if long_cycles(adj):
        assert t in patterns and forest(adj,patterns[t])
        survive.append(t)
assert set(survive)==set(patterns)
print("K3,3 minus edge: 324 split rows, four girth-admissible, four witness forests")
def audit(delta,num_ord,units,target):
    # Retain any tuple satisfying just the ordinary shore sizes, parity and unit capacity.
    for d in range(2,delta//2+1):
        ds=(d,delta-d)
        for o in range(6,num_ord-5):
            os=(o,num_ord-o)
            if any(v%2!=p%2 or v<{2:14,3:13,4:12,5:11}.get(p,6) or (3*v-p)//2<v for v,p in zip(os,ds)):continue
            for s in range(units+1):
                ss=(s,units-s)
                if any(t>v or t%2!=v%2 for t,v in zip(ss,os)):continue
                a=tuple(v+(3*t+p)//2-1 for v,p,t in zip(os,ds,ss))
                if sum(ceil(5*x/19) for x in a)<target:yield os,ds,ss,a
assert list(audit(7,25,17,15))==[
((14,11),(2,5),(8,9),(26,26)),((13,12),(3,4),(11,6),(30,22)),((13,12),(3,4),(13,4),(33,19))]
assert list(audit(10,22,16,14))==[
((13,9),(3,7),(11,5),(30,19)),((15,7),(3,7),(15,1),(38,11)),
((14,8),(4,6),(10,6),(30,19)),((16,6),(4,6),(14,2),(38,11))]
assert list(audit(9,25,17,15))==[
((16,9),(2,7),(12,5),(34,19)),((15,10),(3,6),(15,2),(38,15)),
((17,8),(3,6),(11,6),(34,19)),((12,13),(4,5),(4,13),(19,34))]
low=[]
for o,d in [((14,12),(2,4)),((13,13),(3,3))]:
    for s in range(17):
        ss=(s,16-s)
        if any(t>v or t%2!=v%2 for t,v in zip(ss,o)):continue
        for erased in [(1,0),(0,1)]:
            a=tuple(v+(3*t+p)//2+q-1 for v,p,t,q in zip(o,d,ss,erased))
            if sum(ceil(5*(x-3*q)/19) for x,q in zip(a,erased))+1<15:
                low.append((o,d,ss,erased,a))
assert low==[
((14,12),(2,4),(12,4),(1,0),(33,19)),
((13,13),(3,3),(5,11),(1,0),(22,30)),
((13,13),(3,3),(11,5),(0,1),(30,22))]
print("All four two-shore ceiling tables reproduced exactly")
