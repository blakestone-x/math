"""Compare finite explicit designs. The tuned upper cutoff is fixed across budgets."""
from sparse import integrate
from heat import evaluate,logarithmic_cutoff
from math import log
print("p,radii,sparse_poly,sparse_plateau,dense,dense_tuned,best_single_1_128,k")
for p in (2,3,5,6,7,10,20,40,80,150):
    B=10.**p
    g,n,*_=integrate(p,True)
    h=integrate(p,False)[0]
    K=logarithmic_cutoff(p)
    a=evaluate(B,K)[0]
    m=evaluate(B,max(1,8707*K//1000000))[0]
    b,k=max((evaluate(B,i,True)[0],i) for i in range(1,129)) if p<=20 else ('NA','NA')
    print(p,n,g,h,a,m,b,k,sep=',',flush=True)
