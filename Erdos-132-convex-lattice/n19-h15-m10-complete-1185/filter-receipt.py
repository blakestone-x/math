from io import StringIO
from read_ledger import read_ledger
"""Verify analytic before/after accounting against the complete closure table."""
import csv,re,sys
from pathlib import Path
records={int(r[0]):int(r[1]) for r in csv.reader(StringIO(read_ledger(Path('receipts.csv'))))}
found={}
for i,cut,remaining,old,new in re.findall(
        r'^ANALYTIC u(\d+): (\d+) masked by spoke caps; (\d+) retained; cap (\d+)->(\d+)$',
        read_ledger(Path(sys.argv[1])),re.M):
    i,cut,remaining,old,new=map(int,(i,cut,remaining,old,new))
    assert i not in found and records[i]==cut+remaining and 0<=new<=old<=10
    found[i]=(cut,remaining,old,new)
assert set(found)=={i for i,n in records.items() if n>0}
print(len(found),"nonzero types;",sum(records.values()),"raw;",
      sum(v[0] for v in found.values()),"cut;",
      sum(v[1] for v in found.values()),"retained")
