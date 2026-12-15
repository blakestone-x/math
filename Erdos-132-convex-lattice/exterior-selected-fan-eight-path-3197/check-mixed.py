#!/usr/bin/env python3
"""Check a complete mixed cover or verify that precisely the reserved roots are missing."""
from pathlib import Path
from importlib.util import spec_from_file_location,module_from_spec
import argparse, hashlib
P=argparse.ArgumentParser()
P.add_argument('v2',nargs='+')
P.add_argument('--v3',nargs='*',default=[])
P.add_argument('--partial',action='store_true')
Q=P.parse_args()
R=[120323,120324,120325,120326,120456,120457]
N=147004
def fail(s): raise SystemExit(s)
expected=set(R); present=set()
records=[]; w0=None
for src,names in (('v2',Q.v2),('v3',Q.v3)):
 for name in names:
  p=Path(name)
  lines=p.read_text().splitlines()
  h=lines[-1].split()
  if len(h)!=28 or h[:4]!=['tenth-band','128','335','range']:
   fail(name+' invalid indexed band')
  a,b=map(int,h[4:6])
  if not (0<=a<b<=N) or h[6:16]!=['words','149226','kept','6604','roots',str(N),'examined',str(b-a),'depth',h[15]] or h[16:18]!=['open','0']:
   fail(name+' invalid summary')
  if src=='v2' and any(a<=r<b for r in R):fail(name+' v2 overlaps reserved root')
  if src=='v3':
   if b!=a+1 or a not in expected or a in present:fail(name+' invalid v3 singleton')
   present.add(a)
  w=[s for s in lines[:-1] if s.startswith('w ')]
  if len(w)!=6604:fail(name+' incomplete word stream')
  if w0 is None:w0=w
  if w!=w0:fail(name+' word mismatch')
  rows=[s for s in lines[:-1] if s.startswith('r ')]
  sums=[0]*5
  if len(rows)!=b-a:fail(name+' wrong root count')
  for i,row in enumerate(rows,a):
   q=row.split()
   if len(q)!=10 or int(q[1])!=i or int(q[4])!=0:fail(name+' invalid root')
   for j in range(5):sums[j]+=int(q[5+j])
  if sums!=list(map(int,h[19:28:2])):
   fail(name+' totals mismatch')
  records.append((a,b,src,name,rows))
if not Q.partial and present!=expected:fail('required v3 open roots: '+str(sorted(expected-present)))
missing=expected-present
records.sort()
c=0; sha=hashlib.sha256()
for a,b,src,name,rows in records:
 while c in missing:c+=1
 if c!=a:fail(f'{name} overlap/gap {c} != {a}')
 c=b
 for s in rows:sha.update((s+'\n').encode())
if c!=N:fail('short stream')
print('covered',N-len(missing),'reserved-missing',sorted(missing))
print('word-sha256',hashlib.sha256(('\n'.join(w0)+'\n').encode()).hexdigest())
print('raw-root-sha256',sha.hexdigest())
