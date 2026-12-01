;============================================================
; SFX Data
;============================================================

    ; Noise Period / DMC Rate Aliases
        ; Do not alter these. The `SFX` macro validates Noise vs Pulse by them.
 
        R0  = $0
        R1  = $1
        R2  = $2
        R3  = $3
        R4  = $4
        R5  = $5
        R6  = $6
        R7  = $7
        R8  = $8
        R9  = $9
        R10 = $a
        R11 = $b
        R12 = $c
        R13 = $d
        R14 = $e
        R15 = $f


    ;Musical Noise SFX 
    @non_musical_Noise:
        SFX Hat_4_sfx, R4
        SFX Hat_2_sfx, R2, 1, Hat_env,\
            0,R2

        SFX Shaker_5_sfx, R5
        SFX Shaker_4_sfx, R4
        SFX Shaker_3_sfx, R3
        SFX Shaker_2_sfx, R2, 3, Shaker_env,\
            1,R1, 1,R2, 0,R3

        SFX Rasp_d_sfx, R13
        SFX Rasp_c_sfx, R12, 1, Shaker_env, \
            0,R12

        SFX Rasp_w_Shaker_3_sfx, R13
        SFX Rasp_w_Shaker_2_sfx, R12, 3, Shaker_env, \
            1,R12, 0,R2

    ;

    Musical_Noise_SFX_Index .set SFX_Data_Index
        ;Above SFX queued by Noise Channel play via in-game SFX slots.
        ;Below play via Music-Only slot. in-game is prioritized.

    @dmc:
        SFX A2_Tom_sfx, R5, 1, DMC_d25_V17, \
            0,R5

        SFX F4_Tom_sfx, R14
        SFX A3_Tom_sfx, R12      ;The three 3-semitone intervals
        SFX D3_Tom_sfx, R9, 2, DMC_d25_V18, \
            1,R9, 0,R8 

        SFX d25_Kick_lo_sfx, R6
        SFX d25_Kick_sfx, R9, 2, DMC_d25_V18, \
            1,R9, 0,R4; 1,R5, 0,R3 

        SFX d50_Kick_sfx, R9, 2, DMC_d50_V34, \     
            1,R9, 0,R4 

    ;

    @musical_noise:
        SFX Crash_3_sfx, R3
        SFX Crash_7_sfx, R7, -1, Crash_env, \
            1,R14, 2,R10, 3,R9, 5,R8, 0,R7


        SFX Snare_8_sfx, R8
        SFX Snare_6_sfx, R6, -1, Snare_env, \
            1,R10, 0,R6

        SFX Cymbal_4_sfx, R4, -1, Cymbal_env, \
            0,R4




;============================================================
; Noise Bank
;============================================================

    Menu_NB               .set NoiseFX_Index
    ;Most NB start here

        Raceway_NB            .set NoiseFX_Index ;R
        Yoshi_Valley_NB       .set NoiseFX_Index ;YV
        
        Frappe_Snowland_NB    .set NoiseFX_Index ;FS
        Choco_Mountain_NB     .set NoiseFX_Index ;CM
        Bowsers_Castle_NB     .set NoiseFX_Index ;BC

        Banshee_Boardwalk_NB  .set NoiseFX_Index ;BB
        
        Results_NB            .set NoiseFX_Index ;R
        Lose_Race_NB          .set NoiseFX_Index

        Battle_NB             .set NoiseFX_Index
    ;  

        NoiseFX Hat_D3,        Hat_2_sfx,       D3_Tom_sfx  ;YV
        NoiseFX Shaker_As3,    Shaker_2_sfx,    A3_Tom_sfx  ;YV

        NoiseFX Shaker_A2,     Shaker_2_sfx,    A2_Tom_sfx ;BC
        
    
    Title_NB          .set NoiseFX_Index

    Toads_Turnpike_NB .set NoiseFX_Index ;TT
    Rainbow_Road_NB   .set NoiseFX_Index ;RR

    Award_Win_NB      .set NoiseFX_Index

    ;Highly Common FX
        NoiseFX Solo_Kick,     $00,          "Kick"

        NoiseFX Snare_8,       Snare_8_sfx     
        NoiseFX Snare_8_Kick,  Snare_8_sfx,  "Kick"
                    
        NoiseFX Snare_6,       Snare_6_sfx   
        NoiseFX Snare_6_Kick,  Snare_6_sfx,  "Kick"

    Star_Power_NB .set NoiseFX_Index ;Needs Rasp_2_Kick. Otherwise fits perfect w/ Group 2

        NoiseFX Hat_2,         Hat_2_sfx  
        NoiseFX Hat_Kick,      Hat_2_sfx,    "Kick"    

        NoiseFX Crash_3,       Crash_3_sfx,  "Kick"
        NoiseFX Crash_7,       Crash_7_sfx,  "Kick" 
            
        NoiseFX Cymbal_4,  Cymbal_4_sfx  
        
    Kalamari_Desert_NB .set NoiseFX_Index ;KD
    Koopa_Beach_NB .set NoiseFX_Index ;KTB  
    DKs_NB .set NoiseFX_Index ;DK   

        NoiseFX Shaker_2,  Shaker_2_sfx
        NoiseFX Shaker_Kick,      Shaker_2_sfx,    "Kick"
        
         

    ;End Highly Common FX
    NB_Validate Raceway_NB ;And many more.


    ;KTB and Title
        NoiseFX Rasp_d,      Rasp_d_sfx ;AW 
        NoiseFX Rasp_c,      Rasp_c_sfx

        NoiseFX Rasp_2,      Rasp_w_Shaker_2_sfx
    NB_Validate Title_NB
        NoiseFX Rasp_2_Kick, Rasp_w_Shaker_2_sfx, "Kick"
    NB_Validate Star_Power_NB


    ;DK


        NoiseFX Shaker_4,      Shaker_4_sfx
        NoiseFX Shaker_4_Kick, Shaker_4_sfx, "Kick"

        NoiseFX Shaker_5_Kick, Shaker_5_sfx, "Kick"
        
    ;KD
        NoiseFX Shaker_3,      Shaker_3_sfx
        NoiseFX Shaker_3_Kick, Shaker_3_sfx, "Kick"

        NoiseFX Hat_4, Hat_4_sfx

        NoiseFX Train_Lo,  Rasp_w_Shaker_3_sfx, d25_Kick_lo_sfx
        Train_Hi .set Rasp_2_Kick ;NoiseFX Train_Hi,  Rasp_w_Shaker_2_sfx, d12_Tom_High
        
 
    ;KTB

        Rasp_c_Bb3 .set Rasp_2_Kick ;NoiseFX Rasp_c_Bb3, Rasp_w_Shaker_2_sfx, A3_Tom_sfx 
        Shaker_Bb3 .set Shaker_Kick ;NoiseFX Shaker_Bb3, Shaker_2_sfx,        A3_Tom_sfx 

        NoiseFX Rasp_F4,    Rasp_w_Shaker_2_sfx, F4_Tom_sfx
        NoiseFX Shaker_F4,  Shaker_2_sfx,        F4_Tom_sfx

    NB_Validate Koopa_Beach_NB
    NB_Validate Kalamari_Desert_NB
    NB_Validate DKs_NB

;============================================================
; Kick Types
;============================================================

    
    Kick_Type d50_Kick, d50_Kick_sfx
    Kick_Type d25_Kick, d25_Kick_sfx
    Kick_Type A3_Tom, A3_Tom_sfx
    ;Kick_Type Unused

;`
