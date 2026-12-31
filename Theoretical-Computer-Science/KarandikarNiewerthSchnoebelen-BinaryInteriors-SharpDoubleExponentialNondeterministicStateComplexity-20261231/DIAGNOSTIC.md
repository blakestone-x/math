# Exact small-instance diagnostic for the binary interior construction

This is an independent finite diagnostic for the mathematical proof, not a substitute for it. It checks actual greedy binary subsequence tests rather than assuming positional alignment, and independently tests the counter conditions and exceptional-address comparison on every pair of complete flag lists and all one-symbol edits of every forbidden word. The checker is a direct implementation of the logical conditions of the three linear-state components, not a generated NFA transition table. Run in ordinary JavaScript after defining `text=console.log` if desired.

```javascript
function bits(i,l){return Array.from({length:l},(_,j)=>String((i>>j)&1)).join("")}
let hchar={"0":"ab","1":"aab","D":"aaab","H":"aaaab","U":"aaaaab","M":"aaaaaab"};
function h(s){return [...s].map(x=>hchar[x]).join("")}
function B(S,l){let b="";for(let i=0;i<1<<l;i++)b+="D"+((S>>i)&1?"M":"U")+bits(i,l);return b}
function sub(a,b){let i=0;for(let j=0;j<b.length&&i<a.length;j++)if(a[i]===b[j])i++;return i===a.length}
function parse(s,l){let hs=s.split("H");if(hs.length!==2)return null;let L=[];for(let str of hs){if(!str.length||str.length%(l+2))return null;let a=[];for(let i=0;i<str.length;i+=l+2){let z=str.slice(i,i+l+2);if(z[0]!=="D"||!"UM".includes(z[1])||!new RegExp("^[01]{"+l+"}$").test(z.slice(2)))return null;a.push([z[1],z.slice(2)])}L.push(a)}return L}
function complementChecker(s,l,exc){let P=parse(s,l);if(!P)return true;for(let a of P){if(a[0][1]!=="0".repeat(l)||a.at(-1)[1]!=="1".repeat(l)||a.slice(0,-1).some(x=>x[1]==="1".repeat(l))||a.filter(x=>x[0]===exc).length!==1)return true;for(let z=0;z+1<a.length;z++){let carry=1;for(let j=0;j<l;j++){let bit=Number(a[z][1][j]);if((bit^carry)!==Number(a[z+1][1][j]))return true;carry&=bit}}}let x=P[0].find(a=>a[0]===exc)[1],y=P[1].find(a=>a[0]===exc)[1];return [...x].some((b,j)=>b!==y[j])}
function literal(s,l,exc){for(let i=0;i<1<<l;i++){let S=exc==="M"?1<<i:((1<<(1<<l))-1)^(1<<i);if(s===B(S,l)+"H"+B(S,l))return true}return false}
let log=[];
for(let l=1;l<=3;l++){let M=1<<l,all=(1<<M)-1;let aux=Array.from({length:all+1},(_,S)=>B(S,l)),x=aux.map(s=>h(s+"H")),y=aux.map(h);let D=Array.from({length:M},(_,i)=>x[1<<i]+y[1<<i]),U=Array.from({length:M},(_,i)=>x[all^(1<<i)]+y[all^(1<<i)]);let pairs=0,tests=0;for(let S=0;S<=all;S++)for(let T=0;T<=all;T++){let w=x[S]+y[T],fd=D.some(z=>sub(z,w)),fu=U.some(z=>sub(w,z));if(fd!==!!(S&T)||fu!==((S|T)!==all))throw Error("alignment");for(let flag of ["M","U"]){let s=aux[S]+"H"+aux[T];if(complementChecker(s,l,flag)===literal(s,l,flag))throw Error("complement")}pairs++}
for(let ex of ["M","U"])for(let i=0;i<M;i++){let S=ex==="M"?1<<i:all^(1<<i),s=aux[S]+"H"+aux[S];for(let j=0;j<s.length;j++)for(let a of ["0","1","D","H","U","M"]){if(a===s[j])continue;let w=s.slice(0,j)+a+s.slice(j+1);if(complementChecker(w,l,ex)===literal(w,l,ex))throw Error("substitution");tests++}for(let j=0;j<s.length;j++){let w=s.slice(0,j)+s.slice(j+1);if(complementChecker(w,l,ex)===literal(w,l,ex))throw Error("deletion");tests++}for(let j=0;j<=s.length;j++)for(let a of ["0","1","D","H","U","M"]){let w=s.slice(0,j)+a+s.slice(j);if(complementChecker(w,l,ex)===literal(w,l,ex))throw Error("insertion");tests++}}
log.push({l,M,allOrderedPairs:pairs,binaryGreedyBoth:true,completeFlagChecker:true,oneEditMutations:tests})}text(log);
```

Observed exact output:

```json
[
  {
    "l": 1,
    "M": 2,
    "allOrderedPairs": 16,
    "binaryGreedyBoth": true,
    "completeFlagChecker": true,
    "oneEditMutations": 648
  },
  {
    "l": 2,
    "M": 4,
    "allOrderedPairs": 256,
    "binaryGreedyBoth": true,
    "completeFlagChecker": true,
    "oneEditMutations": 3216
  },
  {
    "l": 3,
    "M": 8,
    "allOrderedPairs": 65536,
    "binaryGreedyBoth": true,
    "completeFlagChecker": true,
    "oneEditMutations": 15648
  }
]
```
