"""Build the papers with pandoc and pdflatex. Run from a separate build directory."""
from pathlib import Path
from subprocess import run
from urllib.parse import urljoin
import re
import shutil

here=Path(__file__).resolve().parent
url='https://github.com/blakestone-x/math/blob/main/science/quantum-transport/2026-12-20-steady-emulation/'
for name,topic,files in [
    ('Channels','CHANNEL COST',['bridge/README.md','bridge/chain/README.md']),
    ('Steady','AUTONOMOUS TRANSPORT',['stable.md','resources.md'])
]:
    tex=(here/'preamble.tex').read_text()+r"""
\raggedbottom\linespread{1.06}
\setcounter{secnumdepth}{0}
\newcommand{\tightlist}{\setlength{\itemsep}{1pt}\setlength{\parskip}{1pt}}
\setlength{\emergencystretch}{3em}
\setlength{\tabcolsep}{2pt}
\newcommand{\topic}{"""+topic+r"""}
\begin{document}
"""
    for ix,filename in enumerate(files):
        src=(here/filename).read_text()
        if ix and name=='Steady':
            tex+=r'\clearpage'
        if filename=='stable.md':
            tex+=r'\titleline{When can a steady heat engine beat an oscillator?}'+ '\n'+r'\textit{Stable reciprocal emulation with two prescribed probe temperatures}\par'
        src=src.replace('µ',r'$\mu$').replace('±',r'$\pm$ ')
        src=re.sub(r'(\d),(\d{7,8}\])',r'\1, \2',src)
        body=run(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],
                 input=src,text=True,capture_output=True,check=True).stdout
        body=re.sub(r'\\href\{([^}]+)\}',lambda m:r'\href{'+urljoin(url+filename,m[1])+'}',body)
        body=body.replace(r'\begin{longtable}',r'\begingroup\small\begin{longtable}').replace(r'\end{longtable}',r'\end{longtable}\endgroup')
        tex+=body+'\n'
    tex+=r'\end{document}'
    Path(name+'.tex').write_text(tex)
    for i in range(2):
        p=run(['pdflatex','-interaction=nonstopmode','-halt-on-error',name+'.tex'],capture_output=True)
        log=p.stdout.decode('utf8','replace')
        if p.returncode:
            print(log[-1100:])
            raise SystemExit(1)
    print(name,[x for x in log.splitlines() if 'Overfull' in x or 'Output written' in x])
    if Path(name+'.pdf').resolve()!=here/(name+'.pdf'):
        shutil.copyfile(name+'.pdf',here/(name+'.pdf'))
