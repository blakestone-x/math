from sympy import Matrix,diag,eye
def shifts(x):
 return [Matrix(x[-i:]+x[:-i]) for i in range(4)]
A=shifts([8,-7,0,0]);B=shifts([6,-1,-3,-1]);C=[v/33 for v in shifts([170,-33,-66,-38])]
p=Matrix([0,216,-53,-119])/44
assert p==(27*A[1]+17*A[2])/44==(A[0]+5*B[0]+38*B[1])/44==(33*C[0]+15*B[0]+260*B[1])/308
L=Matrix([[56,64,61,89]]);H=Matrix([[-1,0,0,0]])
for r in (A,B,C):
 print(L*Matrix.hstack(*r),H*Matrix.hstack(*r))
print(L*p,H*p)
for D in (A[0],C[0]):
 M=Matrix.hstack(D,B[0],B[1],A[1])
 N=Matrix.hstack(D,B[0],B[1],B[2])
 print(M.det(),N.det(),N.inv()*p,N.inv()*(A[1]-p))
