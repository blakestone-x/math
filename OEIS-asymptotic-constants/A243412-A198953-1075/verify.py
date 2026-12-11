import sympy as s
from collections import Counter
x,y,d=s.symbols('x y d')
def horner_interval(poly,lo,hi):
 a=b=s.Integer(0)
 for c in s.Poly(poly,d).all_coeffs():
  z=(a*lo,a*hi,b*lo,b*hi);a,b=min(z)+c,max(z)+c
 return a,b
def check(F,k,P,J,Q,C,prefactor,det,interval):
 H=s.expand(F.subs(x,1/d)*d**k)
 assert s.factor(s.resultant(H,s.diff(H,y),y))==s.factor(det*P)
 R=s.expand((C*d**(k-1)*s.diff(F,x).subs(x,1/d)-2*Q*d**k*s.diff(F,y,2).subs(x,1/d)))
 for B in (H,s.diff(H,y),R):
  assert s.rem(s.numer(s.factor(B.subs(y,J))),P,d)==0
 lo,hi=map(s.Rational,interval)
 assert s.Poly(P,d).count_roots(lo,hi)==1
 yl,yh=horner_interval(J,lo,hi)
 assert 1<yl<yh<3
 ql,qh=horner_interval(Q,lo,hi)
 assert 0<ql<qh
 return lo,hi
F=1+(x*x+x**3-1)*y+(x-x*x-x**3)*y*y+x**3*y**3
P=d**8-2*d**7-10*d**6+12*d**5-5*d**4-2*d**3-5*d**2-8*d-3
J=(124*d**7-337*d**6-952*d**5+2224*d**4-2717*d**3+246*d**2-309*d-197)/1634
Q=-53215*d**7+156201*d**6+244495*d**5-710022*d**4+2291552*d**3-713591*d**2-120576*d+610566
lo,hi=check(F,3,P,J,Q,5339912,'pi',-(d*d+1),('3.88215902686285','3.88215902686286'))
real,comp=s.Poly(P,d).intervals(eps=s.Rational(1,1000),all=True)
assert sum(m for v,m in real+comp)==8
for ((a,b),m) in real:
 assert m==1
 assert max(abs(a),abs(b))<3 or a<=lo<=hi<=b
for ((a,b),m) in comp:
 assert m==1
 assert max(abs(s.re(a)),abs(s.re(b)))**2+max(abs(s.im(a)),abs(s.im(b)))**2<9
assert lo>3
word='UDUUDU'
assert [k for k in range(1,6) if word[:k]==word[-k:]]==[1,3]
A=[1]
for n in range(1,29):
 conv2=lambda j:sum(A[i]*A[j-i] for i in range(j+1))
 conv3=lambda j:sum(A[i]*A[h]*A[j-i-h] for i in range(j+1) for h in range(j-i+1))
 A.append(conv2(n-1)+(A[n-2]-conv2(n-2) if n>=2 else 0)+(A[n-3]-conv2(n-3)+conv3(n-3) if n>=3 else 0))
D={(0,''):1}
for step in range(56):
 B=Counter()
 for (h,w),a in D.items():
  for ch,dh in [('U',1),('D',-1)]:
   t=w+ch
   if h+dh>=0 and not t.endswith(word):B[h+dh,t[-5:]]+=a
 D=B
 if step%2==1:assert A[(step+1)//2]==sum(a for (h,w),a in D.items() if h==0)
assert A[:7]==[1,1,2,5,13,37,112]
print('PASS A243412 exact constant, all root isolations, and Dyck automaton counts 0..28')
F=(1+x*y)*(1+x*y**3)-y
P=4*d**5-72*d**4+324*d**3-108*d**2+108*d-27
J=(-24*d**4+454*d**3-2006*d**2-984*d-171)/1275
Q=-1064*d**4+7944*d**3+34884*d**2+27351*d-31806
check(F,2,P,J,Q,1147500,'no pi',d**4,('10.52553827766113','10.52553827766114'))
from math import comb
A=[1]
for n in range(1,22):
 cube=lambda j:sum(A[i]*A[h]*A[j-i-h] for i in range(j+1) for h in range(j-i+1))
 four=lambda j:sum(A[i]*cube(j-i) for i in range(j+1))
 A.append(A[n-1]+cube(n-1)+(four(n-2) if n>=2 else 0))
 assert A[n]==sum(s.Rational(comb(n+2*k+1,k)*comb(n+2*k+1,n-k),n+2*k+1) for k in range(n+1))
assert A[:7]==[1,2,9,56,400,3095,25240]
print('PASS A198953 exact constant and independent Manyama formula through n=21')
