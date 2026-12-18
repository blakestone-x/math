console.log(JSON.stringify((()=>{
"use strict";
function* perms(a){if(!a.length){yield [];return;}for(let i=0;i<a.length;i++)for(const p of perms([...a.slice(0,i),...a.slice(i+1)]))yield[a[i],...p]}
function standard(a){const m=new Map([...a].sort((x,y)=>x-y).map((v,i)=>[v,i+1]));return a.map(v=>m.get(v));}
function inv(p){const q=[];p.forEach((v,i)=>q[v-1]=i+1);return q;}
function desc(p){let k=0;for(let i=1;i<p.length;i++)if(p[i]<p[i-1])k++;return Math.min(k,2);}
const pair=p=>[desc(p),desc(inv(p))], h=p=>Math.min(...pair(p))<=1;
function first(p,skew){let z=skew?Infinity:0;for(let i=0;i<p.length-1;i++){z=skew?Math.min(z,p[i]):Math.max(z,p[i]);if(z===(skew?p.length-i:i+1))return standard(p.slice(0,i+1));}return p;}
function flags(p){const d=pair(p);if(!d[0])return {d,plus:[0,0],minus:[0,0]};const q=d[0]===1?p:inv(p), j=q.findIndex((v,i)=>q[i+1]<v)+1,s=new Set(q.slice(0,j)), w=q.map((_,i)=>s.has(i+1)?"L":"R").join("");return {d,plus:w.startsWith("L")?[0,0]:d,minus:!(/L.*R/.test(w))?[0,0]:d};}
function plus(a,b,delta=0){return a.map((x,i)=>Math.min(2,x+b[i]+delta));}
function qualifying(p,bs,root,signatures){for(let i=0;i<bs.length;i++)for(let j=i+1;j<bs.length;j++){const q=root.slice(i,j+1);if(Math.max(...q)-Math.min(...q)!==j-i)continue;const d0=pair(standard(q));let d=d0;for(let x=i;x<=j;x++)d=plus(d,signatures[x].d); const real=h(standard(p.slice(bs[i].a,bs[j].b)));if(real!==(Math.min(...d)<=1))throw Error("G1 compile");if(real)return false;if(j===i+1){const skew=q[0]>q[1],f=skew?signatures[j].minus:signatures[j].plus;const realPart=pair(first(bs[j].s,skew));if(f.join()!==realPart.join())throw Error("G2/G3 prefix compile");if(Math.min(...plus(signatures[i].d,f,Number(skew)))<=1)return false;}}return true}
let count=0, enc=0, pass=0, guards=0;
for(let n=1;n<=8;n++)for(const p of perms(Array.from({length:n},(_,i)=>i+1))){count++;const all=[];for(let i=0;i<n;i++){all[i]=[];for(let j=i+1;j<=n;j++){const s=p.slice(i,j);if(Math.max(...s)-Math.min(...s)!==s.length-1)continue;const q=standard(s);if(!h(q))continue;const f=flags(q);if(f.plus.join()!==pair(first(q,false)).join()||f.minus.join()!==pair(first(q,true)).join())throw Error("flag error");guards++;all[i].push({a:i,b:j,s:q,min:Math.min(...s),f});}}
let result=[];
function walk(i,bs){if(i<n){for(const x of all[i])walk(x.b,[...bs,x]);return;}enc++;const root=standard(bs.map(z=>z.min));if(qualifying(p,bs,root,bs.map(z=>z.f)))result.push(root);}
walk(0,[]);
if(result.length!==1)throw Error("not canonical: "+[p,result]);pass++;
}
return {permutations:count,allHInflationEncodings:enc,uniquePasses:pass,flagChecks:guards};
})()));
