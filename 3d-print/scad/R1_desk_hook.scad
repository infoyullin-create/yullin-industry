// 율린 공간활용 3D 프린팅 · R1 책상 가장자리 헤드셋·가방 걸이
// 책상 옆이나 앞 가장자리에 밀어 끼웁니다. 나사 없음. 옆으로 눕혀 출력해 고리가 층 방향으로 튼튼합니다.

/* [책상] */
// 책상 상판 두께 (mm)
desk_t = 25;
// 위 팔 길이 (mm)
top_arm = 45;
// 아래 팔 길이 (mm)
bottom_arm = 35;

/* [고리] */
drop = 40;
// 고리 안쪽 반지름 (헤드밴드 폭에 맞춤)
hook_r = 14;
// 폭 = 출력 높이 (mm)
width = 25;

/* [Hidden] */
$fn = 64;
t = 6;
fit = 0.2;

module profile() {
  translate([-t, desk_t + fit]) square([top_arm + t, t]);
  translate([-t, -t]) square([t, desk_t + fit + 2 * t]);
  translate([-t, -t]) square([bottom_arm + t, t]);
  polygon([[top_arm - 12, desk_t + fit], [top_arm - 2, desk_t + fit], [top_arm - 7, desk_t - 0.6]]);
  xc = -t / 2;
  translate([-t, -t - drop]) square([t, drop + 0.01]);
  translate([xc - hook_r - t / 2, -t - drop]) intersection() {
    difference() { circle(hook_r + t); circle(hook_r); }
    translate([-hook_r - t - 1, -hook_r - t - 1]) square([2 * hook_r + 2 * t + 2, hook_r + t + 1]);
  }
  translate([xc - 2 * hook_r - t - t / 2, -t - drop]) square([t, 14]);
  translate([xc - 2 * hook_r - t, -t - drop + 14]) circle(d = t);
}

linear_extrude(width) offset(r = 1.2) offset(delta = -1.2) offset(r = -3) offset(delta = 3) profile();
