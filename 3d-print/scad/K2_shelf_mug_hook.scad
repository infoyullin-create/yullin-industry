// 율린 공간활용 3D 프린팅 · K2 선반 밑 컵·조리도구 걸이
// 상부장 선반 앞쪽에 밀어 끼우는 걸이. 나사 없음. 옆으로 눕혀 출력하므로 층이 고리 방향으로 쌓여 튼튼합니다.

/* [선반] */
// 선반 두께 (mm)
shelf_t = 18;
// 선반 위로 물리는 길이 (mm)
grip = 70;

/* [고리] */
// 고리 개수 (깊이 방향)
hooks = 1;
// 고리 간격 (mm, 2개 이상일 때)
hook_pitch = 90;
// 첫 고리 위치 (선반 앞에서, mm)
hook_x = 18;
// 고리 길이 (선반 아래로, mm)
drop = 55;
// 걸이 폭 = 출력 높이 (mm)
width = 20;
// 두께 (mm)
t = 5;

/* [Hidden] */
$fn = 48;
fit = 0.2;
Rc = 11;

module j_hook(x0) {
  xc = x0 + t / 2;
  translate([x0, -t - drop]) square([t, drop + 0.01]);
  translate([xc - Rc, -t - drop]) intersection() {
    difference() { circle(Rc + t / 2); circle(Rc - t / 2); }
    translate([-Rc - t, -Rc - t]) square([2 * Rc + 2 * t, Rc + t]);
  }
  translate([xc - 2 * Rc - t / 2, -t - drop]) square([t, 14]);
  translate([xc - 2 * Rc, -t - drop + 14]) circle(t / 2);
}

module profile() {
  translate([-t, shelf_t + fit]) square([grip + t, t]);
  translate([-t, -t]) square([t, shelf_t + fit + 2 * t]);
  translate([-t, -t]) square([grip + t, t]);
  polygon([[grip - 12, shelf_t + fit], [grip - 2, shelf_t + fit], [grip - 7, shelf_t - 0.5]]);
  for (i = [0 : hooks - 1]) j_hook(hook_x + i * hook_pitch);
}

linear_extrude(width) offset(r = 1) offset(delta = -1) offset(r = -2) offset(delta = 2) profile();
