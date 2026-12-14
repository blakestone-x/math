"""Directed rational interval certificate for the two three-interface H cap branches."""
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
import sys,json,base64,zlib
from pathlib import Path
import re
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
    assert len(free)==3
    parent={0:(-1,-1)};ord=[0]
    for u in ord:
        for v,j in tree[u]:
            if v in parent:continue
            parent[v]=(u,j);ord.append(v)
    assert len(ord)==10
    C=[[D0[j]]+[-MM[j][k] for k in free]for j in range(10)]
    out=[[0]*4 for _ in E]
    for i,k in enumerate(free):out[k][i+1]=1
    for u in reversed(ord[1:]):
        v,j=parent[u];out[j]=[MM[u][j]*x for x in C[u]]
        C[v]=[a-MM[v][j]*b for a,b in zip(C[v],out[j])]
    assert C[0]==[0,0,0,0]
    assert all(sum(MM[j][k]*out[k][d]for k in positive)==(D0[j] if d==0 else 0)for j in range(10)for d in range(4))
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

def model(C,positive,box):
    t=[inter(aff(r,box),(-U4,U4))for r in C]
    if any(a is None for a in t):return 'turn-range'
    if pressure_cycle(t,positive):return 'pressure-order'
    known={}; pos=set(positive)
    for eta in (1,-1):
        dd=IDX[(('D',1,eta),('D',-1,eta))]
        dr=IDX[(('D',1,eta),('T',1,eta))]
        dl=IDX[(('D',-1,eta),('T',-1,eta))]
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
            v=mul(v2,P12)
            cv,sv=cos(v),sin(v)
            AA=add(mul(const(Q(1,2)),mul(sv,cv)),
                add(mul(sq(cv),B(sub(imul(P6,2),imul(v,2)))),mul(sq(sv),B(imul(v,2)))))
            AA=inter(AA,(S//10, (3*S)//8))
            if AA is None:return 'cap-area'
            width=div(QONE,root_interval(imul(AA,10)))
            known[dd]=mul(width,div(cv,sinc(sub(P6,v))))
            known[other]=mul(width,v)
    assert len(known)==4
    budget=cld1-sum(l[0] for l in known.values())
    if budget<0:return 'cap-budget'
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
    un=[j for j in positive if j not in known]
    return V,known,budget,un

def witness(y,data):
    V,known,budget,un=data
    base=S*sum(int(z)*w for z,w in zip(y,y0))
    # Combine equal directions before interval evaluation.
    sx=[sum(y[i]*FX[i][j] for i in range(10)) for j in range(19)]
    sy=[sum(y[i]*FY[i][j] for i in range(10)) for j in range(19)]
    C={j:add(imul(a,int(sx[j])),imul(b,int(sy[j]))) for j,(a,b)in V.items()}
    low=base-sum(mul(C[j],l)[1] for j,l in known.items())
    left=budget;high=0
    for q in sorted((C[j][1] for j in un if C[j][1]>0),reverse=True):
        if not left:break
        x=min(left,umax);left-=x;high+=ceil(q*x,S)
    return low>high


EXPECTED=(21285,21289,37669,37673,74835,74899,75859,75923,148265,148777,149797,156968,157988,164649,165161,166181,205897,205928,205961,206915,206917,206948,206979,206981,271507,272531,279699,280210,280723,283269,283270,283273,296019,296530,297043,299557,299561,299589,299590,299593,402569,403587,403589,410249,410761,411779,411781,426537,426569,427049,427081,428069,428099,428101)
def mirror_orbit(m):
    O=set()
    for a,b in product((1,-1),repeat=2):
        def trans(v):return v[0],a*v[1],b*v[2]
        bits=[]
        for j,(u,v)in enumerate(E):
            if m>>j&1:
                q,x=trans(u),trans(v)
                bits.append(IDX[q,x] if (q,x)in IDX else IDX[x,q])
        O.add(sum(1<<j for j in bits))
    return O

def verify_leaf(data):
    m=data['mask'];assert type(m) is int and m.bit_count()==7
    O=mirror_orbit(m);assert m==min(O)
    positive=[j for j in range(19)if not m>>j&1]
    assert len(positive)==12
    Q=tree_flows(positive)
    leaves={}; prefix=set()
    for row in data['certificate']:
        assert len(row) in (2,3)
        path=tuple(row[0]);assert all(type(x) is int and x in (0,1)for x in path)
        assert path not in leaves and len(path)<=40
        leaves[path]=row[1:]
        for i in range(len(path)):prefix.add(path[:i])
    assert not prefix.intersection(leaves)
    visited=set(); count=Counter(); maxdepth=0
    def expand(path,box):
        nonlocal maxdepth
        if path in leaves:
            visited.add(path);maxdepth=max(maxdepth,len(path));R=leaves[path];label=R[0];count[label]+=1
            result=model(Q,positive,box)
            if label=='W':
                assert len(R)==2 and not isinstance(result,str),(m,path,label,result)
                y=R[1]
                assert len(y)==10 and all(type(t) is int and abs(t)<=10**8 for t in y) and any(y)
                assert witness(y,result),(m,path,y)
            else:
                assert len(R)==1 and label in ('turn-range','pressure-order','cap-area','cap-turn','cap-budget')
                assert result==label,(m,path,label,result)
            return
        assert path in prefix,(m,path,'uncovered')
        i=max(range(3),key=lambda j:box[j][1]-box[j][0]);a,b=box[i];z=(a+b)//2
        assert a<z<b
        q=list(box);q[i]=(a,z);expand(path+(0,),tuple(q))
        q=list(box);q[i]=(z,b);expand(path+(1,),tuple(q))
    expand((),((-4*S,4*S),)*3)
    assert visited==set(leaves)
    return O,len(visited),maxdepth,count


def cap_corner():
    BINS=2048
    counts={'wall':0,'corner polynomial':0}; worst=None
    for j in range(BINS):
        X=span(Q(j,BINS)-Q(1,2),Q(j+1,BINS)-Q(1,2))
        q=mul(PI,X)
        qr=add(q,P6);ql=sub(q,P6)
        a=sub(F(qr),F(ql));a=(max(a[0],S//3),a[1])
        assert a[0]>0 and a[0]<=a[1]
        alo=10*a[0];ahi=10*a[1]
        al=isqrt(alo*S);ah=isqrt(ahi*S)+(isqrt(ahi*S)**2<ahi*S)
        k=div(Q1,(al,ah))
        t=tan(mul(QH,q))
        mL=const(Q(2,3))[0];mH=S
        if t[1]<0:mH=min(mH,div(k,(-t[1],-t[1]))[1])
        if t[0]>0:mH=min(mH,div(sub(Q1,k),(t[0],t[0]))[1])
        if mH<mL:
            counts['wall']+=1;continue
        L=Q(mL,S);H=Q(mH,S)
        f=F(q)
        def P(kl,fl,m):return Q(kl,S)*m+Q(fl,S)*m*m
        lower=min(P(k[0],f[0],L),P(k[0],f[0],H))
        upper=max(P(k[1],f[1],L),P(k[1],f[1],H))
        if f[1]<0:
            z=Q(-k[1],2*f[1])
            if L<=z<=H:upper=max(upper,P(k[1],f[1],z))
        rhs=add(const(Q(1,10)),mul(sq(k),F(qr)))
        gap=max(lower-Q(rhs[1],S),Q(rhs[0],S)-upper)
        assert gap>0,(j,X,L,H,lower,upper,rhs,gap)
        counts['corner polynomial']+=1
        worst=gap if worst is None else min(worst,gap)
    assert sum(counts.values())==BINS
    print('cap-corner distance m<2/3:',BINS,'boxes',counts,'polynomial margin >', (worst*10**6)//1,'/10^6')
    assert 2+2*(Q(4,3)-Q(7,20))+Q(1,3)==Q(43,10)>Q(106,25)
    print('two horizontal paths, two cap arcs and top joining pair give L > 43/10')


def check_special(m):
    assert m in (402569,410761)
    z={j for j in range(19)if m>>j&1}
    assert {0,3,7,10,17,18}<=z
    assert not z.intersection((4,8,11,12,16))
    P=list(range(len(IV)))
    def find(v):
        while P[v]!=v:v=P[v]
        return v
    for j in z:
        a,b=E[j];P[find(VI[a])]=find(VI[b])
    def path_taken(start,end,path):
        u=find(VI[start])
        for j in path:
            assert j not in z
            a,b=map(lambda v:find(VI[v]),E[j])
            if u==a:u=b
            else:
                assert u==b
                u=a
        assert u==find(VI[end])
    top=(11,2);bottom=(15,14,6) if m==402569 else (15,6)
    caps=(4,8,12,16);joining=(9,1)
    listed=top+bottom+caps+joining
    assert len(listed)==len(set(listed)) and not z.intersection(listed)
    path_taken(('S',-1,1),('S',1,1),top)
    path_taken(('S',-1,-1),('S',1,-1),bottom)
    path_taken(('B',-1,1),('B',1,1),joining)
    assert find(VI['B',-1,1])==find(VI['D',1,1])
    assert find(VI['B',1,1])==find(VI['S',1,1])
    return mirror_orbit(m)

def decode(text):
    return json.loads(zlib.decompress(base64.b64decode(text.strip(),validate=True)).decode('ascii'))

if __name__=='__main__':
    assert __debug__
    if sys.argv[1:]==['--one-stdin']:corpus=[decode(sys.stdin.read())]
    elif sys.argv[1:]==['--stream-stdin']:
        # An alternate way to stage the same compressed leaves without writing files.
        g=defaultdict(dict)
        while True:
            line=sys.stdin.readline()
            assert line, 'missing END'
            if line.strip()=='END':break
            mask,index,part=line.split()
            mask,index=int(mask),int(index)
            assert index not in g[mask] and 0<len(part)<=4000
            g[mask][index]=part
        corpus=[]
        for mask,parts in sorted(g.items()):
            assert set(parts)==set(range(len(parts)))
            data=decode(''.join(parts[j] for j in range(len(parts))))
            assert type(data['mask']) is int and data['mask']==mask
            corpus.append(data)
    else:
        assert len(sys.argv)<=2
        folder=Path(sys.argv[1]) if len(sys.argv)==2 else Path.cwd()
        groups=defaultdict(dict)
        for leaf in folder.glob('cover-*.b64'):
            m=re.fullmatch(r'cover-(\d+)(?:\.part(\d\d))?\.b64',leaf.name)
            assert m,leaf.name
            mask=int(m.group(1)); idx=-1 if m.group(2) is None else int(m.group(2))
            assert idx not in groups[mask]
            groups[mask][idx]=leaf.read_text(encoding='ascii').strip()
        corpus=[]
        for mask,parts in sorted(groups.items()):
            if -1 in parts:
                assert len(parts)==1
                text=parts[-1]
            else:
                assert set(parts)==set(range(len(parts))) and len(parts)>1
                text=''.join(parts[j] for j in range(len(parts)))
            data=decode(text)
            assert type(data['mask']) is int and data['mask']==mask
            corpus.append(data)
    seen=set();total=0;n=0;global_depth=0;all_count=Counter()
    for data in corpus:
        O,K,d,c=verify_leaf(data)
        assert not seen.intersection(O)
        seen.update(O);total+=K;n+=1;global_depth=max(global_depth,d);all_count.update(c)
        print(data['mask'],'mirrors',len(O),'leaves',K,'depth',d,'reasons',sorted(c.items()))
    if sys.argv[1:]==['--one-stdin']:
        assert n==1 and seen<=set(EXPECTED) and len(seen)>0
    else:
        assert n==14
        cap_corner()
        for m in (402569,410761):
            O=check_special(m)
            assert not seen.intersection(O)
            seen.update(O)
            print(m,'mirrors',len(O),'corner-path bound L > 43/10')
        assert seen==set(EXPECTED) and len(seen)==54
        print('all 16 orbits and',len(seen),'seven-zero masks excluded at L<=106/25;',
              'Farkas/guard leaves',total,'depth',global_depth,'reasons',sorted(all_count.items()))
