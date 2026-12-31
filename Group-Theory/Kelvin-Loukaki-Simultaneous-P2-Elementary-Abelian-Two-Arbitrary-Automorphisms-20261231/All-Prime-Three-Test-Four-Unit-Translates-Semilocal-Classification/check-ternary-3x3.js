// Exact four arbitrary 3x3 shifts over F3.
const p=3,d=3,Q=27,L=Q**d,pows=[1,3,9],step=[1,27,729];
const add=Array.from({length:Q},(_,a)=>Array.from({length:Q},(_,b)=>{let s=0;for(let i=0;i<d;i++)s+=((Math.floor(a/pows[i])+Math.floor(b/pows[i]))%p)*pows[i];return s}));
const neg=add.map((r,a)=>r[a]);
const cols=x=>[x%Q,Math.floor(x/Q)%Q,Math.floor(x/Q**2)];
function madd(a,b){return add[a%Q][b%Q]+Q*add[Math.floor(a/Q)%Q][Math.floor(b/Q)%Q]+Q**2*add[Math.floor(a/Q**2)][Math.floor(b/Q**2)]}
function rank(x){let A=cols(x),r=0;for(let j=0;j<d;j++){let k=r;while(k<d&&Math.floor(A[k]/pows[j])%p===0)k++;if(k===d)continue;[A[k],A[r]]=[A[r],A[k]];if(Math.floor(A[r]/pows[j])%p===2)A[r]=neg[A[r]];for(let i=r+1;i<d;i++){let z=Math.floor(A[i]/pows[j])%p;if(z)A[i]=add[A[i]][z===1?neg[A[r]]:A[r]];}r++;}return r}
let GL=[],invs=new Uint8Array(L);for(let x=0;x<L;x++)if(rank(x)===d){GL.push(x);invs[x]=1}
function row(x,i,j,a){let c=cols(x);for(let l=0;l<d;l++){let t=Math.floor(c[l]/pows[i])%p,z=Math.floor(c[l]/pows[j])%p;c[l]+=(((t+a*z)%p)-t)*pows[i]}return c[0]+Q*c[1]+Q**2*c[2]}
function col(x,i,j,a){let c=cols(x);return x+(add[c[i]][a===1?c[j]:neg[c[j]]]-c[i])*step[i]}
function gens(r){let G=[];for(let i=0;i<r;i++)for(let j=0;j<r;j++)if(i!==j)G.push(x=>col(row(x,i,j,1),j,i,2));for(let i=r;i<d;i++)for(let j=r;j<d;j++)if(i!==j){G.push(x=>row(x,i,j,1));G.push(x=>col(x,i,j,1))}for(let i=0;i<r;i++)for(let j=r;j<d;j++){G.push(x=>row(x,i,j,1));G.push(x=>col(x,i,j,1))}return G}
let summary=[],totalmarks=0,fail=null;
for(let r=0;r<=d;r++){let A=0;for(let i=0;i<r;i++)A+=pows[i]*step[i];let G=gens(r),seen=new Uint8Array(L),reps=[];for(let x=0;x<L;x++)if(!seen[x]){let q=[x];seen[x]=1;for(let j=0;j<q.length;j++)for(let g of G){let y=g(q[j]);if(!seen[y]){seen[y]=1;q.push(y)}}reps.push(x)}
let AB=GL.filter(B=>invs[madd(B,A)]),max=0;
for(let C of reps){let cover=new Uint8Array(L),ct=0,w=0;for(let B of AB)if(invs[madd(B,C)]){w++;let negB=madd(B,B);for(let D of GL){let t=madd(D,negB);if(!cover[t]){cover[t]=1;ct++}totalmarks++}if(ct===L)break}if(ct!==L){fail={r,A,C,t:cover.indexOf(0),ct};break}max=Math.max(max,w)}summary.push({r,orbits:reps.length,max});if(fail)break}
console.log(JSON.stringify({GL:GL.length,summary,totalmarks,fail}));if(fail)throw Error("uncovered target");