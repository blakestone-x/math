"""Exact modular certificate for the all-index A213507 prime exclusions."""
from math import comb, factorial, isqrt, prod

CLAIM=(2,5,13,29,31,37,41,43,53,71,97)
CERT=(1,4,5,4,7,32,5,19,27,42,24)
PREFIX=(1,1,3,17,149,1809,28399,550297,12732873,343231361,10576764251,367054970721,14173669352413,602974492511377,28027436035348359,1413479599558432169,76879014760731439889,4486205132570631391617,279595430611791210216883,18536284947404377562405041)
L=502
C=[comb(2*k,k)//(k+1) for k in range(L+1)]
F=[factorial(k) for k in range(L+1)]
seq=[1]
for n in range(1,L+1):
    seq.append(sum(F[n-1]//F[n-k]*C[k]*seq[n-k] for k in range(1,n+1)))
assert tuple(seq[:20])==PREFIX
assert tuple(prod(seq[r]%p for r in range(p))%p for p in CLAIM)==CERT
P=[p for p in range(2,252) if all(p%d for d in range(2,isqrt(p)+1))]
safe=[]
for p in P:
    inv=[0]+[pow(k,-1,p) for k in range(1,p)]
    b=[1]
    # If b(n)=a(n)/n! in F_p for n<p, then n*b(n)=sum C(k)b(n-k).
    for n in range(1,p):
        b.append(inv[n]*sum(C[k]*b[n-k] for k in range(1,n+1))%p)
    assert all(b[n]*F[n]%p==seq[n]%p for n in range(p))
    assert all((seq[n+p]+seq[n])%p==0 for n in range(p))
    z=[n for n in range(p) if b[n]==0]
    if not z:safe.append(p)
    print(p, prod(seq[r]%p for r in range(p))%p,','.join(map(str,z)) if z else 'none')
print('No index divisible by these primes through 251:',safe)
print('PASS 20 canonical terms, both exact recurrences for 54 prime prefixes, eleven product certificates.')
