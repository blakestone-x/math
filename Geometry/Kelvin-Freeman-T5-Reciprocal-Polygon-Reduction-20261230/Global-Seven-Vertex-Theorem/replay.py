import subprocess,json,hashlib,concurrent.futures,pathlib,sys
EXPECTED={'bare.js':'28bfd57e593645e9056eea4d9477ac4d4143dce875c1ad246d7d9fd438b8c824','anchored.js':'ae6eef87bffc0edbd412296822bb5cb6011228aa3185a54c4a8af71d2b399008','local.js':'f0234ea1ac3c886cd4dbac97aadf41ba3d7574fa0a1d204376836cebab65899e','small.js':'05164d31ea6eb8d09032e404c7a3ae91113492cfc7e9037023dffea26737f079'}
for file,sha in EXPECTED.items():
 assert hashlib.sha256(pathlib.Path(file).read_bytes()).hexdigest()==sha, file
jobs=[('bare.js',[]),('local.js',[])]+[('anchored.js',[str(i),s]) for i in range(2) for s in ['false','small','true']]+[('anchored.js',['2','false'])]+[('small.js',[str(i),s]) for i in range(9) for s in ['false','small','true']]+[('small.js',[str(i),'false']) for i in range(9,15)]
def run(job):
 f,args=job; p=subprocess.run(['node',f,*args],capture_output=True,text=True); out=json.loads(p.stdout); res={'file':f,'args':args,'sha256':hashlib.sha256(pathlib.Path(f).read_bytes()).hexdigest(),'exit':p.returncode,'result':out}; assert p.returncode==0, res
 if f=='anchored.js': assert 'fail' not in out and out['nodes']==2*(out['cut']+out['accept']+out['local'])-1 and (out['highest'] is None or out['highest']<0),res
 if f=='small.js': assert 'fail' not in out and out['nodes']==2*(out['cut']+out['accept'])-1 and (out['highest'] is None or out['highest']<=out['cap']),res
 if f=='local.js': assert all('fail' not in v and v['nodes']==2*v['accept']-1 and v['lowest']>0 for k in ['ES','ER','FS'] for v in out[k]),res
 if f=='bare.js': assert all('fail' not in v and v['n']==2*(v['accepted']+v['pruned'])-1 and int(v['max'])<=int(v['cap']) for _,v in out),res
 return res
out=[]
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as p:
 for fut in concurrent.futures.as_completed([p.submit(run,x) for x in jobs]):
  try:r=fut.result();out.append(r);print(r['file'],r['args'], 'PASS',flush=True)
  except Exception as e: print('FAILED', repr(e),flush=True); raise
  pathlib.Path('root-replay.json').write_text(json.dumps(out,indent=2)+'\n')
assert len(out)==42
for file,expected in [('anchored.js',384671),('small.js',1994261)]: assert sum(a['result']['nodes'] for a in out if a['file']==file)==expected
assert sum(v['nodes'] for a in out if a['file']=='local.js' for k in ['ES','ER','FS'] for v in a['result'][k])==63076
print('COMPLETE',len(out),flush=True)
