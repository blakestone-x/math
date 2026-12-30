"""Finite certificate for Jalan's (3,4,5,6,7) pinwheel-covering instance.
Python 3 standard library only. All arithmetic and graph tests are exact.
"""
from collections import deque

P = (3,4,5,6,7)
zero = (0,)*len(P)

def step(s,i=None):
    return tuple(P[j]-1 if j==i else max(0,v-1)
                 for j,v in enumerate(s))

def busy(s):
    return [step(s,i) for i,v in enumerate(s) if v==0]

# Reachability includes arbitrary holes (idle time for the five base agents).
S = {zero}
todo = [zero]
for s in todo:
    for t in busy(s)+[step(s)]:
        if t not in S:
            S.add(t)
            todo.append(t)
assert len(S)==674
H = {step(s) for s in S}
assert len(H)==203

# Topological certificate for the busy-only graph.
indeg = dict.fromkeys(S,0)
for s in S:
    for t in busy(s):
        indeg[t]+=1
q = deque(s for s in sorted(S) if indeg[s]==0)
order=[]
while q:
    s=q.popleft()
    order.append(s)
    for t in busy(s):
        indeg[t]-=1
        if indeg[t]==0:
            q.append(t)
assert len(order)==len(S)

# Longest busy run and maximum length to each terminal post-hole state.
longest={}
E={}
for s in reversed(order):
    ans={step(s):1} # immediate hole, counting its slot
    L=0
    for u in busy(s):
        L=max(L,longest[u]+1)
        for t,w in E[u].items():
            ans[t]=max(ans.get(t,0),w+1)
    longest[s]=L
    E[s]=ans
assert longest[zero]==34 and max(longest.values())==34

# Potential is supplied explicitly, not optimized by the checker.
special={(1,0,2,0,0),(1,1,1,0,0)}
assert special <= H
def phi(s):
    return int(s in special)
count=0
for s in H:
    for t,w in E[s].items():
        assert t in H
        assert w <= 34+phi(t)-phi(s)
        count+=1
assert count==23069
assert sum(w==35 for s in H for w in E[s].values())==228

# A periodic word of period 136 with alternating hole gaps 33,35.
blocks=(
    "43563743563475346357346534735634.",
    "3543673453643753463573463543763543.",
    "63453743563475346357346534735436.",
    "3453673453643753463573463543763453.",
)
assert list(map(len,blocks))==[33,35,33,35]
word="".join(blocks)
assert len(word)==136
assert set(word)==set("34567.")
for p in P:
    pos=[i for i,c in enumerate(word) if c==str(p)]
    gaps=[b-a for a,b in zip(pos,pos[1:]+[pos[0]+len(word)])]
    assert min(gaps)>=p
    print("agent",p,"occurrences",len(pos),"minimum cyclic gap",min(gaps))
holes=[i for i,c in enumerate(word) if c=="."]
gaps=[b-a for a,b in zip(holes,holes[1:]+[holes[0]+len(word)])]
assert gaps==[35,33,35,33]
print("reachable states",len(S),"post-hole states",len(H))
print("busy DAG longest",longest[zero])
print("hole-transition inequalities",count,"maximum gap edges",228)
print("potential support",sorted(special))
print("cycle holes",holes,"cyclic gaps",gaps)
print("PASS")
