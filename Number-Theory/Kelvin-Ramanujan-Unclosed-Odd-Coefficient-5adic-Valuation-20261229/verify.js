const MOD=625,pi=[0,1],zero=[0,0],one=[1,0],R=(x)=>((x%MOD)+MOD)%MOD;const add=(a,b)=>[R(a[0]+b[0]),R(a[1]+b[1])],sub=(a,b)=>[R(a[0]-b[0]),R(a[1]-b[1])],mul=(a,b)=>[R(a[0]*b[0]+5*a[1]*b[1]),R(a[0]*b[1]+a[1]*b[0])],sc=(a,b)=>a.map(x=>R(x*b));
function inv(a,m=MOD){a=Number((BigInt(a)%BigInt(m)+BigInt(m))%BigInt(m));for(let j=1;j<m;j++)if(a*j%m===1)return j;throw Error("not unit")}
const Q=[R(-inv(2)),inv(2)],Qi2=[R(3*inv(2)),inv(2)];
const N=120,bin=Array.from({length:N+1},(_,j)=>Array(j+1).fill(1));for(let j=2;j<=N;j++)for(let k=1;k<j;k++)bin[j][k]=R(bin[j-1][k-1]+bin[j-1][k]);
let B=Array.from({length:2*N+1},()=>Array(N+1).fill(zero));let b0=1,b1=1;for(let j=0;j<=N;j++){B[0][j]=[b0,0];B[1][j]=[b1,0];b0=R(b0*(-inv(12)));b1=R(b1*11*inv(12));}
let recurrence=0,integerModel=0,interpolated=0,cumulants=0,halfOdd=0,halfEven=0,otherOdd=0,otherEven=0;
for(let m=0;m<2*N-1;m++)for(let j=0;j<=N;j++){let v=zero,p=1;for(let k=0;k<=Math.min(3,j);k++){v=add(v,sc(sub(B[m][j-k],mul(Q,B[m+1][j-k])),R(bin[j][k]*p)));p=R(p*5*(m+1));}B[m+2][j]=mul(Qi2,v);recurrence++}
const mod5=x=>((x%5)+5)%5;let pow2=1,pow3=1;
for(let j=0;j<=N;j++){for(let m=0;m<=2*N;m++){let beta=[mod5(m),mod5(m*(m-1))],a=add(sc(sub(one,beta),pow2),sc(beta,pow3));if(B[m][j].some((x,i)=>mod5(x)!==mod5(a[i])))throw Error("integer model");integerModel++}pow2=mod5(2*pow2);pow3=mod5(3*pow3)}
function gcd(a,b){if(a<0n)a=-a;while(b){[a,b]=[b,a%b]}return a}
function binRat(num,den){let a=1n,b=1n,A=[];for(let h=0;h<=2*N;h++){if(h){a*=BigInt(num-(h-1)*den);b*=BigInt(den*h);let g=gcd(a,b);a/=g;b/=g;}if(b%5n===0n)throw Error("bin coeff not 5 integral");A.push(R(Number(a%625n)*inv(Number(b%625n))))}return A}
let diffs=[];for(let j=0;j<=N;j++){let a=B.slice(0,2*j+1).map(row=>row[j]);let ds=[];while(a.length){ds.push(a[0]);a=a.slice(1).map((x,i)=>sub(x,a[i]))}diffs.push(ds)}
let params=[];for(let den=1;den<=7;den++)if(den%5)for(let num=-10;num<=10;num++)if(gcd(BigInt(num),BigInt(den))===1n)params.push([num,den]);
for(let [num,den] of params){let br=mod5(num*inv(den,5)),beta=[br,mod5(br*(br-1))],A=binRat(num,den),C=[],K=[zero],p2=1,p3=1;for(let j=0;j<=N;j++){let x=zero;for(let h=0;h<=2*j;h++)x=add(x,sc(diffs[j][h],A[h]));C.push(x);let expect=add(sc(sub(one,beta),p2),sc(beta,p3));if(x.some((v,i)=>mod5(v)!==mod5(expect[i])))throw Error("interpolation");interpolated++;p2=mod5(p2*2);p3=mod5(p3*3);}
 for(let j=1;j<=N;j++){let x=C[j];for(let k=1;k<j;k++)x=sub(x,sc(mul(K[k],C[j-k]),bin[j-1][k-1]));K.push(x);cumulants++;
 let [a,c]=x.map(mod5);if(br===3){if(j%2){if(a||c!==(j%4===1?1:2))throw Error("half odd");halfOdd++}else{if(!a)throw Error("half even");halfEven++}}
 if(br===2||br===4){if(j%2&&j>=3){if(j%4===1){if(a||c!==2)throw Error("other odd π")}else if(!a)throw Error("other odd unit");otherOdd++}else if(j%2===0){if(!a)throw Error("other even");otherEven++}}
 }
}
console.log({N,params:params.length,recurrence,integerModel,interpolated,cumulants,halfOdd,halfEven,otherOdd,otherEven});
