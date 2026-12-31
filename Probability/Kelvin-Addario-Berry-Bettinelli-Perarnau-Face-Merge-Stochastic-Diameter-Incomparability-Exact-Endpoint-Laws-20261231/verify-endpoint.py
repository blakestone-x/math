import re
from math import factorial, comb, prod
from fractions import Fraction
count=0
for line in open('check.out'):
    m=re.fullmatch(r'PROFILE (.*?) N=(\d+) H=(.*),\n',line)
    if not m:continue
    p=[int(x) for x in m[1].split(',') if x]
    n=sum(p);f=len(p);v=n-f+2
    N=int(m[2]);h=dict(tuple(map(int,x.split(':'))) for x in m[3].split(','))
    expected=prod(p)*factorial(f)
    assert max(h)==v-1 and h[v-1]==expected,(p,h,v,expected)
    expected_total=Fraction(2*factorial(n-1)*prod(c*comb(2*c-1,c) for c in p),factorial(v))
    assert N==expected_total
    assert Fraction(h[v-1],N)==Fraction(factorial(f)*factorial(v),2*factorial(n-1)*prod(comb(2*c-1,c) for c in p))
    count+=1
print('Endpoint and total formulas PASS',count,'profiles')
a=b=18;f=43;n=2*(f-2)+a+b
B=lambda c:comb(2*c-1,c)
numer=(n-1)*B(a)*B(b);denom=f*B(a+b-1)
assert numer<denom
print('Counterexample n,f,v:',n,f,n-f+2)
print('ratio unreduced',numer,'/',denom,'=',Fraction(numer,denom))
print('cross-product gap',denom-numer)
# Smaller unequal pair.
a,b,f=19,20,41;n=2*(f-2)+a+b
numer=(n-1)*B(a)*B(b);denom=f*B(a+b-1)
assert numer<denom
print('Smaller counterexample n,f,v:',n,f,n-f+2)
print('ratio unreduced',numer,'/',denom,'=',Fraction(numer,denom))
print('cross-product gap',denom-numer)
# Exact neighbor tests for all possible reversal-pair thresholds.
for a,b in [(5,125),(6,22),(7,14),(8,12),(9,10)]:
    assert 2*B(a)*B(b-1)>=B(a+b-2)
    assert 2*B(a)*B(b)<B(a+b-1)
    print('Threshold pair:',a,b)
assert 2*B(10)**2<B(19)
print('All a>=10,b>=a by monotonicity; threshold cross-products PASS')

