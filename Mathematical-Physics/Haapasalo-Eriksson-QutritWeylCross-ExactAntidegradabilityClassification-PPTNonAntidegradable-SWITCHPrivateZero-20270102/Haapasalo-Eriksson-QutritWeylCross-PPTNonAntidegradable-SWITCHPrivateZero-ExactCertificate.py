import sympy as s

w=(-1+s.sqrt(3)*s.I)/2
def ex(M): return M.applyfunc(s.expand)
U=s.Matrix(9,9,lambda i,j: [s.Integer(1),w,s.conjugate(w)][((i//3)*(j%3)-(i%3)*(j//3))%3]/3)
assert ex(U*U)==s.eye(9) and U.H==U
R9=[[1173, 234, 272, 5, 71, -212, 57, -248, 26], [234, 1094, 282, -323, 73, -7, 88, -10, -326], [272, 282, 2479, 89, -370, 37, -370, 61, 73], [5, -323, 89, 717, 287, 136, 77, -33, -308], [71, 73, -370, 287, 1666, 217, -366, 31, 89], [-212, -7, 37, 136, 217, 202, 30, -30, -47], [57, 88, -370, 77, -366, 30, 1641, 236, 285], [-248, -10, 61, -33, 31, -30, 236, 257, 170], [26, -326, 73, -308, 89, -47, 285, 170, 771]]
T9=[[0, -7, 12, 23, 32, 183, -18, -200, -26], [7, 0, -12, 187, 18, 25, -31, -28, -186], [-12, 12, 0, 32, 187, 17, -187, -23, -19], [-23, -187, -32, 0, -9, 0, 20, 23, 186], [-32, -18, -187, 9, 0, -9, 185, 37, 30], [-183, -25, -17, 0, 9, 0, 36, 102, 36], [18, 31, 187, -20, -185, -36, 0, 5, 6], [200, 28, 23, -23, -37, -102, -5, 0, 8], [26, 186, 19, -186, -30, -36, -6, -8, 0]]
R8=[[0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 114, -147, -30, -55, 120, -99, 104, -6], [0, -147, 2105, 24, -718, -266, -776, -249, 28], [0, -30, 24, 120, -176, -35, 0, 91, 6], [0, -55, -718, -176, 2737, -484, -850, -363, -90], [0, 120, -266, -35, -484, 860, -393, 71, 126], [0, -99, -776, 0, -850, -393, 2929, -570, -240], [0, 104, -249, 91, -363, 71, -570, 938, -22], [0, -6, 28, 6, -90, 126, -240, -22, 198]]
T8=[[0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, -13, 23, -36, -47, 83, 47, -57], [0, 13, 0, -45, 1000, 99, -1033, -103, 69], [0, -23, 45, 0, -20, 7, -37, -34, 63], [0, 36, -1000, 20, 0, 118, 1041, -170, -44], [0, 47, -99, -7, -118, 0, -220, 451, -55], [0, -83, 1033, 37, -1041, 220, 0, -203, 37], [0, -47, 103, 34, 170, -451, 203, 0, -13], [0, 57, -69, -63, 44, 55, -37, 13, 0]]

def certificate(R,T,ints,minus):
 p=s.Matrix(ints)/sum(ints)
 P=s.diag(0,*[1]*8)-s.Matrix([0]+[1]*8)*s.Matrix([[0]+[1]*8])/8 if minus else s.eye(9)
 assert ex(P*P)==P and ex(U*P-P*U)==s.zeros(9)
 M0=s.Matrix(9,9,lambda i,j:(R[i][j]+s.I*s.sqrt(3)*T[i][j])/10000)
 assert M0.H==M0
 def sym(M):return ex(P*ex((M+ex(U*M*U))/2)*P)
 M=sym(M0)
 inds=list(range(1,9)) if minus else list(range(9))
 AA=[]
 for i in inds:
  E=s.zeros(9);E[i,i]=1;AA.append(sym(E))
 G=s.Matrix([[Q[i,i] for Q in AA] for i in inds])
 delta=G.inv()*s.Matrix([p[i]-M[i,i] for i in inds])
 M=ex(M+sum((x*Q for x,Q in zip(delta,AA)),s.zeros(9)))
 assert M==M.H and ex(P*M*P)==M and ex(U*M*U)==M
 assert s.Matrix(M.diagonal()).T==p
 H=M+s.eye(9)-P
 piv=[]
 for k in range(9):
  z=H[k,k];assert z>s.Rational(1,10000);piv.append(z)
  for i in range(k+1,9):
   for j in range(k+1,9):H[i,j]=s.expand(H[i,j]-H[i,k]*H[k,j]/z)
 print("minus" if minus else "plus", "PASS exact PSD, marginal, symmetry, and all LDL pivots > 1/10000")
 print("correction",list(delta))
 print("pivots", [float(z) for z in piv])

certificate(R9,T9,[1038,968,2193,634,1474,179,1452,227,682],False)
certificate(R8,T8,[0,70,1295,74,1684,529,1802,577,122],True)

p=s.Matrix([s.Rational(1,4),s.Rational(1,10),s.Rational(1,10),s.Rational(3,10),0,0,s.Rational(1,4),0,0])
A=s.zeros(3)
for a in range(3):
 for b in range(3):
  for r in range(3):
   c=(-a-r)%3
   A[r,c]+=p[3*a+b]*[s.Integer(1),w,s.conjugate(w)][(b*(c-r))%3]
A=ex(A)
assert [A[:i,:i].det() for i in range(1,4)]==[s.Rational(9,20),s.Rational(29,400),s.Rational(7,2000)]
assert p[3]!=p[6]
eps=s.Rational(1,100000)
assert ((1-eps)*(p[3]-p[6]))**2>64*4*eps/9
print("rank-five and full-rank strict PPT non-AD certificates PASS")

# Enumerate small supports in the affine plane as a diagnostic of the
# analytic pair-count argument; this is not used instead of that proof.
from itertools import product, combinations
pts=list(product(range(3), repeat=2))
directions=[(0,1),(1,0),(1,1),(1,2)]
allhit=0
for k in range(1,6):
 for S in combinations(pts,k):
  occ=[[sum((a*x+b*y)%3==r for x,y in S) for r in range(3)] for a,b in directions]
  if all(0 not in o for o in occ):
   assert k==5 and sum(sorted(o)==[1,1,3] for o in occ)==2
   allhit+=1
assert allhit==54
P=s.Matrix([[s.Rational(1,2),s.Rational(1,4),s.Rational(1,4)],[s.Rational(1,4),s.Rational(1,4),s.Rational(1,8)],[s.Rational(1,4),s.Rational(1,8),s.Rational(1,4)]])
assert [P[:i,:i].det() for i in range(1,4)]==[s.Rational(1,2),s.Rational(1,16),s.Rational(1,128)]
a=s.Rational(24,100);B=M=s.Rational(13,100);C=D=s.Rational(12,100)
assert a==C+D and B>=D and M>=C and 2*(B+M+C+D)==1 and (C+D)**2>=B*B+M*M
assert B!=D and M!=C
print("54 rank-five crosses, strict PPT AD-nonEB qutrit and PPT nonAD d4 examples PASS")
