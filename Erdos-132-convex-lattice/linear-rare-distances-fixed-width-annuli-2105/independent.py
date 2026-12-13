"""Independent arithmetic and combinatorial checks for 2105. Not a proof by sampling."""
from fractions import Fraction as Q
from itertools import product
scales=0
for K in list(range(2,41))+[51,72,105]:
    B=1000*K*K
    b=Q(1,B**K)
    x=b/10**6
    ratio=b/(10**7*K**6)
    y=x*ratio**(K-1)
    A=1000*K/(b*y)
    W=Q(K,2)
    r=Q(100*K,b*b)
    assert (A-1)/(8*K)-W>A/(10*K)>=r
    assert W/r<Q(1,100)
    assert W*b/100<1 and W/r/b<Q(1,100)
    assert ((y*A)/K-1)*Q(86,100)>100/b*(1+W/r)
    assert (Q(1,82)*b-801*x)/K>y
    # This proof samples K, but every quantity j-dependent below is
    # checked at every j=1,...,K for these K.
    for j in range(1,K+1):
        scales+=1
        u=b*B**(j-1)
        z=B*u/16
        alpha=K*u
        assert W*b/10000+u/2<alpha
        assert alpha**2<Q(1,4)
        span=W*(1+W/r)+u*z
        tang=2*z+2*alpha*span
        assert span**2+tang**2<K*K and span**2<K*K*(1-tang**2)
        assert tang*tang<Q(1,2)
        assert (Q(22,7)/2)*u<2*u
        assert 100*b*Q(88,7)/10**6<u
        if j==K:continue
        v=B*u
        assert 20000/b>1/v and v*r/2>K
        proj=tang+2*K*u+K*K*v
        assert 2*(proj+K*K*v/2)<B*z
        p=j*(j+1)//2
        f=(1000+2*K*K)*ratio
        # E/(lambda_j n)<=f, p^2/E<=p^2/K^2.
        budget=41/v*(1+p+Q(p*p,K*K))*K*K*f
        assert budget<Q(3,1000)
        assert v/4-2*p*b>4*u*(2*p+1)
        assert K*f+5*budget<j
print(scales,"separate radial and induction scales")
# A tied angular vertex class may both begin and end any number of
# crossing arcs. Use arbitrary subgraphs of one seven-site configuration.
pts=[0,0,2,4,4,7,9]
directions=10
edges=[(p,q) for p in pts for q in pts if 0<(q-p)%directions<5]
m=len(edges)
total=0
for bits in range(1<<m):
    f=[0]*directions
    surplus=[0]*directions
    for k,(p,q) in enumerate(edges):
        if bits>>k&1:
            surplus[p]+=1;surplus[q]-=1
            while p!=q:
                f[p]+=1
                p=(p+1)%directions
    assert [f[i]-f[i-1] for i in range(directions)]==surplus
    assert 2*(max(f)-min(f))<=sum(abs(x) for x in surplus)
    total+=1
print(total,"angular subgraphs, all cuts including ties and branch crossings")
