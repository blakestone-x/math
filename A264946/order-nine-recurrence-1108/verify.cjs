// Node 18+: node verify.cjs [canonical A264946.seq or recurrence.json]
// Exact symbolic verification. The input is parsed as arithmetic, never executed.
'use strict';
const fs=require('node:fs'), assert=require('node:assert/strict');
const bundled=JSON.parse(fs.readFileSync(require('node:path').join(__dirname,'recurrence.json'),'utf8')).map(row=>row.map(BigInt));
function parseSource(raw){
const entry=raw;
const match=entry.split(/\r?\n/).find(x=>x.includes('Conjectured recurrence of order 9 and degree 13:'));
assert(match,'Canonical recurrence line missing');
const line=match.split('degree 13: ')[1].split(' = 0.')[0];
const coeff=[];let last=0;
for(const e of line.matchAll(/a\(n(?: \+ (\d+))?\)/g)){
 assert(coeff[Number(e[1]??0)]===undefined);
 coeff[Number(e[1]??0)]=line.slice(last,e.index).trim().replace(/\*\s*$/,'');
 last=e.index+e[0].length;
}
assert(last===line.length && coeff.length===10 && [...Array(10).keys()].every(i=>typeof coeff[i]==='string'&&/^[\dn+\-^*() ]+$/.test(coeff[i])));

 return coeff.map(parse);
}

const trim=a=>{while(a.length&&a.at(-1)===0n)a.pop();return a;};
const add=(a,b)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n)));
const neg=a=>a.map(x=>-x), sub=(a,b)=>add(a,neg(b)),sc=(a,n)=>trim(a.map(x=>x*n)),sh=(a,k)=>a.length?[...Array(k).fill(0n),...a]:[];
function mul(a,b){if(!a.length||!b.length)return [];let q=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)if(a[i])for(let j=0;j<b.length;j++)if(b[j])q[i+j]+=a[i]*b[j];return trim(q);}
const pow=(a,n)=>{if(n<0)throw Error("pow");let b=[1n];while(n){if(n%2)b=mul(a,b);n=Math.floor(n/2);if(n)a=mul(a,a);}return b;}, der=a=>a.slice(1).map((x,i)=>x*BigInt(i+1));
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;}
function content(a){let g=0n;for(const x of a){g=gcd(g,x);if(g===1n)break;}return g;}
const sdiv=(a,g)=>a.map(x=>x/g);
function prim(a){return a.length?sdiv(a,content(a)) : [];}
function gcdp(a,b){a=prim(a);b=prim(b);while(b.length){while(a.length>=b.length){a=prim(sub(sc(a,b.at(-1)),sh(sc(b,a.at(-1)),a.length-b.length)));} [a,b]=[b,a];}return a.at(-1)<0n?neg(a):a;}
function divp(a,b){if(!b.length)throw Error("div0");let out=Array(Math.max(0,a.length-b.length+1)).fill(0n);while(a.length>=b.length){let k=a.length-b.length;if(a.at(-1)%b.at(-1))throw Error("not exact");let c=a.at(-1)/b.at(-1);out[k]=c;a=sub(a,sh(sc(b,c),k));}if(a.length)throw Error("rem");return trim(out);}
function rat(n,d=[1n]){if(!n.length)return [[],[1n]];if(!d.length)throw Error("rat0");let g=gcdp(n,d);if(g.length>1){n=divp(n,g);d=divp(d,g);}let h=gcd(content(n),content(d));if(d.at(-1)<0n)h=-h;return [sdiv(n,h),sdiv(d,h)];}
const rplus=(a,b)=>rat(add(mul(a[0],b[1]),mul(b[0],a[1])),mul(a[1],b[1])), rneg=a=>[neg(a[0]),a[1]], rsub=(a,b)=>rplus(a,rneg(b)), rmult=(a,b)=>rat(mul(a[0],b[0]),mul(a[1],b[1])), rdiv=(a,b)=>rat(mul(a[0],b[1]),mul(a[1],b[0])),rsc=(a,x)=>rat(sc(a[0],x),a[1]), rd=a=>rat(sub(mul(der(a[0]),a[1]),mul(a[0],der(a[1]))),pow(a[1],2)),rp=(a,i)=>i<0?rat(pow(a[1],-i),pow(a[0],-i)):rat(pow(a[0],i),pow(a[1],i)), K=x=>[[BigInt(x)],[1n]], zero=rat([]), one=K(1), T=rat([0n,1n]);
const fold=(values)=>values.reduce(rplus,zero);
function parse(expr){const toks=expr.match(/\d+|n|[+*^()-]/g);let i=0;function atom(){if(toks[i]==='+'){i++;return atom();} if(toks[i]==='-'){i++;return neg(atom());}let t=toks[i++],a;if(t==='('){a=sum();if(toks[i++]!==')')throw Error("paren");}else if(t==='n')a=[0n,1n];else a=[BigInt(t)];if(toks[i]==='^'){i++;a=pow(a,Number(toks[i++]));}return a;}function prod(){let a=atom();while(toks[i]==='*'){i++;a=mul(a,atom());}return a;}function sum(){let a=prod();while(toks[i]==='+'||toks[i]==='-'){const s=toks[i++];a=(s==='+'?add:sub)(a,prod());}return a;}const a=sum();if(i!==toks.length)throw Error("parse");return a;}

const A=(()=>{
const dx=[0n,1n],U=[0n,1n,2n],L=[1n,-2n],M=add([1n],sc(U,2n));
const D0=mul(L,mul(pow(L,3),pow(M,3))),D1=neg(mul(L,add(mul(pow(dx,2),pow(M,3)),mul(pow(U,2),pow(L,3))))),D2=mul(L,mul(pow(dx,2),pow(U,2))),D=[D0,D1,D2];
const w=[rat(pow(dx,2),pow(L,3)),rat(pow(U,2),pow(M,3))];
const row=[], cubes=[],pp=Array.from({length:4},()=>new Map()),fac=[1n];for(let j=1;j<100;j++)fac.push(fac.at(-1)*BigInt(j));
const put=(a,i,x)=>a.set(i,(a.get(i)||0n)+x);
const mm=(a,b)=>{let c=new Map();for(let [i,x] of a)for(let [j,y] of b)put(c,i+j,x*y);return c;};
for(let k=0;k<=10;k++){let p=new Map();if(k<=3)put(p,[0,100,1,0][k],1n);if(k>=2)for(let [i,x] of row[k-2])put(p,i+1,x);if(k>=3)for(let [i,x] of row[k-3])put(p,i,2n*x);row.push(p);cubes.push(mm(mm(p,p),p));}
for(let j=1;j<=10;j++)for(let [id,c] of cubes[j])for(let f=0;f<3;f++){
 let a=Math.floor(id/100),b=id%100+3*f;if(a%3!==b%3)continue;
 const s=Math.floor(b/3),p=sh(sc(D[f],c),j).slice(0,11);
 pp[a].set(s,add(pp[a].get(s)||[],p));
}
function d(a,j){const b=a%3+3*j,p=(b-a)/3;let s=0n;for(let i=0;i<=a;i++)for(let l=0;l<=a-i;l++){let m=a-i-l;if(Math.min(i+p,l+p,m+p)<0)continue;s+=fac[a]/(fac[i]*fac[l]*fac[m])*(fac[b]/(fac[i+p]*fac[l+p]*fac[m+p]));}return s;}
function flux(a,w){
 let bD=rdiv(rsub(one,rsc(w,27n)),K(6)), cA=rdiv(rsub(rsc(w,27n),one),rsc(w,60n)),cD=rplus(rdiv(rsub(one,rsc(w,27n)),K(60)),rdiv(bD,rsc(w,60n)));
 if(a===0)return [zero,one,zero];
 if(a===1)return [zero,K(9),rsc(bD,-6n)];
 if(a===2)return [rdiv(K(-2),w),rdiv(K(3),w),rdiv(rneg(bD),w)];
 if(a===3)return [zero,rsub(K(27),rsc(cA,12n)),rsub(rsc(bD,-15n),rsc(cD,12n))];
}
let init=Array(5).fill(zero);
for(let i=0;i<2;i++)for(let a=0;a<4;a++)for(let [s,P] of pp[a]){
 if(!P.length)continue;
 let A=flux(a,w[i]), C=rdiv(rmult(rat(P),rp(w[i],1-s)),rmult(rsc(rat(D0),6n),rsub(w[i],w[1-i])));
 for(let j=0;j<s;j++)A[0]=rsub(A[0],rsc(rp(w[i],j),d(a,j)));
 const idx=[0,1+2*i,2+2*i];
 for(let b=0;b<3;b++)init[idx[b]]=rplus(init[idx[b]],rmult(C,A[b]));
}
const conn=Array.from({length:5},()=>Array(5).fill(zero));
for(let i=0;i<2;i++){let j=1+2*i,W=w[i],twp=rmult(T,rd(W)),den=rmult(W,rsub(one,rsc(W,27n)));
 conn[j][j+1]=twp;
 conn[j+1][j]=rdiv(rsc(twp,6n),den);
 conn[j+1][j+1]=rdiv(rmult(twp,rsub(rsc(W,54n),one)),den);
}
const terms=[0n];
for(let i=1;i<=9;i++){
 let s=0n;for(const [id,z] of cubes[i]){let a=Math.floor(id/100),b=id%100;
  if(a%3===b%3)s+=z*d(a,Math.floor(b/3));
 }
 if(s%6n)throw Error('canonical normalization');terms.push(s/6n);
}
return {init,conn,terms};
})();

const raw=process.argv[2] && fs.readFileSync(process.argv[2],'utf8');
const P=raw ? (raw.trimStart().startsWith('[') ? JSON.parse(raw).map(row=>row.map(BigInt)) : parseSource(raw)) : bundled;
assert.deepEqual(P,bundled,'Coefficients differ from the bundled canonical recurrence');
assert(P.length===10 && Math.max(...P.map(p=>p.length))===14);
const f=A.terms;
const ld=[...A.init,...A.conn.flat()].map(z=>z[1]).reduce(mul,[1n]);
const N=A.init.map(([a,b])=>mul(a,divp(ld,b))), C=A.conn.map(z=>z.map(([a,b])=>mul(a,divp(ld,b))));
const td=p=>sh(der(p),1), dl=td(ld);
const Vs=[N];
for(let i=0;i<13;i++)Vs.push(Vs[i].map((a,k)=>{
 let b=sub(mul(td(a),ld),sc(mul(a,dl),BigInt(i+1)));
 for(let l=0;l<5;l++)b=add(b,mul(Vs[i][l],C[l][k]));
 return b;
}));
let ans=Array.from({length:5},()=>[]),boundary=[],pows=Array.from({length:15},(_,i)=>pow(ld,i));
function val(p,t){return p.reduceRight((s,a)=>s*t+a,0n);}
for(let j=0;j<=9;j++){
 let pp=P[j].reduce((s,a,k)=>add(s,sc(pow([BigInt(-j),1n],k),a)),[]);
 for(let i=0;i<pp.length;i++)for(let k=0;k<5;k++)ans[k]=add(ans[k],sh(sc(mul(Vs[i][k],pows[13-i]),pp[i]),9-j));
 for(let k=1;k<=j;k++)boundary=add(boundary,sh([val(P[j],BigInt(k-j))*f[k]],9-j+k));
}
ans[0]=sub(ans[0],mul(boundary,pows[14]));
assert.deepEqual(A.terms.map(String),['0','1','8','56','332','2350','16108','114148','817280','5918424']);
assert(ans.every(a=>a.length===0),'Nonzero residual in the five-dimensional basis');
console.log(JSON.stringify({commonDenominatorDegree:ld.length-1,boundary:boundary.map(String),residuals:ans.map(a=>a.length),initialTerms:A.terms.slice(1).map(String)}));

