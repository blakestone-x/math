from collections import Counter
from fractions import Fraction as Q
from itertools import product

def face(s):
    d={"+":1,"-":-1,"0":0}
    return tuple((x[0],d[x[1]],d[x[2]])for x in s.split())

def refl(a,s,t):return (a[0],a[1]*s,a[2]*t)
def rf(F,s,t):
    P=tuple(refl(a,s,t)for a in F)
    return P if s*t==1 else P[::-1]

I=face("A-0 A+0 B++ D++ D-+ B-+")
J=face("A+0 B+- S+- S++ B++")
H=face("D++ T++ T-+ D-+")
K=face("B++ S++ W++ T++ D++")
rows={}
for t in (1,-1):
    rows['I',0,t]=rf(I,1,t)
    rows['H',0,t]=rf(H,1,t)
for s in (1,-1):
    rows['J',s,0]=rf(J,s,1)
for s,t in product((1,-1),repeat=2):
    rows['K',s,t]=rf(K,s,t)
assert len(rows)==10
for f,F in rows.items():
    for s,t in product((1,-1),repeat=2):
        G=rows[refl(f,s,t)]
        R=rf(F,s,t)
        assert any(G==R[i:]+R[:i]for i in range(len(R)))

# Symbols u,v,gamma,t,eta, where eta is the full top DD turn;
# signs include orientation of the named arrows, not only the ambient reflection.
edge={};symbols={}
def mark(a,b,coeff):
    k=frozenset((a,b));assert k not in edge
    edge[k]=(a,b);symbols[k]=coeff
def unit(j,sg):
    return tuple(sg if i==j else 0 for i in range(5))
for s,t in product((1,-1),repeat=2):
    A,B,D,S,T=('A',s,0),('B',s,t),('D',s,t),('S',s,t),('T',s,t)
    for j,(a,b)in enumerate(((A,B),(B,D),(B,S),(D,T))):
        mark(a,b,unit(j,s*t))
for t in (1,-1):
    mark(('D',1,t),('D',-1,t),unit(4,t))
mark(('A',-1,0),('A',1,0),(0,0,0,0,0))
ops=Counter();tracks={k:[]for k in edge}
for f,F in rows.items():
    out=[0]*5
    for a,b in zip(F,F[1:]+F[:1]):
        k=frozenset((a,b))
        if k not in edge:continue
        sg=1 if edge[k]==(a,b)else-1
        tracks[k].append((f,sg))
        for i,h in enumerate(symbols[k]):out[i]+=sg*h
    ops[f]=tuple(out)
assert ops['I',0,1]==(2,2,0,0,1)
assert ops['J',1,0]==(-2,0,-2,0,0)
assert ops['H',0,1]==(0,0,0,2,-1)
assert ops['K',1,1]==(0,-1,1,-1,0)
assert all(len(U)==2 and U[0][1]==-U[1][1] for U in tracks.values())
types={k:set()for k in 'IJHK'}
for ((f,_),(g,_))in tracks.values():
    if f[0]!=g[0]:
        types[f[0]].add(g[0]);types[g[0]].add(f[0])
assert types=={'I':set('JHK'),'J':set('IK'),'H':set('IK'),'K':set('IJH')}
print('Two reflections preserve all ten oriented label cycles; quotient pressure adjacency and four exact turn equations pass.')

# Affine bearings, in pi/6 units, in the variables theta,u,v,t.
# The constant is taken modulo 12 only for comparing directions of rays.
zero=(0,0,0,0,0)
th=(0,1,0,0,0);u=(0,0,1,0,0);v=(0,0,0,1,0);t=(0,0,0,0,1)
def add_ang(*xs):return tuple(sum(x[i]for x in xs)for i in range(5))
def neg_ang(x):return tuple(-a for a in x)
def rot(x,k):return add_ang(x,(k,0,0,0,0))
def same_ang(a,b):return a[1:]==b[1:] and (a[0]-b[0])%12==0
def exact_triple(a,b,c):
    assert a[1:]==b[1:]==c[1:]
    p=sorted(x[0]%12 for x in (a,b,c))
    assert (p[1]-p[0],p[2]-p[1],p[0]+12-p[2])==(4,4,4)
def theta_fixed(x):return (x[0]+2*x[1],0,*x[2:])
def t_fixed(x):return (x[0]+x[4],x[1],x[2]-x[4],x[3]-x[4],0)

AB_end=add_ang(th,u)
BA=rot(AB_end,6);BS=rot(AB_end,-2);BD=rot(AB_end,2)
exact_triple(BS,BD,BA)
S_end=add_ang(BS,neg_ang(u))
assert same_ang(S_end,rot(th,-2)) and same_ang(theta_fixed(S_end),zero)
assert same_ang(theta_fixed(BD),(4,0,1,0,0))
exact_triple(theta_fixed(th),theta_fixed(neg_ang(th)),rot(zero,6))
BD_end=add_ang(BD,v)
DB=rot(BD_end,6);DD=rot(BD_end,2);DT=rot(BD_end,-2)
exact_triple(DT,DD,DB)
assert same_ang(theta_fixed(DD),(6,0,1,1,0))
assert same_ang(theta_fixed(DT),(2,0,1,1,0))
assert same_ang(theta_fixed(add_ang(DD,neg_ang(u),neg_ang(v))),rot(zero,6))
assert same_ang(t_fixed(theta_fixed(add_ang(DT,t))),rot(zero,3))
print('Exact affine bearings: all three rays at A, B, D have 120-degree increments; BS/DT arrive on their wall normals.')

def walk(P):
    U=Counter()
    for a,b in zip(P,P[1:]+P[:1]):
        assert a!=b
        U[min(a,b),max(a,b)]+=1 if a<b else -1
    return U
def same(P,Q):
    return all(P[e]==Q[e] for e in P.keys()|Q.keys())
def plus(*xs):
    U=Counter()
    for x in xs:U.update(x)
    return U
i=face("O00 A+0 B++ D++ M0+")
j=face("A+0 E+0 S++ B++")
h=face("M0+ D++ T++ N0+")
fi=face("A-0 O00 A+0 B++ D++ M0+ D-+ B-+")
fj=face("A+0 B+- S+- E+0 S++ B++")
fh=face("D++ T++ N0+ T-+ D-+ M0+")
for P,F,s,t in ((i,fi,-1,1),(j,fj,1,-1),(h,fh,-1,1)):
    assert same(plus(walk(P),walk(rf(P,s,t))),walk(F))
assert same(plus(walk(i),walk(j),walk(h),walk(K)),walk(face("O00 A+0 E+0 S++ W++ T++ N0+ M0+")))
print('Three signed half-face closures reconstruct their full walks coefficientwise; the four quadrant chains sum to the quarter-square boundary.')

# Cross-multiplication identities, with independent dummy pressure differences j,k,h.
# A polynomial dictionary is indexed by the tuple of exponents.
names="R r C g b jy ky hy ry Hu Hw Ht".split()
n=len(names)
def var(name):return {tuple(int(x==name)for x in names):1}
def tidy(a):return {k:v for k,v in a.items() if v}
def add(a,b):return tidy({k:a.get(k,0)+b.get(k,0)for k in a.keys()|b.keys()})
def neg(a):return {k:-v for k,v in a.items()}
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    o={}
    for i,x in a.items():
        for j,y in b.items():
            z=tuple(u+v for u,v in zip(i,j));o[z]=o.get(z,0)+x*y
    return tidy(o)
R,r,C,g,b,jy,ky,hy,ry,Hu,Hw,Ht=map(var,names)
s=add(jy,ky);Y=mul(R,ry);h=mul(r,Hu);k=mul(b,Ht);U=mul(g,Hw)
u=mul(R,jy);ub=mul(r,ky);v=mul(C,s);w=mul(g,hy);t=mul(b,add(s,hy))
assert not sub(sub(mul(mul(s,R),r),mul(u,add(R,r))),mul(R,sub(ub,u)))
upper=add(mul(mul(s,k),U),mul(mul(w,Hw),k))
assert upper==mul(mul(t,Ht),U)
assert sub(mul(mul(s,Y),h),mul(u,add(mul(ry,h),mul(Hu,Y))))==mul(mul(mul(R,ry),Hu),sub(ub,u))
print('Both pressure identities hold as polynomial equalities modulo u=R*(pI-pJ)=r*(pJ-pK); no length division is used.')

assert Q(1732,1000)**2<3 and Q(22,21)-Q(1732,2000)<Q(182,1000)
assert Q(1,2)*Q(8,1000)+Q(182,1000)*(Q(1,4)+Q(8,1000)**2)<Q(1,20)
assert Q(22,42)<Q(524,1000) and Q(524,8)<66
assert 1-Q(262,1000)**2/6>Q(98,100) and Q(98,100)**2>Q(1,2)
CENTER=[1538206496786983140054880747131573217788350,
1814470096982702909988830644614386205906301,
1195019093714830446985551248367590380271662,
1691123634651858818105048778172668571703736,
2611735116359630735129769829861126573595386,
2492811871091652162178186226465954872369496,
692240933901991561862548628242878182203714,
772653404652704737041794098862887504135240,
3771093417428292431866729578360072453989661]
assert all(Q(q,10**43)>Q(1,200)for q in CENTER)
print('Exact coarse constants and all nine positive loaded 2544 center margins pass.')
