# Notes for the field "the human past and its texts" (round one)

Written 2026-12-17. Thirteen entries are in `candidates.md`.

## How far the checking went

The web-search quota shared by the fleet ran out after nine queries. After that,
three more queries got through (on Herculaneum, on Linear B and on the Altar
Stone); every other attempt was refused. Facts were therefore checked mainly by
opening papers and repository files directly (arXiv and GitHub), which is why
so many sources are `seen: page`. Consequences the referee should know:

- Each Status paragraph says which of its two queries was actually run. A query
  marked "refused by the search quota" was typed and sent, but no search took
  place. It still has to be run.
- PAST-09 and PAST-12 have no successful search at all. Their openness rests on
  the benchmark papers and repositories that were read.
- Three source attributions come from a search summary that listed several links
  without saying which link carried which fact. They are best guesses:
  PAST-03 source 4 (the EurekAlert release is taken to be the one on Bruins and
  van der Plicht); PAST-05 source 3 (the China Daily page of 28 October 2016 is
  taken to carry the rule on the date of findings); PAST-10 source 1 (the
  Southampton record is taken to be the 2018 paper of Hoffmann and colleagues).
- PAST-11: two search summaries of the 2026 work disagree. One, from the
  Wikipedia article, says a comparison with sampled Orcadian outcrops makes a
  north-east Scottish origin very unlikely. The other, from a ScienceDaily
  report of a study led by Pirrie, says several suspected sources were ruled
  out and treats the Orcadian Basin as still the candidate. They may describe
  the same paper. The entry reports both and relies on neither; the referee
  should read the Journal of the Geological Society paper. The first author of
  the Journal of Quaternary Science paper was also given two ways (Veness,
  Clarke), so the entry cites it by title.
- Titles marked "title not seen" were not shown by the search; the description
  in their place is mine.

## (a) Existing lists, blind tests, benchmarks and prizes

Prizes with written criteria

- Vesuvius Challenge, open prizes: 2027 Grand Prize (whole-scroll unrolling, 70%
  legibility per column, at most 8 hours of human input, two-stage review);
  First Letters (10 letters inside 4 cm² of a scroll with no text yet); title of
  PHerc. Paris. 4; 3D ink detection (legible text in at least 5 reserved scroll
  regions); monthly progress prizes.
  https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/34_prizes.md
- Vesuvius Challenge, list of open technical problems in scanning, unwrapping
  and ink recovery (a long page; only its headings were read).
  https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/37_2026_open_problems.md
- National Museum of Chinese Writing, reward for each newly deciphered oracle
  bone character, judged on published evidence.
  https://www.chinadaily.com.cn/china/2016-10/28/content_27203697.htm

Benchmarks and blind tests with a scoring procedure

- SIGTYP 2022 shared task on cognate reflex prediction: ten surprise datasets
  released after the systems were built; edit distance, B-Cubed F-score, BLEU.
  https://raw.githubusercontent.com/sigtyp/ST2022/main/README.md
- Latin Epigraphic Dataset with Aeneas, and I.PHI with Ithaca: restoration of
  gaps, province or region, date; test split fixed by the last digit of the
  inscription identifier.
  https://raw.githubusercontent.com/google-deepmind/predictingthepast/main/README.md
  and https://raw.githubusercontent.com/google-deepmind/ithaca/main/README.md
- Pythia, the earlier Greek restoration benchmark: 30.1% character error rate
  against 57.3% for human epigraphists. arXiv:1910.06262
- Restoration of fragmentary Babylonian texts with recurrent networks, a
  restoration test for cuneiform (downloaded, not read closely). arXiv:2003.01912
- NeuroDecipher benchmark files for Ugaritic with Hebrew and Linear B with
  Greek: share of cognate pairs recovered. arXiv:1906.06718 and
  https://raw.githubusercontent.com/j-luo93/NeuroDecipher/master/README.md
- RePAIR: 1,070 fresco fragments in 117 groups solved by archaeologists; Q_pos
  and pose errors. arXiv:2410.24010
- HUST-OBS: images of 1,588 deciphered and 9,411 undeciphered oracle bone
  character classes. arXiv:2401.15365
- Enoch: leave-one-out error against radiocarbon dates of 24 Dead Sea Scrolls
  manuscripts, in effect a small benchmark for handwriting-based dating.
  arXiv:2407.12013

Public corpora that can serve as checkers

- Electronic Babylonian Library: about 25,000 transliterated fragments with a
  public interface and a Zenodo snapshot; joins are recorded per fragment.
  https://raw.githubusercontent.com/ElectronicBabylonianLiterature/transliterated-fragments/main/README.md
- Open Khipu Repository: open data on Inka-style khipus, with stable KH
  numbers; no test or prize attached.
  https://raw.githubusercontent.com/khipulab/open-khipu-repository/master/README.md
- IE-CoR, the Indo-European cognate database (160 varieties, 170 concepts,
  4,981 cognate sets): the data behind the dispute on the age of the family.
  https://raw.githubusercontent.com/lexibank/iecor/master/README.md
- Voynich corpora and entropy code of Lindemann and Bowern. arXiv:2010.14697
- Allen Ancient DNA Resource: public genotypes and dates of ancient
  individuals; described in the TPS paper.
  https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9421539/

Recalled but not confirmed in this run (no link, to be checked by the librarian):
a state prize for deciphering the Indus script; a public competition on
translating Old Assyrian letters; the PAN shared tasks on authorship
verification; the international inter-comparisons of radiocarbon laboratories;
the artificial manuscript traditions used to score stemma reconstruction.

## (b) Ideas dropped, with the reason

- Voynich: a natural-language text with character entropy as low as the
  manuscript's. Dropped: an old Hawaiian orthography already comes close
  (Bennett 1976, as reported in arXiv:2010.14697), so the answer turns on which
  orthographies are allowed.
- Voynich: a test for a claimed decipherment on held-out folios. Dropped: no
  wording under 100 words that two readers would apply the same way.
- Linear A, Proto-Elamite, Indus, Rongorongo, Linear Elamite: a held-out test
  for a proposed reading. Dropped for this round: no source could be confirmed
  after the search quota ran out; PAST-08 is the control case instead.
- Rongorongo: was any tablet carved before European contact. Dropped: dates the
  wood, not the carving; source not confirmed.
- Date and homeland of Indo-European. Dropped: the dispute is about model
  choices on the same data, and the recent results could not be confirmed here;
  a calibration test on IE-CoR would be the way in (see the corpus above).
- A migration tested with ancient DNA (steppe ancestry in named populations).
  Dropped: no source confirmed in this run; PAST-13 is the only ancient-DNA
  entry and is the weakest.
- Mesopotamian Middle against Low-Middle chronology. Dropped: search refused,
  nothing confirmed.
- The pathogen of the Plague of Athens. Dropped: search refused, nothing
  confirmed.
- Khipus matched to colonial Spanish documents. Dropped: the only known match
  could not be confirmed, and "match" needs a significance rule not yet found.
- Restoration of Greek inscriptions (Ithaca: 62% alone, 72% for historians
  using it). Dropped as too close to PAST-07; the record may have moved.
- Restoration of cuneiform or papyrus gaps. Dropped as a third benchmark of the
  same kind.
- Hole count of the Antikythera calendar ring. Dropped: answered as far as the
  surviving fragment allows (arXiv:2403.00040).
- First Letters as a census over the unread scrolls. Dropped: would be a third
  Herculaneum entry.
- Old Assyrian machine translation. Dropped: not confirmed; translation scores
  are a weak proxy for a correct reading.
- Unpublished Oxyrhynchus papyri as a census. Dropped: images are not public.
- Shredded state-security files. Dropped: named private persons.
- Tombs and lost sites. Dropped: only a lucky excavation answers them.
- Causes of collapses (Late Bronze Age, Maya). Dropped: "explain" with no test.
- Population of Roman Italy. Dropped: no decisive measurement.
- The source of the unidentified eruptions of the historical period. Dropped:
  belongs to the Earth field; Thera kept because the dispute is archaeological.
- The Big Void of the Great Pyramid. Dropped: exploration, no stated test.
- Authorship of disputed ancient works by stylometry. Dropped: no ground truth
  against which a claim could be checked.

## What a second round should add

Entries on undeciphered scripts with a real held-out test, one or two questions
that ancient DNA can settle about a named migration, the Indo-European dating
test on IE-CoR, and the Mesopotamian chronology, once searches are possible.
