# Context and reproduction

The [finite theorem](theorem.md) combines the proofs in [decorations.md](decorations.md) and [excursions.md](excursions.md). All three files are self-contained as a set. This is a single combined result under 2507: the connected-cover theorem initially numbered 2511 is incorporated here, not a separate release.

The span and site-load methods extend the bond analysis in [2461](https://github.com/blakestone-x/math/blob/3cba1724b1b8a14e329be54cf76d8ca2caa83b34/OEIS/A371823-single-defect-forward-birth-2461/theorem.md). For comparisons with the two-order geometry of deletions see [Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931). The motivating sequence questions are [A371822](https://oeis.org/A371822) and [A371823](https://oeis.org/A371823), but no result about the specific sequence is assumed or claimed. No priority or external review is asserted.

## Bounded changes

Use Python 3.10 or later, standard library, with assertions enabled:

```sh
python3 -B verify_decorations.py | diff -u replay_decorations.txt -
```

This covers every permutation of lengths 1–6 and all label masks, at change cutoff 3. The diagnostic computes full events directly from moved lists and compares against intrinsic decorations from equal-type submask pairs. It checks the mean and covariance identity, ranks at the first moved site, minimal-alternative connectivity and decoding of the three pivot cases. The `decorated_masks` column counts mask-decoration pairs with multiplicity. The column `charges` counts decorations once per distinct type. The reported peak load is the maximum over masks, sites and hosts at that length. The final three columns count pivots with the indicated witness, breaking ties by one fixed minimal alternative and putting dual-order overlaps in the position case.

The check is supplementary. It does not replace the finite proof.

## Bounded excursion

```sh
python3 -B verify_excursions.py | diff -u replay_excursions.txt -
```

The first table enumerates all permutations on 1 through 6 letters and all ordered pairs of distinct masks of equal type. The code checks the crossing counts, loads, selected counts, every nonempty out-closed subreplacement, and coverage of each pivot for each available alternative.

The second table exercises connected covers at excursion two in the two separation families. Its final columns count tested pivot labels. The diagnostic checks the first family's long-pattern counts directly and the second family's comparison and insertion-rank tests. The analytic proof, not the diagnostic, covers all sizes and supplies the probabilistic bound.
