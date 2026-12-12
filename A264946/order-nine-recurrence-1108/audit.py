"""Independent structural checks, plus finite checks from literal row DP.
Run: python audit.py /path/to/canonical/A264946.seq (requires SymPy).
"""
import json, re, sys
from collections import defaultdict
from itertools import product
from math import comb, factorial
import sympy as sp

s = open(sys.argv[1]).read()
assert re.search(r'^%O A264946 1,', s, re.M)
r = s.split('Conjectured recurrence of order 9 and degree 13: ')[1].split(' = 0.')[0]
n = sp.Symbol('n')
prev, polys = 0, {}
for m in re.finditer(r'a\(n(?: \+ (\d+))?\)', r):
    source = r[prev:m.start()].strip().rstrip('*').rstrip()
    assert re.fullmatch(r'[\dn+^*() -]+', source)
    j = int(m[1] or 0)
    assert j not in polys
    polys[j] = sp.Poly(sp.sympify(source.replace('^','**'), locals={'n': n}), n)
    prev = m.end()
assert list(polys)==list(range(9,-1,-1)) and prev==len(r)
assert max(p.degree() for p in polys.values())==13
coeff = [[str(polys[j].nth(i)) for i in range(polys[j].degree()+1)] for j in range(10)]
print('Coefficients extracted independently:',len(coeff), 'polynomials, degree 13')
if len(sys.argv)>2:
    with open(sys.argv[2]) as f: assert json.load(f)==coeff
else:
    print('COEFF '+json.dumps(coeff))

# Compute the denominator independently from all ten degree-three
# eigenproducts with lambda3=-lambda1-lambda2, before setting e3=2.
x,y,t = sp.symbols('x y t')
z=-x-y
e2=-(x*y+y*z+z*x)
e3=x*y*z
literal=sp.prod(1-t*x**i*y**j*z**(3-i-j) for i in range(4) for j in range(4-i))
u=t+e3*t*t
formula=(1-e3*t)*((1-e3*t)**3-e2**3*t*t)*((1+e3*u)**3-e2**3*u*u)
assert sp.Poly(literal-formula,t,x,y).is_zero
print('Ten eigenproducts: exact denominator identity over Z[x,y,t].')

# CT identities in the manuscript: certify the rational multiplier of the
# normalized central multinomial for each of the four forms before evaluation.
# For a=2 normalize instead by c_(m+1); for a=3 handle m=0 separately.
m=sp.Symbol('m')
for a,b_offset,c_shift,target in [
    (0,0,0,1),(1,1,0,9-6/(m+1)),(2,2,1,3-1/(m+2)),
    (3,0,0,27-15/(m+1)-12/(m+2))]:
    p=(b_offset-a)//3
    def fact_ratio(x,k):
        return sp.sympify(sp.prod(x+i for i in range(1,k+1))) if k>=0 else sp.S.One/sp.prod(x-i for i in range(-k))
    rat=sp.S.Zero
    for i in range(a+1):
        for j in range(a-i+1):
            k=a-i-j
            rat+=comb(a,i)*comb(a-i,j)*sp.prod(fact_ratio(m+c_shift,h+p-c_shift)**-1 for h in [i,j,k])
    rat*=fact_ratio(3*m+3*c_shift,b_offset-3*c_shift)
    assert sp.cancel(rat-target)==0, (a, rat, target, sp.cancel(rat-target))
assert factorial(3)==27-15-12//2
print('Four constant-term kernels: rational-function identities and endpoint passed.')

# Enumerate one ordered row via last-symbol DP and convolve three rows
# literally. Use canonical terms only for comparison, never as inputs.
row = {(0,0,0,-1):1}
terms = [0]
for width in range(1,21):
    nr=defaultdict(int)
    for (*counts,last),v in row.items():
        for c in range(3):
            if c!=last:
                z=counts.copy(); z[c]+=1; nr[(*z,c)]+=v
    row=nr; by=defaultdict(int)
    for (*z,last),v in row.items():by[tuple(z)]+=v
    a=0
    for u,v in product(by,repeat=2):
        w=tuple(width-i-j for i,j in zip(u,v))
        a+=by[u]*by[v]*by.get(w,0)
    assert a%6==0
    terms.append(a//6)
published=[int(x) for x in re.findall(r'\d+', ''.join(re.findall(r'^%[STU] A264946 (.+)$',s,re.M)))]
assert terms[1:]==published
for k in range(1,len(terms)-9):
    assert sum(polys[j].eval(k)*terms[k+j] for j in range(10))==0
print('Literal last-symbol DP: all 20 published terms and 11 recurrence samples passed.')
