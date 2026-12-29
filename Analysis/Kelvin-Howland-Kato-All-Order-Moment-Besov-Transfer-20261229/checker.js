
const N=100,bin=Array.from({length:N+1},(_,n)=>Array(n+1).fill(1n));for(let n=2;n<=N;n++)for(let j=1;j<n;j++)bin[n][j]=bin[n-1][j-1]+bin[n-1][j];let fac=[1n];for(let n=1;n<=N;n++)fac[n]=fac[n-1]*BigInt(n);
let coefficients=0,shifts=0,derivatives=0;for(let k=1;k<=40;k++){for(let n=1;n<=N;n++){let c=0n;for(let j=0;j<=Math.min(k-1,n);j++)c+=(n-j)%2?-bin[n][j]:bin[n][j];let expected=n<k?0n:((n+k-1)%2?-1n:1n)*bin[n-1][k-1];if(c!==expected)throw Error("tail coeff");coefficients++;if(n>=k){let d2=((n-k)%2?1n:-1n)*bin[n-1][k-1];if(c!==d2)throw Error("derivative");derivatives++;}}
 for(let j=0;j<k;j++){if(bin[k-1][j]*fac[k-1-j]*fac[j]!==fac[k-1])throw Error("shift");shifts++;}}
console.log({coefficients,shifts,derivatives});
