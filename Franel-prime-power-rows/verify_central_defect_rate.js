'use strict';

// Exact modular binomial products versus the higher-precision centered-harmonic formula.
function inv(a,m) {
 let r=(a%m+m)%m,s=m,x=1n,y=0n;
 while(s){let q=r/s;[r,s]=[s,r-q*s];[x,y]=[y,x-q*y];}
 if(r!==1n) throw Error('inv');
 return (x%m+m)%m;
}
function ratio(a,p,q,M) {
 let R=1n,N=a*p**q;
 for(let i=1;i<N;i++)if(i%p)R=R*(1n+BigInt(N)*inv(BigInt(i),M))%M;
 return R;
}
function res(x,M){return (x%M+M)%M;}
function check(a,p,q) {
 const P=BigInt(p),A=BigInt(a),M=P**BigInt(3*q),N=p**q;
 const level=3*q, row=P**BigInt(level), rowNext=row*P**3n;
 const r=ratio(a,p,q,M*row), rn=ratio(a,p,q+1,M*rowNext);
 if((r-1n)%row||(rn-1n)%rowNext)throw Error('raw binomial rate');
 const observed=res(-(r*((rn-1n)/rowNext)-(r-1n)/row)*inv(2n,M),M);
 let harmonic=0n,Hmod=P**BigInt(2*q);
 for(let i=1;i<N;i++)if(i%p)harmonic+=res(2n*inv(BigInt(2*i-N),Hmod),Hmod)**4n;
 harmonic%=Hmod;
 const den=P**BigInt(q-1);
 if(harmonic%den)throw Error('harmonic denominator');
 const timesP=harmonic/den;
 const expected=res(3n*(P*P-1n)*A**5n*P**BigInt(2*q-1)*timesP*inv(4n,M),M);
 if(observed!==expected)throw Error(JSON.stringify({a,p,q,observed:String(observed),expected:String(expected)}));
}
let count=0;
for(const p of [5,7,11,13,17,19,23,29,31,37,41,43]){
 for(const a of [1,2,3,p+1,p-1])for(let q=1;q<=(p<=7?4:p<=13?3:a===1?2:1);q++){
   check(a,p,q);count++;
 }
}
console.log(count+' higher-precision central increment checks.');

const p37=37n, n37=p37*p37, m37=n37*n37;
let harmonic37=0n;
for(let i=1n;i<n37;i++)if(i%p37)
 harmonic37=(harmonic37+(2n*inv(2n*i-n37,m37))**4n)%m37;
if(harmonic37!==222n*n37)throw Error('p=37 exceptional valuation');
console.log('p=37 exceptional centered harmonic value verified.');
