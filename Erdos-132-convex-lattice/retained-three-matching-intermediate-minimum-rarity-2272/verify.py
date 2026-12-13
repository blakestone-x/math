"""Supplementary rational guards and abstract retained-component check."""
from fractions import Fraction as F
from itertools import combinations

D=F(6,5); M=F(1,5)
root=F('1.732')
assert root*root<3<F('1.733')**2
assert 1-M*M/4>F('.99')**2 and 1/(2*F('.99'))<F('.51')
assert 2*F('.51')*M<F('.21')
assert root>F('1.2')+(1-F('.6')**2)*M
assert root-M>D and root-M>4*M
assert D/(2*(1-M))==F(3,4)
assert F('2.64')**2<7 and (3*F('2.64')-F('1.733'))/16>F(1,3)
assert F('1.733')*M<F(1,2)
assert 3*F('3.6')+4*root>16 and F('3.6')**2<13
assert F('.21')<F('3.14')/12
assert 2*(1-M*M)>1
def cos(x):
    return 1-x*x/2+x**4/24-x**6/720
assert cos(F('.584'))>F(5,6) and cos(F('.409'))>F(11,12)
assert 4*F('.584')+2*F('.409')>F(22,7)
for u in range(12):
    for v in range(7):
        for i in range(max(v-1-u,0)):
            assert -4-v+i+i*(i-1)//2<=0
print("rational margins and exceptional-account inequalities: OK")

# A disjoint union of paths and odd cycles, allowing even more mixtures
# than planar diameter graphs can realize. Each part is (order, is-cycle).
def parts(n,start=(2,False)):
    if not n:
        yield ()
    for k in range(start[0],n+1):
        for iscycle in range(1+k%2):
            item=(k,bool(iscycle))
            if item<start:continue
            for tail in parts(n-k,item):
                yield (item,)+tail

total=tests=hits=0
for n in range(6,17):
    for q in parts(n):
        if sum(k//2 for k,c in q)<3:continue
        adj=[set() for _ in range(n)]
        edges=[];u=0
        for k,c in q:
            edges.extend((j,j+1) for j in range(u,u+k-1))
            if c:edges.append((u,u+k-1))
            u+=k
        for a,b in edges:
            adj[a].add(b)
            adj[b].add(a)
        total+=1
        for x,y in combinations(range(n),2):
            avoiding=[(a,b) for a,b in edges if x not in (a,b) and y not in (a,b)]
            assert avoiding
            tests+=1
            # Necessary crossing exchange for an adjacent unit pair in
            # retained hull order; omit actual order to enlarge the test.
            if all((a in adj[x] and b in adj[y]) or (b in adj[x] and a in adj[y])
                   for a,b in avoiding):
                assert q==((6,False),) and (x,y)==(1,4)
                hits+=1
assert hits==1
print("component lists:",total,"tested pairs:",tests,"exchange exceptions:",hits)
