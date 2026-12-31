from pathlib import Path
import os,re,subprocess,sys
M=Path(os.environ['MATHLIB_ROOT']); L=os.environ['LEAN_BIN']; out=Path(sys.argv[1]); out.mkdir(parents=True,exist_ok=True)
seen=set();order=[]
def visit(mod):
 if mod in seen:return
 seen.add(mod)
 p=Path(*mod.split('.'))
 if (M/'.lake/build/lib/lean'/p.with_suffix('.olean')).exists():return
 if (out/p.with_suffix('.olean')).exists():return
 src=M/p.with_suffix('.lean')
 if not src.exists():return
 for line in src.read_text().splitlines():
  if re.match(r'^\s*(?:public |private )?import ',line):
   for x in line.split():
    if x.startswith('Mathlib.'):visit(x)
 order.append(mod)
for m in ['Mathlib.NumberTheory.Padics.Hensel','Mathlib.Topology.MetricSpace.Contracting','Mathlib.RingTheory.MvPolynomial.Homogeneous','Mathlib.Algebra.MvPolynomial.PDeriv','Mathlib.Algebra.Polynomial.Reverse']:visit(m)
for mod in order:
 p=Path(*mod.split('.'))
 dest=out/p.with_suffix('.olean');dest.parent.mkdir(parents=True,exist_ok=True)
 print('build',mod,flush=True)
 env=dict(os.environ);env['LEAN_PATH']=str(out)+':'+env.get('LEAN_PATH','')
 subprocess.run([L,'-j1','-R',str(M),'-o',str(dest),str(M/p.with_suffix('.lean'))],check=True,env=env)
