#!/usr/bin/env python3
"""Exact rank-30 continuation for IDs 451–454 only, with one worker."""
from hashlib import sha256
from pathlib import Path
import os,re,subprocess,sys

CAT='3992909842a771309c3c43a35357a6f05eeb684cc4f8cedfa199ede688826ea0'
PILOT='6b79fbb157cc136a1491465350cea1a63c5d8cf98ea67062b7533eb911a3276f'
ROWS=(
 '6c4077b029466a1c8acbbff13d07b88671c0f50c6873cf09be20935f3ed5842d',
 'c4d830dfedca62a4f7242c9fd77605d7bc938fc528daec9f359763234092526d',
 '0e5b03f43ce1e48840bde71d5748a113fa419dbc76c3763dd076b19b90f30beb',
 'ee0f1f4e797cad944e1765e9f6a010313f7ff381ce054faa02d272058111005b',
 'c01c96b1fb938804d03e10c7efaa7129d62f2a094c55cdf73b9df60836a00c5e',
)
CHECK='4974a06f03f3c6a560cae7bae6183cb18178e27b0b0ef56ae285f2104b07e8cc'
AUDIT='1ca39f3d2d96abb13434b8f33886bb1e108aff4319596999f0a44387361d8ead'
LIMIT=['prlimit','--as=188743680:188743680','--cpu=40:40','--fsize=67108864:67108864','--core=0:0','--']

def sha(z):return sha256(z).hexdigest()

def atomic(p,data):
    tmp=p.with_name(p.name+f'.tmp-{os.getpid()}')
    with tmp.open('xb') as f:
        f.write(data);f.flush();os.fsync(f.fileno())
    os.replace(tmp,p)

def run(args,stage,out):
    try:
        z=subprocess.run(LIMIT+list(map(str,args)),capture_output=True,timeout=50,check=False)
    except subprocess.TimeoutExpired as err:
        atomic(out/f'FAILED-{stage}.txt',b'50-second wall cap\n'+(err.stdout or b'')+b'\n'+(err.stderr or b''))
        raise
    if z.returncode or z.stderr:
        atomic(out/f'FAILED-{stage}.txt',f'exit {z.returncode}\n'.encode()+z.stdout+b'\n'+z.stderr)
        raise RuntimeError(f'{stage} incomplete')
    atomic(out/f'{stage}.txt',z.stdout)
    return z.stdout.decode('ascii').strip()

def certify(i,row,out,storage,c,a):
    assert i in (451,452,453,454) and sha(row)==ROWS[i-450]
    out=out/f'id-{i}'
    out.mkdir(exist_ok=False)
    inp=out/'seed.txt'
    atomic(inp,row)
    storage=storage/f'id-{i}'
    storage.mkdir(exist_ok=False)
    arc=storage/'cubes.partial.txt'
    v=run([c,inp,arc,i],'verify',out)
    x=re.fullmatch(rf'O18 girth6 pilot id={i} marks=20 target=14 raw=888030 covered=888030 cubes=(\d+) word-touches=(\d+) greedy-attempts=(\d+) fallbacks=(\d+) exact-nodes=(\d+)',v)
    assert x
    count,words,tries,fallback,nodes=map(int,x.groups())
    assert 0<count<=260000 and words<=350000000 and tries<=12*count and fallback<=count and nodes<=2000000
    u=run([a,inp,arc,count,i],'audit',out)
    y=re.fullmatch(rf'independent reversed-mask union and endpoint forest audit: id={i} cubes=(\d+) masks=888030 audit-word-touches=(\d+)',u)
    assert y and int(y[1])==count and int(y[2])<=350000000
    archived=storage/'cubes.txt'
    os.replace(arc,archived)
    H=sha(archived.read_bytes())
    h=(f'seed {i} selected row SHA {ROWS[i-450]}\n'
       f'complete cube archive SHA {H}\n{v}\n{u}\n').encode('ascii')
    atomic(out/'receipt.txt',h)
    return i,sha(h),count,fallback,nodes,H,v,u

def main(catalogue,pilot,out,storage):
    assert storage.resolve().is_relative_to(Path("/workspace/scratch/01fd41cb57a8"))
    src=Path(__file__).resolve().parent
    verifier=src/'verify_rank30_o18_high_other.cpp'
    auditor=src/'audit_rank30_o18_high_other.cpp'
    assert sha(verifier.read_bytes())==CHECK and sha(auditor.read_bytes())==AUDIT
    b=catalogue.read_bytes();assert sha(b)==CAT
    rows=b.splitlines(keepends=True)
    assert len(rows)==5 and [int(x.split()[1]) for x in rows]==list(range(450,455))
    assert tuple(sha(j) for j in rows)==ROWS
    pilot_data=pilot.read_bytes();assert sha(pilot_data)==PILOT
    assert b'pilot id=450 marks=20 target=14 raw=888030 covered=888030 cubes=34095' in pilot_data
    assert b'independent reversed-mask union and endpoint forest audit: id=450 cubes=34095 masks=888030' in pilot_data
    out.mkdir(exist_ok=False)
    storage.mkdir(exist_ok=False)
    c,a=(out/'compressor').resolve(),(out/'auditor').resolve()
    for f,exe in ((verifier,c),(auditor,a)):
        subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-pedantic',str(f),'-o',str(exe)],check=True)
    done=[]
    for i in (451,452,453,454):
        got=certify(i,rows[i-450],out,storage,c,a)
        done.append(got)
        print(got[-2],flush=True);print(got[-1],flush=True)
    assert [d[0] for d in done]==[451,452,453,454]
    h=(f'rank30 O18 girth>=6 continuation only IDs 451–454\n'
       f'catalogue SHA {CAT}\nread-only pilot SHA {PILOT}\nchecker SHA {CHECK}\nauditor SHA {AUDIT}\n'
       +''.join(f'id {i} receipt SHA {R} archive SHA {H}\n{v}\n{u}\n' for i,R,C,F,N,H,v,u in done)
       +f'continuation four seeds 3552120 masks {sum(d[2] for d in done)} cubes {sum(d[3] for d in done)} fallbacks {sum(d[4] for d in done)} exact nodes\n'
       +f'union five seeds 4440150 masks {34095+sum(d[2] for d in done)} independently audited cubes; rank30 O18 girth>=6 only\n').encode('utf-8')
    atomic(out/'aggregate.txt',h)
    print('aggregate SHA',sha(h),flush=True)
if __name__=='__main__':
    assert __debug__ and len(sys.argv)==5
    main(*map(Path,sys.argv[1:]))
