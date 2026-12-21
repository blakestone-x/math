'use strict';
const A=x=>{if(!x)throw Error('assert')};
const S=10n**22n;
let sizes=0;
function up(p,q){return (p*S+q-1n)/q}
for(let k=2n;k<=100000n;k++){
 const den=128n*k**5n,u=up(1n,8n*k**3n),l=up(k,den-1n),lambda=up(1n,den);
 const ang=(l>up(3n,2n*den)?l:up(3n,2n*den))+u;
 A(ang*40n<S);
 const stab=ang+u+up(1n,k**4n);
 A(stab*k**3n<S&&stab*2n<S);
 A(u*64n<=S&&lambda+u<S/2n&&u*64n<S*15n);
 sizes++;
}
console.log({sizes});
