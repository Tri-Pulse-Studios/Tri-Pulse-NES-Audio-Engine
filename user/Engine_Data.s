;============================================================
; Vibrato
;============================================================
 
    ; Up to 3 vibrato cycles can be defined. A fourth is hardcoded as No Vibrato
        ; If you want to define your own cycles, see the README for details 

    ;MOVE BELOW TO README

        ; Vibrato cycle values pitch deltas, and they are not cummulative.
        ; The engine can repeatedly halve the deltas, as defined in the Song's Data. (Vib_Deep Halves 0 times. Vib_Very_Shallow halves 3 times.
        ;
        ; This is to maintain a constant percieved vibrato depth across octaves.
        ;
        ; Halving rounds toward negative infinity:
        ;    3 /2  = 1
        ;            1 /2 = 0

        ;   -3 /2 = -2
        ;           -1 /2 = -1
        ;
        ; Negative values never reach 0 when halved. The minimum values
        ; are therefore 0 and -1.

    ;
    Vibrato_Cycle Vib_None ;And Vib_Hoot for a special case over-ride
    Vibrato_Cycle Vib_Fast,     4,6,4,      -4,-6,-4
    Vibrato_Cycle Vib_Med,    4,6,6,4,      -4,-6,-6,-4
    Vibrato_Cycle Vib_Slow, 2,4,6,6,4,2, -2,-4,-6,-6,-4,-2


    Vibrato_Delay 0, No_Delay
    Vibrato_Delay 8, Short_Delay
    Vibrato_Delay 15, Med_Delay
    Vibrato_Delay 28, Long_Delay


;


;============================================================
; Envelopes
;============================================================

    ; Defines the instrument Envelopes used by the music DSL.
    ; The Env name in the definition is used to reference it in Channels.
    ;
    ; Envelopes can be used by any channel, though not all channels support all features.
    ;       Tri / Tri-Pulse Envs alias Pulse Envs to better express how they function.
    ;
    ; Envelopes are organized into banks of 16.
    ;       Switching between Envs within a bank is simple.
    ;       Switching between banks mid-song is possible, but not recommended for beginners.
    ;
    ; Since the Envelope data format is fairly obtuse, a Starter set is provided.
    ;       Their names match the inlcuded FamiStudio file: user/Song_Data/Example_Instruments.fms
    ;
    ; See the README for the complete Envelope format.
    

    ;============================================================
    ; Envelope Optimization
    ;============================================================
        ; PLANNED FOR A FUTURE UPDATE.
        
        ; This attempts to omit unused envelope data.
        ;       WARNING: This should be a final step.
        ;       It easy to create bugs, hard to debug, and leaves the Env organization brittle.
        ;
        ; See the README for Envelope Optimization.

        Enable_Env_Optimization = 0
        Suppress_Env_Optimization_Warnings = 1


    ;============================================================
    ; Envelope Constants
    ;============================================================

        ;Leave these alone

        dmc_d25 = As1
        dmc_d12 = Cs3
            ;Lowest Pitch that plays as 25% Tri-Pulse
                ;A custom pitch, ie Fs2, can be used.
                

        _d12 = %00
        _d25 = %10
        _d50 = %01
        _d75 = %11
            ;Bits are stored backwards.

        _0f = 0
        _1f = 1
        _2f = 2
        _3f = 3
        _4f = 4
        _5f = 5
        _6f = 6
        _7f = 7
            ;Cutoff length
            ;0 Doesn't Release 


        atk_1  = 1
        atk_2  = 2
        atk_3  = 3
        atk_4  = 4
        atk_5  = 5
        atk_6  = 6
        atk_7  = 7
        atk_8  = 8
        atk_9  = 9
        atk_10 = 10
        atk_11 = 11
        atk_12 = 12
        atk_13 = 13
        atk_14 = 14
        atk_15 = 15
            ;Attack Length
            ;0 has no attack phase. 1 doesn't use Decay Rate, and discontinuous jumps to Decay Init on frame 2



        Vib_Deep         = 0
        Vib_Norm_Depth   = 1 ;An Undefined Vibrato Depth defaults to Normal.
        Vib_Shallow      = 2
        Vib_Very_Shallow = 3

 
    ;CHATGPTS INITIAL ATTEMPT.
        ;Lots of fixing to be done

        ;Also, the volumes no longer need to be stored as -1st frame vlaues.


    ; Have it rewreite the 3b and 4b envs, ditch the unused params.


    ;==============================
    ;Bank 0 
    ;==============================
    Env_Bank "Starting_Index", $0e ;3b Tri + Noise


        ; First_3b_Env_Index .set Env_Index



        Env "3b", SFX_Hoot_M8, \
            $80, -$10, $00, \
            _d12, _0f, _d12, \
            Vib_None, No_Delay ;Vib_None is over-ridden with Vib_Hoot for this env only.

        ;No_Vib is over-written for this Env ID. Hardcoded check.


        ; Env "3b", Hat_env, \
        ;     $40, -$40, $00, \
        ;     _d12, _0f, _d12, \
        ;     Vib_None, No_Delay

        Env "3b", Shaker_env, \
            $a0, -$30, $00, \
            _d12, _0f, _d12, \
            Vib_None, No_Delay

        ;

    ;==============================
    ;Bank 1 (Primary)
    ;==============================

    Env_Bank ;MK64 Primary
        ;YV Wistle, R Harmony

        Env "3b", Lead_25to12_v6, \
            $b0, -$30, $70, \
            _d25, _0f, _d12, \
            Vib_Fast, Short_Delay
        T_v6_0f .set Lead_25to12_v6


        Env "3b", Pad_sqr_4_0, \
            $40, -$08, $00, \
            _d50, _0f, _d50, \
            Vib_None, No_Delay

        T_M7_was_M6 .set Pad_sqr_4_0
        Hat_env     .set Pad_sqr_4_0 ;Inits $40, uses for one frame.


            ;First_DMC_Env_Index .set Env_Index

        Env "4b", Lead_25to12_s6_v8_2f, \
            $90, -$20, $60, \
            _d25, _2f, _d12, \
            Vib_Med, Long_Delay, \
            dmc_d12

        T_2f_8v__d12 .set Lead_25to12_s6_v8_2f


        Env "4b", Pad_sqr_s4, \
            $70, -$20, $40, \
            _d50, _0f, _d50, \
            Vib_Med, Long_Delay, \
            dmc_d25

        T_0f__d25 .set Pad_sqr_s4
        

        Env "4b", Lead_sqr_v12_1f, \
            $90, -$18, $50, \
            _d50, _1f, _d50, \
            Vib_Slow, Long_Delay, \
            dmc_d25

        T_1f_12v__d25 .set Lead_sqr_v12_1f


        Env "4b", Pad_d12_s3_v8, \
            $60, -$10, $30, \
            _d12, _0f, _d12, \
            Vib_Med, Med_Delay, \
            dmc_d12
        
        T_0f_v8__d12 .set Pad_d12_s3_v8



        Env "4b", Pad_d25_8_3_v12, \
            $80, -$10, $30, \
            _d25, _0f, _d25, \
            Vib_Slow, No_Delay, \
            dmc_d25
        ;T used by Countdown



        ;Common d12 Lead
        Env "4b", Lead_d12_s7_v8_1f, \
            $b0, -$10, $70, \
            _d12, _1f, _d12, \
            Vib_Med, Long_Delay, \
            dmc_d12

        T_1f_v8__d12 .set Lead_d12_s7_v8_1f


        ;/\ No Decay Init / AT_Rate  ;Lead_25to12_v6 is also 3b. Exceeding Max

        ;First_5b_Env_Index .set Env_Index
            ;with 81-6, max double saves by overlaoding is only 10


        ;

        ;KTB Lead
        Env "6b", Lead_sqr_13_0, \
            $d0, -$20, $78, -$0c, $00, \
            _d50, atk_3, _d50, _0f, _d50, \
            Vib_None, No_Delay, \
            dmc_d25

        T_M12__d25 .set Lead_sqr_13_0 



        ;Common D25 Lead
        Env "6b", Lead_12to25_s6_v12, \
            $a0, -$20, $7c, -$04, $60, \
            _d12, atk_2, _d25, _0f, _d25, \
            Vib_Slow, Short_Delay, \
            dmc_d25

        ;T used...?

        ;Kalamari D25 Lead
        Env "6b", Lead_12to25_s6_v12_6f, \
            $a0, -$20, $7c, -$04, $60, \
            _d12, atk_2, _d25, _6f, _d25, \
            Vib_Slow, Short_Delay, \
            dmc_d25

        T_6f_m5_v12__d25 .set Lead_12to25_s6_v12_6f
        ;KD / CM Uses _6f Release as a 16th rest.


        ; Last_DMC_Env_Index .set Env_Index 



        Env "5b", Pad_d75_8_0, \
            $a0, -$18, $60, -$08, $00, \
            _d75, atk_3, _d75, _0f, _d75, \
            Vib_None, No_Delay

        ;


        ;Banjo
        Env "5b", Pad_d12_6_0, \
            $80, -$18, $44, -$04, $00, \
            _d12, _3f, _d12, _1f, _d12, \
            Vib_None, No_Delay

        ;

        ;TT_Lead
        Env "5b", Lead_12to25_4_11_3_v12, \
            $50, +$1c, $bc, -$04, $30, \
            _d12, atk_4, _d25, _0f, _d25, \
            Vib_Slow, Short_Delay

        ;
        

        ;BC Lead
        Env "5b", Lead_d25_2_9_6_v12, \
            $30, +$08, $8c, -$04, $60, \
            _d25, atk_12, _d25, _0f, _d25, \
            Vib_Slow, Med_Delay

        ;

        ;Raceway Lead
        Env "5b", Lead_d12_12_0, \
            $c0, -$10, $40, -$08, $00, \
            _d12, atk_5, _d12, _0f, _d12, \
            Vib_None, No_Delay

        ;

    ;

    ;==============================
    ;Bank 2
    ;==============================

    Env_Bank ;5b SFX
        Env "5b", Crash_env, \
            $b0, -$20, $68, -$04, $00, \
            _d12, atk_3, _d12, _0f, _d12, \
            Vib_None, No_Delay

        ;

        Env "5b", Snare_env, \
            $a0, -$20, $50, -$10, $00, \
            _d12, atk_3, _d12, _0f, _d12, \
            Vib_None, No_Delay

        ;

        ; Last_Sustain_Index .set Env_Index
        ; Last_Decay_Rate_Index .set Env_Index


        Env "5b", Cymbal_env, \
            $20, $04, $00, -4, 0, \
            _d12, atk_12 , _d12, _0f, _d12, \
            Vib_None, No_Delay

 ;


;============================================================
; Duration Instruction Sets
;============================================================

    Enable_Custom_Duration_Sets = 1
    ;SIMPLER, HARDCODED SET PLANNED FOR A FUTURE RELEASE.
        ; ; 
        ; .if Enable_Custom_Duration_Sets
        ; ; WARNING. Custom Duration Sets are an advanced feature.
        ; ;   It also has a very large overhead. 
        ; ;       - It costs approx 60 Bytes of Code and Data. 
        ; ;       - It takes multiple songs making heavy use of custom sets to be worth the overhead.


        ; .else ;Hardcoded Set

        
        ; ;These are the aliases for the Simple, Hardcoded Duration Sets
            ; ;Rename if desired, but their function is hardcoded.


        ;     ;16th x2, x4, x6, x8
        ;     _00    = $5f
        ;     _0000  = $5e
        ;     _6x0   = $5d
        ;     _8x0   = $5c

        ;     ;8th x4, x6, x8
        ;     _1111  = $5b
        ;     _6x1   = $5a
        ;     _8x1   = $59

        ;     ;qtr x4, x6, x8
        ;     _2222  = $58
        ;     _6x2   = $57
        ;     _8x2   = $56

        ;     ;hlf x4, x6, x8
        ;     _4444  = $55
        ;     _6x4   = $54
        ;     _8x4   = $53

        ;     ;whl x4, x6, x8
        ;     _8888  = $52
        ;     _6x8   = $51
        ;     _8x8   = $50

        ;     ;Usage
        ;         ;Duration <Set_Alias>, <Pitch>,<Pitch>, <Pitch>,<Pitch>, ...
        ;         ;ie Duration _00, As3,B3
        ; ;

        ; .endif
    ;

    ;Sets are defined with the Opcodes: 16th, 8th, qtr, dqt, hlf, dhf, whl, or by the raw byte that instruction encodes.
        ;ie $e0 = Set_Env,  $b0 = Shift_Pitch
            ;See `Bad Ideas` in the README for the other instructions.

    ; See the README for details on defining custom duration sets.

    ;WARNING Validation on the Custom Sets is limited. See the example set for usage.

    ;Index $50:
    Duration_Set _00,   1
    Duration_Set _0000, 2
    Duration_Set _6x0,  3
    Duration_Set _8x0,  4, 16th,16th, 16th,16th, 16th,16th, 16th,16th

    ;Index $54:
    Duration_Set _1111, 2
    Duration_Set _6x1, 3
    Duration_Set _8x1, 4, 8th,8th, 8th,8th, 8th,8th ; 8th,8th

    Duration_Set _111_R, 2, 8th,8th, 8th,$90 ;$90 is Repeat "3b"

    Duration_Set _2222, 2
    Duration_Set _6x2, 3
    Duration_Set _8x2, 4, qtr,qtr,qtr,qtr,qtr,qtr,qtr,qtr

    Duration_Set _4444, 2, hlf,hlf, hlf,hlf

    Duration_Set _6x8, 3
    Duration_Set _8x8, 4, whl,whl, whl,whl, whl,whl, whl,whl

    Duration_Set _0_00_0_Es, 4, $e0,16th, ;$e0,16th, 16th,$e0, 16th,$e0
    Duration_Set _00_0_0_4_Es, 5, $e0,16th,16th, $e0,16th, $e0,$b0,16th, $e0,hlf

    ; Naming Convention:
    ;   _XXXX    Four repetitions of a note length.
    ;   _6xX     Six repetitions of a note length.
    ;   _8xX     Eight repetitions of a note length.
    ;
    ;   X = Length type:
    ;       0 = 16th note.
    ;       1,2,4,8 = X * 8th-note length.
    ;
    ;   _00 = Two 16th notes.
    ;


;



;============================================================
; Misc Effects
;============================================================

    ;WARNING. Adjusting these is NOT trivial.
        ; It requires changing the Engine's Code 
        ; See the README for details. 



            MiscFX_Index .set $f8 ;$f0 .. $f7 default to Volume.

        ;Reads (Note_Data,x)
        MiscFX Init_Sweep   
        MiscFX Set_Env_Bank_Byte

            ;Reads LUT,y 
            MiscFX Tie_Next_Note, $40
            MiscFX Clear_Special_Effects, 0

            MiscFX Plus_Octave, 12
            MiscFX Minus_Octave, <-12


            MiscFX Common_Fade_Out,    13 << 3 | Vol_12
        MiscFX Inc_Page_Byte ;manual lda (Note_Data,x)
        


      ;Format of Volume:
        ;%11110vvv, %DDDDDVVV  //  $fv,$DV

            ;v = Set Init Volume
            ;V = Target Volume.  0 = Full,  1 = -1/8th  4 = Half, 7 = Near Silenced
            ;D = Delay,  every 1..31 Frames,  inc/dec volume toward Target Volume
;               ;If D = 0, A third byte specifies 32..256 Frame Delay.


;
