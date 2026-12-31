"use strict";
const assert=(b,m)=>{if(!b)throw Error(m)};
const bits=n=>{let c=0;while(n){c+=n&1;n>>>=1}return c};
const stats={systems:0,rank5:0,geometryValid:0,rainbowAll:0,residualBases:0,signedBases:0,z4:0,noZ4:0,zeroOrParallel:0,strictConvexExcluded:0};
let rem=Array(5).fill(3),labels=[];
function span(rows){let s=new Set([0]);for(let r of rows)for(let x of [...s])s.add(x^r);return s}
function rainbow(rows,L){let p=Array(L).fill(0);rows.forEach((r,i)=>{for(let l=0;l<L;l++)if(r>>l&1)p[l]|=1<<i});let used=Array(rows.length).fill(0);p.sort((a,b)=>bits(b)-bits(a));function rec(i){if(i===L)return true;let q=p[i],f=0;for(let j=0;j<rows.length;j++)if(q>>j&1)f|=used[j];for(let c=1;c<8;c*=2)if(!(f&c)){for(let j=0;j<rows.length;j++)if(q>>j&1)used[j]|=c;if(rec(i+1))return true;for(let j=0;j<rows.length;j++)if(q>>j&1)used[j]^=c}return false}return rec(0)}
function findZ4(B,L){let A=B.map(r=>r.map(x=>(x+4)&3)),piv=[],r=0;
for(let j=0;j<L&&r<5;j++){let i=A.findIndex((a,k)=>k>=r&&(a[j]&1));if(i<0)continue;[A[i],A[r]]=[A[r],A[i]];let d=A[r][j];for(let t=0;t<L;t++)A[r][t]=(A[r][t]*d)&3;for(let k=0;k<5;k++)if(k!==r){let d=A[k][j];for(let t=0;t<L;t++)A[k][t]=(A[k][t]-d*A[r][t]+16)&3}piv.push(j);r++}
assert(r===5,"mod4 pivot");
let free=Array.from({length:L},(_,i)=>i).filter(i=>!piv.includes(i)),x=Array(L).fill(0);
function rec(t){if(t===free.length){for(let i=0;i<5;i++){let q=0;for(let j of free)q+=A[i][j]*x[j];x[piv[i]]=(-q)&3;if(!x[piv[i]])return false}assert(B.every(r=>(r.reduce((a,v,i)=>a+v*x[i],0)&3)===0),"mod4 witness");return true}for(let c=1;c<4;c++){x[free[t]]=c;if(rec(t+1))return true}return false}
return rec(0)}
function det(A){let n=A.length;if(n===0)return 1;if(n===1)return A[0][0];let d=0;for(let j=0;j<n;j++)if(A[0][j])d+=(j%2?-1:1)*A[0][j]*det(A.slice(1).map(r=>r.filter((_,i)=>i!==j)));assert(Number.isSafeInteger(d),"exact determinant");return d}
function kernelColumns(B,L){let A=B.map(r=>r.map(x=>x&1)),p=[],r=0;for(let j=0;j<L&&r<5;j++){let i=A.findIndex((a,k)=>k>=r&&a[j]);if(i<0)continue;[A[i],A[r]]=[A[r],A[i]];for(let k=r+1;k<5;k++)if(A[k][j])for(let t=j;t<L;t++)A[k][t]^=A[r][t];p.push(j);r++}assert(r===5,"binary pivots");let F=Array.from({length:L},(_,i)=>i).filter(i=>!p.includes(i)),M=B.map(r=>p.map(i=>r[i])),D=det(M),V=Array.from({length:L},()=>Array(F.length).fill(0));assert(D&1,"odd determinant");for(let h=0;h<F.length;h++){let f=F[h];V[f][h]=D;for(let i=0;i<5;i++)V[p[i]][h]=det(M.map((r,k)=>r.map((x,j)=>j===i?-B[k][f]:x)))}assert(B.every(r=>F.every((_,h)=>r.reduce((s,x,j)=>s+x*V[j][h],0)===0)),"kernel exact");return V}
function incompatible(B,L){const V=kernelColumns(B,L),d=L-5;
if(V.some(v=>v.every(x=>!x))||V.some((v,i)=>V.some((w,j)=>j<i&&v.every((x,a)=>v.every((y,b)=>x*w[b]===y*w[a]))))){stats.zeroOrParallel++;return}
assert(d===3&&L===8,"remaining dimension");
let bad=false;for(let i=0;i<L&&!bad;i++){let S=[];function rec(j){if(S.length===d){let A=Array.from({length:d},(_,k)=>S.map(l=>V[l][k])),D=det(A);if(!D)return;let nums=[];for(let a=0;a<d;a++)nums.push(det(A.map((r,k)=>r.map((x,j)=>j===a?V[i][k]:x))));let sum=nums.reduce((a,b)=>a+Math.abs(b),0);if(sum<=Math.abs(D)){assert(nums.filter(Boolean).length>=2,"nontrivial convex witness");assert(V[i].every((x,k)=>D*x===nums.reduce((a,b,j)=>a+b*V[S[j]][k],0)),"exact coefficient identity");bad=true}return}for(let k=j;k<L&&!bad;k++)if(k!==i){S.push(k);rec(k+1);S.pop()}}
rec(0)}
assert(bad,"unclassified strict convex basis");stats.strictConvexExcluded++}
function signCases(rows,L){let ds=Array.from({length:5+L},(_,i)=>i),find=i=>ds[i]===i?i:(ds[i]=find(ds[i])),B=Array.from({length:5},()=>Array(L).fill(0)),extra=[];
rows.forEach((r,i)=>{for(let l=0;l<L;l++)if(r>>l&1){B[i][l]=1;let a=find(i),b=find(5+l);if(a!==b)ds[a]=b;else extra.push([i,l])}});
for(let mask=0;mask<(1<<extra.length);mask++){for(let j=0;j<extra.length;j++){let [i,l]=extra[j];B[i][l]=(mask>>j&1)?-1:1}stats.signedBases++;if(findZ4(B,L)){stats.z4++;continue}stats.noZ4++;incompatible(B,L)}}
function test(){stats.systems++;let rows=Array(5).fill(0);labels.forEach((p,i)=>{for(let j=0;j<5;j++)if(p>>j&1)rows[j]|=1<<i});let sp=span(rows);if(sp.size!==32)return;stats.rank5++;
for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)for(let k=j+1;k<5;k++)if(bits(rows[i]^rows[j]^rows[k])===1)return;stats.geometryValid++;
let all=[...sp].filter(r=>bits(r)===3);
if(rainbow(all,labels.length)){stats.rainbowAll++;return}stats.residualBases++;signCases(rows,labels.length)}
function rec(p){if(p===32){if(rem.every(x=>x===0))test();return}let js=[];for(let j=0;j<5;j++)if(p>>j&1)js.push(j);let m=Math.min(...js.map(j=>rem[j]));for(let c=0;c<=m;c++){js.forEach(j=>rem[j]-=c);for(let z=0;z<c;z++)labels.push(p);rec(p+1);for(let z=0;z<c;z++)labels.pop();js.forEach(j=>rem[j]+=c)}}
rec(1);
const expected={systems:35775,rank5:27254,geometryValid:15637,rainbowAll:14675,residualBases:962,signedBases:9344,z4:6652,noZ4:2692,zeroOrParallel:2122,strictConvexExcluded:570};for(let k in expected)assert(stats[k]===expected[k],"terminal count "+k);
console.log(JSON.stringify(stats));
