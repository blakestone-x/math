import sympy as s
z=s.symbols("z", real=True)
expected={2:[s.Rational(3,2)],3:[s.Rational(28,15),s.Integer(5)],4:[s.Rational(165,76),s.Rational(95,11),s.Integer(11)]}
for m in range(2,7):
    row=[]
    for k in range(1,m):
        n=k-1
        c=s.symbols("c:"+str(m))
        p=sum(c[j]*z**j for j in range(m))
        D=[sum(s.binomial(r,j)*s.diff(p,z,j) for j in range(min(r,m-1)+1)).subs(z,0) for r in range(2*m)]
        B=lambda l:s.expand(sum(s.binomial(m,r)*(-1)**(r-1-l)*D[2*r-1-l] for r in range(l+1,m+1)))
        sol=s.solve([D[l]-int(l==n) for l in range(k)]+[B(l) for l in range(k,m)],c)
        C=B(n).subs(sol)
        assert C>0
        v=s.exp(z)*p.subs(sol)
        Q=s.Poly(s.expand(sum(s.binomial(m,r)*(s.diff(v,z,r)*s.exp(-z)).expand()**2 for r in range(m+1))),z)
        energy=sum(coeff*(-1)**power[0]*s.factorial(power[0])/2**(power[0]+1) for power,coeff in Q.terms())
        assert s.simplify(C-energy)==0
        row.append(C)
    if m in expected: assert row==expected[m]
    print("m =",m,"C =",row)
