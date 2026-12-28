// Independent exhaustive SBWT reconstruction checker, no functional LCE implementation.
// Run with node; expected { cases: 65808 }.
const alpha=['A','B'];
function words(k){return k===0?['']:words(k-1).flatMap(x=>alpha.map(a=>x+a))}
function sbwt(S,k){let R=new Set(S), suf=new Set(S.map(w=>w.slice(1)));let Q=new Set([...R,'$'.repeat(k)]);for(let w of S)if(!suf.has(w.slice(0,k-1)))for(let i=1;i<k;i++)Q.add('$'.repeat(k-i)+w.slice(0,i));let arr=[...Q].sort((a,b)=>{let x=[...a].reverse().join(''),y=[...b].reverse().join('');return x<y?-1:x>y?1:0});let A=arr.map((w,i)=>i&&w.slice(1)===arr[i-1].slice(1)?[]:alpha.filter(c=>Q.has(w.slice(1)+c)));return {arr,A}}
function decode(B,k){let n=B.length, pred=Array(n).fill(-1), l=Array(n).fill('$'), idx=1;for(let c of alpha)for(let i=0;i<n;i++)if(B[i].includes(c)){pred[idx]=i;l[idx++]=c;}if(idx!==n)throw Error("shape");pred[0]=0;let rows=pred.map((_,x)=>{let s='';for(let i=0;i<k;i++){s=l[x]+s;x=pred[x]}return s});return {pred,l,rows}}
function merge(A,B,k){let a=decode(A,k),b=decode(B,k), ds=[a,b], map=[[],[]], rs=[], i=0,j=0;
function cmp(s,t){let x=[...s].reverse().join(''),y=[...t].reverse().join('');return x<y?-1:x>y?1:0}
while(i<a.rows.length||j<b.rows.length){let c=i===a.rows.length?1:j===b.rows.length?-1:cmp(a.rows[i],b.rows[j]);let id=rs.length;if(c<=0){map[0][i]=id;rs.push([0,i++]);}if(c>=0){map[1][j]=id;if(c>0)rs.push([1,j]);j++}}
let r=rs.map(([t,i])=>ds[t].rows[i]),g=[],ng=0,real=[],mark=[];for(let i=0;i<r.length;i++){if(i===0||r[i].slice(1)!==r[i-1].slice(1))ng++;g[i]=ng-1;real[g[i]]||=false;if(r[i][0]!=='$')real[g[i]]=true;mark[i]=r[i][0]!=='$'||i===0}
for(let [t,i] of rs){if(ds[t].rows[i][0]==='$')continue;let p=ds[t].pred[i];if(real[g[map[t][p]]])continue;while(!mark[map[t][p]]){mark[map[t][p]]=true;p=ds[t].pred[p]}}
let first=[],out=[],rows=[];for(let i=0;i<r.length;i++)if(mark[i]){first[g[i]]??=out.length;out.push([]);rows.push(r[i])}
for(let i=1;i<r.length;i++)if(mark[i]){let[t,j]=rs[i],p=ds[t].pred[j],c=ds[t].l[j],o=first[g[map[t][p]]];if(o===undefined)throw Error("bad");out[o].push(c)}
return {rows,out:out.map(a=>a.sort())}}
let cases=0;for(let k=1;k<=3;k++){let w=words(k),sets=Array.from({length:1<<w.length},(_,m)=>w.filter((_,i)=>m>>i&1));for(let s of sets)for(let t of sets){let a=sbwt(s,k),b=sbwt(t,k),x=merge(a.A,b.A,k),z=sbwt([...new Set([...s,...t])],k);if(JSON.stringify(x.rows)!==JSON.stringify(z.arr)||JSON.stringify(x.out)!==JSON.stringify(z.A))throw Error(JSON.stringify({s,t,x,z}));cases++}}
console.log({cases});
