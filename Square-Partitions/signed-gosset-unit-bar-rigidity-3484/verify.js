'use strict';
// Signed-pattern rigidity test on the 27-point Gosset shell.
// Run: node verify.js .  Boolean/integer operations only; no dependencies.
function check(x) { if (!x) throw Error("failed check"); }
const seq = n => Array.from({length:n}, (_,k)=>k);
const V = seq(27);
const bitcount = x => {let n=0; for (;x;x>>=1) n+=x&1; return n;};
const even = seq(32).filter(x => bitcount(x)%2===0);
// Vertex 0: T.  1+2i+bit: signed A_i.  11+j: X_even[j].
// An edge in this graph denotes distance sqrt(2), NOT a unit contact.
function long(a,b) {
  if (a>b) return long(b,a);
  if (a===b) return false;
  if (a===0) return b<=10;
  if (a>=11) return bitcount(even[a-11]^even[b-11])===4;
  const i=(a-1)>>1;
  if (b<=10) return i===((b-1)>>1);
  return (((even[b-11]>>i)&1)!==((a-1)&1));
}
const N=V.map(a=>V.filter(b=>long(a,b)));
for (const n of N) check(n.length===10);
const ends=[null], J=V.map(()=>V.map(()=>0)), S=V.map(()=>[]);
const lines=[];
for (const a of V) for (const b of N[a]) if (a<b) {
  const c=N[a].filter(v=>long(v,b));
  check(c.length===1);
  const v=c[0], e=ends.length;
  J[a][b]=J[b][a]=e; ends.push([a,b]); S[v].push(e);
  if (v>b) lines.push([a,b,v]);
}
const E=ends.length-1;
check(E===135 && lines.length===45);
for (const v of V) {
  check(S[v].length===5 && new Set(S[v].flatMap(e=>ends[e])).size===10);
}
for (const l of lines) for (const w of V) if (!l.includes(w)) {
  check(l.filter(a=>long(a,w)).length===1);
}

// Explicitly certify the only symmetry reduction used.  For each vertex
// and each selected subset of one to three marked opposite pairs, try to send
// that vertex to T and those pairs to the first pairs at T.  Extend the
// map to the remaining vertices by their adjacency to the ten neighbors,
// verifying every adjacency (including non-edges) in the final map.
function certify(v,mask,flip) {
  const order=seq(5).sort((i,j)=>((mask>>j)&1)-((mask>>i)&1) || i-j);
  const P=V.map(()=>-1); P[v]=0;
  for (let i=0;i<5;i++) for (let b=0;b<2;b++) {
    const a=ends[S[v][order[i]]][b];
    P[a]=ends[S[0][i]][b ^ (i===0?flip:0)];
  }
  for (const a of V) if (P[a]<0) {
    const cand=V.filter(t=>t>=11 && N[v].every(w=>long(w,a)===long(P[w],t)));
    if (cand.length!==1) return false;
    P[a]=cand[0];
  }
  return new Set(P).size===27 && V.every(a=>V.every(b=>long(a,b)===long(P[a],P[b])));
}
let cases=0;
for (const v of V) for (let m=1;m<32;m++) if (bitcount(m)<=3) {
  check(certify(v,m,0) || certify(v,m,1)); cases++;
}
check(cases===675);

// Two variables per original long pair. A positive e means its Gram
// value changed; a positive neg(e) means the change was negative.
const M=2*E, neg=e=>e+E;
const clauses=[];
for (const v of V) {
  const s=S[v];
  for(const i of s) {
    // Four changed imply all five changed; each negative is changed.
    clauses.push(s.filter(j=>j!==i).map(j=>-j).concat(i));
    clauses.push([-neg(i),i]);
    // One negative forces each other opposite pair positive.
    for(const j of s) if(j!==i)
      clauses.push([-neg(i),j],[-neg(i),-neg(j)]);
    // And the sixteen long edges from its two ends away from this line.
    const other=ends[i].flatMap(x=>
      N[x].filter(w=>w!==v&&!ends[i].includes(w)).map(w=>J[x][w]));
    check(other.length===16);
    for(const e of other) clauses.push([-neg(i),e],[-neg(i),-neg(e)]);
  }
  // If all five change, at least one is negative.
  clauses.push(s.map(e=>-e).concat(s.map(neg)));
  for (const e of s) for (const f of s) if (e<f) {
    const U=ends[e], W=ends[f];
    const A=U.map(x=>J[v][x]), B=W.map(x=>J[v][x]);
    // If e,f are unchanged, positivity of either two-term sum
    // at v implies positivity of the other.
    for (const x of A) clauses.push([e,f,-x,...B]);
    for (const x of B) clauses.push([e,f,-x,...A]);
    // Each external vertex has exactly one long edge to each pair.
    for (const w of V) if (w!==v && !long(v,w)) {
      const edge=pair=>{
        const l=pair.filter(x=>long(w,x)); check(l.length===1);
        return J[w][l[0]];
      };
      const g=edge(U), h=edge(W);
      clauses.push([e,f,-g,h],[e,f,g,-h]);
    }
  }
}
// An unchanged line has no incident changes; a line cannot be all negative.
for (const l of lines) {
  const [a,b,c]=l, t=[J[a][b],J[b][c],J[c][a]];
  clauses.push(t.map(e=>-neg(e)));
  for (const x of l) for (const w of N[x]) if (!l.includes(w))
    clauses.push([...t,-J[x][w]]);
}
check(clauses.length===16542);
const at=seq(2*M+1).map(()=>[]);
for (const c of clauses) for (const l of c) {
  check(1<=Math.abs(l) && Math.abs(l)<=M);
  at[l+M].push(c);
}

// Complete binary search with unit propagation.  Only a falsified
// clause can close a branch.  A satisfying leaf is a hard failure.
function exclude(m) {
  const D=new Int8Array(M+1), Q=[];
  let nodes=0, leaves=0;
  function put(l) {
    const x=Math.abs(l), b=l>0?1:-1;
    if (D[x]) return D[x]===b;
    D[x]=b; Q.push(l); return true;
  }
  function dfs(k) {
    nodes++;
    while (k<Q.length) {
      const hit=Q[k++];
      nextClause: for (const c of at[M-hit]) {
        let single=0;
        for (const l of c) {
          const s=l>0?D[l]:-D[-l];
          if (s>0) continue nextClause;
          if (s===0) {
            if (single) continue nextClause;
            single=l;
          }
        }
        if (single===0 || !put(single)) {leaves++; return;}
      }
    }
    check(Q.length<M);
    // Prefer nearly decided five-stars; ties broken by endpoints
    // and then deterministic vertex and edge order.
    const num=V.map(v=>S[v].reduce((u,e)=>u+Math.abs(D[e]),0));
    let score=-1, branch=0;
    for (const v of V) for (const e of S[v]) if (!D[e]) {
      const [a,b]=ends[e], s=100*num[v]+num[a]+num[b];
      if (s>score) {score=s;branch=e;}
    }
    if(!branch) for(let i=E+1;i<=M;i++) if(!D[i]) {branch=i;break;}
    check(branch>0);
    const checkpoint=Q.length;
    for (const l of [-branch,branch]) {
      check(put(l)); dfs(checkpoint);
      while (Q.length>checkpoint) D[Math.abs(Q.pop())]=0;
    }
  }
  if(m===5) check(put(neg(S[0][0]))); // A single marked negative pair.
  else {
    for(let e=1;e<=E;e++) check(put(-neg(e)));
    for(let i=0;i<5;i++) check(put((i<m?1:-1)*S[0][i]));
  }
  dfs(0); check(nodes===2*leaves-1);
  console.log("changed pairs at T:",m,"nodes:",nodes,"contradictions:",leaves);
}
for (const m of [1,2,3,5]) exclude(m);
console.log("PASS:",cases,"symmetries,",clauses.length,"clauses; all cases excluded.");
