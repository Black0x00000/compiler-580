
org 0xd730                     #explain: d730(dec) + 4784(hex) = e9e0(hex)
  setlr 
  setsfr 
  di,rt 
  buffer_clear 
cursor_noflash: #This helps prevent the cursor from flickering on the screen after the game ends.
  xr0 = hex 13 d1 01 00 
  [er0] = r2 
print_player:    #create character
  xr0 = hex 20 38 08 08 
  render_bitmap 
  er0 = adr_of player 
print_object: #create obstacles in the way
  xr0 = hex 50 38 08 08 
  render_bitmap 
  er0 = adr_of object 
print_text_score:  #print the text score
  xr0 = hex 0a 01, adr_of [+4784] text_score #The reason we need +4784 is because we set the starting address at d730.
  smallprint 
  render.ddd4 
setup_score: #This causes the score to run when the game starts.
  xr0 = adr_of address_score, 0xd32e
  call 17922
  xr0 = adr_of address_int, 0xd3a0
  call 17922
  xr0 = 0xd3a0, adr_of [+4790] text_score  #We need +4790 using the syntax.
  num_to_str
  er0 = 0x0000 
check_key:       #Start setup key.
  er0 = adr_of key
  getkey
  xr12 = adr_of [-10] table, adr_of [-10] table
  setlr
  call 17CA6
  pop er0
key:
	hex 00 00
	call 09c20
	call 1c64a
	sp = er6,pop er8
key_up_func:
  er2 = hex 00 ff 
  er8 = adr_of [+4788] print_player
  [er8]+=er2,pop xr8
  0x30303030
  buffer_clear
  goto cmp_1
cmp_1:
  ea = adr_of table_1 
  er2 = adr_of [+4788] print_player
  er0=[er2],r2 = 9,rt 
  call 09c20 
  call 1c64a 
  sp = er6,pop er8 
cmp_1_func:
  buffer_clear
  xr0 = adr_of [+4788] print_player, 0x3820
  [er0]=r2 
  xr0 = 0x210e, adr_of shift 
  smallprint
  xr0 = 0x310e, adr_of text_score
  smallprint
  render.ddd4
  waitshift
  goto loop 
loop:
  setlr
  di,rt
  er0 = adr_of length
  er2 = 0x0001
  [er0]=er2,rt 
  qr0 = pr_length,hex e0 e9,hex 30 d7,hex 2e d7 
  hex 32 89
length:
  adr_arith end - adr_arith length
	0x000000
	sp = er6,pop er8
table:
  hex 80 04 
  adr_of [-2] key_up_func
  hex 00 00 
  adr_of [-2] loop 
table_1:
  hex 20 01 
  adr_of [-2] cmp_1_func
  0x0000
  adr_of [-2] loop
player:   #Set the image for the bitmap
  hex ff ff ff ff ff ff ff ff 
object:   #Set the image for the bitmap
  hex ff ff ff ff ff ff ff ff 
address_score:
  adr_of score
address_int:
  adr_of int 
int:
  hex 83 42 d0 00
score:
  hex 42 a6 30 2e 32 35 00 00 
shift:
  str"Shift~to~restart"
  0x00
text_score:
  str"Score:"
  0x00

end:


  
