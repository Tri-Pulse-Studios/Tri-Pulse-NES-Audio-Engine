;============================================================
; Compressed Text Dictionary
;============================================================
    ; Defines reusable text sequences for compressed Song Names.
    ; Also Defines fixed UI Text.
    ;
    ; See the README for details and limitations

    ;Song Name compression UI_Words

        UI_Word _RACE, "Race"

        UI_Word _STAR, "Star"
            UI_Word_Alias _AR, "ar"

        UI_Word _BATTLE, "Battle"
            UI_Word_Alias _LE, "le"

        UI_Word _WIN, "Win"
            UI_Word_Alias _IN, "in"

        UI_Word _LOSE, "Lose"
            UI_Word_Alias _SE, "se"

        UI_Word _RESULTS, "Results"

        UI_Word _AWARD__, "Award "

        UI_Word _FINISH__, "Finish "

        UI_Word _MOO__, "Moo "
            UI_Word_Alias _O__, "o "

        UI_Word _OOPA__, "oopa "

        UI_Word _OAD, "oad"


        UI_Word _WAY, "way"

        UI_Word _BOW, "Bow"
            UI_Word_Alias _OW, "ow"

        UI_Word _apo_S__, "'s "

    ;

    Earliest_Valid_UI_Word_Index .set $00


    UI_Word _CURRENT_TRACK__, "CURRENT TRACK "
      UI_Word_Alias _TRACK__,         "TRACK "


        TRACK_OFFSET = 2
            ; Affects the horizontal centering of:
            ;   `TRACK <Index> - <Song_Name>`
                            
        CURRENT_PLAYING_OFFSET = TRACK_OFFSET+5 +1
            ; Affects the horizontal centering of:
            ;   `<Song_Name>` beneath `CURRENT TRACK`

            ; TRACK_OFFSET + 5 defaults to a similar centering of `TRACK <Index> - <Song_Name>`.

        

    UI_Word _SUBTITLE_HI, "Mario Kart 64 in 64 Kbit"
    UI_Word _SUBTITLE_LOW, "OST by: Kenta Nagata"

        SUBTITLE_HI_OFFSET = 4
        SUBTITLE_LOW_OFFSET = 6
        ; Affects the horizontal centering of:
        ;   `Tri-Pulse Studios`
        ;
        ;     `High Subtitle`
        ;       `Low Title`



    UI_Word __dash__, " - "

    UI_Word _Sq0, "Sq0"
    UI_Word _Sq1, "Sq1"
    UI_Word _Tri, "Tri"
    UI_Word _Noi, "Noise"
    UI_Word _DMC, "DMC"
    UI_Word _Hex, ": $"

    




;

;============================================================
; Song Registry
;============================================================
    ; Asigns Song Indexes, registers UI Data for Songs, and emits Song Data
    ;   Usage:   Song <Internal_Name>, <Tempo>, <"UI Text"> 
    

    ; Internal Name must match Channel definitions.
    ;   ie: Song Fanfare, ...
    ;
    ;       Channel Fanfare_Sq0
    ;           Header ...

    .define SONG_DATA_DIR "user/Song_Data/"
    ; Internal Name must also match the Song Data filename.
    ;   ie: Song Fanfare, ...
    ;
    ;   "SONG_DATA_DIR/Fanfare.s"
    
        ; Song Scale_Demo, 12, "Scale Demo"


        Song MK64_Title,      6, "Title";, _LE
        Song MK64_Menu,       6+7, "Menu"

            .include "user//Song_Data//SFX//Start_Fanfares.s"
        Song Race_Start,      15, _RACE, " ", _STAR, "t"

        Song Raceway,         6, _RACE, _WAY
        Song Yoshi_Valley,    6, "Yoshi Valley" ;_MOO__, _MOO__, "F", _AR, "M" ;Wants to be 7+6
        Song Koopa_Beach,     7+8, "K", _OOPA__, "Tr", _OOPA__, "Beach"
        Song Kalamari_Desert, 7+7, "Kalam", _AR, "i De", _SE, "rt"

        Song Toads_Turnpike,  6+7, "T", _OAD, _apo_S__, "Turnpike"
        Song Frappe_Snowland, 7, "Frappe Snowland"
        Song Choco_Mountain,  6, "Choc", _O__, "Mounta", _IN

        Song Bowsers_Castle,  7+8, _BOW, _SE, "r", _apo_S__, "Cast", _LE

        Song DKs_Jungle_Parkway, 7, "DK", _apo_S__, "Jung", _LE, " P", _AR, "k", _WAY
        Song Banshee_Boardwalk, 9, "Banshee Bo", _AR, "dwalk"
        Song Rainbow_Road, 6+7, "Ra", _IN, "b", _OW, " R", _OAD

            .include "user//Song_Data//SFX//Star_Power.s"
        Song Star_Power, 6, _STAR, " P", _OW, "er"

            .include "user//Song_Data//SFX//Finish_Fanfares.s"
        Song Finish_1st, 8, _FINISH__, _WIN
        Song Finish_2nd4th, 8, _FINISH__, "OK"
        Song Race_Results, 5+6, _RACE, " ", _RESULTS
        Song Award_Win, 12, _AWARD__, _WIN

            .include "user//Song_Data//SFX//Lose_Race.s"
        Song Lose_Race, 9+9, _FINISH__, _LOSE
        Song Award_Lose, 8, _AWARD__, _LOSE

        Song Battle_Start, 6, _BATTLE, " ", _STAR, "t"
        Song Battle, 7, _BATTLE
        Song Battle_Results, 8, _BATTLE, " ", _RESULTS

        Song Staff_Roll, 7+7, "Staff Roll"



    ; .undef SONG_DATA_DIR
    ; .define SONG_DATA_DIR "user/Song_Data/Subfolder"




;
 
