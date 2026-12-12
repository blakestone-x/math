from pathlib import Path
from hashlib import sha256
from re import findall
import sys
d=Path(sys.argv[1]);names=['K1,4','triangle with pendant','fork tree','K1,3 + K2','K3 + K2','C4','P5','P4 + K2','2P3','P3 + 2K2','4K2']; sums=[0]*10
print('mask\ttopology\tdegree vectors\trole graphs\tH feasible\tdual shapes\tH designs\tgeodesic halves\tordered pairs\trow maps\tunphased\tphases')
for m,nm in zip((d/'graphs').read_text().split(),names):
 h=list(map(int,findall(r'\d+', (d/('HL.'+m)).read_text().splitlines()[0])));s=list(map(int,findall(r'\d+', (d/('S.'+m)).read_text().splitlines()[-1])));a=list(map(int,findall(r'\d+', (d/('AS.'+m)).read_text().strip())))
 assert a==[s[0],s[3],s[4],s[5],s[6]]
 nh=sum(l.startswith('DESIGN ') for l in (d/('H.'+m)).read_text().splitlines());lines=[h[0],h[2],h[3],s[2],nh,s[0],s[3],s[4],s[5],s[6]];sums=[u+v for u,v in zip(sums,lines)];print(m,nm,*lines,sep='\t')
print('TOTAL','all',*sums,sep='\t')
assert sums==[694,4884496,20029,175,333,557105,1783109094,2904980590,70142,34]
