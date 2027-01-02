import sympy as s
from sympy.matrices.normalforms import smith_normal_form
x=s.symbols('x')
R=s.QQ.poly_ring(x)
def ck(N,S,M,d,ds):
 P=(N.T*S*N).applyfunc(s.expand)
 assert all(s.degree(p,x)<=d for p in P)
 assert P==P.T
 assert (N*M.T).applyfunc(s.expand)==s.zeros(N.rows,M.rows)
 def leading(A):
  deg=[max(s.degree(A[i,j],x) for j in range(A.cols)) for i in range(A.rows)]
  lead=s.Matrix(A.rows,A.cols,lambda i,j:A[i,j].coeff(x,deg[i]))
  assert lead.rank()==A.rows
  return deg
 print("degree",d,"N row",leading(N),"M row",leading(M))
 assert s.expand(N[:,:N.rows].det())==1
 sm=smith_normal_form(P,domain=R)
 actual=[s.Poly(sm[i,i],x).monic().as_expr() for i in range(N.rows)]
 assert actual==[s.Poly(z,x).monic().as_expr() for z in ds]
 A=P.applyfunc(lambda p:p.coeff(x,d))
 assert A.rank()==N.rows
 print("PASS",actual,"top rank",A.rank())
N=s.Matrix([[1,x,0,0,0],[0,1,x*x,0,0]])
M=s.Matrix([[x**3,-x*x,1,0,0],[0,0,0,1,0],[0,0,0,0,1]])
S=s.diag(-(x+3)*(x-2)*((x-5)**2+4),-(x+1)*(x-4))
ck(N,S,M,6,[1,S.det()])
N=s.Matrix([[1,0,0],[0,1,x]])
M=s.Matrix([[0,-x,1]])
g=s.Poly(s.I*(x-s.I)*(x-2-s.I),x)
A=sum(s.re(c)*x**k[0] for k,c in g.terms())
B=sum(s.im(c)*x**k[0] for k,c in g.terms())
S=s.Matrix([[A,B],[B,-A]])
ck(N,S,M,3,[1,S.det()])
