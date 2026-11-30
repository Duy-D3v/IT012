# Ho ten: Dang Hoang Anh Duy - MSSV: 25520412 - Muc dich: Doc dien nang tieu thu va goi thu tuc tier de xac dinh bac gia dien (1..4)
# Ke hoach dung thanh ghi trong main:
# $a0: tham so truyen dien nang (kWh) vao tier, sau do dung cho syscall in
# $v0: nhan ket qua syscall doc so, nhan ket qua tra ve tu tier, ma syscall
# $t0: luu tam ket qua bac gia tu $v0 truoc khi goi syscall in chuoi

.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "

.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall

  li   $v0, 5             # doc kWh, ket qua o $v0
  syscall

  add  $a0, $v0, $zero    # dat tham so $a0 = dien nang (kWh)
  jal  tier               # goi thu tuc tier, ket qua tra ve trong $v0
  add  $t0, $v0, $zero    # luu tam bac gia vao $t0 de khong bi li $v0, 4 ghi de

  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero
  syscall

  li   $v0, 10
  syscall

# Thu tuc tier (thu tuc la):
# - Tham so: $a0 = dien nang tieu thu trong thang (kWh)
# - Gia tri tra ve: $v0 = bac gia dien (1..4) theo Bang 2
# - Thanh ghi su dung: $t0 (tam luu ket qua so sanh slti), $v0 (tra ve)
tier:
  slti $t0, $a0, 101      # $t0 = 1 neu $a0 <= 100
  bne  $t0, $zero, tier_1

  slti $t0, $a0, 151      # $t0 = 1 neu $a0 <= 150
  bne  $t0, $zero, tier_2

  slti $t0, $a0, 201      # $t0 = 1 neu $a0 <= 200
  bne  $t0, $zero, tier_3

  addi $v0, $zero, 4      # $a0 >= 201 -> Bac 4
  j    tier_done

tier_1:
  addi $v0, $zero, 1
  j    tier_done

tier_2:
  addi $v0, $zero, 2
  j    tier_done

tier_3:
  addi $v0, $zero, 3

tier_done:
  jr   $ra
