# Earlier square dissections: the constants and the optimality question

All numbers below count internal cuts **once**, without the boundary of the unit square. Neither the configurations nor their exact lengths are new.

* The French problem [Diophante D447](http://www.diophante.fr/problemes-par-themes/geometrie/d4-pavage-du-plan-et-de-l-espace-dissection/1215-d447-ce-qui-parait-evident-nest-pas-optimal) asks about three, four and five pieces. [Jean Nicot's solution](http://www.diophante.fr/images/stories/d447jn.pdf), pp. 1–2, optimizes symmetric families with circular arcs numerically, obtaining 1.623278 and 1.975593 for three and four. [Claudio Baiocchi's construction](http://www.diophante.fr/images/stories/d447cb.pdf) concerns five; his [annex](http://www.diophante.fr/images/stories/d447cbannexe.pdf) derives the line-or-circle condition for a regular arc under local area-preserving variations. This does not classify the possible networks.
* The [D447 commentary](http://www.diophante.fr/images/stories/diophante/rubriques_D4/D447-Ce_qui_parat_vident_nest_pas_optimal-solution.pdf) credits **Eduard Baumann** for exact formulas. Its pp. 2–4 give the Y and the double Y, with lengths agreeing with both constants below. See also [Baumann's table](https://www.baumanneduard.ch/EqAreaOverview.htm), entries S3 and S4, which invites improvements. The commentary uses the language of optimality but the 120° junction rule alone does not supply a global lower bound.
* For three pieces, Dania El-Khechen's [2009 thesis](https://spectrum.library.concordia.ca/id/eprint/976664/1/NR63446.pdf#page=111), Fig. 44, reports the numerical configuration. Michel Lafond's [« Le plus court chemin »](https://bibnum.publimath.fr/IDI/IDI10022.pdf#page=26) (2010), Fig. 7 and surrounding discussion, gives the arc calculation and explicitly distinguishes it from a proof of global minimality.
* Zhao Hui Du's 2019 OEIS entries [A307234](https://github.com/oeis/oeisdata/blob/main/seq/A307/A307234.seq) and [A307235](https://github.com/oeis/oeisdata/blob/main/seq/A307/A307235.seq) give the decimal expansions of
  respectively
  `2/3 + π/6 + √3/4` and `√2 + √(1 − √3 + π/3)`. The geometric interpretations are recorded as claims; A307235 explicitly mentions assumptions on the cuts. Bernard Schott points to D447 and Baumann in A307234. G. C. Greubel extended A307235 from term 32 onward.

**Checking the four-piece formula.** In the notation of the D447 commentary (p. 4) put `c=√3−2`, `a=arctan c=−π/12`, `d=√(5−3√3+4ca)`, `b=√2(1+c/d)`. The cut length there is

    b − 2(1 − b/√2) a √(1/c² + 1)
      = √2 + (√2 c − 2a √(1+c²))/d.

Writing `z=1−√3+π/3`, one has `d²=(−c)z`, `√(1+c²)=2√(−c)`, and `√2 c=(1−√3)√(−c)`. Thus the last fraction equals `√z`, as in A307235.

The issue addressed by the [three-piece proof](theorem.md) and the [four-piece proof](../four-equal-areas-minimum-perimeter-1453/theorem.md) is the lower bound for arbitrary measurable partitions, including disconnected ones. We did not find that argument or an unrestricted lower bound in the sources examined here. This is not an exhaustive literature review or a claim of priority.
