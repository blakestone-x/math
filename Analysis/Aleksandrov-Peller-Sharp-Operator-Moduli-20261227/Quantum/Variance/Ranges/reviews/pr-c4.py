# Internal exact geometry check for the earlier size 4d example.
import sympy as s
def shiftrow(v):
 return s.Matrix([v[-j:]+v[:-j] for j in range(4)])
A=shiftrow([8,-7,0,0]);B=shiftrow([6,-1,-3,-1]);T=shiftrow([15,-6,-6,-1])/2
L=s.Matrix([56,64,61,89]); H=s.Matrix([-1,0,0,0])
p=s.Matrix([[0,216,-53,-119]])/44
b=s.Matrix([[19037,116883,28029,83]])/164032
for M in (A,B,T):
 print(M,M*L,M*H, M.det())
assert 44*p==27*A[1,:]+17*A[2,:]==A[0,:]+5*B[0,:]+38*B[1,:]
print('weights',p*T.inv(),b)
assert p==b*T
print('mixed determinant',s.Matrix.vstack(A[0,:],B[0,:],B[1,:],A[1,:]).det())
C=shiftrow([170,-33,-66,-38])/33
print('C',C,C*L,C*H)
Y=s.Matrix.vstack(C[0,:],B[0,:],B[1,:],A[1,:])
print('p weights on C,B0,B1,A1',p*Y.inv(), 'det',Y.det())
