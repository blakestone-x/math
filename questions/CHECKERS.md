# Can the checkers be run?

An audit of every entry in this list that is labelled `reach: compute` with a
checker of kind `P`, `T` or `S` — the 52 the list calls ready for computation today.
Run on 25 December 2026, eight days after publication, by parties other than the
entries' writers. For each entry: obtain every artifact the Checker paragraph names,
at the version it names, and run the first step that produces a number or a verdict.

Not one of the list's five admission conditions asks this. That is why it was done.


## Verdicts

| | |
|---|---|
| **runs** — obtained and the first real step gave a sane result | 19 |
| **broken** — the artifact the entry pins cannot be obtained by anyone | 2 |
| **blocked here** — exists, but this container's network, licence or memory stopped it | 28 |
| **unclear** — could not be settled either way | 3 |
| total | 52 |

`blocked here` is not a defect in an entry. 133 distinct hosts are refused to this
container, and a licence wall or a 30-gigabyte memory requirement is a fact about the
world that most of those entries state in their own text.


## Who decides

The `checker` label says what kind of check it is. It does not say who decides. Reading
all 52 Checker paragraphs for the deciding step:

| who decides | entries |
|---|---|
| a program, which a claimant and a checker both run | 38 |
| a person — a committee, a curator, a court or a trained reader | 11 |
| a scoring service that holds the answer key | 3 |

So the list's own headline, that 52 entries are ready for computation today, is
overstated. On 38 of them a program decides. On 11 a person does: three
challenge repositories require two committee members to approve a merge, a prize
committee decides what counts as a record, papyrologists alone decide whether a name
is read, and three legal entries turn on a reader with legal training. On
3 a service holds the key, and one of those three has closed.


## Entry by entry

### BODY-09 — `blocked-here` · decided by a program

*Artifacts.* github.com/prockenschaub/icuDG-preprocessing @ branch main (cohort scripts); github.com/prockenschaub/icuDG @ branch main (experiment code); AUMCdb 1.0.2; HiRID 1.1.1; eICU 2.0; MIMIC-IV 2.0; arXiv:2303.15354v2 (the twelve thresholds)

*Ran.* curl raw.githubusercontent.com READMEs for both repos (HTTP 200); codeload tarballs of both at branch main (156,912 and 22,919 bytes) and unpacked them; inspected environment.yml, renv.lock, config.yml, sweeps/*.csv, icudg/lib/resampling.py, icudg/tasks/multicenter/task.py, bash_scripts/*.sh, notebooks/agg_results.py; curl arxiv.org/abs/2303.15354

*Result.* Both code repositories obtained in full. The four ICU databases cannot be obtained without credentials, which this container does not have; arxiv.org is refused by the proxy (403 connect_rejected), so even section 2.2 of [1] cannot be reread here. The repos ship no result artifacts: outputs/ and figures/ contain one README.md each, so the twelve AUROCs cannot be read off without rerunning on credentialed data.

*Evidence.* icuDG-preprocessing/README.md: 'In order to access the full datasets through R, you need to download them and make them available to ricu'; icuDG/README.md step 1: 'Information on how to gain access to these datasets can be found at the respective links provided above.' arxiv.org:443 - connect_rejected, HTTP 403.

*Note.* The entry IS honest about credentials: the Checker says verbatim 'The databases are open to credentialed researchers after training and a data use agreement. GPU-days of computing.' That matches both repo READMEs. On whether two credentialed parties would compute the same twelve numbers: PARTLY. Pinned well - R 4.2.2 with renv.lock pinning ricu 0.5.3 (from the GitHub fork prockenschaub/ricu-package, not CRAN); conda environment.yml pinning python 3.9.12, pytorch 1.12.1, numpy 1.23.4, pandas 1.5.1, scikit-learn 1.1.3, backpack-for-pytorch 1.5.0; the resampling protocol is in code (icudg/lib/resampling.py get_cv_split: nested sklearn KFold, n_splits default 5, shuffle=True, random_state derived from --seed; icudg/train.py --n_splits default 5, --trial 0..4 with 'If > n_splits, then repeated cross-validation is used'); every run's hyperparameter seed and RNG seed is enumerated (sweeps/mc_params_loo.csv 10,800 rows, mc_params_train.csv 4,350 rows, 30 hparams_seeds x trials 0-4); AUROC is sklearn roc_auc_score on pooled logits. Not pinned - (a) the entry pins both repos only to 'branch main', with no commit or tag, and its own Sources say so ('README.md on branch main, fetched 17 December 2026'), so main can move under a later checker; (b) the four database versions named in the question (AUMCdb 1.0.2, HiRID 1.1.1, eICU 2.0, MIMIC-IV 2.0) appear nowhere in either repository - grep for those strings returns nothing - so the pipeline the Checker names does not enforce them and two parties holding different releases would run identical scripts on different cohorts; (c) 'means over cross-validation runs' does not say over which runs: the repo offers two mutually incompatible model-selection conventions, sweeps/mc_params_loo.csv (12 test/val pairs, validation on a held-out TRAINING database, 900 runs each) and sweeps/mc_params_train.csv (val_env='train', in-domain split, and a test_env='all' arm), both of which satisfy the entry's 'no patient data from outside the three training databases' rule while giving different numbers, and the Checker does not say which produces the twelve; (d) the thresholds' provenance is unsettled by the entry's own Vetting note, which records that the 2024 Critical Care Medicine version reports different within-database ranges (mortality 0.838-0.869, AKI 0.823-0.866, sepsis 0.749-0.824) and 311,400 stays against the entry's 334,812, and says 'which figures are canonical is unsettled' - the sepsis floor moves from 0.741 to 0.749 between the two.

### BODY-10 — `blocked-here` · decided by a program

*Artifacts.* PHMRC Gold Standard Verbal Autopsy Data 2005-2011 (GHDX record, ghdx.healthdata.org); openVA R package (CRAN; source at github.com/verbal-autopsy-software/openVA); the claimant's leave-one-site-out code (not pinned by the entry)

*Ran.* curl the GHDX record URL the entry pins; curl cran.r-project.org/web/packages/openVA; curl openVA's own GitHub repo (README, DESCRIPTION); checked for an R interpreter

*Result.* ghdx.healthdata.org -> 403 connect_rejected ('this container's network settings do not allow this host'). cran.r-project.org -> 403 connect_rejected. openVA source IS reachable on GitHub: DESCRIPTION 2,247 bytes, Package: openVA, Version: 1.2.0, Date: 2025-09-23. No R or Rscript on this container (installable via apt, not attempted once the data proved unreachable).

*Evidence.* The network proxy reported: lines naming ghdx.healthdata.org:443 and cran.r-project.org:443 as connect_rejected, HTTP 403; HTTP 200 for raw.githubusercontent.com/verbal-autopsy-software/openVA/master/DESCRIPTION

*Note.* The data host is refused here, so the first step cannot start; a person elsewhere can get both the data and the package, so this is not an entry defect. Three things worth recording about the checker as written: it names no program of its own (the six leave-one-site-out fits are the claimant's code, so there is nothing of the entry's to run); GHDX serves this record behind a registration and terms-acceptance gate, so 'the data can be downloaded [4]' is a download plus an account even where the host is reachable; and the entry marks source [4], the GHDX record, '(seen: memory)', so that pinned URL was not opened when the entry was vetted either, and I could not open it to confirm it resolves. I am recording blocked-here rather than unclear because the refusal is this container's, and the dataset itself is well attested in the literature the entry cites.

### BODY-11 — `blocked-here` · decided by a program

*Artifacts.* Brain-to-Text Benchmark '24 evaluation server: EvalAI challenge 2099; fwillett/speechBCI README.md and AnalysisExamples/baselineCompetitionSubmission.txt (branch main)

*Ran.* fetched the README and the example submission file from raw.githubusercontent.com (both HTTP 200); read the README to identify the evaluation server; probed it with curl -I https://eval.ai/api/challenges/challenge/2099/

*Result.* eval.ai:443 refused: 'CONNECT tunnel failed, response 403 ... (network proxy: no rule or network setting allows this host)'. The submission artifact itself is fine: baselineCompetitionSubmission.txt is exactly 1,200 lines, one transcription per held-out sentence, matching the entry's '1,200 held-out sentences'.

*Evidence.* The network proxy reported: line: 'eval.ai:443 - connect_rejected, HTTP 403 (this container's network settings do not allow this host)'. README names the server twice: https://eval.ai/web/challenges/challenge-page/2099/overview and .../leaderboard/4944.

*Note.* Refused host is eval.ai. The checker exists and is a real public service; nothing in the entry is broken. Not verified from here: whether challenge 2099 is still accepting submissions and whether the organisers' 'open indefinitely' claim still holds, and whether the '24 server scores 1,200 sentences while the leaderboard the entry's target figure comes from is the '25 benchmark with 1,450. An EvalAI submission also needs an account and a per-challenge token, so even a reachable host would not let an anonymous caller submit.

### BUILT-01 — `runs` · decided by a program

*Artifacts.* FIPS 197 definition of the forward S-box (no file needed: inverse in GF(2^8) mod 0x11B, then the affine map with 0x63); an independently published literal table: sbox[256] from kokke/tiny-AES-c aes.c; usnistgov/Circuits (branch master) data/slp/aes - straight-line programs for the AES forward S-box

*Ran.* wrote the checker the entry describes (about 190 lines of python, no dependencies) and ran it under python3 -I: it builds the S-box from the FIPS 197 definition, rebuilds it a second structurally different way (log/antilog tables with generator 0x03 plus the printed 8x8 affine matrix) and requires agreement, compares against the tiny-AES-c table, then parses a straight-line program of two-input AND/XOR/XNOR gates, counts the lines, and evaluates it bit-sliced on all 256 inputs under both candidate bit orders. Ran it on the 113-gate and 115-gate NIST circuits, on a one-gate corruption of the 113-gate circuit, and on NIST's 103-gate circuit.

*Result.* S(0x00)=0x63, S(0x01)=0x7c, S(0x53)=0xed, S(0xff)=0x16; bijective; second derivation agrees; tiny-AES-c's 256 values agree exactly. aes-sbox-fwd-g113-a32-d27-ad6.slp: 113 gates (32 AND, 77 XOR, 4 XNOR), matches all 256 inputs with U0 as bit 7, 256/256 mismatch with U0 as bit 0. The 115-gate circuit: 115 gates, matches. Corrupting one XOR to XNOR: 255/256 mismatch, rejected. Whole run takes about a second.

*Evidence.* Verified circuits kept at work/batch2/dl/built01/kept/; script at work/batch2/bin/aes_sbox_checker.py

*Note.* A claimant's circuit can be checked this way with no judgement call at all. The entry worries about 'a stated bit order', but the order does not have to be taken on trust: there are only two plausible conventions and the evaluator tries both, one matching all 256 inputs and the other none. The basis restriction is mechanical too - the parser rejects any gate that is not a two-input AND, XOR or XNOR, and reports the tally. Separately, and this is a finding about the entry rather than its checker: running the checker on the very repository the entry cites as source [4] shows NIST publishing, under the heading 'AES S-box based on {AND,XOR,XNOR}', data/slp/aes/aes-sbox/aes-sbox-a32-ad7-g103-gd32-xx71-10.circ.txt, which my checker confirms computes the FIPS 197 forward S-box on all 256 inputs with 103 gates (32 AND, 61 XOR, 10 XNOR). 103 is the smallest total in that directory. The entry's partial rung is 'any circuit of at most 112 gates, one fewer than the smallest known' - so the premise that 113 is the smallest known is wrong by ten gates, and the partial rung was already cleared, in the cited source, before the entry was admitted.

### BUILT-02 — `runs` · decided by a program

*Artifacts.* raw.githubusercontent.com/lsils/benchmarks/master/arithmetic/sin.blif (pinned SHA-256 872bf887...71a3); ABC, built from source at github.com/berkeley-abc/abc

*Ran.* fetched sin.blif and checked its SHA-256 against the pin; cloned and built ABC with make -j4; then read sin.blif in ABC, mapped it to LUT-6 with 'if -K 6', wrote the result as BLIF, ran 'cec' of that file against arithmetic/sin.blif, and counted the tables

*Result.* sha256 872bf88733e99ca72681c22a18951a59cef99fcaa36e598dcf1fa42e384771a3 -- exact match with the pin. ABC reads it as i/o = 24/25, 5416 AND nodes, 225 levels, as the entry says. 'if -K 6' gives 1464 LUT-6 at 42 levels; cec reports 'Networks are equivalent.  Time = 9.26 sec'; the written BLIF has 1464 .names blocks with a maximum of 6 inputs each. The whole checker -- equivalence check plus table count, in minutes on a laptop -- works end to end

*Evidence.* ABC transcript: 'top : i/o = 24/ 25 lat = 0 nd = 1464 edge = 6497 aig = 9943 lev = 42' then 'Networks are equivalent.  Time = 9.26 sec'; awk over the output BLIF: 'LUTs: 1464  max inputs per LUT: 6'

*Note.* the build is not short but it is not an obstacle: git clone plus make -j4 took about 15 minutes on 4 cores with no dependencies beyond g++ and make, and produced a working abc binary. 1464 is far above the 993 the entry's partial credit asks for, which is expected -- a plain mapping is not a record attempt; the point is that the verification procedure runs. The best_results README confirms the 994 figure for Sine (F.-X. Reichl and F. Slivovsky).

### BUILT-03 — `blocked-here` · decided by a program

*Artifacts.* TILOS-AI-Institute/MacroPlacement main README (48,790 bytes, fetched); MacroPlacement branch CT-AC-DP Docs/CT_AC_DP_Results/README.md (30,265 bytes, fetched); Cadence Genus 21.1 and Innovus 21.1 (commercial, licence required); 8-GPU training runs of 36-113 hours per testcase

*Ran.* curl of both pinned READMEs from raw.githubusercontent.com and inspection of the flow and tool-version sections

*Result.* Both pinned documents are public and were fetched at the pinned branches. The repository does contain what the checker says it contains: Flows/ with runscripts for Cadence Genus/Innovus and for Yosys/OpenROAD, the NanGate45 and ASAP7 enablements, and the Ariane133, BlackParrot (bp_quad) and MemPoolGroup testcases; the CT-AC-DP results page gives the PostRouteOpt PPA tables from Innovus and the 'Hours (#GPUs, #CPUs)' runtime format. The check itself cannot be run here: routed wirelength is defined by a Cadence Innovus 21.1 run ('We used Innovus version 21.1 since it was the latest version of our place-and-route evaluator of macro placement solutions. CMP 21.1 is part of Innovus 21.1'), there is no Cadence licence or installation in this container, and the placer runs are 36-113 hours on eight GPUs per testcase before place and route.

*Evidence.* raw.githubusercontent.com fetches of both READMEs returned HTTP 200 at 48,790 and 30,265 bytes; README sections on Flow-1/Flow-2 (Genus + Innovus) and the Innovus 21.1 justification; CT-AC-DP runtime tables

*Note.* Not a defect: the entry states the limitation itself - 'The flow uses the commercial tools Cadence Genus 21.1 and Innovus 21.1, so the check needs a licence and is not open to everyone', and it gives the GPU-hours. This is a checker that is honest about being closed to most people rather than one that cannot be run; a licensed group can run it from the public scripts.

### BUILT-04 — `blocked-here` · decided by a program

*Artifacts.* riscv/sail-riscv named release (dated tags, e.g. refs/tags/2026-12-21-63268e3); the nearest result's proof scripts [1]: microsoft/cheriot-ibex dv/formal/ (obtained); Cadence JasperGold (commercial, licence required); lowRISC Sail fork, psgen, Nix

*Ran.* git ls-remote --tags on sail-riscv; sparse checkout of microsoft/cheriot-ibex dv/formal and read its README, Makefile and automated.tcl

*Result.* Both named public artifacts are obtainable: sail-riscv publishes dated release tags (weekly through 2026-12-21-63268e3), and the CHERIoT-Ibex end-to-end proof against the Sail is fully public under dv/formal (README 'End to End Formal Verification against the Sail', Sources.mk, check/*.sv, spec/*.sv, automated.tcl, patches/ibex_top.diff). The replay itself cannot be started: the Makefile invokes 'jg verify.tcl -allow_unsupported_OS -acquire_proj' and 'jg automated.tcl ... -no_gui', i.e. Cadence JasperGold, which is licence-gated and not installable here, and automated.tcl's header states its commands and reports are copyrighted by Cadence.

*Evidence.* dv/formal/README.md prerequisites list (lowRISC Sail fork, psgen, Nix, JasperGold) and 'We've had the proof complete using a machine with 128 GiB of RAM and 32 cores'; dv/formal/Makefile lines 77 and 82

*Note.* The entry's own warning is exactly right - the replay needs a commercial licence and is not open to everyone - so this is a licence wall, not a defect. Worth recording that the checker has nothing to replay for the question as asked: the artifacts that exist are for a 32-bit CHERIoT microcontroller with no supervisor mode or virtual memory, and no proof scripts exist for any Linux-capable 64-bit core, so the Checker paragraph is wholly conditional on a submission that does not yet exist. The two fixed inputs (a named Sail release and a precedent proof to compare against) are both obtainable.

### BUILT-05 — `blocked-here` · decided by a program

*Artifacts.* Zenodo record 13273331 (doi:10.5281/zenodo.13273331), distance-7 surface-code memory shot data; arXiv:2408.13687 and its supplement (the ln(1-2p) vs cycle-count fit)

*Ran.* curl https://zenodo.org/api/records/13273331 ; curl https://arxiv.org/abs/2408.13687

*Result.* zenodo.org:443 - connect_rejected, HTTP 403, so the record cannot be listed or downloaded and its size cannot even be read; arxiv.org:443 is likewise refused, so the supplement that defines the fit cannot be opened. No step of the checker can be started here.

*Evidence.* The network proxy reported: zenodo.org:443 - connect_rejected, HTTP 403; arxiv.org:443 - connect_rejected, HTTP 403.

*Note.* Not a defect, and better pinned than MATTER-11: the input is named by a persistent identifier (Zenodo record 13273331), so a program can be pointed at a specific machine-readable artifact - the per-shot detection-event records of the distance-7 memory experiment - rather than at a geometry mentioned only in a paper. Two residual specification points I could not resolve without the hosts. (1) The scoring rule lives in prose plus a paper supplement: 'the supplement's fit of ln(1-2p) against cycle count in each basis'. Whether the record ships the authors' own fitting code, which would make the fit reproducible rather than reimplemented, cannot be checked from here. (2) The even/odd split is well defined only if 'each data file' and its shot order are stable; the entry says 'the even-numbered shots of each data file', which is reproducible only against the record's exact file layout, which I could not list. The Checker is honest about its own weakest point, stating that because the data have been public since 2024 it 'cannot rule out choices tuned against the scored halves'.

### CELL-03 — `blocked-here` · decided by a program

*Artifacts.* cobilab/HumanGenome scripts/Run56.sh (master); chm13v2.0.fa.gz, T2T-CHM13 v2.0 analysis set, 981,185,361 bytes (0.91 GiB), s3-us-west-2.amazonaws.com/human-pangenomics; seqtk (lh3/seqtk, built from source); JARVIS3 (cobilab/jarvis3, built from source)

*Ran.* curl Run56.sh; curl the S3 URL Run56.sh names; git clone + make seqtk and jarvis3; the filter step verbatim (zcat chm13v2.0.fa.gz | seqtk seq -U - | tr -d -c "ACGT" > HS.seq); then JARVIS3 with Run56.sh's exact flag string on a 20 MB prefix of HS.seq, with peak RSS sampled from /proc

*Result.* Run56.sh HTTP 200, 1019 bytes. Assembly downloaded in 24 s, 981,185,361 bytes, md5 06caded0055ec647a69acb708e13beff, gzip -t OK. Both tools built clean. Filter ran in 35 s and produced HS.seq of exactly 3,117,292,120 bytes, the symbol count the question pins. Compression step: killed by the OOM killer at 10,938,472 kB peak RSS (10.4 GiB) on a 15 GB machine even for a 20 MB input, so no HS.seq.jc was completed and cmp reported EOF on the truncated output.

*Evidence.* HTTP 200 + Content-Length: 981185361 from s3-us-west-2.amazonaws.com/human-pangenomics/T2T/CHM13/assemblies/analysis_set/chm13v2.0.fa.gz; `wc -c HS.seq` = 3117292120; shell log line '20006 Killed  JARVIS3 -lr 0.01 -hs 248 ...' with COMPRESS_PEAK_RSS_KB=10938472; README lines 18-19 of cobilab/HumanGenome confirm rank 1 = 538,155,679 bytes and rank 2 = 539,129,963 bytes with Run56.sh

*Note.* Every artifact the checker names is obtainable, and the half of the pipeline this machine can run reproduces the entry's pinned input exactly: the filter yields 3,117,292,120 symbols to the byte. Only the compression is out of reach, for precisely the reason the entry itself states (up to about 30 GB of RAM); this container has 15 GB, and the JARVIS3 flag string allocates its models up front, so it dies on any input size. Not a defect in the entry. The pinned file is 0.91 GiB, well under the brief's 5 GB bar, so it was fetched rather than recorded unseen.

### CELL-04 — `runs` · decided by a program

*Artifacts.* proteingym/performance_DMS_benchmarks.py (OATML-Markslab/ProteinGym, branch main); proteingym/constants.json; config.json; reference_files/DMS_substitutions.csv; benchmarks/DMS_zero_shot/substitutions/Spearman/Summary_performance_DMS_substitutions_Spearman.csv

*Ran.* fetched all five files from raw.githubusercontent.com (HTTP 200); generated synthetic per-variant scores plus dummy assay files for all 217 DMS ids listed in DMS_substitutions.csv; ran the script under python 3.13 with pandas 3.1.2 / scipy 1.18.1 / scikit-learn 1.10.0: performance_DMS_benchmarks.py --input_scoring_files_folder ... --DMS_data_folder ... --DMS_reference_file_path DMS_substitutions.csv --config_file config.json

*Result.* 'There are 217 DMSs in mapping file'; the script wrote DMS_substitutions_Spearman_DMS_level.csv (217 assay rows), DMS_substitutions_Spearman_Uniprot_level.csv, DMS_substitutions_Spearman_Uniprot_Selection_Type_level.csv and Summary_performance_DMS_substitutions_Spearman.csv with exactly the column set of the published summary (Average_Spearman, Function_*, *_MSA_depth, Taxa_*, Depth_*). Aggregated Average_Spearman for the synthetic claimant = 0.587 against an arithmetic per-assay mean of 0.5884, so the family/function correction the checker describes is demonstrably applied. Pipeline starts and finishes.

*Evidence.* 217 rows in reference_files/DMS_substitutions.csv matches the entry's '217 assays'; the fetched Summary CSV's rank-1 row is 0.518, matching the entry's 'above 0.518' no-credit threshold.

*Note.* Two caveats a claimant hits, neither a defect. (1) The script scores only columns whose names appear in config.json['model_list_zero_shot_substitutions_DMS'], so a claimant must add their model to config.json (and to proteingym/constants.json for the clean name) before their scores are read at all; I stood in the first configured key, Site_Independent. (2) The merged score files must already carry DMS_score and DMS_score_bin, which come from the ground-truth assay data; that data is served from marks.hms.harvard.edu (refused here, HTTP 403 from the network proxy) and mirrored on huggingface.co, so building real inputs is blocked in this container even though the checker's own step is not. The MCC/HTML stage is slow: a full run did not finish inside 600 s, but all Spearman outputs were already written.

### CELL-05 — `runs` · decided by a program

*Artifacts.* github.com/const-ae/linear_perturbation_prediction-Paper@main (analysis code, baseline scripts, source_data/single_perturbation_prediction.xlsx); Zenodo archive doi:10.5281/zenodo.14832393

*Ran.* downloaded the repository tarball from codeload.github.com (25.8 MB, HTTP 200); located the paper's metric (r2_delta = cor(prediction - baseline, observed - baseline) in notebooks/single_perturbation_analysis.Rmd:189); aggregated the published per-perturbation scores in source_data/single_perturbation_prediction.xlsx (Panel A, 5062 rows) to the per-dataset mean over test perturbations, seed 1, for the two baselines the question names

*Result.* mean Pearson delta on test perturbations (adamson / replogle_k562_essential / replogle_rpe1_essential): mean predictor 0.6289 / 0.3977 / 0.6499; linear predictor (lpm_selftrained) 0.6530 / 0.4205 / 0.6509. Sane and consistent with the paper's conclusion. Deep-learning methods in the same table: gears 0.6177/0.3736/0.6332, scgpt 0.5543/0.2898/0.6039, geneformer 0.6376/0.3910/0.6477, uce 0.6290/0.3978/0.6517, scbert 0.6368/0.3979/0.6503

*Evidence.* repo tree: benchmark/src/{run_mean_prediction.R,run_linear_pretrained_model.R,prepare_perturbation_data.py}; .gitignore line 'benchmark/output/*'; notebooks/single_perturbation_analysis.Rmd:21-22 readRDS('../benchmark/output/single_perturbation_results_predictions.RDS')

*Note.* the checker's phrase 'a scoring script ... minutes to score' overstates what is published. There is no standalone scoring script: the metric is computed inside notebook chunks that read benchmark/output/single_perturbation_results_predictions.RDS and _parameters.RDS, which .gitignore excludes and the repo does not contain, so scoring a claimant's predictions means first running the ~100-job slurm benchmark (custom workflow manager MyWorkflowManager, per-method conda envs, GPU) to regenerate the baseline side. The 'data splits ... from the paper's repository' are likewise not files in the repository: prepare_perturbation_data.py regenerates them from a seed via GEARS prepare_split(split='simulation', seed=...), which also downloads the Perturb-seq data. What rescues the entry is source_data/single_perturbation_prediction.xlsx, which publishes every per-perturbation score with its train/test/val label, so the bar to beat and the split membership are both obtainable. zenodo.org is refused by this container (HTTP 403 connect_rejected), so I could not check whether the archived copy adds the missing outputs; the README calls it 'a copy of the code'.

### CELL-10 — `unclear` · decided by a service

*Artifacts.* CASP blind round / predictioncenter.org CASP17 assessment; TM-score (US-align, pylelab/USalign, version 20261019)

*Ran.* curl https://predictioncenter.org/casp17/index.cgi ; git clone https://github.com/pylelab/USalign ; g++ -O2 -o USalign USalign.cpp ; ./USalign PDB1.pdb PDB2.pdb

*Result.* predictioncenter.org refused by the proxy (CONNECT tunnel failed, 403). The scoring half of the checker does run: US-align built from source in seconds and scored the bundled pair, TM-score=0.42654 normalised by structure 1 (250 res) and 0.61629 by structure 2 (166 res). What I could not establish is whether any blind round is open to a deposit now: CASP17's published timetable has the prediction season 27 Apr - 31 Aug 2026, last target release 31 Jul 2026, per-target expiry dates in early-to-mid Aug 2026 and the assessment conference in Rome on 4 Dec 2026, so the CASP17 round is closed and on the biennial cadence the next is 2028.

*Evidence.* predictioncenter.org:443 - connect_rejected, HTTP 403 (network proxy); CASP17 timetable and RNA target list via search (predictioncenter.org/casp17, /casp17/targetlist.cgi?view=rna, /casp17/callForTargets.cgi); USalign TM-score output pasted above

*Note.* The checker rests on a service that is between rounds, but the entry says so: it states the check 'needs a blind round or a timestamped deposit before release', and the second route needs no competition at all - anyone can deposit a timestamped prediction today and score it later with US-align, which I verified runs. So this is not a dead checker, only one whose competition route is shut until the next CASP. What would settle it: predictioncenter.org/casp17 (ensemble category assessment, whether an RNA target had two reference states) and any CASP18 registration page.

### CELL-13 — `blocked-here` · decided by a program

*Artifacts.* Bits to Binders released sequence-outcome table (12,000 CD20 minibinder sequences, 707 hits); Mol. Syst. Biol. 2026 paper 10.1038/s44320-026-00246-1; a ranking method with code+weights released before the table (e.g. Latent-X, arXiv:2507.19375)

*Ran.* curl https://link.springer.com/article/10.1038/s44320-026-00246-1 ; curl https://doi.org/10.1038/s44320-026-00246-1 ; curl https://zenodo.org/api/records/?q=bits%20to%20binders ; one web search for the released dataset

*Result.* all three hosts refused by the proxy (HTTP 403 connect_rejected: link.springer.com, doi.org, zenodo.org). The search confirms the paper exists and that the authors state 'We release this dataset as an open resource', 12,000 designs and 707 enriched designs, but returned no download location for the sequence-outcome table.

*Evidence.* The network proxy reported: connect_rejected, HTTP 403 for link.springer.com:443, doi.org:443, zenodo.org:443; search hit phys.sciencecast.org/casts/yp7xhbfni56c (paper summary with the 12,000/707 figures)

*Note.* Separate from the network refusal: the entry's Sources pin no location for the central artifact. The checker's first instruction is to count hits 'against the competition's released sequence-outcome table', but no source gives a URL, DOI or accession for that table - only the article, whose Data Availability section is what would name it. So even a person with full network access must first find the artifact rather than fetch a pinned one. What would settle it: reading the article's Data Availability statement (link.springer.com or doi.org).

### CODE-01 — `runs` · decided by a person

*Artifacts.* doc/src/challenges/0004-btree-node.md (branch main); doc/src/general-rules.md (main); doc/src/tools.md (main, the approved-tool list); doc/src/SUMMARY.md (main); library/alloc/src/collections/btree/node.rs (main); verifast-proofs/check-verifast-proofs.sh (main)

*Ran.* curl each file at branch main; read the challenge's status line and success criteria; grepped node.rs for verification harnesses; read tools.md's approved-tool table and the VeriFast proof driver to see which modules it covers

*Result.* All six present. The challenge file reads '- **Status:** Open' with tracking issue #77, lists the 26 public functions and the 8 recursive/looping ones that must be verified unbounded, and the four UBs. tools.md lists six approved tools (ESBMC, Flux, Kani, KMIR Symbolic Rust Execution, RAPx, VeriFast for Rust). node.rs is 83,782 bytes and contains zero kani or verification harnesses. check-verifast-proofs.sh drives proofs for alloc/collections/linked_list.rs and alloc/raw_vec/mod.rs only, not btree/node. Everything is consistent: no Challenge 4 solution exists on main. (Note the entry's source [3] says the approved tools are in tools.md 'in the same folder' as general-rules.md: that is doc/src/tools.md, which resolves; doc/src/challenges/tools.md is a 404.)

*Evidence.* HTTP 200 for each raw.githubusercontent.com/model-checking/verify-rust-std/main/... path; 'Status: Open' at line 3 of 0004-btree-node.md; grep count 0 for kani/safety:: in node.rs; the cd sequence in check-verifast-proofs.sh

*Note.* The one step of this checker that is a lookup rather than a judgment works and answers the question as of main today: unresolved. But none of the three deciding steps can be exercised now. The CI rerun needs a candidate pull request and there is none, so there are no Challenge 4 proofs to rerun; the merge decision is two human review-committee members against the success criteria; and the condition the entry adds on top (that no proof of a recursive or looping function is bounded) is explicitly hours of a reader's judgment. So 'runs' here means the status read runs, not that a claim could be adjudicated by running something.

### CODE-02 — `runs` · decided by a person

*Artifacts.* model-checking/verify-rust-std (branch main): doc/src/challenges/0008-smallsort.md, doc/src/SUMMARY.md, doc/src/general-rules.md, doc/src/tools.md, library/core/src/slice/sort/shared/smallsort.rs

*Ran.* fetched all five files from raw.githubusercontent.com (HTTP 200); read the challenge's status line and success criteria; checked the module for merged contracts and proof harnesses, with library/core/src/ptr/non_null.rs as a positive control

*Result.* Challenge 8 reads '- **Status:** Open', tracking issue #56, start date 2024/08/17, reward 10,000 USD, and names the same three trait impls the question does (StableSmallSortTypeImpl, UnstableSmallSortTypeImpl, UnstableSmallSortFreezeTypeImpl) plus four more functions for the memory-safety half. The module itself carries nothing yet: 0 occurrences of 'kani' in its 861 lines and no #[ensures] or #[requires] attribute, against 237 occurrences of 'kani' and explicit #[ensures(...)] contracts in non_null.rs, a module whose proofs are merged. doc/src/tools.md lists six approved tools - ESBMC, Flux, Kani, KMIR, RAPx, VeriFast - each with a CI badge.

*Evidence.* 0008-smallsort.md line 3; grep -ic kani smallsort.rs -> 0; grep -ic kani non_null.rs -> 237; tools.md lines 10-19.

*Note.* The reader half of the checker - the half the entry costs at about an hour - runs now and gives a definite answer: nothing is merged, so the entry's 'Yes' condition is not met and there are no contracts to read for ordering or permutation. The CI half cannot be exercised by a third party: it runs the approved tools only on a pull request to that repository and the verdict is two committee members', so a claimant's proof can be checked by anyone reading the merged diff but only the maintainers' CI can produce the pass. Re-running an approved tool locally would also mean building the standard library under Kani, well beyond this batch's time-box, and I did not attempt it.

### CODE-03 — `runs` · decided by a person

*Artifacts.* raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0027-arc.md; the same repo's doc/src/general-rules.md and library/alloc/src/rcs/arc.rs

*Ran.* fetched all four cited raw files at branch main and mechanically checked the two conditions the entry says a reader must check: the status line, and the row counts of the challenge's two function tables

*Result.* all four fetch with HTTP 200 (0027-arc.md 8,187 bytes; general-rules.md 6,565; library/alloc/src/rcs/arc.rs 189,742; library/alloc/src/sync.rs 534 -- the small file being the re-export the entry describes as 'pointing to' the first). 0027-arc.md line 3 reads '- **Status:** Open'. The first table has exactly 12 function rows and the second exactly 58, matching the entry's twelve public unsafe functions and 58 others; line 53 states 'At least 75% of these should be proven unconditionally safe, or safety contracts should be added', and 75% of 58 is 43.5, so the entry's 'at least 44' is the correct reading. Line 126 carries the list of undefined behaviours all proofs must rule out

*Evidence.* 0027-arc.md:3 Status Open; table row counts 12 (from line 38) and 58 (from line 55) by parsing the markdown tables; HTTP 200 on all four raw URLs

*Note.* the parts of this checker that are machine-checkable by a reader all run: the status line, the two counts and the 75% arithmetic. The rest of it -- CI reruns the approved tools on each pull request, two review-committee members approve, a reader judges whether the proof method covers multi-threaded executions -- is a repository process, not a program a third party can execute, and no pull request exists to re-run it against while the status is Open. Nothing in the entry's artifact list is missing or misaddressed.

### CODE-04 — `blocked-here` · decided by a person

*Artifacts.* seL4/l4v master (70 MB shallow clone); Isabelle2025-2 (pinned in seL4/verification-manifest default.xml); isabelle.in.tum.de contrib components; seL4/seL4 configs/include/AARCH64_verified_include.cmake (990 bytes, fetched)

*Ran.* git clone --depth 1 https://github.com/seL4/l4v; curl of l4v/docs/setup.md, seL4/website Verification/proofs.html, verification-manifest/default.xml and the AARCH64 verified config; grep -rn --include=*.thy -w sorry over proof/ spec/ lib/; grep for multicore/SMP/KernelMaxNumNodes; curl https://isabelle.in.tum.de/dist/Isabelle2025_linux.tar.gz

*Result.* The proof sources come down fine and one of the checker's three reader steps actually ran: zero occurrences of the word 'sorry' in any .thy file under proof/, spec/ and lib/ at master. The prover does not: isabelle.in.tum.de is refused by the proxy (CONNECT tunnel failed, 403), and that host serves the contrib components that l4v's documented setup pulls ('./isabelle/bin/isabelle components -a ... download contrib components from the Isabelle repository', the Munich repository). The manifest pins Isabelle at refs/tags/Isabelle2025-2 and l4v at 3f1683ca0e020a137c9c9ab3873eaecb0f8fa75f. Even with the prover, the entry itself puts the rebuild at 'hours to days on a large workstation', past this audit's time box.

*Evidence.* isabelle.in.tum.de:443 - connect_rejected, HTTP 403 (network proxy); https://raw.githubusercontent.com/seL4/verification-manifest/master/default.xml pinning <project name="isabelle" revision="refs/tags/Isabelle2025-2"/>; grep for 'sorry' returning 0 lines across proof, spec and lib

*Note.* Not a defect in the entry, but worth recording what the clone shows: l4v master has no multicore refinement session for the checker to rebuild. ROOTS lists spec, proof, tools, camkes, sys-init, lib and docs, and across every .thy and ROOT file the terms 'multicore', 'SMP' and 'KernelMaxNumNodes' appear in exactly two places, spec/abstract/KernelInit_A.thy and docs/plans/other_ideas.md. So today the checker has nothing to run against, which is consistent with the entry's own expected answer of 'no'; it becomes runnable the moment someone publishes candidate sources, and the three reader checks it names are well defined.

### CODE-05 — `runs` · decided by a program

*Artifacts.* anirudhkhatry/CRUST-bench main (cloned); datasets/CRUST_bench.zip (45,365,259 bytes), dataset version 1.0.0; cargo 1.97.0

*Ran.* cloned the repo, unzipped the dataset, counted projects, then ran cargo build and cargo test on one project (RBench/CircularBuffer) after applying the repo's own formatting step from src/check_benchmarks/check_build.py

*Result.* The archive yields CBench with 100 C projects and RBench with 100 Rust interface/test projects; all 100 RBench projects have a Cargo.toml and a src/bin test directory, and the sample Cargo.toml has an empty [dependencies], so the checker's 'no dependency added' comparison is well defined. On RBench/CircularBuffer: cargo build exit 0 after formatting, and cargo test exit 101 panicking at 'not implemented' in src/circular_buffer.rs:41 - exactly what an unfilled skeleton should do. The build-and-test pipeline starts.

*Evidence.* README version badge 'version-1.0.0'; build log at work/batch5/build/code05/build.log and test.log

*Note.* One gap between the Checker and the shipped benchmark: cargo build on an RBench project as it comes out of the zip fails with error[E0583] 'file not found for module circular_buffer', because lib.rs declares 'pub mod circular_buffer;' while the file lives in src/interfaces/. The repo's src/check_benchmarks/check_build.py fixes this by moving src/interfaces/*.rs into src/ and building a copy under datasets/RBench_formatted; the Checker paragraph does not mention this step, so a literal reading of 'a script runs cargo build and cargo test on each published output' fails until a reader finds it in the README. The other half of the Checker - rerunning the published system to confirm the run was automatic - needs OpenAI, Anthropic and Google Cloud API keys per the README and was not attempted.

### CODE-06 — `blocked-here` · decided by a program

*Artifacts.* raw.githubusercontent.com/satcompetition/2024/main/downloads/detailed_results.zip; raw.githubusercontent.com/satcompetition/2024/main/downloads/meta.csv; raw.githubusercontent.com/satcompetition/2024/main/results.html and tracks.html and output.html; the 14 CNF formula files (benchmark-database.de?track=main_2024 and doi:10.5281/zenodo.13379892); drat-trim (github.com/marijnheule/drat-trim)

*Ran.* Fetched results.html, tracks.html, benchmarks.html, output.html, downloads.html, downloads/meta.csv and downloads/detailed_results.zip (all HTTP 200). Unzipped the four per-track CSVs and computed the set of formulas unanswered in all four tracks. Built drat-trim from source and verified a tiny DRAT proof. Probed benchmark-database.de and doi.org.

*Result.* The identification step reproduces exactly: 400 formulas per track; 53 unknown in Main, 30 in Parallel, 33 in Cloud, 49 all-timeout in No-Limits; the intersection is exactly 14, and all 14 appear in meta.csv with an MD5 hash, filename, family and author. The result is robust to how No-Limits is read, which has no result column: Main AND Parallel AND Cloud alone already gives the same 14. The 14 are four scheduling instances (Break_unsat_14_23, _16_27, _18_31, ITC2021_Middle_1), six independent-set (1-ZC-512-K-63/64/65, 1-ZC-1024-K-116/117, 1-ET-512-K-110), two minimum-disagreement-parity (mdp-36-10-unsat, mdp-36-12-unsat), one tseitin (urqh1c5x5...debugged) and one binary-tree-parity (two-trees-1023v). drat-trim compiles and prints 's VERIFIED' on a toy proof. What is blocked is the formulas themselves: benchmark-database.de:443 and doi.org:443 are both connect_rejected, HTTP 403, and zenodo.org likewise, so no .cnf.xz can be fetched and no witness can be substituted or checked.

*Evidence.* Script work/batch6/scripts/sat14.py over dl/code06/unz/*.csv and downloads_meta.csv; meta.csv header is 'hash filename family author' with 32-hex MD5 ids. benchmarks.html and index.html link the instances only via https://benchmark-database.de?track=main_2024 and https://doi.org/10.5281/zenodo.13379892; downloads.html body is literally 'tbd'. The network proxy reported: benchmark-database.de:443, doi.org:443 - connect_rejected, HTTP 403.

*Note.* The entry's one checkable factual claim about artifacts holds: 'The 14 formulas are fixed by hash in the competition's files' is true - downloads/meta.csv pins every one of the 400 instances by MD5, and all 14 of mine are in it. The Sources note that the checkers are named on output.html rather than tracks.html is also accurate: output.html names cake_lpr, GRAT and VeriPB, and links drat-trim. The formula files are hosted at the Global Benchmark Database (benchmark-database.de, whose instance ids are these same MD5 hashes) and mirrored under a Zenodo DOI, both refused here; drat-trim's own site, cs.utexas.edu, is a third blocked host, though its source is on GitHub and I built it. One caveat for whoever runs this with those hosts reachable: the No-Limits track publishes no result column at all, so 'no solver answered it in any of its four tracks' has to be inferred from per-solver timings there, and the entry does not say how - it happens not to matter, because the other three tracks already fix the 14.

### CODE-08 — `blocked-here` · decided by a person

*Artifacts.* enwik9, the 1 GB Wikipedia extract (Mahoney's data page, cs.fit.edu/~mmahoney/compression/textdata.html); the Hutter Prize rules in force, with the time, memory and disk limits (www.hutter1.net/prize/hrules.htm); a published entry to re-run: fx2-cmix README (GitHub) and its archive (drive.google.com)

*Ran.* curl www.hutter1.net/prize/hrules.htm; curl cs.fit.edu/~mmahoney/compression/textdata.html; curl the Google Drive archive link the fx2-cmix README gives; curl the fx2-cmix README from raw.githubusercontent.com

*Result.* www.hutter1.net -> 403 connect_rejected; cs.fit.edu -> 403 connect_rejected; drive.google.com -> 403 connect_rejected. Only the README is reachable (HTTP 200), and it gives the 2024 award's figures: executable S1 441,463 bytes plus self-extracting archive S2 110,351,665 bytes = total S 110,793,128 bytes against previous record L 112,578,322 bytes, with a stated resource profile of RAM 16 GB and HDD 50 GB. So neither the data the output must be compared against, nor the rules whose limits define a valid entry, nor the entry's own archive can be obtained here.

*Evidence.* The network proxy reported: lines naming www.hutter1.net:443, cs.fit.edu:443 and drive.google.com:443 as connect_rejected, HTTP 403; the size table in raw.githubusercontent.com/kaitz/fx2-cmix/main/README.md

*Note.* Asked plainly: the deciding step is a human committee, not anything runnable. The checker's own words are 'the prize committee decides whether an entry kept the limits and is a record: it runs the decompressor on hardware of the class the rules name'. The part a third party can repeat - run the decompressor, compare with enwik9 byte for byte, add the two sizes - is mechanical but needs both refused artifacts plus days of compute (the entry cites 65 hours for the 2024 winner) and 50 GB of disk against the 23 GB free here. And even completed, that repetition establishes a size and a byte-identical restore; it cannot establish 'is a record', which is defined against the set of totals the committee had confirmed before, i.e. against the committee's own history. A claimant's artifacts are obtainable elsewhere (the rules and enwik9 are plain public web resources, the entry is on Google Drive), so the refusals are a container limit; the committee dependence is a property of the entry's checker. One further note: the entry marks source [3], the rules page, '(seen: search)', and its own audit says the hutter1.net rules page was not retrieved, so the document that defines the limits in the question has not been opened in the entry's record either, and it could not be opened here.

### CODE-10 — `blocked-here` · decided by a program

*Artifacts.* RobustBench/robustbench (branch master) library and CIFAR-10 Linf model zoo; RobustBench/robustbench.github.io cifar10/Linf.html leaderboard; model checkpoint Bartoldson2024Adversarial_WRN-94-16 (Google Drive id 1g6o9H1b6vjoBi1USdCBt64C8B8LPiioX); CIFAR-10 test set

*Ran.* fetched the README and cifar10/Linf.html from raw.githubusercontent.com (HTTP 200) and parsed the leaderboard; pip-installed the library from git+https://github.com/RobustBench/robustbench.git (robustbench 1.1, torch 2.16.0, autoattack 0.1) and imported the CIFAR-10 Linf zoo; then called load_model on the rank-1 entry

*Result.* Leaderboard and library both fine; the weights are not. Linf.html parses to 99 ranked rows with both columns the entry distinguishes: rank 1 Bartoldson et al. at 93.68% clean / 73.71% AutoAttack / 73.71% best known, not flagged unreliable, matching the entry's 73.71% threshold exactly; rank 2 MeanSparse shows 75.28% AutoAttack but 73.10% best known and IS flagged 'AA eval. potentially unreliable', which is precisely the case the entry's wording excludes. The zoo registry has 76 CIFAR-10 Linf entries including Bartoldson2024Adversarial_WRN-94-16. load_model then failed: ProxyError on drive.google.com:443, 'Tunnel connection failed: 403 Forbidden (network proxy: no rule or network setting allows this host)'.

*Evidence.* The network proxy reported:: 'drive.google.com:443 - connect_rejected, HTTP 403'; robustbench/utils.py downloads every checkpoint through gdown from docs.google.com/uc?export=download (probed separately, also 403); robustbench/data.py line 127 builds torchvision datasets.CIFAR10(..., download=True), which fetches from www.cs.toronto.edu, also outside the allowlist.

*Note.* Refused hosts: drive.google.com and docs.google.com (every model-zoo checkpoint) and www.cs.toronto.edu (the CIFAR-10 test images). Nothing in the entry is broken - a person elsewhere can get both. Two further obstacles here even with the files: torch reports cuda available: False, and the entry itself budgets hours on one GPU for the largest models. One packaging wrinkle, not the entry's fault: robustbench/loaders.py imports pkg_resources, so the install needs setuptools<81 pinned by hand on a current python.

### CODE-11 — `runs` · decided by a program

*Artifacts.* raw.githubusercontent.com/KellerJordan/modded-nanogpt/master/README.md (rules and World record history table); the same repo's records/track_1_short/2026-08-30_ANVIL2/README.md (record 92 notes); 8 NVIDIA H100 GPUs and the FineWeb validation shards (for the optional rerun)

*Ran.* fetched both pinned raw files at branch master and checked the table row and rules the entry's counts and checker paragraphs rely on

*Result.* README.md fetches (HTTP 200, 54,932 bytes) and contains '## World record history' at line 127 with the row '92 | 0.665 minutes | Sampled softmax over the early stages, full FP8 MLP fwd+bwd, 84.6M-row hashed n-gram table, ANVIL optimizer stack, depth reduction + mixed-width QK attention, full CUDA-graph capture of the training step | 08/30/26 | log(records/track_1_short/2026-08-30_ANVIL2),PR #360 | @DevenPzak' -- record number, time and log path all as the entry states. The record-92 notes fetch at the pinned path (HTTP 200, 28,661 bytes). The Rules section confirms the checker's list: <=3.28 mean val loss with p<0.01 from enough run logs, waived for pure systems speedups; the readability clause at line 245; and the loss-buffer clause at line 246

*Evidence.* README.md:127 '## World record history', :230 record 92 row, :233 '## Rules', :238 the 3.28 / p<0.01 requirement with the systems-speedup waiver, :245 the readability clause

*Note.* the decisive test in the entry -- 'the table is the test' -- is fully checkable and checks out at the pinned branch and date. The optional rerun is blocked here, not by the entry: this container has no NVIDIA GPU at all, let alone 8 H100s, and the FineWeb data the pipeline downloads comes from huggingface.co, which the proxy refuses (connect_rejected, HTTP 403). Official times are on 8 rented H100s by the entry's own wording, so the rerun was never a step a verifier does on their own machine.

### CODE-12 — `broken` · decided by a service

*Artifacts.* ARC Prize 2026 Kaggle competition scoring (kaggle.com/competitions/arc-prize-2026-arc-agi-3); arcprize/docs main: arc-prize-2026.mdx; arcprize/docs main: methodology.mdx

*Ran.* curl of both pinned raw.githubusercontent.com paths; git clone --depth 1 https://github.com/arcprize/docs and read the relocated pages; curl https://www.kaggle.com/competitions

*Result.* The competition the checker scores through is closed, and the entry's own source says so. The documentation states, in the very file the entry pins: 'Submissions for ARC Prize 2026 closed on November 2, 2026. This guide documents that competition's workflow; the local development steps remain useful for experimenting with public games.' No later edition is announced anywhere in the repository. Since the hidden set is not public and, in the entry's words, 'only the organisers can run it', there is at present no way for anyone to obtain a hidden-set score, so the checker cannot be executed by anybody - not merely not here. Separately, both URLs the entry pins return 404 at the paths given: main/arc-prize-2026.mdx and main/methodology.mdx do not exist. The docs were restructured (HEAD c6520163, 'docs-remake', 18 December 2026, the day after the entry's stated read date) and the content now lives at tools/ARC-AGI-3-Kaggle-Starter/arc-prize-2026.mdx, theory/scoring.mdx and community/changelog.mdx. The scoring rule the entry describes is confirmed verbatim in the relocated file - human baseline is the upper of the two middle counts among first-time finishers, level score is the squared ratio capped at 115 percent, game score is a weighted average with weights equal to level numbers, benchmark score is the mean over games - and the 14 April 2026 cap change from 1.0x to 1.15x is in community/changelog.mdx.

*Evidence.* curl main/arc-prize-2026.mdx -> http=404 (14 bytes, '404: Not Found'); curl main/methodology.mdx -> http=404; clone of arcprize/docs showing the two relocated paths; the <Note> block quoted above from tools/ARC-AGI-3-Kaggle-Starter/arc-prize-2026.mdx; kaggle.com:443 - connect_rejected, HTTP 403 (network proxy)

*Note.* The question's parenthesis, 'the 2026 edition or a later one', leaves a door open, and the entry is careful that only the organisers can score - but the checker paragraph is written as though the Kaggle scoring were live ('the submitted notebook is rerun with internet access off and the agent plays the hidden games') and nowhere says that the only edition it names stopped accepting submissions seven weeks before the list was admitted. Until a 2027 edition opens there is nothing to submit to. Two fixes, both cheap: repin the two documentation URLs to their current paths, and say in the checker that the 2026 submission window closed on 2 November 2026 so the record can only move in a future edition. What would settle whether a later edition exists: arcprize.org/competitions/2026 and the Kaggle competition listing, both refused here.

### EARTH-01 — `runs` · decided by a program

*Artifacts.* ss15859/EarthquakeNPP (branch main): Experiments/run_pycsep_tests.py, Experiments/ETAS/output_data_<dataset>/ll_scores.json for all seven datasets, Experiments/out_metrics.csv, Experiments/guide_for_new_models.ipynb, environment.yml; pyCSEP 0.6.3

*Ran.* shallow-cloned the repository (345 MB); confirmed environment.yml pins pycsep=0.6.3 and that 0.6.3 is published on PyPI; pip-installed pycsep==0.6.3 into a clean venv and imported it; read the ETAS baseline log-likelihoods for all seven datasets; ran the named script: python -I Experiments/run_pycsep_tests.py --model ETAS --dataset ComCat --test_day 0

*Result.* Likelihood half runs: all seven output_data_* directories exist with exactly the names the question lists (ComCat_25, SCEDC_20, SCEDC_25, SCEDC_30, SaltonSea_10, SanJac_10, WHITE_06), each holding ll_scores.json with ETAS tll and sll - e.g. ComCat_25 tll 1.4343 / sll -8.6898; SCEDC_20 2.5410 / -7.5342; WHITE_06 2.0211 / -4.2611 - which are precisely the two numbers a claimant must beat. Consistency-test half starts and stops for want of input: pycsep 0.6.3 imports, the region and config build, then FileNotFoundError on '..//ETAS/output_data_ComCat_25/forecasts/CSEP_day_0.csv'. The forecasts/ directory is empty in every dataset; those files are the output of the 10,000-simulation-per-test-day step the entry itself prices at about three machine-years for ETAS.

*Evidence.* PyPI release list for pycsep includes 0.6.3; environment.yml line 178 'pycsep=0.6.3'; find . -name run_pycsep_tests.py -> ./Experiments/run_pycsep_tests.py.

*Note.* Nothing broken; the compute cost is the one the entry already declares. Two frictions worth recording. (1) run_pycsep_tests.py hard-codes argparse choices=['SMASH','ETAS','DSTPP'] for --model, so the checker's 'add the model' step means editing the script, not passing a flag. (2) --dataset choices are the unversioned names and get_dataset_config has branches for ComCat/ComCat_25, SCEDC/SCEDC_20, SaltonSea_10, SanJac_10, WHITE_06 but none for SCEDC_25 or SCEDC_30, which fall through to raise ValueError - harmless here, because the Checker paragraph asks for consistency tests on exactly the five that are supported, but it does mean the seven-dataset likelihood comparison and the five-dataset simulation tests use different code paths.

### EARTH-07 — `blocked-here` · decided by a program

*Artifacts.* github.com/kratzert/lstm_for_pub@master (basin list, NSE code, per-basin benchmark statistics); public CAMELS-US observations (ral.ucar.edu / gdex.ucar.edu) and the updated NLDAS forcings (hydroshare.org)

*Ran.* downloaded the repository from codeload (26.5 MB, HTTP 200); counted data/basin_list.txt; read the NSE definition in analysis/performance_functions.py; recomputed the median of the per-basin NSE in analysis/stats/*.csv, which is the checker's scoring step; then tried the CAMELS hosts the repository's README names

*Result.* data/basin_list.txt holds exactly 531 basins. The median step runs and gives sane values over all 531: pub_lstm 0.6931 (the cross-validated ungauged-basin experiment, matching the ~0.69 prior state of the art the entry cites), global_lstm_static 0.7437 (the gauged ensemble figure the 0.76 end is taken from), global_lstm_no_static 0.6263, benchmark_sacsma_ensemble 0.6447, benchmark_nwm_retrospective 0.5766. ral.ucar.edu:443 and gdex.ucar.edu:443 both refused: connect_rejected, HTTP 403

*Evidence.* wc -l data/basin_list.txt = 531; analysis/performance_functions.py:15 'def nse(df)'; medians computed from analysis/stats/{pub_lstm,global_lstm_static,global_lstm_no_static,benchmark_sacsma_ensemble,benchmark_nwm_retrospective}.csv, n=531 each; curl to the two UCAR hosts returned HTTP 000 with The network proxy reported: connect_rejected

*Note.* everything the checker needs except the raw observations is in hand, and I exercised the scoring step on the authors' own published per-basin scores. The literal first step -- recompute NSE from a claimant's simulated series and the public CAMELS-US observations -- needs the CAMELS archive, which this container cannot reach; a person elsewhere can download it freely. One real friction worth recording, short of a defect: the published fold assignments are not in the repository either. train_pub.sh generates them with 'python3 main.py --n_splits=12 --seed=$seed create_splits' into data/kfold_splits_seed$seed.p, which the repo does not ship, so 'confirm from the code and fold files that no fold was trained on its own test basins' depends on a claimant supplying their fold files, which the entry's counts paragraph does require of them.

### EARTH-08 — `unclear` · decided by a program

*Artifacts.* github.com/jesstierney/lgmDA master (264 MB clone, tag v2.1); lgmDA version2.1/lgmDA_lgm_ATM_annual.nc and version2.1/lgmDA_hol_ATM_annual.nc; Annan et al. 2022 reconstruction code and proxy compilation (cp.copernicus.org)

*Ran.* git clone --depth 1 https://github.com/jesstierney/lgmDA; pip install netCDF4; python3 -I earth08.py version2.1/lgmDA_lgm_ATM_annual.nc version2.1/lgmDA_hol_ATM_annual.nc  (reads 'tas' from both files and takes a cos-latitude-weighted global mean of each, then the difference)

*Result.* The data half runs. The clone succeeded (264 MB) and carries proxyData/, version1.0/, version2.0/ and version2.1/. Reading the v2.1 annual atmosphere files (96x144 grid, variables lat, lon, tas, tas_std, pr, pr_std, icefrac, icefrac_std, d18op, d18op_std): LGM global mean tas 7.433 degC, Late Holocene 13.330 degC, difference -5.897 degC. That sits right next to the published 6.1 degC, the small gap being my plain cos-lat weighting of the posterior mean, so the comparison step of the checker starts and gives a sane number. What does not run is the step the checker actually asks for.

*Evidence.* lgmDA clone file inventory: every tracked file is .nc, .csv, .jpg, .md, LICENSE, .gitignore or one of the two version README PDFs - there is not a single .py, .m, .R, .ipynb or .f90 in the repository; script output pasted above; cp.copernicus.org not reachable from this container

*Note.* The checker says 'rerun the reconstructions' public code and proxy compilations with the priors exchanged', and for neither reconstruction does the entry pin runnable code. For Tierney et al. the pinned repository is explicitly data and results only - 'a public repository containing the data used for ... data assimilation ... as well as the results of the assimilation' - with no assimilation code and no model prior fields, only posterior netCDFs; exchanging priors would need the iCESM/multi-model prior ensembles and the Kalman-filter code, neither of which is there (v2.0/v2.1 also point at a second deposit, doi:10.5281/zenodo.5171432, on a host refused here). For Annan et al. the entry pins only the Climate of the Past PDF, with no repository at all. So the checker names an operation that its own sources do not supply the means for. What would settle it: a pointer to the lgmDA assimilation code and prior ensembles, and to Annan et al.'s code and proxy compilation.

### LAW-01 — `broken` · decided by a program

*Artifacts.* policyengine-us==2.235.2 (pinned by the checker); policyengine-us==2.235.4 (nearest released version, used for the extra step)

*Ran.* pip install policyengine-us==2.235.2 in a fresh venv; then the PyPI JSON release list; then pip install policyengine-us==2.235.4 and the rest of the checker: built the household from age, employment_income and state_code only, computed household_net_income for 2026, raised one adult's employment_income by $1,000 and computed it again

*Result.* ERROR: Could not find a version that satisfies the requirement policyengine-us==2.235.2 ... No matching distribution found. The PyPI index lists 592 releases; in that series only 2.235.0 (2026-12-17T04:53:09Z), 2.235.1 (2026-12-17T06:06:07Z) and 2.235.4 (2026-12-17T16:34:28Z) -- 2.235.2 and 2.235.3 were never published. Everything after the pin works: 2.235.4 installed cleanly and the household step ran in seconds per household. Example household (married couple aged 40 and 38, children aged 5 and 8, state_code CA, adult 1 earning $30,000, adult 2 earning $0): household_net_income 2026 = $50,803.50; after +$1,000 on adult 1 = $50,858.72; change = +$55.22. Two further households for confirmation: single adult 30 with one child aged 4 in TX at $24,000 -> $37,052.85 then $37,555.55 (+$502.70); couple 35/33 with three children in NY at $45,000 -> $61,677.52 then $62,031.42 (+$353.90)

*Evidence.* https://pypi.org/pypi/policyengine-us/json release list, and pip's own 'from versions:' enumeration which jumps 2.235.1 -> 2.235.4

*Note.* only the version pin is broken, not the procedure. The version appears in the project's own CHANGELOG dated 2026-12-17 but was never published to PyPI, so the checker's install command fails for everyone; the rest of the checker runs exactly as written on the nearest released version. The situation dict needs explicit tax_unit, family, spm_unit, household and marital_unit membership (the entry specifies these), and only age, employment_income and state_code were set. The engine tried huggingface.co and osf.io during the run (both refused here) but single-household simulation does not need them and returned normally.

### LAW-03 — `blocked-here` · decided by a program

*Artifacts.* catala 1.3.2 (opam package / git tag); catala-examples master: aides_logement/prologue.catala_fr; CUTECat (arXiv:2410.18212)

*Ran.* apt-get install opam ocaml-nox ninja-build; opam init --bare default https://github.com/ocaml/opam-repository.git; opam switch create sys --packages=ocaml-system; opam install -y catala.1.3.2; curl raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/prologue.catala_fr; git ls-remote --tags CatalaLang/catala

*Result.* The program and the compiler version are both real and the install gets most of the way, then dies on dependency hosts this container cannot reach. prologue.catala_fr fetched (52,838 bytes); tag 1.3.2 exists in CatalaLang/catala (80db71ed...); catala.opam on master says version "1.3.2"; catala-examples clone has the full aides_logement directory (Aides_logement.catala_fr, code_construction_*, code_securite_sociale.catala_fr, prologue.catala_fr, tests/). opam resolved the plan and retrieved catala.1.3.2 itself (its source is the GitHub release tarball, md5 4f8ba5a733ebdb5c115241162f618d6e, which matched), but 11 transitive dependencies could not be fetched: astring 0.8.5, cmdliner 2.1.2, fmt 0.11.0, ptime 1.2.0, topkg 1.1.1, uucp 18.0.0, uutf 1.0.4 (all on erratique.ch) and menhir / menhirLib / menhirCST / menhirSdk 20250912 (gitlab.inria.fr). opam.ocaml.org, the fallback source cache, is refused as well. So no catala binary, and the first interpretation of a scope never starts.

*Evidence.* opam install log lines '[ERROR] Failed to get sources of <pkg>: Curl failed' for the 11 packages; network proxy: erratique.ch:443 x11, gitlab.inria.fr:443 x8, opam.ocaml.org:443 - all connect_rejected, HTTP 403

*Note.* Not a defect in the entry: with an open network the install is routine (all of these are standard opam packages). Two things a runner should know. First, the Catala 1.3.2 release tarball contains no concolic engine - grep for 'concolic' or 'cutecat' over the extracted source returns nothing, and compiler/driver.ml exposes 'interpret' and 'typecheck' only - so the 'no' side runs on the released interpreter while the 'yes/partial' side's tool lives elsewhere. Second, CUTECat is public but only as branches of the same repository: refs/heads/cutecat-rebase and refs/heads/cutecat-refacto in CatalaLang/catala. The checker says 'a second party reruns the published tool' without saying which commit, so a rerun would be against an unpinned branch.

### LAW-04 — `blocked-here` · decided by a program

*Artifacts.* catala-examples master aides_logement/arrete_2019-09-27.catala_fr (obtained, 210,716 bytes); the Catala interpreter (opam package catala, latest 1.3.2); the 'named static analyser' of source [1] (arXiv:2403.08935)

*Ran.* fetched the pinned .catala_fr file and cloned catala-examples and the Catala compiler; bootstrapped opam 2.1.5 against github.com/ocaml/opam-repository with an ocaml-system 4.14.1 switch; opam install --dry-run catala resolved cleanly to catala.1.3.2; then the real opam install -y catala

*Result.* The pinned source file is there and the solver resolves catala 1.3.2, but the real install cannot fetch 11 dependency tarballs: astring, cmdliner, fmt, ptime, topkg, uucp, uutf from erratique.ch and menhir/menhirCST/menhirLib/menhirSdk from gitlab.inria.fr, both refused by the proxy (HTTP 403 connect_rejected). opam reports '[ERROR] Failed to get sources of <pkg>: Curl failed' for each. So no interpreter here; a person elsewhere installs it with one opam command.

*Evidence.* opam show -f url.src: astring.0.8.5 -> https://erratique.ch/software/astring/releases/astring-0.8.5.tbz ; menhir.20250912 -> https://gitlab.inria.fr/fpottier/menhir/-/archive/20250912/archive.tar.gz ; The network proxy reported: connect_rejected HTTP 403 for erratique.ch:443 and gitlab.inria.fr:443; log at work/batch5/catala_install.log

*Note.* Two problems in the Checker itself, found by reading the compiler rather than running it. (1) The rounding mode is not a run-time option. In the compiler it is a per-scope SOURCE declaration (compiler/desugared/ast.ml 'DateRounding of variation_typ'; compiler/dcalc/from_scopelang.ml lines 571-580 map it to RoundUp / RoundDown, with 'None -> AbortOnRound' as the default), and there is no --round-style CLI flag anywhere in the compiler or catala_utils/cli.ml. The Checker's 'run the Catala interpreter on the input with the date-rounding rule of every scope set to round up, then with every one set to round down' therefore means editing all ~20 aides_logement scope declarations twice and recompiling, not flipping a switch. (2) aides_logement declares no date_rounding at all in any file, so as published the program aborts on any ambiguous month/year rounding rather than producing two comparable traces. Separately the 'named static analyser' is never pinned to a retrievable artifact: the entry's sources cite only the paper, and the Catala tree contains no such analysis (no match for 'mopsa' and no date-ambiguity pass).

### LAW-06 — `blocked-here` · decided by a person

*Artifacts.* eCFR bulk XML as of 17 December 2026 (govinfo.gov / ecfr.gov); United States Code XML release point current on that date (uscode.house.gov); raw.githubusercontent.com/usgpo/bulk-data/main/ECFR-XML-User-Guide.md; raw.githubusercontent.com/usgpo/uslm/main/USLM-User-Guide.md

*Ran.* curl https://www.govinfo.gov/bulkdata/ECFR ; curl https://www.ecfr.gov/api/versioner/v1/titles.json ; curl https://uscode.house.gov/download/download.shtml ; fetched and grepped both GPO user guides

*Result.* All three government data hosts refused by the proxy: www.govinfo.gov:443, www.ecfr.gov:443 and uscode.house.gov:443 all connect_rejected, HTTP 403. Neither XML edition can be downloaded here, so the two parsers cannot be run. The two user guides, which are on raw.githubusercontent.com, were fetched (98,792 and 85,822 bytes) and do confirm the schema facts the checker depends on: the eCFR XML User Guide documents the AUTH element at section 3.8 with worked examples, and the USLM User Guide section 7.4 lists the @status values, which include both 'repealed' and 'omitted' (and also 'renumbered' and 'transferred', the statuses the entry excludes).

*Evidence.* The network proxy reported: www.govinfo.gov:443, www.ecfr.gov:443, uscode.house.gov:443 - connect_rejected, HTTP 403. ECFR-XML-User-Guide.md line 434 '## 3.8. AUTH'; USLM-User-Guide.md line 570 'Statuses in USLM include proposed, withdrawn, cancelled, pending, operational, suspended, renumbered, repealed, expired, terminated, hadItsEffect, omitted, notAdopted, transferred, redesignated, reserved, vacant, crossReference, and unknown.'

*Note.* Not a defect in the entry: both named elements exist in the published schemas, and both bulk sources are ordinary public government downloads that anyone outside this network can take. The one soft spot is that neither the Checker nor the Sources pins a locator for either bulk edition - no release-point date, no bulkdata URL, no volume - so 'the Code's XML release point current on that date' has to be resolved by the checker. Size is also unknown from here: the full eCFR bulk XML across all 50 titles is on the order of a few GB uncompressed, which is within this container's disk had the host been reachable.

### LAW-07 — `blocked-here` · decided by a person

*Artifacts.* the text of the sections of the United States Code at the release point current on 17 December 2026 (uscode.house.gov, OLRC); no program, package or data file is named by this checker

*Ran.* curl the OLRC release-point archive on uscode.house.gov; curl a USCODE section page on the GPO's www.govinfo.gov as the other official publisher of the same text

*Result.* uscode.house.gov -> 403 connect_rejected; www.govinfo.gov -> 403 connect_rejected. No official source of the pinned text is reachable from this container.

*Evidence.* The network proxy reported: lines naming uscode.house.gov:443 and www.govinfo.gov:443 as connect_rejected, HTTP 403

*Note.* Nothing in this checker is executable in principle, which is worth separating from the host refusal. The per-row check is 'a reader with legal training ... opening the two cited units', i.e. human judgment on whether a unit states forbidden conduct and whether another sets a penalty for it; the completeness criterion is two independent teams building tables and publishing a reconciliation of every row found by only one. One party cannot exercise the second-team condition at all, and no amount of compute substitutes for it. The text itself is a free public resource elsewhere, so the refusal here is a container limit and not an entry defect.

### LAW-08 — `runs` · decided by a program

*Artifacts.* column-tax/tax-calc-bench (branch main), its scorer, harness, ty25 prompt, 50 ty25 test cases with expected output.xml, and the saved model outputs under tax_calc_bench/ty25/results

*Ran.* downloaded the repository via codeload (40,112,340 bytes); installed its six declared dependencies plus the package itself into a python 3.13 venv; ran the checker's own command from the repository root: python -I -m tax_calc_bench.main --quick-eval --tax-year ty25

*Result.* exit 0 in about three minutes; 2,137 lines of output ending in the SUMMARY TABLE with the columns the entry's scoring rung names - 'Correct Returns (strict)', 'Correct Returns (lenient)', 'Correct (by line)', 'Correct (by line, lenient)', 'Tests Run', 'Cost/Return'. Top rows: gemini-4-neon ultrathink+web-search 94.87% strict on 39x1/50; gemini-4-neon high 91.84% on 49x1/50; claude-opus-5-6 ultrathink 88.00% strict on 50x1/50; claude-fable-5-2 high 86.00% on 50x1/50. No row at 100%.

*Evidence.* tax_calc_bench/ty25/test_data holds exactly 50 case directories, each with input/ and output.xml; tax_calc_bench/ty25/results holds 50 matching directories of saved outputs across anthropic/openai/gemini/meta/fireworks_ai/xai.

*Note.* Cleanest checker in the batch: read-only, no API key, no network, minutes on a laptop, and it rescores the maintainers' own saved outputs. Two conditions of the entry are not enforced by the scorer and are left to a reader: the 'Tests Run' column shows the 50-case rule is checkable but not applied (the 94.87% leader attempted 39 of 50, which the entry scores as nothing), and the search rule needs the saved query logs read by hand, exactly as the Checker paragraph says. The repository ships a CANARY.txt, consistent with the entry's contamination clause.

### LAW-09 — `blocked-here` · decided by a program

*Artifacts.* SARA / SARA v2 dataset archives: https://nlp.jhu.edu/law/sara/sara.tar.gz and https://nlp.jhu.edu/law/sara_v2/sara_v2.tar.gz (cases, nine statute sections and the answer file); github.com/SgfdDttt/sara_v2@main and github.com/SgfdDttt/SARA@master (code only)

*Ran.* downloaded both SARA code repositories from codeload (HTTP 200) and searched them for the cases and the answer file; then tried the dataset host named by the repositories' own scripts/get_data.sh

*Result.* neither repository contains the dataset: sara_v2's README says 'The data is hosted on NLLP@JHU ... Look for "SARA v2"', scripts/get_data.sh wgets nlp.jhu.edu, and the v1 repo's dataset/ folder holds only word2vec.txt. nlp.jhu.edu:443 refused: connect_rejected, HTTP 403. arxiv.org:443 likewise refused, so source [1] (arXiv:2508.21051) could not be opened to confirm its scoring harness

*Evidence.* sara_v2-main/scripts/get_data.sh lines 'wget https://nlp.jhu.edu/law/sara/sara.tar.gz' and 'wget https://nlp.jhu.edu/law/sara_v2/sara_v2.tar.gz'; curl to https://nlp.jhu.edu/law/ returned HTTP 000 with The network proxy reported: connect_rejected

*Note.* the dataset plainly exists and is public (three cited papers use it, and the repositories' own fetch script names the URL), so this is this container's network policy, not a defect in the entry. The comparison the checker describes -- exact match after rounding to the nearest dollar against the answer file -- is trivial once the archive is in hand; I could not take even the first step because the archive is the only artifact that carries the 100 cases. The checker's other input, 'the submitted code', is a claimant artifact that does not exist yet by construction.

### LAW-10 — `runs` · decided by a program

*Artifacts.* vrdi/shortbursts-gingles master: state_experiments/seeds/LA_house_seed_04.json; vrdi/shortbursts-gingles master: state_experiments/state_block_group_graphs/BG_LA.json; vrdi/shortbursts-gingles master: state_experiments/sb_runs.py; Census Bureau 2010 block-group shapefile for Louisiana (www2.census.gov)

*Ran.* git clone --depth 1 https://github.com/vrdi/shortbursts-gingles; python3 -I check_law10.py BG_LA.json LA_house_seed_04.json  (loads the dual graph and the pinned 105-district assignment, BFS-checks each district's connectivity over shared-boundary edges, checks each district's TOTPOP against +/-4.5 percent of one 105th of the state total, and counts districts with BVAP/VAP above one half)

*Result.* The whole checker ran in about a second and the numbers are sane. 3,471 block groups, all 3,471 assigned, 105 districts labelled 0..104. State TOTPOP 4,533,372, ideal 43,174.97, band [41,232.1, 45,117.8]. Districts outside the population band: 0. Disconnected districts: 0. Districts with BVAP/VAP > 0.5: 13 (top shares 0.874, 0.852, 0.848, 0.738, 0.734, 0.630, 0.609, 0.584, 0.571, 0.548, 0.514, 0.510). 13 is the expected magnitude for a recursive-tree seed rather than an optimised plan - the paper's short-bursts maximum is 33 - so the pipeline is doing the right arithmetic on the right file.

*Evidence.* sb_runs.py lines: num_h_districts['LA']=105, POP_COL='TOTPOP', EPS=0.045, updaters Tally('VAP') and Tally('BVAP'); BG_LA.json node attributes include TOTPOP, VAP, BVAP and a 3,471-entry adjacency list; script output pasted above

*Note.* www2.census.gov is refused by this container, so the Census shapefile named in the checker could not be downloaded - but it is not needed: the repository the entry also pins ships the block-group dual graph with the 2010 counts (TOTPOP, VAP, BVAP) and the shared-boundary adjacency already built, and that is exactly what the authors' own sb_runs.py reads. One ambiguity for whoever scores an answer: the graph's column is called BVAP and the repository nowhere states whether it is non-Hispanic Black voting-age population or any-part Black; the node records carry both BVAP and NH_BLACK, and the question's definition is non-Hispanic, so a submitted assignment should say which column it counted.

### LAW-12 — `blocked-here` · decided by a program

*Artifacts.* openfisca-france==177.1.9 on PyPI (obtained and run); MLanguage/mlang master (obtained, 66f6b37308c0dfeb3bb24c8af7952a522452a1af, 16 Jan 2026); the M sources it pins: ir-calcul submodule at gitlab.adullact.net/dgfip/ir-calcul.git (refused)

*Ran.* pip install openfisca-france==177.1.9 in a fresh venv, then a simulation for one of the enumerated households (single filer, born 1980, salaire_imposable 30,000 EUR, income year 2021); cloned mlang master and read .gitmodules, Makefile, makefiles/mlang.mk and makefiles/variables.mk; tried the ir-calcul host and looked for a GitHub mirror

*Result.* OpenFisca half runs: version 177.1.9 installed with openfisca-core 46.1.1 and returned ip_net = iai = 2022 EUR (irpp_economique -2022) for that household in seconds. Mlang half cannot start: the pinned M sources come from the ir-calcul git submodule at gitlab.adullact.net, refused with HTTP 403 connect_rejected, the checked-out ir-calcul/ directory is empty, and no GitHub mirror exists (git ls-remote on MLanguage/ir-calcul and DGFiP/ir-calcul both fail).

*Evidence.* pip: 'Successfully installed ... openfisca-france-177.1.9'; The network proxy reported: connect_rejected HTTP 403 for gitlab.adullact.net:443; .gitmodules url = https://gitlab.adullact.net/dgfip/ir-calcul.git

*Note.* Two things a replicator should know. (1) mlang's second submodule, mlang-deps, points at https://forge.dgfip.finances.rie.gouv.fr/... - a host on the French State's internal network (RIE), unreachable from the public internet by anyone, not just here; the top-level Makefile -includes two makefiles from it, which is tolerated because the includes are prefixed with '-', but anything in them is simply unavailable outside DGFiP. (2) The entry pins 'the administration's M sources for 2021 income' without saying which campaign directory that is. makefiles/variables.mk selects by campaign YEAR with different layouts per year (2018-2021 -> ir-calcul/sources<YEAR>*, 2022-2023 -> ir-calcul/sources<YEAR>* plus m_ext overrides, 2024-2025 -> ir-calcul/M_SVN/<YEAR>/code_m), and under DGFiP convention 2021 income is the 2022 campaign, so two readers can easily run different sources and get different lists.

### LAW-13 — `blocked-here` · decided by a person

*Artifacts.* consolidated Legifrance text of the arrete of 27 September 2019 in force on 17 December 2026 (Articles 7, 8, 16); Articles D. 823-16 and D. 823-18 of the Code de la construction et de l'habitation (Legifrance); raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/prologue.catala_fr; raw.githubusercontent.com/CatalaLang/catala-examples/master/aides_logement/arrete_2019-09-27.catala_fr

*Ran.* curl https://www.legifrance.gouv.fr/ ; fetched both Catala source files (HTTP 200, 52,838 and 210,716 bytes) and grepped them for chambre/colocation and for Articles 7, 8 and 16

*Result.* www.legifrance.gouv.fr:443 - connect_rejected, HTTP 403, so the consolidated text in force on 17 December 2026 and the two CCH articles cannot be opened here; the CCH is not in the catala-examples aides_logement folder either (three plausible filenames all 404). The Catala copy of the order was obtained and does carry Articles 7 (LEGIARTI000052233874), 8 (LEGIARTI000052233869) and 16 (LEGIARTI000052233845) with per-article applicability notes reading 'applicables aux prestations dues a compter du 1er octobre 2025'. The prologue contains exactly the comment the entry cites.

*Evidence.* prologue.catala_fr lines 596-601: '# Lors d'un entretien le 23/05/2022 avec DGALN/DHUP/FE4, nous avons / # demande quel bareme special avait priorite entre celui du logement / # chambre et de la colocation. Il nous a ete repondu que la situation / # d'un logement chambre partage en colocation n'avait pas ete considere. / # Aussi, nous supposons que ce cas n'arrive pas via cette assertion ci- / # dessous.' followed by 'assertion non (logement_est_chambre et colocation)'. The network proxy reported: www.legifrance.gouv.fr:443 - connect_rejected, HTTP 403.

*Note.* Blocked on the host, not a defect. Two notes for whoever runs it with Legifrance reachable. (1) The Catala file is a third-party transcription, not the official consolidated text, but it does carry LEGIARTI identifiers for each article, so a checker with Legifrance can resolve each one directly; its stated applicability date (1 October 2025) matches the entry and leaves the September 2026 amendment the Vetting note flags unverified, which is precisely what the consolidated text would settle. (2) The Checker is a human reading task with no machine artifact and, more to the point, it presupposes something to read: it says a trained reader 'reads the cited provision next to Articles 7, 8 and 16' - with no claimant and no cited provision there is nothing for the first step to open, so 'runs' is not demonstrable on an open question, only on a submitted answer. The 'No' side (a ministry or CAF statement that no text decides it) is given no locator at all.

### MATTER-10 — `runs` · decided by a program

*Artifacts.* github.com/zhendongli2008/Active-space-model-for-FeMoco master -> FCIDUMP.zip -> FCIDUMP (128,128,348 bytes, 4,285,132 lines)

*Ran.* fetched the master tarball from codeload.github.com, unzipped FCIDUMP.zip and parsed the FCIDUMP with a small program (python3 -I), counting integrals and checking index ranges

*Result.* Header reads ' &FCI NORB=  76,NELEC=113,MS2=3,' with ORBSYM all 1 and ISYM=1 - exactly the 76-orbital, 113-electron model, and MS2=3 is precisely the 58-up/55-down sector the question names. Parsed in 4.7 s: 4,282,201 two-electron and 2,926 one-electron integrals, core energy -21021.2140122 hartree on the final 0 0 0 0 line, maximum orbital index 76, zero malformed lines. The repository README also carries the full geometry.

*Evidence.* work/batch5/dl/femoco/fcidump/FCIDUMP header and the parse output above; tarball 166,139,739 bytes from codeload.github.com/zhendongli2008/Active-space-model-for-FeMoco/tar.gz/refs/heads/master

*Note.* Direct answer to the question put to this batch: the model specification is published in a machine-readable form, not merely described in a paper - a standard FCIDUMP any quantum-chemistry code reads, whose header pins orbital count, electron count and spin sector. What the checker cannot pin is everything after that: the entry itself admits 'No packaged checker exists; submitters publish files and scripts', so neither the upper-end energy recomputation nor the SDP dual-matrix rebuild has a fixed artifact to run, and the entry quotes up to 317,440 core hours for one sweep of the largest matrix product states, far beyond one machine. The checker's input exists and loads; its two verification halves are per-submission.

### MATTER-11 — `blocked-here` · decided by a program

*Artifacts.* the L7 benchmark geometry labelled C2C2PD (parallel-displaced coronene dimer); arXiv:2407.01442; arXiv:2602.04723; arXiv:2508.17937; arXiv:2611.06600

*Ran.* curl http://www.begdb.org/ (the canonical host for the L7 geometries); curl https://arxiv.org/abs/... ; one web search for a machine-readable C2C2PD geometry

*Result.* No reachable machine-readable geometry. www.begdb.org does not resolve from this container ('Could not resolve host'), and arxiv.org:443 is connect_rejected, HTTP 403, so none of the four cited papers or their supplements can be opened either. The search confirmed the artifact exists and is shared - papers using L7 state that 'geometries from the original reference have been utilized as-is', the original reference being Sedlak, Pulay, Hobza and coworkers - but surfaced no reachable xyz file.

*Evidence.* curl: (6) Could not resolve host: www.begdb.org ; The network proxy reported: arxiv.org:443 - connect_rejected, HTTP 403.

*Note.* The computation could be pointed at a machine-readable input in principle - a fixed-geometry Cartesian coordinate set is exactly what every cited paper consumes, and all four papers treat 'the C2C2PD geometry' as a shared object - but the ENTRY does not pin it. All four Sources are arXiv preprints reporting energies; none is the L7 set's defining paper, none is a geometry file, and there is no URL, DOI, hash, atom count or file name for the geometry anywhere in the Question, Counts or Checker. So the Checker's phrase 'a computation on the public geometry with published inputs' names an artifact the entry never locates, and a checker must first identify the L7 source paper and its supplement himself. That is a precision gap rather than a `broken` artifact: the geometry plainly exists and is in routine use. Separately, the Checker itself concedes the verification run 'needs a supercomputer allocation', so even with the geometry the first real step is not a ten-minute operation; the only part a reader could do cheaply is the stated audit of each paper's error budget, which needs the papers.

### MATTER-13 — `blocked-here` · decided by a program

*Artifacts.* matbench Python package version 0.6 (PyPI); matbench_expt_gap dataset, 4,604 entries (ml.materialsproject.org/projects/matbench_expt_gap.json.gz); the XStack submission record and the per-task leaderboard (GitHub, main)

*Ran.* pip install matbench==0.6 on Python 3.11, 3.10 and 3.9; then imported matbench, built MatbenchBenchmark(autoload=False, subset=['matbench_expt_gap']), read its packaged metadata, and called task.load()

*Result.* matbench 0.6 is on PyPI (releases 0.2-0.6) and installs, but only on Python <=3.9: it pins scipy==1.7.3, which requires Python <3.11, and scikit-learn==1.0.1, which has no 3.10 wheel and whose sdist fails to build on current setuptools (ModuleNotFoundError: distutils.msvccompiler). spglib also had to be pinned back to 2.0.2, because matminer 0.7.4 leaves it unpinned and 2.7.0 imports numpy._typing, absent from the numpy<1.23 that scipy 1.7.3 forces. With that done the benchmark initializes and reports, from its packaged metadata, n_samples 4604, target 'gap expt', input_type 'composition' and the five fixed folds [0, 1, 2, 3, 4]. task.load() then fails: 403 for ml.materialsproject.org. The leaderboard and submission files are reachable: XStack 0.2773 is top of the per-task table, info.json 10,921 B, results.json.gz 211,748 B.

*Evidence.* ProxyError: HTTPSConnectionPool(host='ml.materialsproject.org', port=443) ... 'Tunnel connection failed: 403 Forbidden (network proxy: no rule or network setting allows this host)' from inside matminer's fetcher; pip's 'ERROR: Could not find a version that satisfies the requirement scipy==1.7.3' on 3.11; matbench's own log line 'Initialized benchmark matbench_v0.1 with 1 tasks'

*Note.* The package half of the checker demonstrably runs and does hold the five fixed folds, as the entry says; the only hard blocker is the dataset host, which this container refuses, so a person elsewhere can do the whole thing. Not an entry defect. Two things a future re-runner should know: the claim that 'anyone can rescore a submission in minutes' presumes a Python 3.9-era environment, since matbench 0.6's pins exclude 3.10 and later; and rescoring needs the dataset even when the submitted predictions are in hand, because the ground truth comes from the task data, not from the results file.

### MIND-01 — `runs` · decided by a program

*Artifacts.* github.com/Nondairy-Creamer/Creamer_LDS_2024 -> now Creamer_LDS_2026 (redirects), branch main: quick_start_examples/predict_stams.py, models/{connectome_constrained,fully_connected,shuffled_constrained}.pkl, data/{measured_stams,measured_corr}.pkl; osf.io/e2syt (atlas recordings, needed only for refitting)

*Ran.* downloaded the repository from codeload (HTTP 200, 70 MB unpacked); installed numpy, scipy, matplotlib and mpi4py in a fresh venv; ran quick_start_examples/predict_stams.py unmodified under a headless backend; separately loaded the three released models and the stored measurements and computed the denominator of the entry's relative score with the repository's own metrics.nan_corr

*Result.* everything the checker names is in the repository and loads: all three released models (dynamics_weights 154x154, dynamics_lags 1, sample_rate 2) and both measured maps (train and test, 154x154). The denominator of the relative score -- the correlation between the maps measured in training and in held-out recordings, diagonal removed -- computes in 2.8 s: 0.1734 for the STAMs and 0.3575 for the correlation maps, exactly the quantity the counts paragraph defines. The script's own STAM recomputation is CPU-bound and did not finish inside my time box: one model.sample call over 60 time steps takes 2.81 s and calculate_irfs makes one per neuron, so 154 neurons x 3 models is about 22 minutes of pure numpy at best; the unmodified script was still running when a 40-minute cap stopped it

*Evidence.* models/connectome_constrained.pkl etc. present at 20,103,437 bytes each; data/measured_stams.pkl and measured_corr.pkl present; lgssm_utilities.py:163-180 calculate_irfs loops model.sample over dynamics_dim; timing probe: 'one model.sample call (60 time steps): 2.81s'

*Note.* verdict runs on what matters: the released models, the stored measurements and the script are all public and load, and the score's denominator reproduces. Three things a verifier should be told. The repository has been renamed Creamer_LDS_2024 -> Creamer_LDS_2026, so the entry's URL works only through GitHub's rename redirect. mpi4py is a hard import for unpickling the models (ssm_classes imports inference_utilities which imports mpi4py), it needs an MPI runtime, and this image has no libopenmpi package available to apt, so I had to take one from PyPI -- a person following the README's apt instruction on a normal Ubuntu box has no such trouble. And 'Minutes' in the checker is optimistic: the recomputation is tens of minutes of single-core numpy, and predict_stams.py only draws figures, printing no numbers, so the score has to be read off a plot or pulled out of the script's variables. osf.io is refused by this container but is needed only for the refitting step, which the entry itself prices at about 40 desktop-hours per fit.

### MIND-05 — `unclear` · decided by a service

*Artifacts.* pnpl (PyPI) - installed 0.2.0; pnpl 0.0.8 wheel (the 2025-competition era); EvalAI scoring server (eval.ai); LibriBrain holdout on huggingface.co

*Ran.* pip install pnpl (got 0.2.0); grep -ri 'eval.ai|evalai' over github.com/neural-processing-lab/pnpl HEAD; pip download pnpl==0.0.8 and listed its modules; huggingface_hub.hf_hub_download on pnpl/LibriBrain2025; curl https://eval.ai/api/challenges/challenge/

*Result.* pnpl installs cleanly from PyPI (0.2.0, 12 releases 0.0.1 .. 0.2.0). But the library no longer contains the route the checker names. (1) The string 'EvalAI' does not occur anywhere in the pnpl repository at HEAD (33aff3f, 30 Sep 2026) - zero hits outside the built docs. (2) pnpl.competition is now the *2026* competition: holdout from the HF dataset pnpl/LibriBrain-Competition-2026, tracks 'deep'/'broad' (not Standard/Extended), upload via submit_to_kaggle, and the metric is Top-10 Balanced Accuracy over a 50-word vocabulary - not 39-class phoneme F1-macro. (3) The 2025 submission writer generate_submission_in_csv(task='phoneme'), which exists in pnpl 0.0.8 at pnpl/datasets/libribrain2025/competition_holdout_dataset.py, has been removed from 0.2.0 (grep: 0 hits); 0.2.0 keeps only libribrain2025/evaluate_submission.py, a local scorer that needs a labels CSV the organisers hold. (4) The holdout itself cannot be fetched here: hf_hub_download raised ProxyError 403 Forbidden on huggingface.co. (5) eval.ai is refused by the proxy, so the server's state cannot be checked from here.

*Evidence.* pip show pnpl -> 0.2.0; https://pypi.org/pypi/pnpl/json release list; grep -ri 'eval[ _.-]*ai' over the pnpl clone -> no hits; docs/competition.md title 'Competition submissions (PNPL 2026)'; pnpl/competition/holdout.py HOLDOUT_REPO='pnpl/LibriBrain-Competition-2026'; zipfile listing of pnpl-0.0.8-py3-none-any.whl showing competition_holdout_dataset.py; huggingface.co:443 and eval.ai:443 - connect_rejected, HTTP 403 (network proxy)

*Note.* The entry does flag the risk - 'If that server no longer accepts files, only the organisers ... can score one. Whether the server was still open on 2026-12-17 was not confirmed' - so the dependency is acknowledged rather than hidden. The part it does not acknowledge is that the pinned library has moved on: the checker's first clause, 'predictions for the holdout are written to a file with the competition's Python library (pnpl)', fails on the current release, and a runner would have to pin an old pnpl (<= 0.1.x) that the entry does not name. What would settle the rest: the EvalAI challenge page for the 2025 PNPL phoneme track, and the organisers' PMLR v276 retrospective for the final Standard-track figures.

### MIND-09 — `blocked-here` · decided by a program

*Artifacts.* github.com/babylm/evaluation-pipeline-2025 (obtained, frozen at bf55c1131e53654c2a87418f5629c26959acd710, 17 Aug 2025); evaluation_data/full_eval/blimp_filtered from osf.io/ryjfm (refused); released Strict-Small weights from huggingface.co (refused)

*Ran.* git clone of the pinned repo; pip install -r requirements.txt into a fresh venv (torch 2.7.0, transformers 4.51.3, datasets 3.6.0); python -m evaluation_pipeline.sentence_zero_shot.run --help; then a real scoring run: 1,000 genuine BLiMP minimal pairs fetched from raw.githubusercontent.com/alexwarstadt/blimp/master/data/anaphor_gender_agreement.jsonl, scored against a locally built 187k-parameter random GPT-2 (local tokenizer, no HF download), --backend causal --task blimp

*Result.* The pinned 2025 pipeline installs and its BLiMP scorer runs: it printed '### AVERAGE ACCURACY 57.10' and wrote predictions.json plus best_temperature_report.txt - a sane near-chance figure for random weights, confirming the metric is the share of pairs where the grammatical sentence gets the higher probability. What cannot be obtained here: the pipeline's own evaluation_data (README line 105 says to download it from osf.io/ryjfm) and any released weights (huggingface.co), both refused with HTTP 403 connect_rejected.

*Evidence.* clone HEAD bf55c1131e53654c2a87418f5629c26959acd710 dated 17 Aug 2025; The network proxy reported: connect_rejected HTTP 403 for osf.io:443, files.osf.io:443, huggingface.co:443; run log at work/batch5/run/mind09/run.log

*Note.* The pinned pipeline has NOT been superseded, despite the 2026 BabyLM edition the entry's vetting note worried about: editions are year-pinned repositories, babylm/evaluation-pipeline-2025 is frozen at Aug 2025 and still serves, babylm/evaluation-pipeline-2024 still returns 200, and babylm/evaluation-pipeline-2026 returns 404. So the 2025-rules pipeline is a stable artifact; only its data (OSF) and the weights (HuggingFace) are behind hosts this container is refused.

### MIND-10 — `blocked-here` · decided by a program

*Artifacts.* the organisers' Codabench post-challenge leaderboard for the Algonauts 2025 out-of-distribution films; arXiv:2501.00504

*Ran.* curl https://www.codabench.org/ ; curl https://arxiv.org/abs/2501.00504 ; one web search for the post-challenge phase's status

*Result.* www.codabench.org:443 - connect_rejected, HTTP 403 (this container's network settings do not allow this host). arxiv.org:443 likewise refused, so source [1]'s description of the post-challenge phase cannot be reread here. The web search confirmed the challenge used Codabench and that the out-of-distribution leaderboard was published with TRIBE first, but found nothing stating whether the post-challenge phase still accepts submissions.

*Evidence.* The network proxy reported: www.codabench.org:443 - connect_rejected, HTTP 403; arxiv.org:443 - connect_rejected, HTTP 403.

*Note.* The checker is a single upload to a server this container cannot reach, so it is blocked-here rather than broken; but note two things a checker starting from the entry's own text would hit. First, the entry gives no Codabench competition ID or URL anywhere in Checker or Sources - only 'the organisers' Codabench server' - so the leaderboard must be located from the paper. Second, the entry's only evidence that the post-challenge phase is open is a claim inside source [1] ('described as indefinite'); if that phase has since closed the checker would be unrunnable by anyone, and that is exactly what I could not verify from here. Confirming the post-challenge OOD phase is still accepting submissions would settle blocked-here vs broken.

### MIND-13 — `runs` · decided by a program

*Artifacts.* modelvshuman toolbox version 0.1 (bethgelab/model-vs-human, master; setup.cfg version = 0.1, modelvshuman/version.py __version__ = '0.1'); the toolbox's stored human trials, raw-data/, 17 experiment directories; the 17 OOD image sets, GitHub release v0.1

*Ran.* codeload tarball of the repo (17,009,722 bytes); confirmed the pinned version and that raw-data holds exactly 17 experiments; then ran the toolbox's own ErrorConsistency.analysis() over every pair of human observers in every experiment, loading the trials with the toolbox's own read_all_csv_files_from_directory() and get_short_imagename() (its __init__ imports the torch/tensorflow model zoo, so those model-side submodules were stubbed in sys.modules; the analysis and loader code that ran is unmodified)

*Result.* modelvshuman version 0.1; 17 of 17 experiments scored, 221 human pairs, no failures. Per-experiment mean human-to-human error consistency ranged 0.3184 (edge) to 0.6421 (eidolonII); mean over the 17 experiments 0.5176. The image sets are present on the pinned release: colour.tar.gz 70,996,892 B, cue-conflict.tar.gz 136,713,814 B, sketch.tar.gz 27,755,179 B, all HTTP 200.

*Evidence.* setup.cfg 'version = 0.1' and modelvshuman/version.py; `ls raw-data/ | wc -l` = 17; the script's own per-experiment output table; HTTP 200 + Content-Length for github.com/bethgelab/model-vs-human/releases/download/v0.1/*.tar.gz

*Note.* The chance-corrected agreement machinery the checker rests on runs here with no GPU and no model weights, and the human trials it scores against are in the repo. One caveat about the bar rather than the pipeline: the toolbox fixes the kappa formula but not the aggregation, so running it does not by itself reproduce the entry's 0.43 'Humans (avg)'. Pooling all trials per experiment and averaging over the 17 gives 0.5176 here, while the entry's own audit note cites 0.39 from one 2026 paper and 0.32 +/- 0.04 from the 2020 error-consistency paper. A reviewer handed a claim would have to be told which subset and aggregation produces 0.43. A full model evaluation was not attempted: it needs the torch/TF stack and is slow without a GPU, but nothing it needs is unobtainable here.

### PAST-01 — `runs` · decided by a person

*Artifacts.* ScrollPrize/villa scrollprize.org/docs/34_prizes.md (2027 Grand Prize rules); scrollprize.org/src/data/prizeEligibility.json; scrollprize.org/docs/36_firstscroll.md; scrollprize.org/docs/15_winners.md

*Ran.* fetched all four pinned source files from raw.githubusercontent.com (HTTP 200, 32,725 / 2,045 / 14,641 / 158,897 bytes); read the 2027 Grand Prize section and checked every criterion the Checker paragraph names against it; listed the eligible volumes; probed the live page host and the submission channel

*Result.* All four pages read. prizeEligibility.json['grand-prize-2027'] lists exactly 13 scrolls - PHerc 125, 191, 211, 257, 268, 358, 800, 813, 826, 1203, 1218, 1447, 1545 - matching the entry's list item for item. 34_prizes.md states, verbatim, the two-stage Review Team (Technical Team + independent Papyrology Team), Docker-image reproduction, the 'up to 8 documented hours of human annotation / input', the ban on overlap between training and prediction regions for every learned stage, the 70%-of-preserved-characters-per-column letter-by-letter legibility rule, the public-code requirement, and the discretionary near-miss award the entry's Partial rung relies on.

*Evidence.* prizeEligibility.json contents reproduced above; 34_prizes.md lines 98-215.

*Note.* The named pages read, so this is not blocked. But the checker is not an executable artifact in any sense: the decisive steps are a private committee's reproduction attempt and a papyrologist panel's per-column legibility scores, neither of which a third party can run or reproduce, and the entry's named substitute (a peer-reviewed paper in which non-authors report both stages) is equally not executable. Refused from here, though not needed to read the rules: scrollprize.org (the live page) and forms.gle (the submission form at https://forms.gle/wvNK7DkNKuRKjHJdA), both HTTP 403 from the network proxy, so I could not test whether the form accepts a submission. The 2027 deadline is 25 June 2027 and 15_winners.md records no 2027 Grand Prize award.

### PAST-02 — `blocked-here` · decided by a person

*Artifacts.* raw.githubusercontent.com/ScrollPrize/villa/main/scrollprize.org/docs/34_prizes.md; published CT scan volumes and tifxyz mesh of PHerc. Paris. 4 (Vesuvius Challenge data server dl.ash2txt.org)

*Ran.* fetched the pinned prize-rules source file (HTTP 200, 32,725 bytes) and read the 'PHerc. Paris. 4's Title Prize' section; tried the challenge's data server to obtain the scan and mesh the reproduction step needs

*Result.* the rules file confirms the checker word for word: $50,000, deadline 25 June 2027, submission must contain the tifxyz mesh with flattening and an image 'generated programmatically from the reconstructed CT scan volume and the mesh', 'should not contain manual annotations of characters or text', 'Ink model outputs of this region should not overlap with any training data used', and 'reviewed by the review teams to verify technical validity and papyrological plausibility and legibility'. dl.ash2txt.org:443 refused: connect_rejected, HTTP 403 (not in this session's allowlist)

*Evidence.* 34_prizes.md lines 252-296; curl to https://dl.ash2txt.org/ returned HTTP 000 with The network proxy reported: connect_rejected

*Note.* this checker names no program to run: step one is performed by the prize's Technical Team or another group, step two by papyrologists who alone decide whether a name is read. Both named documents are obtainable and corroborate it, so the entry is not defective; the only artifact a third party must fetch to start -- the published scan volumes and mesh -- sits on a host this container cannot reach. Nothing here suggests a person elsewhere could not run it.

### PAST-06 — `blocked-here` · decided by a person

*Artifacts.* Zenodo snapshot doi:10.5281/zenodo.10018951 (eBL transliterated fragments, 1 September 2023); github.com/ElectronicBabylonianLiterature/transliterated-fragments README (fetched)

*Ran.* curl https://zenodo.org/api/records/10018951 ; curl https://doi.org/10.5281/zenodo.10018951 ; curl raw.githubusercontent.com/.../transliterated-fragments/main/README.md

*Result.* zenodo.org and doi.org are both refused by the proxy (CONNECT tunnel failed, 403), so the snapshot file cannot be downloaded here and its records cannot be counted. The README (14,444 bytes) was fetched from GitHub and confirms the artifact: the DOI badge 10.5281/zenodo.10018951, and the sentence 'This JSON contains all fragments from the 1st of September 2023 and has been created using this code therefore should be compatible with the parser'. The README's worked example also shows the per-fragment schema the checker reads, including the '_id', 'museumNumber' and 'joins' fields.

*Evidence.* zenodo.org:443 and doi.org:443 - connect_rejected, HTTP 403 (network proxy); README at raw.githubusercontent.com/ElectronicBabylonianLiterature/transliterated-fragments/main/README.md, DOI badge line and the example fragment JSON with an empty 'joins' array

*Note.* The snapshot is identified precisely enough for someone with access: a single Zenodo DOI, plus an independent date statement in the project's own README, plus the paper (doi:10.5334/johd.148) that the record accompanies, so there is no ambiguity about which deposit or which cut-off is meant. The mechanical half of the checker ('whether a pair was already recorded is read from the snapshot file') therefore only needs the file. Worth noting separately that the other half is not a program at all - acceptance requires an Assyriologist's comparison, possibly a curator's physical join, and an entry in the eBL catalogue by the project's editors - so no third party can execute the acceptance step on demand. The entry states this openly.

### PAST-07 — `runs` · decided by a program

*Artifacts.* led.json (62,464,288 bytes, md5 e1be05c28b7c97490065486c8f82e3af); aeneas_117149994_2.pkl (145,662,103 bytes); led_emb_xid117149994.pkl (284,612,853 bytes); google-deepmind/predictingthepast main: train/dataloader.py split rule, predictingthepast/util/loss.py date_loss_l1, inference_example.py

*Ran.* fetched all three model/data files from storage.googleapis.com/ithaca-resources/models; loaded led.json and counted records and the test split; pip installed the library (predictingthepast 0.1.3, jax 0.12.2) into a fresh venv; ran inference_example.py with the released checkpoint on one test-split inscription (id 264473, ground truth 178-178, Roma) and scored the output with date_loss_l1

*Result.* led.json holds 180,205 records; 17,990 have id%10==3 (the pinned test split) and 9,394 of those carry both date_min and date_max. The released checkpoint loaded and attribution ran, writing attribute.json with a 160-bin year distribution over [-800,790]: argmax year 110 (p=0.34), expectation 120.4. Against the truth range [178,178] the entry's date_loss_l1 gives 68 years for the argmax and 57.6 for the expectation.

*Evidence.* work/batch5/run/past07/attribute.json; dataloader.py line 168 'if mode == test and last_digit == 3'; loss.py lines 97-111 date_loss_l1

*Note.* Two wrinkles a reimplementer hits. (1) inference_example.py always runs restoration before attribution and raises ValueError('At least one character must be missing.') on complete text, so scoring a test inscription verbatim fails; I had to mask one character to reach the attribution step. The checker says each model is 'given the text alone', which the released entry point does not accept as-is. (2) the checkpoint emits a distribution over 10-year bins, not a predicted year, and the entry does not pin how to reduce it to the point estimate date_loss_l1 needs - argmax and expectation differ by 10 years on this one inscription (68 vs 57.6), which matters for a 13-year threshold. Everything else is public and fast: scoring the whole 9,394-inscription test split is CPU-feasible.

### PAST-08 — `runs` · decided by a program

*Artifacts.* raw.githubusercontent.com/j-luo93/NeuroDecipher/master/data/linear_b-greek.names.cog; raw.githubusercontent.com/j-luo93/NeuroDecipher/master/nd/evaluate/evaluator.py; raw.githubusercontent.com/j-luo93/NeuroDecipher/master/nd/dataset/vocab.py; raw.githubusercontent.com/j-luo93/NeuroDecipher/master/nd/dataset/cognate.py

*Ran.* Fetched all four files (HTTP 200; the .cog is 25,372 bytes). Counted records in the .cog file. Reimplemented the repo's own scoring rule (evaluator.py _evaluate_one_setting -> vocab.is_cognate -> CognateList.is_cognate, which splits the Greek field on '|' and drops the '_' placeholder) and scored an oracle prediction set and two random prediction sets.

*Result.* Counts confirmed EXACTLY as the entry quotes them: 920 lines = 1 header ('linear_b', 'greek') + 919 data rows; 919 unique Linear B forms, no duplicates; 455 rows whose Greek field is not the '_' placeholder, 464 rows that are '_'. Partner multiplicity among the 455: 325 words with 1 gold partner, 115 with 2, 11 with 3, 3 with 4, 1 with 5 = 605 gold pairs over 605 distinct Greek forms. Scoring step runs: oracle over the 455 paired words scores 455/455 = 1.000; a seeded random assignment over 455 guesses scores 0/455 = 0.000; over all 919 words, 0/919.

*Evidence.* Script work/batch6/scripts/count_cog.py and scripts/score_dummy.py over dl/past08/linear_b-greek.names.cog. Both repo submodules named in .gitmodules (j-luo93/arglib, j-luo93/dev_misc) still return HTTP 200.

*Note.* The 919 and the 455 are both right, and the scoring half of the checker is fully executable from one 25 KB public file - no model, no GPU. Three observations for precision rather than defects. (1) evaluator.py cannot be imported standalone: it imports arglib, dev_misc, prettytable and nd.dataset.vocab, and the scoring rule itself lives in nd/dataset/cognate.py; a checker reimplements the rule (as I did) or installs the two submodules, which do still exist. (2) The evaluator divides by len(preds), not by 455: `score = acc / len(preds)`. The entry's share is 'of the 455', which coincides only when the program is told how many words have partners and emits exactly that many predictions - which the entry does permit ('Telling it how many words have partners is allowed'). Worth knowing that a run emitting 919 predictions would be scored on a different denominator by the repo's own code. 67.3% of 455 is 306.2 words. (3) The 'unpaired list of Greek names' is not a separate artifact: the only Greek forms in this file are the 605 that are gold partners of some Linear B word, so the Greek candidate list a checker can build from the pinned file contains no distractors. (4) requirements.txt pins no versions at all (bare 'tensorflow', 'ortools', 'cvxopt', ...), which bears on the 'hours to retrain' half, not on scoring.

### PAST-09 — `runs` · decided by a program

*Artifacts.* sigtypst2022 (the `st2022` console script) version 1.4, github.com/sigtyp/ST2022 tag v1.4; data-surprise/ (10 surprise datasets, solutions-0.10.tsv); systems/ (the submitted predictions); results/results-surprise-0.10.md (the official table)

*Ran.* codeload tarball of tag v1.4 (24,652,790 bytes); pip install -e as requirements.txt pins; then the official scoring command from the repo Makefile: st2022 --compare-systems --proportion=0.10 --partition=surprise --datapath=data-surprise --datasets=datasets-surprise.json

*Result.* Reproduced the published surprise-0.10 table exactly in 5.3 s, including Mockingbird-I1 ED (NORM) = 0.2431, the figure the entry's partial bar is set one step below, and Baseline-Baseline 0.3119. setup.py reports version 1.4; data-surprise holds exactly 10 datasets, as the question says.

*Evidence.* the command's own output table matching results/results-surprise-0.10.md line for line; results/results-surprise-0.10.json line 281 holds 0.2431316340782435

*Note.* Two install traps, neither a defect in the entry. setup.py's install_requires omits tabulate and matplotlib, which the module imports at top level (requirements.txt pins both, so the documented route works). And a plain `pip install .` silently breaks the data paths: sigtypst2022_path() is Path(__file__).parent.parent, so from site-packages it resolves outside the repo and the scorer prints 'missing results file' for every dataset and reports zeros rather than failing; the editable install that requirements.txt pins (-e git+https://github.com/sigtyp/ST2022@v1.4) is the working route. The package is not on PyPI (pypi.org/pypi/sigtypst2022/json returns 404), but the entry pins it 'in the task repository', which is where it is.

### PAST-12 — `blocked-here` · decided by a program

*Artifacts.* RePAIRProject/3D-baselines (branch main) - Q_pos code in multi_part_assembly/utils/eval_utils.py; RePAIR dataset: Zenodo record 13993089 / Google Drive folder 1G4ffmH5lxEqITZMNValiModByYUAO6yk; RePAIRProject/RePAIR_dataset index.html

*Ran.* fetched the 3D-baselines README and the project index.html from raw.githubusercontent.com (HTTP 200); downloaded the whole 3D-baselines repository via codeload (176,822,887 bytes, 212 MB extracted) and located the Q_pos implementation; probed the data host

*Result.* Code obtained. Q_pos lives inside calc_part_acc in multi_part_assembly-withoutPivot/multi_part_assembly/utils/eval_utils.py (and a duplicate in Positional_Puzzle_RePAIR-withoutPivot/puzzle_diff/model/utils_3d.py); released checkpoints are in checkpoints/. The data is not: zenodo.org:443 refused with HTTP 403 by the network proxy, and the README's own download link is a Google Drive folder, also outside the allowlist. Without the test split, the ground-truth poses and a GPU, no score can be produced here.

*Evidence.* The network proxy reported:: 'zenodo.org:443 - connect_rejected, HTTP 403'. README line: 'Download the [RePAIR dataset](https://drive.google.com/drive/folders/1G4ffmH5lxEqITZMNValiModByYUAO6yk)'. index.html links https://zenodo.org/records/13993089.

*Note.* Refused hosts: zenodo.org and drive.google.com. Three things a claimant should know, found by reading the code rather than running it. (1) There is no standalone Q_pos scorer: it is computed inside calc_part_acc, which base_model.py calls from a model's own test loop, so scoring someone else's solution file means writing a driver. (2) eval_utils.py line 352 returns torch.FloatTensor(...).cuda() unconditionally, so the metric cannot be computed on a CPU-only machine at all - a GPU is mandatory, not merely faster. (3) The Checker paragraph says the Q_pos code 'aligns each solution on its largest fragment'; I found no anchor or alignment step in that block - it transforms both pose sets, meshes each fragment by ball pivoting, binarises and intersects volumes, and takes a volume-weighted mean. If the alignment is meant to be the caller's job, the checker's description of it is inaccurate.

### SOCIETY-01 — `blocked-here` · decided by a program

*Artifacts.* FRED daily exchange rates for EUR, JPY, GBP, CHF, CAD, AUD, NZD, SEK, NOK against USD (fred.stlouisfed.org, the source the checker names); the claimant's model code (not pinned by the entry)

*Ran.* curl https://fred.stlouisfed.org/graph/fredgraph.csv?id=DEXUSEU, the series the checker's 'last daily rate of the month from FRED' step needs

*Result.* fred.stlouisfed.org -> 403 connect_rejected. The one data source the checker names cannot be reached, so the month-by-month rerun cannot start.

*Evidence.* The network proxy reported: line naming fred.stlouisfed.org:443 as connect_rejected, HTTP 403; arxiv.org and export.arxiv.org were likewise refused during this batch, so source [2] is not openable here either

*Note.* Besides FRED the checker names no artifact of its own: the model and its parameter-updating rule come from whatever dated document a claimant points to, and the test it specifies (mean monthly loss difference over its standard error, no lag correction, must exceed 1.645) is a few lines anyone can write. So FRED being refused is the whole blocker, and it is a container limit, not an entry defect. Worth noting for a future reader: 'the last daily rate of the month' is well defined on FRED's daily series, but the entry does not pin the nine FRED series IDs, so two re-runners could pick different series (e.g. noon vs end-of-day conventions) for the same currency.

