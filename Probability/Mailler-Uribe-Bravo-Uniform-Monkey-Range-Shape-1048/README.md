# Logarithmic range and filled asymptotic shape of the uniform-relocation monkey walk

**Exact visited-set asymptotics for the original uniform-relocation monkey walk**, addressing the range/shape question posed by Mailler and Uribe Bravo (2019). The random visited set has an explicit deterministic shape on scale log n, contains every lattice point in each strictly smaller dilation eventually almost surely, and lies inside each strictly larger dilation. Its cardinality is asymptotic to an explicit positive volume times (log n)^d.

The theorem covers the original geometric run lengths and arbitrary positive integer run lengths with a finite exponential moment and positive chance of taking an ordinary step. It does not cover arbitrary fading memory or heavy-tailed run lengths. Classical branching random walk shape theory and its correction are credited; the specific reduction and filled lattice inclusion are proved explicitly.

See exact TeX/PDF, prior-art note and dual independent mathematical cold audits. These are internal AI reviews, not external peer review or Lean verification. Compile twice with pdflatex paper.tex; verify sha256sum -c SHA256SUMS.
