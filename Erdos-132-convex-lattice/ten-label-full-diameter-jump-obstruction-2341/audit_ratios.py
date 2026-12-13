"""Integer deadline DP versus two continuous interval relaxations.

These are finite diagnostic data only. The continuum argument uses the
ordered inequalities, not this integer enumeration.
"""
from itertools import combinations_with_replacement

assert __debug__
TOP=64
ALL=(1<<TOP)-1
def interval(a,b):
    return ((1<<b)-1)^((1<<(a-1))-1)

def exact(boxes):
    # Bit p-1 means p is attainable as the last low label and every
    # interval ending at or before p has been hit. At x >= p the only
    # forbidden jump goes strictly over a whole unhit interval.
    stop=[0]*(TOP+1)
    for a,b in boxes:
        stop[b]=max(stop[b],a)
    limit=0
    possible=0
    incoming=[]
    last=0
    for x in range(1,TOP+1):
        if not limit:
            possible |= 1<<(x-1)
        incoming.append(interval(max(1,(x+3)//4,limit),x))
        limit=max(limit,stop[x])
        last=max(last,stop[x])
    good=interval(max(last,(TOP+3)//4),TOP)
    result=[]
    for step in range(1,9):
        if step>=5:
            result.append(bool(possible & good))
        possible=sum(1<<j for j,mask in enumerate(incoming) if mask & possible)
    return result

def forward(boxes,budget):
    c=0
    for a,b in sorted(boxes,key=lambda v:v[1]):
        while c<a:
            if not budget:
                return False
            c=min(4*c,b) if c else b
            budget-=1
    return c*4**(budget+1)>=TOP

def backwards(boxes,budget):
    x=TOP*(4**8)
    start=True
    for a,b in sorted(boxes,reverse=True):
        while start or x>b*(4**8):
            if not budget:
                return False
            assert x%4==0
            start=False
            x=max(x//4,a*(4**8))
            budget-=1
    return True

# Includes repeated forced points, single-tick slips from exact ratio
# bridges, and intervals including the forced unit at either endpoint.
slots=[(a,a) for a in (1,2,3,4,5,15,16,17,63,64)]+[(1,2),(2,4),(3,5),
        (4,15),(4,16),(15,17),(17,63),(4,64)]
total=0
success=[0]*4
for ix in combinations_with_replacement(range(len(slots)),5):
    base=[slots[i] for i in ix]
    for extra in ([],[(8,9),(19,21),(23,31),(42,47)]):
        row=base+extra
        want=exact(row)
        total+=1
        for j,out in enumerate(want):
            assert forward(row,j+5)==out==backwards(row,j+5)
            success[j]+=out
print("interval lists",total,"integer and directed comparisons",4*total)
for k,v in enumerate(success,5):
    print("budget",k,"accepted",v,"rejected",total-v)
