from certify import F,P,integrate,diff,high,low,gap,convert
from solve import generate
from math import comb

def coeff(values):
    # Lagrange interpolation through five samples at i/4 with output in Bernstein form.
    out=[F(0)]*5
    for i,y in enumerate(values):
        # homogeneous Lagrange product using factors 4t-j = (4-j)t-j(1-t)
        B=[y]
        for j in range(5):
            if i==j:continue
            B=[F((4-j)*a-j*b,i-j) for a,b in zip([0]+B,B+[0])]
        for k,c in enumerate(B):out[k]+=c/comb(4,k)
    return out

def positive(B,n=0):
    if min(B[1:])>0 and B[0]>=0:return
    assert n<12 and B[0]>=0 and B[-1]>0, (list(map(float,B)),n)
    L,R=[],[]
    while B:
        L.append(B[0]);R.append(B[-1])
        B=[(a+b)/2 for a,b in zip(B,B[1:])]
    positive(L,n+1)
    positive(R[::-1],n+1)

def certify_segment(a,h,d0,d1,bound,c):
    r0,p0,e0=d0
    r1,p1,e1=d1
    assert 0<=r0<r1
    ed=integrate(diff(p1,p0),a,h,0)
    left=lambda p:low(p)-bound if a else bound-F(1,512)-high(p)
    v0,v1=left(p0),left(p1)
    assert min(v0,v1)>0
    for r,v,e in [(r0,v0,e0),(r1,v1,e1)]:
        assert 0<=c*c*gap(e,r)<v**2,(float(r),float(v),float(c*c*gap(e,r)))
    def func(t):
        r=(1-t)*r0+t*r1
        v=(1-t)*v0+t*v1
        bulk,jump,flux,_=[(1-t)*b+t*d-t*(1-t)*f for b,d,f in zip(e0,e1,ed)]
        return r*v*v-c*c*(r*bulk+jump+r*r*flux)
    positive(coeff([func(F(i,4)) for i in range(5)]))

    # A second quartic bounds the trial error uniformly throughout the interval.
    def norm_slack(t):
        r=(1-t)*r0+t*r1
        bulk,jump,flux,_=[(1-t)*b+t*d-t*(1-t)*f for b,d,f in zip(e0,e1,ed)]
        return r*F('.018')**2-r*bulk-jump-r*r*flux
    assert gap(e0,r0)<F('.018')**2 and gap(e1,r1)<F('.018')**2
    positive(coeff([norm_slack(F(i,4)) for i in range(5)]))

def bounds(h):
    if h:return F('5.358'),F('5.973'),F('4.4')
    return F('3.335'),F('3.891'),F('3.15')

def check_constant(r,h,c):
    # sqrt(9+122R) or sqrt(2+3R/4)+sqrt(8+122R)
    if h:
        a,b=2+3*r/4,8+122*r
        assert c*c>a+b and (c*c-a-b)**2>4*a*b
    else:assert c*c>9+122*r

def perturbation(h):
    before,after,c=bounds(h)
    assert after/before>(F('1.1147') if h else F(7,6))
    check_constant(F('.00707'),h,c)
    for e,ratio in [(F('.005'),F('1.058' if h else '1.10')),
                    (F('.01'),F('1.005' if h else '1.039'))]:
        assert F('.994')**2<1-e
        drift=c*(e*F('.018')/2+e*F('6.56')/F('.994'))
        assert (after-drift)/(before+drift)>ratio

def build(n,b,a,h,s):
    return convert(*generate(n,P,a,h,float(s),b))

def mean_check(e,r,h,a):
    z=e[-1]+r*e[2]
    if a:
        d,k=(('4649.38',3237) if h else ('2028.27',2747)) if r else (
             ('2112.30',5592) if h else ('1162.42',4390))
        assert z<F(d) and e[2]<k
        print("R",r,"D1 <",d,"C1 <",k,flush=True)
    else:
        d=('5550.85' if h else '2705.29') if r else ('2153.65' if h else '1294.09')
        assert z-gap(e,r)>F(d)
        print("R",r,"P0 >",d,flush=True)

cases={
  0:[('.158','5.45',1,'5.138','5.143'),('.169','5.45',-1,'5.261','5.257'),
     ('.25','6.3',-1,'6.290','5.946')],
 10:[('.452','9.66',1,'10.563','10.567'),('.475','9.66',-1,'10.825','10.819'),
     ('.6','10.6',-1,'12.371','12.062')]}

def verify(a,h,loader=build):
    print("Exchange" if h else "Fixed","after" if a else "before",flush=True)
    perturbation(h)
    before,after,c=bounds(h)
    level=after if a else before
    last=None
    for s in ['0','.000875','.0035','.007']:
        r=F(s)
        p=loader(3,4,a,h,s)
        e=integrate(p,a,h)
        assert e[1]<=r*F('6.56')**2
        if not r:mean_check(e,r,h,a)
        point=(r,p,e)
        if last:certify_segment(a,h,last,point,level,c)
        last=point
    print("Full interval",">" if a else "<",level,"including error checks for perturbations",flush=True)
    for j,(s,C,sign,left,right) in enumerate(cases[h]):
        r,c=F(s),F(C)
        check_constant(r,h,c)
        p=loader(3,4,a,h,s) if j==2 else loader(5,5,a,h,s)
        e=integrate(p,a,h)
        if j==2:mean_check(e,r,h,a)
        level=F(right if a else left)
        lower=(sign>0)==bool(a)
        margin=low(p,right=not a)-level if lower else level-high(p)-F(1,512)
        assert margin>0 and 0<=c*c*gap(e,r)<margin**2
        print("R",s,">" if lower else "<",str(right if a else left),flush=True)

if __name__=='__main__':
    import sys
    if len(sys.argv)==1:
        for h in (0,10):
            for a in (0,1):verify(a,h)
    else:
        a,h=map(int,sys.argv[1:])
        assert a in (0,1) and h in (0,10)
        verify(a,h)
