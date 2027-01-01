from fractions import Fraction as F
p=[F(1004003,3007503),F(500500,1501497),F(1996000,5996997)]
w=[F(-1),F(1,500),F(1001,1000)]
def avg(xs):return sum(a*b for a,b in zip(p,xs))
assert sum(p)==1 and len(set(p))==3 and min(p)>0
assert avg(w)==avg([x**3 for x in w])==0
S=avg([x*x for x in w]);assert S==F(1001,1500)
vv=[[(1/p[i] if i==j else 0)-1-w[i]*w[j]/S for j in range(3)] for i in range(3)]
assert vv[0][2]==F(1,2)>0>vv[0][1] and vv[1][2]<0
M=1/min(p);C2=avg([x**4 for x in w])/S**2-1
D2=avg([w[i]*vv[i][i] for i in range(3)])**2/S
# (sum pi_i v_i^3)^2 using products v_i v_j
E2=sum(p[i]*p[j]*vv[i][j]**3 for i in range(3) for j in range(3))
assert D2==F(27,2002000) and E2==F(143136994063,286284284000)
assert M<F(301,100) and C2<F(1,2)
assert D2<F(1,250)**2 and E2<F(71,100)**2
assert M-1<F(71,50)**2
T=F(29,10);upper=1+F(301,200)+F(71,50)*(F(1,250)+F(71,300))
assert upper<T<3
for i in range(3):
 for j in range(3):
  if i!=j:
   q=p[j]*(1-(T-1)*vv[i][j])
   assert q>0 and p[i]*q==p[j]*p[i]*(1-(T-1)*vv[j][i])
print('PASS: rational nonsymmetric example, cubic, normalization, moment bounds, positivity, balance, Tupper<29/10<3')

