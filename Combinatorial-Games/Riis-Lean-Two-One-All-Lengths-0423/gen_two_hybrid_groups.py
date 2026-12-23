import importlib.util,bisect
from fractions import Fraction as F
sp=importlib.util.spec_from_file_location('m','../publication-batch-0043/work/riis-rational-mean-injectivity-p16-two-one-checker-games-0042.py')
m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
def shp(A):
 t,s=A
 return '⟨'+str(t)+','+('none' if s<0 else 'some '+str(s))+',none⟩'
def ints(A):return '['+','.join(map(str,A))+']'
def data(n):
 rows=m.ranks(n);rr=[x[0] for x in rows];u=F(15**(n-2),16**n);tau=52*n*n*u*u;z=n-2;D=15**z;B=[16**j*15**(z-j) for j in range(z+1)]
 def vals(A,C):
  t,s=A;v,w=C;cum=0;pp=True;S=0
  for j in range(z+1,0,-1):
   x=(B[j] if j<=v else 0)-(B[j] if j<=t else 0)+(16*B[w] if w==j-1 else 0)-(16*B[s] if s==j-1 else 0)
   cum+=x;S+=abs(x)
   if cum<0:pp=False
  return pp and cum>0,S
 cases=[]
 for j,r in enumerate(rr):
  for k in range(bisect.bisect_left(rr,(1-tau)*r,0,j),j):
   pp,S=vals(rows[k][1:],rows[j][1:])
   if not pp and rr[j]-rr[k]<=25*n*n*u*u*F(S,D):cases.append((k,j))
 swaps=[(202,203),(219,220),(235,236)] if n==61 else []
 assert all(p in cases for p in swaps)
 used=set(a for p in swaps for a in p);rem=[]
 for a,b in cases:
  if (a,b) in swaps:continue
  if b==a+1 and a not in used and b not in used:used|={a,b};swaps.append((a,b))
  else:rem.append((a,b))
 ell=max(n,48);m.BITS=4*ell;m.D=1<<m.BITS;m.polynomial.cache_clear()
 certs=[]
 for k,j in rem:
  a=rows[k][1:];b=rows[j][1:]
  P,Q=m.polynomial(m.prof(n,*a)),m.polynomial(m.prof(n,*b))[::-1]
  R,T=m.propose(P,Q)
  f,e=m.certified(m.prof(n,*a),m.prof(n,*b));assert f>e,(n,a,b)
  certs.append('⟨'+shp(a)+','+shp(b)+','+ints(T)+','+ints(R)+'⟩')
 return ell,[shp(x[1:]) for x in reversed(rows)],certs,['('+shp(rows[k][1:])+','+shp(rows[j][1:])+')' for k,j in swaps]
pre='import RiisFiniteHybridFormal\nopen RiisFiniteProfile RiisFiniteVerifier RiisFiniteHybrid RiisUnequal RiisProfile RiisP16Normalization\nnamespace RiisTwoFiniteHybrid\nset_option maxRecDepth 100000\nset_option maxHeartbeats 4000000\n'
for n in range(14,86):
 ell,rows,certs,swaps=data(n)
 out=[pre,f'def rows{n} : List Shape := ['+','.join(rows)+']',f'def cert{n} : List Cert := ['+','.join(certs)+']',f'def swaps{n} : List (Shape×Shape) := ['+','.join(swaps)+']']
 out.append(f'theorem check{n} : verifyFiniteExcept {ell} {n} 2 rows{n} cert{n} swaps{n}=true := by decide')
 out.append(f'theorem noTriangle{n} (a b c : Bits) (HA : ones a {n}=2) (HB : ones b {n}=2) (HC : ones c {n}=2) : ¬(1/2 < W p {n} {n} a b ∧ 1/2 < W p {n} {n} b c ∧ 1/2 < W p {n} {n} c a) := finite_no_triangle_except {ell} {n} 2 rows{n} cert{n} swaps{n} (by omega) (Or.inl rfl) check{n} a b c HA HB HC')
 out.append(f'#print axioms noTriangle{n}')
 open(f'RiisTwoHybrid{n}.lean','w').write('\n'.join(out)+'\nend RiisTwoFiniteHybrid\n')
 print(n,len(rows),len(certs),len(swaps),flush=True)
