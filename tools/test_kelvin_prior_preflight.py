import unittest, tempfile, subprocess, importlib.util, json, sys
from pathlib import Path
p=Path(__file__).with_name('kelvin-prior-preflight.py');spec=importlib.util.spec_from_file_location('preflight',p);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
class PreflightTests(unittest.TestCase):
 def test_exact_pinned_path_text_and_delta(self):
  with tempfile.TemporaryDirectory() as d:
   reg=Path(d)
   def git(*a): return subprocess.check_output(['git','-C',d,*a]).decode().strip()
   git('init','-q');git('config','user.email','fixture@example.invalid');git('config','user.name','Fixture')
   (reg/'Geometry').mkdir();(reg/'Geometry'/'Source-Title.md').write_text('arXiv:2612.12345\nOld source\n')
   git('add','.');git('commit','-qm','old');a=git('rev-parse','HEAD')
   (reg/'Geometry'/'Other.md').write_text('AuthorAlias\n');git('add','.');git('commit','-qm','new');b=git('rev-parse','HEAD')
   r=m.screen(reg,b,['2612.12345','Source Title','AuthorAlias','does-not-exist'],10,a)
   self.assertEqual(r['revision'],b);self.assertTrue(r['baseline_is_ancestor']);self.assertEqual(r['changed_path_count'],1)
   self.assertEqual(r['text_matches']['2612.12345']['count'],1);self.assertEqual(r['path_matches']['Source Title']['count'],1);self.assertEqual(r['text_matches']['AuthorAlias']['count'],1);self.assertEqual(r['text_matches']['does-not-exist']['count'],0)
   self.assertEqual(m.screen(reg,a,['AuthorAlias'],0)['text_matches']['AuthorAlias']['count'],0)
   self.assertEqual(m.screen(reg,b,['AuthorAlias'],10,scopes=['Geometry/Source-Title.md'])['text_matches']['AuthorAlias']['count'],0)

 def test_cli_entrypoint_exact_pinned_and_limits(self):
  with tempfile.TemporaryDirectory() as d:
   root=Path(d); sub=root/'Geometry'; sub.mkdir()
   def git(*a): return subprocess.check_output(['git','-C',d,*a],stderr=subprocess.DEVNULL).decode().strip()
   git('init','-q');git('config','user.email','fixture@example.invalid');git('config','user.name','Fixture')
   (root/'root.md').write_text('match MATCH\nmatch\n'+'match'+'x'*1400+'\n')
   (sub/'case.md').write_text('MATCH\n')
   (sub/'binary.md').write_bytes(b'match\x00match\n')
   (sub/'excluded.dat').write_text('match\n')
   git('add','.');git('commit','-qm','first');a=git('rev-parse','HEAD')
   git('mv','root.md','renamed.md');git('commit','-qm','rename');b=git('rev-parse','HEAD')
   (sub/'case.md').write_text('dirty only\n');(root/'untracked.md').write_text('dirty only\n')
   (root/'.gitattributes').write_text('*.md -diff\n') # dirty attrs must not suppress pinned text
   git('config','color.ui','always');git('config','grep.break','true');git('config','grep.heading','true')
   def cli(*a):
    return subprocess.run([sys.executable,'-W','error::ResourceWarning',str(p),'--repo',str(sub),*a],capture_output=True,text=True)
   r=cli('--ref',b,'--baseline',a,'--needle','match','--needle','match','--needle','dirty only','--sample-limit','2')
   self.assertEqual(r.returncode,0,r.stderr);j=json.loads(r.stdout)
   self.assertEqual(j['revision'],b);self.assertEqual(j['path_count'],4)
   self.assertEqual(j['text_matches']['match']['count'],4)
   self.assertEqual(len(j['text_matches']['match']['sample']),2)
   self.assertEqual(j['needles'],['match','dirty only'])
   self.assertEqual(j['changed_path_count'],2)
   self.assertEqual(j['text_matches']['dirty only']['count'],0)
   self.assertEqual(j['sample_limit'],2);self.assertEqual(j['text_sample_character_limit'],1000)
   self.assertTrue(j['baseline_is_ancestor'])
   self.assertNotIn('\x1b',r.stdout)
   scoped=cli('--ref',b,'--needle','match','--scope','renamed.md','--sample-limit','5')
   self.assertEqual(scoped.returncode,0,scoped.stderr);q=json.loads(scoped.stdout)
   self.assertEqual(q['text_matches']['match']['count'],3)
   self.assertEqual(max(map(len,q['text_matches']['match']['sample'])),1000)
   zero=cli('--ref',a,'--needle','match','--sample-limit','0')
   self.assertEqual(zero.returncode,0);self.assertEqual(json.loads(zero.stdout)['text_matches']['match'],{'count':4,'sample':[]})
   self.assertEqual(cli('--ref','nonexistent','--needle','match').returncode,2)
   self.assertEqual(cli('--needle','match\nother').returncode,2)
   self.assertEqual(cli('--needle','match','--sample-limit','-1').returncode,2)
   # Pin ignores replacement objects and dirty state.
   git('replace',a,b)
   pinned=json.loads(cli('--ref',a,'--needle','root.md').stdout)
   self.assertEqual(pinned['path_matches']['root.md']['count'],1)
   self.assertFalse(m.screen(root,a,['match'],1,b)['baseline_is_ancestor'])
   # A bare repository is supported from the same local object store.
   bare=root/'bare.git';git('clone','--bare','-q',d,str(bare))
   self.assertEqual(m.screen(bare,b,['match'],0)['text_matches']['match']['count'],4)
if __name__=='__main__':unittest.main()
