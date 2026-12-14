import sys,time
from itertools import combinations,product
from multiprocessing import Pool
import json,gzip,base64,hashlib
from functools import lru_cache
from math import isqrt
import numpy as np
from scipy.optimize import minimize
N=10
F=10**6
words=[]
for z in combinations(range(N),4):
  a=tuple(int(i in z) for i in range(N))
  if a!=min(tuple(a[j:]+a[:j]) for j in range(N)):continue
  b=a[::-1]
  if a>min(tuple(b[j:]+b[:j]) for j in range(N)):continue
  words.append(a)
pairlist=list(combinations(range(N),2))
pairnum={e:i for i,e in enumerate(pairlist)}
@lru_cache(None)
def triang(i,j):
  if j-i<=1:return ((),)
  return tuple(tuple(set(a)|set(b)|{(i,j),(i,k),(k,j)})
              for k in range(i+1,j)
              for a in triang(i,k)
              for b in triang(k,j))
Gs=triang(0,N-1)
letters=[]
for es in Gs:
    letters.append(sum(1<<pairnum[e] for e in es))
assert len(set(letters))==1430
norm=np.array([[0,-1],[1,0],[0,1],[-1,0]])
def prep(h,word):
    ang=np.arange(h)*2*np.pi/h
    D=np.c_[np.cos(ang),np.sin(ang)]
    T=np.c_[-np.sin(ang),np.cos(ang)]
    V=[]
    for i in range(h):
      j=(i+1)%h
      M=np.zeros((2,h))
      M[:,[i,j]]=np.linalg.inv(D[[i,j]])
      V.append(M)
    V=np.array(V)
    L=np.array([T[i]@(V[i]-V[i-1]) for i in range(h)])
    assert np.max(np.abs(L-L.T))<1e-10
    normalnum=[3*h//4,0,h//4,h//2]
    BLO=np.c_[np.kron(np.eye(N),L),np.zeros((N*h,4))]
    q=0; pairs=[];rows=[]
    dim=N*h+4
    for i,k in enumerate(word):
      for j in range(k+1): pairs.append((i,(q+j)%4))
      q=(q+k)%4
    for i,j in pairs:
      X=np.zeros(dim);X[h*N+j]=1;X[h*i+normalnum[j]]=-1;rows.append(X)
    base=np.r_[np.array(rows),BLO]
    return L,V,base,pairs
def hull(a):
    a=sorted(set(map(tuple,a)))
    if len(a)<3:return a
    def cr(u,v,w):return (v[0]-u[0])*(w[1]-u[1])-(v[1]-u[1])*(w[0]-u[0])
    h=[]
    for x in a:
       while len(h)>1 and cr(h[-2],h[-1],x)<=0:h.pop()
       h.append(x)
    lo=len(h)
    for x in a[-2::-1]:
       while len(h)>lo and cr(h[-2],h[-1],x)<=0:h.pop()
       h.append(x)
    return h[:-1]
def intcert(B,pairs):
    SS=[abs(sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(A,A[1:]+A[:1]))) for A in B]
    W=[max(a[1]*sg if n in (0,2) else a[0]*sg for i,j in pairs if j==n for a in B[i]) for n,sg in enumerate((-1,1,1,-1))]
    val=sum(isqrt(s//5) for s in SS)-sum(W)
    comp=0
    for u,(i,j) in enumerate(pairlist):
       if all((a[0]-b[0])**2+(a[1]-b[1])**2<=F*F for a,b in product(B[i],B[j])):
          comp|=1<<u
    return val,comp
def opt(es,h,word,data):
    L,V,base,pairs=data
    d=N*h+4
    contacts=[]
    for i,j in es:
      for k in range(h):
        X=np.zeros(d);X[h*i+k]=-1;X[h*j+(k+h//2)%h]=-1;contacts.append(X)
    C=np.r_[base,np.array(contacts)]
    off=np.r_[np.zeros(len(base)),np.repeat(np.cos(np.pi/h),len(contacts))]
    def fa(p):
      ss=p[:N*h].reshape(N,h); lens=ss@L.T; arr=(ss*lens).sum(1)/2
      return arr, lens
    def ff(p):
      a,_=fa(p)
      return p[h*N:].sum()-2*np.sqrt(.1)*np.sqrt(np.maximum(1e-10,a)).sum()
    def df(p):
      a,v=fa(p)
      r=np.ones(d);r[:N*h]=(-np.sqrt(.1/np.maximum(1e-10,a))[:,None]*v).reshape(-1)
      return r
    p=np.full(d,.45); bo=[(.45,.45) if j in (0,h//4) else (None,None) for j in range(d)]
    r=minimize(ff,p,jac=df,bounds=bo,constraints=[{'type':'ineq','fun':lambda p:C@p+off,'jac':lambda p:C}],method='SLSQP',options={'maxiter':180,'ftol':2e-8})
    if not np.all(np.isfinite(r.x)):return -1,0,None
    a=np.einsum("ih,kvh->ikv",r.x[:N*h].reshape(N,h),V)
    val=-r.fun
    sc=min(.99996,4.2301/val) if val>0 else 1
    B=[hull(A) for A in np.rint(a*sc*F).astype(int).tolist()]
    value,mask=intcert(B,pairs)
    return value,mask,B

def mask_ps(word):
  ans=[]
  for d in [1,-1]:
    for q in range(N):
      p=[(d*i+q)%N for i in range(N)]
      if all(word[i]==word[p[i]] for i in range(N)):
        ans.append([pairnum[tuple(sorted((p[i],p[j])))] for i,j in pairlist])
  return ans
def normmask(mask,ps):
  a=[j for j in range(len(pairlist)) if (mask>>j)&1]
  return min(sum(1<<p[j] for j in a) for p in ps)
def solve(one):
  word=words[one]; ps=mask_ps(word)
  data={h:prep(h,word) for h in [8,12,16,20,24]}
  rem=[k for k,L in enumerate(letters) if normmask(L,ps)==L]
  orig=len(rem);fails=[];tries=0;pool=[]; minval=99999999
  start=time.time()
  while rem:
    j=rem[-1]; best=(-10**9,0)
    for h in [8,12,16,20,24]:
      val,mask,B=opt(tuple(sorted(Gs[j])),h,word,data[h])
      if val>best[0]:best=(val,h)
      if val>=4230000 and letters[j]&mask==letters[j]:
        rem=[k for k in rem if letters[k]&mask!=letters[k]]
        pool.append(B)
        minval=min(minval,val)
        break
    else:
      rem.pop();fails.append((j,best))
    tries+=1
    if tries%200==0:
       print('progress',one,tries,len(rem),len(fails),round(time.time()-start,1),flush=True)
  payload=json.dumps([list(word),pool],separators=(',',':')).encode()
  gz=gzip.compress(payload,compresslevel=7,mtime=0)
  enc=base64.b64encode(gz).decode()
  return one,orig,tries,fails,len(pool),minval,round(time.time()-start,2),hashlib.sha256(payload).hexdigest(),hashlib.sha256(gz).hexdigest(),enc
results={}
with Pool(4) as pp:
  for row in pp.imap_unordered(solve,range(len(words))):
    one,orig,tries,fails,n,minval,sec,shaj,shag,enc=row
    results[one]=enc
    print('done',one,orig,tries,len(fails),n,minval,sec,shaj,shag,len(enc),fails[:25],flush=True)
print("ready",len(results),flush=True)
for st in sys.stdin:
  fields=st.strip().split()
  if not fields:continue
  if fields[0]=='STOP':break
  if fields[0]=='GET':
    n,a,b=map(int,fields[1:])
    val=results[n][a:b]
    print('CHUNK',n,a,b,len(val),flush=True)
    print(val,flush=True)
