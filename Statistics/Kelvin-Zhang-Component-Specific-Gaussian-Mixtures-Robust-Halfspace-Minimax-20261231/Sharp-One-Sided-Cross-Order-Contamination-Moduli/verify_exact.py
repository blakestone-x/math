import sympy as S

# Independent direct factorial expansion, not source recurrence.
r=S.sqrt(3)
a=[-1,0,1]
v=[-1-r/3,r/3,-1-r/3]
w=[S.Rational(1,4),S.Rational(1,2),S.Rational(1,4)]
def H(n,a,v):
    if n<0:
        return 0
    return S.expand(sum(S.factorial(n)*a**(n-2*j)*v**j/
        (S.factorial(n-2*j)*2**j*S.factorial(j))
        for j in range(n//2+1)))
M=[S.simplify(sum(wi*H(n,ai,vi) for ai,vi,wi in zip(a,v,w))
    -int(n==0)) for n in range(7)]
J=S.Matrix([[item for ai,vi,wi in zip(a,v,w)
    for item in (H(n,ai,vi),n*wi*H(n-1,ai,vi))] for n in range(6)])
rhs=S.Matrix([w[0]*n*(n-1)*H(n-2,a[0],v[0])/2 for n in range(6)])
assert M==[0]*6+[8+5*r]
assert S.simplify(J.det())==154+88*r
assert S.simplify((-J.inv()*rhs)[3])==(15-8*r)/33

# Exceptional two-component MGF exponents.
p,h,x,e,mu=S.symbols('p h x e mu', nonzero=True)
q=1-p
D=x+S.Rational(1,2)
a=mu+q*h
b=mu-p*h
s=x*q*h**2
t=-p*h**2*(1+x)+e/q
z=-2/(h*D)
assert S.simplify(a*z+s*z*z/2+2*mu/(h*D)+q/D**2)==0
assert S.simplify(b*z+t*z*z/2+2*mu/(h*D)+p/D**2-2*e/(q*h*h*D*D))==0
print('PASS: 7 moments, Jacobian determinant, central derivative, 2 MGF identities')
