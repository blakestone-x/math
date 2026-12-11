from pathlib import Path
exec(Path(__file__).with_name('bell.py').read_text().split('for d in range')[0])
def vp(n,p):
 if not n:return 10000
 r=0
 while n%p==0:n//=p;r+=1
 return r
for p in [5,7,11]:
 N=p*(p-1)+3
 for s in [1,2,3] if p<11 else [1,2]:
  d=p**s;mod=p**(s+1);a=coefficients(d,N,mod)
  assert vp((a[N]-N)%mod,p)==s-1
  assert all((a[n]-n)%p**(s-1)==0 for n in range(1,N+1))
  print('PASS sharp depth','p',p,'d',d,'witness',N,'valuation',s-1,flush=True)
 for u in [1,2,3]:
  a=coefficients(p*u,N,p)
  for m in range(p):
   n=p*m+3
   assert (a[n]-3-6*u*sum(pow(j,m,p)for j in range(p)))%p==0
  print('PASS pm+3 identity','p',p,'u',u,flush=True)
print('PASS all checks; theorem is analytic, no finite-depth extrapolation')
