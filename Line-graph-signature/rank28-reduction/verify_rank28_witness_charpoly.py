from sympy import Matrix
from collections import Counter
from hashlib import sha256
def polygon(nodes):
 return set(tuple(sorted((v,w))) for v,w in zip(nodes,nodes[1:]+nodes[:1]))
E=polygon(list(range(5))); last=0
for j in range(13):
 a=5+j*9;b=a+4
 E |= polygon(list(range(a,a+4)))|polygon(list(range(b,b+5)))
 E|={(last,a),(a+1,b)};last=b+1
E |= {(last,122)} | polygon(list(range(122,126)))
assert len(E)==153 and len(set(x for e in E for x in e))==126
E=sorted(E); degeneracy=Counter()
for edge in E:
 for v in edge:degeneracy[v]+=1
assert len(degeneracy)==126
A=Matrix(153,153,lambda i,j:int(i!=j and not set(E[i]).isdisjoint(E[j])))
chi=list(map(int,A.charpoly().all_coeffs()))
z=0
while chi[-1]==0:
 z+=1;chi.pop()
def variations(s):
 p=[x>0 for x in s if x]
 return sum(a!=b for a,b in zip(p,p[1:]))
p=variations(chi);n=variations([(-1)**j*x for j,x in enumerate(chi)])
assert p+n==len(chi)-1 and (p,z,n)==(83,1,69)
print('Exact characteristic polynomial audit: positive=83 zero=1 negative=69 signature=14; polynomial SHA-256 '+sha256((','.join(map(str,chi))+'\n').encode()).hexdigest())
