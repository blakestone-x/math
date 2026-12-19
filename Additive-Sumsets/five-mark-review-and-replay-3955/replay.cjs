'use strict';
// Run from a complete checkout, with the runner and even-m check in the same
// Additive-Sumsets batch directory. No Git executable, network or dependencies
// are needed after checkout. The pinned Git object IDs identify source bytes.
const fs = require('node:fs');
const path = require('node:path');
const { createHash } = require('node:crypto');
const { spawnSync } = require('node:child_process');
const { performance } = require('node:perf_hooks');

const jobs = [
  ["endpoint certificate","../five-mark-endpoint-critical-determinant-3936/check.cjs","74917edf10806016be2b0a92b13003e1c9456e60",false],
  ["center anchor (s=1/2)","../five-mark-global-upper-sector-and-elimination-3949/check-center.cjs","fb96ec77ea33cc36b36f61124d9a4f14d8eff179",false],
  ["shape-test regression","../five-mark-global-upper-sector-and-elimination-3949/check-shape.cjs","6d2d89e1d87e73e51b5237a1caa0c02d608f8577",true],
  ["anchor s=1/3","../five-mark-one-third-anchor-3951/check.cjs","8aa444406682ac108389c92238df687e038b3b33",false],
  ["anchor s=1/6","../five-mark-rational-anchor-chain-3952/check-one-sixth.cjs","a275d8ff3f5dac232e46bfbd4c4017bccabbb115",false],
  ["anchor s=1/12","../five-mark-rational-anchor-chain-3952/check-one-twelfth.cjs","dbcfd8d1cee86fcc90d34be1c7a9942cb7645308",false],
  ["anchor s=1/24","../five-mark-rational-anchor-chain-3952/check-one-twenty-fourth.cjs","92ff6c22241f7dabb3add69afe1642b018969050",false],
  ["anchor s=1/48","../five-mark-rational-anchor-chain-3952/check-one-forty-eighth.cjs","7f10524dfbb88fd621a32538cb65d5358cc970db",false],
  ["initial local-window check","../five-mark-rational-anchor-chain-3952/check-local.cjs","38a06738c2a19fdb926cccb5da2d5e062c574b2c",true],
  ["anchor s=1/96","../five-mark-deep-anchor-chain-3953/check-96.cjs","cdcae91d89244cf83f7c92d40e7bfa8ecaebec1a",false],
  ["anchor s=1/192","../five-mark-deep-anchor-chain-3953/check-192.cjs","68b5ffd649741c9e03837918c75741e0ed5d88f2",false],
  ["anchor s=1/384","../five-mark-deep-anchor-chain-3953/check-384.cjs","22f95297e595557897951b62fd3f666d5b6ebaea",false],
  ["anchor s=1/768","../five-mark-deep-anchor-chain-3953/check-768.cjs","fbfd379f6ca974e08e8acbfce93650a441d738d2",false],
  ["anchor s=1/1536","../five-mark-deep-anchor-chain-3953/check-1536.cjs","ecd549f1dd32cd3f48e2a106f3ea216221f41440",false],
  ["anchor s=1/3072","../five-mark-deep-anchor-chain-3953/check-3072.cjs","91b78f7e827c088b311d4f3e198245533fc7a629",false],
  ["anchor s=1/6144","../five-mark-deep-anchor-chain-3953/check-6144.cjs","dcdefba1c11065ae30e37440dddcf77747205b6e",false],
  ["anchor s=1/12288","../five-mark-exact-diameter-3954/check-anchor.cjs","bb4fe858a37cbb694e6a9cc49b2478110d82ccfb",false,["1","6144","1720361","6144000","60"]],
  ["anchor s=1/36864","../five-mark-exact-diameter-3954/check-anchor.cjs","bb4fe858a37cbb694e6a9cc49b2478110d82ccfb",false,["1","18432","5161001","18432000","60"]],
  ["anchor s=1/110592","../five-mark-exact-diameter-3954/check-anchor.cjs","bb4fe858a37cbb694e6a9cc49b2478110d82ccfb",false,["1","55296","15482921","55296000","60"]],
  ["anchor s=1/331776","../five-mark-exact-diameter-3954/check-anchor.cjs","bb4fe858a37cbb694e6a9cc49b2478110d82ccfb",false,["1","165888","46448681","165888000","60"]],
  ["strict endpoint window","../five-mark-exact-diameter-3954/check-endpoint.cjs","5c6eb7937f3b0fc9d37d6ecc4fa9d15e642f4a5b",false],
  ["widened local-window check","../five-mark-exact-diameter-3954/check-local.cjs","d4c6086f4595febe997811319a2977d354941b5a",true],
  ["interval cover","../five-mark-exact-diameter-3954/check-cover.cjs","524b20149145ad6046f06bfe95b7f270c30391b8",true],
  ["original construction regression","../five-mark-diameter-bounds-3827/check-five-marks.cjs","8648509a8f8ed6d02fb0716b136ca6540d1553e7",true],
  ["even-parameter construction and first-collision regression","check-even-construction.cjs","459ea6b47ad34e22ce1c0d6da5f362bd5e989a7d",true],
  ["universal endpoint contact census","../five-mark-full-critical-lattice-classification-3959/check.cjs","b5cc5d8f36925b41c59916decc0acfbb80ebc10a",true],
  ["edge coefficient chart and solid-angle geometry","check-edge-geometry.cjs","2e92411e506521252f3b7fb13f6e4375946a0841",true],
  ["edge coefficient rigorous scalar enclosure","check-edge-scalar.cjs","e188489939109f9d8204c71c84571dfb1eebb316",true]
];
const args = process.argv.slice(2);
const usage = 'Usage: node replay.cjs [--quick | --list | --help]';
if (args.length > 1 || (args.length && !['--quick', '--list', '--help'].includes(args[0]))) {
  console.error(usage);
  process.exit(2);
}
if (args[0] === '--help') {
  console.log(usage + '\nDefault: full proof replay. --quick: diagnostics only, not the complete proof. --list: print commands without running.');
  process.exit(0);
}
if (args[0] === '--list') {
  for (const [label, file, , quick, params = []] of jobs) {
    console.log(`${label}${quick ? ' [quick]' : ''}: node ${[file, ...params].join(' ')}`);
  }
  process.exit(0);
}
const selected = args[0] === '--quick' ? jobs.filter(j => j[3]) : jobs;
const seen = new Set();
for (const [label, file, expected] of selected) {
  if (seen.has(file)) continue;
  seen.add(file);
  try {
    const bytes = fs.readFileSync(path.resolve(__dirname, file));
    const actual = createHash('sha1').update(`blob ${bytes.length}\0`).update(bytes).digest('hex');
    if (expected !== actual) throw Error(`expected ${expected}, got ${actual}; restore the pinned source file`);
  } catch (e) {
    console.error(`Preflight failed [${label}]: ${e.message}`);
    process.exit(1);
  }
}
const elapsed = t => ((performance.now() - t) / 1000).toFixed(1) + ' s';
const start = performance.now();
console.log(`${args[0] === '--quick' ? 'Quick diagnostics only' : 'Full exact replay'}: ${selected.length} checks (Node ${process.version})`);
for (const [label, file, , , params = []] of selected) {
  console.log(`\n== ${label} ==`);
  const t = performance.now(), full = path.resolve(__dirname, file);
  const child = spawnSync(process.execPath, [full, ...params], { cwd: path.dirname(full), stdio: 'inherit' });
  if (child.error || child.signal || child.status !== 0) {
    console.error(`FAIL [${label}]: ${child.error?.message || child.signal || `exit ${child.status}`}`);
    process.exit(child.status && child.status > 0 ? child.status : 1);
  }
  console.log(`PASS [${label}] (${elapsed(t)})`);
}
console.log(`\nPASS ${selected.length}/${selected.length} ${args[0] === '--quick' ? 'quick diagnostics; full proof replay was not run' : 'full exact replay checks'} (${elapsed(start)})`);
