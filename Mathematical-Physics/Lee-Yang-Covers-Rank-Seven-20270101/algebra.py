"""Check the three-edge expansion and the signed-pin identity over polynomial rings.
Python 3 and SymPy. All variables are formal. This does not check analytic signs.
"""
import sympy as s

I = s.I
x = s.symbols('x:3', real=True)
Q = s.symbols('Q:3', real=True)
L = s.symbols('l:3', real=True)
a, T, c, d, v, w = s.symbols('a T c d v w', real=True)
U, A, B = sum(x), a + sum(Q), sum(x) + T
F = A + I*B
D = [sum(Q)-Q[i] + I*(x[i]+T) for i in range(3)]


def same(u, v):
    delta = s.expand(u-v)
    assert delta == 0, delta


def extract(F, D):
    constant = s.re(F) - s.re(sum(D))/2
    triple = (s.im(sum(D)) - s.im(F))/2
    return constant, [s.im(z)-triple for z in D], triple


def shifted(F, D):
    # c,d are cosine and sine of the common phase displacement.
    # v,w are sine and cosine of the shifted centre angle.
    return extract((c-I*d)*F, [(c-I*d)*D[i]+(v+I*w)*L[i] for i in range(3)])


def check():
    p = s.symbols('p:3', real=True)
    b = s.symbols('b:3', real=True)
    q = s.symbols('q:3', real=True)
    h = s.symbols('h', real=True)
    f = a+I*(sum(p[i]*b[i] for i in range(3))+s.prod(p)*h)
    f += sum(p[(i+1)%3]*p[(i+2)%3]*q[i] for i in range(3))
    sub = {x[i]:p[i]*b[i] for i in range(3)}
    sub.update({Q[i]:p[(i+1)%3]*p[(i+2)%3]*q[i] for i in range(3)})
    sub[T] = s.prod(p)*h
    same(F.subs(sub), f)
    for i in range(3):
        # Remove the cosh factors before differentiating with respect to tanh J.
        same(D[i].subs(sub), p[i]*s.diff(f,p[i]))
    a0, n, t = extract(F, D)
    same(a0, a)
    same(t, T)
    for i in range(3):
        same(n[i], x[i])
    astar, nstar, _ = shifted(F.subs(a,1), [z.subs(a,1) for z in D])
    same(astar, c+d*(U-B/2)-v*sum(L)/2)
    for i in range(3):
        j, k = (i+1)%3, (i+2)%3
        R = 1-Q[i]+Q[j]+Q[k]+x[i]*(U-T)
        same(nstar[i]-x[i]*astar, -d*R/2+w*L[i]-sum(L)*(w-v*x[i])/2)
        # Decorate the three marks with zero-angle leaves. This is the
        # Fourier inversion for their normalized spin law, including i=+.
        for j,k in [(j,k),(k,j)]:
            sgn = [1,1,1]
            sgn[k] = -1
            N = 1 + sum(sgn[(r+1)%3]*sgn[(r+2)%3]*Q[r] for r in range(3))
            N += I*(sum(sgn[r]*x[r] for r in range(3))+s.prod(sgn)*T)
            same(R, s.re((1-I*x[i])*N)+2*(Q[j]+x[i]*x[k]))
    print("PASS   star coefficients, rotation, three residuals, six signed pin identities")


if __name__ == "__main__":
    check()
