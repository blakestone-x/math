"""Independent diagnostics for active marks and leaf budget. Python 3."""
from itertools import combinations
from collections import Counter

def alternating(x, y):
    i,j=x
    return bool((i<y[0]<j)^(i<y[1]<j))

def graphs(a):
    def walk(seq,allowed,unused):
        if not unused:
            yield seq
        for k,e in enumerate(allowed):
            rem = [g for g in allowed[k+1:] if set(g)&set(e) or alternating(e,g)]
            needed=unused-set(e)
            if needed<=set().union(*rem):
                yield from walk(seq+[e],rem,needed)
    yield from walk([], list(combinations(range(a),2)), set(range(a)))

for a in range(3,11):
    cases=pairs=forced=0
    for g in graphs(a):
        degree=Counter([i for e in g for i in e])
        k=Counter(v for e in g for v in e if degree[sum(e)-v]==1)
        leaf_tax=sum(v-1 for v in k.values())
        possible=set()
        for e in combinations(range(a),2):
            if e in g: continue
            for f in g:
                if set(f)&set(e) or alternating(e,f):continue
                w,x,y,z=sorted(e+f)
                if (w,y) not in g or (x,z) not in g: break
            else:
                possible.add(e)
        assert len(possible)<=a-leaf_tax
        cuts=[(x+.5,y+.5) for x,y in combinations(range(a),2)
              if all(alternating(f,(x+.5,y+.5)) for f in g)]
        for choice in range(1<<len(cuts)):
            pick=[f for i,f in enumerate(cuts) if (choice>>i)&1]
            if any(set(e)&set(f) or not alternating(e,f) for e,f in combinations(pick,2)): continue
            after=sum(all(alternating(e,f) for f in pick) for e in possible)
            assert after+2*len(pick)+leaf_tax<=a
            forced+=1
        cases+=1; pairs+=len(possible)
    print('active count, graphs, possible marks, cut subfamilies:',a,cases,pairs,forced)
for k in range(1,257):
    for l in range(257):
        assert 3*(min(2*k,2*l,k+l-1)-1)<=4*(k-1)+2*l
print('leaf group charge checks:',256*257)
