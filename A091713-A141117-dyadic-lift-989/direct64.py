"""Independent coefficientwise fixed-point iteration, no rational-function routines."""
import json,base64,zlib
from pathlib import Path
N=128;mod=64

def conv(a,b):
 c=[0]*(N+1)
 for i,u in enumerate(a):
  if u:
   for j in range(min(N-i,len(b)-1)+1):c[i+j]=(c[i+j]+u*b[j])%mod
 return c

def comp(a,b):
 v=[0]*(N+1)
 for u in reversed(a):
  v=conv(v,b);v[0]=(v[0]+u)%mod
 return v

G=[0,1]+[0]*(N-1)
for k in range(N):
 T=comp(G,comp(G,G)); H=[0,1]+T[1:N]
 if H==G:break
 G=H
else:raise AssertionError('not stabilized')
A=comp(G,G)
r=json.loads(zlib.decompress(base64.b64decode(Path('certificate64.json.zlib.b64').read_bytes())))[-1]
def coeff(f):
 n,d=f;o=[]
 for i in range(N+1):o.append(((n[i] if i<len(n) else 0)-sum(d[j]*o[i-j] for j in range(1,min(i,len(d)-1)+1)))%mod)
 return o
assert coeff(r['G'])==G and coeff(r['A'])==A
original=[1,2,8,46,330,2756,25782,263866,2909092,34181138,424730866,5549236120,75895955810,1082808876274,16069706031016,247501424330182,3948322598675930,65130737179097436,1109339652229852966,19484430449616724234,352494529823563125780,6561473909742778098730]
assert A[1:23]==[t%64 for t in original]
print('PASS independent fixed-point iteration through degree',N,'and all 22 displayed OEIS terms modulo64')
