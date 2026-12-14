"""Integer-only verifier for the 2618 five-zero Cox packet."""
from collections import defaultdict, Counter
from itertools import combinations, product
from math import comb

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


from fractions import Fraction as F
from pathlib import Path
from itertools import product
import runpy,sys,json
PIV=[3,4,15,16,9,7,1,0,5,13]
FREE=[2,6,8,10,11,12,14,17,18]
TT=[[-10750747469,197247513374,-407369270814,-89266698131,210966580839,-103042690904,-95786220649,76973425549,86965924669],[-277256907696,81822186184,49047685645,8098302806,-25087729690,-347072163216,-194250650494,-208544046982,-48766429439],[45335432821,-45423075384,-32852973681,-26191354100,-19932102677,-69374337893,346135107507,148889218889,16950196068],[411189769950,-6894876957,-5561541356,-142503928471,68065364307,-209830217912,-114623745774,-70812491239,185608750475],[-68083858069,196059180163,192771548993,120320768698,59691903449,26734920223,124515250741,-74911271773,112135851022],[-88429947185,149035764091,137367602284,-127449151097,-222931547925,159055961214,57089287591,-11738253213,-99095231538],[-85206926509,-214045539829,16288314390,-258937272406,165406259261,90831989652,-125587837144,-342878146690,-37298231957],[-257750384976,-336272437906,125479147303,-66158343395,-192241931980,33082974625,-125317142324,240225924402,-46938233172],[95492666053,-53705575213,-221991490613,141305798132,-306110064823,140373774000,40353240834,100107827132,327100994570]]
CUR=(41182,-8320,-46024,27622,20303,-24296,50629,12434,40413)
E=[(('A',-1,0),('A',1,0))]
for s,t in product((1,-1),repeat=2):
    a,b,d,S,T=('A',s,0),('B',s,t),('D',s,t),('S',s,t),('T',s,t)
    E.extend(((a,b),(b,d),(b,S),(d,T)))
E.extend((('D',1,t),('D',-1,t))for t in (1,-1))
IDX={frozenset(e):j for j,e in enumerate(E)}
N0=tuple(dict.fromkeys(n for edge in E for n in edge))
LAB=list(rows)
SIP=[[]for e in E]
for f,face in enumerate(rows.values()):
    for a,b in zip(face,face[1:]+face[:1]):
        j=IDX.get(frozenset((a,b)))
        if j is not None:SIP[j].append((f,1 if E[j]==(a,b)else-1))
assert all(len(V)==2 and V[0][1]!=V[1][1] for V in SIP)
def require_root(r):
    global I,Q,pt,PI,trig
    I,Q,pt,PI,trig=(r[k]for k in ('I','Q','pt','PI','trig'))
def div(a,b):
    if b.b<0:return div(-a,-b)
    assert b.a>0
    return a*I(Q*Q//b.b,-(-Q*Q//b.a))
def ydot(a,b):
    return sum(x*y for x,y in zip(a,b))
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sol(A,B):
    n=len(A);p=len(B[0]);Z=[list(a)+list(b)for a,b in zip(A,B)]
    piv=[]
    for i in range(n):
        k=max(range(i,n),key=lambda k:abs(Z[k][i].a+Z[k][i].b))
        Z[i],Z[k]=Z[k],Z[i]
        u=Z[i][i]
        assert u.a*u.b>0,(i,u.a,u.b)
        piv.append((min(abs(u.a),abs(u.b)),max(abs(u.a),abs(u.b))))
        for j in range(i+1,n):
            a=div(Z[j][i],u)
            for h in range(i+1,n+p):Z[j][h]=Z[j][h]-a*Z[i][h]
            Z[j][i]=pt(0)
    H=[[pt(0)]*p for _ in range(n)]
    for i in range(n-1,-1,-1):
        for q in range(p):H[i][q]=div(Z[i][n+q]-sum(Z[i][j]*H[j][q]for j in range(i+1,n)),Z[i][i])
    return H,piv
def reflectmask(m,s,t):
    return sum(1<<IDX[frozenset(reflect(v,s,t)for v in e)]for j,e in enumerate(E)if m>>j&1)


def certify(r):
    require_root(r)
    r['check'](F(1,10**31))
    rad=Q//10**31
    z=[v+I(-rad,rad)for v in r['C0']]
    a,R,C,g,bs,dt,u,v,t=z; W=u+v
    _,(A,B,D,M,S,T),_=r['model'](z,PI,lambda n,x:trig(n,x)[0])
    a0=[(pt(1),pt(0)),(pt(1),pt(0))]
    starts=[a0[0]];ends=[a0[1]];X={}
    def T0(x):
        # Need to keep trig arguments in the public |arg|<=2 range.
        for j in (-2,-1,0,1,2,3):
            r0=x-(PI*abs(j)/2 if j>=0 else -PI*abs(j)/2)
            if r0.mag()<=2*Q:break
        else:raise AssertionError
        c,s=trig('C',r0)[0],trig('S',r0)[0]
        return [(c,s),(-s,c),(-c,-s),(s,-c)][j%4]
    ab0,ab1=T0(PI/3),T0(PI/3+u)
    bd0,bd1=T0(2*PI/3+u),T0(2*PI/3+W)
    bs0,bs1=T0(u),T0(pt(0))
    dt0,dt1=T0(PI/2-t),T0(PI/2)
    for s,q in product((1,-1),repeat=2):
        for l,(x,y) in zip('ABDST',(A,B,D,S,T)):
            X[l,s,q if l!='A' else 0]=s*x,q*y
        for x,y in (ab0,bd0,bs0,dt0):starts.append((s*x,q*y))
        for x,y in (ab1,bd1,bs1,dt1):ends.append((s*x,q*y))
    x0,y0=T0(PI+W);x1,y1=T0(PI-W)
    starts.extend(((x0,y0),(x0,-y0)))
    ends.extend(((x1,y1),(x1,-y1)))
    P=[pt(0),div(W,g),pt(0),div(W,g),-div(u,R),-div(u,R),-div(v,C),-div(v,C),-div(v,C),-div(v,C)]
    def neg(u): return -u[0],-u[1]
    def Jr(u):return u[1],-u[0]
    def sm(x,y):return y[0]*x,y[1]*x
    K=[];C0=[];J=[]
    L0=[2*a]+[b for s,q in product((1,-1),repeat=2)for b in (R,C,bs,dt)]+[2*g,2*g]
    for j,(v,w) in enumerate(E):
        sides=dict((s,f)for f,s in SIP[j])
        L,R=sides[1],sides[-1]
        q=P[L]-P[R];K.append(q)
        assert (q*L0[j]).mag()<PI.a
        J.append((L,R))
        d=sub(Jr(starts[j]),sm(q,X[v]))
        assert max(x.mag()for x in sub(d,sub(Jr(ends[j]),sm(q,X[w]))))<Q//10**25
        C0.append(d)
    # The exact potential existence is analytic from triangle cycle generation;
    # these enclosures recover one gauge and check traces for diagnostics only.
    a0={0:(pt(0),pt(0))}
    while len(a0)<10:
        n0=len(a0)
        for k,(l,r) in enumerate(J):
            d=C0[k]
            if l in a0 and r not in a0:a0[r]=sub(a0[l],d)
            elif r in a0 and l not in a0:a0[l]=add(a0[r],d)
            elif r in a0 and l in a0:assert max(z.mag()for z in sub(sub(a0[l],a0[r]),d))<Q//10**25
        assert len(a0)>n0
    assert len(C0)==19
    for w in N0:
        L=[]; C=[0]*10
        for j,(a,b) in enumerate(E):
            if a==w:
                L.append((K[j],Jr(starts[j])));f,g=J[j];C[f]+=1;C[g]-=1
            elif b==w:
                L.append((-K[j],neg(Jr(ends[j]))));f,g=J[j];C[f]-=1;C[g]+=1
        if w[0]in 'ST':
            assert len(L)==1 and L[0][0].a*L[0][0].b>0 and L[0][0].mag()<2*Q
            continue
        assert len(L)==3 and all(z==0 for z in C)
        T0s=[sum(v[i]for _,v in L)for i in range(2)]
        assert max(x.mag()for x in T0s)<Q//10**25
        p2=sum(k*k for k,_ in L)
        assert p2.a>0
        if p2.b<3*Q:
            if w in [('A',1,0),('B',1,1)]:print(w,'sum curvature squares <3, so second triple > sqrt2 away')
            continue
        u=tuple(-sum(k*v[i]for k,v in L)/3 for i in range(2))
        d=div(pt(1),u[0]*u[0]+u[1]*u[1]); z=add(X[w],sm(d,u))
        assert any(x.a>Q//2 or x.b< -Q//2 for x in z)
        print(w,'second triple candidate',[(x.a//(Q//10**9),-(-x.b//(Q//10**9)))for x in z],'/ 1e9',flush=True)
    assert len([w for w in N0 if w[0]in 'ABD'])==10 and len(J)-len(LAB)+1==10
    print('Ten signed triple relations; all wall and triple alternates outside; all reference arcs under pi in absolute turn.')
if __name__=='__main__':
    import runpy
    p=Path(__file__).resolve().parent
    certify(runpy.run_path(str(p/'root2544.py')))
