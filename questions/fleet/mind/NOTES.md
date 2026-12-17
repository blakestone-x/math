# Brains, minds and behaviour: notes for round one

Date of all searches: 2026-12-17. Web search stopped working part-way through (a shared
budget ran out), so the last check before finishing could not be made, and five entries
(MIND-02, -05, -10, -13 and the BabyLM top score in MIND-09) rest on one web query plus
a text search inside the cited papers. Papers marked `seen: page` in the entries were
downloaded and read from the arXiv mirror; their text is in `scratch/`.

## (a) Existing lists, blind tests, benchmarks and prizes found

Wiring and activity
- Signal propagation atlas of C. elegans. https://funconn.princeton.edu , data at https://osf.io/e2syt/ . Measured response of 23,427 neuron pairs to single-neuron stimulation; any model of the wiring can be scored against it.
- ZAPBench. https://google-research.github.io/zapbench , code at https://github.com/google-research/zapbench . Forecasts of the activity of 71,721 zebrafish neurons, scored by mean absolute error on a fixed test split; the same fish's wiring diagram is being reconstructed.

Decoding from brain recordings
- Brain-to-Text Benchmark '24 (arXiv:2412.17227) and Brain-to-Text '25 on Kaggle (described in arXiv:2603.13321, 466 teams). Word error rate of text decoded from implanted arrays on held-out sentences.
- 2025 PNPL competition on LibriBrain. https://neural-processing-lab.github.io/2025-libribrain-competition/editions/2025/ and arXiv:2506.10165. Speech detection and 39-class phoneme classification from magnetoencephalography, F1-macro on a private holdout through an EvalAI server.
- EEG Foundation Challenge 2025. https://eeg2025.github.io and arXiv:2506.19141. Cross-task transfer and prediction of a psychopathology factor from EEG of over 3,000 children, scored by normalised root mean square error.

Predicting brain responses and behaviour
- Algonauts 2025. arXiv:2501.00504. Functional MRI responses to films in four people, mean Pearson correlation over 1,000 parcels, with in-distribution and out-of-distribution leaderboards on Codabench that stay open after the challenge.
- model-vs-human. https://github.com/bethgelab/model-vs-human/ . Accuracy, shape bias and error consistency of image classifiers against trial-by-trial human data on 17 out-of-distribution datasets.
- Psych-101 and the Centaur model. arXiv:2410.20268. Trial-by-trial choices of 60,092 participants in 160 experiments; models are scored on held-out participants.

Language learning
- BabyLM Challenge. https://aclanthology.org/2025.babylm-main (proceedings) and arXiv:2412.05149. Language models trained on at most 10 or 100 million words, scored on BLiMP and other tests with a public pipeline.
- BLiMP. arXiv:1912.00582. 67 sets of grammatical minimal pairs with a human agreement score.
- BabyView and EgoBabyVLM. arXiv:2406.10447 and arXiv:2605.19130. Head-camera video from young children and a benchmark for models trained on it.

Preregistered tests and replications
- Cogitate adversarial collaboration. https://pubmed.ncbi.nlm.nih.gov/40307561/ and https://cogitate-consortium.github.io/cogitate-data/02_overview . Predictions of two theories of consciousness fixed before the data; the second experiment is still being written up.
- INTREPID adversarial collaboration. arXiv:2509.00555, preregistration at https://osf.io/4rn85 . Integrated information theory against two predictive-processing theories, with each side's predictions ticked in advance.
- ManyBabies. Study 2 (theory of mind): https://eprints.lancs.ac.uk/id/eprint/235468 . Study 3 (rule learning): https://onlinelibrary.wiley.com/doi/10.1111/desc.70259 . Multi-laboratory registered reports on classic infant findings.

Prizes with written criteria
- Coller Dolittle Challenge. https://coller-dolittle-24.sites.tau.ac.il/ and the foundation's press release cited in MIND-08. Annual prize of 100,000 dollars and a grand prize for two-way communication with another species; a panel judges.
- Memory Decoding Challenge of the Aspirational Neuroscience community. https://preservinghope.substack.com/p/the-memory-decoding-challenge . 100,000 dollars for the first decoding of a non-trivial memory from a static map of synapses.

Clinical trials used as checkers
- Pivotal trial of a subretinal photovoltaic implant. https://pubmed.ncbi.nlm.nih.gov/41124203/ . Letter acuity with and without the device at 6 and 12 months.

## (b) Ideas dropped, with the reason

- Offline word error rate on Brain-to-Text '25: the winning error is reported as under 2% (from a sponsor's article only), so the benchmark is near its floor.
- Predicting recorded activity from the fly connectome: no public held-out benchmark with a scoring rule was found in the time; MIND-01 and MIND-02 carry the question.
- Outcomes of Cogitate experiment 2: the data exist and three papers are announced for 2026 and 2027, so it is a pending publication, not an open problem.
- A census of headline psychology effects with no preregistered replication of stated power: no finite set could be fixed, and "never replicated" could not be verified without many more searches.
- Infant rule learning (ManyBabies 3): answered in 2026, no evidence for rule learning.
- Ego depletion, facial feedback, bilingual advantage, delay of gratification: recalled as already tested by large preregistered studies; not rechecked, so not used.
- Stereotype threat multi-site registered report: its status could not be checked before searching stopped.
- A record on Psych-101 (Centaur reports pseudo-R² 0.50 on held-out participants against 0.32 for task-specific models): no natural end point, and critics dispute what prediction shows; a candidate for round two.
- Psychopathology factor from EEG (EEG Foundation Challenge): final scores were not found, so a threshold would have had no origin.
- Word learning from child's-eye video (BabyView, EgoBabyVLM, single-child head-camera study): numbers not extracted in time; overlaps MIND-09.
- Adult neurogenesis in the human hippocampus: no agreed assay that could serve as checker; two careful readers would disagree on what settles it.
- Whether sleep speeds waste clearance from the brain: same difficulty.
- A threshold on the perturbational complexity index that separates conscious from unconscious states in every case: numbers could not be confirmed in this run.
- Neural Latents Benchmark, FALCON, Sensorium, MICrONS, Brain-Score: not looked up before searching stopped; leads for round two.
- Predicting which findings replicate: the held-out set is not fixed, and it sits partly in the society field.
- Cursor-control bit rate of implants: the figures come from company statements, not peer-reviewed reports.
- Word error rate of sentences decoded from non-invasive recordings: no public benchmark with a holdout was found; the phoneme task (MIND-05) was used instead.
- Mirror self-recognition in fish and pain in insects: settled by definition more than by a test.
- Abstract-reasoning benchmarks and the Turing test: belong to the field of code and AI.
- Ancient scripts and decipherment: assigned to another writer.

## Points a referee should look at first

- MIND-01: the 92% figure and the scoring rule come from the abstract of a preprint that could not be opened here. If that paper already holds out stimulated neurons, the entry is answered or needs a new bar.
- MIND-02: cannot be attacked until the wiring diagram is released; reach is therefore marked `campaign` although the remaining work is computation.
- MIND-05: whether the competition's scoring server still accepts uploads was not confirmed.
- MIND-08: the prize's detailed grand-prize criteria were not found published; the entry adds a playback test of its own as a second route to yes.
- MIND-09: the best Strict-Small score of the 2025 edition was not found; the partial-credit bar is the organisers' baseline.
- MIND-12: the toddler result of the first ManyBabies 2 study was not stated clearly in what the search returned, so the entry reports only the adult result.
