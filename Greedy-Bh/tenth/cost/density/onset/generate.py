"""Generate both reports in the supplied output directory."""
from pathlib import Path
import sys
from chambers import census, report, table, rays, enclose

if __name__=='__main__':
    dest=Path(sys.argv[1])
    with (dest/'cover.in').open('w') as out:
        data,bounds=rays(out)
    enclose(data,bounds)
    corrections=census(data)
    report(data,corrections)
    (dest/'corrections.txt').write_text(table(corrections))
