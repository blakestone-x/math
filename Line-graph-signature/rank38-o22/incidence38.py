"""Direct top-seven incidence certificates for every pinned ordinary seed."""
from pathlib import Path
import hashlib,tempfile,sys
root=Path(__file__).resolve().parent
def read(file,h):
 x=(root/file).read_bytes();assert hashlib.sha256(x).hexdigest()==h,file
 return x.decode().splitlines()
g=read('full38-geometry.tsv','2a694a30cac82d75cab3381fdc4f5ad67916225f3b1f51cde18c107d54038073')
c=read('full38-counts.tsv','bc5b80e83cd07ea98bdbed791dedea3b6ab9cb24933a796f36f895a888424888')
assert len(g)==len(c)==385
gaps=[]
print('seed\thex\tmax_top7\tneed\tgap\ttop7_edge_indices')
for i,(gt,ct) in enumerate(zip(g,c)):
 j,hh,bb,nn=map(int,ct.split());assert j==i and bb==0 and nn==0
 k,x=gt.split();assert int(k)==i
 H=[int(h,16) for h in x.split(',')]
 assert len(H)==len(set(H))==hh and all(v.bit_count()==6 and v>>33==0 for v in H)
 d=[sum(1 for h in H if h>>e&1) for e in range(33)]
 ix=sorted(range(33),key=lambda e:(-d[e],e))[:7]
 hi=sum(d[e] for e in ix);low=3*hh
 assert hi<low
 gaps.append((low-hi,i))
 print(f'{i}\t{hh}\t{hi}\t{low}\t{low-hi}\t'+','.join(map(str,ix)))
print('smallest gap',min(gaps),'; tightest seeds',[i for g,i in gaps if g==min(gaps)[0]],file=sys.stderr)
