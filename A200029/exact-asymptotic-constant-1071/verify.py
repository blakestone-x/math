"""Exact elimination and independent coefficient generation for A200029."""
import sympy as s
d,y=s.symbols('d y')
H=d**3+d**2*y**3+d*y**2+y-d**3*y
Hy=s.diff(H,y)
P=4*d**9-27*d**8-18*d**7-11*d**6+14*d**4+10*d**3-3
Q=15821028*d**8-44879319*d**7-447020667*d**6-596661405*d**5-422978325*d**4-93725181*d**3+125291698*d**2+194395245*d+68124564
Y=(7828*d**8-41175*d**7-113310*d**6-78353*d**5-27459*d**4-26602*d**3+22411*d**2+13122*d+729)/23322
# The discriminant and back substitution separately verify the algebraic point.
assert s.factor(s.resultant(H,Hy,y))==-d**4*P
assert s.rem(s.numer(s.factor(H.subs(y,Y))),P,d)==0
assert s.rem(s.numer(s.factor(Hy.subs(y,Y))),P,d)==0
R=120870152*(d**2*y**3+2*d*y**2+3*y)-Q*(12*d**2*y+4*d)
assert s.rem(s.numer(s.factor(R.subs(y,Y))),P,d)==0
# A short rational isolating interval and its image certify the correct real branch.
lo=s.Rational('7.4064363169229'); hi=s.Rational('7.4064363169231')
assert s.Poly(P,d).count_roots(lo,hi)==1
# Horner interval arithmetic over rationals; d>0, coefficient signs unrestricted.
def interval(poly):
    a=b=s.Integer(0)
    for c in s.Poly(poly,d).all_coeffs():
        z=[a*lo,a*hi,b*lo,b*hi]
        a,b=min(z)+c,max(z)+c
    return a,b
a,b=interval(Y)
assert 1<a<b<2
a,b=interval(Q)
assert 0<a<b
print('PASS exact resultant, back substitution, Phuc identity, and rational interval isolation')
N=24
A=[1]
for n in range(1,N):
    val=sum(A[i]*A[j]*A[n-1-i-j] for i in range(n) for j in range(n-i))
    if n>=2: val+=sum(A[i]*A[n-2-i] for i in range(n-1))
    if n>=3: val+=A[n-3]
    A.append(val)
assert A==[1,1,4,18,89,483,2765,16441,100553,628496,3996864,25778259,168216339,1108586737,7367790912,49326025289,332342006775,2251828394103,15333892329935,104883312564708,720280904233625,4964456716210287,34329831032740121,238109354053880367]
print('PASS direct cubic generating-function recurrence against all 24 published terms')
