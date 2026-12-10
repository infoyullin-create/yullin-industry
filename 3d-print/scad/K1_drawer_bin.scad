// 율린 공간활용 3D 프린팅 · K1 맞춤 서랍 정리함
// 서랍 안쪽 크기를 넣으면 칸 크기를 자동 계산합니다. 서포트 없이 바닥면 그대로 출력.

/* [서랍 크기로 자동 계산] */
// 켜면 아래 서랍 크기와 칸 수로 정리함 크기를 계산
use_drawer = false;
// 서랍 안쪽 폭 (mm)
drawer_w = 300;
// 서랍 안쪽 깊이 (mm)
drawer_d = 450;
// 가로 칸 수
cols = 3;
// 세로 칸 수
rows = 3;
// 정리함 사이 여유 (mm)
gap = 1;

/* [정리함 하나 크기] */
bin_w = 100;
bin_d = 150;
bin_h = 50;

/* [모양] */
wall = 1.6;
floor_t = 1.2;
corner_r = 6;
// 깊이 방향 칸막이 개수
dividers = 1;
// 칸막이 높이 (정리함 높이 대비)
divider_ratio = 0.7;

/* [Hidden] */
$fn = 48;
W = use_drawer ? (drawer_w - gap * (cols + 1)) / cols : bin_w;
D = use_drawer ? (drawer_d - gap * (rows + 1)) / rows : bin_d;
c = 0.6; // 바닥 모따기 (코끼리발 방지)

module rr(w, d, r) { translate([r, r]) offset(r = r) square([w - 2 * r, d - 2 * r]); }

module body() {
  hull() {
    linear_extrude(0.01) translate([c, c]) rr(W - 2 * c, D - 2 * c, corner_r - c);
    translate([0, 0, c]) linear_extrude(bin_h - c) rr(W, D, corner_r);
  }
}

difference() {
  body();
  translate([wall, wall, floor_t]) linear_extrude(bin_h) rr(W - 2 * wall, D - 2 * wall, corner_r - wall);
}
if (dividers > 0)
  for (i = [1 : dividers])
    intersection() {
      translate([0, D * i / (dividers + 1) - 0.6, 0]) cube([W, 1.2, floor_t + (bin_h - floor_t) * divider_ratio]);
      body();
    }
