"""Exact abstract diameter-word diagnostics for the active near-diameter strip.
Python 3.9+, standard library. Enumerated words need not be geometrically realizable.
"""
from itertools import product, combinations
from collections import Counter
if not __debug__: raise RuntimeError('enable assertions')
def run(word,c):
    h=len(word)
    s=word.count('B')
    a=h+s
    if a<3:return
    W=word+tuple({'X':'Y','Y':'X','B':'B'}[v] for v in word)
    z=word.count('X')+s
    x,y=0,z
    cells=[]
    for t in W:
        if not x<y<x+a:return
        cells.append((x,y))
        x+=t!='Y'
        y+=t!='X'
    assert (x,y)==(a,a+z)
    assert all(cells[i+h]==(v,u+a) for i,(u,v) in enumerate(cells[:h]))
    def pair(x,y):return tuple(sorted((x%a,y%a)))
    D={pair(x,y) for x,y in cells}
    assert len(D)==h
    c['lifts']+=1
    c['with_B' if s else 'no_B']+=1
    def cell(i):
        q,r=divmod(i,2*h)
        x,y=cells[r]
        return x+q*a,y+q*a
    def step(i):return W[i%(2*h)]
    first={};last={}
    for r in range(-2*h,4*h):
        u,v=cell(r)
        first.setdefault(v,r)
        last[u]=r
    slots=extensions=0
    exposed=set()
    for r in range(2*h):
        if step(r)=='B':
            w1,v=cell(r)
            assert cell(r+1)==(w1+1,v+1)
            w=w1+1
        elif step(r-1)=='X' and step(r)=='Y':
            w,v=cell(r)
        else:continue
        slots+=1
        for i in range(w-1,w-a,-1):
            if pair(i,v) not in D or not i<v<i+a:break
            for j in range(v+1,v+a):
                if pair(w,j) not in D or not w<j<w+a or j>=i+a:break
                key=pair(i,j)
                assert key not in D and key not in exposed
                exposed.add(key)
                depth=w-1-i+j-v-1
                c['cells']+=1
                if depth==1:extensions+=1
                c['max_depth']=max(c['max_depth'],depth)
    b=sum(t!='B' and step(r-1)=='B' for r,t in enumerate(word))
    u=sum(t!='B' and step(r-1)==t for r,t in enumerate(word))
    L=sum(t!='B' and step(r-1)!=t and step(r+1)==t for r,t in enumerate(word))
    assert slots==a-b-u and extensions<=2*b+2*L
    c['slots']+=slots
    c['extensions']+=extensions
    for x,y in combinations(range(a),2):
        if (x,y) in D:continue
        c['nondiameters']+=1
        orient=[(i,j) for i,j in ((x,y),(y,x+a)) if last[i]<first[j]]
        assert len(orient)==1
        i,j=orient[0]
        # Test each disjoint diameter by cyclic order alone.
        survives=True
        for r,t in D:
            if i in (r,t) or j%a in (r,t):continue
            quad=sorted([i,j%a,r,t])
            diagonals=[pair(quad[z],quad[z+2]) for z in range(2)]
            if (x,y) not in diagonals and not D.intersection(diagonals):
                survives=False
                break
        assert survives==((x,y) in exposed)
c=Counter()
for h in range(1,9):
    for w in product('XYB',repeat=h):run(w,c)
for tag in sorted(c):print(tag,c[tag])
