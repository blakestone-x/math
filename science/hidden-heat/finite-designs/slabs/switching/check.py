"""Exact tests for the bars. Only the Python standard library is required."""
from fractions import Fraction as Q
if not __debug__:raise RuntimeError("Keep assertions enabled.")
half=Q(1,2)

def ordered(n):
    d=Q(1,1000*n*n)
    cs=[half+(i+half)*d for i in range(n)]
    delta=3*n*d*d/8
    bars=[]
    for sign in [-1,1]:
        radius=d/8 if sign<0 else d/4
        gap=(Q(1,8)-sign*delta)/2
        bars.append([x for c in cs for x in (c-radius,c+radius)]
                    +[Q(3,4),Q(7,8)-gap,Q(7,8)+gap])
    return d,cs,*bars

def matched(j):
    assert j>=3 and j%2
    n=1<<j
    d=Q(1,32*n*n)
    cs=[half+(i+half)*d for i in range(n)]
    signs=[(-1)**bin(i).count('1') for i in range(n)]
    def bar(s):
        a=[cs[0]-5*d/4,cs[0]-d]
        for c,sign in zip(cs,signs):
            r=d/4 if s*sign==1 else d/8
            a.extend([c-r,c+r])
        return a+[cs[-1]+d,cs[-1]+5*d/4,Q(3,4)]
    return d,cs,bar(-1),bar(1),signs

def layers(bar):
    points=[Q(0),*bar,Q(1)]
    assert points==sorted(set(points))
    return [(x,y,1+i%2) for i,(x,y) in enumerate(zip(points,points[1:]))]

def inventory(bar):
    return sorted((y-x,k) for x,y,k in layers(bar))

def moment(bar,j):
    return (sum((y**(j+1)-x**(j+1))/(k*(j+1)) for x,y,k in layers(bar)),
            sum(x**j for x in bar))

def resistance(bar,c):
    p,n=moment(bar,0)
    q,s=moment(bar,1)
    return (p*c-q)/(s-n*c)

def read(bar,r):
    # Integrate the physical slopes and jumps directly. Both traces matter.
    p,n=moment(bar,0)
    q,s=moment(bar,1)
    C=(q+r*s)/(p+r*n)
    temp=avg=peak=Q(0)
    for x,y,k in layers(bar):
        w=y-x
        h=min(w,max(Q(0),C-x))
        peak=max(peak,temp+((C-x)*h-h*h/2)/k)
        avg+=temp*w+((C-x)*w*w/2-w**3/6)/k
        temp+=((C-x)*w-w*w/2)/k
        if y<1:temp+=r*(C-y)
    v,t=moment(bar,2)
    assert temp==0 and avg==v+r*t-C**2*(p+r*n)
    return C,avg,peak

def test():
    for n in [1,2,4,8,16]:
        d,c,A,B=ordered(n)
        for i in range(3):assert moment(A,i)[1]==moment(B,i)[1]
        assert len(A)==len(B)==2*n+3
        for x,y,k in layers(A):
            if k==2:assert any(v<=x<y<=w and j==2 for v,w,j in layers(B))
        samples=[half]+[t for z in c for t in (z,z+d/2)]
        last=Q(0)
        for i,z in enumerate(samples):
            r=resistance(A,z)
            assert r>last and Q('.0229')<r<Q('.0246')
            ca,ua,pa=read(A,r)
            cb,ub,pb=read(B,r)
            assert ca==z and ua>ub and (pa-pb)*(-1)**i>0
            last=r
        print(n,'ordered cells,',2*n,'strict sign alternations witnessed')
    for j in [3,5,7]:
        d,cs,A,B,signs=matched(j)
        assert inventory(A)==inventory(B) and A[0]==B[0] and A[-1]==B[-1]
        assert all(moment(A,h)==moment(B,h) for h in range(j))
        prev=Q(0)
        for c,sign in zip(cs,signs):
            r=resistance(A,c)
            ca,ua,pa=read(A,r)
            cb,ub,pb=read(B,r)
            assert r>prev and ca==cb==c and ua==ub
            assert sign*(pb-pa)>d/120
            prev=r
        flips=sum(a!=b for a,b in zip(signs,signs[1:]))
        print(len(A)+1,'matched pieces, moments through',j-1,'and',flips,'alternations witnessed')
    print('All exact checks passed.')
if __name__=='__main__':test()
