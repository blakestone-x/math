function pop(x){let n=0;while(x){x&=x-1;n++}return n}
function metric(A){let n=A.length;if(n===1)return 0;let full=(1<<n)-1,best=n-1;for(let S=1;S<=full;S++){let c=pop(S);if(c>=best)continue;let sig=new Set(),good=true;for(let i=0;i<n;i++)if(!(S&(1<<i))){let s=A[i]&S;if(sig.has(s)){good=false;break;}sig.add(s)}if(good)best=c}return best}
function diam(A){let n=A.length,full=(1<<n)-1,D=n>1?1:0;for(let i=0;i<n;i++){let x=A[i]|(1<<i);if(x===full)continue;D=2;let reach=x;for(let j=0;j<n;j++)if(x&(1<<j))reach|=A[j];if(reach!==full)return 3;}return D}
function connectedBlock(A,S){let x=S&(-S);while(1){let y=x;for(let j=0;j<A.length;j++)if(x&(1<<j))y|=A[j]&S;if(y===x)return x===S;x=y}}
function partitions(n){let out=[];function rec(i,P){if(i===n){out.push(P.slice());return;}for(let j=0;j<P.length;j++){P[j]|=1<<i;rec(i+1,P);P[j]^=1<<i;}P.push(1<<i);rec(i+1,P);P.pop()}rec(0,[]);return out}
function bound(k,t,strict){return t<k?k-t+2**k-2**(k-t):k+2**k-t-(strict?2:1)}
let graphs=0,quotients=0,strict=0,arithmetic=0;
for(let n=2;n<=5;n++){let P=partitions(n),E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 for(let mask=0;mask<(1<<E.length);mask++){let A=Array(n).fill(0);for(let e=0;e<E.length;e++)if(mask&(1<<e)){let [i,j]=E[e];A[i]|=1<<j;A[j]|=1<<i;}let D=diam(A);if(D>2)continue;graphs++;let k=metric(A);
 for(let B of P){if(B.some(s=>!connectedBlock(A,s)))continue;let H=Array(B.length).fill(0);for(let i=0;i<B.length;i++)for(let j=i+1;j<B.length;j++){let adj=false;for(let a=0;a<n;a++)if((B[i]&(1<<a))&&(A[a]&B[j]))adj=true;if(adj){H[i]|=1<<j;H[j]|=1<<i;}}
 let t=n-B.length,val=metric(H);if(val>bound(k,t,false))throw Error("general");quotients++;
 if(D===2&&diam(H)===2){if(val>bound(k,t,true))throw Error("strict");strict++;}
 }
 }
}
for(let k=1;k<=35;k++)for(let t=0;t<k;t++)for(let a=0;a<=t;a++)for(let b=0;b<=t-a;b++){let u=t-a-b;for(let h=0;h<=u;h++){let y=b+u+h;for(let R=b;R<=k;R++){if(!b&&R)continue;let M=2**(k-t+u);if(M-Math.floor(y/2**R)<2**(k-t))throw Error("arithmetic");arithmetic++;}}}
console.log({graphs,quotients,strict,arithmetic});