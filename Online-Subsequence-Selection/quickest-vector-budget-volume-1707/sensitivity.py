"""Independent finite sensitivity test. Decimal agreement, not rigorous interval bounds.
For log-volume cut h on a d-cube, compute the derivative from the plain Bellman
integral at r=1 with density tilt 1+t*y_1, lambda=1/2. All excess mass lies
outside the box. At t=0, W'_j(x)=u_j x_1; see audit.md. No author code imported.
"""
from decimal import Decimal as D, localcontext
from math import factorial

def run(d,n,digits):
    with localcontext() as context:
        context.prec=digits
        c=D(1)
        u=-D(1)/2
        h=D(d+2)
        p=D(1)
        for j in range(2,n+1):
            # Invert exp(h) minus its degree-d Taylor polynomial at zero.
            # h_{j-1} is already an upper bound, except for j=2 when d+2 suffices.
            for _ in range(60):
                poly=sum(h**l/factorial(l) for l in range(d))
                extra=h**d/factorial(d)
                ex=h.exp()
                e=ex-poly-extra-1/c
                if abs(e)<D(10)**(6-digits): break
                h-=e/(ex-poly)
                assert h>0
            else: raise ValueError("Newton")
            v=c*ex
            p=1-poly/ex
            t=1/ex
            if d==1:
                A=1-t
                B=(1-t*t)/2
            if d==2:
                A=h-1+t
                B=(1-t)**2/2
            if d==3:
                A=h*h/2-h+1-t
                B=(1-t*t)/2-h*t
            tilt=1-v*B+c*A
            assert 0<B<p<=A+D("1e-42") and 0<tilt<1
            u=(A*u-tilt)/p
            c=v
        return c/n**(d+1), u/n**d

if __name__=='__main__':
    for d in (1,2,3):
        goal=-D(factorial(d))/((d+1)**(d-1)*(d+2))
        for n in (128,4096):
            a,b=run(d,n,56)
            c,v=run(d,n,75)
            assert max(abs(a-c),abs(v-b))<D('1e-24')
            assert abs(v/goal-1)<(D('0.12') if n==128 else D('0.005'))
            print(f"d={d} n={n} scaled mean={c:.12f} scaled derivative={v:.12f} expected limit={goal:.12f}")
