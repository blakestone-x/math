'use strict';

// Direct signed Franel rows compared with the finite moment theorem.
function inv(a,m) {
 let r=a%m,s=m,x=1n,y=0n;
 while(s){let q=r/s;[r,s]=[s,r-q*s];[x,y]=[y,x-q*y];}
 if(r!==1n) throw Error('inv');
 return (x%m+m)%m;
}
function modpow(a,e,m){let b=1n;while(e){if(e&1n)b=b*a%m;a=a*a%m;e>>=1n;}return b;}
function evalT(a,p,q,r,M) {
 let N=a*p**q, PP=BigInt(p), e=BigInt(r);
 let unit=1n,v=0,sum=1n;
 for(let k=1;k<N;k++){
  let num=N-k,den=k;
  while(num%p===0){num/=p;v++;}
  while(den%p===0){den/=p;v--;}
  unit=unit*(-BigInt(num))*inv(BigInt(den),M)%M;
  if(unit<0)unit+=M;
  sum+=modpow(unit*PP**BigInt(v)%M,e,M);
 }
 return sum%M;
}
function defect(a,p,q,r,h) {
 let PP=BigInt(p),M=PP**BigInt(4*q+h), pN=PP**BigInt(q), A=BigInt(a);
 let t=evalT(a,p,q,r,M), u=evalT(a,p,q-1,r,M),mod=PP**BigInt(h);
 let out=((1n-BigInt(r)*A*pN)*t-(1n-BigInt(r)*A*pN/PP)*u*PP)%M;
 if(out%(pN**4n)!==0n)throw Error('bad congruence');
 out=(out/pN**4n*inv(A,mod))%mod;
 return Number((out+mod)%mod);
}

function formula(a,p,m,r,h){
 let PP=BigInt(p),A=BigInt(a),R=BigInt(r),M=PP**BigInt(h),Z=PP**BigInt(m),N=a*p**m;
 let H=0n;for(let i=1;i<p**h;i++)if(i%p)H+=inv(BigInt(i),M*M)**2n;
 H=(H%(M*M))/M;
 let C= (-R*(R*R-1n)*inv(12n,M))%M;
 let su=0n;let W=1n,v=0, Wh=1n;
 for(let i=1;i<N;i++){
  let x=BigInt(i), X=x, y=BigInt(N-i),s=0;
  while(X%PP===0n){s++;X/=PP;v--;}
  while(y%PP===0n){y/=PP;v++;}
  W=W*(-y)*inv(X,M)%M;if(W<0)W+=M;
  let wh=modpow(W*PP**BigInt(v)%M,R,M);
  let fact=x/Z;
  if(s<m){
   let z=(Z/PP**BigInt(s))*inv(X,M)%M;
   let Y=A*z%M;
   let B=1n,G=0n;
   for(let l=0;l<=r;l++){
    if(l>=3){let K=(l%2===0?-1n:1n)*B;G+=K*modpow(Y,BigInt(l-3),M);}
    if(l>=2){let K=(l%2===0?1n:-1n)*B*(1n-R)*inv(2n,M);G+=K*modpow(Y,BigInt(l-2),M);}
    B=B*(R-BigInt(l))/BigInt(l+1);
   }
   su+= A*A*(1n-Y)*Wh*G;
  } else {
   let xz=x/Z;
   let E=((2n*xz*inv(A,M)-1n)*(Wh-wh)-R*(Wh+wh))*inv(2n,M);
   su+=xz*(xz-A)*E;
  }
  Wh=wh;
 }
 let T=evalT(a,p,m,r,M*Z)/Z;
 let ans=(H*(C*A*A*T+R*A*inv(2n,M)*su))%M;
 return Number((ans+M)%M);
}
function check(p,a,r,q,h){
 const lhs=defect(a,p,q,r,h), rhs=formula(a,p,h,r,h);
 if(lhs!==rhs)throw Error(JSON.stringify({p,a,r,q,h,lhs,rhs}));
}
let guaranteed=0, exploratory=0;
for(const p of [5,7,11,13]) for(const a of [1,2,3,p+1])
for(const r of [0,1,2,3,4,5,6,7,8,12]) for(const q of [2,3]){
 check(p,a,r,q,1); guaranteed++;
}
for(const [p,a,r,q] of [[5,1,2,6],[5,3,3,6],[5,6,6,6],[5,2,5,7],[7,1,7,6],[7,2,4,6]]){
 check(p,a,r,q,2); guaranteed++;
}
for(const p of [5,7,11])for(const a of [1,2,3,p+1])
for(const r of [2,3,4,5,6,7,8])for(const h of [2,3]){
 check(p,a,r,3,h); exploratory++;
}
if (defect(1,5,1,2,3)!==124||defect(1,5,2,2,3)!==94) throw Error('exception');
console.log(guaranteed+' guaranteed-range formula checks; '+exploratory+' pre-threshold checks; level-one exception verified.');
