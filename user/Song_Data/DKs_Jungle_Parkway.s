_8th .set 7
.align 256

;Only Percussion changes.
    ;I think its an improvement. It also saves 33 Bytes.

py_Segment DKs_Jungle_Parkway_Sq0, PageFit
    _8th .set 7

    Channel DKs_Jungle_Parkway_Sq0
        Header Cs3, Pad_d75_8_0

        _1:
        Duration _8x1, Ds4,rest,Fs3,Cs4,Ds3,rest,Ds3,Cs3
        Duration _8x1, Gs3,Cs4,rest,Ds3,Cs3,Ds4,rest,Fs3

        _2:
        Duration _8x1, As3,Gs3,rest,Fs3,Cs3,Ds4,rest,Cs4
            _2_5:
            Duration _8x1, Cs3,Gs3,Cs3,Ds3,rest,Cs4,Cs3,Fs3

        _3:
        Duration _8x1, rest,Ds4,Cs4,Cs3,rest,As3,Cs3,Fs3
            _3_5:
            Duration _8x1, rest,Cs4,Cs3,Fs3,rest,As3,Cs4,rest

        _4:
        Duration _8x1, Fs3,Cs3,Ds4,rest,Cs4,Cs3,Fs3,Gs3  ;Matches 6 Notes, offset, starting 2.3

            Riff _3_5, _4
            Duration "Cont", rest,Ds4,Cs3,Fs3

        _5:
        Duration _8x1, As3,rest,Fs3,As3,Gs3,Cs4,Ds3,Cs3
        Duration _8x1, As3,Cs4,rest,Gs3,Cs3,As3,rest,Cs4

        _6:
        Duration _8x1, As3,Gs3,rest,Cs4,Cs3,Ds4,rest,As3
        Riff _2_5, _3 +1


        _7:
        Duration "Cont",As3,Ds3,rest,As3,Gs3,As3,Cs3,Cs4
        Duration _8x1,  rest,Gs3,Cs3,Fs3,rest,Fs3,Ds3,rest

        _8:
        Duration _8x1, Fs3,Cs3,As3,Fs3,Ds4,Cs3,Cs4,Fs3
        Duration _8x1, rest,As3,Cs3,Fs3,Cs4,As3,Cs3,Fs3


        ;
    Loop DKs_Jungle_Parkway_Sq0

py_Segment_End DKs_Jungle_Parkway_Sq0



py_Segment DKs_Jungle_Parkway_Sq1, PageFit
    _8th .set 7

    Channel DKs_Jungle_Parkway_Sq1
        Header Ds2, Pad_d75_8_0
        End_Intro:

        _1:
            Notes 8th,rest, qtr,Ds2, qtr,Cs3, 5*_8th,As2, 
        ;

        _1_6:
        Notes hlf,Ds2,  dqt,As2, 
        

        _2:
            Notes 8th,Cs3, dqt,Ds2, 

            Shift_Pitch Ds2, As2
            Notes 8th,Gs3, 8th,As2, 5*_8th,Fs3, 

            Shift_Pitch As2, Ds2
            Notes hlf,Ds2
        ;

        _3:
        Notes hlf,As2, hlf,Ds2, 

        _3_5:
            Notes hlf,As2, dqt,Ds2

            Notes hlf,As2, 8th,Ds2 
        ;

        _4_3:
        Notes hlf,Ds3, hlf,As2, hlf,Ds2



        _5:
        Riff _1, _1_6 
        Notes 8th,Ds2, dqt,Ds3,  8th,As2, qtr,Fs2, 

        ;11.2
        Riff _2, _3


        ;13
        Notes qtr,Cs3, 8th,As2, 8th,Fs2, dqt,Ds2, 8th,Fs2

        ;14
        Riff _3_5, _4_3

        Notes dqt,As2, 8th,As2
        Notes hlf,As2, hlf,Ds2

    Loop DKs_Jungle_Parkway_Sq1

py_Segment_End DKs_Jungle_Parkway_Sq1



py_Segment DKs_Jungle_Parkway_Tri, PageFit
    _8th .set 7

    Channel DKs_Jungle_Parkway_Tri
        Header E3, T_0f__d25 

        .byte Init_Sweep, 127 ;E3 -> Gs1 
        Notes 8th,E3, 11*_8th,rest

        .byte Init_Sweep, 46 ;C4 -> C2
        Notes qtr,C4, qtr,rest

    Loop DKs_Jungle_Parkway_Tri

py_Segment_End DKs_Jungle_Parkway_Tri






py_Segment DKs_Jungle_Parkway_Noise, PageFit
    _8th .set 7


    Channel DKs_Jungle_Parkway_Noise
        Noise_Header DKs_NB, d25_Kick ;d25_Kick  

        __1  .set ::Shaker_2
        __1k .set ::Shaker_Kick
        __2  .set ::Shaker_4
        __2k .set ::Shaker_4_Kick
        __3k .set ::Shaker_5_Kick

        _1:
        Duration _8x1,   __3k, __2, __1k, __2, 
        Duration "Cont", __1k, __2, __1k, __2k

        _1_5:
            Duration _8x1,   __1k, __2k, __3k, __1, 
            Duration "Cont", __3k, __2,  __1k, __2k

        _2:
        Duration _8x1,   __3k, __1k, __2k, __1, 
        Duration "Cont", __3k, __1, __2k, __3k

        Riff _1_5, _2



    Loop DKs_Jungle_Parkway_Noise

    .ifdef MK64_Title_Sq0
        DKs_Jungle_Parkway_dmc = Title_Sq0::_Inf_Wait -2
    .else
        .warning "DKs dmc can't find free Inf Wait"

        Channel DKs_Jungle_Parkway_dmc
            Header A0

            Notes whl,rest

        Loop Song_Name_dmc
    .endif

py_Segment_End DKs_Jungle_Parkway_Noise
