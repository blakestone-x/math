from sympy import Poly,QQ,symbols,CRootOf
x,r=symbols('x r');f=Poly(x**3-3*x+1,x);K=QQ.algebraic_field((f,CRootOf(f,2)));t=K.unit;o=K.one
cs=[2*o,t,t*t-2,-o,2-t*t-t];old=[2-c for c in cs[1:]]
polys=[Poly.from_list([o,-c,o-d],r,domain=K) for c in cs for d in old]
F=Poly(1,r,domain=K)
for q in polys:F=F*q
S=F.sqf_part().monic();print('product_degree',F.degree(),'squarefree_degree',S.degree());print('factor_degrees',[(q.degree(),e) for q,e in F.factor_list()[1]])
# t maps to root337+root337^-1 modulo1009
p=1009;rt=(337+pow(337,-1,p))%p

def ev(v):
 ans=0
 for a in v.to_list():ans=(ans*rt+int(a.numerator)*pow(int(a.denominator),-1,p))%p
 return ans
coeff=[ev(v) for v in S.rep.to_list()];Q=Poly.from_list(coeff,r,modulus=p);print('mod_degree',Q.degree(),'mod_squarefree_degree',Q.sqf_part().degree(),'factors',[(q.degree(),e) for q,e in Q.factor_list()[1]])
assert S.degree()==34==Q.sqf_part().degree();assert S.eval(0)!=0 and S.eval(1)==0
print('coefficients',coeff)
# Verify residues of roots of S are precisely all modular quadratic candidates.
import json
J=json.load(open('/tmp/n18-c9/mod.json'));nu=J['nu']
def mul(a,b):return ((a[0]*b[0]+nu*a[1]*b[1])%p,(a[0]*b[1]+a[1]*b[0])%p)
for rr in J['radii']:
 v=(0,0)
 for a in coeff:
  v=mul(v,rr);v=((v[0]+a)%p,v[1])
 assert v==(0,0)
assert len(J['radii'])==34
print('PASS: degree34 squarefree roots all enumerated, characteristic-zero root reductions injective.')
