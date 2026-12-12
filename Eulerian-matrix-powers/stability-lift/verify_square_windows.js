// Independent exact BigInt prototype; no external modules.
// With Node: node verify_square_windows.js 1025 1030
// Candidate ratios use floats only to select a rational test point. All signs are exact.
'use strict';

function rows(n) {let A=[[1n]];for(let m=1;m<=n;m++){let last=A[m-1],r=[0n];for(let j=1;j<=m;j++)r[j]=BigInt(m-j+1)*(last[j-1]??0n)+BigInt(j)*(last[j]??0n);A.push(r)}return A}
function square(A,n){let a=Array(n).fill(0n);for(let j=1;j<=n;j++)for(let k=j;k<=n;k++)a[j-1]+=A[n][k]*A[k][j];return a}
function sign(z){return z>0n?1:z<0n?-1:0}
function exact(a,m,e,l=0,r=a.length-1){let y=a[r];if(e>=0){let N=m<<BigInt(e);for(let k=r-1;k>=l;k--) y=a[k]-y*N;}else{let es=BigInt(-e);for(let k=r-1;k>=l;k--)y=(a[k]<<(es*BigInt(r-k)))-y*m;}return y}
function ge(a,b,m,e){return e>=0?(a*m<<BigInt(e))>=b:a*m>=(b<<BigInt(-e))}
function win(a,m,e,k,radius){let l=Math.max(0,k-radius),r=Math.min(a.length-1,k+radius),t=Math.max(0,l-1),d=Math.min(a.length-1,r+1);let y=exact(a,m,e,l,r);if(l&1)y=-y;let D=e<0?BigInt(-e):0n,N=e>=0?m<<BigInt(e):m;m=N;if(l>t)y*=m;y<<=D*BigInt(d-r);let lo=y,hi=y;if(t<l){let B=a[t]<<(D*BigInt(d-t));if(t&1)lo-=B;else hi+=B}if(r<d){let B=a[d]*m**BigInt(d-t);if(d&1)lo-=B;else hi+=B}return [lo>0n?1:hi<0n?-1:0,r-l+1]}
function lc(a){return a.every((x,i)=>x>0n&&(i===0||i===a.length-1||x*x>=a[i-1]*a[i+1]))}
function cert(a,method,check=false){let n=a.length,count=0,last=1,k=0,span=0,spent=0,num=0,falls=0,h={};for(let o=-2*n-8;o<=2*n+8;o++){let target=2+Math.floor((3*n)/(1+o*o)),bits=0;while(2**bits<target)bits++;for(let M=2**bits;M<2**(bits+1);M++){let m=BigInt(M),e=o-bits,s=0;num++;if(method==='full'){s=sign(exact(a,m,e));spent+=n;span+=n}else{
while(k+1<a.length&&ge(a[k+1],a[k],m,e))k++;
for(let radius=1;radius<n;radius*=2){let [x,w]=win(a,m,e,k,radius);spent+=w;if(x){s=x;span+=w;h[radius]=(h[radius]??0)+1;break}if(w===n)break;}
if(!s){s=sign(exact(a,m,e));spent+=n;span+=n;falls++}
if(check&&s!==sign(exact(a,m,e)))throw Error('sign mismatch')}
if(s&&s!==last){count++;last=s}}}if(last!==((n-1)%2?-1:1))count++;return {n,count,num,span,spent,falls,h}}

function log2approx(a){let bl=a.toString(2).length,k=Math.max(0,bl-52);return k+Math.log2(Number(a>>BigInt(k)))}
function point(m,e){while((m&1)===0){m>>=1;e++}let k=32-Math.clz32(m);return {m,e,E:e+k,D:m/2**k,key:m+':'+e};}
function cmp(a,b){return a.E-b.E||a.D-b.D}
function evalMaker(a){let k=0,r=1,last=null,steps=0,samples=0,falls=0;return {run(x){if(last&&cmp(x,last)<0){k=0;r=1}last=x;let m=BigInt(x.m),e=x.e;samples++;
 while(k+1<a.length&&ge(a[k+1],a[k],m,e))k++;
 let rad=(samples%16===0)?Math.max(1,r>>1):r;
 for(;rad<a.length;rad*=2){let [s,w]=win(a,m,e,k,rad);steps+=w;if(s){r=rad;return s;}if(w===a.length)break;}falls++;steps+=a.length;return sign(exact(a,m,e));},stats(){return {steps,samples,falls}}};}
function countRoots(samples,n){let count=0,s=1;for(let q of samples)if(q.s&&q.s!==s){count++;s=q.s}if(s!==((n-1)%2?-1:1))count++;return count;}
function sparse(a){let n=a.length,exactSign=evalMaker(a),M=new Map(),ratios=[];
for(let k=1;k<n-1;k++){let v=(log2approx(a[k-1])-log2approx(a[k+1]))/2,e=Math.floor(v)-19,m=Math.round(2**(v-e));ratios.push(point(m,e))}
for(let p of ratios.sort(cmp))if(!M.has(p.key)){p.s=exactSign.run(p);M.set(p.key,p)}
let list=[...M.values()].filter(p=>p.s).sort(cmp),first=countRoots(list,n),history=[{first,...exactSign.stats()}],end=(n-1)%2?-1:1;
if(first===n-1)return {n,history,roots:first};
for(let [f,select]of [[1,true],[1,false],[2,false],[4,false],[8,false],[16,false]]){let i=0;
  for(let o=-2*n-8;o<=2*n+8;o++){let target=f*(2+Math.floor((3*n)/(1+o*o))),bits=0;while(2**bits<target)bits++;
   for(let m=2**bits;m<2**(bits+1);m++){let p=point(m,o-bits);if(M.has(p.key))continue;
    while(i<list.length&&cmp(list[i],p)<0)i++;
    if(select&&(i?list[i-1].s:1)!==(i<list.length?list[i].s:end))continue;
    p.s=exactSign.run(p);M.set(p.key,p);
   }
  }
  list=[...M.values()].filter(p=>p.s).sort(cmp);let found=countRoots(list,n);history.push({f,select,found,...exactSign.stats()});if(found===n-1)return {n,history,roots:found};
}
return {n,history,roots:countRoots(list,n)};
}

const lo=Number(process.argv[2]??1),hi=Number(process.argv[3]??lo);
if(!Number.isSafeInteger(lo)||!Number.isSafeInteger(hi)||lo<1||hi<lo||hi>10000)throw Error('range');
const A=rows(hi);
for(let n=lo;n<=hi;n++){
 let q=square(A,n);
 if(!lc(q)||q[0]<=0n||q.at(-1)!==1n)throw Error('bad input row '+n);
 const w=sparse(q);
 if(w.roots!==n-1)throw Error('incomplete exact certificate row '+n);
 console.log(JSON.stringify(w));
}
