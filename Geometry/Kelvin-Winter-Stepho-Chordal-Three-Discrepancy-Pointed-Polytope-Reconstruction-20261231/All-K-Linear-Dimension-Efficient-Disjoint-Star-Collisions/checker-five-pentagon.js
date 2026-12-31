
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

const n=5,N=15;
let R=M(n,n,(i,j)=>j===(i+1)%n?O:Z),lambda=q(1,2),beta=q(n*n),d=add(beta,sub(O,lambda)),C=ms(mm(inv(ma(I(n),ms(R,neg(lambda)))),ma(ms(I(n),beta),ms(R,d))),neg(O)),e=div(sub(beta,lambda),add(beta,d)),f=div(add(beta,O),add(beta,d)),T=ma(ms(I(n),e),ms(ma(R,tr(R)),mul(f,q(1,2)))),Ti=inv(T),A=mm(ma(ms(I(n),e),ms(R,f)),Ti),B=mm(ma(ms(I(n),e),ms(tr(R),f)),Ti),P=[...C,...I(n),...ms(I(n),neg(O))],Q=[...ms(tr(C),neg(O)),...I(n),...ms(I(n),neg(O))],U=[...Ti,...A,...B].map(r=>r.slice(0,n-1));
let lcm=(a,b)=>a/gcd(a,b)*b;function intM(MM){let den=MM.flat().reduce((d,v)=>lcm(d,v[1]),1n);return MM.map(r=>r.map(v=>v[0]*(den/v[1])))}
let PP=intM(P),QQ=intM(Q),UU=intM(U);
function comb(n,k){let o=[];function go(i,a){if(a.length===k){o.push(a.slice());return}for(let j=i;j<=n-k+a.length;j++){a.push(j);go(j+1,a);a.pop()}}go(0,[]);return o}
function det(A){let B=A.map(r=>r.slice()),n=B.length,prev=1n,sign=1n;for(let i=0;i<n-1;i++){let j=i;while(j<n&&B[j][i]===0n)j++;if(j===n)return 0n;if(j!==i){[B[j],B[i]]=[B[i],B[j]];sign=-sign}let p=B[i][i];for(let j=i+1;j<n;j++)for(let k=i+1;k<n;k++)B[j][k]=(B[j][k]*p-B[j][i]*B[i][k])/prev;for(let j=i+1;j<n;j++)B[j][i]=0n;prev=p}return sign*B[n-1][n-1]}

let cm=[[0,0],[2,0],[3,2],[1,3],[-1,2]].map(r=>r.map(x=>q(x)));let centroid=[0,1].map(j=>div(cm.reduce((s,r)=>add(s,r[j]),Z),q(n)));cm=cm.map(r=>r.map((v,j)=>sub(v,centroid[j])));
let z=mm(Ti,cm),at=mm(ma(ms(I(n),e),ms(R,f)),z),bt=mm(ma(ms(I(n),e),ms(tr(R),f)),z),Y=[...z,...at,...bt],K=mm(mm(Y,[[q(1),q(1,3)],[q(1,3),q(2)]]),tr(Y)),Fbase=ms(ma(C,tr(C)),neg(O)),Hfirst=inv(Fbase),GP=ma(mm(mm(P,Hfirst),tr(P)),K),GQ=ma(mm(mm(Q,Hfirst),tr(Q)),K),D=ma(GQ,ms(GP,neg(O)));
check(rref(GP).P.length===7&&rref(GQ).P.length===7,"rank7");
let anchors=M(1,N,(i,j)=>j<n?Z:O);check(eqM(mm(anchors,GP),M(1,N,()=>Z))&&eqM(mm(anchors,GQ),M(1,N,()=>Z)),"centered anchors");
let PC=intM(P.map((r,i)=>[...r,...Y[i]])),QC=intM(Q.map((r,i)=>[...r,...Y[i]])),sgI=x=>x>0n?1:x<0n?-1:0,signChecks=0;
function graph(X){let F=new Set,full=(1<<N)-1;for(let f of comb(N,7)){let A=f.map(i=>[1n,...X[i]]),mask=f.reduce((s,i)=>s|1<<i,0),s=0,bad=false;for(let j=0;j<N;j++)if(!f.includes(j)){let z=sgI(det([...A,[1n,...X[j]]]));signChecks++;if(z===0){mask|=1<<j;continue}if(s&&z!==s){bad=true;break}s=z}if(!bad&&s)F.add(mask)}let ff=[...F];function face(b){let x=full,seen=false;for(let v of ff)if((v&b)===b){seen=true;x&=v}return seen&&x===b}for(let i=0;i<N;i++)check(face(1<<i),"not extreme");return {F:ff,E:M(N,N,(i,j)=>i!==j&&face((1<<i)|(1<<j)))}}
let pg=graph(PC),qg=graph(QC),missing=[],diff=0,checks=0;function sq(A,i,j){return sub(add(A[i][i],A[j][j]),mul(q(2),A[i][j]))}function exclude(i,j){if(i>j)[i,j]=[j,i];return i<n&&(j===n+i||j===2*n+i)}
for(let i=0;i<N;i++)for(let j=i;j<N;j++){check(pg.E[i][j]===qg.E[i][j],"graph");if(i!==j&&!pg.E[i][j])missing.push([i,j]);check(i===j||pg.E[i][j]!==exclude(i,j),"exact complement");let same=eq(sq(GP,i,j),sq(GQ,i,j));check(same!==exclude(i,j),"D difference");if(!same)diff++;checks++}
function perms(a){if(a.length===0)return [[]];return a.flatMap((x,i)=>perms(a.filter((_,j)=>j!==i)).map(b=>[x,...b]))}
let graphPerms=0,metricPerms=0,fullPerms=0;for(let p of perms([0,1,2,3,4]))for(let bits=0;bits<32;bits++){let map=Array(N);for(let i=0;i<n;i++){map[i]=p[i];let flip=bits>>i&1;map[n+i]=(flip?2*n:n)+p[i];map[2*n+i]=(flip?n:2*n)+p[i]}graphPerms++;let measured=true,all=true;for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){let same=eq(sq(GP,i,j),sq(GQ,map[i],map[j]));if(!same){all=false;if(!exclude(i,j))measured=false}}if(measured)metricPerms++;if(all)fullPerms++}
check(fullPerms===0,"isometric");
console.log(JSON.stringify({status:"PASS",dimension:7,vertices:15,facetsP:pg.F.length,facetsQ:qg.F.length,determinantSignChecks:signChecks,missing,diff,pairChecks:checks,graphPerms,metricPerms,fullPerms,centeredMidpoints:cm.map(r=>r.map(fmt))}))

