from math import comb
import json,base64,zlib
import numpy as np
M=64

def trim(a):
 while len(a)>1 and a[-1]%M==0:a.pop()
 return [v%M for v in a]
def add(a,b):return trim([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
def scale(a,t):return trim([v*t for v in a])
def mul(a,b):
 assert min(len(a),len(b))*(M-1)**2 < 2**63
 return trim(np.convolve(np.array(a,dtype=np.int64),np.array(b,dtype=np.int64)).tolist())
def powp(a,n):
 r=[1]
 while n:
  if n&1:r=mul(r,a)
  a=mul(a,a);n//=2
 return r

def plus(f,g):return add(mul(f[0],g[1]),mul(g[0],f[1])),mul(f[1],g[1])
def times(f,g):return mul(f[0],g[0]),mul(f[1],g[1])
def comp(f,g):
 n,d=g
 def hom(a):
  r=[a[-1]];q=[1]
  for v in a[-2::-1]:q=mul(q,d);r=add(mul(r,n),scale(q,v))
  return r
 a,b=map(hom,f);j=len(f[1])-len(f[0])
 if j>0:a=mul(a,powp(d,j))
 if j<0:b=mul(b,powp(d,-j))
 return a,b

def f2(f):
 def bits(p):return sum((t%2)<<i for i,t in enumerate(p))
 def rem(a,b):
  while a and a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
  return a
 def quo(a,b):
  q=0
  while a and a.bit_length()>=b.bit_length():
   k=a.bit_length()-b.bit_length();q^=1<<k;a^=b<<k
  assert not a
  return q
 a,b=map(bits,f);u,v=a,b
 while v:u,v=v,rem(u,v)
 a,b=quo(a,u),quo(b,u)
 return tuple([[int(t>>i&1) for i in range(max(1,t.bit_length()))] for t in (a,b)])
def coeff(f,N,mod):
 a,b=f;assert b[0]%mod==1
 out=[]
 for i in range(N+1):out.append(((a[i] if i<len(a) else 0)-sum(b[j]*out[i-j] for j in range(1,min(i,len(b)-1)+1)))%mod)
 return out

g=([0,1],[1,1]);c=([0,1],[1,2,1]);f=g
records=[]
for r in range(1,6):
 a=comp(f,f);records.append(dict(r=r,G=f,A=a))
 fff=comp(f,comp(f,f));E=plus(plus(([0,1],[1]),times(([0,1],[1]),fff)),(scale(f[0],-1),f[1]))
 assert all(v%(2**r)==0 for v in E[0])
 R=f2(([v//2**r for v in E[0]],E[1]))
 # H=(R+c R(g))/(1+c c(g)), calculated over F2.
 u=f2(plus(R,times(c,comp(R,g))));v=f2(plus(([1],[1]),times(c,comp(c,g))))
 h=f2(times(u,(v[1],v[0])))
 assert f2(plus(plus(h,times(c,comp(h,g))),R))[0]==[0]
 f=plus(f,(scale(h[0],2**r),h[1]));print('LIFT',r,'correction',h,flush=True)
# Include the modulo-64 composition in the exact certificate.
records.append(dict(r=6,G=f,A=comp(f,f)))
for rec in records:
 r=rec['r'];mod=2**r
 for name in ['G','A']:
  vals=coeff(rec[name],512,mod)
  periods=[t for t in range(1,257) if vals[2:512-t]==vals[2+t:512]]
  period=periods[0] if periods else None
  assert period=={'G':[1,6,12,24,48,96],'A':[1,3,12,24,48,96]}[name][r-1]
  if period:
   # finite polynomial congruence certifies ALL coefficients after displayed start.
   n,d=rec[name];q=[1]+[0]*(period-1)+[-1]
   p=vals[:2]+vals[2:2+period]
   # For tail starting at2, numerator=(a0+a1*x)*(1-x^P)+x² block.
   numer=[0]*(period+2)
   numer[0]=vals[0];numer[1]=vals[1]
   for i in range(2,period+2):numer[i]=vals[i]
   numer[period]-=vals[0];numer[period+1]-=vals[1]
   left=add(mul(n,q),scale(mul(d,numer),-1))
   assert all(t%mod==0 for t in left),(r,name,period)
  print('PERIOD',r,name,period,'block',vals[2:2+period] if period else [],flush=True)
with open('certificate64.json.zlib.b64','rb') as o:assert json.loads(zlib.decompress(base64.b64decode(o.read())))==json.loads(json.dumps(records))
print('PASS rational lifts through modulo64, exact all-index period certificates',flush=True)
