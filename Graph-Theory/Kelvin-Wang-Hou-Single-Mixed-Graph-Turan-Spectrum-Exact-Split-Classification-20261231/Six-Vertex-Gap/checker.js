// Exact order-six gap spectrum, support relabeling orbits and one-sided split criterion.
const report=(()=>{
const SCALE=1000000000000n;
function assert(c,msg){if(!c)throw Error(msg);}
function pairs(n){const p=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)p.push([i,j]);return p;}
function det(m){const a=m.map(r=>r.slice()),n=a.length;let sign=1n,prev=1n;for(let i=0;i<n-1;i++){if(a[i][i]===0n){let q=i+1;while(q<n&&a[q][i]===0n)q++;if(q===n)return 0n;[a[i],a[q]]=[a[q],a[i]];sign=-sign;}const p=a[i][i];for(let j=i+1;j<n;j++)for(let k=i+1;k<n;k++){let z=a[j][k]*p-a[j][i]*a[i][k];assert(z%prev===0n,"Bareiss divisibility");a[j][k]=z/prev;}for(let j=i+1;j<n;j++)a[j][i]=0n;prev=p;}return n===0?1n:sign*a[n-1][n-1];}
function matrix(n,mask){const a=Array.from({length:n},()=>Array(n).fill(0n));pairs(n).forEach(([i,j],b)=>{if(mask&(1<<b))a[i][j]=a[j][i]=1n});return a;}
function shifted(a,t){return a.map((row,i)=>row.map((x,j)=>i===j?t:-SCALE*x));}
function pd(a,t){const b=shifted(a,t);for(let k=1;k<=a.length;k++)if(det(b.slice(0,k).map(row=>row.slice(0,k)))<=0n)return false;return true;}
function psd(a,t){const b=shifted(a,t),n=a.length;for(let s=1;s<(1<<n);s++){const idx=Array.from({length:n},(_,i)=>i).filter(i=>s>>i&1);if(det(idx.map(i=>idx.map(j=>b[i][j])))<0n)return false;}return true;}
function bracket(a){let lo=0n,hi=BigInt(a.length)*SCALE;assert(!pd(a,lo)&&pd(a,hi),"initial bracket");while(hi-lo>1n){const mid=(lo+hi)/2n;if(pd(a,mid))hi=mid;else lo=mid;}assert(!pd(a,lo)&&pd(a,hi),"terminal bracket");return [lo,hi];}
// characteristic polynomial by Newton identities from exact traces
function charpoly(a){const n=a.length, tr=[0n];let b=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1n:0n));for(let k=1;k<=n;k++){b=b.map((row,i)=>Array.from({length:n},(_,j)=>row.reduce((s,v,h)=>s+v*a[h][j],0n)));tr.push(b.reduce((s,row,i)=>s+row[i],0n));}const c=[1n];for(let k=1;k<=n;k++){let x=0n;for(let i=1;i<=k;i++)x+=c[k-i]*tr[i];assert(x%BigInt(k)===0n,"Newton integrality");c.push(-x/BigInt(k));}return c.map(String);}


function orbitTable(n){const P=pairs(n),N=1<<P.length,idx=new Int32Array(N).fill(-1),reps=[];const map=new Map(P.map(([i,j],b)=>[i*n+j,b])),swaps=[];for(let s=0;s<n-1;s++){const p=Array.from({length:n},(_,i)=>i);[p[s],p[s+1]]=[p[s+1],p[s]];swaps.push(P.map(([i,j])=>1<<map.get(Math.min(p[i],p[j])*n+Math.max(p[i],p[j]))));}function transform(m,s){let r=0;for(let b=0;b<P.length;b++)if(m>>b&1)r|=s[b];return r;}for(let m=0;m<N;m++)if(idx[m]===-1){let id=reps.length,q=[m];idx[m]=id;for(let k=0;k<q.length;k++)for(const s of swaps){let x=transform(q[k],s);if(idx[x]===-1){idx[x]=id;q.push(x)}else assert(idx[x]===id,"orbit collision");}const a=matrix(n,m),[lo,hi]=bracket(a);let inGap=!psd(a,3n*SCALE)&&pd(a,4n*SCALE);reps.push({mask:m,orbit:q.length,a,lo,hi,inGap,poly:charpoly(a)});}assert(reps.reduce((s,r)=>s+r.orbit,0)===N,"orbit cover");return{n,idx,reps};}
function igcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;}
function primitive(a){while(a.length&&a[0]===0n)a.shift();if(!a.length)return a;let g=a.reduce((s,v)=>igcd(s,v),0n);if(a[0]<0n)g=-g;return a.map(v=>v/g);}
function preg(a,b){a=a.slice();while(a.length>=b.length&&a.length){let u=a[0],v=b[0];a=a.map(x=>v*x);for(let i=0;i<b.length;i++)a[i]-=u*b[i];a=primitive(a);}return a;}
function pgcd(a,b){a=primitive(a.map(BigInt));b=primitive(b.map(BigInt));while(b.length)[a,b]=[b,preg(a,b)];return primitive(a);}
function evalScaled(p,t){let v=p[0],s=1n;for(let i=1;i<p.length;i++){s*=SCALE;v=v*t+p[i]*s;}return v;}
function inertia(a,t){let b=shifted(a,t),sgn=1,count=0;for(let k=1;k<=a.length;k++){let d=det(b.slice(0,k).map(row=>row.slice(0,k)));assert(d!==0n,"noninteger principal determinant");let next=d<0n?-1:1;if(next!==sgn)count++;sgn=next;}return count;}
function sameRoot(a,b){if(a.lo!==b.lo||a.hi!==b.hi)return false;assert(a.lo%SCALE!==0n,"noninteger grid below gap root");assert(inertia(a.a,a.lo)===1&&inertia(b.a,b.lo)===1,"unique largest root in common bracket");const g=pgcd(a.poly,b.poly);return g.length>1&&evalScaled(g,a.lo)*evalScaled(g,a.hi)<0n;}
const T5=orbitTable(5),T6=orbitTable(6);assert(T5.reps.length===34&&T6.reps.length===156,"unlabeled graph counts");
const by={};for(const r of T6.reps.filter(r=>r.inGap)){const k=String(r.lo);(by[k]??=[]).push(r);}
const rows=[];let orientations=0,splitTests=0,positiveChecks=0;
for(const [k,graphs] of Object.entries(by).sort((a,b)=>Number(a[0])-Number(b[0]))){const target=graphs[0];for(const h of graphs)assert(sameRoot(target,h),"equal bracket but distinct/unverified root");const known=T5.reps.filter(r=>r.inGap&&r.lo===target.lo);for(const h of known)assert(sameRoot(target,h),"known overlap unverified");const row={lo:k,hi:String(target.hi),polys:[...new Set(graphs.map(r=>r.poly.join(",")))],supports:graphs.map(r=>({mask:r.mask,orbit:r.orbit})),known:known.length>0,orientationTests:0,splitTests:0,witness:null,status:known.length?"known":"pending"};if(!row.known){outer:for(const g of graphs){const P=pairs(6).filter(([i,j],b)=>g.mask>>b&1);for(let m=0;m<1<<P.length;m++){orientations++;row.orientationTests++;let a=Array.from({length:6},()=>Array(6).fill(0));P.forEach(([i,j],b)=>{if(m>>b&1)a[i][j]=1;else a[j][i]=1;});let found=false,maxHi=0n;for(let rev=0;rev<2&&!found;rev++){const arr=rev?a.map((row,i)=>row.map((_,j)=>a[j][i])):a;for(let w=0;w<6&&!found;w++){const V=Array.from({length:6},(_,i)=>i).filter(i=>i!==w);for(let L=0;L<32&&!found;L++){splitTests++;row.splitTests++;let mask=0,b=0;for(let i=0;i<5;i++)for(let j=i+1;j<5;j++){let u=V[i],v=V[j],fu=L>>i&1?w:u,fv=L>>j&1?w:v;if(arr[fu][v]||arr[fv][u])mask|=1<<b;b++;}const h=T5.reps[T5.idx[mask]];if(h.lo>=target.hi)found=true;else assert(h.hi<=target.lo,"spectral comparison ambiguous outside known overlaps");if(h.hi>maxHi)maxHi=h.hi;}}}if(!found){positiveChecks+=384;row.status="attained";row.witness={mask:g.mask,orientation:m,arcs:a.flatMap((r,i)=>r.flatMap((v,j)=>v?[[i,j]]:[])),maxSplitHi:String(maxHi)};break outer;}}}if(!row.witness)row.status="absent";}
rows.push(row);}
return {unlabeled5:T5.reps.length,unlabeled6:T6.reps.length,labeled5:1<<10,labeled6:1<<15,rows,orientations,splitTests,positiveChecks};

})();
if(typeof console!=="undefined")console.log(JSON.stringify(report,null,2));
