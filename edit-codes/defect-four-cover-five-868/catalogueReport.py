"""Summarize completed graph-first edit certificates. All SHA-256 digests use bytes;
the H catalog is lexically sorted to be independent of the covering search order."""
from pathlib import Path
from hashlib import sha256
from ast import literal_eval
import re,sys,collections
dirs=list(map(Path,sys.argv[2:]));mode=sys.argv[1];sums=[0]*12;hist=collections.Counter();nt=0;totaltime=collections.defaultdict(float);rss=0;dig=lambda b:sha256(b).hexdigest()
if mode=='table':
 print('gray-mask degrees labeled role-graphs H-feasible dual-H designs halves ordered-pairs row-maps unphased phases multi-DP-audited')
for d in dirs:
 for m in (d/'graphs').read_text().split():
  f=lambda n:d/(n+'.'+m)
  if not f('W').exists(): continue
  good=f('ok').exists()
  hd=f('H').read_bytes(); sn=f('S').read_bytes(); txt=sn.decode().splitlines()
  h=[int(s) for s in re.findall(r'\d+',f('HL').read_text().splitlines()[0])];s=[int(x) for x in re.findall(r'\d+',txt[-1])]; 
  a=[h[0],h[1],h[2],h[3],s[2],sum(l.startswith(b'DESIGN ') for l in hd.splitlines()),s[0],s[3],s[4],s[5],s[6],int(good)]
  if good:
   assert sorted(hd.splitlines())==sorted(f('AH').read_bytes().splitlines())
   ix=[int(x) for x in re.findall(r'\d+',f('AS').read_text())];assert ix==[s[0],*s[3:]]
  hist.update(dict(literal_eval(f('W').read_text().split('histogram ')[-1].strip())));sums=[u+v for u,v in zip(sums,a)];nt+=1
  if mode=='table':print(m,*a)
  if mode=='manifest':print(m,dig(b''.join(w+b'\n' for w in sorted(hd.splitlines()))),f('sum').read_text().split()[0],dig(sn),dig(f('W').read_bytes()))
  if mode=='witness':print('\n'.join(l for l in txt if l.startswith('CODE '))) if any(l.startswith('CODE ') for l in txt) else None
  for name in ['HL','PL','SL','AHL','APL','ASL']:
   if not f(name).exists():continue
   rt=re.search(r'wall=([.\d]+)s user=([.\d]+)s system=([.\d]+)s maxrss=(\d+)',f(name).read_text())
   if not rt:continue
   key=('audit' if name.startswith('A') else 'primary')
   for j,term in enumerate(['wall','user','sys']):totaltime[key+' '+term]+=float(rt[j+1])
   rss=max(rss,int(rt[4]))
if mode in ('table','status'):
 print('TOTAL',nt,*sums);print('DP histogram of phased arrays:',sorted(hist.items()))
if mode=='status':print('Runtime sums (not elapsed wall time):',dict(totaltime),'peak individual RSS KiB:',rss)
