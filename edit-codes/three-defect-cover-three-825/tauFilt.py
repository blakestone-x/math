import sys
from itertools import combinations
def cover(w):
 E=[]
 for i in range(9):
  for j in range(i):
   d=w[i]^w[j];h=((d|(d>>1))&1365).bit_count()
   if h!=5:E.append((1<<i)|(1<<j))
 for k in range(6):
  for F in combinations(range(9),k):
   c=sum(1<<v for v in F)
   if all(e&c for e in E):return k
 raise ValueError('impossible')
if __name__=='__main__':
 tau=int(sys.argv[1]);n=0;m=0
 for l in sys.stdin:
  if l.startswith('HALF: '):
   w=tuple(map(int,l[6:].split()));n+=1
   if cover(w)==tau:m+=1;print(l,end='')
 print(f'cover {tau}, raw union {n}, retained {m}',file=sys.stderr)
