"use strict";
// Node.js 18+. Exact search for fixed five integer anchors and an eight-distance palette.
// No dependencies. All row operations are guarded safe integers; rational and
// quadratic-radical comparisons between candidate points use BigInt.
function must(x){if(!x)throw Error("certificate mismatch")}

function rr(n,d=1n){n=BigInt(n);d=BigInt(d);let a=n<0n?-n:n,b=d;while(b)[a,b]=[b,a%b];return [n/a,d/a]}
const rp=(a,b)=>rr(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),rn=a=>[-a[0],a[1]],rm=(a,b)=>rr(a[0]*b[0],a[1]*b[1]),rsq=a=>rm(a,a),rs=a=>a.join("/");
function isqrt(n){if(n<=1n)return n;let a=n,b=(a+1n)/2n;while(b<a)[a,b]=[b,(b+n/b)/2n];return a;}
function pairkey(p,q){let [x,h,eps]=p,[z,k,del]=q,a=rp(rsq(rp(x,rn(z))),rp(h,k)),rad=rm(rr(4),rm(h,k)),v=isqrt(rad[0]),w=isqrt(rad[1]),neg=eps===del?-1:1;
 if(v*v===rad[0]&&w*w===rad[1])return rs(rp(a,rr(BigInt(neg)*v,w)));
 return rs(a)+(neg<0?"-":"+")+"sqrt("+rs(rad)+")";
}
function actual(A,S,B,active,u){
 const pts=[];
 function val(w){let [r,d]=reduce(B,w);if(r.slice(0,u).some(x=>x))throw Error("moving critical tuple");return rr(r[u],d)}
 for(let p of active){let x=rm(val(p.x),rr(1,p.den)),h=rp(val(p.z),rn(rsq(x)));if(h[0]<0n)continue;for(let sign of h[0]?[1,-1]:[1]){pts.push([x,h,sign]);}}
 let pA=A.map(a=>[rr(a),rr(0),1]),base=new Set(S.map(x=>rs(rr(x)))),edges=pts.map((p,i)=>pts.slice(0,i).map(q=>pairkey(p,q))),radii=pts.map(p=>pA.map(q=>pairkey(p,q)));
 let best=0,wt=[];
 function dfs(start,selected,ds){
 if(selected.length>best){best=selected.length;wt=selected}
 
 for(let j=start;j<pts.length;j++){
 if(selected.length+pts.length-j<=best)break;let d=new Set(ds);for(let s of radii[j])d.add(s);for(let i of selected)d.add(edges[j][i]);if(d.size<=8)dfs(j+1,[...selected,j],d);
 }}
 dfs(0,[],base);
 return {best,witness:wt.map(i=>[rs(pts[i][0]),rs(pts[i][1]),pts[i][2]])};
}


const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
function mul(a,b){let x=a*b;if(!Number.isSafeInteger(x))throw Error("range*m");return x}
function add(a,b){let x=a+b;if(!Number.isSafeInteger(x))throw Error("range+a");return x}
function combo(a,b,c,d){return a.map((x,i)=>add(mul(x,b),mul(c[i],d)))}
function norm(v){let g=v.reduce(gcd,0)||1; return v.map(x=>x/g)}
function push(B,w){w=[...w]; for(let [p,v] of B)if(w[p])w=norm(combo(w,v[p],v,-w[p]));
 w=norm(w);let j=w.findIndex(x=>x);if(j<0)return B;if(j===w.length-1)return null;
 if(w[j]<0)w=w.map(x=>-x);
 return [...B.map(([p,v])=>[p,v[j]?norm(combo(v,w[j],w,-v[j])):v]),[j,w]].sort((a,b)=>a[0]-b[0]);}
function reduce(B,w){let den=1;for(let [p,v] of B){if(!w[p]) continue;let a=combo(w,v[p],v,-w[p]);den=mul(den,v[p]);let g=[...a,den].reduce(gcd,0);w=a.map(x=>x/g);den/=g}return [w,den]}
function choices(n,k){let out=[];function f(L,s){if(L.length===k){out.push(L);return}for(let i=s;i<n;i++)f([...L,i],i+1)}f([],0);return out;}
function groups(A){
 let ms=[...new Set(A.flatMap((a,i)=>A.slice(i+1).map(b=>a+b)))].sort((a,b)=>a-b), samples=[ms[0]-1,...ms,...ms.slice(1).map((a,i)=>(a+ms[i])/2),ms.at(-1)+1];
 let out=new Map;for(let X of samples){let ds=A.map(a=>(2*a-X)**2);let sr=[...new Set(ds)].sort((a,b)=>a-b);let ranks=ds.map(r=>sr.indexOf(r));out.set(ranks.join(),ranks)}return [...out.values()];
}
function run(A, opt={}){
 let S=[...new Set(A.flatMap((a,i)=>A.slice(i+1).map(b=>(b-a)**2)))].sort((a,b)=>a-b);
 if(S.length>8)throw Error("too many");
 let u=8-S.length, G=groups(A), worst=0,allw=[], stats={nodes:0,patterns:0,nonfinite:0};const zr=Array(u+1).fill(0),con=x=>{let f=[...zr];f[u]=x;return f};
 // Strict feasibility of increasing palette colors via rational Fourier-Motzkin.
 function feasible(B,ineq){let rows=ineq.map(v=>reduce(B,v)[0]);
 for(let j=0;j<u;j++){let pos=rows.filter(r=>r[j]>0),neg=rows.filter(r=>r[j]<0),next=rows.filter(r=>!r[j]);
 for(let a of pos)for(let b of neg)next.push(norm(combo(a,-b[j],b,a[j])));
 rows=[...new Map(next.map(r=>[r.join(),r])).values()];}
 return rows.every(r=>r[u]>0);
 }
 for(let fixed of choices(8,S.length)){
 let used=0,fs=0;let P=Array.from({length:8},(_,i)=>{if(fixed.includes(i))return con(S[fs++]);let v=[...zr];v[used++]=1;return v});
 let ineq=P.map((p,i)=>i?combo(p,1,P[i-1],-1):p);
 let pats=[], cache=new Map;
 function ok(B){let key=B.map(x=>x[1].join()).join(";");if(!cache.has(key))cache.set(key,feasible(B,ineq));return cache.get(key)}
 for(let g of G){let k=Math.max(...g)+1;for(let subset of choices(8,k)){
 let ix=g.map(i=>subset[i]),D=ix.map(i=>P[i]), B=[];
 for(let i=2;i<A.length&&B;i++){
 // (r_i-r0-ai^2)*a1=(r1-r0-a1^2)*ai; normalized A0=0
 let a=A[i],b=A[1], w=combo(combo(D[i],b,D[0],a-b),1,D[1],-a);
 w[u]+=b*a*(b-a);B=push(B,w);
 }
 if(B===null||!ok(B))continue;
 // x=(D0-D1+b^2)/(2b), z=D0
 let x=combo(D[0],1,D[1],-1);x[u]+=A[1]**2;let den=2*A[1];
 let [X,dx]=reduce(B,x),[Z,dz]=reduce(B,D[0]),weight=2;
 if(X.slice(0,u).every(a=>!a)&&Z.slice(0,u).every(a=>!a)){
    let xd=mul(dx,den), h=add(mul(Z[u],mul(xd,xd)),-mul(dz,mul(X[u],X[u])));
    if(h<0)continue;if(h===0)weight=1;
 }
 pats.push({B,D,x,den,z:D[0],ix,weight});stats.patterns++;
 }}
 let visited=new Set;
 function node(B,candidates){const key=B.map(x=>x[1].join()).join(";");if(visited.has(key))return;visited.add(key);stats.nodes++;
 // Every compatible tuple at a specialization is active now or imposes another independent linear condition.
 let active=[],subs=new Map,possible=[];
 for(let p of candidates){let T=B;for(let [i,v] of p.B){T=push(T,v);if(!T)break;}if(!T||!ok(T))continue;
    possible.push(p);if(T.length===B.length)active.push(p);else subs.set(T.map(x=>x[1].join()).join(";"),T);}
 let bound=active.reduce((a,p)=>a+p.weight,0);if(bound>=(opt.threshold||12) && B.length<u)stats.nonfinite++;
 if(bound>=(opt.threshold||12)){let result=actual(A,S,B,active,u);let moving=active.filter(p=>[p.x,p.z].some(w=>reduce(B,w)[0].slice(0,u).some(v=>v))).length;let rank=B.length;allw.push({fixed,B,rank,moving,result,active:active.map(p=>p.ix),bound});}
 worst=Math.max(bound,worst);
 if(possible.reduce((a,p)=>a+p.weight,0)<(opt.threshold||12))return;
 for(let T of subs.values())node(T,possible);
 }
 node([],pats);
 }
 return {stats,worst,allw};
}

function hexprofile(){
const A=[0,1,2,3,4],S=[1,3,4,7,9,12,13,16],ss=new Set(S.map(x=>rs(rr(x)))),anchors=A.map(a=>[rr(a),rr(0),1]),X=[];
for(let r of S)for(let s of S){let x=rr(r-s+1,2),h=rp(rr(r),rn(rsq(x)));if(h[0]<0n)continue;
  let p=[x,h,1];if(!anchors.every(a=>ss.has(pairkey(a,p))))continue;X.push(p);if(h[0])X.push([x,h,-1]);}
let counts={},rare={},maxSets=[];
function dfs(v,sel){if(v===X.length){
 let size=5+sel.length;if(size<17)return;let P=[...anchors,...sel.map(i=>X[i])],hist={};
 for(let i=0;i<P.length;i++)for(let j=0;j<i;j++){let k=pairkey(P[i],P[j]);hist[k]=(hist[k]||0)+1}
 must(Object.keys(hist).length===8);let rk=Object.entries(hist).filter(([k,v])=>v<=size).map(([k])=>k).sort().join(',');must(rk==='12/1,13/1,16/1,9/1');let nrare=Object.values(hist).filter(c=>c<=size).length;counts[size]=(counts[size]||0)+1;(rare[size]||={})[nrare]=(rare[size][nrare]||0)+1;
 if(size>=19)maxSets.push(sel);return}
 if(5+sel.length+X.length-v<17)return;
 dfs(v+1,sel);if(sel.every(i=>ss.has(pairkey(X[i],X[v]))))dfs(v+1,[...sel,v]);
}dfs(0,[]);
return {X:X.map(([x,h,v])=>[rs(x),rs(h),v]),counts,rare,maxSets};
}

const ap=run([0,1,2,3,4]), winners=ap.allw.filter(q=>q.result.best>=12);
must(ap.stats.nodes===1961&&ap.stats.patterns===2100&&ap.allw.length===104);
must(winners.length===1&&winners[0].fixed.join()==="0,2,4,7");
must(winners[0].B.map(([i,v])=>v.join()).join(";")==="1,0,0,0,-3;0,1,0,0,-7;0,0,1,0,-12;0,0,0,1,-13");
must(winners[0].result.best===14);
const HP=hexprofile();
must(HP.X.length===20&&HP.counts[17]===117&&HP.counts[18]===16&&HP.counts[19]===1&&HP.maxSets.length===1);
console.log("AP5: 1961 visited flats, 104 critical, exactly one large spectrum.");
console.log("Fixed-anchor counts at sizes 17,18,19:",HP.counts,"rare counts:",HP.rare);
const patterns=[
 [[0,1,2,3,5],7],[[0,1,2,4,5],7],[[0,2,3,4,6],4],
 [[0,3,4,5,6],4],[[0,1,2,4,6],4]
];
for(const [A,n] of patterns){
 const r=run(A,{threshold:n});
 const best=Math.max(...r.allw.map(q=>q.result.best));
 must(best===n);console.log(A.join(","),"exact maximum:",5+n);
}
// With exactly five anchor lengths, the real two-summand 3k-4 theorem
// normalizes the points into [0,6]. Check the resulting list up to reflection.
const canonical=a=>[a.join(),a.map(x=>a.at(-1)-x).reverse().join()].sort()[0];
const freq=new Set();
for(let L=4;L<=6;L++)for(let ix of choices(L-1,3)){
 const A=[0,...ix.map(i=>i+1),L],D=new Set(A.flatMap((a,i)=>A.slice(i+1).map(b=>b-a)));
 if(A.reduce(gcd,0)===1&&D.size===5)freq.add(canonical(A));
}
must(freq.size===3&&patterns.slice(0,3).every(([a,n])=>freq.has(canonical(a))));
