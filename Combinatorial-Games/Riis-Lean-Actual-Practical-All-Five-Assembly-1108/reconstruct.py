#!/usr/bin/env python3
"""Verify immutable repo archive parts, extract only named exact Lean sources,
and assemble the complete hash-locked local proof closure. No execution of
archive payloads or trust in precompiled objects."""
import hashlib,io,sys,tarfile
from pathlib import Path,PurePosixPath
H=lambda b:hashlib.sha256(b).hexdigest()
base=Path(__file__).resolve().parent
repo=Path(sys.argv[1]).resolve();out=Path(sys.argv[2]).resolve();out.mkdir(parents=True,exist_ok=True)
want={}
for L in (base/'source-SHA256SUMS').read_text().splitlines():
 h,k=L.split('  ',1)
 assert PurePosixPath(k).name==k and k.endswith('.lean') and k not in want
 want[k]=h
parts={}
for L in (base/'dependency-parts.tsv').read_text().splitlines():
 a,h,size,path=L.split('\t');p=repo/path
 assert p.resolve().is_relative_to(repo),path
 b=p.read_bytes();assert len(b)==int(size) and H(b)==h,path
 parts.setdefault(a,[]).append(b)
got=set()
def exact(k,b):
 assert H(b)==want[k],k
 (out/k).write_bytes(b)
 got.add(k)
for L in (base/'dependency-archives.tsv').read_text().splitlines():
 a,h,count,label=L.split('\t')
 assert len(parts[a])==int(count),label
 data=b''.join(parts[a]);assert H(data)==h,label
 with tarfile.open(fileobj=io.BytesIO(data),mode='r:gz') as tar:
  for t in tar:
   k=PurePosixPath(t.name).name
   if k in want:
    assert t.isfile() and t.name in (k,'./'+k),t.name
    exact(k,tar.extractfile(t).read())
for k in ['RiisAllPracticalNormalizedAssemblyFormal.lean','RiisDirectRealLatticeFormal.lean']:
 exact(k,(base/k).read_bytes())
assert got==set(want),(set(want)-got,got-set(want))
modules=(base/'build-order.txt').read_text().splitlines()
assert len(modules)==len(want)==517 and set(m+'.lean' for m in modules)==set(want)
# Check the proposed dependency order itself against exact source imports.
seen=set()
import re
for m in modules:
 for x in re.findall(r'^import\s+(\S+)',(out/(m+'.lean')).read_text(),re.M):
  assert x in seen or x=='Std' or x=='Mathlib' or x.startswith('Mathlib.'),(m,x)
 seen.add(m)
print(f'ALL 517 SOURCE HASHES AND IMPORT ORDER PASS; {sum(len(v) for v in parts.values())} immutable archive parts')
