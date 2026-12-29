import sympy as sp
z=sp.Symbol('z'); K=lambda a:sp.Poly(a,z,modulus=3)
D=K(z**2*(z**6-z**5+z**2+2)); S=K(z**4)
for k in range(3,-1,-1):
 c=(D-S*S).nth(k+4)%3
 S+=K((2*c%3)*z**k)
assert (D-S*S).degree()<4
P=K(0);Q=K(z**2); seen={}; data=[]
while (tuple(P.all_coeffs()),tuple(Q.all_coeffs())) not in seen:
 key=(tuple(P.all_coeffs()),tuple(Q.all_coeffs()));seen[key]=len(data)
 A,r=(P+S).div(Q); data.append(A); P=A*Q-P; Q,r=(D-P*P).div(Q); assert r.is_zero
print('sqrt poly',S.as_expr(),'transient',seen[(tuple(P.all_coeffs()),tuple(Q.all_coeffs()))], 'period',len(data)-seen[(tuple(P.all_coeffs()),tuple(Q.all_coeffs()))]);print([(str(a.as_expr()),a.degree()) for a in data]);
