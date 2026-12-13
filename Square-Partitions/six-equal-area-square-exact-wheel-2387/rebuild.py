"""2387 independent check. Run with python3 -IB inside the frozen folder.
No imports from the files under review. Uses the given polygons, sparse
nonnegative weights and the proposed rational center as witnesses.
"""
from fractions import Fraction as Q
from math import isqrt,factorial,gcd
from itertools import product
from pathlib import Path
from hashlib import sha256
from collections import Counter
from functools import lru_cache
import json
assert __debug__
def sha(v):return sha256(v).hexdigest()
assert sha(''.join(sha(p.read_bytes())+'  '+p.name+'\n' for p in sorted(Path().iterdir()) if p.is_file()).encode())=='6cfcca48dbcaed349dd33e145a1bf2a7ea4af8154d781f8667891cad5c827075'
def read(stem):return json.loads(Path(stem+'.json').read_text())
P=Q('3.1415926535897932384626433832795')
EPS=Q(1,10**30)
E=Q(1,10**24)
D=10**8
stats=Counter()
def floor(x,den=D):return Q(x*den//1,den)
def near(x,den=10**26):return Q(round(den*x),den)
def arc(q,n):
    return sum(Q((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(n))
assert P-EPS < 16*arc(5,36)-4*arc(239,37)
assert P+EPS > 16*arc(5,37)-4*arc(239,36)
def nxt(i):return (i+1)%5
def pre(i):return (i+4)%5
A=range(5)
delta=[-P/3]+[P/6]*4
L=[24,24,10,11,10,25,4,19,19,4]
U=[47,47,35,33,35,45,37,52,52,37]
def gift(P):
    # Gift wrap via directed support lines, then triangle fan areas
    V=set(map(tuple,P))
    assert V and all(len(p)==2 and all(type(x)==int for x in p) for p in V)
    stats['bodies']+=1
    if len(V)<=2:return 0
    def side(p,q,r):return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])
    def ds(p,q):return sum((a-b)**2 for a,b in zip(p,q))
    start=pt=min(V)
    area=0
    for _ in range(len(V)):
        nxt=next(iter(V-{pt}))
        for q in V-{pt}:
            x=side(pt,nxt,q)
            if x<0 or (not x and ds(pt,q)>ds(pt,nxt)):nxt=q
        assert all(side(pt,nxt,q)>=0 for q in V)
        area+=side(start,pt,nxt)
        pt=nxt
        if pt==start:break
    assert pt==start and area>=0
    return area
def polygons():
    seen=set()
    for edge,sign,b,pts in read('edges'):
        assert edge in (0,2,3,5,6,7) and b>=10**6 and sign in (-1,1)
        assert len(pts)==6
        seen.add((edge,sign))
        for u in A:
            for v,num in [(pre(u),u),(5,5+u)]:
                cap=b+sign*10**6*(edge==num)
                for (x,y),(X,Y) in product(pts[u],pts[v]):
                    assert (x-X)**2+(y-Y)**2<=cap**2
                    stats['edge pairs']+=1
        w=0
        # Each chamber collects sides from tip i through tip i+1.
        sides=[0,0,1,2,3,4]
        for j,(nx,ny) in enumerate([(0,-1),(1,0),(0,1),(-1,0)]):
            w+=max(nx*x+ny*y for u in A if j in [s%4 for s in range(sides[u],sides[u+1]+1)]
                   for x,y in pts[u])
        rhs=sum(isqrt(gift(v)//3) for v in pts)-w
        ref=[1,0,4,3,2,5,9,8,7,6]
        for i in [edge,ref[edge]]:
            assert Q(rhs,1)-Q(147*b,50)>=10**4*(L[i] if sign>0 else -U[i])
    assert len(seen)==12
def det(M):
    # Subset expansion, retaining every permutation sign.
    x={0:1}
    for row in M:
        r=Counter()
        for key,val in x.items():
            for j,h in enumerate(row):
                if h and not key>>j&1:
                    s=(-1)**bin(key>>j).count('1')
                    r[key+(1<<j)]+=s*h*val
        x=r
    return x.get(2**len(M)-1,0)
def initial():
    polygons()
    columns=[[int(i==j)-int(i==pre(j)) for i in A] for j in A]
    columns+=[[int(i==j) for i in A] for j in A]
    records=[]
    for x in product(*zip(L,U)):
        M=[[sum(m*c[i]*c[j] for m,c in zip(x,columns)) for i in A] for j in A]
        denominator=det(M);assert denominator>0
        rhs=[-200,100,100,100,100]
        q=[det([[rhs[i] if j==k else M[i][j] for j in A] for i in A]) for k in A]
        assert all(sum(a*b for a,b in zip(row,q))==r*denominator for row,r in zip(M,rhs))
        k=[sum(a*b for a,b in zip(q,c)) for c in columns]
        w=[Q(g*v,100*denominator) for g,v in zip(k,x)]
        records.append((w+[Q(a,denominator) for a in k],k))
    assert len(records)==1024
    for i,(_,k) in enumerate(records):
        for j,n in enumerate(k):
            assert n==records[i^(1<<(9-j))][1][j]
    ends=[(Q(u,100),Q(v,100)) for u,v in zip(L,U)]
    for vs in zip(*(r[0] for r in records)):
        low=min(vs);high=max(vs)
        ends.append((floor((P*low-EPS*abs(low))/6),-floor((-P*high-EPS*abs(high))/6)))
    assert all(max(abs(a),abs(b))<(1 if i<20 else 3) and a<b for i,(a,b) in enumerate(ends))
    print('lengths: 12 weighted bounds, 1024 Cramer systems, 10240 slot checks')
    return ends

# Integrate each unit feature and derivative directly, rather than
# differentiating products of sinc and angle factors. For j=0,1,2 the
# moments of exp(i(a+s*b)) s^j are expanded through total degree N.
N=55
assert Q(2*2**(N+1),factorial(N+1))<Q(1,10**50)
H=factorial(N+3)**2
W=[[tuple(H//(factorial(n-m)*factorial(m)*(m+j+1)) for j in range(3))
    for m in range(n+1)] for n in range(N+1)]
@lru_cache(None)
def moments(a,b):
    assert max(abs(a),abs(a+b))<=2
    d=a.denominator*b.denominator//gcd(a.denominator,b.denominator)
    x,y=int(a*d),int(b*d)
    # Horner accumulation in d, degrees low to high.
    total=[0]*6
    X=[x**n for n in range(N+1)]
    Y=[y**n for n in range(N+1)]
    for n in range(N+1):
        total=[t*d for t in total]
        r=n%2
        sign=1 if n%4<2 else -1
        for m,weights in enumerate(W[n]):
            c=X[n-m]*Y[m]*sign
            for j,w in enumerate(weights):
                total[2*j+r]+=c*w
    den=H*d**N
    return [Q(t,den) for t in total]
def angular(c,r):
    out=[None]*25
    for i in A:
        j=nxt(i)
        a,b=c[i],c[j]
        v,_,_,s1,_,_=moments(0,a)
        out[i]=(v,{i:-s1},r[i]**2/6)
        h,g,u,v,_,_=moments(P/6+a,delta[i]+b-a)
        err=(r[i]**2+r[i]*r[j]+r[j]**2)/6
        out[5+i]=(h,{i:v-g,j:-v},err)
        out[10+i]=(g,{i:h-u,j:u},err)
        for k,mult in [(i,2),(5+i,1)]:
            _,s0,c1,s1,c2,_=moments(0,mult*c[k])
            h=Q(mult,2)
            err=(abs(c[k])+r[k])*r[k]**2/(5 if k<5 else 80)
            out[15+k]=(h*(s0-s1),{k:h*mult*(c1-c2)},err)
    return [(near(v),{k:near(t) for k,t in g.items()},e+E) for v,g,e in out]

def relax(box):
    # A row is a list of terms describing a nonnegative affine form.
    # Slot 110 is constant; repeated variables are intentionally allowed.
    rows=[]
    def gt(c,*args):
        rows.append([(110,Q(c))]+list(args))
    def eq(expr,c=0,e=0):
        for sign in (-1,1):
            gt(e-sign*c,*[(i,sign*a) for i,a in expr])
    def bilinear(z,x,y,I,J):
        a,b=I
        u,v=J
        for l,h,s in [(a,u,1),(b,v,1),(b,u,-1),(a,v,-1)]:
            gt(s*l*h,(z,s),(x,-h*s),(y,-l*s))
        vertex=[r*t for r,t in product(I,J)]
        return min(vertex),max(vertex)
    for i,(a,b) in enumerate(box):
        gt(b,(i,-1));gt(-a,(i,1))
    gt(Q(147,50),*[(i,-1) for i in range(10)])
    for i in A:
        eq([(15+i,1),(10+i,1),(10+nxt(i),-1)],delta[i],EPS)
        eq([(20+i,1),(25+i,-1),(25+pre(i),1)])
    for i in range(10):
        a,b=box[i]
        bilinear(10+i,i,20+i,box[i],box[20+i])
        gt(-a*b,(i,a+b),(80+i,-1))
        for t in [a,(a+b)/2,b]:
            gt(t*t,(80+i,1),(i,-2*t))
    c=[(a+b)/2 for a,b in box[10:20]]
    r=[(b-a)/2 for a,b in box[10:20]]
    env={}
    for i,(v,g,e) in enumerate(angular(c,r)):
        eq([(55+i,1)]+[(10+j,-w) for j,w in g.items()],v-sum(c[j]*w for j,w in g.items()),e)
        if i<15:
            j=i if i<10 else i-5
            interval=box[j]
        else:
            j=80+i-15
            interval=tuple(x*x for x in box[i-15])
        rad=e+sum(abs(w)*r[h] for h,w in g.items())
        env[30+i]=bilinear(30+i,55+i,j,(v-rad,v+rad),interval)
    eq([(30,1),(40,1),(31,-1)])
    eq([(34,1),(44,1),(35,1),(32,1),(36,1)],1)
    for i in range(1,4):
        eq([(30+i,1),(40+i,1),(30+nxt(i+1),1),(35+i+1,1)],1)
    for i in A:
        j=nxt(i)
        terms=[(45+j,1),(45+i,-1),(50+i,-1)]
        if i:
            pairs=[(30+i,30+j),(30+i,35+i),(30+j,40+i),(35+i,40+i)]
        else:
            pairs=[(30,35),(31,35)]
        for num,(x,y) in enumerate(pairs):
            z=90+i+5*num
            bilinear(z,x,y,env[x],env[y])
            terms.append((z,Q(1,2) if (not i or num==3) else 1))
        eq(terms,Q(1,6))
    assert len(rows)==403
    return rows
def isolate():
    box=initial()
    proofs=read('duals')
    assert len(proofs)==9
    for i,proof in enumerate(proofs):
        rows=relax(box)
        assert len(proof)==60
        new=[]
        for j,old in enumerate(box):
            a,b=old
            for sign in (-1,1):
                multipliers=proof[2*j+(sign==1)]
                y=[Q(0)]*111
                for index,m in multipliers:
                    assert type(index)==type(m)==int and 0<=index<403 and m>=0
                    for name,coef in rows[index]:
                        y[name]+=m*coef
                    stats['sparse witness entries']+=1
                y[j]+=sign*10**12
                upper=(y[-1]+4*sum(abs(w) for w in y[:-1]))/10**12
                if sign<0:a=max(a,floor(-upper))
                else:b=min(b,-floor(-upper))
                stats['dual checks']+=1
            assert a<b
            new.append((a,b))
        box=new
        print('round',i+1,'widest',int(D*max(b-a for a,b in box)))
    return box

# Proposed witness, not a numerical assumption.
Z=[Q(x,10**24) for x in (
393568684806658611220831,393568684806658611220831,226963930140447223621289,
166346852712761529197488,226963930140447223621289,
317284295019565841644661,235827104083188505674946,371797832906999123060215,
371797832906999123060215,235827104083188505674946,
-453712033390064802725043,453712033390064802725043,98089282639059479990658,
0,-98089282639059479990658,
-139773484416468140704129,167976024847293550342722,425509492959239393086449,
425509492959239393086449,167976024847293550342722,
-1152815381165175093962327,1152815381165175093962327,432180049835940855829778,
0,-432180049835940855829778,
-440530737293028594619371,712284643872146499342956,1144464693708087355172734,
1144464693708087355172734,712284643872146499342956)]


rho=Q(1,10**22)
NVAR=30
ALL=range(NVAR)
class I:
    """Closed endpoints, with exact rational arithmetic."""
    def __init__(self,a,b=None):
        self.a=Q(a)
        self.b=Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(self,w):
        if not isinstance(w,I):w=I(w)
        return I(self.a+w.a,self.b+w.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,w):return self+(-w)
    def __rsub__(self,w):return -self+w
    def __mul__(self,w):
        if not isinstance(w,I):w=I(w)
        v=[u*v for u in [self.a,self.b] for v in [w.a,w.b]]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,n):return self*Q(1,n)
    def abs(self):return max(abs(self.a),abs(self.b))
    def mid(self):return (self.a+self.b)/2
    def within(self,a,b):return Q(a)<self.a<=self.b<Q(b)
    def has(self,x):return self.a<=x<=self.b
def B(c,r):return I(c-r,c+r)

def equations(R,derivative=None):
    zz=[B(c,s) for c,s in zip(Z,R)]
    x,t,k=zz[:10],zz[10:20],zz[20:]
    c=Z[10:20];r=R[10:20]
    assert all(abs(z)+y<1 for z,y in zip(c,r))
    F=[];dF=[]
    for j,(v,g,e) in enumerate(angular(c,r)):
        u=B(v,e+sum(abs(z)*r[q] for q,z in g.items()))
        L=j if j<10 else j-5 if j<15 else j-15
        pow2=j>=15
        mult=x[L]*x[L] if pow2 else x[L]
        F.append(u*mult)
        du=I(0)
        if derivative==L:du=u*(2*x[L] if pow2 else 1)
        for q,z in g.items():
            if derivative!=10+q:continue
            # Direct derivative Lipschitz bounds: integrals of s^2,
            # s(1-s), or 4(1-s)s^2 min(1,2s*|t|), respectively.
            if j<5:rad=r[q]/3
            elif j<15:
                i=j%5
                rad=r[q]/3+r[nxt(i) if q==i else i]/6
            else:rad=(abs(c[q])+r[q])*r[q]/(Q(5,2) if j<20 else 40)
            du+=mult*B(z,rad+E)
        dF.append(du)
    h,X,Y,a,g=[F[i:i+5] for i in range(0,25,5)]
    Hk,Xk,Yk,ak,gk=[dF[i:i+5] for i in range(0,25,5)]
    if derivative is None:
        v=[(h[0]+h[1])*X[0]/2]
        for i in range(1,5):
            j=nxt(i)
            v.append((h[i]+Y[i])*(h[j]+X[i])-X[i]*Y[i]/2)
        out=[v[i]+a[nxt(i)]-a[i]-g[i]-Q(1,6) for i in A]
        out+=[h[0]+Y[0]-h[1],h[4]+Y[4]+X[0]+h[2]+X[1]-1]
        out+=[h[i]+Y[i]+h[nxt(i+1)]+X[i+1]-1 for i in range(1,4)]
        out+=[t[i]-x[i]*k[i] for i in range(10)]
        out+=[t[i]+t[i+5]-t[nxt(i)]-B(delta[i],EPS) for i in A]
        out+=[k[i]-k[5+i]+k[5+pre(i)] for i in A]
        return out,F
    # Differentiate the expanded rectangles; this is one column of J.
    v=[((h[0]+h[1])*Xk[0]+(Hk[0]+Hk[1])*X[0])/2]
    for i in range(1,5):
        j=nxt(i)
        v.append(Hk[i]*(h[j]+X[i])+Hk[j]*(h[i]+Y[i])
                 +Xk[i]*(h[i]+Y[i]/2)+Yk[i]*(h[j]+X[i]/2))
    out=[v[i]+ak[nxt(i)]-ak[i]-gk[i] for i in A]
    out+=[Hk[0]+Yk[0]-Hk[1],Hk[4]+Yk[4]+Xk[0]+Hk[2]+Xk[1]]
    out+=[Hk[i]+Yk[i]+Hk[nxt(i+1)]+Xk[i+1] for i in range(1,4)]
    dx,dt,dk=([int(derivative==q+i) for i in range(10)] for q in (0,10,20))
    out+=[dt[i]-x[i]*dk[i]-k[i]*dx[i] for i in range(10)]
    out+=[I(dt[i]+dt[i+5]-dt[nxt(i)]) for i in A]
    out+=[I(dk[i]-dk[i+5]+dk[5+pre(i)]) for i in A]
    assert len(out)==30
    return out

def preconditioner(cols):
    # Select a different matrix from the author's. Its invertibility
    # follows from ||Id-CJ||<1, and not from this proposal computation.
    m=[[near(cols[j][i].mid(),10**10) for j in ALL]+[Q(i==j) for j in ALL] for i in ALL]
    for r in ALL:
        m[r:]=sorted(m[r:],key=lambda row:-abs(row[r]))
        a=m[r][r]
        assert a
        m[r]=[x/a for x in m[r]]
        for j in ALL:
            if r!=j and m[j][r]:
                c=m[j][r]
                m[j]=[v-c*w for v,w in zip(m[j],m[r])]
    return [[near(x,10**10) for x in row[NVAR:]] for row in m]

def fixed_point(box):
    assert all(l<=v-rho<v+rho<=h for (l,h),v in zip(box,Z))
    R=[max(v-a,b-v) for (a,b),v in zip(box,Z)]
    cols=[equations(R,j) for j in ALL]
    C=preconditioner(cols)
    f,_=equations([Q(0)]*NVAR)
    def dot(row,col):
        return sum(x*y for x,y in zip(row,col) if x)
    error=max(sum((dot(row,cols[j])-int(i==j)).abs() for j in ALL)
              for i,row in enumerate(C))
    gap=max(dot(row,f).abs() for row in C)
    assert error<Q(1,4) and gap<rho/2
    print('in units 1e-9: defect',1+int(error*10**9),
          'center drift / rho',1+int(gap*10**9/rho))
    return equations([rho]*NVAR)[1]

def geometry(f):
    x=[B(v,rho) for v in Z[:10]]
    t=[B(v,rho) for v in Z[10:20]]
    for i in A:
        for h in (0,10,20):
            assert Z[i+h]==(1 if h==0 else -1)*Z[h+(1-i)%5]
            assert Z[i+h+5]==Z[h+5+(-i)%5]
    assert all(y.a>0 for y in x)
    assert sum(x).within('2.939946251606914297','2.939946251606914298')
    h,X,Y,_,g=[f[i:i+5] for i in range(0,25,5)]
    # Reconstruct the cycle in absolute coordinates. No use of a
    # pre-imposed axis of symmetry in any equation or enclosure.
    V=[(h[4]+Y[4],h[0]),(1-h[2]-X[1],h[1]),
       (1-h[2],h[1]+Y[1]),(1-h[2]-Y[2],1-h[3]),(h[4],h[0]+X[4])]
    U=[(1,0),(1,0),(0,1),(-1,0),(0,-1)]
    T=[];seg=[]
    for i,(u,v) in enumerate(U):
        j=nxt(i)
        a,b=V[i]
        c,d=V[j]
        assert (c-a-u*X[i]+v*Y[i]).has(0)
        assert (d-b-v*X[i]-u*Y[i]).has(0)
        # Direct arm shift and circular-segment (not wall-wedge)
        # correction relative to the straight tip-vertex segment.
        _,s0,_,s1,_,_=moments(0,Z[10+i])
        shift=x[i]*B(near(s0),rho/2+E)
        T.append((a+u*shift+v*h[i],b+v*shift-u*h[i]))
        seg.append(x[i]*x[i]*B(near((s0-s1)/2),rho/12+E))
    for k,(a,b) in enumerate(V):
        assert a.within(0,1) and b.within(0,1)
        lo,hi,low,high=[(340,342,380,381),(658,660,380,381),
                        (773,774,585,587),(499,501,833,834),(226,227,585,587)][k]
        assert (a*1000).within(lo,hi) and (b*1000).within(low,high)
    assert V[3][0].has(Q(1,2))
    for i,(a,b) in enumerate(T):
        horizontal=i in (0,1,3)
        along,fixed=(a,b) if horizontal else (b,a)
        assert fixed.has(int(i in (2,3)))
        lo,hi=[(250,340),(660,750),(587,599),(499,501),(587,599)][i]
        assert (1000*along).within(lo,hi)
    for i,(lo,hi) in enumerate([(-71,71),(970,1150),(2190,2620)]):
        start=B(P,EPS)*Q(1 if i<2 else 4,6)+t[i]
        end=start+t[i+5]
        assert (start*1000).within(lo,hi) and (end*1000).within(lo,hi)
        if i==0:
            assert start.a>0 and end.b<0
            assert (h[0]+x[5]*Q(71,1000)).b<Q('.404')
    assert t[0].within('-.454','-.453') and t[1].within('.453','.454')
    assert t[2].within('.098','.099') and t[3].has(0)
    def detsum(poly):
        return sum(a*d-b*c for (a,b),(c,d) in zip(poly,poly[1:]+poly[:1]))/2
    areas=[detsum(V)+sum(g)]
    corners=[[],[(1,0)],[(1,1)],[(0,1)],[(0,0)]]
    for i in A:
        j=nxt(i)
        chain=[T[i]]+corners[i]+[T[j],V[j],V[i]]
        areas.append(detsum(chain)+seg[j]-seg[i]-g[i])
    worst=max((a-Q(1,6)).abs() for a in areas)
    assert all(a.has(Q(1,6)) for a in areas) and worst<Q(1,10**19)
    print('all 6 Green enclosures contain 1/6; residual <',int(worst*10**24)+1,'units 1e-24')
    print('arc sectors, wall endpoints, reflected center and length: PASS')
box=isolate()
geometry(fixed_point(box))
print(dict(stats))
