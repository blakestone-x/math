"""Independent cold tests of the regular even lens statement, Python 3.10+.
The geometric cases use exact quadratic towers. The cyclic component
counts via opposite-pair transfer states, not binary-word enumeration."""
from fractions import Fraction as F
from itertools import product, combinations
from math import isqrt
from collections import Counter
from functools import lru_cache

def vacancy(max_r):
    # Word = first coordinates of r consecutive pairs, then their second
    # coordinates. Record all interior 11 and unlike adjacent transitions.
    states=Counter()
    vocab=list(product(range(2),repeat=2))
    def adj(x,y):return (x*y,x!=y)
    def delta(e):return (int(e==(1,1)),int(sum(e)==1),int(e==(0,0)))
    for e in vocab:states[e,e,*delta(e),0,0]=1
    total=valid=ledgers=0
    for r in range(2,max_r+1):
        new=Counter()
        for (a,b,q,u,v,h,w),mass in states.items():
            for p in vocab:
                g,y,z=delta(p)
                r1,f1=adj(b[0],p[0]);r2,f2=adj(b[1],p[1])
                new[a,p,q+g,u+y,v+z,h+r1+r2,w+f1+f2]+=mass
        states=new
        assert sum(states.values())==4**r
        total+=4**r
        for (a,b,q,u,v,h,w),mass in states.items():
            # Wrap first half to second, and second to first.
            r1,f1=adj(b[0],a[1]);r2,f2=adj(b[1],a[0])
            chosen=h+r1+r2
            mixed=w+f1+f2
            k=2*r;j=2*q+u;G=k-j
            assert G==u+2*v
            assert 2*chosen+mixed==2*j and mixed<=2*G
            if q<=G:continue
            valid+=mass
            t=q-G-1
            ledgers+=(t+1)*mass
            # Max t is worst since cost grows with slope 2 and n with slope 1.
            assert chosen + 2*G + mixed + 2*t < k+j+t
            assert k + 2*u + 2*(2*v) + 2*t < k+j+t
    print("through k, cyclic words, heavy words, heavy ledgers:",2*max_r,total,valid,ledgers)

def geometry(k):
    # u^2=U, v^2=(2+u)/4 for k=8, w^2=3+c^2.  c=v at k=8,
    # c=u/2 at k=4,6; v is then unused. Bit masks for monomials.
    h=F(1,2);U={4:2,6:3,8:2}[k]
    def e(m,coeff=1):return tuple(F(coeff) if i==m else F(0) for i in range(8))
    zero=e(0,0);one=e(0)
    def add(p,q):return tuple(a+b for a,b in zip(p,q))
    def sub(p,q):return tuple(a-b for a,b in zip(p,q))
    def scale(n,x):return tuple(n*z for z in x)
    def mul(x,y):
        res=[F(0)]*8
        for i,u in enumerate(x):
            if not u:continue
            for j,v in enumerate(y):
                if not v:continue
                for m,w in basis(i,j):res[m]+=u*v*w
        return tuple(res)
    r2={1:{0:F(U)},2:{0:h,1:h/2},4:{0:F(3)+F(U,4)} if k!=8 else {0:F(7,2),1:F(1,4)}}
    @lru_cache(None)
    def basis(i,j):
        if not i&j:return [(i|j,F(1))]
        bit=1<<((i&j).bit_length()-1)
        out=[]
        for p,q in basis(i^bit,j^bit):
            for r,s in r2[bit].items():
                out.extend((m,w*q*s) for m,w in basis(p,r))
        return out
    c=e(2) if k==8 else e(1,h)
    b=mul(c,sub(e(1),one)) if k==8 else (c if k==4 else e(0,h))
    R=scale(h,sub(e(4),c))
    assert add(mul(R,R),mul(R,c))==e(0,F(3,4))
    assert add(mul(c,c),mul(b,b))==one
    def cmul(z,w):
        a,b=z;c,d=w
        return sub(mul(a,c),mul(b,d)),add(mul(a,d),mul(b,c))
    rot=cmul((c,b),(c,b))
    def orbit(z):
        z0=z
        for _ in range(k):
            yield z
            z=cmul(z,rot)
        assert z0==z
    def dist2(p,q):
        x,y=sub(p[0],q[0]),sub(p[1],q[1])
        return add(mul(x,x),mul(y,y))
    A=list(orbit((R,zero)))
    J=list(orbit((scale(h,c),scale(h,b))))
    B=list(orbit((sub(R,one),zero)))
    near={4:23,6:32,8:42}[k]
    for sign in [1,-1]:
        for t in (near,near+1,16):
            p=sub(R,e(0,F(t*t-1,t*t+1))),e(0,F(2*t*sign,t*t+1))
            B.extend(orbit(p))
    I=[(zero,zero),(e(0,F(1,8)),zero),(zero,e(0,F(-1,8)))]
    P=A+J+B+I
    assert len(P)==len(set(P))
    edges=[(i,j,dist2(P[i],P[j])) for i,j in combinations(range(len(P)),2)]
    # Every distance lies in a strict rational interval. No assumption
    # of linear independence is needed; all unequal tuples are separated.
    scale0=10**20
    def radical_inter(lo,hi):
        def floor_root(r):
            return F(isqrt((scale0**2*r.numerator)//r.denominator),scale0)
        return floor_root(lo),floor_root(hi)+F(1,scale0)
    ub=radical_inter(F(U),F(U))
    vb=radical_inter(h+ub[0]/4,h+ub[1]/4)
    wb=radical_inter(*[F(7,2)+z/4 if k==8 else F(3)+F(U,4) for z in ub])
    bounds=[(F(1),F(1))]
    for p,q in [ub,vb,wb]:bounds+= [(p*a,q*b) for a,b in bounds]
    def interval(z):
        return tuple(sum(x*b[t^(x<0)] for x,b in zip(z,bounds)) for t in range(2))
    vals=sorted({z for _,_,z in edges},key=interval)
    assert all(interval(x)[1]<interval(y)[0] for x,y in zip(vals,vals[1:]))
    rank={x:i for i,x in enumerate(vals)}
    assert vals[-1]==scale(4,mul(R,R)) and vals[-2]==one
    xx=rank[dist2(A[0],A[k//2-1])]
    S=len(B)
    for i,p in enumerate(P[k:]):
        assert sum(dist2(p,u)==one for u in A)==(2 if i<k else 1 if i<k+S else 0)
    # Actual third rank for every selected set; direct distances,
    # including all single-single, interior and opposite pairs.
    codes={(i,j):rank[z] for i,j,z in edges}
    ncase=Counter();slack=10**8
    Bs=range(2*k,2*k+S)
    singles=[()]+[(i,) for i in Bs]+list(combinations(Bs,2))+[tuple(Bs)]
    for jm in range(1<<k):
        selected=[k+i for i in range(k) if jm>>i&1]
        j=len(selected)
        opp=sum((jm>>i&1)*(jm>>(i+k//2)&1) for i in range(k//2))
        for im in range(8):
            t=im.bit_count()
            if j+opp<=k+t:continue
            pre=list(range(k))+selected+[2*k+S+i for i in range(3) if im>>i&1]
            base=Counter(codes[e] for e in combinations(pre,2))
            for bs in singles:
                m=base.copy()
                for z in bs:
                    for w in pre:m[codes[min(z,w),max(z,w)]]+=1
                for pair in combinations(bs,2):m[codes[pair]]+=1
                n=len(pre)+len(bs)
                d2,d1,d0=sorted(m)[-3:]
                assert d0==len(vals)-1 and m[d0]==k//2
                assert d1==len(vals)-2 and m[d1]==2*j+opp+len(bs)>n
                assert d2>=xx and m[d2]<n
                slack=min(slack,n-m[d2])
                ncase[d2==xx, j<k, bool(bs)] +=1
    print("k, distinct lengths, actual rank profiles, minimum slack:",k,len(vals),sum(ncase.values()),slack)
    print("d=x, vacancy, singles:",sorted(ncase.items()))

if __name__=='__main__':
    assert __debug__
    for k in (4,6,8):geometry(k)
    vacancy(17)
