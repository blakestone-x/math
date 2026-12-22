// Explicit finite presentation reduction and Hamming-cost certificate.
const f=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){let v=[a,b,c];if(v.find(x=>x!==0)===1)f.push(v)}
const le=(a,b)=>a.every((x,i)=>x===0||x===b[i]),cmp=(a,b)=>le(a,b)||le(b,a);
const n=f.length,E=[],EI=Array.from({length:n},()=>Array(n).fill(-1));
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(cmp(f[i],f[j])||cmp(f[i],f[j].map(x=>-x))){EI[i][j]=EI[j][i]=E.length;E.push([i,j])}
const inT=new Set(), seen=new Set([0]);let Q=[0];
for(let h=0;h<Q.length;h++){const i=Q[h];for(let j=0;j<n;j++)if(EI[i][j]>=0&&!seen.has(j)){seen.add(j);Q.push(j);inT.add(EI[i][j])}}
const ids=Array(E.length).fill(0);let g=0;for(let i=0;i<E.length;i++)if(!inT.has(i))ids[i]=++g;
const edge=(i,j)=>ids[EI[i][j]]*(i<j?1:-1),inv=w=>w.slice().reverse().map(x=>-x);
function red(w){const r=[];for(let x of w){if(!x)continue;if(r.length&&r[r.length-1]===-x)r.pop();else r.push(x)}return r}
let rel=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)if(EI[a][b]>=0&&EI[b][c]>=0&&EI[c][a]>=0)rel.push({w:red([edge(a,b),edge(b,c),edge(c,a)]),c:1n});
let orig=Array.from({length:g},(_,i)=>({w:[i+1],c:0n})),steps=[];
function replace(o,x,v,e){let w=[],u=0n;for(let s of o.w){if(Math.abs(s)===x){w.push(...(s===x?v:inv(v)));u++;}else w.push(s)}return {w:red(w),c:o.c+u*e}}
while(true){
 let idx=-1,ix=-1;
 for(let i=0;i<rel.length;i++){let w=rel[i].w;for(let p=0;p<w.length;p++){const x=Math.abs(w[p]);if(w.filter(z=>Math.abs(z)===x).length===1&&(idx<0||w.length<rel[idx].w.length)){idx=i;ix=p}}}
 if(idx<0)break;
 const o=rel[idx],w=o.w,s=w[ix],x=Math.abs(s);
 // from A*x^sign*B=id, x^sign=A^-1 B^-1.
 let v=red([...inv(w.slice(0,ix)),...inv(w.slice(ix+1))]);if(s<0)v=inv(v);
 steps.push({x,word:v,c:String(o.c)});
 rel=rel.filter((_,i)=>i!==idx).map(r=>replace(r,x,v,o.c));orig=orig.map(r=>replace(r,x,v,o.c));
}
const nonzero=rel.filter(r=>r.w.length),vars=[...new Set(orig.flatMap(r=>r.w.map(Math.abs)))];
if(vars.length!==1||nonzero.length!==1||nonzero[0].w.length!==2||nonzero[0].w[0]!==nonzero[0].w[1])throw Error("not reduced C2");
const h=vars[0],c2=nonzero[0].c;
let sum=0n,max=0n;
for(let i=0;i<orig.length;i++){const r=orig[i],cc=r.c+BigInt(r.w.length)*c2;sum+=cc;if(cc>max)max=cc}
if(steps.length!==g-1)throw Error("bad elimination");
console.log(JSON.stringify({vertices:n,edges:E.length,tree:[...inT],generators:g,steps,last:{generator:h,word:nonzero[0].w,defect:String(c2)},originalWordCosts:orig.map(r=>({w:r.w,c:String(r.c)})),sum:String(sum),max:String(max),sufficientQ:(2n**BigInt(E.length+1)*sum+1n).toString()}));
