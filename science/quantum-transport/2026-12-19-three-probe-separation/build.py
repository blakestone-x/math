"""Build the mathematical paper and one-page brief."""
from pathlib import Path
import shutil
import subprocess
from tempfile import TemporaryDirectory

here=Path(__file__).resolve().parent
subprocess.run(["pandoc","separation.md","--pdf-engine=pdflatex","-o","separation.pdf"],
               check=True,cwd=here)
with TemporaryDirectory() as tmp:
    subprocess.run(["pdflatex","-halt-on-error","-interaction=nonstopmode",
                    "-output-directory="+tmp,"brief.tex"],check=True,cwd=here)
    shutil.copyfile(Path(tmp)/"brief.pdf",here/"brief.pdf")
