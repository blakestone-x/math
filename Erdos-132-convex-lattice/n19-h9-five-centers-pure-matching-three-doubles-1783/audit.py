from itertools import combinations, product
def ok(a,b,n): return sum(u==v for u,v in zip(a,b))<=n
L=list(combinations(range(1,8),5))
M=list(combinations(range(1,8),6))
for lis,ob,agr,num in [(L,4,1,0),(M,3,2,0),(M,2,1,3)]:
 q=[r for r in combinations(lis,ob)if all(ok(a,b,agr)for a,b in combinations(r,2))]
 print(ob,len(lis[0]),agr,len(q),q)
 assert len(q)==num
 if num:assert all(any(t[:5]==(1,2,3,4,5)for t in r)for r in q)
for N in [9,10]:
 q=[n for n in product(range(7),repeat=5)if sum(n)==N-4 and sum(n[:2])<=sum(n[-2:]) and all(sum(b[:2])>=N-7+bool(b[1])for b in (n,n[::-1]))]
 print(N,q)
 assert len(q)==(5 if N==9 else 1)
 assert all(n[:2]==(N-7,0)and (n[2]==0 or n==(2,0,1,0,2)) for n in q)
q=[(a,b,c)for a,b,c in product(M,M,L)if ok(a,b,1) and all(u>v for u,v in zip(a[1:],c)) and ok(b[1:],c,1)]
print(len(q),sorted(set(c[:3]for _,_,c in q)))
assert len(q)==11 and all(c[:3]==(1,2,3)for _,_,c in q)
