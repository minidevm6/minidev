#!/bin/bash
# MiniDev effects for any terminal. Free. Mac and Linux.
#   bash minidev-fx.sh            all of them, one after another
#   bash minidev-fx.sh fire       just one: walk spin rain boom army fire ship
#   bash minidev-fx.sh fire heart a look after it: classic shades heart wizard
# Press Ctrl-C to stop. It only draws. It reads nothing, saves nothing and never goes online.
# The real one holds your laptop open: https://heyminidev.shop
# Fan made. Not made by or connected to Anthropic.

all="walk spin rain boom army fire ship"
fx=${1:-all}; look=${2:-classic}
case " all $all " in *" $fx "*) ;; *) echo "Pick one: $all"; exit 1 ;; esac
case " classic shades heart wizard " in *" $look "*) ;; *) echo "Looks: classic shades heart wizard"; exit 1 ;; esac
size=$(stty size 2>/dev/null </dev/tty) || size="24 80"
rows=${size% *}; cols=${size#* }
[ "${rows:-0}" -ge 12 ] 2>/dev/null || rows=24
[ "${cols:-0}" -ge 30 ] 2>/dev/null || cols=80
[ "$rows" -gt 40 ] && rows=40
[ "$cols" -gt 110 ] && cols=110
secs=${SECS:-6}
bye() { printf '\033[0m\033[?25h\033[?1049l'; }
trap 'bye; exit 0' INT TERM
printf '\033[?1049h\033[?25l'
[ "$fx" = all ] || all=$fx
for e in $all; do
  LC_ALL=C awk -v E="$e" -v L="$look" -v W="$cols" -v R="$((rows - 1))" -v D="$secs" '
  function put(x, y, c) { x = int(x); y = int(y); if (x >= 0 && x < W && y >= 0 && y < H) P[y * W + x] = c }
  function bri(c, k,  a) { split(c, a, ";"); return int(a[1] * k) ";" int(a[2] * k) ";" int(a[3] * k) }
  # him: cx is his middle, fy is under his feet, k is his size, sx squeezes him sideways (for the spin)
  function guy(cx, fy, k, sx,  i, j, q, x, y, a, b, n) {
    for (j = 0; j < SH; j++) for (i = 0; i < 11; i++) {
      q = substr(M[j], i + 1, 1); if (q == ".") continue
      a = cx + (i - 5.5) * k * sx; b = cx + (i - 4.5) * k * sx; if (a > b) { n = a; a = b; b = n }
      if (sx < 0 && (q == "e" || q == "s" || q == "h")) q = "#"
      for (y = 0; y < k; y++) for (x = int(a + .5); x < b || x == int(a + .5); x++) put(x, fy - (SH - j) * k + y, CL[q])
    }
  }
  function show(msg,  y, x, u, d, lu, ld, o, s) {
    o = "\033[H"
    for (y = 0; y < H; y += 2) {
      lu = ld = "x"
      for (x = 0; x < W; x++) {
        u = P[y * W + x]; d = P[(y + 1) * W + x]
        if (u == "" && d == "") { if (lu != "" || ld != "") { o = o "\033[0m"; lu = ld = "" } o = o ((y * W + x) in T ? T[y * W + x] : " "); if ((y * W + x) in T) lu = "x"; continue }
        if (d != ld) { o = o (d == "" ? "\033[49m" : "\033[48;2;" d "m"); ld = d }
        if (u == "") { if (lu != "0") { o = o "\033[38;2;18;16;18m"; lu = "0" } o = o " "; continue }
        if (u != lu) { o = o "\033[38;2;" u "m"; lu = u }
        o = o "\342\226\200"
      }
      o = o "\033[0m" (y + 2 < H ? "\n" : "")
    }
    s = int((W - length(msg)) / 2); if (s < 0) s = 0
    printf "%s\n%*s\033[1m%s\033[0m\033[K", o, s, "", msg; fflush()
  }
  BEGIN {
    srand(); H = R * 2 - 2; if (H % 2) H--
    O = "242;104;26"; CL["#"] = O; CL["e"] = "26;18;14"; CL["s"] = "16;16;20"; CL["h"] = "214;32;60"; CL["p"] = "118;72;224"; CL["y"] = "244;198;78"
    n = 0
    if (L == "wizard") { M[n++] = ".....p....."; M[n++] = "....ppp...."; M[n++] = "...ppypp..."; M[n++] = "ppppppppppp" }
    M[n++] = ".#########."; M[n++] = (L == "shades" ? ".#sssssss#." : L == "heart" ? ".##h###h##." : ".##e###e##.")
    M[n++] = "###########"; M[n++] = ".#########."; M[n++] = ".#.#...#.#."; M[n++] = ".#.#...#.#."; SH = n
    K = int(H * .62 / SH); if (K > W / 14) K = int(W / 14); if (K < 1) K = 1
    mid = W / 2; foot = int((H + SH * K) / 2)
    for (x = 0; x < W; x++) { FA[x] = rand() * 60; SP[x] = 9 + rand() * 16 }
    for (i = 0; i < 90; i++) { SX[i] = int(rand() * W); SY[i] = rand(); SS[i] = .3 + rand() }
    if (E == "boom") { guy(mid, foot, K, 1); for (q in P) { NB++; BP[NB] = q; BC[NB] = P[q]; AN[NB] = rand() * 6.283; SPD[NB] = 6 + rand() * W * .55 } }
    dt = .05; frames = int(D / dt)
    for (f = 0; f < frames; f++) {
      split("", P); split("", T); t = f * dt; msg = ""
      if (E == "walk") {
        x = -K * 7 + t / D * (W + K * 14); hop = int(sin(t * 9) ^ 2 * K); guy(x, foot - hop, K, 1)
        for (i = 0; i < W; i++) if ((i + int(t * 0)) % 3) put(i, foot + 1, "90;84;80"); msg = "just checking on things"
      } else if (E == "spin") {
        c = cos(t * 3.4); w = c < 0 ? -1 : 1; if (c * w < .16) c = .16 * w; guy(mid, foot, K, c); msg = "while true; do spin minidev; done"
      } else if (E == "rain") {
        k = t < 2 ? 0 : (t - 2) / 1.6; if (k > 1) k = 1
        for (x = 0; x < W; x++) { h = (t * SP[x] + FA[x]) % (H + 26); for (j = 0; j < 14; j++) { y = int(h) - j; if (y >= 0 && y < H) P[y * W + x] = j ? bri(O, (1 - j / 14) * (1 - .6 * k)) : "255;236;214" } }
        if (k > 0) { for (q in P) SV[q] = P[q]; split("", P); guy(mid, foot, K, 1); for (q in P) { if ((q * 7919) % 997 < k * 1000) SV[q] = P[q] } split("", P); for (q in SV) P[q] = SV[q]; split("", SV) }
        msg = k < 1 ? "looking for him in the code" : "found him"
      } else if (E == "boom") {
        if (t < 1.3) { guy(mid, foot, K, 1); msg = "$ rm -rf minidev" }
        else {
          e = t - 1.3; back = e < 2 ? 0 : (e - 2) / 1.2; if (back > 1) back = 1; back = back * back * (3 - 2 * back); g = (1 - exp(-3 * e)) * (1 - back)
          for (i = 1; i <= NB; i++) { x = BP[i] % W; y = int(BP[i] / W); put(x + cos(AN[i]) * SPD[i] * g, y + sin(AN[i]) * SPD[i] * g * .7, BC[i]) }
          msg = e < 2 ? "deleted." : "he put himself back"
        }
      } else if (E == "army") {
        n = 1 + int(t * 1.7); if (n > 7) n = 7; k = 1; while (n * 13 * (k + 1) <= W && (SH + 2) * (k + 1) * (n > 2 ? 2 : 1) <= H) k++
        rw = int(H / ((SH + 2) * k)); if (rw < 1) rw = 1; if (n == 1) rw = 1; while (n * 12 * k > W && n > 1) n--
        for (j = 0; j < rw; j++) for (i = 0; i < n; i++) guy((i + .5) * W / n, int((j + .5) * H / rw + SH * k / 2) - int(sin(t * 7 + i + j * 1.3) ^ 2 * 2), k, 1)
        msg = n * rw == 1 ? "i asked for one more" : n * rw " of him now"
      } else if (E == "fire") {
        pc = int(8 + t * 24); if (pc > 99) pc = 99; hot = pc / 99
        for (x = 0; x < W; x++) { h = H * .72 * hot ^ 1.6 * (.62 + .2 * sin(x * .31 + t * 6) + .14 * sin(x * .83 - t * 11) + .1 * rand()); for (j = 0; j < h; j++) { q = j / h; P[(H - 1 - j) * W + x] = q < .35 ? "255;214;92" : q < .7 ? "250;128;32" : "170;44;22" } }
        for (i = -1; i <= 1; i++) for (j = -1; j <= 0; j++) { sv = CL["#"]; for (q in CL) { OLD[q] = CL[q]; CL[q] = "20;14;14" } guy(mid + i, foot + j, K, 1); for (q in OLD) CL[q] = OLD[q] }
        guy(mid, foot, K, 1); msg = "context " pc "% full. " (pc > 90 ? "he is fine" : "still going")
      } else if (E == "ship") {
        e = t - 1.4; if (e < 0) e = 0; v = e / 2; if (v > 1) v = 1; off += (.4 + v * 5)
        for (i = 0; i < 90; i++) { y = (SY[i] * H + off * SS[i]) % H; for (j = 0; j <= v * 6 * SS[i]; j++) put(SX[i], y - j, bri("230;224;214", .75 / (1 + j * .5))) }
        up = int(v * K); guy(mid, foot - up + (e > 0 ? int(rand() * 2) : 0), K, 1)
        if (e > 0) for (j = 0; j < K * (2 + 3 * v); j++) { w = K * 2.4 * (1 - j / (K * (2 + 3 * v))) + rand() * 2; for (x = -w; x <= w; x++) put(mid + x, foot - up + j, (x < 0 ? -x : x) < w * .4 ? "255;232;150" : "250;120;30") }
        msg = e == 0 ? "$ git push" : "shipped"
      }
      show(msg); system("sleep 0.03")
    }
  }'
done
bye
echo "That was MiniDev. The real one holds your laptop open: https://heyminidev.shop"
