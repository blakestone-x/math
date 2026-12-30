# Independent source transcription; deterministic integer verification (no LP solver).
from collections import Counter
base=[tuple(map(int,s)) for s in '1249 1269 1569 1589 1489 1458 1457 4578 1256 0125 0256 0123 1234 1347'.split()]
maps=[(0,1,2,3,4,5,6,7,8,9),(0,10,2,3,4,11,6,7,8,12),(9,13,8,5,7,14,4,1,3,15),(9,16,6,5,0,17,2,1,3,18),(12,19,8,11,7,20,4,10,3,21),(12,22,6,11,0,23,2,10,3,24)]
def mask(q): return sum(1<<x for x in q)
def sub(f):
    s=f
    while True:
        yield s
        if not s: break
        s=(s-1)&f
T=set(mask(m[i] for i in f) for m in maps for f in base)
assert len(T)==84
faces=set(s for t in T for s in sub(t))
assert [sum(s.bit_count()==k for s in faces) for k in range(5)]==[1,25,131,191,84]
pos=[(2,),(3,),(4,),(13,14),(1,7,13,14),(3,7,13,14),(4,8,13,14),(8,9,13,14),(3,13,15),(4,13,15),(17,),(0,1,17),(6,9,17),(0,3,16,17),(2,6,16,17),(2,16,18),(3,16,18),(19,20),(3,7,19,20),(4,8,19,20),(7,10,19,20),(8,12,19,20),(3,19,21),(4,19,21),(22,23),(0,3,22,23),(2,6,22,23),(0,10,22,23),(6,12,22,23),(2,22,24),(3,22,24)]
neg=[(3,13),(4,13),(1,13,14),(7,13,14),(8,13,14),(9,13,14),(3,15),(4,15),(2,16),(3,16),(0,17),(1,17),(6,17),(9,17),(2,18),(3,18),(3,19),(4,19),(7,19,20),(8,19,20),(10,19,20),(12,19,20),(3,21),(4,21),(2,22),(3,22),(0,22,23),(6,22,23),(10,22,23),(12,22,23),(2,24),(3,24)]
P=set(map(mask,pos));N=set(map(mask,neg))
assert len(P)==31 and len(N)==32 and not P&N and P|N<=faces
def w(s):return int(s in P)-int(s in N)
hist=Counter(sum(w(s|b) for s in sub(t^b)) for t in T for b in sub(t))
assert sum(hist.values())==1344 and min(hist)>=0
assert sum(map(w,faces))==-1
print('f vector (1,25,131,191,84); support 63; mass -1; interval histogram',sorted(hist.items()))
# exact source gluing equality; boundary triangles of the accumulated ball and incoming ball.
A=[(0,2,6),(0,2,3),(2,3,4),(3,4,7),(4,7,8)]
previous=set()
for j,m in enumerate(maps):
    tt={mask(m[i] for i in f) for f in base}
    ff={x for t in tt for x in sub(t)}
    if j:
        aa={mask(m[i] for i in f) for f in A}
        af={x for t in aa for x in sub(t)}
        pf={x for t in previous for x in sub(t)}
        assert ff&pf==af
        assert all(sum((t&a)==a for t in previous)==1 and sum((t&a)==a for t in tt)==1 for a in aa)
    previous|=tt
print('all five induced boundary-disk gluing intersections checked')
def check_shelling(facets):
    old=set()
    for j,f in enumerate(facets):
        t=mask(f)
        if j:
            intersect=old&set(sub(t))
            ridge=[x for x in intersect if x.bit_count()==len(f)-1]
            assert ridge and len(ridge)<len(f)
            assert intersect=={x for a in ridge for x in sub(a)}
        old.update(sub(t))
check_shelling(base);check_shelling(A)
print('base 14-tetrahedron and 5-triangle disk shellings checked')
# Separate replay of author's structural signed expression, not our independent LP certificate.
Spos=[(4,5),(4,8,9),(5,7),(1,8),(5,8,9),(5,7,8)]
Sneg=[(1,4,8,9),(1,4,5,8),(4,5,7),(1,5,8,9),(4,5,7,8)]
tau={0:7,7:0,2:4,4:2,6:8,8:6,1:1,3:3,5:5,9:9}
wa=Counter({1<<v:1 for v in (2,3,4,14,17,20,23)})
for m in maps[2:]:
    for refl in [False,True]:
        def im(f): return mask(m[tau[v] if refl else v] for v in f)
        for f in Spos: wa[im(f)]-=1
        for f in Sneg: wa[im(f)]+=1
assert set(wa)<=faces and sum(wa.values())==-1
assert Counter(v for v in wa.values() if v)=={-1:48,1:47}
ha=Counter(sum(wa[s|b] for s in sub(t^b)) for t in T for b in sub(t))
assert ha=={0:982,1:338,2:22,3:2}
print('author support 95; interval histogram',sorted(ha.items()))
# Family exact source recursion, inspect 6-leaf row-column witnesses at k=3..7.
levels={format(i,'02b'):maps[i+2] for i in range(4)}
for k in range(3,8):
    nxt={}
    for J,m in sorted(levels.items()):
        x=3*2**k+6*int(J,2)
        nxt[J+'0']=(m[9],x+1,m[8],m[5],m[7],x+2,m[4],m[1],m[3],x+3)
        nxt[J+'1']=(m[9],x+4,m[6],m[5],m[0],x+5,m[2],m[1],m[3],x+6)
    levels=nxt
    for l in range(2**(k-3)):
        pref=format(l,'0%db'%(k-3)) if k>3 else ''
        leaves=[[levels[pref+s] for s in row] for row in [('000','001','010'),('100','101','110')]]
        assert all(len({m[8] for m in row})==1 for row in leaves)
        assert all(leaves[0][c][6]==leaves[1][c][6] for c in range(3))
        assert len(set(m[v] for row in leaves for m in row for v in [6,8]))<=5
print('source binary recursion k3..7 checked 31 six-leaf blocks')
