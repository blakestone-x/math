def blocks(o,N,M):
 z=M-o;d=15**z;D=15**(N-o);L=16**N
 def B(j):return 16**j*15**(z-j)
 r=[]
 for t in range(z//2+1):
  for s in [-1]+list(range(2*t,(z+t)//2+1)):
   p=16*(B(t)-d)+(16*B(s) if s>=0 else 0)
   j=240*d+16*(t-15)*B(t)+(16*(s+1)*B(s) if s>=0 else 0)
   r.append((p,j,t,s))
 r.sort()
 def good(a,b):return 0<=a[0]<b[0] and 52*N*N*D*D*b[0]<(L-N*D)*L*(b[0]-a[0])-D*L*max(0,a[1]-b[1])
 groups=[];i=0
 while i<len(r):
  if i+1<len(r) and not good(r[i],r[i+1]):groups.append(r[i:i+2]);i+=2
  else:groups.append(r[i:i+1]);i+=1
 assert all(good(a,b) for A,B in zip(groups,groups[1:]) for a in A for b in B)
 return groups
for N,M in [(86,100),(100,236)]:
 groups=blocks(2,N,M)
 name=f'blocks{N}_{M}';check=f'check{N}_{M}';pre='import RiisUniformBlocksFormal\nopen RiisFiniteProfile RiisUniformBlocks\nnamespace RiisUniformBlockExamples\nset_option maxRecDepth 100000\nset_option maxHeartbeats 4000000\n'
 def shp(a):return '⟨'+str(a[2])+','+('none' if a[3]<0 else 'some '+str(a[3]))+',none⟩'
 out=pre+f'def {name} : List (List Shape) := ['+','.join('['+','.join(shp(a) for a in g)+']' for g in groups)+']\n'
 out+=f'theorem {check} : verifyBlocks {N} {M} 2 {name}=true := by decide\n#print axioms {check}\nend RiisUniformBlockExamples\n'
 open(f'RiisUniformBlocks{N}_{M}.lean','w').write(out)
 print(N,M,len(groups),sum(map(len,groups)),sum(len(g)==2 for g in groups),'PASS exact cross checks')
