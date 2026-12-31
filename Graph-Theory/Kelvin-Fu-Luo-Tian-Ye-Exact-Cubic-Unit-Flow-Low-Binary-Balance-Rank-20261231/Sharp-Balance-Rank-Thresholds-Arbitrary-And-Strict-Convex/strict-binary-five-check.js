"use strict";
const assert=(b,m)=>{if(!b)throw Error(m)};
const bits=n=>{let c=0;while(n){c+=n&1;n>>>=1}return c};
const stats={systems:0,rank5:0,geometryValid:0,rainbowAll:0,residualBases:0,linearBasis:0,subsets:0,nonrainbowSubsets:0,families:0,signed:0,z4:0,noz4:0,parallel:0,convex:0};
const byrank={};
let rem=Array(5).fill(3),labels=[],fam=new Map();
function span(rows){let s=new Set([0]);for(let r of rows)for(let x of [...s])s.add(x^r);return s}
function rainbow(rows,L){let p=Array(L).fill(0);rows.forEach((r,i)=>{for(let l=0;l<L;l++)if(r>>l&1)p[l]|=1<<i});let used=Array(rows.length).fill(0);p.sort((a,b)=>bits(b)-bits(a));function rec(i){if(i===L)return true;let q=p[i],f=0;for(let j=0;j<rows.length;j++)if(q>>j&1)f|=used[j];for(let c=1;c<8;c*=2)if(!(f&c)){for(let j=0;j<rows.length;j++)if(q>>j&1)used[j]|=c;if(rec(i+1))return true;for(let j=0;j<rows.length;j++)if(q>>j&1)used[j]^=c}return false}return rec(0)}
function test(){stats.systems++;let rows=Array(5).fill(0);labels.forEach((p,i)=>{for(let j=0;j<5;j++)if(p>>j&1)rows[j]|=1<<i});let sp=span(rows);if(sp.size!==32)return;stats.rank5++;
for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)for(let k=j+1;k<5;k++)if(bits(rows[i]^rows[j]^rows[k])===1)return;stats.geometryValid++;
let L=labels.length,all=[...sp].filter(r=>bits(r)===3);if(rainbow(all,L)){stats.rainbowAll++;return}stats.residualBases++;
if(rows.some((r,i)=>rows.some((s,j)=>j<i&&bits(r&s)>1)))return;stats.linearBasis++;
let extra=all.filter(r=>!rows.includes(r)&&rows.every(s=>bits(r&s)<=1));function rec(i){
 if(i===extra.length){stats.subsets++;if(rainbow(rows,L))return;stats.nonrainbowSubsets++;
 let sorted=[...rows].sort((a,b)=>a-b),key=L+":"+sorted.join(",");if(!fam.has(key))fam.set(key,{L,rows:sorted});return}
 rec(i+1);let r=extra[i];if(rows.every(s=>bits(r&s)<=1)){rows.push(r);rec(i+1);rows.pop()}
}
rec(0)}
function enumerate(p){if(p===32){if(rem.every(x=>x===0))test();return}let js=[];for(let j=0;j<5;j++)if(p>>j&1)js.push(j);let m=Math.min(...js.map(j=>rem[j]));for(let c=0;c<=m;c++){js.forEach(j=>rem[j]-=c);for(let z=0;z<c;z++)labels.push(p);enumerate(p+1);for(let z=0;z<c;z++)labels.pop();js.forEach(j=>rem[j]+=c)}}
enumerate(1);stats.families=fam.size;

function gcd(a,b){return b?gcd(b,a%b):Math.abs(a)}
function det(M){let A=M.map(r=>[...r]),n=A.length,s=1,d=1;if(!n)return 1;for(let i=0;i<n-1;i++){let j=A.findIndex((r,k)=>k>=i&&r[i]);if(j<0)return 0;if(j!==i){[A[i],A[j]]=[A[j],A[i]];s=-s}let p=A[i][i];for(let j=i+1;j<n;j++)for(let k=i+1;k<n;k++){let u=A[j][k]*p-A[j][i]*A[i][k];assert(Number.isSafeInteger(u),"safe determinant numerator");let x=u/d;assert(Number.isSafeInteger(x),"exact determinant quotient");A[j][k]=x}for(let j=i+1;j<n;j++)A[j][i]=0;d=p}return s*A[n-1][n-1]}
function kernel(B,L){let A=B.map((r,i)=>({r:[...r],i})),p=[],I=[],d=0;for(let j=0;j<L&&d<A.length;j++){let t=A.findIndex((v,i)=>i>=d&&v.r[j]);if(t<0)continue;[A[d],A[t]]=[A[t],A[d]];p.push(j);I.push(A[d].i);let q=A[d].r[j];for(let i=d+1;i<A.length;i++)if(A[i].r[j]){let a=A[i].r[j];let r=A[i].r.map((x,k)=>q*x-a*A[d].r[k]);assert(r.every(Number.isSafeInteger),"safe elimination");let g=r.reduce(gcd,0);if(g)r=r.map(x=>x/g);assert(r.every(Number.isSafeInteger),"exact gcd normalization");A[i].r=r}d++}
let F=Array.from({length:L},(_,i)=>i).filter(i=>!p.includes(i)),M=I.map(i=>p.map(j=>B[i][j])),D=det(M);assert(D!==0,"nonzero pivot determinant");let V=Array.from({length:L},()=>Array(F.length).fill(0));for(let h=0;h<F.length;h++){let f=F[h];V[f][h]=D;for(let i=0;i<d;i++)V[p[i]][h]=det(M.map((r,k)=>r.map((x,j)=>j===i?-B[I[k]][f]:x)))}assert(B.every(r=>F.every((_,h)=>r.reduce((s,x,j)=>s+x*V[j][h],0)===0)),"exact kernel identities");return V}
function geometry(B,L){
let V=kernel(B,L),d=V[0].length,rank=L-d,st=byrank[rank]??={parallel:0,convex:0};
if(V.some(v=>v.every(x=>!x))||V.some((v,i)=>V.some((w,j)=>j<i&&v.every((x,a)=>v.every((y,b)=>x*w[b]===y*w[a]))))){stats.parallel++;st.parallel++;return}
let fail=false;for(let i=0;i<L&&!fail;i++){let S=[];function rec(j){if(S.length===d){let A=Array.from({length:d},(_,k)=>S.map(l=>V[l][k])),D=det(A);if(!D)return;let nums=[];for(let a=0;a<d;a++)nums.push(det(A.map((r,k)=>r.map((x,j)=>j===a?V[i][k]:x))));if(nums.reduce((s,x)=>s+Math.abs(x),0)<=Math.abs(D)){assert(nums.filter(Boolean).length>=2,"nontrivial convex witness");assert(V[i].every((x,k)=>D*x===nums.reduce((s,a,j)=>s+a*V[S[j]][k],0)),"exact coefficient identity");fail=true}return}for(let k=j;k<L&&!fail;k++)if(k!==i){S.push(k);rec(k+1);S.pop()}}rec(0)}
assert(fail,"unclassified strict convex signed family");stats.convex++;st.convex++;
}

for(let {L,rows} of fam.values()){
 let k=rows.length,Es=[];for(let e=0;e<1<<L;e++)if(rows.every(r=>bits(r&e)===1))Es.push(e);
 let ds=Array.from({length:k+L},(_,i)=>i),find=i=>ds[i]===i?i:(ds[i]=find(ds[i])),B=Array.from({length:k},()=>Array(L).fill(0)),extra=[];
 rows.forEach((r,i)=>{for(let l=0;l<L;l++)if(r>>l&1){B[i][l]=1;let a=find(i),b=find(k+l);if(a!==b)ds[a]=b;else extra.push([i,l])}});
 function z4(){for(let e of Es){let dsu=Array.from({length:L},(_,i)=>i),sg=Array(L).fill(1);
 function root(i){if(dsu[i]===i)return i;let p=dsu[i];dsu[i]=root(p);sg[i]*=sg[p];return dsu[i]}
 let ok=true;for(let i=0;i<k;i++){let a=[];for(let j=0;j<L;j++)if(B[i][j]&&!(e>>j&1))a.push(j);assert(a.length===2,"exact one even");let [x,y]=a,rx=root(x),ry=root(y),t=B[i][x]*B[i][y]*sg[x]*sg[y];if(rx===ry){if(t!==1){ok=false;break}}else{dsu[rx]=ry;sg[rx]=t}}
 if(ok){let X=Array.from({length:L},(_,i)=>{if(e>>i&1)return 2;root(i);return sg[i]});assert(B.every(r=>(r.reduce((s,a,j)=>s+a*X[j],0)&3)===0),"exact Z4 witness");return true}}
 return false}
 for(let mask=0;mask<(1<<extra.length);mask++){for(let j=0;j<extra.length;j++){let [i,l]=extra[j];B[i][l]=(mask>>j&1)?-1:1}stats.signed++;if(z4()){stats.z4++;continue}stats.noz4++;geometry(B,L)}
}
const expected={systems:35775,rank5:27254,geometryValid:15637,rainbowAll:14675,residualBases:962,linearBasis:320,subsets:1920,nonrainbowSubsets:1920,families:840,signed:36044,z4:4930,noz4:31114,parallel:30524,convex:590};for(let key of Object.keys(expected))assert(stats[key]===expected[key],"terminal "+key);assert(stats.noz4===stats.parallel+stats.convex,"exhaustive terminal");
console.log(JSON.stringify({stats,byrank}));
