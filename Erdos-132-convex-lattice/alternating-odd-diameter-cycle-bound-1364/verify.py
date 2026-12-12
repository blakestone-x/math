from itertools import combinations
def check(gaps):
 k=len(gaps);h=sum(gaps)+k;r=k//2
 A=[];i=0
 for z in gaps:A.append(i);i+=z+1
 p=lambda a,b:tuple(sorted((a,b)))
 G={p(a,A[(i+r)%k]) for i,a in enumerate(A)}
 def legal(e,f):
  if set(e)&set(f):return True
  a,b,c,d=sorted(e+f);D={p(a,c),p(b,d)}
  return e in D or D<=G
 actual={e for e in combinations(range(h),2) if e not in G and all(legal(e,f) for f in G)}
 three={p(a,A[(i+3*r)%k]) for i,a in enumerate(A)}
 opposite={p(a,(A[(i+r)%k]+j)%h) for i,a in enumerate(A) for j in range(1,gaps[(i+r)%k]+1)}
 assert actual==three|opposite and not three&opposite and len(opposite)==h-k
 return len(opposite)
count=0
for k in range(5,24,2):
 for gaps in ([1]*k,[i%3 for i in range(k)],[2]+[0]*(k-1),[2+(i*i)%4 for i in range(k)]):
  check(gaps);count+=1
print('PASS:',count,'labeled examples at odd k=5 through 23, including empty gaps and multiple strict inactive vertices per gap.')
