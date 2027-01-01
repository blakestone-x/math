#!/usr/bin/env python3
"""Read-only exact-commit duplicate screen for a public math-research git checkout.

This is a routing aid, NOT a certification of novelty or proof status. It searches
tracked path names, selected text, and optional changed paths at a pinned revision;
external literature, source versions, and author-linked supplements require separate checks.
"""
import argparse, json, os, subprocess, sys
from pathlib import Path


DEFAULT_SCOPES = ['*.md', '*.tex', '*.lean', '*.txt', '*.json', '*.py', '*.js']
SAMPLE_CHARS = 1000


def git_env():
    # Exact local objects only; never silently fetch missing promisor objects
    # or substitute objects through refs/replace.
    return dict(os.environ, GIT_NO_LAZY_FETCH='1', GIT_NO_REPLACE_OBJECTS='1',
                GIT_TERMINAL_PROMPT='0', GIT_ALLOW_PROTOCOL='', GIT_OPTIONAL_LOCKS='0', GIT_ATTR_NOSYSTEM='1')


def command(repo, *args):
    return ['git', '--no-pager', '-c', 'protocol.allow=never', '-c', 'core.attributesFile=/dev/null', '-C', str(repo), *args]


def git(repo, *args, ok=(0,)):
    result = subprocess.run(command(repo, *args), env=git_env(), stdout=subprocess.PIPE,
                            stderr=subprocess.PIPE, check=False)
    if result.returncode not in ok:
        raise RuntimeError(result.stderr.decode(errors='replace').strip() or f'git failed: {args}')
    return result.stdout


def norm(value):
    return ''.join(ch for ch in value.casefold() if ch.isalnum())


def path_hits(paths, needles, limit):
    # Literal and punctuation-insensitive comparisons: possible matches only.
    counts = {x: 0 for x in needles}
    sample = {x: [] for x in needles}
    norms = {x: norm(x) for x in needles}
    for p in paths:
        folded, compact = p.casefold(), norm(p)
        for x in needles:
            if x.casefold() in folded or (len(norms[x]) >= 5 and norms[x] in compact):
                counts[x] += 1
                if len(sample[x]) < limit:
                    sample[x].append(p)
    return {x: {'count': counts[x], 'sample': sample[x]} for x in needles}


def text_hits(repo, rev, needles, limit, scopes):
    output = {}
    defaults = DEFAULT_SCOPES
    # A scope is an explicit Git pathspec. Omit scopes for all tracked text suffixes.
    pathspec = scopes if scopes else defaults
    for needle in needles:
        cmd = command(repo, 'grep', '-n', '-I', '-i', '-F', '--no-color',
                      '--no-break', '--no-heading', '--no-column', '-C', '0', '--no-textconv',
                      '--no-recurse-submodules', '-e', needle, rev, '--', *pathspec)
        # Store stderr separately and stream stdout to keep memory independent of hit count.
        import tempfile
        with tempfile.TemporaryFile() as err:
            proc = subprocess.Popen(cmd,env=dict(git_env(), GIT_ATTR_SOURCE=rev),stdout=subprocess.PIPE,stderr=err)
            count, sample = 0, []
            assert proc.stdout is not None
            for raw in proc.stdout:
                count += 1
                if len(sample) < limit:
                    line = raw.decode(errors='replace').rstrip('\n')
                    sample.append(line[:SAMPLE_CHARS])
            proc.stdout.close()
            code = proc.wait()
            err.seek(0)
            diagnostic = err.read().decode(errors='replace').strip()
            if code not in (0,1) or diagnostic:
                raise RuntimeError(diagnostic or f'git grep failed ({code})')
        output[needle] = {'count':count,'sample':sample}
    return output


def screen(repo,ref,needles,limit,base=None,scopes=()):
    repo=Path(repo)
    # Normalize nested worktree directories to the repository root, so the
    # path, text and delta screens cover the same tracked tree.
    if git(repo, 'rev-parse', '--is-bare-repository').strip() != b'true':
        repo = Path(os.fsdecode(git(repo, 'rev-parse', '--show-toplevel').removesuffix(b'\n')))
    if limit < 0 or not needles or any(not x.strip() or '\n' in x or '\r' in x or '\0' in x for x in needles):
        raise ValueError('Need nonempty single-line needles and nonnegative sample limit')
    needles = list(dict.fromkeys(needles))
    pin=git(repo,'rev-parse','--verify','--end-of-options',ref+'^{commit}').decode().strip()
    paths=git(repo,'ls-tree','-rz','--full-tree','--name-only',pin).decode(errors='replace').split('\0')
    paths=[p for p in paths if p]
    out={'revision':pin,'path_count':len(paths),'needles':needles,
         'path_matches':path_hits(paths,needles,limit),
         'text_matches':text_hits(repo,pin,needles,limit,scopes),
         'text_scopes':list(scopes) or DEFAULT_SCOPES,
         'sample_limit':limit, 'text_sample_character_limit':SAMPLE_CHARS,
         'counts_are_complete_for_scanned_scope':True,
         'limitations':['Not proof of novelty. Check latest primary source and its author/sibling versions, linked supplements, current external proof registries, older literature, and potential equivalent formulations.','Path and literal text searches can miss alternate mathematical terminology, non-text PDFs, and unpublished work. Scoped text searches can miss material outside their scopes.','Text counts are matching lines, not occurrences; binary blobs and submodule contents are not scanned. Binary classification uses pinned tracked attributes, but repository-local info/attributes can override these. Path comparisons can conflate punctuation. Samples are capped independently of counts.','Baseline comparison uses endpoint trees, not intervening history; nonancestor and shallow history results do not establish what was newly added.']}
    if base:
        start=git(repo,'rev-parse','--verify','--end-of-options',base+'^{commit}').decode().strip()
        changed=git(repo,'diff','--name-only','-z','--no-renames','--no-relative','--no-ext-diff','--no-textconv',start,pin,'--').decode(errors='replace').split('\0')
        changed=[x for x in changed if x]
        out['baseline']=start;out['changed_path_count']=len(changed)
        out['changed_path_matches']=path_hits(changed,needles,limit)
        out['changed_path_sample']=changed[:limit]
        ancestry = subprocess.run(command(repo, 'merge-base', '--is-ancestor', start, pin),
                                  env=git_env(), stdout=subprocess.DEVNULL,
                                  stderr=subprocess.PIPE)
        if ancestry.returncode not in (0, 1):
            raise RuntimeError(ancestry.stderr.decode(errors='replace').strip() or 'ancestor check failed')
        out['baseline_is_ancestor'] = ancestry.returncode == 0
        out['shallow_repository'] = git(repo, 'rev-parse', '--is-shallow-repository').strip() == b'true'
    return out


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--repo',default='.')
    p.add_argument('--ref',default='HEAD')
    p.add_argument('--baseline',help='Previous checked commit/ref; report current diff as well')
    p.add_argument('--needle',action='append',required=True,help='Exact source ID, author combination, title phrase or alias; repeatable')
    p.add_argument('--scope',action='append',default=[],help='Optional tracked text Git pathspec; repeatable')
    p.add_argument('--sample-limit',type=int,default=20)
    args=p.parse_args()
    if args.sample_limit<0 or any(not x.strip() or '\n' in x or '\r' in x or '\0' in x for x in args.needle):p.error('Need nonempty single-line needles and nonnegative sample limit')
    try:r=screen(args.repo,args.ref,args.needle,args.sample_limit,args.baseline,args.scope)
    except (OSError,RuntimeError,ValueError) as ex:print(f'Preflight failed: {ex}',file=sys.stderr);return 2
    print(json.dumps(r,indent=2,ensure_ascii=False));return 0

if __name__=='__main__':raise SystemExit(main())
