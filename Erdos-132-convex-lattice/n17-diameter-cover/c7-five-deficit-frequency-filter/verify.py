"""Five-deficit diameter C7 interval certificate with triangle cones."""
RES = [["0012343","5:HX4432"],["0101432","3:H3XX0"],["0101432","3:H4XX0"],["0111342","2:H443X1"],["0111342","5:HX4321"],["0120343","4:H4XX2"],["0120343","5:HX442"],["0121234","3:H33X1"],["0121234","3:H43X1"],["0121243","3:H34X0"],["0121243","3:H34X1"],["0121243","3:H44X1"],["0121341","3:H43X1"],["0121341","3:H43X2"],["0121343","4:H44X2"],["0122343","5:HXX432"],["0123431","4:H4X32"],["0123443","5:HXX432"],["0132234","5:HXX432"],["0132234","5:HXXX32"],["0132344","5:HXX432"],["0134202","3:H43X0"],["0134202","3:H43X1"],["0141023","4:H4X32"],["0141023","4:H4X33"],["0141023","5:HX432"],["0141023","5:HX433"],["0143202","3:H3XX0"],["0143202","3:H4XX0"],["0143222","5:HX3432"],["0143222","5:HX4432"],["0143232","5:HX443"],["0212342","3:H43X1"],["0212342","3:H43X2"]]

INPUT_HASH="3c792f47305820eebc532ea3f161d4c117cbec5285bbf4980fb1c44e3aa627a8"
from functools import lru_cache
from fractions import Fraction as Q
from math import factorial
from collections import Counter
import subprocess,json,hashlib
import math
D=15*(1<<24); T=1<<52; U=D//3; ONE=(T,T)
def fl(x):return x.numerator//x.denominator
def ce(x):return -fl(-x)
# Fix exact pi bracket by Machin and alternating sums. Use 32 and 16 terms.
def atan(u,n):
    s=sum(((-1)**k)*u**(2*k+1)/(2*k+1) for k in range(n))
    return s,s+u**(2*n+1)/(2*n+1)
a,b=atan(Q(1,5),32);c,d=atan(Q(1,239),16)
P0=16*a-4*d; P1=16*b-4*c
P=fl(T*P0); PP=ce(T*P1)
assert PP-P<=2 and P<4*T
@lru_cache(maxsize=250000)
def trig(k,q):
    # q=0 cosine, q=1 sine. Horner coefficients exact scaled by T.
    assert 0<=k<=D
    xlo=P*k//D; xhi=(PP*k+D-1)//D
    # Interleaved power recurrence; sum through exponent <= 41.
    lo=hi=0; zlo=zhi=T
    for m in range(42):
        if m%2==q:
            fact=FF[m]; tl=zlo//fact; th=(zhi+fact-1)//fact
            if (m//2)%2==0:lo+=tl;hi+=th
            else:lo-=th;hi-=tl
        zlo=zlo*xlo//T;zhi=(zhi*xhi+T-1)//T
    return lo-1,hi+1
FF=[factorial(m) for m in range(42)]
assert Q(4**42,factorial(42))<Q(1,T)
def sides(k):
    a,b=trig(k,0);return 2*(T-b),2*(T-a)
def three(a,b):
    x,y=trig(a,0);z,w=trig(b,0);c,d=trig(a+b,0)
    return 3*T-2*(y+w-c),3*T-2*(x+z-d)
def closure(w,L,H):
    for i in range(7):
        x0=x1=T;y0=y1=0; m=[0]*5
        for j in range(1,7):
            m[w[(i+j-1)%7]]+=1
            r0=max(sum(k*a for k,a in zip(m,L)),D-sum((v-k)*b for v,k,b in zip(W,m,H)))
            r1=min(sum(k*b for k,b in zip(m,H)),D-sum((v-k)*a for v,k,a in zip(W,m,L)))
            if r0>r1:return False
            c=trig(r1,0)[0]; d=trig(r0,0)[1]
            s0=trig(r0,1); s1=trig(r1,1)
            a=min(s0[0],s1[0]);b=T if 2*r0<=D<=2*r1 else max(s0[1],s1[1])
            if j&1: x0-=d;x1-=c;y0+=a;y1+=b
            else:x0+=c;x1+=d;y0-=b;y1-=a
        if not (x0<=0<=x1 and y0<=0<=y1):return False
    return True

def vF(y,z):
    a=math.pi*y/D;b=math.pi*z/D
    return 3-2*math.cos(a)-2*math.cos(b)+2*math.cos(a+b)
def vs(y):return 2-2*math.cos(math.pi*y/D)
def ic(x):return math.acos(min(1,max(-1,x)))*D/math.pi
def ift(y):return ic(1-y/2)
def iv(b,t,diag):
    if diag:return ic((1+math.sqrt(max(0,vs(t))))/2)
    s=math.sin(math.pi*b/(2*D))
    if s==0:return 0
    return math.asin(max(-1,min(1,(1+4*s*s-vs(t))/(4*s))))*D/math.pi-b/2

def triangle_cone(w,Rel,W):
    cuts=[k for k in range(1,5) if sum(W[k:])==3]
    if not cuts:return None
    k,=cuts
    eps=[int(i>=k) for i in range(5)]+[None,None]
    for a,b,t in Rel:
        val=1-eps[a]*eps[b]
        if eps[t] is not None and eps[t]!=val:return None
        eps[t]=val
    cr=[0]*7;ci=[0]*7;u=v=s=0; hist=[]
    for j in range(7):
        sig=1 if j%2==0 else -1
        r=sig*[2,1,-1,-2,-1,1][s];i=sig*[0,-1,-1,0,1,1][s]
        u+=r;v+=i
        for a in hist:cr[a]+=i;ci[a]-=r
        hist.append(w[j]);s+=eps[w[j]]
    if (u,v)!=(0,0):return None
    E=[list(W)+[0,0],cr,ci]
    for a,b,t in Rel:
        r=[0]*7
        r[a]+=eps[a]-int(bool(eps[a] or eps[b]))
        r[b]+=eps[b]-int(bool(eps[a] or eps[b]))
        r[t]-=eps[t]
        # For both high sin(2pi/3)/sin(pi/3)=1, as for one high.
        if any(r):E.append(r)
    m=len(E); Z=[[Q(x) for x in r]+[Q(i==j) for j in range(m)] for i,r in enumerate(E)]
    row=0
    for c in range(7):
        v=next((i for i in range(row,m) if Z[i][c]),None)
        if v is None:continue
        Z[row],Z[v]=Z[v],Z[row]
        d=Z[row][c]; Z[row]=[x/d for x in Z[row]]
        for i in range(m):
            if i!=row and Z[i][c]:
                q=Z[i][c];Z[i]=[x-q*y for x,y in zip(Z[i],Z[row])]
        row+=1
    ws=[]
    for j in (k-1,k):
        unit=[Q(i==j) for i in range(7)]
        v=next((r for r in Z if r[:7]==unit),None)
        if v is None:return None
        assert [sum(c*r[i] for c,r in zip(v[7:],E)) for i in range(7)]==unit
        ws.append(sum(abs(z) for z in v[7:]))
    return k, max(ws)


def other_cones(w,Rel,W):
    from itertools import combinations_with_replacement
    results=[]
    for m in (5,6):
      u,v=(1,1) if m==5 else (0,3)
      class K:
        def __init__(self,a=0,b=0): self.a=Q(a); self.b=Q(b)
        def __bool__(self): return bool(self.a or self.b)
        def __eq__(self,z): return (self.a,self.b)==(z.a,z.b)
        def __add__(self,z): return K(self.a+z.a,self.b+z.b)
        def __neg__(self): return K(-self.a,-self.b)
        def __sub__(self,z): return self+-z
        def __mul__(self,z):
            a,b,c,d=self.a,self.b,z.a,z.b
            return K(a*c+v*b*d,a*d+b*c+u*b*d)
        def __truediv__(self,z):
            a,b=z.a,z.b
            n=a*a+u*a*b-v*b*b
            return self*K((a+u*b)/n,-b/n)
        def mag(self):return abs(self.a)+2*abs(self.b)
      zz=K();ob=K(1)
      if m==5:
        cs=[K(2),K(0,1),K(-1,1),K(1,-1),K(0,-1),K(-2),K(0,-1),K(1,-1),K(-1,1),K(0,1)]
        sn=[zz,ob,K(0,1),K(0,1),ob,zz,-ob,K(0,-1),K(0,-1),-ob]
      else:
        cs=[K(2),K(0,1),ob,zz,-ob,K(0,-1),K(-2),K(0,-1),-ob,zz,ob,K(0,1)]
        sn=[cs[(3-i)%12] for i in range(12)]
      for oldeps in combinations_with_replacement(range(m//3+1),5):
        if sum(i*j for i,j in zip(oldeps,W))!=m:continue
        if m==6 and 1 not in oldeps:continue # collapsed triangle treated separately
        eps=list(oldeps)+[None,None]
        for a,b,t in Rel:
            i,j=eps[a],eps[b]
            if m==5: s=1 if i==j==1 else 2
            else:s=2 if i==0 else 0 if i==j==2 else 3 if i==j==1 else 1
            if eps[t] is not None and eps[t]!=s:break
            eps[t]=s
        else:
          cr=[zz]*7;ci=[zz]*7;A=B=zz;h=0; hist=[]
          for j in range(7):
            r,i=cs[h%(2*m)],-sn[h%(2*m)]
            if j%2:r=-r;i=-i
            A=A+r;B=B+i
            for a in hist:cr[a]=cr[a]+i;ci[a]=ci[a]-r
            hist.append(w[j]);h+=eps[w[j]]
          if A or B:continue
          E=[[K(x) for x in list(W)+[0,0]],cr,ci]
          for a,b,t in Rel:
            if m==6 and eps[t]==3:continue # mid-mid novel value not a standard angle
            r=[zz]*7
            r[a]=r[a]+sn[eps[a]]-sn[eps[a]+eps[b]]
            r[b]=r[b]+sn[eps[b]]-sn[eps[a]+eps[b]]
            r[t]=r[t]-(ob if m==5 and eps[t]==2 else sn[eps[t]])
            if any(r):E.append(r)
          R=len(E); Z=[r+[K(int(i==j)) for j in range(R)] for i,r in enumerate(E)]
          k=0
          for j in range(7):
            a=next((a for a in range(k,R) if Z[a][j]),None)
            if a is None:continue
            Z[k],Z[a]=Z[a],Z[k]
            g=Z[k][j]; Z[k]=[z/g for z in Z[k]]
            for a in range(R):
                if a!=k and Z[a][j]:
                    g=Z[a][j];Z[a]=[x-g*y for x,y in zip(Z[a],Z[k])]
            k+=1
          ex=[]
          for j,s in enumerate(oldeps):
            if s==0 and j<4 and oldeps[j+1]==0:continue
            if m==6 and s==2 and j>0 and oldeps[j-1]==2:continue
            if 0<j<4 and oldeps[j-1]==s==oldeps[j+1]:continue
            ex.append(j)
          norms=[]
          for j in ex:
            target=[K(int(i==j)) for i in range(7)]
            r=next((r for r in Z if r[:7]==target),None)
            if r is None:break
            assert [sum((c*z[i] for c,z in zip(r[7:],E)),zz) for i in range(7)]==target
            norms.append(sum(c.mag() for c in r[7:]))
          else:results.append((m,oldeps,max(norms)))
    return results


def cluster_patterns(w,Rel,W):
    """Nominal anchors exactly, before any metric stability gate."""
    from itertools import combinations_with_replacement
    def cluster_count(m,q):
        if (m==3 and q>4) or (m==5 and q>3):return False
        caps=[1,3,5,7,9]
        if m*caps[q]<17:return True
        # all nonempty, at caps first (convexity maximizes within-pairs)
        remaining=17-m; pair=0
        for _ in range(m):
            n=1+min(remaining,caps[q]-1)
            remaining-=n-1;pair+=n*(n-1)//2
        return pair<18*q
    out=[]
    for m in (3,5):
        # Phi_6 or Phi_10, for z=e^{-pi*i/m}.
        phi=[1,-1,1] if m==3 else [1,-1,1,-1,1]
        one=(1,)+(0,)*(len(phi)-2); zz=(0,)*len(one)
        pw=[one]
        for k in range(1,2*m):
            a=[0]+list(pw[-1]); top=a.pop()
            pw.append(tuple(x-top*c for x,c in zip(a,phi)))
        def verts(word,sign):
            pos=zz;j=0; seen=set()
            for k,a in enumerate(word):
                seen.add(pos)
                term=pw[sign*j%(2*m)]
                if k%2:pos=tuple(x-y for x,y in zip(pos,term))
                else:pos=tuple(x+y for x,y in zip(pos,term))
                j+=a
            return seen,pos
        R,_=verts([1]*m,1); S,_=verts([1]*m,-1)
        assert len(R)==len(S)==m
        for eps in combinations_with_replacement((0,1),5):
            if sum(x*y for x,y in zip(eps,W))!=m:continue
            anchors,closed=verts([eps[i] for i in w],1)
            if closed!=zz or not (anchors==R or anchors==S):continue
            b=[x*(D//m) for x in eps]+[-1,-1]
            for i,j,t in Rel:
                v=(0 if m==3 else D//5) if eps[i] and eps[j] else D//3
                if b[t]>=0 and b[t]!=v:break
                b[t]=v
            else:
                if min(b)<0:continue # every label must be used
                if cluster_count(m,b.count(0)):
                    by={}
                    pos=zz; j=0
                    for k,i in enumerate(w):
                        by.setdefault(pos,[]).append(k)
                        term=pw[j%(2*m)]
                        if k%2:pos=tuple(x-y for x,y in zip(pos,term))
                        else:pos=tuple(x+y for x,y in zip(pos,term))
                        j+=eps[i]
                    out.append((tuple(b),tuple(sorted(tuple(v) for v in by.values()))))
    return sorted(set(out))


def twelfth_cones(w,Rel,W):
    """Additional rational-angle bases in Q(sqrt2,sqrt3)."""
    from itertools import combinations_with_replacement
    class K:
        def __init__(self,a=0,b=0,c=0,d=0):self.v=(Q(a),Q(b),Q(c),Q(d))
        def __bool__(self):return any(self.v)
        def __eq__(self,z):return self.v==z.v
        def __add__(self,z):return K(*(x+y for x,y in zip(self.v,z.v)))
        def __neg__(self):return K(*(-x for x in self.v))
        def __sub__(self,z):return self+-z
        def __mul__(self,z):
            h=[Q(0)]*4
            for i,a in enumerate(self.v):
                if a:
                    for j,b in enumerate(z.v):
                        if b:h[i^j]+=a*b*(2 if (i&j)&1 else 1)*(3 if (i&j)&2 else 1)
            return K(*h)
        def __truediv__(self,z):
            a,b,c,d=z.v
            g=K(a,-b,c,-d)*K(a,b,-c,-d)*K(a,-b,-c,d)
            n=z*g
            assert n.v[0] and not any(n.v[1:])
            return self*K(*(x/n.v[0] for x in g.v))
        def mag(self):
            return sum(abs(x)*y for x,y in zip(self.v,(1,2,2,3)))
    zz=K();ob=K(1)
    C=[K(2),K(0,Q(1,2),0,Q(1,2))]
    for _ in range(22):C.append(C[1]*C[-1]-C[-2])
    S=[C[(6-k)%24] for k in range(24)]
    pal=[K(2)-C[j] for j in range(5)]
    out=[]
    for eps in combinations_with_replacement(range(5),5):
        if all(i%2==0 for i in eps) or sum(x*y for x,y in zip(eps,W))!=12:continue
        co=[zz]*7; si=[zz]*7; r=s=zz;h=0;hist=[]
        for j,i in enumerate(w):
            a,b=C[h%24],-S[h%24]
            if j%2:a=-a;b=-b
            r=r+a;s=s+b
            for k in hist:co[k]=co[k]+b;si[k]=si[k]-a
            hist.append(i);h+=eps[i]
        if r or s:continue
        T=[pal[x] for x in eps]+[None,None]
        for i,j,t in Rel:
            a,b=eps[i],eps[j]
            v=K(3)-C[a]-C[b]+C[a+b]
            if T[t] is not None and T[t]!=v:break
            T[t]=v
        else:
          E=[[K(n) for n in list(W)+[0,0]],co,si]
          for i,j,t in Rel:
            n=next((n for n,x in enumerate(pal) if x==T[t]),None)
            if n is None:continue
            a,b=eps[i],eps[j];r=[zz]*7
            r[i]=r[i]+S[a]-S[a+b]
            r[j]=r[j]+S[b]-S[a+b]
            r[t]=r[t]-S[n]
            if any(r):E.append(r)
          R=len(E);Z=[r+[K(int(i==j)) for j in range(R)] for i,r in enumerate(E)]
          k=0
          for j in range(7):
              a=next((a for a in range(k,R) if Z[a][j]),None)
              if a is None:continue
              Z[k],Z[a]=Z[a],Z[k]
              g=Z[k][j];Z[k]=[x/g for x in Z[k]]
              for a in range(R):
                  if a!=k and Z[a][j]:
                      g=Z[a][j];Z[a]=[x-g*y for x,y in zip(Z[a],Z[k])]
              k+=1
          ex=[j for j,s in enumerate(eps) if not
                  ((s==0 and j<4 and eps[j+1]==0) or
                   (s==4 and j>0 and eps[j-1]==4) or
                   (0<j<4 and eps[j-1]==s==eps[j+1]))]
          norms=[]
          for j in ex:
              U=[K(int(i==j)) for i in range(7)]
              r=next((r for r in Z if r[:7]==U),None)
              if r is None:break
              assert [sum((c*z[i] for c,z in zip(r[7:],E)),zz) for i in range(7)]==U
              norms.append(sum(c.mag() for c in r[7:]))
          else:out.append((12,eps,max(norms)))
    return out


def extension_gate(w,Rel,W,L,H):
    """Necessary assignment of 10 extra points, then modest exact clique bound."""
    from math import isqrt
    P=[]
    for i in range(7):
        aa,bb=sides(L[i])[0],sides(H[i])[1]
        P.append((T*max(0,aa),T*min(T,bb)))
    P.append((T*T,T*T))
    if any(l>h for l,h in P):return False
    def sq(z):
        a,b=z
        return (0 if a<=0<=b else min(a*a,b*b),max(a*a,b*b))
    def diff(a,b):return a[0]-b[1],a[1]-b[0]
    def d2(A,B):
        a,b=sq(diff(A[0],B[0]));c,d=sq(diff(A[1],B[1]))
        return a+c,b+d
    def allowed(z):
        a,b=z
        return sum(1<<i for i,(l,h) in enumerate(P) if not (h<a or b<l))
    # Nominal branch of each core position is forced by crossing of the
    # diameter edges disjoint from P0P1; P2 is above by the first turn.
    types={(i,j):t for i,j,t in Rel}
    def tag(i,j):
        k=(j-i)%7
        if k>3:return tag(j,i)
        if k==1:return 7
        if k==2:return w[i]
        assert k==3
        return types[tuple(sorted((w[i],w[(i+1)%7])))]
    used={(tag(0,k),tag(1,k),1 if k%2==0 else -1) for k in range(2,7)}
    # Enclose P2,...,P6 in coordinates scaled by T.
    core=[((0,0),(0,0)),((T,T),(0,0))]
    Q0=Q1=T; R0=R1=0
    cnt=[0]*5
    for j in range(1,6):
        cnt[w[j-1]]+=1
        r0=max(sum(k*a for k,a in zip(cnt,L)),D-sum((v-k)*b for v,k,b in zip(W,cnt,H)))
        r1=min(sum(k*b for k,b in zip(cnt,H)),D-sum((v-k)*a for v,k,a in zip(W,cnt,L)))
        if r0>r1:return False
        ca,cb=trig(r1,0)[0],trig(r0,0)[1]
        sa,sb=trig(r0,1),trig(r1,1)
        a,b=min(sa[0],sb[0]),T if 2*r0<=D<=2*r1 else max(sa[1],sb[1])
        if j&1:Q0-=cb;Q1-=ca;R0+=a;R1+=b
        else:Q0+=ca;Q1+=cb;R0-=b;R1-=a
        sign=1 if j&1 else -1
        X=(Q0,Q1);Y=(max(0,R0),R1) if sign>0 else (R0,min(0,R1))
        if Y[0]>Y[1]:return False
        core.append((X,Y))
    cand=[]
    for i,(a,b) in enumerate(P):
      for j,(c,d) in enumerate(P):
        X=((T*T+a-d)//(2*T),-(-(T*T+b-c)//(2*T)))
        xl,xh=sq(X)
        u,v=a-xh,b-xl
        if v<0:continue
        yl=isqrt(max(0,u));yh=isqrt(v)
        if yh*yh<v:yh+=1
        for s,Y in [(1,(yl,yh)),(-1,(-yh,-yl))]:
            if (i,j,s) in used:continue
            V=(X,Y)
            colors=[1<<i,1<<j]+[allowed(d2(V,A)) for A in core[2:]]
            if all(colors) and colors.count(1<<7)<=1:cand.append((V,colors))
    n=len(cand)
    if n<10:return False
    # An extra point has a unique (label to each anchor, sign) slot; a
    # boundary y=0 may be assigned either duplicate slot, never both.
    if n>55:return True
    g=[0]*n
    edges=[[0]*n for _ in range(n)]
    for i,(A,_) in enumerate(cand):
        for j,(B,_) in enumerate(cand[:i]):
            mask=allowed(d2(A,B))
            if mask:g[i]|=1<<j;g[j]|=1<<i;edges[i][j]=edges[j][i]=mask
    diam=1<<7
    unary=[[sum(bool(z&(1<<c)) for z in cs) for c in range(7)] for _,cs in cand]
    D0=[cs.count(diam) for _,cs in cand]
    cnt=[0]*8
    for i in range(7):
        for j in range(i+1,7):cnt[tag(i,j)]+=1
    rays=[[sum(1<<j for j,x in enumerate(row) if x&(1<<c)) for c in range(7)] for row in edges]
    budget=2200
    def find(S,k,chosen,counts,dcount):
        nonlocal budget
        if S.bit_count()<k:return False
        if k==0:return dcount<=10 and min(counts)>=18
        if budget<=0:return True
        budget-=1
        todo=[i for i in range(n) if (S>>i)&1]
        dc=[D0[i]+sum(edges[i][j]==diam for j in chosen) for i in todo]
        if dcount+sum(sorted(dc)[:k])>10:return False
        for c in range(7):
            bit=1<<c
            vals=[2*(unary[i][c]+sum(bool(edges[i][j]&bit) for j in chosen))+
                  min(k-1,(rays[i][c]&S).bit_count()) for i in todo]
            if 2*counts[c]+sum(sorted(vals,reverse=True)[:k])<36:return False
        allleft=S;order=[];c=0
        while allleft:
            c+=1; opt=allleft
            while opt:
                b=opt&-opt;i=b.bit_length()-1
                order.append((i,c));allleft^=b;opt&=allleft&~g[i]
        for i,colors in reversed(order):
            if colors<k:return False
            nc=[counts[c]+unary[i][c]+sum(bool(edges[i][j]&(1<<c)) for j in chosen) for c in range(7)]
            nd=dcount+D0[i]+sum(edges[i][j]==diam for j in chosen)
            if nd<=10 and find(S&g[i],k-1,chosen+(i,),nc,nd):return True
            S^=1<<i
        return False
    return find((1<<n)-1,10,(),cnt[:7],cnt[7])

def row(w, sig, budget=1000, depth=28):
    global W
    W=[w.count(i) for i in range(5)]
    gap,letters=sig.split(':')
    E=sorted({tuple(sorted((w[i],w[(i+1)%7]))) for i in range(7)})
    lev=[0,1,2,3,4,6] # H=6, X=5. Unit no coordinate.
    if gap!='none':lev.insert(int(gap),5)
    Rel=[(a,b,int(t) if t.isdigit() else 5 if t=='X' else 6) for (a,b),t in zip(E,letters)]
    selfeq=[a for a,b,c in Rel if a==b==c]
    corner=("".join(map(str,w)),sig)
    if corner==("0123444","5:HXX432"):return 0,0,None,None
    tc=triangle_cone(w,Rel,W)
    oc=other_cones(w,Rel,W)+twelfth_cones(w,Rel,W)
    cp=cluster_patterns(w,Rel,W)
    todo=[([0]*7,[U]*7,0)]
    c=0; dep=0
    def process(L,H):
        L[4]=max(L[4],D//5)
        for k in selfeq:
            L[k]=max(L[k],D//5);H[k]=min(H[k],D//5)
        for rp in range(7):
            old=(tuple(L),tuple(H))
            for i,j in zip(lev,lev[1:]):L[j]=max(L[j],L[i])
            for i,j in reversed(list(zip(lev,lev[1:]))):H[i]=min(H[i],H[j])
            sl=sum(wt*l for wt,l in zip(W,L));sh=sum(wt*h for wt,h in zip(W,H))
            if sl>D or sh<D:return False
            for j,wt in enumerate(W):
                lj,hj=L[j],H[j]
                L[j]=max(lj,hj+(D-sh)//wt)
                H[j]=min(hj,lj-((sl-D)//wt))
            if any(l>h for l,h in zip(L,H)):return False
            for i,j,t in Rel:
                flo,fhi=three(H[i],H[j])[0],three(L[i],L[j])[1]
                slo,shi=sides(L[t])[0],sides(H[t])[1]
                if fhi<slo or shi<flo:return False
                # Revise the target from the two known extreme chord values.
                def cut(k,upper,q,F):
                    x=math.ceil(q)+8 if upper else math.floor(q)-8
                    if L[k]<x<H[k] and F(x):
                        if upper:H[k]=x
                        else:L[k]=x
                cut(t,True,ift(vF(L[i],L[j])),lambda x:sides(x)[0]>fhi)
                cut(t,False,ift(vF(H[i],H[j])),lambda x:sides(x)[1]<flo)
                for a,b in [(i,j),(j,i)][:1 if i==j else 2]:
                    slo,shi=sides(L[t])[0],sides(H[t])[1]
                    cut(a,True,iv(L[b],L[t],a==b),lambda x:three(x,x if a==b else L[b])[1]<slo)
                    cut(a,False,iv(H[b],H[t],a==b),lambda x:three(x,x if a==b else H[b])[0]>shi)
            if (tuple(L),tuple(H))==old:break
        # Two local homogeneous obstructions in radians. If p/pi<=1/2000,
        # pi<22/7 gives p<1/500 as well as p<1/40.
        if corner==("0231134","none:H4H432") and 2000*(U-L[3])<=D:return False
        if corner==("0312444","5:HXHX43") and 200*(U-L[4])<=D:return False
        if tc is not None:
            k,C=tc
            g=max(H[k-1],U-L[k])
            if 54*C*22*g<7*D:return False
        for m,eps,C in oc:
            g=max(max(abs(m*l-a*D),abs(m*h-a*D)) for l,h,a in zip(L,H,eps))
            if 54*C*22*g<7*D*m:return False
        for b,groups in cp:
            g=max(max(abs(l-q),abs(h-q)) for l,h,q in zip(L,H,b))
            if 11000*g<=D:return False
            E=0
            for l,h,q in zip(L,H,b):
                L0,R0=sides(l)[0],sides(h)[1]
                A0,B0=sides(q)
                E=max(E,B0-L0,R0-A0)
            dists=[0]; cost=0; pref=0;counts=[0]*5
            for j in range(6):
                if j:
                    i=w[j-1];counts[i]+=1;pref+=b[i]
                lo=max(sum(x*y for x,y in zip(counts,L)),D-sum((x-y)*z for x,y,z in zip(W,counts,H)))
                hi=min(sum(x*y for x,y in zip(counts,H)),D-sum((x-y)*z for x,y,z in zip(W,counts,L)))
                if lo>hi:return False
                cost+=max(abs(lo-pref),abs(hi-pref))
                dists.append(cost)
            C=max(min(dists[j] for j in g) for g in groups)
            if 100*(7*D*E+66*T*C)<=7*D*T:return False
        if not closure(w,L,H):return False
        if max(h-l for l,h in zip(L,H))<=D//20:
            if not extension_gate(w,Rel,W,L,H):return False
        return True
    while todo:
        L,H,d=todo.pop();c+=1;dep=max(dep,d)
        if not process(L,H):continue
        if d>=depth or c>=budget:return c,dep,L,H
        j=max(range(5),key=lambda j:H[j]-L[j]); m=(L[j]+H[j])//2
        if not L[j]<m<H[j]:return c,dep,L,H
        LH=H.copy();LH[j]=m;HL=L.copy();HL[j]=m
        todo.extend(((L.copy(),LH,d+1),(HL,H.copy(),d+1)))
    return c,dep,None,None




def main():
    source=json.dumps(RES,separators=(",",":")).encode()
    assert len(RES)==34 and hashlib.sha256(source).hexdigest()==INPUT_HASH
    F=0; good=[]
    for w,sig in RES:
        r,p,l,h=row([int(i) for i in w],sig,800,36)
        F+=r
        if l is not None:good.append([w,sig])
    assert len(good)==26 and len({x[0] for x in good})==15
    gaps=sorted(Counter(s.split(":")[0] for w,s in good).items())
    assert gaps==[("2",1),("3",11),("4",5),("5",9)]
    raw=json.dumps(good,separators=(",",":")).encode()
    print("input residual digest:",hashlib.sha256(source).hexdigest())
    print("profiles / eliminated / remaining:",len(RES),len(RES)-len(good),len(good))
    print("remaining words:",len({w for w,s in good}))
    print("exact additional work boxes:",F)
    print("remaining by optional gap:",gaps)
    print("remaining profile digest:",hashlib.sha256(raw).hexdigest())
    if "--profiles" in __import__("sys").argv:print(raw.decode())
main()
