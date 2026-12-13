"""Independent 1872 diagnostics. All integers; no coordinates or floats.
Generate one half-period of the *step word*, not a clique extension search."""
from itertools import combinations as C, product
from collections import Counter

def words(total):
    if total==0:
        yield ()
        return
    for p in [(0,1),(1,0),(1,1)]:
        if total>=sum(p):
            for w in words(total-sum(p)):
                yield (p,)+w

def is_cross(e,f):
    a,b=e; c,d=f
    return a<c<b<d or c<a<d<b

def replay(a):
    seen=set(); markcount=cutpairs=sets=0
    candidates=list(C(range(a),2))
    for w in words(a):
        if w[-1][1]!=1:continue  # row 0 starts after a positive x step
        x=0; y=sum(s for s,t in w)
        path=[]; rows=[[] for _ in range(a)]
        for dx,dy in w+tuple((t,s) for s,t in w):
            if not x<y<x+a: break
            rows[x].append(y); path.append((x,y))
            x+=dx; y+=dy
        if len(path)!=2*len(w): continue
        E=frozenset((x,y) for x,y in path if y<a)
        assert len(E)==len(w) and E not in seen
        seen.add(E)
        assert all(set(e)&set(f) or is_cross(e,f) for e,f in C(E,2))
        assert all(rows)
        L={i for i in range(a) if len(rows[i])==len(rows[(i+1)%a])==1
           and rows[i][0]%a==rows[(i+1)%a][0]%a}
        assert len(L)==sum(k-1 for k in Counter(row[0]%a for row in rows if len(row)==1).values())
        cuts=[(i,j) for i,j in candidates if all(is_cross((2*i+1,2*j+1),(2*r,2*s)) for r,s in E)]
        assert len(set(x for e in cuts for x in e))==2*len(cuts)
        assert not L.intersection(x for e in cuts for x in e)
        assert all(is_cross(e,f) for e,f in C(cuts,2))
        for i,j in cuts:
            assert rows[i][-1]%a==j and rows[j][-1]%a==i
        marks={}
        for i,j in candidates:
            if (i,j) in E: continue
            ok=True
            for r,s in E:
                if r in (i,j) or s in (i,j) or is_cross((i,j),(r,s)): continue
                u,v,g,h=sorted([i,j,r,s])
                if (u,g) not in E or (v,h) not in E:
                    ok=False;break
            if not ok:continue
            ex=[s for s,t in [(i,j),(j,i+a)] if rows[s][-1]<t]
            assert len(ex)==1
            u,=ex
            assert u not in marks and u not in L
            assert (rows[u][-1]+1)%a==(i+j-u)%a
            marks[u]=(2*i,2*j)
        for i,j in cuts:
            for x in (i,j):
                assert x not in marks or not is_cross(marks[x],(2*i+1,2*j+1))
        markcount+=len(marks); cutpairs+=len(cuts); sets+=1<<len(cuts)
    print('a, words, active candidates, cut gap pairs, subsets:',a,len(seen),markcount,cutpairs,sets)

for a in range(3,13):replay(a)

# Order matrices, full endpoint support, all cut disjointness and
# possible extremal outer links on both sides. Cardinalities <=4 per side.
nc=0
for r,s in product(range(1,5),repeat=2):
    edges=[(i,r+2+j) for i,j in product(range(1,r+1),range(1,s+1))]
    tested=0
    for k in range(max(r,s),r+s):
        for G in C(edges,k):
            if len(set(z for e in G for z in e))!=r+s:continue
            if any(not set(e)&set(f) and not is_cross(e,f) for e,f in C(G,2)):continue
            links=[(i,j) for i,j in product(range(1,r+1),[r+2,r+3+s])]
            links+=[(i,j) for i,j in product([0,r+1],range(r+3,r+3+s))]
            eligible=[e for e in links if all(set(e)&set(f) or is_cross(e,f) for f in G)]
            assert len(eligible)<=4 and len(eligible)+k<=r+s+3
            nc+=1
print('cut-order patterns:',nc)

# Arc forest on a linear common lift. Offset=0 is a matching.
tests=0
for d in range(5):
    for K in range(1,1<<7):
        for J in range(1<<7):
            parent=list(range(14))
            def rep(i):
                while parent[i]!=i:i=parent[i]
                return i
            count=0
            for i in range(7):
                if not K>>i&1:continue
                for j in {i-d,i+d}:
                    if not 0<=j<7 or not J>>j&1:continue
                    a,b=rep(i),rep(j+7)
                    assert a!=b
                    parent[a]=b; count+=1
            k,l=K.bit_count(),J.bit_count()
            assert count<=min(2*k,2*l,k+l-1)
            assert 3*(k-1+count)<=3*k+4*(k-1)+2*l
            tests+=1
print('lifted forest tests:',tests)
print('PASS')
