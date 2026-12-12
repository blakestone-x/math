"""Extract complete same-attempt receipts, proving every terminal chunk was fresh."""
import csv,re,sys
from collections import Counter
from pathlib import Path
source=Path(sys.argv[1]); out=Path(sys.argv[2])
all_expected=set(); all_results={}; all_analytic={}; ledger=[]
for k in range(6):
    prefix=f'new0734-{k}'
    S=set(map(int,(source/(prefix+'.ids')).read_text().split(',')))
    assert not all_expected&S
    all_expected |= S
    assert not (source/(prefix+'-errors.txt')).read_text().strip()
    log=(source/(prefix+'.txt')).read_text()
    assert log.splitlines()[-1]==f'PASS all {len(S)} diameter types in h14-m6-active8'
    P={}; F={}; Z=set(); A={}; Q={}
    for line in log.splitlines():
        if M:=re.fullmatch(r'PASS u(\d+): (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9',line):
            i,*nums=map(int,M.groups()); assert i not in P
            P[i]=nums
        elif M:=re.fullmatch(r'PASS u(\d+) forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs',line):
            i,*nums=map(int,M.groups()); assert i not in F and i in P
            F[i]=nums
        elif M:=re.fullmatch(r'PASS u(\d+): zero masks \(before grouped propagation\)',line):
            i=int(M[1]); assert i not in Z
            Z.add(i)
        elif M:=re.fullmatch(r'ANALYTIC u(\d+): (\d+) masked by spoke caps; (\d+) retained; cap (\d+)->(\d+)',line):
            i=int(M[1]); assert i not in A
            A[i]=line
        elif M:=re.fullmatch(r'CHECKPOINT u(\d+) (\d+)/(\d+) terminals',line):
            i,a,b=map(int,M.groups()); assert i in P and i not in F
            Q.setdefault(i,[]).append((a,b))
        elif M:=re.fullmatch(r'PASS (\d+) individual exclusions; exact witness ledger SHA-256: ([0-9a-f]{64})',line):
            ledger.append((k,int(M[1]),M[2]))
        else:
            assert line==f'PASS all {len(S)} diameter types in h14-m6-active8',line
    assert P.keys()==A.keys()==F.keys() and set(P)|Z==S and not set(P)&Z
    assert set(Q)<=(set(P))
    assert all(Q.get(i,[])==[(min(j,nums[0]),nums[0]) for j in range(512,nums[0]+512,512)] for i,nums in F.items())
    for i in P:
        raw,group,rows,term,cy=P[i]; first,v1,retry,v2=F[i]
        assert raw>0 and cy+first==term and retry<=first and term<=rows
        all_results[i]=(raw,group,rows,term,cy,first,v1,retry,v2,len(Q.get(i,[])))
    for i in Z: all_results[i]=(0,)*10
    all_analytic.update(A)
    assert ledger[-1][:2]==(k,sum(nums[-1] for nums in P.values()))
assert len(all_results)==len(all_expected)==3485 and len(ledger)==6
with (out/'receipts.csv').open('w',newline='') as f:
    csv.writer(f,lineterminator='\n').writerows((i,*nums[:9]) for i,nums in sorted(all_results.items()))
(out/'analytic.txt').write_text(''.join(v+'\n' for i,v in sorted(all_analytic.items())))
T=list(map(sum,zip(*all_results.values())))
print('all raw, groups, rows, terminals, C9, first, visits, retry, retry visits, fresh chunks:',T)
print('chunk freshness: same-attempt CKPT for every terminal chunk, no cache hits')
print('C9 witness ledgers:')
for r in ledger: print(*r)
