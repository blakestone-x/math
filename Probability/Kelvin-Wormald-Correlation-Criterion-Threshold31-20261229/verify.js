// Exact integer interval certificate of Harangi–Márton correlation threshold; Node.js BigInt.
// All parameters checked exactly; source proof describes Cauchy tails and Riccati barrier.
function run({d,lambdaNum,lambdaDen,H,K,B,X}){
 const S=1n<<BigInt(B), h=BigInt(H), ln=BigInt(lambdaNum),ld=BigInt(lambdaDen);
 if(![8,16].includes(H)||ln*ln<=BigInt(d-1)*ld*ld||BigInt(X)*ld*ld<=BigInt(d-1)*ld*ld+ln*(ln+ld)||10000n*ln>10001n*BigInt(d-1)*ld)throw Error('parameter inequality');
 const fld=(a,b)=>a>=0n?a/b:-((-a+b-1n)/b), cld=(a,b)=>-fld(-a,b);
 const add=(a,b)=>[a[0]+b[0],a[1]+b[1]];
 const neg=a=>[-a[1],-a[0]];
 const mulInt=(a,b)=>b>=0n?[a[0]*b,a[1]*b]:[a[1]*b,a[0]*b];
 const div=(a,b)=>[fld(a[0],b),cld(a[1],b)];
 const mul=(a,b)=>{let v=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [fld(v.reduce((a,b)=>a<b?a:b),S),cld(v.reduce((a,b)=>a>b?a:b),S)]};
 let fact=[1n];for(let j=1;j<d;j++)fact.push(fact[j-1]*BigInt(j));
 const choose=(n,k)=>fact[n]/(fact[k]*fact[n-k]);
 const tailP=H===8?cld(6n*S,1n<<BigInt(K)):cld(4n*S,1n<<BigInt(2*K)),tailF=H===8?cld(6n*S,1n<<BigInt(K+1)):cld(4n*S,1n<<BigInt(2*(K+1)));
 let F=[0n,0n],P=[S,S],switched=false,passed=0,minimumSwitch=null, minW=null;
 for(let u=0;u<X*H;u++){
  let uB=BigInt(u),pow=[1n],hp=[1n];for(let j=1;j<d;j++){pow.push(pow[j-1]*uB);hp.push(hp[j-1]*h)}
  let R=Array(d).fill(0n),Pco=Array(d).fill(0n),Qco=Array(d-1).fill(0n);
  for(let i=0;i<d;i++){for(let j=i;j<d;j++)R[i]+=fact[d-1]/fact[j]*choose(j,i)*pow[j-i]*hp[d-1-j];Pco[i]=choose(d-1,i)*pow[d-1-i];if(i<d-1)Qco[i]=choose(d-2,i)*pow[d-2-i];}
  const basis=(f0,f1)=>{let f=[f0,f1];for(let n=0;n<K-1;n++){let low=0n,high=0n;
      for(let i=1;i<=Math.min(d-1,n);i++){let a=-h*ld*R[i]*BigInt((n-i+2)*(n-i+1));let x=f[n-i+2];low+=a*x[1];high+=a*x[0];}
      for(let i=0;i<=Math.min(d-1,n);i++){let a=ld*Pco[i]*BigInt(n-i+1);let x=f[n-i+1];low+=a*x[0];high+=a*x[1];}
      for(let i=0;i<=Math.min(d-2,n);i++){let a=-ln*Qco[i];let x=f[n-i];low+=a*x[1];high+=a*x[0];}
      let den=h*ld*R[0]*BigInt((n+2)*(n+1));f.push([fld(low,den),cld(high,den)])
    }return f}
  let f=basis([S,S],[0n,0n]), g=basis([0n,0n],[S/h,S/h]);
  function sums(a){let F=[-tailF,tailF],P=[-tailP,tailP];for(let j=0;j<a.length;j++){F=add(F,a[j]);if(j)P=add(P,mulInt(a[j],h*BigInt(j)))}return [F,P]}
  let aa=sums(f),bb=sums(g);
  // interval enclosure through entire step using coefficients; f_actual(tau)=F*f+P*g
  let vals=[];for(let j=0;j<f.length;j++)vals.push(add(mul(F,f[j]),mul(P,g[j])));
  let absM=[F[0],F[1],P[0],P[1]].map(x=>x>=0n?x:-x).reduce((a,b)=>a>b?a:b);
  let tailf=cld((F[0]<0n?-F[0]:F[0])+ (F[1]<0n?-F[1]:F[1]) + (P[0]<0n?-P[0]:P[0])+(P[1]<0n?-P[1]:P[1]),S); // crude integer max combined
  // for actual solution Cauchy same initial norm absM/S; use precise scaled tail
  let ErrF=cld(absM*tailF,S),ErrP=cld(absM*tailP,S);
  let Flo=vals[0][0]-ErrF;for(let j=1;j<vals.length;j++)if(vals[j][0]<0n)Flo+=vals[j][0];
  let Wup=0n; // W=(x0+h*tau)*P-F, use recurrence W_j = u*(j+1) f_{j+1}+(j-1) f_j
  for(let j=0;j<vals.length;j++){let z=mulInt(vals[j],BigInt(j-1));if(j+1<vals.length)z=add(z,mulInt(vals[j+1],BigInt(u*(j+1))));if(j==0)Wup=z[1];else if(z[1]>0n)Wup+=z[1];}
  Wup+=cld(BigInt(u+1)*ErrP,h)+ErrF;
  if(u==0){ // prove F>0 for tau>0 via remainder O(tau^(K+1))
    let v=vals[1][0]-ErrF;for(let j=2;j<vals.length;j++)if(vals[j][0]<0n)v+=vals[j][0];if(v<=0n)return {fail:"start",u}
  } else if(!switched && Flo>0n){} else if(Wup<0n){if(!switched){switched=true;minimumSwitch=u/H};minW=Wup}
  else return {fail:"sign",u,x:u/H,Flo:Number(Flo)/Number(S),Wup:String(Wup).slice(0,60),switched,F:F.map(x=>Number(x)/Number(S)),P:P.map(x=>Number(x)/Number(S))};
  let Fnew=add(mul(F,aa[0]),mul(P,bb[0])),Pnew=add(mul(F,aa[1]),mul(P,bb[1]));F=Fnew;P=Pnew;passed++;
  
 }
 // λtail q=λ+1. F<0, P/F>q/X iff X P < q F.
 let tailSign=F[1]<0n && P[1]*BigInt(X)*ld < F[0]*(ln+ld);
 return {passed,minimumSwitch,tailSign,Fsign:[F[0]<0n,F[1]<0n],relativeWidths:[String(F[1]-F[0]).length,String(P[1]-P[0]).length],Fdigits:[String(F[0]).length,String(F[1]).length],conf:{d,lambdaNum,lambdaDen,H,K,B,X}}
}
const configs=[{"d":2,"lambdaNum":10001,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":19},{"d":3,"lambdaNum":14143,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":21},{"d":4,"lambdaNum":17321,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":23},{"d":5,"lambdaNum":20001,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":26},{"d":6,"lambdaNum":22361,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":28},{"d":7,"lambdaNum":24495,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":30},{"d":8,"lambdaNum":26458,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":32},{"d":9,"lambdaNum":28285,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":34},{"d":10,"lambdaNum":30001,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":37},{"d":11,"lambdaNum":31623,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":39},{"d":12,"lambdaNum":33167,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":41},{"d":13,"lambdaNum":34642,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":43},{"d":14,"lambdaNum":36056,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":45},{"d":15,"lambdaNum":37417,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":47},{"d":16,"lambdaNum":38730,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":49},{"d":17,"lambdaNum":40001,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":52},{"d":18,"lambdaNum":41232,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":54},{"d":19,"lambdaNum":42427,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":56},{"d":20,"lambdaNum":43589,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":58},{"d":21,"lambdaNum":44722,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":60},{"d":22,"lambdaNum":45826,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":62},{"d":23,"lambdaNum":46905,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":64},{"d":24,"lambdaNum":47959,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":66},{"d":25,"lambdaNum":48990,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":68},{"d":26,"lambdaNum":50001,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":71},{"d":27,"lambdaNum":50991,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":73},{"d":28,"lambdaNum":51962,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":75},{"d":29,"lambdaNum":52916,"lambdaDen":10000,"H":8,"K":220,"B":768,"X":77},{"d":30,"lambdaNum":13463,"lambdaDen":2500,"H":16,"K":360,"B":1024,"X":75}];
const dFilter=process.argv[2]===undefined?null:Number(process.argv[2]);
let total=0;for(const config of configs.filter(c=>dFilter===null||c.d===dFilter)){const result=run(config);if(result.passed!==config.X*config.H||result.minimumSwitch===null||!result.tailSign||!result.Fsign.every(Boolean))throw Error(JSON.stringify(result));console.log(JSON.stringify(result));total+=result.passed;}
console.log('Verified steps: '+total);
