
// Exact rational certificate for four disjoint discrepancy stars (12 labels, dimension 7).
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
function q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}if(!b)throw Error("zero denominator");let g=gcd(a,b);return[a/g,b/g]}
const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>q(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],sg=a=>a[0]<0n?-1:a[0]>0n?1:0,fmt=a=>a[1]===1n?String(a[0]):a[0]+"/"+a[1],Z=q(0),O=q(1);
function check(x,msg){if(!x)throw Error(msg)}
const M=(n,m,f)=>Array.from({length:n},(_,i)=>Array.from({length:m},(_,j)=>f(i,j))),tr=a=>a[0].map((_,j)=>a.map(r=>r[j])),mm=(a,b)=>a.map(r=>b[0].map((_,j)=>r.reduce((s,v,k)=>add(s,mul(v,b[k][j])),Z))),ma=(a,b)=>a.map((r,i)=>r.map((v,j)=>add(v,b[i][j]))),ms=(a,c)=>a.map(r=>r.map(v=>mul(v,c))),I=n=>M(n,n,(i,j)=>i===j?O:Z),eqM=(a,b)=>a.length===b.length&&a.every((r,i)=>r.length===b[i].length&&r.every((x,j)=>eq(x,b[i][j])));
function inv(a){let n=a.length,J=I(n),B=a.map((r,i)=>[...r,...J[i]]);for(let i=0;i<n;i++){let j=i;while(j<n&&!sg(B[j][i]))j++;check(j<n,"singular");[B[i],B[j]]=[B[j],B[i]];let p=B[i][i];B[i]=B[i].map(v=>div(v,p));for(let l=0;l<n;l++)if(l!==i){let c=B[l][i];B[l]=B[l].map((v,h)=>sub(v,mul(c,B[i][h])))}}return B.map(r=>r.slice(n))}
function pd(a){let B=a.map(r=>r.slice()),piv=[],n=B.length;for(let i=0;i<n;i++){let p=B[i][i];check(sg(p)>0,"not PD at pivot "+i);piv.push(p);for(let j=i+1;j<n;j++)for(let l=i+1;l<n;l++)B[j][l]=sub(B[j][l],div(mul(B[j][i],B[i][l]),p))}return piv}
function rref(a){let B=a.map(r=>r.slice()),m=B.length,n=B[0].length,k=0,P=[];for(let j=0;j<n&&k<m;j++){let i=k;while(i<m&&!sg(B[i][j]))i++;if(i===m)continue;[B[k],B[i]]=[B[i],B[k]];let p=B[k][j];B[k]=B[k].map(v=>div(v,p));for(let l=0;l<m;l++)if(l!==k){let c=B[l][j];B[l]=B[l].map((v,h)=>sub(v,mul(c,B[k][h])))}P.push(j);k++}return{B,P}}
function kernel(a){let{B,P}=rref(a),n=a[0].length,free=Array.from({length:n},(_,i)=>i).filter(i=>!P.includes(i));return M(n,free.length,(i,j)=>{if(i===free[j])return O;let k=P.indexOf(i);return k>=0?neg(B[k][free[j]]):Z})}
const n=4,N=12,rho=[q(1,20),q(1,10),q(1,20),q(2)],l=[q(2,25),q(2,25),q(1,4),q(1,4)],lambda=[q(1,10),q(1,10),q(5),q(1,125)],x=l.map(v=>mul(v,v)),mu=lambda.map((v,i)=>div(v,x[i])),bprime=rho.map((r,i)=>{let j=(i+1)%n;return div(add(sub(rho[j],x[i]),mul(lambda[i],sub(O,rho[j]))),sub(x[i],mul(r,rho[j])))}),b=bprime.map((v,i)=>mul(v,rho[i])),d=b.map((v,i)=>sub(add(O,v),lambda[i])),dp=bprime.map((v,i)=>sub(add(O,v),mu[i]));check([...b,...bprime,...d,...dp].every(v=>sg(v)>0),"positive coefficients");
let prodL=lambda.reduce(mul,O),prodM=mu.reduce(mul,O);check(sg(sub(O,prodL))>0&&eq(mul(prodL,prodM),O),"cycle products");
let w=[O];for(let i=0;i<n-1;i++)w.push(div(w[i],mul(lambda[i],mu[i])));check(eq(w[n-1],mul(w[0],mul(lambda[n-1],mu[n-1]))),"w closure");
let pos=w.map((v,i)=>div(v,add(b[i],bprime[i]))),r=b.map((v,i)=>{let p=(i+n-1)%n,a=div(mul(lambda[p],bprime[i]),d[p]),bb=div(mul(mu[p],b[i]),dp[p]);check(eq(a,bb),"cross ratio");return a}),negsp=pos.map((v,i)=>neg(mul(v,r[i])));
// Label order centers m0..3, a0..3, b0..3.
const D=M(N,N,(i,j)=>{if(i>j)[i,j]=[j,i];return i<n&&j===n+i?pos[i]:i<n&&j===2*n+i?negsp[i]:Z});
function circuits(L,B,dd){return M(N,n,(i,j)=>i===j?O:i===((j+1)%n)?neg(L[j]):i===n+j?B[j]:i===2*n+((j+1)%n)?neg(dd[j]):Z)}
let C=circuits(lambda,b,d),Cp=circuits(mu,bprime,dp);
let QP=mm(mm(tr(C),D),C),QQ=mm(mm(tr(Cp),D),Cp),cross=mm(mm(tr(C),D),Cp);
check(eqM(cross,M(n,n,()=>Z)),"cross kernel");let pP=pd(QP),pQ=pd(ms(QQ,neg(O)));let H=mm(mm(mm(D,C),inv(QP)),mm(tr(C),D)),G=ms(mm(mm(mm(D,Cp),inv(QQ)),mm(tr(Cp),D)),neg(O));
check(eqM(ma(H,ms(G,neg(O))),D),"PSD difference");check(eqM(mm(G,C),M(N,n,()=>Z))&&eqM(mm(H,Cp),M(N,n,()=>Z)),"affine kernels");
let z=M(N,1,(i,j)=>i<n?Z:i<2*n?r[i-n]:O);check(eqM(mm(D,z),M(N,1,()=>Z)),"anchor kernel");
let Tbasis=kernel([...tr(C),...tr(Cp),...tr(z)]);check(Tbasis[0].length===3,"tail rank");let K=mm(mm(Tbasis,M(3,3,(i,j)=>i===j?q(2**i):Z)),tr(Tbasis));let GP=ma(G,K),GQ=ma(H,K);check(eqM(ma(GQ,ms(GP,neg(O))),D),"full D");check(rref(GP).P.length===7&&rref(GQ).P.length===7,"dimension");
// Strictly positive dependence vectors: z plus small affine-constraint combination.
function positive(GG,CC){let t=mm(inv(CC.slice(0,n)),M(n,1,()=>O)),ct=mm(CC,t),eps=q(1,2);for(let i=n;i<N;i++)if(sg(ct[i][0])<0){let cap=div(z[i][0],neg(mul(q(2),ct[i][0])));if(sg(sub(eps,cap))>0)eps=cap}let yy=ma(z,ms(ct,eps));check(yy.every(row=>sg(row[0])>0),"positive kernel weights");check(eqM(mm(GG,yy),M(N,1,()=>Z)),"positive kernel");return yy.map(row=>fmt(row[0]))}
let yp=positive(GP,C),yq=positive(GQ,Cp);
function sq(A,i,j){return sub(add(A[i][i],A[j][j]),mul(q(2),A[i][j]))}
function excluded(i,j){if(i>j)[i,j]=[j,i];return i<n&&(j===n+i||j===2*n+i)}
let changed=0,edgeChecks=0;for(let i=0;i<N;i++)for(let j=i;j<N;j++){let same=eq(sq(GP,i,j),sq(GQ,i,j));if(excluded(i,j)){check(!same,"wanted differing spoke");changed++}else{check(same,"unexpected metric discrepancy");edgeChecks++}}
function perms(a){if(a.length===0)return [[]];return a.flatMap((x,i)=>perms(a.filter((_,j)=>j!==i)).map(b=>[x,...b]))}
let graphAutos=0,metricAutos=0,fullAutos=0;for(let p of perms([0,1,2,3]))for(let bits=0;bits<16;bits++){let map=Array(N);for(let i=0;i<n;i++){map[i]=p[i];let flip=bits>>i&1;map[n+i]=(flip?2*n:n)+p[i];map[2*n+i]=(flip?n:2*n)+p[i]}graphAutos++;let measured=true,all=true;for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){let same=eq(sq(GP,i,j),sq(GQ,map[i],map[j]));if(!same){all=false;if(!excluded(i,j))measured=false}}if(measured)metricAutos++;if(all)fullAutos++}
check(fullAutos===0,"isometric");check(metricAutos===1,"nonunique measured graph iso");
// Exact exposure witnesses by solving the at-most-two link constraints, with rational ratio.
let exposures=0,forbidden=0,signChecks=0;
for(let side of [0,1]){let L=side?mu:lambda,B=side?bprime:b,dd=side?dp:d;
let reqs=[];for(let i=0;i<N;i++){reqs.push([i]);for(let j=i+1;j<N;j++)reqs.push([i,j])}
for(let req of reqs){let zero=new Set(req);if(req.length===2&&excluded(req[0],req[1])){forbidden++;continue}
let adj=Array.from({length:n},()=>[]);
for(let i=0;i<n;i++){let j=(i+1)%n,az=zero.has(n+i),bz=zero.has(2*n+j);if(!az&&!bz)continue;let iz=zero.has(i),jz=zero.has(j);if(iz||jz){check(!az||!iz,"forbid left");check(!bz||!jz,"forbid right");continue}let ratio=mul(L[i],az&&!bz?q(2):bz&&!az?q(1,2):O);adj[i].push([j,div(O,ratio)]);adj[j].push([i,ratio])}
let xx=Array(n).fill(null);for(let i=0;i<n;i++)if(xx[i]===null){xx[i]=zero.has(i)?Z:O;let st=[i];while(st.length){let v=st.pop();for(let [j,r]of adj[v]){if(xx[j]===null){xx[j]=mul(xx[v],r);st.push(j)}else check(eq(xx[j],mul(xx[v],r)),"constraint consistency")}}}
let aa=Array(n),bb=Array(n);for(let i=0;i<n;i++){let j=(i+1)%n,az=zero.has(n+i),bz=zero.has(2*n+j),diff=sub(xx[i],mul(L[i],xx[j]));if(az){aa[i]=Z;bb[j]=div(diff,dd[i])}else if(bz){bb[j]=Z;aa[i]=div(neg(diff),B[i])}else{aa[i]=div(add(sg(diff)<0?neg(diff):diff,O),B[i]);bb[j]=div(add(diff,mul(B[i],aa[i])),dd[i])}check(eq(add(xx[i],mul(B[i],aa[i])),add(mul(L[i],xx[j]),mul(dd[i],bb[j]))),"affine equation")}
let vals=[...xx,...aa,...bb];for(let i=0;i<N;i++){check(zero.has(i)?sg(vals[i])===0:sg(vals[i])>0,"exposed sign");signChecks++}exposures++;
}}

const lcm=(a,b)=>a/gcd(a,b)*b;
function intColumns(B,cols){let A=B.map(r=>cols.map(j=>r[j]));let den=cols.map((_,i)=>A.reduce((s,r)=>lcm(s,r[i][1]),1n));return A.map(r=>r.map((v,j)=>v[0]*(den[j]/v[1])))}
const ZU=intColumns(Tbasis,[0,1,2]),normal=[49810205065080757n,-17627088510875200n,-102399381864189850n],a=[normal[1],-normal[0],0n],bb=[normal[2],0n,-normal[0]];
const dotI=(x,y)=>x.reduce((s,v,i)=>s+v*y[i],0n),Y=ZU.map(r=>[dotI(r,a),dotI(r,bb)]);
const YY=Y.map(r=>r.map(v=>q(v))),K2=mm(YY,tr(YY)),P2=ma(G,K2),Q2=ma(H,K2);
check(rref(P2).P.length===6&&rref(Q2).P.length===6,"compressed rank");check(eqM(ma(Q2,ms(P2,neg(O))),D),"compressed difference");check(eqM(mm(P2,yp.map(v=>[q(...v.split("/").map(BigInt))])),M(N,1,()=>Z)),"compressed positive P");check(eqM(mm(Q2,yq.map(v=>[q(...v.split("/").map(BigInt))])),M(N,1,()=>Z)),"compressed positive Q");
let PC=intColumns(G,rref(G).P).map((r,i)=>[...r,...Y[i]]),QC=intColumns(H,rref(H).P).map((r,i)=>[...r,...Y[i]]);
function comb(n,k){let o=[];function go(i,a){if(a.length===k){o.push(a.slice());return}for(let j=i;j<=n-k+a.length;j++){a.push(j);go(j+1,a);a.pop()}}go(0,[]);return o}
function det(A){let B=A.map(r=>r.slice()),n=B.length,prev=1n,sign=1n;for(let i=0;i<n-1;i++){let j=i;while(j<n&&B[j][i]===0n)j++;if(j===n)return 0n;if(j!==i){[B[j],B[i]]=[B[i],B[j]];sign=-sign}let p=B[i][i];for(let j=i+1;j<n;j++)for(let k=i+1;k<n;k++){let z=B[j][k]*p-B[j][i]*B[i][k];check(z%prev===0n,"Bareiss");B[j][k]=z/prev}for(let j=i+1;j<n;j++)B[j][i]=0n;prev=p}return sign*B[n-1][n-1]}
let signs=0;
function graph(X){let facets=new Set,full=(1<<N)-1;for(let f of comb(N,X[0].length)){let A=f.map(i=>[1n,...X[i]]),mask=f.reduce((s,i)=>s|1<<i,0),s=0,bad=false;for(let j=0;j<N;j++)if(!f.includes(j)){let d=det([...A,[1n,...X[j]]]);signs++;let z=d>0n?1:d<0n?-1:0;if(z===0){mask|=1<<j;continue}if(s&&z!==s){bad=true;break}s=z}if(!bad&&s)facets.add(mask)}let F=[...facets];function face(b){let x=full,seen=false;for(let v of F)if((v&b)===b){seen=true;x&=v}return seen&&x===b}for(let i=0;i<N;i++)check(face(1<<i),"not extreme");let E=M(N,N,(i,j)=>i!==j&&face((1<<i)|(1<<j)));return{E,F}}
let gp=graph(PC),gq=graph(QC),missing=[],diff=0;for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){check(gp.E[i][j]===gq.E[i][j],"compressed graph mismatch");if(!gp.E[i][j])missing.push([i,j]);if(excluded(i,j))check(!gp.E[i][j],"changed actual edge");if(!eq(sq(P2,i,j),sq(Q2,i,j)))diff++}check(diff===8,"compressed changed count");
let degree=gp.E.map(r=>r.reduce((s,v)=>s+Number(v),0)),map=Array(N).fill(-1),used=Array(N).fill(false),order=Array.from({length:N},(_,i)=>i).sort((a,b)=>degree[a]-degree[b]),graphPerms=0,metricPerms=0,fullPerms=0;
function dfs(k){if(k===N){graphPerms++;let measured=true,all=true;for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){let same=eq(sq(P2,i,j),sq(Q2,map[i],map[j]));if(!same){all=false;if(gp.E[i][j])measured=false}}if(measured)metricPerms++;if(all)fullPerms++;return}let i=order[k];for(let j=0;j<N;j++)if(!used[j]&&degree[i]===degree[j]){let good=true;for(let l=0;l<k;l++){let z=order[l];if(gp.E[i][z]!==gq.E[j][map[z]]){good=false;break}}if(good){map[i]=j;used[j]=true;dfs(k+1);used[j]=false;map[i]=-1}}}
dfs(0);check(fullPerms===0,"compressed isometry");

let firstP=graph(intColumns(G,rref(G).P)),firstQ=graph(intColumns(H,rref(H).P));
const mid=M(4,2,(i,j)=>div(add(mul(r[i],YY[4+i][j]),YY[8+i][j]),add(O,r[i])));
function orient(i,j,k){let a=sub(mid[j][0],mid[i][0]),b=sub(mid[j][1],mid[i][1]),c=sub(mid[k][0],mid[i][0]),d=sub(mid[k][1],mid[i][1]);return sg(sub(mul(a,d),mul(b,c)))}
let o=[orient(0,1,3),orient(0,1,2),orient(1,3,2),orient(3,0,2)];check(o[0]!==0&&o.every(x=>x===o[0]),"midpoint 2 not strictly inside triangle 013");
console.log(JSON.stringify({status:"PASS",dimension:6,vertices:12,normal:normal.map(String),facetsP:gp.F.length,facetsQ:gq.F.length,firstFacetsP:firstP.F.length,firstFacetsQ:firstQ.F.length,determinantSigns:signs,missing,diff,graphPerms,metricPerms,fullPerms,midpointOrientations:o}))

