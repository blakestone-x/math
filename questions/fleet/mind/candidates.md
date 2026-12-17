# Brains, minds and behaviour: candidate questions (round one)

## MIND-01 · Worm: responses to stimulating an unseen neuron, from the wiring

`kind: predict` `reach: compute` `checker: P` `cost: hours on one workstation`

**Question.** In the 2023 signal propagation atlas of the worm C. elegans (calcium
responses of 23,427 neuron pairs to optogenetic stimulation of single neurons), can a
model given the anatomical wiring diagram, and trained only on recordings in which a
given neuron was never stimulated, predict the responses to stimulating that neuron at
92% of the across-trial reproducibility ceiling?

**Counts as an answer.** Yes: with each stimulated neuron held out in turn (every
recording in which it was stimulated removed from training), the predicted responses of
all recorded neurons to its stimulation reach, averaged over held-out neurons, at least
92% of the across-trial reproducibility ceiling, scored as in [2], with code and
predictions public. No: cannot be shown by a finite search; the question stays open
until a yes. Partial: under this split, a score above that of the same model given a
shuffled wiring diagram of equal sparsity.

**Checker.** Anyone reruns the released code on the atlas's machine-readable data
(osf.io/e2syt) [1] with the leave-one-stimulated-neuron-out split, and recomputes the
score and the ceiling from repeated trials. Hours on one workstation; a second group
should confirm that the split was honoured.

**Known.** The atlas covers 23,427 pairs recorded in 113 animals. Responses derived
from anatomy with a biophysical model agreed poorly with the measured ones (R² below 0
over all pairs) [1]. A linear dynamical model with weights allowed only where the
wiring diagram has synapses, fitted to the perturbation recordings, reached 92% of the
reproducibility ceiling on held-out animals; models with a shuffled wiring diagram did
much worse, and extra connections did not help [2].

**Posed by.** Randi and co-authors asked whether connectomics predicts function and
found that anatomy alone did not [1]. Sharpened here: the leave-one-stimulated-neuron-out
split, the 92% bar taken from [2] and the shuffle control.

**Why it matters.** It measures how much function a wiring diagram carries for cells
never probed, the bet behind the fly, zebrafish and mouse connectome projects.

**Status.** Open as of 2026-12-17. Searched: "C. elegans signal propagation atlas
predict from connectome held-out neuron pairs model 2025"; "connectome-constrained
model C. elegans predicts held-out optogenetic perturbation responses Creamer Leifer
Pillow". Nearest result: 92% of the ceiling on held-out animals [2]; no test on neurons
never stimulated in training was found.

**Sources.**
1. Randi, Sharma, Dvali, Leifer. Neural signal propagation atlas of Caenorhabditis elegans. Nature, 2023. arXiv:2208.04790 (seen: page)
2. Creamer, Leifer, Pillow. Bridging the gap between the connectome and whole-brain activity in C. elegans. bioRxiv preprint, 2024. https://www.biorxiv.org/content/10.1101/2024.09.22.614271.full.pdf (seen: search)

## MIND-02 · Zebrafish: does the wiring diagram lower whole-brain forecast error

`kind: predict` `reach: campaign` `checker: P` `cost: GPU-days, once the wiring diagram is public`

**Question.** Once the synaptic wiring diagram of the larval zebrafish recorded for the
ZAPBench benchmark is public, does a forecasting model that takes it as input reach a
lower grand-average mean absolute error on the benchmark's test split (4 steps of
context, 1 to 32 steps ahead, 71,721 neurons) than the same model given a shuffled
diagram?

**Counts as an answer.** Yes: with public code and three seeds, as the benchmark runs
its baselines, the model's grand-average test error with the true diagram is below its
error with a shuffled diagram that keeps each neuron's number of connections, with 95%
confidence intervals that do not overlap, and below the lowest error published for a
model that does not use the diagram. No: cannot be shown by a finite search. Partial:
true beats shuffled, but a model without the diagram is still ahead.

**Checker.** The benchmark's public data and scoring code
(github.com/google-research/zapbench) recompute the mean absolute error on the fixed
test split [1]; anyone reruns the released model with the true and the shuffled
diagram. GPU-hours to GPU-days.

**Known.** ZAPBench holds the activity of 71,721 neurons over 7,879 time steps in one
fish and scores forecasts by mean absolute error [1]. Its first models mostly beat
naive baselines, with a video model best at short context, and the authors found
cross-neuron information underused [1]. An automated search later produced a
time-series model that beat all of those except at one step ahead [2]. The wiring
diagram of the same animal is under reconstruction and was not yet released [1][2].

**Posed by.** The benchmark's authors, who write that the connectome "will also enable
the use of additional model classes" [1]; the follow-up calls it "a unique
opportunity" [2]. Sharpened here: the shuffle control, the three-seed interval and the
comparison with the best diagram-free model.

**Why it matters.** It is the first chance to test, in a whole vertebrate brain,
whether knowing every connection helps predict activity.

**Status.** Open as of 2026-12-17. Searched: "ZAPBench zebrafish activity prediction
benchmark connectome results 2026"; text search for "connectome" in [1] and [2].
Nearest result: forecasting without the diagram [2]; no release of the diagram was
found.

**Sources.**
1. Lueckmann, Immer, Chen and others. ZAPBench: a benchmark for whole-brain activity prediction in zebrafish. ICLR 2025. arXiv:2503.02618 (seen: page)
2. Aygün, Belyaeva, Comanici and others. An AI system to help scientists write expert-level empirical software. Preprint, 2025. arXiv:2509.06503 (seen: page)

## MIND-03 · Brain-to-text at the speed and accuracy of conversation

`kind: exists` `reach: lab` `checker: O` `cost: one implanted participant, months of sessions`

**Question.** Has any person who cannot speak intelligibly communicated in real time
through an implanted brain-computer interface at 160 or more words per minute with a
word error rate of at most 2.5%, on sentences absent from the decoder's training data
and with a vocabulary of at least 125,000 words?

**Counts as an answer.** Yes: a peer-reviewed report in which one participant meets all
four conditions together in a pre-specified evaluation block, with the text produced
during the session. No: cannot be shown; the question stays open until a yes. Partial:
a real-time result on a 125,000-word vocabulary that is either faster than 32 words per
minute at 2.5% error or less, or faster than 62 words per minute at less than 23.8%
error.

**Checker.** Journal peer review of the clinical-study report, then recomputation by
any reader from the released prompts, decoded text and timestamps: word error rate by
edit distance, speed as words over elapsed time. Repeating the experiment needs another
implanted participant.

**Known.** Attempted speech was decoded at 62 words per minute with 23.8% word error on
a 125,000-word vocabulary in 2023; natural conversation runs near 160 words per
minute [1]. In 2024 one participant sustained 97.5% accuracy in self-paced
conversation, at about 32 words per minute, over 8.4 months [2]. Offline, on the public
Brain-to-Text '24 benchmark, the best entry reached 5.8% word error against a 9.7%
baseline [3].

**Posed by.** The 2023 report took natural conversation as its yardstick [1]. Sharpened
here: the speed of conversation joined to the accuracy already reached at low speed,
plus the vocabulary and unseen-sentence conditions.

**Why it matters.** People who have lost speech to paralysis or motor neurone disease,
and trial teams deciding what an implant must deliver.

**Status.** Open as of 2026-12-17. Searched: "speech neuroprosthesis words per minute
record 2026 brain-computer interface conversational rate word error rate";
"Brain-to-Text '25 Kaggle competition final results winning word error rate". Nearest
result: 62 words per minute at 23.8% error [1], and 97.5% accuracy at about 32 words
per minute [2].

**Sources.**
1. Willett, Kunz, Fan and others. A high-performance speech neuroprosthesis. Nature, 2023. https://pmc.ncbi.nlm.nih.gov/articles/10468393 (seen: search)
2. Card, Wairagkar, Iacobacci and others. An accurate and rapidly calibrating speech neuroprosthesis. New England Journal of Medicine, 2024. https://pubmed.ncbi.nlm.nih.gov/39141853/ (seen: search)
3. Willett and others. Brain-to-Text Benchmark '24: lessons learned. Preprint, 2024. arXiv:2412.17227 (seen: page)

## MIND-04 · Lowest word error rate for inner speech decoded in real time

`kind: record` `reach: lab` `checker: O` `cost: one implanted participant, months of sessions`

**Question.** What is the lowest word error rate at which sentences that a person only
imagines saying, without attempting to move the vocal tract, are decoded in real time
from implanted electrodes with a vocabulary of at least 125,000 words?

**Counts as an answer.** The end of this record is 2.5%, the error rate already
sustained for attempted speech [2]. Partial: any peer-reviewed result below 26% in
which the participant was instructed to use inner speech only, the vocabulary held at
least 125,000 words, the test sentences were absent from training, and the text
appeared during the session. Offline re-analysis of stored recordings does not count.
No partial credit for smaller vocabularies.

**Checker.** Peer review of the clinical-study report; any reader recomputes word error
rate from the released prompts and decoded text. Whether speech was only imagined rests
on the instructions and on the report's own checks for attempted movement. Repeating it
needs another implanted participant.

**Known.** In four participants with electrode arrays in motor cortex, imagined
sentences were decoded in real time with word error rates of 14% to 33% on a 50-word
vocabulary and 26% to 54% on a 125,000-word vocabulary (2025) [1]. For attempted
speech, one participant sustained 97.5% accuracy over 8.4 months [2]. A later preprint
decodes the same inner-speech recordings offline with an end-to-end decoder [3].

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
3. Zhang, He, Fan and others. Decoding inner speech with an end-to-end brain-to-text neural interface. Preprint, 2025. arXiv:2511.21740 (seen: page)

## MIND-05 · Phonemes from brain magnetic fields on the LibriBrain holdout

`kind: record` `reach: compute` `checker: P` `cost: GPU-hours to train, one upload to score`

**Question.** What is the highest F1-macro score for 39-class phoneme classification on
the competition holdout split of LibriBrain, a public set of over 50 hours of
magnetoencephalography from one person listening to audiobooks, for a model trained on
LibriBrain data only (the Standard track of the 2025 PNPL competition)?

**Counts as an answer.** The end of this record is an F1-macro of 100%; it is not
expected. Partial: any Standard-track score above 65.83% on the competition holdout,
returned by the organisers' scoring server for predictions on the holdout items as
released. No partial credit for scores on the public validation or test splits, or for
models trained on other brain recordings.

**Checker.** Predictions for the holdout are written to a TSV file with the
competition's Python library and uploaded to its EvalAI server, which holds the labels
and returns F1-macro [1]. If that server is closed, only the organisers can score a
file.

**Known.** The organisers' reference model scored 60.39% and a majority-class guess
0.47% [1]. The best Standard-track score on the holdout in the 2025 competition was
65.83%, by a Conformer model [2]. For comparison, implanted arrays support word error
rates under 5% for attempted speech, while several non-invasive brain-to-text systems
report word error rates approaching 100% [1].

**Posed by.** The organisers of the 2025 PNPL competition at NeurIPS [1]. Sharpened
here: one track, the holdout split and the score to beat.

**Why it matters.** A speech prosthesis without surgery would reach far more people;
phoneme decoding from outside the skull is its first rung.

**Status.** Open as of 2026-12-17. Searched: "LibriBrain PNPL competition 2025 results
phoneme classification winner F1 MEG"; text search for "holdout" in [1] and [2].
Nearest result: 65.83% [2].

**Sources.**
1. Landau, Özdogan, Elvers and others. The 2025 PNPL Competition: Speech Detection and Phoneme Classification in the LibriBrain Dataset. Preprint, 2025. arXiv:2506.10165 (seen: page)
2. de Zuazo, Saratxaga, Navas. MEGConformer: Conformer-Based MEG Decoder for Robust Speech and Phoneme Classification. Preprint, 2025. arXiv:2512.01443 (seen: page)

## MIND-06 · Sharpest restored vision without electronic zoom

`kind: record` `reach: campaign` `checker: O` `cost: a clinical trial, years`

**Question.** What is the sharpest letter acuity, measured on a standard chart with no
electronic magnification, that an implant or a gene therapy has given a person through
a part of the visual field that was blind before treatment?

**Counts as an answer.** The end of this record is 20/80 (logMAR 0.6), the acuity
projected for photovoltaic pixels 20 micrometres wide [2]. Partial: a peer-reviewed
human result sharper than 20/420, the sampling limit of the 100-micrometre implant,
with zoom switched off and the acuity attributable to the treated region. Acuity
reached with electronic zoom, or through untreated peripheral retina, does not count.

**Checker.** An examiner in a registered clinical trial tests acuity on a standard
letter chart with the device's zoom disabled, as the pivotal trial tested with and
without its glasses [1]. Reading the trial report takes hours; repeating the
measurement takes a trial.

**Known.** A wireless subretinal implant with 100-micrometre pixels gave 26 of 32
participants with geographic atrophy a gain of at least 0.2 logMAR at 12 months when
used with its glasses [1]. Its pixel pitch limits acuity to about 20/420; a
feasibility trial measured 20/438 to 20/550 [4], and with zoom some participants
reached about 20/42 [3]. Pixels of 20 micrometres would correspond to about 20/80 [2];
in rats, 22-micrometre pixels raised grating acuity close to the animals' natural
limit [5].

**Posed by.** The implant's developers, who project 20/80 for 20-micrometre pixels [2].
Sharpened here: the no-zoom rule, attribution to the treated region and the two
reference acuities.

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
4. Report of prosthetic acuity with the 100-micrometre implant in a feasibility trial; PubMed Central record. https://pmc.ncbi.nlm.nih.gov/articles/PMC11042236 (seen: search)
5. Bhuckory and others. Enhancing prosthetic vision by upgrade of a subretinal photovoltaic implant in situ. Nature Communications, 2025. https://strathprints.strath.ac.uk/92530/1/Bhuckory-etal-NatComm-2025-Enhancing-prosthetic-vision-by-upgrade-of-a-subretinal-photovoltaic-implant-in-situ.pdf (seen: search)

## MIND-07 · A learned memory read from a preserved brain's structure

`kind: exists` `reach: lab` `checker: O` `cost: one lab plus an electron microscopy facility, years`

**Question.** Has anyone read out a learned memory from the static structure of a
preserved brain, naming, for animals whose training was assigned at random and hidden
from the decoder, what each animal had learned, using only anatomical data collected
after death?

**Counts as an answer.** Yes: a peer-reviewed study in which a decoder, blind to
training and given only post-mortem structural data such as an electron-microscopy
wiring diagram, identifies each animal's learned content among at least two
pre-registered alternatives, in enough animals to exclude chance at the conventional
95% level, and the Memory Decoding Challenge committee accepts the memory as
non-trivial. No: cannot be shown; open until a yes. Partial: the same blind decoding
from structure imaged in the living animal, or a decoder that only separates trained
from untrained animals.

**Checker.** The committee of the Aspirational Neuroscience Memory Decoding Challenge
judges whether the memory is non-trivial [1]. The blind protocol is checked by a third
party who holds the training key until the decoder's answers are filed.

**Known.** A prize of 100,000 dollars awaits the first group to decode a non-trivial
memory from a static map of synaptic connectivity; the organisers' examples are a
bird's song read from its preserved brain and a rat's route read from its
hippocampus [1][2]. No winner was found. The community gives interim awards of 25,000
dollars to papers judged to be on the path [1].

**Posed by.** The Aspirational Neuroscience community, as its Memory Decoding
Challenge [1][2]. Sharpened here: random assignment, a blind decoder, pre-registered
alternatives and the chance criterion.

**Why it matters.** It tests the claim that long-term memory is stored in synaptic
structure, the premise of connectomics and of brain preservation.

**Status.** Open as of 2026-12-17. Searched: "Aspirational Neuroscience Prize decode
memory from connectome criteria $100,000"; "Memory Decoding Challenge Aspirational
Neuroscience official rules non-trivial memory static connectome prize unclaimed
2026". Nearest result: the 2025 interim awards; no claim of the main prize [1].

**Sources.**
1. The Memory Decoding Challenge: Annual Awards 2025. Preserving Hope newsletter, 2025. https://preservinghope.substack.com/p/the-memory-decoding-challenge-annual (seen: search)
2. Can neuroscientists decode memories solely from a map of synaptic connections? The Transmitter. https://www.thetransmitter.org/brain-inspired/can-neuroscientists-decode-memories-solely-from-a-map-of-synaptic-connections/ (seen: search)

## MIND-08 · Two-way exchange with an animal in its own signals

`kind: exists` `reach: campaign` `checker: O` `cost: a field or aviary programme, years`

**Question.** Is there a non-human species with which a machine has held a two-way
exchange in the species' own signals, such that the animals communicate independently
with it without recognising that they are communicating with humans, the standard set
for the grand prize of the Coller Dolittle Challenge?

**Counts as an answer.** Yes: the challenge's scientific panel awards the grand prize;
or, if no award has been decided, a peer-reviewed playback study in which animals'
replies to the machine, in exchanges where the machine answers at least one reply from
the animal, cannot be told from their replies to live members of their species by a
pre-registered test, the machine's signals being non-invasive and drawn from the
species' normal repertoire. No: cannot be shown. Partial: an annual prize, or a
measurable response specific to the content of synthesised signals without such an
exchange.

**Checker.** The Coller Dolittle scientific panel, hosted at Tel Aviv University,
judges entries each year [1]. The playback route is checked by re-running the
pre-registered statistical test on the released recordings.

**Known.** The challenge offers a grand prize of 10 million dollars as an investment
or 500,000 dollars in cash, to be awarded when the animal communicates independently
without recognising that it is communicating with humans [1]. Annual prizes of 100,000
dollars went to work on dolphin communication in 2025 [2] and on meaning in zebra
finch calls in 2026 [3].

**Posed by.** The Jeremy Coller Foundation and Tel Aviv University [1]. Sharpened
here: a playback test that stands in while detailed grand-prize criteria are
unpublished, and the definition of partial progress.

**Why it matters.** Conservation practice and animal-welfare law would both change if
another species' signals could be used in exchange.

**Status.** Open as of 2026-12-17. Searched: "Coller Dolittle Challenge grand prize
criteria two-way interspecies communication rules"; "Coller Dolittle Challenge grand
prize without recognizing communicating with humans criteria animal communicates
independently". Nearest result: the 2026 annual prize for zebra finch call
meaning [3]; no grand prize was found awarded.

**Sources.**
1. Jeremy Coller Foundation. $10 million prize for Interspecies Two-Way Communication using generative AI models announced. Press release. https://jeremycollerfoundation.org/press-releases/10-million-prize-for-interspecies-two-way-communication-using-generative-ai-models-announced/ (seen: search)
2. Jeremy Coller Foundation. Researchers Awarded $100,000 for Identifying First Evidence of Possible Language-like Communication in Dolphins. Press release. https://jeremycollerfoundation.org/press-releases/researchers-awarded-100000-for-identifying-first-evidence-of-possible-language-like-communication-in-dolphins/ (seen: search)
3. Tel Aviv University. Do Zebra Finches Understand Meaning? Prize-Winning Research Suggests They Do. News article, 2026. https://english.tau.ac.il/news/2026-coller-dolittle-prize-winner (seen: search)

## MIND-09 · Human-level grammar judgments from ten million words

`kind: exists` `reach: compute` `checker: P` `cost: GPU-hours to train, minutes to score`

**Question.** Is there a language model, trained from scratch on at most 10 million
words of text with at most 100 million words of total exposure (the Strict-Small rules
of the 2025 BabyLM Challenge), that scores at least 88.6% on the BLiMP benchmark of
grammatical minimal pairs, the rate at which individual people agree with its labels?

**Counts as an answer.** Yes: released weights, training corpus and code; the BabyLM
evaluation pipeline returns a BLiMP average of 88.6% or more; and the corpus, together
with the training data of any model used to build it, stays within the 10-million-word
limit. No: cannot be shown by a finite search. Partial: a score under these rules above
71.7%, the higher of the organisers' two Strict-Small baselines as listed in [3].

**Checker.** The public BabyLM evaluation pipeline scores BLiMP as the share of minimal
pairs in which the model gives the grammatical sentence the higher probability. Anyone
can rerun it on released weights in minutes and audit the corpus word count.

**Known.** Individual people agree with BLiMP's labels 88.6% of the time [1]. In 2024,
when repeated passes over the data were not capped, the best 10-million-word system
scored 81.2% and the best 100-million-word system 86.1%, 2.5 points short of the human
score [2]. The 2025 edition capped total exposure; a participant paper lists the
organisers' two Strict-Small baselines at 70.4% and 71.7% [3], and the findings paper
says submissions beat the baselines [4].

**Posed by.** The BabyLM organisers, who ask how language is learned from under 100
million words and plot the human score as the line to reach [2]. Sharpened here: the
2025 exposure cap, the 88.6% bar and the corpus audit.

**Why it matters.** Linguists arguing over what must be innate, and engineers who want
models that learn from little data.

**Status.** Open as of 2026-12-17. Searched: "BabyLM 2025 challenge findings results
strict-small BLiMP best score"; "Findings of the Third BabyLM Challenge arXiv 2025
strict-small results human-like". Nearest result: 81.2% without an exposure cap [2];
the top 2025 Strict-Small score was not found in these searches.

**Sources.**
1. Warstadt, Parrish, Liu and others. BLiMP: The Benchmark of Linguistic Minimal Pairs for English. Preprint, 2019. arXiv:1912.00582 (seen: page)
2. Hu, Mueller, Ross and others. Findings of the Second BabyLM Challenge: Sample-Efficient Pretraining on Developmentally Plausible Corpora. Preprint, 2024. arXiv:2412.05149 (seen: page)
3. Edman, Fraser. Mask and You Shall Receive: Optimizing Masked Language Modeling For Pretraining BabyLMs. Preprint, 2025. arXiv:2510.20475 (seen: page)
4. Charpentier and others. Findings of the Third BabyLM Challenge: Accelerating Language Modeling Research with Cognitively Plausible Data. Proceedings of the First BabyLM Workshop, 2025. https://aclanthology.org/2025.babylm-main.28 (seen: search)

## MIND-10 · Brain responses to unfamiliar films predicted as well as familiar

`kind: predict` `reach: compute` `checker: P` `cost: GPU-days to train, one upload to score`

**Question.** Can an encoding model predict the withheld functional MRI responses of
the four Algonauts 2025 participants to the six out-of-distribution films with a mean
Pearson correlation of at least 0.3225 across 1,000 brain parcels, the best score
reported for the in-distribution test (season 7 of Friends)?

**Counts as an answer.** Yes: a submission to the post-challenge Codabench leaderboard
for the out-of-distribution films scores 0.3225 or more, with the correlation averaged
over parcels, then films, then participants, as the challenge defines it, and the model
was trained without any brain responses to those films. No: a published noise-ceiling
estimate for these films and participants that lies below 0.3225 and is not disputed
in print. Partial: any leaderboard score above 0.2146.

**Checker.** The organisers' Codabench server holds the withheld responses and scores
uploaded predictions automatically; the post-challenge phase is described as
indefinite [1]. One upload to score; training costs GPU-days.

**Known.** The 2025 challenge drew more than 260 teams. The winner scored 0.2146 on
the out-of-distribution films and 0.3195 in distribution, and estimated that it
captured 54% of the explainable variance [2]. The runner-up scored 0.2096, then 0.2125
after the deadline, and 0.3225 in distribution; the official baseline scored 0.0895
out of distribution and 0.2033 in distribution [3].

**Posed by.** The Algonauts 2025 organisers, who made out-of-distribution films the
deciding test [1]. Sharpened here: the bar, set at the best in-distribution score, so
that a yes means the generalisation gap is closed.

**Why it matters.** A model that predicts brain responses to any film could stand in
for scanner time when experiments are planned.

**Status.** Open as of 2026-12-17. Searched: "Algonauts 2025 challenge results winner
out-of-distribution score Pearson"; text search for "noise ceiling" in [2]. Nearest
result: 0.2146 [2].

**Sources.**
1. Gifford, Bersch, St-Laurent and others. The Algonauts Project 2025 Challenge: How the Human Brain Makes Sense of Multimodal Movies. Preprint, 2025. arXiv:2501.00504 (seen: page)
2. d'Ascoli, Rapin, Benchetrit and others. TRIBE: TRImodal Brain Encoder for whole-brain fMRI response prediction. Preprint, 2025. arXiv:2507.22229 (seen: page)
3. Schad, Dixit, Keck and others. VIBE: Video-Input Brain Encoder for fMRI Response Modeling. Preprint, 2025. arXiv:2507.17958 (seen: page)

## MIND-11 · Consciousness theories: outcomes of the INTREPID preregistered tests

`kind: census` `reach: campaign` `checker: O` `cost: several labs, years; reading a result, hours`

**Question.** For each experiment that the INTREPID adversarial collaboration
preregistered (osf.io/4rn85) to test integrated information theory against two
predictive-processing theories of consciousness, which theory's ticked prediction of a
positive, negative or null effect of the critical manipulation matches the effect
that was measured?

**Counts as an answer.** The full list: for every experiment and key parameter in the
preregistration, the measured direction of effect under the preregistered analysis,
set beside each theory lead's ticked prediction. Partial: each experiment reported
this way. An item counts only if the analysis follows the preregistration or the
report lists every deviation. Reinterpretation by a theory's proponents after the data
are in does not change an item. Conference posters do not count.

**Checker.** Any reader compares the published results with the preregistration and
the experiment protocols, which fix the predictions before the data [1]. Hours per
experiment. Repeating the experiments needs optogenetics in trained rodents and is
costly.

**Known.** The consortium tests integrated information theory against
neurorepresentationalism and active inference, under three hypotheses: on inactive
neurons, on cortical structure and on active sampling. For each manipulation, each
theory lead ticked a predicted positive, negative or null effect, with a confidence
level [1]. Under the first hypothesis, visual-cortex neurons that are already silent
are optogenetically hyperpolarised in rodents doing a left-right discrimination;
integrated information theory predicts a change in spatial perception [1]. An earlier
collaboration on two other theories found key predictions of both contradicted [2].

**Posed by.** The INTREPID Consortium and its theory leads [1]. Sharpened here: the
census form, one item per preregistered prediction, and the rule on deviations.

**Why it matters.** Theories of consciousness shape how unresponsive patients and
animals are assessed; failed predictions prune them.

**Status.** Open as of 2026-12-17. Searched: "adversarial collaboration consciousness
2026 results preregistered INTREPID integrated information theory predictive
processing mice OR higher-order OR recurrent processing published"; "Cogitate
consortium experiment 2 video game task results preregistered GNWT IIT preprint".
Nearest result: a review of the project's design, without outcomes [1].

**Sources.**
1. Corcoran, Haun, Dorman, Tononi, Friston, Pennartz, INTREPID Consortium. Integrated information and predictive processing theories of consciousness: An adversarial collaborative review. Preprint, 2025. arXiv:2509.00555 (seen: page)
2. Cogitate Consortium. Adversarial testing of global neuronal workspace and integrated information theories of consciousness. Nature 642, 133-142, 2025. https://pubmed.ncbi.nlm.nih.gov/40307561/ (seen: search)

## MIND-12 · Toddlers' anticipation of an agent's false belief, many labs

`kind: value` `reach: campaign` `checker: O` `cost: dozens of infant labs, two to three years`

**Question.** In a preregistered multi-laboratory eye-tracking study with the
ManyBabies 2 stimuli, at what rate do toddlers aged 18 to 27 months first look, before
the agent acts, to the location where the agent falsely believes an object to be, and
does the 95% interval for that rate exclude the chance level of 50%?

**Counts as an answer.** Yes side: a registered report, with at least as many toddlers
as the first ManyBabies 2 study analysed, gives a rate whose 95% interval lies above
50% in false-belief trials. No side: the same design gives an interval that includes
50%, and the preregistered test favours the null. Partial: a preregistered
single-laboratory result with the same stimuli, or a multi-laboratory false-belief
result for adults only.

**Checker.** Journal review of a registered report, with the analysis script and gaze
data public so that any reader reruns the analysis in hours. Collecting the data again
needs many infant laboratories.

**Known.** A 2007 study, widely cited, reported that young children look in
anticipation to where an agent with a false belief will search; a two-laboratory
direct replication concluded
that the procedure does not reliably elicit such looks [2]. ManyBabies 2 then tested
the simpler contrast of knowledge against ignorance in toddlers and adults across many
laboratories, found clear evidence in adults (n = 703), and left true and false
beliefs to future research [1].

**Posed by.** The ManyBabies 2 authors, who wrote that future research can probe
whether their conclusion extends to true and false beliefs [1]. Sharpened here: the
age range, the first-look measure, the sample size and the decision rule.

**Why it matters.** Whether children track beliefs before they can say so decides
between rival accounts of how theory of mind develops.

**Status.** Open as of 2026-12-17. Searched: "ManyBabies 2 theory of mind anticipatory
looking false belief results published"; "Schuwerk ManyBabies2 Action anticipation
based on an agent's epistemic state in toddlers and adults false belief follow-up".
Nearest result: the knowledge-versus-ignorance study [1]; no multi-laboratory
false-belief result was found.

**Sources.**
1. Schuwerk and others (ManyBabies 2). Action anticipation based on an agent's epistemic state in toddlers and adults. Registered report; repository record deposited 2026. https://eprints.lancs.ac.uk/id/eprint/235468 (seen: search)
2. A two-lab direct replication attempt of Southgate, Senju and Csibra (2007). Publication record, Central European University. https://research.ceu.edu/en/publications/a-two-lab-direct-replication-attempt-of-southgate-senju-and-csibr/ (seen: search)

## MIND-13 · An image classifier that errs on the same images as people

`kind: exists` `reach: compute` `checker: P` `cost: minutes on one GPU with the public toolbox`

**Question.** Is there an image classifier whose error consistency with human
observers, measured as in the model-vs-human benchmark over its 17 out-of-distribution
experiments, reaches 0.43, the average error consistency between one human observer
and another on the same images?

**Counts as an answer.** Yes: public weights for which the benchmark's toolbox returns
an average error consistency with humans of 0.43 or more, with no parameter of the
model or of its image preprocessing fitted to human responses on the benchmark's
images. No: a proof is not expected; the question stays open until a yes. Partial: any
value above 0.38, with or without such fitting, provided the fitting is disclosed.

**Checker.** The benchmark's public toolbox (github.com/bethgelab/model-vs-human)
computes error consistency, a chance-corrected agreement on which images are
classified correctly, against the stored human trials [1]. Minutes on one GPU. A
reviewer checks how the preprocessing was chosen.

**Known.** The benchmark has 17 out-of-distribution datasets with human comparison
data [1]. Humans average 0.43 with one another. Imagen, a text-to-image model used as a
classifier, held the highest reported value at 0.31. In 2026 an OpenCLIP ViT-H-14 fed
blurred images reached 0.37, a learned Fourier filter 0.38, and a filter taken from the
human contrast sensitivity function 0.365; the authors say this halves the remaining
gap [2].

**Posed by.** Geirhos and co-authors, who released the benchmark to measure progress
in closing the gap between human and machine vision [1]. Sharpened here:
human-to-human consistency as the bar, and the no-fitting rule.

**Why it matters.** Vision scientists use networks as models of human sight; equal
accuracy with errors on different images points to a different strategy.

**Status.** Open as of 2026-12-17. Searched: "model-vs-human benchmark error
consistency human-level out-of-distribution 2025 best model kappa"; text search for
"error consistency" in [2]. Nearest result: 0.38 against 0.43 between humans [2].

**Sources.**
1. Geirhos, Narayanappa, Mitzkus and others. Partial success in closing the gap between human and machine vision. Preprint, 2021. arXiv:2106.07411 (seen: page)
2. Wolff, Klein, Rusak, Wichmann, Brendel. Low-pass filtering improves behavioral alignment of vision models. ICLR 2026. arXiv:2602.13859 (seen: page)
