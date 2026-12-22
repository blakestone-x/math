const text=console.log;
// Independent complete finite proof test. Run Node; expected {unmarked:29,A:41,B:41,configs:1570,pairsTest:37809367,failures:0,samples:[]}.
console.log(JSON.stringify((function(){

const pairs=[];for(let i=0;i<3;i++)for(let j=i;j<3;j++)pairs.push([i,j]);const states=[[-1,-1],...pairs],all=7;
const has=(m,a,b)=>!!(m&(1<<states.findIndex(([x,y])=>x===Math.min(a,b)&&y===Math.max(a,b))));
const bit=(m,a)=>!!(m&(1<<a));const X=(m,a,b)=>bit(m,3*a+b),Y=(m,a)=>bit(m,9+a);
function can(S,p,q){if(p!==q&&bit(S,0))return true;for(let [a,b]of pairs)if(has(S,a,b)&&((a!==p&&b!==q)||(a!==q&&b!==p)))return true;return false}
function unmarked(S){let z=bit(S,0),dist=pairs.some(([a,b])=>a!==b&&has(S,a,b));if(z!==dist)return false;for(let p=0;p<3;p++)for(let q=0;q<3;q++)for(let w=0;w<3;w++){if(!can(S,p,w)||!can(S,q,w))continue;if(w!==p&&w!==q&&z)continue;let ok=false;for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(a!==p&&a!==q&&b!==w&&has(S,a,b))ok=true;if(!ok)return false}return true}
function lineCan(L,p){return (L&~(1<<p))!==0}
function tripleCan(L,p,q,r){return (q!==r&&lineCan(L,p))||(p!==r&&lineCan(L,q))||(p!==q&&lineCan(L,r))}
function basisEx(bases){let set=new Set(bases);for(let a of bases)for(let b of bases){let d=a&~b,e=b&~a;while(d){let i=d&-d;d^=i;let f=e,ok=false;while(f){let j=f&-f;f^=j;if(set.has((a^i)|j)){ok=true;break}}if(!ok)return false}}return true}
function unionA(S,L){let b=[];for(let i=0;i<7;i++)for(let j=i+1;j<7;j++){let ok=j===6?lineCan(L,i>>1):can(S,i>>1,j>>1);if(ok)b.push((1<<i)|(1<<j))}return b.length&&basisEx(b)}
function unionB(S,L){let b=[];for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)for(let k=j+1;k<7;k++){let ok=k===6?can(S,i>>1,j>>1):tripleCan(L,i>>1,j>>1,k>>1);if(ok)b.push((1<<i)|(1<<j)|(1<<k))}return b.length&&basisEx(b)}
function checkA(S,L,m,gadget){
for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(X(m,a,b)&&(!has(S,a,b)||!bit(L,b)))return false;
for(let a=0;a<3;a++)if(Y(m,a)&&(!(S&1)||!bit(L,a)))return false;
for(let p=0;p<3;p++)for(let q=0;q<3;q++){
 if(!lineCan(L,p)||!can(S,p,q))continue;
 let ok=false;for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(a!==q&&b!==p&&X(m,a,b))ok=true;for(let l=0;l<3;l++)if(p!==q&&l!==p&&Y(m,l))ok=true;if(!ok)return false;
}
for(let l=0;l<3;l++)if(Y(m,l))for(let p=0;p<3;p++)if(p!==l){let ok=false;for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(a!==l&&b!==p&&X(m,a,b))ok=true;if(!ok)return false}
for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(a!==b&&X(m,a,b)&&!(m>>9&~(1<<a)))return false;
if(gadget&&bit(S,0)&&L)for(let l=0;l<3;l++){let allowed=(1<<(9+l));for(let p=0;p<3;p++)if(p!==l)allowed|=1<<(4*p);if((m&~allowed)===0)return false}
return true}
function checkB(S,L,m){
for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(X(m,a,b)&&(!has(S,a,b)||!bit(L,b)))return false;
for(let a=0;a<3;a++)if(Y(m,a)&&(!(S&1)||!bit(L,a)))return false;
for(let s=0;s<3;s++)for(let t=0;t<3;t++)for(let u=0;u<3;u++){
 if(!can(S,t,u)||!tripleCan(L,s,t,u))continue;
 let ok=false;for(let l=0;l<3;l++)if(t!==u&&l!==s&&Y(m,l))ok=true;
 for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(X(m,a,b)&&((s!==t&&a!==t&&b!==u)||(s!==u&&a!==u&&b!==t)))ok=true;
 if(!ok)return false;
}
for(let l=0;l<3;l++)if(Y(m,l))for(let p=0;p<3;p++)if(p!==l){let ok=false;for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(a!==l&&b!==p&&X(m,a,b))ok=true;if(!ok)return false}
for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(a!==b&&X(m,a,b)&&!(m>>9&~(1<<a)))return false;
return true}
function compatibleS(S,T){if((S&1)&&(T&1))return true;for(let [a,b]of pairs)if(has(S,a,b))for(let [c,d]of pairs)if(has(T,c,d)&&((a!==c&&b!==d)||(a!==d&&b!==c)))return true;return false}
function compatibleM(m,n){for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(Y(m,a)&&a!==b&&Y(n,b))return true;for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(X(m,a,b))for(let c=0;c<3;c++)for(let d=0;d<3;d++)if(X(n,c,d)&&a!==c&&b!==d)return true;return false}
let Ss=[];for(let S=1;S<128;S++)if(unmarked(S))Ss.push(S);
let Ls=[1,2,4,7],As=[],Bs=[];
for(let S of Ss)for(let L of Ls){
 let am=[],bm=[];
 if(unionA(S,L))for(let m=1;m<4096;m++)if(checkA(S,L,m,true))am.push(m);
 if(unionB(S,L))for(let m=1;m<4096;m++)if(checkB(S,L,m))bm.push(m);
 if(am.length)As.push({S,L,ms:am});if(bm.length)Bs.push({S,L,ms:bm});
}
let failures=[],configs=0,pairsTest=0;
for(let a of As)for(let b of Bs)if(compatibleS(a.S,b.S)&&!(a.L===b.L&&a.L!==7)){configs++;for(let m of a.ms)for(let n of b.ms){pairsTest++;if(!compatibleM(m,n))failures.push({a:[a.S,a.L,m],b:[b.S,b.L,n]})}}
return {unmarked:Ss.length,A:As.length,B:Bs.length,configs,pairsTest,failures:failures.length,samples:failures.slice(0,5)}

})()));
