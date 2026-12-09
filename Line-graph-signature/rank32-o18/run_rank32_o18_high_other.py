#!/usr/bin/env python3
"""Fixed seed IDs 451–454, every marked graph; independent raw endpoint audits."""
from collections import deque
from hashlib import sha256
from pathlib import Path
import os,re,subprocess,sys
from concurrent.futures import ThreadPoolExecutor

CAT='3992909842a771309c3c43a35357a6f05eeb684cc4f8cedfa199ede688826ea0'
PILOT='b4edf03fccec7552c2fedbe0373dfcc47debc2ce650c2a847634c5339ba8b58c'
ROWS=(
 '6c4077b029466a1c8acbbff13d07b88671c0f50c6873cf09be20935f3ed5842d',
 'c4d830dfedca62a4f7242c9fd77605d7bc938fc528daec9f359763234092526d',
 '0e5b03f43ce1e48840bde71d5748a113fa419dbc76c3763dd076b19b90f30beb',
 'ee0f1f4e797cad944e1765e9f6a010313f7ff381ce054faa02d272058111005b',
 'c01c96b1fb938804d03e10c7efaa7129d62f2a094c55cdf73b9df60836a00c5e',
)
CHECK='52735ac1e83a73f29dce6441672d579bcc25d9a599a290f4f8ebd07bde7db291'
AUDIT='e4573d9fcdd78304921654b97e0fcf49961de99ba45cb33b678f90c00da46c88'

def sha(x):return sha256(x).hexdigest()

def save(f,x):
    tmp=f.with_name(f.name+f'.{os.getpid()}.partial')
    with tmp.open('xb') as o:
        o.write(x);o.flush();os.fsync(o.fileno())
    os.replace(tmp,f)

LIMIT=['prlimit','--as=188743680:188743680','--cpu=40:40','--fsize=4194304:4194304','--core=0:0','--']

def run(z,out,stage):
    try:
        p=subprocess.run(LIMIT+z,cwd=out,capture_output=True,timeout=50,check=False)
    except subprocess.TimeoutExpired as e:
        save(out/f'FAILED-{stage}.txt',b'wall cap\n'+(e.stdout or b'')+b'\n'+(e.stderr or b''))
        raise
    if p.returncode or p.stderr:
        save(out/f'FAILED-{stage}.txt',f'exit {p.returncode}\n'.encode()+p.stdout+b'\n'+p.stderr)
        raise RuntimeError(f'{stage} incomplete, no theorem claimed')
    save(out/f'{stage}.txt',p.stdout)
    return p.stdout.decode('ascii').strip()

def geometry(row,i):
    f=row.decode('ascii').split()
    assert f[:3]==['SEED',str(i),'6'] and len(f)==30
    E=[tuple(map(int,s.split('-'))) for s in f[3:]]
    assert E==sorted(set(E)) and all(0<=a<b<18 for a,b in E)
    assert all(sum(a in e for e in E)==3 for a in range(18))
    best=99
    for skip,(a,b) in enumerate(E):
        Q=deque([a]);D={a:0}
        while Q:
            u=Q.popleft()
            for j,(x,y) in enumerate(E):
                if j==skip:continue
                if y==u:x,y=y,x
                if x==u and y not in D:D[y]=D[u]+1;Q.append(y)
        assert len(D)==18
        best=min(best,D[b]+1)
    assert best==6

def certify(i,row,out,w,j):
    assert 451<=i<=454 and sha(row)==ROWS[i-450]
    geometry(row,i)
    out=out/f'id-{i}'
    out.mkdir(exist_ok=False)
    inp=(out/'seed.txt').resolve();save(inp,row)
    text=run([str(w),str(inp),'0','1',str(i)],out,'verify')
    sec=run([str(j),'1'],out,'audit')
    k=re.fullmatch(r'n=18 shard=0\.\.1 bridgeless_seeds=1 masks=80730 greedy=(\d+) audited_exact=(\d+) fail=0 exact_nodes=(\d+)',text)
    assert k and int(k[1])+int(k[2])==80730 and int(k[3])<=2000000
    assert sec=='Independent selected-endpoint audit: 80730 forests each with a perfect matching by leaf pairing.'
    columns=(out/'endpoints.bin').read_bytes();assert len(columns)==8*80730
    edges=(out/'bridgeless-seeds.txt').read_bytes()
    assert [int(u) for u in edges.split()]==[int(x) for link in row.decode().split()[3:] for x in link.split('-')]
    H=sha(columns)
    msg=(f'rank32 O18 ID{i} exact high-girth 22 marks, 15 matching edges\n'
         f'catalogue SHA {CAT}\nselected seed row SHA {ROWS[i-450]}\nchecker SHA {CHECK}\nauditor SHA {AUDIT}\n'
         f'endpoints SHA {H}\nnormalized seed edges SHA {sha(edges)}\n{text}\n{sec}\n').encode('ascii')
    save(out/'receipt.txt',msg)
    return i,sha(msg),H,int(k[2]),int(k[3]),text,sec

def main(catalogue,pilot,out):
    src=Path(__file__).resolve().parent
    v=src/'verify_rank32_o18_high_other.cpp';a=src/'audit_rank32_o18_high_other.cpp'
    assert sha(v.read_bytes())==CHECK and sha(a.read_bytes())==AUDIT
    full=catalogue.read_bytes();assert sha(full)==CAT
    rows=full.splitlines(keepends=True)
    assert len(rows)==5 and [int(x.split()[1]) for x in rows]==list(range(450,455))
    assert tuple(sha(r) for r in rows)==ROWS
    datum=pilot.read_bytes()
    assert sha(datum)==PILOT and b'rank32 O18 seed 450 exact high-girth 22 marks, 15 matching edges' in datum
    assert b'masks=80730 greedy=80729 audited_exact=1 fail=0 exact_nodes=20' in datum
    out.mkdir(exist_ok=False)
    w=(out/'verifier').resolve();j=(out/'auditor').resolve()
    for s,p in [(v,w),(a,j)]:
        subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-pedantic',str(s),'-o',str(p)],check=True)
    done=[]
    with ThreadPoolExecutor(max_workers=2) as pool:
        for pair in ((451,452),(453,454)):
            queue=[pool.submit(certify,i,rows[i-450],out,w,j) for i in pair]
            for b in queue:
                q=b.result();done.append(q);print(f'ID {q[0]}: {q[-2]}',flush=True);print(q[-1],flush=True)
    assert [r[0] for r in done]==[451,452,453,454]
    F,N=sum(r[3] for r in done),sum(r[4] for r in done)
    msg=(f'rank32 O18 complete high-girth continuation IDs 451-454\n'
         f'catalogue SHA {CAT}\nread-only first seed SHA {PILOT}\nchecker SHA {CHECK}\nauditor SHA {AUDIT}\n'
         +''.join(f'id {i} receipt SHA {s} endpoints SHA {h}\n{v}\n{a}\n' for i,s,h,_,_,v,a in done)
         +f'four remaining seeds 322920 literal forests 322920 independent leaf-pairing proofs {F} exact fallback witnesses {N} exact nodes\n'
         +f'five-seed union 403650 markings 403650 independent literal proofs {F+1} exact fallback witnesses {N+20} exact nodes; rank32 O18 girth>=6 only\n').encode('ascii')
    save(out/'aggregate.txt',msg)
    print('aggregate SHA',sha(msg),flush=True)
if __name__=='__main__':
    assert __debug__ and len(sys.argv)==4
    main(*map(Path,sys.argv[1:]))
