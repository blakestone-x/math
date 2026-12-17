# Brains, minds and behaviour

12 open questions, admitted under [the standard](../STANDARD.md). "Open" means: as far as the recorded searches found on the date given in each entry.

## MIND-01 · Worm: responses to stimulating an unseen neuron, from the wiring

`kind: predict` `reach: compute` `checker: P` `cost: up to 154 fits of about 40 desktop-hours each`

**Question.** In the 2023 signal propagation atlas of the worm C. elegans, can a model
that is given an anatomical wiring diagram, and fitted with no recording in which a
given neuron was stimulated, predict the measured responses to stimulating that neuron
with a relative score of at least 0.81, the score a wiring-constrained model reaches
for held-out animals?

**Counts as an answer.** Relative score: the correlation between predicted and
measured response maps (diagonal left out) divided by that between the maps measured
in training and in held-out recordings, as `quick_start_examples/predict_stams.py` in
[3] computes both. Yes: a map whose every column comes from a model given a wiring
diagram as input and fitted with no recording in which that column's neuron was
stimulated, and no held-out recording, scores 0.81 or more, with code and fitted
models public. No: cannot be shown. Partial: under the same rules, a score whose 95%
interval lies wholly above that of the same model given a shuffled diagram.

**Checker.** Anyone recomputes the score from the released models with the script and
the stored measurements of [3]; the atlas data are public (osf.io/e2syt) [1]. Minutes.
A second group should refit a sample of columns from the released lists of recordings,
to confirm that no model saw its own neuron's stimulation or a held-out recording; one
fit takes about 40 desktop-hours [3].

**Known.** The atlas covers 23,427 neuron pairs recorded in 113 animals; responses
derived from anatomy with a biophysical model agreed poorly with those measured (R²
below 0 over all pairs) [1]. A linear dynamical model that learns weights only where
the wiring diagram allows was then fitted to those recordings [2][3]. Recomputed here
from the models and maps stored in [3]: wiring-constrained 0.81 of the train-test
correlation, fully connected 0.69, shuffled wiring 0.23. A search summary of [2] gave
92%; that figure was not reproduced. The code of [3] holds out animals or time
segments, never a stimulated neuron.

**Posed by.** Randi and co-authors asked whether connectomics predicts function and
found that anatomy alone did not [1]. Sharpened here: the rule that a model never sees
its own neuron's stimulation, the 0.81 bar taken from the stored model of [3], and the
shuffle control.

**Why it matters.** It measures how much function a wiring diagram carries for cells
never probed, the bet behind the fly, zebrafish and mouse connectome projects.

**Status.** Open as of 2026-12-17. Searched: "C. elegans signal propagation atlas
predict from connectome held-out neuron pairs model 2025"; "connectome-constrained
model C. elegans predicts held-out optogenetic perturbation responses Creamer Leifer
Pillow". Read: the code and stored models of [3]. Nearest result: 0.81 on held-out
animals [3]; no test on neurons never stimulated in training was found.

**Sources.**
1. Randi, Sharma, Dvali, Leifer. Neural signal propagation atlas of Caenorhabditis elegans. Nature, 2023. arXiv:2208.04790 (seen: page)
2. Creamer, Leifer, Pillow. Bridging the gap between the connectome and whole-brain activity in C. elegans. bioRxiv preprint, 2024. https://www.biorxiv.org/content/10.1101/2024.09.22.614271.full.pdf (seen: search)
3. Creamer_LDS_2024: code, fitted models and measured response maps for [2]. GitHub repository of the account Nondairy-Creamer, state of 17 December 2026. https://github.com/Nondairy-Creamer/Creamer_LDS_2024 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "Creamer Leifer Pillow connectome-constrained model C. elegans predict responses to stimulating neurons held out from training": nothing newer found. Sources: the referee opened and confirmed 2 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "ZAPBench zebrafish connectome release synaptic wiring diagram whole-brain activity forecasting 2026": unclear (Reported: a Google Research dataset page says a draft version of the connectome was finished in 2026, and a connectomic resource paper for the larval zebrafish brain (Janelia, Google, Harvard) is listed, with Janelia reported as planning version-indexed snapshots; the summary could not confirm that any public release has happened, so the entry's "under reconstruction" may be out of date. Opening the Google Research neural-mapping dataset page or the Janelia snapshot page, and checking whether the snapshot covers the fish recorded for ZAPBench, would settle it). Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "speech neuroprosthesis real-time words per minute word error rate 125,000-word vocabulary record 2026": nothing newer found. Sources: the referee opened and confirmed 2 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## MIND-04 · Lowest word error rate for inner speech decoded in real time

`kind: record` `reach: lab` `checker: O` `cost: one implanted participant, months of sessions`

**Question.** What is the lowest word error rate at which sentences that a person only
imagines saying, without attempting to move the vocal tract, are decoded in real time
from implanted electrodes with a vocabulary of at least 125,000 words?

**Counts as an answer.** The end of this record is a rate of 2.5% or lower under the
rules below; 2.5% is the error rate already sustained for attempted speech [2].
Partial: a peer-reviewed rate below 26%, and below every rate already published under
these rules, in which the participant was instructed to use inner speech only, the
vocabulary held at least 125,000 words, the test sentences were absent from training,
the text appeared during the session, and the rate covers every evaluation sentence of
one participant. Offline re-analysis of stored recordings does not count. No partial
credit for smaller vocabularies.

**Checker.** Peer review of the clinical-study report; any reader recomputes word error
rate from the released prompts and decoded text. Whether speech was only imagined rests
on the instructions and on the report's own checks for attempted movement. Repeating it
needs another implanted participant.

**Known.** In four participants with electrode arrays in motor cortex, imagined
sentences were decoded in real time with word error rates of 14% to 33% on a 50-word
vocabulary and 26% to 54% on a 125,000-word vocabulary (2025) [1]. For attempted
speech, one participant sustained 97.5% accuracy over 8.4 months [2]. A later paper
decodes the same inner-speech recordings offline, on the 50-word vocabulary, with an
end-to-end decoder [3].

**Posed by.** Kunz and co-authors, who presented real-time inner-speech decoding as a
proof of concept [1]. Sharpened here: the vocabulary, the real-time and unseen-sentence
rules, and the end point.

**Why it matters.** People who cannot attempt speech at all, and anyone weighing how
private thought stays near a speech implant.

**Status.** Open as of 2026-12-17. Searched: "inner speech decoding motor cortex Cell
2025 word error rate 125,000-word vocabulary"; "speech neuroprosthesis words per minute
record 2026 brain-computer interface conversational rate word error rate". Nearest
result: 26% to 54% in real time [1].

**Sources.**
1. Kunz and others. Inner speech in motor cortex and implications for speech neuroprostheses. Cell, 2025; summary by the US National Institute of Neurological Disorders and Stroke. https://www.ninds.nih.gov/news-events/news/press-releases/decoding-inner-speech-brain-signals (seen: search)
2. Card, Wairagkar, Iacobacci and others. An accurate and rapidly calibrating speech neuroprosthesis. New England Journal of Medicine, 2024. https://pubmed.ncbi.nlm.nih.gov/39141853/ (seen: search)
3. Zhang, He, Fan and others. A cross-species neural foundation model for end-to-end speech decoding (first version titled: Decoding inner speech with an end-to-end brain-to-text neural interface). ICLR 2026. arXiv:2511.21740 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "inner speech imagined speech real-time decoding word error rate 125,000-word vocabulary intracortical 2026": nothing newer found. Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "LibriBrain 2025 PNPL phoneme classification holdout leaderboard EvalAI still open best F1-macro Standard track": a newer result was reported and the entry was updated (Reported: the organisers published a retrospective of the same competition, "Benchmarking Non-Invasive Speech BCIs: Lessons Learned from the 2025 PNPL Competition" (Elvers and others, PMLR volume 276, 2026), which the entry does not cite and which is the organisers' own account of the final Standard-track results. Its figures were not read (no permitted route to that host), and the EvalAI server's state is still unconfirmed; the 65.8% phoneme score is reported as the MEGConformer authors' own claim of winning the Standard track). Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "prosthetic visual acuity without zoom letter chart subretinal implant OR optogenetic therapy OR cortical implant logMAR 2026": nothing newer found. Sources: the referee opened and confirmed 0 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## MIND-07 · A learned memory read from a preserved brain's structure

`kind: exists` `reach: lab` `checker: O` `cost: one lab plus an electron microscopy facility, years`

**Question.** Has anyone read out a learned memory from the static structure of a
preserved brain, naming, for animals whose training was assigned at random and hidden
from the decoder, what each animal had learned, using only anatomical data collected
after death?

**Counts as an answer.** Yes: a peer-reviewed study in which a decoder, blind to
training and given only structure imaged after death (cells, synapses and their
connections, as in an electron-microscopy wiring diagram), names what each trained
animal learned, among at least two alternative contents registered in advance, and a
one-sided binomial test of its correct calls against guessing gives p below 0.05.
Labels switched on by neural activity during life do not count as structure. No:
cannot be shown. Partial: the same blind decoding from structure imaged in the living
animal, or a blind decoder that only separates trained from untrained animals.

**Checker.** A third party holds the training key until the decoder's answers are
filed; anyone can then compare the filed answers with the key and redo the binomial
test. Journal peer review checks that only structure imaged after death was used. The
committee of the Memory Decoding Challenge awards its prize separately, by its own
judgement [1].

**Known.** A prize of 100,000 dollars awaits the first group to decode a non-trivial
memory from a static map of synaptic connectivity; the organisers' examples are a
bird's song read from its preserved brain and a rat's route read from its
hippocampus [1][2]. No winner was found. The community gives interim awards of 25,000
dollars to papers judged to be on the path [1].

**Posed by.** The Aspirational Neuroscience community, as its Memory Decoding
Challenge [1][2]. Sharpened here: random assignment, a blind decoder, alternatives
registered in advance, the binomial criterion and the rule on activity-driven labels.
The committee's judgement of what is non-trivial is left out of the test.

**Why it matters.** It tests the claim that long-term memory is stored in synaptic
structure, the premise of connectomics and of brain preservation.

**Status.** Open as of 2026-12-17. Searched: "Aspirational Neuroscience Prize decode
memory from connectome criteria $100,000"; "Memory Decoding Challenge Aspirational
Neuroscience official rules non-trivial memory static connectome prize unclaimed
2026". Nearest result: the 2025 interim awards; no claim of the main prize [1].

**Sources.**
1. The Memory Decoding Challenge: Annual Awards 2025. Preserving Hope newsletter, 2025. https://preservinghope.substack.com/p/the-memory-decoding-challenge-annual (seen: search)
2. Can neuroscientists decode memories solely from a map of synaptic connections? The Transmitter. https://www.thetransmitter.org/brain-inspired/can-neuroscientists-decode-memories-solely-from-a-map-of-synaptic-connections/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "Memory Decoding Challenge Aspirational Neuroscience prize awarded decode learned memory from connectome electron microscopy blind": nothing newer found. Sources: the referee opened and confirmed 0 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Findings of the Third BabyLM Challenge 2025 strict-small best BLiMP score": a newer result was reported and the entry was updated (Reported: the ACL Anthology lists a 2026 edition, "Proceedings of the Second BabyLM Workshop" (2026.babylm-main) and a babylm-2026 event, so the 2025 rules and evaluation pipeline the entry pins may have been superseded and later Strict-Small scores may be published there; the contents were not read. The top 2025 Strict-Small BLiMP score is still not found, the summaries repeating only that Strict-Small submissions beat the baselines). Sources: the referee opened and confirmed 5 of 6. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## MIND-10 · Brain responses to unfamiliar films predicted as well as familiar

`kind: predict` `reach: compute` `checker: S` `cost: GPU-days to train, one upload to score`

**Question.** Can an encoding model predict the withheld functional MRI responses of
the four Algonauts 2025 participants to the six out-of-distribution films with a mean
Pearson correlation of at least 0.3225 across 1,000 brain parcels, the highest score
that the challenge's top two teams report for the in-distribution test (season 7 of
Friends)?

**Counts as an answer.** Yes: a submission to the organisers' post-challenge Codabench
leaderboard for the out-of-distribution films scores 0.3225 or more, the correlation
averaged over parcels, then films, then participants, as the challenge defines it, by
a model trained with no brain responses to those films. No: the organisers, who hold
the responses, publish a noise ceiling for these films and participants that is below
0.3225 when averaged the same way. Partial: a score on that leaderboard above 0.2146,
the challenge winner's, and above every score listed there before it.

**Checker.** The organisers' Codabench server holds the withheld responses and scores
uploaded predictions automatically; the post-challenge phase is described as
indefinite [1]. One upload to score; training costs GPU-days.

**Known.** The winner, first of 263 teams, scored 0.2146 on the out-of-distribution
films and 0.3195 in distribution; on two other films that each participant saw twice,
it estimated that it captured 54% of the explainable variance [2]. The runner-up
scored 0.2096, then 0.2125 after the deadline, and 0.3225 in distribution after the
deadline; the official baseline scored 0.0895 out of distribution and 0.2033 in
distribution [3].

**Posed by.** The Algonauts 2025 organisers, who made out-of-distribution films the
deciding test [1]. Sharpened here: the bar, set at the best in-distribution score, so
that a yes means the generalisation gap is closed.

**Why it matters.** A model that predicts brain responses to any film could stand in
for scanner time when experiments are planned.

**Status.** Open as of 2026-12-17. Searched: "Algonauts 2025 challenge results winner
out-of-distribution score Pearson". Read: "noise ceiling" searched in the text of [2].
Nearest result: 0.2146 [2].

**Sources.**
1. Gifford, Bersch, St-Laurent and others. The Algonauts Project 2025 Challenge: How the Human Brain Makes Sense of Multimodal Movies. Preprint, 2025. arXiv:2501.00504 (seen: page)
2. d'Ascoli, Rapin, Benchetrit and others. TRIBE: TRImodal Brain Encoder for whole-brain fMRI response prediction. Preprint, 2025. arXiv:2507.22229 (seen: page)
3. Schad, Dixit, Keck and others. VIBE: Video-Input Brain Encoder for fMRI Response Modeling. Preprint, 2025. arXiv:2507.17958 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Algonauts 2025 post-challenge Codabench leaderboard out-of-distribution score above 0.2146": nothing newer found. Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## MIND-11 · Consciousness theories: outcomes of the INTREPID preregistered tests

`kind: census` `reach: campaign` `checker: O` `cost: several labs, years; reading a result, hours`

**Question.** For each of the six prediction grids printed in Tables 2 to 5 of the
INTREPID adversarial collaboration's review (arXiv:2509.00555, version 3), which test
integrated information theory against two predictive-processing theories of
consciousness, which theories ticked in advance the outcome that the preregistered
experiments then measured?

**Counts as an answer.** The full list: for each of the six grids, the one of its
three outcome columns that the published reports assign under the preregistered
analysis (osf.io/4rn85), and the theories whose ticks include that column. A grid is
settled only when both of the two laboratories that run its experiment have published
and assign the same column. A list in which no theory matches anywhere is an answer.
Partial: each grid settled this way. A grid reported by one laboratory only, a
conference poster, or a reinterpretation by a theory's proponents after the data are
in, settles nothing.

**Checker.** Any reader compares the published results with the review's tables and
the preregistration, which fix the predictions before the data [1]. Hours per
experiment. The funder requires every experiment to be run by two independent
laboratories [1]. Repeating one needs optogenetics in trained rodents, or patients
with a blind region in the visual field, and is costly.

**Known.** The consortium tests integrated information theory against
neurorepresentationalism and active inference [1]. Tables 2 to 5 give five contrasts
in six grids (the blindspot contrast has two, for distance and for sensitivity); in
each, every theory ticked one or more of three outcomes, with a confidence level [1].
In the first, neurons of left visual cortex that are inactive or minimally active are
optogenetically inactivated in rodents judging left from right; integrated information
theory alone predicts a bias [1]. The review reports no outcomes [1]. An earlier
collaboration on two other theories found key predictions of both contradicted [2].

**Posed by.** The INTREPID Consortium and its theory leads [1]. Sharpened here: the
census form, one item per printed grid, and the rule that two laboratories must
agree.

**Why it matters.** Theories of consciousness shape how unresponsive patients and
animals are assessed; failed predictions prune them.

**Status.** Open as of 2026-12-17. Searched: "adversarial collaboration consciousness
2026 results preregistered INTREPID integrated information theory predictive
processing mice OR higher-order OR recurrent processing published"; "Cogitate
consortium experiment 2 video game task results preregistered GNWT IIT preprint".
Nearest result: a review of the project's design, without outcomes [1].

**Sources.**
1. Corcoran, Haun, Dorman, Tononi, Friston, Pennartz, INTREPID Consortium. Integrated information and predictive processing theories of consciousness: An adversarial collaborative review. In press at Neuroscience & Biobehavioral Reviews, doi:10.1016/j.neubiorev.2026.106742; arXiv:2509.00555 (seen: page)
2. Cogitate Consortium. Adversarial testing of global neuronal workspace and integrated information theories of consciousness. Nature 642, 133-142, 2025. https://pubmed.ncbi.nlm.nih.gov/40307561/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "INTREPID consortium results optogenetic inactivation inactive neurons visual cortex integrated information theory preregistered 2026": nothing newer found. Sources: the referee opened and confirmed 1 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## MIND-12 · Toddlers' anticipation of an agent's false belief, many labs

`kind: effect` `reach: campaign` `checker: O` `cost: dozens of infant labs, two to three years`

**Question.** Do toddlers aged 18 to 27 months, in a change-of-location false-belief
task, look first, before the agent acts, to the place where the agent falsely believes
the object to be more often than chance (50%), in a registered multi-laboratory
eye-tracking study that analyses at least 521 toddlers, as many as ManyBabies 2?

**Counts as an answer.** Yes: a registered report of such a study in which first looks
in the last familiarisation trial are above chance (95% interval above 50%) and, on
the first false-belief test trial, the 95% interval of the rate of first looks to the
belief-congruent place lies above 50%. No: the same, familiarisation above chance, but
that interval lies wholly below 50%, or includes 50% with a Bayes factor below 1/3 for
a rate above chance (the ManyBabies 2 threshold). Partial: either outcome from a
registered study with fewer toddlers or one laboratory, or from a registered
multi-laboratory study of adults.

**Checker.** Journal review of a registered report, with the analysis script and gaze
data public so that any reader reruns the analysis in hours. Collecting the data again
needs many infant laboratories.

**Known.** A two-laboratory replication of an influential 2007 false-belief study
failed [1][3]. ManyBabies 2 then tested the simpler contrast of knowledge against
ignorance. Adults (n = 703) told the two apart. Toddlers (n = 521) anticipated the
agent's goal in familiarisation (60% first looks to the target in the last trial) but
did not tell the conditions apart as predicted: 127 of 224 first looks went to the
target in the knowledge condition and 147 of 214 in the ignorance condition. The
authors took a Bayes factor below 1/3 as substantial evidence for the simpler
model [1].

**Posed by.** The ManyBabies 2 consortium, whose report lists among its later
questions whether toddlers and adults ascribe beliefs when they anticipate actions,
and says work with children should first sort out the unexpected toddler result [1].
Sharpened here: the first-look measure, the sample size and the decision rule.

**Why it matters.** Whether children track beliefs before they can say so decides
between rival accounts of how theory of mind develops.

**Status.** Open as of 2026-12-17. Searched: "ManyBabies 2 theory of mind anticipatory
looking false belief results published"; "Schuwerk ManyBabies2 Action anticipation
based on an agent's epistemic state in toddlers and adults false belief follow-up".
Read: the manuscript source in [1]. Nearest result: the knowledge-versus-ignorance
study [1]; no multi-laboratory false-belief result was found.

**Sources.**
1. Schuwerk, Kampis and others (ManyBabies 2). Action anticipation based on an agent's epistemic state in toddlers and adults. Registered report, Child Development; manuscript source in the consortium's analysis repository. https://github.com/manybabies/mb2-analysis/blob/master/paper/mb2-paper.Rmd (seen: page)
2. The same report, repository record deposited 2026. https://eprints.lancs.ac.uk/id/eprint/235468 (seen: search)
3. A two-lab direct replication attempt of Southgate, Senju and Csibra (2007). Publication record, Central European University. https://research.ceu.edu/en/publications/a-two-lab-direct-replication-attempt-of-southgate-senju-and-csibr/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "ManyBabies 2 false belief anticipatory looking toddlers multi-lab registered report results": nothing newer found. Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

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

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "model-vs-human benchmark error consistency above 0.38 human-level 0.43 image classifier 2026": a newer result was reported and the entry was updated (A 2026 paper the entry does not cite, "Not Too Generative, Not Too Discriminative: The Human Alignment Sweet Spot" (arXiv:2605.23819v1, 22 May 2026), which I downloaded and read, evaluates the same 17-dataset model-vs-human suite and prints the human inter-rater ceiling as kappa = 0.39 attributed to Geirhos and others 2021, against the 0.43 bar the entry takes from Table 1 of its source [2]; its hybrid models stay below Imagen and Stable Diffusion, so no new record. The 2020 error-consistency paper is reported to give 0.32 plus or minus 0.04 between humans, so the bar itself needs pinning to one computation). Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases; the entry was updated after the search audit, and a third reader then agreed on 5 of 5.
