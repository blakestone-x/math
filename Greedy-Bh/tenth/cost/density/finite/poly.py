from model import *
from chambers import Chamber,bits,polynomials
from operator import mul as product
from functools import cache

MOD=(1<<127)-1

@cache
def evaluator(d,D):
    ell,terms=polynomials(d,D,71)
    coeff={}
    for r,(v,den) in terms.items():
        scale=pow(den,-1,MOD)
        coeff[r]=tuple(x*scale%MOD for x in v)
    # Compress a coset to a string of scalar products that separates all keys.
    I=[]
    for i in range(len(D)):
        if len({tuple(u[k] for k in I+[i]) for u in coeff})>len({tuple(u[k] for k in I) for u in coeff}):I.append(i)
    table={tuple(u[k] for k in I):v for u,v in coeff.items()}
    check(len(table)==len(coeff)==d)
    return ell,tuple(D[k] for k in I),table

@cache
def chamber(n):return Chamber(n)
def part(n,b):
    C=chamber(n)
    mask=C.all
    for q,s,u,v in C.tests:
        mask&=~(v if sum(map(product,q,b))>0 else u)
    total=0
    for i in bits(mask):
        I,d,D=C.bases[i]
        ell,rows,table=evaluator(d,D)
        c=tuple(b[j] for j in I)
        x=sum(map(product,ell,c))
        coeff=table[tuple(-sum(map(product,row,c))%d for row in rows)]
        r=0
        for a in coeff:r=(r*x+a)%MOD
        total+=r
    return total%MOD
def count(h):
    if h%30 in S:return 0,0
    _,_,_,b9,b8=base(h)
    v,w=part(9,b9),part(8,b8)
    check(0<=v+w<tenth(h)<MOD)
    return v,w
if __name__=='__main__':
    for h in range(int(sys.argv[1])-1,int(sys.argv[2])-1,-1):
        if h%30 not in S:print(h,*count(h),flush=True)
