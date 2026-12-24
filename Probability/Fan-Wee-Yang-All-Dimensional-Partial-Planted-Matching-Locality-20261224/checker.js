// Small exact-enumeration checks for weighted monomer-dimer messages and local TV.
function Z(w,rows,cols,memo=new Map()) {
 let key=rows.join(",")+"|"+cols.join(",");
 if(memo.has(key))return memo.get(key);
 if(rows.length===0||cols.length===0)return 1;
 let i=rows[0],rest=rows.slice(1),z=Z(w,rest,cols,memo);
 for(let j of cols) z+=w[i][j]*Z(w,rest,cols.filter(k=>k!==j),memo);
 memo.set(key,z);return z;
}
function marginal(w,rows,cols,i) {
 const z=Z(w,rows,cols),rr=rows.filter(k=>k!==i),p0=Z(w,rr,cols)/z;
 return [p0,...w[0].map((_,j)=>cols.includes(j)?w[i][j]*Z(w,rr,cols.filter(k=>k!==j))/z:0)];
}
let seed=48273;function rng(){seed=(Math.imul(seed,1664525)+1013904223)|0;return (seed>>>0)/2**32;}
let checks=0, maxErr=0;
for(let t=0;t<500;t++){
 let n=4+Math.floor(4*rng()),m=4+Math.floor(4*rng());
 let X=Array.from({length:n},()=>6*rng()-3),Y=Array.from({length:m},()=>6*rng()-3);X[0]=0;
 let w=X.map(x=>Y.map(y=>Math.exp(-Math.abs(x-y))*(.2+3*rng())));
 let rows=X.map((_,i)=>i),cols=Y.map((_,j)=>j),p=marginal(w,rows,cols,0);
 if(Math.abs(p.reduce((a,b)=>a+b,0)-1)>1e-11)throw Error("normalization");
 const z=Z(w,rows,cols),rr=rows.slice(1),zr=Z(w,rr,cols);
 let den=1;
 for(let j of cols)den+=w[0][j]*Z(w,rr,cols.filter(k=>k!==j))/zr;
 maxErr=Math.max(maxErr,Math.abs(1/den-zr/z));
 for(let j of cols){
  let mu=Z(w,rr,cols.filter(k=>k!==j))/zr;
  maxErr=Math.max(maxErr,Math.abs(w[0][j]*p[0]*mu-p[j+1]));
 }
 let R=1.2+2*rng(),ell=.2+.3*rng(),short=Y.map((_,j)=>j).filter(j=>Math.abs(Y[j])<=R),localX=rows.filter(i=>Math.abs(X[i])<=R),pl=marginal(w,localX,short,0);
 let D=0,b=0;
 for(let i of localX){D=Math.max(D,w[i].reduce((a,b)=>a+b,0));b=Math.max(b,w[i].reduce((a,x,j)=>a+(Math.abs(X[i]-Y[j])>ell?x:0),0))}
 for(let j of short){D=Math.max(D,w.reduce((a,z)=>a+z[j],0));b=Math.max(b,w.reduce((a,z,i)=>a+(Math.abs(X[i]-Y[j])>ell?z[j]:0),0))}
 let k=Math.floor(R/(2*ell))-1;if(k>=0){
 let theta=D/(1+D),E=theta**k*Math.log(1+D)+2*b*(1+D);
 let bound=Math.min(1,Math.expm1(2*E)+2*b);
 let tv=.5*p.reduce((a,v,j)=>a+Math.abs(v-pl[j]),0);
 if(tv>bound+1e-12)throw Error("bound");checks++;
 }
}
if(maxErr>1e-11)throw Error("recursion");
// A long path where the contraction bound is nontrivial. Matchings of a path
// have partition function F_l=F_(l-1)+lambda F_(l-2); p of endpoint root=F_(l-1)/F_l.
function chainRoot(l,lambda){let a=1,b=1;for(let i=2;i<=l;i++){let c=b+lambda*a;a=b;b=c;}return a/b;}
let nontrivial=0;
for(let lambda of [.1,.5,1,3,8])for(let R of [20,40,80,160]){
 let k=Math.floor(R/2)-1,D=2*lambda,theta=D/(1+D),E=theta**k*Math.log(1+D),bound=Math.min(1,Math.expm1(2*E));
 let tv=Math.abs(chainRoot(R+1,lambda)-chainRoot(2*R+3,lambda));
 if(tv>bound+1e-12)throw Error("chain");if(bound<1)nontrivial++;
}
console.log({recursionChecks:500,maximumRecursionError:maxErr,localChecks:checks,nontrivialChainBounds:nontrivial});
