// Node.js; exact integer reductions (all moduli and products are small).
// See README.md for the lifting argument making this a one-sided certificate.
const comb=(a,k)=>k===0?[[]]:a.flatMap((v,i)=>comb(a.slice(i+1),k-1).map(s=>[v,...s]));
const assert=(b,msg)=>{if(!b)throw Error(msg)};
const prime=n=>{for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true};
const h=[];const norm=(a,b)=>a*a+a*b+b*b;for(let a=-2;a<=2;a++)for(let b=-2;b<=2;b++)if([0,1,3].includes(norm(a,b)))h.push([a,b]);
const e1=[...h,[-2,0],[-2,2],[0,-2]],e2=[...h,[-2,0],[0,2],[2,-2]],f=[...h.filter(([a,b])=>!(a===-1&&b===-1)&&!(a===-2&&b===1)),[2,0],[0,2],[-2,2],[2,1]];
function runtime(mod){
const m=n=>((n%mod)+mod)%mod;
function pow(a,k){let b=1;for(;k;k>>=1,a=m(a*a))if(k&1)b=m(a*b);return b}
const inv=a=>pow(m(a),mod-2), dot=(a,b)=>m(a[0]*b[1]+a[1]*b[0]), q=a=>m(a[0]*a[1]), dif=(a,b)=>[m(a[0]-b[0]),m(a[1]-b[1])], d=(a,b)=>q(dif(a,b));
const root=n=>{for(let x=2;x<mod;x++)if(pow(x,n)==1&&Array.from({length:n-1},(_,i)=>i+1).every(k=>pow(x,k)!=1))return x;throw Error("root")};
const det=(a,b)=>m(a[0]*b[1]-a[1]*b[0]);
function compute(base, marked, ext=5){
const ordinary=base.filter((_,i)=>!marked.includes(i));
const old=[...new Set(comb(base,2).map(([x,y])=>d(x,y)))].sort((a,b)=>a-b), os=new Set(old);if(old.length!==7||old.includes(0))throw Error("old");
const anchor=comb(ordinary,5).find(a=>comb(a,3).every(([p,q,r])=>det(dif(q,p),dif(r,p))));if(!anchor)throw Error("anchor");
const keys=new Set(base.map(a=>a.join(','))),cand=new Map();
function add(p,anchors,assigned=null){const k=p.join(',');if(keys.has(k)){assert(anchors.length===3,"base lift needs triple");if(assigned)assert(anchors.every((a,i)=>d(a,p)===assigned[i]),"base old-label lift");else assert(anchors.every(a=>d(a,p)===d(anchors[0],p)),"base circumcenter lift");return;}if(cand.has(k))return;const ds=base.map(a=>d(a,p)),extra=[...new Set(ds.filter((v,i)=>!marked.includes(i)&&!os.has(v)))],allExtra=[...new Set(ds.filter(v=>!os.has(v)))];if(extra.length>1||allExtra.length>2)return;const count=old.map(v=>ds.filter(w=>w==v).length);cand.set(k,{p,extra:extra[0],allExtra,count});}
for(const [a,b,c] of comb(anchor,3)){const B=dif(b,a),C=dif(c,a),v=inv(det(B,C));
const sol=(d1,d2,d3)=>{const x=m(d1-d2+q(b)-q(a)),y=m(d1-d3+q(c)-q(a));const P=[m((B[0]*y-C[0]*x)*v),m((x*C[1]-y*B[1])*v)];if (d1==null||d(P,a)===d1 && d(P,b)===d2 && d(P,c)===d3)add(P,[a,b,c],[d1,d2,d3]);};
const x=m(q(b)-q(a)),y=m(q(c)-q(a));add([m((B[0]*y-C[0]*x)*v),m((x*C[1]-y*B[1])*v)],[a,b,c]);
for(const d1 of old)for(const d2 of old)for(const d3 of old)sol(d1,d2,d3)
}
const isAlmost15=mod===1021&&base.length===14;
if(isAlmost15){
 const zero=cand.get("0,0"), missing=cand.get("1,1");
 assert(cand.size===2 && zero && missing,"almost-regular-15 candidate set");
 assert(!os.has(1),"center distance residue must not be an old distance");
 assert(comb(anchor,3).every(([a,b,c])=>![d(a,missing.p),d(b,missing.p),d(c,missing.p)].every((v,_,arr)=>v===arr[0])),"missing vertex cannot be an equidistance candidate");
}
const as=[...cand.values()],count0=old.map(v=>comb(base,2).filter(([x,y])=>d(x,y)==v).length);
const survival=[];
const go=(l,ds,baseExtra,globalExtra)=>{if(ds.length===ext){
const v=[...count0];for(const a of ds)for(let k=0;k<7;k++)v[k]+=a.count[k];for(const [a,b] of comb(ds,2)){const i=old.indexOf(d(a.p,b.p));if(i>=0)v[i]++;}
let dc=0;if(baseExtra!=null){for(const a of ds)for(const b of base)dc+=+(d(a.p,b)==baseExtra);for(const [a,b]of comb(ds,2))dc+=+(d(a.p,b.p)==baseExtra);}
if(v.every(x=>x>=20)&&(baseExtra==null||dc>=20))survival.push({v,ds:ds.map(x=>x.p),baseExtra,globalExtra,dc});
return;
}for(let i=l;i<as.length;i++){const a=as[i], bs=new Set([baseExtra,a.extra].filter(x=>x!=null));if(bs.size>1)continue;const ns=new Set([...globalExtra,...a.allExtra,...ds.map(b=>d(a.p,b.p)).filter(x=>!os.has(x))].filter(x=>x!=null));if(ns.size<=2)go(i+(isAlmost15?1:0),[...ds,a],[...bs][0],[...ns]);}};
go(0,[],undefined,[]);return [as.length,survival];
}
return {compute,root,m,pow,inv};
}
function getP(div){for(let k=Math.ceil(1000/div);;k++)if(prime(k*div+1))return k*div+1;}
const out=[];
for(const [n,omit,add] of [[13,[],true]]){
const P=getP(n), R=runtime(P), w=R.root(n),a=Array.from({length:n},(_,i)=>[R.pow(w,i),R.pow(w,(n-i)%n)]).filter((_,i)=>!omit.includes(i));if(add)a.push([0,0]);
for(const marked of comb(Array.from({length:a.length},(_,i)=>i),3)){const [c,s]=R.compute(a,marked);out.push({n,omit,add,marked,p:P,w,c,s:s.slice(0,5),total:s.length});}}
const P=getP(3), R=runtime(P), w=R.root(3), q=R.m(-w*w), z=R.m(-w);
let works=0,max=0,fails=0,sample=[],candidateCounts=[];for(const a of [e1,e2,f])for(const b of comb(a,14)){const v=b.map(([i,j])=>[R.m(i+q*j),R.m(i+z*j)]);for(const marked of comb(Array.from({length:14},(_,i)=>i),3)){try{const [c,s]=R.compute(v,marked);works++;candidateCounts.push(c);max=Math.max(max,c);if(s.length)sample.push({b,marked,s:s.slice(0,3),total:s.length});}catch(e){fails++;}}}
out.push({P,w,works,max,fails,candidateCounts,sample:sample.slice(0,20),survival:sample.length});
assert(works===255*364&&fails===0,"incomplete classification pass");

const receipt={polygonCases:out.length-1,polygonSurvivors:out.slice(0,-1).reduce((s,r)=>s+r.total,0),latticeRows:works,maxCandidates:max,failures:fails,survivingLatticeRows:sample.length,candidateCountsSha256:require('crypto').createHash('sha256').update(JSON.stringify(candidateCounts)).digest('hex')};assert(receipt.polygonCases===364&&receipt.polygonSurvivors===0&&receipt.survivingLatticeRows===0,"survivor");console.log(JSON.stringify(receipt,null,2));
