"""Finite incidence checks complementing the analytic turning argument."""
from collections import defaultdict, Counter
from itertools import product

def reflect(v,s,t):
    kind,x,y=v
    return kind,x*s,y*t

def nodes(symbol):
    sign={'-':-1,'+':1,'0':0}
    return tuple((z[0],sign[z[1]],sign[z[2]])for z in symbol.split())

I=nodes('A-0 A+0 B++ D++ D-+ B-+')
J=nodes('A+0 B+- S+- S++ B++')
H=nodes('D++ T++ T-+ D-+')
K=nodes('B++ S++ W++ T++ D++')
rows={}
def polygon(label,base,s,t):
    L=base if s*t>0 else base[::-1]
    rows[label]=tuple(reflect(v,s,t)for v in L)
for t in (1,-1):
    polygon(('I',0,t),I,1,t)
    polygon(('H',0,t),H,1,t)
for s in (1,-1):
    polygon(('J',s,0),J,s,1)
for s,t in product((1,-1),repeat=2):
    polygon(('K',s,t),K,s,t)
assert len(rows)==10

from math import pi,sin,cos,hypot
CENTER=[
    1538206496786983140054880747131573217788350,
    1814470096982702909988830644614386205906301,
    1195019093714830446985551248367590380271662,
    1691123634651858818105048778172668571703736,
    2611735116359630735129769829861126573595386,
    2492811871091652162178186226465954872369496,
    692240933901991561862548628242878182203714,
    772653404652704737041794098862887504135240,
    3771093417428292431866729578360072453989661,
]
a,R,C,g,r,b,u,v,t=[z/10**43 for z in CENTER]
edges=[(('A',-1,0),('A',1,0))]
for s,t0 in product((1,-1),repeat=2):
    A,B,D,S,T=('A',s,0),('B',s,t0),('D',s,t0),('S',s,t0),('T',s,t0)
    edges.extend([(A,B),(B,D),(B,S),(D,T)])
for t0 in (1,-1): edges.append((('D',1,t0),('D',-1,t0)))
site=list(dict.fromkeys(z for p in edges for z in p))
use={e:[None,None] for e in edges}
P={f:0. if f[0]=='I' else -u/R if f[0]=='J' else (u+v)/g if f[0]=='H' else -v/C for f in rows}
for f,L in rows.items():
    for A,B in zip(L,L[1:]+L[:1]):
        if (A,B) in use:use[A,B][0]=f
        if (B,A) in use:use[B,A][1]=f
Le=[2*a]+[R,C,r,b]*4+[2*g,2*g]
tau=[l*(P[L]-P[J]) for l,(L,J) in zip(Le,use.values())]
theta=[0.]*19
for i,(s,t0) in enumerate(product((1,-1),repeat=2)):
    j=1+4*i
    theta[j+2]=(0 if s==1 else pi)-tau[j+2];theta[j+3]=t0*pi/2-tau[j+3]
    theta[j+1]=theta[j+2]+s*t0*2*pi/3;theta[j]=theta[j+2]+s*t0*pi/3-tau[j]
theta[17]=theta[4]+2*pi/3;theta[18]=theta[8]-2*pi/3;theta[0]=theta[9]-2*pi/3
def sinc(x):return sin(x)/x if x else 1.
V=[(l*sinc(t0/2)*cos(o+t0/2),l*sinc(t0/2)*sin(o+t0/2))for l,t0,o in zip(Le,tau,theta)]
G=defaultdict(list)
for (A,B),(x,y) in zip(edges,V):G[A].append((B,x,y));G[B].append((A,-x,-y))
Q={site[0]:(0.,0.)};front=[site[0]]
for A in front:
    for B,x,y in G[A]:
        if B not in Q:Q[B]=(Q[A][0]+x,Q[A][1]+y);front.append(B)
assert len(Q)==18
px=.5-Q[('S',1,1)][0];py=.5-Q[('T',1,1)][1]
Q={k:(x+px,y+py)for k,(x,y)in Q.items()}
for s,t0 in product((1,-1),repeat=2):Q['W',s,t0]=(s/2,t0/2)
def det(A,B):return A[0]*B[1]-A[1]*B[0]
areas={f:sum(det(Q[A],Q[B])/2 for A,B in zip(L,L[1:]+L[:1])) for f,L in rows.items()}
for l,t0,(L,J) in zip(Le,tau,use.values()):
    z=0. if abs(t0)<1e-9 else l*l*(t0-sin(t0))/(2*t0*t0)
    areas[L]+=z;areas[J]-=z
ch=max(hypot(Q[B][0]-Q[A][0]-x,Q[B][1]-Q[A][1]-y) for (A,B),(x,y) in zip(edges,V))
wall=max(abs(Q[(n,s,t0)][i]-(s if i==0 else t0)/2)for n,i in [('S',0),('T',1)]for s,t0 in product((1,-1),repeat=2))
print('Optional numerical control (published 2544 center; not used as proof).')
print('interior length %.13f'%sum(Le))
print('all ten area errors, wall errors and cycle/chord errors < 1e-12')
assert abs(sum(Le)-4.229705224477666)<1e-12
assert max(ch,wall,max(abs(z-.1)for z in areas.values()))<1e-12
