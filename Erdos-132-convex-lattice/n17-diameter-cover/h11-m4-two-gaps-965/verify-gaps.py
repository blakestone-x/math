from input import *
from itertools import combinations
out={}
for u in solve(4):
 A=set(z for e in u for z in e);I=sorted(set(range(11))-A);assert len(I)==3
 gaps=tuple(sorted((I[(j+1)%3]-I[j])%11 for j in range(3)))
 v=sorted(A);M=set(edge(v[j],v[j+4]) for j in range(4));assert M==set(u)
 assert gaps not in out
 out[gaps]=masks(u,6)
print(sorted(out.items()));assert len(out)==10 and sum(out.values())==106539
assert [out[1,3,7],out[3,3,5]]==[9114,12416]