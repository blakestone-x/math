"""Exhaustive closed rectangles in (|mu_5|,|mu_6|)."""
from six import *
from pad import test

def box(l,r):
    return Box(l*S//10**6,r*S//10**6)
def run():
    # Recheck the transition from the final weighted step of the previous proof.
    import io
    from contextlib import redirect_stdout
    with redirect_stdout(io.StringIO()):
        x,T,W,l,h,P=tighten()
    for lo,hi in zip(x[1:6],[dec(j) for j in X0[1:]]+[dec(2625)]):
        assert lo.b<=hi.a
    for lo,hi in zip((T,W,l,h,P),map(nano,Y0)):
        assert lo.b<=hi.a
    print("Input from the weighted step verified")
    hist=Counter()
    worst=[0]*9
    def cover(a,b,c,d,depth=0):
        v=attempt(box(a,b),box(c,d),15)
        if isinstance(v,str):
            hist[v]+=1
            return
        x,T,W,l,h,P=v
        vals=[units(t*1000)for t in [*x[1:5],T,W,l,h,P]]
        limits=[24500,102000,148000,197000,341,107600,12500000,24700000,740]
        if b<=66000 and c>=860000 and all(j<=k for j,k in zip(vals,limits)):
            hist['retained']+=1
            for i,j in enumerate(vals):worst[i]=max(worst[i],j)
            return
        if (b-a<100 and d-c<300) or depth>=30:
            print('unresolved',a,b,c,d,vals,hist,flush=True)
            raise AssertionError('rectangle')
        if 3*(b-a)>d-c:
            m=(a+b)//2
            cover(a,m,c,d,depth+1)
            cover(m,b,c,d,depth+1)
        else:
            m=(c+d)//2
            cover(a,b,c,m,depth+1)
            cover(a,b,m,d,depth+1)
    below(dec(2625)*99,26,100)
    cover(0,66000,0,860000)
    print('first',hist,flush=True)
    cover(66000,260000,0,1000000)
    print('second',hist,flush=True)
    cover(0,66000,860000,1000000)
    print('all',sum(hist.values()),hist)
    print('retained components in 10^-9',*worst)
    test(nano(150))
    derivative()
    print('PASS')
def derivative():
    h=nano(24700000)
    W=nano(107600)
    v=4*W/(1-h)**6
    below(v,501,10**6)
    y=I(1)/((1+nano(12500000))**2*(1+W*(3-2*h)/(1-h)**2))
    above(y,974,1000)
    gap=nano(750)
    c=(1-Bessel(0,2*k)+Bessel(2,2*k))/4
    g=(1/y.sqrt()+k)/2
    slope=2*J(1)/k-(c*v).sqrt()-g*v/2-gap
    above(slope,201,1000)
    below(nano(150)-slope*gap,0)
    bound=k+nano(150)*1000/201
    below(bound,3831713,10**6)
    below(bound-k,75,10**8)
    print('Angular projection norm squared',c)
    print('Radial variance upper bound',v)
    print('Negative slope lower bound',slope)
    print('First zero upper bound',bound)
if __name__=='__main__':run()
