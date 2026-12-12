"""Interpolation checks and diagnostic examples, standard library Python 3.10+."""
from itertools import product
from direct import graph, chain, tripod, transmissions, tails


def grid(d):
    return product(range(4), repeat=d)


def F(n, s, a, b):
    top = a*s*(n-s-1) - a*(a-1)*(n-1)//2 + a*(a-1)*(2*a-1)//6
    bottom = b*(b+1)*(n-2*s)//2 + b*(b+1)*(b-1)//3
    return top - bottom


def C(n, k, s, a, b):
    return ((n-k)**2//4)*a + (k*k//4)*(s-b) - F(n, s, a, b)


# All equalities tested here are polynomial with degree <=3 per variable.
# The four values in each coordinate prove them by repeated interpolation.
def polynomial_checks():
    for b,e,p,q,r,t,L in grid(7):
        x,y = 2*b+p+r,2*e+q+t
        n = 2*(x+y+1)+L
        delta = F(n,x+y,b+p+e+q,b+e)-F(n,x,b+p,b)-F(n,y,e+q,e)
        assert delta == (L*(2*b*e+2*b*q+2*e*p+b*t+e*r+p*q+p*t+q*r)
                         + 2*b*e*(b+e+r+t+2)+2*b*q*(b+r+1)+2*e*p*(e+t+1)
                         + b*t*(b+t+2)+e*r*(e+r+2)+p*t*(t+1)+q*r*(r+1))

    # Fixing the two parities makes the remainders in floor(z^2/4) constant.
    for i,j in product([0,1],repeat=2):
        for m,u,s,a,b in grid(5):
            n,k = 2*m+i,2*u+j
            assert F(n,s,a,a) == a*(s-a)*(n-s)
            assert C(n,k,s,a,a) == ((s-a)*((k-2*a)**2//4)
                                    + a*((n-k-2*s+2*a)**2//4))
            assert C(n,k,s,a,b)-C(n,k,s+1,a,b+1) == (a-b-1)*(n-2*s-2)
            assert C(n,k,m,u,u) == 0

    for m,u,A,B in grid(4):
        a,b,v = u+A,u+B,m-u

        def combined(n,k,s):
            return C(n,k,s,a,b)+C(n,k,n-2-s,k-a,k-1-b)-u

        assert combined(2*m,2*u,m-1) == 2*v*A*A+(2*u+1)*B*(B+1)
        assert combined(2*m,2*u,m-2) == 2*v*A*A+2*A+(B+1)*((2*u+1)*B+4*u)
        assert combined(2*m+1,2*u+1,m-1) == 2*v*A*(A-1)+A+(2*u+1)*B*(B+1)+B*B
    print("Polynomial identities on pages 3 and 6 passed by interpolation.")


def quadratic_checks():
    # Positivity of degree <=2 expressions for all integers >=start.
    # Newton coefficients have positive constant term and no negative terms.
    def pos(start, expr):
        a,b,c = (expr(start+j) for j in range(3))
        assert a>0 and b-a>=0 and c-2*b+a>=0

    pos(64,lambda n:5*(n-4)-12-3*(n-2))
    pos(64,lambda n:(n-16)**2-72*(1+15))
    pos(64,lambda n:(n-16)**2-72-24*(n-2))
    pos(64,lambda n:(n-8)**2-32-32*(n-2))
    pos(16,lambda M:(M-4)**2+2*(M-4)-2*(4*M+1))
    pos(16,lambda M:(6*M-5)-(4*M+1))
    print("Quadratic lower estimates on pages 4 and 5 passed by finite differences.")


def examples():
    for n in range(13,201):
        m = n//2
        path = tails(transmissions(graph(chain(n))))
        center = tails(transmissions(tripod(1,m-1,n-m-1)))
        fork = tails(transmissions(tripod(1,1,n-3)))
        if n%2 == 0:
            offset = tails(transmissions(tripod(1,m-2,m)))
        for k in range(1,m+1):
            u = k//2
            assert path[k-1]-center[k-1] == min(n-2,k*k//4+(u if (n+k)%2==0 else 0))
            assert path[k-1]-fork[k-1] == (0 if k==1 else n-4 if k==2 else n-6)
            if n%2 == 0 and n>=16:
                assert path[k-1]-offset[k-1] == min(n-2 if k%2 else n,u*(u+1))
    print("Stated tripod tail profiles reproduced using distances through order 200.")


if __name__=="__main__":
    polynomial_checks()
    quadratic_checks()
    examples()
