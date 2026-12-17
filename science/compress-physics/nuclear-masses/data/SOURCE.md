# Source of the data

`ame2020_gs.csv` is derived from the NUBASE2020 table `nubase_4.mas20.txt`, whose
ground-state mass excesses are those of the 2020 Atomic Mass Evaluation.

- NUBASE2020: F.G. Kondev, M. Wang, W.J. Huang, S. Naimi, G. Audi, Chinese Physics C 45, 030001 (2021).
- AME2020: W.J. Huang et al., Chinese Physics C 45, 030002 (2021); M. Wang et al., Chinese Physics C 45, 030003 (2021).
- Distributed by the Atomic Mass Data Center, https://www-nds.iaea.org/amdc/.

The input file was taken from the `pynucastro` 3.2.0 package on PyPI, which bundles it
unchanged at `pynucastro/nucdata/AtomicMassEvaluation/nubase_4.mas20.txt`.

To rebuild: `python3 make_table.py nubase_4.mas20.txt > ame2020_gs.csv`.

Rows kept: ground states whose mass excess and uncertainty are both experimental
(no `#`) and whose uncertainty is positive. That is 2,549 nuclides. 12C is dropped
because its mass excess is zero by definition.
