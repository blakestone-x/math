from itertools import combinations,combinations_with_replacement,product
import json,hashlib,math
P=1009;w=374;q=-w*w%P;z=-w%P
assert pow(w,3,P)==1 and w!=1

def check(base,p):
 def sub(a,b):return ((a[0]-b[0])%p,(a[1]-b[1])%p)
 def det(a,b):return (a[0]*b[1]-a[1]*b[0])%p
 def norm(a):return a[0]*a[1]%p
 def dist(a,b):return norm(sub(a,b))
 old=sorted({dist(a,b)for a,b in combinations(base,2)});k=len(old);assert k in[6,7] and 0 not in old
 OS=set(old);budget=9-k;bb=budget-1
 A=next((A for A in combinations(base,2*bb+3)if all(det(sub(b,a),sub(c,a))for a,b,c in combinations(A,3))),None)
 if A is None:
  assert p==1009 and k==6;A=base[:9]
  assert all(any(det(sub(b,a),sub(c,a))for a,b,c in combinations(T,3))for T in combinations(A,5))
 C=set()
 for a,b,c in combinations(A,3):
  B=sub(b,a);V=sub(c,a);den=det(B,V)
  if den==0:continue
  iv=pow(den,-1,p)
  def solve(r,s,t):
   h=(r-s+norm(b)-norm(a))%p;j=(r-t+norm(c)-norm(a))%p
   return ((B[0]*j-V[0]*h)*iv%p,(h*V[1]-j*B[1])*iv%p)
  C.add(solve(0,0,0))
  for r,s,t in product(old,repeat=3):
   X=solve(r,s,t)
   if dist(X,a)==r and dist(X,b)==s and dist(X,c)==t:C.add(X)
 data=[]
 for X in sorted(C-set(base)):
  ds=[dist(X,b)for b in base];new=set(ds)-OS
  if len(new)<=bb:data.append((X,new,{v:ds.count(v)for v in set(ds)}))
 init={v:sum(dist(a,b)==v for a,b in combinations(base,2))for v in old}
 pair=[[dist(a[0],b[0])for b in data]for a in data];survivors=0
 for ids in combinations_with_replacement(range(len(data)),6):
  bn=set().union(*(data[i][1]for i in ids))
  if len(bn)>bb:continue
  mutual=[pair[i][j]for i,j in combinations(ids,2)]
  if len(bn|(set(mutual)-OS))>budget:continue
  if any(init[v]+sum(data[i][2].get(v,0)for i in ids)+mutual.count(v)<20 for v in old):continue
  if any(sum(data[i][2].get(v,0)for i in ids)+mutual.count(v)<20 for v in bn):continue
  survivors+=1
 return dict(k=k,candidates=len(data),anchorCount=len(A),multisets=math.comb(len(data)+5,6)if data else 0,survivors=survivors,points=[a[0]for a in data])

def cv(a):x,y=a;return((x+q*y)%P,(x+z*y)%P)
known=json.load(open('known321.json'));rows=[]
for r in known:
 x=check([cv(a)for a in r['points']],P);assert x['survivors']==0;rows.append(x)
H=[(a,b)for a in range(-2,3)for b in range(-2,3)if a*a+a*b+b*b in[0,1,3]]
# Every real noncollinear H-triple stays noncollinear modulo 1009.
for a,b,c in combinations(H,3):
 d=(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);assert abs(d)<1009
six=[dict(name='H',**check([cv(a)for a in H],P))]
polys=[]
for n,p,omit,center in[(13,1093,[],False),(12,1009,[],True),(14,1009,[0],False)]+[(15,1021,[0,j],False)for j in range(1,8)]+[(13,1093,[0],True)]:
 r=next(x for x in range(2,p)if pow(x,n,p)==1 and all(pow(x,k,p)!=1 for k in range(1,n)))
 full=[(pow(r,i,p),pow(r,-i,p))for i in range(n)];B=[x for i,x in enumerate(full)if i not in omit]
 if center:B.append((0,0))
 v=check(B,p)
 if len(omit)==0:assert v['survivors']==0;six.append(dict(name='R'+str(n)+('+center'if center else''),**v))
 else:
  if n in[14,15]:
   expected={(0,0)}|{full[i]for i in omit};assert set(v['points'])==expected
   def ds(a,b):return(a[0]-b[0])*(a[1]-b[1])%p
   old={ds(a,b)for a,b in combinations(B,2)};assert 0 not in old and 1 not in old
   assert old=={ds(a,b)for a,b in combinations(full,2)}
   v['actualExtensionCap']=len(expected)
  else:assert v['survivors']==0
  polys.append(dict(n=n,omit=omit,center=center,**v))
summary=dict(rows=len(rows),maxCandidates=max(x['candidates']for x in rows),multisets=sum(x['multisets']for x in rows),survivors=0,countsSha256=hashlib.sha256(json.dumps([r['candidates']for r in rows],separators=(',',':')).encode()).hexdigest(),six=six,polys=polys)
json.dump(summary,open('audit-summary.json','w'),indent=2);print('PASS',summary['rows'],summary['multisets'],summary['countsSha256'])
