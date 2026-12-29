let seed=273481;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
const D=10n**35n;let roots={};
for(let k=3;k<=9;k++){let lo=D/2n,hi=D-1n,K=BigInt(k);while(hi-lo>1n){let m=(hi+lo)/2n,g=m**K-(2n*m-D)*D**(K-1n);if(g>=0)lo=m;else hi=m}roots[k]=lo}
let radiusTests=0,expTests=0,unclipped=0;
const pc=x=>{let r=0;while(x){x&=x-1;r++}return r};
function check(n,sets){let k=sets.length,K=BigInt(k),N=1<<n,a=new Set([0]),p=1n;for(let B of sets){p*=BigInt(B.length);a=new Set([...a].flatMap(x=>B.map(y=>x^y)))}
 let dist=Array.from({length:N},(_,x)=>Math.min(...[...a].map(y=>pc(x^y)))),R=Math.max(...dist),rho=roots[k],Nbig=BigInt(N);
 if(p*D**BigInt(k*R)>Nbig**K*rho**BigInt(k*R))throw Error("radius");radiusTests++;
 for(let r=0;r<=n+1;r++){let val=BigInt(dist.filter(x=>x<=r).length);expTests++;if(val===Nbig)continue;unclipped++;
 if(val**K*rho**BigInt(k*r)<p*D**BigInt(k*r))throw Error("expansion")}
}
function subsets(n){let N=1<<n,out=[];for(let m=1;m<1<<N;m++)out.push(Array.from({length:N},(_,x)=>x).filter(x=>m>>x&1));return out}
for(let n=1;n<=2;n++){let all=subsets(n);for(let k=3;k<=6;k++){let arr=[];function f(j,start){if(j===k){check(n,arr);return}for(let x=start;x<all.length;x++){arr.push(all[x]);f(j+1,x);arr.pop()}}f(0,0)}}
for(let k=3;k<=9;k++)for(let n=3;n<=7;n++)for(let rep=0;rep<100;rep++){let N=1<<n,sets=Array.from({length:k},()=>{let a=[];for(let x=0;x<N;x++)if(rand(17)<rand(17))a.push(x);return a.length?a:[rand(N)]});check(n,sets)}
let H=(n,s)=>Array.from({length:1<<n},(_,x)=>x).filter(x=>pc(x)<=s),sharp=0;
for(let k=3;k<=9;k++)for(let s=0;s<=3;s++)for(let t=0;t<=4;t++){let n=t+k*s;if(n>10)continue;let A=H(n,s);check(n,Array.from({length:k},()=>A));sharp++}
let A=[3,8,12,13,16,23],C=A.slice();
for(let i=0;i<5;i++){let S=new Set(C);C=C.map(x=>x&(1<<i)&&!S.has(x^(1<<i))?x^(1<<i):x).sort((a,b)=>a-b)}
function triple(X){return new Set(X.flatMap(a=>X.flatMap(b=>X.map(c=>a^b^c))))}
let sA=triple(A),sC=triple(C);function rank(a){let b=[];for(let x of a){for(let y of b)x=Math.min(x,x^y);if(x){b.push(x);b.sort((x,y)=>y-x)}}return b.length}
let complement=Array.from({length:32},(_,i)=>i).filter(i=>!sA.has(i));if(rank(complement.map(x=>x^complement[0]))!==5||sC.size!==16||[0,1,4,10,1^4,1^10,4^10,1^4^10].some(x=>!sA.has(x^2)))throw Error("counterexample");
console.log({radiusTests,expTests,unclipped,sharp,C,complement,rank:rank(complement)});
