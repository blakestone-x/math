from itertools import product
from fractions import Fraction
from collections import Counter
import random
def partner(x, M):
    i,*tail=x
    return (i+M if i%(2*M)<M else i-M,*tail)
def key(x,M): return min(x, partner(x,M))
def moments(cnt):
    n=sum(cnt.values())
    mean=Fraction(sum(k*v for k,v in cnt.items()),n)
    return mean, Fraction(sum(k*k*v for k,v in cnt.items()),n)-mean*mean
def normalized(cnt):
    n=sum(cnt.values())
    return {k:Fraction(v,n) for k,v in cnt.items()}
rng=random.Random(20261225)
tests=matched=0
for d in range(1,4):
    for M in range(1,5):
        for t in range(24):
            pool=list(product(range(-M,M+2), *[range(2)]*(d-1)))
            A=set(rng.sample(pool,min(len(pool),rng.randrange(1,11))))
            if t%3==0:
                # Small-diameter support cannot contain a matched pair.
                A={x for x in A if 0<=x[0]<M}
            K=sorted({key(x,M) for x in A})
            B=sorted(A)
            hu=Counter()
            for z in product([0,1],repeat=len(K)):
                chosen={k if bit==0 else partner(k,M) for k,bit in zip(K,z)}
                hu[len(A&chosen)]+=1
            nu=Counter(sum(z) for z in product([0,1],repeat=len(B)))
            b=sum(partner(x,M) in A for x in A)//2
            hmean,hvar=moments(hu)
            nmean,nvar=moments(nu)
            assert hmean==nmean==Fraction(len(A),2)
            assert nvar-hvar==Fraction(b,2)
            if b==0:
                assert normalized(hu)==normalized(nu)
                matched+=1
            tests+=1
print(f'{tests} finite exact tests; {matched} no-pair windows with all count probabilities identical; zero mismatches.')
