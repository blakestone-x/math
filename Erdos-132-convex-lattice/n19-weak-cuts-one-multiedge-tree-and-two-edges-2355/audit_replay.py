"""Run beside the submitted sources. Python 3 and GCC C++20."""
import os
from pathlib import Path
import subprocess
import tempfile
import hashlib
assert __debug__
sources = ["F2", "A1", "F0", "B2"]
common = Path("common.hpp").read_text()
assert hashlib.sha256(common.encode()).hexdigest()=="b6956982a410e825cea43d3395be0b28006dfe4fda10cc65bae8f31ef2d82cc9"
replacement = Path("audit_spectrum.hpp").read_text()
header = (common.split("bool capacity(")[0] +
          "long long seen;\nint deepest;\n" +
          "bool clip(P& x,P y){return narrow(x.x,y.x)&&narrow(x.y,y.y);}\n" +
          replacement + "\nlong long inner=0;" + common.split("long long inner=0;")[1])
with tempfile.TemporaryDirectory() as tmp:
    P=Path(tmp)
    (P/"common.hpp").write_text(header)
    for k in sources:
        src=Path(k+".cpp").read_text()
        if k=="B2":
            # Directly cover the negative sign too. Keep the normalized
            # signed displacement in [-1,1], not only [0,1].
            code="B(0,G),B(0,G)},0)"
            assert src.count(code)==1
            src=src.replace(code,"B(0,G),B(-G,G)},0)")
        # Keep the same parameterizations but enlarge each depth limit by
        # two. Any unresolved leaf still triggers the original assertion.
        d={"F2":12,"A1":13,"F0":16,"B2":15}[k]
        stop=f"if(d=={d})return 1;"
        assert src.count(stop)==1
        src=src.replace(stop,f"if(d=={d+2})return 1;")
        (P/(k+".cpp")).write_text(src)
        subprocess.run(["g++","-std=c++20","-O3","-pipe",k+".cpp","-o",k],
                       cwd=P,check=True)
        subprocess.run(["./"+k],cwd=P,check=True)
