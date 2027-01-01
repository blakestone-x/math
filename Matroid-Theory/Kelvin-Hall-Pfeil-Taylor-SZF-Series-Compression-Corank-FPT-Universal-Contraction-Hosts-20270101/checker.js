// Exact finite diagnostic for the series-class SZF quotient criterion.
// Binary dual columns are explicit bit masks. Direct matroid closure uses
// rank of those columns via XOR elimination and the dual-rank identity.
function rank(cols,mask){let basis=Array(31).fill(0),r=0;for(let j=0;j<cols.length;j++)if(mask>>j&1){let x=cols[j];while(x){let k=31-Math.clz32(x);if(basis[k])x^=basis[k];else{basis[k]=x;r++;break}}}return r}
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
function cltab(cols){let n=cols.length,F=(1<<n)-1,rs=Array(F+1),cl=Array(F+1),r=rank(cols,F);for(let S=0;S<=F;S++)rs[S]=pop(S)-r+rank(cols,F^S);
for(let S=0;S<=F;S++){let C=S;for(let j=0;j<n;j++)if(!(S>>j&1)&&rs[S|1<<j]===rs[S])C|=1<<j;cl[S]=C}return cl}
function force(rows,S,F){let changed=true;while(changed){changed=false;for(let R of rows){let x=(R&F)&~S;if(x&&!(x&(x-1))){S|=x;changed=true}}}return S}
function makeH(l,g){let rows=Array(l).fill(0),k=0;for(let i=0;i<l;i++)for(let j=i;j<l;j++,k++)if(g>>k&1){rows[i]|=1<<j;rows[j]|=1<<i}return rows}
function expand(cols,m){let classes=[],e=[],ix=[],q=0,D=0;for(let i=0;i<cols.length;i++){let X=0;for(let j=0;j<m[i];j++){X|=1<<q++;e.push(cols[i]);ix.push(i)}classes.push(X);if(m[i]>=2)D|=1<<i}return {classes,e,ix,q,D,cl:cltab(e)}}
function blow(H,X){return X.ix.map(i=>{let out=0;for(let j=0;j<H.length;j++)if(H[i]>>j&1)out|=X.classes[j];return out})}
function reduced(H,D,cl){let F=(1<<H.length)-1;for(let T=D;;T=(T-1)&D){let R=H.filter(r=>!(r&T)),U=F^T;for(let A=U;;A=(A-1)&U){let s=force(R,A,U),c=cl[A]&U;if(s!==c)return {ok:false,T,A};if(!A)break}if(!T)break}return {ok:true}}
function standard(T,A,X){let S=0;for(let i=0;i<X.classes.length;i++){let C=X.classes[i];if(A>>i&1)S|=C;else if(T>>i&1){let b=C&-C,C2=C^b;S|=C2^(C2&-C2)}else S|=C^(C&-C)}return S}
function state(S,X){let T=0,A=0;for(let i=0;i<X.classes.length;i++){let missing=X.classes[i]&~S;if(!missing)A|=1<<i;else if(missing&(missing-1))T|=1<<i}return [T,A]}
function lifted(H,S,X){let [T,A]=state(S,X),F=(1<<H.length)-1,U=F^T,C=force(H.filter(r=>!(r&T)),A,U);for(let i=0;i<H.length;i++)if(C>>i&1)S|=X.classes[i];return S}
let stats={fixtures:0,graph_expansions:0,all_input_closures:0,witness_failures:0,reduced_pass:0,random_closures:0,coloop_checks:0,full_expansion_checks:0};
let seed=827391;function rng(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed}
function assert(x,msg){if(!x)throw Error(msg)}
function verifyFixture(cols,patterns,allH,samples=0){let l=cols.length,cl=cltab(cols),F=(1<<l)-1,G=1<<(l*(l+1)/2);stats.fixtures++;
let ex=patterns.map(m=>expand(cols,m)),passes=Array(ex.length).fill(0);
for(let g0=0;g0<(allH?G:samples);g0++){let g=allH?g0:rng()%G,H=makeH(l,g);for(let t=0;t<ex.length;t++){let X=ex[t],R=blow(H,X),E=(1<<X.q)-1,red=reduced(H,X.D,cl);stats.graph_expansions++;
if(red.ok){passes[t]++;stats.reduced_pass++;for(let S=0;S<=E;S++){let C=force(R,S,E);assert(C===X.cl[S],"accepted expansion fails direct matroid closure");assert(C===lifted(H,S,X),"accepted direct/reduced closure disagree");stats.all_input_closures++}
 // One original coloop corresponds to a zero dual column and isolated graph vertex.
 if(X.q<16){let col=1<<X.q,orig=X.e.concat(0),rr=R.concat(0),SS=rng()%(E+1);for(let B of [SS,SS|col]){let C=force(rr,B,E|col);let r0=pop(B)-rank(orig,E|col)+rank(orig,(E|col)^B),expect=B;for(let j=0;j<orig.length;j++)if(!(B>>j&1)&&pop(B|1<<j)-rank(orig,E|col)+rank(orig,(E|col)^(B|1<<j))===r0)expect|=1<<j;assert(C===expect,"coloop mismatch");stats.coloop_checks++}}}
else {let S=standard(red.T,red.A,X),C=force(R,S,E);assert(C!==X.cl[S],"reduced witness fails direct discrepancy");assert(C===lifted(H,S,X),"reduced witness direct/lifted disagree");stats.witness_failures++}
for(let j=0;j<3;j++){let S=rng()%(E+1),C=force(R,S,E);assert(C===lifted(H,S,X),"arbitrary closure mismatch");stats.random_closures++}
if(X.D===F){let circuits=[];for(let A=1;A<=F;A++){let dep=pop(A)-rank(cols,F)+rank(cols,F^A)<pop(A);if(dep){let min=true;for(let j=0;j<l;j++)if(A>>j&1){let B=A^(1<<j);if(pop(B)-rank(cols,F)+rank(cols,F^B)<pop(B))min=false}if(min)circuits.push(A)}}
let cyclic=H.every(row=>{for(let j=0;j<l;j++)if(row>>j&1&&!((cl[row^(1<<j)]>>j)&1))return false;return true});let cond=cyclic&&circuits.every(c=>H.includes(c));assert(cond===red.ok,"full expansion circuit criterion mismatch");stats.full_expansion_checks++}
}}return passes}
const fs=[[1],[1,2],[1,2,3],[1,2,4],[1,2,3,4],[1,2,4,7],[1,2,4,8]];
for(let cols of fs){let l=cols.length,ps=[];for(let D=0;D<1<<l;D++)ps.push(Array.from({length:l},(_,j)=>1+(D>>j&1)));ps.push(Array(l).fill(3));let p=verifyFixture(cols,ps,true);console.log("exhaustive",cols.join(","),"patterns",ps.length,"m=1..2/full3 passes",p.join(","));assert(p[p.length-1]===p[p.length-2],"full2 vs full3 mismatch")}
for(let cols of [[1,2,3,4,5],[1,2,3,4,5,6],[1,2,3,4,5,6,7]]){let l=cols.length,ps=[[...Array(l).fill(1)],[...Array(l).fill(2)],...Array.from({length:4},(_,k)=>Array.from({length:l},(_,j)=>((k+j)%3?1:2)))];console.log("seeded",cols.join(","),"patterns",ps.length,"passes",verifyFixture(cols,ps,false,320).join(","))}
console.log("PASS",JSON.stringify(stats));
