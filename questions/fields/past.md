# The human past and its texts

10 open questions, admitted under [the standard](../STANDARD.md). "Open" means: as far as the recorded searches found on the date given in each entry.

## PAST-01 · A sealed Herculaneum scroll read by an automated pipeline

`kind: exists` `reach: compute` `checker: T` `cost: the prize's review team, weeks per submission`

**Question.** Can any of the 13 sealed Herculaneum scroll volumes listed on 17 December 2026 for the Vesuvius Challenge 2027 Grand Prize be virtually unrolled over its whole recto surface, with at least 70% of each column's preserved characters legible letter by letter, by a pipeline given at most 8 documented hours of human input, apart from making generic training data?

**Counts as an answer.** The 13 are PHerc. 125, 191, 211, 257, 268, 358, 800, 813, 826, 1203, 1218, 1447 and 1545 [4]. Yes: the Vesuvius Challenge Review Team, or the substitute named under Checker, rules at any date that a submission for one of them meets every criterion of that prize as published on 17 December 2026 [1]. No: cannot be shown. Partial: a prize awarded at the organisers' discretion to a near miss on one of them; or a whole-surface unrolling of one that, by the reviewers' figures, misses only the legibility or the human-input limit. Other scrolls count as nothing.

**Checker.** The prize's two-stage review [1]. Its Technical Team reruns the submitted pipeline from a Docker image and decides three points: reproduction, the count of human hours, and whether training and predicted regions overlap, which is not allowed. Its Papyrology Team then scores each column and alone decides legibility. Code, meshes and images must be public, so others can recount. If the Review Team stops reviewing, the substitute is a peer-reviewed paper in which non-authors of the pipeline report both stages.

**Known.** In June 2026 the organisers' team reported the first complete virtual unrolling and reading of a rolled Herculaneum papyrus, PHerc. 1667: 22 columns of an ethical treatise, unwrapped semi-automatically with about 25 hours of manual annotation for each of 31 wraps [2][3]. That scroll is not among the 13 [4]. In eleven of the 13 no letters have been found yet, by the prize lists [1][4]. A December 2025 preprint fits a spiral surface model to a damaged scroll automatically [5]; the prize page calls the organisers' spiral fitter their state of the art for whole-scroll segmentation [1].

**Posed by.** The Vesuvius Challenge, as its 2027 Grand Prize, deadline 25 June 2027 [1]. Sharpened here: the question is detached from the deadline, list and criteria are pinned to 17 December 2026, discretionary awards count as partial, and a substitute reviewer is named.

**Why it matters.** Hundreds of rolls remain sealed [2]. Papyrologists and historians of philosophy get a library, not one book, only if the method runs with little human input.

**Status.** Open as of 2026-12-17. Searched: "Vesuvius Challenge 2026 grand prize read 90% of scroll progress update"; "Herculaneum scroll fully automated virtual unwrapping whole scroll read December 2026". Read: the prize page, which lists the prize as open [1], and the winners page, which lists no award of it [6]. Nearest result: PHerc. 1667, read in full by a semi-automated method [3].

**Sources.**
1. Vesuvius Challenge. Open Prizes: rules of the 2027 Grand Prize and of the PHerc. Paris. 4 title prize. Source file of scrollprize.org/prizes, as it stood on 17 December 2026. https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/34_prizes.md (seen: page)
2. Vesuvius Challenge. An entire Herculaneum scroll has been read for the first time. Announcement of 25 June 2026. https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/36_firstscroll.md (seen: page)
3. Angelotti G., Parsons S., Nicolardi F., et al. Complete virtual unwrapping and reading of a rolled Herculaneum papyrus. Preprint, June 2026. arXiv:2606.29085 (seen: page)
4. Vesuvius Challenge. Scroll volumes eligible for each prize (data file of the prize page), as it stood on 17 December 2026. https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/src/data/prizeEligibility.json (seen: page)
5. Henderson P. Virtually Unrolling the Herculaneum Papyri by Diffeomorphic Spiral Fitting. Preprint, December 2025. arXiv:2512.04927 (seen: page)
6. Vesuvius Challenge. Winners: source file of scrollprize.org/winners, as it stood on 17 December 2026. https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/15_winners.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "Vesuvius Challenge 2027 Grand Prize awarded whole scroll automatically unrolled": nothing newer found. Sources: the referee opened and confirmed 6 of 6. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-02 · Title and author of the Herculaneum scroll PHerc. Paris. 4

`kind: reconstruct` `reach: compute` `checker: T` `cost: papyrologists, days per submitted image`

**Question.** What are the author and the title of the Epicurean prose work in the sealed Herculaneum scroll PHerc. Paris. 4 (Scroll 1 of the Vesuvius Challenge), as written in a title inside the scroll itself?

**Counts as an answer.** Yes: an image of a title in the scroll, generated by program from a published CT scan and mesh, with no hand-marked letters and no overlap between the ink model's training data and the title region [1], in which papyrologists read the author's name and the name of the work. The reading counts once the Vesuvius Challenge Papyrology Team announces it or a peer-reviewed publication prints it. No book number is needed. Partial: author alone or work alone, read in the same way. Attribution from the body text counts as nothing. No: cannot be shown; missing ink is no answer.

**Checker.** Two steps [1]. Reproduction: the prize's Technical Team, or failing it any group other than the claimant, regenerates the image from scan, mesh and code and checks the two exclusions. Reading: papyrologists transcribe the image, and they alone decide whether a name is read; a name they give only as a conjecture does not count. The submitter need not read the title. Reading takes a trained papyrologist hours once the image exists.

**Known.** The passages of the 2023 Grand Prize came from this scroll; substantial continuous Greek text has since been recovered, and author and title remain unknown [1][2]. The expected title region shows no detectable ink so far, and the top rows are physically missing [1]. Titles have been read inside two other closed scrolls, PHerc. 172 and PHerc. 139 (Philodemus, On Gods, Book 8) [1][2]. A June 2026 report shows ink directly visible in a higher-resolution scan of PHerc. Paris. 4, matching the 2023 reading [2][3].

**Posed by.** The Vesuvius Challenge, as its prize for the title of PHerc. Paris. 4, deadline 25 June 2027 [1]. Sharpened here: partial credit for author or work alone; attributions from content excluded; a peer-reviewed publication as a second route; names given only as conjectures do not count.

**Why it matters.** Scholars editing the columns already read from this scroll do not know whose book it is; the title gives author, work and book number at once.

**Status.** Open as of 2026-12-17. Searched: "Vesuvius Challenge 2026 grand prize read 90% of scroll progress update". Not run: "PHerc. Paris. 4 Scroll 1 title author identified". Read: the prize page, which lists the title as still missing [1], and the winners page, which lists no award for it [4]. Nearest result: the title of PHerc. 139, a different scroll [2].

**Sources.**
1. Vesuvius Challenge. Open Prizes: rules of the 2027 Grand Prize and of the PHerc. Paris. 4 title prize. Source file of scrollprize.org/prizes, as it stood on 17 December 2026. https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/34_prizes.md (seen: page)
2. Vesuvius Challenge. An entire Herculaneum scroll has been read for the first time. Announcement of 25 June 2026. https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/36_firstscroll.md (seen: page)
3. Angelotti G., Parsons S., Nicolardi F., et al. Complete virtual unwrapping and reading of a rolled Herculaneum papyrus. Preprint, June 2026. arXiv:2606.29085 (seen: page)
4. Vesuvius Challenge. Winners: source file of scrollprize.org/winners, as it stood on 17 December 2026. https://raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/15_winners.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "PHerc. Paris. 4 Scroll 1 title author read title prize awarded": nothing newer found. Sources: the referee opened and confirmed 4 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-03 · The calendar year of the Minoan eruption of Thera

`kind: value` `reach: lab` `checker: L` `cost: one laboratory, months per determination`

**Question.** In which calendar year BCE did the Minoan (Late Bronze Age) eruption of Thera, Santorini, take place, to within a window of ten years?

**Counts as an answer.** Yes: two determinations by different laboratories, each dating the eruption with a 95% range no wider than ten years, both ranges inside one ten-year window. Accepted routes only: volcanic glass found in an annually counted ice core and chemically matched to the Minoan eruption deposit; or a plant killed by the eruption, its last ring dated by tree-ring cross-dating or by a radiocarbon spike in annual measurements. Partial: one such determination, or two that do not fit one window. No partial credit for a range wider than ten years, or for one reached by another route, however narrow.

**Checker.** A second laboratory repeats the measurement: major- and trace-element analysis of the glass against Santorini reference material, or annual radiocarbon measurements on the same rings. Both are standard methods; the cost is access to the core or the wood, then months of instrument time. The range and its confidence level are read from the published determination.

**Known.** About 90 annual radiocarbon measurements for 1660–1507 BCE show offsets in the calibration curve; a spike at 1557 or 1528 BCE could anchor the date [1]. Tsunami deposits and the end of Akrotiri put the eruption most likely between 1609 and 1560 BCE [2]. An olive shrub buried on Therasia supports the mid-16th century BCE and overlaps several ice-core sulfate markers [3]. The one search that ran found no report of ice-core glass matched to Thera.

**Posed by.** A long dispute between radiocarbon and archaeological dating of the Aegean Bronze Age [1][2]. Sharpened here: the two accepted routes, the rule of two laboratories, and the ten-year window, narrow enough to hold only one of the candidate spike years 1557 and 1528 BCE [1].

**Why it matters.** The date ties together the chronologies of Egypt, the Levant and the Aegean; Bronze Age historians and ice-core scientists both use it as an anchor.

**Status.** Open as of 2026-12-17. Searched: "Thera Santorini eruption date ice core tephra radiocarbon new result 2025 2026". Not run: "Thera eruption exact year tephra identified Greenland ice core Minoan eruption". Nearest result: a 2026 study that proposes spike years but fixes no date [1].

**Sources.**
1. Erdil and colleagues. Annual radiocarbon measurements, 1660–1507 BCE, and the date of the Thera eruption (title not seen). Radiocarbon, online 12 February 2026. https://www.cambridge.org/core/product/19EFBCFF19FD04BB0CB0CBED9CCE4013/core-reader (seen: search)
2. Cornell University news report on Manning, PLOS ONE, September 2025: eruption most likely between 1609 and 1560 BCE. https://news.cornell.edu/index%2ephp/node/325009 (seen: search)
3. Pearson and colleagues. Olive shrub buried on Therasia supports a mid-16th century BCE date for the Thera eruption. Scientific Reports, 2023. https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10147620/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Thera Minoan eruption tephra identified Greenland ice core exact year 2026": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-04 · Enoch's dates for the Dead Sea Scrolls against new radiocarbon

`kind: predict` `reach: lab` `checker: L` `cost: one AMS laboratory, months; needs samples`

**Question.** Do the date ranges that the Enoch model assigned from handwriting to Dead Sea Scrolls manuscripts it was not trained on agree with radiocarbon dates measured afterwards on those manuscripts, with a mean absolute error of at most 30.7 years over at least 24 of them?

**Counts as an answer.** The test set: the 124 of the study's 135 manuscripts that supplied no training image [1]. A date counts if measured after 26 June 2024 with the study's solvent cleaning; it is reduced to the midpoint between the earliest and latest year of its unmodelled 95.4% calibrated range. Enoch's estimate is the midpoint of its range in the 2024 preprint [1]. Yes: at least 24 test manuscripts so dated, mean absolute error over all of them at most 30.7 years. No: at least 24, error above 30.7. Partial: fewer than 24. Estimates revised after the measurements count as nothing.

**Checker.** Accelerator mass spectrometry in a radiocarbon laboratory, after cleaning that removes the castor oil applied to many fragments in the 1950s [1], then calibration; the comparison with the preprint's table of ranges is arithmetic that anyone can repeat. The cost is destructive sampling, which needs the consent of the scrolls' custodians.

**Known.** Enoch was trained on 24 radiocarbon-dated manuscripts; leave-one-out tests gave mean absolute errors of 27.9 to 30.7 years, by a reduction to single years the preprint does not spell out [1]. For 135 further manuscripts, two of the authors read a minimum and maximum year off Enoch's prediction plots, blind; these ranges are 20 to 280 years wide, median 90 [1]. Palaeographers judged 107 of them (79%) realistic, a judgement, not a measurement [1][2]. Eleven of the 135 supplied training images to the model or a variant: 4Q27, 4Q161, 4Q267, 4Q375, 5/6Hev1b, 11Q5, Mas1l, 1QIsaa, 1QpHab, 11Q19 and 1QS [1].

**Posed by.** New here. The authors validated Enoch by leave-one-out tests and by palaeographers' judgement [1][2]; this entry asks for the out-of-sample test. Bars: the study's largest leave-one-out error, and 24 manuscripts, the size of its training set. The midpoint rule is fixed here.

**Why it matters.** The scrolls' dates set the chronology of early Jewish literature and of the biblical text; a handwriting method that passes this test spares further destructive sampling.

**Status.** Open as of 2026-12-17. Searched: "Enoch model dating Dead Sea Scrolls radiocarbon AI writing style PLOS ONE 2025 undated manuscripts 79%". Not run: "Dead Sea Scrolls new radiocarbon dates 2026 test of Enoch AI date predictions". Read: the preprint and its tables [1]. Nearest result: the original study, with no new dates for the test manuscripts [2].

**Sources.**
1. Popović M., Dhali M. A., Schomaker L., et al. Dating ancient manuscripts using radiocarbon and AI-based writing style analysis. Preprint, version 1 of 26 June 2024 (tables G9, G10, I15 to I17). arXiv:2407.12013 (seen: page)
2. The same study as published in PLOS ONE, 4 June 2025. https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12136314/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "Dead Sea Scrolls new radiocarbon dates 2026 test of Enoch handwriting model predictions": nothing newer found. Sources: the referee opened and confirmed 1 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-06 · Unrecorded joins among the cuneiform fragments of the eBL corpus

`kind: census` `reach: compute` `checker: T` `cost: one Assyriologist, minutes to hours per pair`

**Question.** Which pairs of fragments in the Electronic Babylonian Library corpus of transliterated cuneiform tablets, in its Zenodo snapshot of 1 September 2023, are pieces of one and the same tablet but are not recorded as joined in that snapshot?

**Counts as an answer.** Yes: one list of accepted pairs, reached by two searches of different principle that each cover every pair of fragments in the snapshot and end with the same accepted pairs. An empty list is not an answer. No: not applicable. Partial: each accepted pair. A pair is accepted when both museum numbers are in the snapshot, its `joins` fields do not list them together, and the join, direct or indirect, is entered in the eBL catalogue by the project's editors or printed in a peer-reviewed publication. A pair not so accepted counts as nothing, whoever or whatever proposed it.

**Checker.** An Assyriologist compares photographs and transliterations of the two fragments on the eBL site; where both pieces are in one museum, a curator can try the physical join. The eBL editors decide what enters the catalogue's join list, which rests on the British Museum's catalogue and join books, corrected by the project's staff [2]. Whether a pair was already recorded is read from the snapshot file. For the end, both searches publish their candidates and accepted pairs.

**Known.** The corpus holds around 25,000 tablets and fragments with over 350,000 lines of transliterated text; each fragment record has a `joins` field, and a public interface serves later versions [1]. The project states that its members have identified thousands of fragments and discovered around 1,200 joins, "but many more remain to be found" [2]. No count of the joins entered since the snapshot was found.

**Posed by.** The eBL project, whose stated goal is a lasting solution to the fragmentary state of Babylonian literature [2]. Sharpened here: the fixed snapshot, the pair of museum numbers as the unit, the rule for acceptance, and the end: two exhaustive searches of different principle that agree.

**Why it matters.** Each join restores lines of Babylonian literature or scholarship; the editors of those texts and the museums holding the pieces are waiting.

**Status.** Open as of 2026-12-17. Searched: "electronic Babylonian Library Fragmentarium number of fragments joins identified Gilgamesh missing lines". Not run: "cuneiform fragment joins automatic detection eBL corpus new joins found 2026". Read: the two repository files [1][2]. Nearest result: about 1,200 joins found by the project so far, with more expected [2].

**Sources.**
1. Electronic Babylonian Library. Transliterated Fragments: repository README, with the abstract of Cobanoglu et al., Journal of Open Humanities Data, 2024 (doi:10.5334/johd.148), and the Zenodo snapshot of 1 September 2023 (doi:10.5281/zenodo.10018951). https://raw.githubusercontent.com/ElectronicBabylonianLiterature/transliterated-fragments/main/README.md (seen: page)
2. Electronic Babylonian Library. About the Library (formerly Fragmentarium): source file of the eBL website, as it stood on 17 December 2026. https://raw.githubusercontent.com/ElectronicBabylonianLiterature/ebl-frontend/master/src/about/ui/fragmentarium.tsx (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "Electronic Babylonian Library new joins cuneiform fragments automatic join detection 2026": nothing newer found. Sources: the referee opened and confirmed 2 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-07 · Dating Latin inscriptions from their text to under 13 years

`kind: record` `reach: compute` `checker: P` `cost: hours on one GPU`

**Question.** What is the smallest mean distance, in years, between predicted dates and the ground-truth date ranges of the test inscriptions of the Latin Epigraphic Dataset (the file led.json released with Aeneas), for a model that is given only the transcribed text of each test inscription?

**Counts as an answer.** The distance is zero when the predicted year lies inside the range, otherwise the gap to its nearer end [3]. The end, a mean of zero, is not expected. Partial: a model with public code and weights whose mean on the Aeneas test split (identifiers ending in 3) is below 13 years and below that of the released Aeneas checkpoint, both scored by one program on the same inscriptions. Its training data must be listed in full and hold no test inscription; pretraining on unlisted text or the open web disqualifies. No partial credit for another split or dataset.

**Checker.** Anyone can rerun both models: the dataset file, the released Aeneas weights and the code, with the split rule and the date-distance function, are public [1][2][3]. One scoring program scores the challenger and the Aeneas checkpoint on the same test inscriptions, each given the text alone. Scoring takes minutes to hours; retraining takes a GPU.

**Known.** Aeneas dates Latin inscriptions to a 13-year distance from their ground-truth ranges; its date head works from the text, and only its geographical head also uses images [1]. Its predecessor Ithaca stayed within 30 years for Greek inscriptions [4]. Aeneas also restores gaps of up to ten characters with 73% top-20 accuracy and assigns one of 62 provinces with 72% accuracy; the dataset holds over 176,000 inscriptions [5]. The code sends identifiers ending in 3 to the test split and in 4 to validation [2].

**Posed by.** Assael, Sommerschield and colleagues, who published dataset, split, code and score [1][5]. Sharpened here: one metric, the comparison with the released checkpoint under one scoring program, and the rule on training data.

**Why it matters.** Epigraphers date inscriptions by hunting for parallels; a tighter automatic estimate changes which reigns and events an undated text can be tied to.

**Status.** Open as of 2026-12-17. Searched: "Aeneas Latin inscriptions Nature 2025 restoration accuracy dating 13 years Ithaca benchmark dataset". Not run: "Latin Epigraphic Dataset dating benchmark model outperforms Aeneas years". Read: the repository's README, data loader and loss code as they stood on 17 December 2026 [1][2][3]. Nearest result: Aeneas itself, at 13 years [1].

**Sources.**
1. Assael Y., Sommerschield T., Cooley A., et al. Contextualising ancient texts with generative neural networks: README of the code repository (the dataset file is led.json, the checkpoint aeneas_117149994_2.pkl). https://raw.githubusercontent.com/google-deepmind/predictingthepast/main/README.md (seen: page)
2. The same repository, training data loader (test and validation split by last digit of the identifier). https://raw.githubusercontent.com/google-deepmind/predictingthepast/main/train/dataloader.py (seen: page)
3. The same repository, loss functions (date_loss_l1, the distance from a predicted date to a date range). https://raw.githubusercontent.com/google-deepmind/predictingthepast/main/predictingthepast/util/loss.py (seen: page)
4. Assael Y., Sommerschield T., Shillingford B., et al. Restoring and attributing ancient texts using deep neural networks: README of the code repository. https://raw.githubusercontent.com/google-deepmind/ithaca/main/README.md (seen: page)
5. Google DeepMind. Aeneas transforms how historians connect the past. 23 July 2025, on the Nature paper doi:10.1038/s41586-025-09292-5. https://deepmind.google/discover/blog/aeneas-transforms-how-historians-connect-the-past/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Latin Epigraphic Dataset chronological attribution model outperforms Aeneas 13 years": nothing newer found. Sources: the referee opened and confirmed 4 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-08 · Machine decipherment of Linear B from Greek, with no key

`kind: record` `reach: compute` `checker: P` `cost: hours on one GPU`

**Question.** What is the highest share of the 455 Linear B words that have a Greek partner in the "Linear B/names" benchmark of Luo, Cao and Barzilay (2019) that a program matches to a correct partner, when its only data are the benchmark's 919 Linear B words and its unpaired list of Greek names?

**Counts as an answer.** A word is matched when the program's first choice for it is one of its gold partners [4]. The end is all 455. Partial: a program with public code that matches more than 67.3%, in a run picked without looking at the gold pairs. A program that uses anything beyond the two lists counts as nothing: sign values, word pairs, Mycenaean scholarship, other Greek text, or any pretrained model. Telling it how many words have partners is allowed, as in the original method [1]. No partial credit for the easier "Linear B" setting, in which every word has a partner.

**Checker.** Scoring compares the program's output with the gold pairs in the public file `linear_b-greek.names.cog`, which marks the 455 words that have partners [2][3]. Rerunning the submitted code from scratch on the two word lists shows what it used and how the reported run was picked. Minutes to score, hours to retrain.

**Known.** The NeuroCipher model matched 67.3% in this setting and 84.7% in the easier one, with random restarts and the best run chosen by the training objective [1]. On Ugaritic with Hebrew it reached 65.9%, against 60.4% for an earlier Bayesian model [1]. The data file has 919 Linear B words, 455 of them with one or more Greek partners [3]. A later model by the same group dropped known word boundaries and a known related language [5]. A separate combinatorial-optimisation method is reported tested on Linear B against Mycenaean Greek lexica, with no score for this benchmark read here [6].

**Posed by.** Luo, Cao and Barzilay, who built the benchmark from a script already deciphered by hand so that a program's output can be scored [1]. Sharpened here: nothing beyond the two word lists may be used, pretrained models included, and the run must be picked without the gold pairs.

**Why it matters.** A method that cannot re-decipher Linear B blind has little claim on Linear A or other unread scripts; specialists want this control before they trust a machine reading.

**Status.** Open as of 2026-12-17. Searched: "automatic decipherment Linear B cognate identification accuracy NeuroCipher 67.3% surpassed". Not run: "neural decipherment Linear B Ugaritic cognate accuracy benchmark Luo Barzilay 67.3% automatic decipherment state of the art". Nearest result: 67.3% [1]. Audited 2026-12-17: a combinatorial-optimisation method is reported tested on Linear B, with no score for this setting [6]; unsettled.

**Sources.**
1. Luo J., Cao Y., Barzilay R. Neural Decipherment via Minimum-Cost Flow: from Ugaritic to Linear B. ACL 2019. arXiv:1906.06718 (seen: page)
2. NeuroDecipher: README of the code and data repository. https://raw.githubusercontent.com/j-luo93/NeuroDecipher/master/README.md (seen: page)
3. The same repository, data file of the "Linear B/names" setting. https://raw.githubusercontent.com/j-luo93/NeuroDecipher/master/data/linear_b-greek.names.cog (seen: page)
4. The same repository, evaluator (a word scores when its best prediction is one of its cognates). https://raw.githubusercontent.com/j-luo93/NeuroDecipher/master/nd/evaluate/evaluator.py (seen: page)
5. Luo J., Hartmann F., Santus E., Cao Y., Barzilay R. Deciphering Undersegmented Ancient Scripts Using Phonetic Prior. Preprint, October 2020. arXiv:2010.11054 (seen: page)
6. Tamburini F. Journal article on decipherment as combinatorial optimisation, reported 30 May 2025, expanding a 2023 workshop paper; title and results not read here. Frontiers in Artificial Intelligence, doi 10.3389/frai.2025.1581129. https://www.frontiersin.org/articles/10.3389/frai.2025.1581129/full (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "Tamburini decipherment coupled simulated annealing Linear B names cognate identification accuracy NeuroCipher 67.3": unclear (The search found exactly the work the note feared: Tamburini's CAWL 2023 paper on decipherment as combinatorial optimisation with coupled simulated annealing, tested on Linear B and Mycenaean Greek lexica, and an expanded article reported in Frontiers in Artificial Intelligence on 30 May 2025 (doi 10.3389/frai.2025.1581129) whose abstract is reported to claim better cognate identification than current state-of-the-art systems on established benchmarks; no accuracy figure and no mention of 67.3% or NeuroCipher appeared, and neither Frontiers nor ACL Anthology can be opened by the two permitted routes. Settled by the results table of the 2025 article or of the 2023 paper: a cognate-identification score for the Luo, Cao and Barzilay Linear B/names setting, plus whether the method's inputs stay inside the two word lists, since sign-value or phonetic priors count as nothing here). Sources: the referee opened and confirmed 5 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-09 · Predicting withheld cognate words in the SIGTYP 2022 surprise data

`kind: record` `reach: compute` `checker: P` `cost: minutes with the task's scoring package`

**Question.** What is the lowest normalized edit distance between predicted and attested word forms, averaged as in the official results over the ten surprise datasets of the SIGTYP 2022 shared task on cognate reflex prediction, when 10% of the forms are withheld?

**Counts as an answer.** The figure is the "ED (NORM)" column of the table for the surprise partition at proportion 0.10, as computed by version 1.4 of the task's `st2022` package [1][2]. The end would be zero, which irregular words put out of reach; no proof of a floor is expected. Partial: a system with public code that scores below 0.2431 there, without use of the withheld forms, whether directly or through a model pretrained on the source wordlists or on data not listed in full. No partial credit for a lower score at other proportions only, on other datasets, or on another measure.

**Checker.** The `st2022` Python package in the task repository, version 1.4, computes edit distance, normalized edit distance, B-Cubed F-score and BLEU from a file of predictions [1]. Rerunning submitted code on the public surprise files and scoring it takes minutes to hours on a laptop.

**Known.** The 2022 winner, the inpainting model Mockingbird-I1, scored 0.2431 at 10% withheld and 0.3518 at 50% [2][3]. A 2023 transformer over aligned cognate sets scored 0.2472 at 10%, behind Mockingbird, though ahead of it there in plain edit distance (0.9071 against 0.9201); in the normalized figure it was ahead at 30% (0.2888 against 0.2899) and at 50% (0.3318 against 0.3518) [3].

**Posed by.** List and colleagues, organisers of the shared task, who released the data, a baseline and the scoring code [1]. Sharpened here: one proportion and one measure as the headline, and the rule on the withheld forms.

**Why it matters.** Historical linguists use such predictions to test whether sound correspondences are regular and to propose word forms that have not been recorded.

**Status.** Open as of 2026-12-17 as far as the pages read show. Not run: "SIGTYP 2022 shared task prediction of cognate reflexes results winning system surprise data edit distance". Not run: "SIGTYP 2022 cognate reflex prediction surprise data state of the art normalized edit distance 2025". Read: the task's results file [2] and a 2023 comparison [3]. Nearest result: 0.2472 at 10% in 2023 [3].

**Sources.**
1. SIGTYP 2022 Shared Task: Prediction of Cognate Reflexes. README of the task repository. https://raw.githubusercontent.com/sigtyp/ST2022/main/README.md (seen: page)
2. Results for the Comparison: results file of the same repository, release 1.4. https://raw.githubusercontent.com/sigtyp/ST2022/v1.4/results/README.md (seen: page)
3. Akavarapu V. S. D. S. M., Bhattacharya A. Cognate Transformer for Automated Phonological Reconstruction and Cognate Reflex Prediction. Preprint, October 2023. arXiv:2310.07487 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "SIGTYP 2022 cognate reflex prediction surprise data normalized edit distance below Mockingbird 0.2431": nothing newer found. Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-10 · Iberian cave paintings older than 45,000 years: a second dating

`kind: exists` `reach: lab` `checker: L` `cost: two laboratories, months; cave sampling permits`

**Question.** Is there, at La Pasiega, Maltravieso or Ardales in Spain, a carbonate crust lying directly on painted pigment whose formation is dated to more than 45,000 years ago by a laboratory independent of the team that first reported such ages in 2018?

**Counts as an answer.** Above the bar: a 95% lower bound over 45,000 years. Independent: a report sharing no author with the 2018 study. Yes: an independent uranium-thorium age above the bar, from a crust shown in cut section to overlie pigment, with ages in stratigraphic order through it and a concordant age from a second decay-series chronometer on the same layer. No: independent redating of every crust the 2018 study put above the bar, none above it. Partial: an independent age above the bar that lacks any of those three checks; or independent redating of only some of those crusts, none above it.

**Checker.** A uranium-series laboratory other than the original one samples the crusts with the consent of the cave authorities and publishes isotope ratios, section images and ages; a further laboratory can remeasure splits of the same samples. Standard methods; the cost is sampling permission and instrument time.

**Known.** In 2018 Hoffmann and colleagues reported minimum ages for a red linear motif at La Pasiega, a hand stencil at Maltravieso and painted speleothems at Ardales, and concluded that the art predates modern humans in Europe by at least 20,000 years [1]. Critics answered that loss of uranium could inflate the ages and that no section was cut through the crusts; one figure gave about 65,000 years on one side and about 3,100 on the other [2][3]. The original team later published the full Maltravieso data [4].

**Posed by.** White and colleagues, "Still no archaeological evidence that Neanderthals created Iberian cave art" [3]. Sharpened here: the 45,000-year bar (about 65,000 years [2] less the claimed margin of 20,000 [1]), read as a 95% lower bound; the three sites; the independence rule.

**Why it matters.** A yes means Neanderthals painted cave walls; students of human cognition and of Neanderthals have waited for an independent measurement since 2018.

**Status.** Open as of 2026-12-17. Searched: "La Pasiega Maltravieso Ardales U-Th dating Neanderthal cave art dispute replication". Not run: "independent uranium-thorium redating Iberian cave art Neanderthal La Pasiega 2025 2026". Nearest result: the original team's own Maltravieso data, not an independent check [4].

**Sources.**
1. Hoffmann D. L. and colleagues. The 2018 report of uranium-thorium ages for carbonate crusts on cave art at La Pasiega, Maltravieso and Ardales (repository record; title not seen). https://eprints.soton.ac.uk/418540 (seen: search)
2. Science News. Dating questions challenge whether Neandertals drew Spanish cave art. https://sciencenews.org/article/dating-questions-challenge-whether-neandertals-drew-spanish-cave-art (seen: search)
3. White R. and colleagues. Still no archaeological evidence that Neanderthals created Iberian cave art. Journal of Human Evolution. https://digitalcommons.usf.edu/kip_articles/5193 (seen: search)
4. Standish, Pettitt and colleagues. The full uranium-thorium data of the Maltravieso dating programme. 2024. https://eprints.soton.ac.uk/496908/1/1-s2.0-S2352409X24005194-main.pdf (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "independent uranium-thorium redating La Pasiega Maltravieso Ardales cave art crust 2026": nothing newer found. Sources: the referee opened and confirmed 0 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## PAST-12 · Reassembling the Pompeii fresco fragments of the RePAIR benchmark

`kind: record` `reach: compute` `checker: P` `cost: hours on one GPU with the public metric code`

**Question.** What is the highest mean Q_pos score (the overlap, from 0 to 1, between where a method places each fragment and where the archaeologists placed it) on the 3D test puzzles of the RePAIR dataset of Pompeii fresco fragments, whether or not the largest fragment of each puzzle is fixed in place while solving?

**Counts as an answer.** The end is a mean Q_pos of 1: the archaeologists' own assemblies reproduced. Partial: a method with public code that scores above 0.384 on the provided 3D test split under the benchmark's Q_pos code, with or without the largest fragment fixed, and without access to the ground-truth poses of the puzzles it is scored on. A score above 0.127 with all fragments free that is not above 0.384 counts as nothing. No partial credit for the 2D puzzles, for synthetic fracture datasets, or for lower rotation or translation error without a Q_pos above 0.384.

**Checker.** The benchmark's Q_pos code aligns each solution on its largest fragment, then compares the placed fragments with the archaeologists' ground truth [1][3]. Data, ground truth, the training and test split and baseline code are public [1][2][3]. Rerunning a released model and scoring it takes hours.

**Known.** The dataset has 1,070 digitised fragments, which archaeologists assembled into 117 groups with 150 left ungrouped, out of about 16,000 fragments of a fresco that collapsed in a World War II bombing at Pompeii; the split is 80/20 into training and test [1]. Baselines in the paper, 3D: Q_pos 0.127 at best with all fragments free (the "Global" method) and 0.384 with the largest fragment fixed (DiffAssemble, 0.099 when free); rotation errors run from about 67 to 89 degrees [1]. On the 2D puzzles a 2025 paper reports a Q_pos of 0.38 against 0.05 for the 2024 baseline [4].

**Posed by.** Tsesmelis, Palmieri and colleagues, who released the benchmark, with fragments from the Pompeii Archaeological Park, and report that the tested baselines leave a clear gap [1][2]. Sharpened here: Q_pos on the 3D test split as the single headline figure, and the best baseline under either protocol as the bar.

**Why it matters.** Archaeologists have placed about 1,000 of some 16,000 fragments by hand [1]; conservators at Pompeii and elsewhere need a solver that works on real, eroded pieces.

**Status.** Open as of 2026-12-17 as far as the pages read show. Not run: "RePAIR benchmark Pompeii fresco fragments reassembly dataset results". Not run: "RePAIR dataset Pompeii fresco fragments reassembly benchmark new results Q_pos 2025 2026". Read: the benchmark paper [1], the baseline repository [3] and a 2025 paper on the 2D puzzles [4]. Nearest result: 0.384, a 2024 baseline [1].

**Sources.**
1. Tsesmelis T., Palmieri L., Khoroshiltseva M., et al. Re-assembling the past: The RePAIR dataset and benchmark for real world 2D and 3D puzzle solving. Preprint, October 2024. arXiv:2410.24010 (seen: page)
2. RePAIR dataset project page, source file (links to the Zenodo record 13993089 and the baseline code). https://raw.githubusercontent.com/RePAIRProject/RePAIR_dataset/main/index.html (seen: page)
3. RePAIR project. 3D Baseline Solvers and Evaluation Metrics for the RePAIR Dataset: README of the code repository. https://raw.githubusercontent.com/RePAIRProject/3D-baselines/main/README.md (seen: page)
4. Islam A., Fiorini S., James S., Morerio P., Del Bue A. ReassembleNet: Learnable Keypoints and Diffusion for 2D Fresco Reconstruction. Preprint, May 2025. arXiv:2505.21117 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "RePAIR dataset Pompeii fresco 3D reassembly Q_pos results outperform DiffAssemble": nothing newer found. Sources: the referee opened and confirmed 4 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.
