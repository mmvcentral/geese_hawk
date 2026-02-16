;GEESE HOWARD's CMD

;-| Super Motions |--------------------------------------------------------

[Command]
name = "QCFQCFp"
command = ~D, F, D, F, x
time = 30

[Command]
name = "QCFQCFp"
command = ~D, F, D, F, y
time = 30

[Command]
name = "QCFQCFpp"
command = ~D, F, D, F, x+y
time = 30

[Command]
name = "QCFQCFk"
command = ~D, F, D, F, a
time = 30

[Command]
name = "QCFQCFk"
command = ~D, F, D, F, b
time = 30

[Command]
name = "QCFQCFkk"
command = ~D, F, D, F, a+b
time = 30

[Command]
name = "Rave"
command = ~F, D, B, F, a
time = 30

[Command]
name = "Rave"
command = ~F, D, B, F, b
time = 30

[Command]
name = "Rave2"
command = ~F, D, B, F, a+b
time = 30

;-| Special Motions |------------------------------------------------------
[Command]
name = "upper_x"
command = ~F, D, DF, x

[Command]
name = "upper_y"
command = ~F, D, DF, y

[Command]
name = "HCB_x"
command = ~F, D, B, x

[Command]
name = "HCB_y"
command = ~F, D, B, y

[Command]
name = "HCF_a"
command = ~B, D, F, a

[Command]
name = "HCF_b"
command = ~B, D, F, b

[Command]
name = "HCF_ab"
command = ~B, D, F, a+b

[Command]
name = "HCB_a"
command = ~F, D, B, a

[Command]
name = "HCB_b"
command = ~F, D, B, b

[Command]
name = "QCF_x"
command = ~D, DF, F, x

[Command]
name = "QCF_y"
command = ~D, DF, F, y

[Command]
name = "Shippu"
command = ~D, F, x

[Command]
name = "Shippu"
command = ~D, F, y

[Command]
name = "Shippu"
command = ~D, B, x

[Command]
name = "Shippu"
command = ~D, B, y 

[Command]
name = "QCB_a"
command = ~D, F, a

[Command]
name = "QCB_b"
command = ~D, F, b

[Command]
name = "charge_x"
command = ~30$B, F, x
time = 15

[Command]
name = "charge_y"
command = ~30$B, F, y
time = 15

[Command]
name = "FF_ab"
command = F, F, a+b

[Command]
name = "FF_a"
command = F, F, a

[Command]
name = "FF_b"
command = F, F, b

[Command]
name = "longjump"
command = ~D, $U
time = 5

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery";Required (do not remove)
command = x+y
time = 1

[Command]
name = "advance"
command = a+x+y
time = 1

[Command]
name = "advance"
command = z+c
time = 1

[Command]
name = "esc"
command = x+a
time = 1

[Command]
name = "esc"
command = z
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

;-| Single Button |---------------------------------------------------------
[Command]
name = "rapid_x"
command = x, x, x, x, x, x
time = 50

[Command]
name = "rapid_y"
command = y, y, y, y, y, y
time = 50

[Command]
name = "a"
command = a
time = 1

[Command]
name = "hold_a"
command = /$a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "hold_b"
command = /$b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "hold_x"
command = /$x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "hold_y"
command = /$y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "start"
command = s
time = 1

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

;---------------------------------------------------------------------------
; 2. State entry
; --------------
; This is where you define what commands bring you to what states.
;
; Each state entry block looks like:
;   [State -1, Label]           ;Change Label to any name you want to use to
;                               ;identify the state with.
;   type = ChangeState          ;Don't change this
;   value = new_state_number
;   trigger1 = command = command_name
;   . . .  (any additional triggers)
;
; - new_state_number is the number of the state to change to
; - command_name is the name of the command (from the section above)
; - Useful triggers to know:
;   - statetype
;       S, C or A : current state-type of player (stand, crouch, air)
;   - ctrl
;       0 or 1 : 1 if player has control. Unless "interrupting" another
;                move, you'll want ctrl = 1
;   - stateno
;       number of state player is in - useful for "move interrupts"
;   - movecontact
;       0 or 1 : 1 if player's last attack touched the opponent
;                useful for "move interrupts"
;
; Note: The order of state entry is important.
;   State entry with a certain command must come before another state
;   entry with a command that is the subset of the first.
;   For example, command "fwd_a" must be listed before "a", and
;   "fwd_ab" should come before both of the others.
;
; For reference on triggers, see CNS documentation.
;
; Just for your information (skip if you're not interested):
; This part is an extension of the CNS. "State -1" is a special state
; that is executed once every game-tick, regardless of what other state
; you are in.


; Don't remove the following line. It's required by the CMD standard.
[Statedef -1]
;===========================================================================
;---------------------------------------------------------------------------
;Deadly Rave SDM
[State -1, RSDM]
type = ChangeState
value = 865
triggerall = command = "Rave" && power >= 1000 && Var(15)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Deadly Rave DM
[State -1, DRDM]
type = ChangeState
value = 860
triggerall = command = "Rave" && power >= 1000 && !Var(15)
trigger1 = statetype != A && ctrl 
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Raging Storm SDM
[State -1, RSDM]
type = ChangeState
value = 855
triggerall = command = "QCFQCFp" && power >= 1000 && Var(15)
trigger1 = statetype != A && ctrl 
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Raging Storm DM
[State -1, RSDM]
type = ChangeState
value = 850
triggerall = command = "QCFQCFp" && power >= 1000 && !Var(15)
trigger1 = statetype != A && ctrl 
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Rashoumon SDM
[State -1, RDM]
type = ChangeState
value = 2100
triggerall = command = "QCFQCFk" && p2bodydist X < 5 && p2movetype != H && power >= 1000 && Var(15)
triggerall = (p2statetype = S) || (p2statetype = C)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Rashoumon DM
[State -1, RDM]
type = ChangeState
value = 2000
triggerall = command = "QCFQCFk" && p2bodydist X < 5 && p2movetype != H && power >= 1000 && !Var(15)
triggerall = (p2statetype = S) || (p2statetype = C)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Hishou Nichirin Zan (weak)
[State -1, HNZ]
type = ChangeState
value = 830
triggerall = command = "upper_x"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Hishou Nichirin Zan (strong)
[State -1, HNZ]
type = ChangeState
value = 835
triggerall = command = "upper_y"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Reppuken '96
[State -1, R96]
type = ChangeState
value = 800
triggerall = command = "QCF_x"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Double Reppuken '96
[State -1, DR96]
type = ChangeState
value = 805
triggerall = command = "QCF_y"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Shin Reppuken 
[State -1, SR]
type = ChangeState
value = 875
triggerall = command = "charge_x" && NumProjID(875) = 0
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Shin Double Reppuken
[State -1, SDR]
type = ChangeState
value = 876
triggerall = command = "charge_y" && NumProjID(875) = 0
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Weak Jaenken
[State -1, J]
type = ChangeState
value = 870
triggerall = command = "HCB_x"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Strong Jaenken
[State -1, J]
type = ChangeState
value = 815
triggerall = command = "HCB_y"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;High Reversal
[State -1, HR]
type = ChangeState
value = 820
triggerall = command = "HCF_ab"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Mid Reversal
[State -1, MR]
type = ChangeState
value = 821
triggerall = command = "HCF_b"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Low Reversal
[State -1, MR]
type = ChangeState
value = 824
triggerall = command = "HCF_a"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 ;Crouch D
;---------------------------------------------------------------------------
;Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Run Back
[State -1, Run Back]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Punch Throw
[State -1, PT]
type = ChangeState
value = 264
triggerall = command = "y" && statetype = S && ctrl && stateno != 100
trigger1 = command = "holdfwd" && p2bodydist X < 3 && p2movetype != H
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger2 = command = "holdback" && p2bodydist X < 5 && p2movetype != H
trigger2 = (p2statetype = S) || (p2statetype = C)
;---------------------------------------------------------------------------
;Kick Throw
[State -1, KT]
type = ChangeState
value = 274
triggerall = command = "b" && statetype = S && ctrl && stateno != 100
trigger1 = command = "holdfwd" && p2bodydist X < 3 && p2movetype != H
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger2 = command = "holdback" && p2bodydist X < 5 && p2movetype != H
trigger2 = (p2statetype = S) || (p2statetype = C)
;===========================================================================
;Advance Mode
[State -1, AM]
type = ChangeState
value = 1250
triggerall = power >= 1000 && !Var(15)
triggerall = command = "advance"
trigger1 = statetype = S && ctrl
;---------------------------------------------------------------------------
;Emergency Escape Backward
[State -1, EEB]
type = ChangeState
value = 790
triggerall = command = "esc" && command = "holdback"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 150 || stateno = 152) && power >= 500
;---------------------------------------------------------------------------
;Emergency Escape Forward
[State -1, EEF]
type = ChangeState
value = 780
triggerall = command = "esc" && command != "holdback"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 150 || stateno = 152) && power >= 500
;---------------------------------------------------------------------------
;Standing Knock Down
[State -1, SKD]
type = ChangeState
value = 250
triggerall = (command = "b" && command = "y") || command = "c"
trigger1 = (statetype = S || statetype = C) && ctrl
trigger2 = (stateno = 150 || stateno = 152) && power >= 500
;---------------------------------------------------------------------------
;Stand Strong Punch
[State -1, SSP]
type = ChangeState
value = 255
triggerall = command = "y" && command != "holddown" && p2dist x > 60
trigger1 = statetype = S && ctrl
;---------------------------------------------------------------------------
;Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = command = "x" && command != "holddown" && p2dist x > 45
trigger1 = statetype = S && ctrl
trigger2 = stateno = 200 && movecontact = 1 && time > 9
trigger3 = stateno = 400 && movecontact = 1 && time > 9
trigger4 = stateno = 201 && movecontact = 1 && time > 9
;---------------------------------------------------------------------------
;Close Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 201
triggerall = command = "x" && command != "holddown" && p2dist x <= 45
trigger1 = statetype = S && ctrl
trigger2 = stateno = 200 && movecontact = 1 && time > 9
trigger3 = stateno = 400 && movecontact = 1 && time > 9
trigger4 = stateno = 201 && movecontact = 1 && time > 9
;---------------------------------------------------------------------------
;Linkable Attack
[State -1, LA]
type = ChangeState
value = 210
triggerall = command = "a" && command != "holddown" && command = "holdfwd"
trigger1 = statetype = S && ctrl
trigger2 = stateno = 201 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 && MoveContact ;Close A
trigger3 = stateno = 225 && AnimElemTime(2) > 0 && AnimElemTime(3) < 0 && MoveContact ;Close B
trigger4 = stateno = 215 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 && MoveContact ;Close C
trigger5 = stateno = 235 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 && MoveContact ;Close D
trigger6 = stateno = 400 && AnimElemTime(3) > 0 && AnimElemTime(4) < 0 && MoveContact ;Crouch A
trigger7 = stateno = 410 && AnimElemTime(2) > 0 && AnimElemTime(4) < 0 && MoveContact ;Crouch C
trigger8 = stateno = 430 && AnimElemTime(4) > 0 && AnimElemTime(5) < 0 && MoveContact ;Crouch D
;---------------------------------------------------------------------------
;Close Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 215
triggerall = command = "y" && command != "holddown" && p2dist x <= 60
trigger1 = statetype = S && ctrl
;---------------------------------------------------------------------------
;Stand Light Kick
[State -1, Stand Light Kick]
type = ChangeState
value = 220
triggerall = command = "a" && command != "holddown" && p2dist x > 40
trigger1 = statetype = S && ctrl
;---------------------------------------------------------------------------
;Close Stand Light Kick
[State -1, Stand Light Kick]
type = ChangeState
value = 225
triggerall = command = "a" && command != "holddown" && p2dist x <= 40
trigger1 = statetype = S && ctrl
;---------------------------------------------------------------------------
;Standing Strong Kick
[State -1, Standing Strong Kick]
type = ChangeState
value = 230
triggerall = command = "b" && command != "holddown" && p2dist x > 50
trigger1 = statetype = S && ctrl
;---------------------------------------------------------------------------
;Close Standing Strong Kick
[State -1, Standing Strong Kick]
type = ChangeState
value = 235
triggerall = command = "b" && command != "holddown" && p2dist x <= 50
trigger1 = statetype = S && ctrl
;---------------------------------------------------------------------------
;Taunt
[State -1, Taunt]
type = ChangeState
value = 195
triggerall = command = "start"
trigger1 = statetype != A && ctrl
;---------------------------------------------------------------------------
;Stand Light Punch Linked From Crouching Weak Kick
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = command = "x" && command != "holddown"
trigger1 = stateno = 420 && movecontact
;---------------------------------------------------------------------------
;Crouching Light Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = command = "x" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 400 && movecontact && time > 9
trigger3 = stateno = 200 && movecontact && time > 9
trigger4 = stateno = 201 && movecontact && time > 9
;---------------------------------------------------------------------------
;Crouching Strong Punch
[State -1, Crouching Strong Punch]
type = ChangeState
value = 410
triggerall = command = "y" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact = 1 && time > 9
;---------------------------------------------------------------------------
;Crouching Light Kick
[State -1, Crouching Light Kick]
type = ChangeState
value = 420
triggerall = command = "a" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 201 && movecontact = 1 && time > 9
trigger3 = stateno = 200 && movecontact = 1 && time > 9
;---------------------------------------------------------------------------
;Crouching Strong Kick
[State -1, Crouching Strong Kick]
type = ChangeState
value = 430
triggerall = command = "b" && command = "holddown"
trigger1 = statetype = C &&  ctrl
;---------------------------------------------------------------------------
;Shippuken
[State -1, SPK]
type = ChangeState
value = 810
triggerall = command = "Shippu" && vel y < 5 && stateno != 950
trigger1 = statetype = A && ctrl
;---------------------------------------------------------------------------
;Jump Knock Down
[State -1, JKD]
type = ChangeState
value = 650
triggerall = (command = "b" && command = "y") || command = "c"
trigger1 = statetype = A && ctrl
;---------------------------------------------------------------------------
;Jump Light Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = command = "x"
trigger1 = statetype = A && ctrl && vel X = 0
;---------------------------------------------------------------------------
;Jump Light Punch Horizontal
[State -1, Jump Light Punch]
type = ChangeState
value = 601
triggerall = command = "x"
trigger1 = statetype = A && ctrl && vel X != 0
;---------------------------------------------------------------------------
;Vertical Jump Strong Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 605
triggerall = command = "y" && vel x = 0
trigger1 = statetype = A && ctrl
;---------------------------------------------------------------------------
;Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
value = 610
triggerall = command = "y" && vel x != 0
trigger1 = statetype = A && ctrl
;---------------------------------------------------------------------------
;Jump Light Kick
[State -1, Jump Light Kick]
type = ChangeState
value = 621
triggerall = command = "a"
trigger1 = statetype = A && ctrl && vel X = 0
;---------------------------------------------------------------------------
;Jump Light Kick Horizontal
[State -1, Jump Light Kick]
type = ChangeState
value = 620
triggerall = command = "a"
trigger1 = statetype = A && ctrl && vel X != 0
;---------------------------------------------------------------------------
;Jump Strong Kick
[State -1, Jump Strong Kick]
type = ChangeState
value = 630
triggerall = command = "b"
trigger1 = statetype = A && ctrl

