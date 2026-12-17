# Brains, minds and behaviour: entries corrected after the search audit

## MIND-02 · Zebrafish: a model that forecasts better with the true wiring diagram

`kind: exists` `reach: campaign` `checker: P` `cost: GPU-days, once the wiring diagram is public`

**Question.** Once the synaptic wiring diagram of the zebrafish recorded for ZAPBench
(release 0.1.0) is public, is there a forecasting model that, given that diagram, has
a lower grand-average mean absolute error on the test split (context 4 steps; horizons
1, 4, 8, 16 and 32 steps) than the same model given a shuffled diagram and than every
published diagram-free model?

**Counts as an answer.** Yes: with public code and three seeds, at each of the five
horizons, the model's grand-average test error with the true diagram is below (a) its
error with a shuffled diagram that keeps each neuron's number of connections, with
non-overlapping 95% intervals over seeds, and (b) the lowest error at that horizon
published before the claim, in a paper or preprint, for a model that takes no wiring
diagram. No: cannot be shown. Partial: (a) holds at all five horizons and (b) fails at
one or more. Diagrams inferred from activity or taken from another animal do not
count.

**Checker.** The benchmark's public data and scoring code
(github.com/google-research/zapbench, release 0.1.0) recompute the mean absolute error
on the fixed test split [1][3]; anyone reruns the released model with the true and the
shuffled diagram. GPU-hours to GPU-days. The claimant names the diagram-free result it
compares with; a reader checks that no lower one was public before the claim.

**Known.** ZAPBench holds the activity of 71,721 neurons over 7,879 time steps in one
fish, and reports grand-average mean absolute error at the five horizons with 95%
intervals from three seeds [1]. Its first models mostly beat naive baselines [1]. An
automated search later produced a time-series model that beat them all except at one
step ahead [2]. Both papers describe the same animal's wiring diagram as under
reconstruction [1][2], and the repository mentions none [3]. A dataset page is reported
to say a draft connectome was finished in 2026, with a resource paper listed; no
release was confirmed [4].

**Posed by.** The benchmark's authors, who write that the connectome "will also enable
the use of additional model classes" [1]; the follow-up calls it "a unique
opportunity" [2]. Sharpened here: the shuffle control, the three-seed interval and the
comparison with the best diagram-free model.

**Why it matters.** It is the first chance to test, in a whole vertebrate brain,
whether knowing every connection helps predict activity.

**Status.** Open as of 2026-12-17. Searched: "ZAPBench zebrafish activity prediction
benchmark connectome results 2026". Read: "connectome" searched in the text of [1] and
[2]; the readme and changelog of [3]. Nearest result: forecasting without the diagram
[2]; no public release of the diagram was confirmed [4].

**Sources.**
1. Lueckmann, Immer, Chen and others. ZAPBench: a benchmark for whole-brain activity prediction in zebrafish. ICLR 2025. arXiv:2503.02618 (seen: page)
2. Aygün, Belyaeva, Comanici and others. An AI system to help scientists write expert-level empirical software. Preprint, 2025. arXiv:2509.06503 (seen: page)
3. ZAPBench code repository: readme and changelog, release 0.1.0 of 3 March 2025, read on 17 December 2026. https://github.com/google-research/zapbench (seen: page)
4. Neural-mapping datasets page, reported to say a draft zebrafish connectome was finished in 2026 and to list a resource paper. https://sites.research.google/gr/neural-mapping/datasets/ (seen: search)

## MIND-03 · Brain-to-text at the speed and accuracy of conversation

`kind: exists` `reach: lab` `checker: O` `cost: one implanted participant, months of sessions`

**Question.** Has any person who cannot speak intelligibly communicated in real time
through an implanted brain-computer interface at 160 or more words per minute with a
word error rate of at most 2.5%, on sentences absent from the decoder's training data
and with a vocabulary of at least 125,000 words?

**Counts as an answer.** Yes: a peer-reviewed report in which one participant meets all
four conditions together in each of two sessions on different days, counted over every
sentence of each session's evaluation blocks, with the text produced during the
session. No: cannot be shown; the question stays open until a yes. Partial: a
peer-reviewed real-time result with a vocabulary of at least 125,000 words and unseen
sentences, counted over every evaluation sentence of one session, that is either
faster than 32 words per minute at 2.5% error or less, or faster than 62 words per
minute at less than 23.8% error.

**Checker.** Journal peer review of the clinical-study report, then recomputation by
any reader from the released prompts, decoded text and timestamps: word error rate by
word-level edit distance, speed as the words of the evaluation sentences over the time
taken to produce them. Repeating the experiment needs another implanted participant.

**Known.** Attempted speech was decoded at 62 words per minute with 23.8% word error on
a 125,000-word vocabulary in 2023; natural conversation runs near 160 words per
minute [1]. In 2024 one participant sustained 97.5% accuracy in self-paced
conversation, at about 32 words per minute, over 8.4 months [2]; a search summary of
that study reports 6.8 ± 5.6 correct words per minute to expert listeners, which is not
reconciled here [2]. Offline, on the Brain-to-Text '24 benchmark the best entry reached
5.8% against a 9.7% baseline [3]; a later system reports 5.10% there and 1.76% on the
'25 benchmark [4].

**Posed by.** The 2023 report took natural conversation as its yardstick [1]. Sharpened
here: the speed of conversation joined to the accuracy already reached at low speed,
the vocabulary and unseen-sentence conditions, and the two-session rule.

**Why it matters.** People who have lost speech to paralysis or motor neurone disease,
and trial teams deciding what an implant must deliver.

**Status.** Open as of 2026-12-17. Searched: "speech neuroprosthesis words per minute
record 2026 brain-computer interface conversational rate word error rate";
"Brain-to-Text '25 Kaggle competition final results winning word error rate". Nearest
result: 62 words per minute at 23.8% error [1], and 97.5% accuracy at about 32 words
per minute [2], a speed reported elsewhere as 6.8 correct words per minute [2].

**Sources.**
1. Willett, Kunz, Fan and others. A high-performance speech neuroprosthesis. Nature, 2023. https://pmc.ncbi.nlm.nih.gov/articles/10468393 (seen: search)
2. Card, Wairagkar, Iacobacci and others. An accurate and rapidly calibrating speech neuroprosthesis. New England Journal of Medicine, 2024. https://pubmed.ncbi.nlm.nih.gov/39141853/ (seen: search)
3. Willett and others. Brain-to-Text Benchmark '24: lessons learned. Preprint, 2024. arXiv:2412.17227 (seen: page)
4. Zhang, He, Fan and others. A cross-species neural foundation model for end-to-end speech decoding (first version titled: Decoding inner speech with an end-to-end brain-to-text neural interface). ICLR 2026. arXiv:2511.21740 (seen: page)

## MIND-05 · Phonemes from brain magnetic fields on the LibriBrain holdout

`kind: record` `reach: compute` `checker: S` `cost: GPU-hours to train, one upload to score`

**Question.** What is the highest F1-macro score for 39-class phoneme classification on
the competition holdout of LibriBrain, a public set of over 50 hours of
magnetoencephalography from one person listening to audiobooks, for a model trained
with no brain recordings other than LibriBrain (the Standard track of the 2025 PNPL
competition)?

**Counts as an answer.** The end of this record is an F1-macro of 100%; it is not
expected. Partial: a score above 65.83%, and above every Standard-track score the
organisers have published since, that the organisers' scoring server, or the
organisers themselves, report for predictions on the holdout items as released
(averages of up to 100 recordings of one phoneme). No partial credit for scores on the
public validation or test splits, for scores computed without the organisers, or for
models trained at any stage on other brain recordings.

**Checker.** Predictions for the holdout are written to a file with the competition's
Python library (pnpl) and uploaded to the organisers' EvalAI server, which holds the
labels and returns F1-macro [1]. If that server no longer accepts files, only the
organisers, a laboratory at the University of Oxford, can score one. Whether the server
was still open on 2026-12-17 was not confirmed.

**Known.** The Standard track allowed LibriBrain data only, plus pre-trained models
public before launch [1]. The organisers give 60.39% for their reference model and
0.47% for a majority-class guess, without naming the split [1]. Holdout items average
100 recordings of one phoneme, fewer for rare ones [3]. The best Standard-track holdout
score of the 2025 competition was 65.83%, by a Conformer model, which its authors say
also beat the Extended-track entries [2]. The library documents a 2026 competition on
another platform [3]. A retrospective by the organisers, reported to give their account
of the results, was not opened here [4].

**Posed by.** The organisers of the 2025 PNPL competition at NeurIPS [1]. Sharpened
here: one track, the holdout split and the score to beat.

**Why it matters.** A speech prosthesis without surgery would reach far more people;
phoneme decoding from outside the skull is its first rung.

**Status.** Open as of 2026-12-17. Searched: "LibriBrain PNPL competition 2025 results
phoneme classification winner F1 MEG". Read: "holdout" searched in the text of [1] and
[2]; the tutorial and documentation of [3]. Not read: the organisers' retrospective
[4], reported but not reachable here. Nearest result: 65.83%, the winners' own
claim [2].

**Sources.**
1. Landau, Özdogan, Elvers and others. The 2025 PNPL Competition: Speech Detection and Phoneme Classification in the LibriBrain Dataset. Preprint, 2025. arXiv:2506.10165 (seen: page)
2. de Zuazo, Saratxaga, Navas. MEGConformer: Conformer-Based MEG Decoder for Robust Speech and Phoneme Classification. Preprint, 2025. arXiv:2512.01443 (seen: page)
3. PNPL library: readme, documentation and phoneme tutorial, read on 17 December 2026. https://github.com/neural-processing-lab/pnpl (seen: page)
4. Elvers and others. Benchmarking Non-Invasive Speech BCIs: Lessons Learned from the 2025 PNPL Competition. Proceedings of Machine Learning Research volume 276, 2026. https://proceedings.mlr.press/v276/elvers26a.html (seen: search)

## MIND-06 · Sharpest restored vision without electronic zoom

`kind: record` `reach: campaign` `checker: O` `cost: a clinical trial, years`

**Question.** What is the sharpest letter acuity, measured on a standard chart with no
electronic magnification, that an electronic implant in the retina or brain, or an
optogenetic gene therapy, has given a person through a part of the visual field in
which that person could read no chart letter before treatment?

**Counts as an answer.** The end of this record is 20/80 (logMAR 0.60; lower is
sharper) or sharper under the rules below; 20/80 is the acuity projected for
photovoltaic pixels 20 micrometres wide [2]. Partial: a result sharper than 20/420
(logMAR 1.32), the sampling limit of the 100-micrometre implant, and sharper than
every such result already published. Rules: peer-reviewed; the less sharp of two
readings of one person on separate occasions; zoom off; the untreated retina receives
no usable image during the test, or read no chart letter before treatment. Cell
transplants and surgery on the lens or cornea do not count.

**Checker.** An examiner in a registered clinical trial tests acuity on a standard
letter chart with any zoom switched off, on two occasions; the pivotal trial of the
100-micrometre implant tested with and without its glasses [1]. Reading the trial
report takes hours; repeating the measurement takes a trial.

**Known.** A wireless subretinal implant with 100-micrometre pixels gave 26 of 32
participants with geographic atrophy a gain of at least 0.2 logMAR at 12 months when
used with its glasses [1]. Its pixel pitch limits acuity to about 20/420; a
feasibility trial measured 20/438 to 20/550 [4], and a four-year follow-up of the same
implant is reported at 20/438 to 20/565, mean logMAR 1.39 [4]; with zoom some
participants reached about 20/42 [3]. Pixels of 20 micrometres would correspond to
about 20/80 [2]; in rats, 22-micrometre pixels raised grating acuity close to the
animals' natural limit [5].

**Posed by.** The implant's developers, who project 20/80 for 20-micrometre pixels [2].
Sharpened here: the no-zoom rule, the kinds of treatment that count, attribution to
the treated region, the two test occasions and the two reference acuities.

**Why it matters.** People blinded by macular degeneration or retinitis pigmentosa,
and regulators comparing implants, optogenetic therapies and cortical devices.

**Status.** Open as of 2026-12-17. Searched: "PRIMA subretinal implant NEJM 2025 visual
acuity results geographic atrophy logMAR"; "PRIMA retinal implant prosthetic visual
acuity without zoom 20/420 pixel size 100 μm next-generation 20 μm pixels 20/80".
Nearest result: unzoomed acuity near the 20/420 limit [4].

**Sources.**
1. Holz and others. Subretinal Photovoltaic Implant to Restore Vision in Geographic Atrophy Due to AMD. New England Journal of Medicine, 2025. https://pubmed.ncbi.nlm.nih.gov/41124203/ (seen: search)
2. Maximizing the fidelity of a photovoltaic subretinal prosthesis for human patients. bioRxiv preprint, 2025. https://www.biorxiv.org/content/10.1101/2025.03.31.646451.full.pdf (seen: search)
3. Stanford Medicine. Eye prosthesis is the first to restore sight lost to macular degeneration. News article, 2025. https://med.stanford.edu/ophthalmology/news-and-media/news-archive/2025-stories/PRIMA2025.html (seen: search)
4. Report of prosthetic acuity with the 100-micrometre implant in a feasibility trial, and a four-year follow-up of it reported in search summaries; PubMed Central record. https://pmc.ncbi.nlm.nih.gov/articles/PMC11042236 (seen: search)
5. Bhuckory and others. Enhancing prosthetic vision by upgrade of a subretinal photovoltaic implant in situ. Nature Communications, 2025. https://strathprints.strath.ac.uk/92530/1/Bhuckory-etal-NatComm-2025-Enhancing-prosthetic-vision-by-upgrade-of-a-subretinal-photovoltaic-implant-in-situ.pdf (seen: search)

## MIND-09 · Human-level grammar judgments from ten million words

`kind: exists` `reach: compute` `checker: P` `cost: GPU-hours to train, minutes to score`

**Question.** Is there a language model, trained from scratch on at most 10 million
words of text with at most 100 million words of total exposure (the Strict-Small rules
of the 2025 BabyLM Challenge), that scores at least 88.6% on the BLiMP benchmark of
grammatical minimal pairs, the rate at which individual people agree with its labels?

**Counts as an answer.** Yes: released weights, training corpus and code; the 2025
BabyLM evaluation pipeline (github.com/babylm/evaluation-pipeline-2025, full zero-shot
evaluation) returns a BLiMP average of 88.6% or more; the corpus, together with the
training data of any model used to build it, stays within 10 million words; and the
words seen in training, repeats counted, stay within 100 million. No: cannot be shown
by a finite search. Partial: a score under these rules that is above 71.7%, the
organisers' best Strict-Small baseline, and above every Strict-Small BLiMP score
published before it under the 2025 rules.

**Checker.** The public pipeline scores BLiMP as the share of minimal pairs in which
the model gives the grammatical sentence the higher probability [6]. Anyone can rerun
it on released weights in minutes, and audit the corpus word count and the count of
words seen in training.

**Known.** Individual people agree with BLiMP's labels 88.6% of the time [1]. In 2024,
with no cap on repeated passes, the best 10-million-word system scored 81.2% and the
best 100-million-word system 86.1% [2]. The 2025 edition capped Strict-Small exposure
at 100 million words, counting repeats [5]; the source of its pipeline's readme gives
a baseline of 71.66% [6]. A participant paper lists the two baselines at 70.4% and
71.7% [3], and the findings paper says submissions beat them [4]. A 2026 edition of the
workshop is reported, so the 2025 rules pinned here may be superseded; it was not
read [7].

**Posed by.** The BabyLM organisers, who ask how language is learned from under 100
million words and plot the human score as the line to reach [2]. Sharpened here: the
2025 exposure cap, the 88.6% bar and the corpus audit.

**Why it matters.** Linguists arguing over what must be innate, and engineers who want
models that learn from little data.

**Status.** Open as of 2026-12-17. Searched: "BabyLM 2025 challenge findings results
strict-small BLiMP best score"; "Findings of the Third BabyLM Challenge arXiv 2025
strict-small results human-like". Read: the readme of [6]. Nearest result: 81.2%
without an exposure cap [2]; the top 2025 Strict-Small score was not found, and the
2026 proceedings [7] were not opened.

**Sources.**
1. Warstadt, Parrish, Liu and others. BLiMP: The Benchmark of Linguistic Minimal Pairs for English. Preprint, 2019. arXiv:1912.00582 (seen: page)
2. Hu, Mueller, Ross and others. Findings of the Second BabyLM Challenge: Sample-Efficient Pretraining on Developmentally Plausible Corpora. Preprint, 2024. arXiv:2412.05149 (seen: page)
3. Edman, Fraser. Mask and You Shall Receive: Optimizing Masked Language Modeling For Pretraining BabyLMs. Preprint, 2025. arXiv:2510.20475 (seen: page)
4. Charpentier and others. Findings of the Third BabyLM Challenge: Accelerating Language Modeling Research with Cognitively Plausible Data. Proceedings of the First BabyLM Workshop, 2025. https://aclanthology.org/2025.babylm-main.28 (seen: search)
5. Charpentier, Choshen, Cotterell and others. BabyLM Turns 3: Call for papers for the 2025 BabyLM workshop. Preprint, 2025. arXiv:2502.10645 (seen: page)
6. BabyLM evaluation pipeline 2025: readme, raw file read on 17 December 2026 (its baseline tables sit in a commented-out block). https://github.com/babylm/evaluation-pipeline-2025 (seen: page)
7. Proceedings of the Second BabyLM Workshop, 2026, reported in the ACL Anthology. https://aclanthology.org/2026.babylm-main/ (seen: search)

## MIND-13 · An image classifier that errs on the same images as people

`kind: exists` `reach: compute` `checker: P` `cost: minutes on one GPU with the public toolbox`

**Question.** Is there an image classifier whose error consistency with human observers,
computed with the model-vs-human toolbox (version 0.1) over the benchmark's 17
out-of-distribution experiments, reaches 0.43, the mean human-to-human error
consistency on those same experiments, printed as "Humans (avg)" in Table 1 of [2]?

**Counts as an answer.** Yes: public weights for which the benchmark's toolbox
(modelvshuman, version 0.1) returns an average error consistency with humans of 0.43
or more, with no parameter of the model or of its image preprocessing fitted to, or
chosen by its score against, human responses on the benchmark's images. No: a proof is
not expected; the question stays open until a yes. Partial: a value above 0.38 from
that toolbox for public weights, with or without such fitting, provided any fitting or
choosing is disclosed.

**Checker.** The benchmark's public toolbox (github.com/bethgelab/model-vs-human)
computes error consistency, a chance-corrected agreement on which images are
classified correctly, against the stored human trials [1][3]. Minutes on one GPU. A
reviewer checks how the preprocessing was chosen.

**Known.** The benchmark has 17 out-of-distribution datasets with human comparison
data [1]. Table 1 of [2] prints 0.43 for "Humans (avg)" and 0.674 as the highest value
a model could reach. Imagen, used as a classifier, held the highest reported value at
0.31; in 2026 an OpenCLIP ViT-H-14 fed blurred images reached 0.37, a Fourier filter
learned on the benchmark's human responses 0.38, and the contrast sensitivity function
as a filter 0.365 [2]. Another 2026 paper, scoring the same suite, prints the human
ceiling as about 0.39, attributed to [1], which plots the human value but prints no
such figure [4].

**Posed by.** Geirhos and co-authors, who released the benchmark to measure progress
in closing the gap between human and machine vision [1]. Sharpened here:
human-to-human consistency as the bar, pinned to one table, and the no-fitting rule.

**Why it matters.** Vision scientists use networks as models of human sight; equal
accuracy with errors on different images points to a different strategy.

**Status.** Open as of 2026-12-17. Searched: "model-vs-human benchmark error
consistency human-level out-of-distribution 2025 best model kappa". Read: "error
consistency" searched in the text of [1] and [2]; the readme of [3]; the text of [4].
Nearest result: 0.38 [2]. Two published ceilings differ, 0.43 and about 0.39, so the
bar is pinned to Table 1 of [2], computed on the trials that score the models above.

**Sources.**
1. Geirhos, Narayanappa, Mitzkus and others. Partial success in closing the gap between human and machine vision. Preprint, 2021. arXiv:2106.07411 (seen: page)
2. Wolff, Klein, Rusak, Wichmann, Brendel. Low-pass filtering improves behavioral alignment of vision models. ICLR 2026. arXiv:2602.13859 (seen: page)
3. modelvshuman toolbox, version 0.1: readme and version file, read on 17 December 2026. https://github.com/bethgelab/model-vs-human (seen: page)
4. Chang Ortega, Le Lan, Serre, Boutin. Not Too Generative, Not Too Discriminative: The Human Alignment Sweet Spot. Preprint, 22 May 2026. arXiv:2605.23819 (seen: page)
