"""Replay from a checkout of the 957 review commit."""
from pathlib import Path
import json
import subprocess
import tempfile
from hull_ranks import check

here=Path(__file__).resolve().parent
pinned=here.parent/'h9-m8-path-only-955'
receipt=json.loads((here/'receipt.json').read_text())

def run(p, *args, positive=False):
    r=subprocess.run(['node',str(p),*map(str,args)],capture_output=True,text=True,check=False)
    if r.returncode != int(positive):
        raise RuntimeError(f'Unexpected exit {r.returncode}: {r.stderr}')
    lines=r.stdout.splitlines()
    def load(key):
        return json.loads([s[len(key)+1:] for s in lines if s.startswith(key+' ')][-1])
    return int(lines[0].split()[1]),lines[1],load('FINAL'),load('terminal'),[json.loads(x[8:]) for x in lines if x.startswith('REMAINS ')],[x for x in lines if x.startswith('WIT ')]

def all_rank_sectors():
    for row in receipt['rows']:
        k=row[0]
        db,mixed,final,terminal,marks,witness=run(pinned/'verify-m8.cjs',8,k,positive=k==4)
        v=final['totals']
        got=[k,db,*v[:5],terminal['core'],terminal['reject'],terminal['pass'],v[5]]
        assert got==row, (k,got,row)
        if k==4:
            assert len(witness)==1
            st, found=json.loads(witness[0][4:])
            assert st[0]==189 and len(found)==1
            assert found[0][0]==226 and found[0][1]==receipt['k4only']['P']
        print('main',k,'ok',flush=True)

def expanded():
    source=(pinned/'verify-m8.cjs').read_text()
    for start,end in [
       ('max=Math.max(max,k);if(terminalPass<=128)','if(true)'),
       ('for(let ss=0;ss<1<<Q.length;ss++){let T=','for(let ss=226;ss===226;ss++){let T=')]:
        assert source.count(start)==1
        source=source.replace(start,end)
    with tempfile.TemporaryDirectory() as loc:
        d=Path(loc)
        (d/'affine-eight.cjs').write_bytes((pinned/'affine-eight.cjs').read_bytes())
        v=d/'expanded.cjs'
        v.write_text(source)
        _,_,f,t,marks,_=run(v,8,4,189)
        a=receipt['k4only']['fullRestart']
        assert f['totals']==[a['mixed'],a['hullTrials'],a['coupled'],a['nodes'],a['leaves'],0]
        assert t=={'core':a['core'],'reject':a['affineReject'],'pass':a['markings']}
        r=json.loads((here/'k4.json').read_text())
        assert marks==[r]
        assert check(r)==(742,0)
        print('expanded sole tuple: 1 ordinal template; hull: 742 nodes, 0 rank completions',flush=True)

if __name__=='__main__':
    import sys
    if len(sys.argv)==1: all_rank_sectors()
    expanded()
