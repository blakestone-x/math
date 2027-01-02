// Exact small-instance diagnostic. No external dependencies.
// Primary proof is independent of this file.
let seed=20270102;
function rr(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function assert(x,msg){if(!x)throw Error(msg);}
function pop(x){let z=0;while(x){x&=x-1;z++;}return z;}
function graph(n,E){let a=Array(n).fill(0);for(let [u,v] of E){a[u]|=1<<v;a[v]|=1<<u;}return a;}
function CC(a,S){let c=0;while(S){c++;let q=S&-S;S^=q;while(q){let bit=q&-q;q^=bit;let i=31-Math.clz32(bit),t=a[i]&S;S^=t;q|=t;}}return c;}
function bip(a,S){let A=0,B=0;while(S){let q=S&-S,A0=q;S^=q;A|=q;while(q){let bit=q&-q;q^=bit;let i=31-Math.clz32(bit),nei=a[i],same=(A&bit)?A:B;if(nei&same)return false;let t=nei&S;S^=t;q|=t;if(A&bit)B|=t;else A|=t;}}return true;}
function isforest(a,S){let m=0;for(let i=0;i<a.length;i++)if(S>>i&1)m+=pop(a[i]&S);return m/2===pop(S)-CC(a,S);}
function counttypes(a){let all=(1<<a.length)-1,ans=[0n,0n,0n,0n,0n];for(let S=1;S<=all;S++){if(CC(a,S)!==1)continue;ans[0]++;let T=all^S,cover=true,dom=true;for(let i=0;i<a.length;i++)if(T>>i&1){if(a[i]&T)cover=false;if(!(a[i]&S))dom=false;}if(cover)ans[1]++;if(dom)ans[2]++;if(isforest(a,T))ans[3]++;if(bip(a,T))ans[4]++;}return ans;}
function connectedEdgeCount(n,E){let s=0n;for(let t=0;t<1<<E.length;t++)if(CC(graph(n,E.filter((_,j)=>t>>j&1)),(1<<n)-1)===1)s++;return s;}
let reductions=0,subsets=0;
for(let n=2;n<=4;n++){
 let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 for(let m=0;m<1<<E.length;m++){
  let e=E.filter((_,j)=>m>>j&1);if(CC(graph(n,e),(1<<n)-1)!==1)continue;
  let R=connectedEdgeCount(n,e),J=e.flatMap(([u,v],j)=>[[u,n+j],[v,n+j]]),N=n+e.length;
  let jt=[...J],jl=[...J];for(let v=0;v<n;v++){let a=N+2*v,b=a+1;jt.push([v,a],[v,b],[a,b]);jl.push([v,a],[v,b]);}
  let ct=counttypes(graph(N+2*n,jt)),cl=counttypes(graph(N+2*n,jl));
  assert(ct[3]===4n**BigInt(n)*R&&ct[4]===ct[3]&&ct[1]===3n**BigInt(n)*R&&cl[2]===4n**BigInt(n)*R,'forcing');
  let a=graph(N,J),f=Array(n+1).fill(0n);for(let S=1;S<1<<N;S++)if(CC(a,S)===1)f[pop(S&((1<<n)-1))]++;
  assert(f[n]===R,'coefficient');for(let h=0;h<=2;h++){let el=[...J];for(let v=0;v<n;v++)for(let i=0;i<h;i++)el.push([v,N+h*v+i]);let ah=graph(N+h*n,el),C=0n;for(let S=1;S<1<<ah.length;S++)if(CC(ah,S)===1)C++;assert(C-BigInt(h*n)===f.reduce((s,x,j)=>s+x*(2n**BigInt(h*j)),0n),'leaf interpolation');}
  reductions++;
 }}
// Dynamic quotient checker. Store exact relative bit partition using small union systems.
function DS(N){let p=Array.from({length:N},(_,i)=>i),b=Array(N).fill(0),c=N,ok=true;function find(i){if(p[i]===i)return [i,0];let [j,v]=find(p[i]);return [j,b[i]^v];}return {add(i,j,d){let [r,x]=find(i),[s,y]=find(j);if(r===s){if((x^y)!==d)ok=false;return;}p[r]=s;b[r]=x^y^d;c--;},find,get c(){return c},get ok(){return ok}};}
function make(n,start=0){if(n===1)return {type:'leaf',id:start,V:[start],L:{[start]:rr(3)},E:[]};let a=rr(n-1)+1,A=make(a,start),B=make(n-a,start+a),t={type:'union',A,B,V:[...A.V,...B.V],L:{...A.L,...B.L},E:[...A.E,...B.E]};for(let s=0,S=rr(5);s<S;s++){let i=rr(3),j=(i+1+rr(2))%3,child=t,L={...t.L},E=[...t.E],type=rr(2)?'join':'rel';if(type==='join'){for(let u of t.V)for(let v of t.V)if(L[u]===i&&L[v]===j)E.push([u,v]);}else for(let u of t.V)if(L[u]===i)L[u]=j;t={type,child,i,j,V:t.V,L,E};}return t;}
function check(t,S,act){let vs=t.V.filter(v=>S>>v&1),labels=vs.reduce((s,v)=>s|1<<t.L[v],0);assert(!(act&~labels),'active empty');let idx=Object.fromEntries(vs.map((v,i)=>[v,i])),d=DS(vs.length),o=DS(vs.length),reps={};for(let v of vs){let l=t.L[v];if(!(act>>l&1))continue;if(l in reps){d.add(reps[l],idx[v],0);o.add(reps[l],idx[v],0);}else reps[l]=idx[v];}for(let [u,v]of t.E)if(idx[u]!==undefined&&idx[v]!==undefined){d.add(idx[u],idx[v],1);o.add(idx[u],idx[v],0);}
 function pack(a,r,offset=0){return Object.entries(r).map(([l,i])=>[+l,i+offset]);}
 function compare(C,ord,sgn,rep){assert(C===o.c,'count');assert(sgn.ok===d.ok,'bip');for(let i in reps)for(let j in reps){let [x,xx]=ord.find(rep[i]),[y,yy]=ord.find(rep[j]),[u,uu]=o.find(reps[i]),[v,vv]=o.find(reps[j]);assert((x===y)===(u===v),'partition');if(d.ok&&sgn.ok){let [x,xx]=sgn.find(rep[i]),[y,yy]=sgn.find(rep[j]),[u,uu]=d.find(reps[i]),[v,vv]=d.find(reps[j]);assert((x===y)===(u===v)&&(!(x===y)||((xx^yy)===(uu^vv))),'signed partition');}}}
 if(t.type==='leaf'){subsets++;return {c:o.c,ok:d.ok,act,ord:o,sgn:d,rep:reps};}
 function occ(x){return x.V.reduce((a,v)=>a|((S>>v&1)?1<<x.L[v]:0),0);}
 let A,B=null,ar,br=null;
 if(t.type==='union'){A=check(t.A,S,act&occ(t.A));B=check(t.B,S,act&occ(t.B));}
 else {let ca=act,occ0=occ(t.child);if(t.type==='rel'){ca=0;for(let i=0;i<3;i++)if((occ0>>i&1)&&(act>>(i===t.i?t.j:i)&1))ca|=1<<i;}if(t.type==='join'&&(occ0>>t.i&1)&&(occ0>>t.j&1))ca|=(1<<t.i)|(1<<t.j);A=check(t.child,S,ca);}
 let maps=[...Object.keys(A.rep).map(l=>'A'+l),...(B?Object.keys(B.rep).map(l=>'B'+l):[])],q=DS(maps.length),u=DS(maps.length),R={},C=A.c+(B?B.c:0);
 function use(X,prefix){for(let i in X.rep)for(let j in X.rep){let [a,x]=X.ord.find(X.rep[i]),[b,y]=X.ord.find(X.rep[j]);if(a===b)q.add(maps.indexOf(prefix+i),maps.indexOf(prefix+j),0);let [c,z]=X.sgn.find(X.rep[i]),[d,w]=X.sgn.find(X.rep[j]);if(c===d)u.add(maps.indexOf(prefix+i),maps.indexOf(prefix+j),z^w);}}
 use(A,'A');if(B)use(B,'B');let initial=q.c;
 if(t.type==='union'||t.type==='rel'){for(let l=0;l<3;l++)if(act>>l&1){let inds=maps.flatMap((id,i)=>{let x=+id.slice(1),dest=t.type==='rel'&&x===t.i?t.j:x;return dest===l?[i]:[]});assert(inds.length,'missing');R[l]=inds[0];for(let i of inds.slice(1)){q.add(inds[0],i,0);u.add(inds[0],i,0);}}}else{if((occ(t.child)>>t.i&1)&&(occ(t.child)>>t.j&1)){q.add(maps.indexOf('A'+t.i),maps.indexOf('A'+t.j),0);u.add(maps.indexOf('A'+t.i),maps.indexOf('A'+t.j),1);}for(let l=0;l<3;l++)if(act>>l&1)R[l]=maps.indexOf('A'+l);}
 C-=initial-q.c;let good=A.ok&&(!B||B.ok)&&u.ok;let sgn={find:u.find,ok:good};compare(C,q,sgn,R);subsets++;return {c:C,ok:good,act,ord:q,sgn,rep:R};
}
for(let n=1;n<=7;n++)for(let trial=0;trial<30;trial++){let t=make(n);for(let S=0;S<1<<n;S++)check(t,S,0);}
console.log('PASS forcing/interpolation',reductions,'connected labeled graphs; quotient states',subsets);
