from verify49 import *
import re
text=Path('paper49.md').read_text().split('```')[1].strip().splitlines()
rows=[tuple(map(int,r.split())) for r in text]
assert len(rows)==47
assert [set(x) for x in rows]==[set(x) for x in cosets if len(x)==6]
hand=Path('hand49.md').read_text()
table=[r for r in hand.splitlines() if r.startswith('| ') and r[2].isnumeric()]
assert len(table)==23
for t,row in zip(cosets[:23],table):
 cols=[s.strip() for s in row.split('|')[1:-1]]
 a,b,m=map(int,cols[:3]); sets=[]
 for col in cols[3:]:
  if not col:continue
  s,c,z=re.match(r'\$([EO])_(\d):(\d)\$',col).groups()
  l={i for i,(p,r,d) in enumerate(G) if c==str(d) and parity(p)==(s=='O') and p[a]==b and (r[0]-m*((p[0]^p[1])-1)-int(z))%3==0}
  assert len(l)==3
  sets+=list(l)
 assert set(sets)==set(t)
for s,d in zip(cosets[23:-1],hand.split('```')[1].split()):
 x,y=s[0],s[3]
 assert comp(inverse(G[x][0]),G[y][0])==tuple(map(int,d))
W=[[[0]*4 for _ in range(4)] for _ in range(8)]
for t in cosets[:23]:
 a,b=next((j,G[t[0]][0][j]) for j in range(4) if len(set(G[x][0][j] for x in t))==1)
 for l in set(parity(G[x][0])*4+G[x][2] for x in t):
  W[l][a][b]+=1
for i,t in enumerate(W):
 print(i,' '.join(''.join(map(str,r)) for r in t))
