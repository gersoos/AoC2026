\cd ../day5
\pwd

assert:{x~y};



// [A]: When pressed, appends A to the displayed value. (If the displayed value was 0, it is replaced with A instead.) So, if the screen currently shows 0, pushing [3] once would change the value to 3, and pushing it a second time would change the value to 33.
// [*A]: When pressed, multiplies the displayed value by A. If the screen currently shows 0, pushing [*11] once would leave the value as 0; if the screen currently shows 123, pushing [*11] would change the value to 1353.
// [/A]: When pressed, divides the displayed value by A, rounded down. If the screen currently shows 118, pushing [/7] would change the value to 16; pushing [/7] again would change the value to 2.
// [A->B]: When pressed, replaces all instances of A in the displayed value with B. If the screen currently shows 101, pushing [1->8] would change the value to 808. If the screen currently shows 0, pushing [0->8] would change the value to 8.
// [oct]: When pressed, replaces the displayed value with the digits of its octal representation. If the screen currently shows 123, pushing [oct] would change the value to 173; pushing [oct] a second time would change the value to 255.
// [bksp]: When pressed, removes the rightmost digit of the displayed value. (If the displayed value only had one digit, the value becomes 0 instead.) If the screen currently shows 26, pushing [bksp] would change the value to 2; pushing [bksp] a second time would change the value to 0, and pushing [bksp] again would leave the value as 0.

.d5.append:  {[str;param] $["0"~str[0];param;str,param]};
.d5.multiply:{[str;param] string over[*] "J"$(str;param)};
.d5.divide:  {[str;param] string over[div] "J"$(str;param)};
.d5.replace: {[str;fr;to] ssr[str;fr;to]};
.d5.oct:{[str] $["0"~str[0];enlist "0";raze string 8 vs "J"$str]};
.d5.bksp:{[str] $[2>count str;enlist "0";-1_str]};



assert ["11"; .d5.append[enlist "1";"1"] ];
assert[ enlist "3"; .d5.multiply[enlist "1";"3"] ];
assert[ enlist "4"; .d5.divide["16";"4"] ];
assert[ "18881"; .d5.replace["10001";"0";"8"]];
assert[ "10001"; .d5.replace["10001";"8";"0"]];
assert[ enlist "0"; .d5.oct[enlist "0"]];
assert[ "173"; .d5.oct["123"]];
assert[ "255"; .d5.oct["173"]];
assert[ "17"; .d5.bksp["173"]];
assert[ enlist "0"; .d5.bksp[enlist "0"]];

// [*9] [0->3] [/3] [*5] [5] [oct] [1->9] [9] [bksp]

funs:(.d5.multiply[;"9"];
  .d5.replace[;"0";"3"];
  .d5.divide[;"3"];
  .d5.multiply[;"5"];
  .d5.append[;enlist "5"];
  .d5.oct;
  .d5.replace[;"1";"9"];
  .d5.append[;enlist "9"];
  .d5.bksp);

assert["115";first enlist[funs[4]] @\: "11"];

funs[0] enlist "0";
funs[1] enlist "0";
funs[2] enlist "0";
funs[3] enlist "0";
funs[4] enlist "0";
funs[5] enlist "0";
funs[6] enlist "0";
funs[7] enlist "0";

f0:enlist enlist "0";
f1:funs @\:enlist "0";

ff: distinct raze {funs @\: x } each;

sum asc "J"$ff ff ff f0;
