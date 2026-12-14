"""Integer interval verifier for four-turn covers in the named Cox incidence."""
from fractions import Fraction as Q
from math import factorial

S=10**45
N=30
BINS=2048
ceil=lambda x,y:-(-x//y)
def const(x):
    x=Q(x); n=x.numerator*S; d=x.denominator
    return n//d,ceil(n,d)
def span(a,b): return const(a)[0],const(b)[1]
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    p=[x*y for x in a for y in b]
    return min(p)//S,ceil(max(p),S)
def sq(a):
    lo,hi=a
    return (0 if lo<=0<=hi else min(lo**2,hi**2)//S),ceil(max(lo**2,hi**2),S)
def div(a,b):
    assert b[0]>0,(a,b)
    return min(S*x//y for x in a for y in b),max(ceil(S*x,y) for x in a for y in b)

def atan_bracket(d):
    z=Q(1,d); k=33
    l=sum(((-1)**j*z**(2*j+1)/Q(2*j+1) for j in range(k+1)),Q(0))
    u=l+z**(2*k+3)/Q(2*k+3)
    return l,u
a0,a1=atan_bracket(5)
b0,b1=atan_bracket(239)
PIQ=(16*a0-4*b1,16*a1-4*b0)
assert Q(157,50)<PIQ[0]<PIQ[1]<Q(22,7)
PI=span(*PIQ)

COS=[const(Q((-1)**j,factorial(2*j))) for j in range(N+1)]
SINC=[const(Q((-1)**j,factorial(2*j+1))) for j in range(N+1)]
BG=[const(Q((-1)**(j+1),factorial(2*j+1))) for j in range(1,N+1)]
FG=[const(Q((-1)**(j+1)*4**j,factorial(2*j+1))) for j in range(1,N+1)]
# Uniform on |x|<=3, use twice the first omitted absolute term;
# the ratio of each following absolute term to its predecessor is <1/2.
tail=(Q(2*3**(2*N+2),factorial(2*N+2)),
      Q(2*3**(2*N+2),factorial(2*N+3)),
      Q(2*3**(2*N),factorial(2*N+3)),
      Q(2*4**(N+1)*3**(2*N),factorial(2*N+3)))
assert Q(36,(2*N+2)*(2*N+3))<Q(1,2)
TAIL=[const(t)[1] for t in tail]
assert all(t<=10**11 for t in TAIL)
def pol(x,coefs,error):
    assert -3*S<=x[0]<=x[1]<=3*S
    z=sq(x)
    a=coefs[-1]
    for c in coefs[-2::-1]:a=add(c,mul(z,a))
    return a[0]-error,a[1]+error
def cos(x):return pol(x,COS,TAIL[0])
def sinc(x):return pol(x,SINC,TAIL[1])
def sin(x):return mul(x,sinc(x))
def tan(x):return div(sin(x),cos(x))
def B(x):
    a=mul(x,pol(x,BG,TAIL[2]))
    return div(a,mul(const(2),sq(sinc(mul(const(Q(1,2)),x)))))
def F(x):
    a=mul(x,pol(x,FG,TAIL[3]))
    return div(a,mul(const(2),sq(sinc(x))))

Q1=const(1); QH=const(Q(1,2))
P6=mul(PI,const(Q(1,6)));P3=mul(PI,const(Q(1,3)))
def capped_metrics(mode,box):
    if mode=='DD zero':
        x=mul(PI,box); qr=add(x,P6);ql=sub(x,P6)
        d=sub(tan(mul(QH,qr)),tan(mul(QH,ql)))  # wall width / height
        p=add(d,add(div(Q1,sinc(qr)),div(Q1,sinc(ql)))) # perimeter / height
        a=sub(F(qr),F(ql)) # signed area / height**2
        return d,p,a
    v=mul(PI,box);sv=sin(v);cv=cos(v)
    p=add(add(Q1,v),div(cv,sinc(sub(P6,v)))) # perimeter / wall width
    a=add(mul(QH,mul(sv,cv)),add(mul(sq(cv),B(sub(P3,add(v,v)))),mul(sq(sv),B(add(v,v)))))
    return Q1,p,a

def check():
    assert __debug__
    for mode,k in [('DD zero',2),('one DT zero',3)]:
        low={'perimeter':None,'width lower':None,'width upper':None}
        for i in range(BINS):
            x=span(Q(i,k*BINS),Q(i+1,k*BINS))
            d,p,a=capped_metrics(mode,x)
            wlo=Q(1,4) if mode=='DD zero' else Q(8,15)
            tests={'perimeter':sub(sq(p),mul(const(10*Q(4,3)**2),a)),
                   'width lower':sub(sq(d),mul(const(10*wlo**2),a))}
            if mode=='DD zero':
                tests['width upper']=sub(mul(const(10*Q(7,20)**2),a),sq(d))
            assert d[0]>0 and p[0]>0 and a[0]>0
            for key,z in tests.items():
                assert z[0]>0,(mode,key,i,z[0],z[1])
                low[key]=z[0] if low[key] is None else min(low[key],z[0])
        print(mode, BINS,'directed interval boxes:',{k:str(Q(x//(S//10**6),10**6)) for k,x in low.items() if x is not None})
    assert 2*Q(157,50)+Q(173,100)>8 and Q(173,100)**2<3
    assert Q(97,200)**2<Q(6,25)
    assert Q(3,8)*Q(103,200)**2<Q(1,10)
    assert Q(7,4)**2>3 and Q(22,7)/12+Q(7,4)/16<Q(3,8)
    assert Q(7,4)/8+Q(5,4)*Q(1,10)<Q(3,8)
    assert (2+2*Q(4,3)+7*Q(28,25)-4)/2==Q(319,75)
    assert 4*Q(157,50)/10>Q(28,25)**2
    print('uniform H perimeter > 4/3; DD=0 width strictly between 1/4 and 7/20; DT=0 width > 8/15')
    print('lone-BD and total-perimeter rational comparisons passed')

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

from math import isqrt
import sys,json
# Exact constants and two coordinate-chain closure rows.
E=[(('A',-1,0),('A',1,0))]
for sg,tg in product((1,-1),repeat=2):
    a,b,d,s,t=('A',sg,0),('B',sg,tg),('D',sg,tg),('S',sg,tg),('T',sg,tg)
    E.extend(((a,b),(b,d),(b,s),(d,t)))
for tg in (1,-1):E.append((('D',1,tg),('D',-1,tg)))
IV=list(dict.fromkeys(v for e in E for v in e))
VI={v:i for i,v in enumerate(IV)}
IDX={e:i for i,e in enumerate(E)}
labels=list(rows); MM=[[0]*19 for _ in labels]
for j,(f,L)in enumerate(rows.items()):
    for v,w in zip(L,L[1:]+L[:1]):
        if (v,w) in IDX:MM[j][IDX[v,w]]=1
        if (w,v) in IDX:MM[j][IDX[w,v]]=-1
dual=[]
for k in range(19):
    left,= [j for j in range(10) if MM[j][k]==1]
    right,=[j for j in range(10) if MM[j][k]==-1]
    dual.append((left,right))
D0=[0 if f[0] in 'IJ' else 2 if f[0]=='H' else -1 for f in labels]
G=[[] for _ in IV]
for j,(a,b)in enumerate(E):
    G[VI[a]].append((VI[b],j,1)); G[VI[b]].append((VI[a],j,-1))
path=[[0]*19 for _ in IV]; frontier=[0]
for u in frontier:
    for v,j,d in G[u]:
        if v in frontier:continue
        frontier.append(v);path[v]=path[u].copy();path[v][j]=d
assert len(frontier)==18
FX=[];FY=[];y0=[]
Z=[0]*19
for j,(a,b)in enumerate(E):
    C=[v-u-int(k==j) for k,(u,v)in enumerate(zip(path[VI[a]],path[VI[b]]))]
    if any(C):
        FX.extend((C,Z));FY.extend((Z,C));y0.extend((0,0))
assert len(y0)==4
for coord,(nm,key) in enumerate((('S',1),('T',2))):
    ref=VI[nm,1,1]
    for v in IV:
        if v[0]!=nm or VI[v]==ref:continue
        C=[a-b for a,b in zip(path[VI[v]],path[ref])]
        FX.append(C if coord==0 else Z);FY.append(C if coord==1 else Z)
        y0.append(0 if v[key]==1 else -1)
assert len(y0)==10
def weighted_rows(y,M):
    assert len(y)==len(M)==10 and all(type(a) is int and abs(a)<=10**12 for a in y)
    return [sum(a*b for a,b in zip(y,z)) for z in zip(*M)]

def tree_flows(positive):
    '''Exact integer affine tau units; choose a dual spanning tree and three free chords.'''
    root=list(range(10))
    def at(x):
        while x!=root[x]:x=root[x]
        return x
    tree=[[] for _ in root]; free=[]
    for k in positive:
        a,b=dual[k];u,v=at(a),at(b)
        if u==v:free.append(k)
        else:
            root[u]=v;tree[a].append((b,k));tree[b].append((a,k))
    assert len(free)==4
    parent={0:(-1,-1)};ord=[0]
    for u in ord:
        for v,j in tree[u]:
            if v in parent:continue
            parent[v]=(u,j);ord.append(v)
    assert len(ord)==10
    C=[[D0[j]]+[-MM[j][k] for k in free]for j in range(10)]
    out=[[0]*5 for _ in E]
    for i,k in enumerate(free):out[k][i+1]=1
    for u in reversed(ord[1:]):
        v,j=parent[u];out[j]=[MM[u][j]*x for x in C[u]]
        C[v]=[a-MM[v][j]*b for a,b in zip(C[v],out[j])]
    assert C[0]==[0]*5
    assert all(sum(MM[j][k]*out[k][d]for k in positive)==(D0[j] if d==0 else 0)for j in range(10)for d in range(5))
    return out

def imul(a,s):
    return (a[0]*s,a[1]*s) if s>=0 else (a[1]*s,a[0]*s)
def inter(a,b):
    z=(max(a[0],b[0]),min(a[1],b[1]))
    return z if z[0]<=z[1] else None
def isum(X):
    lo=hi=0
    for a,b in X:lo+=a;hi+=b
    return lo,hi
def aff(row,box):return add(const(row[0]),isum(imul(x,t)for x,t in zip(box,row[1:])))
def root_interval(a):
    assert a[0]>0
    lo=isqrt(a[0]*S);hi=isqrt(a[1]*S)
    if hi*hi<a[1]*S:hi+=1
    return lo,hi
U4=const(4)[1];U2=const(2)[1];QONE=const(1)
SIX=const(6);P6=mul(const(Q(1,6)),PI); P12=mul(const(Q(1,12)),PI)
cld1=const(Q(106,25))[1];umax=const(Q(7,4))[1];assert 1-(Q(22,21)**2)/6>Q(40,49) and Q(10,7)**2>2
def pressure_cycle(T,positive):
    # Mark reachable vertices along weak outgoing edges and preserve strictness.
    R=[0]*10;edges=[]
    for j in positive:
        a,c=dual[j];l,h=T[j]
        if l>=0:R[a]|=1<<c
        if h<=0:R[c]|=1<<a
        if l>0:edges.append((a,c))
        if h<0:edges.append((c,a))
    for k in range(10):
        for j in range(10):
            if R[j]>>k&1:R[j]|=R[k]
    return any(R[c]>>a&1 for a,c in edges)

def wsin(x):
    def end(y):
        m=(y+3*S)//(6*S);z=y-m*(6*S)
        return imul(sin(mul((z,z),P6)),1 if m%2==0 else -1)
    l,h=x;a=end(l);b=end(h);p=(min(a[0],b[0]),max(a[1],b[1]))
    if ceil(l-3*S,12*S)<=(h-3*S)//(12*S):p=(p[0],S)
    if ceil(l+3*S,12*S)<=(h+3*S)//(12*S):p=(-S,p[1])
    return (max(-S,p[0]),min(S,p[1]))
def wcos(x):return wsin(add(x,const(3)))


def smallI(pos):
    ans=[]
    for t in (-1,1):
        L=rows['I',0,t];idx=labels.index(('I',0,t))
        nms=[IDX.get((a,b),IDX.get((b,a))) for a,b in zip(L,L[1:]+L[:1])]
        g=[i for i,j in enumerate(nms)if j in pos]
        if len(g)!=3:continue
        corner=tuple(((g[(i+1)%3]-g[i])%6,nms[g[(i+2)%3]]) for i in range(3))
        if all(a==2 for a,b in corner):
            ans.append((False,idx,tuple(b for a,b in corner)))
        else:
            assert sorted(a for a,b in corner)==[1,2,3]
            ans.append((True,idx,tuple(dict(corner)[k]for k in (3,2,1))))
    return ans

def inverse(A):
    n=len(A); A=[[Q(t)for t in r]+[Q(i==j)for j in range(n)]for i,r in enumerate(A)]
    for k in range(n):
        j=next((i for i in range(k,n)if A[i][k]),None)
        if j is None:return None
        A[k],A[j]=A[j],A[k];r=A[k][k];A[k]=[x/r for x in A[k]]
        for i in range(n):
            if i==k:continue
            r=A[i][k]
            if r:A[i]=[a-r*b for a,b in zip(A[i],A[k])]
    assert all(A[i][j]==int(i==j) for i in range(n)for j in range(n))
    return [r[n:]for r in A]

def parameters(raw,ci):
    cusp=next((r for r in ci if r[0]),None)
    if cusp is None:return raw,False
    _,f,(a,_,c)=cusp
    A=tuple(x*MM[f][a] for x in raw[a]);C=tuple(x*MM[f][c] for x in raw[c])
    for i,j in __import__('itertools').combinations(range(4),2):
        t=[list(A[1:]),list(C[1:]),[int(w==i)for w in range(4)],[int(w==j)for w in range(4)]]
        it=inverse(t)
        if it is None:continue
        out=[]
        for x in raw:
            a=[sum(x[k+1]*it[k][j]for k in range(4))for j in range(4)]
            out.append([x[0]-a[0]*A[0]-a[1]*C[0],*a])
        assert out[cusp[2][0]]==[0,MM[f][cusp[2][0]],0,0,0]
        assert out[cusp[2][2]]==[0,0,MM[f][cusp[2][2]],0,0]
        return out,True
    return raw,False

def afq(row,box):
    return add(const(row[0]),isum(mul(x,const(t))for x,t in zip(box,row[1:]) if t))


def capacity_rows(positive):
    cap=[F0 for F0 in (Q(14,25),Q(79,100),Q(97,100),Q(1),Q(1))]
    D={}
    for z in range(1,1<<10):
        if not z&1 or z==(1<<10)-1:continue
        k=min(z.bit_count(),10-z.bit_count())
        cut=frozenset(j for j in positive if bool(z>>dual[j][0]&1)!=bool(z>>dual[j][1]&1))
        assert cut
        D[cut]=max(D.get(cut,0),const(cap[k-1])[0])
    return [(tuple(sorted(cut)),a) for cut,a in D.items()
             if not any(other<cut and b>=a for other,b in D.items())]

def propagate(L,cuts):
    for _ in range(3):
        low=sum(l[0]for l in L.values())
        if low>cld1:return 'sum-length'
        slack=cld1-low
        for j,(a,b)in L.items():L[j]=(a,min(b,a+slack))
        changed=False
        for D,v in cuts:
            h=sum(L[j][1]for j in D)
            if h<v:return 'cut-length'
            for j in D:
                a,b=L[j];a1=max(a,v-(h-b))
                if a1>a:
                    L[j]=(a1,b);changed=True
        if not changed:break
    return None


def root_closed(a):
    lo,hi=a; assert 0<=lo<=hi
    r=isqrt(lo*S); t=isqrt(hi*S)
    return r,t+int(t*t<hi*S)
def cap_DT_metrics(v):
    sv,cv=sin(v),cos(v)
    A=add(mul(const(Q(1,2)),mul(sv,cv)),add(mul(sq(cv),B(sub(imul(P6,2),imul(v,2)))),mul(sq(sv),B(imul(v,2)))))
    a=(max(A[0],S//10), min(A[1],3*S//8))
    if a[0]>a[1]: return None
    width=div(Q1,root_closed(imul(a,10)))
    k=mul(width,mul(sv,cv))
    wall_lo=mul(width,sq(sv)); wall_hi=sub(Q1,mul(width,sq(cv)))
    m= max(0,wall_lo[0]), min(S,wall_hi[1])
    if m[0]>m[1]:return None
    w=imul(v,2); q=sub(w,P6)
    c=add(const(Q(1,10)),mul(sq(k),F(w))); f=F(q)
    return width,k,m,q,c,f

def K2_quadratic(v):
    x=cap_DT_metrics(v)
    if x is None:return 'cap-wall'
    d,k,m,q,c,f=x
    z=add(mul(k,m),mul(f,sq(m)))
    if z[0]>c[1] or z[1]<c[0]:return 'K2-area'
    if f[0]<0:return d,k,m,q  # reject none with an unisolated second branch
    disc=add(sq(k),imul(mul(f,c),4))
    den=add(k,root_closed(disc))
    if den[0]<=0:return d,k,m,q
    b=div(imul(c,2),den)
    m=max(m[0],b[0]),min(m[1],b[1])
    if m[0]>m[1]:return 'K2-positive-root'
    sy=add(k,mul(m,tan(mul(q,QH))))
    if sy[0]>S or sy[1]<0:return 'K2-side-tip'
    return d,k,m,q



def K2_DTco(q):
    w=add(q,P6)
    gh=sub(imul(P12,3),mul(q,QH)) # phi - pi/2
    g,h=sin(gh),cos(gh)
    b,f=B(w),F(q)
    A=sub(sub(mul(sq(g),f),mul(QH,mul(g,h))),b)
    C=sub(h,imul(mul(g,f),2))
    return g,h,neg(A),C,f,w

def K2_DTzero(a,turn):
    # a is the fixed top endpoint's right clearance; turn is positive quadrant B->S.
    a=inter(a,(const(Q(11,50))[0],S))
    if a is None:return 'K2-DT-short-top'
    u=inter(turn,(-3*S,3*S))
    if u is None:return 'K2-DT-turn'
    q=mul(u,P6)
    g,h,A,C,f,w=K2_DTco(q)
    g=inter(g,(0,S));h=inter(h,(0,S))
    A=inter(A,span(Q(1,5),Q(7,10)));C=inter(C,span(Q(2,3),Q(8,5)))
    assert A is not None and C is not None and g is not None and h is not None
    beta=mul(a,C)
    delta=sub(mul(sq(a),f),const(Q(1,10)))
    dis=add(sq(beta),imul(mul(A,delta),4))
    if dis[1]<0:return 'K2-DT-discriminant'
    sr=root_closed((max(dis[0],0),dis[1])); den=imul(A,2)
    ran=[]
    for sgn in (-1,1):
        c=inter(div(add(beta,imul(sr,sgn)),den),(0,umax))
        if c is None:continue
        m=inter(sub(a,mul(c,g)),(0,a[1]))
        k=inter(mul(c,h),(0,S))
        if m is None or k is None:continue
        if inter(add(k,mul(m,tan(mul(q,QH)))),(0,S)) is None:continue
        ran.append((div(c,sinc(mul(w,QH))),div(m,sinc(q))))
    if not ran:return 'K2-DT-both-roots'
    return [(min(y[i][0]for y in ran),max(y[i][1]for y in ran))for i in (0,1)]


def qroots(A,B0,C0,D):
    # All real roots in D; closed intervals and explicit zero-denominator branch.
    if D is None:return []
    if A[0]>0 or A[1]<0:
        disc=sub(sq(B0),imul(mul(A,C0),4))
        if disc[1]<0:return []
        z=root_closed((max(0,disc[0]),disc[1]))
        den=imul(A,2)
        r=[]
        for d in (-1,1):
            b=add(neg(B0),imul(z,d))
            if den[1]<0:x=div(neg(b),neg(den))
            else:x=div(b,den)
            v=inter(x,D)
            if v is not None:r.append(v)
        return r
    out=[]
    lo,hi=D
    for i in range(16):
        x=(lo+(hi-lo)*i//16,lo+ceil((hi-lo)*(i+1),16))
        z=add(add(mul(A,sq(x)),mul(B0,x)),C0)
        if z[0]<=0<=z[1]:out.append(x)
    return out

def hull(X):return (min(x[0]for x in X),max(x[1]for x in X)) if X else None

def tighten_H3(V,known,t,pos):
    for eta in (1,-1):
        jj=IDX[('D',1,eta),('D',-1,eta)]
        dr=IDX[('D',1,eta),('T',1,eta)];dl=IDX[('D',-1,eta),('T',-1,eta)]
        if jj not in known or dr not in pos or dl not in pos:continue
        delta_x=neg(mul(known[jj],V[jj][0]))
        delta_y=imul(mul(known[jj],V[jj][1]),-eta)
        t0=mul(imul(t[jj],eta),P6)
        wR=mul(imul(t[dr],eta),P6); wL=mul(imul(t[dl],-eta),P6)
        FR,FL=F(wR),F(wL)
        A=add(FR,FL);BB=add(delta_x,imul(mul(delta_y,FL),2))
        chord=mul(known[jj],sinc(mul(t0,QH)))
        CC=sub(sub(add(mul(QH,mul(delta_x,delta_y)),mul(sq(delta_y),FL)),mul(sq(chord),B(t0))),const(Q(1,10)))
        DD=inter((0,S),sub((0,S),delta_y))
        candidates=[]
        for kR in qroots(A,BB,CC,DD):
            kL=inter(add(kR,delta_y),(0,S))
            if kL is None:continue
            top=add(delta_x,add(mul(kR,tan(mul(wR,QH))),mul(kL,tan(mul(wL,QH)))))
            if inter(top,(0,S)) is None:continue
            by={dr:div(kR,sinc(wR)),dl:div(kL,sinc(wL))}
            pp=[]
            for x,k,w in ((1,kR,wR),(-1,kL,wL)):
                kb=IDX[('B',x,eta),('D',x,eta)];ks=IDX[('B',x,eta),('S',x,eta)]
                if kb in pos or ks not in pos:continue
                q=sub(w,P6)
                if abs(q[0])>3*S and abs(q[1])>3*S:continue
                q=inter(q,span(Q(-22,21)*2,Q(22,21)*2))
                if q is None:continue
                Aq=F(q);Cq=neg(add(const(Q(1,10)),mul(sq(k),F(w))))
                rs=qroots(Aq,k,Cq,(0,S))
                ts=tan(mul(q,QH))
                m=hull([l for l in rs if inter(add(k,mul(l,ts)),(0,S)) is not None])
                if m is None:break
                pp.append((ks,m,q))
            else:
                if len(pp)==2:
                    (j1,m1,q1),(j2,m2,q2)=pp
                    msum=sub(QONE,delta_x)
                    m1=inter(m1,sub(msum,m2))
                    if m1 is None:continue
                    m2=inter(m2,sub(msum,m1))
                    if m2 is None:continue
                    pp=[(j1,m1,q1),(j2,m2,q2)]
                for j,m,q in pp:by[j]=div(m,sinc(q))
                candidates.append(by)
        if not candidates:return 'H3-signed-area'
        names=set(candidates[0]);assert all(set(x)==names for x in candidates)
        for j in names:
            u=hull([x[j]for x in candidates])
            if j in known:u=inter(u,known[j])
            if u is None:return 'H3-known-conflict'
            known[j]=u
    return None

def model(C,positive,box,ci,relaxed_cusp,cuts,feature=False):
    W=(mul(box[0],box[1]),sub(const(4),box[1]),box[2],box[3]) if relaxed_cusp else box
    t=[inter(afq(r,W),(-U4,U4))for r in C]
    if any(a is None for a in t):return 'turn-range'
    if pressure_cycle(t,positive):return 'pressure-order'
    known={}; pos=set(positive)
    for eta in (1,-1):
        dd=IDX[(('D',1,eta),('D',-1,eta))]
        dr=IDX[(('D',1,eta),('T',1,eta))]
        dl=IDX[(('D',-1,eta),('T',-1,eta))]
        if sum(j in pos for j in (dd,dr,dl))!=2:continue
        if dd not in pos:
            qr=imul(t[dr],eta);ql=imul(t[dl],eta)
            R=mul(qr,P6);L=mul(ql,P6)
            AA=inter(sub(F(R),F(L)),(S//3,10*S))
            if AA is None:return 'cap-area'
            height=div(QONE,root_interval(imul(AA,10)))
            known[dr]=div(height,sinc(R));known[dl]=div(height,sinc(L))
        else:
            s=1 if dr not in pos else -1
            other=dl if s==1 else dr
            v2=inter(imul(t[other],-eta*s),(0,U4)) # v2 * pi/12 is the positive v
            if v2 is None:return 'cap-turn'
            kb=IDX[('B',-s,eta),('D',-s,eta)];ks=IDX[('B',-s,eta),('S',-s,eta)]
            pair=(kb not in pos and ks in pos)
            if pair:
                v2=inter(v2,(3*S//2,15*S//4))
                if v2 is None:return 'K2-angle-screen'
            v=mul(v2,P12)
            if pair:
                kk=K2_quadratic(v)
                if isinstance(kk,str):return 'pair-'+kk
                width0,k0,m0,q0=kk
                known[ks]=div(m0,sinc(q0))
                jb=IDX[('B',s,eta),('D',s,eta)];js=IDX[('B',s,eta),('S',s,eta)]
                if jb in pos and js in pos:
                    a=sub(sub(QONE,m0),mul(width0,sq(cos(v))))
                    kk2=K2_DTzero(a,imul(t[js],s*eta))
                    if isinstance(kk2,str):return kk2
                    known[jb],known[js]=kk2
            cv,sv=cos(v),sin(v)
            AA=add(mul(const(Q(1,2)),mul(sv,cv)),
                add(mul(sq(cv),B(sub(imul(P6,2),imul(v,2)))),mul(sq(sv),B(imul(v,2)))))
            AA=inter(AA,(S//10, (3*S)//8))
            if AA is None:return 'cap-area'
            width=div(QONE,root_interval(imul(AA,10)))
            known[dd]=mul(width,div(cv,sinc(sub(P6,v))))
            known[other]=mul(width,v)
    for sx in (-1,1):
        A=('A',sx,0)
        Bp,Bm=('B',sx,1),('B',sx,-1);Sp,Sm=('S',sx,1),('S',sx,-1)
        ap,am=IDX[A,Bp],IDX[A,Bm];bp,bm=IDX[Bp,Sp],IDX[Bm,Sm]
        V=[j for j in (ap,am,bp,bm)if j in pos]
        if len(V)!=2:continue
        if ap in pos and am in pos:
            upper,lower=ap,am
            q=imul(t[ap],sx);dom=(-2*S,2*S);nu=2;delta=4
        else:
            lower=bp if bp in pos else bm
            u0=1 if lower==bp else -1
            upper,=[j for j in (ap,am)if j in pos]
            same=(upper==ap)==(lower==bp)
            q=imul(t[lower],-sx*u0)
            if same:nu,delta,dom=4,4,(2*S,4*S)
            else:nu,delta,dom=2,2,(-2*S,4*S)
        q=inter(q,dom)
        if q is None:return 'J-turn'
        qu=mul(q,P6)
        ua=sub(imul(P6,nu),mul(const(Q(1,2)),qu));la=sub(ua,imul(P6,delta))
        si=sin(imul(P6,delta))
        cu,cl=div(cos(la),si),div(cos(ua),si)
        cu=inter(cu,(0,2*S));cl=inter(cl,(0,2*S))
        if cu is None or cl is None:return 'J-geometry'
        AA=add(mul(const(Q(1,2)),mul(si,mul(cu,cl))),mul(B(qu),sub(sq(cl),sq(cu))))
        AA=inter(AA,(S//10,2*S))
        if AA is None:return 'J-area'
        d=div(QONE,root_interval(imul(AA,10))); by=sinc(mul(const(Q(1,2)),qu))
        for jj,zz in ((upper,mul(d,div(cu,by))),(lower,mul(d,div(cl,by)))):
            known[jj]=zz if jj not in known else inter(known[jj],zz)
            if known[jj] is None:return 'J-K-length-conflict'
    for is_cusp,f,ee in ci:
        def turn(j):return mul(P6,imul(t[j],MM[f][j]))
        T=[turn(j)for j in ee]
        if is_cusp:
            if not relaxed_cusp:continue
            r,ss=box[:2]; sep=mul(ss,P12);a0=mul(r,sep)
            if a0[0]>imul(P6,2)[1]:return 'I-cusp-angles'
            a0=(a0[0],min(a0[1],imul(P6,2)[1]))
            a1=mul(sub(QONE,r),sep)
            c=[mul(r,sinc(a0)),mul(sub(QONE,r),sinc(a1)),sinc(sep)]
            area=mul(const(Q(1,2)),mul(sep,mul(c[0],mul(c[1],c[2]))))
            lo=const(Q(1,300))[0]
        else:
            a=[inter(add(imul(P6,2),mul(const(Q(1,2)),t0)),(0,imul(P6,4)[1]))for t0 in T]
            if any(x is None for x in a):return 'I-balanced-angles'
            c=[sin(x)for x in a]
            area=mul(const(Q(1,2)),mul(c[0],mul(c[1],c[2])))
            lo=const(Q(1,150))[0]
        area=add(area,isum(mul(sq(c1),B(t1))for c1,t1 in zip(c,T)))
        area=inter(area,(lo,10*S))
        if area is None:return 'I-area'
        x=div(QONE,root_interval(imul(area,10)))
        for j,c1,t1 in zip(ee,c,T):
            ell=mul(x,div(c1,sinc(mul(const(Q(1,2)),t1))))
            if j in known:
                known[j]=inter(known[j],ell)
                if known[j] is None:return 'cap-length-conflict'
            else: known[j]=ell
    # Start tangents in units pi/6. All formulas necessary from the named wall normals and triples.
    theta=[const(0)]*19
    for j,(sg,tg) in enumerate(product((1,-1),repeat=2)):
        k=1+4*j
        theta[k+2]=sub(const(0 if sg==1 else 6),t[k+2])
        theta[k+3]=sub(const(3*tg),t[k+3])
        theta[k+1]=add(theta[k+2],const(4*sg*tg))
        theta[k]=sub(add(theta[k+2],const(2*sg*tg)),t[k])
    theta[17]=add(theta[4],const(4));theta[18]=sub(theta[8],const(4));theta[0]=sub(theta[9],const(4))
    V={}
    for j in positive:
        phi=add(theta[j],mul(t[j],const(Q(1,2))))
        ss=sinc(mul(t[j],P12))
        V[j]=(mul(ss,wcos(phi)),mul(ss,wsin(phi)))
    if feature:
        h3=tighten_H3(V,known,t,pos)
        if h3:return h3
    for j in known:
        known[j]=inter(known[j],(0,umax))
        if known[j] is None:return 'known-length'
    budget=cld1-sum(l[0] for l in known.values())
    if budget<0:return 'cap-budget'
    LL={}
    for j in positive:
        a,b=t[j]
        pressure_lo=max(a,-b,0)//33
        z=inter((pressure_lo,umax),known.get(j,(0,umax)))
        if z is None:return 'pressure-length'
        LL[j]=z
    guard=propagate(LL,cuts)
    if guard:return guard
    known={j:LL[j]for j in known}
    budget=cld1-sum(z[0] for z in LL.values())
    if budget<0:return 'cap-budget'
    un=[j for j in positive if j not in known]
    return V,known,budget,un,t,LL,cuts

def witness(y,data):
    V,known,budget,un,t,LL,cuts=data
    base=S*sum(int(z)*w for z,w in zip(y,y0))
    # Combine equal directions before interval evaluation.
    sx=weighted_rows(y,FX);sy=weighted_rows(y,FY)
    C={j:add(imul(a,int(sx[j])),imul(b,int(sy[j]))) for j,(a,b)in V.items()}
    low=base-sum(mul(C[j],l)[1] for j,l in known.items())
    low-=sum(mul(C[j],(LL[j][0],LL[j][0]))[1] for j in un)
    left=budget;high=0
    for q,j in sorted(((C[j][1],j) for j in un if C[j][1]>0),reverse=True):
        if not left:break
        x=min(left,LL[j][1]-LL[j][0]);left-=x;high+=ceil(q*x,S)
    return low>high

def cutwitness(yy,data):
    y,cutcoef=yy
    V,known,budget,un,t,LL,cuts=data
    base=S*sum(int(z)*w for z,w in zip(y,y0))
    cutcol=[0]*19
    for k,u in cutcoef:
        assert 0<=k<len(cuts) and u>0
        D,floor=cuts[k];base+=int(u)*floor
        for j in D:cutcol[j]+=int(u)
    sx=weighted_rows(y,FX);sy=weighted_rows(y,FY)
    C={j:add(const(cutcol[j]),add(imul(a,int(sx[j])),imul(b,int(sy[j]))))for j,(a,b) in V.items()}
    low=base-sum(mul(C[j],l)[1] for j,l in known.items())
    low-=sum(mul(C[j],(LL[j][0],LL[j][0]))[1] for j in un)
    left=budget;high=0
    for q,j in sorted(((C[j][1],j) for j in un if C[j][1]>0),reverse=True):
        if not left:break
        x=min(left,LL[j][1]-LL[j][0]);left-=x;high+=ceil(q*x,S)
    return low>high
PREC=10**8
FA={}
for fl,vs in rows.items():
    seg=[]
    for a,b in zip(vs,vs[1:]+vs[:1]):
        if (a,b)in IDX:seg.append((IDX[a,b],1))
        if (b,a)in IDX:seg.append((IDX[b,a],-1))
    FA[fl]=vs,seg

def upper_target(y,data,j,s):
    V,known,budget,un,t,LL,cuts=data
    base=S*sum(int(z)*w for z,w in zip(y,y0))
    sx=weighted_rows(y,FX);sy=weighted_rows(y,FY)
    C={j:add(imul(a,int(sx[j])),imul(b,int(sy[j]))) for j,(a,b)in V.items()}
    high=base-sum(mul(C[k],l)[0] for k,l in known.items())+s*PREC*LL[j][0]
    high-=sum(mul(C[k],(LL[k][0],LL[k][0]))[0] for k in un)
    left=budget
    for v,k in sorted(((s*PREC*S*(k==j)-C[k][0],k) for k in un),reverse=True):
        if not left or v<=0:break
        x=min(left,LL[k][1]-LL[k][0]); left-=x;high+=ceil(v*x,S)
    return ceil(high,PREC)

def exact_pressure_cycle(L,t,C0):
    for j in range(1,5):
        cycle=[(k,row[j])for k,row in enumerate(C0)if row[j]]
        if not cycle:continue
        v=const(0)
        for e,a in cycle:
            p=imul(t[e],a)
            for f,b in cycle:
                if e!=f:p=mul(p,L[f])
            v=add(v,p)
        if v[0]>0 or v[1]<0:return 'pressure-cycle-'+str(j)
    return None

def exact_other_area(L,data,C0):
    V,known,budget,un,t,LL,cuts=data
    W={j:(mul(L[j],v),mul(L[j],w))for j,(v,w)in V.items()}
    by=[]
    for v in IV:
        uv=[]
        for a,ref in enumerate((VI[('S',1,1)],VI[('T',1,1)])):
            z=add(const(Q(1,2)),isum(imul(W[j][a],path[VI[v]][j]-path[ref][j])for j in W))
            z=inter(z,span(Q(-1,2),Q(1,2)))
            if z is None:return 'point-outside'
            if (v[0]=='S' and a==0) or (v[0]=='T' and a==1):
                value=const(Q(v[a+1],2))
                z=inter(z,value)
                if z is None:return 'side-outside'
            uv.append(z)
        by.append(uv)
    b={j:mul(sq(mul(L[j],sinc(mul(t[j],P12)))),B(mul(t[j],P6)))for j in W}
    def co(v,w,a):
        if v==w:return const(0)
        if v in VI and w in VI:return isum(imul(W[j][a],path[VI[v]][j]-path[VI[w]][j])for j in W)
        return sub(by[VI[v]][a] if v in VI else const(Q(v[a+1],2)),by[VI[w]][a] if w in VI else const(Q(w[a+1],2)))
    for f,(vs,seg)in FA.items():
        o=vs[0]
        A=[(co(v,o,0),co(v,o,1))for v in vs]
        a=mul(const(Q(1,2)),isum(sub(mul(x,v),mul(y,u))for (x,y),(u,v)in zip(A,A[1:]+A[:1])))
        a=add(a,isum(imul(b[j],s)for j,s in seg if j in W))
        if a[0]>S//10 or a[1]<S//10:return 'area-'+str(f)
    return exact_pressure_cycle(L,t,C0)


def strengthen_check(data,C0,cert,reason):
    V,known,budget,un,t,LL,cuts=data
    L=dict(LL); ck=exact_other_area(L,data,C0)
    if not cert:
        assert ck==reason,(ck,reason)
        return
    assert ck is None
    assert 1<=len(cert)<=len(un)
    for i,y in enumerate(cert):
        j=un[i]
        U=upper_target(y,data,j,1);D=-upper_target([-q for q in y],data,j,-1)
        L[j]=inter(L[j],(D,U))
        if L[j] is None:
            assert i==len(cert)-1 and reason=='impossible-length'
            return
    assert len(cert)==len(un)
    ck=propagate(L,cuts) or exact_other_area(L,data,C0)
    assert ck==reason,(ck,reason)

def verify_mask(mask,cert):
    pos=[j for j in range(19) if not mask>>j&1]
    assert len(pos)==13 and 0<mask<1<<19
    ci=smallI(set(pos)); assert sum(int(a[0]) for a in ci)<=1
    C0=tree_flows(pos);C,flag=parameters(C0,ci);cuts=capacity_rows(pos)
    X=((0,S),(0,8*S),(-4*S,4*S),(-4*S,4*S)) if flag else ((-4*S,4*S),)*4
    feature=(mask==18212)
    if feature:
        assert flag and C[16]==[1,-1,-1,1,-1] and C[7]==[0,0,0,1,0]
        C=[[a+e,b-e,c-e,d+e,-e] for a,b,c,d,e in C]
        assert C[16]==[0,0,0,0,1] and C[7]==[0,0,0,1,0]
        X=((0,S),(0,8*S),(-3*S,3*S),(3*S//2,15*S//4))
    T={}
    for path,reason,*arg in cert:
        assert type(path) is list and len(path)<=60 and all(type(b) is int and b in (0,1) for b in path)
        assert type(reason) is str and len(arg)<=1
        here=T
        for b in path:
            assert 'leaf' not in here
            here=here.setdefault(b,{})
        assert not here
        here['leaf']=(reason,arg)
    counts=Counter(); depths=Counter()
    def rec(branch,box,depth):
        if 'leaf' in branch:
            assert set(branch)=={'leaf'}
            reason,arg=branch['leaf']
            data=model(C,pos,box,ci,flag,cuts,feature)
            if isinstance(data,str):
                assert not arg and data==reason,(mask,reason,data)
            elif reason in ('single-row','least-squares','dual-LP'):
                assert len(arg)==1 and witness(arg[0],data),(mask,reason,depth)
            elif reason=='cut-dual-LP':
                assert len(arg)==1
                v,u=arg[0]
                assert all(type(j) is int and type(q) is int and 0<q<=10**12 for j,q in u)
                assert cutwitness((v,u),data),(mask,reason,depth)
            else:
                assert len(arg)==1
                strengthen_check(data,C0,arg[0],reason)
            counts[reason]+=1;depths[depth]+=1
            return
        assert set(branch)=={0,1}
        i=max(range(len(box)),key=lambda j:(8 if flag and j==0 else 1)*(box[j][1]-box[j][0]))
        a,b=box[i];z=(a+b)//2
        assert a<z<b
        for bch,u in ((0,(a,z)),(1,(z,b))):
            y=list(box);y[i]=u
            rec(branch[bch],tuple(y),depth+1)
    rec(T,X,0)
    assert sum(counts.values())==len(cert)
    return len(cert),max(depths),sorted(counts.items())


def final_report(entries):
    total=depth=0;counts=Counter()
    for m,cert in entries:
        n,d,rs=verify_mask(m,cert)
        print(m,n,d,rs,flush=True)
        total+=n;depth=max(depth,d)
        counts.update(dict(rs))
    print('all 27 mirror covers:',total,'leaves; maximum depth',depth)
    print('all terminal reasons:',sorted(counts.items()))

if __name__=='__main__':
    import base64,zlib
    from pathlib import Path
    if not __debug__:raise RuntimeError('Run with assertions.')
    assert len(sys.argv)==2
    if sys.argv[1]=='--stdin':
        A=[]
        for line in sys.stdin:
            tag,j,d=line.split()
            assert tag=='CERT'
            A.append((int(j),json.loads(zlib.decompress(base64.b64decode(d,validate=True)))))
        want=(4905,10387,10515,18002,18024,18032,18212,18216,18224,18515,18579,18707,18725,21257,21284,26758,26886,28934,141604,149577,149604,149637,149796,156936,157826,157828,157954)
        assert tuple(j for j,_ in A)==want
        final_report(A)
    else:
        p=Path(sys.argv[1])
        board=json.loads((p/'mask-board.json').read_text(encoding='utf8'))
        assert board['count']=={'additive':414,'projected cut':32}
        keep=set(board['keep']); assert len(keep)==len(board['keep'])==100
        eids={frozenset(e):j for j,e in enumerate(E)}
        def orb(m):
            return {sum(1<<eids[frozenset((reflect(a,s,t),reflect(b,s,t)))]for j,(a,b) in enumerate(E)if m>>j&1)
                    for s,t in product((-1,1),repeat=2)}
        assert all(orb(m)<=keep for m in keep)
        reps=sorted({min(orb(m))for m in keep})
        assert reps==board['reps'] and len(reps)==27
        all_files={x.name for x in p.glob('cover-*.b64*')}
        consumed=set()
        A=[]
        for m in reps:
            base=f'cover-{m}.b64'
            names=sorted(x for x in all_files if x==base or x.startswith(base+'.'))
            assert names==[base] or len(names)>=2 and names==[f'{base}.{i:02d}' for i in range(len(names))]
            assert not consumed.intersection(names)
            consumed.update(names)
            d=''.join((p/x).read_text(encoding='ascii').strip()for x in names)
            A.append((m,json.loads(zlib.decompress(base64.b64decode(d,validate=True)))))
        assert consumed==all_files
        final_report(A)
