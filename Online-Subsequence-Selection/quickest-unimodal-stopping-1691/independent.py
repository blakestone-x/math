"""Raw direction + exact stochastic-reward recursions on finite lattices.
Checks identities, not continuous asymptotic constants. No author imports."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import chain
I=F(1);Z=F(0)
def test(g):
    G=g+1
    @lru_cache(None)
    def relax(j,d):
        if j==0:return Z
        if d<=j:return None
        opts=[relax(j-1,k) for k in range(d-1,j-1,-1)]
        assert all(v is not None for v in opts)
        v=min((g+sum(opts[:t]))/t for t in range(1,len(opts)+1))
        assert sum(max(0,v-x) for x in opts)==g
        return v
    def branch(j,r,x,s,y):
        if x==y:return None
        sign=1 if y>x else -1
        turns=r-(s!=sign)
        return (j-1,turns,y,sign) if turns>=0 else None
    def budget(j,r,x,s):
        return relax(j,(r+1)*G-(x if s==1 else G-x))
    @lru_cache(None)
    def mean(j,r,x,s):
        if j==0:return Z
        kids=[branch(j,r,x,s,y) for y in range(1,g+1)]
        vals=[mean(*k) for k in kids if k and mean(*k)!=None]
        if not vals:return None
        # Never impose an interval or preferred direction.
        v=min((g+sum(vals[q] for q in range(len(vals)) if (i>>q)&1))/i.bit_count()
              for i in range(1,2**len(vals)))
        assert v>=budget(j,r,x,s)
        return v
    def future(j,r,x,s):
        A=budget(j,r,x,s)
        V=mean(j,r,x,s)
        for y in range(1,g+1):
            k=branch(j,r,x,s,y)
            actual=mean(*k) if k else None
            hyp=budget(*k) if k else None
            h=max(0,A-hyp) if hyp!=None else Z
            yield y,k,actual,h
    @lru_cache(None)
    def moments(j,r,x,s,mode):
        # E(T,B,M), E(T²,B²,M²,TM,TB,MB), expected bracket.
        if j==0:return (Z,)*10
        V=mean(j,r,x,s)
        A=budget(j,r,x,s)
        q=list(future(j,r,x,s))
        m=sum(row[3] for row in q)/g
        v=sum((row[3]-m)**2 for row in q)/g
        assert 0<=m<=1
        rows=[]
        for y,k,actual,h in q:
            if actual is None:p=Z
            elif mode==0:p=I if actual<V else Z
            elif mode==1:p=I if actual<V else (F(2,3) if actual==V else Z)
            else:p=[F(1,7),F(2,5),F(7,8),F(1,2)][(x+2*y+j)%4]
            if p>0:
                drop=A-budget(*k)
                b=1-m+h-drop
                assert b>=0
                rows.append((p/g,b,h-m,moments(*k,mode)))
            if p<1:
                rows.append(((1-p)/g,1-m+h,h-m,None))
        w=sum(a for a,b,z,k in rows if k is not None)
        T=(1+sum(a*k[0] for a,b,z,k in rows if k))/w
        B=sum(a*(b+(k[1] if k else Z)) for a,b,z,k in rows)/w
        M=sum(a*(z+(k[2] if k else Z)) for a,b,z,k in rows)/w
        H=(v+sum(a*k[-1] for a,b,z,k in rows if k))/w
        assert M==0 and T-B==A and B>=0
        if mode<2:assert T==V
        sums=[Z]*6
        for a,b,z,k in rows:
            t0,b0,m0=(k[:3] if k else (T,B,M))
            terms=[1+2*t0,b*b+2*b*b0,z*z+2*z*m0,
                   z+m0+z*t0,b+b0+b*t0,b*z+b*m0+z*b0]
            for t in range(6):
                sums[t]+=a*(terms[t]+(k[t+3] if k else Z))
        T2,B2,M2,TM,TB,MB=[q/w for q in sums]
        assert M2==H and T2-2*TB+B2-A*A==H
        assert TM-MB==-H and T2+M2+B2+2*TM-2*TB-2*MB==A*A
        return (T,B,M,T2,B2,M2,TM,TB,MB,H)
    states=ties=0
    D=Z
    active=[]
    for j in range(1,6):
        for r in range(3):
            for s in (-1,1):
                for x in range(G+1):
                    k=(j,r,x,s)
                    V=mean(*k)
                    if V is None:continue
                    D=max(D,V-budget(*k))
                    active.append(k)
                    ties+=sum(1 for _,_,a,_ in future(*k) if a==V)
    for k in active:
        for mode in range(3):
            vec=moments(*k,mode)
            if mode<2:assert vec[4]<=(1+3*D)*vec[1]
            states+=1
    return states,ties
assert __debug__
print('raw-policy states and tied offers:',tuple(map(sum,zip(*(test(g) for g in range(2,9))))))
