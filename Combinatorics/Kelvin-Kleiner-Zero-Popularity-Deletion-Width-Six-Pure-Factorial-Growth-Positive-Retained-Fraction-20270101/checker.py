from itertools import permutations, product
from collections import Counter

def signs(p): return ''.join('1' if a<b else '0' for a,b in zip(p,p[1:]))
def A(s):return all(t not in s for t in ('00','010','1111'))
def B(s):return A(''.join('1' if c=='0' else '0' for c in s))
def st(p):return tuple(sorted(p).index(i)+1 for i in p)
for m,P in [(6,(2,1,3,6,5,4)),(7,(2,1,3,4,7,6,5))]:
 S=list(permutations(range(1,m+1)))
 a=[p for p in S if A(signs(p))]; b=[p for p in S if B(signs(p))]
 a_pre=set(st(p[:-1]) for p in a); a_suf=set(st(p[1:]) for p in a)
 b_pre=set(st(p[:-1]) for p in b); b_suf=set(st(p[1:]) for p in b)
 assert a_pre==a_suf and b_pre==b_suf and not a_pre&b_pre
 assert st(P[:-1]) in a_pre and st(P[:-1]) not in b_pre
 assert st(P[1:]) not in a_pre|b_pre|{st(P[:-1])}
 for p in a_pre: assert '11' in signs(p) and '00' not in signs(p)
 print('m=',m,'A=',len(a),'B=',len(b),'A_states=',len(a_pre),'B_states=',len(b_pre),'P_sign=',signs(P),'P_prefix=',st(P[:-1]),'P_suffix=',st(P[1:]))
 # test exact full permutation decomposition at length m+2, plus complement equal counts
 ac=bc=ec=0
 for p in permutations(range(1,m+3)):
  w=[st(p[i:i+m]) for i in range(3)]
  C=['A' if A(signs(x)) else 'B' if B(signs(x)) else 'P' if x==P else '?' for x in w]
  if '?' not in C:
   assert C in [['A']*3,['B']*3,['A','A','P']]
   ac+=C==['A']*3;bc+=C==['B']*3;ec+=C==['A','A','P']
 assert ac==bc>0 and ec>0
 print('  length',m+2,'counts',ac,bc,ec,'enumerated',len(list(permutations(range(1,m+3)))))
# exact automaton walks by state count; least primitive positive power
E={0:{1},1:{2},2:{0,3},3:{0}}
R={i:{i} for i in E}
for length in range(1,30):
 R={i:{z for j in R[i] for z in E[j]} for i in E}
 if all(len(v)==4 for v in R.values()):
  print('first strictly positive state power',length,R); break
else: raise AssertionError
# independent finite sign-language consistency: compare automaton accepted with forbidden subword criterion
for L in range(1,15):
 for s in map(''.join,product('01',repeat=L)):
  r=set(E)
  for c in s:r={z for j in r for z in E[j] if (z==0)==(c=='0')}
  assert bool(r)==A(s)
print('all sign strings lengths 1..14 checked',sum(2**j for j in range(1,15)))
