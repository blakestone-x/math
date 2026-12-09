'use strict';
/* Independent exact small checks of max-insertion overlap and swap twins.
   All scores INCLUDE the empty pattern. */
function bits(x) { const a=[]; for(let i=0;x;i++,x>>>=1) if(x&1)a.push(i); return a; }
function ord(a,base) { let z=0; for(const x of a) z=z*base+a.filter(y=>y<x).length+1; return z; }
function vals(p,M) { return bits(M).map(i=>p[i]); }
function gap(p,M) { let prev=-1,ans=0; for(const i of bits(M)){ans=Math.max(ans,i-prev);prev=i} return Math.max(ans,p.length-prev); }
function get(p,B) { let d=new Map(); for(let M=0;M<1<<p.length;M++){const x=ord(vals(p,M),B),g=gap(p,M);if(!d.has(x)||g<d.get(x)[0])d.set(x,[g,M]);} return d; }
function delmax(x,B){if(!x)throw Error('empty'); const a=[];while(x){a.unshift(x%B);x=Math.floor(x/B)}let y=0;for(const z of a)if(z!==a.length)y=y*B+z; return y; }
function permutations(n, use){const p=[];function gen(){if(p.length===n){use(p);return}for(let j=1;j<=n;j++)if(!p.includes(j)){p.push(j);gen();p.pop()}}gen();}
function verifyGap(p) { const m=p.length,B=m+2,D=get(p,B),U=2**m;
 let potential=0,sum=0;
 for(const [code] of D) if(code) potential+=D.get(delmax(code,B))[0];
 for(let Y=1;Y<U;Y++){const a=bits(Y);const t=a.reduce((i,j)=>p[i]>p[j]?i:j);sum+=gap(p,Y^(1<<t));}
 if(potential>sum||sum>U*(Math.ceil(Math.log2(m))+5))throw Error('overlap bound');
 let count=0, sumScore=0;
 for(let x=0;x<=m;x++) { const q=[...p.slice(0,x),m+1,...p.slice(x)];const newKeys=new Set();
  for(const [, [,M]] of D){const a=bits(M).map(i=>i<x?i:i+1);a.push(x);a.sort((a,b)=>a-b);const code=ord(a.map(i=>q[i]),B);if(newKeys.has(code))throw Error('new max erased identity');newKeys.add(code);if(D.has(code))count++;}
  const nD=get(q,B).size; sumScore+=nD;
  if(nD<2*D.size-[...newKeys].filter(k=>D.has(k)).length)throw Error('candidate lower bound');
 }
 if(count>potential||sumScore<(m+1)*2*D.size-potential)throw Error('gap average');
}
function verifyTwins(p) {
 const n=p.length,B=n+1,U=1<<n,j=n-1,whole=U-1;let tested=0;
 for(let i=0;i<n;i++)for(let k=i+1;k<n;k++){
   if(k-i+Math.abs(p[i]-p[k])>3)continue;
   let R=0;for(let j=0;j<n;j++)if(i<j&&j<k||Math.min(p[i],p[k])<p[j]&&p[j]<Math.max(p[i],p[k]))R|=1<<j;
   const free=whole^((1<<i)|(1<<k)|R);let count=0;
   for(let Z=free;;Z=(Z-1)&free){
    if(ord(vals(p,Z|1<<i),B)!==ord(vals(p,Z|1<<k),B))throw Error('twin mismatch');
    count++; if(!Z)break;
   }
   if(count<2**(n-3))throw Error('too few twins');tested++;
 }
 return tested;
}
let mcount=0;for(let m=1;m<=6;m++)permutations(m,p=>{verifyGap(p);mcount++});
let ncount=0,tcount=0;for(let n=2;n<=7;n++)permutations(n,p=>{tcount+=verifyTwins(p);ncount++});
console.log('gap lower bound: '+mcount+' complete parents through m=6');
console.log('swap injection: '+tcount+' close pairs across '+ncount+' permutations through n=7');

/* Published row 33: geometry only. Exact scores are pinned in proof notes. */
const row33=[13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21];
function breadth(p,circular){const n=p.length;let best=Infinity;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){const d=j-i;best=Math.min(best,(circular?Math.min(d,n-d):d)+Math.abs(p[i]-p[j]));}return best;}
if(breadth(row33,true)!==7||!row33.every((x,i)=>row33.indexOf(x)===i&&x>=1&&x<=33))throw Error('row33 circular breadth');
let loss=[0,0,0];
for(let cut=0;cut<33;cut++){const p=[...row33.slice(cut),...row33.slice(0,cut)];for(let g=0;g<=33;g++){const q=[...p.slice(0,g),34,...p.slice(g)];const b=breadth(q,false);loss[b>=4?0:b-1]++;}}
if(JSON.stringify(loss)!==JSON.stringify([926,66,130]))throw Error('row34 geometry distribution');
const certified33=6617973188, certifiedLower34=13166277450;
const badUpper=certified33+2**33-2**31;
if(badUpper!==13060424132||certifiedLower34-badUpper!==105853318)throw Error('row34 comparison');
console.log('row33 circular breadth=7 over 528 pairs (values 26 and 29: 4+3)');
console.log('row34 geometry: 926 breadth >=4, 66 breadth 2, 130 breadth 3');
console.log('pinned-score arithmetic: bad upper='+badUpper+', strict witness gap='+(certifiedLower34-badUpper));
