// Node.js. All comparisons use exact integers or fractions; no libraries.
'use strict';
const ok=(x,s)=>{if(!x)throw Error(s)};
class F{
 constructor(n,d=1){this.n=BigInt(n);this.d=BigInt(d)}
 add(y){return new F(this.n*y.d+y.n*this.d,this.d*y.d)}
 mul(y){return new F(this.n*y.n,this.d*y.d)}
 div(y){return new F(this.n*y.d,this.d*y.n)}
 pow(k){return new F(this.n**BigInt(k),this.d**BigInt(k))}
 gt(y){return this.n*y.d>y.n*this.d}
}
const f=(n,d=1)=>new F(n,d),one=f(1);
const E4=x=>one.add(x).add(x.pow(2).div(f(2))).add(x.pow(3).div(f(6))).add(x.pow(4).div(f(24)));
ok(f(3).div(f(251,100).mul(f(43,28))).gt(f(31,40)),'cube base');
ok(f(251,100).pow(2).gt(f(44,7)),'sqrt(2pi) upper');
ok(f(1).add(f(-22,7*16)).pow(2).gt(f(9,14)),'smallest width at m=16');
ok(f(1).add(f(-22,7*9)).pow(2).gt(f(9,26)),'a=3 larger widths');
ok(f(1).add(f(-22,7*15)).pow(2).gt(f(9,34)),'a>=5');
let c=0;
for(const [a,R,B] of [[3,f(5,3),f(27,20)],[5,f(7,5),f(49,40)],[7,f(11,7),f(5,4)],[9,f(11,9),f(7,6)],[11,f(1),f(109,100)]]){
 const m=3*a;
 ok(f(31,40).mul(E4(f(43,126).mul(R))).gt(B),'B lower');
 ok(B.mul(f(m,m+1).pow(2)).gt(one),'increasing m');
 if(a===3)ok(f(11).mul(B.pow(m)).gt(f(15*m).mul(one.add(f(m,60)))),'a=3 endpoint');
 else ok(B.pow(m).gt(f(15).mul(one.add(f(3,a*a)))),'other endpoint');
 c++;
}
const z=f(3,8);ok(f(2).mul(z.add(z.pow(4).div(f(1).add(f(-27,512))))).gt(f(0)),'positive');
ok(f(4,5).gt(f(2).mul(z.add(z.pow(4).div(f(485,512))))),'Gaussian square lattice bound');
console.log('exact rational cube/end-point regimes:',c);
function row(n){const a=[1n];for(let i=1;i<=n;i++)a.push(a[i-1]*BigInt(n-i+1)/BigInt(i));return a}
const sg=n=>n%2?-1n:1n;
let d=0,profiles=0,edge=0;
for(const p of [5,7,11,13,17,19])for(let a=3;a<p&&a<=13;a+=2)for(let q=2;q<=3;q++){
 const U=p**(q-1),P=p*U;if(a*P>2000)continue;const b=(a-1)/2,R=row(a*U-1),S=row(a*P-1);
 for(const m of (q===2&&a===3&&(U===5||U===7)?Array.from({length:7},(_,i)=>9+i):[3*a,3*a+1,4*a])){
  const L=(w)=>w.reduce((s,n,k)=>s+sg(k)*n**BigInt(m),0n);
  const r=L(R)*2n**BigInt((P-U)*a*m)-L(S),v=r<0n?-r:r;
  const cutoff=5n*R[b*U-1]**BigInt(m)*2n**BigInt((P-U)*a*m);
  ok(v>cutoff,'signed Fourier gap over five tail tips');ok(r*sg((a*U-1)/2)>0n,'orientation');
  profiles++;if(q===2&&a===3&&(U===5||U===7)&&m>=9&&m<=15)edge++;
 }
}
for(const p of [3,5,7,11,13,17,19,23,29,31,37])for(let a=2;a<p;a++){
 const R=row(a-1),S=row(a*p-1),x=R[Math.floor((a-1)/2)],y=S[Math.floor((a*p-1)/2)];
 const m=a>=9?Math.ceil(a/2):3*a;
 // Worst possible phase cancellation from all noncentral parent terms against equal central terms.
 const lower=R.reduce((s,z)=>s+(z===x?1n:-1n)*z**BigInt(m),0n);
 ok(lower*2n**BigInt((a*p-1)*(m-1))>y**BigInt(m-1)*2n**BigInt((a-1)*m),'literal depth-one triangle');d++;
}
ok(edge===14,'small-angle coverage');
console.log('small-angle exceptions checked:',edge);
console.log('literal signed Fourier-gap profiles:',profiles,'depth-one extremal triangle profiles:',d);
