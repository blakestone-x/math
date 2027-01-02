// Exact BigInt regression for bicircular Tutte DP, two evaluations per case.
const K=3, B=1<<K;
const bits=m=>Array.from({length:K},(_,i)=>i).filter(i=>m>>i&1);
const masks=Array.from({length:B},(_,i)=>i), inds=[];
for(const i of masks)for(const j of masks)if(bits(i).length===bits(j).length)inds.push([i,j]);
const idx=new Map(inds.map(([i,j],a)=>[i*B+j,a]));
const zero=()=>Array(inds.length).fill(0n), key=(i,j)=>idx.get(i*B+j);
const plus=(a,b,c=1n)=>{for(let i=0;i<a.length;i++)a[i]+=c*b[i];return a};
function perms(xs){if(!xs.length)return [[]];return xs.flatMap(x=>perms(xs.filter(y=>x!==y)).map(t=>[x,...t]))}
const sgn=xs=>xs.reduce((a,x,i)=>a*xs.slice(i+1).reduce((b,y)=>x>y?-b:b,1),1)
const pdet=(I,J)=>perms(bits(J)).map(js=>[BigInt(sgn(js)),bits(I).map((i,h)=>i*K+js[h])]);
const minorTerms=inds.map(([i,j])=>pdet(i,j)), canon=inds.map(([i,j])=>bits(i).map((x,h)=>x*K+bits(j)[h]).join(","));
const termIdx=new Map(canon.map((c,i)=>[c,i]));
function transform(a,map){const b=zero();for(let t=0;t<a.length;t++)if(a[t])for(const [sg,vars] of minorTerms[t]){
 let parts=[[sg*a[t],[]]];
 for(const x of vars)parts=parts.flatMap(([c,v])=>map(x).map(([d,y])=>[c*d,y===null?v:[...v,y]]));
 for(const [c,v] of parts){const i=termIdx.get(v.sort((a,b)=>a-b).join(","));if(i!==undefined)b[i]+=c}
}return b}
function pos(S,T){return bits(S).reduce((r,x,i)=>r+((T>>x&1)?i+1:0),0)}
function merge(a,b){let c=zero();for(let h=0;h<inds.length;h++){let [I,J]=inds[h];for(const I1 of masks)if((I1&I)===I1)for(const J1 of masks)if((J1&J)===J1&&bits(I1).length===bits(J1).length)c[h]+=BigInt((pos(I,I1)+pos(J,J1))%2?-1:1)*a[key(I1,J1)]*b[key(I^I1,J^J1)];}return c}
function comb(n,k){let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a}
function fact(n){let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a}
function put(M,s,v,c=1n){const k=s.join(",");if(!M.has(k))M.set(k,[s,zero()]);plus(M.get(k)[1],v,c)}
const leaf=i=>({t:"l",i}),un=(a,b)=>({t:"u",a,b}),join=(a,i,j)=>({t:"j",a,i,j}),rel=(a,i,j)=>({t:"r",a,i,j})
function dp(e,q,v){const a=q-1n,M=new Map();if(e.t==="l"){
 for(let role=0;role<5;role++){const s=Array(4*K).fill(0),z=zero();if(role===0)s[e.i]=1;else s[K+e.i]=1;
 if(role===1)z[key(1<<e.i,1<<e.i)]=-1n;else z[0]=role===2?a:1n;
 if(role===3)s[2*K+e.i]=1;if(role===4)s[3*K+e.i]=1;put(M,s,z)}return M}
 const A=dp(e.a,q,v);
 if(e.t==="u"){const B=dp(e.b,q,v);for(const [s,x] of A.values())for(const [t,y] of B.values())put(M,s.map((z,i)=>z+t[i]),merge(x,y));return M}
 const i=e.i,j=e.j;
 if(e.t==="r"){const f=x=>x===i?j:x;for(const [s,x] of A.values()){const t=s.slice();for(let z=0;z<4;z++){t[z*K+j]+=t[z*K+i];t[z*K+i]=0}put(M,t,transform(x,w=>[[1n,f(Math.floor(w/K))*K+f(w%K)]]))}return M}
 for(const [s,x] of A.values()){
 const y=transform(x,w=>w===i*K+j||w===j*K+i?[[1n,w],[v,null]]:[[1n,w]]);
 const base=(1n+v)**BigInt(s[i]*s[j]);
 const u=s[K+i],w=s[K+j],mi=s[2*K+i],mj=s[2*K+j],oi=s[3*K+i],oj=s[3*K+j];
 for(let b=0;b<=Math.min(mi,mj);b++)for(let c=0;c<=oi;c++)for(let d=0;d<=oj;d++){
 let z=s.slice();z[2*K+i]-=b;z[2*K+j]-=b;z[3*K+i]-=c;z[3*K+j]-=d;
 let f=base*comb(mi,b)*comb(mj,b)*fact(b)*(-a*v)**BigInt(b)*comb(oi,c)*comb(oj,d)*BigInt(w)**BigInt(c)*BigInt(u)**BigInt(d)*v**BigInt(c+d);if(f)put(M,z,y,f)
 }}return M}
function evalDP(e,q,v){let z=0n;for(const [s,x] of dp(e,q,v).values())if(s.slice(2*K).every(a=>!a))z+=x[0];return z}
function graph(e){if(e.t==="l")return [[e.i],[]];const [a,E]=graph(e.a);if(e.t==="u"){let [b,F]=graph(e.b);return [a.concat(b),E.concat(F.map(([i,j])=>[i+a.length,j+a.length]))]}if(e.t==="r")return [a.map(x=>x===e.i?e.j:x),E];let E2=E.slice();for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)if((a[i]===e.i&&a[j]===e.j)||(a[j]===e.i&&a[i]===e.j)){if(E.some(([x,y])=>i===x&&j===y))throw Error("redundant");E2.push([i,j])}return [a,E2]}
function brute(e,q,v){const [A,E]=graph(e);let total=0n;for(let m=0;m<2**E.length;m++){
 const p=A.map((_,i)=>i),sz=A.map(()=>1),ec=A.map(()=>0);let j=0;const find=i=>p[i]===i?i:(p[i]=find(p[i]));
 for(let k=0;k<E.length;k++)if(m>>k&1){let [x,y]=E[k].map(find);j++;if(x!==y){p[y]=x;sz[x]+=sz[y];ec[x]+=ec[y]}ec[x]++}
 let trees=0;for(let i=0;i<A.length;i++)if(p[i]===i&&ec[i]===sz[i]-1)trees++;total+=q**BigInt(trees)*v**BigInt(j)
 }return total}
let seed=3349721;const rnd=n=>{seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed%n};
function mk(n){if(n===1)return leaf(rnd(K));let s=1+rnd(n-1),e=un(mk(s),mk(n-s));for(let z=0;z<3;z++){let i=rnd(K),j=rnd(K);if(i===j)continue;if(rnd(2))e=rel(e,i,j);else{let [a,E]=graph(e);if(!E.some(([x,y])=>(a[x]===i&&a[y]===j)||(a[y]===i&&a[x]===j)))e=join(e,i,j)}}return e}
let cases=0,edges=0,maxEdges=0,joins=0,rels=0;
function ops(e){if(e.t==="j")joins++;if(e.t==="r")rels++;if(e.a)ops(e.a);if(e.b)ops(e.b)}
for(let n=1;n<=7;n++)for(let i=0;i<24;i++){let e=mk(n),[a,E]=graph(e);if(E.length>16)continue;cases++;edges+=E.length;maxEdges=Math.max(maxEdges,E.length);ops(e);for(const [q,v] of [[3n,2n],[-1n,-2n]]){let x=evalDP(e,q,v),y=brute(e,q,v);if(x!==y)throw Error(JSON.stringify(e)+" "+[x,y])}}
let e=leaf(0);for(let n=2;n<=6;n++){e=rel(join(un(e,leaf(1)),0,1),1,0);for(const [q,v] of [[0n,1n],[4n,-1n]]){let x=evalDP(e,q,v),y=brute(e,q,v);if(x!==y)throw Error("clique "+n)}cases++}
console.log("PASS",cases,"expressions",2*cases,"exact evaluations",edges,"random graph edges",maxEdges,"maximum",joins,"joins",rels,"relabels");
