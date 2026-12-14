import concurrent.futures, hashlib, json, os, pathlib, subprocess, tempfile
p=pathlib.Path(__file__).resolve().parent
src=(p/'verify.js').read_bytes()
assert hashlib.sha256(src).hexdigest()=='fbcc9a990d752b56e1fdf0d95988420d83bc1edbef3ba42925389c8d1b62bb99'
t=src.decode()
def rep(a,b):
    global t
    assert t.count(a)==1, a
    t=t.replace(a,b)
rep('const S=65536,N=11,unit=[S,S];','''const S=65536,N=11,unit=[S,S];
const [lo,hi]=process.argv.slice(2).map(Number);
assert(Number.isInteger(lo)&&Number.isInteger(hi)&&0<=lo&&lo<hi&&hi<=109310);
let executed=0;''')
rep('roots++;search(v,0);','const rid=roots++;if(rid>=lo&&rid<hi){executed++;search(v,0);}')
rep('if(roots%10000===0)console.log("root",roots,"splits",stat[0]-sur.length,"depth",md,"open",sur.length);','')
rep('assert.equal(roots+stat[0],','assert.equal(executed+stat[0],')
rep('assert.equal(sur.length,0);','''assert.equal(sur.length,0);assert.equal(executed,hi-lo);assert.equal(roots,109310);assert.equal(ret,5455);
console.log(JSON.stringify({lo,hi,executed,vis,ret,roots,md,stat,open:sur.length}));''')
(p/'verify-range.js').write_text(t)
ranges=[(i,min(i+1000,109310)) for i in range(0,109310,1000)]
assert all(a2==b for (_,b),(a2,_) in zip(ranges,ranges[1:]))
assert ranges[0][0]==0 and ranges[-1][-1]==109310
def valid(d,ab):
    a,b=ab
    assert (d['lo'],d['hi'],d['executed'],d['vis'],d['ret'],d['roots'],d['open'])==(a,b,b-a,41990,5455,109310,0)
    assert len(d['stat'])==5 and min(d['stat'])>=0 and d['executed']+d['stat'][0]==sum(d['stat'][1:])
    return d
def run(ab):
    a,b=ab
    out=p/f'shard-{a:06d}-{b:06d}.json'
    if out.exists(): return valid(json.loads(out.read_text()),ab)
    rr=subprocess.run(['node',str(p/'verify-range.js'),str(a),str(b)],capture_output=True,text=True,env={'PATH':os.environ['PATH']})
    if rr.returncode:
        (p/f'FAILED-{a:06d}-{b:06d}.log').write_text(rr.stdout+rr.stderr)
        raise RuntimeError(f'Node exit {rr.returncode} for {ab}')
    ls=rr.stdout.splitlines()
    assert len(ls)==5, ls
    d=valid(json.loads(ls[-1]),ab)
    fd,tmp=tempfile.mkstemp(dir=p)
    with os.fdopen(fd,'w') as f:
        print(json.dumps(d,sort_keys=True),file=f)
        f.flush()
        os.fsync(f.fileno())
    os.replace(tmp,out)
    print(f'done {a} {b} splits {d["stat"][0]} max depth {d["md"]}',flush=True)
    return d
print(f'{len(list(p.glob("shard-*.json")))} complete atomic shards before resume',flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
    results=list(ex.map(run,ranges))
st=[sum(d['stat'][j] for d in results) for j in range(5)]
assert 109310+st[0]==sum(st[1:])
o=['retained at 26 0',f'words 41990 retained 5455 roots 109310 depth {max(d["md"] for d in results)} open 0',f'path {st[3]}',f'splits {st[0]} bound {st[1]} population {st[2]} prefixes {st[4]}']
(p/'assembled.txt').write_text('\n'.join(o)+'\n')
print('\n'.join(o),flush=True)
