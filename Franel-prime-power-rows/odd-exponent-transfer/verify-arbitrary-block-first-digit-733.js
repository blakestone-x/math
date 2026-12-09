"use strict";
// Node 18+, no dependencies. Direct integer binomial rows, not harmonic expansions.
function assert(c,s){if(!c)throw Error(s);}
function mod(x,m){return (x%m+m)%m;}
function pow(x,k,m){let y=1n;x=mod(x,m);while(k){if(k&1n)y=y*x%m;x=x*x%m;k>>=1n;}return y;}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let d=a/b;[a,b]=[b,a-d*b];[s,t]=[t,s-d*t];}assert(a===1n,"nonunit");return mod(s,m);}
function row(n){let t=[1n];for(let j=1;j<=n;j++)t.push(t[j-1]*BigInt(n+1-j)/BigInt(j));return t;}
function bern(n,p){let B=[1n];for(let j=1;j<=n;j++){let t=row(j+1),v=0n;for(let k=0;k<j;k++)v+=t[k]*B[k];B.push(mod(-v*inv(BigInt(j+1),p),p));}return B[n];}
let stat={blocks:0,checks:0,nonunit:0,deep:0},seen=new Set();
for(const prime of [5,7,11,13,17,19,23,29,31])for(let q=1;q<=4;q++){
 const p=BigInt(prime),P=prime**q,U=P/prime;
 if(P>800)continue;
 const C=mod(bern(prime-3,p)*inv(12n,p),p),i2=inv(2n,p),i4=inv(4n,p);
 const H=BigInt(P)**3n,Q=H*p;
 for(const aa of new Set([1,2,3,4,5,6,7,8,prime+1,prime+2,2*prime+2])){
  if(aa%prime===0||aa*P>4200)continue;
  const a=BigInt(aa),top=row(aa-1),ch=row(aa*P-1),pa=row(aa*U-1);
  for(let bb=0;bb<aa;bb++){
   let g=top[bb],pv=1n;while(g%p===0n){g/=p;pv*=p;}
   const den=inv(g,Q),b=BigInt(bb);
   const child=ch.slice(bb*P,(bb+1)*P).map(x=>{assert(x%pv===0n,"scale");return x/pv%Q*den%Q;});
   const parent=pa.slice(bb*U,(bb+1)*U).map(x=>{assert(x%pv===0n,"scale");return x/pv%Q*den%Q;});
   assert(child.every(x=>x%p!==0n)&&parent.every(x=>x%p!==0n),"unit");
   let L=C*a*(a*a+7n*((1n-a)*i2+b*(b+1n-a))),V=-7n*i4*C*a*a,W=3n*i4*C*a*a*a;
   for(const rr of [1,prime+2,3,2*prime+1]){
    const r=BigInt(rr),sum=arr=>arr.reduce((s,x)=>(s+pow(x,r,Q))%Q,0n);
    const d=mod(sum(child)-pow(2n,a*BigInt(P-U)*r,Q)*sum(parent),Q);
    assert(d%H===0n && d/H===mod(r*(L+r*(V+r*W)),p),
        "p,q,a,b,r="+[prime,q,aa,bb,rr]+" got "+d/H+" expected "+mod(r*(L+r*(V+r*W)),p));
    stat.checks++;
   }
   stat.blocks++;if(pv>1n)stat.nonunit++;if(q>=3)stat.deep++;seen.add(prime+":"+q);
  }
 }
}
console.log("PASS: "+JSON.stringify(stat)+"; prime/depth pairs="+seen.size);
let checks=0, deep=0;
for(const pp of [5,7,11,13,17]){
 const p=BigInt(pp), C=mod(bern(pp-3,p)*inv(12n,p),p);
 for(const h of [0,1])for(const q of [1,2])for(const A of [1,2,3,pp+1,pp+2,2*pp+2]){
  const P=pp**(q+h); if(A*P>3100)continue;
  const H=BigInt(P)**3n,Q=H*p,u=A%pp,m=(A-u)/pp;
  const ch=row(A*P-1),pa=row(A*P/pp-1),lo=row(u-1),hi=row(m);
  for(const r of [1n,3n,5n,BigInt(pp+2)]){
    const sum=(arr,M)=>arr.reduce((s,x)=>(s+pow(x,r,M))%M,0n), a=BigInt(A),z=BigInt(u);
    const d=mod(sum(ch,Q)-pow(2n,a*BigInt(P-P/pp)*r,Q)*sum(pa,Q),Q);
    const t=lo.reduce((acc,x,j)=>acc+pow(x,r,p)*(3n*z*z*(r*r-1n)-7n*z*r+7n+7n*(2n*BigInt(j)+1n-z)**2n),0n);
    assert(d%H===0n && d/H===mod(sum(hi,p)*C*z*r*inv(4n,p)*t,p),"full row "+[pp,h,q,A,r]);
    checks++;if(h>0)deep++;
  }
 }
}
console.log("PASS: "+checks+" full-row Lucas reductions, including "+deep+" prime-divisible multipliers.");
