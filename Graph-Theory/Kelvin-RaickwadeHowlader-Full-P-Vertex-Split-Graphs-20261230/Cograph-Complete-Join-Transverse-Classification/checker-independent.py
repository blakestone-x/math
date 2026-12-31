import sympy as s
fans=[]
for n in range(1,13):
 if n==2:continue
 A=s.zeros(n+2);B=s.zeros(n+2);A[0,0]=A[1,1]=1;A[0,1]=A[1,0]=s.Rational(n-2,n)
 B[0,1]=B[1,0]=-s.Rational(n,2)
 for i in range(2,n+2):
  A[0,i]=A[i,0]=A[1,i]=A[i,1]=1;A[i,i]=n
  B[0,i]=B[i,0]=B[1,i]=B[i,1]=s.Rational(1,2)
  for j in range(2,n+2):
   if i!=j:B[i,j]=-s.Rational(1,n)
 assert A*B==s.eye(n+2) and all(B[i,i]==0 for i in range(n+2))
 C=B.multiply_elementwise(B)
 assert C.det()!=0
 fans.append(n)
joins=[]
for p in range(3,10):
 r=s.Rational(p-2,4*(p-1)); a=s.sqrt(r)
 C=s.Matrix([[0,1,a,a],[1,0,a,a],[a,a,0,1],[a,a,1,0]])
 R=s.Matrix([[1,1,0,0]]*p);D=-2*s.eye(p);Di=D.inv()
 A=D.row_join(R).col_join(R.T.row_join(C.inv()+R.T*Di*R))
 B=(Di+Di*R*C*R.T*Di).row_join(-Di*R*C).col_join((-C*R.T*Di).row_join(C))
 assert (A*B-s.eye(p+4)).applyfunc(s.simplify)==s.zeros(p+4)
 assert all(B[i,i]==0 for i in range(p+4))
 assert s.simplify(A[p,p+1])==0
 for i in range(p):
  for j in range(i+1,p+4):
   want=(j in (p,p+1))
   assert (A[i,j]!=0)==want
 Q=s.Matrix([[1,2*r,s.sqrt(2*p)/4],[2*r,1,r*s.sqrt(2*p)],[s.sqrt(2*p)/4,r*s.sqrt(2*p),s.Rational(p-1,4)]])
 assert s.simplify(Q.det()-s.Rational(p*(p-2),16*(p-1)))==0
 assert B.multiply_elementwise(B).det()!=0
 joins.append(p)
print('fan fixtures',fans,'join fixtures',joins)

