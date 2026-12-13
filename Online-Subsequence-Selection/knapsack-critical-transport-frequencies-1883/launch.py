"""Independent finite bridge necessity test; not a proof.
Exact periodic profiles with a negative excursion, a possibly stopped
zero-slope launch or a speed-two crossing, then a positive excursion.
Tests weighted half trimming and pointwise kernel domination algebra.
"""
from fractions import Fraction as F
from random import Random
rng=Random(1883)
def fixture(a,b,slow):
    z=0 if slow else a
    # v in [-a,a], f=v²-a², dt=a dv. On the positive side
    # v in [z,b] and back, f=v²-z², dt=a |dv|.
    x=-a*a; w=b*b-z*z
    down=4*a**4/3
    up=2*a*(b-z)**2*(b+2*z)/3
    m=max(down,up)
    # Stop at trough or at peak, balancing signed areas separately.
    tx=(m-down)/(-x)
    tw=(m-up)/w
    assert tx>=0 and tw>=0 and down-x*tx==up+w*tw==m
    assert 2*z/a<=2 and -2<=-2*z/a
    return a,b,x,-z*z,w,m
def trim(ordered,dat,m):
    rem=m
    q=[0]*len(dat)
    for i in ordered:
        q[i]=min(rem,2*dat[i][-1]);rem-=q[i]
    assert rem==0 and sum(q)==m
    return q
cases=nz=changed=zero=0
for trial in range(500):
    n=rng.randint(2,13)
    d=[]
    for i in range(n):
        a=F(rng.randrange(1,7),3)
        slow=rng.randrange(2)
        b=F(rng.randint(1,9),3)+(0 if slow else a)
        d.append(fixture(a,b,slow))
    m=sum(t[-1] for t in d)
    M=max([F(1)]+[v for a,b,x,z,w,q in d for v in (-x,w,q,2*b/a,2/a**2)])
    al=trim(sorted(range(n),key=lambda i:d[i][2]),d,m)
    be=trim(sorted(range(n),key=lambda j:-d[j][4]),d,m)
    lo=[0]*n; hi=[0]*n
    for i,t in enumerate(d):
        for j,r in enumerate(d):
            if not al[i]*be[j]: continue
            c=al[i]*be[j]/m
            k=i if t[2]<=r[3] else j
            assert d[k][2]==min(t[2],r[3]) and d[k][2]<=r[3]<=0<r[4]
            lo[k]+=c; hi[j]+=c
            nz+=1;changed+=k!=i;zero+=r[3]==0
    assert sum(lo)==sum(hi)==m
    for i,(a,b,x,z,w,q) in enumerate(d):
        assert lo[i]<=al[i]+be[i]<=4*M and hi[i]<=2*M
        # Same signed-abscissa costs: below C, a/sqrt(v-x);
        # above C, a/sqrt(v-z) dominates a/sqrt(v-min(x',z)).
        assert lo[i]**2<=36*M*M*(2*M)*a*a
        assert hi[i]**2<=36*M*M*(2*M)*a*a
        for h,sgn,weights in ((2,1,lo),(4,-1,hi)):
            target=sum(r[-1] for r in d if sgn*r[h]<=sgn*d[i][h])
            assert sum(c for c,r in zip(weights,d) if sgn*r[h]<=sgn*d[i][h])>=min(2*target,m)
    cases+=1
print("cycles, positive bridge pairs, lowered launch, zero-speed launch:", cases,nz,changed,zero)
