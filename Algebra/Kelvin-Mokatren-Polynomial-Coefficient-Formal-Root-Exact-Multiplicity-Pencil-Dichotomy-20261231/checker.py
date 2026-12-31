"""Exact corroboration of polynomial-coefficient root and pencil criteria over Q[x]."""
import itertools, random
import sympy as sp
x,t = sp.symbols("x t")
R = sp.QQ.poly_ring(x)
L = sp.QQ.frac_field(x)

def poly(expr):
    return sp.Poly(expr,x,domain=sp.QQ)

def sqf_test(F,k):
    P = sp.Poly(F,t,domain=L)
    _, groups = P.sqf_list()
    for part,d in groups:
        if d%k==0: continue
        _, integral=part.clear_denoms(convert=True)
        # Coefficients now in Q[x]. Remove content explicitly.
        content=poly(0)
        for a in integral.all_coeffs():
            content=sp.gcd(content,poly(a))
        assert not content.is_zero
        constant=poly(integral.eval(0)).exquo(content)
        if constant.degree()>0: return False
    return True

def prefix(F,k,g0,J=32):
    p=sp.Poly(F,t,domain=R)
    coeff=[poly(p.nth(i)) for i in range(p.degree()+1)]
    root=[poly(g0)]
    for j in range(1,J+1):
        r=poly(0)
        for i in range(1,min(j,len(coeff)-1)+1):
            r+=((k+1)*i-k*j)*coeff[i]*root[j-i]
        q,rem=sp.div(r,k*j*coeff[0])
        if not rem.is_zero: return j
        root.append(q)
    return 0

def degree_dichotomy(F,k,g0):
    p=sp.Poly(F,t,domain=R)
    if p.degree()>k: return None
    f0=poly(p.nth(0))
    div=all(poly(v).rem(f0).is_zero for v in p.all_coeffs())
    c,rem=sp.div(poly(p.nth(1)),poly(k*g0**(k-1)))
    power=rem.is_zero and sp.expand(F-(g0+c.as_expr()*t)**k)==0
    return div or power

def verify(F,k,g0,expected=None):
    F=sp.expand(F)
    assert sp.expand(F.subs(t,0)-g0**k)==0
    got=sqf_test(F,k)
    if expected is not None: assert got==expected,(F,k,expected,got)
    d=degree_dichotomy(F,k,g0)
    if d is not None: assert d==got,(F,k)
    j=prefix(F,k,g0)
    assert bool(j)==(not got),(F,k,g0,got,j)
    return got,j,d is not None

# Each pair consists of nonassociate positive-degree primitive irreducibles,
# independently known (linear; or Eisenstein in x for x+t^r).
P=[1+x*t,1+(x+1)*t,x+t,x**2+t,x+t**2,x+t**3]
v=[0,0,1,2,1,1]
total=positive=negative=dich=worst=0
for i,j in [(0,1),(0,2),(1,3),(2,3),(2,4),(3,5),(4,5)]:
    for e,f,k in itertools.product(range(1,5),range(1,5),range(2,6)):
        c=v[i]*e+v[j]*f
        m=(-c)%k
        F=x**m*P[i]**e*P[j]**f
        expected=(not v[i] or e%k==0) and (not v[j] or f%k==0)
        yes,fail,dc=verify(F,k,x**((c+m)//k),expected)
        total+=1;positive+=yes;negative+=not yes;dich+=dc;worst=max(worst,fail)
print("constructed",total,positive,negative,"degree_cases",dich,"last_failure",worst)

# Specializing homogeneous binary pencils at y=1 preserves the x-divisibility
# tests for h=x^m; every entry below homogenizes to degree m+1.
rng=random.Random(20261231)
total=positive=negative=dich=worst=0
for n in range(2,5):
    for m in range(1,4):
        h=x**m
        Bxs=[]
        Bxs.append(sp.eye(n)*(1+x**(m+1))) # pure power
        Bxs.append(sp.diag(*[(i+1)*h*(1+x) for i in range(n)])) # divisible
        Bxs.append(sp.diag(*[(-1)**i*(i+1) for i in range(n)]))
        for trial in range(3):
            Bxs.append(sp.Matrix(n,n,lambda i,j: sum(rng.randrange(-1,2)*x**a for a in range(m+2))))
        for B in Bxs:
            F=sp.Poly((h*sp.eye(n)+t*B).det(method="domain-ge"),t,x).as_expr()
            for k in range(2,7):
                if (m*n)%k: continue
                yes,fail,dc=verify(F,k,x**(m*n//k))
                total+=1;positive+=yes;negative+=not yes;dich+=dc;worst=max(worst,fail)
print("pencils",total,positive,negative,"degree_cases",dich,"last_failure",worst)
print("PASS")
