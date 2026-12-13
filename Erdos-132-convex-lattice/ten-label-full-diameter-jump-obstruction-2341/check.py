"""Small exhaustive integer check of ratio stabbing; auxiliary to the proof.
All intervals closed, repeated labels permitted, mandatory final value 64.
"""
from itertools import combinations_with_replacement as C
assert __debug__
target=64
points=(1,2,3,4,5,8,12,15,16,17,24,32,48,63,64)
slots=sorted(C(points,2),key=lambda I:I[1])
def greedy(values,k):
    x=0
    for a,b in values:
        while x<a:
            if not k:return False
            x=b if x==0 else min(4*x,b)
            k-=1
    return x*4**(k+1)>=target
for k in (1,2,3):
    labels=[p for p in C(range(1,target+1),k)
            if all(x*4>=y for x,y in zip(p,p[1:]+(target,)))]
    cells=[]
    for a,b in slots:
        cells.append(sum(1<<i for i,p in enumerate(labels) if any(a<=v<=b for v in p)))
    cnt=hits=0
    for indices in C(range(len(slots)),3):
        i,j,l=indices
        feasible=bool(cells[i]&cells[j]&cells[l])
        assert greedy([slots[i],slots[j],slots[l]],k)==feasible
        hits+=feasible
        cnt+=1
    print('k',k,'palettes',len(labels),'triples',cnt,'accepted',hits)
