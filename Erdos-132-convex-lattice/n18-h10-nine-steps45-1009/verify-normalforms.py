import sympy as s,itertools,json,time
E=list(itertools.combinations(range(10),2));I={e:i for i,e in enumerate(E)}
x=s.symbols('x1:10');t=s.symbols('t');X=(*x[:7],s.Integer(1),x[8]);records=[]
for step,wi,kind in [(4,1,'golden'),(5,0,'golden'),(4,0,'twenty-e'),(4,5,'twenty-f'),(5,4,'twenty'),(5,18,'twenty-f')]:
 start=time.time();w=json.load(open(f'cm-cone-open-{step}.json'))[wi]
 def rank(a,b):return w[I[tuple(sorted((a,b)))]]
 def key(a,p,b):return(rank(a,b),*sorted((rank(a,p),rank(b,p))))
 keys=sorted({key(a,b,c)for a,b,c in itertools.permutations(range(10),3)});J={k:i for i,k in enumerate(keys)};rows=[]
 def row(terms,c):
  r=[0]*(len(keys)+1)
  for k,a in terms:r[J[k]]+=a
  r[-1]=c;rows.append(r)
 for a,b,c in itertools.combinations(range(10),3):row([(key(a,b,c),1),(key(b,c,a),1),(key(c,a,b),1)],1)
 for p in range(10):
  for a,b,c in itertools.combinations([(p+i)%10 for i in range(1,10)],3):row([(key(a,p,b),1),(key(b,p,c),1),(key(a,p,c),-1)],0)
 R,piv=s.polys.matrices.DomainMatrix.from_Matrix(s.Matrix(rows)).convert_to(s.QQ).rref();R=R.to_Matrix();fixed={}
 for i,j in enumerate(piv):
  assert j<len(keys)
  if not any(R[i,k]for k in range(len(keys))if k!=j):fixed[keys[j]]=R[i,-1]
 if kind=='golden':
  required={(2,5,8):s.Rational(1,6),(5,2,8):s.Rational(1,3),(8,2,5):s.Rational(1,2),(3,6,9):s.Rational(1,6),(6,3,9):s.Rational(1,3),(9,3,6):s.Rational(1,2)}
  sub={x[1]:s.Rational(1,4),x[4]:s.Rational(3,4),x[5]:3*x[2],x[8]:4*x[2]}
  targets=[x[3]**2-s.Rational(11,4)*x[3]+s.Rational(19,16),x[0]-2*x[3]+1,x[2]-x[3]+s.Rational(1,4)]
 else:
  br=7 if kind=='twenty-e' else 6
  required={(2,8,8):s.Rational(1,9),(4,2,2):s.Rational(7,9),(br,2,8):s.Rational(1,3)}
  sub={x[1]:t*t,x[3]:(1-t)**2,x[br-1]:t*t-t+1};z=x[2];c=x[5]if kind=='twenty-e'else x[4];D=x[8];b=t*t-t+1
  targets=[z*z-3*z+b,(2-t)*D-(2*t-1)*z-3+3*t,c-D-(1-t)*z-t+1,x[0]-2*z+c-D+1]
  if kind=='twenty-e':targets+=[x[4]-z-t+t*t]
  if kind=='twenty-f':targets+=[x[6]-D-2*z+b]
 assert all(fixed.get(k)==v for k,v in required.items()),(step,wi,required,fixed)
 def v(a,b):return X[rank(a,b)-1]if a!=b else 0
 P=[]
 for a,b,c,d in itertools.combinations(range(10),4):
  Q=[b,c,d];M=s.Matrix([[v(a,i)+v(a,j)-v(i,j)for j in Q]for i in Q]);P.append(s.expand(M.det().subs(sub)))
 if kind!='golden':P.append(t**3-3*t+1)
 V=tuple(v for v in (*x,t)if any(p.has(v)for p in P))
 G=s.groebner(P,*V,order='grevlex',domain=s.QQ)
 for target in targets:assert G.reduce(target)[1]==0,(step,wi,target)
 print('PASS normal form',step,wi,kind,'seconds',round(time.time()-start,3),flush=True)
 records.append({'step':step,'index':wi,'kind':kind,'required_angles':[(k,str(v))for k,v in required.items()],'basis':[str(p.as_expr())for p in G.polys]})
json.dump(records,open('normalform-receipts.json','w'))
