"""Independent finite arithmetic/word diagnostics; theorem.md proves the general result."""
from fractions import Fraction as F
from itertools import product
if not __debug__:
    raise RuntimeError('Enable assertions.')
D=F(231,200)
assert D*D>F(4,3)
assert (D+1)*(1-2*D/3)>F(49,100)
assert 35+10*D-34*D*D>0 and 20**2*3>31**2
assert 2*(D+1)/3<3-D and D< F(7,5)
assert F(7,9)>F(5,6)**2
assert F(4,3)<2*F(7,9)
assert (D+1)**2<F(9,4)*3
assert (1+D)**2<F(25,9)*3
assert F(433,500)**2<F(3,4)
assert F(7,9)-F(1,4)>F(18,25)**2
assert F(7,3)/(4*(1+F(433,500))*(F(433,500)+F(18,25)))<F(1,5)
assert 6*(D-1)<D+1 and F(2,9)<F(49,100)
assert F(4,5)*F(49,100)==F(49,125)
a=F(49,125)
assert (a+F(2,9)/a)/2<F(3,5)
assert 4*a*F(4,5)**2>1
assert F(5,4)*(1-F(49,100))<1
print('scale and angular rational guards passed')
# Right half-disk comparison in coordinates relative to its center J.
# Terms U=(u,v), V=R0-J=(a,b), a,b>=0. Radius R>=|U|.
cases=0
for a,b,u,v in product(range(1,10),range(10),range(10),range(-9,10)):
    for R in (9,10):
        if u*u+v*v>R*R: continue
        gap=a*a+(b+R)**2-((a-u)**2+(b-v)**2)
        assert gap==R*R-u*u-v*v+2*a*u+2*b*(R+v)>=0
        if u*u+v*v<R*R:assert gap>0
        cases+=1
print('right half-disk substitutions',cases)
# Diameter cells in a single component. Repeated-coordinate runs
# suppress their internal mates. Check each switch at a hidden vertex
# is supplied by an adjacent non-leaf extreme, not a hidden neighbor.
words=fans=0
for m in range(1,12):
    for moves in product((0,1),repeat=m):
        cur=[0,100];cells=[tuple(cur)]
        for j in moves:
            cur[j]+=1;cells.append(tuple(cur))
        adj={x:set() for C in cells for x in C}
        for x,y in cells:adj[x].add(y);adj[y].add(x)
        switches=set()
        for X,Y,Z in zip(cells,cells[1:],cells[2:]):
            if X[0]!=Z[0] and X[1]!=Z[1]:
                switches.add((X[0],Z[1]) if Y[0]==Z[0] else (Z[0],X[1]))
        for o,links in adj.items():
            if len(links)<3:continue
            fans+=1
            a,b=min(links),max(links)
            hidden=set(range(a+1,b));owners=set()
            assert all(adj[x]=={o} for x in hidden)
            for x in hidden:
                for pair in switches:
                    if x not in pair:continue
                    z=next(y for y in pair if y!=x)
                    assert any(abs(v-x)==1 and z in adj[v] and len(adj[v])>1 for v in (a,b))
                    owners.add(x)
            e=sum(len(adj[v])>1 for v in (a,b))
            assert len(owners)<=min(len(hidden),e)
            assert 2+min(len(hidden),e)==3*len(hidden)-2*(len(hidden)-1)-max(0,len(hidden)-e)
        words+=1
print('diameter words',words,'hidden fans',fans)
# Sum the local charges for small profiles; use an independent
# decomposition of occupied steps, missing vacancy directions and seams.
V=[(0,0,0)]
for v in range(1,4):
    V.append(sorted(set((sum(x for x,y in cells),sum(y for x,y in cells),
                         sum(x for x,y in cells if y==2))
                   for cells in product(list(product(range(3),repeat=2)),repeat=v))))
V[0]=[(0,0,0)]
O=[]
for q in range(4):
    O.append(sorted(set((sum(m),sum(abs(w-2) for w in m),sum(min(2*w,4) for w in m))
                for m in product(range(5),repeat=q))))
profiles=zero=0
for q in range(4):
    v=3-q
    for (f,bl,credit),(w,paid,local) in product(V[v],O[q]):
        for i,bs,ell,u,js in product(range(2),range(2),range(2 if q else 1),range(2),range(3)):
            k,t,stars,s=3,12,2,4
            c=2*q+2*ell+int(q>0)
            b=bs+bl
            n=t+u+c+s+2*v-f+i+js
            r0=v-f-b-u-i-w-ell
            B=credit if i else 0
            save=u # sample hidden contribution: one hidden leaf at a fork, if present
            Omega=k-stars+bs+bl-B+2*ell+paid+save
            assert Omega>=0
            Z=min(js,1)
            strip=c-q+w
            columns=t+s+b-(2*k-stars)+3*u-save
            pool=3*i+v+f+B+local
            rhs=n-2*r0-Omega-Z
            assert strip+columns+pool+js-Z==rhs
            assert rhs>=2*u+js-Z
            if r0>=0 and f>=v:
                assert r0==u==i==w==ell==b==0 and f==v
                zero+=1
            profiles+=1
print('ledger substitutions',profiles,'zero-debit tests',zero)
