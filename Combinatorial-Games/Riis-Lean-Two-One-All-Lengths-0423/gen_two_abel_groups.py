exec(open('gen_two_hybrid_groups.py').read().split("pre='import")[0])
def data3(n):
 rows=m.ranks(n);rr=[x[0] for x in rows];u=F(15**(n-2),16**n);tau=52*n*n*u*u;z=n-2;D=15**z;L=16**n;B=[16**j*15**(z-j) for j in range(z+1)]
 def values(A):
  t,s=A;p=16*(B[t]-D)+(16*B[s] if s>=0 else 0);j=240*D+16*(t-15)*B[t]+(16*(s+1)*B[s] if s>=0 else 0)
  return p,j
 def pref(A,C):
  t,s=A;v,w=C;cum=0;Psum=0
  for j in range(n,0,-1):
   x=(B[j] if j<=v else 0)-(B[j] if j<=t else 0)+(16*B[w] if w==j-1 else 0)-(16*B[s] if s==j-1 else 0)
   cum+=x;Psum+=abs(cum)
  return Psum
 swaps=[];used=set();passed=0
 for j,r in enumerate(rr):
  for k in range(bisect.bisect_left(rr,(1-tau)*r,0,j),j):
   A=rows[k][1:];C=rows[j][1:];Psum=pref(A,C);PA,JA=values(A);PB,JB=values(C)
   if 24*n*D*D*Psum<L*((PB-PA)*(L+PA)+(JB-JA)*D):
    passed+=1;continue
   assert j==k+1 and k not in used and j not in used,(n,k,j)
   used|={k,j};swaps.append('('+shp(A)+','+shp(C)+')')
 return [shp(x[1:]) for x in reversed(rows)],swaps,passed
pre='import RiisFiniteAbelFormal\nopen RiisFiniteProfile RiisFiniteVerifier RiisFiniteAbel RiisUnequal RiisProfile RiisP16Normalization\nnamespace RiisTwoFiniteAbel\nset_option maxRecDepth 100000\nset_option maxHeartbeats 4000000\n'
groups=[];output=[];lengths=[];total=0;allpassed=allswaps=allrows=0
for n in range(28,84):
 rows,swaps,passed=data3(n)
 w=[f'def rows{n} : List Shape := ['+','.join(rows)+']',f'def swaps{n} : List (Shape×Shape) := ['+','.join(swaps)+']']
 w.append(f'theorem check{n} : verifyFiniteExcept {n} {n} 2 rows{n} [] swaps{n}=true := by decide +kernel')
 w.append(f'theorem noTriangle{n} (a b c : Bits) (HA : ones a {n}=2) (HB : ones b {n}=2) (HC : ones c {n}=2) : ¬(1/2 < W p {n} {n} a b ∧ 1/2 < W p {n} {n} b c ∧ 1/2 < W p {n} {n} c a) := finite_no_triangle_except {n} {n} 2 rows{n} [] swaps{n} (by omega) (Or.inl rfl) check{n} a b c HA HB HC')
 w.append(f'#print axioms noTriangle{n}')
 if total and total+len(rows)>2500:
  name=f'RiisTwoAbelGroup{len(groups)}'
  open(name+'.lean','w').write(pre+'\n'.join(output)+'\nend RiisTwoFiniteAbel\n')
  groups.append((name,lengths));print(name,lengths[0],lengths[-1],total,flush=True)
  output=[];lengths=[];total=0
 output.extend(w);lengths.append(n);total+=len(rows)
 allrows+=len(rows);allswaps+=len(swaps);allpassed+=passed
if output:
 name=f'RiisTwoAbelGroup{len(groups)}'
 open(name+'.lean','w').write(pre+'\n'.join(output)+'\nend RiisTwoFiniteAbel\n')
 groups.append((name,lengths));print(name,lengths[0],lengths[-1],total)
print('PASS',allrows,allpassed,allswaps)
open('riis_two_abel_groups.txt','w').write('\n'.join(g[0] for g in groups)+'\n')
