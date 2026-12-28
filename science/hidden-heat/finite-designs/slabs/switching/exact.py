"""Exact slab checks. Python standard library only."""
from fractions import Fraction as F
from collections import Counter
if not __debug__:raise RuntimeError("Use Python with assertions enabled.")

def make(m,p,a,b,K,first):
    gaps=[1]*m
    if first:gaps[0]+=a;gaps[-1]+=b
    else:gaps[m-1-p]+=b;gaps[-1]+=a
    half=[]
    for g in gaps:half.extend([(g,K),(1,1)])
    return half[::-1]+[(1,1)]+half

def moments(seq):
    L=sum(z[0] for z in seq)
    x=F(0)
    d=[F(0)]*5
    c=[F(0)]*5
    mass=peak=F(0)
    for width,k in seq:
        y=x+F(width,L)
        for j in range(5):
            d[j]+=(y**(j+1)-x**(j+1))/((j+1)*k)
            if y<1:c[j]+=y**j
        pos=lambda z:max(F(0),F(1,2)-z)
        mass+=(pos(x)**2-pos(y)**2)/(2*k)
        peak+=pos(y)
        x=y
    assert x==1
    return d,c,mass,peak

def test(m,p,a,b,K):
    n=m-1
    assert n*a*(a+2*m)==p*b*(b+4*m-2*p-2)
    X,Y=(make(m,p,a,b,K,v) for v in [True,False])
    assert Counter(X)==Counter(Y)
    assert X[0]==Y[0]==X[-1]==Y[-1]==(1,1)
    dx,cx,ux,vx=moments(X)
    dy,cy,uy,vy=moments(Y)
    assert (dx[:4],cx[:4])==(dy[:4],cy[:4])
    assert cx[0]==4*m
    assert 2*cx[1]==cx[0] and 2*dx[1]==dx[0]
    L=F(4*m+1,2)+a+b
    for z,u,v in [(m*a+b,ux,vx),(a+(p+1)*b,uy,vy)]:
        s=m*(m+1)+z
        assert u==(L*L/2+(K-1)*(F(1,8)+s))/(4*K*L*L)
        assert v==(2*s-2*m-a-b)/(2*L)
    dX=[2*i+a+(b if i==m else 0) for i in range(1,m+1)]
    dY=[2*i+(b if i>=m-p else 0)+(a if i==m else 0) for i in range(1,m+1)]
    delta=sum(y**4-x**4 for x,y in zip(dX,dY))
    assert delta>0
    assert dy[4]-dx[4]==2*(1-F(1,K))*delta/(2*L)**5
    assert cy[4]-cx[4]==4*delta/(2*L)**4
    if (m,p,a,b,K)==(6,1,30,70,200):
        def q(d):
            return d[4]-2*d[3]+F(3,2)*d[2]-d[1]/2+d[0]/16
        assert q(dy)/q(dx)==F(1722846569023,1466088809023)>F(47,40)
        assert q(cy)/q(cx)==F(189209383,137599783)>F(47,40)
        print('Quadratic mean separation above 17.5% passed.')
    assert ux>uy and vx>vy
    return ux,uy,vx,vy

if __name__=="__main__":
    for m,a,b in [(3,14,20),(6,30,70),(12,88,308)]:
        for K in [2,200]:
            u,w,v,z=test(m,1,a,b,K)
            def ratio(r):return (u+r*v)/(w+r*z)
            print(4*m+1,K,'R=0',ratio(0),'R=1/10',ratio(F(1,10)),'limiting ratio',v/z)
            if m==12:
                assert v>2*z and u<2*w
                t=(2*w-u)/(v-2*z)
                assert ratio(t)==2
                print('Threshold for doubling',t)
                if K==200:assert ratio(0)>F(3,2) and ratio(F(1,10))>2
    for m in range(5,43):
        n=m-1
        for p in range(1,n//4+1):
            i=1
            while p*i*i<=10000*n:i+=1
            t=F(i,100)
            a=(2*m*n-p*(4*m-2*p-2)*t)/(p*t*t-n)
            assert a>0
            test(m,p,a,t*a,2)
    print("Family checks passed.")
