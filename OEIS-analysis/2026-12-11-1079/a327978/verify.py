from math import gcd, isqrt, prod
from pathlib import Path
import json
c=json.loads(Path(__file__).with_name('certificate.json').read_text())
cert=c['pratt']; proven={2}
def prime(p):
 if p in proven:return
 e=cert[str(p)];f={int(q):v for q,v in e['f'].items()}
 assert all(v>=1 and q<p for q,v in f.items())
 assert prod(q**v for q,v in f.items())==p-1
 for q in f:prime(q)
 g=e['g'];assert pow(g,p-1,p)==1
 for q in f:assert gcd(pow(g,(p-1)//q,p)-1,p)==1
 proven.add(p)
def divisors(f):
 ds=[1]
 for q,e in f.items():ds=[d*q**i for d in ds for i in range(e+1)]
 return sorted(ds)
primes=[x for x in range(2,48) if all(x%d for d in range(2,isqrt(x)+1))]
assert len(c['rows'])==14
solutions=[];paircount=0
for k,row in enumerate(c['rows'],2):
 pk=primes[k-1];P=prod(primes[:k]);M=2*(P//3)+9
 assert [row['k'],row['pk'],row['P'],row['M']]==[k,pk,P,M]
 f={int(q):e for q,e in row['f'].items()}
 assert prod(q**e for q,e in f.items())==M
 for q in f:prime(q)
 expected=[]
 for d in divisors(f):
  if d*d>M:break
  p=(d-3)//2;q=(M//d-3)//2
  if p>pk and q>pk and p!=q:expected.append(d)
 assert [a[0] for a in row['pairs']]==expected
 for d,kind,v in row['pairs']:
  p=(d-3)//2;q=(M//d-3)//2
  assert (2*p+3)*(2*q+3)==M
  if kind=='prime':
   prime(p);prime(q);solutions.append((k,p,q))
  else:
   a={'p':p,'q':q}[kind];assert 1<v<a and a%v==0
  paircount+=1
assert solutions==[(15,43054087,2380299617)]
p,q=solutions[0][1:]
for a in [p,q]:assert all(a%d for d in range(2,isqrt(a)+1))
N=9*p*q;D=6*p*q+9*p+9*q
assert N==922334641167462111 and N>9 and N%3==0
assert D==614889782588491410==prod(primes)
print('PASS: 14 exact primorial rows,',paircount,'eligible factor pairs;',len(proven),'recursive prime certificates')
print('PASS: both witness primes independently trial-divided through',isqrt(p),'and',isqrt(q))
print('PASS: N =',N,'and D(N) = 47# =',D)
print('SCOPE: unique 9pq solution through47#; not global minimality; pre-existing A366890 table value')

# Complete the at-most-three-distinct-prime class: all-square pattern.
square_tests=0
for k in range(2,16):
 P=prod(primes[:k]);small=primes[2:k]
 for i,p in enumerate(small):
  for q in small[i+1:]:
   square_tests+=1
   assert 6*p*q*(p*q+3*p+3*q)!=P
assert square_tests==364
assert 2*N < 53*prod(primes)
assert all(53%d for d in range(2,isqrt(53)+1))
assert all(any(x%d==0 for d in range(2,isqrt(x)+1)) for x in range(48,53))
print('PASS:',square_tests,'all-square candidates excluded; 53# > 2N')
print('THEOREM: N is the least multiple of3 beyond9 in A327978 with at most3 distinct prime factors.')

# Four distinct primes: exactly two squared factors (3 and r),
# or four squared factors, the latter impossible modulo4.
expected_profiles=[(k,r) for k in range(3,16) for r in primes[2:k]]
assert [(row['k'],row['r']) for row in c['rows4']]==expected_profiles
pairs4=0
for row in c['rows4']:
 k,r=row['k'],row['r'];pk=primes[k-1];P=prod(primes[:k])
 U=2*(r+3);V=3*r;M=U*(P//(3*r))+V*V
 assert row['M']==M
 f={int(q):e for q,e in row['f'].items()}
 assert prod(q**e for q,e in f.items())==M
 for q in f:prime(q)
 expected=[]
 for d in divisors(f):
  if d*d>M:break
  if (d-V)%U or (M//d-V)%U:continue
  p=(d-V)//U;q=(M//d-V)//U
  if p>pk and q>p:expected.append(d)
 assert [a[0] for a in row['pairs']]==expected
 for d,kind,v in row['pairs']:
  p=(d-V)//U;q=(M//d-V)//U
  a={'p':p,'q':q}[kind];assert 1<v<a and a%v==0
  pairs4+=1
assert 2*(1/3+1/5+1/7+1/11)<2 # Explanatory only: rational bound below.
assert 2*(5*7*11+3*7*11+3*5*11+3*5*7)<2*3*5*7*11
print('PASS:',len(c['rows4']),'four-prime profiles,',pairs4,'eligible divisor pairs excluded')
print('THEOREM: N is the least multiple of3 beyond9 in A327978 with at most4 distinct prime factors.')
