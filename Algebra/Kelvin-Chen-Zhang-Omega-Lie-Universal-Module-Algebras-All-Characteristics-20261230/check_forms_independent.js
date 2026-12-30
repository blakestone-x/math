// Independent expanded-bit implementation: all 2^24 tables, tests both canonical forms simultaneously.
const check=()=>{let counts={2:[0,0,0,0],4:[0,0,0,0]}, first={2:null,4:null}; const parity=Array.from({length:16},(_,x)=>((x^(x>>1)^(x>>2)^(x>>3))&1)); for(let code=0;code<(1<<24);code++){let a=code&15,b=(code>>>4)&15,c=(code>>>8)&15,d=(code>>>12)&15,e=(code>>>16)&15,f=(code>>>20)&15;
let j=(a&1?b:0)^(a&2?d:0)^(a&8?f:0)^(d&2?a:0)^(d&4?b:0)^(d&8?c:0)^(b&1?a:0)^(b&4?d:0)^(b&8?e:0);
if(j!==4)continue;
j=(a&1?c:0)^(a&2?e:0)^(a&4?f:0)^(e&2?a:0)^(e&4?b:0)^(e&8?c:0)^(c&1?a:0)^(c&4?d:0)^(c&8?e:0);if(j!==8)continue;
let j1=(b&1?c:0)^(b&2?e:0)^(b&4?f:0)^(f&2?a:0)^(f&4?b:0)^(f&8?c:0)^(c&1?b:0)^(c&2?d:0)^(c&8?f:0);
let j2=(d&1?c:0)^(d&2?e:0)^(d&4?f:0)^(f&1?a:0)^(f&4?d:0)^(f&8?e:0)^(e&1?b:0)^(e&2?d:0)^(e&8?f:0);
let rank=j1===0&&j2===0?2:j1===1&&j2===2?4:0;if(!rank)continue;let cs=counts[rank];cs[0]++;
let mult=false;for(let l=0;l<16;l++)if(parity[l&a]===1&&parity[l&b]===0&&parity[l&c]===0&&parity[l&d]===0&&parity[l&e]===0&&parity[l&f]===(rank===4?1:0)){mult=true;break}
if(mult)cs[1]++;else if(rank===2&&((a|b|c|d|e|f)&3)===0)cs[2]++;else {cs[3]++;if(!first[rank])first[rank]=[a,b,c,d,e,f]}
}return {counts,first}};
console.log(JSON.stringify(check()));

