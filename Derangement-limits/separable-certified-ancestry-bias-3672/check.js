function occupation(N){
let s=Array(N+1).fill(0n),a=s.slice();s[1]=1n;a[0]=1n;a[1]=1n;
for(let n=2;n<=N;n++){for(let j=1;j<n;j++)s[n]+=2n*s[j]*s[n-j];s[n]-=s[n-1];a[n]=2n*s[n];}
const hm=[],hp=[],nm=[],inv=[];
const fact=[];
for(let n=1;n<=N;n++){
hm[n]=Array(2*N+1).fill(0n);hp[n]=hm[n].slice();nm[n]=hm[n].slice();inv[n]=hm[n].slice();
if(n===1){hm[1][N]=hp[1][N]=1n;}
else {
for(let j=1;j<n;j++){
const t=n-j;
for(let i=0;i<=t;i++){
const w=a[i]*a[t-i], sh=t-2*i;
for(let d=-(j-1);d<=j-1;d++)if(hp[j][N+d])hm[n][N+d+sh]+=w*hp[j][N+d];
}}
for(let d=-(n-1);d<=n-1;d++){
let miss=0n;
for(let j=1;j<n;j++)miss+=nm[j][N+d]*inv[n-j][N+d];
hp[n][N+d]=s[n]-miss;
}
}
for(let d=-N;d<=N;d++){
nm[n][N+d]=s[n]-hm[n][N+d];inv[n][N+d]=nm[n][N+d]+(n===1?0n:s[n]-hp[n][N+d]);
}
fact.push([n,s[n],hm[n][N]]);
}
return fact;
}
function enumerate(nmax){
const counts=[], memo=[[],[[[1]],[[1]]]];
for(let n=1;n<=nmax;n++){
let num=0,bad=0;
if(n===1){num=bad=1;}else{
if(n<nmax)memo[n]=[[],[]];
for(let sign=0;sign<2;sign++){
const vals=[];
function go(rem, off, k){
if(rem===0){if(k<2)return; if(n<nmax)memo[n][sign].push(vals.slice());if(sign===1){num++;if(vals.some((val,i)=>val===i+1))bad++}return;}
for(let j=1;j<=Math.min(rem,n-1);j++){
for(const perm of memo[j][1-sign]){
const shift=sign ? rem-j : off;
for(const v of perm)vals.push(v+shift);
go(rem-j,off+j,k+1);vals.length-=j;
}
}
}
go(n,0,0);
}}
counts.push([n,num,bad]);
}
return counts;
}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
class Q{
constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<=0n)throw "sign";let g=gcd(a<0n?-a:a,b);this.a=a/g;this.b=b/g;}
add(t){return new Q(this.a*t.b+t.a*this.b,this.b*t.b)}
sub(t){return this.add(new Q(-t.a,t.b))}
mul(t){return new Q(this.a*t.a,this.b*t.b)}
div(t){return new Q(this.a*t.b,this.b*t.a)}
lt(t){return this.a*t.b<t.a*this.b}
pow(n){return new Q(this.a**BigInt(n),this.b**BigInt(n))}
}
const T=10n**32n,A=141421356237309504880168872420969n;
function assert(ok,msg){if(!ok)throw Error(msg)}
assert(A*A<2n*T*T&&(A+1n)*(A+1n)>2n*T*T,"sqrt lower/upper");
const sqrtlo=new Q(A,T),sqrthi=new Q(A+1n,T),one=new Q(1),two=new Q(2),three=new Q(3);
const sLo=one.sub(one.div(sqrtlo)),sHi=one.sub(one.div(sqrthi)),rLo=three.sub(two.mul(sqrthi)),rHi=three.sub(two.mul(sqrtlo));
const tab=enumerate(11);const dp=occupation(140);assert(dp.slice(0,11).every((x,i)=>x.every((y,j)=>BigInt(y)===BigInt(tab[i][j]))),'DP and recursive enumeration agree');
assert(tab.map(x=>x[1]).join()==="1,1,3,11,45,197,903,4279,20793,103049,518859","shape totals");
assert(tab.map(x=>x[2]).join()==="1,0,1,5,19,90,425,2054,10185,51278,261817","hits");
let low=new Q(0),mis=new Q(0);
for(const [n,c,h] of dp){assert(0n<=h&&h<=c,'count bounds');const w=rLo.pow(n).div(sHi);low=low.add(w.mul(new Q(h)));mis=mis.add(w.mul(new Q(c-h)));}
const high=one.sub(mis);
const p=(s,h)=>one.div(one.sub(s.mul(one.sub(h))).pow(2)).sub(one);
const pLo=p(sLo,high),pHi=p(sHi,low);
assert(new Q(7158,10000).lt(low)&&high.lt(new Q(7560,10000)),"h interval");
assert(new Q(1599,10000).lt(pLo)&&pHi.lt(new Q(1899,10000)),"P interval");
assert(new Q(8404,10000).lt(one.div(one.add(pHi)))&&one.div(one.add(pLo)).lt(new Q(8622,10000)),"sign interval");
console.log(tab); console.log('PASS exact root-sign bracket (0.8404,0.8622)');