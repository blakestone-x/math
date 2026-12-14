#!/usr/bin/env python3
"""Exact rational normal-measure barrier for the labeled topology in 2762."""
N=10
E=((0,1),(0,7),(0,8),(0,9),(1,2),(1,3),(1,9),(2,3),(3,4),(3,9),(4,5),(4,9),(5,6),(5,7),(5,9),(6,7),(7,8),(7,9))
from fractions import Fraction as Q
GEN_WORD=tuple(map(int,"001010101"))
G=4835;h=40;D=10**9
data=[0]*733
for j,w in (
    (0,80187678),
    (1,80174387),
    (2,27341359),
    (38,64428726),
    (39,80179272),
    (53,23043727),
    (54,109237443),
    (98,28936105),
    (99,71762266),
    (100,71795874),
    (101,71766095),
    (102,71786031),
    (103,30448480),
    (126,79557925),
    (127,84892881),
    (160,56357800),
    (161,56373471),
    (162,38371796),
    (196,1160283),
    (197,56368722),
    (198,56371665),
    (199,56353042),
    (205,71681727),
    (206,51532084),
    (252,94564685),
    (253,76819059),
    (289,57004138),
    (290,61275895),
    (291,61277098),
    (292,61275522),
    (293,24847715),
    (330,91080807),
    (331,182236341),
    (332,35253956),
    (378,93775578),
    (379,110676068),
    (380,2770633),
    (419,127052100),
    (420,163286813),
    (465,115062448),
    (466,65757061),
    (498,68254244),
    (499,98903143),
    (500,98942212),
    (501,43243995),
    (545,2398440),
    (546,108522930),
    (592,111482052),
    (593,102452623),
    (630,70968137),
    (631,141915364),
    (632,66133965),
    (668,67401848),
    (669,119451758),
    (670,59728579),
    (680,138256316),
    (719,81865333),
    (720,210384218),
    (721,230389068),
    (722,290348784),
    (723,339850680),
    (724,290764277),
    (725,369385043),
    (726,419286711),
    (727,276881133),
    (728,303832157),
    (729,346889900),
    (730,277116012),
    (731,375994088),
    (732,268877930)
):data[j]=w
assert len(data)==733 and all(type(s) is int and s>=0 for s in data)
t=tuple(map(Q,"0,5109/64916,9039/57070,22801/94973,17803/54792,33461/80782,36989/72595,58471/95416,46041/63370,59807/70025".split(",")))
f0=[((1-r*r)/(1+r*r),2*r/(1+r*r)) for r in t]
n=tuple(v for z in (f0,[(-y,x) for x,y in f0],[(-x,-y) for x,y in f0],[(y,-x) for x,y in f0]) for v in z)
assert len(set(n))==40 and all(x*x+y*y==1 for x,y in n)
assert all(n[(k+20)%40]==(-x,-y) for k,(x,y) in enumerate(n))
assert all(n[k][0]*n[(k+1)%h][1]-n[k][1]*n[(k+1)%h][0]>0 for k in range(h))
tt=[(-y,x) for x,y in n]; wall=[]
k=0
for i,w in enumerate(GEN_WORD):
    for z in range(w+1):wall.append((i,(k+z)%4))
    k=(k+w)%4
assert len(E)==18 and len(wall)==13
Val=[list(Q(data[j*h+k],D) for k in range(h)) for j in range(len(E))]
ww=[Q(z,D) for z in data[len(E)*h:]]
for s in range(4):
    ids=[j for j,e in enumerate(wall) if e[1]==s]
    r=max(ids,key=lambda j:ww[j]);ww[r]+=1-sum(ww[j] for j in ids)
    assert all(ww[j]>=0 for j in ids)
    for j in ids:ww[j]=Q(999999,1000000)*ww[j]+Q(1,1000000*len(ids))
    assert all(ww[j]>0 for j in ids) and sum(ww[j] for j in ids)==1
def measures(keep):
    L=[[Q(0)]*h for _ in range(N)]
    for e,(i,j) in enumerate(E):
        if (i in keep)!=(j in keep):
            for z in range(h):
                k=i if i in keep else j
                L[k][z if i in keep else (z+20)%h]+=Val[e][z]
    for z,(i,j) in enumerate(wall):
        if i in keep:L[i][((j+3)%4)*10]+=ww[z]
    return L
def balance(l):return [sum(l[i]*n[i][j] for i in range(h)) for j in range(2)]
L=[measures({i})[i] for i in range(N)]
res=list(map(balance,L))
assert all(sum(v[j] for v in res)==0 for j in range(2))
A={i:[] for i in range(N)}
for e,(i,j) in enumerate(E):
    A[i].append((j,e));A[j].append((i,e))
parent={0:None};q=[0]
for a in q:
    for j,e in A[a]:
        if j not in parent:parent[j]=(a,e);q.append(j)
assert len(q)==N
cost=Q(0)
for i in q[1:][::-1]:
    a,e=parent[i];orientation=1 if i==E[e][0] else -1
    for j in range(2):
        f=-res[i][j]*orientation
        k=j*10+(20 if f<0 else 0)
        Val[e][k]+=abs(f);cost+=abs(f)
        res[a][j]+=res[i][j];res[i][j]=Q(0)
assert res[0]==[0,0]
for l in Val:
    for j in range(h):l[j]+=Q(1,10**6)
def area(l):
    x=y=S=Q(0)
    for v,(a,b) in zip(l,tt):
        p,q=x+a*v,y+b*v
        S+=x*q-y*p
        x,y=p,q
    assert x==0 and y==0
    return S/2
floor=[area(measures({i})[i]) for i in range(N)]
assert min(floor)>Q(1,10)
value=sum(sum(l) for l in Val)
assert value<Q("4.2248")<Q("4.229706")
print("topology",G,"directions",h,"incident edges",len(E),"wall runs",len(wall))
assert 0<cost<Q("0.0000007")
assert Q("4.2247")<value<Q("4.2248")
print("exact correction < 0.0000007; 4.2247 < pseudo cost < 4.2248")

potential=[]
for mask in range(1,1023):
    keep={i for i in range(10) if (mask>>i)&1}
    L=measures(keep)
    s=area([sum(r[i] for r in L) for i in range(h)])
    assert s>Q(len(keep),10)
    potential.append(s-Q(len(keep),10))
assert min(potential)>Q(3,200000)
print("1,022 signed union polygons closed; each area excess > 3/200000")
print("explicit dual edges",E)
degree=[sum(i in e for e in E) for i in range(N)]
b=[(Q(1,2) if GEN_WORD[i] else Q(1))-Q(degree[i]-1,3) for i in range(9)]+[2-Q(degree[9],3)]
assert sum(b)==0
ell=[sum(l) for l in Val]
A=[[Q(0) for j in range(9)]+[b[i]] for i in range(9)]
for (i,j),l in zip(E,ell):
    if i<9:A[i][i]+=l
    if j<9:A[j][j]+=l
    if j<9 and i<9:A[i][j]-=l;A[j][i]-=l
for i in range(9):
    j=next(j for j in range(i,9) if A[j][i])
    A[i],A[j]=A[j],A[i]
    A[i]=[x/A[i][i] for x in A[i]]
    for j in range(9):
        if i!=j:
            v=A[j][i];A[j]=[x-v*y for x,y in zip(A[j],A[i])]
P=[row[-1] for row in A]+[Q(0)]

for i in range(N):
    read=sum(l*(P[i]-P[j if i==k else k]) for (k,j),l in zip(E,ell) if i==k or i==j)
    assert read==b[i]
# Match signless chord law against the exact vector from the shared normals.
def at(x,terms):return sum((-1)**j*x**(2*j+1)/Q(2*j+1) for j in range(terms))
pimax=Q("3.141592653590")
assert 16*at(Q(1,5),11)-4*at(Q(1,239),12)<pimax
e=E.index((1,2));phi=ell[e]*(P[1]-P[2])
assert 0<abs(phi)*pimax/2<Q(3,25)
dx=sum(Val[e][k]*tt[k][0] for k in range(h))
dy=sum(Val[e][k]*tt[k][1] for k in range(h))
assert dx*dx+dy*dy<Q("0.311")**2
assert ell[e]*(1-Q(3,25)**2/6)>Q("0.320")
print("1|2: pseudo chord < 0.311; pressure-forced circular chord > 0.320")
print("PASS exact relaxation barrier; not an embedded partition")
