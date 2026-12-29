console.log((()=>{

class F{
 constructor(n,d=1n){if(n instanceof F)return n;n=BigInt(n);d=BigInt(d);if(d<0n)n=-n,d=-d;let a=n<0n?-n:n,b=d;while(b){let t=a%b;a=b;b=t;}this.n=n/a;this.d=d/a;}
 add(b){b=new F(b);return new F(this.n*b.d+b.n*this.d,this.d*b.d)}
 sub(b){b=new F(b);return new F(this.n*b.d-b.n*this.d,this.d*b.d)}
 mul(b){b=new F(b);return new F(this.n*b.n,this.d*b.d)}
 div(b){b=new F(b);return new F(this.n*b.d,this.d*b.n)}
 cmp(b){b=new F(b);const v=this.n*b.d-b.n*this.d;return v<0n?-1:v>0n?1:0}
 pow(k){return new F(this.n**BigInt(k),this.d**BigInt(k))}
}
const f=(n,d=1)=>new F(n,d), zero=f(0),one=f(1),sum=L=>L.reduce((a,b)=>a.add(b),zero),prod=L=>L.reduce((a,b)=>a.mul(b),one);
function det(A){A=A.map(row=>row.map(x=>new F(x)));let n=A.length,res=one;for(let j=0;j<n;j++){let k=j;while(k<n&&A[k][j].n===0n)k++;if(k===n)return zero;if(k!==j){[A[j],A[k]]=[A[k],A[j]];res=res.mul(-1)}let z=A[j][j];res=res.mul(z);for(let i=j+1;i<n;i++){let a=A[i][j].div(z);for(let l=j+1;l<n;l++)A[i][l]=A[i][l].sub(a.mul(A[j][l]));}}return res}
function info(X,w){let p=X[0].length;return Array.from({length:p},(_,i)=>Array.from({length:p},(_,j)=>sum(X.map((x,l)=>w[l].mul(x[i]).mul(x[j])))))}
function* subsets(n,k,start=0,prev=[]){if(k===0){yield prev;return}for(let i=start;i<=n-k;i++)yield*subsets(n,k-1,i+1,[...prev,i])}
let s=73991;function rand(n){s=(Math.imul(s,1664525)+1013904223)>>>0;return s%n}
const assert=(b,m)=>{if(!b)throw Error(m)};
let cases=0,leverageChecks=0,subsetChecks=0,marginalChecks=0,exactExtrema=0,strictSupport=0;
function check(points,u,w,affine,extreme=false,supportEquality=false){
 let n=points.length,p=points[0].length+(affine?1:0),X=points.map(x=>affine?[...x,1]:x),U=info(X,u),du=det(U),dw=det(info(X,w)),v=u.map((x,i)=>x.mul(p).mul(w[i])),dv=det(info(X,v)),sv=sum(v),m=u.filter(x=>x.n).length;
 for(let i=0;i<n;i++){let y=X[i],B=U.map((r,j)=>r.map((a,k)=>a.add(f(y[j]).mul(y[k]))));let lev=det(B).div(du).sub(1);assert(lev.cmp(p)<=0,'KKT');if(u[i].n)assert(lev.cmp(p)===0,'active KKT');leverageChecks++}
 let L=Array.from({length:n},()=>zero),P=zero,EP=zero,ES=zero;
 for(const S of subsets(m===n?n:n,p)){let q=det(S.map(i=>X[i])).pow(2).mul(prod(S.map(i=>u[i]))).div(du);if(!q.n)continue;P=P.add(q);EP=EP.add(q.mul(prod(S.map(i=>w[i]))));ES=ES.add(q.mul(sum(S.map(i=>w[i]))));for(let i of S)L[i]=L[i].add(q);subsetChecks++}
 assert(P.cmp(1)===0,'probability');for(let i=0;i<n;i++){assert(L[i].cmp(u[i].mul(p))===0,'marginal');marginalChecks++}
 assert(ES.cmp(sv)===0,'Sv');assert(EP.mul(f(p).pow(p)).cmp(dv.div(du))===0,'DPP det');
 let ws=[...w].sort((a,b)=>a.cmp(b)).slice(0,p),lb=f(p).pow(p).mul(prod(ws));if(affine)lb=lb.div(sum(ws));
 let mid=affine?dv.div(du).div(sv):dv.div(du),actual=dw.div(du);assert(actual.cmp(mid)>=0&&mid.cmp(lb)>=0,'bound chain');if(extreme){assert(actual.cmp(lb)===0,'extremum');exactExtrema++}
 const un=Array.from({length:n},()=>f(1,n)),ru=det(info(X,un)).div(du);
 let sup=affine?f(p,n).pow(p-1).mul(one.add(f((p-1)*(m-p),m))):f(p,n).pow(p).mul(m-p+1);
 assert(ru.cmp(sup)>=0,'uniform active bound');if(supportEquality){assert(ru.cmp(sup)===0,'support sharp');strictSupport++}cases++;
}
function prior(n){let a=Array.from({length:n},()=>1+rand(20)),s=a.reduce((x,y)=>x+y);return a.map(x=>f(x,s))}
function simplex(d){return [Array(d).fill(0),...Array.from({length:d},(_,i)=>Array.from({length:d},(_,j)=>i===j?1:0))]}
for(let d=1;d<=4;d++)for(let n=d+1;n<=d+5;n++)for(let it=0;it<8;it++){
 let p=d+1,w=prior(n),ord=Array.from({length:n},(_,i)=>i).sort((a,b)=>w[a].cmp(w[b])),V=simplex(d),sw=sum(ord.slice(0,p).map(i=>w[i])),mu=V[0].map((_,j)=>sum(V.map((x,i)=>w[ord[i]].mul(x[j]))).div(sw));
 let points=Array.from({length:n},()=>mu),u=Array.from({length:n},()=>zero);
 for(let j=0;j<p;j++)points[ord[j]]=V[j],u[ord[j]]=f(1,p);
 check(points,u,w,true,true,n===p);
}
for(let d=1;d<=4;d++)for(let t=0;t<=4;t++)for(let z=0;z<=3;z++){
 let p=d+1,V=simplex(d),m=p+t,n=m+z;let A=[...V,...Array(t).fill(V[d])],cen=V[0].map((_,j)=>f(A.reduce((s,x)=>s+x[j],0),m));
 let points=[...A,...Array(z).fill(cen)],u=[...Array(d).fill(f(1,p)),...Array(t+1).fill(f(1,p*(t+1))),...Array(z).fill(zero)];
 check(points,u,prior(n),true,false,true);
}
for(let d=1;d<=3;d++)for(let it=0;it<22;it++){let points=[],u=[],p=d+1;for(let j=0;j<2**d;j++){
 let x=Array.from({length:d},(_,i)=>(j>>i)&1?1:-1);
 if(rand(3)===0){let z=1+rand(5);points.push(x,x);u.push(f(z,2**d*(z+1)),f(1,2**d*(z+1)))}else{points.push(x);u.push(f(1,2**d))}
 }let j=rand(3);while(j--){points.push(Array.from({length:d},()=>f(rand(3)-1,3)));u.push(zero)}
 check(points,u,prior(points.length),true);
}
for(let d=1;d<=4;d++)for(let t=0;t<=4;t++)for(let z=0;z<=3;z++){
 let n=d+t+z,V=simplex(d).slice(1),points=[...V,...Array(t).fill(V[d-1]),...Array(z).fill(Array(d).fill(0))],u=[...Array(d-1).fill(f(1,d)),...Array(t+1).fill(f(1,d*(t+1))),...Array(z).fill(zero)];
 check(points,u,prior(n),false,false,true);
}
return {cases,leverageChecks,subsetChecks,marginalChecks,exactExtrema,supportEqualityChecks:strictSupport,seed:73991};


})());
