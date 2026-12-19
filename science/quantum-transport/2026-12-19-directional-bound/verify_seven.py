"""Exact arithmetic certificate for the directional 7/2 upper bound.

The chord checks adapt chord_check.py of the 18/5 bound.

All comparisons and subdivisions are rational. Floating-point display
is only for orientation. Requires standard-library Python 3.9+.
"""
from fractions import Fraction as Q
from functools import lru_cache

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

S = 10**24
N = 2**28
TARGET = Q(7,2)


def up(n,d):
    return (n+d-1)//d


@lru_cache(None)
def exp_small(v):
    """Enclose exp(v) for 0 <= v <= 7 by the positive series."""
    v=Q(v)
    assert 0 <= v <= 7
    term=total=Q(1)
    for k in range(1,61):
        term *= v/k
        total += term
    return total,total+2*term*v/61


def power(v):
    l,u=exp_small(v)
    return v**3*l/(1+u)**2, v**3*u/(1+l)**2


def tanh_half(v):
    l=exp_small(v)[0]
    return (l-1)/(l+1)


@lru_cache(250000)
def negexp(u):
    """Enclose S*exp(-u/S^2) using (1-x/N)^N and (1+x/N)^(-N)."""
    assert 0 <= u <= 448*S*S
    lo=S-up(u,N*S)
    hi=up(N*S**3,N*S*S+u)
    for _ in range(28):
        lo=(lo*lo)//S
        hi=up(hi*hi,S)
    return lo,hi


def good_box(a,d,p,q,x,y,l,h,max_e):
    """Prove a strict bound on one (p to q, x to y, l to h) box.

    Except u in negexp(), fixed-point arguments use scale S.
    """
    # Use the smaller parameter whenever a box intersects the outer ranges.
    # The forward argument is 1/p. The reverse argument is 1-x/p.
    a1 = d if 535*q>=1000*S or 845*p<=1000*S else a
    a2 = d if 1000*y>=465*p or 1000*x<=155*q else a
    alpha=max(a1,(S*S-(S-a1)*q)//a1)
    a=a2
    beta=min(up(S*y,a),up((S-a)*q+a*y,S))
    gamma=max(p-up(S*y,a),a*(p-y)//S)
    A=negexp(x*l)[1]     # upper on exp(-x*l)
    B=negexp(S*h)[0]     # lower on exp(-l)
    C=negexp(p*l)[1]     # upper on exp(-p*l)
    assert 0<=B<=A<=S and 0<=C<=S and gamma>=0
    F=alpha*(S-B)
    G=beta*(A-B)
    H=gamma*max(0,B-C)
    # F(1+EA)(1+EC) - G(1+E)(1+EC) + H(1+E)(1+EA),
    # after adjustment for the common integer scale of A,B,C.
    c0=(F-G+H)*S*S
    c1=(F*(A+C)-G*(S+C)+H*(S+A))*S
    c2=F*A*C-G*S*C+H*S*A
    if c0<=0 or c0*S*S+c1*S*max_e+c2*max_e*max_e<=0:
        return False
    if c1<0 and c1*S+2*c2*max_e>0:
        return 4*c0*c2>c1*c1
    return True


def check_chord(a,d,v):
    hi=exp_small(v)[1]
    max_e=up(hi.numerator*S,hi.denominator)
    assert Q(1,2)<a<1 and (S*a).denominator==1
    assert Q(1,2)<d<=a and (S*d).denominator==1
    a,d=int(a*S),int(d*S)
    stack=[(S,7*S,S//4,S,S//10000,64*S)]
    leaves=0
    while stack:
        p,q,x,y,l,h=stack.pop()
        if good_box(a,d,p,q,x,y,l,h,max_e):
            leaves+=1
            continue
        lengths=[(q-p)*(l+h),(y-x)*(l+h),2*(h-l)*S]
        i=lengths.index(max(lengths))
        box=(p,q,x,y,l,h)
        j=2*i
        mid=(box[j]+box[j+1])//2
        assert box[j]<mid<box[j+1], (v,a,box)
        stack.append(box[:j]+(box[j],mid)+box[j+2:])
        stack.append(box[:j]+(mid,box[j+1])+box[j+2:])
    return leaves


def cases():
    grid = [0]+list(range(340,421,5))+[430,440,460,480,500,600,700]
    for i,j in zip(grid,grid[1:]):
        lo,hi=Q(i,100),Q(j,100)
        a=Q(2,5)+hi/25
        d=max(Q(5001,10000),a-Q(1,25)) if j<=415 else a
        yield lo,hi,a,d


L=Q(534,1000)
H=Q(846,1000)

def W(a,t):
    if t<a/(1+a):
        return a*max(0,1-t+t/a)**2/4
    if t>1/(1+a):
        return max(0,1-t+a*t)**2/(4*a)
    return t*(1-t)


def saving(a,d,n=1000):
    """Lower integral of the improvement by rational interval bounds."""
    if a==d:return Q(0)
    b=1/a
    R=1/(1-a)
    N=a*R
    e=(1-a)*(b-1)
    assert 1/(1+a)<Q(66,100)<2<R
    assert -N<Q(-7,10)<Q(34,100)<a/(1+a)
    total=Q(0)
    for left,lo,hi in ((True,-7*n//10,34*n//100),(False,66*n//100,2*n)):
        for i in range(lo,hi):
            x=Q(i,n)
            y=Q(i+1,n)
            t,u=(y,x) if left else (x,y)  # t closest to 1/2
            hot=W(a,u)
            simple=W(d,t)
            D=t*(1-t)/2
            z=1+e*(1-y)
            c0=1+e*u*(1-u)
            c1=1+2*e*D
            assert 0<z and 0<=c0<=c1
            if left:
                M=1+(b-1)*y
                j=max(0,H*x+(1-H)*R-M/(2*b))
                v=max(0,(1-H)*(R-y)-(1-x)/(2*b))
                first=M**2/(4*b)-b*j**2
                other=D+(1-x)**2/(4*b)-b*v**2
            else:
                M=1+(a-1)*x
                m=1+(a-1)*y
                dm=max(0,(1-L)*y-L*N)
                j=max(0,m/(2*a)-dm)
                v=max(0,x/2-dm)
                first=M**2/(4*a)-a*j**2
                other=D+a*y*y/4-a*v**2
            cc=H if left else 1-L
            fixed_swap=(cc*c1)**2/(4*z)
            q0=(1-H)*c0-(1-x)
            q1=(1-L)*c1-(1-y)
            fixed_path=D+max(q0*q0,q1*q1)/(4*z)
            top=max(simple,first,other,fixed_swap,fixed_path)
            diff=max(0,hot-top)
            total+=(diff*S)//1
    return 12*Q(total,S*n)


def main():
    ref=power(Q(13,4))[0]
    assert tanh_half(Q(17,5)) > Q(15,17)
    assert tanh_half(7) > Q(4,7)
    assert exp_small(2)[1] < 9
    assert 2*(1+exp_small(7)[1]) < Q(1,4)*exp_small(4)[0]**4
    assert Q(298,10000) < 1-Q(2,1)/(1+Q(1,2))**2
    assert Q(38,3)*power(7)[1]/ref < TARGET
    total=0
    for lo,hi,a,d in cases():
        assert (L < 1/(1+a) < H)
        save=saving(a,d)
        coeff=2*(1+a*a)/(1-a*a)-save
        ratio=power(lo)[1]/ref if lo else Q(1)
        assert coeff*ratio <= TARGET
        leaves=check_chord(a,d,hi)
        print(f"({float(lo):4.2f},{float(hi):4.2f}]  a={float(a):.4f}  d={float(d):.4f}  "
              f"weighted={float(coeff*ratio):.7f}  boxes={leaves}",flush=True)
        total+=leaves
    print(f"{total} terminal boxes verified. All weighted bounds are at most 7/2.")


if __name__=='__main__':
    main()
