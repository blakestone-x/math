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

def prepare(r,do_check=True):
    require_root(r)
    rad=Q//10**31
    if do_check:r['check'](F(1,10**31))
    Z=[v+I(-rad,rad) for v in r['C0']]
    a,R,C,g,bs,dt,u,v,t=Z
    W=u+v 
    _,(A,B,D,M,S,T),_=r['model'](Z,PI,lambda n,x:trig(n,x)[0])
    X={}
    for s,q in product((1,-1),repeat=2):
        for l,(x,y) in zip('ABDST',(A,B,D,S,T)):
            A0=(l,s,q if l!='A' else 0)
            X[A0]=s*x,q*y
        X['W',s,q]=pt(F(s,2)),pt(F(q,2))
    L=[2*a]+[z for s,q in product((1,-1),repeat=2)for z in (R,C,bs,dt)]+[2*g,2*g]
    turns=[pt(0)]+[s*q*z for s,q in product((1,-1),repeat=2)for z in (u,v,-u,t)]+[-2*W,2*W]
    P=[pt(0),div(W,g),pt(0),div(W,g),-div(u,R),-div(u,R),-div(v,C),-div(v,C),-div(v,C),-div(v,C)]
    assert LAB==[('I',0,1),('H',0,1),('I',0,-1),('H',0,-1),('J',1,0),('J',-1,0),('K',1,1),('K',1,-1),('K',-1,1),('K',-1,-1)]
    C0=[tuple(div(w,l)for w in sub(X[b],X[a]))for l,(a,b)in zip(L,E)]
    G=[trig('A',z/2)[0]/2 for z in turns]
    def delta(DL):
        D0=[tuple(d*x for x in c)for d,c in zip(DL,C0)]
        W={}
        Z=[]
        for j,(s,t) in enumerate(product((1,-1),repeat=2)):
            aa,bb,dd,ss,tt=('A',s,0),('B',s,t),('D',s,t),('S',s,t),('T',s,t)
            AB,BD,BS,DT=D0[1+4*j:5+4*j]
            xb=-BS[0]; yd=-DT[1]
            W[bb]=xb,yd-BD[1];W[dd]=xb+BD[0],yd
            W[ss]=pt(0),W[bb][1]+BS[1]
            W[tt]=W[dd][0]+DT[0],pt(0)
            W['W',s,t]=pt(0),pt(0)
            cur=sub(W[bb],AB)
            if t==1:W[aa]=cur
            else:Z.extend(sub(W[aa],cur))
        Z.extend(sub(sub(W['A',1,0],W['A',-1,0]),D0[0]))
        for t,k in [(1,17),(-1,18)]:Z.extend(sub(sub(W['D',-1,t],W['D',1,t]),D0[k]))
        assert len(Z)==10
        return W,Z
    M=list(zip(*(delta([pt(int(i==j))for i in range(19)])[1] for j in range(19))))
    T0=[[pt(F(k,10**12))for k in row]for row in TT]
    Tinv,piv_t=sol(T0,[[pt(int(i==j))for j in range(9)]for i in range(9)])
    assert max(sum(x.mag()for x in u)for u in Tinv)<10*Q
    rhs=[[-sum(a*b for a,b in zip([row[k]for k in FREE],col))for col in zip(*T0)]for row in M]
    P0,piv=sol([[row[k]for k in PIV]for row in M],rhs)
    E0=[None]*19
    for k,z in zip(PIV,P0):E0[k]=z
    for k,z in zip(FREE,T0):E0[k]=z
    G0=[delta(z)[0]for z in zip(*E0)]
    assert set(G0[0])==set(X)
    def areas(H,E,Z,B):
        A=[pt(0)]*10;D=[pt(0)]*10
        for j,(f,face) in enumerate(rows.items()):
            for a,b in zip(face,face[1:]+face[:1]):
                A[j]+=(cross(H[a],X[b])+cross(X[a],H[b]))/2
                D[j]+=(cross(H[a],Z[b])+cross(Z[a],H[b]))/4
                k=IDX.get(frozenset((a,b)))
                if k is not None:
                    sg=1 if Egraph[k]==(a,b)else-1
                    A[j]+=sg*L[k]*E[k]*G[k]*2
                    D[j]+=sg*E[k]*B[k]*G[k]
        return A,D
    Egraph=E
    ET=list(zip(*E0))
    MA=[[None]*9 for _ in range(10)]
    M2=[[[None]*9 for _ in range(9)]for _ in range(10)]
    for i in range(9):
        for j in range(i+1):
            aa,qq=areas(G0[i],ET[i],G0[j],ET[j])
            if i==j:
                for f in range(10): MA[f][i]=aa[f]
            for f in range(10):M2[f][i][j]=M2[f][j][i]=qq[f]
    rhs=[[M2[f][i][j]for i in range(9)for j in range(9)]for f in range(1,10)]
    N,piv_a=sol(MA[1:],rhs)
    err=0
    for i in range(9):
      err=max(err,(sum(a*b for a,b in zip(P,[a[i]for a in MA]))-sum(row[i]for row in E0)).mag())
    assert err<Q//10**25
    # y-odd projection of one rational seed gives a positive weighted quadratic witness.
    yy=[pt(F(t,10**5))for t in CUR]
    l=[ydot(r,yy)for r in E0]
    perm=[reflectmask(1<<j,1,-1).bit_length()-1 for j in range(19)]
    odd=[(l[j]-l[perm[j]])/2 for j in range(19)]
    Ho,Zo=delta(odd)
    assert max(z.mag()for z in Zo)<Q//10**25
    assert sum(odd).mag()<Q//10**25
    _,B0=areas(Ho,odd,Ho,odd)
    vv=ydot(P,B0)
    assert vv.a>pt(F(19,100)).b
    assert vv.b<pt(F(21,100)).a
    print('Exact rank 10 chord constraints, nine free lengths; nine independent area rows.',flush=True)
    print('Least outward pivot magnitudes times 1e9:',[min(l for l,u in b)*10**9//Q for b in (piv_t,piv,piv_a)],flush=True)
    print('Exact y-odd parallel witness with zero linear total: weighted Green quadratic in (.19,.21).',flush=True)
    return (X,L,E0,G0,N)

GRID=10**10
YMAX=50
def poly(X,L,D,G3):
    rows=[]
    for e in range(19):
        rows.append(([-z for z in D[e]],L[e]))
    rows.append(([sum(c)for c in zip(*D)],pt(F(106,25))-sum(L)))
    for v in N0:
        axes=(1,)if v[0]=='S' else (0,)if v[0]=='T' else (0,1)
        for k in axes:
            A=[w[v][k]for w in G3]
            rows.extend(((A,pt(F(1,2))-X[v][k]),([-a for a in A],pt(F(1,2))+X[v][k])))
    for b,i in [(('S',1,1),1),(('S',-1,1),1),(('T',1,1),0),(('T',1,-1),0)]:
        a=list(b);a[2 if i==1 else 1]*=-1;a=tuple(a)
        rows.append(([w[a][i]-w[b][i] for w in G3],X[b][i]-X[a][i]))
    AA=[];BB=[]
    for j,(line,rhs) in enumerate(rows):
        assert len(line)==9
        v=[round(F((a.a+a.b)*GRID,2*Q))for a in line]
        err=sum(max(abs(a.a*GRID-z*Q),abs(a.b*GRID-z*Q))for a,z in zip(line,v))
        # A strict outward jitter avoids high-multiplicity vertices. The rounded
        # slack includes all coordinate error for |y_i| <= YMAX.
        k=5+(519*j+13*j*j)%1009
        b=-(-(rhs.b*GRID+YMAX*err)//Q)+k
        assert b>0
        AA.append(v);BB.append(b)
    for j in range(9):
        for z in (-1,1):
            AA.append([z*GRID*int(i==j)for i in range(9)])
            BB.append(YMAX*GRID)
    return AA,BB

def adj(A):
    n=len(A);p=F(1)
    M=[[F(x)for x in v]+[F(int(i==j))for j in range(n)]for i,v in enumerate(A)]
    for i in range(n):
        j=max(range(i,n),key=lambda j:abs(M[j][i]))
        assert M[j][i]!=0
        M[j],M[i]=M[i],M[j]
        t=M[i][i];p*=t
        M[i]=[x/t for x in M[i]]
        for j in range(n):
            if j==i or M[j][i]==0:continue
            t=M[j][i]
            M[j]=[x-t*y for x,y in zip(M[j],M[i])]
    p=abs(p);assert p.denominator==1
    H=[[x*p for x in row[n:]]for row in M]
    assert all(x.denominator==1 for row in H for x in row)
    return p.numerator,[[x.numerator for x in row]for row in H]
def positive(y,N):
    H=[[ydot(N[k][9*i:9*i+9],y)for i in range(9)]for k in range(9)]
    C=[[(H[i][j]+H[j][i])/2+pt(F(3,5)*int(i==j))for j in range(9)]for i in range(9)]
    lb=Q
    for i in range(9):
        a=C[i][i]
        assert a.a>0,(i,a.a,a.b)
        lb=min(lb,a.a)
        for j in range(i+1,9):
            t=div(C[j][i],a)
            for k in range(j,9):
                z=C[j][k]-t*C[i][k]
                C[j][k]=C[k][j]=z
    return lb

START=(1,5,9,15,16,17,21,63,79)
def verify_vertices(A,b,N):
    visited={START}
    work=[START]
    nn=0;checks=0;lb=Q
    while work:
        B=work.pop()
        xi,R=adj([A[j] for j in B])
        v=[ydot(r,[b[j]for j in B])for r in R]
        gap=[bj*xi-ydot(a,v)for a,bj in zip(A,b)]
        assert tuple(j for j,g in enumerate(gap)if g==0)==B
        assert min(gap)==0
        y=[pt(F(z,xi))for z in v]
        lb=min(lb,positive(y,N))
        nn+=1
        for i in range(9):
            d=[-r[i]for r in R]
            h=[ydot(a,d)for a in A]
            assert h[B[i]]==-xi and all(h[j]==0 for k,j in enumerate(B)if k!=i)
            h0=None
            for j,d1 in enumerate(h):
                if d1<=0:continue
                g=gap[j]
                if h0 is None or g*h0 < g0*d1:
                    h0=d1;g0=g;J=[j]
                elif g*h0==g0*d1:J.append(j)
            assert h0 is not None and g0>0 and len(J)==1,(B,i,J)
            next0=tuple(sorted(B[:i]+B[i+1:]+tuple(J)))
            if next0 not in visited:visited.add(next0);work.append(next0)
            checks+=1
        if nn%100==0:print('Progress',nn,len(visited),lb*10**7//Q,flush=True)
    assert nn==len(visited)
    print('Exact bounded outer polytope:',len(A),'rows,',nn,'simple vertices,',checks,'directed edge pivots.')
    print('Least outward positive-definiteness pivot on scale 1e7:',lb*10**7//Q)
    print('All symmetric averaged area matrices exceed .4 I, hence no other feasible parallel equal-area redrawing.')

def main():
    assert __debug__
    package=Path(__file__).resolve().parent
    reference=runpy.run_path(str(package/'root2544.py'))
    X,L,D,V,H=prepare(reference)
    A,b=poly(X,L,D,V)
    verify_vertices(A,b,H)
if __name__=='__main__':
    main()
