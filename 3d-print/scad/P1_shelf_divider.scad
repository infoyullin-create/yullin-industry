// 율린 공간활용 3D 프린팅 · P1 선반 칸막이 클립
// 팬트리·다용도실 선반 앞에 끼워 프라이팬, 쟁반, 봉지를 세워 둡니다. 판처럼 눕혀 출력.

/* [선반] */
// 선반 두께 (mm)
board_t = 18;

/* [칸막이] */
depth = 200;
height = 150;
// 앞쪽 높이 (mm)
front_h = 90;
// 칸막이 판 두께 (mm)
t = 3;
// 클립 폭 (mm)
clip_w = 20;

/* [Hidden] */
$fn = 40;
fit = 0.2;
arm = 28;
ct = 4;

module panel() {
  offset(r = 6) offset(delta = -6)
    polygon([[0, 0], [depth, 0], [depth, height], [45, height], [0, front_h]]);
}
module clip2d() {
  translate([-ct, -board_t - fit - ct]) square([ct, board_t + fit + ct + 12]);
  translate([-ct, -board_t - fit - ct]) square([arm + ct, ct]);
  translate([-ct, 0]) square([arm + ct, ct]);
  polygon([[arm - 10, -board_t - fit], [arm - 2, -board_t - fit], [arm - 6, -board_t + 0.5]]);
}

linear_extrude(t) union() { panel(); clip2d(); }
linear_extrude(clip_w) offset(r = 0.8) offset(delta = -0.8) clip2d();
linear_extrude(clip_w) translate([depth - 30, 0]) square([30, 3]);
