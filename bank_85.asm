 
                       ORG $858000
 
 
       CODE_FN_858000:
                       REP #$30                             ;858000|C230    |      ;
                       LDA.L $7E52CE                        ;858002|AFCE527E|7E52CE;
                       BEQ +                                ;858006|F008    |858010;
                       DEC A                                ;858008|3A      |      ;
                       STA.L $7E52CE                        ;858009|8FCE527E|7E52CE;
                       BEQ +                                ;85800D|F001    |858010;
                       RTS                                  ;85800F|60      |      ;
 
                     + LDA.W #$0008                         ;858010|A90800  |      ;
                       STA.L $7E52CE                        ;858013|8FCE527E|7E52CE;
                       LDA.L $7E52CC                        ;858017|AFCC527E|7E52CC;
                       ASL A                                ;85801B|0A      |      ;
                       TAX                                  ;85801C|AA      |      ;
                       JSR.W (PTR16_85802A,X)               ;85801D|FC2A80  |85802A;
                       LDA.L $7E52CC                        ;858020|AFCC527E|7E52CC;
                       INC A                                ;858024|1A      |      ;
                       STA.L $7E52CC                        ;858025|8FCC527E|7E52CC;
                       RTS                                  ;858029|60      |      ;
         PTR16_85802A:
                       dw CODE_85804A                       ;85802A|        |85804A;
                       dw CODE_858060                       ;85802C|        |858060;
                       dw CODE_858076                       ;85802E|        |858076;
                       dw CODE_85808C                       ;858030|        |85808C;
                       dw CODE_8580A2                       ;858032|        |8580A2;
                       dw CODE_8580B8                       ;858034|        |8580B8;
                       dw CODE_8580CE                       ;858036|        |8580CE;
                       dw CODE_8580E4                       ;858038|        |8580E4;
                       dw CODE_8580FA                       ;85803A|        |8580FA;
                       dw CODE_858110                       ;85803C|        |858110;
                       dw CODE_858126                       ;85803E|        |858126;
                       dw CODE_85813C                       ;858040|        |85813C;
                       dw CODE_858152                       ;858042|        |858152;
                       dw CODE_858168                       ;858044|        |858168;
                       dw CODE_85817E                       ;858046|        |85817E;
                       dw CODE_858194                       ;858048|        |858194;
 
          CODE_85804A:
                       PHB                                  ;85804A|8B      |      ;
                       PHK                                  ;85804B|4B      |      ;
                       PLB                                  ;85804C|AB      |      ;
                       LDY.W #$8057                         ;85804D|A05780  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858050|22CAA080|80A0CA;
                       PLB                                  ;858054|AB      |      ;
                       BRA +                                ;858055|8008    |85805F;
                       db $1C,$39,$7E,$40,$00,$80,$00,$3C   ;858057|        |      ;
 
                     + RTS                                  ;85805F|60      |      ;
 
          CODE_858060:
                       PHB                                  ;858060|8B      |      ;
                       PHK                                  ;858061|4B      |      ;
                       PLB                                  ;858062|AB      |      ;
                       LDY.W #$806D                         ;858063|A06D80  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858066|22CAA080|80A0CA;
                       PLB                                  ;85806A|AB      |      ;
                       BRA +                                ;85806B|8008    |858075;
                       db $5C,$39,$7E,$40,$00,$80,$00,$3C   ;85806D|        |      ;
 
                     + RTS                                  ;858075|60      |      ;
 
          CODE_858076:
                       PHB                                  ;858076|8B      |      ;
                       PHK                                  ;858077|4B      |      ;
                       PLB                                  ;858078|AB      |      ;
                       LDY.W #$8083                         ;858079|A08380  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85807C|22CAA080|80A0CA;
                       PLB                                  ;858080|AB      |      ;
                       BRA +                                ;858081|8008    |85808B;
                       db $9C,$39,$7E,$40,$00,$80,$00,$3C   ;858083|        |      ;
 
                     + RTS                                  ;85808B|60      |      ;
 
          CODE_85808C:
                       PHB                                  ;85808C|8B      |      ;
                       PHK                                  ;85808D|4B      |      ;
                       PLB                                  ;85808E|AB      |      ;
                       LDY.W #$8099                         ;85808F|A09980  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858092|22CAA080|80A0CA;
                       PLB                                  ;858096|AB      |      ;
                       BRA +                                ;858097|8008    |8580A1;
                       db $DC,$39,$7E,$40,$00,$80,$00,$3C   ;858099|        |      ;
 
                     + RTS                                  ;8580A1|60      |      ;
 
          CODE_8580A2:
                       PHB                                  ;8580A2|8B      |      ;
                       PHK                                  ;8580A3|4B      |      ;
                       PLB                                  ;8580A4|AB      |      ;
                       LDY.W #$80AF                         ;8580A5|A0AF80  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8580A8|22CAA080|80A0CA;
                       PLB                                  ;8580AC|AB      |      ;
                       BRA +                                ;8580AD|8008    |8580B7;
                       db $1C,$3A,$7E,$40,$00,$80,$00,$3C   ;8580AF|        |      ;
 
                     + RTS                                  ;8580B7|60      |      ;
 
          CODE_8580B8:
                       PHB                                  ;8580B8|8B      |      ;
                       PHK                                  ;8580B9|4B      |      ;
                       PLB                                  ;8580BA|AB      |      ;
                       LDY.W #$80C5                         ;8580BB|A0C580  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8580BE|22CAA080|80A0CA;
                       PLB                                  ;8580C2|AB      |      ;
                       BRA +                                ;8580C3|8008    |8580CD;
                       db $5C,$3A,$7E,$40,$00,$80,$00,$3C   ;8580C5|        |      ;
 
                     + RTS                                  ;8580CD|60      |      ;
 
          CODE_8580CE:
                       PHB                                  ;8580CE|8B      |      ;
                       PHK                                  ;8580CF|4B      |      ;
                       PLB                                  ;8580D0|AB      |      ;
                       LDY.W #$80DB                         ;8580D1|A0DB80  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8580D4|22CAA080|80A0CA;
                       PLB                                  ;8580D8|AB      |      ;
                       BRA +                                ;8580D9|8008    |8580E3;
                       db $9C,$3A,$7E,$40,$00,$80,$00,$3C   ;8580DB|        |      ;
 
                     + RTS                                  ;8580E3|60      |      ;
 
          CODE_8580E4:
                       PHB                                  ;8580E4|8B      |      ;
                       PHK                                  ;8580E5|4B      |      ;
                       PLB                                  ;8580E6|AB      |      ;
                       LDY.W #$80F1                         ;8580E7|A0F180  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8580EA|22CAA080|80A0CA;
                       PLB                                  ;8580EE|AB      |      ;
                       BRA +                                ;8580EF|8008    |8580F9;
                       db $DC,$3A,$7E,$40,$00,$80,$00,$3C   ;8580F1|        |      ;
 
                     + RTS                                  ;8580F9|60      |      ;
 
          CODE_8580FA:
                       PHB                                  ;8580FA|8B      |      ;
                       PHK                                  ;8580FB|4B      |      ;
                       PLB                                  ;8580FC|AB      |      ;
                       LDY.W #$8107                         ;8580FD|A00781  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858100|22CAA080|80A0CA;
                       PLB                                  ;858104|AB      |      ;
                       BRA +                                ;858105|8008    |85810F;
                       db $1C,$3B,$7E,$40,$00,$80,$00,$3C   ;858107|        |      ;
 
                     + RTS                                  ;85810F|60      |      ;
 
          CODE_858110:
                       PHB                                  ;858110|8B      |      ;
                       PHK                                  ;858111|4B      |      ;
                       PLB                                  ;858112|AB      |      ;
                       LDY.W #$811D                         ;858113|A01D81  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858116|22CAA080|80A0CA;
                       PLB                                  ;85811A|AB      |      ;
                       BRA +                                ;85811B|8008    |858125;
                       db $5C,$3B,$7E,$40,$00,$80,$00,$3C   ;85811D|        |      ;
 
                     + RTS                                  ;858125|60      |      ;
 
          CODE_858126:
                       PHB                                  ;858126|8B      |      ;
                       PHK                                  ;858127|4B      |      ;
                       PLB                                  ;858128|AB      |      ;
                       LDY.W #$8133                         ;858129|A03381  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85812C|22CAA080|80A0CA;
                       PLB                                  ;858130|AB      |      ;
                       BRA +                                ;858131|8008    |85813B;
                       db $9C,$3B,$7E,$40,$00,$80,$00,$3C   ;858133|        |      ;
 
                     + RTS                                  ;85813B|60      |      ;
 
          CODE_85813C:
                       PHB                                  ;85813C|8B      |      ;
                       PHK                                  ;85813D|4B      |      ;
                       PLB                                  ;85813E|AB      |      ;
                       LDY.W #$8149                         ;85813F|A04981  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858142|22CAA080|80A0CA;
                       PLB                                  ;858146|AB      |      ;
                       BRA +                                ;858147|8008    |858151;
                       db $DC,$3B,$7E,$40,$00,$80,$00,$3C   ;858149|        |      ;
 
                     + RTS                                  ;858151|60      |      ;
 
          CODE_858152:
                       PHB                                  ;858152|8B      |      ;
                       PHK                                  ;858153|4B      |      ;
                       PLB                                  ;858154|AB      |      ;
                       LDY.W #$815F                         ;858155|A05F81  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858158|22CAA080|80A0CA;
                       PLB                                  ;85815C|AB      |      ;
                       BRA +                                ;85815D|8008    |858167;
                       db $1C,$3C,$7E,$40,$00,$80,$00,$3C   ;85815F|        |      ;
 
                     + RTS                                  ;858167|60      |      ;
 
          CODE_858168:
                       PHB                                  ;858168|8B      |      ;
                       PHK                                  ;858169|4B      |      ;
                       PLB                                  ;85816A|AB      |      ;
                       LDY.W #$8175                         ;85816B|A07581  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85816E|22CAA080|80A0CA;
                       PLB                                  ;858172|AB      |      ;
                       BRA +                                ;858173|8008    |85817D;
                       db $5C,$3C,$7E,$40,$00,$80,$00,$3C   ;858175|        |      ;
 
                     + RTS                                  ;85817D|60      |      ;
 
          CODE_85817E:
                       PHB                                  ;85817E|8B      |      ;
                       PHK                                  ;85817F|4B      |      ;
                       PLB                                  ;858180|AB      |      ;
                       LDY.W #$818B                         ;858181|A08B81  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858184|22CAA080|80A0CA;
                       PLB                                  ;858188|AB      |      ;
                       BRA +                                ;858189|8008    |858193;
                       db $9C,$3C,$7E,$40,$00,$80,$00,$3C   ;85818B|        |      ;
 
                     + RTS                                  ;858193|60      |      ;
 
          CODE_858194:
                       PHB                                  ;858194|8B      |      ;
                       PHK                                  ;858195|4B      |      ;
                       PLB                                  ;858196|AB      |      ;
                       LDY.W #$81A1                         ;858197|A0A181  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85819A|22CAA080|80A0CA;
                       PLB                                  ;85819E|AB      |      ;
                       BRA +                                ;85819F|8008    |8581A9;
                       db $DC,$3C,$7E,$40,$00,$80,$00,$3C   ;8581A1|        |      ;
 
                     + LDA.W #$FFFF                         ;8581A9|A9FFFF  |      ;
                       STA.L $7E52CC                        ;8581AC|8FCC527E|7E52CC;
                       RTS                                  ;8581B0|60      |      ;
 
       CODE_FL_8581B1:
                       PHB                                  ;8581B1|8B      |      ;
                       PHK                                  ;8581B2|4B      |      ;
                       PLB                                  ;8581B3|AB      |      ;
                       JSR.W CODE_FN_858000                 ;8581B4|200080  |858000;
                       REP #$30                             ;8581B7|C230    |      ;
                       LDA.W $02BE                          ;8581B9|ADBE02  |8502BE;
                       ASL A                                ;8581BC|0A      |      ;
                       TAY                                  ;8581BD|A8      |      ;
                       LDA.W DATA8_858217,Y                 ;8581BE|B91782  |858217;
                       STA.B $24                            ;8581C1|8524    |000024;
                       LDA.L $7E52D2                        ;8581C3|AFD2527E|7E52D2;
                       BNE +                                ;8581C7|D043    |85820C;
                       LDA.L $7E52D0                        ;8581C9|AFD0527E|7E52D0;
                       INC A                                ;8581CD|1A      |      ;
                       INC A                                ;8581CE|1A      |      ;
                       STA.L $7E52D0                        ;8581CF|8FD0527E|7E52D0;
                       LDA.L $7E52D0                        ;8581D3|AFD0527E|7E52D0;
                       TAY                                  ;8581D7|A8      |      ;
                       LDA.B ($24),Y                        ;8581D8|B124    |000024;
                       AND.W #$00FF                         ;8581DA|29FF00  |      ;
                       CMP.W #$00FF                         ;8581DD|C9FF00  |      ;
                       BNE ++                               ;8581E0|D019    |8581FB;
                       TDC                                  ;8581E2|7B      |      ;
                       STA.L $7E52D2                        ;8581E3|8FD2527E|7E52D2;
                       LDA.W $02BE                          ;8581E7|ADBE02  |8502BE;
                       CMP.W #$0009                         ;8581EA|C90900  |      ;
                       BNE +++                              ;8581ED|D003    |8581F2;
                       TDC                                  ;8581EF|7B      |      ;
                       BRA ++++                             ;8581F0|8003    |8581F5;
 
                   +++ LDA.W #$FFFE                         ;8581F2|A9FEFF  |      ;
 
                  ++++ STA.L $7E52D0                        ;8581F5|8FD0527E|7E52D0;
                       PLB                                  ;8581F9|AB      |      ;
                       RTL                                  ;8581FA|6B      |      ;
 
                    ++ STA.L $7E52D2                        ;8581FB|8FD2527E|7E52D2;
                       INY                                  ;8581FF|C8      |      ;
                       LDA.B ($24),Y                        ;858200|B124    |000024;
                       AND.W #$00FF                         ;858202|29FF00  |      ;
                       SEP #$20                             ;858205|E220    |      ;
                       STA.W $01BD                          ;858207|8DBD01  |8501BD;
                       REP #$20                             ;85820A|C220    |      ;
 
                     + LDA.L $7E52D2                        ;85820C|AFD2527E|7E52D2;
                       DEC A                                ;858210|3A      |      ;
                       STA.L $7E52D2                        ;858211|8FD2527E|7E52D2;
                       PLB                                  ;858215|AB      |      ;
                       RTL                                  ;858216|6B      |      ;
 
         DATA8_858217:
                       db $31,$82,$36,$82,$3D,$82,$50,$82   ;858217|        |      ;
                       db $55,$82,$5C,$82,$63,$82,$6A,$82   ;85821F|        |      ;
                       db $71,$82,$71,$82,$71,$82,$74,$82   ;858227|        |      ;
                       db $81,$82,$20,$78,$20,$7C,$FF,$20   ;85822F|        |      ;
                       db $78,$20,$7C,$20,$68,$FF,$14,$78   ;858237|        |      ;
                       db $20,$7C,$1C,$78,$20,$68,$20,$7C   ;85823F|        |      ;
                       db $20,$78,$20,$68,$04,$78,$20,$68   ;858247|        |      ;
                       db $FF,$20,$78,$20,$7C,$FF,$20,$78   ;85824F|        |      ;
                       db $20,$7C,$20,$68,$FF,$08,$78,$08   ;858257|        |      ;
                       db $7C,$08,$68,$FF,$20,$78,$20,$7C   ;85825F|        |      ;
                       db $20,$68,$FF,$20,$78,$20,$7C,$20   ;858267|        |      ;
                       db $68,$FF,$01,$78,$FF,$40,$78,$20   ;85826F|        |      ;
                       db $7C,$20,$68,$80,$78,$20,$7C,$20   ;858277|        |      ;
                       db $68,$FF,$10,$78,$10,$7C,$10,$68   ;85827F|        |      ;
                       db $FF                               ;858287|        |      ;
 
       CODE_FL_858288:
                       PHB                                  ;858288|8B      |      ;
                       PHK                                  ;858289|4B      |      ;
                       PLB                                  ;85828A|AB      |      ;
                       REP #$30                             ;85828B|C230    |      ;
                       LDA.L $7E52D6                        ;85828D|AFD6527E|7E52D6;
                       BEQ +                                ;858291|F009    |85829C;
                       DEC A                                ;858293|3A      |      ;
                       STA.L $7E52D6                        ;858294|8FD6527E|7E52D6;
                       BEQ +                                ;858298|F002    |85829C;
                       PLB                                  ;85829A|AB      |      ;
                       RTL                                  ;85829B|6B      |      ;
 
                     + LDA.L $7E52D4                        ;85829C|AFD4527E|7E52D4;
                       ASL A                                ;8582A0|0A      |      ;
                       TAX                                  ;8582A1|AA      |      ;
                       JSR.W (PTR16_8582B0,X)               ;8582A2|FCB082  |8582B0;
                       LDA.L $7E52D4                        ;8582A5|AFD4527E|7E52D4;
                       INC A                                ;8582A9|1A      |      ;
                       STA.L $7E52D4                        ;8582AA|8FD4527E|7E52D4;
                       PLB                                  ;8582AE|AB      |      ;
                       RTL                                  ;8582AF|6B      |      ;
         PTR16_8582B0:
                       dw CODE_8582C0                       ;8582B0|        |8582C0;
                       dw CODE_8582DB                       ;8582B2|        |8582DB;
                       dw CODE_8582F6                       ;8582B4|        |8582F6;
                       dw CODE_858311                       ;8582B6|        |858311;
                       dw CODE_85832C                       ;8582B8|        |85832C;
                       dw CODE_858347                       ;8582BA|        |858347;
                       dw CODE_858362                       ;8582BC|        |858362;
                       dw CODE_85837D                       ;8582BE|        |85837D;
 
          CODE_8582C0:
                       PHB                                  ;8582C0|8B      |      ;
                       PHK                                  ;8582C1|4B      |      ;
                       PLB                                  ;8582C2|AB      |      ;
                       LDY.W #$82CD                         ;8582C3|A0CD82  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8582C6|22CAA080|80A0CA;
                       PLB                                  ;8582CA|AB      |      ;
                       BRA +                                ;8582CB|8008    |8582D5;
                       db $1C,$3D,$7E,$C0,$00,$80,$A0,$29   ;8582CD|        |      ;
 
                     + LDA.W #$0008                         ;8582D5|A90800  |      ;
                       JMP.W CODE_JP_85839C                 ;8582D8|4C9C83  |85839C;
 
          CODE_8582DB:
                       PHB                                  ;8582DB|8B      |      ;
                       PHK                                  ;8582DC|4B      |      ;
                       PLB                                  ;8582DD|AB      |      ;
                       LDY.W #$82E8                         ;8582DE|A0E882  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8582E1|22CAA080|80A0CA;
                       PLB                                  ;8582E5|AB      |      ;
                       BRA +                                ;8582E6|8008    |8582F0;
                       db $DC,$3D,$7E,$C0,$00,$80,$A0,$29   ;8582E8|        |      ;
 
                     + LDA.W #$0002                         ;8582F0|A90200  |      ;
                       JMP.W CODE_JP_85839C                 ;8582F3|4C9C83  |85839C;
 
          CODE_8582F6:
                       PHB                                  ;8582F6|8B      |      ;
                       PHK                                  ;8582F7|4B      |      ;
                       PLB                                  ;8582F8|AB      |      ;
                       LDY.W #$8303                         ;8582F9|A00383  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8582FC|22CAA080|80A0CA;
                       PLB                                  ;858300|AB      |      ;
                       BRA +                                ;858301|8008    |85830B;
                       db $9C,$3E,$7E,$C0,$00,$80,$A0,$29   ;858303|        |      ;
 
                     + LDA.W #$0002                         ;85830B|A90200  |      ;
                       JMP.W CODE_JP_85839C                 ;85830E|4C9C83  |85839C;
 
          CODE_858311:
                       PHB                                  ;858311|8B      |      ;
                       PHK                                  ;858312|4B      |      ;
                       PLB                                  ;858313|AB      |      ;
                       LDY.W #$831E                         ;858314|A01E83  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858317|22CAA080|80A0CA;
                       PLB                                  ;85831B|AB      |      ;
                       BRA +                                ;85831C|8008    |858326;
                       db $5C,$3F,$7E,$C0,$00,$80,$A0,$29   ;85831E|        |      ;
 
                     + LDA.W #$0002                         ;858326|A90200  |      ;
                       JMP.W CODE_JP_85839C                 ;858329|4C9C83  |85839C;
 
          CODE_85832C:
                       PHB                                  ;85832C|8B      |      ;
                       PHK                                  ;85832D|4B      |      ;
                       PLB                                  ;85832E|AB      |      ;
                       LDY.W #$8339                         ;85832F|A03983  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858332|22CAA080|80A0CA;
                       PLB                                  ;858336|AB      |      ;
                       BRA +                                ;858337|8008    |858341;
                       db $1C,$40,$7E,$C0,$00,$80,$A0,$29   ;858339|        |      ;
 
                     + LDA.W #$0008                         ;858341|A90800  |      ;
                       JMP.W CODE_JP_85839C                 ;858344|4C9C83  |85839C;
 
          CODE_858347:
                       PHB                                  ;858347|8B      |      ;
                       PHK                                  ;858348|4B      |      ;
                       PLB                                  ;858349|AB      |      ;
                       LDY.W #$8354                         ;85834A|A05483  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85834D|22CAA080|80A0CA;
                       PLB                                  ;858351|AB      |      ;
                       BRA +                                ;858352|8008    |85835C;
                       db $5C,$3F,$7E,$C0,$00,$80,$A0,$29   ;858354|        |      ;
 
                     + LDA.W #$0002                         ;85835C|A90200  |      ;
                       JMP.W CODE_JP_85839C                 ;85835F|4C9C83  |85839C;
 
          CODE_858362:
                       PHB                                  ;858362|8B      |      ;
                       PHK                                  ;858363|4B      |      ;
                       PLB                                  ;858364|AB      |      ;
                       LDY.W #$836F                         ;858365|A06F83  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858368|22CAA080|80A0CA;
                       PLB                                  ;85836C|AB      |      ;
                       BRA +                                ;85836D|8008    |858377;
                       db $9C,$3E,$7E,$C0,$00,$80,$A0,$29   ;85836F|        |      ;
 
                     + LDA.W #$0002                         ;858377|A90200  |      ;
                       JMP.W CODE_JP_85839C                 ;85837A|4C9C83  |85839C;
 
          CODE_85837D:
                       LDA.W #$FFFF                         ;85837D|A9FFFF  |      ;
                       STA.L $7E52D4                        ;858380|8FD4527E|7E52D4;
                       PHB                                  ;858384|8B      |      ;
                       PHK                                  ;858385|4B      |      ;
                       PLB                                  ;858386|AB      |      ;
                       LDY.W #$8391                         ;858387|A09183  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85838A|22CAA080|80A0CA;
                       PLB                                  ;85838E|AB      |      ;
                       BRA +                                ;85838F|8008    |858399;
                       db $DC,$3D,$7E,$C0,$00,$80,$A0,$29   ;858391|        |      ;
 
                     + LDA.W #$0002                         ;858399|A90200  |      ;
 
       CODE_JP_85839C:
                       STA.L $7E52D6                        ;85839C|8FD6527E|7E52D6;
                       RTS                                  ;8583A0|60      |      ;
 
       CODE_FL_8583A1:
                       PHB                                  ;8583A1|8B      |      ;
                       PHK                                  ;8583A2|4B      |      ;
                       PLB                                  ;8583A3|AB      |      ;
                       REP #$30                             ;8583A4|C230    |      ;
                       LDA.L $7E52E4                        ;8583A6|AFE4527E|7E52E4;
                       BEQ +                                ;8583AA|F009    |8583B5;
                       DEC A                                ;8583AC|3A      |      ;
                       STA.L $7E52E4                        ;8583AD|8FE4527E|7E52E4;
                       BEQ +                                ;8583B1|F002    |8583B5;
                       PLB                                  ;8583B3|AB      |      ;
                       RTL                                  ;8583B4|6B      |      ;
 
                     + LDA.W #$0006                         ;8583B5|A90600  |      ;
                       STA.L $7E52E4                        ;8583B8|8FE4527E|7E52E4;
                       LDA.L $7E52E2                        ;8583BC|AFE2527E|7E52E2;
                       ASL A                                ;8583C0|0A      |      ;
                       TAX                                  ;8583C1|AA      |      ;
                       JSR.W (PTR16_8583D0,X)               ;8583C2|FCD083  |8583D0;
                       LDA.L $7E52E2                        ;8583C5|AFE2527E|7E52E2;
                       INC A                                ;8583C9|1A      |      ;
                       STA.L $7E52E2                        ;8583CA|8FE2527E|7E52E2;
                       PLB                                  ;8583CE|AB      |      ;
                       RTL                                  ;8583CF|6B      |      ;
         PTR16_8583D0:
                       dw CODE_8583E0                       ;8583D0|        |8583E0;
                       dw CODE_8583F6                       ;8583D2|        |8583F6;
                       dw CODE_85840C                       ;8583D4|        |85840C;
                       dw CODE_858422                       ;8583D6|        |858422;
                       dw CODE_858438                       ;8583D8|        |858438;
                       dw CODE_85844E                       ;8583DA|        |85844E;
                       dw CODE_858464                       ;8583DC|        |858464;
                       dw CODE_85847A                       ;8583DE|        |85847A;
 
          CODE_8583E0:
                       PHB                                  ;8583E0|8B      |      ;
                       PHK                                  ;8583E1|4B      |      ;
                       PLB                                  ;8583E2|AB      |      ;
                       LDY.W #$83ED                         ;8583E3|A0ED83  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8583E6|22CAA080|80A0CA;
                       PLB                                  ;8583EA|AB      |      ;
                       BRA +                                ;8583EB|8008    |8583F5;
                       db $1C,$42,$7E,$40,$00,$80,$40,$58   ;8583ED|        |      ;
 
                     + RTS                                  ;8583F5|60      |      ;
 
          CODE_8583F6:
                       PHB                                  ;8583F6|8B      |      ;
                       PHK                                  ;8583F7|4B      |      ;
                       PLB                                  ;8583F8|AB      |      ;
                       LDY.W #$8403                         ;8583F9|A00384  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8583FC|22CAA080|80A0CA;
                       PLB                                  ;858400|AB      |      ;
                       BRA +                                ;858401|8008    |85840B;
                       db $5C,$42,$7E,$40,$00,$80,$40,$58   ;858403|        |      ;
 
                     + RTS                                  ;85840B|60      |      ;
 
          CODE_85840C:
                       PHB                                  ;85840C|8B      |      ;
                       PHK                                  ;85840D|4B      |      ;
                       PLB                                  ;85840E|AB      |      ;
                       LDY.W #$8419                         ;85840F|A01984  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858412|22CAA080|80A0CA;
                       PLB                                  ;858416|AB      |      ;
                       BRA +                                ;858417|8008    |858421;
                       db $9C,$42,$7E,$40,$00,$80,$40,$58   ;858419|        |      ;
 
                     + RTS                                  ;858421|60      |      ;
 
          CODE_858422:
                       PHB                                  ;858422|8B      |      ;
                       PHK                                  ;858423|4B      |      ;
                       PLB                                  ;858424|AB      |      ;
                       LDY.W #$842F                         ;858425|A02F84  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858428|22CAA080|80A0CA;
                       PLB                                  ;85842C|AB      |      ;
                       BRA +                                ;85842D|8008    |858437;
                       db $DC,$42,$7E,$40,$00,$80,$40,$58   ;85842F|        |      ;
 
                     + RTS                                  ;858437|60      |      ;
 
          CODE_858438:
                       PHB                                  ;858438|8B      |      ;
                       PHK                                  ;858439|4B      |      ;
                       PLB                                  ;85843A|AB      |      ;
                       LDY.W #$8445                         ;85843B|A04584  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85843E|22CAA080|80A0CA;
                       PLB                                  ;858442|AB      |      ;
                       BRA +                                ;858443|8008    |85844D;
                       db $1C,$43,$7E,$40,$00,$80,$40,$58   ;858445|        |      ;
 
                     + RTS                                  ;85844D|60      |      ;
 
          CODE_85844E:
                       PHB                                  ;85844E|8B      |      ;
                       PHK                                  ;85844F|4B      |      ;
                       PLB                                  ;858450|AB      |      ;
                       LDY.W #$845B                         ;858451|A05B84  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858454|22CAA080|80A0CA;
                       PLB                                  ;858458|AB      |      ;
                       BRA +                                ;858459|8008    |858463;
                       db $5C,$43,$7E,$40,$00,$80,$40,$58   ;85845B|        |      ;
 
                     + RTS                                  ;858463|60      |      ;
 
          CODE_858464:
                       PHB                                  ;858464|8B      |      ;
                       PHK                                  ;858465|4B      |      ;
                       PLB                                  ;858466|AB      |      ;
                       LDY.W #$8471                         ;858467|A07184  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85846A|22CAA080|80A0CA;
                       PLB                                  ;85846E|AB      |      ;
                       BRA +                                ;85846F|8008    |858479;
                       db $9C,$43,$7E,$40,$00,$80,$40,$58   ;858471|        |      ;
 
                     + RTS                                  ;858479|60      |      ;
 
          CODE_85847A:
                       PHB                                  ;85847A|8B      |      ;
                       PHK                                  ;85847B|4B      |      ;
                       PLB                                  ;85847C|AB      |      ;
                       LDY.W #$8487                         ;85847D|A08784  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;858480|22CAA080|80A0CA;
                       PLB                                  ;858484|AB      |      ;
                       BRA +                                ;858485|8008    |85848F;
                       db $DC,$43,$7E,$40,$00,$80,$40,$58   ;858487|        |      ;
 
                     + LDA.W #$FFFF                         ;85848F|A9FFFF  |      ;
                       STA.L $7E52E2                        ;858492|8FE2527E|7E52E2;
                       RTS                                  ;858496|60      |      ;
 
       CODE_FL_858497:
                       REP #$30                             ;858497|C230    |      ;
                       PHB                                  ;858499|8B      |      ;
                       PHK                                  ;85849A|4B      |      ;
                       PLB                                  ;85849B|AB      |      ;
                       LDA.L $7E5317                        ;85849C|AF17537E|7E5317;
                       BEQ +                                ;8584A0|F009    |8584AB;
                       DEC A                                ;8584A2|3A      |      ;
                       STA.L $7E5317                        ;8584A3|8F17537E|7E5317;
                       BEQ +                                ;8584A7|F002    |8584AB;
                       PLB                                  ;8584A9|AB      |      ;
                       RTL                                  ;8584AA|6B      |      ;
 
                     + LDA.W #$0002                         ;8584AB|A90200  |      ;
                       STA.L $7E5317                        ;8584AE|8F17537E|7E5317;
                       LDA.L $7E5315                        ;8584B2|AF15537E|7E5315;
                       ASL A                                ;8584B6|0A      |      ;
                       ASL A                                ;8584B7|0A      |      ;
                       ASL A                                ;8584B8|0A      |      ;
                       CLC                                  ;8584B9|18      |      ;
                       ADC.L $7E5315                        ;8584BA|6F15537E|7E5315;
                       CLC                                  ;8584BE|18      |      ;
                       ADC.L $7E5315                        ;8584BF|6F15537E|7E5315;
                       CLC                                  ;8584C3|18      |      ;
                       ADC.L $7E5315                        ;8584C4|6F15537E|7E5315;
                       CLC                                  ;8584C8|18      |      ;
                       ADC.L $7E5315                        ;8584C9|6F15537E|7E5315;
                       TAX                                  ;8584CD|AA      |      ;
                       LDA.W DATA8_858505,X                 ;8584CE|BD0585  |858505;
                       STA.L $7E8818                        ;8584D1|8F18887E|7E8818;
                       LDA.W DATA8_858507,X                 ;8584D5|BD0785  |858507;
                       STA.L $7E881A                        ;8584D8|8F1A887E|7E881A;
                       LDA.W DATA8_858509,X                 ;8584DC|BD0985  |858509;
                       STA.L $7E881C                        ;8584DF|8F1C887E|7E881C;
                       LDA.W DATA8_85850B,X                 ;8584E3|BD0B85  |85850B;
                       STA.L $7E881E                        ;8584E6|8F1E887E|7E881E;
                       LDA.W DATA8_85850D,X                 ;8584EA|BD0D85  |85850D;
                       STA.L $7E8820                        ;8584ED|8F20887E|7E8820;
                       LDA.W DATA8_85850F,X                 ;8584F1|BD0F85  |85850F;
                       STA.L $7E8822                        ;8584F4|8F22887E|7E8822;
                       LDA.L $7E5315                        ;8584F8|AF15537E|7E5315;
                       EOR.W #$0001                         ;8584FC|490100  |      ;
                       STA.L $7E5315                        ;8584FF|8F15537E|7E5315;
                       PLB                                  ;858503|AB      |      ;
                       RTL                                  ;858504|6B      |      ;
 
         DATA8_858505:
                       db $5A,$6B                           ;858505|        |      ;
 
         DATA8_858507:
                       db $0F,$63                           ;858507|        |      ;
 
         DATA8_858509:
                       db $2A,$03                           ;858509|        |      ;
 
         DATA8_85850B:
                       db $67,$02                           ;85850B|        |      ;
 
         DATA8_85850D:
                       db $65,$01                           ;85850D|        |      ;
 
         DATA8_85850F:
                       db $00,$00,$FF,$7F,$DE,$7B,$9C,$73   ;85850F|        |      ;
                       db $5A,$6B,$18,$63,$00,$00           ;858517|        |      ;
 
       CODE_FL_85851D:
                       PHX                                  ;85851D|DA      |      ;
                       PHY                                  ;85851E|5A      |      ;
                       REP #$30                             ;85851F|C230    |      ;
                       PHB                                  ;858521|8B      |      ;
                       PHK                                  ;858522|4B      |      ;
                       PLB                                  ;858523|AB      |      ;
                       LDX.W $03F2                          ;858524|AEF203  |8503F2;
                       STX.B $24                            ;858527|8624    |000024;
                       AND.W #$00FF                         ;858529|29FF00  |      ;
                       ASL A                                ;85852C|0A      |      ;
                       TAX                                  ;85852D|AA      |      ;
                       LDA.W Board,Y                        ;85852E|B97C0F  |850F7C;
                       BIT.W #$0800                         ;858531|890008  |      ;
                       BNE +                                ;858534|D05F    |858595;
                       BIT.W #$0400                         ;858536|890004  |      ;
                       BNE ++                               ;858539|D068    |8585A3;
                       BIT.W #$2000                         ;85853B|890020  |      ;
                       BNE +++                              ;85853E|D01D    |85855D;
                       BIT.W #$1000                         ;858540|890010  |      ;
                       BNE ++++                             ;858543|D026    |85856B;
                       BIT.W #$8000                         ;858545|890080  |      ;
                       BNE +++++                            ;858548|D03D    |858587;
                       BIT.W #$0200                         ;85854A|890002  |      ;
                       BNE +++++                            ;85854D|D038    |858587;
                       TYA                                  ;85854F|98      |      ;
                       AND.W #$FEFF                         ;858550|29FFFE  |      ;
                       TAY                                  ;858553|A8      |      ;
                       LDA.B ($24),Y                        ;858554|B124    |000024;
                       TAY                                  ;858556|A8      |      ;
                       JSR.W (PTR16_85871A,X)               ;858557|FC1A87  |85871A;
                       JMP.W CODE_JP_8585BC                 ;85855A|4CBC85  |8585BC;
 
                   +++ TYA                                  ;85855D|98      |      ;
                       AND.W #$FEFF                         ;85855E|29FFFE  |      ;
                       TAY                                  ;858561|A8      |      ;
                       LDA.B ($24),Y                        ;858562|B124    |000024;
                       TAY                                  ;858564|A8      |      ;
                       JSR.W (PTR16_85872A,X)               ;858565|FC2A87  |85872A;
                       JMP.W CODE_JP_8585BC                 ;858568|4CBC85  |8585BC;
 
                  ++++ TYA                                  ;85856B|98      |      ;
                       AND.W #$FEFF                         ;85856C|29FFFE  |      ;
                       TAY                                  ;85856F|A8      |      ;
                       LDA.B ($24),Y                        ;858570|B124    |000024;
                       TAY                                  ;858572|A8      |      ;
                       JSR.W (PTR16_85873A,X)               ;858573|FC3A87  |85873A;
                       JMP.W CODE_JP_8585BC                 ;858576|4CBC85  |8585BC;
                       TYA                                  ;858579|98      |      ;
                       AND.W #$FEFF                         ;85857A|29FFFE  |      ;
                       TAY                                  ;85857D|A8      |      ;
                       LDA.B ($24),Y                        ;85857E|B124    |000024;
                       TAY                                  ;858580|A8      |      ;
                       JSR.W (PTR16_85874A,X)               ;858581|FC4A87  |85874A;
                       JMP.W CODE_JP_8585BC                 ;858584|4CBC85  |8585BC;
 
 
                 +++++ TYA                                  ;858587|98      |      ;
                       AND.W #$FEFF                         ;858588|29FFFE  |      ;
                       TAY                                  ;85858B|A8      |      ;
                       LDA.B ($24),Y                        ;85858C|B124    |000024;
                       TAY                                  ;85858E|A8      |      ;
                       JSR.W (PTR16_85875A,X)               ;85858F|FC5A87  |85875A;
                       JMP.W CODE_JP_8585BC                 ;858592|4CBC85  |8585BC;
 
                     + TYA                                  ;858595|98      |      ;
                       AND.W #$FEFF                         ;858596|29FFFE  |      ;
                       TAY                                  ;858599|A8      |      ;
                       LDA.B ($24),Y                        ;85859A|B124    |000024;
                       TAY                                  ;85859C|A8      |      ;
                       JSR.W (PTR16_8587A2,X)               ;85859D|FCA287  |8587A2;
                       JMP.W CODE_JP_8585BC                 ;8585A0|4CBC85  |8585BC;
 
                    ++ TYA                                  ;8585A3|98      |      ;
                       AND.W #$FEFF                         ;8585A4|29FFFE  |      ;
                       TAY                                  ;8585A7|A8      |      ;
                       LDA.B ($24),Y                        ;8585A8|B124    |000024;
                       TAY                                  ;8585AA|A8      |      ;
                       LDA.W $0354                          ;8585AB|AD5403  |850354;
                       BNE +                                ;8585AE|D006    |8585B6;
                       JSR.W (PTR16_858EAB,X)               ;8585B0|FCAB8E  |858EAB;
                       JMP.W CODE_JP_8585BC                 ;8585B3|4CBC85  |8585BC;
 
                     + JSR.W (PTR16_858EF5,X)               ;8585B6|FCF58E  |858EF5;
                       JMP.W CODE_JP_8585BC                 ;8585B9|4CBC85  |8585BC;
 
       CODE_JP_8585BC:
                       PLB                                  ;8585BC|AB      |      ;
                       PLY                                  ;8585BD|7A      |      ;
                       PLX                                  ;8585BE|FA      |      ;
                       RTL                                  ;8585BF|6B      |      ;
 
       CODE_FL_8585C0:
                       PHX                                  ;8585C0|DA      |      ;
                       PHY                                  ;8585C1|5A      |      ;
                       REP #$30                             ;8585C2|C230    |      ;
                       PHB                                  ;8585C4|8B      |      ;
                       PHK                                  ;8585C5|4B      |      ;
                       PLB                                  ;8585C6|AB      |      ;
                       LDX.W $03F2                          ;8585C7|AEF203  |8503F2;
                       STX.B $24                            ;8585CA|8624    |000024;
                       AND.W #$00FF                         ;8585CC|29FF00  |      ;
                       ASL A                                ;8585CF|0A      |      ;
                       TAX                                  ;8585D0|AA      |      ;
                       BIT.W #$0800                         ;8585D1|890008  |      ;
                       BNE +                                ;8585D4|D05F    |858635;
                       BIT.W #$0400                         ;8585D6|890004  |      ;
                       BNE ++                               ;8585D9|D068    |858643;
                       BIT.W #$2000                         ;8585DB|890020  |      ;
                       BNE +++                              ;8585DE|D01D    |8585FD;
                       BIT.W #$1000                         ;8585E0|890010  |      ;
                       BNE ++++                             ;8585E3|D026    |85860B;
                       BIT.W #$8000                         ;8585E5|890080  |      ;
                       BNE +++++                            ;8585E8|D03D    |858627;
                       BIT.W #$0200                         ;8585EA|890002  |      ;
                       BNE +++++                            ;8585ED|D038    |858627;
                       TYA                                  ;8585EF|98      |      ;
                       AND.W #$FEFF                         ;8585F0|29FFFE  |      ;
                       TAY                                  ;8585F3|A8      |      ;
                       LDA.B ($24),Y                        ;8585F4|B124    |000024;
                       TAY                                  ;8585F6|A8      |      ;
                       JSR.W (PTR16_85871A,X)               ;8585F7|FC1A87  |85871A;
                       JMP.W CODE_JP_85865C                 ;8585FA|4C5C86  |85865C;
 
                   +++ TYA                                  ;8585FD|98      |      ;
                       AND.W #$FEFF                         ;8585FE|29FFFE  |      ;
                       TAY                                  ;858601|A8      |      ;
                       LDA.B ($24),Y                        ;858602|B124    |000024;
                       TAY                                  ;858604|A8      |      ;
                       JSR.W (PTR16_85872A,X)               ;858605|FC2A87  |85872A;
                       JMP.W CODE_JP_85865C                 ;858608|4C5C86  |85865C;
 
 
                  ++++ TYA                                  ;85860B|98      |      ;
                       AND.W #$FEFF                         ;85860C|29FFFE  |      ;
                       TAY                                  ;85860F|A8      |      ;
                       LDA.B ($24),Y                        ;858610|B124    |000024;
                       TAY                                  ;858612|A8      |      ;
                       JSR.W (PTR16_85873A,X)               ;858613|FC3A87  |85873A;
                       JMP.W CODE_JP_85865C                 ;858616|4C5C86  |85865C;
 
                       TYA                                  ;858619|98      |      ;
                       AND.W #$FEFF                         ;85861A|29FFFE  |      ;
                       TAY                                  ;85861D|A8      |      ;
                       LDA.B ($24),Y                        ;85861E|B124    |000024;
                       TAY                                  ;858620|A8      |      ;
                       JSR.W (PTR16_85874A,X)               ;858621|FC4A87  |85874A;
                       JMP.W CODE_JP_85865C                 ;858624|4C5C86  |85865C;
 
 
                 +++++ TYA                                  ;858627|98      |      ;
                       AND.W #$FEFF                         ;858628|29FFFE  |      ;
                       TAY                                  ;85862B|A8      |      ;
                       LDA.B ($24),Y                        ;85862C|B124    |000024;
                       TAY                                  ;85862E|A8      |      ;
                       JSR.W (PTR16_85875A,X)               ;85862F|FC5A87  |85875A;
                       JMP.W CODE_JP_85865C                 ;858632|4C5C86  |85865C;
 
 
                     + TYA                                  ;858635|98      |      ;
                       AND.W #$FEFF                         ;858636|29FFFE  |      ;
                       TAY                                  ;858639|A8      |      ;
                       LDA.B ($24),Y                        ;85863A|B124    |000024;
                       TAY                                  ;85863C|A8      |      ;
                       JSR.W (PTR16_8587A2,X)               ;85863D|FCA287  |8587A2;
                       JMP.W CODE_JP_85865C                 ;858640|4C5C86  |85865C;
 
 
                    ++ TYA                                  ;858643|98      |      ;
                       AND.W #$FEFF                         ;858644|29FFFE  |      ;
                       TAY                                  ;858647|A8      |      ;
                       LDA.B ($24),Y                        ;858648|B124    |000024;
                       TAY                                  ;85864A|A8      |      ;
                       LDA.W $0354                          ;85864B|AD5403  |850354;
                       BNE +                                ;85864E|D006    |858656;
                       JSR.W (PTR16_858EAB,X)               ;858650|FCAB8E  |858EAB;
                       JMP.W CODE_JP_85865C                 ;858653|4C5C86  |85865C;
 
 
                     + JSR.W (PTR16_858EF5,X)               ;858656|FCF58E  |858EF5;
                       JMP.W CODE_JP_85865C                 ;858659|4C5C86  |85865C;
 
 
       CODE_JP_85865C:
                       PLB                                  ;85865C|AB      |      ;
                       PLY                                  ;85865D|7A      |      ;
                       PLX                                  ;85865E|FA      |      ;
                       RTL                                  ;85865F|6B      |      ;
 
       CODE_FL_858660:
                       PHX                                  ;858660|DA      |      ;
                       PHY                                  ;858661|5A      |      ;
                       REP #$30                             ;858662|C230    |      ;
                       PHB                                  ;858664|8B      |      ;
                       PHK                                  ;858665|4B      |      ;
                       PLB                                  ;858666|AB      |      ;
                       BIT.W #$0800                         ;858667|890008  |      ;
                       BNE +                                ;85866A|D050    |8586BC;
                       BIT.W #$0400                         ;85866C|890004  |      ;
                       BNE ++                               ;85866F|D056    |8586C7;
                       BIT.W #$2000                         ;858671|890020  |      ;
                       BNE +++                              ;858674|D01A    |858690;
                       BIT.W #$1000                         ;858676|890010  |      ;
                       BNE ++++                             ;858679|D020    |85869B;
                       BIT.W #$8000                         ;85867B|890080  |      ;
                       BNE +++++                            ;85867E|D031    |8586B1;
                       BIT.W #$0200                         ;858680|890002  |      ;
                       BNE +++++                            ;858683|D02C    |8586B1;
                       AND.W #$00FF                         ;858685|29FF00  |      ;
                       ASL A                                ;858688|0A      |      ;
                       TAX                                  ;858689|AA      |      ;
                       JSR.W (PTR16_85871A,X)               ;85868A|FC1A87  |85871A;
                       JMP.W CODE_JP_8586DD                 ;85868D|4CDD86  |8586DD;
 
                   +++ AND.W #$00FF                         ;858690|29FF00  |      ;
                       ASL A                                ;858693|0A      |      ;
                       TAX                                  ;858694|AA      |      ;
                       JSR.W (PTR16_85872A,X)               ;858695|FC2A87  |85872A;
                       JMP.W CODE_JP_8586DD                 ;858698|4CDD86  |8586DD;
 
 
                  ++++ AND.W #$00FF                         ;85869B|29FF00  |      ;
                       ASL A                                ;85869E|0A      |      ;
                       TAX                                  ;85869F|AA      |      ;
                       JSR.W (PTR16_85873A,X)               ;8586A0|FC3A87  |85873A;
                       JMP.W CODE_JP_8586DD                 ;8586A3|4CDD86  |8586DD;
 
                       AND.W #$00FF                         ;8586A6|29FF00  |      ;
                       ASL A                                ;8586A9|0A      |      ;
                       TAX                                  ;8586AA|AA      |      ;
                       JSR.W (PTR16_85874A,X)               ;8586AB|FC4A87  |85874A;
                       JMP.W CODE_JP_8586DD                 ;8586AE|4CDD86  |8586DD;
 
 
                 +++++ AND.W #$00FF                         ;8586B1|29FF00  |      ;
                       ASL A                                ;8586B4|0A      |      ;
                       TAX                                  ;8586B5|AA      |      ;
                       JSR.W (PTR16_85875A,X)               ;8586B6|FC5A87  |85875A;
                       JMP.W CODE_JP_8586DD                 ;8586B9|4CDD86  |8586DD;
 
                     + AND.W #$00FF                         ;8586BC|29FF00  |      ;
                       ASL A                                ;8586BF|0A      |      ;
                       TAX                                  ;8586C0|AA      |      ;
                       JSR.W (PTR16_8587A2,X)               ;8586C1|FCA287  |8587A2;
                       JMP.W CODE_JP_8586DD                 ;8586C4|4CDD86  |8586DD;
 
                    ++ AND.W #$00FF                         ;8586C7|29FF00  |      ;
                       ASL A                                ;8586CA|0A      |      ;
                       TAX                                  ;8586CB|AA      |      ;
                       LDA.W $0354                          ;8586CC|AD5403  |850354;
                       BNE +                                ;8586CF|D006    |8586D7;
                       JSR.W (PTR16_858EAB,X)               ;8586D1|FCAB8E  |858EAB;
                       JMP.W CODE_JP_8586DD                 ;8586D4|4CDD86  |8586DD;
 
                     + JSR.W (PTR16_858EF5,X)               ;8586D7|FCF58E  |858EF5;
                       JMP.W CODE_JP_8586DD                 ;8586DA|4CDD86  |8586DD;
 
       CODE_JP_8586DD:
                       PLB                                  ;8586DD|AB      |      ;
                       PLY                                  ;8586DE|7A      |      ;
                       PLX                                  ;8586DF|FA      |      ;
                       RTL                                  ;8586E0|6B      |      ;
 
       CODE_FL_8586E1:
                       PHX                                  ;8586E1|DA      |      ;
                       PHY                                  ;8586E2|5A      |      ;
                       REP #$30                             ;8586E3|C230    |      ;
                       PHB                                  ;8586E5|8B      |      ;
                       PHK                                  ;8586E6|4B      |      ;
                       PLB                                  ;8586E7|AB      |      ;
                       LDX.W $03F2                          ;8586E8|AEF203  |8503F2;
                       STX.B $24                            ;8586EB|8624    |000024;
                       AND.W #$00FF                         ;8586ED|29FF00  |      ;
                       ASL A                                ;8586F0|0A      |      ;
                       TAX                                  ;8586F1|AA      |      ;
                       LDA.W Board,Y                        ;8586F2|B97C0F  |850F7C;
                       BIT.W #$0C00                         ;8586F5|89000C  |      ;
                       BNE +                                ;8586F8|D00E    |858708;
                       TYA                                  ;8586FA|98      |      ;
                       AND.W #$FEFF                         ;8586FB|29FFFE  |      ;
                       TAY                                  ;8586FE|A8      |      ;
                       LDA.B ($24),Y                        ;8586FF|B124    |000024;
                       TAY                                  ;858701|A8      |      ;
                       JSR.W (PTR16_85874A,X)               ;858702|FC4A87  |85874A;
                       JMP.W CODE_JP_858716                 ;858705|4C1687  |858716;
 
                     + TYA                                  ;858708|98      |      ;
                       AND.W #$FEFF                         ;858709|29FFFE  |      ;
                       TAY                                  ;85870C|A8      |      ;
                       LDA.B ($24),Y                        ;85870D|B124    |000024;
                       TAY                                  ;85870F|A8      |      ;
                       JSR.W (PTR16_8587AA,X)               ;858710|FCAA87  |8587AA;
                       JMP.W CODE_JP_858716                 ;858713|4C1687  |858716;
 
       CODE_JP_858716:
                       PLB                                  ;858716|AB      |      ;
                       PLY                                  ;858717|7A      |      ;
                       PLX                                  ;858718|FA      |      ;
                       RTL                                  ;858719|6B      |      ;
         PTR16_85871A:
                       dw CODE_8587AC                       ;85871A|        |8587AC;
                       dw CODE_8587C1                       ;85871C|        |8587C1;
                       dw CODE_8587DF                       ;85871E|        |8587DF;
                       dw CODE_8587FD                       ;858720|        |8587FD;
                       dw CODE_85881B                       ;858722|        |85881B;
                       dw CODE_858839                       ;858724|        |858839;
                       dw CODE_858857                       ;858726|        |858857;
                       dw CODE_858DD9                       ;858728|        |858DD9;
         PTR16_85872A:
                       dw CODE_8587AC                       ;85872A|        |8587AC;
                       dw CODE_858875                       ;85872C|        |858875;
                       dw CODE_858893                       ;85872E|        |858893;
                       dw CODE_8588B1                       ;858730|        |8588B1;
                       dw CODE_8588CF                       ;858732|        |8588CF;
                       dw CODE_8588ED                       ;858734|        |8588ED;
                       dw CODE_85890B                       ;858736|        |85890B;
                       dw CODE_858DF7                       ;858738|        |858DF7;
         PTR16_85873A:
                       dw CODE_8587AC                       ;85873A|        |8587AC;
                       dw CODE_858929                       ;85873C|        |858929;
                       dw CODE_858947                       ;85873E|        |858947;
                       dw CODE_858965                       ;858740|        |858965;
                       dw CODE_858983                       ;858742|        |858983;
                       dw CODE_8589A1                       ;858744|        |8589A1;
                       dw CODE_8589BF                       ;858746|        |8589BF;
                       dw CODE_858E15                       ;858748|        |858E15;
         PTR16_85874A:
                       dw CODE_8587AC                       ;85874A|        |8587AC;
                       dw CODE_8589DD                       ;85874C|        |8589DD;
                       dw CODE_8589FB                       ;85874E|        |8589FB;
                       dw CODE_858A19                       ;858750|        |858A19;
                       dw CODE_858A37                       ;858752|        |858A37;
                       dw CODE_858A55                       ;858754|        |858A55;
                       dw CODE_858A73                       ;858756|        |858A73;
                       dw CODE_8597EB                       ;858758|        |8597EB;
         PTR16_85875A:
                       dw CODE_8587AC                       ;85875A|        |8587AC;
                       dw CODE_858A91                       ;85875C|        |858A91;
                       dw CODE_858AAF                       ;85875E|        |858AAF;
                       dw CODE_858ACD                       ;858760|        |858ACD;
                       dw CODE_858AEB                       ;858762|        |858AEB;
                       dw CODE_858B09                       ;858764|        |858B09;
                       dw CODE_858B27                       ;858766|        |858B27;
                       dw CODE_858E33                       ;858768|        |858E33;
                       dw CODE_858B45                       ;85876A|        |858B45;
                       dw CODE_858B63                       ;85876C|        |858B63;
                       dw CODE_858B81                       ;85876E|        |858B81;
                       dw CODE_858B9F                       ;858770|        |858B9F;
                       dw CODE_858BBD                       ;858772|        |858BBD;
                       dw CODE_858BDB                       ;858774|        |858BDB;
                       dw CODE_858E51                       ;858776|        |858E51;
                       dw CODE_858BF9                       ;858778|        |858BF9;
                       dw CODE_858C17                       ;85877A|        |858C17;
                       dw CODE_858C35                       ;85877C|        |858C35;
                       dw CODE_858C53                       ;85877E|        |858C53;
                       dw CODE_858C71                       ;858780|        |858C71;
                       dw CODE_858C8F                       ;858782|        |858C8F;
                       dw CODE_858E6F                       ;858784|        |858E6F;
                       dw CODE_858CAD                       ;858786|        |858CAD;
                       dw CODE_858CCB                       ;858788|        |858CCB;
                       dw CODE_858CE9                       ;85878A|        |858CE9;
                       dw CODE_858D07                       ;85878C|        |858D07;
                       dw CODE_858D25                       ;85878E|        |858D25;
                       dw CODE_858D43                       ;858790|        |858D43;
                       dw CODE_858E8D                       ;858792|        |858E8D;
                       dw CODE_8587C1                       ;858794|        |8587C1;
                       dw CODE_8587DF                       ;858796|        |8587DF;
                       dw CODE_8587FD                       ;858798|        |8587FD;
                       dw CODE_85881B                       ;85879A|        |85881B;
                       dw CODE_858839                       ;85879C|        |858839;
                       dw CODE_858857                       ;85879E|        |858857;
                       dw CODE_858DD9                       ;8587A0|        |858DD9;
         PTR16_8587A2:
                       dw CODE_858D61                       ;8587A2|        |858D61;
                       dw CODE_858D7F                       ;8587A4|        |858D7F;
                       dw CODE_858D9D                       ;8587A6|        |858D9D;
                       dw CODE_858DBB                       ;8587A8|        |858DBB;
         PTR16_8587AA:
                       dw CODE_8597EB                       ;8587AA|        |8597EB;
 
          CODE_8587AC:
                       TYX                                  ;8587AC|BB      |      ;
                       LDA.W #$0000                         ;8587AD|A90000  |      ;
                       STA.L $7E2000,X                      ;8587B0|9F00207E|7E2000;
                       STA.L $7E2002,X                      ;8587B4|9F02207E|7E2002;
                       STA.L $7E2040,X                      ;8587B8|9F40207E|7E2040;
                       STA.L $7E2042,X                      ;8587BC|9F42207E|7E2042;
                       RTS                                  ;8587C0|60      |      ;
 
          CODE_8587C1:
                       TYX                                  ;8587C1|BB      |      ;
                       LDA.W #$04A0                         ;8587C2|A9A004  |      ;
                       STA.L $7E2000,X                      ;8587C5|9F00207E|7E2000;
                       LDA.W #$04A1                         ;8587C9|A9A104  |      ;
                       STA.L $7E2002,X                      ;8587CC|9F02207E|7E2002;
                       LDA.W #$04A2                         ;8587D0|A9A204  |      ;
                       STA.L $7E2040,X                      ;8587D3|9F40207E|7E2040;
                       LDA.W #$04A3                         ;8587D7|A9A304  |      ;
                       STA.L $7E2042,X                      ;8587DA|9F42207E|7E2042;
                       RTS                                  ;8587DE|60      |      ;
 
          CODE_8587DF:
                       TYX                                  ;8587DF|BB      |      ;
                       LDA.W #$04A4                         ;8587E0|A9A404  |      ;
                       STA.L $7E2000,X                      ;8587E3|9F00207E|7E2000;
                       LDA.W #$04A5                         ;8587E7|A9A504  |      ;
                       STA.L $7E2002,X                      ;8587EA|9F02207E|7E2002;
                       LDA.W #$04A6                         ;8587EE|A9A604  |      ;
                       STA.L $7E2040,X                      ;8587F1|9F40207E|7E2040;
                       LDA.W #$04A7                         ;8587F5|A9A704  |      ;
                       STA.L $7E2042,X                      ;8587F8|9F42207E|7E2042;
                       RTS                                  ;8587FC|60      |      ;
 
          CODE_8587FD:
                       TYX                                  ;8587FD|BB      |      ;
                       LDA.W #$04A8                         ;8587FE|A9A804  |      ;
                       STA.L $7E2000,X                      ;858801|9F00207E|7E2000;
                       LDA.W #$04A9                         ;858805|A9A904  |      ;
                       STA.L $7E2002,X                      ;858808|9F02207E|7E2002;
                       LDA.W #$04AA                         ;85880C|A9AA04  |      ;
                       STA.L $7E2040,X                      ;85880F|9F40207E|7E2040;
                       LDA.W #$04AB                         ;858813|A9AB04  |      ;
                       STA.L $7E2042,X                      ;858816|9F42207E|7E2042;
                       RTS                                  ;85881A|60      |      ;
 
          CODE_85881B:
                       TYX                                  ;85881B|BB      |      ;
                       LDA.W #$04AC                         ;85881C|A9AC04  |      ;
                       STA.L $7E2000,X                      ;85881F|9F00207E|7E2000;
                       LDA.W #$04AD                         ;858823|A9AD04  |      ;
                       STA.L $7E2002,X                      ;858826|9F02207E|7E2002;
                       LDA.W #$04AE                         ;85882A|A9AE04  |      ;
                       STA.L $7E2040,X                      ;85882D|9F40207E|7E2040;
                       LDA.W #$04AF                         ;858831|A9AF04  |      ;
                       STA.L $7E2042,X                      ;858834|9F42207E|7E2042;
                       RTS                                  ;858838|60      |      ;
 
          CODE_858839:
                       TYX                                  ;858839|BB      |      ;
                       LDA.W #$08B0                         ;85883A|A9B008  |      ;
                       STA.L $7E2000,X                      ;85883D|9F00207E|7E2000;
                       LDA.W #$08B1                         ;858841|A9B108  |      ;
                       STA.L $7E2002,X                      ;858844|9F02207E|7E2002;
                       LDA.W #$08B2                         ;858848|A9B208  |      ;
                       STA.L $7E2040,X                      ;85884B|9F40207E|7E2040;
                       LDA.W #$08B3                         ;85884F|A9B308  |      ;
                       STA.L $7E2042,X                      ;858852|9F42207E|7E2042;
                       RTS                                  ;858856|60      |      ;
 
          CODE_858857:
                       TYX                                  ;858857|BB      |      ;
                       LDA.W #$08B4                         ;858858|A9B408  |      ;
                       STA.L $7E2000,X                      ;85885B|9F00207E|7E2000;
                       LDA.W #$08B5                         ;85885F|A9B508  |      ;
                       STA.L $7E2002,X                      ;858862|9F02207E|7E2002;
                       LDA.W #$08B6                         ;858866|A9B608  |      ;
                       STA.L $7E2040,X                      ;858869|9F40207E|7E2040;
                       LDA.W #$08B7                         ;85886D|A9B708  |      ;
                       STA.L $7E2042,X                      ;858870|9F42207E|7E2042;
                       RTS                                  ;858874|60      |      ;
 
          CODE_858875:
                       TYX                                  ;858875|BB      |      ;
                       LDA.W #$0548                         ;858876|A94805  |      ;
                       STA.L $7E2000,X                      ;858879|9F00207E|7E2000;
                       LDA.W #$0549                         ;85887D|A94905  |      ;
                       STA.L $7E2002,X                      ;858880|9F02207E|7E2002;
                       LDA.W #$0558                         ;858884|A95805  |      ;
                       STA.L $7E2040,X                      ;858887|9F40207E|7E2040;
                       LDA.W #$0559                         ;85888B|A95905  |      ;
                       STA.L $7E2042,X                      ;85888E|9F42207E|7E2042;
                       RTS                                  ;858892|60      |      ;
 
          CODE_858893:
                       TYX                                  ;858893|BB      |      ;
                       LDA.W #$054A                         ;858894|A94A05  |      ;
                       STA.L $7E2000,X                      ;858897|9F00207E|7E2000;
                       LDA.W #$054B                         ;85889B|A94B05  |      ;
                       STA.L $7E2002,X                      ;85889E|9F02207E|7E2002;
                       LDA.W #$055A                         ;8588A2|A95A05  |      ;
                       STA.L $7E2040,X                      ;8588A5|9F40207E|7E2040;
                       LDA.W #$055B                         ;8588A9|A95B05  |      ;
                       STA.L $7E2042,X                      ;8588AC|9F42207E|7E2042;
                       RTS                                  ;8588B0|60      |      ;
 
          CODE_8588B1:
                       TYX                                  ;8588B1|BB      |      ;
                       LDA.W #$054C                         ;8588B2|A94C05  |      ;
                       STA.L $7E2000,X                      ;8588B5|9F00207E|7E2000;
                       LDA.W #$054D                         ;8588B9|A94D05  |      ;
                       STA.L $7E2002,X                      ;8588BC|9F02207E|7E2002;
                       LDA.W #$055C                         ;8588C0|A95C05  |      ;
                       STA.L $7E2040,X                      ;8588C3|9F40207E|7E2040;
                       LDA.W #$055D                         ;8588C7|A95D05  |      ;
                       STA.L $7E2042,X                      ;8588CA|9F42207E|7E2042;
                       RTS                                  ;8588CE|60      |      ;
 
          CODE_8588CF:
                       TYX                                  ;8588CF|BB      |      ;
                       LDA.W #$054E                         ;8588D0|A94E05  |      ;
                       STA.L $7E2000,X                      ;8588D3|9F00207E|7E2000;
                       LDA.W #$054F                         ;8588D7|A94F05  |      ;
                       STA.L $7E2002,X                      ;8588DA|9F02207E|7E2002;
                       LDA.W #$055E                         ;8588DE|A95E05  |      ;
                       STA.L $7E2040,X                      ;8588E1|9F40207E|7E2040;
                       LDA.W #$055F                         ;8588E5|A95F05  |      ;
                       STA.L $7E2042,X                      ;8588E8|9F42207E|7E2042;
                       RTS                                  ;8588EC|60      |      ;
 
          CODE_8588ED:
                       TYX                                  ;8588ED|BB      |      ;
                       LDA.W #$0960                         ;8588EE|A96009  |      ;
                       STA.L $7E2000,X                      ;8588F1|9F00207E|7E2000;
                       LDA.W #$0961                         ;8588F5|A96109  |      ;
                       STA.L $7E2002,X                      ;8588F8|9F02207E|7E2002;
                       LDA.W #$0970                         ;8588FC|A97009  |      ;
                       STA.L $7E2040,X                      ;8588FF|9F40207E|7E2040;
                       LDA.W #$0971                         ;858903|A97109  |      ;
                       STA.L $7E2042,X                      ;858906|9F42207E|7E2042;
                       RTS                                  ;85890A|60      |      ;
 
          CODE_85890B:
                       TYX                                  ;85890B|BB      |      ;
                       LDA.W #$0962                         ;85890C|A96209  |      ;
                       STA.L $7E2000,X                      ;85890F|9F00207E|7E2000;
                       LDA.W #$0963                         ;858913|A96309  |      ;
                       STA.L $7E2002,X                      ;858916|9F02207E|7E2002;
                       LDA.W #$0972                         ;85891A|A97209  |      ;
                       STA.L $7E2040,X                      ;85891D|9F40207E|7E2040;
                       LDA.W #$0973                         ;858921|A97309  |      ;
                       STA.L $7E2042,X                      ;858924|9F42207E|7E2042;
                       RTS                                  ;858928|60      |      ;
 
          CODE_858929:
                       TYX                                  ;858929|BB      |      ;
                       LDA.W #$04C0                         ;85892A|A9C004  |      ;
                       STA.L $7E2000,X                      ;85892D|9F00207E|7E2000;
                       LDA.W #$04C1                         ;858931|A9C104  |      ;
                       STA.L $7E2002,X                      ;858934|9F02207E|7E2002;
                       LDA.W #$04D0                         ;858938|A9D004  |      ;
                       STA.L $7E2040,X                      ;85893B|9F40207E|7E2040;
                       LDA.W #$04D1                         ;85893F|A9D104  |      ;
                       STA.L $7E2042,X                      ;858942|9F42207E|7E2042;
                       RTS                                  ;858946|60      |      ;
 
          CODE_858947:
                       TYX                                  ;858947|BB      |      ;
                       LDA.W #$04C2                         ;858948|A9C204  |      ;
                       STA.L $7E2000,X                      ;85894B|9F00207E|7E2000;
                       LDA.W #$04C3                         ;85894F|A9C304  |      ;
                       STA.L $7E2002,X                      ;858952|9F02207E|7E2002;
                       LDA.W #$04D2                         ;858956|A9D204  |      ;
                       STA.L $7E2040,X                      ;858959|9F40207E|7E2040;
                       LDA.W #$04D3                         ;85895D|A9D304  |      ;
                       STA.L $7E2042,X                      ;858960|9F42207E|7E2042;
                       RTS                                  ;858964|60      |      ;
 
          CODE_858965:
                       TYX                                  ;858965|BB      |      ;
                       LDA.W #$04C4                         ;858966|A9C404  |      ;
                       STA.L $7E2000,X                      ;858969|9F00207E|7E2000;
                       LDA.W #$04C5                         ;85896D|A9C504  |      ;
                       STA.L $7E2002,X                      ;858970|9F02207E|7E2002;
                       LDA.W #$04D4                         ;858974|A9D404  |      ;
                       STA.L $7E2040,X                      ;858977|9F40207E|7E2040;
                       LDA.W #$04D5                         ;85897B|A9D504  |      ;
                       STA.L $7E2042,X                      ;85897E|9F42207E|7E2042;
                       RTS                                  ;858982|60      |      ;
 
          CODE_858983:
                       TYX                                  ;858983|BB      |      ;
                       LDA.W #$04C6                         ;858984|A9C604  |      ;
                       STA.L $7E2000,X                      ;858987|9F00207E|7E2000;
                       LDA.W #$04C7                         ;85898B|A9C704  |      ;
                       STA.L $7E2002,X                      ;85898E|9F02207E|7E2002;
                       LDA.W #$04D6                         ;858992|A9D604  |      ;
                       STA.L $7E2040,X                      ;858995|9F40207E|7E2040;
                       LDA.W #$04D7                         ;858999|A9D704  |      ;
                       STA.L $7E2042,X                      ;85899C|9F42207E|7E2042;
                       RTS                                  ;8589A0|60      |      ;
 
          CODE_8589A1:
                       TYX                                  ;8589A1|BB      |      ;
                       LDA.W #$08C8                         ;8589A2|A9C808  |      ;
                       STA.L $7E2000,X                      ;8589A5|9F00207E|7E2000;
                       LDA.W #$08C9                         ;8589A9|A9C908  |      ;
                       STA.L $7E2002,X                      ;8589AC|9F02207E|7E2002;
                       LDA.W #$08D8                         ;8589B0|A9D808  |      ;
                       STA.L $7E2040,X                      ;8589B3|9F40207E|7E2040;
                       LDA.W #$08D9                         ;8589B7|A9D908  |      ;
                       STA.L $7E2042,X                      ;8589BA|9F42207E|7E2042;
                       RTS                                  ;8589BE|60      |      ;
 
          CODE_8589BF:
                       TYX                                  ;8589BF|BB      |      ;
                       LDA.W #$08CA                         ;8589C0|A9CA08  |      ;
                       STA.L $7E2000,X                      ;8589C3|9F00207E|7E2000;
                       LDA.W #$08CB                         ;8589C7|A9CB08  |      ;
                       STA.L $7E2002,X                      ;8589CA|9F02207E|7E2002;
                       LDA.W #$08DA                         ;8589CE|A9DA08  |      ;
                       STA.L $7E2040,X                      ;8589D1|9F40207E|7E2040;
                       LDA.W #$08DB                         ;8589D5|A9DB08  |      ;
                       STA.L $7E2042,X                      ;8589D8|9F42207E|7E2042;
                       RTS                                  ;8589DC|60      |      ;
 
          CODE_8589DD:
                       TYX                                  ;8589DD|BB      |      ;
                       LDA.W #$04CC                         ;8589DE|A9CC04  |      ;
                       STA.L $7E2000,X                      ;8589E1|9F00207E|7E2000;
                       LDA.W #$04CD                         ;8589E5|A9CD04  |      ;
                       STA.L $7E2002,X                      ;8589E8|9F02207E|7E2002;
                       LDA.W #$04DC                         ;8589EC|A9DC04  |      ;
                       STA.L $7E2040,X                      ;8589EF|9F40207E|7E2040;
                       LDA.W #$04DD                         ;8589F3|A9DD04  |      ;
                       STA.L $7E2042,X                      ;8589F6|9F42207E|7E2042;
                       RTS                                  ;8589FA|60      |      ;
 
          CODE_8589FB:
                       TYX                                  ;8589FB|BB      |      ;
                       LDA.W #$04CE                         ;8589FC|A9CE04  |      ;
                       STA.L $7E2000,X                      ;8589FF|9F00207E|7E2000;
                       LDA.W #$04CF                         ;858A03|A9CF04  |      ;
                       STA.L $7E2002,X                      ;858A06|9F02207E|7E2002;
                       LDA.W #$04DE                         ;858A0A|A9DE04  |      ;
                       STA.L $7E2040,X                      ;858A0D|9F40207E|7E2040;
                       LDA.W #$04DF                         ;858A11|A9DF04  |      ;
                       STA.L $7E2042,X                      ;858A14|9F42207E|7E2042;
                       RTS                                  ;858A18|60      |      ;
 
          CODE_858A19:
                       TYX                                  ;858A19|BB      |      ;
                       LDA.W #$04E0                         ;858A1A|A9E004  |      ;
                       STA.L $7E2000,X                      ;858A1D|9F00207E|7E2000;
                       LDA.W #$04E1                         ;858A21|A9E104  |      ;
                       STA.L $7E2002,X                      ;858A24|9F02207E|7E2002;
                       LDA.W #$04F0                         ;858A28|A9F004  |      ;
                       STA.L $7E2040,X                      ;858A2B|9F40207E|7E2040;
                       LDA.W #$04F1                         ;858A2F|A9F104  |      ;
                       STA.L $7E2042,X                      ;858A32|9F42207E|7E2042;
                       RTS                                  ;858A36|60      |      ;
 
          CODE_858A37:
                       TYX                                  ;858A37|BB      |      ;
                       LDA.W #$04E2                         ;858A38|A9E204  |      ;
                       STA.L $7E2000,X                      ;858A3B|9F00207E|7E2000;
                       LDA.W #$04E3                         ;858A3F|A9E304  |      ;
                       STA.L $7E2002,X                      ;858A42|9F02207E|7E2002;
                       LDA.W #$04F2                         ;858A46|A9F204  |      ;
                       STA.L $7E2040,X                      ;858A49|9F40207E|7E2040;
                       LDA.W #$04F3                         ;858A4D|A9F304  |      ;
                       STA.L $7E2042,X                      ;858A50|9F42207E|7E2042;
                       RTS                                  ;858A54|60      |      ;
 
          CODE_858A55:
                       TYX                                  ;858A55|BB      |      ;
                       LDA.W #$08E4                         ;858A56|A9E408  |      ;
                       STA.L $7E2000,X                      ;858A59|9F00207E|7E2000;
                       LDA.W #$08E5                         ;858A5D|A9E508  |      ;
                       STA.L $7E2002,X                      ;858A60|9F02207E|7E2002;
                       LDA.W #$08F4                         ;858A64|A9F408  |      ;
                       STA.L $7E2040,X                      ;858A67|9F40207E|7E2040;
                       LDA.W #$08F5                         ;858A6B|A9F508  |      ;
                       STA.L $7E2042,X                      ;858A6E|9F42207E|7E2042;
                       RTS                                  ;858A72|60      |      ;
 
          CODE_858A73:
                       TYX                                  ;858A73|BB      |      ;
                       LDA.W #$08E6                         ;858A74|A9E608  |      ;
                       STA.L $7E2000,X                      ;858A77|9F00207E|7E2000;
                       LDA.W #$08E7                         ;858A7B|A9E708  |      ;
                       STA.L $7E2002,X                      ;858A7E|9F02207E|7E2002;
                       LDA.W #$08F6                         ;858A82|A9F608  |      ;
                       STA.L $7E2040,X                      ;858A85|9F40207E|7E2040;
                       LDA.W #$08F7                         ;858A89|A9F708  |      ;
                       STA.L $7E2042,X                      ;858A8C|9F42207E|7E2042;
                       RTS                                  ;858A90|60      |      ;
 
          CODE_858A91:
                       TYX                                  ;858A91|BB      |      ;
                       LDA.W #$04E8                         ;858A92|A9E804  |      ;
                       STA.L $7E2000,X                      ;858A95|9F00207E|7E2000;
                       LDA.W #$04E9                         ;858A99|A9E904  |      ;
                       STA.L $7E2002,X                      ;858A9C|9F02207E|7E2002;
                       LDA.W #$04F8                         ;858AA0|A9F804  |      ;
                       STA.L $7E2040,X                      ;858AA3|9F40207E|7E2040;
                       LDA.W #$04F9                         ;858AA7|A9F904  |      ;
                       STA.L $7E2042,X                      ;858AAA|9F42207E|7E2042;
                       RTS                                  ;858AAE|60      |      ;
 
          CODE_858AAF:
                       TYX                                  ;858AAF|BB      |      ;
                       LDA.W #$04EA                         ;858AB0|A9EA04  |      ;
                       STA.L $7E2000,X                      ;858AB3|9F00207E|7E2000;
                       LDA.W #$04EB                         ;858AB7|A9EB04  |      ;
                       STA.L $7E2002,X                      ;858ABA|9F02207E|7E2002;
                       LDA.W #$04FA                         ;858ABE|A9FA04  |      ;
                       STA.L $7E2040,X                      ;858AC1|9F40207E|7E2040;
                       LDA.W #$04FB                         ;858AC5|A9FB04  |      ;
                       STA.L $7E2042,X                      ;858AC8|9F42207E|7E2042;
                       RTS                                  ;858ACC|60      |      ;
 
          CODE_858ACD:
                       TYX                                  ;858ACD|BB      |      ;
                       LDA.W #$04EC                         ;858ACE|A9EC04  |      ;
                       STA.L $7E2000,X                      ;858AD1|9F00207E|7E2000;
                       LDA.W #$04ED                         ;858AD5|A9ED04  |      ;
                       STA.L $7E2002,X                      ;858AD8|9F02207E|7E2002;
                       LDA.W #$04FC                         ;858ADC|A9FC04  |      ;
                       STA.L $7E2040,X                      ;858ADF|9F40207E|7E2040;
                       LDA.W #$04FD                         ;858AE3|A9FD04  |      ;
                       STA.L $7E2042,X                      ;858AE6|9F42207E|7E2042;
                       RTS                                  ;858AEA|60      |      ;
 
          CODE_858AEB:
                       TYX                                  ;858AEB|BB      |      ;
                       LDA.W #$04EE                         ;858AEC|A9EE04  |      ;
                       STA.L $7E2000,X                      ;858AEF|9F00207E|7E2000;
                       LDA.W #$04EF                         ;858AF3|A9EF04  |      ;
                       STA.L $7E2002,X                      ;858AF6|9F02207E|7E2002;
                       LDA.W #$04FE                         ;858AFA|A9FE04  |      ;
                       STA.L $7E2040,X                      ;858AFD|9F40207E|7E2040;
                       LDA.W #$04FF                         ;858B01|A9FF04  |      ;
                       STA.L $7E2042,X                      ;858B04|9F42207E|7E2042;
                       RTS                                  ;858B08|60      |      ;
 
          CODE_858B09:
                       TYX                                  ;858B09|BB      |      ;
                       LDA.W #$0900                         ;858B0A|A90009  |      ;
                       STA.L $7E2000,X                      ;858B0D|9F00207E|7E2000;
                       LDA.W #$0901                         ;858B11|A90109  |      ;
                       STA.L $7E2002,X                      ;858B14|9F02207E|7E2002;
                       LDA.W #$0910                         ;858B18|A91009  |      ;
                       STA.L $7E2040,X                      ;858B1B|9F40207E|7E2040;
                       LDA.W #$0911                         ;858B1F|A91109  |      ;
                       STA.L $7E2042,X                      ;858B22|9F42207E|7E2042;
                       RTS                                  ;858B26|60      |      ;
 
          CODE_858B27:
                       TYX                                  ;858B27|BB      |      ;
                       LDA.W #$0902                         ;858B28|A90209  |      ;
                       STA.L $7E2000,X                      ;858B2B|9F00207E|7E2000;
                       LDA.W #$0903                         ;858B2F|A90309  |      ;
                       STA.L $7E2002,X                      ;858B32|9F02207E|7E2002;
                       LDA.W #$0912                         ;858B36|A91209  |      ;
                       STA.L $7E2040,X                      ;858B39|9F40207E|7E2040;
                       LDA.W #$0913                         ;858B3D|A91309  |      ;
                       STA.L $7E2042,X                      ;858B40|9F42207E|7E2042;
                       RTS                                  ;858B44|60      |      ;
 
          CODE_858B45:
                       TYX                                  ;858B45|BB      |      ;
                       LDA.W #$0504                         ;858B46|A90405  |      ;
                       STA.L $7E2000,X                      ;858B49|9F00207E|7E2000;
                       LDA.W #$0505                         ;858B4D|A90505  |      ;
                       STA.L $7E2002,X                      ;858B50|9F02207E|7E2002;
                       LDA.W #$0514                         ;858B54|A91405  |      ;
                       STA.L $7E2040,X                      ;858B57|9F40207E|7E2040;
                       LDA.W #$0515                         ;858B5B|A91505  |      ;
                       STA.L $7E2042,X                      ;858B5E|9F42207E|7E2042;
                       RTS                                  ;858B62|60      |      ;
 
          CODE_858B63:
                       TYX                                  ;858B63|BB      |      ;
                       LDA.W #$0506                         ;858B64|A90605  |      ;
                       STA.L $7E2000,X                      ;858B67|9F00207E|7E2000;
                       LDA.W #$0507                         ;858B6B|A90705  |      ;
                       STA.L $7E2002,X                      ;858B6E|9F02207E|7E2002;
                       LDA.W #$0516                         ;858B72|A91605  |      ;
                       STA.L $7E2040,X                      ;858B75|9F40207E|7E2040;
                       LDA.W #$0517                         ;858B79|A91705  |      ;
                       STA.L $7E2042,X                      ;858B7C|9F42207E|7E2042;
                       RTS                                  ;858B80|60      |      ;
 
          CODE_858B81:
                       TYX                                  ;858B81|BB      |      ;
                       LDA.W #$0508                         ;858B82|A90805  |      ;
                       STA.L $7E2000,X                      ;858B85|9F00207E|7E2000;
                       LDA.W #$0509                         ;858B89|A90905  |      ;
                       STA.L $7E2002,X                      ;858B8C|9F02207E|7E2002;
                       LDA.W #$0518                         ;858B90|A91805  |      ;
                       STA.L $7E2040,X                      ;858B93|9F40207E|7E2040;
                       LDA.W #$0519                         ;858B97|A91905  |      ;
                       STA.L $7E2042,X                      ;858B9A|9F42207E|7E2042;
                       RTS                                  ;858B9E|60      |      ;
 
          CODE_858B9F:
                       TYX                                  ;858B9F|BB      |      ;
                       LDA.W #$050A                         ;858BA0|A90A05  |      ;
                       STA.L $7E2000,X                      ;858BA3|9F00207E|7E2000;
                       LDA.W #$050B                         ;858BA7|A90B05  |      ;
                       STA.L $7E2002,X                      ;858BAA|9F02207E|7E2002;
                       LDA.W #$051A                         ;858BAE|A91A05  |      ;
                       STA.L $7E2040,X                      ;858BB1|9F40207E|7E2040;
                       LDA.W #$051B                         ;858BB5|A91B05  |      ;
                       STA.L $7E2042,X                      ;858BB8|9F42207E|7E2042;
                       RTS                                  ;858BBC|60      |      ;
 
          CODE_858BBD:
                       TYX                                  ;858BBD|BB      |      ;
                       LDA.W #$090C                         ;858BBE|A90C09  |      ;
                       STA.L $7E2000,X                      ;858BC1|9F00207E|7E2000;
                       LDA.W #$090D                         ;858BC5|A90D09  |      ;
                       STA.L $7E2002,X                      ;858BC8|9F02207E|7E2002;
                       LDA.W #$091C                         ;858BCC|A91C09  |      ;
                       STA.L $7E2040,X                      ;858BCF|9F40207E|7E2040;
                       LDA.W #$091D                         ;858BD3|A91D09  |      ;
                       STA.L $7E2042,X                      ;858BD6|9F42207E|7E2042;
                       RTS                                  ;858BDA|60      |      ;
 
          CODE_858BDB:
                       TYX                                  ;858BDB|BB      |      ;
                       LDA.W #$090E                         ;858BDC|A90E09  |      ;
                       STA.L $7E2000,X                      ;858BDF|9F00207E|7E2000;
                       LDA.W #$090F                         ;858BE3|A90F09  |      ;
                       STA.L $7E2002,X                      ;858BE6|9F02207E|7E2002;
                       LDA.W #$091E                         ;858BEA|A91E09  |      ;
                       STA.L $7E2040,X                      ;858BED|9F40207E|7E2040;
                       LDA.W #$091F                         ;858BF1|A91F09  |      ;
                       STA.L $7E2042,X                      ;858BF4|9F42207E|7E2042;
                       RTS                                  ;858BF8|60      |      ;
 
          CODE_858BF9:
                       TYX                                  ;858BF9|BB      |      ;
                       LDA.W #$04A0                         ;858BFA|A9A004  |      ;
                       STA.L $7E2000,X                      ;858BFD|9F00207E|7E2000;
                       LDA.W #$04A1                         ;858C01|A9A104  |      ;
                       STA.L $7E2002,X                      ;858C04|9F02207E|7E2002;
                       LDA.W #$04A2                         ;858C08|A9A204  |      ;
                       STA.L $7E2040,X                      ;858C0B|9F40207E|7E2040;
                       LDA.W #$04A3                         ;858C0F|A9A304  |      ;
                       STA.L $7E2042,X                      ;858C12|9F42207E|7E2042;
                       RTS                                  ;858C16|60      |      ;
 
          CODE_858C17:
                       TYX                                  ;858C17|BB      |      ;
                       LDA.W #$04A4                         ;858C18|A9A404  |      ;
                       STA.L $7E2000,X                      ;858C1B|9F00207E|7E2000;
                       LDA.W #$04A5                         ;858C1F|A9A504  |      ;
                       STA.L $7E2002,X                      ;858C22|9F02207E|7E2002;
                       LDA.W #$04A6                         ;858C26|A9A604  |      ;
                       STA.L $7E2040,X                      ;858C29|9F40207E|7E2040;
                       LDA.W #$04A7                         ;858C2D|A9A704  |      ;
                       STA.L $7E2042,X                      ;858C30|9F42207E|7E2042;
                       RTS                                  ;858C34|60      |      ;
 
          CODE_858C35:
                       TYX                                  ;858C35|BB      |      ;
                       LDA.W #$04A8                         ;858C36|A9A804  |      ;
                       STA.L $7E2000,X                      ;858C39|9F00207E|7E2000;
                       LDA.W #$04A9                         ;858C3D|A9A904  |      ;
                       STA.L $7E2002,X                      ;858C40|9F02207E|7E2002;
                       LDA.W #$04AA                         ;858C44|A9AA04  |      ;
                       STA.L $7E2040,X                      ;858C47|9F40207E|7E2040;
                       LDA.W #$04AB                         ;858C4B|A9AB04  |      ;
                       STA.L $7E2042,X                      ;858C4E|9F42207E|7E2042;
                       RTS                                  ;858C52|60      |      ;
 
          CODE_858C53:
                       TYX                                  ;858C53|BB      |      ;
                       LDA.W #$04AC                         ;858C54|A9AC04  |      ;
                       STA.L $7E2000,X                      ;858C57|9F00207E|7E2000;
                       LDA.W #$04AD                         ;858C5B|A9AD04  |      ;
                       STA.L $7E2002,X                      ;858C5E|9F02207E|7E2002;
                       LDA.W #$04AE                         ;858C62|A9AE04  |      ;
                       STA.L $7E2040,X                      ;858C65|9F40207E|7E2040;
                       LDA.W #$04AF                         ;858C69|A9AF04  |      ;
                       STA.L $7E2042,X                      ;858C6C|9F42207E|7E2042;
                       RTS                                  ;858C70|60      |      ;
 
          CODE_858C71:
                       TYX                                  ;858C71|BB      |      ;
                       LDA.W #$08B0                         ;858C72|A9B008  |      ;
                       STA.L $7E2000,X                      ;858C75|9F00207E|7E2000;
                       LDA.W #$08B1                         ;858C79|A9B108  |      ;
                       STA.L $7E2002,X                      ;858C7C|9F02207E|7E2002;
                       LDA.W #$08B2                         ;858C80|A9B208  |      ;
                       STA.L $7E2040,X                      ;858C83|9F40207E|7E2040;
                       LDA.W #$08B3                         ;858C87|A9B308  |      ;
                       STA.L $7E2042,X                      ;858C8A|9F42207E|7E2042;
                       RTS                                  ;858C8E|60      |      ;
 
          CODE_858C8F:
                       TYX                                  ;858C8F|BB      |      ;
                       LDA.W #$08B4                         ;858C90|A9B408  |      ;
                       STA.L $7E2000,X                      ;858C93|9F00207E|7E2000;
                       LDA.W #$08B5                         ;858C97|A9B508  |      ;
                       STA.L $7E2002,X                      ;858C9A|9F02207E|7E2002;
                       LDA.W #$08B6                         ;858C9E|A9B608  |      ;
                       STA.L $7E2040,X                      ;858CA1|9F40207E|7E2040;
                       LDA.W #$08B7                         ;858CA5|A9B708  |      ;
                       STA.L $7E2042,X                      ;858CA8|9F42207E|7E2042;
                       RTS                                  ;858CAC|60      |      ;
 
          CODE_858CAD:
                       TYX                                  ;858CAD|BB      |      ;
                       LDA.W #$052C                         ;858CAE|A92C05  |      ;
                       STA.L $7E2000,X                      ;858CB1|9F00207E|7E2000;
                       LDA.W #$052D                         ;858CB5|A92D05  |      ;
                       STA.L $7E2002,X                      ;858CB8|9F02207E|7E2002;
                       LDA.W #$053C                         ;858CBC|A93C05  |      ;
                       STA.L $7E2040,X                      ;858CBF|9F40207E|7E2040;
                       LDA.W #$053D                         ;858CC3|A93D05  |      ;
                       STA.L $7E2042,X                      ;858CC6|9F42207E|7E2042;
                       RTS                                  ;858CCA|60      |      ;
 
          CODE_858CCB:
                       TYX                                  ;858CCB|BB      |      ;
                       LDA.W #$052E                         ;858CCC|A92E05  |      ;
                       STA.L $7E2000,X                      ;858CCF|9F00207E|7E2000;
                       LDA.W #$052F                         ;858CD3|A92F05  |      ;
                       STA.L $7E2002,X                      ;858CD6|9F02207E|7E2002;
                       LDA.W #$053E                         ;858CDA|A93E05  |      ;
                       STA.L $7E2040,X                      ;858CDD|9F40207E|7E2040;
                       LDA.W #$053F                         ;858CE1|A93F05  |      ;
                       STA.L $7E2042,X                      ;858CE4|9F42207E|7E2042;
                       RTS                                  ;858CE8|60      |      ;
 
          CODE_858CE9:
                       TYX                                  ;858CE9|BB      |      ;
                       LDA.W #$0540                         ;858CEA|A94005  |      ;
                       STA.L $7E2000,X                      ;858CED|9F00207E|7E2000;
                       LDA.W #$0541                         ;858CF1|A94105  |      ;
                       STA.L $7E2002,X                      ;858CF4|9F02207E|7E2002;
                       LDA.W #$0550                         ;858CF8|A95005  |      ;
                       STA.L $7E2040,X                      ;858CFB|9F40207E|7E2040;
                       LDA.W #$0551                         ;858CFF|A95105  |      ;
                       STA.L $7E2042,X                      ;858D02|9F42207E|7E2042;
                       RTS                                  ;858D06|60      |      ;
 
          CODE_858D07:
                       TYX                                  ;858D07|BB      |      ;
                       LDA.W #$0542                         ;858D08|A94205  |      ;
                       STA.L $7E2000,X                      ;858D0B|9F00207E|7E2000;
                       LDA.W #$0543                         ;858D0F|A94305  |      ;
                       STA.L $7E2002,X                      ;858D12|9F02207E|7E2002;
                       LDA.W #$0552                         ;858D16|A95205  |      ;
                       STA.L $7E2040,X                      ;858D19|9F40207E|7E2040;
                       LDA.W #$0553                         ;858D1D|A95305  |      ;
                       STA.L $7E2042,X                      ;858D20|9F42207E|7E2042;
                       RTS                                  ;858D24|60      |      ;
 
          CODE_858D25:
                       TYX                                  ;858D25|BB      |      ;
                       LDA.W #$0944                         ;858D26|A94409  |      ;
                       STA.L $7E2000,X                      ;858D29|9F00207E|7E2000;
                       LDA.W #$0945                         ;858D2D|A94509  |      ;
                       STA.L $7E2002,X                      ;858D30|9F02207E|7E2002;
                       LDA.W #$0954                         ;858D34|A95409  |      ;
                       STA.L $7E2040,X                      ;858D37|9F40207E|7E2040;
                       LDA.W #$0955                         ;858D3B|A95509  |      ;
                       STA.L $7E2042,X                      ;858D3E|9F42207E|7E2042;
                       RTS                                  ;858D42|60      |      ;
 
          CODE_858D43:
                       TYX                                  ;858D43|BB      |      ;
                       LDA.W #$0946                         ;858D44|A94609  |      ;
                       STA.L $7E2000,X                      ;858D47|9F00207E|7E2000;
                       LDA.W #$0947                         ;858D4B|A94709  |      ;
                       STA.L $7E2002,X                      ;858D4E|9F02207E|7E2002;
                       LDA.W #$0956                         ;858D52|A95609  |      ;
                       STA.L $7E2040,X                      ;858D55|9F40207E|7E2040;
                       LDA.W #$0957                         ;858D59|A95709  |      ;
                       STA.L $7E2042,X                      ;858D5C|9F42207E|7E2042;
                       RTS                                  ;858D60|60      |      ;
 
          CODE_858D61:
                       TYX                                  ;858D61|BB      |      ;
                       LDA.W #$096D                         ;858D62|A96D09  |      ;
                       STA.L $7E2000,X                      ;858D65|9F00207E|7E2000;
                       LDA.W #$096F                         ;858D69|A96F09  |      ;
                       STA.L $7E2002,X                      ;858D6C|9F02207E|7E2002;
                       LDA.W #$097D                         ;858D70|A97D09  |      ;
                       STA.L $7E2040,X                      ;858D73|9F40207E|7E2040;
                       LDA.W #$097F                         ;858D77|A97F09  |      ;
                       STA.L $7E2042,X                      ;858D7A|9F42207E|7E2042;
                       RTS                                  ;858D7E|60      |      ;
 
          CODE_858D7F:
                       TYX                                  ;858D7F|BB      |      ;
                       LDA.W #$096D                         ;858D80|A96D09  |      ;
                       STA.L $7E2000,X                      ;858D83|9F00207E|7E2000;
                       LDA.W #$096E                         ;858D87|A96E09  |      ;
                       STA.L $7E2002,X                      ;858D8A|9F02207E|7E2002;
                       LDA.W #$097D                         ;858D8E|A97D09  |      ;
                       STA.L $7E2040,X                      ;858D91|9F40207E|7E2040;
                       LDA.W #$097E                         ;858D95|A97E09  |      ;
                       STA.L $7E2042,X                      ;858D98|9F42207E|7E2042;
                       RTS                                  ;858D9C|60      |      ;
 
          CODE_858D9D:
                       TYX                                  ;858D9D|BB      |      ;
                       LDA.W #$096E                         ;858D9E|A96E09  |      ;
                       STA.L $7E2000,X                      ;858DA1|9F00207E|7E2000;
                       LDA.W #$096E                         ;858DA5|A96E09  |      ;
                       STA.L $7E2002,X                      ;858DA8|9F02207E|7E2002;
                       LDA.W #$097E                         ;858DAC|A97E09  |      ;
                       STA.L $7E2040,X                      ;858DAF|9F40207E|7E2040;
                       LDA.W #$097E                         ;858DB3|A97E09  |      ;
                       STA.L $7E2042,X                      ;858DB6|9F42207E|7E2042;
                       RTS                                  ;858DBA|60      |      ;
 
          CODE_858DBB:
                       TYX                                  ;858DBB|BB      |      ;
                       LDA.W #$096E                         ;858DBC|A96E09  |      ;
                       STA.L $7E2000,X                      ;858DBF|9F00207E|7E2000;
                       LDA.W #$096F                         ;858DC3|A96F09  |      ;
                       STA.L $7E2002,X                      ;858DC6|9F02207E|7E2002;
                       LDA.W #$097E                         ;858DCA|A97E09  |      ;
                       STA.L $7E2040,X                      ;858DCD|9F40207E|7E2040;
                       LDA.W #$097F                         ;858DD1|A97F09  |      ;
                       STA.L $7E2042,X                      ;858DD4|9F42207E|7E2042;
                       RTS                                  ;858DD8|60      |      ;
 
          CODE_858DD9:
                       TYX                                  ;858DD9|BB      |      ;
                       LDA.W #$0978                         ;858DDA|A97809  |      ;
                       STA.L $7E2000,X                      ;858DDD|9F00207E|7E2000;
                       LDA.W #$096A                         ;858DE1|A96A09  |      ;
                       STA.L $7E2002,X                      ;858DE4|9F02207E|7E2002;
                       LDA.W #$0979                         ;858DE8|A97909  |      ;
                       STA.L $7E2040,X                      ;858DEB|9F40207E|7E2040;
                       LDA.W #$097A                         ;858DEF|A97A09  |      ;
                       STA.L $7E2042,X                      ;858DF2|9F42207E|7E2042;
                       RTS                                  ;858DF6|60      |      ;
 
          CODE_858DF7:
                       TYX                                  ;858DF7|BB      |      ;
                       LDA.W #$0928                         ;858DF8|A92809  |      ;
                       STA.L $7E2000,X                      ;858DFB|9F00207E|7E2000;
                       LDA.W #$0929                         ;858DFF|A92909  |      ;
                       STA.L $7E2002,X                      ;858E02|9F02207E|7E2002;
                       LDA.W #$0938                         ;858E06|A93809  |      ;
                       STA.L $7E2040,X                      ;858E09|9F40207E|7E2040;
                       LDA.W #$0939                         ;858E0D|A93909  |      ;
                       STA.L $7E2042,X                      ;858E10|9F42207E|7E2042;
                       RTS                                  ;858E14|60      |      ;
 
          CODE_858E15:
                       TYX                                  ;858E15|BB      |      ;
                       LDA.W #$0920                         ;858E16|A92009  |      ;
                       STA.L $7E2000,X                      ;858E19|9F00207E|7E2000;
                       LDA.W #$0921                         ;858E1D|A92109  |      ;
                       STA.L $7E2002,X                      ;858E20|9F02207E|7E2002;
                       LDA.W #$0930                         ;858E24|A93009  |      ;
                       STA.L $7E2040,X                      ;858E27|9F40207E|7E2040;
                       LDA.W #$0931                         ;858E2B|A93109  |      ;
                       STA.L $7E2042,X                      ;858E2E|9F42207E|7E2042;
                       RTS                                  ;858E32|60      |      ;
 
          CODE_858E33:
                       TYX                                  ;858E33|BB      |      ;
                       LDA.W #$0922                         ;858E34|A92209  |      ;
                       STA.L $7E2000,X                      ;858E37|9F00207E|7E2000;
                       LDA.W #$0923                         ;858E3B|A92309  |      ;
                       STA.L $7E2002,X                      ;858E3E|9F02207E|7E2002;
                       LDA.W #$0932                         ;858E42|A93209  |      ;
                       STA.L $7E2040,X                      ;858E45|9F40207E|7E2040;
                       LDA.W #$0933                         ;858E49|A93309  |      ;
                       STA.L $7E2042,X                      ;858E4C|9F42207E|7E2042;
                       RTS                                  ;858E50|60      |      ;
 
          CODE_858E51:
                       TYX                                  ;858E51|BB      |      ;
                       LDA.W #$0924                         ;858E52|A92409  |      ;
                       STA.L $7E2000,X                      ;858E55|9F00207E|7E2000;
                       LDA.W #$0925                         ;858E59|A92509  |      ;
                       STA.L $7E2002,X                      ;858E5C|9F02207E|7E2002;
                       LDA.W #$0934                         ;858E60|A93409  |      ;
                       STA.L $7E2040,X                      ;858E63|9F40207E|7E2040;
                       LDA.W #$0935                         ;858E67|A93509  |      ;
                       STA.L $7E2042,X                      ;858E6A|9F42207E|7E2042;
                       RTS                                  ;858E6E|60      |      ;
 
          CODE_858E6F:
                       TYX                                  ;858E6F|BB      |      ;
                       LDA.W #$0978                         ;858E70|A97809  |      ;
                       STA.L $7E2000,X                      ;858E73|9F00207E|7E2000;
                       LDA.W #$096A                         ;858E77|A96A09  |      ;
                       STA.L $7E2002,X                      ;858E7A|9F02207E|7E2002;
                       LDA.W #$0979                         ;858E7E|A97909  |      ;
                       STA.L $7E2040,X                      ;858E81|9F40207E|7E2040;
                       LDA.W #$097A                         ;858E85|A97A09  |      ;
                       STA.L $7E2042,X                      ;858E88|9F42207E|7E2042;
                       RTS                                  ;858E8C|60      |      ;
 
          CODE_858E8D:
                       TYX                                  ;858E8D|BB      |      ;
                       LDA.W #$0926                         ;858E8E|A92609  |      ;
                       STA.L $7E2000,X                      ;858E91|9F00207E|7E2000;
                       LDA.W #$0927                         ;858E95|A92709  |      ;
                       STA.L $7E2002,X                      ;858E98|9F02207E|7E2002;
                       LDA.W #$0936                         ;858E9C|A93609  |      ;
                       STA.L $7E2040,X                      ;858E9F|9F40207E|7E2040;
                       LDA.W #$0937                         ;858EA3|A93709  |      ;
                       STA.L $7E2042,X                      ;858EA6|9F42207E|7E2042;
                       RTS                                  ;858EAA|60      |      ;
         PTR16_858EAB:
                       dw CODE_858F3F                       ;858EAB|        |858F3F;
                       dw CODE_858F5D                       ;858EAD|        |858F5D;
                       dw CODE_858F7B                       ;858EAF|        |858F7B;
                       dw CODE_858F99                       ;858EB1|        |858F99;
                       dw CODE_858FB7                       ;858EB3|        |858FB7;
                       dw CODE_858FD5                       ;858EB5|        |858FD5;
                       dw CODE_858FF3                       ;858EB7|        |858FF3;
                       dw CODE_859011                       ;858EB9|        |859011;
                       dw CODE_85902F                       ;858EBB|        |85902F;
                       dw CODE_85904D                       ;858EBD|        |85904D;
                       dw CODE_85906B                       ;858EBF|        |85906B;
                       dw CODE_859089                       ;858EC1|        |859089;
                       dw CODE_8590A7                       ;858EC3|        |8590A7;
                       dw CODE_8590C5                       ;858EC5|        |8590C5;
                       dw CODE_8590E3                       ;858EC7|        |8590E3;
                       dw CODE_859101                       ;858EC9|        |859101;
                       dw CODE_85911F                       ;858ECB|        |85911F;
                       dw CODE_85913D                       ;858ECD|        |85913D;
                       dw CODE_85915B                       ;858ECF|        |85915B;
                       dw CODE_859179                       ;858ED1|        |859179;
                       dw CODE_859197                       ;858ED3|        |859197;
                       dw CODE_8591B5                       ;858ED5|        |8591B5;
                       dw CODE_8591D3                       ;858ED7|        |8591D3;
                       dw CODE_8591F1                       ;858ED9|        |8591F1;
                       dw CODE_85920F                       ;858EDB|        |85920F;
                       dw CODE_85922D                       ;858EDD|        |85922D;
                       dw CODE_85924B                       ;858EDF|        |85924B;
                       dw CODE_859269                       ;858EE1|        |859269;
                       dw CODE_859287                       ;858EE3|        |859287;
                       dw CODE_8592A5                       ;858EE5|        |8592A5;
                       dw CODE_8592C3                       ;858EE7|        |8592C3;
                       dw CODE_8592E1                       ;858EE9|        |8592E1;
                       dw CODE_8592FF                       ;858EEB|        |8592FF;
                       dw CODE_85931D                       ;858EED|        |85931D;
                       dw CODE_85933B                       ;858EEF|        |85933B;
                       dw CODE_859359                       ;858EF1|        |859359;
                       dw CODE_859377                       ;858EF3|        |859377;
         PTR16_858EF5:
                       dw CODE_859395                       ;858EF5|        |859395;
                       dw CODE_8593B3                       ;858EF7|        |8593B3;
                       dw CODE_8593D1                       ;858EF9|        |8593D1;
                       dw CODE_8593EF                       ;858EFB|        |8593EF;
                       dw CODE_85940D                       ;858EFD|        |85940D;
                       dw CODE_85942B                       ;858EFF|        |85942B;
                       dw CODE_859449                       ;858F01|        |859449;
                       dw CODE_859467                       ;858F03|        |859467;
                       dw CODE_859485                       ;858F05|        |859485;
                       dw CODE_8594A3                       ;858F07|        |8594A3;
                       dw CODE_8594C1                       ;858F09|        |8594C1;
                       dw CODE_8594DF                       ;858F0B|        |8594DF;
                       dw CODE_8594FD                       ;858F0D|        |8594FD;
                       dw CODE_85951B                       ;858F0F|        |85951B;
                       dw CODE_859539                       ;858F11|        |859539;
                       dw CODE_859557                       ;858F13|        |859557;
                       dw CODE_859575                       ;858F15|        |859575;
                       dw CODE_859593                       ;858F17|        |859593;
                       dw CODE_8595B1                       ;858F19|        |8595B1;
                       dw CODE_8595CF                       ;858F1B|        |8595CF;
                       dw CODE_8595ED                       ;858F1D|        |8595ED;
                       dw CODE_85960B                       ;858F1F|        |85960B;
                       dw CODE_859629                       ;858F21|        |859629;
                       dw CODE_859647                       ;858F23|        |859647;
                       dw CODE_859665                       ;858F25|        |859665;
                       dw CODE_859683                       ;858F27|        |859683;
                       dw CODE_8596A1                       ;858F29|        |8596A1;
                       dw CODE_8596BF                       ;858F2B|        |8596BF;
                       dw CODE_8596DD                       ;858F2D|        |8596DD;
                       dw CODE_8596FB                       ;858F2F|        |8596FB;
                       dw CODE_859719                       ;858F31|        |859719;
                       dw CODE_859737                       ;858F33|        |859737;
                       dw CODE_859755                       ;858F35|        |859755;
                       dw CODE_859773                       ;858F37|        |859773;
                       dw CODE_859791                       ;858F39|        |859791;
                       dw CODE_8597AF                       ;858F3B|        |8597AF;
                       dw CODE_8597CD                       ;858F3D|        |8597CD;
 
          CODE_858F3F:
                       TYX                                  ;858F3F|BB      |      ;
                       LDA.W #$1181                         ;858F40|A98111  |      ;
                       STA.L $7E2000,X                      ;858F43|9F00207E|7E2000;
                       LDA.W #$1187                         ;858F47|A98711  |      ;
                       STA.L $7E2002,X                      ;858F4A|9F02207E|7E2002;
                       LDA.W #$1183                         ;858F4E|A98311  |      ;
                       STA.L $7E2040,X                      ;858F51|9F40207E|7E2040;
                       LDA.W #$1197                         ;858F55|A99711  |      ;
                       STA.L $7E2042,X                      ;858F58|9F42207E|7E2042;
                       RTS                                  ;858F5C|60      |      ;
 
          CODE_858F5D:
                       TYX                                  ;858F5D|BB      |      ;
                       LDA.W #$1180                         ;858F5E|A98011  |      ;
                       STA.L $7E2000,X                      ;858F61|9F00207E|7E2000;
                       LDA.W #$1188                         ;858F65|A98811  |      ;
                       STA.L $7E2002,X                      ;858F68|9F02207E|7E2002;
                       LDA.W #$1190                         ;858F6C|A99011  |      ;
                       STA.L $7E2040,X                      ;858F6F|9F40207E|7E2040;
                       LDA.W #$1198                         ;858F73|A99811  |      ;
                       STA.L $7E2042,X                      ;858F76|9F42207E|7E2042;
                       RTS                                  ;858F7A|60      |      ;
 
          CODE_858F7B:
                       TYX                                  ;858F7B|BB      |      ;
                       LDA.W #$5182                         ;858F7C|A98251  |      ;
                       STA.L $7E2000,X                      ;858F7F|9F00207E|7E2000;
                       LDA.W #$1182                         ;858F83|A98211  |      ;
                       STA.L $7E2002,X                      ;858F86|9F02207E|7E2002;
                       LDA.W #$5184                         ;858F8A|A98451  |      ;
                       STA.L $7E2040,X                      ;858F8D|9F40207E|7E2040;
                       LDA.W #$1184                         ;858F91|A98411  |      ;
                       STA.L $7E2042,X                      ;858F94|9F42207E|7E2042;
                       RTS                                  ;858F98|60      |      ;
 
          CODE_858F99:
                       TYX                                  ;858F99|BB      |      ;
                       LDA.W #$1189                         ;858F9A|A98911  |      ;
                       STA.L $7E2000,X                      ;858F9D|9F00207E|7E2000;
                       LDA.W #$1193                         ;858FA1|A99311  |      ;
                       STA.L $7E2002,X                      ;858FA4|9F02207E|7E2002;
                       LDA.W #$1199                         ;858FA8|A99911  |      ;
                       STA.L $7E2040,X                      ;858FAB|9F40207E|7E2040;
                       LDA.W #$1194                         ;858FAF|A99411  |      ;
                       STA.L $7E2042,X                      ;858FB2|9F42207E|7E2042;
                       RTS                                  ;858FB6|60      |      ;
 
          CODE_858FB7:
                       TYX                                  ;858FB7|BB      |      ;
                       LDA.W #$1189                         ;858FB8|A98911  |      ;
                       STA.L $7E2000,X                      ;858FBB|9F00207E|7E2000;
                       LDA.W #$5182                         ;858FBF|A98251  |      ;
                       STA.L $7E2002,X                      ;858FC2|9F02207E|7E2002;
                       LDA.W #$1199                         ;858FC6|A99911  |      ;
                       STA.L $7E2040,X                      ;858FC9|9F40207E|7E2040;
                       LDA.W #$5184                         ;858FCD|A98451  |      ;
                       STA.L $7E2042,X                      ;858FD0|9F42207E|7E2042;
                       RTS                                  ;858FD4|60      |      ;
 
          CODE_858FD5:
                       TYX                                  ;858FD5|BB      |      ;
                       LDA.W #$1182                         ;858FD6|A98211  |      ;
                       STA.L $7E2000,X                      ;858FD9|9F00207E|7E2000;
                       LDA.W #$1188                         ;858FDD|A98811  |      ;
                       STA.L $7E2002,X                      ;858FE0|9F02207E|7E2002;
                       LDA.W #$1184                         ;858FE4|A98411  |      ;
                       STA.L $7E2040,X                      ;858FE7|9F40207E|7E2040;
                       LDA.W #$1198                         ;858FEB|A99811  |      ;
                       STA.L $7E2042,X                      ;858FEE|9F42207E|7E2042;
                       RTS                                  ;858FF2|60      |      ;
 
          CODE_858FF3:
                       TYX                                  ;858FF3|BB      |      ;
                       LDA.W #$1189                         ;858FF4|A98911  |      ;
                       STA.L $7E2000,X                      ;858FF7|9F00207E|7E2000;
                       LDA.W #$1188                         ;858FFB|A98811  |      ;
                       STA.L $7E2002,X                      ;858FFE|9F02207E|7E2002;
                       LDA.W #$1199                         ;859002|A99911  |      ;
                       STA.L $7E2040,X                      ;859005|9F40207E|7E2040;
                       LDA.W #$1198                         ;859009|A99811  |      ;
                       STA.L $7E2042,X                      ;85900C|9F42207E|7E2042;
                       RTS                                  ;859010|60      |      ;
 
          CODE_859011:
                       TYX                                  ;859011|BB      |      ;
                       LDA.W #$1185                         ;859012|A98511  |      ;
                       STA.L $7E2000,X                      ;859015|9F00207E|7E2000;
                       LDA.W #$118A                         ;859019|A98A11  |      ;
                       STA.L $7E2002,X                      ;85901C|9F02207E|7E2002;
                       LDA.W #$1190                         ;859020|A99011  |      ;
                       STA.L $7E2040,X                      ;859023|9F40207E|7E2040;
                       LDA.W #$1198                         ;859027|A99811  |      ;
                       STA.L $7E2042,X                      ;85902A|9F42207E|7E2042;
                       RTS                                  ;85902E|60      |      ;
 
          CODE_85902F:
                       TYX                                  ;85902F|BB      |      ;
                       LDA.W #$118B                         ;859030|A98B11  |      ;
                       STA.L $7E2000,X                      ;859033|9F00207E|7E2000;
                       LDA.W #$118A                         ;859037|A98A11  |      ;
                       STA.L $7E2002,X                      ;85903A|9F02207E|7E2002;
                       LDA.W #$1199                         ;85903E|A99911  |      ;
                       STA.L $7E2040,X                      ;859041|9F40207E|7E2040;
                       LDA.W #$1198                         ;859045|A99811  |      ;
                       STA.L $7E2042,X                      ;859048|9F42207E|7E2042;
                       RTS                                  ;85904C|60      |      ;
 
          CODE_85904D:
                       TYX                                  ;85904D|BB      |      ;
                       LDA.W #$118B                         ;85904E|A98B11  |      ;
                       STA.L $7E2000,X                      ;859051|9F00207E|7E2000;
                       LDA.W #$1196                         ;859055|A99611  |      ;
                       STA.L $7E2002,X                      ;859058|9F02207E|7E2002;
                       LDA.W #$1199                         ;85905C|A99911  |      ;
                       STA.L $7E2040,X                      ;85905F|9F40207E|7E2040;
                       LDA.W #$1191                         ;859063|A99111  |      ;
                       STA.L $7E2042,X                      ;859066|9F42207E|7E2042;
                       RTS                                  ;85906A|60      |      ;
 
          CODE_85906B:
                       TYX                                  ;85906B|BB      |      ;
                       LDA.W #$5196                         ;85906C|A99651  |      ;
                       STA.L $7E2000,X                      ;85906F|9F00207E|7E2000;
                       LDA.W #$118A                         ;859073|A98A11  |      ;
                       STA.L $7E2002,X                      ;859076|9F02207E|7E2002;
                       LDA.W #$1191                         ;85907A|A99111  |      ;
                       STA.L $7E2040,X                      ;85907D|9F40207E|7E2040;
                       LDA.W #$1198                         ;859081|A99811  |      ;
                       STA.L $7E2042,X                      ;859084|9F42207E|7E2042;
                       RTS                                  ;859088|60      |      ;
 
          CODE_859089:
                       TYX                                  ;859089|BB      |      ;
                       LDA.W #$118B                         ;85908A|A98B11  |      ;
                       STA.L $7E2000,X                      ;85908D|9F00207E|7E2000;
                       LDA.W #$1195                         ;859091|A99511  |      ;
                       STA.L $7E2002,X                      ;859094|9F02207E|7E2002;
                       LDA.W #$1199                         ;859098|A99911  |      ;
                       STA.L $7E2040,X                      ;85909B|9F40207E|7E2040;
                       LDA.W #$1194                         ;85909F|A99411  |      ;
                       STA.L $7E2042,X                      ;8590A2|9F42207E|7E2042;
                       RTS                                  ;8590A6|60      |      ;
 
          CODE_8590A7:
                       TYX                                  ;8590A7|BB      |      ;
                       LDA.W #$1180                         ;8590A8|A98011  |      ;
                       STA.L $7E2000,X                      ;8590AB|9F00207E|7E2000;
                       LDA.W #$1188                         ;8590AF|A98811  |      ;
                       STA.L $7E2002,X                      ;8590B2|9F02207E|7E2002;
                       LDA.W #$1185                         ;8590B6|A98511  |      ;
                       STA.L $7E2040,X                      ;8590B9|9F40207E|7E2040;
                       LDA.W #$119A                         ;8590BD|A99A11  |      ;
                       STA.L $7E2042,X                      ;8590C0|9F42207E|7E2042;
                       RTS                                  ;8590C4|60      |      ;
 
          CODE_8590C5:
                       TYX                                  ;8590C5|BB      |      ;
                       LDA.W #$1189                         ;8590C6|A98911  |      ;
                       STA.L $7E2000,X                      ;8590C9|9F00207E|7E2000;
                       LDA.W #$1188                         ;8590CD|A98811  |      ;
                       STA.L $7E2002,X                      ;8590D0|9F02207E|7E2002;
                       LDA.W #$119B                         ;8590D4|A99B11  |      ;
                       STA.L $7E2040,X                      ;8590D7|9F40207E|7E2040;
                       LDA.W #$119A                         ;8590DB|A99A11  |      ;
                       STA.L $7E2042,X                      ;8590DE|9F42207E|7E2042;
                       RTS                                  ;8590E2|60      |      ;
 
          CODE_8590E3:
                       TYX                                  ;8590E3|BB      |      ;
                       LDA.W #$1189                         ;8590E4|A98911  |      ;
                       STA.L $7E2000,X                      ;8590E7|9F00207E|7E2000;
                       LDA.W #$1192                         ;8590EB|A99211  |      ;
                       STA.L $7E2002,X                      ;8590EE|9F02207E|7E2002;
                       LDA.W #$119B                         ;8590F2|A99B11  |      ;
                       STA.L $7E2040,X                      ;8590F5|9F40207E|7E2040;
                       LDA.W #$1186                         ;8590F9|A98611  |      ;
                       STA.L $7E2042,X                      ;8590FC|9F42207E|7E2042;
                       RTS                                  ;859100|60      |      ;
 
          CODE_859101:
                       TYX                                  ;859101|BB      |      ;
                       LDA.W #$1192                         ;859102|A99211  |      ;
                       STA.L $7E2000,X                      ;859105|9F00207E|7E2000;
                       LDA.W #$1188                         ;859109|A98811  |      ;
                       STA.L $7E2002,X                      ;85910C|9F02207E|7E2002;
                       LDA.W #$5186                         ;859110|A98651  |      ;
                       STA.L $7E2040,X                      ;859113|9F40207E|7E2040;
                       LDA.W #$119A                         ;859117|A99A11  |      ;
                       STA.L $7E2042,X                      ;85911A|9F42207E|7E2042;
                       RTS                                  ;85911E|60      |      ;
 
          CODE_85911F:
                       TYX                                  ;85911F|BB      |      ;
                       LDA.W #$1189                         ;859120|A98911  |      ;
                       STA.L $7E2000,X                      ;859123|9F00207E|7E2000;
                       LDA.W #$1193                         ;859127|A99311  |      ;
                       STA.L $7E2002,X                      ;85912A|9F02207E|7E2002;
                       LDA.W #$119B                         ;85912E|A99B11  |      ;
                       STA.L $7E2040,X                      ;859131|9F40207E|7E2040;
                       LDA.W #$1195                         ;859135|A99511  |      ;
                       STA.L $7E2042,X                      ;859138|9F42207E|7E2042;
                       RTS                                  ;85913C|60      |      ;
 
          CODE_85913D:
                       TYX                                  ;85913D|BB      |      ;
                       LDA.W #$1180                         ;85913E|A98011  |      ;
                       STA.L $7E2000,X                      ;859141|9F00207E|7E2000;
                       LDA.W #$118E                         ;859145|A98E11  |      ;
                       STA.L $7E2002,X                      ;859148|9F02207E|7E2002;
                       LDA.W #$1185                         ;85914C|A98511  |      ;
                       STA.L $7E2040,X                      ;85914F|9F40207E|7E2040;
                       LDA.W #$119C                         ;859153|A99C11  |      ;
                       STA.L $7E2042,X                      ;859156|9F42207E|7E2042;
                       RTS                                  ;85915A|60      |      ;
 
          CODE_85915B:
                       TYX                                  ;85915B|BB      |      ;
                       LDA.W #$118F                         ;85915C|A98F11  |      ;
                       STA.L $7E2000,X                      ;85915F|9F00207E|7E2000;
                       LDA.W #$1188                         ;859163|A98811  |      ;
                       STA.L $7E2002,X                      ;859166|9F02207E|7E2002;
                       LDA.W #$119D                         ;85916A|A99D11  |      ;
                       STA.L $7E2040,X                      ;85916D|9F40207E|7E2040;
                       LDA.W #$119A                         ;859171|A99A11  |      ;
                       STA.L $7E2042,X                      ;859174|9F42207E|7E2042;
                       RTS                                  ;859178|60      |      ;
 
          CODE_859179:
                       TYX                                  ;859179|BB      |      ;
                       LDA.W #$1189                         ;85917A|A98911  |      ;
                       STA.L $7E2000,X                      ;85917D|9F00207E|7E2000;
                       LDA.W #$118E                         ;859181|A98E11  |      ;
                       STA.L $7E2002,X                      ;859184|9F02207E|7E2002;
                       LDA.W #$119B                         ;859188|A99B11  |      ;
                       STA.L $7E2040,X                      ;85918B|9F40207E|7E2040;
                       LDA.W #$119C                         ;85918F|A99C11  |      ;
                       STA.L $7E2042,X                      ;859192|9F42207E|7E2042;
                       RTS                                  ;859196|60      |      ;
 
          CODE_859197:
                       TYX                                  ;859197|BB      |      ;
                       LDA.W #$118F                         ;859198|A98F11  |      ;
                       STA.L $7E2000,X                      ;85919B|9F00207E|7E2000;
                       LDA.W #$1193                         ;85919F|A99311  |      ;
                       STA.L $7E2002,X                      ;8591A2|9F02207E|7E2002;
                       LDA.W #$119D                         ;8591A6|A99D11  |      ;
                       STA.L $7E2040,X                      ;8591A9|9F40207E|7E2040;
                       LDA.W #$1195                         ;8591AD|A99511  |      ;
                       STA.L $7E2042,X                      ;8591B0|9F42207E|7E2042;
                       RTS                                  ;8591B4|60      |      ;
 
          CODE_8591B5:
                       TYX                                  ;8591B5|BB      |      ;
                       LDA.W #$1185                         ;8591B6|A98511  |      ;
                       STA.L $7E2000,X                      ;8591B9|9F00207E|7E2000;
                       LDA.W #$118A                         ;8591BD|A98A11  |      ;
                       STA.L $7E2002,X                      ;8591C0|9F02207E|7E2002;
                       LDA.W #$1185                         ;8591C4|A98511  |      ;
                       STA.L $7E2040,X                      ;8591C7|9F40207E|7E2040;
                       LDA.W #$119A                         ;8591CB|A99A11  |      ;
                       STA.L $7E2042,X                      ;8591CE|9F42207E|7E2042;
                       RTS                                  ;8591D2|60      |      ;
 
          CODE_8591D3:
                       TYX                                  ;8591D3|BB      |      ;
                       LDA.W #$118B                         ;8591D4|A98B11  |      ;
                       STA.L $7E2000,X                      ;8591D7|9F00207E|7E2000;
                       LDA.W #$118C                         ;8591DB|A98C11  |      ;
                       STA.L $7E2002,X                      ;8591DE|9F02207E|7E2002;
                       LDA.W #$119B                         ;8591E2|A99B11  |      ;
                       STA.L $7E2040,X                      ;8591E5|9F40207E|7E2040;
                       LDA.W #$119C                         ;8591E9|A99C11  |      ;
                       STA.L $7E2042,X                      ;8591EC|9F42207E|7E2042;
                       RTS                                  ;8591F0|60      |      ;
 
          CODE_8591F1:
                       TYX                                  ;8591F1|BB      |      ;
                       LDA.W #$118D                         ;8591F2|A98D11  |      ;
                       STA.L $7E2000,X                      ;8591F5|9F00207E|7E2000;
                       LDA.W #$1186                         ;8591F9|A98611  |      ;
                       STA.L $7E2002,X                      ;8591FC|9F02207E|7E2002;
                       LDA.W #$119D                         ;859200|A99D11  |      ;
                       STA.L $7E2040,X                      ;859203|9F40207E|7E2040;
                       LDA.W #$1196                         ;859207|A99611  |      ;
                       STA.L $7E2042,X                      ;85920A|9F42207E|7E2042;
                       RTS                                  ;85920E|60      |      ;
 
          CODE_85920F:
                       TYX                                  ;85920F|BB      |      ;
                       LDA.W #$5186                         ;859210|A98651  |      ;
                       STA.L $7E2000,X                      ;859213|9F00207E|7E2000;
                       LDA.W #$118C                         ;859217|A98C11  |      ;
                       STA.L $7E2002,X                      ;85921A|9F02207E|7E2002;
                       LDA.W #$5196                         ;85921E|A99651  |      ;
                       STA.L $7E2040,X                      ;859221|9F40207E|7E2040;
                       LDA.W #$119C                         ;859225|A99C11  |      ;
                       STA.L $7E2042,X                      ;859228|9F42207E|7E2042;
                       RTS                                  ;85922C|60      |      ;
 
          CODE_85922D:
                       TYX                                  ;85922D|BB      |      ;
                       LDA.W #$118D                         ;85922E|A98D11  |      ;
                       STA.L $7E2000,X                      ;859231|9F00207E|7E2000;
                       LDA.W #$118A                         ;859235|A98A11  |      ;
                       STA.L $7E2002,X                      ;859238|9F02207E|7E2002;
                       LDA.W #$119D                         ;85923C|A99D11  |      ;
                       STA.L $7E2040,X                      ;85923F|9F40207E|7E2040;
                       LDA.W #$119A                         ;859243|A99A11  |      ;
                       STA.L $7E2042,X                      ;859246|9F42207E|7E2042;
                       RTS                                  ;85924A|60      |      ;
 
          CODE_85924B:
                       TYX                                  ;85924B|BB      |      ;
                       LDA.W #$118B                         ;85924C|A98B11  |      ;
                       STA.L $7E2000,X                      ;85924F|9F00207E|7E2000;
                       LDA.W #$1195                         ;859253|A99511  |      ;
                       STA.L $7E2002,X                      ;859256|9F02207E|7E2002;
                       LDA.W #$119B                         ;85925A|A99B11  |      ;
                       STA.L $7E2040,X                      ;85925D|9F40207E|7E2040;
                       LDA.W #$1195                         ;859261|A99511  |      ;
                       STA.L $7E2042,X                      ;859264|9F42207E|7E2042;
                       RTS                                  ;859268|60      |      ;
 
          CODE_859269:
                       TYX                                  ;859269|BB      |      ;
                       LDA.W #$1185                         ;85926A|A98511  |      ;
                       STA.L $7E2000,X                      ;85926D|9F00207E|7E2000;
                       LDA.W #$118C                         ;859271|A98C11  |      ;
                       STA.L $7E2002,X                      ;859274|9F02207E|7E2002;
                       LDA.W #$1190                         ;859278|A99011  |      ;
                       STA.L $7E2040,X                      ;85927B|9F40207E|7E2040;
                       LDA.W #$119E                         ;85927F|A99E11  |      ;
                       STA.L $7E2042,X                      ;859282|9F42207E|7E2042;
                       RTS                                  ;859286|60      |      ;
 
          CODE_859287:
                       TYX                                  ;859287|BB      |      ;
                       LDA.W #$118D                         ;859288|A98D11  |      ;
                       STA.L $7E2000,X                      ;85928B|9F00207E|7E2000;
                       LDA.W #$118A                         ;85928F|A98A11  |      ;
                       STA.L $7E2002,X                      ;859292|9F02207E|7E2002;
                       LDA.W #$119F                         ;859296|A99F11  |      ;
                       STA.L $7E2040,X                      ;859299|9F40207E|7E2040;
                       LDA.W #$1198                         ;85929D|A99811  |      ;
                       STA.L $7E2042,X                      ;8592A0|9F42207E|7E2042;
                       RTS                                  ;8592A4|60      |      ;
 
          CODE_8592A5:
                       TYX                                  ;8592A5|BB      |      ;
                       LDA.W #$118B                         ;8592A6|A98B11  |      ;
                       STA.L $7E2000,X                      ;8592A9|9F00207E|7E2000;
                       LDA.W #$118C                         ;8592AD|A98C11  |      ;
                       STA.L $7E2002,X                      ;8592B0|9F02207E|7E2002;
                       LDA.W #$1199                         ;8592B4|A99911  |      ;
                       STA.L $7E2040,X                      ;8592B7|9F40207E|7E2040;
                       LDA.W #$119E                         ;8592BB|A99E11  |      ;
                       STA.L $7E2042,X                      ;8592BE|9F42207E|7E2042;
                       RTS                                  ;8592C2|60      |      ;
 
          CODE_8592C3:
                       TYX                                  ;8592C3|BB      |      ;
                       LDA.W #$118D                         ;8592C4|A98D11  |      ;
                       STA.L $7E2000,X                      ;8592C7|9F00207E|7E2000;
                       LDA.W #$1195                         ;8592CB|A99511  |      ;
                       STA.L $7E2002,X                      ;8592CE|9F02207E|7E2002;
                       LDA.W #$119F                         ;8592D2|A99F11  |      ;
                       STA.L $7E2040,X                      ;8592D5|9F40207E|7E2040;
                       LDA.W #$1194                         ;8592D9|A99411  |      ;
                       STA.L $7E2042,X                      ;8592DC|9F42207E|7E2042;
                       RTS                                  ;8592E0|60      |      ;
 
          CODE_8592E1:
                       TYX                                  ;8592E1|BB      |      ;
                       LDA.W #$118B                         ;8592E2|A98B11  |      ;
                       STA.L $7E2000,X                      ;8592E5|9F00207E|7E2000;
                       LDA.W #$1003                         ;8592E9|A90310  |      ;
                       STA.L $7E2002,X                      ;8592EC|9F02207E|7E2002;
                       LDA.W #$119B                         ;8592F0|A99B11  |      ;
                       STA.L $7E2040,X                      ;8592F3|9F40207E|7E2040;
                       LDA.W #$1186                         ;8592F7|A98611  |      ;
                       STA.L $7E2042,X                      ;8592FA|9F42207E|7E2042;
                       RTS                                  ;8592FE|60      |      ;
 
          CODE_8592FF:
                       TYX                                  ;8592FF|BB      |      ;
                       LDA.W #$1003                         ;859300|A90310  |      ;
                       STA.L $7E2000,X                      ;859303|9F00207E|7E2000;
                       LDA.W #$118A                         ;859307|A98A11  |      ;
                       STA.L $7E2002,X                      ;85930A|9F02207E|7E2002;
                       LDA.W #$5186                         ;85930E|A98651  |      ;
                       STA.L $7E2040,X                      ;859311|9F40207E|7E2040;
                       LDA.W #$119A                         ;859315|A99A11  |      ;
                       STA.L $7E2042,X                      ;859318|9F42207E|7E2042;
                       RTS                                  ;85931C|60      |      ;
 
          CODE_85931D:
                       TYX                                  ;85931D|BB      |      ;
                       LDA.W #$118D                         ;85931E|A98D11  |      ;
                       STA.L $7E2000,X                      ;859321|9F00207E|7E2000;
                       LDA.W #$1196                         ;859325|A99611  |      ;
                       STA.L $7E2002,X                      ;859328|9F02207E|7E2002;
                       LDA.W #$119D                         ;85932C|A99D11  |      ;
                       STA.L $7E2040,X                      ;85932F|9F40207E|7E2040;
                       LDA.W #$1003                         ;859333|A90310  |      ;
                       STA.L $7E2042,X                      ;859336|9F42207E|7E2042;
                       RTS                                  ;85933A|60      |      ;
 
          CODE_85933B:
                       TYX                                  ;85933B|BB      |      ;
                       LDA.W #$5196                         ;85933C|A99651  |      ;
                       STA.L $7E2000,X                      ;85933F|9F00207E|7E2000;
                       LDA.W #$118C                         ;859343|A98C11  |      ;
                       STA.L $7E2002,X                      ;859346|9F02207E|7E2002;
                       LDA.W #$1003                         ;85934A|A90310  |      ;
                       STA.L $7E2040,X                      ;85934D|9F40207E|7E2040;
                       LDA.W #$119C                         ;859351|A99C11  |      ;
                       STA.L $7E2042,X                      ;859354|9F42207E|7E2042;
                       RTS                                  ;859358|60      |      ;
 
          CODE_859359:
                       TYX                                  ;859359|BB      |      ;
                       LDA.W #$1185                         ;85935A|A98511  |      ;
                       STA.L $7E2000,X                      ;85935D|9F00207E|7E2000;
                       LDA.W #$118C                         ;859361|A98C11  |      ;
                       STA.L $7E2002,X                      ;859364|9F02207E|7E2002;
                       LDA.W #$1185                         ;859368|A98511  |      ;
                       STA.L $7E2040,X                      ;85936B|9F40207E|7E2040;
                       LDA.W #$119C                         ;85936F|A99C11  |      ;
                       STA.L $7E2042,X                      ;859372|9F42207E|7E2042;
                       RTS                                  ;859376|60      |      ;
 
          CODE_859377:
                       TYX                                  ;859377|BB      |      ;
                       LDA.W #$118D                         ;859378|A98D11  |      ;
                       STA.L $7E2000,X                      ;85937B|9F00207E|7E2000;
                       LDA.W #$1195                         ;85937F|A99511  |      ;
                       STA.L $7E2002,X                      ;859382|9F02207E|7E2002;
                       LDA.W #$119D                         ;859386|A99D11  |      ;
                       STA.L $7E2040,X                      ;859389|9F40207E|7E2040;
                       LDA.W #$1195                         ;85938D|A99511  |      ;
                       STA.L $7E2042,X                      ;859390|9F42207E|7E2042;
                       RTS                                  ;859394|60      |      ;
 
          CODE_859395:
                       TYX                                  ;859395|BB      |      ;
                       LDA.W #$0D81                         ;859396|A9810D  |      ;
                       STA.L $7E2000,X                      ;859399|9F00207E|7E2000;
                       LDA.W #$0D87                         ;85939D|A9870D  |      ;
                       STA.L $7E2002,X                      ;8593A0|9F02207E|7E2002;
                       LDA.W #$0D83                         ;8593A4|A9830D  |      ;
                       STA.L $7E2040,X                      ;8593A7|9F40207E|7E2040;
                       LDA.W #$0D97                         ;8593AB|A9970D  |      ;
                       STA.L $7E2042,X                      ;8593AE|9F42207E|7E2042;
                       RTS                                  ;8593B2|60      |      ;
 
          CODE_8593B3:
                       TYX                                  ;8593B3|BB      |      ;
                       LDA.W #$0D80                         ;8593B4|A9800D  |      ;
                       STA.L $7E2000,X                      ;8593B7|9F00207E|7E2000;
                       LDA.W #$0D88                         ;8593BB|A9880D  |      ;
                       STA.L $7E2002,X                      ;8593BE|9F02207E|7E2002;
                       LDA.W #$0D90                         ;8593C2|A9900D  |      ;
                       STA.L $7E2040,X                      ;8593C5|9F40207E|7E2040;
                       LDA.W #$0D98                         ;8593C9|A9980D  |      ;
                       STA.L $7E2042,X                      ;8593CC|9F42207E|7E2042;
                       RTS                                  ;8593D0|60      |      ;
 
          CODE_8593D1:
                       TYX                                  ;8593D1|BB      |      ;
                       LDA.W #$4D82                         ;8593D2|A9824D  |      ;
                       STA.L $7E2000,X                      ;8593D5|9F00207E|7E2000;
                       LDA.W #$0D82                         ;8593D9|A9820D  |      ;
                       STA.L $7E2002,X                      ;8593DC|9F02207E|7E2002;
                       LDA.W #$4D84                         ;8593E0|A9844D  |      ;
                       STA.L $7E2040,X                      ;8593E3|9F40207E|7E2040;
                       LDA.W #$0D84                         ;8593E7|A9840D  |      ;
                       STA.L $7E2042,X                      ;8593EA|9F42207E|7E2042;
                       RTS                                  ;8593EE|60      |      ;
 
          CODE_8593EF:
                       TYX                                  ;8593EF|BB      |      ;
                       LDA.W #$0D89                         ;8593F0|A9890D  |      ;
                       STA.L $7E2000,X                      ;8593F3|9F00207E|7E2000;
                       LDA.W #$0D93                         ;8593F7|A9930D  |      ;
                       STA.L $7E2002,X                      ;8593FA|9F02207E|7E2002;
                       LDA.W #$0D99                         ;8593FE|A9990D  |      ;
                       STA.L $7E2040,X                      ;859401|9F40207E|7E2040;
                       LDA.W #$0D94                         ;859405|A9940D  |      ;
                       STA.L $7E2042,X                      ;859408|9F42207E|7E2042;
                       RTS                                  ;85940C|60      |      ;
 
          CODE_85940D:
                       TYX                                  ;85940D|BB      |      ;
                       LDA.W #$0D89                         ;85940E|A9890D  |      ;
                       STA.L $7E2000,X                      ;859411|9F00207E|7E2000;
                       LDA.W #$4D82                         ;859415|A9824D  |      ;
                       STA.L $7E2002,X                      ;859418|9F02207E|7E2002;
                       LDA.W #$0D99                         ;85941C|A9990D  |      ;
                       STA.L $7E2040,X                      ;85941F|9F40207E|7E2040;
                       LDA.W #$4D84                         ;859423|A9844D  |      ;
                       STA.L $7E2042,X                      ;859426|9F42207E|7E2042;
                       RTS                                  ;85942A|60      |      ;
 
          CODE_85942B:
                       TYX                                  ;85942B|BB      |      ;
                       LDA.W #$0D82                         ;85942C|A9820D  |      ;
                       STA.L $7E2000,X                      ;85942F|9F00207E|7E2000;
                       LDA.W #$0D88                         ;859433|A9880D  |      ;
                       STA.L $7E2002,X                      ;859436|9F02207E|7E2002;
                       LDA.W #$0D84                         ;85943A|A9840D  |      ;
                       STA.L $7E2040,X                      ;85943D|9F40207E|7E2040;
                       LDA.W #$0D98                         ;859441|A9980D  |      ;
                       STA.L $7E2042,X                      ;859444|9F42207E|7E2042;
                       RTS                                  ;859448|60      |      ;
 
          CODE_859449:
                       TYX                                  ;859449|BB      |      ;
                       LDA.W #$0D89                         ;85944A|A9890D  |      ;
                       STA.L $7E2000,X                      ;85944D|9F00207E|7E2000;
                       LDA.W #$0D88                         ;859451|A9880D  |      ;
                       STA.L $7E2002,X                      ;859454|9F02207E|7E2002;
                       LDA.W #$0D99                         ;859458|A9990D  |      ;
                       STA.L $7E2040,X                      ;85945B|9F40207E|7E2040;
                       LDA.W #$0D98                         ;85945F|A9980D  |      ;
                       STA.L $7E2042,X                      ;859462|9F42207E|7E2042;
                       RTS                                  ;859466|60      |      ;
 
          CODE_859467:
                       TYX                                  ;859467|BB      |      ;
                       LDA.W #$0D85                         ;859468|A9850D  |      ;
                       STA.L $7E2000,X                      ;85946B|9F00207E|7E2000;
                       LDA.W #$0D8A                         ;85946F|A98A0D  |      ;
                       STA.L $7E2002,X                      ;859472|9F02207E|7E2002;
                       LDA.W #$0D90                         ;859476|A9900D  |      ;
                       STA.L $7E2040,X                      ;859479|9F40207E|7E2040;
                       LDA.W #$0D98                         ;85947D|A9980D  |      ;
                       STA.L $7E2042,X                      ;859480|9F42207E|7E2042;
                       RTS                                  ;859484|60      |      ;
 
          CODE_859485:
                       TYX                                  ;859485|BB      |      ;
                       LDA.W #$0D8B                         ;859486|A98B0D  |      ;
                       STA.L $7E2000,X                      ;859489|9F00207E|7E2000;
                       LDA.W #$0D8A                         ;85948D|A98A0D  |      ;
                       STA.L $7E2002,X                      ;859490|9F02207E|7E2002;
                       LDA.W #$0D99                         ;859494|A9990D  |      ;
                       STA.L $7E2040,X                      ;859497|9F40207E|7E2040;
                       LDA.W #$0D98                         ;85949B|A9980D  |      ;
                       STA.L $7E2042,X                      ;85949E|9F42207E|7E2042;
                       RTS                                  ;8594A2|60      |      ;
 
          CODE_8594A3:
                       TYX                                  ;8594A3|BB      |      ;
                       LDA.W #$0D8B                         ;8594A4|A98B0D  |      ;
                       STA.L $7E2000,X                      ;8594A7|9F00207E|7E2000;
                       LDA.W #$0D96                         ;8594AB|A9960D  |      ;
                       STA.L $7E2002,X                      ;8594AE|9F02207E|7E2002;
                       LDA.W #$0D99                         ;8594B2|A9990D  |      ;
                       STA.L $7E2040,X                      ;8594B5|9F40207E|7E2040;
                       LDA.W #$0D91                         ;8594B9|A9910D  |      ;
                       STA.L $7E2042,X                      ;8594BC|9F42207E|7E2042;
                       RTS                                  ;8594C0|60      |      ;
 
          CODE_8594C1:
                       TYX                                  ;8594C1|BB      |      ;
                       LDA.W #$4D96                         ;8594C2|A9964D  |      ;
                       STA.L $7E2000,X                      ;8594C5|9F00207E|7E2000;
                       LDA.W #$0D8A                         ;8594C9|A98A0D  |      ;
                       STA.L $7E2002,X                      ;8594CC|9F02207E|7E2002;
                       LDA.W #$0D91                         ;8594D0|A9910D  |      ;
                       STA.L $7E2040,X                      ;8594D3|9F40207E|7E2040;
                       LDA.W #$0D98                         ;8594D7|A9980D  |      ;
                       STA.L $7E2042,X                      ;8594DA|9F42207E|7E2042;
                       RTS                                  ;8594DE|60      |      ;
 
          CODE_8594DF:
                       TYX                                  ;8594DF|BB      |      ;
                       LDA.W #$0D8B                         ;8594E0|A98B0D  |      ;
                       STA.L $7E2000,X                      ;8594E3|9F00207E|7E2000;
                       LDA.W #$0D95                         ;8594E7|A9950D  |      ;
                       STA.L $7E2002,X                      ;8594EA|9F02207E|7E2002;
                       LDA.W #$0D99                         ;8594EE|A9990D  |      ;
                       STA.L $7E2040,X                      ;8594F1|9F40207E|7E2040;
                       LDA.W #$0D94                         ;8594F5|A9940D  |      ;
                       STA.L $7E2042,X                      ;8594F8|9F42207E|7E2042;
                       RTS                                  ;8594FC|60      |      ;
 
          CODE_8594FD:
                       TYX                                  ;8594FD|BB      |      ;
                       LDA.W #$0D80                         ;8594FE|A9800D  |      ;
                       STA.L $7E2000,X                      ;859501|9F00207E|7E2000;
                       LDA.W #$0D88                         ;859505|A9880D  |      ;
                       STA.L $7E2002,X                      ;859508|9F02207E|7E2002;
                       LDA.W #$0D85                         ;85950C|A9850D  |      ;
                       STA.L $7E2040,X                      ;85950F|9F40207E|7E2040;
                       LDA.W #$0D9A                         ;859513|A99A0D  |      ;
                       STA.L $7E2042,X                      ;859516|9F42207E|7E2042;
                       RTS                                  ;85951A|60      |      ;
 
          CODE_85951B:
                       TYX                                  ;85951B|BB      |      ;
                       LDA.W #$0D89                         ;85951C|A9890D  |      ;
                       STA.L $7E2000,X                      ;85951F|9F00207E|7E2000;
                       LDA.W #$0D88                         ;859523|A9880D  |      ;
                       STA.L $7E2002,X                      ;859526|9F02207E|7E2002;
                       LDA.W #$0D9B                         ;85952A|A99B0D  |      ;
                       STA.L $7E2040,X                      ;85952D|9F40207E|7E2040;
                       LDA.W #$0D9A                         ;859531|A99A0D  |      ;
                       STA.L $7E2042,X                      ;859534|9F42207E|7E2042;
                       RTS                                  ;859538|60      |      ;
 
          CODE_859539:
                       TYX                                  ;859539|BB      |      ;
                       LDA.W #$0D89                         ;85953A|A9890D  |      ;
                       STA.L $7E2000,X                      ;85953D|9F00207E|7E2000;
                       LDA.W #$0D92                         ;859541|A9920D  |      ;
                       STA.L $7E2002,X                      ;859544|9F02207E|7E2002;
                       LDA.W #$0D9B                         ;859548|A99B0D  |      ;
                       STA.L $7E2040,X                      ;85954B|9F40207E|7E2040;
                       LDA.W #$0D86                         ;85954F|A9860D  |      ;
                       STA.L $7E2042,X                      ;859552|9F42207E|7E2042;
                       RTS                                  ;859556|60      |      ;
 
          CODE_859557:
                       TYX                                  ;859557|BB      |      ;
                       LDA.W #$0D92                         ;859558|A9920D  |      ;
                       STA.L $7E2000,X                      ;85955B|9F00207E|7E2000;
                       LDA.W #$0D88                         ;85955F|A9880D  |      ;
                       STA.L $7E2002,X                      ;859562|9F02207E|7E2002;
                       LDA.W #$4D86                         ;859566|A9864D  |      ;
                       STA.L $7E2040,X                      ;859569|9F40207E|7E2040;
                       LDA.W #$0D9A                         ;85956D|A99A0D  |      ;
                       STA.L $7E2042,X                      ;859570|9F42207E|7E2042;
                       RTS                                  ;859574|60      |      ;
 
          CODE_859575:
                       TYX                                  ;859575|BB      |      ;
                       LDA.W #$0D89                         ;859576|A9890D  |      ;
                       STA.L $7E2000,X                      ;859579|9F00207E|7E2000;
                       LDA.W #$0D93                         ;85957D|A9930D  |      ;
                       STA.L $7E2002,X                      ;859580|9F02207E|7E2002;
                       LDA.W #$0D9B                         ;859584|A99B0D  |      ;
                       STA.L $7E2040,X                      ;859587|9F40207E|7E2040;
                       LDA.W #$0D95                         ;85958B|A9950D  |      ;
                       STA.L $7E2042,X                      ;85958E|9F42207E|7E2042;
                       RTS                                  ;859592|60      |      ;
 
          CODE_859593:
                       TYX                                  ;859593|BB      |      ;
                       LDA.W #$0D80                         ;859594|A9800D  |      ;
                       STA.L $7E2000,X                      ;859597|9F00207E|7E2000;
                       LDA.W #$0D8E                         ;85959B|A98E0D  |      ;
                       STA.L $7E2002,X                      ;85959E|9F02207E|7E2002;
                       LDA.W #$0D85                         ;8595A2|A9850D  |      ;
                       STA.L $7E2040,X                      ;8595A5|9F40207E|7E2040;
                       LDA.W #$0D9C                         ;8595A9|A99C0D  |      ;
                       STA.L $7E2042,X                      ;8595AC|9F42207E|7E2042;
                       RTS                                  ;8595B0|60      |      ;
 
          CODE_8595B1:
                       TYX                                  ;8595B1|BB      |      ;
                       LDA.W #$0D8F                         ;8595B2|A98F0D  |      ;
                       STA.L $7E2000,X                      ;8595B5|9F00207E|7E2000;
                       LDA.W #$0D88                         ;8595B9|A9880D  |      ;
                       STA.L $7E2002,X                      ;8595BC|9F02207E|7E2002;
                       LDA.W #$0D9D                         ;8595C0|A99D0D  |      ;
                       STA.L $7E2040,X                      ;8595C3|9F40207E|7E2040;
                       LDA.W #$0D9A                         ;8595C7|A99A0D  |      ;
                       STA.L $7E2042,X                      ;8595CA|9F42207E|7E2042;
                       RTS                                  ;8595CE|60      |      ;
 
          CODE_8595CF:
                       TYX                                  ;8595CF|BB      |      ;
                       LDA.W #$0D89                         ;8595D0|A9890D  |      ;
                       STA.L $7E2000,X                      ;8595D3|9F00207E|7E2000;
                       LDA.W #$0D8E                         ;8595D7|A98E0D  |      ;
                       STA.L $7E2002,X                      ;8595DA|9F02207E|7E2002;
                       LDA.W #$0D9B                         ;8595DE|A99B0D  |      ;
                       STA.L $7E2040,X                      ;8595E1|9F40207E|7E2040;
                       LDA.W #$0D9C                         ;8595E5|A99C0D  |      ;
                       STA.L $7E2042,X                      ;8595E8|9F42207E|7E2042;
                       RTS                                  ;8595EC|60      |      ;
 
          CODE_8595ED:
                       TYX                                  ;8595ED|BB      |      ;
                       LDA.W #$0D8F                         ;8595EE|A98F0D  |      ;
                       STA.L $7E2000,X                      ;8595F1|9F00207E|7E2000;
                       LDA.W #$0D93                         ;8595F5|A9930D  |      ;
                       STA.L $7E2002,X                      ;8595F8|9F02207E|7E2002;
                       LDA.W #$0D9D                         ;8595FC|A99D0D  |      ;
                       STA.L $7E2040,X                      ;8595FF|9F40207E|7E2040;
                       LDA.W #$0D95                         ;859603|A9950D  |      ;
                       STA.L $7E2042,X                      ;859606|9F42207E|7E2042;
                       RTS                                  ;85960A|60      |      ;
 
          CODE_85960B:
                       TYX                                  ;85960B|BB      |      ;
                       LDA.W #$0D85                         ;85960C|A9850D  |      ;
                       STA.L $7E2000,X                      ;85960F|9F00207E|7E2000;
                       LDA.W #$0D8A                         ;859613|A98A0D  |      ;
                       STA.L $7E2002,X                      ;859616|9F02207E|7E2002;
                       LDA.W #$0D85                         ;85961A|A9850D  |      ;
                       STA.L $7E2040,X                      ;85961D|9F40207E|7E2040;
                       LDA.W #$0D9A                         ;859621|A99A0D  |      ;
                       STA.L $7E2042,X                      ;859624|9F42207E|7E2042;
                       RTS                                  ;859628|60      |      ;
 
          CODE_859629:
                       TYX                                  ;859629|BB      |      ;
                       LDA.W #$0D8B                         ;85962A|A98B0D  |      ;
                       STA.L $7E2000,X                      ;85962D|9F00207E|7E2000;
                       LDA.W #$0D8C                         ;859631|A98C0D  |      ;
                       STA.L $7E2002,X                      ;859634|9F02207E|7E2002;
                       LDA.W #$0D9B                         ;859638|A99B0D  |      ;
                       STA.L $7E2040,X                      ;85963B|9F40207E|7E2040;
                       LDA.W #$0D9C                         ;85963F|A99C0D  |      ;
                       STA.L $7E2042,X                      ;859642|9F42207E|7E2042;
                       RTS                                  ;859646|60      |      ;
 
          CODE_859647:
                       TYX                                  ;859647|BB      |      ;
                       LDA.W #$0D8D                         ;859648|A98D0D  |      ;
                       STA.L $7E2000,X                      ;85964B|9F00207E|7E2000;
                       LDA.W #$0D86                         ;85964F|A9860D  |      ;
                       STA.L $7E2002,X                      ;859652|9F02207E|7E2002;
                       LDA.W #$0D9D                         ;859656|A99D0D  |      ;
                       STA.L $7E2040,X                      ;859659|9F40207E|7E2040;
                       LDA.W #$0D96                         ;85965D|A9960D  |      ;
                       STA.L $7E2042,X                      ;859660|9F42207E|7E2042;
                       RTS                                  ;859664|60      |      ;
 
          CODE_859665:
                       TYX                                  ;859665|BB      |      ;
                       LDA.W #$4D86                         ;859666|A9864D  |      ;
                       STA.L $7E2000,X                      ;859669|9F00207E|7E2000;
                       LDA.W #$0D8C                         ;85966D|A98C0D  |      ;
                       STA.L $7E2002,X                      ;859670|9F02207E|7E2002;
                       LDA.W #$4D96                         ;859674|A9964D  |      ;
                       STA.L $7E2040,X                      ;859677|9F40207E|7E2040;
                       LDA.W #$0D9C                         ;85967B|A99C0D  |      ;
                       STA.L $7E2042,X                      ;85967E|9F42207E|7E2042;
                       RTS                                  ;859682|60      |      ;
 
          CODE_859683:
                       TYX                                  ;859683|BB      |      ;
                       LDA.W #$0D8D                         ;859684|A98D0D  |      ;
                       STA.L $7E2000,X                      ;859687|9F00207E|7E2000;
                       LDA.W #$0D8A                         ;85968B|A98A0D  |      ;
                       STA.L $7E2002,X                      ;85968E|9F02207E|7E2002;
                       LDA.W #$0D9D                         ;859692|A99D0D  |      ;
                       STA.L $7E2040,X                      ;859695|9F40207E|7E2040;
                       LDA.W #$0D9A                         ;859699|A99A0D  |      ;
                       STA.L $7E2042,X                      ;85969C|9F42207E|7E2042;
                       RTS                                  ;8596A0|60      |      ;
 
          CODE_8596A1:
                       TYX                                  ;8596A1|BB      |      ;
                       LDA.W #$0D8B                         ;8596A2|A98B0D  |      ;
                       STA.L $7E2000,X                      ;8596A5|9F00207E|7E2000;
                       LDA.W #$0D95                         ;8596A9|A9950D  |      ;
                       STA.L $7E2002,X                      ;8596AC|9F02207E|7E2002;
                       LDA.W #$0D9B                         ;8596B0|A99B0D  |      ;
                       STA.L $7E2040,X                      ;8596B3|9F40207E|7E2040;
                       LDA.W #$0D95                         ;8596B7|A9950D  |      ;
                       STA.L $7E2042,X                      ;8596BA|9F42207E|7E2042;
                       RTS                                  ;8596BE|60      |      ;
 
          CODE_8596BF:
                       TYX                                  ;8596BF|BB      |      ;
                       LDA.W #$0D85                         ;8596C0|A9850D  |      ;
                       STA.L $7E2000,X                      ;8596C3|9F00207E|7E2000;
                       LDA.W #$0D8C                         ;8596C7|A98C0D  |      ;
                       STA.L $7E2002,X                      ;8596CA|9F02207E|7E2002;
                       LDA.W #$0D90                         ;8596CE|A9900D  |      ;
                       STA.L $7E2040,X                      ;8596D1|9F40207E|7E2040;
                       LDA.W #$0D9E                         ;8596D5|A99E0D  |      ;
                       STA.L $7E2042,X                      ;8596D8|9F42207E|7E2042;
                       RTS                                  ;8596DC|60      |      ;
 
          CODE_8596DD:
                       TYX                                  ;8596DD|BB      |      ;
                       LDA.W #$0D8D                         ;8596DE|A98D0D  |      ;
                       STA.L $7E2000,X                      ;8596E1|9F00207E|7E2000;
                       LDA.W #$0D8A                         ;8596E5|A98A0D  |      ;
                       STA.L $7E2002,X                      ;8596E8|9F02207E|7E2002;
                       LDA.W #$0D9F                         ;8596EC|A99F0D  |      ;
                       STA.L $7E2040,X                      ;8596EF|9F40207E|7E2040;
                       LDA.W #$0D98                         ;8596F3|A9980D  |      ;
                       STA.L $7E2042,X                      ;8596F6|9F42207E|7E2042;
                       RTS                                  ;8596FA|60      |      ;
 
          CODE_8596FB:
                       TYX                                  ;8596FB|BB      |      ;
                       LDA.W #$0D8B                         ;8596FC|A98B0D  |      ;
                       STA.L $7E2000,X                      ;8596FF|9F00207E|7E2000;
                       LDA.W #$0D8C                         ;859703|A98C0D  |      ;
                       STA.L $7E2002,X                      ;859706|9F02207E|7E2002;
                       LDA.W #$0D99                         ;85970A|A9990D  |      ;
                       STA.L $7E2040,X                      ;85970D|9F40207E|7E2040;
                       LDA.W #$0D9E                         ;859711|A99E0D  |      ;
                       STA.L $7E2042,X                      ;859714|9F42207E|7E2042;
                       RTS                                  ;859718|60      |      ;
 
          CODE_859719:
                       TYX                                  ;859719|BB      |      ;
                       LDA.W #$0D8D                         ;85971A|A98D0D  |      ;
                       STA.L $7E2000,X                      ;85971D|9F00207E|7E2000;
                       LDA.W #$0D95                         ;859721|A9950D  |      ;
                       STA.L $7E2002,X                      ;859724|9F02207E|7E2002;
                       LDA.W #$0D9F                         ;859728|A99F0D  |      ;
                       STA.L $7E2040,X                      ;85972B|9F40207E|7E2040;
                       LDA.W #$0D94                         ;85972F|A9940D  |      ;
                       STA.L $7E2042,X                      ;859732|9F42207E|7E2042;
                       RTS                                  ;859736|60      |      ;
 
          CODE_859737:
                       TYX                                  ;859737|BB      |      ;
                       LDA.W #$0D8B                         ;859738|A98B0D  |      ;
                       STA.L $7E2000,X                      ;85973B|9F00207E|7E2000;
                       LDA.W #$0C03                         ;85973F|A9030C  |      ;
                       STA.L $7E2002,X                      ;859742|9F02207E|7E2002;
                       LDA.W #$0D9B                         ;859746|A99B0D  |      ;
                       STA.L $7E2040,X                      ;859749|9F40207E|7E2040;
                       LDA.W #$0D86                         ;85974D|A9860D  |      ;
                       STA.L $7E2042,X                      ;859750|9F42207E|7E2042;
                       RTS                                  ;859754|60      |      ;
 
          CODE_859755:
                       TYX                                  ;859755|BB      |      ;
                       LDA.W #$0C03                         ;859756|A9030C  |      ;
                       STA.L $7E2000,X                      ;859759|9F00207E|7E2000;
                       LDA.W #$0D8A                         ;85975D|A98A0D  |      ;
                       STA.L $7E2002,X                      ;859760|9F02207E|7E2002;
                       LDA.W #$4D86                         ;859764|A9864D  |      ;
                       STA.L $7E2040,X                      ;859767|9F40207E|7E2040;
                       LDA.W #$0D9A                         ;85976B|A99A0D  |      ;
                       STA.L $7E2042,X                      ;85976E|9F42207E|7E2042;
                       RTS                                  ;859772|60      |      ;
 
          CODE_859773:
                       TYX                                  ;859773|BB      |      ;
                       LDA.W #$0D8D                         ;859774|A98D0D  |      ;
                       STA.L $7E2000,X                      ;859777|9F00207E|7E2000;
                       LDA.W #$0D96                         ;85977B|A9960D  |      ;
                       STA.L $7E2002,X                      ;85977E|9F02207E|7E2002;
                       LDA.W #$0D9D                         ;859782|A99D0D  |      ;
                       STA.L $7E2040,X                      ;859785|9F40207E|7E2040;
                       LDA.W #$0C03                         ;859789|A9030C  |      ;
                       STA.L $7E2042,X                      ;85978C|9F42207E|7E2042;
                       RTS                                  ;859790|60      |      ;
 
          CODE_859791:
                       TYX                                  ;859791|BB      |      ;
                       LDA.W #$4D96                         ;859792|A9964D  |      ;
                       STA.L $7E2000,X                      ;859795|9F00207E|7E2000;
                       LDA.W #$0D8C                         ;859799|A98C0D  |      ;
                       STA.L $7E2002,X                      ;85979C|9F02207E|7E2002;
                       LDA.W #$0C03                         ;8597A0|A9030C  |      ;
                       STA.L $7E2040,X                      ;8597A3|9F40207E|7E2040;
                       LDA.W #$0D9C                         ;8597A7|A99C0D  |      ;
                       STA.L $7E2042,X                      ;8597AA|9F42207E|7E2042;
                       RTS                                  ;8597AE|60      |      ;
 
          CODE_8597AF:
                       TYX                                  ;8597AF|BB      |      ;
                       LDA.W #$0D85                         ;8597B0|A9850D  |      ;
                       STA.L $7E2000,X                      ;8597B3|9F00207E|7E2000;
                       LDA.W #$0D8C                         ;8597B7|A98C0D  |      ;
                       STA.L $7E2002,X                      ;8597BA|9F02207E|7E2002;
                       LDA.W #$0D85                         ;8597BE|A9850D  |      ;
                       STA.L $7E2040,X                      ;8597C1|9F40207E|7E2040;
                       LDA.W #$0D9C                         ;8597C5|A99C0D  |      ;
                       STA.L $7E2042,X                      ;8597C8|9F42207E|7E2042;
                       RTS                                  ;8597CC|60      |      ;
 
          CODE_8597CD:
                       TYX                                  ;8597CD|BB      |      ;
                       LDA.W #$0D8D                         ;8597CE|A98D0D  |      ;
                       STA.L $7E2000,X                      ;8597D1|9F00207E|7E2000;
                       LDA.W #$0D95                         ;8597D5|A9950D  |      ;
                       STA.L $7E2002,X                      ;8597D8|9F02207E|7E2002;
                       LDA.W #$0D9D                         ;8597DC|A99D0D  |      ;
                       STA.L $7E2040,X                      ;8597DF|9F40207E|7E2040;
                       LDA.W #$0D95                         ;8597E3|A9950D  |      ;
                       STA.L $7E2042,X                      ;8597E6|9F42207E|7E2042;
                       RTS                                  ;8597EA|60      |      ;
 
          CODE_8597EB:
                       TYX                                  ;8597EB|BB      |      ;
                       LDA.W #$0D6B                         ;8597EC|A96B0D  |      ;
                       STA.L $7E2000,X                      ;8597EF|9F00207E|7E2000;
                       LDA.W #$0D6C                         ;8597F3|A96C0D  |      ;
                       STA.L $7E2002,X                      ;8597F6|9F02207E|7E2002;
                       LDA.W #$0D7B                         ;8597FA|A97B0D  |      ;
                       STA.L $7E2040,X                      ;8597FD|9F40207E|7E2040;
                       LDA.W #$0D7C                         ;859801|A97C0D  |      ;
                       STA.L $7E2042,X                      ;859804|9F42207E|7E2042;
                       RTS                                  ;859808|60      |      ;
                       db $0F,$98,$0F,$99,$0F,$9A,$FF,$FF   ;859809|        |990F98;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859811|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859819|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859821|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859829|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859831|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859839|        |FFFFFF;
                       db $D6,$00,$DA,$00,$DE,$00,$E2,$00   ;859841|        |      ;
                       db $E6,$00,$EA,$00                   ;859849|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85984D|        |FFFFFF;
                       db $56,$01,$5A,$01,$5E,$01,$62,$01   ;859851|        |      ;
                       db $66,$01,$6A,$01                   ;859859|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85985D|        |FFFFFF;
                       db $D6,$01,$DA,$01,$DE,$01,$E2,$01   ;859861|        |      ;
                       db $E6,$01,$EA,$01                   ;859869|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85986D|        |FFFFFF;
                       db $56,$02,$5A,$02,$5E,$02,$62,$02   ;859871|        |      ;
                       db $66,$02,$6A,$02                   ;859879|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85987D|        |FFFFFF;
                       db $D6,$02,$DA,$02,$DE,$02,$E2,$02   ;859881|        |      ;
                       db $E6,$02,$EA,$02                   ;859889|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85988D|        |FFFFFF;
                       db $56,$03,$5A,$03,$5E,$03,$62,$03   ;859891|        |      ;
                       db $66,$03,$6A,$03                   ;859899|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85989D|        |FFFFFF;
                       db $D6,$03,$DA,$03,$DE,$03,$E2,$03   ;8598A1|        |      ;
                       db $E6,$03,$EA,$03                   ;8598A9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8598AD|        |FFFFFF;
                       db $56,$04,$5A,$04,$5E,$04,$62,$04   ;8598B1|        |      ;
                       db $66,$04,$6A,$04                   ;8598B9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8598BD|        |FFFFFF;
                       db $D6,$04,$DA,$04,$DE,$04,$E2,$04   ;8598C1|        |      ;
                       db $E6,$04,$EA,$04                   ;8598C9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8598CD|        |FFFFFF;
                       db $56,$05,$5A,$05,$5E,$05,$62,$05   ;8598D1|        |      ;
                       db $66,$05,$6A,$05                   ;8598D9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8598DD|        |FFFFFF;
                       db $D6,$05,$DA,$05,$DE,$05,$E2,$05   ;8598E1|        |      ;
                       db $E6,$05,$EA,$05                   ;8598E9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8598ED|        |FFFFFF;
                       db $56,$06,$5A,$06,$5E,$06,$62,$06   ;8598F1|        |      ;
                       db $66,$06,$6A,$06                   ;8598F9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8598FD|        |FFFFFF;
                       db $D6,$06,$DA,$06,$DE,$06,$E2,$06   ;859901|        |      ;
                       db $E6,$06,$EA,$06                   ;859909|        |      ;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;85990D|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859915|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;85991D|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859925|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;85992D|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859935|        |FFFFFF;
                       db $FF,$FF,$FF,$FF                   ;85993D|        |FFFFFF;
                       db $C2,$00,$C6,$00,$CA,$00,$CE,$00   ;859941|        |      ;
                       db $D2,$00,$D6,$00                   ;859949|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85994D|        |FFFFFF;
                       db $42,$01,$46,$01,$4A,$01,$4E,$01   ;859951|        |      ;
                       db $52,$01,$56,$01                   ;859959|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85995D|        |FFFFFF;
                       db $C2,$01,$C6,$01,$CA,$01,$CE,$01   ;859961|        |      ;
                       db $D2,$01,$D6,$01                   ;859969|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85996D|        |FFFFFF;
                       db $42,$02,$46,$02,$4A,$02,$4E,$02   ;859971|        |      ;
                       db $52,$02,$56,$02                   ;859979|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85997D|        |FFFFFF;
                       db $C2,$02,$C6,$02,$CA,$02,$CE,$02   ;859981|        |      ;
                       db $D2,$02,$D6,$02                   ;859989|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85998D|        |FFFFFF;
                       db $42,$03,$46,$03,$4A,$03,$4E,$03   ;859991|        |      ;
                       db $52,$03,$56,$03                   ;859999|        |      ;
                       db $FF,$FF,$FF,$FF                   ;85999D|        |FFFFFF;
                       db $C2,$03,$C6,$03,$CA,$03,$CE,$03   ;8599A1|        |      ;
                       db $D2,$03,$D6,$03                   ;8599A9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8599AD|        |FFFFFF;
                       db $42,$04,$46,$04,$4A,$04,$4E,$04   ;8599B1|        |      ;
                       db $52,$04,$56,$04                   ;8599B9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8599BD|        |FFFFFF;
                       db $C2,$04,$C6,$04,$CA,$04,$CE,$04   ;8599C1|        |      ;
                       db $D2,$04,$D6,$04                   ;8599C9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8599CD|        |FFFFFF;
                       db $42,$05,$46,$05,$4A,$05,$4E,$05   ;8599D1|        |      ;
                       db $52,$05,$56,$05                   ;8599D9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8599DD|        |FFFFFF;
                       db $C2,$05,$C6,$05,$CA,$05,$CE,$05   ;8599E1|        |      ;
                       db $D2,$05,$D6,$05                   ;8599E9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8599ED|        |FFFFFF;
                       db $42,$06,$46,$06,$4A,$06,$4E,$06   ;8599F1|        |      ;
                       db $52,$06,$56,$06                   ;8599F9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;8599FD|        |FFFFFF;
                       db $C2,$06,$C6,$06,$CA,$06,$CE,$06   ;859A01|        |      ;
                       db $D2,$06,$D6,$06                   ;859A09|        |      ;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859A0D|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859A15|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859A1D|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859A25|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859A2D|        |FFFFFF;
                       db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;859A35|        |FFFFFF;
                       db $FF,$FF,$FF,$FF                   ;859A3D|        |FFFFFF;
                       db $E6,$00,$EA,$00,$EE,$00,$F2,$00   ;859A41|        |      ;
                       db $F6,$00,$FA,$00                   ;859A49|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859A4D|        |FFFFFF;
                       db $66,$01,$6A,$01,$6E,$01,$72,$01   ;859A51|        |      ;
                       db $76,$01,$7A,$01                   ;859A59|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859A5D|        |FFFFFF;
                       db $E6,$01,$EA,$01,$EE,$01,$F2,$01   ;859A61|        |      ;
                       db $F6,$01,$FA,$01                   ;859A69|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859A6D|        |FFFFFF;
                       db $66,$02,$6A,$02,$6E,$02,$72,$02   ;859A71|        |      ;
                       db $76,$02,$7A,$02                   ;859A79|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859A7D|        |FFFFFF;
                       db $E6,$02,$EA,$02,$EE,$02,$F2,$02   ;859A81|        |      ;
                       db $F6,$02,$FA,$02                   ;859A89|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859A8D|        |FFFFFF;
                       db $66,$03,$6A,$03,$6E,$03,$72,$03   ;859A91|        |      ;
                       db $76,$03,$7A,$03                   ;859A99|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859A9D|        |FFFFFF;
                       db $E6,$03,$EA,$03,$EE,$03,$F2,$03   ;859AA1|        |      ;
                       db $F6,$03,$FA,$03                   ;859AA9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859AAD|        |FFFFFF;
                       db $66,$04,$6A,$04,$6E,$04,$72,$04   ;859AB1|        |      ;
                       db $76,$04,$7A,$04                   ;859AB9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859ABD|        |FFFFFF;
                       db $E6,$04,$EA,$04,$EE,$04,$F2,$04   ;859AC1|        |      ;
                       db $F6,$04,$FA,$04                   ;859AC9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859ACD|        |FFFFFF;
                       db $66,$05,$6A,$05,$6E,$05,$72,$05   ;859AD1|        |      ;
                       db $76,$05,$7A,$05                   ;859AD9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859ADD|        |FFFFFF;
                       db $E6,$05,$EA,$05,$EE,$05,$F2,$05   ;859AE1|        |      ;
                       db $F6,$05,$FA,$05                   ;859AE9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859AED|        |FFFFFF;
                       db $66,$06,$6A,$06,$6E,$06,$72,$06   ;859AF1|        |      ;
                       db $76,$06,$7A,$06                   ;859AF9|        |      ;
                       db $FF,$FF,$FF,$FF                   ;859AFD|        |FFFFFF;
                       db $E6,$06,$EA,$06,$EE,$06,$F2,$06   ;859B01|        |      ;
                       db $F6,$06,$FA,$06                   ;859B09|        |      ;
                       db $FF,$FF                           ;859B0D|        |30C2FF;
 
       CODE_FL_859B0F:
                       REP #$30                             ;859B0F|C230    |      ;
                       PHB                                  ;859B11|8B      |      ;
                       PHK                                  ;859B12|4B      |      ;
                       PLB                                  ;859B13|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;859B14|2261BB80|80BB61;
                       dl $0002BA                           ;859B18|        |0002BA;
                       dl PTR24_859B38                      ;859B1B|        |859B38;
                       dl $7F5D00                           ;859B1E|        |7F5D00;
                       PHB                                  ;859B21|8B      |      ;
                       PHK                                  ;859B22|4B      |      ;
                       PLB                                  ;859B23|AB      |      ;
                       LDY.W #$9B2E                         ;859B24|A02E9B  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;859B27|22CAA080|80A0CA;
                       PLB                                  ;859B2B|AB      |      ;
                       BRA +                                ;859B2C|8008    |859B36;
                       db $00,$5D,$7F,$00,$40,$80,$00,$40   ;859B2E|        |      ;
 
                     + PLB                                  ;859B36|AB      |      ;
                       RTL                                  ;859B37|6B      |      ;
         PTR24_859B38:
                       dl DATA8_8DD556                      ;859B38|        |8DD556;
                       dl DATA8_8E987E                      ;859B3B|        |8E987E;
                       dl DATA8_8FC92A                      ;859B3E|        |8FC92A;
                       dl DATA8_8ECD3F                      ;859B41|        |8ECD3F;
                       dl DATA8_8F8602                      ;859B44|        |8F8602;
                       dl DATA8_908278                      ;859B47|        |908278;
                       dl DATA8_90D8D2                      ;859B4A|        |90D8D2;
 
       CODE_FL_859B4D:
                       REP #$30                             ;859B4D|C230    |      ;
                       PHB                                  ;859B4F|8B      |      ;
                       PHK                                  ;859B50|4B      |      ;
                       PLB                                  ;859B51|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;859B52|2261BB80|80BB61;
                       dl $0002BA                           ;859B56|        |0002BA;
                       dl PTR24_859B76                      ;859B59|        |859B76;
                       dl $7F5D00                           ;859B5C|        |7F5D00;
                       PHB                                  ;859B5F|8B      |      ;
                       PHK                                  ;859B60|4B      |      ;
                       PLB                                  ;859B61|AB      |      ;
                       LDY.W #$9B6C                         ;859B62|A06C9B  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;859B65|22CAA080|80A0CA;
                       PLB                                  ;859B69|AB      |      ;
                       BRA +                                ;859B6A|8008    |859B74;
                       db $00,$5D,$7F,$00,$20,$80,$00,$10   ;859B6C|        |      ;
 
                     + PLB                                  ;859B74|AB      |      ;
                       RTL                                  ;859B75|6B      |      ;
         PTR24_859B76:
                       dl DATA8_8DFECA                      ;859B76|        |8DFECA;
                       dl DATA8_8EB73B                      ;859B79|        |8EB73B;
                       dl DATA8_8FE88E                      ;859B7C|        |8FE88E;
                       dl DATA8_8EF4ED                      ;859B7F|        |8EF4ED;
                       dl DATA8_8FB3CA                      ;859B82|        |8FB3CA;
                       dl DATA8_909EAA                      ;859B85|        |909EAA;
                       dl DATA8_90FE15                      ;859B88|        |90FE15;
 
       CODE_FL_859B8B:
                       REP #$30                             ;859B8B|C230    |      ;
                       PHB                                  ;859B8D|8B      |      ;
                       PHK                                  ;859B8E|4B      |      ;
                       PLB                                  ;859B8F|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;859B90|2261BB80|80BB61;
                       dl $0002BA                           ;859B94|        |0002BA;
                       dl PTR24_859BB3                      ;859B97|        |859BB3;
                       dl $7F5D00                           ;859B9A|        |7F5D00;
                       LDY.W #$0060                         ;859B9D|A06000  |      ;
                       LDX.W #$0000                         ;859BA0|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;859BA3|BF005D7F|7F5D00;
                       STA.L $7E8796,X                      ;859BA7|9F96877E|7E8796;
                       INX                                  ;859BAB|E8      |      ;
                       DEY                                  ;859BAC|88      |      ;
                       INX                                  ;859BAD|E8      |      ;
                       DEY                                  ;859BAE|88      |      ;
                       BNE -                                ;859BAF|D0F2    |859BA3;
                       PLB                                  ;859BB1|AB      |      ;
                       RTL                                  ;859BB2|6B      |      ;
         PTR24_859BB3:
                       dl DATA8_8E90CA                      ;859BB3|        |8E90CA;
                       dl DATA8_8EC569                      ;859BB6|        |8EC569;
                       dl DATA8_8FFBDA                      ;859BB9|        |8FFBDA;
                       dl DATA8_8EEE81                      ;859BBC|        |8EEE81;
                       dl DATA8_8FAC8F                      ;859BBF|        |8FAC8F;
                       dl DATA8_90B2C8                      ;859BC2|        |90B2C8;
                       dl DATA8_919A35                      ;859BC5|        |919A35;
 
       CODE_FL_859BC8:
                       REP #$30                             ;859BC8|C230    |      ;
                       PHB                                  ;859BCA|8B      |      ;
                       PHK                                  ;859BCB|4B      |      ;
                       PLB                                  ;859BCC|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;859BCD|2261BB80|80BB61;
                       dl $0002BA                           ;859BD1|        |0002BA;
                       dl PTR24_859BF0                      ;859BD4|        |859BF0;
                       dl $7F5D00                           ;859BD7|        |7F5D00;
                       LDY.W #$0040                         ;859BDA|A04000  |      ;
                       LDX.W #$0000                         ;859BDD|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;859BE0|BF005D7F|7F5D00;
                       STA.L $7E88B6,X                      ;859BE4|9FB6887E|7E88B6;
                       INX                                  ;859BE8|E8      |      ;
                       DEY                                  ;859BE9|88      |      ;
                       INX                                  ;859BEA|E8      |      ;
                       DEY                                  ;859BEB|88      |      ;
                       BNE -                                ;859BEC|D0F2    |859BE0;
                       PLB                                  ;859BEE|AB      |      ;
                       RTL                                  ;859BEF|6B      |      ;
         PTR24_859BF0:
                       dl DATA8_8E9129                      ;859BF0|        |8E9129;
                       dl DATA8_8EC5C4                      ;859BF3|        |8EC5C4;
                       dl DATA8_8FFC34                      ;859BF6|        |8FFC34;
                       dl DATA8_8EEEE0                      ;859BF9|        |8EEEE0;
                       dl DATA8_8FACEB                      ;859BFC|        |8FACEB;
                       dl DATA8_90B325                      ;859BFF|        |90B325;
                       dl DATA8_919A98                      ;859C02|        |919A98;
 
       CODE_FL_859C05:
                       REP #$30                             ;859C05|C230    |      ;
                       PHB                                  ;859C07|8B      |      ;
                       PHK                                  ;859C08|4B      |      ;
                       PLB                                  ;859C09|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;859C0A|2261BB80|80BB61;
                       dl $0002BA                           ;859C0E|        |0002BA;
                       dl PTR24_859C2D                      ;859C11|        |859C2D;
                       dl $7F5D00                           ;859C14|        |7F5D00;
                       LDY.W #$0800                         ;859C17|A00008  |      ;
                       LDX.W #$0000                         ;859C1A|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;859C1D|BF005D7F|7F5D00;
                       STA.L $7E2000,X                      ;859C21|9F00207E|7E2000;
                       INX                                  ;859C25|E8      |      ;
                       DEY                                  ;859C26|88      |      ;
                       INX                                  ;859C27|E8      |      ;
                       DEY                                  ;859C28|88      |      ;
                       BNE -                                ;859C29|D0F2    |859C1D;
                       PLB                                  ;859C2B|AB      |      ;
                       RTL                                  ;859C2C|6B      |      ;
         PTR24_859C2D:
                       dl DATA8_8E9163                      ;859C2D|        |8E9163;
                       dl DATA8_8EC604                      ;859C30|        |8EC604;
                       dl DATA8_8FFC76                      ;859C33|        |8FFC76;
                       dl DATA8_8EEF22                      ;859C36|        |8EEF22;
                       dl DATA8_8FAD25                      ;859C39|        |8FAD25;
                       dl DATA8_90B362                      ;859C3C|        |90B362;
                       dl DATA8_9196B6                      ;859C3F|        |9196B6;
 
       CODE_FL_859C42:
                       REP #$30                             ;859C42|C230    |      ;
                       PHB                                  ;859C44|8B      |      ;
                       PHK                                  ;859C45|4B      |      ;
                       PLB                                  ;859C46|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;859C47|2261BB80|80BB61;
                       dl $0002BA                           ;859C4B|        |0002BA;
                       dl PTR24_859C6A                      ;859C4E|        |859C6A;
                       dl $7F5D00                           ;859C51|        |7F5D00;
                       LDY.W #$0800                         ;859C54|A00008  |      ;
                       LDX.W #$0000                         ;859C57|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;859C5A|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;859C5E|9F00287E|7E2800;
                       INX                                  ;859C62|E8      |      ;
                       DEY                                  ;859C63|88      |      ;
                       INX                                  ;859C64|E8      |      ;
                       DEY                                  ;859C65|88      |      ;
                       BNE -                                ;859C66|D0F2    |859C5A;
                       PLB                                  ;859C68|AB      |      ;
                       RTL                                  ;859C69|6B      |      ;
         PTR24_859C6A:
                       dl DATA8_8E93B3                      ;859C6A|        |8E93B3;
                       dl DATA8_8EC89C                      ;859C6D|        |8EC89C;
                       dl DATA8_8FFEAD                      ;859C70|        |8FFEAD;
                       dl DATA8_8EF215                      ;859C73|        |8EF215;
                       dl DATA8_8FAFD9                      ;859C76|        |8FAFD9;
                       dl DATA8_90B58E                      ;859C79|        |90B58E;
                       dl DATA8_919991                      ;859C7C|        |919991;
 
       CODE_FL_859C7F:
                       REP #$30                             ;859C7F|C230    |      ;
                       PHB                                  ;859C81|8B      |      ;
                       PHK                                  ;859C82|4B      |      ;
                       PLB                                  ;859C83|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;859C84|2261BB80|80BB61;
                       dl $0002BA                           ;859C88|        |0002BA;
                       dl PTR24_859CF0                      ;859C8B|        |859CF0;
                       dl $7F5D00                           ;859C8E|        |7F5D00;
                       LDY.W #$0200                         ;859C91|A00002  |      ;
                       LDX.W #$0000                         ;859C94|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;859C97|BF005D7F|7F5D00;
                       STA.L $7E4C1C,X                      ;859C9B|9F1C4C7E|7E4C1C;
                       INX                                  ;859C9F|E8      |      ;
                       DEY                                  ;859CA0|88      |      ;
                       INX                                  ;859CA1|E8      |      ;
                       DEY                                  ;859CA2|88      |      ;
                       BNE -                                ;859CA3|D0F2    |859C97;
                       LDY.W #$0200                         ;859CA5|A00002  |      ;
                       LDX.W #$0000                         ;859CA8|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;859CAB|BF005D7F|7F5D00;
                       STA.L $7E481C,X                      ;859CAF|9F1C487E|7E481C;
                       INX                                  ;859CB3|E8      |      ;
                       DEY                                  ;859CB4|88      |      ;
                       INX                                  ;859CB5|E8      |      ;
                       DEY                                  ;859CB6|88      |      ;
                       BNE -                                ;859CB7|D0F2    |859CAB;
                       JSL.L StartDecompressionAlternate    ;859CB9|2261BB80|80BB61;
                       dl $0002BA                           ;859CBD|        |0002BA;
                       dl PTR24_859D05                      ;859CC0|        |859D05;
                       dl $7F5D00                           ;859CC3|        |7F5D00;
                       LDY.W #$0200                         ;859CC6|A00002  |      ;
                       LDX.W #$0000                         ;859CC9|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;859CCC|BF005D7F|7F5D00;
                       STA.L $7E4E1C,X                      ;859CD0|9F1C4E7E|7E4E1C;
                       INX                                  ;859CD4|E8      |      ;
                       DEY                                  ;859CD5|88      |      ;
                       INX                                  ;859CD6|E8      |      ;
                       DEY                                  ;859CD7|88      |      ;
                       BNE -                                ;859CD8|D0F2    |859CCC;
                       LDY.W #$0200                         ;859CDA|A00002  |      ;
                       LDX.W #$0000                         ;859CDD|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;859CE0|BF005D7F|7F5D00;
                       STA.L $7E4A1C,X                      ;859CE4|9F1C4A7E|7E4A1C;
                       INX                                  ;859CE8|E8      |      ;
                       DEY                                  ;859CE9|88      |      ;
                       INX                                  ;859CEA|E8      |      ;
                       DEY                                  ;859CEB|88      |      ;
                       BNE -                                ;859CEC|D0F2    |859CE0;
                       PLB                                  ;859CEE|AB      |      ;
                       RTL                                  ;859CEF|6B      |      ;
         PTR24_859CF0:
                       dl DATA8_8E971F                      ;859CF0|        |8E971F;
                       dl DATA8_8ECB75                      ;859CF3|        |8ECB75;
                       dl DATA8_908200                      ;859CF6|        |908200;
                       dl DATA8_8F858C                      ;859CF9|        |8F858C;
                       dl DATA8_8FC8B8                      ;859CFC|        |8FC8B8;
                       dl DATA8_90B863                      ;859CFF|        |90B863;
                       dl DATA8_919ABA                      ;859D02|        |919ABA;
         PTR24_859D05:
                       dl DATA8_8E9760                      ;859D05|        |8E9760;
                       dl DATA8_8ECBB2                      ;859D08|        |8ECBB2;
                       dl DATA8_90824B                      ;859D0B|        |90824B;
                       dl DATA8_8F85D3                      ;859D0E|        |8F85D3;
                       dl DATA8_8FC8FE                      ;859D11|        |8FC8FE;
                       dl DATA8_90B8A1                      ;859D14|        |90B8A1;
                       dl DATA8_919AD2                      ;859D17|        |919AD2;
 
       CODE_FL_859D1A:
                       REP #$30                             ;859D1A|C230    |      ;
                       PHB                                  ;859D1C|8B      |      ;
                       PHK                                  ;859D1D|4B      |      ;
                       PLB                                  ;859D1E|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;859D1F|2261BB80|80BB61;
                       dl $0002BA                           ;859D23|        |0002BA;
                       dl PTR24_859D2E                      ;859D26|        |859D2E;
                       dl $7E533B                           ;859D29|        |7E533B;
                       PLB                                  ;859D2C|AB      |      ;
                       RTL                                  ;859D2D|6B      |      ;
         PTR24_859D2E:
                       dl DATA8_8E978C                      ;859D2E|        |8E978C;
                       dl DATA8_8ECBD3                      ;859D31|        |8ECBD3;
                       dl DATA8_8ECBD3                      ;859D34|        |8ECBD3;
                       dl DATA8_8F83F7                      ;859D37|        |8F83F7;
                       dl DATA8_8FC618                      ;859D3A|        |8FC618;
                       dl DATA8_90B8CE                      ;859D3D|        |90B8CE;
                       dl DATA8_919B0F                      ;859D40|        |919B0F;
 
       CODE_FL_859D43:
                       REP #$30                             ;859D43|C230    |      ;
                       PHB                                  ;859D45|8B      |      ;
                       PHK                                  ;859D46|4B      |      ;
                       PLB                                  ;859D47|AB      |      ;
                       JSL.L StartDecompression             ;859D48|222DBB80|80BB2D;
                       dl DATA8_8CBA3C                      ;859D4C|        |8CBA3C;
                       dl $7F5D00                           ;859D4F|        |7F5D00;
                       LDA.W Character_1P                   ;859D52|ADBA02  |8502BA;
                       ASL A                                ;859D55|0A      |      ;
                       TAX                                  ;859D56|AA      |      ;
                       LDA.W DATA8_859DA9,X                 ;859D57|BDA99D  |859DA9;
                       TAY                                  ;859D5A|A8      |      ;
                       PHB                                  ;859D5B|8B      |      ;
                       PHK                                  ;859D5C|4B      |      ;
                       PLB                                  ;859D5D|AB      |      ;
                       JSL.L DMA_QueueVRAMCommand           ;859D5E|22CAA080|80A0CA;
                       PLB                                  ;859D62|AB      |      ;
                       LDA.W Character_1P                   ;859D63|ADBA02  |8502BA;
                       ASL A                                ;859D66|0A      |      ;
                       TAX                                  ;859D67|AA      |      ;
                       LDA.W DATA8_859DB7,X                 ;859D68|BDB79D  |859DB7;
                       TAY                                  ;859D6B|A8      |      ;
                       PHB                                  ;859D6C|8B      |      ;
                       PHK                                  ;859D6D|4B      |      ;
                       PLB                                  ;859D6E|AB      |      ;
                       JSL.L DMA_QueueVRAMCommand           ;859D6F|22CAA080|80A0CA;
                       PLB                                  ;859D73|AB      |      ;
                       LDA.W Character_1P                   ;859D74|ADBA02  |8502BA;
                       CMP.W #$0006                         ;859D77|C90600  |      ;
                       BNE +                                ;859D7A|D02A    |859DA6;
                       PHB                                  ;859D7C|8B      |      ;
                       PHK                                  ;859D7D|4B      |      ;
                       PLB                                  ;859D7E|AB      |      ;
                       LDY.W #$9D89                         ;859D7F|A0899D  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;859D82|22CAA080|80A0CA;
                       PLB                                  ;859D86|AB      |      ;
                       BRA ++                               ;859D87|8008    |859D91;
                       db $00,$5D,$7F,$C0,$00,$80,$80,$00   ;859D89|        |      ;
 
                    ++ PHB                                  ;859D91|8B      |      ;
                       PHK                                  ;859D92|4B      |      ;
                       PLB                                  ;859D93|AB      |      ;
                       LDY.W #$9D9E                         ;859D94|A09E9D  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;859D97|22CAA080|80A0CA;
                       PLB                                  ;859D9B|AB      |      ;
                       BRA +                                ;859D9C|8008    |859DA6;
                       db $00,$5F,$7F,$C0,$00,$80,$80,$01   ;859D9E|        |      ;
 
                     + JMP.W CODE_JP_859E35                 ;859DA6|4C359E  |859E35;
 
         DATA8_859DA9:
                       db $C5,$9D,$CD,$9D,$D5,$9D,$DD,$9D   ;859DA9|        |      ;
                       db $E5,$9D,$ED,$9D,$F5,$9D           ;859DB1|        |      ;
 
         DATA8_859DB7:
                       db $FD,$9D,$05,$9E,$0D,$9E,$15,$9E   ;859DB7|        |      ;
                       db $1D,$9E,$25,$9E,$2D,$9E,$00,$5D   ;859DBF|        |      ;
                       db $7F,$C0,$00,$80,$20,$00,$C0,$5D   ;859DC7|        |      ;
                       db $7F,$C0,$00,$80,$20,$00,$C0,$61   ;859DCF|        |      ;
                       db $7F,$C0,$00,$80,$20,$00,$00,$61   ;859DD7|        |      ;
                       db $7F,$C0,$00,$80,$20,$00,$00,$69   ;859DDF|        |      ;
                       db $7F,$C0,$00,$80,$20,$00,$00,$6D   ;859DE7|        |      ;
                       db $7F,$C0,$00,$80,$20,$00,$00,$5D   ;859DEF|        |      ;
                       db $7F,$C0,$00,$80,$20,$00,$00,$5F   ;859DF7|        |      ;
                       db $7F,$C0,$00,$80,$20,$01,$C0,$5F   ;859DFF|        |      ;
                       db $7F,$C0,$00,$80,$20,$01,$C0,$63   ;859E07|        |      ;
                       db $7F,$C0,$00,$80,$20,$01,$00,$63   ;859E0F|        |      ;
                       db $7F,$C0,$00,$80,$20,$01,$00,$6B   ;859E17|        |      ;
                       db $7F,$C0,$00,$80,$20,$01,$00,$6F   ;859E1F|        |      ;
                       db $7F,$C0,$00,$80,$20,$01,$00,$5F   ;859E27|        |      ;
                       db $7F,$C0,$00,$80,$20,$01           ;859E2F|        |      ;
 
       CODE_JP_859E35:
                       LDA.W Character_1P                   ;859E35|ADBA02  |8502BA;
                       ASL A                                ;859E38|0A      |      ;
                       CLC                                  ;859E39|18      |      ;
                       ADC.W Character_1P                   ;859E3A|6DBA02  |8502BA;
                       ASL A                                ;859E3D|0A      |      ;
                       ASL A                                ;859E3E|0A      |      ;
                       TAX                                  ;859E3F|AA      |      ;
                       LDA.L DATA8_859EC0,X                 ;859E40|BFC09E85|859EC0;
                       STA.L $7E87F8                        ;859E44|8FF8877E|7E87F8;
                       LDA.L DATA8_859EC2,X                 ;859E48|BFC29E85|859EC2;
                       STA.L $7E87FA                        ;859E4C|8FFA877E|7E87FA;
                       LDA.L DATA8_859EC4,X                 ;859E50|BFC49E85|859EC4;
                       STA.L $7E87FC                        ;859E54|8FFC877E|7E87FC;
                       LDA.L DATA8_859EC6,X                 ;859E58|BFC69E85|859EC6;
                       STA.L $7E87FE                        ;859E5C|8FFE877E|7E87FE;
                       LDA.L DATA8_859EC8,X                 ;859E60|BFC89E85|859EC8;
                       STA.L $7E8800                        ;859E64|8F00887E|7E8800;
                       LDA.L DATA8_859ECA,X                 ;859E68|BFCA9E85|859ECA;
                       STA.L $7E8802                        ;859E6C|8F02887E|7E8802;
                       LDA.W Character_1P                   ;859E70|ADBA02  |8502BA;
                       CMP.W #$0006                         ;859E73|C90600  |      ;
                       BNE +                                ;859E76|D033    |859EAB;
                       LDX.W #$0000                         ;859E78|A20000  |      ;
                       LDA.L DATA8_859EC0,X                 ;859E7B|BFC09E85|859EC0;
                       STA.L $7E8818                        ;859E7F|8F18887E|7E8818;
                       LDA.L DATA8_859EC2,X                 ;859E83|BFC29E85|859EC2;
                       STA.L $7E881A                        ;859E87|8F1A887E|7E881A;
                       LDA.L DATA8_859EC4,X                 ;859E8B|BFC49E85|859EC4;
                       STA.L $7E881C                        ;859E8F|8F1C887E|7E881C;
                       LDA.L DATA8_859EC6,X                 ;859E93|BFC69E85|859EC6;
                       STA.L $7E881E                        ;859E97|8F1E887E|7E881E;
                       LDA.L DATA8_859EC8,X                 ;859E9B|BFC89E85|859EC8;
                       STA.L $7E8820                        ;859E9F|8F20887E|7E8820;
                       LDA.L DATA8_859ECA,X                 ;859EA3|BFCA9E85|859ECA;
                       STA.L $7E8822                        ;859EA7|8F22887E|7E8822;
 
                     + PHB                                  ;859EAB|8B      |      ;
                       PHK                                  ;859EAC|4B      |      ;
                       PLB                                  ;859EAD|AB      |      ;
                       LDY.W #$9EB8                         ;859EAE|A0B89E  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;859EB1|227FA080|80A07F;
                       PLB                                  ;859EB5|AB      |      ;
                       BRA +                                ;859EB6|8006    |859EBE;
                       db $F6,$86,$7E,$00,$02,$00           ;859EB8|        |      ;
 
                     + PLB                                  ;859EBE|AB      |      ;
                       RTL                                  ;859EBF|6B      |      ;
 
         DATA8_859EC0:
                       db $5A,$6B                           ;859EC0|        |      ;
 
         DATA8_859EC2:
                       db $0F,$63                           ;859EC2|        |      ;
 
         DATA8_859EC4:
                       db $2A,$03                           ;859EC4|        |      ;
 
         DATA8_859EC6:
                       db $67,$02                           ;859EC6|        |      ;
 
         DATA8_859EC8:
                       db $65,$01                           ;859EC8|        |      ;
 
         DATA8_859ECA:
                       db $00,$00,$5A,$6B,$94,$52,$CE,$39   ;859ECA|        |      ;
                       db $08,$21,$00,$00,$00,$00,$5A,$6B   ;859ED2|        |      ;
                       db $0E,$17,$88,$09,$C2,$04,$00,$00   ;859EDA|        |      ;
                       db $00,$00,$5A,$6B,$40,$6B,$60,$69   ;859EE2|        |      ;
                       db $A1,$40,$00,$00,$00,$00,$5A,$6B   ;859EEA|        |      ;
                       db $FF,$01,$F9,$00,$6B,$00,$FF,$02   ;859EF2|        |      ;
                       db $00,$00,$5A,$6B,$5A,$03,$10,$02   ;859EFA|        |      ;
                       db $08,$01,$00,$00,$00,$00,$5A,$6B   ;859F02|        |      ;
                       db $0F,$63,$2A,$03,$67,$02,$65,$01   ;859F0A|        |      ;
                       db $00,$00                           ;859F12|        |      ;
                       db $5A,$6B,$9F,$49,$39,$20,$48,$14   ;859F14|        |      ;
                       db $5A,$03,$10,$02                   ;859F1C|        |      ;
 
       CODE_FL_859F20:
                       REP #$30                             ;859F20|C230    |      ;
                       PHB                                  ;859F22|8B      |      ;
                       PHK                                  ;859F23|4B      |      ;
                       PLB                                  ;859F24|AB      |      ;
                       LDA.W Character_1P                   ;859F25|ADBA02  |8502BA;
                       ASL A                                ;859F28|0A      |      ;
                       TAX                                  ;859F29|AA      |      ;
                       LDA.L DATA8_859F41,X                 ;859F2A|BF419F85|859F41;
                       STA.W $199C                          ;859F2E|8D9C19  |85199C;
                       JSL.L CODE_FL_8091B2                 ;859F31|22B29180|8091B2;
                       LDA.L $7E9446                        ;859F35|AF46947E|7E9446;
                       BEQ +                                ;859F39|F004    |859F3F;
                       JSL.L CODE_FL_809CCA                 ;859F3B|22CA9C80|809CCA;
 
                     + PLB                                  ;859F3F|AB      |      ;
                       RTL                                  ;859F40|6B      |      ;
 
         DATA8_859F41:
                       db $08,$00,$0A,$00,$0D,$00,$0B,$00   ;859F41|        |      ;
                       db $11,$00,$0F,$00,$12,$00           ;859F49|        |      ;
 
       CODE_FL_859F4F:
                       REP #$30                             ;859F4F|C230    |      ;
                       PHB                                  ;859F51|8B      |      ;
                       PHK                                  ;859F52|4B      |      ;
                       PLB                                  ;859F53|AB      |      ;
                       LDA.W Character_1P                   ;859F54|ADBA02  |8502BA;
                       ASL A                                ;859F57|0A      |      ;
                       TAX                                  ;859F58|AA      |      ;
                       LDA.L DATA8_859F70,X                 ;859F59|BF709F85|859F70;
                       STA.W $199C                          ;859F5D|8D9C19  |85199C;
                       JSL.L CODE_FL_8091B2                 ;859F60|22B29180|8091B2;
                       LDA.L $7E9446                        ;859F64|AF46947E|7E9446;
                       BEQ +                                ;859F68|F004    |859F6E;
                       JSL.L CODE_FL_809CCA                 ;859F6A|22CA9C80|809CCA;
 
                     + PLB                                  ;859F6E|AB      |      ;
                       RTL                                  ;859F6F|6B      |      ;
 
         DATA8_859F70:
                       db $21,$00,$23,$00,$27,$00,$25,$00   ;859F70|        |      ;
                       db $2D,$00,$31,$00,$21,$00           ;859F78|        |      ;
 
       CODE_FL_859F7E:
                       REP #$30                             ;859F7E|C230    |      ;
                       PHB                                  ;859F80|8B      |      ;
                       PHK                                  ;859F81|4B      |      ;
                       PLB                                  ;859F82|AB      |      ;
                       LDA.W #$0039                         ;859F83|A93900  |      ;
                       STA.W $199C                          ;859F86|8D9C19  |85199C;
                       JSL.L CODE_FL_8091B2                 ;859F89|22B29180|8091B2;
                       LDA.L $7E9446                        ;859F8D|AF46947E|7E9446;
                       BEQ +                                ;859F91|F004    |859F97;
                       JSL.L CODE_FL_809CCA                 ;859F93|22CA9C80|809CCA;
 
                     + PLB                                  ;859F97|AB      |      ;
                       RTL                                  ;859F98|6B      |      ;
 
       CODE_FL_859F99:
                       REP #$30                             ;859F99|C230    |      ;
                       LDA.W #$7626                         ;859F9B|A92676  |      ;
                       STA.L $7E875A                        ;859F9E|8F5A877E|7E875A;
                       STA.L $7E50DC                        ;859FA2|8FDC507E|7E50DC;
                       STA.L $7E888C                        ;859FA6|8F8C887E|7E888C;
                       LDA.W #$6941                         ;859FAA|A94169  |      ;
                       STA.L $7E875C                        ;859FAD|8F5C877E|7E875C;
                       STA.L $7E50DE                        ;859FB1|8FDE507E|7E50DE;
                       STA.L $7E888E                        ;859FB5|8F8E887E|7E888E;
                       LDA.W #$40A2                         ;859FB9|A9A240  |      ;
                       STA.L $7E875E                        ;859FBC|8F5E877E|7E875E;
                       STA.L $7E50E0                        ;859FC0|8FE0507E|7E50E0;
                       STA.L $7E8890                        ;859FC4|8F90887E|7E8890;
                       LDA.W #$2538                         ;859FC8|A93825  |      ;
                       STA.L $7E877A                        ;859FCB|8F7A877E|7E877A;
                       STA.L $7E50E2                        ;859FCF|8FE2507E|7E50E2;
                       STA.L $7E88AC                        ;859FD3|8FAC887E|7E88AC;
                       LDA.W #$0C72                         ;859FD7|A9720C  |      ;
                       STA.L $7E877C                        ;859FDA|8F7C877E|7E877C;
                       STA.L $7E50E4                        ;859FDE|8FE4507E|7E50E4;
                       STA.L $7E88AE                        ;859FE2|8FAE887E|7E88AE;
                       LDA.W #$0849                         ;859FE6|A94908  |      ;
                       STA.L $7E877E                        ;859FE9|8F7E877E|7E877E;
                       STA.L $7E50E6                        ;859FED|8FE6507E|7E50E6;
                       STA.L $7E88B0                        ;859FF1|8FB0887E|7E88B0;
                       PHB                                  ;859FF5|8B      |      ;
                       PHK                                  ;859FF6|4B      |      ;
                       PLB                                  ;859FF7|AB      |      ;
                       LDY.W #$A002                         ;859FF8|A002A0  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;859FFB|227FA080|80A07F;
                       PLB                                  ;859FFF|AB      |      ;
                       BRA +                                ;85A000|8006    |85A008;
                       db $F6,$86,$7E,$00,$02,$00           ;85A002|        |      ;
 
                     + RTL                                  ;85A008|6B      |      ;
 
       CODE_FL_85A009:
                       REP #$30                             ;85A009|C230    |      ;
                       PHB                                  ;85A00B|8B      |      ;
                       PHK                                  ;85A00C|4B      |      ;
                       PLB                                  ;85A00D|AB      |      ;
                       JSL.L StartDecompression             ;85A00E|222DBB80|80BB2D;
                       dl DATA8_8CBA3C                      ;85A012|        |8CBA3C;
                       dl $7F5D00                           ;85A015|        |7F5D00;
                       LDA.W Character_1P                   ;85A018|ADBA02  |8502BA;
                       ASL A                                ;85A01B|0A      |      ;
                       TAX                                  ;85A01C|AA      |      ;
                       LDA.W DATA8_85A03D,X                 ;85A01D|BD3DA0  |85A03D;
                       TAY                                  ;85A020|A8      |      ;
                       PHB                                  ;85A021|8B      |      ;
                       PHK                                  ;85A022|4B      |      ;
                       PLB                                  ;85A023|AB      |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A024|22CAA080|80A0CA;
                       PLB                                  ;85A028|AB      |      ;
                       LDA.W Character_1P                   ;85A029|ADBA02  |8502BA;
                       ASL A                                ;85A02C|0A      |      ;
                       TAX                                  ;85A02D|AA      |      ;
                       LDA.W DATA8_85A057,X                 ;85A02E|BD57A0  |85A057;
                       TAY                                  ;85A031|A8      |      ;
                       PHB                                  ;85A032|8B      |      ;
                       PHK                                  ;85A033|4B      |      ;
                       PLB                                  ;85A034|AB      |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A035|22CAA080|80A0CA;
                       PLB                                  ;85A039|AB      |      ;
                       JMP.W CODE_JP_85A141                 ;85A03A|4C41A1  |85A141;
 
         DATA8_85A03D:
                       db $71,$A0,$79,$A0,$81,$A0,$89,$A0   ;85A03D|        |      ;
                       db $91,$A0,$99,$A0,$A1,$A0,$A9,$A0   ;85A045|        |      ;
                       db $B1,$A0                           ;85A04D|        |0000A0;
                       db $B9,$A0                           ;85A04F|        |      ;
                       db $C1,$A0,$C9,$A0                   ;85A051|        |0000A0;
                       db $D1,$A0                           ;85A055|        |      ;
 
         DATA8_85A057:
                       db $D9,$A0,$E1,$A0,$E9,$A0,$F1,$A0   ;85A057|        |      ;
                       db $F9,$A0,$01,$A1,$09,$A1,$11,$A1   ;85A05F|        |      ;
                       db $19,$A1                           ;85A067|        |0021A1;
                       db $21,$A1                           ;85A069|        |      ;
                       db $29,$A1,$31,$A1                   ;85A06B|        |      ;
                       db $39,$A1,$C0,$5D,$7F,$C0,$00,$80   ;85A06F|        |      ;
                       db $20,$00,$C0,$65,$7F,$C0,$00,$80   ;85A077|        |      ;
                       db $20,$00,$C0,$61,$7F,$C0,$00,$80   ;85A07F|        |      ;
                       db $20,$00,$00,$65,$7F,$C0,$00,$80   ;85A087|        |      ;
                       db $20,$00,$00,$61,$7F,$C0,$00,$80   ;85A08F|        |      ;
                       db $20,$00,$00,$69,$7F,$C0,$00,$80   ;85A097|        |      ;
                       db $20,$00,$C0,$69,$7F,$C0,$00,$80   ;85A09F|        |      ;
                       db $20,$00,$00,$6D,$7F,$C0,$00,$80   ;85A0A7|        |      ;
                       db $20,$00                           ;85A0AF|        |      ;
                       db $C0,$6D,$7F,$C0,$00,$80,$20,$00   ;85A0B1|        |      ;
                       db $00,$71,$7F,$C0,$00,$80,$20,$00   ;85A0B9|        |      ;
                       db $C0,$71,$7F,$C0,$00,$80,$20,$00   ;85A0C1|        |      ;
                       db $00,$75,$7F,$C0,$00,$80,$20,$00   ;85A0C9|        |      ;
                       db $00,$5D,$7F,$C0,$00,$80,$20,$00   ;85A0D1|        |      ;
                       db $C0,$5F,$7F,$C0,$00,$80,$20,$01   ;85A0D9|        |      ;
                       db $C0,$67,$7F,$C0,$00,$80,$20,$01   ;85A0E1|        |      ;
                       db $C0,$63,$7F,$C0,$00,$80,$20,$01   ;85A0E9|        |      ;
                       db $00,$67,$7F,$C0,$00,$80,$20,$01   ;85A0F1|        |      ;
                       db $00,$63,$7F,$C0,$00,$80,$20,$01   ;85A0F9|        |      ;
                       db $00,$6B,$7F,$C0,$00,$80,$20,$01   ;85A101|        |      ;
                       db $C0,$6B,$7F,$C0,$00,$80,$20,$01   ;85A109|        |      ;
                       db $00,$6F,$7F,$C0,$00,$80,$20,$01   ;85A111|        |      ;
                       db $C0,$6F,$7F,$C0,$00,$80,$20,$01   ;85A119|        |      ;
                       db $00,$73,$7F,$C0,$00,$80,$20,$01   ;85A121|        |      ;
                       db $C0,$73,$7F,$C0,$00,$80,$20,$01   ;85A129|        |      ;
                       db $00,$77,$7F,$C0,$00,$80,$20,$01   ;85A131|        |      ;
                       db $00,$5F,$7F,$C0,$00,$80,$20,$01   ;85A139|        |      ;
 
       CODE_JP_85A141:
                       LDA.W Character_2P                   ;85A141|ADBC02  |8502BC;
                       ASL A                                ;85A144|0A      |      ;
                       TAX                                  ;85A145|AA      |      ;
                       LDA.W DATA8_85A166,X                 ;85A146|BD66A1  |85A166;
                       TAY                                  ;85A149|A8      |      ;
                       PHB                                  ;85A14A|8B      |      ;
                       PHK                                  ;85A14B|4B      |      ;
                       PLB                                  ;85A14C|AB      |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A14D|22CAA080|80A0CA;
                       PLB                                  ;85A151|AB      |      ;
                       LDA.W Character_2P                   ;85A152|ADBC02  |8502BC;
                       ASL A                                ;85A155|0A      |      ;
                       TAX                                  ;85A156|AA      |      ;
                       LDA.W DATA8_85A180,X                 ;85A157|BD80A1  |85A180;
                       TAY                                  ;85A15A|A8      |      ;
                       PHB                                  ;85A15B|8B      |      ;
                       PHK                                  ;85A15C|4B      |      ;
                       PLB                                  ;85A15D|AB      |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A15E|22CAA080|80A0CA;
                       PLB                                  ;85A162|AB      |      ;
                       JMP.W CODE_JP_85A26A                 ;85A163|4C6AA2  |85A26A;
 
         DATA8_85A166:
                       db $9A,$A1,$A2,$A1,$AA,$A1,$B2,$A1   ;85A166|        |      ;
                       db $BA,$A1,$C2,$A1,$CA,$A1,$D2,$A1   ;85A16E|        |      ;
                       db $DA,$A1,$E2,$A1,$EA,$A1,$F2,$A1   ;85A176|        |      ;
                       db $FA,$A1                           ;85A17E|        |      ;
 
         DATA8_85A180:
                       db $02,$A2,$0A,$A2,$12,$A2,$1A,$A2   ;85A180|        |      ;
                       db $22,$A2,$2A,$A2,$32,$A2,$3A,$A2   ;85A188|        |      ;
                       db $42,$A2,$4A,$A2,$52,$A2,$5A,$A2   ;85A190|        |      ;
                       db $62,$A2,$C0,$5D,$7F,$C0,$00,$80   ;85A198|        |      ;
                       db $80,$00,$C0,$65,$7F,$C0,$00,$80   ;85A1A0|        |      ;
                       db $80,$00,$C0,$61,$7F,$C0,$00,$80   ;85A1A8|        |      ;
                       db $80,$00,$00,$65,$7F,$C0,$00,$80   ;85A1B0|        |      ;
                       db $80,$00,$00,$61,$7F,$C0,$00,$80   ;85A1B8|        |      ;
                       db $80,$00,$00,$69,$7F,$C0,$00,$80   ;85A1C0|        |      ;
                       db $80,$00,$C0,$69,$7F,$C0,$00,$80   ;85A1C8|        |      ;
                       db $80,$00,$00,$6D,$7F,$C0,$00,$80   ;85A1D0|        |      ;
                       db $80,$00,$C0,$6D,$7F,$C0,$00,$80   ;85A1D8|        |      ;
                       db $80,$00,$00,$71,$7F,$C0,$00,$80   ;85A1E0|        |      ;
                       db $80,$00,$C0,$71,$7F,$C0,$00,$80   ;85A1E8|        |      ;
                       db $80,$00,$00,$75,$7F,$C0,$00,$80   ;85A1F0|        |      ;
                       db $80,$00,$00,$5D,$7F,$C0,$00,$80   ;85A1F8|        |      ;
                       db $80,$00,$C0,$5F,$7F,$C0,$00,$80   ;85A200|        |      ;
                       db $80,$01,$C0,$67,$7F,$C0,$00,$80   ;85A208|        |      ;
                       db $80,$01,$C0,$63,$7F,$C0,$00,$80   ;85A210|        |      ;
                       db $80,$01,$00,$67,$7F,$C0,$00,$80   ;85A218|        |      ;
                       db $80,$01,$00,$63,$7F,$C0,$00,$80   ;85A220|        |      ;
                       db $80,$01,$00,$6B,$7F,$C0,$00,$80   ;85A228|        |      ;
                       db $80,$01,$C0,$6B,$7F,$C0,$00,$80   ;85A230|        |      ;
                       db $80,$01,$00,$6F,$7F,$C0,$00,$80   ;85A238|        |      ;
                       db $80,$01,$C0,$6F,$7F,$C0,$00,$80   ;85A240|        |      ;
                       db $80,$01,$00,$73,$7F,$C0,$00,$80   ;85A248|        |      ;
                       db $80,$01,$C0,$73,$7F,$C0,$00,$80   ;85A250|        |      ;
                       db $80,$01,$00,$77,$7F,$C0,$00,$80   ;85A258|        |      ;
                       db $80,$01,$00,$5F,$7F,$C0,$00,$80   ;85A260|        |      ;
                       db $80,$01                           ;85A268|        |      ;
 
       CODE_JP_85A26A:
                       LDA.W Character_1P                   ;85A26A|ADBA02  |8502BA;
                       ASL A                                ;85A26D|0A      |      ;
                       CLC                                  ;85A26E|18      |      ;
                       ADC.W Character_1P                   ;85A26F|6DBA02  |8502BA;
                       ASL A                                ;85A272|0A      |      ;
                       ASL A                                ;85A273|0A      |      ;
                       TAX                                  ;85A274|AA      |      ;
                       LDA.L DATA8_85A2F5,X                 ;85A275|BFF5A285|85A2F5;
                       STA.L $7E87F8                        ;85A279|8FF8877E|7E87F8;
                       LDA.L DATA8_85A2F7,X                 ;85A27D|BFF7A285|85A2F7;
                       STA.L $7E87FA                        ;85A281|8FFA877E|7E87FA;
                       LDA.L DATA8_85A2F9,X                 ;85A285|BFF9A285|85A2F9;
                       STA.L $7E87FC                        ;85A289|8FFC877E|7E87FC;
                       LDA.L DATA8_85A2FB,X                 ;85A28D|BFFBA285|85A2FB;
                       STA.L $7E87FE                        ;85A291|8FFE877E|7E87FE;
                       LDA.L DATA8_85A2FD,X                 ;85A295|BFFDA285|85A2FD;
                       STA.L $7E8800                        ;85A299|8F00887E|7E8800;
                       LDA.L DATA8_85A2FF,X                 ;85A29D|BFFFA285|85A2FF;
                       STA.L $7E8802                        ;85A2A1|8F02887E|7E8802;
                       LDA.W Character_2P                   ;85A2A5|ADBC02  |8502BC;
                       ASL A                                ;85A2A8|0A      |      ;
                       CLC                                  ;85A2A9|18      |      ;
                       ADC.W Character_2P                   ;85A2AA|6DBC02  |8502BC;
                       ASL A                                ;85A2AD|0A      |      ;
                       ASL A                                ;85A2AE|0A      |      ;
                       TAX                                  ;85A2AF|AA      |      ;
                       LDA.L DATA8_85A2F5,X                 ;85A2B0|BFF5A285|85A2F5;
                       STA.L $7E8818                        ;85A2B4|8F18887E|7E8818;
                       LDA.L DATA8_85A2F7,X                 ;85A2B8|BFF7A285|85A2F7;
                       STA.L $7E881A                        ;85A2BC|8F1A887E|7E881A;
                       LDA.L DATA8_85A2F9,X                 ;85A2C0|BFF9A285|85A2F9;
                       STA.L $7E881C                        ;85A2C4|8F1C887E|7E881C;
                       LDA.L DATA8_85A2FB,X                 ;85A2C8|BFFBA285|85A2FB;
                       STA.L $7E881E                        ;85A2CC|8F1E887E|7E881E;
                       LDA.L DATA8_85A2FD,X                 ;85A2D0|BFFDA285|85A2FD;
                       STA.L $7E8820                        ;85A2D4|8F20887E|7E8820;
                       LDA.L DATA8_85A2FF,X                 ;85A2D8|BFFFA285|85A2FF;
                       STA.L $7E8822                        ;85A2DC|8F22887E|7E8822;
                       PHB                                  ;85A2E0|8B      |      ;
                       PHK                                  ;85A2E1|4B      |      ;
                       PLB                                  ;85A2E2|AB      |      ;
                       LDY.W #$A2ED                         ;85A2E3|A0EDA2  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;85A2E6|227FA080|80A07F;
                       PLB                                  ;85A2EA|AB      |      ;
                       BRA +                                ;85A2EB|8006    |85A2F3;
                       db $F6,$86,$7E,$00,$02,$00           ;85A2ED|        |      ;
 
                     + PLB                                  ;85A2F3|AB      |      ;
                       RTL                                  ;85A2F4|6B      |      ;
 
         DATA8_85A2F5:
                       db $5A,$6B                           ;85A2F5|        |      ;
 
         DATA8_85A2F7:
                       db $94,$52                           ;85A2F7|        |      ;
 
         DATA8_85A2F9:
                       db $CE,$39                           ;85A2F9|        |      ;
 
         DATA8_85A2FB:
                       db $08,$21                           ;85A2FB|        |      ;
 
         DATA8_85A2FD:
                       db $00,$00                           ;85A2FD|        |      ;
 
         DATA8_85A2FF:
                       db $00,$00,$5A,$6B,$40,$6B,$60,$69   ;85A2FF|        |      ;
                       db $A1,$40,$00,$00,$00,$00,$5A,$6B   ;85A307|        |      ;
                       db $0E,$17,$88,$09,$C2,$04,$00,$00   ;85A30F|        |      ;
                       db $00,$00,$5A,$6B,$1F,$5E,$7F,$30   ;85A317|        |      ;
                       db $8E,$1C,$5A,$03,$10,$02,$5A,$6B   ;85A31F|        |      ;
                       db $40,$6B,$60,$69,$A1,$40,$00,$00   ;85A327|        |      ;
                       db $00,$00,$5A,$6B,$FF,$01,$F9,$00   ;85A32F|        |      ;
                       db $6B,$00,$FF,$02,$00,$00,$5A,$6B   ;85A337|        |      ;
                       db $40,$6B,$60,$69,$A1,$40,$00,$00   ;85A33F|        |      ;
                       db $00,$00,$5A,$6B,$5A,$03,$10,$02   ;85A347|        |      ;
                       db $08,$01,$00,$00,$00,$00,$5A,$6B   ;85A34F|        |      ;
                       db $52,$4A,$7F,$1C,$53,$10,$68,$10   ;85A357|        |      ;
                       db $8C,$31,$5A,$6B,$52,$4A,$1C,$10   ;85A35F|        |      ;
                       db $17,$0C,$6D,$1C,$8C,$31,$E8,$7F   ;85A367|        |      ;
                       db $FF,$03,$FF,$50,$71,$44,$00,$00   ;85A36F|        |      ;
                       db $00,$00,$FF,$3F,$5A,$03,$10,$02   ;85A377|        |      ;
                       db $08,$01,$00,$00,$00,$00,$5A,$6B   ;85A37F|        |      ;
                       db $0F,$63,$2A,$03,$67,$02,$65,$01   ;85A387|        |      ;
                       db $00,$00                           ;85A38F|        |      ;
 
       CODE_FL_85A391:
                       REP #$30                             ;85A391|C230    |      ;
                       PHB                                  ;85A393|8B      |      ;
                       PHK                                  ;85A394|4B      |      ;
                       PLB                                  ;85A395|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;85A396|2261BB80|80BB61;
                       dl $0002BA                           ;85A39A|        |0002BA;
                       dl PTR24_85A51B                      ;85A39D|        |85A51B;
                       dl $7F5D00                           ;85A3A0|        |7F5D00;
                       REP #$30                             ;85A3A3|C230    |      ;
                       PHB                                  ;85A3A5|8B      |      ;
                       PHK                                  ;85A3A6|4B      |      ;
                       PLB                                  ;85A3A7|AB      |      ;
                       LDY.W #$A3B2                         ;85A3A8|A0B2A3  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A3AB|22CAA080|80A0CA;
                       PLB                                  ;85A3AF|AB      |      ;
                       BRA +                                ;85A3B0|8008    |85A3BA;
                       db $00,$5D,$7F,$00,$20,$80,$00,$50   ;85A3B2|        |      ;
 
                     + JSL.L StartDecompressionAlternate    ;85A3BA|2261BB80|80BB61;
                       dl $0002BC                           ;85A3BE|        |0002BC;
                       dl PTR24_85A51B                      ;85A3C1|        |85A51B;
                       dl $7F5D00                           ;85A3C4|        |7F5D00;
                       REP #$30                             ;85A3C7|C230    |      ;
                       PHB                                  ;85A3C9|8B      |      ;
                       PHK                                  ;85A3CA|4B      |      ;
                       PLB                                  ;85A3CB|AB      |      ;
                       LDY.W #$A3D6                         ;85A3CC|A0D6A3  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A3CF|22CAA080|80A0CA;
                       PLB                                  ;85A3D3|AB      |      ;
                       BRA +                                ;85A3D4|8008    |85A3DE;
                       db $00,$5D,$7F,$00,$20,$80,$00,$40   ;85A3D6|        |      ;
 
                     + JSL.L StartDecompressionAlternate    ;85A3DE|2261BB80|80BB61;
                       dl $0002BA                           ;85A3E2|        |0002BA;
                       dl PTR24_85A542                      ;85A3E5|        |85A542;
                       dl $7F5D00                           ;85A3E8|        |7F5D00;
                       REP #$30                             ;85A3EB|C230    |      ;
                       LDY.W #$0020                         ;85A3ED|A02000  |      ;
                       LDX.W #$0000                         ;85A3F0|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A3F3|BF005D7F|7F5D00;
                       STA.L $7E87B6,X                      ;85A3F7|9FB6877E|7E87B6;
                       INX                                  ;85A3FB|E8      |      ;
                       DEY                                  ;85A3FC|88      |      ;
                       INX                                  ;85A3FD|E8      |      ;
                       DEY                                  ;85A3FE|88      |      ;
                       BNE -                                ;85A3FF|D0F2    |85A3F3;
                       LDY.W #$0020                         ;85A401|A02000  |      ;
                       LDX.W #$0000                         ;85A404|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A407|BF005D7F|7F5D00;
                       STA.L $7E501C,X                      ;85A40B|9F1C507E|7E501C;
                       INX                                  ;85A40F|E8      |      ;
                       DEY                                  ;85A410|88      |      ;
                       INX                                  ;85A411|E8      |      ;
                       DEY                                  ;85A412|88      |      ;
                       BNE -                                ;85A413|D0F2    |85A407;
                       LDY.W #$0020                         ;85A415|A02000  |      ;
                       LDX.W #$0000                         ;85A418|A20000  |      ;
 
                     - LDA.L $7F5D20,X                      ;85A41B|BF205D7F|7F5D20;
                       STA.L $7E503C,X                      ;85A41F|9F3C507E|7E503C;
                       INX                                  ;85A423|E8      |      ;
                       DEY                                  ;85A424|88      |      ;
                       INX                                  ;85A425|E8      |      ;
                       DEY                                  ;85A426|88      |      ;
                       BNE -                                ;85A427|D0F2    |85A41B;
                       JSL.L StartDecompressionAlternate    ;85A429|2261BB80|80BB61;
                       dl $0002BC                           ;85A42D|        |0002BC;
                       dl PTR24_85A542                      ;85A430|        |85A542;
                       dl $7F5D00                           ;85A433|        |7F5D00;
                       REP #$30                             ;85A436|C230    |      ;
                       LDY.W #$0020                         ;85A438|A02000  |      ;
                       LDX.W #$0000                         ;85A43B|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A43E|BF005D7F|7F5D00;
                       STA.L $7E87D6,X                      ;85A442|9FD6877E|7E87D6;
                       INX                                  ;85A446|E8      |      ;
                       DEY                                  ;85A447|88      |      ;
                       INX                                  ;85A448|E8      |      ;
                       DEY                                  ;85A449|88      |      ;
                       BNE -                                ;85A44A|D0F2    |85A43E;
                       LDY.W #$0020                         ;85A44C|A02000  |      ;
                       LDX.W #$0000                         ;85A44F|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A452|BF005D7F|7F5D00;
                       STA.L $7E505C,X                      ;85A456|9F5C507E|7E505C;
                       INX                                  ;85A45A|E8      |      ;
                       DEY                                  ;85A45B|88      |      ;
                       INX                                  ;85A45C|E8      |      ;
                       DEY                                  ;85A45D|88      |      ;
                       BNE -                                ;85A45E|D0F2    |85A452;
                       LDY.W #$0020                         ;85A460|A02000  |      ;
                       LDX.W #$0000                         ;85A463|A20000  |      ;
 
                     - LDA.L $7F5D20,X                      ;85A466|BF205D7F|7F5D20;
                       STA.L $7E507C,X                      ;85A46A|9F7C507E|7E507C;
                       INX                                  ;85A46E|E8      |      ;
                       DEY                                  ;85A46F|88      |      ;
                       INX                                  ;85A470|E8      |      ;
                       DEY                                  ;85A471|88      |      ;
                       BNE -                                ;85A472|D0F2    |85A466;
                       JSL.L StartDecompressionAlternate    ;85A474|2261BB80|80BB61;
                       dl $0002BA                           ;85A478|        |0002BA;
                       dl PTR24_85A569                      ;85A47B|        |85A569;
                       dl $7F5D00                           ;85A47E|        |7F5D00;
                       REP #$30                             ;85A481|C230    |      ;
                       LDA.W #$0018                         ;85A483|A91800  |      ;
                       STA.B $00                            ;85A486|8500    |000000;
                       LDX.W #$0000                         ;85A488|A20000  |      ;
                       STX.B $02                            ;85A48B|8602    |000002;
                       LDA.W #$0018                         ;85A48D|A91800  |      ;
                       DEC A                                ;85A490|3A      |      ;
                       DEC A                                ;85A491|3A      |      ;
                       STA.B $04                            ;85A492|8504    |000004;
 
                     - LDY.W #$0018                         ;85A494|A01800  |      ;
 
                    -- LDX.B $02                            ;85A497|A602    |000002;
                       LDA.L $7F5D00,X                      ;85A499|BF005D7F|7F5D00;
                       AND.W #$E0FF                         ;85A49D|29FFE0  |      ;
                       ORA.W #$1B00                         ;85A4A0|09001B  |      ;
                       EOR.W #$4000                         ;85A4A3|490040  |      ;
                       LDX.B $04                            ;85A4A6|A604    |000004;
                       STA.L $7E28C2,X                      ;85A4A8|9FC2287E|7E28C2;
                       LDX.B $02                            ;85A4AC|A602    |000002;
                       INX                                  ;85A4AE|E8      |      ;
                       INX                                  ;85A4AF|E8      |      ;
                       STX.B $02                            ;85A4B0|8602    |000002;
                       LDX.B $04                            ;85A4B2|A604    |000004;
                       DEX                                  ;85A4B4|CA      |      ;
                       DEX                                  ;85A4B5|CA      |      ;
                       STX.B $04                            ;85A4B6|8604    |000004;
                       DEY                                  ;85A4B8|88      |      ;
                       DEY                                  ;85A4B9|88      |      ;
                       BNE --                               ;85A4BA|D0DB    |85A497;
                       LDA.W #$0018                         ;85A4BC|A91800  |      ;
                       ASL A                                ;85A4BF|0A      |      ;
                       CLC                                  ;85A4C0|18      |      ;
                       ADC.W #$0028                         ;85A4C1|692800  |      ;
                       CLC                                  ;85A4C4|18      |      ;
                       ADC.B $04                            ;85A4C5|6504    |000004;
                       STA.B $04                            ;85A4C7|8504    |000004;
                       DEC.B $00                            ;85A4C9|C600    |000000;
                       BNE -                                ;85A4CB|D0C7    |85A494;
                       JSL.L StartDecompressionAlternate    ;85A4CD|2261BB80|80BB61;
                       dl $0002BC                           ;85A4D1|        |0002BC;
                       dl PTR24_85A569                      ;85A4D4|        |85A569;
                       dl $7F5D00                           ;85A4D7|        |7F5D00;
                       REP #$30                             ;85A4DA|C230    |      ;
                       LDA.W #$0018                         ;85A4DC|A91800  |      ;
                       STA.B $00                            ;85A4DF|8500    |000000;
                       LDX.W #$0000                         ;85A4E1|A20000  |      ;
                       STX.B $02                            ;85A4E4|8602    |000002;
                       STX.B $04                            ;85A4E6|8604    |000004;
 
                     - LDY.W #$0018                         ;85A4E8|A01800  |      ;
 
                    -- LDX.B $02                            ;85A4EB|A602    |000002;
                       LDA.L $7F5D00,X                      ;85A4ED|BF005D7F|7F5D00;
                       AND.W #$E0FF                         ;85A4F1|29FFE0  |      ;
                       ORA.W #$1E00                         ;85A4F4|09001E  |      ;
                       LDX.B $04                            ;85A4F7|A604    |000004;
                       STA.L $7E28E6,X                      ;85A4F9|9FE6287E|7E28E6;
                       LDX.B $02                            ;85A4FD|A602    |000002;
                       INX                                  ;85A4FF|E8      |      ;
                       INX                                  ;85A500|E8      |      ;
                       STX.B $02                            ;85A501|8602    |000002;
                       LDX.B $04                            ;85A503|A604    |000004;
                       INX                                  ;85A505|E8      |      ;
                       INX                                  ;85A506|E8      |      ;
                       STX.B $04                            ;85A507|8604    |000004;
                       DEY                                  ;85A509|88      |      ;
                       DEY                                  ;85A50A|88      |      ;
                       BNE --                               ;85A50B|D0DE    |85A4EB;
                       LDA.B $04                            ;85A50D|A504    |000004;
                       CLC                                  ;85A50F|18      |      ;
                       ADC.W #$0028                         ;85A510|692800  |      ;
                       STA.B $04                            ;85A513|8504    |000004;
                       DEC.B $00                            ;85A515|C600    |000000;
                       BNE -                                ;85A517|D0CF    |85A4E8;
                       PLB                                  ;85A519|AB      |      ;
                       RTL                                  ;85A51A|6B      |      ;
         PTR24_85A51B:
                       dl CompGFX_LakituGraphic             ;85A51B|        |95B158;
                       dl CompGFX_BumptyGraphic             ;85A51E|        |9587E9;
                       dl CompGFX_PoochyGraphic             ;85A521|        |94F76A;
                       dl CompGFX_FlyingWigglerGraphic      ;85A524|        |94E13A;
                       dl CompGFX_FroggyGraphic             ;85A527|        |94D3B7;
                       dl CompGFX_GargantuaBlarggGraphic    ;85A52A|        |959A8F;
                       dl CompGFX_LungeFishGraphic          ;85A52D|        |95C1EF;
                       dl CompGFX_RaphaelRavenGraphic       ;85A530|        |95D2E8;
                       dl CompGFX_HookbillKoopaGraphic      ;85A533|        |95FDB1;
                       dl CompGFX_NavalPiranhaGraphic       ;85A536|        |96926F;
                       dl CompGFX_KamekGraphic              ;85A539|        |96A7AC;
                       dl CompGFX_BowserGraphic             ;85A53C|        |95E6E5;
                       dl CompGFX_YoshiGraphic              ;85A53F|        |94C0F2;
         PTR24_85A542:
                       dl DATA8_95C042                      ;85A542|        |95C042;
                       dl DATA8_9598D2                      ;85A545|        |9598D2;
                       dl DATA8_958646                      ;85A548|        |958646;
                       dl DATA8_94F5B7                      ;85A54B|        |94F5B7;
                       dl DATA8_94DFA7                      ;85A54E|        |94DFA7;
                       dl DATA8_95AF98                      ;85A551|        |95AF98;
                       dl DATA8_95D149                      ;85A554|        |95D149;
                       dl DATA8_95E51F                      ;85A557|        |95E51F;
                       dl DATA8_9690CE                      ;85A55A|        |9690CE;
                       dl DATA8_96A612                      ;85A55D|        |96A612;
                       dl DATA8_96B9A9                      ;85A560|        |96B9A9;
                       dl DATA8_95FBF3                      ;85A563|        |95FBF3;
                       dl DATA8_94D225                      ;85A566|        |94D225;
         PTR24_85A569:
                       dl DATA8_95C084                      ;85A569|        |95C084;
                       dl DATA8_959914                      ;85A56C|        |959914;
                       dl DATA8_958688                      ;85A56F|        |958688;
                       dl DATA8_94F5F9                      ;85A572|        |94F5F9;
                       dl DATA8_94DFE9                      ;85A575|        |94DFE9;
                       dl DATA8_95AFDA                      ;85A578|        |95AFDA;
                       dl DATA8_95D18B                      ;85A57B|        |95D18B;
                       dl DATA8_95E561                      ;85A57E|        |95E561;
                       dl DATA8_96910E                      ;85A581|        |96910E;
                       dl DATA8_96A654                      ;85A584|        |96A654;
                       dl DATA8_96B9EB                      ;85A587|        |96B9EB;
                       dl DATA8_95FC35                      ;85A58A|        |95FC35;
                       dl DATA8_94D267                      ;85A58D|        |94D267;
 
       CODE_FL_85A590:
                       REP #$30                             ;85A590|C230    |      ;
                       PHB                                  ;85A592|8B      |      ;
                       PHK                                  ;85A593|4B      |      ;
                       PLB                                  ;85A594|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;85A595|2261BB80|80BB61;
                       dl $0002BE                           ;85A599|        |0002BE;
                       dl PTR24_85A733                      ;85A59C|        |85A733;
                       dl $7F5D00                           ;85A59F|        |7F5D00;
                       REP #$30                             ;85A5A2|C230    |      ;
                       PHB                                  ;85A5A4|8B      |      ;
                       PHK                                  ;85A5A5|4B      |      ;
                       PLB                                  ;85A5A6|AB      |      ;
                       LDY.W #$A5B1                         ;85A5A7|A0B1A5  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A5AA|22CAA080|80A0CA;
                       PLB                                  ;85A5AE|AB      |      ;
                       BRA +                                ;85A5AF|8008    |85A5B9;
                       db $00,$5D,$7F,$00,$08,$80,$00,$3C   ;85A5B1|        |      ;
 
                     + JSL.L StartDecompressionAlternate    ;85A5B9|2261BB80|80BB61;
                       dl $0002BE                           ;85A5BD|        |0002BE;
                       dl PTR24_85A781                      ;85A5C0|        |85A781;
                       dl $7F5D00                           ;85A5C3|        |7F5D00;
                       REP #$30                             ;85A5C6|C230    |      ;
                       JSR.W CODE_FN_85A9A5                 ;85A5C8|20A5A9  |85A9A5;
                       JSR.W CODE_FN_85A8B9                 ;85A5CB|20B9A8  |85A8B9;
                       PHB                                  ;85A5CE|8B      |      ;
                       PHK                                  ;85A5CF|4B      |      ;
                       PLB                                  ;85A5D0|AB      |      ;
                       LDY.W #$A5DB                         ;85A5D1|A0DBA5  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A5D4|22CAA080|80A0CA;
                       PLB                                  ;85A5D8|AB      |      ;
                       BRA +                                ;85A5D9|8008    |85A5E3;
                       db $00,$28,$7E,$00,$08,$80,$00,$7C   ;85A5DB|        |      ;
 
                     + JSL.L StartDecompressionAlternate    ;85A5E3|2261BB80|80BB61;
                       dl $0002BE                           ;85A5E7|        |0002BE;
                       dl PTR24_85A7A8                      ;85A5EA|        |85A7A8;
                       dl $7F5D00                           ;85A5ED|        |7F5D00;
                       REP #$30                             ;85A5F0|C230    |      ;
                       JSR.W CODE_FN_85A9A5                 ;85A5F2|20A5A9  |85A9A5;
                       JSR.W CODE_FN_85A8B9                 ;85A5F5|20B9A8  |85A8B9;
                       PHB                                  ;85A5F8|8B      |      ;
                       PHK                                  ;85A5F9|4B      |      ;
                       PLB                                  ;85A5FA|AB      |      ;
                       LDY.W #$A605                         ;85A5FB|A005A6  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A5FE|22CAA080|80A0CA;
                       PLB                                  ;85A602|AB      |      ;
                       BRA +                                ;85A603|8008    |85A60D;
                       db $00,$28,$7E,$00,$08,$80,$00,$68   ;85A605|        |      ;
 
                     + JSL.L StartDecompressionAlternate    ;85A60D|2261BB80|80BB61;
                       dl $0002BE                           ;85A611|        |0002BE;
                       dl PTR24_85A75A                      ;85A614|        |85A75A;
                       dl $7F5D00                           ;85A617|        |7F5D00;
                       REP #$30                             ;85A61A|C230    |      ;
                       JSR.W CODE_FN_85A9A5                 ;85A61C|20A5A9  |85A9A5;
                       JSR.W CODE_FN_85A8B9                 ;85A61F|20B9A8  |85A8B9;
                       PHB                                  ;85A622|8B      |      ;
                       PHK                                  ;85A623|4B      |      ;
                       PLB                                  ;85A624|AB      |      ;
                       LDY.W #$A62F                         ;85A625|A02FA6  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85A628|22CAA080|80A0CA;
                       PLB                                  ;85A62C|AB      |      ;
                       BRA +                                ;85A62D|8008    |85A637;
                       db $00,$28,$7E,$00,$08,$80,$00,$78   ;85A62F|        |      ;
 
                     + JSL.L StartDecompressionAlternate    ;85A637|2261BB80|80BB61;
                       dl $0002BE                           ;85A63B|        |0002BE;
                       dl PTR24_85A7CF                      ;85A63E|        |85A7CF;
                       dl $7F5D00                           ;85A641|        |7F5D00;
                       REP #$30                             ;85A644|C230    |      ;
                       LDY.W #$0020                         ;85A646|A02000  |      ;
                       LDX.W #$0000                         ;85A649|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A64C|BF005D7F|7F5D00;
                       STA.L $7E8796,X                      ;85A650|9F96877E|7E8796;
                       INX                                  ;85A654|E8      |      ;
                       DEY                                  ;85A655|88      |      ;
                       INX                                  ;85A656|E8      |      ;
                       DEY                                  ;85A657|88      |      ;
                       BNE -                                ;85A658|D0F2    |85A64C;
                       JSL.L StartDecompressionAlternate    ;85A65A|2261BB80|80BB61;
                       dl $0002BE                           ;85A65E|        |0002BE;
                       dl PTR24_85A7F6                      ;85A661|        |85A7F6;
                       dl $7F5D00                           ;85A664|        |7F5D00;
                       REP #$30                             ;85A667|C230    |      ;
                       LDY.W #$0400                         ;85A669|A00004  |      ;
                       LDX.W #$0000                         ;85A66C|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A66F|BF005D7F|7F5D00;
                       STA.L $7E391C,X                      ;85A673|9F1C397E|7E391C;
                       INX                                  ;85A677|E8      |      ;
                       DEY                                  ;85A678|88      |      ;
                       INX                                  ;85A679|E8      |      ;
                       DEY                                  ;85A67A|88      |      ;
                       BNE -                                ;85A67B|D0F2    |85A66F;
                       JSL.L StartDecompressionAlternate    ;85A67D|2261BB80|80BB61;
                       dl $0002BE                           ;85A681|        |0002BE;
                       dl PTR24_85A81D                      ;85A684|        |85A81D;
                       dl $7F5D00                           ;85A687|        |7F5D00;
                       REP #$30                             ;85A68A|C230    |      ;
                       LDY.W #$0200                         ;85A68C|A00002  |      ;
                       LDX.W #$0000                         ;85A68F|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A692|BF005D7F|7F5D00;
                       STA.L $7E4C1C,X                      ;85A696|9F1C4C7E|7E4C1C;
                       INX                                  ;85A69A|E8      |      ;
                       DEY                                  ;85A69B|88      |      ;
                       INX                                  ;85A69C|E8      |      ;
                       DEY                                  ;85A69D|88      |      ;
                       BNE -                                ;85A69E|D0F2    |85A692;
                       LDY.W #$0200                         ;85A6A0|A00002  |      ;
                       LDX.W #$0000                         ;85A6A3|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A6A6|BF005D7F|7F5D00;
                       STA.L $7E481C,X                      ;85A6AA|9F1C487E|7E481C;
                       INX                                  ;85A6AE|E8      |      ;
                       DEY                                  ;85A6AF|88      |      ;
                       INX                                  ;85A6B0|E8      |      ;
                       DEY                                  ;85A6B1|88      |      ;
                       BNE -                                ;85A6B2|D0F2    |85A6A6;
                       JSL.L StartDecompressionAlternate    ;85A6B4|2261BB80|80BB61;
                       dl $0002BE                           ;85A6B8|        |0002BE;
                       dl PTR24_85A844                      ;85A6BB|        |85A844;
                       dl $7F5D00                           ;85A6BE|        |7F5D00;
                       REP #$30                             ;85A6C1|C230    |      ;
                       LDY.W #$0200                         ;85A6C3|A00002  |      ;
                       LDX.W #$0000                         ;85A6C6|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A6C9|BF005D7F|7F5D00;
                       STA.L $7E4E1C,X                      ;85A6CD|9F1C4E7E|7E4E1C;
                       INX                                  ;85A6D1|E8      |      ;
                       DEY                                  ;85A6D2|88      |      ;
                       INX                                  ;85A6D3|E8      |      ;
                       DEY                                  ;85A6D4|88      |      ;
                       BNE -                                ;85A6D5|D0F2    |85A6C9;
                       LDY.W #$0200                         ;85A6D7|A00002  |      ;
                       LDX.W #$0000                         ;85A6DA|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A6DD|BF005D7F|7F5D00;
                       STA.L $7E4A1C,X                      ;85A6E1|9F1C4A7E|7E4A1C;
                       INX                                  ;85A6E5|E8      |      ;
                       DEY                                  ;85A6E6|88      |      ;
                       INX                                  ;85A6E7|E8      |      ;
                       DEY                                  ;85A6E8|88      |      ;
                       BNE -                                ;85A6E9|D0F2    |85A6DD;
                       JSL.L StartDecompressionAlternate    ;85A6EB|2261BB80|80BB61;
                       dl $0002BE                           ;85A6EF|        |0002BE;
                       dl PTR24_85A86B                      ;85A6F2|        |85A86B;
                       dl $7F5D00                           ;85A6F5|        |7F5D00;
                       REP #$30                             ;85A6F8|C230    |      ;
                       LDY.W #$0200                         ;85A6FA|A00002  |      ;
                       LDX.W #$0000                         ;85A6FD|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A700|BF005D7F|7F5D00;
                       STA.L $7E441C,X                      ;85A704|9F1C447E|7E441C;
                       INX                                  ;85A708|E8      |      ;
                       DEY                                  ;85A709|88      |      ;
                       INX                                  ;85A70A|E8      |      ;
                       DEY                                  ;85A70B|88      |      ;
                       BNE -                                ;85A70C|D0F2    |85A700;
                       JSL.L StartDecompressionAlternate    ;85A70E|2261BB80|80BB61;
                       dl $0002BE                           ;85A712|        |0002BE;
                       dl PTR24_85A892                      ;85A715|        |85A892;
                       dl $7F5D00                           ;85A718|        |7F5D00;
                       REP #$30                             ;85A71B|C230    |      ;
                       LDY.W #$0200                         ;85A71D|A00002  |      ;
                       LDX.W #$0000                         ;85A720|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A723|BF005D7F|7F5D00;
                       STA.L $7E461C,X                      ;85A727|9F1C467E|7E461C;
                       INX                                  ;85A72B|E8      |      ;
                       DEY                                  ;85A72C|88      |      ;
                       INX                                  ;85A72D|E8      |      ;
                       DEY                                  ;85A72E|88      |      ;
                       BNE -                                ;85A72F|D0F2    |85A723;
                       PLB                                  ;85A731|AB      |      ;
                       RTL                                  ;85A732|6B      |      ;
         PTR24_85A733:
                       dl DATA8_8CFA52                      ;85A733|        |8CFA52;
                       dl DATA8_8D9D00                      ;85A736|        |8D9D00;
                       dl DATA8_8D82F9                      ;85A739|        |8D82F9;
                       dl DATA8_8D9293                      ;85A73C|        |8D9293;
                       dl DATA8_8D8AFB                      ;85A73F|        |8D8AFB;
                       dl DATA8_8DB936                      ;85A742|        |8DB936;
                       dl DATA8_8DB0C9                      ;85A745|        |8DB0C9;
                       dl DATA8_8DA852                      ;85A748|        |8DA852;
                       dl DATA8_8DCF88                      ;85A74B|        |8DCF88;
                       dl DATA8_8DCF88                      ;85A74E|        |8DCF88;
                       dl DATA8_8DCF88                      ;85A751|        |8DCF88;
                       dl DATA8_8DC422                      ;85A754|        |8DC422;
                       dl DATA8_8CF062                      ;85A757|        |8CF062;
         PTR24_85A75A:
                       dl DATA8_8D808C                      ;85A75A|        |8D808C;
                       dl DATA8_8DA3AD                      ;85A75D|        |8DA3AD;
                       dl DATA8_8D87CE                      ;85A760|        |8D87CE;
                       dl DATA8_8D9A33                      ;85A763|        |8D9A33;
                       dl DATA8_8D8F09                      ;85A766|        |8D8F09;
                       dl DATA8_8DBFC9                      ;85A769|        |8DBFC9;
                       dl DATA8_8DB638                      ;85A76C|        |8DB638;
                       dl DATA8_8DAD90                      ;85A76F|        |8DAD90;
                       dl DATA8_8DD447                      ;85A772|        |8DD447;
                       dl DATA8_8DD447                      ;85A775|        |8DD447;
                       dl DATA8_8DD447                      ;85A778|        |8DD447;
                       dl DATA8_8DCB76                      ;85A77B|        |8DCB76;
                       dl DATA8_8CF6EF                      ;85A77E|        |8CF6EF;
         PTR24_85A781:
                       dl DATA8_8D81C3                      ;85A781|        |8D81C3;
                       dl DATA8_8DA538                      ;85A784|        |8DA538;
                       dl DATA8_8D88DD                      ;85A787|        |8D88DD;
                       dl DATA8_8D9B9A                      ;85A78A|        |8D9B9A;
                       dl DATA8_8D903F                      ;85A78D|        |8D903F;
                       dl DATA8_8DC138                      ;85A790|        |8DC138;
                       dl DATA8_8DB739                      ;85A793|        |8DB739;
                       dl DATA8_8DAEA4                      ;85A796|        |8DAEA4;
                       dl DATA8_8DD447                      ;85A799|        |8DD447;
                       dl DATA8_8DD447                      ;85A79C|        |8DD447;
                       dl DATA8_8DD447                      ;85A79F|        |8DD447;
                       dl DATA8_8DCCC8                      ;85A7A2|        |8DCCC8;
                       dl DATA8_8CF814                      ;85A7A5|        |8CF814;
         PTR24_85A7A8:
                       dl DATA8_8D81C3                      ;85A7A8|        |8D81C3;
                       dl DATA8_8DA6C8                      ;85A7AB|        |8DA6C8;
                       dl DATA8_8D89EC                      ;85A7AE|        |8D89EC;
                       dl DATA8_8D9B9A                      ;85A7B1|        |8D9B9A;
                       dl DATA8_8D9178                      ;85A7B4|        |8D9178;
                       dl DATA8_8DC2AD                      ;85A7B7|        |8DC2AD;
                       dl DATA8_8DB834                      ;85A7BA|        |8DB834;
                       dl DATA8_8DAFB5                      ;85A7BD|        |8DAFB5;
                       dl DATA8_8DD447                      ;85A7C0|        |8DD447;
                       dl DATA8_8DD447                      ;85A7C3|        |8DD447;
                       dl DATA8_8DD447                      ;85A7C6|        |8DD447;
                       dl DATA8_8DCE36                      ;85A7C9|        |8DCE36;
                       dl DATA8_8CF939                      ;85A7CC|        |8CF939;
         PTR24_85A7CF:
                       dl DATA8_8D806A                      ;85A7CF|        |8D806A;
                       dl DATA8_8DA38B                      ;85A7D2|        |8DA38B;
                       dl DATA8_8D87AC                      ;85A7D5|        |8D87AC;
                       dl DATA8_8D9A11                      ;85A7D8|        |8D9A11;
                       dl DATA8_8D8EE9                      ;85A7DB|        |8D8EE9;
                       dl DATA8_8DBFA8                      ;85A7DE|        |8DBFA8;
                       dl DATA8_8DB617                      ;85A7E1|        |8DB617;
                       dl DATA8_8DAD6E                      ;85A7E4|        |8DAD6E;
                       dl DATA8_8DD425                      ;85A7E7|        |8DD425;
                       dl DATA8_8DD425                      ;85A7EA|        |8DD425;
                       dl DATA8_8DD425                      ;85A7ED|        |8DD425;
                       dl DATA8_8DCB54                      ;85A7F0|        |8DCB54;
                       dl DATA8_8CF6CD                      ;85A7F3|        |8CF6CD;
         PTR24_85A7F6:
                       dl DATA8_8CFE9B                      ;85A7F6|        |8CFE9B;
                       dl DATA8_8DA251                      ;85A7F9|        |8DA251;
                       dl DATA8_8D86CC                      ;85A7FC|        |8D86CC;
                       dl DATA8_8D9833                      ;85A7FF|        |8D9833;
                       dl DATA8_8D8E18                      ;85A802|        |8D8E18;
                       dl DATA8_8DBE8E                      ;85A805|        |8DBE8E;
                       dl DATA8_8DB513                      ;85A808|        |8DB513;
                       dl DATA8_8DAC9F                      ;85A80B|        |8DAC9F;
                       dl DATA8_8DD30A                      ;85A80E|        |8DD30A;
                       dl DATA8_8DD30A                      ;85A811|        |8DD30A;
                       dl DATA8_8DD30A                      ;85A814|        |8DD30A;
                       dl DATA8_8DC9EF                      ;85A817|        |8DC9EF;
                       dl DATA8_8CF58F                      ;85A81A|        |8CF58F;
         PTR24_85A81D:
                       dl DATA8_96BDA6                      ;85A81D|        |96BDA6;
                       dl DATA8_96BCDE                      ;85A820|        |96BCDE;
                       dl DATA8_96BC82                      ;85A823|        |96BC82;
                       dl DATA8_96BC07                      ;85A826|        |96BC07;
                       dl DATA8_96BB9F                      ;85A829|        |96BB9F;
                       dl DATA8_96BD3F                      ;85A82C|        |96BD3F;
                       dl DATA8_96BE0A                      ;85A82F|        |96BE0A;
                       dl DATA8_96BE7B                      ;85A832|        |96BE7B;
                       dl DATA8_96BF4A                      ;85A835|        |96BF4A;
                       dl DATA8_96BFB8                      ;85A838|        |96BFB8;
                       dl DATA8_96C025                      ;85A83B|        |96C025;
                       dl DATA8_96BEEC                      ;85A83E|        |96BEEC;
                       dl DATA8_96BB31                      ;85A841|        |96BB31;
         PTR24_85A844:
                       dl DATA8_96BDE4                      ;85A844|        |96BDE4;
                       dl DATA8_96BD1B                      ;85A847|        |96BD1B;
                       dl DATA8_96BCBD                      ;85A84A|        |96BCBD;
                       dl DATA8_96BC4D                      ;85A84D|        |96BC4D;
                       dl DATA8_96BBD7                      ;85A850|        |96BBD7;
                       dl DATA8_96BD78                      ;85A853|        |96BD78;
                       dl DATA8_96BE4B                      ;85A856|        |96BE4B;
                       dl DATA8_96BEBC                      ;85A859|        |96BEBC;
                       dl DATA8_96BF80                      ;85A85C|        |96BF80;
                       dl DATA8_96BFF3                      ;85A85F|        |96BFF3;
                       dl DATA8_96C065                      ;85A862|        |96C065;
                       dl DATA8_96BF14                      ;85A865|        |96BF14;
                       dl DATA8_96BB6A                      ;85A868|        |96BB6A;
         PTR24_85A86B:
                       dl DATA8_96C293                      ;85A86B|        |96C293;
                       dl DATA8_96C1F3                      ;85A86E|        |96C1F3;
                       dl DATA8_96C1AC                      ;85A871|        |96C1AC;
                       dl DATA8_96C152                      ;85A874|        |96C152;
                       dl DATA8_96C0F9                      ;85A877|        |96C0F9;
                       dl DATA8_96C240                      ;85A87A|        |96C240;
                       dl DATA8_96C2DE                      ;85A87D|        |96C2DE;
                       dl DATA8_96C330                      ;85A880|        |96C330;
                       dl DATA8_96C3CF                      ;85A883|        |96C3CF;
                       dl DATA8_96C43A                      ;85A886|        |96C43A;
                       dl DATA8_96C49E                      ;85A889|        |96C49E;
                       dl DATA8_96C382                      ;85A88C|        |96C382;
                       dl DATA8_96C09D                      ;85A88F|        |96C09D;
         PTR24_85A892:
                       dl DATA8_96C2BB                      ;85A892|        |96C2BB;
                       dl DATA8_96C220                      ;85A895|        |96C220;
                       dl DATA8_96C1D7                      ;85A898|        |96C1D7;
                       dl DATA8_96C181                      ;85A89B|        |96C181;
                       dl DATA8_96C128                      ;85A89E|        |96C128;
                       dl DATA8_96C270                      ;85A8A1|        |96C270;
                       dl DATA8_96C309                      ;85A8A4|        |96C309;
                       dl DATA8_96C35B                      ;85A8A7|        |96C35B;
                       dl DATA8_96C401                      ;85A8AA|        |96C401;
                       dl DATA8_96C46B                      ;85A8AD|        |96C46B;
                       dl DATA8_96C4D4                      ;85A8B0|        |96C4D4;
                       dl DATA8_96C3A5                      ;85A8B3|        |96C3A5;
                       dl DATA8_96C0CB                      ;85A8B6|        |96C0CB;
 
       CODE_FN_85A8B9:
                       RTS                                  ;85A8B9|60      |      ;
                       db $A2,$1A,$03,$A9,$0B,$0C,$9F,$00   ;85A8BA|        |      ;
                       db $28,$7E,$9F,$02,$28,$7E,$9F,$04   ;85A8C2|        |      ;
                       db $28,$7E,$9F,$06,$28,$7E,$9F,$08   ;85A8CA|        |      ;
                       db $28,$7E,$9F,$0A,$28,$7E,$A9,$48   ;85A8D2|        |      ;
                       db $0C,$9F,$40,$28,$7E,$A9,$0B,$0C   ;85A8DA|        |00409F;
                       db $9F,$42,$28,$7E,$9F,$44,$28,$7E   ;85A8E2|        |7E2842;
                       db $9F,$46,$28,$7E,$9F,$48,$28,$7E   ;85A8EA|        |7E2846;
                       db $9F,$4A,$28,$7E,$A9,$48,$0C,$9F   ;85A8F2|        |7E284A;
                       db $80,$28,$7E,$A9,$0B,$0C,$9F,$82   ;85A8FA|        |85A924;
                       db $28,$7E,$9F,$84,$28,$7E,$9F,$86   ;85A902|        |      ;
                       db $28,$7E,$9F,$88,$28,$7E,$9F,$8A   ;85A90A|        |      ;
                       db $28,$7E,$A9,$0B,$0C,$9F,$C0,$28   ;85A912|        |      ;
                       db $7E,$9F,$C2,$28,$7E,$9F,$C4,$28   ;85A91A|        |00C29F;
                       db $7E,$9F,$C6,$28,$7E,$9F,$C8,$28   ;85A922|        |00C69F;
                       db $7E,$9F,$CA,$28,$7E,$A2,$1A,$04   ;85A92A|        |00CA9F;
                       db $A9,$0B,$10,$9F,$00,$28,$7E,$9F   ;85A932|        |      ;
                       db $02,$28,$7E,$9F,$04,$28,$7E,$9F   ;85A93A|        |      ;
                       db $06,$28,$7E,$9F,$08,$28,$7E,$9F   ;85A942|        |000028;
                       db $0A,$28,$7E,$A9,$0B,$10,$9F,$40   ;85A94A|        |      ;
                       db $28,$7E,$9F,$42,$28,$7E,$9F,$44   ;85A952|        |      ;
                       db $28,$7E,$9F,$46,$28,$7E,$9F,$48   ;85A95A|        |      ;
                       db $28,$7E,$A9,$48,$50,$9F,$4A,$28   ;85A962|        |      ;
                       db $7E,$A9,$0B,$10,$9F,$80,$28,$7E   ;85A96A|        |000BA9;
                       db $9F,$82,$28,$7E,$9F,$84,$28,$7E   ;85A972|        |7E2882;
                       db $9F,$86,$28,$7E,$9F,$88,$28,$7E   ;85A97A|        |7E2886;
                       db $A9,$48,$50,$9F,$8A,$28,$7E,$A9   ;85A982|        |      ;
                       db $0B,$10,$9F,$C0,$28,$7E,$9F,$C2   ;85A98A|        |      ;
                       db $28,$7E,$9F,$C4,$28,$7E,$9F,$C6   ;85A992|        |      ;
                       db $28,$7E,$9F,$C8,$28,$7E,$9F,$CA   ;85A99A|        |      ;
                       db $28,$7E,$60                       ;85A9A2|        |      ;
 
       CODE_FN_85A9A5:
                       LDX.W #$0000                         ;85A9A5|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A9A8|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85A9AC|9F00287E|7E2800;
                       INX                                  ;85A9B0|E8      |      ;
                       INX                                  ;85A9B1|E8      |      ;
                       CPX.W #$00C0                         ;85A9B2|E0C000  |      ;
                       BNE -                                ;85A9B5|D0F1    |85A9A8;
                       LDY.W #$001D                         ;85A9B7|A01D00  |      ;
 
                     - LDA.L $7F5D00,X                      ;85A9BA|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85A9BE|9F00287E|7E2800;
                       TXA                                  ;85A9C2|8A      |      ;
                       CLC                                  ;85A9C3|18      |      ;
                       ADC.W #$001A                         ;85A9C4|691A00  |      ;
                       TAX                                  ;85A9C7|AA      |      ;
                       LDA.L $7F5D00,X                      ;85A9C8|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85A9CC|9F00287E|7E2800;
                       INX                                  ;85A9D0|E8      |      ;
                       INX                                  ;85A9D1|E8      |      ;
                       LDA.L $7F5D00,X                      ;85A9D2|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85A9D6|9F00287E|7E2800;
                       INX                                  ;85A9DA|E8      |      ;
                       INX                                  ;85A9DB|E8      |      ;
                       LDA.L $7F5D00,X                      ;85A9DC|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85A9E0|9F00287E|7E2800;
                       INX                                  ;85A9E4|E8      |      ;
                       INX                                  ;85A9E5|E8      |      ;
                       LDA.L $7F5D00,X                      ;85A9E6|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85A9EA|9F00287E|7E2800;
                       INX                                  ;85A9EE|E8      |      ;
                       INX                                  ;85A9EF|E8      |      ;
                       LDA.L $7F5D00,X                      ;85A9F0|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85A9F4|9F00287E|7E2800;
                       INX                                  ;85A9F8|E8      |      ;
                       INX                                  ;85A9F9|E8      |      ;
                       LDA.L $7F5D00,X                      ;85A9FA|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85A9FE|9F00287E|7E2800;
                       INX                                  ;85AA02|E8      |      ;
                       INX                                  ;85AA03|E8      |      ;
                       TXA                                  ;85AA04|8A      |      ;
                       CLC                                  ;85AA05|18      |      ;
                       ADC.W #$0018                         ;85AA06|691800  |      ;
                       TAX                                  ;85AA09|AA      |      ;
                       LDA.L $7F5D00,X                      ;85AA0A|BF005D7F|7F5D00;
                       STA.L $7E2800,X                      ;85AA0E|9F00287E|7E2800;
                       INX                                  ;85AA12|E8      |      ;
                       INX                                  ;85AA13|E8      |      ;
                       DEY                                  ;85AA14|88      |      ;
                       CPY.W #$0000                         ;85AA15|C00000  |      ;
                       BNE -                                ;85AA18|D0A0    |85A9BA;
                       RTS                                  ;85AA1A|60      |      ;
 
       CODE_FL_85AA1B:
                       REP #$30                             ;85AA1B|C230    |      ;
                       PHB                                  ;85AA1D|8B      |      ;
                       PHK                                  ;85AA1E|4B      |      ;
                       PLB                                  ;85AA1F|AB      |      ;
                       LDA.W $02C0                          ;85AA20|ADC002  |8502C0;
                       ASL A                                ;85AA23|0A      |      ;
                       TAX                                  ;85AA24|AA      |      ;
                       LDA.L DATA8_85AA5E,X                 ;85AA25|BF5EAA85|85AA5E;
                       STA.W $199C                          ;85AA29|8D9C19  |85199C;
                       JSL.L CODE_FL_8091B2                 ;85AA2C|22B29180|8091B2;
                       JSL.L CODE_FL_809CCA                 ;85AA30|22CA9C80|809CCA;
                       LDA.W Character_1P                   ;85AA34|ADBA02  |8502BA;
                       ASL A                                ;85AA37|0A      |      ;
                       TAX                                  ;85AA38|AA      |      ;
                       LDA.L DATA8_85AA78,X                 ;85AA39|BF78AA85|85AA78;
                       STA.W $199C                          ;85AA3D|8D9C19  |85199C;
                       JSL.L CODE_FL_8091B2                 ;85AA40|22B29180|8091B2;
                       JSL.L CODE_FL_809CCA                 ;85AA44|22CA9C80|809CCA;
                       LDA.W Character_2P                   ;85AA48|ADBC02  |8502BC;
                       ASL A                                ;85AA4B|0A      |      ;
                       TAX                                  ;85AA4C|AA      |      ;
                       LDA.L DATA8_85AA92,X                 ;85AA4D|BF92AA85|85AA92;
                       STA.W $199C                          ;85AA51|8D9C19  |85199C;
                       JSL.L CODE_FL_8091B2                 ;85AA54|22B29180|8091B2;
                       JSL.L CODE_FL_809CCA                 ;85AA58|22CA9C80|809CCA;
                       PLB                                  ;85AA5C|AB      |      ;
                       RTL                                  ;85AA5D|6B      |      ;
 
         DATA8_85AA5E:
                       db $0A,$00,$0E,$00,$0D,$00,$0C,$00   ;85AA5E|        |      ;
                       db $0B,$00,$11,$00,$10,$00,$0F,$00   ;85AA66|        |      ;
                       db $13,$00,$13,$00,$13,$00,$12,$00   ;85AA6E|        |      ;
                       db $08,$00                           ;85AA76|        |      ;
 
         DATA8_85AA78:
                       db $23,$00,$2B,$00,$27,$00,$29,$00   ;85AA78|        |      ;
                       db $25,$00,$2D,$00,$2F,$00,$31,$00   ;85AA80|        |      ;
                       db $33,$00                           ;85AA88|        |000000;
                       db $35,$00                           ;85AA8A|        |      ;
                       db $3C,$00,$37,$00                   ;85AA8C|        |003700;
                       db $21,$00                           ;85AA90|        |      ;
 
         DATA8_85AA92:
                       db $24,$00,$2C,$00,$28,$00,$2A,$00   ;85AA92|        |      ;
                       db $26,$00,$2E,$00,$30,$00,$32,$00   ;85AA9A|        |      ;
                       db $34,$00,$36,$00,$3D,$00,$38,$00   ;85AAA2|        |      ;
                       db $22,$00                           ;85AAAA|        |      ;
 
       CODE_FL_85AAAC:
                       REP #$30                             ;85AAAC|C230    |      ;
                       PHB                                  ;85AAAE|8B      |      ;
                       PHK                                  ;85AAAF|4B      |      ;
                       PLB                                  ;85AAB0|AB      |      ;
                       JSL.L StartDecompressionAlternate    ;85AAB1|2261BB80|80BB61;
                       dl $0002BA                           ;85AAB5|        |0002BA;
                       dl PTR24_85AB54                      ;85AAB8|        |85AB54;
                       dl $7F5D00                           ;85AABB|        |7F5D00;
                       REP #$30                             ;85AABE|C230    |      ;
                       PHB                                  ;85AAC0|8B      |      ;
                       PHK                                  ;85AAC1|4B      |      ;
                       PLB                                  ;85AAC2|AB      |      ;
                       LDY.W #$AACD                         ;85AAC3|A0CDAA  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85AAC6|22CAA080|80A0CA;
                       PLB                                  ;85AACA|AB      |      ;
                       BRA +                                ;85AACB|8008    |85AAD5;
                       db $00,$5D,$7F,$00,$10,$80,$00,$10   ;85AACD|        |      ;
 
                     + JSL.L StartDecompressionAlternate    ;85AAD5|2261BB80|80BB61;
                       dl $0002BC                           ;85AAD9|        |0002BC;
                       dl PTR24_85AB54                      ;85AADC|        |85AB54;
                       dl $7F5D00                           ;85AADF|        |7F5D00;
                       REP #$30                             ;85AAE2|C230    |      ;
                       PHB                                  ;85AAE4|8B      |      ;
                       PHK                                  ;85AAE5|4B      |      ;
                       PLB                                  ;85AAE6|AB      |      ;
                       LDY.W #$AAF1                         ;85AAE7|A0F1AA  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85AAEA|22CAA080|80A0CA;
                       PLB                                  ;85AAEE|AB      |      ;
                       BRA +                                ;85AAEF|8008    |85AAF9;
                       db $00,$5D,$7F,$00,$10,$80,$00,$18   ;85AAF1|        |      ;
 
                     + JSL.L StartDecompressionAlternate    ;85AAF9|2261BB80|80BB61;
                       dl $0002BA                           ;85AAFD|        |0002BA;
                       dl PTR24_85AB7B                      ;85AB00|        |85AB7B;
                       dl $7F5D00                           ;85AB03|        |7F5D00;
                       REP #$30                             ;85AB06|C230    |      ;
                       LDY.W #$0020                         ;85AB08|A02000  |      ;
                       LDX.W #$0000                         ;85AB0B|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85AB0E|BF005D7F|7F5D00;
                       STA.L $7E88B6,X                      ;85AB12|9FB6887E|7E88B6;
                       INX                                  ;85AB16|E8      |      ;
                       DEY                                  ;85AB17|88      |      ;
                       INX                                  ;85AB18|E8      |      ;
                       DEY                                  ;85AB19|88      |      ;
                       BNE -                                ;85AB1A|D0F2    |85AB0E;
                       JSL.L StartDecompressionAlternate    ;85AB1C|2261BB80|80BB61;
                       dl $0002BC                           ;85AB20|        |0002BC;
                       dl PTR24_85AB7B                      ;85AB23|        |85AB7B;
                       dl $7F5D00                           ;85AB26|        |7F5D00;
                       REP #$30                             ;85AB29|C230    |      ;
                       LDY.W #$0020                         ;85AB2B|A02000  |      ;
                       LDX.W #$0000                         ;85AB2E|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;85AB31|BF005D7F|7F5D00;
                       STA.L $7E88D6,X                      ;85AB35|9FD6887E|7E88D6;
                       INX                                  ;85AB39|E8      |      ;
                       DEY                                  ;85AB3A|88      |      ;
                       INX                                  ;85AB3B|E8      |      ;
                       DEY                                  ;85AB3C|88      |      ;
                       BNE -                                ;85AB3D|D0F2    |85AB31;
                       PHB                                  ;85AB3F|8B      |      ;
                       PHK                                  ;85AB40|4B      |      ;
                       PLB                                  ;85AB41|AB      |      ;
                       LDY.W #$AB4C                         ;85AB42|A04CAB  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;85AB45|227FA080|80A07F;
                       PLB                                  ;85AB49|AB      |      ;
                       BRA +                                ;85AB4A|8006    |85AB52;
                       db $F6,$86,$7E,$00,$02,$00           ;85AB4C|        |      ;
 
                     + PLB                                  ;85AB52|AB      |      ;
                       RTL                                  ;85AB53|6B      |      ;
         PTR24_85AB54:
                       dl DATA8_96CC6A                      ;85AB54|        |96CC6A;
                       dl DATA8_96D2E9                      ;85AB57|        |96D2E9;
                       dl DATA8_96D807                      ;85AB5A|        |96D807;
                       dl DATA8_96E21E                      ;85AB5D|        |96E21E;
                       dl DATA8_96E9FB                      ;85AB60|        |96E9FB;
                       dl DATA8_96F3CF                      ;85AB63|        |96F3CF;
                       dl DATA8_96FACD                      ;85AB66|        |96FACD;
                       dl DATA8_97839F                      ;85AB69|        |97839F;
                       dl DATA8_97883E                      ;85AB6C|        |97883E;
                       dl DATA8_9791EE                      ;85AB6F|        |9791EE;
                       dl DATA8_979CB1                      ;85AB72|        |979CB1;
                       dl DATA8_97A3AC                      ;85AB75|        |97A3AC;
                       dl DATA8_96C503                      ;85AB78|        |96C503;
         PTR24_85AB7B:
                       dl DATA8_96D2C7                      ;85AB7B|        |96D2C7;
                       dl DATA8_96D7E5                      ;85AB7E|        |96D7E5;
                       dl DATA8_96E1FF                      ;85AB81|        |96E1FF;
                       dl DATA8_96E9D9                      ;85AB84|        |96E9D9;
                       dl DATA8_96F3AD                      ;85AB87|        |96F3AD;
                       dl DATA8_96FAB4                      ;85AB8A|        |96FAB4;
                       dl DATA8_97837D                      ;85AB8D|        |97837D;
                       dl DATA8_97881D                      ;85AB90|        |97881D;
                       dl DATA8_9791CF                      ;85AB93|        |9791CF;
                       dl DATA8_979C8F                      ;85AB96|        |979C8F;
                       dl DATA8_97A38C                      ;85AB99|        |97A38C;
                       dl DATA8_97B051                      ;85AB9C|        |97B051;
                       dl DATA8_96CC48                      ;85AB9F|        |96CC48;
 
         DATA8_85ABA2:
                       db $00,$01,$02,$03,$04,$05           ;85ABA2|        |      ;
                       db $06,$07,$08,$09                   ;85ABA8|        |000007;
 
         DATA8_85ABAC:
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;85ABAC|        |      ;
                       db $08,$09,$00,$01,$02,$03,$04,$05   ;85ABB4|        |      ;
                       db $06,$07,$08,$09,$00,$01,$02,$03   ;85ABBC|        |      ;
                       db $04,$05,$06,$07,$08,$09,$00,$01   ;85ABC4|        |      ;
                       db $02,$03,$04,$05,$06,$07,$08,$09   ;85ABCC|        |      ;
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;85ABD4|        |      ;
                       db $08,$09,$00,$01,$02,$03,$04,$05   ;85ABDC|        |      ;
                       db $06,$07,$08,$09,$00               ;85ABE4|        |      ;
                       db $01,$02,$03,$04,$05,$06,$07,$08   ;85ABE9|        |000002;
                       db $09,$00,$01,$02,$03,$04,$05,$06   ;85ABF1|        |      ;
                       db $07,$08,$09,$00,$01,$02,$03,$04   ;85ABF9|        |000008;
                       db $05,$06,$07,$08,$09,$00,$01,$02   ;85AC01|        |000006;
                       db $03,$04,$05,$06,$07,$08,$09       ;85AC09|        |000004;
 
         DATA8_85AC10:
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85AC10|        |      ;
                       db $00,$00,$01,$01,$01,$01,$01,$01   ;85AC18|        |      ;
                       db $01,$01,$01,$01,$02,$02,$02,$02   ;85AC20|        |      ;
                       db $02,$02,$02,$02,$02,$02,$03,$03   ;85AC28|        |      ;
                       db $03,$03,$03,$03,$03,$03,$03,$03   ;85AC30|        |      ;
                       db $04,$04,$04,$04,$04,$04,$04,$04   ;85AC38|        |      ;
                       db $04,$04,$05,$05,$05,$05,$05,$05   ;85AC40|        |      ;
                       db $05,$05,$05,$05,$06               ;85AC48|        |      ;
                       db $06,$06,$06,$06,$06,$06,$06,$06   ;85AC4D|        |000006;
                       db $06,$07,$07,$07,$07,$07,$07,$07   ;85AC55|        |000007;
                       db $07,$07,$07,$08,$08,$08,$08,$08   ;85AC5D|        |000007;
                       db $08,$08,$08,$08,$08,$09,$09,$09   ;85AC65|        |      ;
                       db $09,$09,$09,$09,$09,$09,$09       ;85AC6D|        |      ;
 
       CODE_FL_85AC74:
                       PHB                                  ;85AC74|8B      |      ;
                       PHK                                  ;85AC75|4B      |      ;
                       PLB                                  ;85AC76|AB      |      ;
                       REP #$30                             ;85AC77|C230    |      ;
                       LDA.L GameMode                       ;85AC79|AFFE387E|7E38FE;
                       BNE +                                ;85AC7D|D00F    |85AC8E;
                       JSR.W CODE_FN_85AD94                 ;85AC7F|2094AD  |85AD94;
                       JSR.W CODE_FN_85ACBA                 ;85AC82|20BAAC  |85ACBA;
                       JSL.L CODE_FL_85AEE4                 ;85AC85|22E4AE85|85AEE4;
                       JSR.W CODE_FN_85AE43                 ;85AC89|2043AE  |85AE43;
                       PLB                                  ;85AC8C|AB      |      ;
                       RTL                                  ;85AC8D|6B      |      ;
 
                     + DEC A                                ;85AC8E|3A      |      ;
                       BNE +                                ;85AC8F|D015    |85ACA6;
                       LDA.L TimeSet_Selection              ;85AC91|AF62947E|7E9462;
                       BNE ++                               ;85AC95|D003    |85AC9A;
                       JSR.W CODE_FN_85AD94                 ;85AC97|2094AD  |85AD94;
 
                    ++ JSR.W CODE_FN_85ACBA                 ;85AC9A|20BAAC  |85ACBA;
                       JSL.L CODE_FL_85AEE4                 ;85AC9D|22E4AE85|85AEE4;
                       JSR.W CODE_FN_85AEA7                 ;85ACA1|20A7AE  |85AEA7;
                       PLB                                  ;85ACA4|AB      |      ;
                       RTL                                  ;85ACA5|6B      |      ;
 
                     + DEC A                                ;85ACA6|3A      |      ;
                       BNE +                                ;85ACA7|D00C    |85ACB5;
                       JSR.W CODE_FN_85ACBA                 ;85ACA9|20BAAC  |85ACBA;
                       JSL.L CODE_FL_85AEE4                 ;85ACAC|22E4AE85|85AEE4;
                       JSR.W CODE_FN_85AE43                 ;85ACB0|2043AE  |85AE43;
                       PLB                                  ;85ACB3|AB      |      ;
                       RTL                                  ;85ACB4|6B      |      ;
 
                     + JSR.W CODE_FN_85AE43                 ;85ACB5|2043AE  |85AE43;
                       PLB                                  ;85ACB8|AB      |      ;
                       RTL                                  ;85ACB9|6B      |      ;
 
       CODE_FN_85ACBA:
                       LDA.W Score                          ;85ACBA|ADC202  |8502C2;
                       STA.B $0C                            ;85ACBD|850C    |00000C;
                       LDA.W Score_HiByte                   ;85ACBF|ADC402  |8502C4;
                       STA.B $0E                            ;85ACC2|850E    |00000E;
                       JSL.L CODE_FL_80AFCC                 ;85ACC4|22CCAF80|80AFCC;
                       LDX.W #$01F2                         ;85ACC8|A2F201  |      ;
                       LDA.B $02                            ;85ACCB|A502    |000002;
                       BNE +                                ;85ACCD|D00F    |85ACDE;
                       LDA.B $00                            ;85ACCF|A500    |000000;
                       BNE +                                ;85ACD1|D00B    |85ACDE;
                       STA.L $7E2000,X                      ;85ACD3|9F00207E|7E2000;
                       STA.L $7E2040,X                      ;85ACD7|9F40207E|7E2040;
                       JMP.W CODE_JP_85ACF2                 ;85ACDB|4CF2AC  |85ACF2;
 
                     + LDA.B $02                            ;85ACDE|A502    |000002;
                       CLC                                  ;85ACE0|18      |      ;
                       ADC.W #$0C10                         ;85ACE1|69100C  |      ;
                       STA.L $7E2000,X                      ;85ACE4|9F00207E|7E2000;
                       LDA.B $02                            ;85ACE8|A502    |000002;
                       CLC                                  ;85ACEA|18      |      ;
                       ADC.W #$0C20                         ;85ACEB|69200C  |      ;
                       STA.L $7E2040,X                      ;85ACEE|9F40207E|7E2040;
 
       CODE_JP_85ACF2:
                       LDA.B $04                            ;85ACF2|A504    |000004;
                       BNE +                                ;85ACF4|D013    |85AD09;
                       LDA.B $02                            ;85ACF6|A502    |000002;
                       BNE +                                ;85ACF8|D00F    |85AD09;
                       LDA.B $00                            ;85ACFA|A500    |000000;
                       BNE +                                ;85ACFC|D00B    |85AD09;
                       STA.L $7E2002,X                      ;85ACFE|9F02207E|7E2002;
                       STA.L $7E2042,X                      ;85AD02|9F42207E|7E2042;
                       JMP.W CODE_JP_85AD1D                 ;85AD06|4C1DAD  |85AD1D;
 
                     + LDA.B $04                            ;85AD09|A504    |000004;
                       CLC                                  ;85AD0B|18      |      ;
                       ADC.W #$0C10                         ;85AD0C|69100C  |      ;
                       STA.L $7E2002,X                      ;85AD0F|9F02207E|7E2002;
                       LDA.B $04                            ;85AD13|A504    |000004;
                       CLC                                  ;85AD15|18      |      ;
                       ADC.W #$0C20                         ;85AD16|69200C  |      ;
                       STA.L $7E2042,X                      ;85AD19|9F42207E|7E2042;
 
       CODE_JP_85AD1D:
                       LDA.B $06                            ;85AD1D|A506    |000006;
                       BNE +                                ;85AD1F|D017    |85AD38;
                       LDA.B $04                            ;85AD21|A504    |000004;
                       BNE +                                ;85AD23|D013    |85AD38;
                       LDA.B $02                            ;85AD25|A502    |000002;
                       BNE +                                ;85AD27|D00F    |85AD38;
                       LDA.B $00                            ;85AD29|A500    |000000;
                       BNE +                                ;85AD2B|D00B    |85AD38;
                       STA.L $7E2004,X                      ;85AD2D|9F04207E|7E2004;
                       STA.L $7E2044,X                      ;85AD31|9F44207E|7E2044;
                       JMP.W CODE_JP_85AD4C                 ;85AD35|4C4CAD  |85AD4C;
 
                     + LDA.B $06                            ;85AD38|A506    |000006;
                       CLC                                  ;85AD3A|18      |      ;
                       ADC.W #$0C10                         ;85AD3B|69100C  |      ;
                       STA.L $7E2004,X                      ;85AD3E|9F04207E|7E2004;
                       LDA.B $06                            ;85AD42|A506    |000006;
                       CLC                                  ;85AD44|18      |      ;
                       ADC.W #$0C20                         ;85AD45|69200C  |      ;
                       STA.L $7E2044,X                      ;85AD48|9F44207E|7E2044;
 
       CODE_JP_85AD4C:
                       LDA.B $08                            ;85AD4C|A508    |000008;
                       BNE +                                ;85AD4E|D01B    |85AD6B;
                       LDA.B $06                            ;85AD50|A506    |000006;
                       BNE +                                ;85AD52|D017    |85AD6B;
                       LDA.B $04                            ;85AD54|A504    |000004;
                       BNE +                                ;85AD56|D013    |85AD6B;
                       LDA.B $02                            ;85AD58|A502    |000002;
                       BNE +                                ;85AD5A|D00F    |85AD6B;
                       LDA.B $00                            ;85AD5C|A500    |000000;
                       BNE +                                ;85AD5E|D00B    |85AD6B;
                       STA.L $7E2006,X                      ;85AD60|9F06207E|7E2006;
                       STA.L $7E2046,X                      ;85AD64|9F46207E|7E2046;
                       JMP.W CODE_JP_85AD7F                 ;85AD68|4C7FAD  |85AD7F;
 
                     + LDA.B $08                            ;85AD6B|A508    |000008;
                       CLC                                  ;85AD6D|18      |      ;
                       ADC.W #$0C10                         ;85AD6E|69100C  |      ;
                       STA.L $7E2006,X                      ;85AD71|9F06207E|7E2006;
                       LDA.B $08                            ;85AD75|A508    |000008;
                       CLC                                  ;85AD77|18      |      ;
                       ADC.W #$0C20                         ;85AD78|69200C  |      ;
                       STA.L $7E2046,X                      ;85AD7B|9F46207E|7E2046;
 
       CODE_JP_85AD7F:
                       LDA.B $0A                            ;85AD7F|A50A    |00000A;
                       CLC                                  ;85AD81|18      |      ;
                       ADC.W #$0C10                         ;85AD82|69100C  |      ;
                       STA.L $7E2008,X                      ;85AD85|9F08207E|7E2008;
                       LDA.B $0A                            ;85AD89|A50A    |00000A;
                       CLC                                  ;85AD8B|18      |      ;
                       ADC.W #$0C20                         ;85AD8C|69200C  |      ;
                       STA.L $7E2048,X                      ;85AD8F|9F48207E|7E2048;
                       RTS                                  ;85AD93|60      |      ;
 
       CODE_FN_85AD94:
                       LDA.L GameMode                       ;85AD94|AFFE387E|7E38FE;
                       BNE +                                ;85AD98|D00F    |85ADA9;
                       LDA.L $7EF184                        ;85AD9A|AF84F17E|7EF184;
                       STA.B $0C                            ;85AD9E|850C    |00000C;
                       LDA.L $7EF186                        ;85ADA0|AF86F17E|7EF186;
                       STA.B $0E                            ;85ADA4|850E    |00000E;
                       JMP.W CODE_JP_85ADB5                 ;85ADA6|4CB5AD  |85ADB5;
 
                     + LDA.L $7EF148                        ;85ADA9|AF48F17E|7EF148;
                       STA.B $0C                            ;85ADAD|850C    |00000C;
                       LDA.L $7EF14A                        ;85ADAF|AF4AF17E|7EF14A;
                       STA.B $0E                            ;85ADB3|850E    |00000E;
 
       CODE_JP_85ADB5:
                       JSL.L CODE_FL_80AFCC                 ;85ADB5|22CCAF80|80AFCC;
                       LDX.W #$0172                         ;85ADB9|A27201  |      ;
                       LDA.B $02                            ;85ADBC|A502    |000002;
                       BNE +                                ;85ADBE|D00B    |85ADCB;
                       LDA.B $00                            ;85ADC0|A500    |000000;
                       BNE +                                ;85ADC2|D007    |85ADCB;
                       STA.L $7E2000,X                      ;85ADC4|9F00207E|7E2000;
                       JMP.W CODE_JP_85ADD5                 ;85ADC8|4CD5AD  |85ADD5;
 
                     + LDA.B $02                            ;85ADCB|A502    |000002;
                       CLC                                  ;85ADCD|18      |      ;
                       ADC.W #$1030                         ;85ADCE|693010  |      ;
                       STA.L $7E2000,X                      ;85ADD1|9F00207E|7E2000;
 
       CODE_JP_85ADD5:
                       LDA.B $04                            ;85ADD5|A504    |000004;
                       BNE +                                ;85ADD7|D00F    |85ADE8;
                       db $A5,$02,$D0,$0B,$A5,$00,$D0,$07   ;85ADD9|        |000002;
                       db $9F,$02,$20,$7E,$4C,$F2,$AD       ;85ADE1|        |7E2002;
 
                     + LDA.B $04                            ;85ADE8|A504    |000004;
                       CLC                                  ;85ADEA|18      |      ;
                       ADC.W #$1030                         ;85ADEB|693010  |      ;
                       STA.L $7E2002,X                      ;85ADEE|9F02207E|7E2002;
                       LDA.B $06                            ;85ADF2|A506    |000006;
                       BNE +                                ;85ADF4|D013    |85AE09;
                       LDA.B $04                            ;85ADF6|A504    |000004;
                       BNE +                                ;85ADF8|D00F    |85AE09;
                       db $A5,$02,$D0,$0B,$A5,$00,$D0,$07   ;85ADFA|        |000002;
                       db $9F,$04,$20,$7E,$4C,$13,$AE       ;85AE02|        |7E2004;
 
                     + LDA.B $06                            ;85AE09|A506    |000006;
                       CLC                                  ;85AE0B|18      |      ;
                       ADC.W #$1030                         ;85AE0C|693010  |      ;
                       STA.L $7E2004,X                      ;85AE0F|9F04207E|7E2004;
                       LDA.B $08                            ;85AE13|A508    |000008;
                       BNE +                                ;85AE15|D017    |85AE2E;
                       LDA.B $06                            ;85AE17|A506    |000006;
                       BNE +                                ;85AE19|D013    |85AE2E;
                       LDA.B $04                            ;85AE1B|A504    |000004;
                       BNE +                                ;85AE1D|D00F    |85AE2E;
                       db $A5,$02,$D0,$0B,$A5,$00,$D0,$07   ;85AE1F|        |000002;
                       db $9F,$06,$20,$7E,$4C,$38,$AE       ;85AE27|        |7E2006;
 
                     + LDA.B $08                            ;85AE2E|A508    |000008;
                       CLC                                  ;85AE30|18      |      ;
                       ADC.W #$1030                         ;85AE31|693010  |      ;
                       STA.L $7E2006,X                      ;85AE34|9F06207E|7E2006;
                       LDA.B $0A                            ;85AE38|A50A    |00000A;
                       CLC                                  ;85AE3A|18      |      ;
                       ADC.W #$1030                         ;85AE3B|693010  |      ;
                       STA.L $7E2008,X                      ;85AE3E|9F08207E|7E2008;
                       RTS                                  ;85AE42|60      |      ;
 
       CODE_FN_85AE43:
                       LDA.W Timer_Hours                    ;85AE43|AD3203  |850332;
                       CMP.W #$0009                         ;85AE46|C90900  |      ;
                       BNE +                                ;85AE49|D013    |85AE5E;
                       LDA.W Timer_Minutes                  ;85AE4B|AD3403  |850334;
                       CMP.W #$003B                         ;85AE4E|C93B00  |      ;
                       BNE +                                ;85AE51|D00B    |85AE5E;
                       LDA.W Timer_Seconds                  ;85AE53|AD3603  |850336;
                       CMP.W #$003B                         ;85AE56|C93B00  |      ;
                       BNE +                                ;85AE59|D003    |85AE5E;
                       STZ.W TimerEnabled                   ;85AE5B|9C8003  |850380;
 
                     + LDY.W Timer_Hours                    ;85AE5E|AC3203  |850332;
                       LDA.W DATA8_85ABA2,Y                 ;85AE61|B9A2AB  |85ABA2;
                       AND.W #$00FF                         ;85AE64|29FF00  |      ;
                       STA.W $0378                          ;85AE67|8D7803  |850378;
                       LDX.W #$0104                         ;85AE6A|A20401  |      ;
                       JSR.W CODE_FN_85B398                 ;85AE6D|2098B3  |85B398;
                       LDY.W Timer_Minutes                  ;85AE70|AC3403  |850334;
                       LDA.W DATA8_85ABAC,Y                 ;85AE73|B9ACAB  |85ABAC;
                       AND.W #$00FF                         ;85AE76|29FF00  |      ;
                       STA.W $0378                          ;85AE79|8D7803  |850378;
                       LDA.W DATA8_85AC10,Y                 ;85AE7C|B910AC  |85AC10;
                       AND.W #$00FF                         ;85AE7F|29FF00  |      ;
                       STA.W $0376                          ;85AE82|8D7603  |850376;
                       LDX.W #$0108                         ;85AE85|A20801  |      ;
                       JSR.W CODE_FN_85B3C2                 ;85AE88|20C2B3  |85B3C2;
                       LDY.W Timer_Seconds                  ;85AE8B|AC3603  |850336;
                       LDA.W DATA8_85ABAC,Y                 ;85AE8E|B9ACAB  |85ABAC;
                       AND.W #$00FF                         ;85AE91|29FF00  |      ;
                       STA.W $0378                          ;85AE94|8D7803  |850378;
                       LDA.W DATA8_85AC10,Y                 ;85AE97|B910AC  |85AC10;
                       AND.W #$00FF                         ;85AE9A|29FF00  |      ;
                       STA.W $0376                          ;85AE9D|8D7603  |850376;
                       LDX.W #$010E                         ;85AEA0|A20E01  |      ;
                       JSR.W CODE_FN_85B41B                 ;85AEA3|201BB4  |85B41B;
                       RTS                                  ;85AEA6|60      |      ;
 
       CODE_FN_85AEA7:
                       LDA.W #$0001                         ;85AEA7|A90100  |      ;
                       STA.W $0394                          ;85AEAA|8D9403  |850394;
                       LDY.W TimeTrial_Minutes              ;85AEAD|AC8E03  |85038E;
                       LDA.W DATA8_85ABAC,Y                 ;85AEB0|B9ACAB  |85ABAC;
                       AND.W #$00FF                         ;85AEB3|29FF00  |      ;
                       STA.W $0378                          ;85AEB6|8D7803  |850378;
                       LDA.W DATA8_85AC10,Y                 ;85AEB9|B910AC  |85AC10;
                       AND.W #$00FF                         ;85AEBC|29FF00  |      ;
                       STA.W $0376                          ;85AEBF|8D7603  |850376;
                       LDX.W #$0108                         ;85AEC2|A20801  |      ;
                       JSR.W CODE_FN_85B3C2                 ;85AEC5|20C2B3  |85B3C2;
                       LDY.W TimeTrial_Seconds              ;85AEC8|AC9003  |850390;
                       LDA.W DATA8_85ABAC,Y                 ;85AECB|B9ACAB  |85ABAC;
                       AND.W #$00FF                         ;85AECE|29FF00  |      ;
                       STA.W $0378                          ;85AED1|8D7803  |850378;
                       LDA.W DATA8_85AC10,Y                 ;85AED4|B910AC  |85AC10;
                       AND.W #$00FF                         ;85AED7|29FF00  |      ;
                       STA.W $0376                          ;85AEDA|8D7603  |850376;
                       LDX.W #$010E                         ;85AEDD|A20E01  |      ;
                       JSR.W CODE_FN_85B41B                 ;85AEE0|201BB4  |85B41B;
                       RTS                                  ;85AEE3|60      |      ;
 
       CODE_FL_85AEE4:
                       LDA.L Stop_Timer                     ;85AEE4|AFEF527E|7E52EF;
                       BEQ CODE_FL_85AEEB                   ;85AEE8|F001    |85AEEB;
                       RTL                                  ;85AEEA|6B      |      ;
 
       CODE_FL_85AEEB:
                       PHB                                  ;85AEEB|8B      |      ;
                       PHK                                  ;85AEEC|4B      |      ;
                       PLB                                  ;85AEED|AB      |      ;
                       LDA.L $7E637D                        ;85AEEE|AF7D637E|7E637D;
                       BEQ CODE_JP_85AF40                   ;85AEF2|F04C    |85AF40;
                       DEC A                                ;85AEF4|3A      |      ;
                       STA.L $7E637D                        ;85AEF5|8F7D637E|7E637D;
                       BNE +                                ;85AEF9|D027    |85AF22;
                       LDA.L $7E6379                        ;85AEFB|AF79637E|7E6379;
                       EOR.W #$0001                         ;85AEFF|490100  |      ;
                       STA.L $7E6379                        ;85AF02|8F79637E|7E6379;
                       LDA.L $7E637B                        ;85AF06|AF7B637E|7E637B;
                       DEC A                                ;85AF0A|3A      |      ;
                       STA.L $7E637B                        ;85AF0B|8F7B637E|7E637B;
                       BNE ++                               ;85AF0F|D00A    |85AF1B;
                       LDA.W #$0000                         ;85AF11|A90000  |      ;
                       STA.L $7E637D                        ;85AF14|8F7D637E|7E637D;
                       JMP.W CODE_JP_85AF40                 ;85AF18|4C40AF  |85AF40;
 
                    ++ LDA.W #$0008                         ;85AF1B|A90800  |      ;
                       STA.L $7E637D                        ;85AF1E|8F7D637E|7E637D;
 
                     + LDA.L $7E6379                        ;85AF22|AF79637E|7E6379;
                       BEQ CODE_JP_85AF40                   ;85AF26|F018    |85AF40;
                       LDX.W #$02F8                         ;85AF28|A2F802  |      ;
                       LDA.W #$0000                         ;85AF2B|A90000  |      ;
                       STA.L $7E2000,X                      ;85AF2E|9F00207E|7E2000;
                       STA.L $7E2040,X                      ;85AF32|9F40207E|7E2040;
                       STA.L $7E2002,X                      ;85AF36|9F02207E|7E2002;
                       STA.L $7E2042,X                      ;85AF3A|9F42207E|7E2042;
                       PLB                                  ;85AF3E|AB      |      ;
                       RTL                                  ;85AF3F|6B      |      ;
 
       CODE_JP_85AF40:
                       LDY.W Speed_Level                    ;85AF40|ACB802  |8502B8;
                       LDA.W DATA8_85ABAC,Y                 ;85AF43|B9ACAB  |85ABAC;
                       AND.W #$00FF                         ;85AF46|29FF00  |      ;
                       STA.W $0378                          ;85AF49|8D7803  |850378;
                       LDA.W DATA8_85AC10,Y                 ;85AF4C|B910AC  |85AC10;
                       AND.W #$00FF                         ;85AF4F|29FF00  |      ;
                       STA.W $0376                          ;85AF52|8D7603  |850376;
                       LDX.W #$02F8                         ;85AF55|A2F802  |      ;
                       LDA.W $0376                          ;85AF58|AD7603  |850376;
                       BNE +                                ;85AF5B|D00B    |85AF68;
                       STA.L $7E2000,X                      ;85AF5D|9F00207E|7E2000;
                       STA.L $7E2040,X                      ;85AF61|9F40207E|7E2040;
                       JMP.W CODE_JP_85AF7E                 ;85AF65|4C7EAF  |85AF7E;
 
                     + LDA.W $0376                          ;85AF68|AD7603  |850376;
                       CLC                                  ;85AF6B|18      |      ;
                       ADC.W #$0C10                         ;85AF6C|69100C  |      ;
                       STA.L $7E2000,X                      ;85AF6F|9F00207E|7E2000;
                       LDA.W $0376                          ;85AF73|AD7603  |850376;
                       CLC                                  ;85AF76|18      |      ;
                       ADC.W #$0C20                         ;85AF77|69200C  |      ;
                       STA.L $7E2040,X                      ;85AF7A|9F40207E|7E2040;
 
       CODE_JP_85AF7E:
                       LDA.W $0378                          ;85AF7E|AD7803  |850378;
                       CLC                                  ;85AF81|18      |      ;
                       ADC.W #$0C10                         ;85AF82|69100C  |      ;
                       STA.L $7E2002,X                      ;85AF85|9F02207E|7E2002;
                       LDA.W $0378                          ;85AF89|AD7803  |850378;
                       CLC                                  ;85AF8C|18      |      ;
                       ADC.W #$0C20                         ;85AF8D|69200C  |      ;
                       STA.L $7E2042,X                      ;85AF90|9F42207E|7E2042;
                       PLB                                  ;85AF94|AB      |      ;
                       RTL                                  ;85AF95|6B      |      ;
 
       CODE_FL_85AF96:
                       REP #$30                             ;85AF96|C230    |      ;
                       LDA.L $7E5305                        ;85AF98|AF05537E|7E5305;
                       CMP.W #$0258                         ;85AF9C|C95802  |      ;
                       BCC +                                ;85AF9F|9023    |85AFC4;
                       LDX.W #$0244                         ;85AFA1|A24402  |      ;
                       LDA.W #$1A00                         ;85AFA4|A9001A  |      ;
                       STA.L $7E2000,X                      ;85AFA7|9F00207E|7E2000;
                       STA.L $7E2002,X                      ;85AFAB|9F02207E|7E2002;
                       STA.L $7E2004,X                      ;85AFAF|9F04207E|7E2004;
                       STA.L $7E2006,X                      ;85AFB3|9F06207E|7E2006;
                       STA.L $7E2008,X                      ;85AFB7|9F08207E|7E2008;
                       STA.L $7E200A,X                      ;85AFBB|9F0A207E|7E200A;
                       STA.L $7E200C,X                      ;85AFBF|9F0C207E|7E200C;
                       RTL                                  ;85AFC3|6B      |      ;
 
                     + LDA.L $7E5305                        ;85AFC4|AF05537E|7E5305;
                       STA.B $14                            ;85AFC8|8514    |000014;
                       LDA.W #$0038                         ;85AFCA|A93800  |      ;
                       STA.B $16                            ;85AFCD|8516    |000016;
                       JSL.L CODE_FL_809F7A                 ;85AFCF|227A9F80|809F7A;
                       LDA.B $18                            ;85AFD3|A518    |000018;
                       STA.B $1A                            ;85AFD5|851A    |00001A;
                       LDA.W #$0258                         ;85AFD7|A95802  |      ;
                       STA.B $1C                            ;85AFDA|851C    |00001C;
                       JSL.L CODE_FL_80A014                 ;85AFDC|2214A080|80A014;
                       LDA.B $1A                            ;85AFE0|A51A    |00001A;
                       STA.L $7E531F                        ;85AFE2|8F1F537E|7E531F;
 
       CODE_FL_85AFE6:
                       PHB                                  ;85AFE6|8B      |      ;
                       PHK                                  ;85AFE7|4B      |      ;
                       PLB                                  ;85AFE8|AB      |      ;
                       LDA.L $7E531F                        ;85AFE9|AF1F537E|7E531F;
                       ASL A                                ;85AFED|0A      |      ;
                       ASL A                                ;85AFEE|0A      |      ;
                       CLC                                  ;85AFEF|18      |      ;
                       ADC.L $7E531F                        ;85AFF0|6F1F537E|7E531F;
                       CLC                                  ;85AFF4|18      |      ;
                       ADC.L $7E531F                        ;85AFF5|6F1F537E|7E531F;
                       CLC                                  ;85AFF9|18      |      ;
                       ADC.L $7E531F                        ;85AFFA|6F1F537E|7E531F;
                       TAY                                  ;85AFFE|A8      |      ;
                       LDX.W #$0244                         ;85AFFF|A24402  |      ;
                       LDA.W DATA8_85B05F,Y                 ;85B002|B95FB0  |85B05F;
                       AND.W #$00FF                         ;85B005|29FF00  |      ;
                       ORA.W #$1A00                         ;85B008|09001A  |      ;
                       STA.L $7E2000,X                      ;85B00B|9F00207E|7E2000;
                       LDA.W DATA8_85B060,Y                 ;85B00F|B960B0  |85B060;
                       AND.W #$00FF                         ;85B012|29FF00  |      ;
                       ORA.W #$1A00                         ;85B015|09001A  |      ;
                       STA.L $7E2002,X                      ;85B018|9F02207E|7E2002;
                       LDA.W DATA8_85B061,Y                 ;85B01C|B961B0  |85B061;
                       AND.W #$00FF                         ;85B01F|29FF00  |      ;
                       ORA.W #$1A00                         ;85B022|09001A  |      ;
                       STA.L $7E2004,X                      ;85B025|9F04207E|7E2004;
                       LDA.W DATA8_85B062,Y                 ;85B029|B962B0  |85B062;
                       AND.W #$00FF                         ;85B02C|29FF00  |      ;
                       ORA.W #$1A00                         ;85B02F|09001A  |      ;
                       STA.L $7E2006,X                      ;85B032|9F06207E|7E2006;
                       LDA.W DATA8_85B063,Y                 ;85B036|B963B0  |85B063;
                       AND.W #$00FF                         ;85B039|29FF00  |      ;
                       ORA.W #$1A00                         ;85B03C|09001A  |      ;
                       STA.L $7E2008,X                      ;85B03F|9F08207E|7E2008;
                       LDA.W DATA8_85B064,Y                 ;85B043|B964B0  |85B064;
                       AND.W #$00FF                         ;85B046|29FF00  |      ;
                       ORA.W #$1A00                         ;85B049|09001A  |      ;
                       STA.L $7E200A,X                      ;85B04C|9F0A207E|7E200A;
                       LDA.W DATA8_85B065,Y                 ;85B050|B965B0  |85B065;
                       AND.W #$00FF                         ;85B053|29FF00  |      ;
                       ORA.W #$1A00                         ;85B056|09001A  |      ;
                       STA.L $7E200C,X                      ;85B059|9F0C207E|7E200C;
                       PLB                                  ;85B05D|AB      |      ;
                       RTL                                  ;85B05E|6B      |      ;
 
         DATA8_85B05F:
                       db $08                               ;85B05F|        |      ;
 
         DATA8_85B060:
                       db $08                               ;85B060|        |      ;
 
         DATA8_85B061:
                       db $08                               ;85B061|        |      ;
 
         DATA8_85B062:
                       db $08                               ;85B062|        |      ;
 
         DATA8_85B063:
                       db $08                               ;85B063|        |      ;
 
         DATA8_85B064:
                       db $08                               ;85B064|        |      ;
 
         DATA8_85B065:
                       db $08,$08,$08,$08,$08,$08,$08,$07   ;85B065|        |      ;
                       db $08,$08,$08,$08,$08,$08,$06,$08   ;85B06D|        |      ;
                       db $08,$08,$08,$08,$08,$05,$08,$08   ;85B075|        |      ;
                       db $08,$08,$08,$08,$04,$08,$08,$08   ;85B07D|        |      ;
                       db $08,$08,$08,$03,$08,$08,$08,$08   ;85B085|        |      ;
                       db $08,$08,$02,$08,$08,$08,$08,$08   ;85B08D|        |      ;
                       db $08,$01,$08,$08,$08,$08,$08,$08   ;85B095|        |      ;
                       db $00,$08,$08,$08,$08,$08,$07,$00   ;85B09D|        |      ;
                       db $08,$08,$08,$08,$08,$06,$00,$08   ;85B0A5|        |      ;
                       db $08,$08,$08,$08,$05,$00,$08,$08   ;85B0AD|        |      ;
                       db $08,$08,$08,$04,$00,$08,$08,$08   ;85B0B5|        |      ;
                       db $08,$08,$03,$00,$08,$08,$08,$08   ;85B0BD|        |      ;
                       db $08,$02,$00,$08,$08,$08,$08,$08   ;85B0C5|        |      ;
                       db $01,$00,$08,$08,$08,$08,$08,$00   ;85B0CD|        |      ;
                       db $00,$08,$08,$08,$08,$07,$00,$00   ;85B0D5|        |      ;
                       db $08,$08,$08,$08,$06,$00,$00,$08   ;85B0DD|        |      ;
                       db $08,$08,$08,$05,$00,$00,$08,$08   ;85B0E5|        |      ;
                       db $08,$08,$04,$00,$00,$08,$08,$08   ;85B0ED|        |      ;
                       db $08,$03,$00,$00,$08,$08,$08,$08   ;85B0F5|        |      ;
                       db $02,$00,$00,$08,$08,$08,$08,$01   ;85B0FD|        |      ;
                       db $00,$00,$08,$08,$08,$08,$00,$00   ;85B105|        |      ;
                       db $00,$08,$08,$08,$07,$00,$00,$00   ;85B10D|        |      ;
                       db $08,$08,$08,$06,$00,$00,$00,$08   ;85B115|        |      ;
                       db $08,$08,$05,$00,$00,$00,$08,$08   ;85B11D|        |      ;
                       db $08,$04,$00,$00,$00,$08,$08,$08   ;85B125|        |      ;
                       db $03,$00,$00,$00,$08,$08,$08,$02   ;85B12D|        |      ;
                       db $00,$00,$00,$08,$08,$08,$01,$00   ;85B135|        |      ;
                       db $00,$00,$08,$08,$08,$00,$00,$00   ;85B13D|        |      ;
                       db $00,$08,$08,$07,$00,$00,$00,$00   ;85B145|        |      ;
                       db $08,$08,$06,$00,$00,$00,$00,$08   ;85B14D|        |      ;
                       db $08,$05,$00,$00,$00,$00,$08,$08   ;85B155|        |      ;
                       db $04,$00,$00,$00,$00,$08,$08,$03   ;85B15D|        |      ;
                       db $00,$00,$00,$00,$08,$08,$02,$00   ;85B165|        |      ;
                       db $00,$00,$00,$08,$08,$01,$00,$00   ;85B16D|        |      ;
                       db $00,$00,$08,$08,$00,$00,$00,$00   ;85B175|        |      ;
                       db $00,$08,$07,$00,$00,$00,$00,$00   ;85B17D|        |      ;
                       db $08,$06,$00,$00,$00,$00,$00,$08   ;85B185|        |      ;
                       db $05,$00,$00,$00,$00,$00,$08,$04   ;85B18D|        |      ;
                       db $00,$00,$00,$00,$00,$08,$03,$00   ;85B195|        |      ;
                       db $00,$00,$00,$00,$08,$02,$00,$00   ;85B19D|        |      ;
                       db $00,$00,$00,$08,$01,$00,$00,$00   ;85B1A5|        |      ;
                       db $00,$00,$08,$00,$00,$00,$00,$00   ;85B1AD|        |      ;
                       db $00,$07,$00,$00,$00,$00,$00,$00   ;85B1B5|        |      ;
                       db $06,$00,$00,$00,$00,$00,$00,$05   ;85B1BD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$04,$00   ;85B1C5|        |      ;
                       db $00,$00,$00,$00,$00,$03,$00,$00   ;85B1CD|        |      ;
                       db $00,$00,$00,$00,$02,$00,$00,$00   ;85B1D5|        |      ;
                       db $00,$00,$00,$01,$00,$00,$00,$00   ;85B1DD|        |      ;
                       db $00,$00                           ;85B1E5|        |      ;
 
       CODE_FL_85B1E7:
                       LDA.W $030E                          ;85B1E7|AD0E03  |82030E;
                       CMP.W #$2710                         ;85B1EA|C91027  |      ;
                       BCC +                                ;85B1ED|9007    |85B1F6;
                       LDA.W $030E                          ;85B1EF|AD0E03  |82030E;
                       SEC                                  ;85B1F2|38      |      ;
                       SBC.W #$2710                         ;85B1F3|E91027  |      ;
 
                     + STA.W $0316                          ;85B1F6|8D1603  |820316;
                       JSL.L CODE_FL_80AF68                 ;85B1F9|2268AF80|80AF68;
                       LDX.W #$035C                         ;85B1FD|A25C03  |      ;
                       LDA.W $0372                          ;85B200|AD7203  |820372;
                       CLC                                  ;85B203|18      |      ;
                       ADC.W #$0C10                         ;85B204|69100C  |      ;
                       STA.L $7E2000,X                      ;85B207|9F00207E|7E2000;
                       LDA.W $0372                          ;85B20B|AD7203  |820372;
                       CLC                                  ;85B20E|18      |      ;
                       ADC.W #$0C20                         ;85B20F|69200C  |      ;
                       STA.L $7E2040,X                      ;85B212|9F40207E|7E2040;
                       LDA.W $0374                          ;85B216|AD7403  |820374;
                       CLC                                  ;85B219|18      |      ;
                       ADC.W #$0C10                         ;85B21A|69100C  |      ;
                       STA.L $7E2002,X                      ;85B21D|9F02207E|7E2002;
                       LDA.W $0374                          ;85B221|AD7403  |820374;
                       CLC                                  ;85B224|18      |      ;
                       ADC.W #$0C20                         ;85B225|69200C  |      ;
                       STA.L $7E2042,X                      ;85B228|9F42207E|7E2042;
                       LDA.W $0376                          ;85B22C|AD7603  |820376;
                       CLC                                  ;85B22F|18      |      ;
                       ADC.W #$0C10                         ;85B230|69100C  |      ;
                       STA.L $7E2004,X                      ;85B233|9F04207E|7E2004;
                       LDA.W $0376                          ;85B237|AD7603  |820376;
                       CLC                                  ;85B23A|18      |      ;
                       ADC.W #$0C20                         ;85B23B|69200C  |      ;
                       STA.L $7E2044,X                      ;85B23E|9F44207E|7E2044;
                       LDA.W $0378                          ;85B242|AD7803  |820378;
                       CLC                                  ;85B245|18      |      ;
                       ADC.W #$0C10                         ;85B246|69100C  |      ;
                       STA.L $7E2006,X                      ;85B249|9F06207E|7E2006;
                       LDA.W $0378                          ;85B24D|AD7803  |820378;
                       CLC                                  ;85B250|18      |      ;
                       ADC.W #$0C20                         ;85B251|69200C  |      ;
                       STA.L $7E2046,X                      ;85B254|9F46207E|7E2046;
                       RTL                                  ;85B258|6B      |      ;
 
       CODE_FL_85B259:
                       LDA.W $0312                          ;85B259|AD1203  |820312;
                       CMP.W #$2710                         ;85B25C|C91027  |      ;
                       BCC +                                ;85B25F|9007    |85B268;
                       LDA.W $0312                          ;85B261|AD1203  |820312;
                       SEC                                  ;85B264|38      |      ;
                       SBC.W #$2710                         ;85B265|E91027  |      ;
 
                     + STA.W $0318                          ;85B268|8D1803  |820318;
                       JSL.L CODE_FL_80AF68                 ;85B26B|2268AF80|80AF68;
                       LDX.W #$045C                         ;85B26F|A25C04  |      ;
                       LDA.W $0372                          ;85B272|AD7203  |820372;
                       CLC                                  ;85B275|18      |      ;
                       ADC.W #$1010                         ;85B276|691010  |      ;
                       STA.L $7E2000,X                      ;85B279|9F00207E|7E2000;
                       LDA.W $0372                          ;85B27D|AD7203  |820372;
                       CLC                                  ;85B280|18      |      ;
                       ADC.W #$1020                         ;85B281|692010  |      ;
                       STA.L $7E2040,X                      ;85B284|9F40207E|7E2040;
                       LDA.W $0374                          ;85B288|AD7403  |820374;
                       CLC                                  ;85B28B|18      |      ;
                       ADC.W #$1010                         ;85B28C|691010  |      ;
                       STA.L $7E2002,X                      ;85B28F|9F02207E|7E2002;
                       LDA.W $0374                          ;85B293|AD7403  |820374;
                       CLC                                  ;85B296|18      |      ;
                       ADC.W #$1020                         ;85B297|692010  |      ;
                       STA.L $7E2042,X                      ;85B29A|9F42207E|7E2042;
                       LDA.W $0376                          ;85B29E|AD7603  |820376;
                       CLC                                  ;85B2A1|18      |      ;
                       ADC.W #$1010                         ;85B2A2|691010  |      ;
                       STA.L $7E2004,X                      ;85B2A5|9F04207E|7E2004;
                       LDA.W $0376                          ;85B2A9|AD7603  |820376;
                       CLC                                  ;85B2AC|18      |      ;
                       ADC.W #$1020                         ;85B2AD|692010  |      ;
                       STA.L $7E2044,X                      ;85B2B0|9F44207E|7E2044;
                       LDA.W $0378                          ;85B2B4|AD7803  |820378;
                       CLC                                  ;85B2B7|18      |      ;
                       ADC.W #$1010                         ;85B2B8|691010  |      ;
                       STA.L $7E2006,X                      ;85B2BB|9F06207E|7E2006;
                       LDA.W $0378                          ;85B2BF|AD7803  |820378;
                       CLC                                  ;85B2C2|18      |      ;
                       ADC.W #$1020                         ;85B2C3|692010  |      ;
                       STA.L $7E2046,X                      ;85B2C6|9F46207E|7E2046;
                       RTL                                  ;85B2CA|6B      |      ;
 
       CODE_FL_85B2CB:
                       LDA.W $02A8                          ;85B2CB|ADA802  |8702A8;
                       CMP.W #$0002                         ;85B2CE|C90200  |      ;
                       BEQ +                                ;85B2D1|F001    |85B2D4;
                       RTL                                  ;85B2D3|6B      |      ;
 
                     + LDA.L $7E9458                        ;85B2D4|AF58947E|7E9458;
                       JSL.L CODE_FL_80AF68                 ;85B2D8|2268AF80|80AF68;
                       LDX.W #$039C                         ;85B2DC|A29C03  |      ;
                       LDA.W $0376                          ;85B2DF|AD7603  |870376;
                       BNE +                                ;85B2E2|D006    |85B2EA;
                       STA.L $7E2000,X                      ;85B2E4|9F00207E|7E2000;
                       BRA ++                               ;85B2E8|8008    |85B2F2;
 
                     + CLC                                  ;85B2EA|18      |      ;
                       ADC.W #$0C30                         ;85B2EB|69300C  |      ;
                       STA.L $7E2000,X                      ;85B2EE|9F00207E|7E2000;
 
                    ++ LDA.W $0378                          ;85B2F2|AD7803  |870378;
                       CLC                                  ;85B2F5|18      |      ;
                       ADC.W #$0C30                         ;85B2F6|69300C  |      ;
                       STA.L $7E2002,X                      ;85B2F9|9F02207E|7E2002;
                       LDA.L $7E945A                        ;85B2FD|AF5A947E|7E945A;
                       JSL.L CODE_FL_80AF68                 ;85B301|2268AF80|80AF68;
                       LDX.W #$03A0                         ;85B305|A2A003  |      ;
                       LDA.W $0376                          ;85B308|AD7603  |870376;
                       BNE +                                ;85B30B|D006    |85B313;
                       STA.L $7E2000,X                      ;85B30D|9F00207E|7E2000;
                       BRA ++                               ;85B311|8008    |85B31B;
 
                     + CLC                                  ;85B313|18      |      ;
                       ADC.W #$1030                         ;85B314|693010  |      ;
                       STA.L $7E2000,X                      ;85B317|9F00207E|7E2000;
 
                    ++ LDA.W $0378                          ;85B31B|AD7803  |870378;
                       CLC                                  ;85B31E|18      |      ;
                       ADC.W #$1030                         ;85B31F|693010  |      ;
                       STA.L $7E2002,X                      ;85B322|9F02207E|7E2002;
                       RTL                                  ;85B326|6B      |      ;
 
       CODE_FL_85B327:
                       PHB                                  ;85B327|8B      |      ;
                       PHK                                  ;85B328|4B      |      ;
                       PLB                                  ;85B329|AB      |      ;
                       LDA.W Timer_Minutes                  ;85B32A|AD3403  |850334;
                       CMP.W #$000A                         ;85B32D|C90A00  |      ;
                       BCC +                                ;85B330|9005    |85B337;
                       STZ.W TimerEnabled                   ;85B332|9C8003  |850380;
                       PLB                                  ;85B335|AB      |      ;
                       RTL                                  ;85B336|6B      |      ;
 
 
                     + LDY.W Timer_Minutes                  ;85B337|AC3403  |850334;
                       LDA.W DATA8_85ABA2,Y                 ;85B33A|B9A2AB  |85ABA2;
                       AND.W #$00FF                         ;85B33D|29FF00  |      ;
                       STA.W $0378                          ;85B340|8D7803  |850378;
                       LDX.W #$055C                         ;85B343|A25C05  |      ;
                       JSR.W CODE_FN_85B404                 ;85B346|2004B4  |85B404;
                       LDY.W Timer_Seconds                  ;85B349|AC3603  |850336;
                       LDA.W DATA8_85ABAC,Y                 ;85B34C|B9ACAB  |85ABAC;
                       AND.W #$00FF                         ;85B34F|29FF00  |      ;
                       STA.W $0378                          ;85B352|8D7803  |850378;
                       LDA.W DATA8_85AC10,Y                 ;85B355|B910AC  |85AC10;
                       AND.W #$00FF                         ;85B358|29FF00  |      ;
                       STA.W $0376                          ;85B35B|8D7603  |850376;
                       LDX.W #$0560                         ;85B35E|A26005  |      ;
                       JSR.W CODE_FN_85B41B                 ;85B361|201BB4  |85B41B;
                       PLB                                  ;85B364|AB      |      ;
                       RTL                                  ;85B365|6B      |      ;
 
       CODE_FL_85B366:
                       PHB                                  ;85B366|8B      |      ;
                       PHK                                  ;85B367|4B      |      ;
                       PLB                                  ;85B368|AB      |      ;
                       LDY.W TimeTrial_Minutes              ;85B369|AC8E03  |85038E;
                       LDA.W DATA8_85ABA2,Y                 ;85B36C|B9A2AB  |85ABA2;
                       AND.W #$00FF                         ;85B36F|29FF00  |      ;
                       STA.W $0378                          ;85B372|8D7803  |850378;
                       LDX.W #$055C                         ;85B375|A25C05  |      ;
                       JSR.W CODE_FN_85B404                 ;85B378|2004B4  |85B404;
                       LDY.W TimeTrial_Seconds              ;85B37B|AC9003  |850390;
                       LDA.W DATA8_85ABAC,Y                 ;85B37E|B9ACAB  |85ABAC;
                       AND.W #$00FF                         ;85B381|29FF00  |      ;
                       STA.W $0378                          ;85B384|8D7803  |850378;
                       LDA.W DATA8_85AC10,Y                 ;85B387|B910AC  |85AC10;
                       AND.W #$00FF                         ;85B38A|29FF00  |      ;
                       STA.W $0376                          ;85B38D|8D7603  |850376;
                       LDX.W #$0560                         ;85B390|A26005  |      ;
                       JSR.W CODE_FN_85B41B                 ;85B393|201BB4  |85B41B;
                       PLB                                  ;85B396|AB      |      ;
                       RTL                                  ;85B397|6B      |      ;
 
       CODE_FN_85B398:
                       LDA.W $0378                          ;85B398|AD7803  |850378;
                       BEQ +                                ;85B39B|F01E    |85B3BB;
                       CLC                                  ;85B39D|18      |      ;
                       ADC.W #$1010                         ;85B39E|691010  |      ;
                       STA.L $7E2000,X                      ;85B3A1|9F00207E|7E2000;
                       LDA.W $0378                          ;85B3A5|AD7803  |850378;
                       CLC                                  ;85B3A8|18      |      ;
                       ADC.W #$1020                         ;85B3A9|692010  |      ;
                       STA.L $7E2040,X                      ;85B3AC|9F40207E|7E2040;
                       LDA.W #$101F                         ;85B3B0|A91F10  |      ;
                       STA.L $7E2002,X                      ;85B3B3|9F02207E|7E2002;
                       STZ.W $0394                          ;85B3B7|9C9403  |850394;
                       RTS                                  ;85B3BA|60      |      ;
 
 
                     + LDA.W #$0001                         ;85B3BB|A90100  |      ;
                       STA.W $0394                          ;85B3BE|8D9403  |850394;
                       RTS                                  ;85B3C1|60      |      ;
 
       CODE_FN_85B3C2:
                       LDA.W $0376                          ;85B3C2|AD7603  |850376;
                       BNE +                                ;85B3C5|D013    |85B3DA;
                       LDA.W $0394                          ;85B3C7|AD9403  |850394;
                       BEQ +                                ;85B3CA|F00E    |85B3DA;
                       LDA.W #$0000                         ;85B3CC|A90000  |      ;
                       STA.L $7E2000,X                      ;85B3CF|9F00207E|7E2000;
                       STA.L $7E2040,X                      ;85B3D3|9F40207E|7E2040;
                       JMP.W CODE_JP_85B3ED                 ;85B3D7|4CEDB3  |85B3ED;
 
                     + CLC                                  ;85B3DA|18      |      ;
                       ADC.W #$1010                         ;85B3DB|691010  |      ;
                       STA.L $7E2000,X                      ;85B3DE|9F00207E|7E2000;
                       LDA.W $0376                          ;85B3E2|AD7603  |850376;
                       CLC                                  ;85B3E5|18      |      ;
                       ADC.W #$1020                         ;85B3E6|692010  |      ;
                       STA.L $7E2040,X                      ;85B3E9|9F40207E|7E2040;
 
       CODE_JP_85B3ED:
                       LDA.W $0378                          ;85B3ED|AD7803  |850378;
                       CLC                                  ;85B3F0|18      |      ;
                       ADC.W #$1010                         ;85B3F1|691010  |      ;
                       STA.L $7E2002,X                      ;85B3F4|9F02207E|7E2002;
                       LDA.W $0378                          ;85B3F8|AD7803  |850378;
                       CLC                                  ;85B3FB|18      |      ;
                       ADC.W #$1020                         ;85B3FC|692010  |      ;
                       STA.L $7E2042,X                      ;85B3FF|9F42207E|7E2042;
                       RTS                                  ;85B403|60      |      ;
 
       CODE_FN_85B404:
                       LDA.W $0378                          ;85B404|AD7803  |850378;
                       CLC                                  ;85B407|18      |      ;
                       ADC.W #$1010                         ;85B408|691010  |      ;
                       STA.L $7E2000,X                      ;85B40B|9F00207E|7E2000;
                       LDA.W $0378                          ;85B40F|AD7803  |850378;
                       CLC                                  ;85B412|18      |      ;
                       ADC.W #$1020                         ;85B413|692010  |      ;
                       STA.L $7E2040,X                      ;85B416|9F40207E|7E2040;
                       RTS                                  ;85B41A|60      |      ;
 
       CODE_FN_85B41B:
                       LDA.W $0376                          ;85B41B|AD7603  |850376;
                       CLC                                  ;85B41E|18      |      ;
                       ADC.W #$1010                         ;85B41F|691010  |      ;
                       STA.L $7E2000,X                      ;85B422|9F00207E|7E2000;
                       LDA.W $0376                          ;85B426|AD7603  |850376;
                       CLC                                  ;85B429|18      |      ;
                       ADC.W #$1020                         ;85B42A|692010  |      ;
                       STA.L $7E2040,X                      ;85B42D|9F40207E|7E2040;
                       LDA.W $0378                          ;85B431|AD7803  |850378;
                       CLC                                  ;85B434|18      |      ;
                       ADC.W #$1010                         ;85B435|691010  |      ;
                       STA.L $7E2002,X                      ;85B438|9F02207E|7E2002;
                       LDA.W $0378                          ;85B43C|AD7803  |850378;
                       CLC                                  ;85B43F|18      |      ;
                       ADC.W #$1020                         ;85B440|692010  |      ;
                       STA.L $7E2042,X                      ;85B443|9F42207E|7E2042;
                       RTS                                  ;85B447|60      |      ;
 
       CODE_FL_85B448:
                       LDA.W $0404                          ;85B448|AD0404  |820404;
                       CLC                                  ;85B44B|18      |      ;
                       ADC.W $0408                          ;85B44C|6D0804  |820408;
                       AND.W #$01FF                         ;85B44F|29FF01  |      ;
                       ORA.W #$2000                         ;85B452|090020  |      ;
                       STA.L $7E515C                        ;85B455|8F5C517E|7E515C;
                       STA.L $7E515E                        ;85B459|8F5E517E|7E515E;
                       STA.L $7E5160                        ;85B45D|8F60517E|7E5160;
                       STA.L $7E5162                        ;85B461|8F62517E|7E5162;
                       STA.L $7E5164                        ;85B465|8F64517E|7E5164;
                       STA.L $7E5166                        ;85B469|8F66517E|7E5166;
                       STA.L $7E5168                        ;85B46D|8F68517E|7E5168;
                       STA.L $7E516A                        ;85B471|8F6A517E|7E516A;
                       STA.L $7E516C                        ;85B475|8F6C517E|7E516C;
                       STA.L $7E516E                        ;85B479|8F6E517E|7E516E;
                       STA.L $7E5170                        ;85B47D|8F70517E|7E5170;
                       STA.L $7E5172                        ;85B481|8F72517E|7E5172;
                       STA.L $7E51DC                        ;85B485|8FDC517E|7E51DC;
                       STA.L $7E51DE                        ;85B489|8FDE517E|7E51DE;
                       STA.L $7E51E0                        ;85B48D|8FE0517E|7E51E0;
                       STA.L $7E51E2                        ;85B491|8FE2517E|7E51E2;
                       STA.L $7E51E4                        ;85B495|8FE4517E|7E51E4;
                       STA.L $7E51E6                        ;85B499|8FE6517E|7E51E6;
                       STA.L $7E51E8                        ;85B49D|8FE8517E|7E51E8;
                       STA.L $7E51EA                        ;85B4A1|8FEA517E|7E51EA;
                       STA.L $7E51EC                        ;85B4A5|8FEC517E|7E51EC;
                       STA.L $7E51EE                        ;85B4A9|8FEE517E|7E51EE;
                       STA.L $7E51F0                        ;85B4AD|8FF0517E|7E51F0;
                       STA.L $7E51F2                        ;85B4B1|8FF2517E|7E51F2;
                       LDA.W $0408                          ;85B4B5|AD0804  |820408;
                       CLC                                  ;85B4B8|18      |      ;
                       ADC.W #$0010                         ;85B4B9|691000  |      ;
                       AND.W #$01FF                         ;85B4BC|29FF01  |      ;
                       ORA.W #$2000                         ;85B4BF|090020  |      ;
                       STA.L $7E525C                        ;85B4C2|8F5C527E|7E525C;
                       STA.L $7E525E                        ;85B4C6|8F5E527E|7E525E;
                       STA.L $7E5260                        ;85B4CA|8F60527E|7E5260;
                       STA.L $7E5262                        ;85B4CE|8F62527E|7E5262;
                       STA.L $7E5264                        ;85B4D2|8F64527E|7E5264;
                       STA.L $7E5266                        ;85B4D6|8F66527E|7E5266;
                       STA.L $7E5268                        ;85B4DA|8F68527E|7E5268;
                       STA.L $7E526A                        ;85B4DE|8F6A527E|7E526A;
                       STA.L $7E526C                        ;85B4E2|8F6C527E|7E526C;
                       STA.L $7E526E                        ;85B4E6|8F6E527E|7E526E;
                       STA.L $7E5270                        ;85B4EA|8F70527E|7E5270;
                       STA.L $7E5272                        ;85B4EE|8F72527E|7E5272;
                       JSR.W CODE_FN_85B4F6                 ;85B4F2|20F6B4  |85B4F6;
                       RTL                                  ;85B4F5|6B      |      ;
 
       CODE_FN_85B4F6:
                       LDA.W Character_1P                   ;85B4F6|ADBA02  |8202BA;
                       CMP.W #$0006                         ;85B4F9|C90600  |      ;
                       BNE +                                ;85B4FC|D07B    |85B579;
                       LDA.W #$6000                         ;85B4FE|A90060  |      ;
                       STA.L $7E5174                        ;85B501|8F74517E|7E5174;
                       STA.L $7E5176                        ;85B505|8F76517E|7E5176;
                       STA.L $7E5178                        ;85B509|8F78517E|7E5178;
                       STA.L $7E517A                        ;85B50D|8F7A517E|7E517A;
                       STA.L $7E517C                        ;85B511|8F7C517E|7E517C;
                       STA.L $7E517E                        ;85B515|8F7E517E|7E517E;
                       STA.L $7E5180                        ;85B519|8F80517E|7E5180;
                       STA.L $7E5182                        ;85B51D|8F82517E|7E5182;
                       STA.L $7E5184                        ;85B521|8F84517E|7E5184;
                       STA.L $7E5186                        ;85B525|8F86517E|7E5186;
                       STA.L $7E51F4                        ;85B529|8FF4517E|7E51F4;
                       STA.L $7E51F6                        ;85B52D|8FF6517E|7E51F6;
                       STA.L $7E51F8                        ;85B531|8FF8517E|7E51F8;
                       STA.L $7E51FA                        ;85B535|8FFA517E|7E51FA;
                       STA.L $7E51FC                        ;85B539|8FFC517E|7E51FC;
                       STA.L $7E51FE                        ;85B53D|8FFE517E|7E51FE;
                       STA.L $7E5200                        ;85B541|8F00527E|7E5200;
                       STA.L $7E5202                        ;85B545|8F02527E|7E5202;
                       STA.L $7E5204                        ;85B549|8F04527E|7E5204;
                       STA.L $7E5206                        ;85B54D|8F06527E|7E5206;
                       STA.L $7E5274                        ;85B551|8F74527E|7E5274;
                       STA.L $7E5276                        ;85B555|8F76527E|7E5276;
                       STA.L $7E5278                        ;85B559|8F78527E|7E5278;
                       STA.L $7E527A                        ;85B55D|8F7A527E|7E527A;
                       STA.L $7E527C                        ;85B561|8F7C527E|7E527C;
                       STA.L $7E527E                        ;85B565|8F7E527E|7E527E;
                       STA.L $7E5280                        ;85B569|8F80527E|7E5280;
                       STA.L $7E5282                        ;85B56D|8F82527E|7E5282;
                       STA.L $7E5284                        ;85B571|8F84527E|7E5284;
                       STA.L $7E5286                        ;85B575|8F86527E|7E5286;
 
                     + RTS                                  ;85B579|60      |      ;
 
       CODE_FL_85B57A:
                       REP #$20                             ;85B57A|C220    |      ;
                       PHB                                  ;85B57C|8B      |      ;
                       LDA.W #$0088                         ;85B57D|A98800  |      ;
                       PHA                                  ;85B580|48      |      ;
                       PLB                                  ;85B581|AB      |      ;
 
                     - LDA.L $7E8EDE                        ;85B582|AFDE8E7E|7E8EDE;
                       TAX                                  ;85B586|AA      |      ;
                       LDA.W DATA8_00E9E7,X                 ;85B587|BDE7E9  |00E9E7;
                       AND.W #$00FF                         ;85B58A|29FF00  |      ;
                       CMP.W #$0080                         ;85B58D|C98000  |      ;
                       BNE +                                ;85B590|D009    |85B59B;
                       LDA.W #$0000                         ;85B592|A90000  |      ;
                       STA.L $7E8EDE                        ;85B595|8FDE8E7E|7E8EDE;
                       BRA -                                ;85B599|80E7    |85B582;
 
                     + STA.B $00                            ;85B59B|8500    |000000;
                       LDA.L $7E8EDE                        ;85B59D|AFDE8E7E|7E8EDE;
                       INC A                                ;85B5A1|1A      |      ;
                       STA.L $7E8EDE                        ;85B5A2|8FDE8E7E|7E8EDE;
                       LDA.W #$4000                         ;85B5A6|A90040  |      ;
                       CLC                                  ;85B5A9|18      |      ;
                       ADC.B $00                            ;85B5AA|6500    |000000;
                       STA.L $7E5174                        ;85B5AC|8F74517E|7E5174;
                       STA.L $7E5176                        ;85B5B0|8F76517E|7E5176;
                       STA.L $7E5178                        ;85B5B4|8F78517E|7E5178;
                       STA.L $7E517A                        ;85B5B8|8F7A517E|7E517A;
                       STA.L $7E517C                        ;85B5BC|8F7C517E|7E517C;
                       STA.L $7E517E                        ;85B5C0|8F7E517E|7E517E;
                       STA.L $7E5180                        ;85B5C4|8F80517E|7E5180;
                       STA.L $7E5182                        ;85B5C8|8F82517E|7E5182;
                       STA.L $7E5184                        ;85B5CC|8F84517E|7E5184;
                       STA.L $7E5186                        ;85B5D0|8F86517E|7E5186;
                       STA.L $7E51F4                        ;85B5D4|8FF4517E|7E51F4;
                       STA.L $7E51F6                        ;85B5D8|8FF6517E|7E51F6;
                       STA.L $7E51F8                        ;85B5DC|8FF8517E|7E51F8;
                       STA.L $7E51FA                        ;85B5E0|8FFA517E|7E51FA;
                       STA.L $7E51FC                        ;85B5E4|8FFC517E|7E51FC;
                       STA.L $7E51FE                        ;85B5E8|8FFE517E|7E51FE;
                       STA.L $7E5200                        ;85B5EC|8F00527E|7E5200;
                       STA.L $7E5202                        ;85B5F0|8F02527E|7E5202;
                       STA.L $7E5204                        ;85B5F4|8F04527E|7E5204;
                       STA.L $7E5206                        ;85B5F8|8F06527E|7E5206;
                       STA.L $7E5274                        ;85B5FC|8F74527E|7E5274;
                       STA.L $7E5276                        ;85B600|8F76527E|7E5276;
                       STA.L $7E5278                        ;85B604|8F78527E|7E5278;
                       STA.L $7E527A                        ;85B608|8F7A527E|7E527A;
                       STA.L $7E527C                        ;85B60C|8F7C527E|7E527C;
                       STA.L $7E527E                        ;85B610|8F7E527E|7E527E;
                       STA.L $7E5280                        ;85B614|8F80527E|7E5280;
                       STA.L $7E5282                        ;85B618|8F82527E|7E5282;
                       STA.L $7E5284                        ;85B61C|8F84527E|7E5284;
                       STA.L $7E5286                        ;85B620|8F86527E|7E5286;
                       REP #$20                             ;85B624|C220    |      ;
                       PLB                                  ;85B626|AB      |      ;
                       PLB                                  ;85B627|AB      |      ;
                       RTL                                  ;85B628|6B      |      ;
 
       CODE_FL_85B629:
                       REP #$30                             ;85B629|C230    |      ;
                       LDX.W #$0000                         ;85B62B|A20000  |      ;
                       LDA.W #$0017                         ;85B62E|A91700  |      ;
                       STA.L $7E50E8,X                      ;85B631|9FE8507E|7E50E8;
                       LDA.W #$0030                         ;85B635|A93000  |      ;
                       STA.L $7E50E9,X                      ;85B638|9FE9507E|7E50E9;
                       INX                                  ;85B63C|E8      |      ;
                       INX                                  ;85B63D|E8      |      ;
                       INX                                  ;85B63E|E8      |      ;
                       LDA.W $040C                          ;85B63F|AD0C04  |82040C;
                       STA.B $00                            ;85B642|8500    |000000;
                       LDA.L $7E63B1                        ;85B644|AFB1637E|7E63B1;
                       BEQ +                                ;85B648|F006    |85B650;
                       LDA.W #$0070                         ;85B64A|A97000  |      ;
                       JMP.W CODE_JP_85B653                 ;85B64D|4C53B6  |85B653;
 
                     + LDA.W #$00C0                         ;85B650|A9C000  |      ;
 
       CODE_JP_85B653:
                       SEC                                  ;85B653|38      |      ;
                       SBC.B $00                            ;85B654|E500    |000000;
                       STA.B $02                            ;85B656|8502    |000002;
                       BEQ +                                ;85B658|F033    |85B68D;
                       BMI +                                ;85B65A|3031    |85B68D;
 
       CODE_JP_85B65C:
                       CMP.W #$007F                         ;85B65C|C97F00  |      ;
                       BEQ ++                               ;85B65F|F01E    |85B67F;
                       BCC ++                               ;85B661|901C    |85B67F;
                       LDA.W #$007F                         ;85B663|A97F00  |      ;
                       STA.L $7E50E8,X                      ;85B666|9FE8507E|7E50E8;
                       LDA.W #$0000                         ;85B66A|A90000  |      ;
                       STA.L $7E50E9,X                      ;85B66D|9FE9507E|7E50E9;
                       INX                                  ;85B671|E8      |      ;
                       INX                                  ;85B672|E8      |      ;
                       INX                                  ;85B673|E8      |      ;
                       LDA.B $02                            ;85B674|A502    |000002;
                       SEC                                  ;85B676|38      |      ;
                       SBC.W #$007F                         ;85B677|E97F00  |      ;
                       STA.B $02                            ;85B67A|8502    |000002;
                       JMP.W CODE_JP_85B65C                 ;85B67C|4C5CB6  |85B65C;
 
                    ++ STA.L $7E50E8,X                      ;85B67F|9FE8507E|7E50E8;
                       LDA.W #$0000                         ;85B683|A90000  |      ;
                       STA.L $7E50E9,X                      ;85B686|9FE9507E|7E50E9;
                       INX                                  ;85B68A|E8      |      ;
                       INX                                  ;85B68B|E8      |      ;
                       INX                                  ;85B68C|E8      |      ;
 
                     + LDA.W $040C                          ;85B68D|AD0C04  |82040C;
                       CMP.W #$00C0                         ;85B690|C9C000  |      ;
                       BMI +                                ;85B693|3003    |85B698;
                       LDA.W #$00C0                         ;85B695|A9C000  |      ;
 
                     + STA.B $00                            ;85B698|8500    |000000;
                       LDA.W #$0000                         ;85B69A|A90000  |      ;
                       STA.B $02                            ;85B69D|8502    |000002;
                       LDA.B $00                            ;85B69F|A500    |000000;
                       SEC                                  ;85B6A1|38      |      ;
                       SBC.B $02                            ;85B6A2|E502    |000002;
                       BEQ +                                ;85B6A4|F039    |85B6DF;
                       BPL ++                               ;85B6A6|1004    |85B6AC;
                       EOR.W #$FFFF                         ;85B6A8|49FFFF  |      ;
                       INC A                                ;85B6AB|1A      |      ;
 
                    ++ STA.B $02                            ;85B6AC|8502    |000002;
 
       CODE_JP_85B6AE:
                       CMP.W #$007F                         ;85B6AE|C97F00  |      ;
                       BEQ ++                               ;85B6B1|F01E    |85B6D1;
                       BCC ++                               ;85B6B3|901C    |85B6D1;
                       LDA.W #$007F                         ;85B6B5|A97F00  |      ;
                       STA.L $7E50E8,X                      ;85B6B8|9FE8507E|7E50E8;
                       LDA.W #$0010                         ;85B6BC|A91000  |      ;
                       STA.L $7E50E9,X                      ;85B6BF|9FE9507E|7E50E9;
                       INX                                  ;85B6C3|E8      |      ;
                       INX                                  ;85B6C4|E8      |      ;
                       INX                                  ;85B6C5|E8      |      ;
                       LDA.B $02                            ;85B6C6|A502    |000002;
                       SEC                                  ;85B6C8|38      |      ;
                       SBC.W #$007F                         ;85B6C9|E97F00  |      ;
                       STA.B $02                            ;85B6CC|8502    |000002;
                       JMP.W CODE_JP_85B6AE                 ;85B6CE|4CAEB6  |85B6AE;
 
 
                    ++ STA.L $7E50E8,X                      ;85B6D1|9FE8507E|7E50E8;
                       LDA.W #$0010                         ;85B6D5|A91000  |      ;
                       STA.L $7E50E9,X                      ;85B6D8|9FE9507E|7E50E9;
                       INX                                  ;85B6DC|E8      |      ;
                       INX                                  ;85B6DD|E8      |      ;
                       INX                                  ;85B6DE|E8      |      ;
 
                     + LDA.W #$0001                         ;85B6DF|A90100  |      ;
                       STA.L $7E50E8,X                      ;85B6E2|9FE8507E|7E50E8;
                       LDA.W #$0020                         ;85B6E6|A92000  |      ;
                       STA.L $7E50E9,X                      ;85B6E9|9FE9507E|7E50E9;
                       SEP #$20                             ;85B6ED|E220    |      ;
                       LDA.B #$00                           ;85B6EF|A900    |      ;
                       STA.L $7E50EB,X                      ;85B6F1|9FEB507E|7E50EB;
                       REP #$20                             ;85B6F5|C220    |      ;
                       CPX.W #$0020                         ;85B6F7|E02000  |      ;
                       BCC +                                ;85B6FA|9002    |85B6FE;
 
          CODE_85B6FC:
                       BRA CODE_85B6FC                      ;85B6FC|80FE    |85B6FC;
 
 
                     + LDA.W $0408                          ;85B6FE|AD0804  |820408;
                       STA.W $040C                          ;85B701|8D0C04  |82040C;
                       RTL                                  ;85B704|6B      |      ;
 
       CODE_FL_85B705:
                       LDA.W $0408                          ;85B705|AD0804  |870408;
                       CMP.W $040A                          ;85B708|CD0A04  |87040A;
                       BPL +                                ;85B70B|1005    |85B712;
                       JSL.L CODE_FL_85B717                 ;85B70D|2217B785|85B717;
                       RTL                                  ;85B711|6B      |      ;
 
                     + JSL.L CODE_FL_85B86C                 ;85B712|226CB885|85B86C;
                       RTL                                  ;85B716|6B      |      ;
 
       CODE_FL_85B717:
                       LDA.W $0404                          ;85B717|AD0404  |870404;
                       CLC                                  ;85B71A|18      |      ;
                       ADC.W $0408                          ;85B71B|6D0804  |870408;
                       AND.W #$01FF                         ;85B71E|29FF01  |      ;
                       ORA.W #$2000                         ;85B721|090020  |      ;
                       STA.L $7E5148                        ;85B724|8F48517E|7E5148;
                       STA.L $7E514A                        ;85B728|8F4A517E|7E514A;
                       STA.L $7E514C                        ;85B72C|8F4C517E|7E514C;
                       STA.L $7E514E                        ;85B730|8F4E517E|7E514E;
                       STA.L $7E5150                        ;85B734|8F50517E|7E5150;
                       STA.L $7E5152                        ;85B738|8F52517E|7E5152;
                       STA.L $7E5154                        ;85B73C|8F54517E|7E5154;
                       STA.L $7E5156                        ;85B740|8F56517E|7E5156;
                       STA.L $7E5158                        ;85B744|8F58517E|7E5158;
                       STA.L $7E515A                        ;85B748|8F5A517E|7E515A;
                       STA.L $7E515C                        ;85B74C|8F5C517E|7E515C;
                       STA.L $7E515E                        ;85B750|8F5E517E|7E515E;
                       STA.L $7E51C8                        ;85B754|8FC8517E|7E51C8;
                       STA.L $7E51CA                        ;85B758|8FCA517E|7E51CA;
                       STA.L $7E51CC                        ;85B75C|8FCC517E|7E51CC;
                       STA.L $7E51CE                        ;85B760|8FCE517E|7E51CE;
                       STA.L $7E51D0                        ;85B764|8FD0517E|7E51D0;
                       STA.L $7E51D2                        ;85B768|8FD2517E|7E51D2;
                       STA.L $7E51D4                        ;85B76C|8FD4517E|7E51D4;
                       STA.L $7E51D6                        ;85B770|8FD6517E|7E51D6;
                       STA.L $7E51D8                        ;85B774|8FD8517E|7E51D8;
                       STA.L $7E51DA                        ;85B778|8FDA517E|7E51DA;
                       STA.L $7E51DC                        ;85B77C|8FDC517E|7E51DC;
                       STA.L $7E51DE                        ;85B780|8FDE517E|7E51DE;
                       LDA.W $0408                          ;85B784|AD0804  |870408;
                       CLC                                  ;85B787|18      |      ;
                       ADC.W #$0020                         ;85B788|692000  |      ;
                       AND.W #$01FF                         ;85B78B|29FF01  |      ;
                       ORA.W #$2000                         ;85B78E|090020  |      ;
                       STA.L $7E5248                        ;85B791|8F48527E|7E5248;
                       STA.L $7E524A                        ;85B795|8F4A527E|7E524A;
                       STA.L $7E524C                        ;85B799|8F4C527E|7E524C;
                       STA.L $7E524E                        ;85B79D|8F4E527E|7E524E;
                       STA.L $7E5250                        ;85B7A1|8F50527E|7E5250;
                       STA.L $7E5252                        ;85B7A5|8F52527E|7E5252;
                       STA.L $7E5254                        ;85B7A9|8F54527E|7E5254;
                       STA.L $7E5256                        ;85B7AD|8F56527E|7E5256;
                       STA.L $7E5258                        ;85B7B1|8F58527E|7E5258;
                       STA.L $7E525A                        ;85B7B5|8F5A527E|7E525A;
                       STA.L $7E525C                        ;85B7B9|8F5C527E|7E525C;
                       STA.L $7E525E                        ;85B7BD|8F5E527E|7E525E;
                       LDA.W $0406                          ;85B7C1|AD0604  |870406;
                       CLC                                  ;85B7C4|18      |      ;
                       ADC.W $040A                          ;85B7C5|6D0A04  |87040A;
                       AND.W #$01FF                         ;85B7C8|29FF01  |      ;
                       ORA.W #$2000                         ;85B7CB|090020  |      ;
                       STA.L $7E516C                        ;85B7CE|8F6C517E|7E516C;
                       STA.L $7E516E                        ;85B7D2|8F6E517E|7E516E;
                       STA.L $7E5170                        ;85B7D6|8F70517E|7E5170;
                       STA.L $7E5172                        ;85B7DA|8F72517E|7E5172;
                       STA.L $7E5174                        ;85B7DE|8F74517E|7E5174;
                       STA.L $7E5176                        ;85B7E2|8F76517E|7E5176;
                       STA.L $7E5178                        ;85B7E6|8F78517E|7E5178;
                       STA.L $7E517A                        ;85B7EA|8F7A517E|7E517A;
                       STA.L $7E517C                        ;85B7EE|8F7C517E|7E517C;
                       STA.L $7E517E                        ;85B7F2|8F7E517E|7E517E;
                       STA.L $7E5180                        ;85B7F6|8F80517E|7E5180;
                       STA.L $7E5182                        ;85B7FA|8F82517E|7E5182;
                       LDA.W $040A                          ;85B7FE|AD0A04  |87040A;
                       CLC                                  ;85B801|18      |      ;
                       ADC.W #$0020                         ;85B802|692000  |      ;
                       AND.W #$01FF                         ;85B805|29FF01  |      ;
                       ORA.W #$2000                         ;85B808|090020  |      ;
                       STA.L $7E51EC                        ;85B80B|8FEC517E|7E51EC;
                       STA.L $7E51EE                        ;85B80F|8FEE517E|7E51EE;
                       STA.L $7E51F0                        ;85B813|8FF0517E|7E51F0;
                       STA.L $7E51F2                        ;85B817|8FF2517E|7E51F2;
                       STA.L $7E51F4                        ;85B81B|8FF4517E|7E51F4;
                       STA.L $7E51F6                        ;85B81F|8FF6517E|7E51F6;
                       STA.L $7E51F8                        ;85B823|8FF8517E|7E51F8;
                       STA.L $7E51FA                        ;85B827|8FFA517E|7E51FA;
                       STA.L $7E51FC                        ;85B82B|8FFC517E|7E51FC;
                       STA.L $7E51FE                        ;85B82F|8FFE517E|7E51FE;
                       STA.L $7E5200                        ;85B833|8F00527E|7E5200;
                       STA.L $7E5202                        ;85B837|8F02527E|7E5202;
                       STA.L $7E526C                        ;85B83B|8F6C527E|7E526C;
                       STA.L $7E526E                        ;85B83F|8F6E527E|7E526E;
                       STA.L $7E5270                        ;85B843|8F70527E|7E5270;
                       STA.L $7E5272                        ;85B847|8F72527E|7E5272;
                       STA.L $7E5274                        ;85B84B|8F74527E|7E5274;
                       STA.L $7E5276                        ;85B84F|8F76527E|7E5276;
                       STA.L $7E5278                        ;85B853|8F78527E|7E5278;
                       STA.L $7E527A                        ;85B857|8F7A527E|7E527A;
                       STA.L $7E527C                        ;85B85B|8F7C527E|7E527C;
                       STA.L $7E527E                        ;85B85F|8F7E527E|7E527E;
                       STA.L $7E5280                        ;85B863|8F80527E|7E5280;
                       STA.L $7E5282                        ;85B867|8F82527E|7E5282;
                       RTL                                  ;85B86B|6B      |      ;
 
       CODE_FL_85B86C:
                       LDA.W $0404                          ;85B86C|AD0404  |870404;
                       CLC                                  ;85B86F|18      |      ;
                       ADC.W $0408                          ;85B870|6D0804  |870408;
                       AND.W #$01FF                         ;85B873|29FF01  |      ;
                       ORA.W #$2000                         ;85B876|090020  |      ;
                       STA.L $7E5148                        ;85B879|8F48517E|7E5148;
                       STA.L $7E514A                        ;85B87D|8F4A517E|7E514A;
                       STA.L $7E514C                        ;85B881|8F4C517E|7E514C;
                       STA.L $7E514E                        ;85B885|8F4E517E|7E514E;
                       STA.L $7E5150                        ;85B889|8F50517E|7E5150;
                       STA.L $7E5152                        ;85B88D|8F52517E|7E5152;
                       STA.L $7E5154                        ;85B891|8F54517E|7E5154;
                       STA.L $7E5156                        ;85B895|8F56517E|7E5156;
                       STA.L $7E5158                        ;85B899|8F58517E|7E5158;
                       STA.L $7E515A                        ;85B89D|8F5A517E|7E515A;
                       STA.L $7E515C                        ;85B8A1|8F5C517E|7E515C;
                       STA.L $7E515E                        ;85B8A5|8F5E517E|7E515E;
                       LDA.W $0408                          ;85B8A9|AD0804  |870408;
                       CLC                                  ;85B8AC|18      |      ;
                       ADC.W #$0020                         ;85B8AD|692000  |      ;
                       AND.W #$01FF                         ;85B8B0|29FF01  |      ;
                       ORA.W #$2000                         ;85B8B3|090020  |      ;
                       STA.L $7E51C8                        ;85B8B6|8FC8517E|7E51C8;
                       STA.L $7E51CA                        ;85B8BA|8FCA517E|7E51CA;
                       STA.L $7E51CC                        ;85B8BE|8FCC517E|7E51CC;
                       STA.L $7E51CE                        ;85B8C2|8FCE517E|7E51CE;
                       STA.L $7E51D0                        ;85B8C6|8FD0517E|7E51D0;
                       STA.L $7E51D2                        ;85B8CA|8FD2517E|7E51D2;
                       STA.L $7E51D4                        ;85B8CE|8FD4517E|7E51D4;
                       STA.L $7E51D6                        ;85B8D2|8FD6517E|7E51D6;
                       STA.L $7E51D8                        ;85B8D6|8FD8517E|7E51D8;
                       STA.L $7E51DA                        ;85B8DA|8FDA517E|7E51DA;
                       STA.L $7E51DC                        ;85B8DE|8FDC517E|7E51DC;
                       STA.L $7E51DE                        ;85B8E2|8FDE517E|7E51DE;
                       STA.L $7E5248                        ;85B8E6|8F48527E|7E5248;
                       STA.L $7E524A                        ;85B8EA|8F4A527E|7E524A;
                       STA.L $7E524C                        ;85B8EE|8F4C527E|7E524C;
                       STA.L $7E524E                        ;85B8F2|8F4E527E|7E524E;
                       STA.L $7E5250                        ;85B8F6|8F50527E|7E5250;
                       STA.L $7E5252                        ;85B8FA|8F52527E|7E5252;
                       STA.L $7E5254                        ;85B8FE|8F54527E|7E5254;
                       STA.L $7E5256                        ;85B902|8F56527E|7E5256;
                       STA.L $7E5258                        ;85B906|8F58527E|7E5258;
                       STA.L $7E525A                        ;85B90A|8F5A527E|7E525A;
                       STA.L $7E525C                        ;85B90E|8F5C527E|7E525C;
                       STA.L $7E525E                        ;85B912|8F5E527E|7E525E;
                       LDA.W $0406                          ;85B916|AD0604  |870406;
                       CLC                                  ;85B919|18      |      ;
                       ADC.W $040A                          ;85B91A|6D0A04  |87040A;
                       AND.W #$01FF                         ;85B91D|29FF01  |      ;
                       ORA.W #$2000                         ;85B920|090020  |      ;
                       STA.L $7E516C                        ;85B923|8F6C517E|7E516C;
                       STA.L $7E516E                        ;85B927|8F6E517E|7E516E;
                       STA.L $7E5170                        ;85B92B|8F70517E|7E5170;
                       STA.L $7E5172                        ;85B92F|8F72517E|7E5172;
                       STA.L $7E5174                        ;85B933|8F74517E|7E5174;
                       STA.L $7E5176                        ;85B937|8F76517E|7E5176;
                       STA.L $7E5178                        ;85B93B|8F78517E|7E5178;
                       STA.L $7E517A                        ;85B93F|8F7A517E|7E517A;
                       STA.L $7E517C                        ;85B943|8F7C517E|7E517C;
                       STA.L $7E517E                        ;85B947|8F7E517E|7E517E;
                       STA.L $7E5180                        ;85B94B|8F80517E|7E5180;
                       STA.L $7E5182                        ;85B94F|8F82517E|7E5182;
                       STA.L $7E51EC                        ;85B953|8FEC517E|7E51EC;
                       STA.L $7E51EE                        ;85B957|8FEE517E|7E51EE;
                       STA.L $7E51F0                        ;85B95B|8FF0517E|7E51F0;
                       STA.L $7E51F2                        ;85B95F|8FF2517E|7E51F2;
                       STA.L $7E51F4                        ;85B963|8FF4517E|7E51F4;
                       STA.L $7E51F6                        ;85B967|8FF6517E|7E51F6;
                       STA.L $7E51F8                        ;85B96B|8FF8517E|7E51F8;
                       STA.L $7E51FA                        ;85B96F|8FFA517E|7E51FA;
                       STA.L $7E51FC                        ;85B973|8FFC517E|7E51FC;
                       STA.L $7E51FE                        ;85B977|8FFE517E|7E51FE;
                       STA.L $7E5200                        ;85B97B|8F00527E|7E5200;
                       STA.L $7E5202                        ;85B97F|8F02527E|7E5202;
                       LDA.W $040A                          ;85B983|AD0A04  |87040A;
                       CLC                                  ;85B986|18      |      ;
                       ADC.W #$0020                         ;85B987|692000  |      ;
                       AND.W #$01FF                         ;85B98A|29FF01  |      ;
                       ORA.W #$2000                         ;85B98D|090020  |      ;
                       STA.L $7E526C                        ;85B990|8F6C527E|7E526C;
                       STA.L $7E526E                        ;85B994|8F6E527E|7E526E;
                       STA.L $7E5270                        ;85B998|8F70527E|7E5270;
                       STA.L $7E5272                        ;85B99C|8F72527E|7E5272;
                       STA.L $7E5274                        ;85B9A0|8F74527E|7E5274;
                       STA.L $7E5276                        ;85B9A4|8F76527E|7E5276;
                       STA.L $7E5278                        ;85B9A8|8F78527E|7E5278;
                       STA.L $7E527A                        ;85B9AC|8F7A527E|7E527A;
                       STA.L $7E527C                        ;85B9B0|8F7C527E|7E527C;
                       STA.L $7E527E                        ;85B9B4|8F7E527E|7E527E;
                       STA.L $7E5280                        ;85B9B8|8F80527E|7E5280;
                       STA.L $7E5282                        ;85B9BC|8F82527E|7E5282;
                       RTL                                  ;85B9C0|6B      |      ;
 
       CODE_FL_85B9C1:
                       REP #$30                             ;85B9C1|C230    |      ;
                       LDX.W #$0000                         ;85B9C3|A20000  |      ;
                       LDA.W #$0017                         ;85B9C6|A91700  |      ;
                       STA.L $7E50E8,X                      ;85B9C9|9FE8507E|7E50E8;
                       LDA.W #$0030                         ;85B9CD|A93000  |      ;
                       STA.L $7E50E9,X                      ;85B9D0|9FE9507E|7E50E9;
                       INX                                  ;85B9D4|E8      |      ;
                       INX                                  ;85B9D5|E8      |      ;
                       INX                                  ;85B9D6|E8      |      ;
                       LDA.W $040C                          ;85B9D7|AD0C04  |87040C;
                       CMP.W $040E                          ;85B9DA|CD0E04  |87040E;
                       BPL +                                ;85B9DD|1003    |85B9E2;
                       LDA.W $040E                          ;85B9DF|AD0E04  |87040E;
 
                     + STA.B $00                            ;85B9E2|8500    |000000;
                       LDA.W #$00C0                         ;85B9E4|A9C000  |      ;
                       SEC                                  ;85B9E7|38      |      ;
                       SBC.B $00                            ;85B9E8|E500    |000000;
                       STA.B $02                            ;85B9EA|8502    |000002;
                       BEQ +                                ;85B9EC|F033    |85BA21;
                       BMI +                                ;85B9EE|3031    |85BA21;
 
       CODE_JP_85B9F0:
                       CMP.W #$007F                         ;85B9F0|C97F00  |      ;
                       BEQ ++                               ;85B9F3|F01E    |85BA13;
                       BCC ++                               ;85B9F5|901C    |85BA13;
                       LDA.W #$007F                         ;85B9F7|A97F00  |      ;
                       STA.L $7E50E8,X                      ;85B9FA|9FE8507E|7E50E8;
                       LDA.W #$0000                         ;85B9FE|A90000  |      ;
                       STA.L $7E50E9,X                      ;85BA01|9FE9507E|7E50E9;
                       INX                                  ;85BA05|E8      |      ;
                       INX                                  ;85BA06|E8      |      ;
                       INX                                  ;85BA07|E8      |      ;
                       LDA.B $02                            ;85BA08|A502    |000002;
                       SEC                                  ;85BA0A|38      |      ;
                       SBC.W #$007F                         ;85BA0B|E97F00  |      ;
                       STA.B $02                            ;85BA0E|8502    |000002;
                       JMP.W CODE_JP_85B9F0                 ;85BA10|4CF0B9  |85B9F0;
 
                    ++ STA.L $7E50E8,X                      ;85BA13|9FE8507E|7E50E8;
                       LDA.W #$0000                         ;85BA17|A90000  |      ;
                       STA.L $7E50E9,X                      ;85BA1A|9FE9507E|7E50E9;
                       INX                                  ;85BA1E|E8      |      ;
                       INX                                  ;85BA1F|E8      |      ;
                       INX                                  ;85BA20|E8      |      ;
 
                     + LDA.W $040C                          ;85BA21|AD0C04  |87040C;
                       CMP.W #$00C0                         ;85BA24|C9C000  |      ;
                       BMI +                                ;85BA27|3003    |85BA2C;
                       LDA.W #$00C0                         ;85BA29|A9C000  |      ;
 
                     + STA.B $00                            ;85BA2C|8500    |000000;
                       LDA.W $040E                          ;85BA2E|AD0E04  |87040E;
                       CMP.W #$00C0                         ;85BA31|C9C000  |      ;
                       BMI +                                ;85BA34|3003    |85BA39;
                       LDA.W #$00C0                         ;85BA36|A9C000  |      ;
 
                     + STA.B $02                            ;85BA39|8502    |000002;
                       LDA.B $00                            ;85BA3B|A500    |000000;
                       SEC                                  ;85BA3D|38      |      ;
                       SBC.B $02                            ;85BA3E|E502    |000002;
                       BEQ +                                ;85BA40|F039    |85BA7B;
                       BPL ++                               ;85BA42|1004    |85BA48;
                       EOR.W #$FFFF                         ;85BA44|49FFFF  |      ;
                       INC A                                ;85BA47|1A      |      ;
 
                    ++ STA.B $02                            ;85BA48|8502    |000002;
 
       CODE_JP_85BA4A:
                       CMP.W #$007F                         ;85BA4A|C97F00  |      ;
                       BEQ ++                               ;85BA4D|F01E    |85BA6D;
                       BCC ++                               ;85BA4F|901C    |85BA6D;
                       LDA.W #$007F                         ;85BA51|A97F00  |      ;
                       STA.L $7E50E8,X                      ;85BA54|9FE8507E|7E50E8;
                       LDA.W #$0010                         ;85BA58|A91000  |      ;
                       STA.L $7E50E9,X                      ;85BA5B|9FE9507E|7E50E9;
                       INX                                  ;85BA5F|E8      |      ;
                       INX                                  ;85BA60|E8      |      ;
                       INX                                  ;85BA61|E8      |      ;
                       LDA.B $02                            ;85BA62|A502    |000002;
                       SEC                                  ;85BA64|38      |      ;
                       SBC.W #$007F                         ;85BA65|E97F00  |      ;
                       STA.B $02                            ;85BA68|8502    |000002;
                       JMP.W CODE_JP_85BA4A                 ;85BA6A|4C4ABA  |85BA4A;
 
                    ++ STA.L $7E50E8,X                      ;85BA6D|9FE8507E|7E50E8;
                       LDA.W #$0010                         ;85BA71|A91000  |      ;
                       STA.L $7E50E9,X                      ;85BA74|9FE9507E|7E50E9;
                       INX                                  ;85BA78|E8      |      ;
                       INX                                  ;85BA79|E8      |      ;
                       INX                                  ;85BA7A|E8      |      ;
 
                     + LDA.W #$0001                         ;85BA7B|A90100  |      ;
                       STA.L $7E50E8,X                      ;85BA7E|9FE8507E|7E50E8;
                       LDA.W #$0020                         ;85BA82|A92000  |      ;
                       STA.L $7E50E9,X                      ;85BA85|9FE9507E|7E50E9;
                       SEP #$20                             ;85BA89|E220    |      ;
                       LDA.B #$00                           ;85BA8B|A900    |      ;
                       STA.L $7E50EB,X                      ;85BA8D|9FEB507E|7E50EB;
                       REP #$20                             ;85BA91|C220    |      ;
                       CPX.W #$0020                         ;85BA93|E02000  |      ;
                       BCC +                                ;85BA96|9002    |85BA9A;
                       db $80,$FE                           ;85BA98|        |85BA98;
 
                     + LDA.W $0408                          ;85BA9A|AD0804  |870408;
                       STA.W $040C                          ;85BA9D|8D0C04  |87040C;
                       LDA.W $040A                          ;85BAA0|AD0A04  |87040A;
                       STA.W $040E                          ;85BAA3|8D0E04  |87040E;
                       RTL                                  ;85BAA6|6B      |      ;
 
       CODE_FL_85BAA7:
                       REP #$30                             ;85BAA7|C230    |      ;
                       LDA.L $7E6395                        ;85BAA9|AF95637E|7E6395;
                       BNE +                                ;85BAAD|D037    |85BAE6;
                       PHB                                  ;85BAAF|8B      |      ;
                       PHK                                  ;85BAB0|4B      |      ;
                       PLB                                  ;85BAB1|AB      |      ;
                       LDA.L $7E528E                        ;85BAB2|AF8E527E|7E528E;
                       BEQ ++                               ;85BAB6|F007    |85BABF;
                       DEC A                                ;85BAB8|3A      |      ;
                       STA.L $7E528E                        ;85BAB9|8F8E527E|7E528E;
                       PLB                                  ;85BABD|AB      |      ;
                       RTL                                  ;85BABE|6B      |      ;
 
                    ++ LDA.L $7E528C                        ;85BABF|AF8C527E|7E528C;
                       ASL A                                ;85BAC3|0A      |      ;
                       ASL A                                ;85BAC4|0A      |      ;
                       TAX                                  ;85BAC5|AA      |      ;
                       LDA.W DATA8_85BAE7,X                 ;85BAC6|BDE7BA  |85BAE7;
                       STA.L $7E528E                        ;85BAC9|8F8E527E|7E528E;
                       LDA.W DATA8_85BAE9,X                 ;85BACD|BDE9BA  |85BAE9;
                       STA.L $7E8824                        ;85BAD0|8F24887E|7E8824;
                       LDA.L $7E528C                        ;85BAD4|AF8C527E|7E528C;
                       INC A                                ;85BAD8|1A      |      ;
                       CMP.W #$0005                         ;85BAD9|C90500  |      ;
                       BNE ++                               ;85BADC|D003    |85BAE1;
                       LDA.W #$0000                         ;85BADE|A90000  |      ;
 
                    ++ STA.L $7E528C                        ;85BAE1|8F8C527E|7E528C;
                       PLB                                  ;85BAE5|AB      |      ;
 
                     + RTL                                  ;85BAE6|6B      |      ;
 
         DATA8_85BAE7:
                       db $08,$00                           ;85BAE7|        |      ;
 
         DATA8_85BAE9:
                       db $00,$00,$02,$00,$07,$10,$02,$00   ;85BAE9|        |      ;
                       db $0E,$20,$18,$00,$15,$30,$02,$00   ;85BAF1|        |      ;
                       db $07,$10                           ;85BAF9|        |      ;
 
       CODE_FL_85BAFB:
                       PHB                                  ;85BAFB|8B      |      ;
                       PHK                                  ;85BAFC|4B      |      ;
                       PLB                                  ;85BAFD|AB      |      ;
                       REP #$30                             ;85BAFE|C230    |      ;
                       STA.B $04                            ;85BB00|8504    |000004;
                       STX.B $CF                            ;85BB02|86CF    |0000CF;
                       STY.B $06                            ;85BB04|8406    |000006;
                       LDA.B $02                            ;85BB06|A502    |000002;
                       STA.B $D3                            ;85BB08|85D3    |0000D3;
                       LDA.W #$F1FF                         ;85BB0A|A9FFF1  |      ;
                       STA.B $D8                            ;85BB0D|85D8    |0000D8;
                       LDA.B $08                            ;85BB0F|A508    |000008;
                       ASL A                                ;85BB11|0A      |      ;
                       TAX                                  ;85BB12|AA      |      ;
                       JSR.W (PTR16_85BB22,X)               ;85BB13|FC22BB  |85BB22;
                       LDA.B $00                            ;85BB16|A500    |000000;
                       STA.B $DA                            ;85BB18|85DA    |0000DA;
                       JSL.L CODE_FL_80BC55                 ;85BB1A|2255BC80|80BC55;
                       LDA.B $04                            ;85BB1E|A504    |000004;
                       PLB                                  ;85BB20|AB      |      ;
                       RTL                                  ;85BB21|6B      |      ;
         PTR16_85BB22:
                       dw CODE_85BB26                       ;85BB22|        |85BB26;
                       dw DATA8_85BB6E                      ;85BB24|        |85BB6E;
 
          CODE_85BB26:
                       LDA.B $04                            ;85BB26|A504    |000004;
                       TAX                                  ;85BB28|AA      |      ;
                       LDA.W DATA8_85BB41,X                 ;85BB29|BD41BB  |85BB41;
                       AND.W #$00FF                         ;85BB2C|29FF00  |      ;
                       CMP.W #$0080                         ;85BB2F|C98000  |      ;
                       BNE +                                ;85BB32|D005    |85BB39;
                       LDA.W #$0000                         ;85BB34|A90000  |      ;
                       STA.B $04                            ;85BB37|8504    |000004;
 
                     + CLC                                  ;85BB39|18      |      ;
                       ADC.B $06                            ;85BB3A|6506    |000006;
                       STA.B $D1                            ;85BB3C|85D1    |0000D1;
                       INC.B $04                            ;85BB3E|E604    |000004;
                       RTS                                  ;85BB40|60      |      ;
 
         DATA8_85BB41:
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85BB41|        |      ;
                       db $00,$00,$00,$00,$00,$00,$01,$01   ;85BB49|        |      ;
                       db $01,$01,$01,$02,$03,$04,$04,$05   ;85BB51|        |      ;
                       db $05,$05,$05,$05,$05,$05,$05,$05   ;85BB59|        |      ;
                       db $05,$04,$04,$04,$04,$03,$02,$01   ;85BB61|        |      ;
                       db $01,$01,$01,$01,$80               ;85BB69|        |      ;
 
         DATA8_85BB6E:
                       db $A5                               ;85BB6E|        |      ;
                       db $06,$85,$D1,$60                   ;85BB6F|        |000085;
 
       CODE_FL_85BB73:
                       PHX                                  ;85BB73|DA      |      ;
                       PHY                                  ;85BB74|5A      |      ;
                       LDY.W $1F20                          ;85BB75|AC201F  |891F20;
                       CPY.W #$01FD                         ;85BB78|C0FD01  |      ;
                       BCS +                                ;85BB7B|B017    |85BB94;
                       TYA                                  ;85BB7D|98      |      ;
                       CLC                                  ;85BB7E|18      |      ;
                       ADC.W #$0004                         ;85BB7F|690400  |      ;
                       STA.W $1F20                          ;85BB82|8D201F  |891F20;
                       LDA.B $CF                            ;85BB85|A5CF    |0000CF;
                       STA.W $1D00,Y                        ;85BB87|99001D  |891D00;
                       LDA.B $D1                            ;85BB8A|A5D1    |0000D1;
                       STA.W $1D01,Y                        ;85BB8C|99011D  |891D01;
                       LDA.B $D3                            ;85BB8F|A5D3    |0000D3;
                       STA.W $1D02,Y                        ;85BB91|99021D  |891D02;
 
                     + PLY                                  ;85BB94|7A      |      ;
                       PLX                                  ;85BB95|FA      |      ;
                       RTL                                  ;85BB96|6B      |      ;
 
       CODE_FL_85BB97:
                       STX.B $CF                            ;85BB97|86CF    |0000CF;
                       STA.B $D3                            ;85BB99|85D3    |0000D3;
                       REP #$20                             ;85BB9B|C220    |      ;
                       PHB                                  ;85BB9D|8B      |      ;
                       LDA.W #$0088                         ;85BB9E|A98800  |      ;
                       PHA                                  ;85BBA1|48      |      ;
                       PLB                                  ;85BBA2|AB      |      ;
                       LDA.L $7E3916                        ;85BBA3|AF16397E|7E3916;
                       TAX                                  ;85BBA7|AA      |      ;
                       LDA.W DATA8_88E42C,X                 ;85BBA8|BD2CE4  |88E42C;
                       AND.W #$00FF                         ;85BBAB|29FF00  |      ;
                       CMP.W #$0080                         ;85BBAE|C98000  |      ;
                       BNE +                                ;85BBB1|D007    |85BBBA;
                       LDA.W #$0000                         ;85BBB3|A90000  |      ;
                       STA.L $7E3916                        ;85BBB6|8F16397E|7E3916;
 
                     + AND.W #$00FF                         ;85BBBA|29FF00  |      ;
                       STA.B $02                            ;85BBBD|8502    |000002;
                       TYA                                  ;85BBBF|98      |      ;
                       CLC                                  ;85BBC0|18      |      ;
                       ADC.B $02                            ;85BBC1|6502    |000002;
                       AND.W #$00FF                         ;85BBC3|29FF00  |      ;
                       STA.B $D1                            ;85BBC6|85D1    |0000D1;
                       LDA.L $7E3916                        ;85BBC8|AF16397E|7E3916;
                       INC A                                ;85BBCC|1A      |      ;
                       STA.L $7E3916                        ;85BBCD|8F16397E|7E3916;
                       LDA.W #$8100                         ;85BBD1|A90081  |      ;
                       STA.B $D6                            ;85BBD4|85D6    |0000D6;
                       LDA.W #$8000                         ;85BBD6|A90080  |      ;
                       STA.B $D5                            ;85BBD9|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85BBDB|A9FFF1  |      ;
                       STA.B $D8                            ;85BBDE|85D8    |0000D8;
                       LDA.B $00                            ;85BBE0|A500    |000000;
                       STA.B $DA                            ;85BBE2|85DA    |0000DA;
                       JSL.L CODE_FL_80BC55                 ;85BBE4|2255BC80|80BC55;
                       LDA.W #$7E20                         ;85BBE8|A9207E  |      ;
                       STA.L $7E87F8                        ;85BBEB|8FF8877E|7E87F8;
                       LDA.W #$6318                         ;85BBEF|A91863  |      ;
                       STA.L $7E87FA                        ;85BBF2|8FFA877E|7E87FA;
                       LDA.W #$6A2E                         ;85BBF6|A92E6A  |      ;
                       STA.L $7E87FC                        ;85BBF9|8FFC877E|7E87FC;
                       LDA.W #$294A                         ;85BBFD|A94A29  |      ;
                       STA.L $7E87FE                        ;85BC00|8FFE877E|7E87FE;
                       LDA.W #$5C17                         ;85BC04|A9175C  |      ;
                       STA.L $7E8818                        ;85BC07|8F18887E|7E8818;
                       LDA.W #$6318                         ;85BC0B|A91863  |      ;
                       STA.L $7E881A                        ;85BC0E|8F1A887E|7E881A;
                       LDA.W #$4559                         ;85BC12|A95945  |      ;
                       STA.L $7E881C                        ;85BC15|8F1C887E|7E881C;
                       LDA.W #$294A                         ;85BC19|A94A29  |      ;
                       STA.L $7E881E                        ;85BC1C|8F1E887E|7E881E;
                       REP #$20                             ;85BC20|C220    |      ;
                       PLB                                  ;85BC22|AB      |      ;
                       PLB                                  ;85BC23|AB      |      ;
                       RTL                                  ;85BC24|6B      |      ;
 
          CODE_85BC25:
                       REP #$30                             ;85BC25|C230    |      ;
                       SEC                                  ;85BC27|38      |      ;
                       LDA.W Score                          ;85BC28|ADC202  |8702C2;
                       SBC.L $7EF184                        ;85BC2B|EF84F17E|7EF184;
                       STA.B $56                            ;85BC2F|8556    |000056;
                       LDA.W Score_HiByte                   ;85BC31|ADC402  |8702C4;
                       SBC.L $7EF186                        ;85BC34|EF86F17E|7EF186;
                       STA.B $54                            ;85BC38|8554    |000054;
                       ORA.B $56                            ;85BC3A|0556    |000056;
                       BEQ +                                ;85BC3C|F004    |85BC42;
                       LDA.B $54                            ;85BC3E|A554    |000054;
                       REP #$02                             ;85BC40|C202    |      ;
 
                     + BEQ +                                ;85BC42|F053    |85BC97;
                       BCC +                                ;85BC44|9051    |85BC97;
                       LDA.L $7EF190                        ;85BC46|AF90F17E|7EF190;
                       STA.L $7EF194                        ;85BC4A|8F94F17E|7EF194;
                       LDA.L $7EF192                        ;85BC4E|AF92F17E|7EF192;
                       STA.L $7EF196                        ;85BC52|8F96F17E|7EF196;
                       LDA.L $7EF18C                        ;85BC56|AF8CF17E|7EF18C;
                       STA.L $7EF190                        ;85BC5A|8F90F17E|7EF190;
                       LDA.L $7EF18E                        ;85BC5E|AF8EF17E|7EF18E;
                       STA.L $7EF192                        ;85BC62|8F92F17E|7EF192;
                       LDA.L $7EF188                        ;85BC66|AF88F17E|7EF188;
                       STA.L $7EF18C                        ;85BC6A|8F8CF17E|7EF18C;
                       LDA.L $7EF18A                        ;85BC6E|AF8AF17E|7EF18A;
                       STA.L $7EF18E                        ;85BC72|8F8EF17E|7EF18E;
                       LDA.L $7EF184                        ;85BC76|AF84F17E|7EF184;
                       STA.L $7EF188                        ;85BC7A|8F88F17E|7EF188;
                       LDA.L $7EF186                        ;85BC7E|AF86F17E|7EF186;
                       STA.L $7EF18A                        ;85BC82|8F8AF17E|7EF18A;
                       LDA.W Score                          ;85BC86|ADC202  |0002C2;
                       STA.L $7EF184                        ;85BC89|8F84F17E|7EF184;
                       LDA.W Score_HiByte                   ;85BC8D|ADC402  |0002C4;
                       STA.L $7EF186                        ;85BC90|8F86F17E|7EF186;
                       JMP.W CODE_JP_85BDB4                 ;85BC94|4CB4BD  |85BDB4;
 
                     + SEC                                  ;85BC97|38      |      ;
                       LDA.W Score                          ;85BC98|ADC202  |8702C2;
                       SBC.L $7EF188                        ;85BC9B|EF88F17E|7EF188;
                       STA.B $56                            ;85BC9F|8556    |000056;
                       LDA.W Score_HiByte                   ;85BCA1|ADC402  |8702C4;
                       SBC.L $7EF18A                        ;85BCA4|EF8AF17E|7EF18A;
                       STA.B $54                            ;85BCA8|8554    |000054;
                       ORA.B $56                            ;85BCAA|0556    |000056;
                       BEQ +                                ;85BCAC|F004    |85BCB2;
                       LDA.B $54                            ;85BCAE|A554    |000054;
                       REP #$02                             ;85BCB0|C202    |      ;
 
                     + BEQ +                                ;85BCB2|F043    |85BCF7;
                       BCC +                                ;85BCB4|9041    |85BCF7;
                       LDA.L $7EF190                        ;85BCB6|AF90F17E|7EF190;
                       STA.L $7EF194                        ;85BCBA|8F94F17E|7EF194;
                       LDA.L $7EF192                        ;85BCBE|AF92F17E|7EF192;
                       STA.L $7EF196                        ;85BCC2|8F96F17E|7EF196;
                       LDA.L $7EF18C                        ;85BCC6|AF8CF17E|7EF18C;
                       STA.L $7EF190                        ;85BCCA|8F90F17E|7EF190;
                       LDA.L $7EF18E                        ;85BCCE|AF8EF17E|7EF18E;
                       STA.L $7EF192                        ;85BCD2|8F92F17E|7EF192;
                       LDA.L $7EF188                        ;85BCD6|AF88F17E|7EF188;
                       STA.L $7EF18C                        ;85BCDA|8F8CF17E|7EF18C;
                       LDA.L $7EF18A                        ;85BCDE|AF8AF17E|7EF18A;
                       STA.L $7EF18E                        ;85BCE2|8F8EF17E|7EF18E;
                       LDA.W Score                          ;85BCE6|ADC202  |8702C2;
                       STA.L $7EF188                        ;85BCE9|8F88F17E|7EF188;
                       LDA.W Score_HiByte                   ;85BCED|ADC402  |8702C4;
                       STA.L $7EF18A                        ;85BCF0|8F8AF17E|7EF18A;
                       JMP.W CODE_JP_85BDB4                 ;85BCF4|4CB4BD  |85BDB4;
 
                     + SEC                                  ;85BCF7|38      |      ;
                       LDA.W Score                          ;85BCF8|ADC202  |8702C2;
                       SBC.L $7EF18C                        ;85BCFB|EF8CF17E|7EF18C;
                       STA.B $56                            ;85BCFF|8556    |000056;
                       LDA.W Score_HiByte                   ;85BD01|ADC402  |8702C4;
                       SBC.L $7EF18E                        ;85BD04|EF8EF17E|7EF18E;
                       STA.B $54                            ;85BD08|8554    |000054;
                       ORA.B $56                            ;85BD0A|0556    |000056;
                       BEQ +                                ;85BD0C|F004    |85BD12;
                       LDA.B $54                            ;85BD0E|A554    |000054;
                       REP #$02                             ;85BD10|C202    |      ;
 
                     + BEQ +                                ;85BD12|F033    |85BD47;
                       BCC +                                ;85BD14|9031    |85BD47;
                       LDA.L $7EF190                        ;85BD16|AF90F17E|7EF190;
                       STA.L $7EF194                        ;85BD1A|8F94F17E|7EF194;
                       LDA.L $7EF192                        ;85BD1E|AF92F17E|7EF192;
                       STA.L $7EF196                        ;85BD22|8F96F17E|7EF196;
                       LDA.L $7EF18C                        ;85BD26|AF8CF17E|7EF18C;
                       STA.L $7EF190                        ;85BD2A|8F90F17E|7EF190;
                       LDA.L $7EF18E                        ;85BD2E|AF8EF17E|7EF18E;
                       STA.L $7EF192                        ;85BD32|8F92F17E|7EF192;
                       LDA.W Score                          ;85BD36|ADC202  |8702C2;
                       STA.L $7EF18C                        ;85BD39|8F8CF17E|7EF18C;
                       LDA.W Score_HiByte                   ;85BD3D|ADC402  |8702C4;
                       STA.L $7EF18E                        ;85BD40|8F8EF17E|7EF18E;
                       JMP.W CODE_JP_85BDB4                 ;85BD44|4CB4BD  |85BDB4;
 
 
                     + SEC                                  ;85BD47|38      |      ;
                       LDA.W Score                          ;85BD48|ADC202  |8702C2;
                       SBC.L $7EF190                        ;85BD4B|EF90F17E|7EF190;
                       STA.B $56                            ;85BD4F|8556    |000056;
                       LDA.W Score_HiByte                   ;85BD51|ADC402  |8702C4;
                       SBC.L $7EF192                        ;85BD54|EF92F17E|7EF192;
                       STA.B $54                            ;85BD58|8554    |000054;
                       ORA.B $56                            ;85BD5A|0556    |000056;
                       BEQ +                                ;85BD5C|F004    |85BD62;
                       LDA.B $54                            ;85BD5E|A554    |000054;
                       REP #$02                             ;85BD60|C202    |      ;
 
                     + BEQ +                                ;85BD62|F023    |85BD87;
                       BCC +                                ;85BD64|9021    |85BD87;
                       LDA.L $7EF190                        ;85BD66|AF90F17E|7EF190;
                       STA.L $7EF194                        ;85BD6A|8F94F17E|7EF194;
                       LDA.L $7EF192                        ;85BD6E|AF92F17E|7EF192;
                       STA.L $7EF196                        ;85BD72|8F96F17E|7EF196;
                       LDA.W Score                          ;85BD76|ADC202  |8702C2;
                       STA.L $7EF190                        ;85BD79|8F90F17E|7EF190;
                       LDA.W Score_HiByte                   ;85BD7D|ADC402  |8702C4;
                       STA.L $7EF192                        ;85BD80|8F92F17E|7EF192;
                       JMP.W CODE_JP_85BDB4                 ;85BD84|4CB4BD  |85BDB4;
 
 
                     + SEC                                  ;85BD87|38      |      ;
                       LDA.W Score                          ;85BD88|ADC202  |8702C2;
                       SBC.L $7EF194                        ;85BD8B|EF94F17E|7EF194;
                       STA.B $56                            ;85BD8F|8556    |000056;
                       LDA.W Score_HiByte                   ;85BD91|ADC402  |8702C4;
                       SBC.L $7EF196                        ;85BD94|EF96F17E|7EF196;
                       STA.B $54                            ;85BD98|8554    |000054;
                       ORA.B $56                            ;85BD9A|0556    |000056;
                       BEQ +                                ;85BD9C|F004    |85BDA2;
                       LDA.B $54                            ;85BD9E|A554    |000054;
                       REP #$02                             ;85BDA0|C202    |      ;
 
                     + BEQ CODE_JP_85BDB4                   ;85BDA2|F010    |85BDB4;
                       BCC CODE_JP_85BDB4                   ;85BDA4|900E    |85BDB4;
                       LDA.W Score                          ;85BDA6|ADC202  |8702C2;
                       STA.L $7EF194                        ;85BDA9|8F94F17E|7EF194;
                       LDA.W Score_HiByte                   ;85BDAD|ADC402  |8702C4;
                       STA.L $7EF196                        ;85BDB0|8F96F17E|7EF196;
 
       CODE_JP_85BDB4:
                       SEC                                  ;85BDB4|38      |      ;
                       LDA.W Score                          ;85BDB5|ADC202  |8702C2;
                       SBC.W #$2710                         ;85BDB8|E91027  |      ;
                       STA.B $56                            ;85BDBB|8556    |000056;
                       LDA.W Score_HiByte                   ;85BDBD|ADC402  |8702C4;
                       SBC.W #$0000                         ;85BDC0|E90000  |      ;
                       STA.B $54                            ;85BDC3|8554    |000054;
                       ORA.B $56                            ;85BDC5|0556    |000056;
                       BEQ +                                ;85BDC7|F004    |85BDCD;
                       LDA.B $54                            ;85BDC9|A554    |000054;
                       REP #$02                             ;85BDCB|C202    |      ;
 
                     + BCS +                                ;85BDCD|B003    |85BDD2;
                       JMP.W CODE_JP_85BEC5                 ;85BDCF|4CC5BE  |85BEC5;
 
                     + SEC                                  ;85BDD2|38      |      ;
                       LDA.W Score                          ;85BDD3|ADC202  |0002C2;
                       SBC.W #$752F                         ;85BDD6|E92F75  |      ;
                       STA.B $56                            ;85BDD9|8556    |000056;
                       LDA.W Score_HiByte                   ;85BDDB|ADC402  |0002C4;
                       SBC.W #$0000                         ;85BDDE|E90000  |      ;
                       STA.B $54                            ;85BDE1|8554    |000054;
                       ORA.B $56                            ;85BDE3|0556    |000056;
                       BEQ +                                ;85BDE5|F004    |85BDEB;
                       LDA.B $54                            ;85BDE7|A554    |000054;
                       REP #$02                             ;85BDE9|C202    |      ;
 
                     + BCS +                                ;85BDEB|B015    |85BE02;
                       LDA.W #$0001                         ;85BDED|A90100  |      ;
                       STA.L $7E9444                        ;85BDF0|8F44947E|7E9444;
                       STA.L $7E9448                        ;85BDF4|8F48947E|7E9448;
                       LDA.W #$0000                         ;85BDF8|A90000  |      ;
                       STA.L $7E6413                        ;85BDFB|8F13647E|7E6413;
                       JMP.W CODE_JP_85BEC5                 ;85BDFF|4CC5BE  |85BEC5;
 
                     + SEC                                  ;85BE02|38      |      ;
                       LDA.W Score                          ;85BE03|ADC202  |0002C2;
                       SBC.W #$7530                         ;85BE06|E93075  |      ;
                       STA.B $56                            ;85BE09|8556    |000056;
                       LDA.W Score_HiByte                   ;85BE0B|ADC402  |0002C4;
                       SBC.W #$0000                         ;85BE0E|E90000  |      ;
                       STA.B $54                            ;85BE11|8554    |000054;
                       ORA.B $56                            ;85BE13|0556    |000056;
                       BEQ +                                ;85BE15|F004    |85BE1B;
                       LDA.B $54                            ;85BE17|A554    |000054;
                       REP #$02                             ;85BE19|C202    |      ;
 
                     + BCS +                                ;85BE1B|B003    |85BE20;
                       JMP.W CODE_JP_85BEC5                 ;85BE1D|4CC5BE  |85BEC5;
 
 
                     + SEC                                  ;85BE20|38      |      ;
                       LDA.W Score                          ;85BE21|ADC202  |0002C2;
                       SBC.W #$C34F                         ;85BE24|E94FC3  |      ;
                       STA.B $56                            ;85BE27|8556    |000056;
                       LDA.W Score_HiByte                   ;85BE29|ADC402  |0002C4;
                       SBC.W #$0000                         ;85BE2C|E90000  |      ;
                       STA.B $54                            ;85BE2F|8554    |000054;
                       ORA.B $56                            ;85BE31|0556    |000056;
                       BEQ +                                ;85BE33|F004    |85BE39;
                       LDA.B $54                            ;85BE35|A554    |000054;
                       REP #$02                             ;85BE37|C202    |      ;
 
                     + BCS +                                ;85BE39|B012    |85BE4D;
                       LDA.W #$0001                         ;85BE3B|A90100  |      ;
                       STA.L $7E9444                        ;85BE3E|8F44947E|7E9444;
                       STA.L $7E9448                        ;85BE42|8F48947E|7E9448;
                       STA.L $7E6413                        ;85BE46|8F13647E|7E6413;
                       JMP.W CODE_JP_85BEC5                 ;85BE4A|4CC5BE  |85BEC5;
 
 
                     + SEC                                  ;85BE4D|38      |      ;
                       LDA.W Score                          ;85BE4E|ADC202  |0002C2;
                       SBC.W #$C35F                         ;85BE51|E95FC3  |      ;
                       STA.B $56                            ;85BE54|8556    |000056;
                       LDA.W Score_HiByte                   ;85BE56|ADC402  |0002C4;
                       SBC.W #$0000                         ;85BE59|E90000  |      ;
                       STA.B $54                            ;85BE5C|8554    |000054;
                       ORA.B $56                            ;85BE5E|0556    |000056;
                       BEQ +                                ;85BE60|F004    |85BE66;
                       LDA.B $54                            ;85BE62|A554    |000054;
                       REP #$02                             ;85BE64|C202    |      ;
 
                     + BCC CODE_JP_85BEC5                   ;85BE66|905D    |85BEC5;
                       SEC                                  ;85BE68|38      |      ;
                       LDA.W Score                          ;85BE69|ADC202  |0002C2;
                       SBC.W #$869E                         ;85BE6C|E99E86  |      ;
                       STA.B $56                            ;85BE6F|8556    |000056;
                       LDA.W Score_HiByte                   ;85BE71|ADC402  |0002C4;
                       SBC.W #$0001                         ;85BE74|E90100  |      ;
                       STA.B $54                            ;85BE77|8554    |000054;
                       ORA.B $56                            ;85BE79|0556    |000056;
                       BEQ +                                ;85BE7B|F004    |85BE81;
                       LDA.B $54                            ;85BE7D|A554    |000054;
                       REP #$02                             ;85BE7F|C202    |      ;
 
                     + BCS +                                ;85BE81|B015    |85BE98;
                       LDA.W #$0001                         ;85BE83|A90100  |      ;
                       STA.L $7E9444                        ;85BE86|8F44947E|7E9444;
                       STA.L $7E9448                        ;85BE8A|8F48947E|7E9448;
                       LDA.W #$0002                         ;85BE8E|A90200  |      ;
                       STA.L $7E6413                        ;85BE91|8F13647E|7E6413;
                       JMP.W CODE_JP_85BEC5                 ;85BE95|4CC5BE  |85BEC5;
 
                     + SEC                                  ;85BE98|38      |      ;
                       LDA.W Score                          ;85BE99|ADC202  |0002C2;
                       SBC.W #$869F                         ;85BE9C|E99F86  |      ;
                       STA.B $56                            ;85BE9F|8556    |000056;
                       LDA.W Score_HiByte                   ;85BEA1|ADC402  |0002C4;
                       SBC.W #$0001                         ;85BEA4|E90100  |      ;
                       STA.B $54                            ;85BEA7|8554    |000054;
                       ORA.B $56                            ;85BEA9|0556    |000056;
                       BEQ +                                ;85BEAB|F004    |85BEB1;
                       LDA.B $54                            ;85BEAD|A554    |000054;
                       REP #$02                             ;85BEAF|C202    |      ;
 
                     + BNE CODE_JP_85BEC5                   ;85BEB1|D012    |85BEC5;
                       LDA.W #$0001                         ;85BEB3|A90100  |      ;
                       STA.L $7E9444                        ;85BEB6|8F44947E|7E9444;
                       STA.L $7E9448                        ;85BEBA|8F48947E|7E9448;
                       LDA.W #$0003                         ;85BEBE|A90300  |      ;
                       STA.L $7E6413                        ;85BEC1|8F13647E|7E6413;
 
       CODE_JP_85BEC5:
                       RTL                                  ;85BEC5|6B      |      ;
 
          CODE_85BEC6:
                       REP #$30                             ;85BEC6|C230    |      ;
                       LDA.W TimeTrial_Finished             ;85BEC8|AD9203  |870392;
                       BNE +                                ;85BECB|D003    |85BED0;
                       JMP.W CODE_JP_85C0CE                 ;85BECD|4CCEC0  |85C0CE;
 
 
                     + LDA.L TimeSet_Selection              ;85BED0|AF62947E|7E9462;
                       BEQ +                                ;85BED4|F003    |85BED9;
                       JMP.W CODE_JP_85C0CE                 ;85BED6|4CCEC0  |85C0CE;
 
 
                     + LDA.L CPU_Selection_1P               ;85BED9|AF64947E|7E9464;
                       BEQ +                                ;85BEDD|F003    |85BEE2;
                       JMP.W CODE_JP_85C0CE                 ;85BEDF|4CCEC0  |85C0CE;
 
                     + LDA.W #$0000                         ;85BEE2|A90000  |      ;
                       STA.L $7EF1D6                        ;85BEE5|8FD6F17E|7EF1D6;
                       SEC                                  ;85BEE9|38      |      ;
                       LDA.W Score                          ;85BEEA|ADC202  |8702C2;
                       SBC.L $7EF148                        ;85BEED|EF48F17E|7EF148;
                       STA.B $56                            ;85BEF1|8556    |000056;
                       LDA.W Score_HiByte                   ;85BEF3|ADC402  |8702C4;
                       SBC.L $7EF14A                        ;85BEF6|EF4AF17E|7EF14A;
                       STA.B $54                            ;85BEFA|8554    |000054;
                       ORA.B $56                            ;85BEFC|0556    |000056;
                       BEQ +                                ;85BEFE|F004    |85BF04;
                       LDA.B $54                            ;85BF00|A554    |000054;
                       REP #$02                             ;85BF02|C202    |      ;
 
                     + BEQ +                                ;85BF04|F04A    |85BF50;
                       BCC +                                ;85BF06|9048    |85BF50;
                       LDA.W #$0001                         ;85BF08|A90100  |      ;
                       STA.L $7EF1D4                        ;85BF0B|8FD4F17E|7EF1D4;
                       JSR.W CODE_FN_85C0D6                 ;85BF0F|20D6C0  |85C0D6;
                       JSR.W CODE_FN_85C107                 ;85BF12|2007C1  |85C107;
                       JSR.W CODE_FN_85C138                 ;85BF15|2038C1  |85C138;
                       JSR.W CODE_FN_85C169                 ;85BF18|2069C1  |85C169;
                       LDA.W Score                          ;85BF1B|ADC202  |8702C2;
                       STA.L $7EF148                        ;85BF1E|8F48F17E|7EF148;
                       LDA.W Score_HiByte                   ;85BF22|ADC402  |8702C4;
                       STA.L $7EF14A                        ;85BF25|8F4AF17E|7EF14A;
                       LDA.W #$001C                         ;85BF29|A91C00  |      ;
                       STA.L $7EF15C                        ;85BF2C|8F5CF17E|7EF15C;
                       STA.L $7EF15E                        ;85BF30|8F5EF17E|7EF15E;
                       STA.L $7EF160                        ;85BF34|8F60F17E|7EF160;
                       STA.L $7EF1D8                        ;85BF38|8FD8F17E|7EF1D8;
                       STA.L $7EF1DA                        ;85BF3C|8FDAF17E|7EF1DA;
                       STA.L $7EF1DC                        ;85BF40|8FDCF17E|7EF1DC;
                       LDA.W #$00FF                         ;85BF44|A9FF00  |      ;
                       STA.L $7EF162                        ;85BF47|8F62F17E|7EF162;
                       STA.L $7EF1DE                        ;85BF4B|8FDEF17E|7EF1DE;
                       RTL                                  ;85BF4F|6B      |      ;
 
 
                     + SEC                                  ;85BF50|38      |      ;
                       LDA.W Score                          ;85BF51|ADC202  |8702C2;
                       SBC.L $7EF14C                        ;85BF54|EF4CF17E|7EF14C;
                       STA.B $56                            ;85BF58|8556    |000056;
                       LDA.W Score_HiByte                   ;85BF5A|ADC402  |8702C4;
                       SBC.L $7EF14E                        ;85BF5D|EF4EF17E|7EF14E;
                       STA.B $54                            ;85BF61|8554    |000054;
                       ORA.B $56                            ;85BF63|0556    |000056;
                       BEQ +                                ;85BF65|F004    |85BF6B;
                       LDA.B $54                            ;85BF67|A554    |000054;
                       REP #$02                             ;85BF69|C202    |      ;
 
                     + BEQ +                                ;85BF6B|F047    |85BFB4;
                       BCC +                                ;85BF6D|9045    |85BFB4;
                       LDA.W #$0002                         ;85BF6F|A90200  |      ;
                       STA.L $7EF1D4                        ;85BF72|8FD4F17E|7EF1D4;
                       JSR.W CODE_FN_85C0D6                 ;85BF76|20D6C0  |85C0D6;
                       JSR.W CODE_FN_85C107                 ;85BF79|2007C1  |85C107;
                       JSR.W CODE_FN_85C138                 ;85BF7C|2038C1  |85C138;
                       LDA.W Score                          ;85BF7F|ADC202  |0002C2;
                       STA.L $7EF14C                        ;85BF82|8F4CF17E|7EF14C;
                       LDA.W Score_HiByte                   ;85BF86|ADC402  |0002C4;
                       STA.L $7EF14E                        ;85BF89|8F4EF17E|7EF14E;
                       LDA.W #$001C                         ;85BF8D|A91C00  |      ;
                       STA.L $7EF164                        ;85BF90|8F64F17E|7EF164;
                       STA.L $7EF166                        ;85BF94|8F66F17E|7EF166;
                       STA.L $7EF168                        ;85BF98|8F68F17E|7EF168;
                       STA.L $7EF1D8                        ;85BF9C|8FD8F17E|7EF1D8;
                       STA.L $7EF1DA                        ;85BFA0|8FDAF17E|7EF1DA;
                       STA.L $7EF1DC                        ;85BFA4|8FDCF17E|7EF1DC;
                       LDA.W #$00FF                         ;85BFA8|A9FF00  |      ;
                       STA.L $7EF16A                        ;85BFAB|8F6AF17E|7EF16A;
                       STA.L $7EF1DE                        ;85BFAF|8FDEF17E|7EF1DE;
                       RTL                                  ;85BFB3|6B      |      ;
 
                     + SEC                                  ;85BFB4|38      |      ;
                       LDA.W Score                          ;85BFB5|ADC202  |8702C2;
                       SBC.L $7EF150                        ;85BFB8|EF50F17E|7EF150;
                       STA.B $56                            ;85BFBC|8556    |000056;
                       LDA.W Score_HiByte                   ;85BFBE|ADC402  |8702C4;
                       SBC.L $7EF152                        ;85BFC1|EF52F17E|7EF152;
                       STA.B $54                            ;85BFC5|8554    |000054;
                       ORA.B $56                            ;85BFC7|0556    |000056;
                       BEQ +                                ;85BFC9|F004    |85BFCF;
                       LDA.B $54                            ;85BFCB|A554    |000054;
                       REP #$02                             ;85BFCD|C202    |      ;
 
                     + BEQ +                                ;85BFCF|F044    |85C015;
                       BCC +                                ;85BFD1|9042    |85C015;
                       LDA.W #$0003                         ;85BFD3|A90300  |      ;
                       STA.L $7EF1D4                        ;85BFD6|8FD4F17E|7EF1D4;
                       JSR.W CODE_FN_85C0D6                 ;85BFDA|20D6C0  |85C0D6;
                       JSR.W CODE_FN_85C107                 ;85BFDD|2007C1  |85C107;
                       LDA.W Score                          ;85BFE0|ADC202  |8702C2;
                       STA.L $7EF150                        ;85BFE3|8F50F17E|7EF150;
                       LDA.W Score_HiByte                   ;85BFE7|ADC402  |8702C4;
                       STA.L $7EF152                        ;85BFEA|8F52F17E|7EF152;
                       LDA.W #$001C                         ;85BFEE|A91C00  |      ;
                       STA.L $7EF16C                        ;85BFF1|8F6CF17E|7EF16C;
                       STA.L $7EF16E                        ;85BFF5|8F6EF17E|7EF16E;
                       STA.L $7EF170                        ;85BFF9|8F70F17E|7EF170;
                       STA.L $7EF1D8                        ;85BFFD|8FD8F17E|7EF1D8;
                       STA.L $7EF1DA                        ;85C001|8FDAF17E|7EF1DA;
                       STA.L $7EF1DC                        ;85C005|8FDCF17E|7EF1DC;
                       LDA.W #$00FF                         ;85C009|A9FF00  |      ;
                       STA.L $7EF172                        ;85C00C|8F72F17E|7EF172;
                       STA.L $7EF1DE                        ;85C010|8FDEF17E|7EF1DE;
                       RTL                                  ;85C014|6B      |      ;
 
 
                     + SEC                                  ;85C015|38      |      ;
                       LDA.W Score                          ;85C016|ADC202  |8702C2;
                       SBC.L $7EF154                        ;85C019|EF54F17E|7EF154;
                       STA.B $56                            ;85C01D|8556    |000056;
                       LDA.W Score_HiByte                   ;85C01F|ADC402  |8702C4;
                       SBC.L $7EF156                        ;85C022|EF56F17E|7EF156;
                       STA.B $54                            ;85C026|8554    |000054;
                       ORA.B $56                            ;85C028|0556    |000056;
                       BEQ +                                ;85C02A|F004    |85C030;
                       LDA.B $54                            ;85C02C|A554    |000054;
                       REP #$02                             ;85C02E|C202    |      ;
 
                     + BEQ +                                ;85C030|F041    |85C073;
                       BCC +                                ;85C032|903F    |85C073;
                       LDA.W #$0004                         ;85C034|A90400  |      ;
                       STA.L $7EF1D4                        ;85C037|8FD4F17E|7EF1D4;
                       JSR.W CODE_FN_85C0D6                 ;85C03B|20D6C0  |85C0D6;
                       LDA.W Score                          ;85C03E|ADC202  |8702C2;
                       STA.L $7EF154                        ;85C041|8F54F17E|7EF154;
                       LDA.W Score_HiByte                   ;85C045|ADC402  |8702C4;
                       STA.L $7EF156                        ;85C048|8F56F17E|7EF156;
                       LDA.W #$001C                         ;85C04C|A91C00  |      ;
                       STA.L $7EF174                        ;85C04F|8F74F17E|7EF174;
                       STA.L $7EF176                        ;85C053|8F76F17E|7EF176;
                       STA.L $7EF178                        ;85C057|8F78F17E|7EF178;
                       STA.L $7EF1D8                        ;85C05B|8FD8F17E|7EF1D8;
                       STA.L $7EF1DA                        ;85C05F|8FDAF17E|7EF1DA;
                       STA.L $7EF1DC                        ;85C063|8FDCF17E|7EF1DC;
                       LDA.W #$00FF                         ;85C067|A9FF00  |      ;
                       STA.L $7EF17A                        ;85C06A|8F7AF17E|7EF17A;
                       STA.L $7EF1DE                        ;85C06E|8FDEF17E|7EF1DE;
                       RTL                                  ;85C072|6B      |      ;
 
 
                     + SEC                                  ;85C073|38      |      ;
                       LDA.W Score                          ;85C074|ADC202  |8702C2;
                       SBC.L $7EF158                        ;85C077|EF58F17E|7EF158;
                       STA.B $56                            ;85C07B|8556    |000056;
                       LDA.W Score_HiByte                   ;85C07D|ADC402  |8702C4;
                       SBC.L $7EF15A                        ;85C080|EF5AF17E|7EF15A;
                       STA.B $54                            ;85C084|8554    |000054;
                       ORA.B $56                            ;85C086|0556    |000056;
                       BEQ +                                ;85C088|F004    |85C08E;
                       LDA.B $54                            ;85C08A|A554    |000054;
                       REP #$02                             ;85C08C|C202    |      ;
 
                     + BEQ CODE_JP_85C0CE                   ;85C08E|F03E    |85C0CE;
                       BCC CODE_JP_85C0CE                   ;85C090|903C    |85C0CE;
                       LDA.W #$0005                         ;85C092|A90500  |      ;
                       STA.L $7EF1D4                        ;85C095|8FD4F17E|7EF1D4;
                       LDA.W Score                          ;85C099|ADC202  |8702C2;
                       STA.L $7EF158                        ;85C09C|8F58F17E|7EF158;
                       LDA.W Score_HiByte                   ;85C0A0|ADC402  |8702C4;
                       STA.L $7EF15A                        ;85C0A3|8F5AF17E|7EF15A;
                       LDA.W #$001C                         ;85C0A7|A91C00  |      ;
                       STA.L $7EF17C                        ;85C0AA|8F7CF17E|7EF17C;
                       STA.L $7EF17E                        ;85C0AE|8F7EF17E|7EF17E;
                       STA.L $7EF180                        ;85C0B2|8F80F17E|7EF180;
                       STA.L $7EF1D8                        ;85C0B6|8FD8F17E|7EF1D8;
                       STA.L $7EF1DA                        ;85C0BA|8FDAF17E|7EF1DA;
                       STA.L $7EF1DC                        ;85C0BE|8FDCF17E|7EF1DC;
                       LDA.W #$00FF                         ;85C0C2|A9FF00  |      ;
                       STA.L $7EF182                        ;85C0C5|8F82F17E|7EF182;
                       STA.L $7EF1DE                        ;85C0C9|8FDEF17E|7EF1DE;
                       RTL                                  ;85C0CD|6B      |      ;
 
       CODE_JP_85C0CE:
                       LDA.W #$0000                         ;85C0CE|A90000  |      ;
                       STA.L $7EF1D4                        ;85C0D1|8FD4F17E|7EF1D4;
                       RTL                                  ;85C0D5|6B      |      ;
 
       CODE_FN_85C0D6:
                       LDA.L $7EF154                        ;85C0D6|AF54F17E|7EF154;
                       STA.L $7EF158                        ;85C0DA|8F58F17E|7EF158;
                       LDA.L $7EF156                        ;85C0DE|AF56F17E|7EF156;
                       STA.L $7EF15A                        ;85C0E2|8F5AF17E|7EF15A;
                       LDA.L $7EF174                        ;85C0E6|AF74F17E|7EF174;
                       STA.L $7EF17C                        ;85C0EA|8F7CF17E|7EF17C;
                       LDA.L $7EF176                        ;85C0EE|AF76F17E|7EF176;
                       STA.L $7EF17E                        ;85C0F2|8F7EF17E|7EF17E;
                       LDA.L $7EF178                        ;85C0F6|AF78F17E|7EF178;
                       STA.L $7EF180                        ;85C0FA|8F80F17E|7EF180;
                       LDA.L $7EF17A                        ;85C0FE|AF7AF17E|7EF17A;
                       STA.L $7EF182                        ;85C102|8F82F17E|7EF182;
                       RTS                                  ;85C106|60      |      ;
 
       CODE_FN_85C107:
                       LDA.L $7EF150                        ;85C107|AF50F17E|7EF150;
                       STA.L $7EF154                        ;85C10B|8F54F17E|7EF154;
                       LDA.L $7EF152                        ;85C10F|AF52F17E|7EF152;
                       STA.L $7EF156                        ;85C113|8F56F17E|7EF156;
                       LDA.L $7EF16C                        ;85C117|AF6CF17E|7EF16C;
                       STA.L $7EF174                        ;85C11B|8F74F17E|7EF174;
                       LDA.L $7EF16E                        ;85C11F|AF6EF17E|7EF16E;
                       STA.L $7EF176                        ;85C123|8F76F17E|7EF176;
                       LDA.L $7EF170                        ;85C127|AF70F17E|7EF170;
                       STA.L $7EF178                        ;85C12B|8F78F17E|7EF178;
                       LDA.L $7EF172                        ;85C12F|AF72F17E|7EF172;
                       STA.L $7EF17A                        ;85C133|8F7AF17E|7EF17A;
                       RTS                                  ;85C137|60      |      ;
 
       CODE_FN_85C138:
                       LDA.L $7EF14C                        ;85C138|AF4CF17E|7EF14C;
                       STA.L $7EF150                        ;85C13C|8F50F17E|7EF150;
                       LDA.L $7EF14E                        ;85C140|AF4EF17E|7EF14E;
                       STA.L $7EF152                        ;85C144|8F52F17E|7EF152;
                       LDA.L $7EF164                        ;85C148|AF64F17E|7EF164;
                       STA.L $7EF16C                        ;85C14C|8F6CF17E|7EF16C;
                       LDA.L $7EF166                        ;85C150|AF66F17E|7EF166;
                       STA.L $7EF16E                        ;85C154|8F6EF17E|7EF16E;
                       LDA.L $7EF168                        ;85C158|AF68F17E|7EF168;
                       STA.L $7EF170                        ;85C15C|8F70F17E|7EF170;
                       LDA.L $7EF16A                        ;85C160|AF6AF17E|7EF16A;
                       STA.L $7EF172                        ;85C164|8F72F17E|7EF172;
                       RTS                                  ;85C168|60      |      ;
 
       CODE_FN_85C169:
                       LDA.L $7EF148                        ;85C169|AF48F17E|7EF148;
                       STA.L $7EF14C                        ;85C16D|8F4CF17E|7EF14C;
                       LDA.L $7EF14A                        ;85C171|AF4AF17E|7EF14A;
                       STA.L $7EF14E                        ;85C175|8F4EF17E|7EF14E;
                       LDA.L $7EF15C                        ;85C179|AF5CF17E|7EF15C;
                       STA.L $7EF164                        ;85C17D|8F64F17E|7EF164;
                       LDA.L $7EF15E                        ;85C181|AF5EF17E|7EF15E;
                       STA.L $7EF166                        ;85C185|8F66F17E|7EF166;
                       LDA.L $7EF160                        ;85C189|AF60F17E|7EF160;
                       STA.L $7EF168                        ;85C18D|8F68F17E|7EF168;
                       LDA.L $7EF162                        ;85C191|AF62F17E|7EF162;
                       STA.L $7EF16A                        ;85C195|8F6AF17E|7EF16A;
                       RTS                                  ;85C199|60      |      ;
 
 
          CODE_85C19A:
                       RTL                                  ;85C19A|6B      |      ;
 
          CODE_85C19B:
                       RTL                                  ;85C19B|6B      |      ;
 
       CODE_FL_85C19C:
                       PHB                                  ;85C19C|8B      |      ;
                       PHK                                  ;85C19D|4B      |      ;
                       PLB                                  ;85C19E|AB      |      ;
                       LDA.L $7E63AF                        ;85C19F|AFAF637E|7E63AF;
                       ASL A                                ;85C1A3|0A      |      ;
                       TAX                                  ;85C1A4|AA      |      ;
                       JSR.W (PTR16_85C1AA,X)               ;85C1A5|FCAAC1  |85C1AA;
                       PLB                                  ;85C1A8|AB      |      ;
                       RTL                                  ;85C1A9|6B      |      ;
         PTR16_85C1AA:
                       dw CODE_85C1E5                       ;85C1AA|        |85C1E5;
                       dw CODE_85C1E2                       ;85C1AC|        |85C1E2;
                       dw CODE_85C1DF                       ;85C1AE|        |85C1DF;
                       dw CODE_85C1DC                       ;85C1B0|        |85C1DC;
                       dw CODE_85C1D9                       ;85C1B2|        |85C1D9;
                       dw CODE_85C1D6                       ;85C1B4|        |85C1D6;
                       dw CODE_85C1D3                       ;85C1B6|        |85C1D3;
                       dw CODE_85C1D0                       ;85C1B8|        |85C1D0;
                       dw CODE_85C1CD                       ;85C1BA|        |85C1CD;
                       dw CODE_85C1CA                       ;85C1BC|        |85C1CA;
                       dw CODE_85C1C7                       ;85C1BE|        |85C1C7;
                       dw CODE_85C1C4                       ;85C1C0|        |85C1C4;
                       dw CODE_85C1F2                       ;85C1C2|        |85C1F2;
 
          CODE_85C1C4:
                       JSR.W CODE_FN_85C217                 ;85C1C4|2017C2  |85C217;
 
          CODE_85C1C7:
                       JSR.W CODE_FN_85C2AC                 ;85C1C7|20ACC2  |85C2AC;
 
          CODE_85C1CA:
                       JSR.W CODE_FN_85C2EB                 ;85C1CA|20EBC2  |85C2EB;
 
          CODE_85C1CD:
                       JSR.W CODE_FN_85C32A                 ;85C1CD|202AC3  |85C32A;
 
          CODE_85C1D0:
                       JSR.W CODE_FN_85C369                 ;85C1D0|2069C3  |85C369;
 
          CODE_85C1D3:
                       JSR.W CODE_FN_85C3A8                 ;85C1D3|20A8C3  |85C3A8;
 
          CODE_85C1D6:
                       JSR.W CODE_FN_85C3E7                 ;85C1D6|20E7C3  |85C3E7;
 
          CODE_85C1D9:
                       JSR.W CODE_FN_85C426                 ;85C1D9|2026C4  |85C426;
 
          CODE_85C1DC:
                       JSR.W CODE_FN_85C465                 ;85C1DC|2065C4  |85C465;
 
          CODE_85C1DF:
                       JSR.W CODE_FN_85C4A4                 ;85C1DF|20A4C4  |85C4A4;
 
          CODE_85C1E2:
                       JSR.W CODE_FN_85C4E3                 ;85C1E2|20E3C4  |85C4E3;
 
          CODE_85C1E5:
                       JSR.W CODE_FN_85C522                 ;85C1E5|2022C5  |85C522;
                       LDA.L $7E63AF                        ;85C1E8|AFAF637E|7E63AF;
                       INC A                                ;85C1EC|1A      |      ;
                       STA.L $7E63AF                        ;85C1ED|8FAF637E|7E63AF;
                       RTS                                  ;85C1F1|60      |      ;
 
          CODE_85C1F2:
                       JSR.W CODE_FN_85C217                 ;85C1F2|2017C2  |85C217;
                       JSR.W CODE_FN_85C2AC                 ;85C1F5|20ACC2  |85C2AC;
                       JSR.W CODE_FN_85C2EB                 ;85C1F8|20EBC2  |85C2EB;
                       JSR.W CODE_FN_85C32A                 ;85C1FB|202AC3  |85C32A;
                       JSR.W CODE_FN_85C369                 ;85C1FE|2069C3  |85C369;
                       JSR.W CODE_FN_85C3A8                 ;85C201|20A8C3  |85C3A8;
                       JSR.W CODE_FN_85C3E7                 ;85C204|20E7C3  |85C3E7;
                       JSR.W CODE_FN_85C426                 ;85C207|2026C4  |85C426;
                       JSR.W CODE_FN_85C465                 ;85C20A|2065C4  |85C465;
                       JSR.W CODE_FN_85C4A4                 ;85C20D|20A4C4  |85C4A4;
                       JSR.W CODE_FN_85C4E3                 ;85C210|20E3C4  |85C4E3;
                       JSR.W CODE_FN_85C522                 ;85C213|2022C5  |85C522;
                       RTS                                  ;85C216|60      |      ;
 
       CODE_FN_85C217:
                       SEP #$20                             ;85C217|E220    |      ;
                       LDA.L $7E63C4                        ;85C219|AFC4637E|7E63C4;
                       CMP.B #$01                           ;85C21D|C901    |      ;
                       BEQ +                                ;85C21F|F01D    |85C23E;
                       DEC A                                ;85C221|3A      |      ;
                       STA.L $7E63C4                        ;85C222|8FC4637E|7E63C4;
                       LDA.L $7E63C7                        ;85C226|AFC7637E|7E63C7;
                       INC A                                ;85C22A|1A      |      ;
                       STA.L $7E63C7                        ;85C22B|8FC7637E|7E63C7;
                       LDA.B #$58                           ;85C22F|A958    |      ;
                       STA.L $7E63C8                        ;85C231|8FC8637E|7E63C8;
                       LDA.B #$B7                           ;85C235|A9B7    |      ;
                       STA.L $7E63C9                        ;85C237|8FC9637E|7E63C9;
                       REP #$20                             ;85C23B|C220    |      ;
                       RTS                                  ;85C23D|60      |      ;
 
                     + SEP #$20                             ;85C23E|E220    |      ;
                       LDA.B #$58                           ;85C240|A958    |      ;
                       STA.L $7E63C5                        ;85C242|8FC5637E|7E63C5;
                       LDA.B #$B7                           ;85C246|A9B7    |      ;
                       STA.L $7E63C6                        ;85C248|8FC6637E|7E63C6;
                       REP #$20                             ;85C24C|C220    |      ;
                       LDY.W #$0032                         ;85C24E|A03200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C251|2277C187|87C177;
                       LDA.W #$0000                         ;85C255|A90000  |      ;
                       STA.L $7E63AD                        ;85C258|8FAD637E|7E63AD;
                       STA.L $7E3904                        ;85C25C|8F04397E|7E3904;
                       SEP #$20                             ;85C260|E220    |      ;
                       LDA.B #$02                           ;85C262|A902    |      ;
                       TRB.W $021E                          ;85C264|1C1E02  |85021E;
                       REP #$20                             ;85C267|C220    |      ;
                       STZ.B $A7                            ;85C269|64A7    |0000A7;
                       LDA.L GameMode                       ;85C26B|AFFE387E|7E38FE;
                       CMP.W #$0000                         ;85C26F|C90000  |      ;
                       BNE +                                ;85C272|D01F    |85C293;
                       LDA.L CPU_Selection_1P               ;85C274|AF64947E|7E9464;
                       BEQ ++                               ;85C278|F008    |85C282;
                       LDA.W #$0009                         ;85C27A|A90900  |      ;
                       STA.W Game_State_State               ;85C27D|8DA202  |0002A2;
                       BRA +++                              ;85C280|8014    |85C296;
 
                    ++ LDA.L $7E9444                        ;85C282|AF44947E|7E9444;
                       BEQ +                                ;85C286|F00B    |85C293;
                       LDA.W #$000E                         ;85C288|A90E00  |      ;
                       STA.W Game_State                     ;85C28B|8DA002  |0002A0;
                       STZ.W Game_State_State               ;85C28E|9CA202  |0002A2;
                       BRA +++                              ;85C291|8003    |85C296;
 
                     + INC.W Game_State_State               ;85C293|EEA202  |8502A2;
 
                   +++ PHB                                  ;85C296|8B      |      ;
                       PHK                                  ;85C297|4B      |      ;
                       PLB                                  ;85C298|AB      |      ;
                       LDY.W #$C2A3                         ;85C299|A0A3C2  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85C29C|22CAA080|80A0CA;
                       PLB                                  ;85C2A0|AB      |      ;
                       BRA +                                ;85C2A1|8008    |85C2AB;
                       db $00,$20,$7E,$40,$07,$80,$00,$70   ;85C2A3|        |      ;
 
                     + RTS                                  ;85C2AB|60      |      ;
 
       CODE_FN_85C2AC:
                       SEP #$20                             ;85C2AC|E220    |      ;
                       LDA.L $7E63CA                        ;85C2AE|AFCA637E|7E63CA;
                       CMP.B #$01                           ;85C2B2|C901    |      ;
                       BEQ +                                ;85C2B4|F01D    |85C2D3;
                       DEC A                                ;85C2B6|3A      |      ;
                       STA.L $7E63CA                        ;85C2B7|8FCA637E|7E63CA;
                       LDA.L $7E63CD                        ;85C2BB|AFCD637E|7E63CD;
                       INC A                                ;85C2BF|1A      |      ;
                       STA.L $7E63CD                        ;85C2C0|8FCD637E|7E63CD;
                       LDA.B #$58                           ;85C2C4|A958    |      ;
                       STA.L $7E63CE                        ;85C2C6|8FCE637E|7E63CE;
                       LDA.B #$B7                           ;85C2CA|A9B7    |      ;
                       STA.L $7E63CF                        ;85C2CC|8FCF637E|7E63CF;
                       REP #$20                             ;85C2D0|C220    |      ;
                       RTS                                  ;85C2D2|60      |      ;
 
                     + SEP #$20                             ;85C2D3|E220    |      ;
                       LDA.B #$58                           ;85C2D5|A958    |      ;
                       STA.L $7E63CB                        ;85C2D7|8FCB637E|7E63CB;
                       LDA.B #$B7                           ;85C2DB|A9B7    |      ;
                       STA.L $7E63CC                        ;85C2DD|8FCC637E|7E63CC;
                       REP #$20                             ;85C2E1|C220    |      ;
                       LDY.W #$0042                         ;85C2E3|A04200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C2E6|2277C187|87C177;
                       RTS                                  ;85C2EA|60      |      ;
 
       CODE_FN_85C2EB:
                       SEP #$20                             ;85C2EB|E220    |      ;
                       LDA.L $7E63D0                        ;85C2ED|AFD0637E|7E63D0;
                       CMP.B #$01                           ;85C2F1|C901    |      ;
                       BEQ +                                ;85C2F3|F01D    |85C312;
                       DEC A                                ;85C2F5|3A      |      ;
                       STA.L $7E63D0                        ;85C2F6|8FD0637E|7E63D0;
                       LDA.L $7E63D3                        ;85C2FA|AFD3637E|7E63D3;
                       INC A                                ;85C2FE|1A      |      ;
                       STA.L $7E63D3                        ;85C2FF|8FD3637E|7E63D3;
                       LDA.B #$58                           ;85C303|A958    |      ;
                       STA.L $7E63D4                        ;85C305|8FD4637E|7E63D4;
                       LDA.B #$B7                           ;85C309|A9B7    |      ;
                       STA.L $7E63D5                        ;85C30B|8FD5637E|7E63D5;
                       REP #$20                             ;85C30F|C220    |      ;
                       RTS                                  ;85C311|60      |      ;
 
                     + SEP #$20                             ;85C312|E220    |      ;
                       LDA.B #$58                           ;85C314|A958    |      ;
                       STA.L $7E63D1                        ;85C316|8FD1637E|7E63D1;
                       LDA.B #$B7                           ;85C31A|A9B7    |      ;
                       STA.L $7E63D2                        ;85C31C|8FD2637E|7E63D2;
                       REP #$20                             ;85C320|C220    |      ;
                       LDY.W #$0052                         ;85C322|A05200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C325|2277C187|87C177;
                       RTS                                  ;85C329|60      |      ;
 
       CODE_FN_85C32A:
                       SEP #$20                             ;85C32A|E220    |      ;
                       LDA.L $7E63D6                        ;85C32C|AFD6637E|7E63D6;
                       CMP.B #$01                           ;85C330|C901    |      ;
                       BEQ +                                ;85C332|F01D    |85C351;
                       DEC A                                ;85C334|3A      |      ;
                       STA.L $7E63D6                        ;85C335|8FD6637E|7E63D6;
                       LDA.L $7E63D9                        ;85C339|AFD9637E|7E63D9;
                       INC A                                ;85C33D|1A      |      ;
                       STA.L $7E63D9                        ;85C33E|8FD9637E|7E63D9;
                       LDA.B #$58                           ;85C342|A958    |      ;
                       STA.L $7E63DA                        ;85C344|8FDA637E|7E63DA;
                       LDA.B #$B7                           ;85C348|A9B7    |      ;
                       STA.L $7E63DB                        ;85C34A|8FDB637E|7E63DB;
                       REP #$20                             ;85C34E|C220    |      ;
                       RTS                                  ;85C350|60      |      ;
 
                     + SEP #$20                             ;85C351|E220    |      ;
                       LDA.B #$58                           ;85C353|A958    |      ;
                       STA.L $7E63D7                        ;85C355|8FD7637E|7E63D7;
                       LDA.B #$B7                           ;85C359|A9B7    |      ;
                       STA.L $7E63D8                        ;85C35B|8FD8637E|7E63D8;
                       REP #$20                             ;85C35F|C220    |      ;
                       LDY.W #$0062                         ;85C361|A06200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C364|2277C187|87C177;
                       RTS                                  ;85C368|60      |      ;
 
       CODE_FN_85C369:
                       SEP #$20                             ;85C369|E220    |      ;
                       LDA.L $7E63DC                        ;85C36B|AFDC637E|7E63DC;
                       CMP.B #$01                           ;85C36F|C901    |      ;
                       BEQ +                                ;85C371|F01D    |85C390;
                       DEC A                                ;85C373|3A      |      ;
                       STA.L $7E63DC                        ;85C374|8FDC637E|7E63DC;
                       LDA.L $7E63DF                        ;85C378|AFDF637E|7E63DF;
                       INC A                                ;85C37C|1A      |      ;
                       STA.L $7E63DF                        ;85C37D|8FDF637E|7E63DF;
                       LDA.B #$58                           ;85C381|A958    |      ;
                       STA.L $7E63E0                        ;85C383|8FE0637E|7E63E0;
                       LDA.B #$B7                           ;85C387|A9B7    |      ;
                       STA.L $7E63E1                        ;85C389|8FE1637E|7E63E1;
                       REP #$20                             ;85C38D|C220    |      ;
                       RTS                                  ;85C38F|60      |      ;
 
                     + SEP #$20                             ;85C390|E220    |      ;
                       LDA.B #$58                           ;85C392|A958    |      ;
                       STA.L $7E63DD                        ;85C394|8FDD637E|7E63DD;
                       LDA.B #$B7                           ;85C398|A9B7    |      ;
                       STA.L $7E63DE                        ;85C39A|8FDE637E|7E63DE;
                       REP #$20                             ;85C39E|C220    |      ;
                       LDY.W #$0072                         ;85C3A0|A07200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C3A3|2277C187|87C177;
                       RTS                                  ;85C3A7|60      |      ;
 
       CODE_FN_85C3A8:
                       SEP #$20                             ;85C3A8|E220    |      ;
                       LDA.L $7E63E2                        ;85C3AA|AFE2637E|7E63E2;
                       CMP.B #$01                           ;85C3AE|C901    |      ;
                       BEQ +                                ;85C3B0|F01D    |85C3CF;
                       DEC A                                ;85C3B2|3A      |      ;
                       STA.L $7E63E2                        ;85C3B3|8FE2637E|7E63E2;
                       LDA.L $7E63E5                        ;85C3B7|AFE5637E|7E63E5;
                       INC A                                ;85C3BB|1A      |      ;
                       STA.L $7E63E5                        ;85C3BC|8FE5637E|7E63E5;
                       LDA.B #$58                           ;85C3C0|A958    |      ;
                       STA.L $7E63E6                        ;85C3C2|8FE6637E|7E63E6;
                       LDA.B #$B7                           ;85C3C6|A9B7    |      ;
                       STA.L $7E63E7                        ;85C3C8|8FE7637E|7E63E7;
                       REP #$20                             ;85C3CC|C220    |      ;
                       RTS                                  ;85C3CE|60      |      ;
 
                     + SEP #$20                             ;85C3CF|E220    |      ;
                       LDA.B #$58                           ;85C3D1|A958    |      ;
                       STA.L $7E63E3                        ;85C3D3|8FE3637E|7E63E3;
                       LDA.B #$B7                           ;85C3D7|A9B7    |      ;
                       STA.L $7E63E4                        ;85C3D9|8FE4637E|7E63E4;
                       REP #$20                             ;85C3DD|C220    |      ;
                       LDY.W #$0082                         ;85C3DF|A08200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C3E2|2277C187|87C177;
                       RTS                                  ;85C3E6|60      |      ;
 
       CODE_FN_85C3E7:
                       SEP #$20                             ;85C3E7|E220    |      ;
                       LDA.L $7E63E8                        ;85C3E9|AFE8637E|7E63E8;
                       CMP.B #$01                           ;85C3ED|C901    |      ;
                       BEQ +                                ;85C3EF|F01D    |85C40E;
                       DEC A                                ;85C3F1|3A      |      ;
                       STA.L $7E63E8                        ;85C3F2|8FE8637E|7E63E8;
                       LDA.L $7E63EB                        ;85C3F6|AFEB637E|7E63EB;
                       INC A                                ;85C3FA|1A      |      ;
                       STA.L $7E63EB                        ;85C3FB|8FEB637E|7E63EB;
                       LDA.B #$58                           ;85C3FF|A958    |      ;
                       STA.L $7E63EC                        ;85C401|8FEC637E|7E63EC;
                       LDA.B #$B7                           ;85C405|A9B7    |      ;
                       STA.L $7E63ED                        ;85C407|8FED637E|7E63ED;
                       REP #$20                             ;85C40B|C220    |      ;
                       RTS                                  ;85C40D|60      |      ;
 
                     + SEP #$20                             ;85C40E|E220    |      ;
                       LDA.B #$58                           ;85C410|A958    |      ;
                       STA.L $7E63E9                        ;85C412|8FE9637E|7E63E9;
                       LDA.B #$B7                           ;85C416|A9B7    |      ;
                       STA.L $7E63EA                        ;85C418|8FEA637E|7E63EA;
                       REP #$20                             ;85C41C|C220    |      ;
                       LDY.W #$0092                         ;85C41E|A09200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C421|2277C187|87C177;
                       RTS                                  ;85C425|60      |      ;
 
       CODE_FN_85C426:
                       SEP #$20                             ;85C426|E220    |      ;
                       LDA.L $7E63EE                        ;85C428|AFEE637E|7E63EE;
                       CMP.B #$01                           ;85C42C|C901    |      ;
                       BEQ +                                ;85C42E|F01D    |85C44D;
                       DEC A                                ;85C430|3A      |      ;
                       STA.L $7E63EE                        ;85C431|8FEE637E|7E63EE;
                       LDA.L $7E63F1                        ;85C435|AFF1637E|7E63F1;
                       INC A                                ;85C439|1A      |      ;
                       STA.L $7E63F1                        ;85C43A|8FF1637E|7E63F1;
                       LDA.B #$58                           ;85C43E|A958    |      ;
                       STA.L $7E63F2                        ;85C440|8FF2637E|7E63F2;
                       LDA.B #$B7                           ;85C444|A9B7    |      ;
                       STA.L $7E63F3                        ;85C446|8FF3637E|7E63F3;
                       REP #$20                             ;85C44A|C220    |      ;
                       RTS                                  ;85C44C|60      |      ;
 
                     + SEP #$20                             ;85C44D|E220    |      ;
                       LDA.B #$58                           ;85C44F|A958    |      ;
                       STA.L $7E63EF                        ;85C451|8FEF637E|7E63EF;
                       LDA.B #$B7                           ;85C455|A9B7    |      ;
                       STA.L $7E63F0                        ;85C457|8FF0637E|7E63F0;
                       REP #$20                             ;85C45B|C220    |      ;
                       LDY.W #$00A2                         ;85C45D|A0A200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C460|2277C187|87C177;
                       RTS                                  ;85C464|60      |      ;
 
       CODE_FN_85C465:
                       SEP #$20                             ;85C465|E220    |      ;
                       LDA.L $7E63F4                        ;85C467|AFF4637E|7E63F4;
                       CMP.B #$01                           ;85C46B|C901    |      ;
                       BEQ +                                ;85C46D|F01D    |85C48C;
                       DEC A                                ;85C46F|3A      |      ;
                       STA.L $7E63F4                        ;85C470|8FF4637E|7E63F4;
                       LDA.L $7E63F7                        ;85C474|AFF7637E|7E63F7;
                       INC A                                ;85C478|1A      |      ;
                       STA.L $7E63F7                        ;85C479|8FF7637E|7E63F7;
                       LDA.B #$58                           ;85C47D|A958    |      ;
                       STA.L $7E63F8                        ;85C47F|8FF8637E|7E63F8;
                       LDA.B #$B7                           ;85C483|A9B7    |      ;
                       STA.L $7E63F9                        ;85C485|8FF9637E|7E63F9;
                       REP #$20                             ;85C489|C220    |      ;
                       RTS                                  ;85C48B|60      |      ;
 
                     + SEP #$20                             ;85C48C|E220    |      ;
                       LDA.B #$58                           ;85C48E|A958    |      ;
                       STA.L $7E63F5                        ;85C490|8FF5637E|7E63F5;
                       LDA.B #$B7                           ;85C494|A9B7    |      ;
                       STA.L $7E63F6                        ;85C496|8FF6637E|7E63F6;
                       REP #$20                             ;85C49A|C220    |      ;
                       LDY.W #$00B2                         ;85C49C|A0B200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C49F|2277C187|87C177;
                       RTS                                  ;85C4A3|60      |      ;
 
       CODE_FN_85C4A4:
                       SEP #$20                             ;85C4A4|E220    |      ;
                       LDA.L $7E63FA                        ;85C4A6|AFFA637E|7E63FA;
                       CMP.B #$01                           ;85C4AA|C901    |      ;
                       BEQ +                                ;85C4AC|F01D    |85C4CB;
                       DEC A                                ;85C4AE|3A      |      ;
                       STA.L $7E63FA                        ;85C4AF|8FFA637E|7E63FA;
                       LDA.L $7E63FD                        ;85C4B3|AFFD637E|7E63FD;
                       INC A                                ;85C4B7|1A      |      ;
                       STA.L $7E63FD                        ;85C4B8|8FFD637E|7E63FD;
                       LDA.B #$58                           ;85C4BC|A958    |      ;
                       STA.L $7E63FE                        ;85C4BE|8FFE637E|7E63FE;
                       LDA.B #$B7                           ;85C4C2|A9B7    |      ;
                       STA.L $7E63FF                        ;85C4C4|8FFF637E|7E63FF;
                       REP #$20                             ;85C4C8|C220    |      ;
                       RTS                                  ;85C4CA|60      |      ;
 
                     + SEP #$20                             ;85C4CB|E220    |      ;
                       LDA.B #$58                           ;85C4CD|A958    |      ;
                       STA.L $7E63FB                        ;85C4CF|8FFB637E|7E63FB;
                       LDA.B #$B7                           ;85C4D3|A9B7    |      ;
                       STA.L $7E63FC                        ;85C4D5|8FFC637E|7E63FC;
                       REP #$20                             ;85C4D9|C220    |      ;
                       LDY.W #$00C2                         ;85C4DB|A0C200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C4DE|2277C187|87C177;
                       RTS                                  ;85C4E2|60      |      ;
 
       CODE_FN_85C4E3:
                       SEP #$20                             ;85C4E3|E220    |      ;
                       LDA.L $7E6400                        ;85C4E5|AF00647E|7E6400;
                       CMP.B #$01                           ;85C4E9|C901    |      ;
                       BEQ +                                ;85C4EB|F01D    |85C50A;
                       DEC A                                ;85C4ED|3A      |      ;
                       STA.L $7E6400                        ;85C4EE|8F00647E|7E6400;
                       LDA.L $7E6403                        ;85C4F2|AF03647E|7E6403;
                       INC A                                ;85C4F6|1A      |      ;
                       STA.L $7E6403                        ;85C4F7|8F03647E|7E6403;
                       LDA.B #$58                           ;85C4FB|A958    |      ;
                       STA.L $7E6404                        ;85C4FD|8F04647E|7E6404;
                       LDA.B #$B7                           ;85C501|A9B7    |      ;
                       STA.L $7E6405                        ;85C503|8F05647E|7E6405;
                       REP #$20                             ;85C507|C220    |      ;
                       RTS                                  ;85C509|60      |      ;
 
                     + SEP #$20                             ;85C50A|E220    |      ;
                       LDA.B #$58                           ;85C50C|A958    |      ;
                       STA.L $7E6401                        ;85C50E|8F01647E|7E6401;
                       LDA.B #$B7                           ;85C512|A9B7    |      ;
                       STA.L $7E6402                        ;85C514|8F02647E|7E6402;
                       REP #$20                             ;85C518|C220    |      ;
                       LDY.W #$00D2                         ;85C51A|A0D200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C51D|2277C187|87C177;
                       RTS                                  ;85C521|60      |      ;
 
       CODE_FN_85C522:
                       SEP #$20                             ;85C522|E220    |      ;
                       LDA.L $7E6406                        ;85C524|AF06647E|7E6406;
                       CMP.B #$01                           ;85C528|C901    |      ;
                       BEQ +                                ;85C52A|F01D    |85C549;
                       DEC A                                ;85C52C|3A      |      ;
                       STA.L $7E6406                        ;85C52D|8F06647E|7E6406;
                       LDA.L $7E6409                        ;85C531|AF09647E|7E6409;
                       INC A                                ;85C535|1A      |      ;
                       STA.L $7E6409                        ;85C536|8F09647E|7E6409;
                       LDA.B #$58                           ;85C53A|A958    |      ;
                       STA.L $7E640A                        ;85C53C|8F0A647E|7E640A;
                       LDA.B #$B7                           ;85C540|A9B7    |      ;
                       STA.L $7E640B                        ;85C542|8F0B647E|7E640B;
                       REP #$20                             ;85C546|C220    |      ;
                       RTS                                  ;85C548|60      |      ;
 
                     + SEP #$20                             ;85C549|E220    |      ;
                       LDA.B #$58                           ;85C54B|A958    |      ;
                       STA.L $7E6407                        ;85C54D|8F07647E|7E6407;
                       LDA.B #$B7                           ;85C551|A9B7    |      ;
                       STA.L $7E6408                        ;85C553|8F08647E|7E6408;
                       REP #$20                             ;85C557|C220    |      ;
                       LDY.W #$00E2                         ;85C559|A0E200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C55C|2277C187|87C177;
                       LDY.W #$00F2                         ;85C560|A0F200  |      ;
                       JSL.L CODE_FL_87C177                 ;85C563|2277C187|87C177;
                       RTS                                  ;85C567|60      |      ;
 
       CODE_FL_85C568:
                       PHB                                  ;85C568|8B      |      ;
                       PHK                                  ;85C569|4B      |      ;
                       PLB                                  ;85C56A|AB      |      ;
                       REP #$30                             ;85C56B|C230    |      ;
                       LDA.L $7E63B7                        ;85C56D|AFB7637E|7E63B7;
                       BEQ +                                ;85C571|F007    |85C57A;
                       DEC A                                ;85C573|3A      |      ;
                       STA.L $7E63B7                        ;85C574|8FB7637E|7E63B7;
                       PLB                                  ;85C578|AB      |      ;
                       RTL                                  ;85C579|6B      |      ;
 
                     + LDA.W #$0005                         ;85C57A|A90500  |      ;
                       STA.L $7E63B7                        ;85C57D|8FB7637E|7E63B7;
                       LDA.L $7E63B5                        ;85C581|AFB5637E|7E63B5;
                       TAX                                  ;85C585|AA      |      ;
                       LDA.W DATA8_85C5BD,X                 ;85C586|BDBDC5  |85C5BD;
                       AND.W #$00FF                         ;85C589|29FF00  |      ;
                       ASL A                                ;85C58C|0A      |      ;
                       TAX                                  ;85C58D|AA      |      ;
                       LDA.W DATA8_85C5C8,X                 ;85C58E|BDC8C5  |85C5C8;
                       STA.L $7E873E                        ;85C591|8F3E877E|7E873E;
                       LDA.W DATA8_85C5CA,X                 ;85C595|BDCAC5  |85C5CA;
                       STA.L $7E8740                        ;85C598|8F40877E|7E8740;
                       LDA.W DATA8_85C5CC,X                 ;85C59C|BDCCC5  |85C5CC;
                       STA.L $7E8742                        ;85C59F|8F42877E|7E8742;
                       LDA.W DATA8_85C5CE,X                 ;85C5A3|BDCEC5  |85C5CE;
                       STA.L $7E8744                        ;85C5A6|8F44877E|7E8744;
                       LDA.L $7E63B5                        ;85C5AA|AFB5637E|7E63B5;
                       INC A                                ;85C5AE|1A      |      ;
                       CMP.W #$000B                         ;85C5AF|C90B00  |      ;
                       BNE +                                ;85C5B2|D003    |85C5B7;
                       LDA.W #$0000                         ;85C5B4|A90000  |      ;
 
                     + STA.L $7E63B5                        ;85C5B7|8FB5637E|7E63B5;
                       PLB                                  ;85C5BB|AB      |      ;
                       RTL                                  ;85C5BC|6B      |      ;
 
         DATA8_85C5BD:
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;85C5BD|        |      ;
                       db $08,$09,$0A                       ;85C5C5|        |      ;
 
         DATA8_85C5C8:
                       db $58,$34                           ;85C5C8|        |      ;
 
         DATA8_85C5CA:
                       db $58,$34                           ;85C5CA|        |      ;
 
         DATA8_85C5CC:
                       db $58,$34                           ;85C5CC|        |      ;
 
         DATA8_85C5CE:
                       db $58,$34,$3F,$38,$3F,$38,$3D,$38   ;85C5CE|        |      ;
                       db $3C,$34,$5B,$34,$59,$34,$58,$34   ;85C5D6|        |      ;
                       db $58,$34,$58,$34,$58,$34           ;85C5DE|        |      ;
 
       CODE_FL_85C5E4:
                       PHB                                  ;85C5E4|8B      |      ;
                       PHK                                  ;85C5E5|4B      |      ;
                       PLB                                  ;85C5E6|AB      |      ;
                       REP #$30                             ;85C5E7|C230    |      ;
                       LDA.L $7E63B7                        ;85C5E9|AFB7637E|7E63B7;
                       BEQ +                                ;85C5ED|F009    |85C5F8;
                       DEC A                                ;85C5EF|3A      |      ;
                       STA.L $7E63B7                        ;85C5F0|8FB7637E|7E63B7;
                       BEQ +                                ;85C5F4|F002    |85C5F8;
                       PLB                                  ;85C5F6|AB      |      ;
                       RTL                                  ;85C5F7|6B      |      ;
 
                     + LDA.L $7E63B5                        ;85C5F8|AFB5637E|7E63B5;
                       CMP.W #$0003                         ;85C5FC|C90300  |      ;
                       BCC +                                ;85C5FF|900A    |85C60B;
                       CMP.W #$001A                         ;85C601|C91A00  |      ;
                       BCS +                                ;85C604|B005    |85C60B;
                       LDA.W #$0003                         ;85C606|A90300  |      ;
                       BRA ++                               ;85C609|8003    |85C60E;
 
                     + LDA.W #$0002                         ;85C60B|A90200  |      ;
 
                    ++ STA.L $7E63B7                        ;85C60E|8FB7637E|7E63B7;
                       LDA.L $7E63B5                        ;85C612|AFB5637E|7E63B5;
                       ASL A                                ;85C616|0A      |      ;
                       TAX                                  ;85C617|AA      |      ;
                       LDA.L $7E391C,X                      ;85C618|BF1C397E|7E391C;
                       STA.L $7E873E                        ;85C61C|8F3E877E|7E873E;
                       LDA.L $7E391E,X                      ;85C620|BF1E397E|7E391E;
                       STA.L $7E8740                        ;85C624|8F40877E|7E8740;
                       LDA.L $7E3920,X                      ;85C628|BF20397E|7E3920;
                       STA.L $7E8742                        ;85C62C|8F42877E|7E8742;
                       LDA.L $7E3922,X                      ;85C630|BF22397E|7E3922;
                       STA.L $7E8744                        ;85C634|8F44877E|7E8744;
                       LDA.L $7E63B5                        ;85C638|AFB5637E|7E63B5;
                       INC A                                ;85C63C|1A      |      ;
                       CMP.W #$0021                         ;85C63D|C92100  |      ;
                       BNE +                                ;85C640|D003    |85C645;
                       LDA.W #$0000                         ;85C642|A90000  |      ;
 
                     + STA.L $7E63B5                        ;85C645|8FB5637E|7E63B5;
                       PLB                                  ;85C649|AB      |      ;
                       RTL                                  ;85C64A|6B      |      ;
 
       CODE_FL_85C64B:
                       PHB                                  ;85C64B|8B      |      ;
                       PHK                                  ;85C64C|4B      |      ;
                       PLB                                  ;85C64D|AB      |      ;
                       REP #$30                             ;85C64E|C230    |      ;
                       LDA.L $7E63BF                        ;85C650|AFBF637E|7E63BF;
                       BEQ +                                ;85C654|F009    |85C65F;
                       DEC A                                ;85C656|3A      |      ;
                       STA.L $7E63BF                        ;85C657|8FBF637E|7E63BF;
                       BEQ +                                ;85C65B|F002    |85C65F;
                       PLB                                  ;85C65D|AB      |      ;
                       RTL                                  ;85C65E|6B      |      ;
 
                     + LDA.W #$0010                         ;85C65F|A91000  |      ;
                       STA.L $7E63BF                        ;85C662|8FBF637E|7E63BF;
                       LDA.L $7E63BD                        ;85C666|AFBD637E|7E63BD;
                       ASL A                                ;85C66A|0A      |      ;
                       ASL A                                ;85C66B|0A      |      ;
                       ASL A                                ;85C66C|0A      |      ;
                       CLC                                  ;85C66D|18      |      ;
                       ADC.L $7E63BD                        ;85C66E|6FBD637E|7E63BD;
                       CLC                                  ;85C672|18      |      ;
                       ADC.L $7E63BD                        ;85C673|6FBD637E|7E63BD;
                       TAX                                  ;85C677|AA      |      ;
                       LDA.L $7E397C,X                      ;85C678|BF7C397E|7E397C;
                       STA.L $7E874A                        ;85C67C|8F4A877E|7E874A;
                       LDA.L $7E397E,X                      ;85C680|BF7E397E|7E397E;
                       STA.L $7E874C                        ;85C684|8F4C877E|7E874C;
                       LDA.L $7E3980,X                      ;85C688|BF80397E|7E3980;
                       STA.L $7E874E                        ;85C68C|8F4E877E|7E874E;
                       LDA.L $7E3982,X                      ;85C690|BF82397E|7E3982;
                       STA.L $7E8750                        ;85C694|8F50877E|7E8750;
                       LDA.L $7E3984,X                      ;85C698|BF84397E|7E3984;
                       STA.L $7E8752                        ;85C69C|8F52877E|7E8752;
                       LDA.L $7E63BD                        ;85C6A0|AFBD637E|7E63BD;
                       EOR.W #$0001                         ;85C6A4|490100  |      ;
                       STA.L $7E63BD                        ;85C6A7|8FBD637E|7E63BD;
                       PLB                                  ;85C6AB|AB      |      ;
                       RTL                                  ;85C6AC|6B      |      ;
 
       CODE_FL_85C6AD:
                       PHB                                  ;85C6AD|8B      |      ;
                       PHK                                  ;85C6AE|4B      |      ;
                       PLB                                  ;85C6AF|AB      |      ;
                       REP #$30                             ;85C6B0|C230    |      ;
                       LDA.L $7E63BB                        ;85C6B2|AFBB637E|7E63BB;
                       BEQ +                                ;85C6B6|F007    |85C6BF;
                       DEC A                                ;85C6B8|3A      |      ;
                       STA.L $7E63BB                        ;85C6B9|8FBB637E|7E63BB;
                       PLB                                  ;85C6BD|AB      |      ;
                       RTL                                  ;85C6BE|6B      |      ;
 
                     + LDA.W #$0005                         ;85C6BF|A90500  |      ;
                       STA.L $7E63BB                        ;85C6C2|8FBB637E|7E63BB;
                       LDA.L $7E63B9                        ;85C6C6|AFB9637E|7E63B9;
                       TAX                                  ;85C6CA|AA      |      ;
                       LDA.W DATA8_85C702,X                 ;85C6CB|BD02C7  |85C702;
                       AND.W #$00FF                         ;85C6CE|29FF00  |      ;
                       ASL A                                ;85C6D1|0A      |      ;
                       TAX                                  ;85C6D2|AA      |      ;
                       LDA.W DATA8_85C717,X                 ;85C6D3|BD17C7  |85C717;
                       STA.L $7E873E                        ;85C6D6|8F3E877E|7E873E;
                       LDA.W DATA8_85C719,X                 ;85C6DA|BD19C7  |85C719;
                       STA.L $7E8740                        ;85C6DD|8F40877E|7E8740;
                       LDA.W DATA8_85C71B,X                 ;85C6E1|BD1BC7  |85C71B;
                       STA.L $7E8742                        ;85C6E4|8F42877E|7E8742;
                       LDA.W DATA8_85C71D,X                 ;85C6E8|BD1DC7  |85C71D;
                       STA.L $7E8744                        ;85C6EB|8F44877E|7E8744;
                       LDA.L $7E63B9                        ;85C6EF|AFB9637E|7E63B9;
                       INC A                                ;85C6F3|1A      |      ;
                       CMP.W #$0015                         ;85C6F4|C91500  |      ;
                       BNE +                                ;85C6F7|D003    |85C6FC;
                       LDA.W #$0000                         ;85C6F9|A90000  |      ;
 
                     + STA.L $7E63B9                        ;85C6FC|8FB9637E|7E63B9;
                       PLB                                  ;85C700|AB      |      ;
                       RTL                                  ;85C701|6B      |      ;
 
         DATA8_85C702:
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;85C702|        |      ;
                       db $08,$09,$0A,$0B,$0C,$0D,$0E,$0F   ;85C70A|        |      ;
                       db $10,$11,$12,$13,$14               ;85C712|        |      ;
 
         DATA8_85C717:
                       db $75,$28                           ;85C717|        |      ;
 
         DATA8_85C719:
                       db $75,$28                           ;85C719|        |      ;
 
         DATA8_85C71B:
                       db $75,$28                           ;85C71B|        |      ;
 
         DATA8_85C71D:
                       db $75,$28,$76,$28,$77,$28,$79,$28   ;85C71D|        |      ;
                       db $5A,$28,$5C,$28,$5D,$24,$5D,$24   ;85C725|        |      ;
                       db $5D,$24,$5D,$24,$5D,$24,$5C,$28   ;85C72D|        |      ;
                       db $5A,$28,$58,$28,$57,$28,$77,$28   ;85C735|        |      ;
                       db $76,$28,$76,$28,$75,$28,$75,$28   ;85C73D|        |      ;
                       db $75,$28                           ;85C745|        |      ;
 
       CODE_FL_85C747:
                       LDA.L $7E64B9                        ;85C747|AFB9647E|7E64B9;
                       BEQ +                                ;85C74B|F007    |85C754;
                       DEC A                                ;85C74D|3A      |      ;
                       STA.L $7E64B9                        ;85C74E|8FB9647E|7E64B9;
                       BNE ++                               ;85C752|D02D    |85C781;
 
                     + LDA.W #$8100                         ;85C754|A90081  |      ;
                       STA.B $D6                            ;85C757|85D6    |0000D6;
                       LDA.W #$8000                         ;85C759|A90080  |      ;
                       STA.B $D5                            ;85C75C|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85C75E|A9FFF1  |      ;
                       STA.B $D8                            ;85C761|85D8    |0000D8;
                       JSR.W CODE_FN_85C998                 ;85C763|2098C9  |85C998;
                       LDA.W #$0020                         ;85C766|A92000  |      ;
                       STA.B $CF                            ;85C769|85CF    |0000CF;
                       LDA.L $7E64C3                        ;85C76B|AFC3647E|7E64C3;
                       STA.B $DA                            ;85C76F|85DA    |0000DA;
                       LDA.L $7E64C7                        ;85C771|AFC7647E|7E64C7;
                       STA.B $D3                            ;85C775|85D3    |0000D3;
                       LDA.L $7E64B9                        ;85C777|AFB9647E|7E64B9;
                       BNE ++                               ;85C77B|D004    |85C781;
                       JSL.L CODE_FL_80BC55                 ;85C77D|2255BC80|80BC55;
 
                    ++ RTL                                  ;85C781|6B      |      ;
 
       CODE_FL_85C782:
                       LDA.L $7E64BB                        ;85C782|AFBB647E|7E64BB;
                       BEQ +                                ;85C786|F007    |85C78F;
                       DEC A                                ;85C788|3A      |      ;
                       STA.L $7E64BB                        ;85C789|8FBB647E|7E64BB;
                       BNE ++                               ;85C78D|D02D    |85C7BC;
 
                     + LDA.W #$8100                         ;85C78F|A90081  |      ;
                       STA.B $D6                            ;85C792|85D6    |0000D6;
                       LDA.W #$8000                         ;85C794|A90080  |      ;
                       STA.B $D5                            ;85C797|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85C799|A9FFF1  |      ;
                       STA.B $D8                            ;85C79C|85D8    |0000D8;
                       JSR.W CODE_FN_85CA11                 ;85C79E|2011CA  |85CA11;
                       LDA.W #$0050                         ;85C7A1|A95000  |      ;
                       STA.B $CF                            ;85C7A4|85CF    |0000CF;
                       LDA.L $7E64CF                        ;85C7A6|AFCF647E|7E64CF;
                       STA.B $DA                            ;85C7AA|85DA    |0000DA;
                       LDA.L $7E64D3                        ;85C7AC|AFD3647E|7E64D3;
                       STA.B $D3                            ;85C7B0|85D3    |0000D3;
                       LDA.L $7E64BB                        ;85C7B2|AFBB647E|7E64BB;
                       BNE ++                               ;85C7B6|D004    |85C7BC;
                       JSL.L CODE_FL_80BC55                 ;85C7B8|2255BC80|80BC55;
 
                    ++ RTL                                  ;85C7BC|6B      |      ;
 
       CODE_FL_85C7BD:
                       LDA.L $7E64BD                        ;85C7BD|AFBD647E|7E64BD;
                       BEQ +                                ;85C7C1|F007    |85C7CA;
                       DEC A                                ;85C7C3|3A      |      ;
                       STA.L $7E64BD                        ;85C7C4|8FBD647E|7E64BD;
                       BNE ++                               ;85C7C8|D02D    |85C7F7;
 
                     + LDA.W #$8100                         ;85C7CA|A90081  |      ;
                       STA.B $D6                            ;85C7CD|85D6    |0000D6;
                       LDA.W #$8000                         ;85C7CF|A90080  |      ;
                       STA.B $D5                            ;85C7D2|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85C7D4|A9FFF1  |      ;
                       STA.B $D8                            ;85C7D7|85D8    |0000D8;
                       JSR.W CODE_FN_85CA8A                 ;85C7D9|208ACA  |85CA8A;
                       LDA.W #$0098                         ;85C7DC|A99800  |      ;
                       STA.B $CF                            ;85C7DF|85CF    |0000CF;
                       LDA.L $7E64DB                        ;85C7E1|AFDB647E|7E64DB;
                       STA.B $DA                            ;85C7E5|85DA    |0000DA;
                       LDA.L $7E64DF                        ;85C7E7|AFDF647E|7E64DF;
                       STA.B $D3                            ;85C7EB|85D3    |0000D3;
                       LDA.L $7E64BD                        ;85C7ED|AFBD647E|7E64BD;
                       BNE ++                               ;85C7F1|D004    |85C7F7;
                       JSL.L CODE_FL_80BC55                 ;85C7F3|2255BC80|80BC55;
 
                    ++ RTL                                  ;85C7F7|6B      |      ;
 
       CODE_FL_85C7F8:
                       LDA.L $7E64BF                        ;85C7F8|AFBF647E|7E64BF;
                       BEQ +                                ;85C7FC|F007    |85C805;
                       DEC A                                ;85C7FE|3A      |      ;
                       STA.L $7E64BF                        ;85C7FF|8FBF647E|7E64BF;
                       BNE ++                               ;85C803|D02D    |85C832;
 
                     + LDA.W #$8100                         ;85C805|A90081  |      ;
                       STA.B $D6                            ;85C808|85D6    |0000D6;
                       LDA.W #$8000                         ;85C80A|A90080  |      ;
                       STA.B $D5                            ;85C80D|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85C80F|A9FFF1  |      ;
                       STA.B $D8                            ;85C812|85D8    |0000D8;
                       JSR.W CODE_FN_85CB03                 ;85C814|2003CB  |85CB03;
                       LDA.W #$00D0                         ;85C817|A9D000  |      ;
                       STA.B $CF                            ;85C81A|85CF    |0000CF;
                       LDA.L $7E64E7                        ;85C81C|AFE7647E|7E64E7;
                       STA.B $DA                            ;85C820|85DA    |0000DA;
                       LDA.L $7E64EB                        ;85C822|AFEB647E|7E64EB;
                       STA.B $D3                            ;85C826|85D3    |0000D3;
                       LDA.L $7E64BF                        ;85C828|AFBF647E|7E64BF;
                       BNE ++                               ;85C82C|D004    |85C832;
                       JSL.L CODE_FL_80BC55                 ;85C82E|2255BC80|80BC55;
 
                    ++ RTL                                  ;85C832|6B      |      ;
 
       CODE_FL_85C833:
                       LDA.L $7E64C1                        ;85C833|AFC1647E|7E64C1;
                       BEQ +                                ;85C837|F007    |85C840;
                       DEC A                                ;85C839|3A      |      ;
                       STA.L $7E64C1                        ;85C83A|8FC1647E|7E64C1;
                       BNE ++                               ;85C83E|D044    |85C884;
 
                     + LDA.W #$8100                         ;85C840|A90081  |      ;
                       STA.B $D6                            ;85C843|85D6    |0000D6;
                       LDA.W #$8000                         ;85C845|A90080  |      ;
                       STA.B $D5                            ;85C848|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85C84A|A9FFF1  |      ;
                       STA.B $D8                            ;85C84D|85D8    |0000D8;
                       JSR.W CODE_FN_85CD43                 ;85C84F|2043CD  |85CD43;
                       LDA.L $7E64F3                        ;85C852|AFF3647E|7E64F3;
                       STA.B $DA                            ;85C856|85DA    |0000DA;
                       LDA.L $7E64F9                        ;85C858|AFF9647E|7E64F9;
                       STA.B $D3                            ;85C85C|85D3    |0000D3;
                       CMP.W #$005E                         ;85C85E|C95E00  |      ;
                       BEQ +                                ;85C861|F00C    |85C86F;
                       CMP.W #$005F                         ;85C863|C95F00  |      ;
                       BEQ +                                ;85C866|F007    |85C86F;
                       CMP.W #$0061                         ;85C868|C96100  |      ;
                       BEQ +                                ;85C86B|F002    |85C86F;
                       BRA +++                              ;85C86D|8008    |85C877;
 
                     + LDA.L $7E64F7                        ;85C86F|AFF7647E|7E64F7;
                       TAY                                  ;85C873|A8      |      ;
                       JSR.W CODE_FN_85C885                 ;85C874|2085C8  |85C885;
 
                   +++ LDA.L $7E64C1                        ;85C877|AFC1647E|7E64C1;
                       BNE ++                               ;85C87B|D007    |85C884;
                       JSL.L CODE_FL_80BC55                 ;85C87D|2255BC80|80BC55;
                       JSR.W CODE_FN_85C940                 ;85C881|2040C9  |85C940;
 
                    ++ RTL                                  ;85C884|6B      |      ;
 
       CODE_FN_85C885:
                       LDA.L $7E6505                        ;85C885|AF05657E|7E6505;
                       BEQ +                                ;85C889|F045    |85C8D0;
                       DEC A                                ;85C88B|3A      |      ;
                       STA.L $7E6505                        ;85C88C|8F05657E|7E6505;
                       BEQ ++                               ;85C890|F003    |85C895;
                       JMP.W CODE_JP_85C93F                 ;85C892|4C3FC9  |85C93F;
 
                    ++ PHX                                  ;85C895|DA      |      ;
                       PHY                                  ;85C896|5A      |      ;
                       LDA.W #$0008                         ;85C897|A90800  |      ;
                       STA.B $00                            ;85C89A|8500    |000000;
                       LDX.W #$0000                         ;85C89C|A20000  |      ;
                       STX.B $02                            ;85C89F|8602    |000002;
                       STX.B $04                            ;85C8A1|8604    |000004;
 
                     - LDY.W #$001A                         ;85C8A3|A01A00  |      ;
 
                    -- LDX.B $02                            ;85C8A6|A602    |000002;
                       LDA.L $7F5D00,X                      ;85C8A8|BF005D7F|7F5D00;
                       LDX.B $04                            ;85C8AC|A604    |000004;
                       STA.L $7E2A88,X                      ;85C8AE|9F882A7E|7E2A88;
                       LDX.B $02                            ;85C8B2|A602    |000002;
                       INX                                  ;85C8B4|E8      |      ;
                       INX                                  ;85C8B5|E8      |      ;
                       STX.B $02                            ;85C8B6|8602    |000002;
                       LDX.B $04                            ;85C8B8|A604    |000004;
                       INX                                  ;85C8BA|E8      |      ;
                       INX                                  ;85C8BB|E8      |      ;
                       STX.B $04                            ;85C8BC|8604    |000004;
                       DEY                                  ;85C8BE|88      |      ;
                       DEY                                  ;85C8BF|88      |      ;
                       BNE --                               ;85C8C0|D0E4    |85C8A6;
                       LDA.B $04                            ;85C8C2|A504    |000004;
                       CLC                                  ;85C8C4|18      |      ;
                       ADC.W #$0026                         ;85C8C5|692600  |      ;
                       STA.B $04                            ;85C8C8|8504    |000004;
                       DEC.B $00                            ;85C8CA|C600    |000000;
                       BNE -                                ;85C8CC|D0D5    |85C8A3;
                       PLY                                  ;85C8CE|7A      |      ;
                       PLX                                  ;85C8CF|FA      |      ;
 
                     + CPY.W #$0060                         ;85C8D0|C06000  |      ;
                       BCC CODE_JP_85C93F                   ;85C8D3|906A    |85C93F;
                       CPY.W #$0070                         ;85C8D5|C07000  |      ;
                       BCS CODE_JP_85C93F                   ;85C8D8|B065    |85C93F;
                       LDA.L $7E6505                        ;85C8DA|AF05657E|7E6505;
                       BNE CODE_JP_85C93F                   ;85C8DE|D05F    |85C93F;
                       LDA.L $7E6501                        ;85C8E0|AF01657E|7E6501;
                       BNE CODE_JP_85C93F                   ;85C8E4|D059    |85C93F;
                       LDA.W #$0008                         ;85C8E6|A90800  |      ;
                       STA.B $00                            ;85C8E9|8500    |000000;
                       LDX.W #$0000                         ;85C8EB|A20000  |      ;
                       STX.B $02                            ;85C8EE|8602    |000002;
                       STX.B $04                            ;85C8F0|8604    |000004;
 
                     - LDY.W #$001A                         ;85C8F2|A01A00  |      ;
 
                    -- LDX.B $02                            ;85C8F5|A602    |000002;
                       LDA.L $7F7D00,X                      ;85C8F7|BF007D7F|7F7D00;
                       LDX.B $04                            ;85C8FB|A604    |000004;
                       STA.L $7E2A88,X                      ;85C8FD|9F882A7E|7E2A88;
                       LDX.B $02                            ;85C901|A602    |000002;
                       INX                                  ;85C903|E8      |      ;
                       INX                                  ;85C904|E8      |      ;
                       STX.B $02                            ;85C905|8602    |000002;
                       LDX.B $04                            ;85C907|A604    |000004;
                       INX                                  ;85C909|E8      |      ;
                       INX                                  ;85C90A|E8      |      ;
                       STX.B $04                            ;85C90B|8604    |000004;
                       DEY                                  ;85C90D|88      |      ;
                       DEY                                  ;85C90E|88      |      ;
                       BNE --                               ;85C90F|D0E4    |85C8F5;
                       LDA.B $04                            ;85C911|A504    |000004;
                       CLC                                  ;85C913|18      |      ;
                       ADC.W #$0026                         ;85C914|692600  |      ;
                       STA.B $04                            ;85C917|8504    |000004;
                       DEC.B $00                            ;85C919|C600    |000000;
                       BNE -                                ;85C91B|D0D5    |85C8F2;
                       LDA.W #$0000                         ;85C91D|A90000  |      ;
                       STA.L $7E64FB                        ;85C920|8FFB647E|7E64FB;
                       LDA.W #$0010                         ;85C924|A91000  |      ;
                       STA.L $7E6505                        ;85C927|8F05657E|7E6505;
                       LDA.W #$0010                         ;85C92B|A91000  |      ;
                       STA.L $7E650B                        ;85C92E|8F0B657E|7E650B;
                       LDA.W #$0001                         ;85C932|A90100  |      ;
                       STA.L $7E6501                        ;85C935|8F01657E|7E6501;
                       LDA.W #$0021                         ;85C939|A92100  |      ;
                       STA.W $198A                          ;85C93C|8D8A19  |87198A;
 
       CODE_JP_85C93F:
                       RTS                                  ;85C93F|60      |      ;
 
       CODE_FN_85C940:
                       LDA.L $7E650B                        ;85C940|AF0B657E|7E650B;
                       BEQ +                                ;85C944|F043    |85C989;
                       DEC A                                ;85C946|3A      |      ;
                       STA.L $7E650B                        ;85C947|8F0B657E|7E650B;
                       LDA.W #$8100                         ;85C94B|A90081  |      ;
                       STA.B $D6                            ;85C94E|85D6    |0000D6;
                       LDA.W #$8000                         ;85C950|A90080  |      ;
                       STA.B $D5                            ;85C953|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85C955|A9FFF1  |      ;
                       STA.B $D8                            ;85C958|85D8    |0000D8;
                       LDA.W #$0067                         ;85C95A|A96700  |      ;
                       STA.B $D3                            ;85C95D|85D3    |0000D3;
                       LDA.L $7E6507                        ;85C95F|AF07657E|7E6507;
                       CMP.W #$0079                         ;85C963|C97900  |      ;
                       BEQ ++                               ;85C966|F001    |85C969;
                       INC A                                ;85C968|1A      |      ;
 
                    ++ STA.L $7E6507                        ;85C969|8F07657E|7E6507;
                       STA.B $CF                            ;85C96D|85CF    |0000CF;
                       LDA.L $7E6509                        ;85C96F|AF09657E|7E6509;
                       CMP.W #$004E                         ;85C973|C94E00  |      ;
                       BEQ ++                               ;85C976|F001    |85C979;
                       DEC A                                ;85C978|3A      |      ;
 
                    ++ STA.L $7E6509                        ;85C979|8F09657E|7E6509;
                       STA.B $D1                            ;85C97D|85D1    |0000D1;
                       LDA.W #$0200                         ;85C97F|A90002  |      ;
                       STA.B $DA                            ;85C982|85DA    |0000DA;
                       JSL.L CODE_FL_80BC55                 ;85C984|2255BC80|80BC55;
                       RTS                                  ;85C988|60      |      ;
 
                     + LDA.W #$0070                         ;85C989|A97000  |      ;
                       STA.L $7E6507                        ;85C98C|8F07657E|7E6507;
                       LDA.W #$0058                         ;85C990|A95800  |      ;
                       STA.L $7E6509                        ;85C993|8F09657E|7E6509;
                       RTS                                  ;85C997|60      |      ;
 
       CODE_FN_85C998:
                       PHB                                  ;85C998|8B      |      ;
                       PHK                                  ;85C999|4B      |      ;
                       PLB                                  ;85C99A|AB      |      ;
                       LDA.L $7E64C5                        ;85C99B|AFC5647E|7E64C5;
                       CMP.L $7E64CD                        ;85C99F|CFCD647E|7E64CD;
                       BCC CODE_85C9AA                      ;85C9A3|9005    |85C9AA;
                       JSR.W CODE_FN_85C9DF                 ;85C9A5|20DFC9  |85C9DF;
                       PLB                                  ;85C9A8|AB      |      ;
                       RTS                                  ;85C9A9|60      |      ;
 
          CODE_85C9AA:
                       LDA.L $7E64C9                        ;85C9AA|AFC9647E|7E64C9;
                       TAX                                  ;85C9AE|AA      |      ;
                       LDA.W DATA8_85E462,X                 ;85C9AF|BD62E4  |85E462;
                       AND.W #$00FF                         ;85C9B2|29FF00  |      ;
                       CMP.W #$00FF                         ;85C9B5|C9FF00  |      ;
                       BNE +                                ;85C9B8|D009    |85C9C3;
                       LDA.W #$0000                         ;85C9BA|A90000  |      ;
                       STA.L $7E64C9                        ;85C9BD|8FC9647E|7E64C9;
                       BRA CODE_85C9AA                      ;85C9C1|80E7    |85C9AA;
 
 
                     + STA.B $00                            ;85C9C3|8500    |000000;
                       STA.L $7E64C5                        ;85C9C5|8FC5647E|7E64C5;
                       LDA.W #$0000                         ;85C9C9|A90000  |      ;
                       CLC                                  ;85C9CC|18      |      ;
                       ADC.B $00                            ;85C9CD|6500    |000000;
                       AND.W #$00FF                         ;85C9CF|29FF00  |      ;
                       STA.B $D1                            ;85C9D2|85D1    |0000D1;
                       LDA.L $7E64C9                        ;85C9D4|AFC9647E|7E64C9;
                       INC A                                ;85C9D8|1A      |      ;
                       STA.L $7E64C9                        ;85C9D9|8FC9647E|7E64C9;
                       PLB                                  ;85C9DD|AB      |      ;
                       RTS                                  ;85C9DE|60      |      ;
 
       CODE_FN_85C9DF:
                       LDA.L $7E64CB                        ;85C9DF|AFCB647E|7E64CB;
                       TAX                                  ;85C9E3|AA      |      ;
                       LDA.W DATA8_85E494,X                 ;85C9E4|BD94E4  |85E494;
                       AND.W #$00FF                         ;85C9E7|29FF00  |      ;
                       CMP.W #$0080                         ;85C9EA|C98000  |      ;
                       BNE +                                ;85C9ED|D00A    |85C9F9;
                       LDA.W #$0000                         ;85C9EF|A90000  |      ;
                       STA.B $D1                            ;85C9F2|85D1    |0000D1;
                       JSL.L CODE_FL_85CBEB                 ;85C9F4|22EBCB85|85CBEB;
                       RTS                                  ;85C9F8|60      |      ;
 
                     + STA.B $00                            ;85C9F9|8500    |000000;
                       LDA.L $7E64C5                        ;85C9FB|AFC5647E|7E64C5;
                       CLC                                  ;85C9FF|18      |      ;
                       ADC.B $00                            ;85CA00|6500    |000000;
                       AND.W #$00FF                         ;85CA02|29FF00  |      ;
                       STA.B $D1                            ;85CA05|85D1    |0000D1;
                       LDA.L $7E64CB                        ;85CA07|AFCB647E|7E64CB;
                       INC A                                ;85CA0B|1A      |      ;
                       STA.L $7E64CB                        ;85CA0C|8FCB647E|7E64CB;
                       RTS                                  ;85CA10|60      |      ;
 
       CODE_FN_85CA11:
                       PHB                                  ;85CA11|8B      |      ;
                       PHK                                  ;85CA12|4B      |      ;
                       PLB                                  ;85CA13|AB      |      ;
                       LDA.L $7E64D1                        ;85CA14|AFD1647E|7E64D1;
                       CMP.L $7E64D9                        ;85CA18|CFD9647E|7E64D9;
                       BCC CODE_85CA23                      ;85CA1C|9005    |85CA23;
                       JSR.W CODE_FN_85CA58                 ;85CA1E|2058CA  |85CA58;
                       PLB                                  ;85CA21|AB      |      ;
                       RTS                                  ;85CA22|60      |      ;
 
          CODE_85CA23:
                       LDA.L $7E64D5                        ;85CA23|AFD5647E|7E64D5;
                       TAX                                  ;85CA27|AA      |      ;
                       LDA.W DATA8_85E462,X                 ;85CA28|BD62E4  |85E462;
                       AND.W #$00FF                         ;85CA2B|29FF00  |      ;
                       CMP.W #$00FF                         ;85CA2E|C9FF00  |      ;
                       BNE +                                ;85CA31|D009    |85CA3C;
                       LDA.W #$0000                         ;85CA33|A90000  |      ;
                       STA.L $7E64D5                        ;85CA36|8FD5647E|7E64D5;
                       BRA CODE_85CA23                      ;85CA3A|80E7    |85CA23;
 
 
                     + STA.B $00                            ;85CA3C|8500    |000000;
                       STA.L $7E64D1                        ;85CA3E|8FD1647E|7E64D1;
                       LDA.W #$0000                         ;85CA42|A90000  |      ;
                       CLC                                  ;85CA45|18      |      ;
                       ADC.B $00                            ;85CA46|6500    |000000;
                       AND.W #$00FF                         ;85CA48|29FF00  |      ;
                       STA.B $D1                            ;85CA4B|85D1    |0000D1;
                       LDA.L $7E64D5                        ;85CA4D|AFD5647E|7E64D5;
                       INC A                                ;85CA51|1A      |      ;
                       STA.L $7E64D5                        ;85CA52|8FD5647E|7E64D5;
                       PLB                                  ;85CA56|AB      |      ;
                       RTS                                  ;85CA57|60      |      ;
 
       CODE_FN_85CA58:
                       LDA.L $7E64D7                        ;85CA58|AFD7647E|7E64D7;
                       TAX                                  ;85CA5C|AA      |      ;
                       LDA.W DATA8_85E494,X                 ;85CA5D|BD94E4  |85E494;
                       AND.W #$00FF                         ;85CA60|29FF00  |      ;
                       CMP.W #$0080                         ;85CA63|C98000  |      ;
                       BNE +                                ;85CA66|D00A    |85CA72;
                       LDA.W #$0000                         ;85CA68|A90000  |      ;
                       STA.B $D1                            ;85CA6B|85D1    |0000D1;
                       JSL.L CODE_FL_85CC23                 ;85CA6D|2223CC85|85CC23;
                       RTS                                  ;85CA71|60      |      ;
 
                     + STA.B $00                            ;85CA72|8500    |000000;
                       LDA.L $7E64D1                        ;85CA74|AFD1647E|7E64D1;
                       CLC                                  ;85CA78|18      |      ;
                       ADC.B $00                            ;85CA79|6500    |000000;
                       AND.W #$00FF                         ;85CA7B|29FF00  |      ;
                       STA.B $D1                            ;85CA7E|85D1    |0000D1;
                       LDA.L $7E64D7                        ;85CA80|AFD7647E|7E64D7;
                       INC A                                ;85CA84|1A      |      ;
                       STA.L $7E64D7                        ;85CA85|8FD7647E|7E64D7;
                       RTS                                  ;85CA89|60      |      ;
 
       CODE_FN_85CA8A:
                       PHB                                  ;85CA8A|8B      |      ;
                       PHK                                  ;85CA8B|4B      |      ;
                       PLB                                  ;85CA8C|AB      |      ;
                       LDA.L $7E64DD                        ;85CA8D|AFDD647E|7E64DD;
                       CMP.L $7E64E5                        ;85CA91|CFE5647E|7E64E5;
                       BCC CODE_85CA9C                      ;85CA95|9005    |85CA9C;
                       JSR.W CODE_FN_85CAD1                 ;85CA97|20D1CA  |85CAD1;
                       PLB                                  ;85CA9A|AB      |      ;
                       RTS                                  ;85CA9B|60      |      ;
 
          CODE_85CA9C:
                       LDA.L $7E64E1                        ;85CA9C|AFE1647E|7E64E1;
                       TAX                                  ;85CAA0|AA      |      ;
                       LDA.W DATA8_85E462,X                 ;85CAA1|BD62E4  |85E462;
                       AND.W #$00FF                         ;85CAA4|29FF00  |      ;
                       CMP.W #$00FF                         ;85CAA7|C9FF00  |      ;
                       BNE +                                ;85CAAA|D009    |85CAB5;
                       LDA.W #$0000                         ;85CAAC|A90000  |      ;
                       STA.L $7E64E1                        ;85CAAF|8FE1647E|7E64E1;
                       BRA CODE_85CA9C                      ;85CAB3|80E7    |85CA9C;
 
 
                     + STA.B $00                            ;85CAB5|8500    |000000;
                       STA.L $7E64DD                        ;85CAB7|8FDD647E|7E64DD;
                       LDA.W #$0000                         ;85CABB|A90000  |      ;
                       CLC                                  ;85CABE|18      |      ;
                       ADC.B $00                            ;85CABF|6500    |000000;
                       AND.W #$00FF                         ;85CAC1|29FF00  |      ;
                       STA.B $D1                            ;85CAC4|85D1    |0000D1;
                       LDA.L $7E64E1                        ;85CAC6|AFE1647E|7E64E1;
                       INC A                                ;85CACA|1A      |      ;
                       STA.L $7E64E1                        ;85CACB|8FE1647E|7E64E1;
                       PLB                                  ;85CACF|AB      |      ;
                       RTS                                  ;85CAD0|60      |      ;
 
       CODE_FN_85CAD1:
                       LDA.L $7E64E3                        ;85CAD1|AFE3647E|7E64E3;
                       TAX                                  ;85CAD5|AA      |      ;
                       LDA.W DATA8_85E494,X                 ;85CAD6|BD94E4  |85E494;
                       AND.W #$00FF                         ;85CAD9|29FF00  |      ;
                       CMP.W #$0080                         ;85CADC|C98000  |      ;
                       BNE +                                ;85CADF|D00A    |85CAEB;
                       LDA.W #$0000                         ;85CAE1|A90000  |      ;
                       STA.B $D1                            ;85CAE4|85D1    |0000D1;
                       JSL.L CODE_FL_85CC5B                 ;85CAE6|225BCC85|85CC5B;
                       RTS                                  ;85CAEA|60      |      ;
 
                     + STA.B $00                            ;85CAEB|8500    |000000;
                       LDA.L $7E64DD                        ;85CAED|AFDD647E|7E64DD;
                       CLC                                  ;85CAF1|18      |      ;
                       ADC.B $00                            ;85CAF2|6500    |000000;
                       AND.W #$00FF                         ;85CAF4|29FF00  |      ;
                       STA.B $D1                            ;85CAF7|85D1    |0000D1;
                       LDA.L $7E64E3                        ;85CAF9|AFE3647E|7E64E3;
                       INC A                                ;85CAFD|1A      |      ;
                       STA.L $7E64E3                        ;85CAFE|8FE3647E|7E64E3;
                       RTS                                  ;85CB02|60      |      ;
 
       CODE_FN_85CB03:
                       PHB                                  ;85CB03|8B      |      ;
                       PHK                                  ;85CB04|4B      |      ;
                       PLB                                  ;85CB05|AB      |      ;
                       LDA.L $7E64E9                        ;85CB06|AFE9647E|7E64E9;
                       CMP.L $7E64F1                        ;85CB0A|CFF1647E|7E64F1;
                       BCC CODE_85CB15                      ;85CB0E|9005    |85CB15;
                       JSR.W CODE_FN_85CB4A                 ;85CB10|204ACB  |85CB4A;
                       PLB                                  ;85CB13|AB      |      ;
                       RTS                                  ;85CB14|60      |      ;
 
          CODE_85CB15:
                       LDA.L $7E64ED                        ;85CB15|AFED647E|7E64ED;
                       TAX                                  ;85CB19|AA      |      ;
                       LDA.W DATA8_85E462,X                 ;85CB1A|BD62E4  |85E462;
                       AND.W #$00FF                         ;85CB1D|29FF00  |      ;
                       CMP.W #$00FF                         ;85CB20|C9FF00  |      ;
                       BNE +                                ;85CB23|D009    |85CB2E;
                       LDA.W #$0000                         ;85CB25|A90000  |      ;
                       STA.L $7E64ED                        ;85CB28|8FED647E|7E64ED;
                       BRA CODE_85CB15                      ;85CB2C|80E7    |85CB15;
 
 
                     + STA.B $00                            ;85CB2E|8500    |000000;
                       STA.L $7E64E9                        ;85CB30|8FE9647E|7E64E9;
                       LDA.W #$0000                         ;85CB34|A90000  |      ;
                       CLC                                  ;85CB37|18      |      ;
                       ADC.B $00                            ;85CB38|6500    |000000;
                       AND.W #$00FF                         ;85CB3A|29FF00  |      ;
                       STA.B $D1                            ;85CB3D|85D1    |0000D1;
                       LDA.L $7E64ED                        ;85CB3F|AFED647E|7E64ED;
                       INC A                                ;85CB43|1A      |      ;
                       STA.L $7E64ED                        ;85CB44|8FED647E|7E64ED;
                       PLB                                  ;85CB48|AB      |      ;
                       RTS                                  ;85CB49|60      |      ;
 
       CODE_FN_85CB4A:
                       LDA.L $7E64EF                        ;85CB4A|AFEF647E|7E64EF;
                       TAX                                  ;85CB4E|AA      |      ;
                       LDA.W DATA8_85E494,X                 ;85CB4F|BD94E4  |85E494;
                       AND.W #$00FF                         ;85CB52|29FF00  |      ;
                       CMP.W #$0080                         ;85CB55|C98000  |      ;
                       BNE +                                ;85CB58|D00A    |85CB64;
                       LDA.W #$0000                         ;85CB5A|A90000  |      ;
                       STA.B $D1                            ;85CB5D|85D1    |0000D1;
                       JSL.L CODE_FL_85CC93                 ;85CB5F|2293CC85|85CC93;
                       RTS                                  ;85CB63|60      |      ;
 
                     + STA.B $00                            ;85CB64|8500    |000000;
                       LDA.L $7E64E9                        ;85CB66|AFE9647E|7E64E9;
                       CLC                                  ;85CB6A|18      |      ;
                       ADC.B $00                            ;85CB6B|6500    |000000;
                       AND.W #$00FF                         ;85CB6D|29FF00  |      ;
                       STA.B $D1                            ;85CB70|85D1    |0000D1;
                       LDA.L $7E64EF                        ;85CB72|AFEF647E|7E64EF;
                       INC A                                ;85CB76|1A      |      ;
                       STA.L $7E64EF                        ;85CB77|8FEF647E|7E64EF;
                       RTS                                  ;85CB7B|60      |      ;
 
       CODE_FN_85CB7C:
                       LDA.W #$00FF                         ;85CB7C|A9FF00  |      ;
                       STA.W $036E                          ;85CB7F|8D6E03  |85036E;
 
                     - JSL.L CODE_FL_8481CD                 ;85CB82|22CD8184|8481CD;
                       AND.W #$000F                         ;85CB86|290F00  |      ;
                       CMP.W #$0006                         ;85CB89|C90600  |      ;
                       BCS -                                ;85CB8C|B0F4    |85CB82;
                       CMP.W #$0000                         ;85CB8E|C90000  |      ;
                       BNE +                                ;85CB91|D00A    |85CB9D;
                       LDX.W #$0A00                         ;85CB93|A2000A  |      ;
                       LDY.W #$0001                         ;85CB96|A00100  |      ;
                       LDA.W #$0061                         ;85CB99|A96100  |      ;
                       RTS                                  ;85CB9C|60      |      ;
 
                     + CMP.W #$0001                         ;85CB9D|C90100  |      ;
                       BNE +                                ;85CBA0|D00A    |85CBAC;
                       LDX.W #$0A00                         ;85CBA2|A2000A  |      ;
                       LDY.W #$0001                         ;85CBA5|A00100  |      ;
                       LDA.W #$0066                         ;85CBA8|A96600  |      ;
                       RTS                                  ;85CBAB|60      |      ;
 
                     + CMP.W #$0002                         ;85CBAC|C90200  |      ;
                       BNE +                                ;85CBAF|D00A    |85CBBB;
                       LDX.W #$0800                         ;85CBB1|A20008  |      ;
                       LDY.W #$0001                         ;85CBB4|A00100  |      ;
                       LDA.W #$0064                         ;85CBB7|A96400  |      ;
                       RTS                                  ;85CBBA|60      |      ;
 
                     + CMP.W #$0003                         ;85CBBB|C90300  |      ;
                       BNE +                                ;85CBBE|D00A    |85CBCA;
                       LDX.W #$0800                         ;85CBC0|A20008  |      ;
                       LDY.W #$0000                         ;85CBC3|A00000  |      ;
                       LDA.W #$005D                         ;85CBC6|A95D00  |      ;
                       RTS                                  ;85CBC9|60      |      ;
 
                     + CMP.W #$0004                         ;85CBCA|C90400  |      ;
                       BNE +                                ;85CBCD|D00A    |85CBD9;
                       LDX.W #$0A00                         ;85CBCF|A2000A  |      ;
                       LDY.W #$0000                         ;85CBD2|A00000  |      ;
                       LDA.W #$005F                         ;85CBD5|A95F00  |      ;
                       RTS                                  ;85CBD8|60      |      ;
 
                     + CMP.W #$0005                         ;85CBD9|C90500  |      ;
                       BNE +                                ;85CBDC|D00A    |85CBE8;
                       LDX.W #$0800                         ;85CBDE|A20008  |      ;
                       LDY.W #$0000                         ;85CBE1|A00000  |      ;
                       LDA.W #$005C                         ;85CBE4|A95C00  |      ;
                       RTS                                  ;85CBE7|60      |      ;
 
                     + BRA $FE                              ;85CBE8|80FE    |85CBE8;
 
                       RTS                                  ;85CBEA|60      |      ;
 
 
       CODE_FL_85CBEB:
                       JSR.W CODE_FN_85CD1F                 ;85CBEB|201FCD  |85CD1F;
                       STA.L $7E64B9                        ;85CBEE|8FB9647E|7E64B9;
                       LDA.W #$0000                         ;85CBF2|A90000  |      ;
                       STA.L $7E64C5                        ;85CBF5|8FC5647E|7E64C5;
                       STA.L $7E64C9                        ;85CBF9|8FC9647E|7E64C9;
                       STA.L $7E64CB                        ;85CBFD|8FCB647E|7E64CB;
                       JSR.W CODE_FN_85CB7C                 ;85CC01|207CCB  |85CB7C;
                       STA.L $7E64C7                        ;85CC04|8FC7647E|7E64C7;
                       TXA                                  ;85CC08|8A      |      ;
                       STA.L $7E64C3                        ;85CC09|8FC3647E|7E64C3;
                       CPY.W #$0000                         ;85CC0D|C00000  |      ;
                       BEQ +                                ;85CC10|F009    |85CC1B;
                       LDA.W #$007F                         ;85CC12|A97F00  |      ;
                       STA.L $7E64CD                        ;85CC15|8FCD647E|7E64CD;
                       BRA ++                               ;85CC19|8007    |85CC22;
 
                     + LDA.W #$0088                         ;85CC1B|A98800  |      ;
                       STA.L $7E64CD                        ;85CC1E|8FCD647E|7E64CD;
 
                    ++ RTL                                  ;85CC22|6B      |      ;
 
       CODE_FL_85CC23:
                       JSR.W CODE_FN_85CD1F                 ;85CC23|201FCD  |85CD1F;
                       STA.L $7E64BB                        ;85CC26|8FBB647E|7E64BB;
                       LDA.W #$0000                         ;85CC2A|A90000  |      ;
                       STA.L $7E64D1                        ;85CC2D|8FD1647E|7E64D1;
                       STA.L $7E64D5                        ;85CC31|8FD5647E|7E64D5;
                       STA.L $7E64D7                        ;85CC35|8FD7647E|7E64D7;
                       JSR.W CODE_FN_85CB7C                 ;85CC39|207CCB  |85CB7C;
                       STA.L $7E64D3                        ;85CC3C|8FD3647E|7E64D3;
                       TXA                                  ;85CC40|8A      |      ;
                       STA.L $7E64CF                        ;85CC41|8FCF647E|7E64CF;
                       CPY.W #$0000                         ;85CC45|C00000  |      ;
                       BEQ +                                ;85CC48|F009    |85CC53;
                       LDA.W #$007F                         ;85CC4A|A97F00  |      ;
                       STA.L $7E64D9                        ;85CC4D|8FD9647E|7E64D9;
                       BRA ++                               ;85CC51|8007    |85CC5A;
 
                     + LDA.W #$008A                         ;85CC53|A98A00  |      ;
                       STA.L $7E64D9                        ;85CC56|8FD9647E|7E64D9;
 
                    ++ RTL                                  ;85CC5A|6B      |      ;
 
       CODE_FL_85CC5B:
                       JSR.W CODE_FN_85CD1F                 ;85CC5B|201FCD  |85CD1F;
                       STA.L $7E64BD                        ;85CC5E|8FBD647E|7E64BD;
                       LDA.W #$0000                         ;85CC62|A90000  |      ;
                       STA.L $7E64DD                        ;85CC65|8FDD647E|7E64DD;
                       STA.L $7E64E1                        ;85CC69|8FE1647E|7E64E1;
                       STA.L $7E64E3                        ;85CC6D|8FE3647E|7E64E3;
                       JSR.W CODE_FN_85CB7C                 ;85CC71|207CCB  |85CB7C;
                       STA.L $7E64DF                        ;85CC74|8FDF647E|7E64DF;
                       TXA                                  ;85CC78|8A      |      ;
                       STA.L $7E64DB                        ;85CC79|8FDB647E|7E64DB;
                       CPY.W #$0000                         ;85CC7D|C00000  |      ;
                       BEQ +                                ;85CC80|F009    |85CC8B;
                       LDA.W #$007F                         ;85CC82|A97F00  |      ;
                       STA.L $7E64E5                        ;85CC85|8FE5647E|7E64E5;
                       BRA ++                               ;85CC89|8007    |85CC92;
 
                     + LDA.W #$008A                         ;85CC8B|A98A00  |      ;
                       STA.L $7E64E5                        ;85CC8E|8FE5647E|7E64E5;
 
                    ++ RTL                                  ;85CC92|6B      |      ;
 
       CODE_FL_85CC93:
                       JSR.W CODE_FN_85CD1F                 ;85CC93|201FCD  |85CD1F;
                       STA.L $7E64BF                        ;85CC96|8FBF647E|7E64BF;
                       LDA.W #$0000                         ;85CC9A|A90000  |      ;
                       STA.L $7E64E9                        ;85CC9D|8FE9647E|7E64E9;
                       STA.L $7E64ED                        ;85CCA1|8FED647E|7E64ED;
                       STA.L $7E64EF                        ;85CCA5|8FEF647E|7E64EF;
                       JSR.W CODE_FN_85CB7C                 ;85CCA9|207CCB  |85CB7C;
                       STA.L $7E64EB                        ;85CCAC|8FEB647E|7E64EB;
                       TXA                                  ;85CCB0|8A      |      ;
                       STA.L $7E64E7                        ;85CCB1|8FE7647E|7E64E7;
                       CPY.W #$0000                         ;85CCB5|C00000  |      ;
                       BEQ +                                ;85CCB8|F009    |85CCC3;
                       LDA.W #$007F                         ;85CCBA|A97F00  |      ;
                       STA.L $7E64F1                        ;85CCBD|8FF1647E|7E64F1;
                       BRA ++                               ;85CCC1|8007    |85CCCA;
 
                     + LDA.W #$008A                         ;85CCC3|A98A00  |      ;
                       STA.L $7E64F1                        ;85CCC6|8FF1647E|7E64F1;
 
                    ++ RTL                                  ;85CCCA|6B      |      ;
 
       CODE_FL_85CCCB:
                       JSR.W CODE_FN_85CD1F                 ;85CCCB|201FCD  |85CD1F;
                       STA.L $7E64C1                        ;85CCCE|8FC1647E|7E64C1;
                       LDA.W #$0068                         ;85CCD2|A96800  |      ;
                       STA.L $7E64F5                        ;85CCD5|8FF5647E|7E64F5;
                       LDA.W #$0000                         ;85CCD9|A90000  |      ;
                       STA.L $7E64F7                        ;85CCDC|8FF7647E|7E64F7;
                       STA.L $7E6501                        ;85CCE0|8F01657E|7E6501;
                       STA.L $7E64FB                        ;85CCE4|8FFB647E|7E64FB;
                       STA.L $7E64FD                        ;85CCE8|8FFD647E|7E64FD;
 
                     - JSR.W CODE_FN_85CB7C                 ;85CCEC|207CCB  |85CB7C;
                       CMP.W #$005D                         ;85CCEF|C95D00  |      ;
                       BEQ +                                ;85CCF2|F00C    |85CD00;
                       CMP.W #$005F                         ;85CCF4|C95F00  |      ;
                       BEQ +                                ;85CCF7|F007    |85CD00;
                       CMP.W #$005C                         ;85CCF9|C95C00  |      ;
                       BEQ +                                ;85CCFC|F002    |85CD00;
                       BRA -                                ;85CCFE|80EC    |85CCEC;
 
                     + STA.L $7E64F9                        ;85CD00|8FF9647E|7E64F9;
                       TXA                                  ;85CD04|8A      |      ;
                       STA.L $7E64F3                        ;85CD05|8FF3647E|7E64F3;
                       CPY.W #$0000                         ;85CD09|C00000  |      ;
                       BEQ +                                ;85CD0C|F009    |85CD17;
                       LDA.W #$007F                         ;85CD0E|A97F00  |      ;
                       STA.L $7E64FF                        ;85CD11|8FFF647E|7E64FF;
                       BRA ++                               ;85CD15|8007    |85CD1E;
 
 
                     + LDA.W #$008A                         ;85CD17|A98A00  |      ;
                       STA.L $7E64FF                        ;85CD1A|8FFF647E|7E64FF;
 
                    ++ RTL                                  ;85CD1E|6B      |      ;
 
       CODE_FN_85CD1F:
                       STA.B $00                            ;85CD1F|8500    |000000;
 
                     - JSL.L CODE_FL_8481CD                 ;85CD21|22CD8184|8481CD;
                       AND.W #$00FF                         ;85CD25|29FF00  |      ;
                       BEQ -                                ;85CD28|F0F7    |85CD21;
                       CMP.W #$0001                         ;85CD2A|C90100  |      ;
                       BCC -                                ;85CD2D|90F2    |85CD21;
                       CMP.W #$0002                         ;85CD2F|C90200  |      ;
                       BCS -                                ;85CD32|B0ED    |85CD21;
                       TAX                                  ;85CD34|AA      |      ;
 
                     - DEX                                  ;85CD35|CA      |      ;
                       BEQ +                                ;85CD36|F00A    |85CD42;
                       LDA.B $00                            ;85CD38|A500    |000000;
                       CLC                                  ;85CD3A|18      |      ;
                       ADC.W #$003C                         ;85CD3B|693C00  |      ;
                       STA.B $00                            ;85CD3E|8500    |000000;
                       BRA -                                ;85CD40|80F3    |85CD35;
 
 
                     + RTS                                  ;85CD42|60      |      ;
 
       CODE_FN_85CD43:
                       PHB                                  ;85CD43|8B      |      ;
                       PHK                                  ;85CD44|4B      |      ;
                       PLB                                  ;85CD45|AB      |      ;
                       LDA.L $7E6501                        ;85CD46|AF01657E|7E6501;
                       ASL A                                ;85CD4A|0A      |      ;
                       TAX                                  ;85CD4B|AA      |      ;
                       JSR.W (PTR16_85CD51,X)               ;85CD4C|FC51CD  |85CD51;
                       PLB                                  ;85CD4F|AB      |      ;
                       RTS                                  ;85CD50|60      |      ;
         PTR16_85CD51:
                       dw CODE_85CD57                       ;85CD51|        |85CD57;
                       dw CODE_85CDD1                       ;85CD53|        |85CDD1;
                       dw CODE_85CE33                       ;85CD55|        |85CE33;
 
          CODE_85CD57:
                       LDA.L $7E64F5                        ;85CD57|AFF5647E|7E64F5;
                       STA.B $CF                            ;85CD5B|85CF    |0000CF;
                       LDA.L $7E64F7                        ;85CD5D|AFF7647E|7E64F7;
                       CMP.L $7E64FF                        ;85CD61|CFFF647E|7E64FF;
                       BCC CODE_85CD6B                      ;85CD65|9004    |85CD6B;
                       JSR.W CODE_FN_85CD9F                 ;85CD67|209FCD  |85CD9F;
                       RTS                                  ;85CD6A|60      |      ;
 
          CODE_85CD6B:
                       LDA.L $7E64FB                        ;85CD6B|AFFB647E|7E64FB;
                       TAX                                  ;85CD6F|AA      |      ;
                       LDA.W DATA8_85E462,X                 ;85CD70|BD62E4  |85E462;
                       AND.W #$00FF                         ;85CD73|29FF00  |      ;
                       CMP.W #$00FF                         ;85CD76|C9FF00  |      ;
                       BNE +                                ;85CD79|D009    |85CD84;
                       LDA.W #$0000                         ;85CD7B|A90000  |      ;
                       STA.L $7E64FB                        ;85CD7E|8FFB647E|7E64FB;
                       BRA CODE_85CD6B                      ;85CD82|80E7    |85CD6B;
 
 
                     + STA.B $00                            ;85CD84|8500    |000000;
                       STA.L $7E64F7                        ;85CD86|8FF7647E|7E64F7;
                       LDA.W #$0000                         ;85CD8A|A90000  |      ;
                       CLC                                  ;85CD8D|18      |      ;
                       ADC.B $00                            ;85CD8E|6500    |000000;
                       AND.W #$00FF                         ;85CD90|29FF00  |      ;
                       STA.B $D1                            ;85CD93|85D1    |0000D1;
                       LDA.L $7E64FB                        ;85CD95|AFFB647E|7E64FB;
                       INC A                                ;85CD99|1A      |      ;
                       STA.L $7E64FB                        ;85CD9A|8FFB647E|7E64FB;
                       RTS                                  ;85CD9E|60      |      ;
 
       CODE_FN_85CD9F:
                       LDA.L $7E64FD                        ;85CD9F|AFFD647E|7E64FD;
                       TAX                                  ;85CDA3|AA      |      ;
                       LDA.W DATA8_85E494,X                 ;85CDA4|BD94E4  |85E494;
                       AND.W #$00FF                         ;85CDA7|29FF00  |      ;
                       CMP.W #$0080                         ;85CDAA|C98000  |      ;
                       BNE +                                ;85CDAD|D00A    |85CDB9;
                       LDA.W #$0000                         ;85CDAF|A90000  |      ;
                       STA.B $D1                            ;85CDB2|85D1    |0000D1;
                       JSL.L CODE_FL_85CCCB                 ;85CDB4|22CBCC85|85CCCB;
                       RTS                                  ;85CDB8|60      |      ;
 
                     + STA.B $00                            ;85CDB9|8500    |000000;
                       LDA.L $7E64F7                        ;85CDBB|AFF7647E|7E64F7;
                       CLC                                  ;85CDBF|18      |      ;
                       ADC.B $00                            ;85CDC0|6500    |000000;
                       AND.W #$00FF                         ;85CDC2|29FF00  |      ;
                       STA.B $D1                            ;85CDC5|85D1    |0000D1;
                       LDA.L $7E64FD                        ;85CDC7|AFFD647E|7E64FD;
                       INC A                                ;85CDCB|1A      |      ;
                       STA.L $7E64FD                        ;85CDCC|8FFD647E|7E64FD;
                       RTS                                  ;85CDD0|60      |      ;
 
          CODE_85CDD1:
                       LDA.L $7E64FB                        ;85CDD1|AFFB647E|7E64FB;
                       TAX                                  ;85CDD5|AA      |      ;
                       LDA.W DATA8_85CEA1,X                 ;85CDD6|BDA1CE  |85CEA1;
                       AND.W #$00FF                         ;85CDD9|29FF00  |      ;
                       CMP.W #$0080                         ;85CDDC|C98000  |      ;
                       BNE +                                ;85CDDF|D02E    |85CE0F;
                       LDA.W #$0002                         ;85CDE1|A90200  |      ;
                       STA.L $7E6501                        ;85CDE4|8F01657E|7E6501;
                       LDA.W #$0000                         ;85CDE8|A90000  |      ;
                       STA.L $7E64FB                        ;85CDEB|8FFB647E|7E64FB;
                       STA.L $7E64FD                        ;85CDEF|8FFD647E|7E64FD;
                       LDA.W CODE_85CEA0,X                  ;85CDF3|BDA0CE  |85CEA0;
                       AND.W #$00FF                         ;85CDF6|29FF00  |      ;
                       STA.B $00                            ;85CDF9|8500    |000000;
                       LDA.L $7E64F5                        ;85CDFB|AFF5647E|7E64F5;
                       STA.B $CF                            ;85CDFF|85CF    |0000CF;
                       LDA.L $7E64F7                        ;85CE01|AFF7647E|7E64F7;
                       CLC                                  ;85CE05|18      |      ;
                       ADC.B $00                            ;85CE06|6500    |000000;
                       STA.L $7E64F7                        ;85CE08|8FF7647E|7E64F7;
                       STA.B $D1                            ;85CE0C|85D1    |0000D1;
                       RTS                                  ;85CE0E|60      |      ;
 
                     + STA.B $00                            ;85CE0F|8500    |000000;
                       LDA.L $7E64F7                        ;85CE11|AFF7647E|7E64F7;
                       CLC                                  ;85CE15|18      |      ;
                       ADC.B $00                            ;85CE16|6500    |000000;
                       AND.W #$00FF                         ;85CE18|29FF00  |      ;
                       STA.B $D1                            ;85CE1B|85D1    |0000D1;
                       LDA.L $7E64F5                        ;85CE1D|AFF5647E|7E64F5;
                       DEC A                                ;85CE21|3A      |      ;
                       DEC A                                ;85CE22|3A      |      ;
                       STA.L $7E64F5                        ;85CE23|8FF5647E|7E64F5;
                       STA.B $CF                            ;85CE27|85CF    |0000CF;
                       LDA.L $7E64FB                        ;85CE29|AFFB647E|7E64FB;
                       INC A                                ;85CE2D|1A      |      ;
                       STA.L $7E64FB                        ;85CE2E|8FFB647E|7E64FB;
                       RTS                                  ;85CE32|60      |      ;
 
          CODE_85CE33:
                       LDA.L $7E64F5                        ;85CE33|AFF5647E|7E64F5;
                       DEC A                                ;85CE37|3A      |      ;
                       DEC A                                ;85CE38|3A      |      ;
                       STA.L $7E64F5                        ;85CE39|8FF5647E|7E64F5;
                       STA.B $CF                            ;85CE3D|85CF    |0000CF;
                       LDA.L $7E64F7                        ;85CE3F|AFF7647E|7E64F7;
                       CMP.W #$008A                         ;85CE43|C98A00  |      ;
                       BCC +                                ;85CE46|9004    |85CE4C;
                       JSR.W CODE_FN_85CE5D                 ;85CE48|205DCE  |85CE5D;
                       RTS                                  ;85CE4B|60      |      ;
 
                     + LDA.L $7E64F7                        ;85CE4C|AFF7647E|7E64F7;
                       INC A                                ;85CE50|1A      |      ;
                       INC A                                ;85CE51|1A      |      ;
                       INC A                                ;85CE52|1A      |      ;
                       INC A                                ;85CE53|1A      |      ;
                       INC A                                ;85CE54|1A      |      ;
                       INC A                                ;85CE55|1A      |      ;
                       STA.L $7E64F7                        ;85CE56|8FF7647E|7E64F7;
                       STA.B $D1                            ;85CE5A|85D1    |0000D1;
                       RTS                                  ;85CE5C|60      |      ;
 
       CODE_FN_85CE5D:
                       LDA.L $7E64FD                        ;85CE5D|AFFD647E|7E64FD;
                       TAX                                  ;85CE61|AA      |      ;
                       LDA.W DATA8_85E494,X                 ;85CE62|BD94E4  |85E494;
                       AND.W #$00FF                         ;85CE65|29FF00  |      ;
                       CMP.W #$0080                         ;85CE68|C98000  |      ;
                       BNE +                                ;85CE6B|D01C    |85CE89;
                       LDA.W #$0000                         ;85CE6D|A90000  |      ;
                       STA.L $7E64F7                        ;85CE70|8FF7647E|7E64F7;
                       STA.L $7E6501                        ;85CE74|8F01657E|7E6501;
                       STA.L $7E64FB                        ;85CE78|8FFB647E|7E64FB;
                       STA.L $7E64FD                        ;85CE7C|8FFD647E|7E64FD;
                       STA.B $D1                            ;85CE80|85D1    |0000D1;
                       STA.B $CF                            ;85CE82|85CF    |0000CF;
                       JSL.L CODE_FL_85CCCB                 ;85CE84|22CBCC85|85CCCB;
                       RTS                                  ;85CE88|60      |      ;
 
                     + STA.B $00                            ;85CE89|8500    |000000;
                       LDA.L $7E64F7                        ;85CE8B|AFF7647E|7E64F7;
                       CLC                                  ;85CE8F|18      |      ;
                       ADC.B $00                            ;85CE90|6500    |000000;
                       AND.W #$00FF                         ;85CE92|29FF00  |      ;
                       STA.B $D1                            ;85CE95|85D1    |0000D1;
                       LDA.L $7E64FD                        ;85CE97|AFFD647E|7E64FD;
                       INC A                                ;85CE9B|1A      |      ;
                       STA.L $7E64FD                        ;85CE9C|8FFD647E|7E64FD;
 
          CODE_85CEA0:
                       RTS                                  ;85CEA0|60      |      ;
 
         DATA8_85CEA1:
                       db $FD,$FA,$F7,$F4,$F2,$EF,$ED,$EB   ;85CEA1|        |      ;
                       db $EA,$E9,$E8,$E8,$E8,$E9,$EA,$EB   ;85CEA9|        |      ;
                       db $ED,$EF,$F2,$F4,$F7,$FA,$FD,$00   ;85CEB1|        |      ;
                       db $03,$06,$09,$0D,$12,$80           ;85CEB9|        |      ;
 
       CODE_FL_85CEBF:
                       LDX.W #$0005                         ;85CEBF|A20500  |      ;
 
                     - LDA.W $04D2                          ;85CEC2|ADD204  |8704D2;
                       BNE +                                ;85CEC5|D00E    |85CED5;
                       SEP #$20                             ;85CEC7|E220    |      ;
                       LDA.L $7F2D00,X                      ;85CEC9|BF002D7F|7F2D00;
                       CMP.B #$F8                           ;85CECD|C9F8    |      ;
                       BCC ++                               ;85CECF|9012    |85CEE3;
                       LDA.B #$F8                           ;85CED1|A9F8    |      ;
                       BRA +++                              ;85CED3|8012    |85CEE7;
 
                     + SEP #$20                             ;85CED5|E220    |      ;
                       LDA.L $7F2D00,X                      ;85CED7|BF002D7F|7F2D00;
                       CMP.B #$68                           ;85CEDB|C968    |      ;
                       BCC ++                               ;85CEDD|9004    |85CEE3;
                       LDA.B #$68                           ;85CEDF|A968    |      ;
                       BRA +++                              ;85CEE1|8004    |85CEE7;
 
                    ++ INC.B $00                            ;85CEE3|E600    |000000;
                       INC A                                ;85CEE5|1A      |      ;
                       INC A                                ;85CEE6|1A      |      ;
 
                   +++ STA.L $7F2D00,X                      ;85CEE7|9F002D7F|7F2D00;
                       REP #$20                             ;85CEEB|C220    |      ;
                       TXA                                  ;85CEED|8A      |      ;
                       CMP.L $7E650D                        ;85CEEE|CF0D657E|7E650D;
                       BEQ +                                ;85CEF2|F008    |85CEFC;
                       TXA                                  ;85CEF4|8A      |      ;
                       CLC                                  ;85CEF5|18      |      ;
                       ADC.W #$0006                         ;85CEF6|690600  |      ;
                       TAX                                  ;85CEF9|AA      |      ;
                       BRA -                                ;85CEFA|80C6    |85CEC2;
 
                     + LDA.L $7E650D                        ;85CEFC|AF0D657E|7E650D;
                       CMP.W #$0245                         ;85CF00|C94502  |      ;
                       BEQ +                                ;85CF03|F008    |85CF0D;
                       CLC                                  ;85CF05|18      |      ;
                       ADC.W #$0006                         ;85CF06|690600  |      ;
                       STA.L $7E650D                        ;85CF09|8F0D657E|7E650D;
 
                     + RTL                                  ;85CF0D|6B      |      ;
 
       CODE_FL_85CF0E:
                       LDX.W #$0007                         ;85CF0E|A20700  |      ;
 
                     - LDA.W $04D2                          ;85CF11|ADD204  |8704D2;
                       BNE +                                ;85CF14|D00E    |85CF24;
                       SEP #$20                             ;85CF16|E220    |      ;
                       LDA.L $7F2D00,X                      ;85CF18|BF002D7F|7F2D00;
                       CMP.B #$99                           ;85CF1C|C999    |      ;
                       BCS ++                               ;85CF1E|B012    |85CF32;
                       LDA.B #$98                           ;85CF20|A998    |      ;
                       BRA +++                              ;85CF22|8012    |85CF36;
 
                     + SEP #$20                             ;85CF24|E220    |      ;
                       LDA.L $7F2D00,X                      ;85CF26|BF002D7F|7F2D00;
                       CMP.B #$09                           ;85CF2A|C909    |      ;
                       BCS ++                               ;85CF2C|B004    |85CF32;
                       LDA.B #$08                           ;85CF2E|A908    |      ;
                       BRA +++                              ;85CF30|8004    |85CF36;
 
                    ++ INC.B $00                            ;85CF32|E600    |000000;
                       DEC A                                ;85CF34|3A      |      ;
                       DEC A                                ;85CF35|3A      |      ;
 
                   +++ STA.L $7F2D00,X                      ;85CF36|9F002D7F|7F2D00;
                       REP #$20                             ;85CF3A|C220    |      ;
                       TXA                                  ;85CF3C|8A      |      ;
                       CMP.L $7E650F                        ;85CF3D|CF0F657E|7E650F;
                       BEQ +                                ;85CF41|F008    |85CF4B;
                       TXA                                  ;85CF43|8A      |      ;
                       CLC                                  ;85CF44|18      |      ;
                       ADC.W #$0006                         ;85CF45|690600  |      ;
                       TAX                                  ;85CF48|AA      |      ;
                       BRA -                                ;85CF49|80C6    |85CF11;
 
                     + LDA.L $7E650F                        ;85CF4B|AF0F657E|7E650F;
                       CMP.W #$0247                         ;85CF4F|C94702  |      ;
                       BEQ +                                ;85CF52|F008    |85CF5C;
                       CLC                                  ;85CF54|18      |      ;
                       ADC.W #$0006                         ;85CF55|690600  |      ;
                       STA.L $7E650F                        ;85CF58|8F0F657E|7E650F;
 
                     + RTL                                  ;85CF5C|6B      |      ;
 
       CODE_FL_85CF5D:
                       PHB                                  ;85CF5D|8B      |      ;
                       PHK                                  ;85CF5E|4B      |      ;
                       PLB                                  ;85CF5F|AB      |      ;
                       SEP #$20                             ;85CF60|E220    |      ;
                       REP #$10                             ;85CF62|C210    |      ;
                       LDX.W #$0000                         ;85CF64|A20000  |      ;
                       LDY.W #$0000                         ;85CF67|A00000  |      ;
                       STZ.B $00                            ;85CF6A|6400    |000000;
                       LDA.B #$17                           ;85CF6C|A917    |      ;
                       STA.L $7F2D00                        ;85CF6E|8F002D7F|7F2D00;
                       LDA.B #$01                           ;85CF72|A901    |      ;
                       STA.L $7F2D01                        ;85CF74|8F012D7F|7F2D01;
                       LDA.B #$00                           ;85CF78|A900    |      ;
                       STA.L $7F2D02                        ;85CF7A|8F022D7F|7F2D02;
 
                     - LDA.W $04D2                          ;85CF7E|ADD204  |8504D2;
                       BEQ +                                ;85CF81|F005    |85CF88;
                       LDA.W DATA8_85CFBC,Y                 ;85CF83|B9BCCF  |85CFBC;
                       BRA ++                               ;85CF86|8003    |85CF8B;
 
                     + LDA.W DATA8_85CFC2,Y                 ;85CF88|B9C2CF  |85CFC2;
 
                    ++ STA.L $7F2D03,X                      ;85CF8B|9F032D7F|7F2D03;
                       INX                                  ;85CF8F|E8      |      ;
                       INY                                  ;85CF90|C8      |      ;
                       CPY.W #$0006                         ;85CF91|C00600  |      ;
                       BNE -                                ;85CF94|D0E8    |85CF7E;
                       LDY.W #$0000                         ;85CF96|A00000  |      ;
                       LDA.B $00                            ;85CF99|A500    |000000;
                       INC A                                ;85CF9B|1A      |      ;
                       STA.B $00                            ;85CF9C|8500    |000000;
                       CMP.B #$61                           ;85CF9E|C961    |      ;
                       BNE -                                ;85CFA0|D0DC    |85CF7E;
                       LDA.B #$01                           ;85CFA2|A901    |      ;
                       STA.L $7F2D00,X                      ;85CFA4|9F002D7F|7F2D00;
                       LDA.B #$08                           ;85CFA8|A908    |      ;
                       STA.L $7F2D01,X                      ;85CFAA|9F012D7F|7F2D01;
                       LDA.B #$00                           ;85CFAE|A900    |      ;
                       STA.L $7F2D02,X                      ;85CFB0|9F022D7F|7F2D02;
                       STA.L $7F2D03,X                      ;85CFB4|9F032D7F|7F2D03;
                       REP #$20                             ;85CFB8|C220    |      ;
                       PLB                                  ;85CFBA|AB      |      ;
                       RTL                                  ;85CFBB|6B      |      ;
 
         DATA8_85CFBC:
                       db $01,$08,$00,$01,$68,$67           ;85CFBC|        |      ;
 
         DATA8_85CFC2:
                       db $01,$98,$90,$01,$F8,$F7           ;85CFC2|        |      ;
 
       CODE_FL_85CFC8:
                       PHB                                  ;85CFC8|8B      |      ;
                       PHK                                  ;85CFC9|4B      |      ;
                       PLB                                  ;85CFCA|AB      |      ;
                       REP #$30                             ;85CFCB|C230    |      ;
                       LDA.L $7E5292                        ;85CFCD|AF92527E|7E5292;
                       BEQ +                                ;85CFD1|F007    |85CFDA;
                       DEC A                                ;85CFD3|3A      |      ;
                       STA.L $7E5292                        ;85CFD4|8F92527E|7E5292;
                       PLB                                  ;85CFD8|AB      |      ;
                       RTL                                  ;85CFD9|6B      |      ;
 
                     + LDA.L $7E5290                        ;85CFDA|AF90527E|7E5290;
                       ASL A                                ;85CFDE|0A      |      ;
                       ASL A                                ;85CFDF|0A      |      ;
                       ASL A                                ;85CFE0|0A      |      ;
                       CLC                                  ;85CFE1|18      |      ;
                       ADC.L $7E5290                        ;85CFE2|6F90527E|7E5290;
                       ADC.L $7E5290                        ;85CFE6|6F90527E|7E5290;
                       TAX                                  ;85CFEA|AA      |      ;
                       LDA.W DATA8_85D021,X                 ;85CFEB|BD21D0  |85D021;
                       STA.L $7E5292                        ;85CFEE|8F92527E|7E5292;
                       LDA.W DATA8_85D023,X                 ;85CFF2|BD23D0  |85D023;
                       STA.L $7E8838                        ;85CFF5|8F38887E|7E8838;
                       LDA.W DATA8_85D025,X                 ;85CFF9|BD25D0  |85D025;
                       STA.L $7E8858                        ;85CFFC|8F58887E|7E8858;
                       LDA.W DATA8_85D027,X                 ;85D000|BD27D0  |85D027;
                       STA.L $7E8878                        ;85D003|8F78887E|7E8878;
                       LDA.W DATA8_85D029,X                 ;85D007|BD29D0  |85D029;
                       STA.L $7E8898                        ;85D00A|8F98887E|7E8898;
                       LDA.L $7E5290                        ;85D00E|AF90527E|7E5290;
                       INC A                                ;85D012|1A      |      ;
                       CMP.W #$0004                         ;85D013|C90400  |      ;
                       BNE +                                ;85D016|D003    |85D01B;
                       LDA.W #$0000                         ;85D018|A90000  |      ;
 
                     + STA.L $7E5290                        ;85D01B|8F90527E|7E5290;
                       PLB                                  ;85D01F|AB      |      ;
                       RTL                                  ;85D020|6B      |      ;
 
         DATA8_85D021:
                       db $14,$00                           ;85D021|        |      ;
 
         DATA8_85D023:
                       db $DF,$7E                           ;85D023|        |      ;
 
         DATA8_85D025:
                       db $FF,$33                           ;85D025|        |      ;
 
         DATA8_85D027:
                       db $F7,$43                           ;85D027|        |      ;
 
         DATA8_85D029:
                       db $ED,$7F,$14,$00,$BF,$7F,$FF,$6B   ;85D029|        |      ;
                       db $FF,$5F,$FB,$7F,$14,$00,$DF,$7E   ;85D031|        |      ;
                       db $FF,$33,$F7,$43,$ED,$7F,$14,$00   ;85D039|        |      ;
                       db $15,$58,$94,$02,$C6,$02,$60,$52   ;85D041|        |      ;
 
       CODE_FL_85D049:
                       PHB                                  ;85D049|8B      |      ;
                       PHK                                  ;85D04A|4B      |      ;
                       PLB                                  ;85D04B|AB      |      ;
                       REP #$30                             ;85D04C|C230    |      ;
                       LDA.W #$000C                         ;85D04E|A90C00  |      ;
                       STA.B $00                            ;85D051|8500    |000000;
                       LDX.W #$0000                         ;85D053|A20000  |      ;
                       STX.B $02                            ;85D056|8602    |000002;
                       STX.B $04                            ;85D058|8604    |000004;
 
                     - LDY.W #$0018                         ;85D05A|A01800  |      ;
 
                    -- LDX.B $02                            ;85D05D|A602    |000002;
                       LDA.L UNREACH_85D148,X               ;85D05F|BF48D185|85D148;
                       ORA.W #$0C00                         ;85D063|09000C  |      ;
                       ORA.W #$2000                         ;85D066|090020  |      ;
                       LDX.B $04                            ;85D069|A604    |000004;
                       STA.L $7E22C2,X                      ;85D06B|9FC2227E|7E22C2;
                       LDX.B $02                            ;85D06F|A602    |000002;
                       INX                                  ;85D071|E8      |      ;
                       INX                                  ;85D072|E8      |      ;
                       STX.B $02                            ;85D073|8602    |000002;
                       LDX.B $04                            ;85D075|A604    |000004;
                       INX                                  ;85D077|E8      |      ;
                       INX                                  ;85D078|E8      |      ;
                       STX.B $04                            ;85D079|8604    |000004;
                       DEY                                  ;85D07B|88      |      ;
                       DEY                                  ;85D07C|88      |      ;
                       BNE --                               ;85D07D|D0DE    |85D05D;
                       LDA.B $04                            ;85D07F|A504    |000004;
                       CLC                                  ;85D081|18      |      ;
                       ADC.W #$0028                         ;85D082|692800  |      ;
                       CLC                                  ;85D085|18      |      ;
                       STA.B $04                            ;85D086|8504    |000004;
                       DEC.B $00                            ;85D088|C600    |000000;
                       BNE -                                ;85D08A|D0CE    |85D05A;
                       LDA.W #$000C                         ;85D08C|A90C00  |      ;
                       STA.B $00                            ;85D08F|8500    |000000;
                       LDX.W #$0000                         ;85D091|A20000  |      ;
                       STX.B $02                            ;85D094|8602    |000002;
                       STX.B $04                            ;85D096|8604    |000004;
 
                     - LDY.W #$0018                         ;85D098|A01800  |      ;
 
                    -- LDX.B $02                            ;85D09B|A602    |000002;
                       LDA.L UNREACH_85D148,X               ;85D09D|BF48D185|85D148;
                       ORA.W #$1000                         ;85D0A1|090010  |      ;
                       ORA.W #$2000                         ;85D0A4|090020  |      ;
                       LDX.B $04                            ;85D0A7|A604    |000004;
                       STA.L $7E22E6,X                      ;85D0A9|9FE6227E|7E22E6;
                       LDX.B $02                            ;85D0AD|A602    |000002;
                       INX                                  ;85D0AF|E8      |      ;
                       INX                                  ;85D0B0|E8      |      ;
                       STX.B $02                            ;85D0B1|8602    |000002;
                       LDX.B $04                            ;85D0B3|A604    |000004;
                       INX                                  ;85D0B5|E8      |      ;
                       INX                                  ;85D0B6|E8      |      ;
                       STX.B $04                            ;85D0B7|8604    |000004;
                       DEY                                  ;85D0B9|88      |      ;
                       DEY                                  ;85D0BA|88      |      ;
                       BNE --                               ;85D0BB|D0DE    |85D09B;
                       LDA.B $04                            ;85D0BD|A504    |000004;
                       CLC                                  ;85D0BF|18      |      ;
                       ADC.W #$0028                         ;85D0C0|692800  |      ;
                       CLC                                  ;85D0C3|18      |      ;
                       STA.B $04                            ;85D0C4|8504    |000004;
                       DEC.B $00                            ;85D0C6|C600    |000000;
                       BNE -                                ;85D0C8|D0CE    |85D098;
                       LDA.W $030E                          ;85D0CA|AD0E03  |00030E;
                       STA.B $0C                            ;85D0CD|850C    |00000C;
                       LDA.W $0310                          ;85D0CF|AD1003  |000310;
                       STA.B $0E                            ;85D0D2|850E    |00000E;
                       JSL.L CODE_FL_80AFCC                 ;85D0D4|22CCAF80|80AFCC;
                       LDX.W #$034C                         ;85D0D8|A24C03  |      ;
                       LDY.W #$0C00                         ;85D0DB|A0000C  |      ;
                       JSR.W CODE_FN_85D2EE                 ;85D0DE|20EED2  |85D2EE;
                       LDA.W Handicap_1P                    ;85D0E1|ADB402  |0002B4;
                       JSL.L CODE_FL_80AF68                 ;85D0E4|2268AF80|80AF68;
                       LDX.W #$044C                         ;85D0E8|A24C04  |      ;
                       LDY.W #$0C00                         ;85D0EB|A0000C  |      ;
                       JSR.W CODE_FN_85D268                 ;85D0EE|2068D2  |85D268;
                       LDA.W $031A                          ;85D0F1|AD1A03  |00031A;
                       STA.B $0C                            ;85D0F4|850C    |00000C;
                       LDA.W $031C                          ;85D0F6|AD1C03  |00031C;
                       STA.B $0E                            ;85D0F9|850E    |00000E;
                       JSL.L CODE_FL_80AFCC                 ;85D0FB|22CCAF80|80AFCC;
                       LDX.W #$054C                         ;85D0FF|A24C05  |      ;
                       LDY.W #$0C00                         ;85D102|A0000C  |      ;
                       JSR.W CODE_FN_85D2EE                 ;85D105|20EED2  |85D2EE;
                       LDA.W $0312                          ;85D108|AD1203  |000312;
                       STA.B $0C                            ;85D10B|850C    |00000C;
                       LDA.W $0314                          ;85D10D|AD1403  |000314;
                       STA.B $0E                            ;85D110|850E    |00000E;
                       JSL.L CODE_FL_80AFCC                 ;85D112|22CCAF80|80AFCC;
                       LDX.W #$0370                         ;85D116|A27003  |      ;
                       LDY.W #$1000                         ;85D119|A00010  |      ;
                       JSR.W CODE_FN_85D2EE                 ;85D11C|20EED2  |85D2EE;
                       LDA.W Handicap_2P                    ;85D11F|ADB602  |0002B6;
                       JSL.L CODE_FL_80AF68                 ;85D122|2268AF80|80AF68;
                       LDX.W #$0470                         ;85D126|A27004  |      ;
                       LDY.W #$1000                         ;85D129|A00010  |      ;
                       JSR.W CODE_FN_85D268                 ;85D12C|2068D2  |85D268;
                       LDA.W $031E                          ;85D12F|AD1E03  |00031E;
                       STA.B $0C                            ;85D132|850C    |00000C;
                       LDA.W $0320                          ;85D134|AD2003  |000320;
                       STA.B $0E                            ;85D137|850E    |00000E;
                       JSL.L CODE_FL_80AFCC                 ;85D139|22CCAF80|80AFCC;
                       LDX.W #$0570                         ;85D13D|A27005  |      ;
                       LDY.W #$1000                         ;85D140|A00010  |      ;
                       JSR.W CODE_FN_85D2EE                 ;85D143|20EED2  |85D2EE;
                       PLB                                  ;85D146|AB      |      ;
                       RTL                                  ;85D147|6B      |      ;
 
 
       UNREACH_85D148:
                       db $00,$00,$20,$01,$21,$01,$22,$01   ;85D148|        |      ;
                       db $23,$01,$24,$01,$25,$01,$00,$00   ;85D150|        |000001;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D158|        |      ;
                       db $00,$00,$30,$01,$31,$01,$32,$01   ;85D160|        |      ;
                       db $33,$01,$34,$01,$35,$01,$00,$00   ;85D168|        |000001;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D170|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D178|        |      ;
                       db $4B,$01,$4C,$01,$4C,$01,$4C,$01   ;85D180|        |      ;
                       db $4C,$01,$4C,$01,$4B,$41,$00,$00   ;85D188|        |854C01;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D190|        |      ;
                       db $5B,$01,$5C,$01,$5C,$01,$5C,$01   ;85D198|        |      ;
                       db $5C,$01,$5C,$01,$5B,$41,$00,$00   ;85D1A0|        |015C01;
                       db $00,$00,$26,$01,$27,$01,$28,$01   ;85D1A8|        |      ;
                       db $29,$01,$2A,$01,$2B,$01,$2C,$01   ;85D1B0|        |      ;
                       db $2D,$01,$00,$00,$00,$00,$00,$00   ;85D1B8|        |000001;
                       db $00,$00,$36,$01,$37,$01,$38,$01   ;85D1C0|        |      ;
                       db $39,$01,$3A,$01,$3B,$01,$3C,$01   ;85D1C8|        |003A01;
                       db $3D,$01,$00,$00,$00,$00,$00,$00   ;85D1D0|        |000001;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D1D8|        |      ;
                       db $4B,$01,$4C,$01,$4C,$01,$4C,$01   ;85D1E0|        |      ;
                       db $40,$01,$40,$01,$4B,$41,$00,$00   ;85D1E8|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D1F0|        |      ;
                       db $5B,$01,$5C,$01,$5C,$01,$5C,$01   ;85D1F8|        |      ;
                       db $50,$01,$50,$01,$5B,$41,$00,$00   ;85D200|        |85D203;
                       db $3F,$41,$18,$01,$19,$01,$1A,$01   ;85D208|        |011841;
                       db $1B,$01,$1C,$01,$3E,$01,$4A,$01   ;85D210|        |      ;
                       db $4A,$01,$4A,$01,$4A,$01,$3F,$01   ;85D218|        |      ;
                       db $00,$00,$1D,$01,$1E,$01,$1F,$01   ;85D220|        |      ;
                       db $2E,$01,$2F,$01,$35,$01,$00,$00   ;85D228|        |002F01;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D230|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D238|        |      ;
                       db $4B,$01,$4C,$01,$4C,$01,$4C,$01   ;85D240|        |      ;
                       db $4C,$01,$4C,$01,$4B,$41,$00,$00   ;85D248|        |854C01;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85D250|        |      ;
                       db $5B,$01,$5C,$01,$5C,$01,$5C,$01   ;85D258|        |      ;
                       db $5C,$01,$5C,$01,$5B,$41,$00,$00   ;85D260|        |015C01;
 
       CODE_FN_85D268:
                       STY.B $00                            ;85D268|8400    |000000;
                       LDA.W $0372                          ;85D26A|AD7203  |000372;
                       BEQ +                                ;85D26D|F017    |85D286;
                       CLC                                  ;85D26F|18      |      ;
                       ADC.W #$0140                         ;85D270|694001  |      ;
                       ORA.B $00                            ;85D273|0500    |000000;
                       STA.L $7E2002,X                      ;85D275|9F02207E|7E2002;
                       LDA.W $0372                          ;85D279|AD7203  |000372;
                       CLC                                  ;85D27C|18      |      ;
                       ADC.W #$0150                         ;85D27D|695001  |      ;
                       ORA.B $00                            ;85D280|0500    |000000;
                       STA.L $7E2042,X                      ;85D282|9F42207E|7E2042;
 
                     + LDA.W $0372                          ;85D286|AD7203  |000372;
                       BNE +                                ;85D289|D005    |85D290;
                       LDA.W $0374                          ;85D28B|AD7403  |000374;
                       BEQ ++                               ;85D28E|F01A    |85D2AA;
 
                     + LDA.W $0374                          ;85D290|AD7403  |000374;
                       CLC                                  ;85D293|18      |      ;
                       ADC.W #$0140                         ;85D294|694001  |      ;
                       ORA.B $00                            ;85D297|0500    |000000;
                       STA.L $7E2004,X                      ;85D299|9F04207E|7E2004;
                       LDA.W $0374                          ;85D29D|AD7403  |000374;
                       CLC                                  ;85D2A0|18      |      ;
                       ADC.W #$0150                         ;85D2A1|695001  |      ;
                       ORA.B $00                            ;85D2A4|0500    |000000;
                       STA.L $7E2044,X                      ;85D2A6|9F44207E|7E2044;
 
                    ++ LDA.W $0372                          ;85D2AA|AD7203  |000372;
                       BNE +                                ;85D2AD|D00A    |85D2B9;
                       LDA.W $0374                          ;85D2AF|AD7403  |000374;
                       BNE +                                ;85D2B2|D005    |85D2B9;
                       LDA.W $0376                          ;85D2B4|AD7603  |000376;
                       BEQ ++                               ;85D2B7|F01A    |85D2D3;
 
                     + LDA.W $0376                          ;85D2B9|AD7603  |000376;
                       CLC                                  ;85D2BC|18      |      ;
                       ADC.W #$0140                         ;85D2BD|694001  |      ;
                       ORA.B $00                            ;85D2C0|0500    |000000;
                       STA.L $7E2006,X                      ;85D2C2|9F06207E|7E2006;
                       LDA.W $0376                          ;85D2C6|AD7603  |000376;
                       CLC                                  ;85D2C9|18      |      ;
                       ADC.W #$0150                         ;85D2CA|695001  |      ;
                       ORA.B $00                            ;85D2CD|0500    |000000;
                       STA.L $7E2046,X                      ;85D2CF|9F46207E|7E2046;
 
                    ++ LDA.W $0378                          ;85D2D3|AD7803  |000378;
                       CLC                                  ;85D2D6|18      |      ;
                       ADC.W #$0140                         ;85D2D7|694001  |      ;
                       ORA.B $00                            ;85D2DA|0500    |000000;
                       STA.L $7E2008,X                      ;85D2DC|9F08207E|7E2008;
                       LDA.W $0378                          ;85D2E0|AD7803  |000378;
                       CLC                                  ;85D2E3|18      |      ;
                       ADC.W #$0150                         ;85D2E4|695001  |      ;
                       ORA.B $00                            ;85D2E7|0500    |000000;
                       STA.L $7E2048,X                      ;85D2E9|9F48207E|7E2048;
                       RTS                                  ;85D2ED|60      |      ;
 
 
       CODE_FN_85D2EE:
                       STY.B $00                            ;85D2EE|8400    |000000;
                       LDA.B $02                            ;85D2F0|A502    |000002;
                       BEQ +                                ;85D2F2|F016    |85D30A;
                       CLC                                  ;85D2F4|18      |      ;
                       ADC.W #$0140                         ;85D2F5|694001  |      ;
                       ORA.B $00                            ;85D2F8|0500    |000000;
                       STA.L $7E2000,X                      ;85D2FA|9F00207E|7E2000;
                       LDA.B $02                            ;85D2FE|A502    |000002;
                       CLC                                  ;85D300|18      |      ;
                       ADC.W #$0150                         ;85D301|695001  |      ;
                       ORA.B $00                            ;85D304|0500    |000000;
                       STA.L $7E2040,X                      ;85D306|9F40207E|7E2040;
 
                     + LDA.B $02                            ;85D30A|A502    |000002;
                       BNE +                                ;85D30C|D004    |85D312;
                       LDA.B $04                            ;85D30E|A504    |000004;
                       BEQ ++                               ;85D310|F018    |85D32A;
 
                     + LDA.B $04                            ;85D312|A504    |000004;
                       CLC                                  ;85D314|18      |      ;
                       ADC.W #$0140                         ;85D315|694001  |      ;
                       ORA.B $00                            ;85D318|0500    |000000;
                       STA.L $7E2002,X                      ;85D31A|9F02207E|7E2002;
                       LDA.B $04                            ;85D31E|A504    |000004;
                       CLC                                  ;85D320|18      |      ;
                       ADC.W #$0150                         ;85D321|695001  |      ;
                       ORA.B $00                            ;85D324|0500    |000000;
                       STA.L $7E2042,X                      ;85D326|9F42207E|7E2042;
 
                    ++ LDA.B $02                            ;85D32A|A502    |000002;
                       BNE +                                ;85D32C|D008    |85D336;
                       LDA.B $04                            ;85D32E|A504    |000004;
                       BNE +                                ;85D330|D004    |85D336;
                       LDA.B $06                            ;85D332|A506    |000006;
                       BEQ ++                               ;85D334|F018    |85D34E;
 
                     + LDA.B $06                            ;85D336|A506    |000006;
                       CLC                                  ;85D338|18      |      ;
                       ADC.W #$0140                         ;85D339|694001  |      ;
                       ORA.B $00                            ;85D33C|0500    |000000;
                       STA.L $7E2004,X                      ;85D33E|9F04207E|7E2004;
                       LDA.B $06                            ;85D342|A506    |000006;
                       CLC                                  ;85D344|18      |      ;
                       ADC.W #$0150                         ;85D345|695001  |      ;
                       ORA.B $00                            ;85D348|0500    |000000;
                       STA.L $7E2044,X                      ;85D34A|9F44207E|7E2044;
 
                    ++ LDA.B $02                            ;85D34E|A502    |000002;
                       BNE +                                ;85D350|D00C    |85D35E;
                       LDA.B $04                            ;85D352|A504    |000004;
                       BNE +                                ;85D354|D008    |85D35E;
                       LDA.B $06                            ;85D356|A506    |000006;
                       BNE +                                ;85D358|D004    |85D35E;
                       LDA.B $08                            ;85D35A|A508    |000008;
                       BEQ ++                               ;85D35C|F018    |85D376;
 
                     + LDA.B $08                            ;85D35E|A508    |000008;
                       CLC                                  ;85D360|18      |      ;
                       ADC.W #$0140                         ;85D361|694001  |      ;
                       ORA.B $00                            ;85D364|0500    |000000;
                       STA.L $7E2006,X                      ;85D366|9F06207E|7E2006;
                       LDA.B $08                            ;85D36A|A508    |000008;
                       CLC                                  ;85D36C|18      |      ;
                       ADC.W #$0150                         ;85D36D|695001  |      ;
                       ORA.B $00                            ;85D370|0500    |000000;
                       STA.L $7E2046,X                      ;85D372|9F46207E|7E2046;
 
                    ++ LDA.B $0A                            ;85D376|A50A    |00000A;
                       CLC                                  ;85D378|18      |      ;
                       ADC.W #$0140                         ;85D379|694001  |      ;
                       ORA.B $00                            ;85D37C|0500    |000000;
                       STA.L $7E2008,X                      ;85D37E|9F08207E|7E2008;
                       LDA.B $0A                            ;85D382|A50A    |00000A;
                       CLC                                  ;85D384|18      |      ;
                       ADC.W #$0150                         ;85D385|695001  |      ;
                       ORA.B $00                            ;85D388|0500    |000000;
                       STA.L $7E2048,X                      ;85D38A|9F48207E|7E2048;
                       RTS                                  ;85D38E|60      |      ;
 
 
       CODE_FL_85D38F:
                       REP #$30                             ;85D38F|C230    |      ;
                       LDA.W $04D6                          ;85D391|ADD604  |8704D6;
                       BEQ +                                ;85D394|F001    |85D397;
                       RTL                                  ;85D396|6B      |      ;
 
 
                     + LDA.W $04D2                          ;85D397|ADD204  |8704D2;
                       BEQ +                                ;85D39A|F006    |85D3A2;
                       LDA.W #$0098                         ;85D39C|A99800  |      ;
                       JMP.W CODE_JP_85D3A5                 ;85D39F|4CA5D3  |85D3A5;
 
                     + LDA.W #$0008                         ;85D3A2|A90800  |      ;
 
       CODE_JP_85D3A5:
                       STA.B $00                            ;85D3A5|8500    |000000;
                       LDA.B $00                            ;85D3A7|A500    |000000;
                       CLC                                  ;85D3A9|18      |      ;
                       ADC.W #$0008                         ;85D3AA|690800  |      ;
                       TAX                                  ;85D3AD|AA      |      ;
                       LDY.W #$0018                         ;85D3AE|A01800  |      ;
                       LDA.W #$EE5F                         ;85D3B1|A95FEE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D3B4|226BC680|80C66B;
                       LDA.B $00                            ;85D3B8|A500    |000000;
                       CLC                                  ;85D3BA|18      |      ;
                       ADC.W #$0020                         ;85D3BB|692000  |      ;
                       TAX                                  ;85D3BE|AA      |      ;
                       LDY.W #$0018                         ;85D3BF|A01800  |      ;
                       LDA.W #$EE65                         ;85D3C2|A965EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D3C5|226BC680|80C66B;
                       LDA.B $00                            ;85D3C9|A500    |000000;
                       CLC                                  ;85D3CB|18      |      ;
                       ADC.W #$0010                         ;85D3CC|691000  |      ;
                       TAX                                  ;85D3CF|AA      |      ;
                       LDY.W #$0012                         ;85D3D0|A01200  |      ;
                       LDA.W #$EE6B                         ;85D3D3|A96BEE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D3D6|226BC680|80C66B;
                       LDA.B $00                            ;85D3DA|A500    |000000;
                       CLC                                  ;85D3DC|18      |      ;
                       ADC.W #$005A                         ;85D3DD|695A00  |      ;
                       TAX                                  ;85D3E0|AA      |      ;
                       LDY.W #$0020                         ;85D3E1|A02000  |      ;
                       LDA.W #$EE71                         ;85D3E4|A971EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D3E7|226BC680|80C66B;
                       LDA.B $00                            ;85D3EB|A500    |000000;
                       CLC                                  ;85D3ED|18      |      ;
                       ADC.W #$0028                         ;85D3EE|692800  |      ;
                       TAX                                  ;85D3F1|AA      |      ;
                       LDY.W #$002D                         ;85D3F2|A02D00  |      ;
                       LDA.W #$EE77                         ;85D3F5|A977EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D3F8|226BC680|80C66B;
                       LDA.B $00                            ;85D3FC|A500    |000000;
                       CLC                                  ;85D3FE|18      |      ;
                       ADC.W #$0042                         ;85D3FF|694200  |      ;
                       TAX                                  ;85D402|AA      |      ;
                       LDY.W #$001E                         ;85D403|A01E00  |      ;
                       LDA.W #$EE7D                         ;85D406|A97DEE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D409|226BC680|80C66B;
                       LDA.B $00                            ;85D40D|A500    |000000;
                       CLC                                  ;85D40F|18      |      ;
                       ADC.W #$001D                         ;85D410|691D00  |      ;
                       TAX                                  ;85D413|AA      |      ;
                       LDY.W #$0025                         ;85D414|A02500  |      ;
                       LDA.W #$EE83                         ;85D417|A983EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D41A|226BC680|80C66B;
                       LDA.B $00                            ;85D41E|A500    |000000;
                       CLC                                  ;85D420|18      |      ;
                       ADC.W #$0052                         ;85D421|695200  |      ;
                       TAX                                  ;85D424|AA      |      ;
                       LDY.W #$0029                         ;85D425|A02900  |      ;
                       LDA.W #$EE89                         ;85D428|A989EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D42B|226BC680|80C66B;
                       LDA.B $00                            ;85D42F|A500    |000000;
                       CLC                                  ;85D431|18      |      ;
                       ADC.W #$0030                         ;85D432|693000  |      ;
                       TAX                                  ;85D435|AA      |      ;
                       LDY.W #$0018                         ;85D436|A01800  |      ;
                       LDA.W #$EE5F                         ;85D439|A95FEE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D43C|226BC680|80C66B;
                       LDA.B $00                            ;85D440|A500    |000000;
                       CLC                                  ;85D442|18      |      ;
                       ADC.W #$0053                         ;85D443|695300  |      ;
                       TAX                                  ;85D446|AA      |      ;
                       LDY.W #$0030                         ;85D447|A03000  |      ;
                       LDA.W #$EE65                         ;85D44A|A965EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D44D|226BC680|80C66B;
                       LDA.B $00                            ;85D451|A500    |000000;
                       CLC                                  ;85D453|18      |      ;
                       ADC.W #$0038                         ;85D454|693800  |      ;
                       TAX                                  ;85D457|AA      |      ;
                       LDY.W #$0050                         ;85D458|A05000  |      ;
                       LDA.W #$EE6B                         ;85D45B|A96BEE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D45E|226BC680|80C66B;
                       LDA.B $00                            ;85D462|A500    |000000;
                       CLC                                  ;85D464|18      |      ;
                       ADC.W #$0008                         ;85D465|690800  |      ;
                       TAX                                  ;85D468|AA      |      ;
                       LDY.W #$0055                         ;85D469|A05500  |      ;
                       LDA.W #$EE71                         ;85D46C|A971EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D46F|226BC680|80C66B;
                       LDA.B $00                            ;85D473|A500    |000000;
                       CLC                                  ;85D475|18      |      ;
                       ADC.W #$0040                         ;85D476|694000  |      ;
                       TAX                                  ;85D479|AA      |      ;
                       LDY.W #$0068                         ;85D47A|A06800  |      ;
                       LDA.W #$EE77                         ;85D47D|A977EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D480|226BC680|80C66B;
                       LDA.B $00                            ;85D484|A500    |000000;
                       CLC                                  ;85D486|18      |      ;
                       ADC.W #$0022                         ;85D487|692200  |      ;
                       TAX                                  ;85D48A|AA      |      ;
                       LDY.W #$0070                         ;85D48B|A07000  |      ;
                       LDA.W #$EE7D                         ;85D48E|A97DEE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D491|226BC680|80C66B;
                       LDA.B $00                            ;85D495|A500    |000000;
                       CLC                                  ;85D497|18      |      ;
                       ADC.W #$0011                         ;85D498|691100  |      ;
                       TAX                                  ;85D49B|AA      |      ;
                       LDY.W #$0078                         ;85D49C|A07800  |      ;
                       LDA.W #$EE83                         ;85D49F|A983EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D4A2|226BC680|80C66B;
                       LDA.B $00                            ;85D4A6|A500    |000000;
                       CLC                                  ;85D4A8|18      |      ;
                       ADC.W #$002F                         ;85D4A9|692F00  |      ;
                       TAX                                  ;85D4AC|AA      |      ;
                       LDY.W #$0078                         ;85D4AD|A07800  |      ;
                       LDA.W #$EE89                         ;85D4B0|A989EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D4B3|226BC680|80C66B;
                       LDA.B $00                            ;85D4B7|A500    |000000;
                       CLC                                  ;85D4B9|18      |      ;
                       ADC.W #$001D                         ;85D4BA|691D00  |      ;
                       TAX                                  ;85D4BD|AA      |      ;
                       LDY.W #$0026                         ;85D4BE|A02600  |      ;
                       LDA.W #$EE5F                         ;85D4C1|A95FEE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D4C4|226BC680|80C66B;
                       LDA.B $00                            ;85D4C8|A500    |000000;
                       CLC                                  ;85D4CA|18      |      ;
                       ADC.W #$0032                         ;85D4CB|693200  |      ;
                       TAX                                  ;85D4CE|AA      |      ;
                       LDY.W #$0080                         ;85D4CF|A08000  |      ;
                       LDA.W #$EE65                         ;85D4D2|A965EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D4D5|226BC680|80C66B;
                       LDA.B $00                            ;85D4D9|A500    |000000;
                       CLC                                  ;85D4DB|18      |      ;
                       ADC.W #$0038                         ;85D4DC|693800  |      ;
                       TAX                                  ;85D4DF|AA      |      ;
                       LDY.W #$006D                         ;85D4E0|A06D00  |      ;
                       LDA.W #$EE6B                         ;85D4E3|A96BEE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D4E6|226BC680|80C66B;
                       LDA.B $00                            ;85D4EA|A500    |000000;
                       CLC                                  ;85D4EC|18      |      ;
                       ADC.W #$0050                         ;85D4ED|695000  |      ;
                       TAX                                  ;85D4F0|AA      |      ;
                       LDY.W #$0077                         ;85D4F1|A07700  |      ;
                       LDA.W #$EE71                         ;85D4F4|A971EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D4F7|226BC680|80C66B;
                       LDA.B $00                            ;85D4FB|A500    |000000;
                       CLC                                  ;85D4FD|18      |      ;
                       ADC.W #$0000                         ;85D4FE|690000  |      ;
                       TAX                                  ;85D501|AA      |      ;
                       LDY.W #$0077                         ;85D502|A07700  |      ;
                       LDA.W #$EE77                         ;85D505|A977EE  |      ;
                       JSL.L CODE_FL_80C66B                 ;85D508|226BC680|80C66B;
                       RTL                                  ;85D50C|6B      |      ;
 
       CODE_FL_85D50D:
                       PHB                                  ;85D50D|8B      |      ;
                       PEA.W LOOSE_OP_878200                ;85D50E|F40082  |878200;
                       PLB                                  ;85D511|AB      |      ;
                       PLB                                  ;85D512|AB      |      ;
                       LDX.W $041C                          ;85D513|AE1C04  |82041C;
                       LDA.W DATA8_8291D9,X                 ;85D516|BDD991  |8291D9;
                       AND.W #$00FF                         ;85D519|29FF00  |      ;
                       CMP.W #$00FF                         ;85D51C|C9FF00  |      ;
                       BNE +                                ;85D51F|D008    |85D529;
                       LDA.W #$0005                         ;85D521|A90500  |      ;
                       STA.W Game_State_State               ;85D524|8DA202  |8202A2;
                       PLB                                  ;85D527|AB      |      ;
                       RTL                                  ;85D528|6B      |      ;
 
                     + CLC                                  ;85D529|18      |      ;
                       ADC.W #$0000                         ;85D52A|690000  |      ;
                       AND.W #$00FF                         ;85D52D|29FF00  |      ;
                       STA.W $0408                          ;85D530|8D0804  |820408;
                       CMP.W #$00C0                         ;85D533|C9C000  |      ;
                       BNE +                                ;85D536|D006    |85D53E;
                       LDA.W #$00AE                         ;85D538|A9AE00  |      ;
                       STA.W $198C                          ;85D53B|8D8C19  |82198C;
 
                     + LDA.W $041C                          ;85D53E|AD1C04  |82041C;
                       INC A                                ;85D541|1A      |      ;
                       STA.W $041C                          ;85D542|8D1C04  |82041C;
                       PLB                                  ;85D545|AB      |      ;
                       RTL                                  ;85D546|6B      |      ;
 
       CODE_FL_85D547:
                       PHB                                  ;85D547|8B      |      ;
                       PEA.W LOOSE_OP_878200                ;85D548|F40082  |878200;
                       PLB                                  ;85D54B|AB      |      ;
                       PLB                                  ;85D54C|AB      |      ;
                       LDX.W $041E                          ;85D54D|AE1E04  |82041E;
                       LDA.W DATA8_8291D9,X                 ;85D550|BDD991  |8291D9;
                       AND.W #$00FF                         ;85D553|29FF00  |      ;
                       CMP.W #$00FF                         ;85D556|C9FF00  |      ;
                       BNE +                                ;85D559|D008    |85D563;
                       LDA.W #$0005                         ;85D55B|A90500  |      ;
                       STA.W Game_State_State               ;85D55E|8DA202  |8202A2;
                       PLB                                  ;85D561|AB      |      ;
                       RTL                                  ;85D562|6B      |      ;
 
                     + CLC                                  ;85D563|18      |      ;
                       ADC.W #$0000                         ;85D564|690000  |      ;
                       AND.W #$00FF                         ;85D567|29FF00  |      ;
                       STA.W $040A                          ;85D56A|8D0A04  |82040A;
                       CMP.W #$00C0                         ;85D56D|C9C000  |      ;
                       BNE +                                ;85D570|D006    |85D578;
                       LDA.W #$007E                         ;85D572|A97E00  |      ;
                       STA.W $198A                          ;85D575|8D8A19  |82198A;
 
                     + LDA.W $041E                          ;85D578|AD1E04  |82041E;
                       INC A                                ;85D57B|1A      |      ;
                       STA.W $041E                          ;85D57C|8D1E04  |82041E;
                       PLB                                  ;85D57F|AB      |      ;
                       RTL                                  ;85D580|6B      |      ;
 
       CODE_FL_85D581:
                       LDA.W #$0000                         ;85D581|A90000  |      ;
                       STA.L $7E6519                        ;85D584|8F19657E|7E6519;
                       STA.L $7E651B                        ;85D588|8F1B657E|7E651B;
                       STA.L $7E651D                        ;85D58C|8F1D657E|7E651D;
                       STA.L $7E651F                        ;85D590|8F1F657E|7E651F;
                       STA.L $7E6521                        ;85D594|8F21657E|7E6521;
                       STA.L $7E6523                        ;85D598|8F23657E|7E6523;
                       STA.L $7E6525                        ;85D59C|8F25657E|7E6525;
                       STA.L $7E6527                        ;85D5A0|8F27657E|7E6527;
                       STA.L $7E6529                        ;85D5A4|8F29657E|7E6529;
                       STA.L $7E652B                        ;85D5A8|8F2B657E|7E652B;
                       STA.L $7E652D                        ;85D5AC|8F2D657E|7E652D;
                       STA.L $7E652F                        ;85D5B0|8F2F657E|7E652F;
                       STA.L $7E6531                        ;85D5B4|8F31657E|7E6531;
                       STA.L $7E6533                        ;85D5B8|8F33657E|7E6533;
                       LDY.W #$0032                         ;85D5BC|A03200  |      ;
                       LDA.W Board,Y                        ;85D5BF|B97C0F  |870F7C;
                       BEQ +                                ;85D5C2|F007    |85D5CB;
                       LDA.W #$0001                         ;85D5C4|A90100  |      ;
                       STA.L $7E6519                        ;85D5C7|8F19657E|7E6519;
 
                     + INY                                  ;85D5CB|C8      |      ;
                       INY                                  ;85D5CC|C8      |      ;
                       LDA.W Board,Y                        ;85D5CD|B97C0F  |870F7C;
                       BEQ +                                ;85D5D0|F007    |85D5D9;
                       LDA.W #$0001                         ;85D5D2|A90100  |      ;
                       STA.L $7E651B                        ;85D5D5|8F1B657E|7E651B;
 
                     + INY                                  ;85D5D9|C8      |      ;
                       INY                                  ;85D5DA|C8      |      ;
                       LDA.W Board,Y                        ;85D5DB|B97C0F  |870F7C;
                       BEQ +                                ;85D5DE|F007    |85D5E7;
                       LDA.W #$0001                         ;85D5E0|A90100  |      ;
                       STA.L $7E651D                        ;85D5E3|8F1D657E|7E651D;
 
                     + INY                                  ;85D5E7|C8      |      ;
                       INY                                  ;85D5E8|C8      |      ;
                       LDA.W Board,Y                        ;85D5E9|B97C0F  |870F7C;
                       BEQ +                                ;85D5EC|F007    |85D5F5;
                       LDA.W #$0001                         ;85D5EE|A90100  |      ;
                       STA.L $7E651F                        ;85D5F1|8F1F657E|7E651F;
 
                     + INY                                  ;85D5F5|C8      |      ;
                       INY                                  ;85D5F6|C8      |      ;
                       LDA.W Board,Y                        ;85D5F7|B97C0F  |870F7C;
                       BEQ +                                ;85D5FA|F007    |85D603;
                       LDA.W #$0001                         ;85D5FC|A90100  |      ;
                       STA.L $7E6521                        ;85D5FF|8F21657E|7E6521;
 
                     + INY                                  ;85D603|C8      |      ;
                       INY                                  ;85D604|C8      |      ;
                       LDA.W Board,Y                        ;85D605|B97C0F  |870F7C;
                       BEQ +                                ;85D608|F007    |85D611;
                       LDA.W #$0001                         ;85D60A|A90100  |      ;
                       STA.L $7E6523                        ;85D60D|8F23657E|7E6523;
 
                     + LDY.W #$0132                         ;85D611|A03201  |      ;
                       LDA.W Board,Y                        ;85D614|B97C0F  |870F7C;
                       BEQ +                                ;85D617|F007    |85D620;
                       LDA.W #$0001                         ;85D619|A90100  |      ;
                       STA.L $7E6525                        ;85D61C|8F25657E|7E6525;
 
                     + INY                                  ;85D620|C8      |      ;
                       INY                                  ;85D621|C8      |      ;
                       LDA.W Board,Y                        ;85D622|B97C0F  |870F7C;
                       BEQ +                                ;85D625|F007    |85D62E;
                       LDA.W #$0001                         ;85D627|A90100  |      ;
                       STA.L $7E6527                        ;85D62A|8F27657E|7E6527;
 
                     + INY                                  ;85D62E|C8      |      ;
                       INY                                  ;85D62F|C8      |      ;
                       LDA.W Board,Y                        ;85D630|B97C0F  |870F7C;
                       BEQ +                                ;85D633|F007    |85D63C;
                       LDA.W #$0001                         ;85D635|A90100  |      ;
                       STA.L $7E6529                        ;85D638|8F29657E|7E6529;
 
                     + INY                                  ;85D63C|C8      |      ;
                       INY                                  ;85D63D|C8      |      ;
                       LDA.W Board,Y                        ;85D63E|B97C0F  |870F7C;
                       BEQ +                                ;85D641|F007    |85D64A;
                       LDA.W #$0001                         ;85D643|A90100  |      ;
                       STA.L $7E652B                        ;85D646|8F2B657E|7E652B;
 
                     + INY                                  ;85D64A|C8      |      ;
                       INY                                  ;85D64B|C8      |      ;
                       LDA.W Board,Y                        ;85D64C|B97C0F  |870F7C;
                       BEQ +                                ;85D64F|F007    |85D658;
                       LDA.W #$0001                         ;85D651|A90100  |      ;
                       STA.L $7E652D                        ;85D654|8F2D657E|7E652D;
 
                     + INY                                  ;85D658|C8      |      ;
                       INY                                  ;85D659|C8      |      ;
                       LDA.W Board,Y                        ;85D65A|B97C0F  |870F7C;
                       BEQ +                                ;85D65D|F007    |85D666;
                       LDA.W #$0001                         ;85D65F|A90100  |      ;
                       STA.L $7E652F                        ;85D662|8F2F657E|7E652F;
 
                     + RTL                                  ;85D666|6B      |      ;
 
       CODE_FL_85D667:
                       PHB                                  ;85D667|8B      |      ;
                       PHK                                  ;85D668|4B      |      ;
                       PLB                                  ;85D669|AB      |      ;
                       LDX.W #$0000                         ;85D66A|A20000  |      ;
 
                     - LDA.L $7E6519,X                      ;85D66D|BF19657E|7E6519;
                       BEQ +                                ;85D671|F01C    |85D68F;
                       LDA.W DATA8_85D6AC,X                 ;85D673|BDACD6  |85D6AC;
                       STA.B $00                            ;85D676|8500    |000000;
                       LDA.L $7E6531                        ;85D678|AF31657E|7E6531;
                       BEQ ++                               ;85D67C|F00C    |85D68A;
                       TAY                                  ;85D67E|A8      |      ;
 
                    -- LDA.B $00                            ;85D67F|A500    |000000;
                       CLC                                  ;85D681|18      |      ;
                       ADC.W #$0010                         ;85D682|691000  |      ;
                       STA.B $00                            ;85D685|8500    |000000;
                       DEY                                  ;85D687|88      |      ;
                       BNE --                               ;85D688|D0F5    |85D67F;
 
                    ++ LDY.B $00                            ;85D68A|A400    |000000;
                       JSR.W CODE_FN_85D709                 ;85D68C|2009D7  |85D709;
 
                     + INX                                  ;85D68F|E8      |      ;
                       INX                                  ;85D690|E8      |      ;
                       CPX.W #$000C                         ;85D691|E00C00  |      ;
                       BNE -                                ;85D694|D0D7    |85D66D;
                       LDA.L $7E6531                        ;85D696|AF31657E|7E6531;
                       INC A                                ;85D69A|1A      |      ;
                       STA.L $7E6531                        ;85D69B|8F31657E|7E6531;
                       CMP.W #$000C                         ;85D69F|C90C00  |      ;
                       BNE +                                ;85D6A2|D006    |85D6AA;
                       LDA.W #$0004                         ;85D6A4|A90400  |      ;
                       STA.W Game_State_State               ;85D6A7|8DA202  |8502A2;
 
                     + PLB                                  ;85D6AA|AB      |      ;
                       RTL                                  ;85D6AB|6B      |      ;
 
         DATA8_85D6AC:
                       db $32,$00,$34,$00,$36,$00,$38,$00   ;85D6AC|        |      ;
                       db $3A,$00,$3C,$00                   ;85D6B4|        |      ;
 
       CODE_FL_85D6B8:
                       PHB                                  ;85D6B8|8B      |      ;
                       PHK                                  ;85D6B9|4B      |      ;
                       PLB                                  ;85D6BA|AB      |      ;
                       LDX.W #$0000                         ;85D6BB|A20000  |      ;
 
                     - LDA.L $7E6525,X                      ;85D6BE|BF25657E|7E6525;
                       BEQ +                                ;85D6C2|F01C    |85D6E0;
                       LDA.W DATA8_85D6FD,X                 ;85D6C4|BDFDD6  |85D6FD;
                       STA.B $00                            ;85D6C7|8500    |000000;
                       LDA.L $7E6533                        ;85D6C9|AF33657E|7E6533;
                       BEQ ++                               ;85D6CD|F00C    |85D6DB;
                       TAY                                  ;85D6CF|A8      |      ;
 
                    -- LDA.B $00                            ;85D6D0|A500    |000000;
                       CLC                                  ;85D6D2|18      |      ;
                       ADC.W #$0010                         ;85D6D3|691000  |      ;
                       STA.B $00                            ;85D6D6|8500    |000000;
                       DEY                                  ;85D6D8|88      |      ;
                       BNE --                               ;85D6D9|D0F5    |85D6D0;
 
                    ++ LDY.B $00                            ;85D6DB|A400    |000000;
                       JSR.W CODE_FN_85D709                 ;85D6DD|2009D7  |85D709;
 
                     + INX                                  ;85D6E0|E8      |      ;
                       INX                                  ;85D6E1|E8      |      ;
                       CPX.W #$000C                         ;85D6E2|E00C00  |      ;
                       BNE -                                ;85D6E5|D0D7    |85D6BE;
                       LDA.L $7E6533                        ;85D6E7|AF33657E|7E6533;
                       INC A                                ;85D6EB|1A      |      ;
                       STA.L $7E6533                        ;85D6EC|8F33657E|7E6533;
                       CMP.W #$000C                         ;85D6F0|C90C00  |      ;
                       BNE +                                ;85D6F3|D006    |85D6FB;
                       LDA.W #$0004                         ;85D6F5|A90400  |      ;
                       STA.W Game_State_State               ;85D6F8|8DA202  |8502A2;
 
                     + PLB                                  ;85D6FB|AB      |      ;
                       RTL                                  ;85D6FC|6B      |      ;
 
         DATA8_85D6FD:
                       db $32,$01,$34,$01,$36,$01,$38,$01   ;85D6FD|        |      ;
                       db $3A,$01,$3C,$01                   ;85D705|        |      ;
 
       CODE_FN_85D709:
                       LDA.W Board,Y                        ;85D709|B97C0F  |850F7C;
                       BIT.W #$0C00                         ;85D70C|89000C  |      ;
                       BNE +                                ;85D70F|D012    |85D723;
                       AND.W #$00FF                         ;85D711|29FF00  |      ;
                       CMP.W #$0007                         ;85D714|C90700  |      ;
                       BEQ +                                ;85D717|F00A    |85D723;
                       ORA.W #$1000                         ;85D719|090010  |      ;
                       STA.W Board,Y                        ;85D71C|997C0F  |850F7C;
                       JSL.L CODE_FL_85851D                 ;85D71F|221D8585|85851D;
 
                     + RTS                                  ;85D723|60      |      ;
 
       CODE_FL_85D724:
                       REP #$30                             ;85D724|C230    |      ;
                       LDA.L $7E52D8                        ;85D726|AFD8527E|7E52D8;
                       BPL +                                ;85D72A|1001    |85D72D;
                       RTL                                  ;85D72C|6B      |      ;
 
                     + PHB                                  ;85D72D|8B      |      ;
                       PHK                                  ;85D72E|4B      |      ;
                       PLB                                  ;85D72F|AB      |      ;
                       LDA.W #$8100                         ;85D730|A90081  |      ;
                       STA.B $D6                            ;85D733|85D6    |0000D6;
                       LDA.W #$8000                         ;85D735|A90080  |      ;
                       STA.B $D5                            ;85D738|85D5    |0000D5;
                       LDA.B $A9                            ;85D73A|A5A9    |0000A9;
                       AND.W #$000F                         ;85D73C|290F00  |      ;
                       TAX                                  ;85D73F|AA      |      ;
                       LDA.W DATA8_85DA6A,X                 ;85D740|BD6ADA  |85DA6A;
                       AND.W #$00FF                         ;85D743|29FF00  |      ;
                       CLC                                  ;85D746|18      |      ;
                       ADC.W #$0068                         ;85D747|696800  |      ;
                       STA.B $D3                            ;85D74A|85D3    |0000D3;
                       LDA.W #$F1FF                         ;85D74C|A9FFF1  |      ;
                       STA.B $D8                            ;85D74F|85D8    |0000D8;
                       LDA.B $A9                            ;85D751|A5A9    |0000A9;
                       AND.W #$0006                         ;85D753|290600  |      ;
                       TAX                                  ;85D756|AA      |      ;
                       LDA.W DATA8_85DA7A,X                 ;85D757|BD7ADA  |85DA7A;
                       STA.B $DA                            ;85D75A|85DA    |0000DA;
                       LDA.L $7E52D8                        ;85D75C|AFD8527E|7E52D8;
                       TAX                                  ;85D760|AA      |      ;
                       LDA.L DATA8_85DA82,X                 ;85D761|BF82DA85|85DA82;
                       ORA.L DATA8_85DA84,X                 ;85D765|1F84DA85|85DA84;
                       BNE +                                ;85D769|D009    |85D774;
                       LDA.W #$8000                         ;85D76B|A90080  |      ;
                       STA.L $7E52D8                        ;85D76E|8FD8527E|7E52D8;
                       PLB                                  ;85D772|AB      |      ;
                       RTL                                  ;85D773|6B      |      ;
 
                     + LDA.L $7E52D8                        ;85D774|AFD8527E|7E52D8;
                       TAX                                  ;85D778|AA      |      ;
                       LDA.L DATA8_85DA82,X                 ;85D779|BF82DA85|85DA82;
                       LDY.W $04E2                          ;85D77D|ACE204  |8504E2;
                       BEQ +                                ;85D780|F001    |85D783;
                       ASL A                                ;85D782|0A      |      ;
 
                     + CLC                                  ;85D783|18      |      ;
                       ADC.L $7E52DA                        ;85D784|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D788|85CF    |0000CF;
                       LDA.L DATA8_85DA84,X                 ;85D78A|BF84DA85|85DA84;
                       LDY.W $04E2                          ;85D78E|ACE204  |8504E2;
                       BEQ +                                ;85D791|F001    |85D794;
                       ASL A                                ;85D793|0A      |      ;
 
                     + CLC                                  ;85D794|18      |      ;
                       ADC.L $7E52DC                        ;85D795|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D799|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D79B|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D79F|AFD8527E|7E52D8;
                       TAX                                  ;85D7A3|AA      |      ;
                       LDA.L DATA8_85DA82,X                 ;85D7A4|BF82DA85|85DA82;
                       LDY.W $04E2                          ;85D7A8|ACE204  |8504E2;
                       BEQ +                                ;85D7AB|F001    |85D7AE;
                       ASL A                                ;85D7AD|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D7AE|49FFFF  |      ;
                       INC A                                ;85D7B1|1A      |      ;
                       CLC                                  ;85D7B2|18      |      ;
                       ADC.L $7E52DA                        ;85D7B3|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D7B7|85CF    |0000CF;
                       LDA.L DATA8_85DA84,X                 ;85D7B9|BF84DA85|85DA84;
                       LDY.W $04E2                          ;85D7BD|ACE204  |8504E2;
                       BEQ +                                ;85D7C0|F001    |85D7C3;
                       ASL A                                ;85D7C2|0A      |      ;
 
                     + CLC                                  ;85D7C3|18      |      ;
                       ADC.L $7E52DC                        ;85D7C4|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D7C8|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D7CA|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D7CE|AFD8527E|7E52D8;
                       TAX                                  ;85D7D2|AA      |      ;
                       LDA.L DATA8_85DA84,X                 ;85D7D3|BF84DA85|85DA84;
                       LDY.W $04E2                          ;85D7D7|ACE204  |8504E2;
                       BEQ +                                ;85D7DA|F001    |85D7DD;
                       ASL A                                ;85D7DC|0A      |      ;
 
                     + CLC                                  ;85D7DD|18      |      ;
                       ADC.L $7E52DA                        ;85D7DE|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D7E2|85CF    |0000CF;
                       LDA.L DATA8_85DA82,X                 ;85D7E4|BF82DA85|85DA82;
                       LDY.W $04E2                          ;85D7E8|ACE204  |8504E2;
                       BEQ +                                ;85D7EB|F001    |85D7EE;
                       ASL A                                ;85D7ED|0A      |      ;
 
                     + CLC                                  ;85D7EE|18      |      ;
                       ADC.L $7E52DC                        ;85D7EF|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D7F3|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D7F5|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D7F9|AFD8527E|7E52D8;
                       TAX                                  ;85D7FD|AA      |      ;
                       LDA.L DATA8_85DA84,X                 ;85D7FE|BF84DA85|85DA84;
                       LDY.W $04E2                          ;85D802|ACE204  |8504E2;
                       BEQ +                                ;85D805|F001    |85D808;
                       ASL A                                ;85D807|0A      |      ;
 
                     + CLC                                  ;85D808|18      |      ;
                       ADC.L $7E52DA                        ;85D809|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D80D|85CF    |0000CF;
                       LDA.L DATA8_85DA82,X                 ;85D80F|BF82DA85|85DA82;
                       LDY.W $04E2                          ;85D813|ACE204  |8504E2;
                       BEQ +                                ;85D816|F001    |85D819;
                       ASL A                                ;85D818|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D819|49FFFF  |      ;
                       INC A                                ;85D81C|1A      |      ;
                       CLC                                  ;85D81D|18      |      ;
                       ADC.L $7E52DC                        ;85D81E|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D822|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D824|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D828|AFD8527E|7E52D8;
                       TAX                                  ;85D82C|AA      |      ;
                       LDA.L DATA8_85DA8A,X                 ;85D82D|BF8ADA85|85DA8A;
                       LDY.W $04E2                          ;85D831|ACE204  |8504E2;
                       BEQ +                                ;85D834|F001    |85D837;
                       ASL A                                ;85D836|0A      |      ;
 
                     + CLC                                  ;85D837|18      |      ;
                       ADC.L $7E52DA                        ;85D838|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D83C|85CF    |0000CF;
                       LDA.L DATA8_85DA8C,X                 ;85D83E|BF8CDA85|85DA8C;
                       LDY.W $04E2                          ;85D842|ACE204  |8504E2;
                       BEQ +                                ;85D845|F001    |85D848;
                       ASL A                                ;85D847|0A      |      ;
 
                     + CLC                                  ;85D848|18      |      ;
                       ADC.L $7E52DC                        ;85D849|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D84D|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D84F|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D853|AFD8527E|7E52D8;
                       TAX                                  ;85D857|AA      |      ;
                       LDA.L DATA8_85DA8A,X                 ;85D858|BF8ADA85|85DA8A;
                       LDY.W $04E2                          ;85D85C|ACE204  |8504E2;
                       BEQ +                                ;85D85F|F001    |85D862;
                       ASL A                                ;85D861|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D862|49FFFF  |      ;
                       INC A                                ;85D865|1A      |      ;
                       CLC                                  ;85D866|18      |      ;
                       ADC.L $7E52DA                        ;85D867|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D86B|85CF    |0000CF;
                       LDA.L DATA8_85DA8C,X                 ;85D86D|BF8CDA85|85DA8C;
                       LDY.W $04E2                          ;85D871|ACE204  |8504E2;
                       BEQ +                                ;85D874|F001    |85D877;
                       ASL A                                ;85D876|0A      |      ;
 
                     + CLC                                  ;85D877|18      |      ;
                       ADC.L $7E52DC                        ;85D878|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D87C|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D87E|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D882|AFD8527E|7E52D8;
                       TAX                                  ;85D886|AA      |      ;
                       LDA.L DATA8_85DA8A,X                 ;85D887|BF8ADA85|85DA8A;
                       LDY.W $04E2                          ;85D88B|ACE204  |8504E2;
                       BEQ +                                ;85D88E|F001    |85D891;
                       ASL A                                ;85D890|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D891|49FFFF  |      ;
                       INC A                                ;85D894|1A      |      ;
                       CLC                                  ;85D895|18      |      ;
                       ADC.L $7E52DA                        ;85D896|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D89A|85CF    |0000CF;
                       LDA.L DATA8_85DA8C,X                 ;85D89C|BF8CDA85|85DA8C;
                       LDY.W $04E2                          ;85D8A0|ACE204  |8504E2;
                       BEQ +                                ;85D8A3|F001    |85D8A6;
                       ASL A                                ;85D8A5|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D8A6|49FFFF  |      ;
                       INC A                                ;85D8A9|1A      |      ;
                       CLC                                  ;85D8AA|18      |      ;
                       ADC.L $7E52DC                        ;85D8AB|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D8AF|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D8B1|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D8B5|AFD8527E|7E52D8;
                       TAX                                  ;85D8B9|AA      |      ;
                       LDA.L DATA8_85DA8A,X                 ;85D8BA|BF8ADA85|85DA8A;
                       LDY.W $04E2                          ;85D8BE|ACE204  |8504E2;
                       BEQ +                                ;85D8C1|F001    |85D8C4;
                       ASL A                                ;85D8C3|0A      |      ;
 
                     + CLC                                  ;85D8C4|18      |      ;
                       ADC.L $7E52DA                        ;85D8C5|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D8C9|85CF    |0000CF;
                       LDA.L DATA8_85DA8C,X                 ;85D8CB|BF8CDA85|85DA8C;
                       LDY.W $04E2                          ;85D8CF|ACE204  |8504E2;
                       BEQ +                                ;85D8D2|F001    |85D8D5;
                       ASL A                                ;85D8D4|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D8D5|49FFFF  |      ;
                       INC A                                ;85D8D8|1A      |      ;
                       CLC                                  ;85D8D9|18      |      ;
                       ADC.L $7E52DC                        ;85D8DA|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D8DE|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D8E0|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D8E4|AFD8527E|7E52D8;
                       TAX                                  ;85D8E8|AA      |      ;
                       LDA.L DATA8_85DA86,X                 ;85D8E9|BF86DA85|85DA86;
                       LDY.W $04E2                          ;85D8ED|ACE204  |8504E2;
                       BEQ +                                ;85D8F0|F001    |85D8F3;
                       ASL A                                ;85D8F2|0A      |      ;
 
                     + CLC                                  ;85D8F3|18      |      ;
                       ADC.L $7E52DA                        ;85D8F4|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D8F8|85CF    |0000CF;
                       LDA.L DATA8_85DA88,X                 ;85D8FA|BF88DA85|85DA88;
                       LDY.W $04E2                          ;85D8FE|ACE204  |8504E2;
                       BEQ +                                ;85D901|F001    |85D904;
                       ASL A                                ;85D903|0A      |      ;
 
                     + CLC                                  ;85D904|18      |      ;
                       ADC.L $7E52DC                        ;85D905|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D909|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D90B|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D90F|AFD8527E|7E52D8;
                       TAX                                  ;85D913|AA      |      ;
                       LDA.L DATA8_85DA86,X                 ;85D914|BF86DA85|85DA86;
                       LDY.W $04E2                          ;85D918|ACE204  |8504E2;
                       BEQ +                                ;85D91B|F001    |85D91E;
                       ASL A                                ;85D91D|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D91E|49FFFF  |      ;
                       INC A                                ;85D921|1A      |      ;
                       CLC                                  ;85D922|18      |      ;
                       ADC.L $7E52DA                        ;85D923|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D927|85CF    |0000CF;
                       LDA.L DATA8_85DA88,X                 ;85D929|BF88DA85|85DA88;
                       LDY.W $04E2                          ;85D92D|ACE204  |8504E2;
                       BEQ +                                ;85D930|F001    |85D933;
                       ASL A                                ;85D932|0A      |      ;
 
                     + CLC                                  ;85D933|18      |      ;
                       ADC.L $7E52DC                        ;85D934|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D938|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D93A|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D93E|AFD8527E|7E52D8;
                       TAX                                  ;85D942|AA      |      ;
                       LDA.L DATA8_85DA86,X                 ;85D943|BF86DA85|85DA86;
                       LDY.W $04E2                          ;85D947|ACE204  |8504E2;
                       BEQ +                                ;85D94A|F001    |85D94D;
                       ASL A                                ;85D94C|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D94D|49FFFF  |      ;
                       INC A                                ;85D950|1A      |      ;
                       CLC                                  ;85D951|18      |      ;
                       ADC.L $7E52DA                        ;85D952|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D956|85CF    |0000CF;
                       LDA.L DATA8_85DA88,X                 ;85D958|BF88DA85|85DA88;
                       LDY.W $04E2                          ;85D95C|ACE204  |8504E2;
                       BEQ +                                ;85D95F|F001    |85D962;
                       ASL A                                ;85D961|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D962|49FFFF  |      ;
                       INC A                                ;85D965|1A      |      ;
                       CLC                                  ;85D966|18      |      ;
                       ADC.L $7E52DC                        ;85D967|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D96B|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D96D|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D971|AFD8527E|7E52D8;
                       TAX                                  ;85D975|AA      |      ;
                       LDA.L DATA8_85DA86,X                 ;85D976|BF86DA85|85DA86;
                       LDY.W $04E2                          ;85D97A|ACE204  |8504E2;
                       BEQ +                                ;85D97D|F001    |85D980;
                       ASL A                                ;85D97F|0A      |      ;
 
                     + CLC                                  ;85D980|18      |      ;
                       ADC.L $7E52DA                        ;85D981|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D985|85CF    |0000CF;
                       LDA.L DATA8_85DA88,X                 ;85D987|BF88DA85|85DA88;
                       LDY.W $04E2                          ;85D98B|ACE204  |8504E2;
                       BEQ +                                ;85D98E|F001    |85D991;
                       ASL A                                ;85D990|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D991|49FFFF  |      ;
                       INC A                                ;85D994|1A      |      ;
                       CLC                                  ;85D995|18      |      ;
                       ADC.L $7E52DC                        ;85D996|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D99A|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D99C|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D9A0|AFD8527E|7E52D8;
                       TAX                                  ;85D9A4|AA      |      ;
                       LDA.L DATA8_85DA88,X                 ;85D9A5|BF88DA85|85DA88;
                       LDY.W $04E2                          ;85D9A9|ACE204  |8504E2;
                       BEQ +                                ;85D9AC|F001    |85D9AF;
                       ASL A                                ;85D9AE|0A      |      ;
 
                     + CLC                                  ;85D9AF|18      |      ;
                       ADC.L $7E52DA                        ;85D9B0|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D9B4|85CF    |0000CF;
                       LDA.L DATA8_85DA86,X                 ;85D9B6|BF86DA85|85DA86;
                       LDY.W $04E2                          ;85D9BA|ACE204  |8504E2;
                       BEQ +                                ;85D9BD|F001    |85D9C0;
                       ASL A                                ;85D9BF|0A      |      ;
 
                     + CLC                                  ;85D9C0|18      |      ;
                       ADC.L $7E52DC                        ;85D9C1|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D9C5|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D9C7|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D9CB|AFD8527E|7E52D8;
                       TAX                                  ;85D9CF|AA      |      ;
                       LDA.L DATA8_85DA88,X                 ;85D9D0|BF88DA85|85DA88;
                       LDY.W $04E2                          ;85D9D4|ACE204  |8504E2;
                       BEQ +                                ;85D9D7|F001    |85D9DA;
                       ASL A                                ;85D9D9|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85D9DA|49FFFF  |      ;
                       INC A                                ;85D9DD|1A      |      ;
                       CLC                                  ;85D9DE|18      |      ;
                       ADC.L $7E52DA                        ;85D9DF|6FDA527E|7E52DA;
                       STA.B $CF                            ;85D9E3|85CF    |0000CF;
                       LDA.L DATA8_85DA86,X                 ;85D9E5|BF86DA85|85DA86;
                       LDY.W $04E2                          ;85D9E9|ACE204  |8504E2;
                       BEQ +                                ;85D9EC|F001    |85D9EF;
                       ASL A                                ;85D9EE|0A      |      ;
 
                     + CLC                                  ;85D9EF|18      |      ;
                       ADC.L $7E52DC                        ;85D9F0|6FDC527E|7E52DC;
                       STA.B $D1                            ;85D9F4|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85D9F6|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85D9FA|AFD8527E|7E52D8;
                       TAX                                  ;85D9FE|AA      |      ;
                       LDA.L DATA8_85DA88,X                 ;85D9FF|BF88DA85|85DA88;
                       LDY.W $04E2                          ;85DA03|ACE204  |8504E2;
                       BEQ +                                ;85DA06|F001    |85DA09;
                       ASL A                                ;85DA08|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85DA09|49FFFF  |      ;
                       INC A                                ;85DA0C|1A      |      ;
                       CLC                                  ;85DA0D|18      |      ;
                       ADC.L $7E52DA                        ;85DA0E|6FDA527E|7E52DA;
                       STA.B $CF                            ;85DA12|85CF    |0000CF;
                       LDA.L DATA8_85DA86,X                 ;85DA14|BF86DA85|85DA86;
                       LDY.W $04E2                          ;85DA18|ACE204  |8504E2;
                       BEQ +                                ;85DA1B|F001    |85DA1E;
                       ASL A                                ;85DA1D|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85DA1E|49FFFF  |      ;
                       INC A                                ;85DA21|1A      |      ;
                       CLC                                  ;85DA22|18      |      ;
                       ADC.L $7E52DC                        ;85DA23|6FDC527E|7E52DC;
                       STA.B $D1                            ;85DA27|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85DA29|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85DA2D|AFD8527E|7E52D8;
                       TAX                                  ;85DA31|AA      |      ;
                       LDA.L DATA8_85DA88,X                 ;85DA32|BF88DA85|85DA88;
                       LDY.W $04E2                          ;85DA36|ACE204  |8504E2;
                       BEQ +                                ;85DA39|F001    |85DA3C;
                       ASL A                                ;85DA3B|0A      |      ;
 
                     + CLC                                  ;85DA3C|18      |      ;
                       ADC.L $7E52DA                        ;85DA3D|6FDA527E|7E52DA;
                       STA.B $CF                            ;85DA41|85CF    |0000CF;
                       LDA.L DATA8_85DA86,X                 ;85DA43|BF86DA85|85DA86;
                       LDY.W $04E2                          ;85DA47|ACE204  |8504E2;
                       BEQ +                                ;85DA4A|F001    |85DA4D;
                       ASL A                                ;85DA4C|0A      |      ;
 
                     + EOR.W #$FFFF                         ;85DA4D|49FFFF  |      ;
                       INC A                                ;85DA50|1A      |      ;
                       CLC                                  ;85DA51|18      |      ;
                       ADC.L $7E52DC                        ;85DA52|6FDC527E|7E52DC;
                       STA.B $D1                            ;85DA56|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;85DA58|2255BC80|80BC55;
                       LDA.L $7E52D8                        ;85DA5C|AFD8527E|7E52D8;
                       CLC                                  ;85DA60|18      |      ;
                       ADC.W #$000C                         ;85DA61|690C00  |      ;
                       STA.L $7E52D8                        ;85DA64|8FD8527E|7E52D8;
                       PLB                                  ;85DA68|AB      |      ;
                       RTL                                  ;85DA69|6B      |      ;
 
         DATA8_85DA6A:
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;85DA6A|        |      ;
                       db $08,$09,$09,$0A,$0B,$0C,$0D,$0E   ;85DA72|        |      ;
 
         DATA8_85DA7A:
                       db $00,$04,$00,$06,$00,$08,$00,$0A   ;85DA7A|        |      ;
 
         DATA8_85DA82:
                       db $08,$00                           ;85DA82|        |      ;
 
         DATA8_85DA84:
                       db $00,$00                           ;85DA84|        |      ;
 
         DATA8_85DA86:
                       db $08,$00                           ;85DA86|        |      ;
 
         DATA8_85DA88:
                       db $03,$00                           ;85DA88|        |      ;
 
         DATA8_85DA8A:
                       db $06,$00                           ;85DA8A|        |      ;
 
         DATA8_85DA8C:
                       db $06,$00,$0B,$00,$00,$00,$0A,$00   ;85DA8C|        |      ;
                       db $04,$00,$08,$00,$08,$00,$0D,$00   ;85DA94|        |      ;
                       db $00,$00,$0C,$00,$05,$00,$09,$00   ;85DA9C|        |      ;
                       db $09,$00,$0F,$00,$00,$00,$0E,$00   ;85DAA4|        |      ;
                       db $06,$00,$0B,$00,$0B,$00,$11,$00   ;85DAAC|        |      ;
                       db $00,$00,$10,$00,$06,$00,$0C,$00   ;85DAB4|        |      ;
                       db $0C,$00,$13,$00,$00,$00,$12,$00   ;85DABC|        |      ;
                       db $07,$00,$0D,$00,$0D,$00,$15,$00   ;85DAC4|        |      ;
                       db $00,$00,$13,$00,$08,$00,$0E,$00   ;85DACC|        |      ;
                       db $0E,$00,$16,$00,$00,$00,$14,$00   ;85DAD4|        |      ;
                       db $08,$00,$0F,$00,$0F,$00,$17,$00   ;85DADC|        |      ;
                       db $00,$00,$16,$00,$09,$00,$10,$00   ;85DAE4|        |      ;
                       db $10,$00,$19,$00,$00,$00,$17,$00   ;85DAEC|        |      ;
                       db $09,$00,$11,$00,$11,$00,$1A,$00   ;85DAF4|        |      ;
                       db $00,$00,$18,$00,$09,$00,$12,$00   ;85DAFC|        |      ;
                       db $12,$00,$1B,$00,$00,$00,$19,$00   ;85DB04|        |      ;
                       db $0A,$00,$13,$00,$13,$00,$1B,$00   ;85DB0C|        |      ;
                       db $00,$00,$19,$00,$0A,$00,$13,$00   ;85DB14|        |      ;
                       db $13,$00,$1C,$00,$00,$00,$1A,$00   ;85DB1C|        |      ;
                       db $0B,$00,$14,$00,$14,$00,$1D,$00   ;85DB24|        |      ;
                       db $00,$00,$1B,$00,$0B,$00,$14,$00   ;85DB2C|        |      ;
                       db $14,$00,$1E,$00,$00,$00,$1B,$00   ;85DB34|        |      ;
                       db $0B,$00,$15,$00,$15,$00,$1E,$00   ;85DB3C|        |      ;
                       db $00,$00,$1C,$00,$0B,$00,$15,$00   ;85DB44|        |      ;
                       db $15,$00,$1F,$00,$00,$00,$1D,$00   ;85DB4C|        |      ;
                       db $0C,$00,$16,$00,$16,$00,$1F,$00   ;85DB54|        |      ;
                       db $00,$00,$1D,$00,$0C,$00,$16,$00   ;85DB5C|        |      ;
                       db $16,$00,$20,$00,$00,$00,$1D,$00   ;85DB64|        |      ;
                       db $0C,$00,$16,$00,$16,$00,$20,$00   ;85DB6C|        |      ;
                       db $00,$00,$1E,$00,$0C,$00,$17,$00   ;85DB74|        |      ;
                       db $17,$00,$21,$00,$00,$00,$1E,$00   ;85DB7C|        |      ;
                       db $0C,$00,$17,$00,$17,$00,$21,$00   ;85DB84|        |      ;
                       db $00,$00,$1F,$00,$0C,$00,$17,$00   ;85DB8C|        |      ;
                       db $17,$00,$22,$00,$00,$00,$1F,$00   ;85DB94|        |      ;
                       db $0D,$00,$18,$00,$18,$00,$22,$00   ;85DB9C|        |      ;
                       db $00,$00,$1F,$00,$0D,$00,$18,$00   ;85DBA4|        |      ;
                       db $18,$00,$22,$00,$00,$00,$1F,$00   ;85DBAC|        |      ;
                       db $0D,$00,$18,$00,$18,$00,$22,$00   ;85DBB4|        |      ;
                       db $00,$00,$20,$00,$0D,$00,$18,$00   ;85DBBC|        |      ;
                       db $18,$00,$23,$00,$00,$00,$20,$00   ;85DBC4|        |      ;
                       db $0D,$00,$18,$00,$18,$00,$23,$00   ;85DBCC|        |      ;
                       db $00,$00,$20,$00,$0D,$00,$18,$00   ;85DBD4|        |      ;
                       db $18,$00,$23,$00,$00,$00,$20,$00   ;85DBDC|        |      ;
                       db $0D,$00,$19,$00,$19,$00,$23,$00   ;85DBE4|        |      ;
                       db $00,$00,$20,$00,$0D,$00,$19,$00   ;85DBEC|        |      ;
                       db $19,$00,$23,$00,$00,$00,$21,$00   ;85DBF4|        |      ;
                       db $0D,$00,$19,$00,$19,$00,$23,$00   ;85DBFC|        |      ;
                       db $00,$00,$21,$00,$0D,$00,$19,$00   ;85DC04|        |      ;
                       db $19,$00,$24,$00,$00,$00,$21,$00   ;85DC0C|        |      ;
                       db $0D,$00,$19,$00,$19,$00,$24,$00   ;85DC14|        |      ;
                       db $00,$00,$21,$00,$0D,$00,$19,$00   ;85DC1C|        |      ;
                       db $19,$00,$24,$00,$00,$00,$21,$00   ;85DC24|        |      ;
                       db $0D,$00,$19,$00,$19,$00,$24,$00   ;85DC2C|        |      ;
                       db $00,$00,$21,$00,$0D,$00,$19,$00   ;85DC34|        |      ;
                       db $19,$00,$24,$00,$00,$00,$21,$00   ;85DC3C|        |      ;
                       db $0D,$00,$19,$00,$19,$00,$24,$00   ;85DC44|        |      ;
                       db $00,$00,$21,$00,$0D,$00,$19,$00   ;85DC4C|        |      ;
                       db $19,$00,$24,$00,$00,$00,$21,$00   ;85DC54|        |      ;
                       db $0D,$00,$19,$00,$19,$00,$24,$00   ;85DC5C|        |      ;
                       db $00,$00,$21,$00,$0D,$00,$19,$00   ;85DC64|        |      ;
                       db $19,$00,$24,$00,$00,$00,$21,$00   ;85DC6C|        |      ;
                       db $0D,$00,$19,$00,$19,$00,$00,$00   ;85DC74|        |      ;
                       db $00,$00                           ;85DC7C|        |      ;
 
       CODE_FL_85DC7E:
                       PHB                                  ;85DC7E|8B      |      ;
                       PHK                                  ;85DC7F|4B      |      ;
                       PLB                                  ;85DC80|AB      |      ;
                       REP #$30                             ;85DC81|C230    |      ;
                       LDA.W $04D6                          ;85DC83|ADD604  |8504D6;
                       BEQ +                                ;85DC86|F020    |85DCA8;
                       JSR.W CODE_FN_85DE83                 ;85DC88|2083DE  |85DE83;
                       LDA.L $7E6517                        ;85DC8B|AF17657E|7E6517;
                       BNE ++                               ;85DC8F|D009    |85DC9A;
                       LDA.L GameMode                       ;85DC91|AFFE387E|7E38FE;
                       CMP.W #$0001                         ;85DC95|C90100  |      ;
                       BEQ +++                              ;85DC98|F04D    |85DCE7;
 
                    ++ JSR.W MoveLoseText                   ;85DC9A|202FE0  |85E02F;
                       STY.W $0404                          ;85DC9D|8C0404  |850404;
                       JSR.W MoveLoseText                   ;85DCA0|202FE0  |85E02F;
                       STY.W $0406                          ;85DCA3|8C0604  |850406;
                       PLB                                  ;85DCA6|AB      |      ;
                       RTL                                  ;85DCA7|6B      |      ;
 
 
                     + LDA.L $7E6395                        ;85DCA8|AF95637E|7E6395;
                       BNE +                                ;85DCAC|D006    |85DCB4;
                       JSR.W CODE_FN_85DCE9                 ;85DCAE|20E9DC  |85DCE9;
                       JSR.W CODE_FN_85DD99                 ;85DCB1|2099DD  |85DD99;
 
                     + LDA.L $7E6517                        ;85DCB4|AF17657E|7E6517;
                       BNE +                                ;85DCB8|D009    |85DCC3;
                       LDA.L GameMode                       ;85DCBA|AFFE387E|7E38FE;
                       CMP.W #$0001                         ;85DCBE|C90100  |      ;
                       BEQ +++                              ;85DCC1|F024    |85DCE7;
 
                     + LDA.W $04D2                          ;85DCC3|ADD204  |8504D2;
                       BEQ +                                ;85DCC6|F00E    |85DCD6;
                       JSR.W MoveWinText                    ;85DCC8|206DDF  |85DF6D;
                       STY.W $0406                          ;85DCCB|8C0604  |850406;
                       JSR.W MoveLoseText                   ;85DCCE|202FE0  |85E02F;
                       STY.W $0404                          ;85DCD1|8C0404  |850404;
                       BRA +++                              ;85DCD4|8011    |85DCE7;
 
                     + LDA.W $04D4                          ;85DCD6|ADD404  |8504D4;
                       BEQ +++                              ;85DCD9|F00C    |85DCE7;
                       JSR.W MoveWinText                    ;85DCDB|206DDF  |85DF6D;
                       STY.W $0404                          ;85DCDE|8C0404  |850404;
                       JSR.W MoveLoseText                   ;85DCE1|202FE0  |85E02F;
                       STY.W $0406                          ;85DCE4|8C0604  |850406;
 
                   +++ PLB                                  ;85DCE7|AB      |      ;
                       RTL                                  ;85DCE8|6B      |      ;
 
       CODE_FN_85DCE9:
                       LDA.L $7E64AB                        ;85DCE9|AFAB647E|7E64AB;
                       BEQ +                                ;85DCED|F006    |85DCF5;
                       DEC A                                ;85DCEF|3A      |      ;
                       STA.L $7E64AB                        ;85DCF0|8FAB647E|7E64AB;
                       RTS                                  ;85DCF4|60      |      ;
 
                     + LDA.W #$0004                         ;85DCF5|A90400  |      ;
                       STA.L $7E64AB                        ;85DCF8|8FAB647E|7E64AB;
                       LDA.L $7E64A9                        ;85DCFC|AFA9647E|7E64A9;
                       TAX                                  ;85DD00|AA      |      ;
                       LDA.W DATA8_85DD4C,X                 ;85DD01|BD4CDD  |85DD4C;
                       AND.W #$00FF                         ;85DD04|29FF00  |      ;
                       ASL A                                ;85DD07|0A      |      ;
                       TAX                                  ;85DD08|AA      |      ;
                       LDA.W DATA8_85DD61,X                 ;85DD09|BD61DD  |85DD61;
                       STA.L $7E871E                        ;85DD0C|8F1E877E|7E871E;
                       LDA.W DATA8_85DD63,X                 ;85DD10|BD63DD  |85DD63;
                       STA.L $7E8720                        ;85DD13|8F20877E|7E8720;
                       LDA.W DATA8_85DD65,X                 ;85DD17|BD65DD  |85DD65;
                       STA.L $7E8722                        ;85DD1A|8F22877E|7E8722;
                       LDA.W DATA8_85DD67,X                 ;85DD1E|BD67DD  |85DD67;
                       STA.L $7E8724                        ;85DD21|8F24877E|7E8724;
                       LDA.W DATA8_85DD69,X                 ;85DD25|BD69DD  |85DD69;
                       STA.L $7E8726                        ;85DD28|8F26877E|7E8726;
                       LDA.W DATA8_85DD6B,X                 ;85DD2C|BD6BDD  |85DD6B;
                       STA.L $7E8728                        ;85DD2F|8F28877E|7E8728;
                       LDA.W DATA8_85DD6D,X                 ;85DD33|BD6DDD  |85DD6D;
                       STA.L $7E872A                        ;85DD36|8F2A877E|7E872A;
                       LDA.L $7E64A9                        ;85DD3A|AFA9647E|7E64A9;
                       INC A                                ;85DD3E|1A      |      ;
                       CMP.W #$0015                         ;85DD3F|C91500  |      ;
                       BNE +                                ;85DD42|D003    |85DD47;
                       LDA.W #$0000                         ;85DD44|A90000  |      ;
 
                     + STA.L $7E64A9                        ;85DD47|8FA9647E|7E64A9;
                       RTS                                  ;85DD4B|60      |      ;
 
         DATA8_85DD4C:
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;85DD4C|        |      ;
                       db $08,$09,$0A,$0B,$0C,$0D,$0E,$0F   ;85DD54|        |      ;
                       db $10,$11,$12,$13,$14               ;85DD5C|        |      ;
 
         DATA8_85DD61:
                       db $70,$24                           ;85DD61|        |      ;
 
         DATA8_85DD63:
                       db $70,$24                           ;85DD63|        |      ;
 
         DATA8_85DD65:
                       db $70,$24                           ;85DD65|        |      ;
 
         DATA8_85DD67:
                       db $70,$24                           ;85DD67|        |      ;
 
         DATA8_85DD69:
                       db $70,$24                           ;85DD69|        |      ;
 
         DATA8_85DD6B:
                       db $70,$24                           ;85DD6B|        |      ;
 
         DATA8_85DD6D:
                       db $70,$24,$B5,$34,$DA,$44,$FD,$4C   ;85DD6D|        |      ;
                       db $1F,$55,$1E,$55,$FD,$4C,$DA,$44   ;85DD75|        |      ;
                       db $D9,$40,$D8,$3C,$D7,$38,$B5,$34   ;85DD7D|        |      ;
                       db $B4,$30,$93,$2C,$92,$28,$92,$28   ;85DD85|        |      ;
                       db $92,$28,$92,$28,$92,$28,$92,$28   ;85DD8D|        |      ;
                       db $92,$28,$92,$28                   ;85DD95|        |      ;
 
       CODE_FN_85DD99:
                       LDA.L $7E64AF                        ;85DD99|AFAF647E|7E64AF;
                       BEQ +                                ;85DD9D|F006    |85DDA5;
                       DEC A                                ;85DD9F|3A      |      ;
                       STA.L $7E64AF                        ;85DDA0|8FAF647E|7E64AF;
                       RTS                                  ;85DDA4|60      |      ;
 
                     + LDA.L $7E64AD                        ;85DDA5|AFAD647E|7E64AD;
                       TAX                                  ;85DDA9|AA      |      ;
                       LDA.W DATA8_85DE1D,X                 ;85DDAA|BD1DDE  |85DE1D;
                       AND.W #$00FF                         ;85DDAD|29FF00  |      ;
                       STA.L $7E64AF                        ;85DDB0|8FAF647E|7E64AF;
                       LDA.W DATA8_85DDFF,X                 ;85DDB4|BDFFDD  |85DDFF;
                       AND.W #$00FF                         ;85DDB7|29FF00  |      ;
                       ASL A                                ;85DDBA|0A      |      ;
                       TAX                                  ;85DDBB|AA      |      ;
                       LDA.W DATA8_85DE3B,X                 ;85DDBC|BD3BDE  |85DE3B;
                       STA.L $7E873E                        ;85DDBF|8F3E877E|7E873E;
                       LDA.W DATA8_85DE3D,X                 ;85DDC3|BD3DDE  |85DE3D;
                       STA.L $7E8740                        ;85DDC6|8F40877E|7E8740;
                       LDA.W DATA8_85DE3F,X                 ;85DDCA|BD3FDE  |85DE3F;
                       STA.L $7E8742                        ;85DDCD|8F42877E|7E8742;
                       LDA.W DATA8_85DE41,X                 ;85DDD1|BD41DE  |85DE41;
                       STA.L $7E8744                        ;85DDD4|8F44877E|7E8744;
                       LDA.W DATA8_85DE43,X                 ;85DDD8|BD43DE  |85DE43;
                       STA.L $7E8746                        ;85DDDB|8F46877E|7E8746;
                       LDA.W DATA8_85DE45,X                 ;85DDDF|BD45DE  |85DE45;
                       STA.L $7E8748                        ;85DDE2|8F48877E|7E8748;
                       LDA.W DATA8_85DE47,X                 ;85DDE6|BD47DE  |85DE47;
                       STA.L $7E874A                        ;85DDE9|8F4A877E|7E874A;
                       LDA.L $7E64AD                        ;85DDED|AFAD647E|7E64AD;
                       INC A                                ;85DDF1|1A      |      ;
                       CMP.W #$001E                         ;85DDF2|C91E00  |      ;
                       BNE +                                ;85DDF5|D003    |85DDFA;
                       LDA.W #$0000                         ;85DDF7|A90000  |      ;
 
                     + STA.L $7E64AD                        ;85DDFA|8FAD647E|7E64AD;
                       RTS                                  ;85DDFE|60      |      ;
 
         DATA8_85DDFF:
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;85DDFF|        |      ;
                       db $08,$09,$0A,$0B,$0C,$0D,$0E,$0F   ;85DE07|        |      ;
                       db $10,$11,$12,$13,$14,$15,$16,$17   ;85DE0F|        |      ;
                       db $18,$19,$1A,$1B,$1C,$1D           ;85DE17|        |      ;
 
         DATA8_85DE1D:
                       db $04,$04,$04,$04,$04,$04,$04,$04   ;85DE1D|        |      ;
                       db $04,$04,$04,$04,$04,$04,$04,$04   ;85DE25|        |      ;
                       db $04,$04,$04,$04,$04,$04,$04,$04   ;85DE2D|        |      ;
                       db $04,$04,$05,$06,$07,$23           ;85DE35|        |      ;
 
         DATA8_85DE3B:
                       db $44,$3C                           ;85DE3B|        |      ;
 
         DATA8_85DE3D:
                       db $44,$3C                           ;85DE3D|        |      ;
 
         DATA8_85DE3F:
                       db $44,$3C                           ;85DE3F|        |      ;
 
         DATA8_85DE41:
                       db $44,$3C                           ;85DE41|        |      ;
 
         DATA8_85DE43:
                       db $44,$3C                           ;85DE43|        |      ;
 
         DATA8_85DE45:
                       db $44,$3C                           ;85DE45|        |      ;
 
         DATA8_85DE47:
                       db $44,$3C,$A4,$48,$24,$51,$84,$5D   ;85DE47|        |      ;
                       db $E4,$65,$A4,$76,$C4,$7A,$C4,$7A   ;85DE4F|        |      ;
                       db $C4,$7A,$C4,$7A,$C4,$7A,$C4,$7A   ;85DE57|        |      ;
                       db $C4,$7A,$C4,$7A,$C4,$7A,$C4,$7A   ;85DE5F|        |      ;
                       db $65,$72,$46,$6E,$06,$6A,$E4,$65   ;85DE67|        |      ;
                       db $84,$5D,$24,$51,$A4,$48,$44,$3C   ;85DE6F|        |      ;
                       db $44,$3C,$44,$3C,$44,$3C,$44,$3C   ;85DE77|        |      ;
                       db $44,$3C,$44,$3C                   ;85DE7F|        |      ;
 
       CODE_FN_85DE83:
                       LDA.L $7E64AF                        ;85DE83|AFAF647E|7E64AF;
                       BEQ +                                ;85DE87|F006    |85DE8F;
                       DEC A                                ;85DE89|3A      |      ;
                       STA.L $7E64AF                        ;85DE8A|8FAF647E|7E64AF;
                       RTS                                  ;85DE8E|60      |      ;
 
 
                     + LDA.L $7E64AD                        ;85DE8F|AFAD647E|7E64AD;
                       TAX                                  ;85DE93|AA      |      ;
                       LDA.W DATA8_00DF07,X                 ;85DE94|BD07DF  |00DF07;
                       AND.W #$00FF                         ;85DE97|29FF00  |      ;
                       STA.L $7E64AF                        ;85DE9A|8FAF647E|7E64AF;
                       LDA.W DATA8_00DEE9,X                 ;85DE9E|BDE9DE  |00DEE9;
                       AND.W #$00FF                         ;85DEA1|29FF00  |      ;
                       ASL A                                ;85DEA4|0A      |      ;
                       TAX                                  ;85DEA5|AA      |      ;
                       LDA.W DATA8_00DF25,X                 ;85DEA6|BD25DF  |00DF25;
                       STA.L $7E871E                        ;85DEA9|8F1E877E|7E871E;
                       LDA.W DATA8_00DF27,X                 ;85DEAD|BD27DF  |00DF27;
                       STA.L $7E8720                        ;85DEB0|8F20877E|7E8720;
                       LDA.W DATA8_00DF29,X                 ;85DEB4|BD29DF  |00DF29;
                       STA.L $7E8722                        ;85DEB7|8F22877E|7E8722;
                       LDA.W DATA8_00DF2B,X                 ;85DEBB|BD2BDF  |00DF2B;
                       STA.L $7E8724                        ;85DEBE|8F24877E|7E8724;
                       LDA.W DATA8_00DF2D,X                 ;85DEC2|BD2DDF  |00DF2D;
                       STA.L $7E8726                        ;85DEC5|8F26877E|7E8726;
                       LDA.W DATA8_00DF2F,X                 ;85DEC9|BD2FDF  |00DF2F;
                       STA.L $7E8728                        ;85DECC|8F28877E|7E8728;
                       LDA.W DATA8_00DF31,X                 ;85DED0|BD31DF  |00DF31;
                       STA.L $7E872A                        ;85DED3|8F2A877E|7E872A;
                       LDA.L $7E64AD                        ;85DED7|AFAD647E|7E64AD;
                       INC A                                ;85DEDB|1A      |      ;
                       CMP.W #$001E                         ;85DEDC|C91E00  |      ;
                       BNE +                                ;85DEDF|D003    |85DEE4;
                       LDA.W #$0000                         ;85DEE1|A90000  |      ;
 
                     + STA.L $7E64AD                        ;85DEE4|8FAD647E|7E64AD;
                       RTS                                  ;85DEE8|60      |      ;
 
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;85DEE9|        |      ;
                       db $08,$09,$0A,$0B,$0C,$0D,$0E,$0F   ;85DEF1|        |      ;
                       db $10,$11,$12,$13,$14,$15,$16,$17   ;85DEF9|        |      ;
                       db $18,$19,$1A,$1B,$1C,$1D,$06,$05   ;85DF01|        |      ;
                       db $04,$04,$04,$04,$04,$04,$04,$04   ;85DF09|        |      ;
                       db $04,$04,$04,$04,$04,$04,$04,$04   ;85DF11|        |      ;
                       db $04,$04,$04,$04,$04,$04,$04,$04   ;85DF19|        |      ;
                       db $03,$03,$03,$23,$B8,$34,$B8,$34   ;85DF21|        |      ;
                       db $B8,$34,$B8,$34,$B8,$34,$B8,$34   ;85DF29|        |      ;
                       db $B7,$34,$B9,$3C,$DA,$40,$DC,$48   ;85DF31|        |      ;
                       db $FD,$4C,$FF,$54,$FC,$54,$FA,$54   ;85DF39|        |      ;
                       db $D7,$54,$B4,$54,$B2,$50,$8F,$50   ;85DF41|        |      ;
                       db $6C,$50,$6C,$4C,$6C,$4C,$6C,$4C   ;85DF49|        |      ;
                       db $6C,$4C,$6C,$4C,$6C,$4C,$6C,$4C   ;85DF51|        |      ;
                       db $6E,$48,$90,$44,$92,$40,$94,$3C   ;85DF59|        |      ;
                       db $B6,$38,$B8,$34,$B8,$34,$B8,$34   ;85DF61|        |      ;
                       db $B8,$34,$B8,$34                   ;85DF69|        |      ;
 
          MoveWinText:
                       LDA.L $7E64B1                        ;85DF6D|AFB1647E|7E64B1;
                       TAX                                  ;85DF71|AA      |      ;
                       LDA.W Win_TextBob,X                  ;85DF72|BD97DF  |85DF97;
                       AND.W #$00FF                         ;85DF75|29FF00  |      ;
                       CMP.W #$0080                         ;85DF78|C98000  |      ;
                       BNE +                                ;85DF7B|D007    |85DF84;
                       LDA.W #$0000                         ;85DF7D|A90000  |      ;
                       STA.L $7E64B1                        ;85DF80|8FB1647E|7E64B1;
 
                     + STA.B $00                            ;85DF84|8500    |000000;
                       LDA.W #$0000                         ;85DF86|A90000  |      ;
                       CLC                                  ;85DF89|18      |      ;
                       ADC.B $00                            ;85DF8A|6500    |000000;
                       TAY                                  ;85DF8C|A8      |      ;
                       LDA.L $7E64B1                        ;85DF8D|AFB1647E|7E64B1;
                       INC A                                ;85DF91|1A      |      ;
                       STA.L $7E64B1                        ;85DF92|8FB1647E|7E64B1;
                       RTS                                  ;85DF96|60      |      ;
 
          Win_TextBob:
                       db $01,$03,$04,$06,$08,$0A,$0B,$0C   ;85DF97|        |      ;
                       db $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C   ;85DF9F|        |      ;
                       db $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C   ;85DFA7|        |      ;
                       db $0C,$0C,$0B,$0A,$08,$06,$04,$03   ;85DFAF|        |      ;
                       db $01,$00,$00,$00,$00,$00,$00,$00   ;85DFB7|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85DFBF|        |      ;
                       db $00,$00,$00,$00,$80               ;85DFC7|        |      ;
 
     MoveGameOverText:
                       PHB                                  ;85DFCC|8B      |      ;
                       PHK                                  ;85DFCD|4B      |      ;
                       PLB                                  ;85DFCE|AB      |      ;
                       LDA.L $7E64B1                        ;85DFCF|AFB1647E|7E64B1;
                       TAX                                  ;85DFD3|AA      |      ;
                       LDA.W GameOver_TextBob,X             ;85DFD4|BDFDDF  |85DFFD;
                       AND.W #$00FF                         ;85DFD7|29FF00  |      ;
                       CMP.W #$0080                         ;85DFDA|C98000  |      ;
                       BNE +                                ;85DFDD|D007    |85DFE6;
                       LDA.W #$0000                         ;85DFDF|A90000  |      ;
                       STA.L $7E64B1                        ;85DFE2|8FB1647E|7E64B1;
 
                     + STA.B $00                            ;85DFE6|8500    |000000;
                       LDA.W #$0000                         ;85DFE8|A90000  |      ;
                       CLC                                  ;85DFEB|18      |      ;
                       ADC.B $00                            ;85DFEC|6500    |000000;
                       STA.L $7E633C                        ;85DFEE|8F3C637E|7E633C;
                       LDA.L $7E64B1                        ;85DFF2|AFB1647E|7E64B1;
                       INC A                                ;85DFF6|1A      |      ;
                       STA.L $7E64B1                        ;85DFF7|8FB1647E|7E64B1;
                       PLB                                  ;85DFFB|AB      |      ;
                       RTL                                  ;85DFFC|6B      |      ;
 
     GameOver_TextBob:
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85DFFD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$01,$01   ;85E005|        |      ;
                       db $01,$01,$01,$02,$03,$04,$04,$04   ;85E00D|        |      ;
                       db $04,$04,$05,$05,$05,$05,$05,$05   ;85E015|        |      ;
                       db $05,$05,$05,$05,$05,$05,$04,$04   ;85E01D|        |      ;
                       db $04,$04,$03,$02,$01,$01,$01,$01   ;85E025|        |      ;
                       db $01,$80                           ;85E02D|        |      ;
 
         MoveLoseText:
                       LDA.L $7E64B3                        ;85E02F|AFB3647E|7E64B3;
                       TAX                                  ;85E033|AA      |      ;
                       LDA.W Lose_TextShake,X               ;85E034|BD59E0  |85E059;
                       AND.W #$00FF                         ;85E037|29FF00  |      ;
                       CMP.W #$0080                         ;85E03A|C98000  |      ;
                       BNE +                                ;85E03D|D007    |85E046;
                       LDA.W #$0000                         ;85E03F|A90000  |      ;
                       STA.L $7E64B3                        ;85E042|8FB3647E|7E64B3;
 
                     + STA.B $00                            ;85E046|8500    |000000;
                       LDA.W #$0000                         ;85E048|A90000  |      ;
                       CLC                                  ;85E04B|18      |      ;
                       ADC.B $00                            ;85E04C|6500    |000000;
                       TAY                                  ;85E04E|A8      |      ;
                       LDA.L $7E64B3                        ;85E04F|AFB3647E|7E64B3;
                       INC A                                ;85E053|1A      |      ;
                       STA.L $7E64B3                        ;85E054|8FB3647E|7E64B3;
                       RTS                                  ;85E058|60      |      ;
 
       Lose_TextShake:
                       db $00,$00,$00,$00,$02,$80           ;85E059|        |      ;
 
       CODE_FL_85E05F:
                       PHB                                  ;85E05F|8B      |      ;
                       PHK                                  ;85E060|4B      |      ;
                       PLB                                  ;85E061|AB      |      ;
                       JSL.L CODE_FL_87F25B                 ;85E062|225BF287|87F25B;
                       LDA.W #$0001                         ;85E066|A90100  |      ;
                       STA.W $04E4                          ;85E069|8DE404  |8504E4;
                       LDX.W #$0080                         ;85E06C|A28000  |      ;
                       LDY.W #$00CB                         ;85E06F|A0CB00  |      ;
                       JSL.L CODE_FL_89D5F7                 ;85E072|22F7D589|89D5F7;
                       JSL.L CODE_FL_89D61B                 ;85E076|221BD689|89D61B;
                       LDX.W #$0060                         ;85E07A|A26000  |      ;
                       LDY.W #$00D1                         ;85E07D|A0D100  |      ;
                       JSL.L CODE_FL_89D69F                 ;85E080|229FD689|89D69F;
                       LDA.W #$0060                         ;85E084|A96000  |      ;
                       STA.B $CF                            ;85E087|85CF    |0000CF;
                       LDA.W #$00B4                         ;85E089|A9B400  |      ;
                       STA.B $D1                            ;85E08C|85D1    |0000D1;
                       LDA.W #$0055                         ;85E08E|A95500  |      ;
                       STA.B $D3                            ;85E091|85D3    |0000D3;
                       LDA.W #$8100                         ;85E093|A90081  |      ;
                       STA.B $D6                            ;85E096|85D6    |0000D6;
                       LDA.W #$8000                         ;85E098|A90080  |      ;
                       STA.B $D5                            ;85E09B|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85E09D|A9FFF1  |      ;
                       STA.B $D8                            ;85E0A0|85D8    |0000D8;
                       LDA.W #$0400                         ;85E0A2|A90004  |      ;
                       STA.B $DA                            ;85E0A5|85DA    |0000DA;
                       LDA.L $7E3918                        ;85E0A7|AF18397E|7E3918;
                       BEQ +                                ;85E0AB|F005    |85E0B2;
                       LDA.W #$0600                         ;85E0AD|A90006  |      ;
                       STA.B $DA                            ;85E0B0|85DA    |0000DA;
 
                     + LDA.L $7E6511                        ;85E0B2|AF11657E|7E6511;
                       BEQ +                                ;85E0B6|F006    |85E0BE;
                       LDA.L $7E64B7                        ;85E0B8|AFB7647E|7E64B7;
                       BNE ++                               ;85E0BC|D004    |85E0C2;
 
                     + JSL.L CODE_FL_80BC55                 ;85E0BE|2255BC80|80BC55;
 
                    ++ LDA.W #$00A0                         ;85E0C2|A9A000  |      ;
                       STA.B $CF                            ;85E0C5|85CF    |0000CF;
                       LDA.W #$00B4                         ;85E0C7|A9B400  |      ;
                       STA.B $D1                            ;85E0CA|85D1    |0000D1;
                       LDA.W #$0056                         ;85E0CC|A95600  |      ;
                       STA.B $D3                            ;85E0CF|85D3    |0000D3;
                       LDA.W #$8100                         ;85E0D1|A90081  |      ;
                       STA.B $D6                            ;85E0D4|85D6    |0000D6;
                       LDA.W #$8000                         ;85E0D6|A90080  |      ;
                       STA.B $D5                            ;85E0D9|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85E0DB|A9FFF1  |      ;
                       STA.B $D8                            ;85E0DE|85D8    |0000D8;
                       LDA.W #$0600                         ;85E0E0|A90006  |      ;
                       STA.B $DA                            ;85E0E3|85DA    |0000DA;
                       LDA.L $7E3918                        ;85E0E5|AF18397E|7E3918;
                       BEQ +                                ;85E0E9|F005    |85E0F0;
                       LDA.W #$0400                         ;85E0EB|A90004  |      ;
                       STA.B $DA                            ;85E0EE|85DA    |0000DA;
 
                     + JSL.L CODE_FL_80BC55                 ;85E0F0|2255BC80|80BC55;
                       JSR.W CODE_FN_85E0F9                 ;85E0F4|20F9E0  |85E0F9;
                       PLB                                  ;85E0F7|AB      |      ;
                       RTL                                  ;85E0F8|6B      |      ;
 
       CODE_FN_85E0F9:
                       LDA.L $7E64B5                        ;85E0F9|AFB5647E|7E64B5;
                       BEQ +                                ;85E0FD|F008    |85E107;
                       DEC A                                ;85E0FF|3A      |      ;
                       STA.L $7E64B5                        ;85E100|8FB5647E|7E64B5;
                       JMP.W CODE_JP_85E12C                 ;85E104|4C2CE1  |85E12C;
 
                     + LDA.L $7E64B7                        ;85E107|AFB7647E|7E64B7;
                       TAX                                  ;85E10B|AA      |      ;
                       LDA.L $7E6511                        ;85E10C|AF11657E|7E6511;
                       BEQ +                                ;85E110|F005    |85E117;
                       LDA.W DATA8_85E1C3,X                 ;85E112|BDC3E1  |85E1C3;
                       BRA ++                               ;85E115|8003    |85E11A;
 
                     + LDA.W DATA8_85E1C1,X                 ;85E117|BDC1E1  |85E1C1;
 
                    ++ AND.W #$00FF                         ;85E11A|29FF00  |      ;
                       STA.L $7E64B5                        ;85E11D|8FB5647E|7E64B5;
                       LDA.L $7E64B7                        ;85E121|AFB7647E|7E64B7;
                       EOR.W #$0001                         ;85E125|490100  |      ;
                       STA.L $7E64B7                        ;85E128|8FB7647E|7E64B7;
 
       CODE_JP_85E12C:
                       LDA.W #$0059                         ;85E12C|A95900  |      ;
                       STA.B $D3                            ;85E12F|85D3    |0000D3;
                       LDA.L $7E64B7                        ;85E131|AFB7647E|7E64B7;
                       BEQ +                                ;85E135|F005    |85E13C;
                       LDA.W #$005A                         ;85E137|A95A00  |      ;
                       STA.B $D3                            ;85E13A|85D3    |0000D3;
 
                     + LDA.W #$8100                         ;85E13C|A90081  |      ;
                       STA.B $D6                            ;85E13F|85D6    |0000D6;
                       LDA.W #$8000                         ;85E141|A90080  |      ;
                       STA.B $D5                            ;85E144|85D5    |0000D5;
                       LDA.W #$00B4                         ;85E146|A9B400  |      ;
                       STA.B $D1                            ;85E149|85D1    |0000D1;
                       LDA.W #$F1FF                         ;85E14B|A9FFF1  |      ;
                       STA.B $D8                            ;85E14E|85D8    |0000D8;
                       LDA.L $7E6511                        ;85E150|AF11657E|7E6511;
                       BNE CODE_JP_85E199                   ;85E154|D043    |85E199;
                       LDA.B $B7                            ;85E156|A5B7    |0000B7;
                       AND.W #$2000                         ;85E158|290020  |      ;
                       BEQ +                                ;85E15B|F011    |85E16E;
                       LDA.L $7E3918                        ;85E15D|AF18397E|7E3918;
                       EOR.W #$0001                         ;85E161|490100  |      ;
                       STA.L $7E3918                        ;85E164|8F18397E|7E3918;
                       LDA.W #$0001                         ;85E168|A90100  |      ;
                       STA.W $1988                          ;85E16B|8D8819  |851988;
 
                     + LDA.B $B7                            ;85E16E|A5B7    |0000B7;
                       BIT.W #$0200                         ;85E170|890002  |      ;
                       BEQ +                                ;85E173|F010    |85E185;
                       LDA.W #$0000                         ;85E175|A90000  |      ;
                       STA.L $7E3918                        ;85E178|8F18397E|7E3918;
                       LDA.W #$0001                         ;85E17C|A90100  |      ;
                       STA.W $1988                          ;85E17F|8D8819  |851988;
                       JMP.W CODE_JP_85E199                 ;85E182|4C99E1  |85E199;
 
                     + LDA.B $B7                            ;85E185|A5B7    |0000B7;
                       BIT.W #$0100                         ;85E187|890001  |      ;
                       BEQ CODE_JP_85E199                   ;85E18A|F00D    |85E199;
                       LDA.W #$0001                         ;85E18C|A90100  |      ;
                       STA.L $7E3918                        ;85E18F|8F18397E|7E3918;
                       LDA.W #$0001                         ;85E193|A90100  |      ;
                       STA.W $1988                          ;85E196|8D8819  |851988;
 
       CODE_JP_85E199:
                       LDA.L $7E3918                        ;85E199|AF18397E|7E3918;
                       BNE +                                ;85E19D|D007    |85E1A6;
                       LDA.W #$0060                         ;85E19F|A96000  |      ;
                       STA.B $CF                            ;85E1A2|85CF    |0000CF;
                       BRA ++                               ;85E1A4|8005    |85E1AB;
 
                     + LDA.W #$00A0                         ;85E1A6|A9A000  |      ;
                       STA.B $CF                            ;85E1A9|85CF    |0000CF;
 
                    ++ LDA.W #$0400                         ;85E1AB|A90004  |      ;
                       STA.B $DA                            ;85E1AE|85DA    |0000DA;
                       LDA.L $7E6511                        ;85E1B0|AF11657E|7E6511;
                       BEQ +                                ;85E1B4|F006    |85E1BC;
                       LDA.L $7E64B7                        ;85E1B6|AFB7647E|7E64B7;
                       BNE ++                               ;85E1BA|D004    |85E1C0;
 
                     + JSL.L CODE_FL_80BC55                 ;85E1BC|2255BC80|80BC55;
 
                    ++ RTS                                  ;85E1C0|60      |      ;
 
         DATA8_85E1C1:
                       db $10,$08                           ;85E1C1|        |      ;
 
         DATA8_85E1C3:
                       db $02,$02                           ;85E1C3|        |      ;
                       PHB                                  ;85E1C5|8B      |      ;
                       PHK                                  ;85E1C6|4B      |      ;
                       PLB                                  ;85E1C7|AB      |      ;
                       PHB                                  ;85E1C8|8B      |      ;
                       PHK                                  ;85E1C9|4B      |      ;
                       PLB                                  ;85E1CA|AB      |      ;
                       LDY.W #$E1D5                         ;85E1CB|A0D5E1  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85E1CE|22CAA080|80A0CA;
                       PLB                                  ;85E1D2|AB      |      ;
                       BRA +                                ;85E1D3|8008    |85E1DD;
                       db $00,$2D,$7F,$00,$02,$80,$00,$02   ;85E1D5|        |      ;
 
                     + LDA.L $7E3904                        ;85E1DD|AF04397E|7E3904;
                       INC A                                ;85E1E1|1A      |      ;
                       STA.L $7E3904                        ;85E1E2|8F04397E|7E3904;
                       PLB                                  ;85E1E6|AB      |      ;
                       RTL                                  ;85E1E7|6B      |      ;
                       PHB                                  ;85E1E8|8B      |      ;
                       PHK                                  ;85E1E9|4B      |      ;
                       PLB                                  ;85E1EA|AB      |      ;
                       PHB                                  ;85E1EB|8B      |      ;
                       PHK                                  ;85E1EC|4B      |      ;
                       PLB                                  ;85E1ED|AB      |      ;
                       LDY.W #$E1F8                         ;85E1EE|A0F8E1  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;85E1F1|22CAA080|80A0CA;
                       PLB                                  ;85E1F5|AB      |      ;
                       BRA +                                ;85E1F6|8008    |85E200;
                       db $00,$2F,$7F,$00,$02,$80,$00,$03   ;85E1F8|        |      ;
 
                     + LDA.L $7E3904                        ;85E200|AF04397E|7E3904;
                       INC A                                ;85E204|1A      |      ;
                       STA.L $7E3904                        ;85E205|8F04397E|7E3904;
                       PLB                                  ;85E209|AB      |      ;
                       RTL                                  ;85E20A|6B      |      ;
                       PHB                                  ;85E20B|8B      |      ;
                       PHK                                  ;85E20C|4B      |      ;
                       PLB                                  ;85E20D|AB      |      ;
                       LDA.W #$6318                         ;85E20E|A91863  |      ;
                       STA.L $7E8818                        ;85E211|8F18887E|7E8818;
                       LDA.W #$36F7                         ;85E215|A9F736  |      ;
                       STA.L $7E881A                        ;85E218|8F1A887E|7E881A;
                       LDA.W #$1A36                         ;85E21C|A9361A  |      ;
                       STA.L $7E881C                        ;85E21F|8F1C887E|7E881C;
                       LDA.W #$15B0                         ;85E223|A9B015  |      ;
                       STA.L $7E881E                        ;85E226|8F1E887E|7E881E;
                       LDA.W #$5294                         ;85E22A|A99452  |      ;
                       STA.L $7E8820                        ;85E22D|8F20887E|7E8820;
                       LDA.W #$318C                         ;85E231|A98C31  |      ;
                       STA.L $7E8822                        ;85E234|8F22887E|7E8822;
                       LDA.W #$0000                         ;85E238|A90000  |      ;
                       STA.L $7E8824                        ;85E23B|8F24887E|7E8824;
                       STA.L $7E8826                        ;85E23F|8F26887E|7E8826;
                       LDA.W #$5AD6                         ;85E243|A9D65A  |      ;
                       STA.L $7E8828                        ;85E246|8F28887E|7E8828;
                       LDA.W #$6318                         ;85E24A|A91863  |      ;
                       STA.L $7E882A                        ;85E24D|8F2A887E|7E882A;
                       LDA.W #$5E58                         ;85E251|A9585E  |      ;
                       STA.L $7E882C                        ;85E254|8F2C887E|7E882C;
                       LDA.W #$55D7                         ;85E258|A9D755  |      ;
                       STA.L $7E882E                        ;85E25B|8F2E887E|7E882E;
                       LDA.W #$4915                         ;85E25F|A91549  |      ;
                       STA.L $7E8830                        ;85E262|8F30887E|7E8830;
                       LDA.W #$19ED                         ;85E266|A9ED19  |      ;
                       STA.L $7E8832                        ;85E269|8F32887E|7E8832;
                       LDA.W #$19A8                         ;85E26D|A9A819  |      ;
                       STA.L $7E8834                        ;85E270|8F34887E|7E8834;
                       LDA.W #$0000                         ;85E274|A90000  |      ;
                       STA.L $7E3904                        ;85E277|8F04397E|7E3904;
                       LDA.W #$0001                         ;85E27B|A90100  |      ;
                       STA.W Game_State_State               ;85E27E|8DA202  |8502A2;
                       STA.L $7E654B                        ;85E281|8F4B657E|7E654B;
                       LDA.W #$0018                         ;85E285|A91800  |      ;
                       STA.L $7E6545                        ;85E288|8F45657E|7E6545;
                       LDA.W #$0001                         ;85E28C|A90100  |      ;
                       STA.W $04E4                          ;85E28F|8DE404  |8504E4;
                       PLB                                  ;85E292|AB      |      ;
                       RTL                                  ;85E293|6B      |      ;
 
       CODE_FL_85E294:
                       LDA.W #$8600                         ;85E294|A90086  |      ;
                       STA.B $D6                            ;85E297|85D6    |0000D6;
                       LDA.W #$DA3B                         ;85E299|A93BDA  |      ;
                       STA.B $D5                            ;85E29C|85D5    |0000D5;
                       LDA.W #$F1FF                         ;85E29E|A9FFF1  |      ;
                       STA.B $D8                            ;85E2A1|85D8    |0000D8;
                       LDA.W #$0200                         ;85E2A3|A90002  |      ;
                       STA.B $DA                            ;85E2A6|85DA    |0000DA;
                       LDA.B $A7                            ;85E2A8|A5A7    |0000A7;
                       LSR A                                ;85E2AA|4A      |      ;
                       BCC +                                ;85E2AB|9009    |85E2B6;
                       LDA.L $7E6545                        ;85E2AD|AF45657E|7E6545;
                       DEC A                                ;85E2B1|3A      |      ;
                       STA.L $7E6545                        ;85E2B2|8F45657E|7E6545;
 
                     + LDA.L $7E6545                        ;85E2B6|AF45657E|7E6545;
                       STA.B $D1                            ;85E2BA|85D1    |0000D1;
                       LDA.L $7E6547                        ;85E2BC|AF47657E|7E6547;
                       TAX                                  ;85E2C0|AA      |      ;
                       LDA.L DATA8_85E3C5,X                 ;85E2C1|BFC5E385|85E3C5;
                       AND.W #$00FF                         ;85E2C5|29FF00  |      ;
                       CMP.W #$00FF                         ;85E2C8|C9FF00  |      ;
                       BNE +                                ;85E2CB|D003    |85E2D0;
                       JMP.W CODE_JP_85E3BD                 ;85E2CD|4CBDE3  |85E3BD;
 
                     + CLC                                  ;85E2D0|18      |      ;
                       ADC.W #$000F                         ;85E2D1|690F00  |      ;
                       STA.B $D3                            ;85E2D4|85D3    |0000D3;
                       LDA.W $04D2                          ;85E2D6|ADD204  |8704D2;
                       BEQ +                                ;85E2D9|F05A    |85E335;
                       LDA.L $7E6519                        ;85E2DB|AF19657E|7E6519;
                       BEQ ++                               ;85E2DF|F009    |85E2EA;
                       LDA.W #$0010                         ;85E2E1|A91000  |      ;
                       STA.B $CF                            ;85E2E4|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E2E6|2255BC80|80BC55;
 
                    ++ LDA.L $7E651B                        ;85E2EA|AF1B657E|7E651B;
                       BEQ ++                               ;85E2EE|F009    |85E2F9;
                       LDA.W #$0020                         ;85E2F0|A92000  |      ;
                       STA.B $CF                            ;85E2F3|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E2F5|2255BC80|80BC55;
 
                    ++ LDA.L $7E651D                        ;85E2F9|AF1D657E|7E651D;
                       BEQ ++                               ;85E2FD|F009    |85E308;
                       LDA.W #$0030                         ;85E2FF|A93000  |      ;
                       STA.B $CF                            ;85E302|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E304|2255BC80|80BC55;
 
                    ++ LDA.L $7E651F                        ;85E308|AF1F657E|7E651F;
                       BEQ ++                               ;85E30C|F009    |85E317;
                       LDA.W #$0040                         ;85E30E|A94000  |      ;
                       STA.B $CF                            ;85E311|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E313|2255BC80|80BC55;
 
                    ++ LDA.L $7E6521                        ;85E317|AF21657E|7E6521;
                       BEQ ++                               ;85E31B|F009    |85E326;
                       LDA.W #$0050                         ;85E31D|A95000  |      ;
                       STA.B $CF                            ;85E320|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E322|2255BC80|80BC55;
 
                    ++ LDA.L $7E6523                        ;85E326|AF23657E|7E6523;
                       BEQ +                                ;85E32A|F009    |85E335;
                       LDA.W #$0060                         ;85E32C|A96000  |      ;
                       STA.B $CF                            ;85E32F|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E331|2255BC80|80BC55;
 
                     + LDA.W $04D4                          ;85E335|ADD404  |8704D4;
                       BEQ +                                ;85E338|F05A    |85E394;
                       LDA.L $7E6525                        ;85E33A|AF25657E|7E6525;
                       BEQ ++                               ;85E33E|F009    |85E349;
                       LDA.W #$00A0                         ;85E340|A9A000  |      ;
                       STA.B $CF                            ;85E343|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E345|2255BC80|80BC55;
 
                    ++ LDA.L $7E6527                        ;85E349|AF27657E|7E6527;
                       BEQ ++                               ;85E34D|F009    |85E358;
                       LDA.W #$00B0                         ;85E34F|A9B000  |      ;
                       STA.B $CF                            ;85E352|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E354|2255BC80|80BC55;
 
                    ++ LDA.L $7E6529                        ;85E358|AF29657E|7E6529;
                       BEQ ++                               ;85E35C|F009    |85E367;
                       LDA.W #$00C0                         ;85E35E|A9C000  |      ;
                       STA.B $CF                            ;85E361|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E363|2255BC80|80BC55;
 
                    ++ LDA.L $7E652B                        ;85E367|AF2B657E|7E652B;
                       BEQ ++                               ;85E36B|F009    |85E376;
                       LDA.W #$00D0                         ;85E36D|A9D000  |      ;
                       STA.B $CF                            ;85E370|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E372|2255BC80|80BC55;
 
                    ++ LDA.L $7E652D                        ;85E376|AF2D657E|7E652D;
                       BEQ ++                               ;85E37A|F009    |85E385;
                       LDA.W #$00E0                         ;85E37C|A9E000  |      ;
                       STA.B $CF                            ;85E37F|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E381|2255BC80|80BC55;
 
                    ++ LDA.L $7E652F                        ;85E385|AF2F657E|7E652F;
                       BEQ +                                ;85E389|F009    |85E394;
                       LDA.W #$00F0                         ;85E38B|A9F000  |      ;
                       STA.B $CF                            ;85E38E|85CF    |0000CF;
                       JSL.L CODE_FL_80BC55                 ;85E390|2255BC80|80BC55;
 
                     + LDA.L $7E6549                        ;85E394|AF49657E|7E6549;
                       BNE +                                ;85E398|D019    |85E3B3;
                       LDA.L $7E6547                        ;85E39A|AF47657E|7E6547;
                       TAX                                  ;85E39E|AA      |      ;
                       LDA.L DATA8_85E3CD,X                 ;85E39F|BFCDE385|85E3CD;
                       AND.W #$00FF                         ;85E3A3|29FF00  |      ;
                       STA.L $7E6549                        ;85E3A6|8F49657E|7E6549;
                       LDA.L $7E6547                        ;85E3AA|AF47657E|7E6547;
                       INC A                                ;85E3AE|1A      |      ;
                       STA.L $7E6547                        ;85E3AF|8F47657E|7E6547;
 
                     + LDA.L $7E6549                        ;85E3B3|AF49657E|7E6549;
                       DEC A                                ;85E3B7|3A      |      ;
                       STA.L $7E6549                        ;85E3B8|8F49657E|7E6549;
                       RTL                                  ;85E3BC|6B      |      ;
 
       CODE_JP_85E3BD:
                       LDA.W #$0000                         ;85E3BD|A90000  |      ;
                       STA.L $7E654B                        ;85E3C0|8F4B657E|7E654B;
                       RTL                                  ;85E3C4|6B      |      ;
 
         DATA8_85E3C5:
                       db $00,$01,$02,$03,$04,$05,$06,$FF   ;85E3C5|        |      ;
 
         DATA8_85E3CD:
                       db $08,$06,$06,$07,$06,$06,$06,$FF   ;85E3CD|        |      ;
 
       CODE_FL_85E3D5:
                       LDA.W #$000C                         ;85E3D5|A90C00  |      ;
                       STA.W $03FC                          ;85E3D8|8DFC03  |8703FC;
 
       CODE_JP_85E3DB:
                       LDA.W Board,Y                        ;85E3DB|B97C0F  |870F7C;
                       BIT.W #$5100                         ;85E3DE|890051  |      ;
                       BEQ +                                ;85E3E1|F00A    |85E3ED;
                       AND.W #$AEFF                         ;85E3E3|29FFAE  |      ;
                       STA.W Board,Y                        ;85E3E6|997C0F  |870F7C;
                       JSL.L CODE_FL_85851D                 ;85E3E9|221D8585|85851D;
 
                     + INY                                  ;85E3ED|C8      |      ;
                       INY                                  ;85E3EE|C8      |      ;
                       LDA.W Board,Y                        ;85E3EF|B97C0F  |870F7C;
                       BIT.W #$5100                         ;85E3F2|890051  |      ;
                       BEQ +                                ;85E3F5|F00A    |85E401;
                       AND.W #$AEFF                         ;85E3F7|29FFAE  |      ;
                       STA.W Board,Y                        ;85E3FA|997C0F  |870F7C;
                       JSL.L CODE_FL_85851D                 ;85E3FD|221D8585|85851D;
 
                     + INY                                  ;85E401|C8      |      ;
                       INY                                  ;85E402|C8      |      ;
                       LDA.W Board,Y                        ;85E403|B97C0F  |870F7C;
                       BIT.W #$5100                         ;85E406|890051  |      ;
                       BEQ +                                ;85E409|F00A    |85E415;
                       AND.W #$AEFF                         ;85E40B|29FFAE  |      ;
                       STA.W Board,Y                        ;85E40E|997C0F  |870F7C;
                       JSL.L CODE_FL_85851D                 ;85E411|221D8585|85851D;
 
                     + INY                                  ;85E415|C8      |      ;
                       INY                                  ;85E416|C8      |      ;
                       LDA.W Board,Y                        ;85E417|B97C0F  |870F7C;
                       BIT.W #$5100                         ;85E41A|890051  |      ;
                       BEQ +                                ;85E41D|F00A    |85E429;
                       AND.W #$AEFF                         ;85E41F|29FFAE  |      ;
                       STA.W Board,Y                        ;85E422|997C0F  |870F7C;
                       JSL.L CODE_FL_85851D                 ;85E425|221D8585|85851D;
 
                     + INY                                  ;85E429|C8      |      ;
                       INY                                  ;85E42A|C8      |      ;
                       LDA.W Board,Y                        ;85E42B|B97C0F  |870F7C;
                       BIT.W #$5100                         ;85E42E|890051  |      ;
                       BEQ +                                ;85E431|F00A    |85E43D;
                       AND.W #$AEFF                         ;85E433|29FFAE  |      ;
                       STA.W Board,Y                        ;85E436|997C0F  |870F7C;
                       JSL.L CODE_FL_85851D                 ;85E439|221D8585|85851D;
 
                     + INY                                  ;85E43D|C8      |      ;
                       INY                                  ;85E43E|C8      |      ;
                       LDA.W Board,Y                        ;85E43F|B97C0F  |870F7C;
                       BIT.W #$5100                         ;85E442|890051  |      ;
                       BEQ +                                ;85E445|F00A    |85E451;
                       AND.W #$AEFF                         ;85E447|29FFAE  |      ;
                       STA.W Board,Y                        ;85E44A|997C0F  |870F7C;
                       JSL.L CODE_FL_85851D                 ;85E44D|221D8585|85851D;
 
                     + INY                                  ;85E451|C8      |      ;
                       INY                                  ;85E452|C8      |      ;
                       DEC.W $03FC                          ;85E453|CEFC03  |8703FC;
                       BEQ +                                ;85E456|F009    |85E461;
                       TYA                                  ;85E458|98      |      ;
                       CLC                                  ;85E459|18      |      ;
                       ADC.W #$0004                         ;85E45A|690400  |      ;
                       TAY                                  ;85E45D|A8      |      ;
                       JMP.W CODE_JP_85E3DB                 ;85E45E|4CDBE3  |85E3DB;
 
                     + RTL                                  ;85E461|6B      |      ;
 
         DATA8_85E462:
                       db $00,$04,$07,$0B,$0E,$12,$15,$19   ;85E462|        |      ;
                       db $1C,$20,$24,$28,$2C,$30,$34,$38   ;85E46A|        |      ;
                       db $3C,$40,$44,$48,$4D,$51,$56,$5A   ;85E472|        |      ;
                       db $5F,$63,$68,$6C,$71,$75,$7A,$7F   ;85E47A|        |      ;
                       db $84,$89,$8E,$93,$98,$9D,$A3,$A8   ;85E482|        |      ;
                       db $AE,$B3,$B9,$BF,$C5,$CB,$D1,$D8   ;85E48A|        |      ;
                       db $E0,$FF                           ;85E492|        |      ;
 
         DATA8_85E494:
                       db $FC,$F9,$F6,$F4,$F2,$F1,$F0,$EF   ;85E494|        |      ;
                       db $EF,$EE,$EE,$EE,$EE,$EF,$EF,$F0   ;85E49C|        |      ;
                       db $F1,$F2,$F4,$F6,$F9,$FC,$00,$FD   ;85E4A4|        |      ;
                       db $FB,$F9,$F8,$F7,$F6,$F6,$F6,$F6   ;85E4AC|        |      ;
                       db $F7,$F8,$F9,$FB,$FD,$00,$FE,$FD   ;85E4B4|        |      ;
                       db $FC,$FC,$FC,$FD,$FE,$00,$80       ;85E4BC|        |      ;
 
       CODE_FL_85E4C3:
                       PHB                                  ;85E4C3|8B      |      ;
                       PHK                                  ;85E4C4|4B      |      ;
                       PLB                                  ;85E4C5|AB      |      ;
                       REP #$30                             ;85E4C6|C230    |      ;
                       LDA.B $04                            ;85E4C8|A504    |000004;
                       CMP.W #$000D                         ;85E4CA|C90D00  |      ;
                       BCC +                                ;85E4CD|9003    |85E4D2;
                       LDA.W #$000C                         ;85E4CF|A90C00  |      ;
 
                     + STA.B $00                            ;85E4D2|8500    |000000;
                       STA.B $02                            ;85E4D4|8502    |000002;
                       ASL A                                ;85E4D6|0A      |      ;
                       TAY                                  ;85E4D7|A8      |      ;
                       LDA.W DATA8_85E729,Y                 ;85E4D8|B929E7  |85E729;
                       STA.B $24                            ;85E4DB|8524    |000024;
                       LDX.W $0434                          ;85E4DD|AE3404  |850434;
                       LDY.W #$0000                         ;85E4E0|A00000  |      ;
                       LDA.W $0438                          ;85E4E3|AD3804  |850438;
                       XBA                                  ;85E4E6|EB      |      ;
                       STA.B $06                            ;85E4E7|8506    |000006;
 
       CODE_JP_85E4E9:
                       LDA.B $02                            ;85E4E9|A502    |000002;
                       ASL A                                ;85E4EB|0A      |      ;
                       ASL A                                ;85E4EC|0A      |      ;
                       ASL A                                ;85E4ED|0A      |      ;
                       ASL A                                ;85E4EE|0A      |      ;
                       STA.B $04                            ;85E4EF|8504    |000004;
                       LDA.B $00                            ;85E4F1|A500    |000000;
                       STA.L $7F0000,X                      ;85E4F3|9F00007F|7F0000;
                       LDA.B $04                            ;85E4F7|A504    |000004;
                       ORA.L $7F0000,X                      ;85E4F9|1F00007F|7F0000;
                       STA.L $7F0000,X                      ;85E4FD|9F00007F|7F0000;
                       LDA.B $06                            ;85E501|A506    |000006;
                       ORA.L $7F0000,X                      ;85E503|1F00007F|7F0000;
                       STA.L $7F0000,X                      ;85E507|9F00007F|7F0000;
                       LDA.B $00                            ;85E50B|A500    |000000;
                       STA.L $7F0002,X                      ;85E50D|9F02007F|7F0002;
                       LDA.B $04                            ;85E511|A504    |000004;
                       ORA.L $7F0002,X                      ;85E513|1F02007F|7F0002;
                       STA.L $7F0002,X                      ;85E517|9F02007F|7F0002;
                       LDA.B $06                            ;85E51B|A506    |000006;
                       ORA.L $7F0002,X                      ;85E51D|1F02007F|7F0002;
                       STA.L $7F0002,X                      ;85E521|9F02007F|7F0002;
                       LDA.B $00                            ;85E525|A500    |000000;
                       STA.L $7F0004,X                      ;85E527|9F04007F|7F0004;
                       LDA.B $04                            ;85E52B|A504    |000004;
                       ORA.L $7F0004,X                      ;85E52D|1F04007F|7F0004;
                       STA.L $7F0004,X                      ;85E531|9F04007F|7F0004;
                       LDA.B $06                            ;85E535|A506    |000006;
                       ORA.L $7F0004,X                      ;85E537|1F04007F|7F0004;
                       STA.L $7F0004,X                      ;85E53B|9F04007F|7F0004;
                       LDA.B $00                            ;85E53F|A500    |000000;
                       STA.L $7F0006,X                      ;85E541|9F06007F|7F0006;
                       LDA.B $04                            ;85E545|A504    |000004;
                       ORA.L $7F0006,X                      ;85E547|1F06007F|7F0006;
                       STA.L $7F0006,X                      ;85E54B|9F06007F|7F0006;
                       LDA.B $06                            ;85E54F|A506    |000006;
                       ORA.L $7F0006,X                      ;85E551|1F06007F|7F0006;
                       STA.L $7F0006,X                      ;85E555|9F06007F|7F0006;
                       LDA.B $00                            ;85E559|A500    |000000;
                       STA.L $7F0008,X                      ;85E55B|9F08007F|7F0008;
                       LDA.B $04                            ;85E55F|A504    |000004;
                       ORA.L $7F0008,X                      ;85E561|1F08007F|7F0008;
                       STA.L $7F0008,X                      ;85E565|9F08007F|7F0008;
                       LDA.B $06                            ;85E569|A506    |000006;
                       ORA.L $7F0008,X                      ;85E56B|1F08007F|7F0008;
                       STA.L $7F0008,X                      ;85E56F|9F08007F|7F0008;
                       LDA.B $00                            ;85E573|A500    |000000;
                       STA.L $7F000A,X                      ;85E575|9F0A007F|7F000A;
                       LDA.B $04                            ;85E579|A504    |000004;
                       ORA.L $7F000A,X                      ;85E57B|1F0A007F|7F000A;
                       STA.L $7F000A,X                      ;85E57F|9F0A007F|7F000A;
                       LDA.B $06                            ;85E583|A506    |000006;
                       ORA.L $7F000A,X                      ;85E585|1F0A007F|7F000A;
                       STA.L $7F000A,X                      ;85E589|9F0A007F|7F000A;
                       LDA.B ($24),Y                        ;85E58D|B124    |000024;
                       AND.W #$00FF                         ;85E58F|29FF00  |      ;
                       STA.L $7F1680,X                      ;85E592|9F80167F|7F1680;
                       INY                                  ;85E596|C8      |      ;
                       LDA.B ($24),Y                        ;85E597|B124    |000024;
                       AND.W #$00FF                         ;85E599|29FF00  |      ;
                       STA.L $7F1682,X                      ;85E59C|9F82167F|7F1682;
                       INY                                  ;85E5A0|C8      |      ;
                       LDA.B ($24),Y                        ;85E5A1|B124    |000024;
                       AND.W #$00FF                         ;85E5A3|29FF00  |      ;
                       STA.L $7F1684,X                      ;85E5A6|9F84167F|7F1684;
                       INY                                  ;85E5AA|C8      |      ;
                       LDA.B ($24),Y                        ;85E5AB|B124    |000024;
                       AND.W #$00FF                         ;85E5AD|29FF00  |      ;
                       STA.L $7F1686,X                      ;85E5B0|9F86167F|7F1686;
                       INY                                  ;85E5B4|C8      |      ;
                       LDA.B ($24),Y                        ;85E5B5|B124    |000024;
                       AND.W #$00FF                         ;85E5B7|29FF00  |      ;
                       STA.L $7F1688,X                      ;85E5BA|9F88167F|7F1688;
                       INY                                  ;85E5BE|C8      |      ;
                       LDA.B ($24),Y                        ;85E5BF|B124    |000024;
                       AND.W #$00FF                         ;85E5C1|29FF00  |      ;
                       STA.L $7F168A,X                      ;85E5C4|9F8A167F|7F168A;
                       TXA                                  ;85E5C8|8A      |      ;
                       CLC                                  ;85E5C9|18      |      ;
                       ADC.W #$000C                         ;85E5CA|690C00  |      ;
                       CMP.W #$0B40                         ;85E5CD|C9400B  |      ;
                       BNE +                                ;85E5D0|D001    |85E5D3;
                       TDC                                  ;85E5D2|7B      |      ;
 
                     + TAX                                  ;85E5D3|AA      |      ;
                       DEC.B $02                            ;85E5D4|C602    |000002;
                       INY                                  ;85E5D6|C8      |      ;
                       LDA.B ($24),Y                        ;85E5D7|B124    |000024;
                       AND.W #$00FF                         ;85E5D9|29FF00  |      ;
                       CMP.W #$00FF                         ;85E5DC|C9FF00  |      ;
                       BEQ +                                ;85E5DF|F003    |85E5E4;
                       JMP.W CODE_JP_85E4E9                 ;85E5E1|4CE9E4  |85E4E9;
 
                     + STX.W $0434                          ;85E5E4|8E3404  |850434;
                       LDA.W $0438                          ;85E5E7|AD3804  |850438;
                       CMP.W #$001F                         ;85E5EA|C91F00  |      ;
                       BNE +                                ;85E5ED|D001    |85E5F0;
                       TDC                                  ;85E5EF|7B      |      ;
 
                     + INC A                                ;85E5F0|1A      |      ;
                       STA.W $0438                          ;85E5F1|8D3804  |850438;
                       PLB                                  ;85E5F4|AB      |      ;
                       RTL                                  ;85E5F5|6B      |      ;
 
       CODE_FL_85E5F6:
                       PHB                                  ;85E5F6|8B      |      ;
                       PHK                                  ;85E5F7|4B      |      ;
                       PLB                                  ;85E5F8|AB      |      ;
                       REP #$30                             ;85E5F9|C230    |      ;
                       LDA.B $04                            ;85E5FB|A504    |000004;
                       CMP.W #$000D                         ;85E5FD|C90D00  |      ;
                       BCC +                                ;85E600|9003    |85E605;
                       LDA.W #$000C                         ;85E602|A90C00  |      ;
 
                     + STA.B $00                            ;85E605|8500    |000000;
                       STA.B $02                            ;85E607|8502    |000002;
                       ASL A                                ;85E609|0A      |      ;
                       TAY                                  ;85E60A|A8      |      ;
                       LDA.W DATA8_85E729,Y                 ;85E60B|B929E7  |85E729;
                       STA.B $24                            ;85E60E|8524    |000024;
                       LDX.W $0436                          ;85E610|AE3604  |850436;
                       LDY.W #$0000                         ;85E613|A00000  |      ;
                       LDA.W $043A                          ;85E616|AD3A04  |85043A;
                       XBA                                  ;85E619|EB      |      ;
                       STA.B $06                            ;85E61A|8506    |000006;
 
       CODE_JP_85E61C:
                       LDA.B $02                            ;85E61C|A502    |000002;
                       ASL A                                ;85E61E|0A      |      ;
                       ASL A                                ;85E61F|0A      |      ;
                       ASL A                                ;85E620|0A      |      ;
                       ASL A                                ;85E621|0A      |      ;
                       STA.B $04                            ;85E622|8504    |000004;
                       LDA.B $00                            ;85E624|A500    |000000;
                       STA.L $7F0B40,X                      ;85E626|9F400B7F|7F0B40;
                       LDA.B $04                            ;85E62A|A504    |000004;
                       ORA.L $7F0B40,X                      ;85E62C|1F400B7F|7F0B40;
                       STA.L $7F0B40,X                      ;85E630|9F400B7F|7F0B40;
                       LDA.B $06                            ;85E634|A506    |000006;
                       ORA.L $7F0B40,X                      ;85E636|1F400B7F|7F0B40;
                       STA.L $7F0B40,X                      ;85E63A|9F400B7F|7F0B40;
                       LDA.B $00                            ;85E63E|A500    |000000;
                       STA.L $7F0B42,X                      ;85E640|9F420B7F|7F0B42;
                       LDA.B $04                            ;85E644|A504    |000004;
                       ORA.L $7F0B42,X                      ;85E646|1F420B7F|7F0B42;
                       STA.L $7F0B42,X                      ;85E64A|9F420B7F|7F0B42;
                       LDA.B $06                            ;85E64E|A506    |000006;
                       ORA.L $7F0B42,X                      ;85E650|1F420B7F|7F0B42;
                       STA.L $7F0B42,X                      ;85E654|9F420B7F|7F0B42;
                       LDA.B $00                            ;85E658|A500    |000000;
                       STA.L $7F0B44,X                      ;85E65A|9F440B7F|7F0B44;
                       LDA.B $04                            ;85E65E|A504    |000004;
                       ORA.L $7F0B44,X                      ;85E660|1F440B7F|7F0B44;
                       STA.L $7F0B44,X                      ;85E664|9F440B7F|7F0B44;
                       LDA.B $06                            ;85E668|A506    |000006;
                       ORA.L $7F0B44,X                      ;85E66A|1F440B7F|7F0B44;
                       STA.L $7F0B44,X                      ;85E66E|9F440B7F|7F0B44;
                       LDA.B $00                            ;85E672|A500    |000000;
                       STA.L $7F0B46,X                      ;85E674|9F460B7F|7F0B46;
                       LDA.B $04                            ;85E678|A504    |000004;
                       ORA.L $7F0B46,X                      ;85E67A|1F460B7F|7F0B46;
                       STA.L $7F0B46,X                      ;85E67E|9F460B7F|7F0B46;
                       LDA.B $06                            ;85E682|A506    |000006;
                       ORA.L $7F0B46,X                      ;85E684|1F460B7F|7F0B46;
                       STA.L $7F0B46,X                      ;85E688|9F460B7F|7F0B46;
                       LDA.B $00                            ;85E68C|A500    |000000;
                       STA.L $7F0B48,X                      ;85E68E|9F480B7F|7F0B48;
                       LDA.B $04                            ;85E692|A504    |000004;
                       ORA.L $7F0B48,X                      ;85E694|1F480B7F|7F0B48;
                       STA.L $7F0B48,X                      ;85E698|9F480B7F|7F0B48;
                       LDA.B $06                            ;85E69C|A506    |000006;
                       ORA.L $7F0B48,X                      ;85E69E|1F480B7F|7F0B48;
                       STA.L $7F0B48,X                      ;85E6A2|9F480B7F|7F0B48;
                       LDA.B $00                            ;85E6A6|A500    |000000;
                       STA.L $7F0B4A,X                      ;85E6A8|9F4A0B7F|7F0B4A;
                       LDA.B $04                            ;85E6AC|A504    |000004;
                       ORA.L $7F0B4A,X                      ;85E6AE|1F4A0B7F|7F0B4A;
                       STA.L $7F0B4A,X                      ;85E6B2|9F4A0B7F|7F0B4A;
                       LDA.B $06                            ;85E6B6|A506    |000006;
                       ORA.L $7F0B4A,X                      ;85E6B8|1F4A0B7F|7F0B4A;
                       STA.L $7F0B4A,X                      ;85E6BC|9F4A0B7F|7F0B4A;
                       LDA.B ($24),Y                        ;85E6C0|B124    |000024;
                       AND.W #$00FF                         ;85E6C2|29FF00  |      ;
                       STA.L $7F21C0,X                      ;85E6C5|9FC0217F|7F21C0;
                       INY                                  ;85E6C9|C8      |      ;
                       LDA.B ($24),Y                        ;85E6CA|B124    |000024;
                       AND.W #$00FF                         ;85E6CC|29FF00  |      ;
                       STA.L $7F21C2,X                      ;85E6CF|9FC2217F|7F21C2;
                       INY                                  ;85E6D3|C8      |      ;
                       LDA.B ($24),Y                        ;85E6D4|B124    |000024;
                       AND.W #$00FF                         ;85E6D6|29FF00  |      ;
                       STA.L $7F21C4,X                      ;85E6D9|9FC4217F|7F21C4;
                       INY                                  ;85E6DD|C8      |      ;
                       LDA.B ($24),Y                        ;85E6DE|B124    |000024;
                       AND.W #$00FF                         ;85E6E0|29FF00  |      ;
                       STA.L $7F21C6,X                      ;85E6E3|9FC6217F|7F21C6;
                       INY                                  ;85E6E7|C8      |      ;
                       LDA.B ($24),Y                        ;85E6E8|B124    |000024;
                       AND.W #$00FF                         ;85E6EA|29FF00  |      ;
                       STA.L $7F21C8,X                      ;85E6ED|9FC8217F|7F21C8;
                       INY                                  ;85E6F1|C8      |      ;
                       LDA.B ($24),Y                        ;85E6F2|B124    |000024;
                       AND.W #$00FF                         ;85E6F4|29FF00  |      ;
                       STA.L $7F21CA,X                      ;85E6F7|9FCA217F|7F21CA;
                       TXA                                  ;85E6FB|8A      |      ;
                       CLC                                  ;85E6FC|18      |      ;
                       ADC.W #$000C                         ;85E6FD|690C00  |      ;
                       CMP.W #$0B40                         ;85E700|C9400B  |      ;
                       BNE +                                ;85E703|D001    |85E706;
                       TDC                                  ;85E705|7B      |      ;
 
                     + TAX                                  ;85E706|AA      |      ;
                       DEC.B $02                            ;85E707|C602    |000002;
                       INY                                  ;85E709|C8      |      ;
                       LDA.B ($24),Y                        ;85E70A|B124    |000024;
                       AND.W #$00FF                         ;85E70C|29FF00  |      ;
                       CMP.W #$00FF                         ;85E70F|C9FF00  |      ;
                       BEQ +                                ;85E712|F003    |85E717;
                       JMP.W CODE_JP_85E61C                 ;85E714|4C1CE6  |85E61C;
 
                     + STX.W $0436                          ;85E717|8E3604  |850436;
                       LDA.W $043A                          ;85E71A|AD3A04  |85043A;
                       CMP.W #$001F                         ;85E71D|C91F00  |      ;
                       BNE +                                ;85E720|D001    |85E723;
                       TDC                                  ;85E722|7B      |      ;
 
                     + INC A                                ;85E723|1A      |      ;
                       STA.W $043A                          ;85E724|8D3A04  |85043A;
                       PLB                                  ;85E727|AB      |      ;
                       RTL                                  ;85E728|6B      |      ;
 
         DATA8_85E729:
                       db $43,$E7,$44,$E7,$4B,$E7,$58,$E7   ;85E729|        |      ;
                       db $6B,$E7,$84,$E7,$A3,$E7,$C8,$E7   ;85E731|        |      ;
                       db $F3,$E7,$24,$E8,$5B,$E8,$98,$E8   ;85E739|        |      ;
                       db $DB,$E8,$00,$01,$06,$04,$05,$06   ;85E741|        |      ;
                       db $03,$FF,$07,$08,$09,$0A,$08,$0B   ;85E749|        |      ;
                       db $0C,$0D,$0E,$0F,$0D,$10,$FF,$1B   ;85E751|        |      ;
                       db $1C,$1D,$1C,$1D,$1E,$15,$16,$17   ;85E759|        |      ;
                       db $18,$19,$1A,$11,$12,$13,$12,$13   ;85E761|        |      ;
                       db $14,$FF,$1B,$1C,$1D,$1C,$1D,$1E   ;85E769|        |      ;
                       db $15,$16,$21,$22,$19,$1A,$23,$19   ;85E771|        |      ;
                       db $1F,$20,$16,$24,$0C,$13,$12,$13   ;85E779|        |      ;
                       db $12,$10,$FF,$07,$1D,$1C,$1D,$1C   ;85E781|        |      ;
                       db $0B,$23,$19,$16,$19,$16,$24,$15   ;85E789|        |      ;
                       db $16,$17,$18,$19,$1A,$23,$19,$16   ;85E791|        |      ;
                       db $19,$16,$24,$0C,$13,$12,$13,$12   ;85E799|        |      ;
                       db $10,$FF,$07,$1D,$1C,$1D,$1C,$0B   ;85E7A1|        |      ;
                       db $23,$19,$16,$19,$16,$24,$15,$16   ;85E7A9|        |      ;
                       db $21,$22,$19,$1A,$23,$19,$1F,$20   ;85E7B1|        |      ;
                       db $16,$24,$15,$16,$19,$16,$19,$1A   ;85E7B9|        |      ;
                       db $11,$12,$13,$12,$13,$14,$FF,$1B   ;85E7C1|        |      ;
                       db $1C,$1D,$1C,$1D,$1E,$15,$16,$19   ;85E7C9|        |      ;
                       db $16,$19,$1A,$23,$19,$16,$19,$16   ;85E7D1|        |      ;
                       db $24,$15,$16,$17,$18,$19,$1A,$23   ;85E7D9|        |      ;
                       db $19,$16,$19,$16,$24,$15,$16,$19   ;85E7E1|        |      ;
                       db $16,$19,$1A,$11,$12,$13,$12,$13   ;85E7E9|        |      ;
                       db $14,$FF,$1B,$1C,$1D,$1C,$1D,$1E   ;85E7F1|        |      ;
                       db $15,$16,$19,$16,$19,$1A,$23,$19   ;85E7F9|        |      ;
                       db $16,$19,$16,$24,$15,$16,$21,$22   ;85E801|        |      ;
                       db $19,$1A,$23,$19,$1F,$20,$16,$24   ;85E809|        |      ;
                       db $15,$16,$19,$16,$19,$1A,$23,$19   ;85E811|        |      ;
                       db $16,$19,$16,$24,$0C,$13,$12,$13   ;85E819|        |      ;
                       db $12,$10,$FF,$07,$1D,$1C,$1D,$1C   ;85E821|        |      ;
                       db $0B,$23,$19,$16,$19,$16,$24,$15   ;85E829|        |      ;
                       db $16,$19,$16,$19,$1A,$23,$19,$16   ;85E831|        |      ;
                       db $19,$16,$24,$15,$16,$17,$18,$19   ;85E839|        |      ;
                       db $1A,$23,$19,$16,$19,$16,$24,$15   ;85E841|        |      ;
                       db $16,$19,$16,$19,$1A,$23,$19,$16   ;85E849|        |      ;
                       db $19,$16,$24,$0C,$13,$12,$13,$12   ;85E851|        |      ;
                       db $10,$FF,$07,$1D,$1C,$1D,$1C,$0B   ;85E859|        |      ;
                       db $23,$19,$16,$19,$16,$24,$15,$16   ;85E861|        |      ;
                       db $19,$16,$19,$1A,$23,$19,$16,$19   ;85E869|        |      ;
                       db $16,$24,$15,$16,$21,$22,$19,$1A   ;85E871|        |      ;
                       db $23,$19,$1F,$20,$16,$24,$15,$16   ;85E879|        |      ;
                       db $19,$16,$19,$1A,$23,$19,$16,$19   ;85E881|        |      ;
                       db $16,$24,$15,$16,$19,$16,$19,$1A   ;85E889|        |      ;
                       db $11,$12,$13,$12,$13,$14,$FF,$1B   ;85E891|        |      ;
                       db $1C,$1D,$1C,$1D,$1E,$15,$16,$19   ;85E899|        |      ;
                       db $16,$19,$1A,$23,$19,$16,$19,$16   ;85E8A1|        |      ;
                       db $24,$15,$16,$19,$16,$19,$1A,$23   ;85E8A9|        |      ;
                       db $19,$16,$19,$16,$24,$15,$16,$17   ;85E8B1|        |      ;
                       db $18,$19,$1A,$23,$19,$16,$19,$16   ;85E8B9|        |      ;
                       db $24,$15,$16,$19,$16,$19,$1A,$23   ;85E8C1|        |      ;
                       db $19,$16,$19,$16,$24,$15,$16,$19   ;85E8C9|        |      ;
                       db $16,$19,$1A,$11,$12,$13,$12,$13   ;85E8D1|        |      ;
                       db $14,$FF,$1B,$1C,$1D,$1C,$1D,$1E   ;85E8D9|        |      ;
                       db $15,$16,$19,$16,$19,$1A,$23,$19   ;85E8E1|        |      ;
                       db $16,$19,$16,$24,$15,$16,$19,$16   ;85E8E9|        |      ;
                       db $19,$1A,$23,$19,$16,$19,$16,$24   ;85E8F1|        |      ;
                       db $15,$16,$21,$22,$19,$1A,$23,$19   ;85E8F9|        |      ;
                       db $1F,$20,$16,$24,$15,$16,$19,$16   ;85E901|        |      ;
                       db $19,$1A,$23,$19,$16,$19,$16,$24   ;85E909|        |      ;
                       db $15,$16,$19,$16,$19,$1A,$23,$19   ;85E911|        |      ;
                       db $16,$19,$16,$24,$0C,$13,$12,$13   ;85E919|        |      ;
                       db $12,$10,$FF                       ;85E921|        |      ;
 
          CODE_85E924:
                       PHB                                  ;85E924|8B      |      ;
                       PHK                                  ;85E925|4B      |      ;
                       PLB                                  ;85E926|AB      |      ;
                       PHY                                  ;85E927|5A      |      ;
                       REP #$30                             ;85E928|C230    |      ;
                       STZ.B $00                            ;85E92A|6400    |000000;
                       STZ.B $02                            ;85E92C|6402    |000002;
                       LDX.W #$0000                         ;85E92E|A20000  |      ;
                       LDY.W #$0000                         ;85E931|A00000  |      ;
 
       CODE_JP_85E934:
                       LDA.L $7F0000,X                      ;85E934|BF00007F|7F0000;
                       BNE +                                ;85E938|D003    |85E93D;
                       JMP.W CODE_JP_85E9DF                 ;85E93A|4CDFE9  |85E9DF;
 
                     + LDA.L $7F0001,X                      ;85E93D|BF01007F|7F0001;
                       AND.W #$001F                         ;85E941|291F00  |      ;
                       CMP.B $04                            ;85E944|C504    |000004;
                       BNE +                                ;85E946|D010    |85E958;
                       LDA.L $7F0000,X                      ;85E948|BF00007F|7F0000;
                       DEC A                                ;85E94C|3A      |      ;
                       STA.L $7F0000,X                      ;85E94D|9F00007F|7F0000;
                       JSR.W CODE_FN_85EABC                 ;85E951|20BCEA  |85EABC;
                       STA.L $7F1680,X                      ;85E954|9F80167F|7F1680;
 
                     + LDA.L $7F0003,X                      ;85E958|BF03007F|7F0003;
                       AND.W #$001F                         ;85E95C|291F00  |      ;
                       CMP.B $04                            ;85E95F|C504    |000004;
                       BNE +                                ;85E961|D010    |85E973;
                       LDA.L $7F0002,X                      ;85E963|BF02007F|7F0002;
                       DEC A                                ;85E967|3A      |      ;
                       STA.L $7F0002,X                      ;85E968|9F02007F|7F0002;
                       JSR.W CODE_FN_85EABC                 ;85E96C|20BCEA  |85EABC;
                       STA.L $7F1682,X                      ;85E96F|9F82167F|7F1682;
 
                     + LDA.L $7F0005,X                      ;85E973|BF05007F|7F0005;
                       AND.W #$001F                         ;85E977|291F00  |      ;
                       CMP.B $04                            ;85E97A|C504    |000004;
                       BNE +                                ;85E97C|D010    |85E98E;
                       LDA.L $7F0004,X                      ;85E97E|BF04007F|7F0004;
                       DEC A                                ;85E982|3A      |      ;
                       STA.L $7F0004,X                      ;85E983|9F04007F|7F0004;
                       JSR.W CODE_FN_85EABC                 ;85E987|20BCEA  |85EABC;
                       STA.L $7F1684,X                      ;85E98A|9F84167F|7F1684;
 
                     + LDA.L $7F0007,X                      ;85E98E|BF07007F|7F0007;
                       AND.W #$001F                         ;85E992|291F00  |      ;
                       CMP.B $04                            ;85E995|C504    |000004;
                       BNE +                                ;85E997|D010    |85E9A9;
                       LDA.L $7F0006,X                      ;85E999|BF06007F|7F0006;
                       DEC A                                ;85E99D|3A      |      ;
                       STA.L $7F0006,X                      ;85E99E|9F06007F|7F0006;
                       JSR.W CODE_FN_85EABC                 ;85E9A2|20BCEA  |85EABC;
                       STA.L $7F1686,X                      ;85E9A5|9F86167F|7F1686;
 
                     + LDA.L $7F0009,X                      ;85E9A9|BF09007F|7F0009;
                       AND.W #$001F                         ;85E9AD|291F00  |      ;
                       CMP.B $04                            ;85E9B0|C504    |000004;
                       BNE +                                ;85E9B2|D010    |85E9C4;
                       LDA.L $7F0008,X                      ;85E9B4|BF08007F|7F0008;
                       DEC A                                ;85E9B8|3A      |      ;
                       STA.L $7F0008,X                      ;85E9B9|9F08007F|7F0008;
                       JSR.W CODE_FN_85EABC                 ;85E9BD|20BCEA  |85EABC;
                       STA.L $7F1688,X                      ;85E9C0|9F88167F|7F1688;
 
                     + LDA.L $7F000B,X                      ;85E9C4|BF0B007F|7F000B;
                       AND.W #$001F                         ;85E9C8|291F00  |      ;
                       CMP.B $04                            ;85E9CB|C504    |000004;
                       BNE CODE_JP_85E9DF                   ;85E9CD|D010    |85E9DF;
                       LDA.L $7F000A,X                      ;85E9CF|BF0A007F|7F000A;
                       DEC A                                ;85E9D3|3A      |      ;
                       STA.L $7F000A,X                      ;85E9D4|9F0A007F|7F000A;
                       JSR.W CODE_FN_85EABC                 ;85E9D8|20BCEA  |85EABC;
                       STA.L $7F168A,X                      ;85E9DB|9F8A167F|7F168A;
 
       CODE_JP_85E9DF:
                       TXA                                  ;85E9DF|8A      |      ;
                       CLC                                  ;85E9E0|18      |      ;
                       ADC.W #$000C                         ;85E9E1|690C00  |      ;
                       CMP.W #$0B40                         ;85E9E4|C9400B  |      ;
                       BEQ +                                ;85E9E7|F004    |85E9ED;
                       TAX                                  ;85E9E9|AA      |      ;
                       JMP.W CODE_JP_85E934                 ;85E9EA|4C34E9  |85E934;
 
                     + PLY                                  ;85E9ED|7A      |      ;
                       PLB                                  ;85E9EE|AB      |      ;
                       RTL                                  ;85E9EF|6B      |      ;
 
          CODE_85E9F0:
                       PHB                                  ;85E9F0|8B      |      ;
                       PHK                                  ;85E9F1|4B      |      ;
                       PLB                                  ;85E9F2|AB      |      ;
                       PHY                                  ;85E9F3|5A      |      ;
                       REP #$30                             ;85E9F4|C230    |      ;
                       STZ.B $00                            ;85E9F6|6400    |000000;
                       STZ.B $02                            ;85E9F8|6402    |000002;
                       LDX.W #$0000                         ;85E9FA|A20000  |      ;
                       LDY.W #$0000                         ;85E9FD|A00000  |      ;
 
       CODE_JP_85EA00:
                       LDA.L $7F0B40,X                      ;85EA00|BF400B7F|7F0B40;
                       BNE +                                ;85EA04|D003    |85EA09;
                       JMP.W CODE_JP_85EAAB                 ;85EA06|4CABEA  |85EAAB;
 
                     + LDA.L $7F0B41,X                      ;85EA09|BF410B7F|7F0B41;
                       AND.W #$001F                         ;85EA0D|291F00  |      ;
                       CMP.B $04                            ;85EA10|C504    |000004;
                       BNE +                                ;85EA12|D010    |85EA24;
                       LDA.L $7F0B40,X                      ;85EA14|BF400B7F|7F0B40;
                       DEC A                                ;85EA18|3A      |      ;
                       STA.L $7F0B40,X                      ;85EA19|9F400B7F|7F0B40;
                       JSR.W CODE_FN_85EABC                 ;85EA1D|20BCEA  |85EABC;
                       STA.L $7F21C0,X                      ;85EA20|9FC0217F|7F21C0;
 
                     + LDA.L $7F0B43,X                      ;85EA24|BF430B7F|7F0B43;
                       AND.W #$001F                         ;85EA28|291F00  |      ;
                       CMP.B $04                            ;85EA2B|C504    |000004;
                       BNE +                                ;85EA2D|D010    |85EA3F;
                       LDA.L $7F0B42,X                      ;85EA2F|BF420B7F|7F0B42;
                       DEC A                                ;85EA33|3A      |      ;
                       STA.L $7F0B42,X                      ;85EA34|9F420B7F|7F0B42;
                       JSR.W CODE_FN_85EABC                 ;85EA38|20BCEA  |85EABC;
                       STA.L $7F21C2,X                      ;85EA3B|9FC2217F|7F21C2;
 
                     + LDA.L $7F0B45,X                      ;85EA3F|BF450B7F|7F0B45;
                       AND.W #$001F                         ;85EA43|291F00  |      ;
                       CMP.B $04                            ;85EA46|C504    |000004;
                       BNE +                                ;85EA48|D010    |85EA5A;
                       LDA.L $7F0B44,X                      ;85EA4A|BF440B7F|7F0B44;
                       DEC A                                ;85EA4E|3A      |      ;
                       STA.L $7F0B44,X                      ;85EA4F|9F440B7F|7F0B44;
                       JSR.W CODE_FN_85EABC                 ;85EA53|20BCEA  |85EABC;
                       STA.L $7F21C4,X                      ;85EA56|9FC4217F|7F21C4;
 
                     + LDA.L $7F0B47,X                      ;85EA5A|BF470B7F|7F0B47;
                       AND.W #$001F                         ;85EA5E|291F00  |      ;
                       CMP.B $04                            ;85EA61|C504    |000004;
                       BNE +                                ;85EA63|D010    |85EA75;
                       LDA.L $7F0B46,X                      ;85EA65|BF460B7F|7F0B46;
                       DEC A                                ;85EA69|3A      |      ;
                       STA.L $7F0B46,X                      ;85EA6A|9F460B7F|7F0B46;
                       JSR.W CODE_FN_85EABC                 ;85EA6E|20BCEA  |85EABC;
                       STA.L $7F21C6,X                      ;85EA71|9FC6217F|7F21C6;
 
                     + LDA.L $7F0B49,X                      ;85EA75|BF490B7F|7F0B49;
                       AND.W #$001F                         ;85EA79|291F00  |      ;
                       CMP.B $04                            ;85EA7C|C504    |000004;
                       BNE +                                ;85EA7E|D010    |85EA90;
                       LDA.L $7F0B48,X                      ;85EA80|BF480B7F|7F0B48;
                       DEC A                                ;85EA84|3A      |      ;
                       STA.L $7F0B48,X                      ;85EA85|9F480B7F|7F0B48;
                       JSR.W CODE_FN_85EABC                 ;85EA89|20BCEA  |85EABC;
                       STA.L $7F21C8,X                      ;85EA8C|9FC8217F|7F21C8;
 
                     + LDA.L $7F0B4B,X                      ;85EA90|BF4B0B7F|7F0B4B;
                       AND.W #$001F                         ;85EA94|291F00  |      ;
                       CMP.B $04                            ;85EA97|C504    |000004;
                       BNE CODE_JP_85EAAB                   ;85EA99|D010    |85EAAB;
                       LDA.L $7F0B4A,X                      ;85EA9B|BF4A0B7F|7F0B4A;
                       DEC A                                ;85EA9F|3A      |      ;
                       STA.L $7F0B4A,X                      ;85EAA0|9F4A0B7F|7F0B4A;
                       JSR.W CODE_FN_85EABC                 ;85EAA4|20BCEA  |85EABC;
                       STA.L $7F21CA,X                      ;85EAA7|9FCA217F|7F21CA;
 
       CODE_JP_85EAAB:
                       TXA                                  ;85EAAB|8A      |      ;
                       CLC                                  ;85EAAC|18      |      ;
                       ADC.W #$000C                         ;85EAAD|690C00  |      ;
                       CMP.W #$0B40                         ;85EAB0|C9400B  |      ;
                       BEQ +                                ;85EAB3|F004    |85EAB9;
                       TAX                                  ;85EAB5|AA      |      ;
                       JMP.W CODE_JP_85EA00                 ;85EAB6|4C00EA  |85EA00;
 
                     + PLY                                  ;85EAB9|7A      |      ;
                       PLB                                  ;85EABA|AB      |      ;
                       RTL                                  ;85EABB|6B      |      ;
 
       CODE_FN_85EABC:
                       PHX                                  ;85EABC|DA      |      ;
                       STA.B $00                            ;85EABD|8500    |000000;
                       AND.W #$000F                         ;85EABF|290F00  |      ;
                       ASL A                                ;85EAC2|0A      |      ;
                       TAX                                  ;85EAC3|AA      |      ;
                       LDA.W DATA8_85EAF9,X                 ;85EAC4|BDF9EA  |85EAF9;
                       STA.B $24                            ;85EAC7|8524    |000024;
                       LDA.B $00                            ;85EAC9|A500    |000000;
                       AND.W #$00F0                         ;85EACB|29F000  |      ;
                       LSR A                                ;85EACE|4A      |      ;
                       LSR A                                ;85EACF|4A      |      ;
                       LSR A                                ;85EAD0|4A      |      ;
                       LSR A                                ;85EAD1|4A      |      ;
                       DEC A                                ;85EAD2|3A      |      ;
                       STA.B $00                            ;85EAD3|8500    |000000;
                       ASL A                                ;85EAD5|0A      |      ;
                       ASL A                                ;85EAD6|0A      |      ;
                       CLC                                  ;85EAD7|18      |      ;
                       ADC.B $00                            ;85EAD8|6500    |000000;
                       CLC                                  ;85EADA|18      |      ;
                       ADC.B $00                            ;85EADB|6500    |000000;
                       STA.B $00                            ;85EADD|8500    |000000;
                       LDA.B $02                            ;85EADF|A502    |000002;
                       CLC                                  ;85EAE1|18      |      ;
                       ADC.B $00                            ;85EAE2|6500    |000000;
                       TAY                                  ;85EAE4|A8      |      ;
                       LDA.B ($24),Y                        ;85EAE5|B124    |000024;
                       AND.W #$00FF                         ;85EAE7|29FF00  |      ;
                       TAY                                  ;85EAEA|A8      |      ;
                       LDA.B $02                            ;85EAEB|A502    |000002;
                       INC A                                ;85EAED|1A      |      ;
                       CMP.W #$0006                         ;85EAEE|C90600  |      ;
                       BNE +                                ;85EAF1|D001    |85EAF4;
                       TDC                                  ;85EAF3|7B      |      ;
 
                     + STA.B $02                            ;85EAF4|8502    |000002;
                       TYA                                  ;85EAF6|98      |      ;
                       PLX                                  ;85EAF7|FA      |      ;
                       RTS                                  ;85EAF8|60      |      ;
 
         DATA8_85EAF9:
                       db $13,$EB,$14,$EB,$1B,$EB,$28,$EB   ;85EAF9|        |      ;
                       db $3B,$EB,$54,$EB,$73,$EB,$98,$EB   ;85EB01|        |      ;
                       db $C3,$EB,$F4,$EB,$2B,$EC,$68,$EC   ;85EB09|        |      ;
                       db $AB,$EC,$00,$01,$06,$04,$05,$06   ;85EB11|        |      ;
                       db $03,$FF,$0C,$0D,$0E,$0F,$0D,$10   ;85EB19|        |      ;
                       db $07,$08,$09,$0A,$08,$0B,$FF,$11   ;85EB21|        |      ;
                       db $12,$13,$12,$13,$14,$15,$16,$17   ;85EB29|        |      ;
                       db $18,$19,$1A,$1B,$1C,$1D,$1C,$1D   ;85EB31|        |      ;
                       db $1E,$FF,$0C,$13,$12,$13,$12,$10   ;85EB39|        |      ;
                       db $23,$19,$1F,$20,$16,$24,$15,$16   ;85EB41|        |      ;
                       db $21,$22,$19,$1A,$1B,$1C,$1D,$1C   ;85EB49|        |      ;
                       db $1D,$1E,$FF,$0C,$13,$12,$13,$12   ;85EB51|        |      ;
                       db $10,$23,$19,$16,$19,$16,$24,$15   ;85EB59|        |      ;
                       db $16,$17,$18,$19,$1A,$23,$19,$16   ;85EB61|        |      ;
                       db $19,$16,$24,$07,$1D,$1C,$1D,$1C   ;85EB69|        |      ;
                       db $0B,$FF,$11,$12,$13,$12,$13,$14   ;85EB71|        |      ;
                       db $15,$16,$19,$16,$19,$1A,$23,$19   ;85EB79|        |      ;
                       db $1F,$20,$16,$24,$15,$16,$21,$22   ;85EB81|        |      ;
                       db $19,$1A,$23,$19,$16,$19,$16,$24   ;85EB89|        |      ;
                       db $07,$1D,$1C,$1D,$1C,$0B,$FF,$11   ;85EB91|        |      ;
                       db $12,$13,$12,$13,$14,$15,$16,$19   ;85EB99|        |      ;
                       db $16,$19,$1A,$23,$19,$16,$19,$16   ;85EBA1|        |      ;
                       db $24,$15,$16,$17,$18,$19,$1A,$23   ;85EBA9|        |      ;
                       db $19,$16,$19,$16,$24,$15,$16,$19   ;85EBB1|        |      ;
                       db $16,$19,$1A,$1B,$1C,$1D,$1C,$1D   ;85EBB9|        |      ;
                       db $1E,$FF,$0C,$13,$12,$13,$12,$10   ;85EBC1|        |      ;
                       db $23,$19,$16,$19,$16,$24,$15,$16   ;85EBC9|        |      ;
                       db $19,$16,$19,$1A,$23,$19,$1F,$20   ;85EBD1|        |      ;
                       db $16,$24,$15,$16,$21,$22,$19,$1A   ;85EBD9|        |      ;
                       db $23,$19,$16,$19,$16,$24,$15,$16   ;85EBE1|        |      ;
                       db $19,$16,$19,$1A,$1B,$1C,$1D,$1C   ;85EBE9|        |      ;
                       db $1D,$1E,$FF,$0C,$13,$12,$13,$12   ;85EBF1|        |      ;
                       db $10,$23,$19,$16,$19,$16,$24,$15   ;85EBF9|        |      ;
                       db $16,$19,$16,$19,$1A,$23,$19,$16   ;85EC01|        |      ;
                       db $19,$16,$24,$15,$16,$17,$18,$19   ;85EC09|        |      ;
                       db $1A,$23,$19,$16,$19,$16,$24,$15   ;85EC11|        |      ;
                       db $16,$19,$16,$19,$1A,$23,$19,$16   ;85EC19|        |      ;
                       db $19,$16,$24,$07,$1D,$1C,$1D,$1C   ;85EC21|        |      ;
                       db $0B,$FF,$11,$12,$13,$12,$13,$14   ;85EC29|        |      ;
                       db $15,$16,$19,$16,$19,$1A,$23,$19   ;85EC31|        |      ;
                       db $16,$19,$16,$24,$15,$16,$19,$16   ;85EC39|        |      ;
                       db $19,$1A,$23,$19,$1F,$20,$16,$24   ;85EC41|        |      ;
                       db $15,$16,$21,$22,$19,$1A,$23,$19   ;85EC49|        |      ;
                       db $16,$19,$16,$24,$15,$16,$19,$16   ;85EC51|        |      ;
                       db $19,$1A,$23,$19,$16,$19,$16,$24   ;85EC59|        |      ;
                       db $07,$1D,$1C,$1D,$1C,$0B,$FF,$11   ;85EC61|        |      ;
                       db $12,$13,$12,$13,$14,$15,$16,$19   ;85EC69|        |      ;
                       db $16,$19,$1A,$23,$19,$16,$19,$16   ;85EC71|        |      ;
                       db $24,$15,$16,$19,$16,$19,$1A,$23   ;85EC79|        |      ;
                       db $19,$16,$19,$16,$24,$15,$16,$17   ;85EC81|        |      ;
                       db $18,$19,$1A,$23,$19,$16,$19,$16   ;85EC89|        |      ;
                       db $24,$15,$16,$19,$16,$19,$1A,$23   ;85EC91|        |      ;
                       db $19,$16,$19,$16,$24,$15,$16,$19   ;85EC99|        |      ;
                       db $16,$19,$1A,$1B,$1C,$1D,$1C,$1D   ;85ECA1|        |      ;
                       db $1E,$FF,$0C,$13,$12,$13,$12,$10   ;85ECA9|        |      ;
                       db $23,$19,$16,$19,$16,$24,$15,$16   ;85ECB1|        |      ;
                       db $19,$16,$19,$1A,$23,$19,$16,$19   ;85ECB9|        |      ;
                       db $16,$24,$15,$16,$19,$16,$19,$1A   ;85ECC1|        |      ;
                       db $23,$19,$1F,$20,$16,$24,$15,$16   ;85ECC9|        |      ;
                       db $21,$22,$19,$1A,$23,$19,$16,$19   ;85ECD1|        |      ;
                       db $16,$24,$15,$16,$19,$16,$19,$1A   ;85ECD9|        |      ;
                       db $23,$19,$16,$19,$16,$24,$15,$16   ;85ECE1|        |      ;
                       db $19,$16,$19,$1A,$1B,$1C,$1D,$1C   ;85ECE9|        |      ;
                       db $1D,$1E,$FF                       ;85ECF1|        |      ;
 
       CODE_FL_85ECF4:
                       STZ.B $00                            ;85ECF4|6400    |000000;
                       LDY.W #$000B                         ;85ECF6|A00B00  |      ;
                       LDA.W $0364                          ;85ECF9|AD6403  |820364;
                       SEC                                  ;85ECFC|38      |      ;
                       SBC.W #$0010                         ;85ECFD|E91000  |      ;
                       TAX                                  ;85ED00|AA      |      ;
                       JSR.W CODE_FN_85EE4F                 ;85ED01|204FEE  |85EE4F;
                       TXA                                  ;85ED04|8A      |      ;
                       CLC                                  ;85ED05|18      |      ;
                       ADC.W #$0010                         ;85ED06|691000  |      ;
                       TAX                                  ;85ED09|AA      |      ;
 
       CODE_JP_85ED0A:
                       LDA.W Board,X                        ;85ED0A|BD7C0F  |820F7C;
                       BIT.W #$0C00                         ;85ED0D|89000C  |      ;
                       BEQ +                                ;85ED10|F02C    |85ED3E;
                       LDA.L $7E84F6,X                      ;85ED12|BFF6847E|7E84F6;
                       BIT.W #$8000                         ;85ED16|890080  |      ;
                       BNE +                                ;85ED19|D023    |85ED3E;
                       LDA.W $0D7C,X                        ;85ED1B|BD7C0D  |820D7C;
                       BIT.W #$0020                         ;85ED1E|892000  |      ;
                       BNE +                                ;85ED21|D01B    |85ED3E;
                       LDA.W Board,X                        ;85ED23|BD7C0F  |820F7C;
                       BIT.W #$0400                         ;85ED26|890004  |      ;
                       BNE ++                               ;85ED29|D00A    |85ED35;
                       BIT.W #$0800                         ;85ED2B|890008  |      ;
                       BEQ +                                ;85ED2E|F00E    |85ED3E;
                       LDA.W #$0002                         ;85ED30|A90200  |      ;
                       BRA +++                              ;85ED33|8003    |85ED38;
 
                    ++ LDA.W #$0001                         ;85ED35|A90100  |      ;
 
                   +++ STA.L $7E7CF6,X                      ;85ED38|9FF67C7E|7E7CF6;
                       INC.B $00                            ;85ED3C|E600    |000000;
 
                     + LDA.W $0F7E,X                        ;85ED3E|BD7E0F  |820F7E;
                       BIT.W #$0C00                         ;85ED41|89000C  |      ;
                       BEQ +                                ;85ED44|F02C    |85ED72;
                       LDA.L $7E84F8,X                      ;85ED46|BFF8847E|7E84F8;
                       BIT.W #$8000                         ;85ED4A|890080  |      ;
                       BNE +                                ;85ED4D|D023    |85ED72;
                       LDA.W $0D7E,X                        ;85ED4F|BD7E0D  |820D7E;
                       BIT.W #$0020                         ;85ED52|892000  |      ;
                       BNE +                                ;85ED55|D01B    |85ED72;
                       LDA.W $0F7E,X                        ;85ED57|BD7E0F  |820F7E;
                       BIT.W #$0400                         ;85ED5A|890004  |      ;
                       BNE ++                               ;85ED5D|D00A    |85ED69;
                       BIT.W #$0800                         ;85ED5F|890008  |      ;
                       BEQ +                                ;85ED62|F00E    |85ED72;
                       LDA.W #$0002                         ;85ED64|A90200  |      ;
                       BRA +++                              ;85ED67|8003    |85ED6C;
 
                    ++ LDA.W #$0001                         ;85ED69|A90100  |      ;
 
                   +++ STA.L $7E7CF8,X                      ;85ED6C|9FF87C7E|7E7CF8;
                       INC.B $00                            ;85ED70|E600    |000000;
 
                     + LDA.W $0F80,X                        ;85ED72|BD800F  |820F80;
                       BIT.W #$0C00                         ;85ED75|89000C  |      ;
                       BEQ +                                ;85ED78|F02C    |85EDA6;
                       LDA.L $7E84FA,X                      ;85ED7A|BFFA847E|7E84FA;
                       BIT.W #$8000                         ;85ED7E|890080  |      ;
                       BNE +                                ;85ED81|D023    |85EDA6;
                       LDA.W $0D80,X                        ;85ED83|BD800D  |820D80;
                       BIT.W #$0020                         ;85ED86|892000  |      ;
                       BNE +                                ;85ED89|D01B    |85EDA6;
                       LDA.W $0F80,X                        ;85ED8B|BD800F  |820F80;
                       BIT.W #$0400                         ;85ED8E|890004  |      ;
                       BNE ++                               ;85ED91|D00A    |85ED9D;
                       BIT.W #$0800                         ;85ED93|890008  |      ;
                       BEQ +                                ;85ED96|F00E    |85EDA6;
                       LDA.W #$0002                         ;85ED98|A90200  |      ;
                       BRA +++                              ;85ED9B|8003    |85EDA0;
 
                    ++ LDA.W #$0001                         ;85ED9D|A90100  |      ;
 
                   +++ STA.L $7E7CFA,X                      ;85EDA0|9FFA7C7E|7E7CFA;
                       INC.B $00                            ;85EDA4|E600    |000000;
 
                     + LDA.W $0F82,X                        ;85EDA6|BD820F  |820F82;
                       BIT.W #$0C00                         ;85EDA9|89000C  |      ;
                       BEQ +                                ;85EDAC|F02C    |85EDDA;
                       LDA.L $7E84FC,X                      ;85EDAE|BFFC847E|7E84FC;
                       BIT.W #$8000                         ;85EDB2|890080  |      ;
                       BNE +                                ;85EDB5|D023    |85EDDA;
                       LDA.W $0D82,X                        ;85EDB7|BD820D  |820D82;
                       BIT.W #$0020                         ;85EDBA|892000  |      ;
                       BNE +                                ;85EDBD|D01B    |85EDDA;
                       LDA.W $0F82,X                        ;85EDBF|BD820F  |820F82;
                       BIT.W #$0400                         ;85EDC2|890004  |      ;
                       BNE ++                               ;85EDC5|D00A    |85EDD1;
                       BIT.W #$0800                         ;85EDC7|890008  |      ;
                       BEQ +                                ;85EDCA|F00E    |85EDDA;
                       LDA.W #$0002                         ;85EDCC|A90200  |      ;
                       BRA +++                              ;85EDCF|8003    |85EDD4;
 
                    ++ LDA.W #$0001                         ;85EDD1|A90100  |      ;
 
                   +++ STA.L $7E7CFC,X                      ;85EDD4|9FFC7C7E|7E7CFC;
                       INC.B $00                            ;85EDD8|E600    |000000;
 
                     + LDA.W $0F84,X                        ;85EDDA|BD840F  |820F84;
                       BIT.W #$0C00                         ;85EDDD|89000C  |      ;
                       BEQ +                                ;85EDE0|F02C    |85EE0E;
                       LDA.L $7E84FE,X                      ;85EDE2|BFFE847E|7E84FE;
                       BIT.W #$8000                         ;85EDE6|890080  |      ;
                       BNE +                                ;85EDE9|D023    |85EE0E;
                       LDA.W $0D84,X                        ;85EDEB|BD840D  |820D84;
                       BIT.W #$0020                         ;85EDEE|892000  |      ;
                       BNE +                                ;85EDF1|D01B    |85EE0E;
                       LDA.W $0F84,X                        ;85EDF3|BD840F  |820F84;
                       BIT.W #$0400                         ;85EDF6|890004  |      ;
                       BNE ++                               ;85EDF9|D00A    |85EE05;
                       BIT.W #$0800                         ;85EDFB|890008  |      ;
                       BEQ +                                ;85EDFE|F00E    |85EE0E;
                       LDA.W #$0002                         ;85EE00|A90200  |      ;
                       BRA +++                              ;85EE03|8003    |85EE08;
 
                    ++ LDA.W #$0001                         ;85EE05|A90100  |      ;
 
                   +++ STA.L $7E7CFE,X                      ;85EE08|9FFE7C7E|7E7CFE;
                       INC.B $00                            ;85EE0C|E600    |000000;
 
                     + LDA.W $0F86,X                        ;85EE0E|BD860F  |820F86;
                       BIT.W #$0C00                         ;85EE11|89000C  |      ;
                       BEQ +                                ;85EE14|F02C    |85EE42;
                       LDA.L $7E8500,X                      ;85EE16|BF00857E|7E8500;
                       BIT.W #$8000                         ;85EE1A|890080  |      ;
                       BNE +                                ;85EE1D|D023    |85EE42;
                       LDA.W $0D86,X                        ;85EE1F|BD860D  |820D86;
                       BIT.W #$0020                         ;85EE22|892000  |      ;
                       BNE +                                ;85EE25|D01B    |85EE42;
                       LDA.W $0F86,X                        ;85EE27|BD860F  |820F86;
                       BIT.W #$0400                         ;85EE2A|890004  |      ;
                       BNE ++                               ;85EE2D|D00A    |85EE39;
                       BIT.W #$0800                         ;85EE2F|890008  |      ;
                       BEQ +                                ;85EE32|F00E    |85EE42;
                       LDA.W #$0002                         ;85EE34|A90200  |      ;
                       BRA +++                              ;85EE37|8003    |85EE3C;
 
                    ++ LDA.W #$0001                         ;85EE39|A90100  |      ;
 
                   +++ STA.L $7E7D00,X                      ;85EE3C|9F007D7E|7E7D00;
                       INC.B $00                            ;85EE40|E600    |000000;
 
                     + DEY                                  ;85EE42|88      |      ;
                       BEQ +                                ;85EE43|F009    |85EE4E;
                       TXA                                  ;85EE45|8A      |      ;
                       CLC                                  ;85EE46|18      |      ;
                       ADC.W #$0010                         ;85EE47|691000  |      ;
                       TAX                                  ;85EE4A|AA      |      ;
                       JMP.W CODE_JP_85ED0A                 ;85EE4B|4C0AED  |85ED0A;
 
                     + RTL                                  ;85EE4E|6B      |      ;
 
       CODE_FN_85EE4F:
                       LDA.W Board,X                        ;85EE4F|BD7C0F  |820F7C;
                       BIT.W #$0C00                         ;85EE52|89000C  |      ;
                       BEQ +                                ;85EE55|F036    |85EE8D;
                       CPX.W #$0032                         ;85EE57|E03200  |      ;
                       BEQ ++                               ;85EE5A|F00E    |85EE6A;
                       CPX.W #$0132                         ;85EE5C|E03201  |      ;
                       BEQ ++                               ;85EE5F|F009    |85EE6A;
                       LDA.L $7E84F6,X                      ;85EE61|BFF6847E|7E84F6;
                       BIT.W #$8000                         ;85EE65|890080  |      ;
                       BNE +                                ;85EE68|D023    |85EE8D;
 
                    ++ LDA.W $0D7C,X                        ;85EE6A|BD7C0D  |820D7C;
                       BIT.W #$0020                         ;85EE6D|892000  |      ;
                       BNE +                                ;85EE70|D01B    |85EE8D;
                       LDA.W Board,X                        ;85EE72|BD7C0F  |820F7C;
                       BIT.W #$0400                         ;85EE75|890004  |      ;
                       BNE ++                               ;85EE78|D00A    |85EE84;
                       BIT.W #$0800                         ;85EE7A|890008  |      ;
                       BEQ +                                ;85EE7D|F00E    |85EE8D;
                       LDA.W #$0002                         ;85EE7F|A90200  |      ;
                       BRA +++                              ;85EE82|8003    |85EE87;
 
                    ++ LDA.W #$0001                         ;85EE84|A90100  |      ;
 
                   +++ STA.L $7E7CF6,X                      ;85EE87|9FF67C7E|7E7CF6;
                       INC.B $00                            ;85EE8B|E600    |000000;
 
                     + LDA.W $0F7E,X                        ;85EE8D|BD7E0F  |820F7E;
                       BIT.W #$0C00                         ;85EE90|89000C  |      ;
                       BEQ +                                ;85EE93|F036    |85EECB;
                       CPX.W #$0032                         ;85EE95|E03200  |      ;
                       BEQ ++                               ;85EE98|F00E    |85EEA8;
                       CPX.W #$0132                         ;85EE9A|E03201  |      ;
                       BEQ ++                               ;85EE9D|F009    |85EEA8;
                       LDA.L $7E84F8,X                      ;85EE9F|BFF8847E|7E84F8;
                       BIT.W #$8000                         ;85EEA3|890080  |      ;
                       BNE +                                ;85EEA6|D023    |85EECB;
 
                    ++ LDA.W $0D7E,X                        ;85EEA8|BD7E0D  |820D7E;
                       BIT.W #$0020                         ;85EEAB|892000  |      ;
                       BNE +                                ;85EEAE|D01B    |85EECB;
                       LDA.W $0F7E,X                        ;85EEB0|BD7E0F  |820F7E;
                       BIT.W #$0400                         ;85EEB3|890004  |      ;
                       BNE ++                               ;85EEB6|D00A    |85EEC2;
                       BIT.W #$0800                         ;85EEB8|890008  |      ;
                       BEQ +                                ;85EEBB|F00E    |85EECB;
                       LDA.W #$0002                         ;85EEBD|A90200  |      ;
                       BRA +++                              ;85EEC0|8003    |85EEC5;
 
                    ++ LDA.W #$0001                         ;85EEC2|A90100  |      ;
 
                   +++ STA.L $7E7CF8,X                      ;85EEC5|9FF87C7E|7E7CF8;
                       INC.B $00                            ;85EEC9|E600    |000000;
 
                     + LDA.W $0F80,X                        ;85EECB|BD800F  |820F80;
                       BIT.W #$0C00                         ;85EECE|89000C  |      ;
                       BEQ +                                ;85EED1|F036    |85EF09;
                       CPX.W #$0032                         ;85EED3|E03200  |      ;
                       BEQ ++                               ;85EED6|F00E    |85EEE6;
                       CPX.W #$0132                         ;85EED8|E03201  |      ;
                       BEQ ++                               ;85EEDB|F009    |85EEE6;
                       LDA.L $7E84FA,X                      ;85EEDD|BFFA847E|7E84FA;
                       BIT.W #$8000                         ;85EEE1|890080  |      ;
                       BNE +                                ;85EEE4|D023    |85EF09;
 
                    ++ LDA.W $0D80,X                        ;85EEE6|BD800D  |820D80;
                       BIT.W #$0020                         ;85EEE9|892000  |      ;
                       BNE +                                ;85EEEC|D01B    |85EF09;
                       LDA.W $0F80,X                        ;85EEEE|BD800F  |820F80;
                       BIT.W #$0400                         ;85EEF1|890004  |      ;
                       BNE ++                               ;85EEF4|D00A    |85EF00;
                       BIT.W #$0800                         ;85EEF6|890008  |      ;
                       BEQ +                                ;85EEF9|F00E    |85EF09;
                       LDA.W #$0002                         ;85EEFB|A90200  |      ;
                       BRA +++                              ;85EEFE|8003    |85EF03;
 
                    ++ LDA.W #$0001                         ;85EF00|A90100  |      ;
 
                   +++ STA.L $7E7CFA,X                      ;85EF03|9FFA7C7E|7E7CFA;
                       INC.B $00                            ;85EF07|E600    |000000;
 
                     + LDA.W $0F82,X                        ;85EF09|BD820F  |820F82;
                       BIT.W #$0C00                         ;85EF0C|89000C  |      ;
                       BEQ +                                ;85EF0F|F036    |85EF47;
                       CPX.W #$0032                         ;85EF11|E03200  |      ;
                       BEQ ++                               ;85EF14|F00E    |85EF24;
                       CPX.W #$0132                         ;85EF16|E03201  |      ;
                       BEQ ++                               ;85EF19|F009    |85EF24;
                       LDA.L $7E84FC,X                      ;85EF1B|BFFC847E|7E84FC;
                       BIT.W #$8000                         ;85EF1F|890080  |      ;
                       BNE +                                ;85EF22|D023    |85EF47;
 
                    ++ LDA.W $0D82,X                        ;85EF24|BD820D  |820D82;
                       BIT.W #$0020                         ;85EF27|892000  |      ;
                       BNE +                                ;85EF2A|D01B    |85EF47;
                       LDA.W $0F82,X                        ;85EF2C|BD820F  |820F82;
                       BIT.W #$0400                         ;85EF2F|890004  |      ;
                       BNE ++                               ;85EF32|D00A    |85EF3E;
                       BIT.W #$0800                         ;85EF34|890008  |      ;
                       BEQ +                                ;85EF37|F00E    |85EF47;
                       LDA.W #$0002                         ;85EF39|A90200  |      ;
                       BRA +++                              ;85EF3C|8003    |85EF41;
 
                    ++ LDA.W #$0001                         ;85EF3E|A90100  |      ;
 
                   +++ STA.L $7E7CFC,X                      ;85EF41|9FFC7C7E|7E7CFC;
                       INC.B $00                            ;85EF45|E600    |000000;
 
                     + LDA.W $0F84,X                        ;85EF47|BD840F  |820F84;
                       BIT.W #$0C00                         ;85EF4A|89000C  |      ;
                       BEQ +                                ;85EF4D|F036    |85EF85;
                       CPX.W #$0032                         ;85EF4F|E03200  |      ;
                       BEQ ++                               ;85EF52|F00E    |85EF62;
                       CPX.W #$0132                         ;85EF54|E03201  |      ;
                       BEQ ++                               ;85EF57|F009    |85EF62;
                       LDA.L $7E84FE,X                      ;85EF59|BFFE847E|7E84FE;
                       BIT.W #$8000                         ;85EF5D|890080  |      ;
                       BNE +                                ;85EF60|D023    |85EF85;
 
                    ++ LDA.W $0D84,X                        ;85EF62|BD840D  |820D84;
                       BIT.W #$0020                         ;85EF65|892000  |      ;
                       BNE +                                ;85EF68|D01B    |85EF85;
                       LDA.W $0F84,X                        ;85EF6A|BD840F  |820F84;
                       BIT.W #$0400                         ;85EF6D|890004  |      ;
                       BNE ++                               ;85EF70|D00A    |85EF7C;
                       BIT.W #$0800                         ;85EF72|890008  |      ;
                       BEQ +                                ;85EF75|F00E    |85EF85;
                       LDA.W #$0002                         ;85EF77|A90200  |      ;
                       BRA +++                              ;85EF7A|8003    |85EF7F;
 
                    ++ LDA.W #$0001                         ;85EF7C|A90100  |      ;
 
                   +++ STA.L $7E7CFE,X                      ;85EF7F|9FFE7C7E|7E7CFE;
                       INC.B $00                            ;85EF83|E600    |000000;
 
                     + LDA.W $0F86,X                        ;85EF85|BD860F  |820F86;
                       BIT.W #$0C00                         ;85EF88|89000C  |      ;
                       BEQ +                                ;85EF8B|F036    |85EFC3;
                       CPX.W #$0032                         ;85EF8D|E03200  |      ;
                       BEQ ++                               ;85EF90|F00E    |85EFA0;
                       CPX.W #$0132                         ;85EF92|E03201  |      ;
                       BEQ ++                               ;85EF95|F009    |85EFA0;
                       LDA.L $7E8500,X                      ;85EF97|BF00857E|7E8500;
                       BIT.W #$8000                         ;85EF9B|890080  |      ;
                       BNE +                                ;85EF9E|D023    |85EFC3;
 
                    ++ LDA.W $0D86,X                        ;85EFA0|BD860D  |820D86;
                       BIT.W #$0020                         ;85EFA3|892000  |      ;
                       BNE +                                ;85EFA6|D01B    |85EFC3;
                       LDA.W $0F86,X                        ;85EFA8|BD860F  |820F86;
                       BIT.W #$0400                         ;85EFAB|890004  |      ;
                       BNE ++                               ;85EFAE|D00A    |85EFBA;
                       BIT.W #$0800                         ;85EFB0|890008  |      ;
                       BEQ +                                ;85EFB3|F00E    |85EFC3;
                       LDA.W #$0002                         ;85EFB5|A90200  |      ;
                       BRA +++                              ;85EFB8|8003    |85EFBD;
 
                    ++ LDA.W #$0001                         ;85EFBA|A90100  |      ;
 
                   +++ STA.L $7E7D00,X                      ;85EFBD|9F007D7E|7E7D00;
                       INC.B $00                            ;85EFC1|E600    |000000;
 
                     + RTS                                  ;85EFC3|60      |      ;
 
       CODE_FL_85EFC4:
                       REP #$30                             ;85EFC4|C230    |      ;
                       LDX.W $0360                          ;85EFC6|AE6003  |820360;
                       LDA.W $0364                          ;85EFC9|AD6403  |820364;
                       SEC                                  ;85EFCC|38      |      ;
                       SBC.W #$0010                         ;85EFCD|E91000  |      ;
                       TAY                                  ;85EFD0|A8      |      ;
                       LDA.W Board,Y                        ;85EFD1|B97C0F  |820F7C;
                       BNE +                                ;85EFD4|D01D    |85EFF3;
                       LDA.W $0F7E,Y                        ;85EFD6|B97E0F  |820F7E;
                       BNE +                                ;85EFD9|D018    |85EFF3;
                       LDA.W $0F80,Y                        ;85EFDB|B9800F  |820F80;
                       BNE +                                ;85EFDE|D013    |85EFF3;
                       LDA.W $0F82,Y                        ;85EFE0|B9820F  |820F82;
                       BNE +                                ;85EFE3|D00E    |85EFF3;
                       LDA.W $0F84,Y                        ;85EFE5|B9840F  |820F84;
                       BNE +                                ;85EFE8|D009    |85EFF3;
                       LDA.W $0F86,Y                        ;85EFEA|B9860F  |820F86;
                       BNE +                                ;85EFED|D004    |85EFF3;
                       STZ.W $0424,X                        ;85EFEF|9E2404  |820424;
                       RTL                                  ;85EFF2|6B      |      ;
 
                     + LDA.W #$0001                         ;85EFF3|A90100  |      ;
                       STA.W $0424,X                        ;85EFF6|9D2404  |820424;
                       RTL                                  ;85EFF9|6B      |      ;
                       PHB                                  ;85EFFA|8B      |      ;
                       PHK                                  ;85EFFB|4B      |      ;
                       PLB                                  ;85EFFC|AB      |      ;
                       JSR.W CODE_FN_85F451                 ;85EFFD|2051F4  |85F451;
                       LDX.W $04F0                          ;85F000|AEF004  |8504F0;
                       LDA.W $05B8,X                        ;85F003|BDB805  |8505B8;
                       CMP.W #$0004                         ;85F006|C90400  |      ;
                       BCC +                                ;85F009|902F    |85F03A;
                       CMP.W #$001B                         ;85F00B|C91B00  |      ;
                       BCC ++                               ;85F00E|9005    |85F015;
                       JSR.W CODE_FN_85F0EF                 ;85F010|20EFF0  |85F0EF;
                       BRA +++                              ;85F013|8005    |85F01A;
 
                    ++ ASL A                                ;85F015|0A      |      ;
                       TAX                                  ;85F016|AA      |      ;
                       JSR.W (UNREACH_85F03C,X)             ;85F017|FC3CF0  |85F03C;
 
                   +++ LDX.W $04F0                          ;85F01A|AEF004  |8504F0;
                       LDA.W $05B8,X                        ;85F01D|BDB805  |8505B8;
                       STA.W $0490                          ;85F020|8D9004  |850490;
                       JSL.L CODE_FL_89B456                 ;85F023|2256B489|89B456;
                       LDA.W #$0001                         ;85F027|A90100  |      ;
                       STA.W $04B2                          ;85F02A|8DB204  |8504B2;
                       STA.L $7E8F3C                        ;85F02D|8F3C8F7E|7E8F3C;
                       LDA.L $7E66F0                        ;85F031|AFF0667E|7E66F0;
                       DEC A                                ;85F035|3A      |      ;
                       STA.L $7E66F0                        ;85F036|8FF0667E|7E66F0;
 
                     + PLB                                  ;85F03A|AB      |      ;
                       RTL                                  ;85F03B|6B      |      ;
 
       UNREACH_85F03C:
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F03C|        |      ;
                       dw CODE_85F072                       ;85F044|        |85F072;
                       dw CODE_85F079                       ;85F046|        |85F079;
                       dw CODE_85F080                       ;85F048|        |85F080;
                       dw CODE_85F087                       ;85F04A|        |85F087;
                       dw CODE_85F08E                       ;85F04C|        |85F08E;
                       dw CODE_85F098                       ;85F04E|        |85F098;
                       dw CODE_85F0A4                       ;85F050|        |85F0A4;
                       dw CODE_85F0B0                       ;85F052|        |85F0B0;
                       dw CODE_85F0BA                       ;85F054|        |85F0BA;
                       dw CODE_85F0C6                       ;85F056|        |85F0C6;
                       dw CODE_85F0D3                       ;85F058|        |85F0D3;
                       dw CODE_85F0D3                       ;85F05A|        |85F0D3;
                       dw CODE_85F0D3                       ;85F05C|        |85F0D3;
                       dw CODE_85F0D3                       ;85F05E|        |85F0D3;
                       dw CODE_85F0D3                       ;85F060|        |85F0D3;
                       dw CODE_85F0D3                       ;85F062|        |85F0D3;
                       dw CODE_85F0E1                       ;85F064|        |85F0E1;
                       dw CODE_85F0E1                       ;85F066|        |85F0E1;
                       dw CODE_85F0E1                       ;85F068|        |85F0E1;
                       dw CODE_85F0E1                       ;85F06A|        |85F0E1;
                       dw CODE_85F0E1                       ;85F06C|        |85F0E1;
                       dw CODE_85F0E1                       ;85F06E|        |85F0E1;
                       dw CODE_85F0E1                       ;85F070|        |85F0E1;
 
          CODE_85F072:
                       INC.W $049A                          ;85F072|EE9A04  |85049A;
                       JSR.W CODE_FN_85F0FD                 ;85F075|20FDF0  |85F0FD;
                       RTS                                  ;85F078|60      |      ;
 
          CODE_85F079:
                       INC.W $049E                          ;85F079|EE9E04  |85049E;
                       JSR.W CODE_FN_85F0FD                 ;85F07C|20FDF0  |85F0FD;
                       RTS                                  ;85F07F|60      |      ;
 
          CODE_85F080:
                       INC.W $04A2                          ;85F080|EEA204  |8504A2;
                       JSR.W CODE_FN_85F0FD                 ;85F083|20FDF0  |85F0FD;
                       RTS                                  ;85F086|60      |      ;
 
          CODE_85F087:
                       INC.W $04A6                          ;85F087|EEA604  |8504A6;
                       JSR.W CODE_FN_85F0FD                 ;85F08A|20FDF0  |85F0FD;
                       RTS                                  ;85F08D|60      |      ;
 
          CODE_85F08E:
                       INC.W $049A                          ;85F08E|EE9A04  |85049A;
                       INC.W $049E                          ;85F091|EE9E04  |85049E;
                       JSR.W CODE_FN_85F0FD                 ;85F094|20FDF0  |85F0FD;
                       RTS                                  ;85F097|60      |      ;
 
          CODE_85F098:
                       LDA.W $049E                          ;85F098|AD9E04  |85049E;
                       INC A                                ;85F09B|1A      |      ;
                       INC A                                ;85F09C|1A      |      ;
                       STA.W $049E                          ;85F09D|8D9E04  |85049E;
                       JSR.W CODE_FN_85F129                 ;85F0A0|2029F1  |85F129;
                       RTS                                  ;85F0A3|60      |      ;
 
          CODE_85F0A4:
                       LDA.W $04A2                          ;85F0A4|ADA204  |8504A2;
                       INC A                                ;85F0A7|1A      |      ;
                       INC A                                ;85F0A8|1A      |      ;
                       STA.W $04A2                          ;85F0A9|8DA204  |8504A2;
                       JSR.W CODE_FN_85F129                 ;85F0AC|2029F1  |85F129;
                       RTS                                  ;85F0AF|60      |      ;
 
          CODE_85F0B0:
                       INC.W $04A2                          ;85F0B0|EEA204  |8504A2;
                       INC.W $04A6                          ;85F0B3|EEA604  |8504A6;
                       JSR.W CODE_FN_85F129                 ;85F0B6|2029F1  |85F129;
                       RTS                                  ;85F0B9|60      |      ;
 
 
          CODE_85F0BA:
                       LDA.W $04A6                          ;85F0BA|ADA604  |0004A6;
                       INC A                                ;85F0BD|1A      |      ;
                       INC A                                ;85F0BE|1A      |      ;
                       STA.W $04A6                          ;85F0BF|8DA604  |0004A6;
                       JSR.W CODE_FN_85F129                 ;85F0C2|2029F1  |85F129;
                       RTS                                  ;85F0C5|60      |      ;
 
          CODE_85F0C6:
                       LDA.W $04A6                          ;85F0C6|ADA604  |0004A6;
                       INC A                                ;85F0C9|1A      |      ;
                       INC A                                ;85F0CA|1A      |      ;
                       INC A                                ;85F0CB|1A      |      ;
                       STA.W $04A6                          ;85F0CC|8DA604  |0004A6;
                       JSR.W CODE_FN_85F155                 ;85F0CF|2055F1  |85F155;
                       RTS                                  ;85F0D2|60      |      ;
 
 
          CODE_85F0D3:
                       LDA.W $04A6                          ;85F0D3|ADA604  |0004A6;
                       INC A                                ;85F0D6|1A      |      ;
                       INC A                                ;85F0D7|1A      |      ;
                       INC A                                ;85F0D8|1A      |      ;
                       INC A                                ;85F0D9|1A      |      ;
                       STA.W $04A6                          ;85F0DA|8DA604  |0004A6;
                       JSR.W CODE_FN_85F155                 ;85F0DD|2055F1  |85F155;
                       RTS                                  ;85F0E0|60      |      ;
 
          CODE_85F0E1:
                       LDA.W $04A6                          ;85F0E1|ADA604  |0004A6;
                       CLC                                  ;85F0E4|18      |      ;
                       ADC.W #$0006                         ;85F0E5|690600  |      ;
                       STA.W $04A6                          ;85F0E8|8DA604  |0004A6;
                       JSR.W CODE_FN_85F181                 ;85F0EB|2081F1  |85F181;
                       RTS                                  ;85F0EE|60      |      ;
 
 
       CODE_FN_85F0EF:
                       LDA.W $04A6                          ;85F0EF|ADA604  |8504A6;
                       CLC                                  ;85F0F2|18      |      ;
                       ADC.W #$0008                         ;85F0F3|690800  |      ;
                       STA.W $04A6                          ;85F0F6|8DA604  |8504A6;
                       JSR.W CODE_FN_85F1C2                 ;85F0F9|20C2F1  |85F1C2;
                       RTS                                  ;85F0FC|60      |      ;
 
       CODE_FN_85F0FD:
                       PHB                                  ;85F0FD|8B      |      ;
                       PEA.W $7E00                          ;85F0FE|F4007E  |857E00;
                       PLB                                  ;85F101|AB      |      ;
                       PLB                                  ;85F102|AB      |      ;
                       LDA.W $0356                          ;85F103|AD5603  |7E0356;
                       BNE +                                ;85F106|D005    |85F10D;
                       JSR.W CODE_FN_85F112                 ;85F108|2012F1  |85F112;
                       BRA ++                               ;85F10B|8003    |85F110;
 
                     + JSR.W CODE_FN_85F125                 ;85F10D|2025F1  |85F125;
 
                    ++ PLB                                  ;85F110|AB      |      ;
                       RTS                                  ;85F111|60      |      ;
 
       CODE_FN_85F112:
                       INC.W $8F42                          ;85F112|EE428F  |7E8F42;
                       INC.W $903A                          ;85F115|EE3A90  |7E903A;
                       INC.W $8FC0                          ;85F118|EEC08F  |7E8FC0;
                       INC.W $9048                          ;85F11B|EE4890  |7E9048;
                       LDA.W #$0010                         ;85F11E|A91000  |      ;
                       STA.W $9046                          ;85F121|8D4690  |7E9046;
                       RTS                                  ;85F124|60      |      ;
 
       CODE_FN_85F125:
                       INC.W $8EDC                          ;85F125|EEDC8E  |7E8EDC;
                       RTS                                  ;85F128|60      |      ;
 
       CODE_FN_85F129:
                       PHB                                  ;85F129|8B      |      ;
                       PEA.W $7E00                          ;85F12A|F4007E  |857E00;
                       PLB                                  ;85F12D|AB      |      ;
                       PLB                                  ;85F12E|AB      |      ;
                       LDA.W $0356                          ;85F12F|AD5603  |7E0356;
                       BNE +                                ;85F132|D005    |85F139;
                       JSR.W CODE_FN_85F13E                 ;85F134|203EF1  |85F13E;
                       BRA ++                               ;85F137|8003    |85F13C;
 
                     + JSR.W CODE_FN_85F151                 ;85F139|2051F1  |85F151;
 
                    ++ PLB                                  ;85F13C|AB      |      ;
                       RTS                                  ;85F13D|60      |      ;
 
       CODE_FN_85F13E:
                       INC.W $8F44                          ;85F13E|EE448F  |7E8F44;
                       INC.W $903C                          ;85F141|EE3C90  |7E903C;
                       INC.W $8FC2                          ;85F144|EEC28F  |7E8FC2;
                       INC.W $904A                          ;85F147|EE4A90  |7E904A;
                       LDA.W #$0010                         ;85F14A|A91000  |      ;
                       STA.W $9046                          ;85F14D|8D4690  |7E9046;
                       RTS                                  ;85F150|60      |      ;
 
       CODE_FN_85F151:
                       INC.W $8EDC                          ;85F151|EEDC8E  |7E8EDC;
                       RTS                                  ;85F154|60      |      ;
 
       CODE_FN_85F155:
                       PHB                                  ;85F155|8B      |      ;
                       PEA.W $7E00                          ;85F156|F4007E  |007E00;
                       PLB                                  ;85F159|AB      |      ;
                       PLB                                  ;85F15A|AB      |      ;
                       LDA.W $0356                          ;85F15B|AD5603  |000356;
                       BNE +                                ;85F15E|D005    |85F165;
                       JSR.W CODE_FN_85F16A                 ;85F160|206AF1  |85F16A;
                       BRA ++                               ;85F163|8003    |85F168;
 
                     + JSR.W CODE_FN_85F17D                 ;85F165|207DF1  |85F17D;
 
                    ++ PLB                                  ;85F168|AB      |      ;
                       RTS                                  ;85F169|60      |      ;
 
       CODE_FN_85F16A:
                       INC.W LOOSE_OP_008F46                ;85F16A|EE468F  |008F46;
                       INC.W LOOSE_OP_00903E                ;85F16D|EE3E90  |00903E;
                       INC.W LOOSE_OP_008FC4                ;85F170|EEC48F  |008FC4;
                       INC.W CODE_00904C                    ;85F173|EE4C90  |00904C;
                       LDA.W #$0010                         ;85F176|A91000  |      ;
                       STA.W LOOSE_OP_009046                ;85F179|8D4690  |009046;
                       RTS                                  ;85F17C|60      |      ;
 
       CODE_FN_85F17D:
                       INC.W CODE_008EDC                    ;85F17D|EEDC8E  |008EDC;
                       RTS                                  ;85F180|60      |      ;
 
 
       CODE_FN_85F181:
                       PHB                                  ;85F181|8B      |      ;
                       PEA.W $7E00                          ;85F182|F4007E  |007E00;
                       PLB                                  ;85F185|AB      |      ;
                       PLB                                  ;85F186|AB      |      ;
                       LDA.W $0356                          ;85F187|AD5603  |000356;
                       BNE +                                ;85F18A|D005    |85F191;
                       JSR.W CODE_FN_85F196                 ;85F18C|2096F1  |85F196;
                       BRA ++                               ;85F18F|8003    |85F194;
 
 
                     + JSR.W CODE_FN_85F1B9                 ;85F191|20B9F1  |85F1B9;
 
                    ++ PLB                                  ;85F194|AB      |      ;
                       RTS                                  ;85F195|60      |      ;
 
 
       CODE_FN_85F196:
                       LDA.W LOOSE_OP_008F46                ;85F196|AD468F  |008F46;
                       INC A                                ;85F199|1A      |      ;
                       INC A                                ;85F19A|1A      |      ;
                       STA.W LOOSE_OP_008F46                ;85F19B|8D468F  |008F46;
                       LDA.W LOOSE_OP_00903E                ;85F19E|AD3E90  |00903E;
                       INC A                                ;85F1A1|1A      |      ;
                       INC A                                ;85F1A2|1A      |      ;
                       STA.W LOOSE_OP_00903E                ;85F1A3|8D3E90  |00903E;
                       LDA.W LOOSE_OP_008FC4                ;85F1A6|ADC48F  |008FC4;
                       INC A                                ;85F1A9|1A      |      ;
                       INC A                                ;85F1AA|1A      |      ;
                       STA.W LOOSE_OP_008FC4                ;85F1AB|8DC48F  |008FC4;
                       INC.W CODE_00904C                    ;85F1AE|EE4C90  |00904C;
                       LDA.W #$0010                         ;85F1B1|A91000  |      ;
                       STA.L $7E9046                        ;85F1B4|8F46907E|7E9046;
                       RTS                                  ;85F1B8|60      |      ;
 
 
       CODE_FN_85F1B9:
                       LDA.W CODE_008EDC                    ;85F1B9|ADDC8E  |008EDC;
                       INC A                                ;85F1BC|1A      |      ;
                       INC A                                ;85F1BD|1A      |      ;
                       STA.W CODE_008EDC                    ;85F1BE|8DDC8E  |008EDC;
                       RTS                                  ;85F1C1|60      |      ;
 
 
       CODE_FN_85F1C2:
                       PHB                                  ;85F1C2|8B      |      ;
                       PEA.W $7E00                          ;85F1C3|F4007E  |857E00;
                       PLB                                  ;85F1C6|AB      |      ;
                       PLB                                  ;85F1C7|AB      |      ;
                       LDA.W $0356                          ;85F1C8|AD5603  |7E0356;
                       BNE +                                ;85F1CB|D005    |85F1D2;
                       JSR.W CODE_FN_85F1D7                 ;85F1CD|20D7F1  |85F1D7;
                       BRA ++                               ;85F1D0|8003    |85F1D5;
 
                     + JSR.W CODE_FN_85F1FC                 ;85F1D2|20FCF1  |85F1FC;
 
                    ++ PLB                                  ;85F1D5|AB      |      ;
                       RTS                                  ;85F1D6|60      |      ;
 
       CODE_FN_85F1D7:
                       LDA.W $8F46                          ;85F1D7|AD468F  |7E8F46;
                       INC A                                ;85F1DA|1A      |      ;
                       INC A                                ;85F1DB|1A      |      ;
                       INC A                                ;85F1DC|1A      |      ;
                       STA.W $8F46                          ;85F1DD|8D468F  |7E8F46;
                       LDA.W $903E                          ;85F1E0|AD3E90  |7E903E;
                       INC A                                ;85F1E3|1A      |      ;
                       INC A                                ;85F1E4|1A      |      ;
                       INC A                                ;85F1E5|1A      |      ;
                       STA.W $903E                          ;85F1E6|8D3E90  |7E903E;
                       LDA.W $8FC4                          ;85F1E9|ADC48F  |7E8FC4;
                       INC A                                ;85F1EC|1A      |      ;
                       INC A                                ;85F1ED|1A      |      ;
                       INC A                                ;85F1EE|1A      |      ;
                       STA.W $8FC4                          ;85F1EF|8DC48F  |7E8FC4;
                       INC.W $904C                          ;85F1F2|EE4C90  |7E904C;
                       LDA.W #$0010                         ;85F1F5|A91000  |      ;
                       STA.W $9046                          ;85F1F8|8D4690  |7E9046;
                       RTS                                  ;85F1FB|60      |      ;
 
       CODE_FN_85F1FC:
                       LDA.W $8EDC                          ;85F1FC|ADDC8E  |7E8EDC;
                       INC A                                ;85F1FF|1A      |      ;
                       INC A                                ;85F200|1A      |      ;
                       INC A                                ;85F201|1A      |      ;
                       STA.W $8EDC                          ;85F202|8DDC8E  |7E8EDC;
                       RTS                                  ;85F205|60      |      ;
 
                       PHB                                  ;85F206|8B      |      ;
                       PHK                                  ;85F207|4B      |      ;
                       PLB                                  ;85F208|AB      |      ;
                       LDX.W $04F2                          ;85F209|AEF204  |8504F2;
                       LDA.W $06E4,X                        ;85F20C|BDE406  |8506E4;
                       CMP.W #$0004                         ;85F20F|C90400  |      ;
                       BCC +                                ;85F212|902B    |85F23F;
                       CMP.W #$001B                         ;85F214|C91B00  |      ;
                       BCC ++                               ;85F217|9005    |85F21E;
                       JSR.W CODE_FN_85F33D                 ;85F219|203DF3  |85F33D;
                       BRA +++                              ;85F21C|8005    |85F223;
 
 
                    ++ ASL A                                ;85F21E|0A      |      ;
                       TAX                                  ;85F21F|AA      |      ;
                       JSR.W (UNREACH_85F241,X)             ;85F220|FC41F2  |85F241;
 
                   +++ LDX.W $04F2                          ;85F223|AEF204  |8504F2;
                       LDA.W $06E4,X                        ;85F226|BDE406  |8506E4;
                       STA.W $0492                          ;85F229|8D9204  |850492;
                       JSL.L CODE_FL_89B8F9                 ;85F22C|22F9B889|89B8F9;
                       LDA.W #$0001                         ;85F230|A90100  |      ;
                       STA.W $04B4                          ;85F233|8DB404  |8504B4;
                       LDA.L $7E66F0                        ;85F236|AFF0667E|7E66F0;
                       DEC A                                ;85F23A|3A      |      ;
                       STA.L $7E66F0                        ;85F23B|8FF0667E|7E66F0;
 
                     + PLB                                  ;85F23F|AB      |      ;
                       RTL                                  ;85F240|6B      |      ;
 
       UNREACH_85F241:
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F241|        |      ;
                       dw CODE_85F277                       ;85F249|        |85F277;
                       dw CODE_85F284                       ;85F24B|        |85F284;
                       dw CODE_85F291                       ;85F24D|        |85F291;
                       dw CODE_85F29E                       ;85F24F|        |85F29E;
                       dw CODE_85F2AB                       ;85F251|        |85F2AB;
                       dw CODE_85F2BB                       ;85F253|        |85F2BB;
                       dw CODE_85F2CD                       ;85F255|        |85F2CD;
                       dw CODE_85F2DF                       ;85F257|        |85F2DF;
                       dw CODE_85F2EF                       ;85F259|        |85F2EF;
                       dw CODE_85F301                       ;85F25B|        |85F301;
                       dw CODE_85F314                       ;85F25D|        |85F314;
                       dw CODE_85F314                       ;85F25F|        |85F314;
                       dw CODE_85F314                       ;85F261|        |85F314;
                       dw CODE_85F314                       ;85F263|        |85F314;
                       dw CODE_85F314                       ;85F265|        |85F314;
                       dw CODE_85F314                       ;85F267|        |85F314;
                       dw CODE_85F328                       ;85F269|        |85F328;
                       dw CODE_85F328                       ;85F26B|        |85F328;
                       dw CODE_85F328                       ;85F26D|        |85F328;
                       dw CODE_85F328                       ;85F26F|        |85F328;
                       dw CODE_85F328                       ;85F271|        |85F328;
                       dw CODE_85F328                       ;85F273|        |85F328;
                       dw CODE_85F328                       ;85F275|        |85F328;
 
          CODE_85F277:
                       INC.W $0498                          ;85F277|EE9804  |850498;
                       LDA.L $7E8EDE                        ;85F27A|AFDE8E7E|7E8EDE;
                       INC A                                ;85F27E|1A      |      ;
                       STA.L $7E8EDE                        ;85F27F|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F283|60      |      ;
 
          CODE_85F284:
                       INC.W $049C                          ;85F284|EE9C04  |85049C;
                       LDA.L $7E8EDE                        ;85F287|AFDE8E7E|7E8EDE;
                       INC A                                ;85F28B|1A      |      ;
                       STA.L $7E8EDE                        ;85F28C|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F290|60      |      ;
 
          CODE_85F291:
                       INC.W $04A0                          ;85F291|EEA004  |8504A0;
                       LDA.L $7E8EDE                        ;85F294|AFDE8E7E|7E8EDE;
                       INC A                                ;85F298|1A      |      ;
                       STA.L $7E8EDE                        ;85F299|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F29D|60      |      ;
 
          CODE_85F29E:
                       INC.W $04A4                          ;85F29E|EEA404  |0004A4;
                       LDA.L $7E8EDE                        ;85F2A1|AFDE8E7E|7E8EDE;
                       INC A                                ;85F2A5|1A      |      ;
                       STA.L $7E8EDE                        ;85F2A6|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F2AA|60      |      ;
 
          CODE_85F2AB:
                       INC.W $0498                          ;85F2AB|EE9804  |850498;
                       INC.W $049C                          ;85F2AE|EE9C04  |85049C;
                       LDA.L $7E8EDE                        ;85F2B1|AFDE8E7E|7E8EDE;
                       INC A                                ;85F2B5|1A      |      ;
                       STA.L $7E8EDE                        ;85F2B6|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F2BA|60      |      ;
 
          CODE_85F2BB:
                       LDA.W $049C                          ;85F2BB|AD9C04  |00049C;
                       INC A                                ;85F2BE|1A      |      ;
                       INC A                                ;85F2BF|1A      |      ;
                       STA.W $049C                          ;85F2C0|8D9C04  |00049C;
                       LDA.L $7E8EDE                        ;85F2C3|AFDE8E7E|7E8EDE;
                       INC A                                ;85F2C7|1A      |      ;
                       STA.L $7E8EDE                        ;85F2C8|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F2CC|60      |      ;
 
          CODE_85F2CD:
                       LDA.W $04A0                          ;85F2CD|ADA004  |0004A0;
                       INC A                                ;85F2D0|1A      |      ;
                       INC A                                ;85F2D1|1A      |      ;
                       STA.W $04A0                          ;85F2D2|8DA004  |0004A0;
                       LDA.L $7E8EDE                        ;85F2D5|AFDE8E7E|7E8EDE;
                       INC A                                ;85F2D9|1A      |      ;
                       STA.L $7E8EDE                        ;85F2DA|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F2DE|60      |      ;
 
 
          CODE_85F2DF:
                       INC.W $04A0                          ;85F2DF|EEA004  |0004A0;
                       INC.W $04A4                          ;85F2E2|EEA404  |0004A4;
                       LDA.L $7E8EDE                        ;85F2E5|AFDE8E7E|7E8EDE;
                       INC A                                ;85F2E9|1A      |      ;
                       STA.L $7E8EDE                        ;85F2EA|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F2EE|60      |      ;
 
 
          CODE_85F2EF:
                       LDA.W $04A4                          ;85F2EF|ADA404  |0004A4;
                       INC A                                ;85F2F2|1A      |      ;
                       INC A                                ;85F2F3|1A      |      ;
                       STA.W $04A4                          ;85F2F4|8DA404  |0004A4;
                       LDA.L $7E8EDE                        ;85F2F7|AFDE8E7E|7E8EDE;
                       INC A                                ;85F2FB|1A      |      ;
                       STA.L $7E8EDE                        ;85F2FC|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F300|60      |      ;
 
 
          CODE_85F301:
                       LDA.W $04A4                          ;85F301|ADA404  |0004A4;
                       INC A                                ;85F304|1A      |      ;
                       INC A                                ;85F305|1A      |      ;
                       INC A                                ;85F306|1A      |      ;
                       STA.W $04A4                          ;85F307|8DA404  |0004A4;
                       LDA.L $7E8EDE                        ;85F30A|AFDE8E7E|7E8EDE;
                       INC A                                ;85F30E|1A      |      ;
                       STA.L $7E8EDE                        ;85F30F|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F313|60      |      ;
 
 
          CODE_85F314:
                       LDA.W $04A4                          ;85F314|ADA404  |0004A4;
                       INC A                                ;85F317|1A      |      ;
                       INC A                                ;85F318|1A      |      ;
                       INC A                                ;85F319|1A      |      ;
                       INC A                                ;85F31A|1A      |      ;
                       STA.W $04A4                          ;85F31B|8DA404  |0004A4;
                       LDA.L $7E8EDE                        ;85F31E|AFDE8E7E|7E8EDE;
                       INC A                                ;85F322|1A      |      ;
                       STA.L $7E8EDE                        ;85F323|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F327|60      |      ;
 
 
          CODE_85F328:
                       LDA.W $04A4                          ;85F328|ADA404  |0004A4;
                       CLC                                  ;85F32B|18      |      ;
                       ADC.W #$0006                         ;85F32C|690600  |      ;
                       STA.W $04A4                          ;85F32F|8DA404  |0004A4;
                       LDA.L $7E8EDE                        ;85F332|AFDE8E7E|7E8EDE;
                       INC A                                ;85F336|1A      |      ;
                       INC A                                ;85F337|1A      |      ;
                       STA.L $7E8EDE                        ;85F338|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F33C|60      |      ;
 
 
       CODE_FN_85F33D:
                       LDA.W $04A4                          ;85F33D|ADA404  |0004A4;
                       CLC                                  ;85F340|18      |      ;
                       ADC.W #$0008                         ;85F341|690800  |      ;
                       STA.W $04A4                          ;85F344|8DA404  |0004A4;
                       LDA.L $7E8EDE                        ;85F347|AFDE8E7E|7E8EDE;
                       INC A                                ;85F34B|1A      |      ;
                       INC A                                ;85F34C|1A      |      ;
                       INC A                                ;85F34D|1A      |      ;
                       STA.L $7E8EDE                        ;85F34E|8FDE8E7E|7E8EDE;
                       RTS                                  ;85F352|60      |      ;
 
                       PHB                                  ;85F353|8B      |      ;
                       PEA.W DATA8_828200                   ;85F354|F40082  |828200;
                       PLB                                  ;85F357|AB      |      ;
                       PLB                                  ;85F358|AB      |      ;
                       LDA.W $04E8                          ;85F359|ADE804  |8204E8;
                       DEC A                                ;85F35C|3A      |      ;
                       TAY                                  ;85F35D|A8      |      ;
                       LDA.W DATA8_828969,Y                 ;85F35E|B96989  |828969;
                       AND.W #$00FF                         ;85F361|29FF00  |      ;
                       CLC                                  ;85F364|18      |      ;
                       ADC.W $0496                          ;85F365|6D9604  |820496;
                       STA.W $0496                          ;85F368|8D9604  |820496;
                       CMP.W #$000D                         ;85F36B|C90D00  |      ;
                       BCC +                                ;85F36E|9006    |85F376;
                       LDA.W #$000C                         ;85F370|A90C00  |      ;
                       STA.W $0496                          ;85F373|8D9604  |820496;
 
                     + LDA.W #$0001                         ;85F376|A90100  |      ;
                       STA.L $7E8F3C                        ;85F379|8F3C8F7E|7E8F3C;
                       LDA.W $04E8                          ;85F37D|ADE804  |8204E8;
                       CMP.W #$0001                         ;85F380|C90100  |      ;
                       BNE +                                ;85F383|D005    |85F38A;
                       JSR.W CODE_FN_85F399                 ;85F385|2099F3  |85F399;
                       BRA ++                               ;85F388|800D    |85F397;
 
                     + CMP.W #$0002                         ;85F38A|C90200  |      ;
                       BNE +                                ;85F38D|D005    |85F394;
                       JSR.W CODE_FN_85F3C5                 ;85F38F|20C5F3  |85F3C5;
                       BRA ++                               ;85F392|8003    |85F397;
 
                     + JSR.W CODE_FN_85F3F7                 ;85F394|20F7F3  |85F3F7;
 
                    ++ PLB                                  ;85F397|AB      |      ;
                       RTL                                  ;85F398|6B      |      ;
 
       CODE_FN_85F399:
                       PHB                                  ;85F399|8B      |      ;
                       PEA.W $7E00                          ;85F39A|F4007E  |827E00;
                       PLB                                  ;85F39D|AB      |      ;
                       PLB                                  ;85F39E|AB      |      ;
                       LDA.W $0356                          ;85F39F|AD5603  |7E0356;
                       BNE +                                ;85F3A2|D005    |85F3A9;
                       JSR.W CODE_FN_85F3AE                 ;85F3A4|20AEF3  |85F3AE;
                       BRA ++                               ;85F3A7|8003    |85F3AC;
 
                     + JSR.W CODE_FN_85F3C1                 ;85F3A9|20C1F3  |85F3C1;
 
                    ++ PLB                                  ;85F3AC|AB      |      ;
                       RTS                                  ;85F3AD|60      |      ;
 
       CODE_FN_85F3AE:
                       INC.W $8F42                          ;85F3AE|EE428F  |7E8F42;
                       INC.W $903A                          ;85F3B1|EE3A90  |7E903A;
                       INC.W $8FC0                          ;85F3B4|EEC08F  |7E8FC0;
                       INC.W $9048                          ;85F3B7|EE4890  |7E9048;
                       LDA.W #$0010                         ;85F3BA|A91000  |      ;
                       STA.W $9046                          ;85F3BD|8D4690  |7E9046;
                       RTS                                  ;85F3C0|60      |      ;
 
       CODE_FN_85F3C1:
                       INC.W $8EDC                          ;85F3C1|EEDC8E  |7E8EDC;
                       RTS                                  ;85F3C4|60      |      ;
 
       CODE_FN_85F3C5:
                       PHB                                  ;85F3C5|8B      |      ;
                       PEA.W $7E00                          ;85F3C6|F4007E  |827E00;
                       PLB                                  ;85F3C9|AB      |      ;
                       PLB                                  ;85F3CA|AB      |      ;
                       LDA.W $0356                          ;85F3CB|AD5603  |7E0356;
                       BNE +                                ;85F3CE|D005    |85F3D5;
                       JSR.W CODE_FN_85F3DA                 ;85F3D0|20DAF3  |85F3DA;
                       BRA ++                               ;85F3D3|8003    |85F3D8;
 
                     + JSR.W CODE_FN_85F3ED                 ;85F3D5|20EDF3  |85F3ED;
 
                    ++ PLB                                  ;85F3D8|AB      |      ;
                       RTS                                  ;85F3D9|60      |      ;
 
       CODE_FN_85F3DA:
                       INC.W $8F44                          ;85F3DA|EE448F  |7E8F44;
                       INC.W $903C                          ;85F3DD|EE3C90  |7E903C;
                       INC.W $8FC2                          ;85F3E0|EEC28F  |7E8FC2;
                       INC.W $904A                          ;85F3E3|EE4A90  |7E904A;
                       LDA.W #$0010                         ;85F3E6|A91000  |      ;
                       STA.W $9046                          ;85F3E9|8D4690  |7E9046;
                       RTS                                  ;85F3EC|60      |      ;
 
       CODE_FN_85F3ED:
                       LDA.L $7E8EDC                        ;85F3ED|AFDC8E7E|7E8EDC;
                       INC A                                ;85F3F1|1A      |      ;
                       STA.L $7E8EDC                        ;85F3F2|8FDC8E7E|7E8EDC;
                       RTS                                  ;85F3F6|60      |      ;
 
       CODE_FN_85F3F7:
                       PHB                                  ;85F3F7|8B      |      ;
                       PEA.W $7E00                          ;85F3F8|F4007E  |827E00;
                       PLB                                  ;85F3FB|AB      |      ;
                       PLB                                  ;85F3FC|AB      |      ;
                       LDA.W $0356                          ;85F3FD|AD5603  |7E0356;
                       BNE +                                ;85F400|D005    |85F407;
                       JSR.W CODE_FN_85F40C                 ;85F402|200CF4  |85F40C;
                       BRA ++                               ;85F405|8003    |85F40A;
 
                     + JSR.W CODE_FN_85F41F                 ;85F407|201FF4  |85F41F;
 
                    ++ PLB                                  ;85F40A|AB      |      ;
                       RTS                                  ;85F40B|60      |      ;
 
       CODE_FN_85F40C:
                       INC.W $8F46                          ;85F40C|EE468F  |7E8F46;
                       INC.W $903E                          ;85F40F|EE3E90  |7E903E;
                       INC.W $8FC4                          ;85F412|EEC48F  |7E8FC4;
                       INC.W $904C                          ;85F415|EE4C90  |7E904C;
                       LDA.W #$0010                         ;85F418|A91000  |      ;
                       STA.W $9046                          ;85F41B|8D4690  |7E9046;
                       RTS                                  ;85F41E|60      |      ;
 
       CODE_FN_85F41F:
                       INC.W $8EDC                          ;85F41F|EEDC8E  |7E8EDC;
                       RTS                                  ;85F422|60      |      ;
                       PHB                                  ;85F423|8B      |      ;
                       PEA.W DATA8_828200                   ;85F424|F40082  |828200;
                       PLB                                  ;85F427|AB      |      ;
                       PLB                                  ;85F428|AB      |      ;
                       LDA.W $04EA                          ;85F429|ADEA04  |8204EA;
                       DEC A                                ;85F42C|3A      |      ;
                       TAY                                  ;85F42D|A8      |      ;
                       LDA.W DATA8_828969,Y                 ;85F42E|B96989  |828969;
                       AND.W #$00FF                         ;85F431|29FF00  |      ;
                       CLC                                  ;85F434|18      |      ;
                       ADC.W $0494                          ;85F435|6D9404  |820494;
                       STA.W $0494                          ;85F438|8D9404  |820494;
                       CMP.W #$000D                         ;85F43B|C90D00  |      ;
                       BCC +                                ;85F43E|9006    |85F446;
                       LDA.W #$000C                         ;85F440|A90C00  |      ;
                       STA.W $0494                          ;85F443|8D9404  |820494;
 
                     + LDA.L $7E8EDE                        ;85F446|AFDE8E7E|7E8EDE;
                       INC A                                ;85F44A|1A      |      ;
                       STA.L $7E8EDE                        ;85F44B|8FDE8E7E|7E8EDE;
                       PLB                                  ;85F44F|AB      |      ;
                       RTL                                  ;85F450|6B      |      ;
 
       CODE_FN_85F451:
                       LDA.W $02A8                          ;85F451|ADA802  |8502A8;
                       CMP.W #$0000                         ;85F454|C90000  |      ;
                       BNE +                                ;85F457|D025    |85F47E;
                       LDA.L GameMode                       ;85F459|AFFE387E|7E38FE;
                       BNE +                                ;85F45D|D01F    |85F47E;
                       LDX.W $04F0                          ;85F45F|AEF004  |8504F0;
                       LDA.W $05B8,X                        ;85F462|BDB805  |8505B8;
                       CMP.W #$0004                         ;85F465|C90400  |      ;
                       BCC +                                ;85F468|9014    |85F47E;
                       DEC A                                ;85F46A|3A      |      ;
                       DEC A                                ;85F46B|3A      |      ;
                       DEC A                                ;85F46C|3A      |      ;
                       DEC A                                ;85F46D|3A      |      ;
                       ASL A                                ;85F46E|0A      |      ;
                       TAX                                  ;85F46F|AA      |      ;
                       LDA.L $7E9492,X                      ;85F470|BF92947E|7E9492;
                       CMP.W #$270F                         ;85F474|C90F27  |      ;
                       BEQ +                                ;85F477|F005    |85F47E;
                       INC A                                ;85F479|1A      |      ;
                       STA.L $7E9492,X                      ;85F47A|9F92947E|7E9492;
 
                     + RTS                                  ;85F47E|60      |      ;
 
       CODE_FL_85F47F:
                       LDA.W $02A8                          ;85F47F|ADA802  |8202A8;
                       CMP.W #$0000                         ;85F482|C90000  |      ;
                       BNE +                                ;85F485|D024    |85F4AB;
                       LDA.L GameMode                       ;85F487|AFFE387E|7E38FE;
                       BNE +                                ;85F48B|D01E    |85F4AB;
                       LDA.W $04E8,X                        ;85F48D|BDE804  |8204E8;
                       BEQ +                                ;85F490|F019    |85F4AB;
                       CMP.W #$000E                         ;85F492|C90E00  |      ;
                       BCC ++                               ;85F495|9003    |85F49A;
                       LDA.W #$000D                         ;85F497|A90D00  |      ;
 
                    ++ DEC A                                ;85F49A|3A      |      ;
                       ASL A                                ;85F49B|0A      |      ;
                       TAX                                  ;85F49C|AA      |      ;
                       LDA.L $7E9478,X                      ;85F49D|BF78947E|7E9478;
                       CMP.W #$270F                         ;85F4A1|C90F27  |      ;
                       BEQ +                                ;85F4A4|F005    |85F4AB;
                       INC A                                ;85F4A6|1A      |      ;
                       STA.L $7E9478,X                      ;85F4A7|9F78947E|7E9478;
 
                     + RTL                                  ;85F4AB|6B      |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4AC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4B4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4BC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4C4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4CC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4D4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4DC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4E4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4EC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4F4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F4FC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F504|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F50C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F514|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F51C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F524|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F52C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F534|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F53C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F544|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F54C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F554|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F55C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F564|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F56C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F574|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F57C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F584|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F58C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F594|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F59C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5A4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5AC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5B4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5BC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5C4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5CC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5D4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5DC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5E4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5EC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5F4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F5FC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F604|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F60C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F614|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F61C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F624|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F62C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F634|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F63C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F644|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F64C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F654|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F65C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F664|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F66C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F674|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F67C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F684|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F68C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F694|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F69C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6A4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6AC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6B4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6BC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6C4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6CC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6D4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6DC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6E4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6EC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6F4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F6FC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F704|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F70C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F714|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F71C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F724|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F72C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F734|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F73C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F744|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F74C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F754|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F75C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F764|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F76C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F774|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F77C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F784|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F78C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F794|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F79C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7A4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7AC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7B4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7BC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7C4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7CC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7D4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7DC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7E4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7EC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7F4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F7FC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F804|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F80C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F814|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F81C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F824|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F82C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F834|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F83C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F844|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F84C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F854|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F85C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F864|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F86C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F874|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F87C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F884|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F88C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F894|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F89C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8A4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8AC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8B4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8BC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8C4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8CC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8D4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8DC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8E4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8EC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8F4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F8FC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F904|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F90C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F914|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F91C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F924|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F92C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F934|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F93C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F944|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F94C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F954|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F95C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F964|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F96C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F974|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F97C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F984|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F98C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F994|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F99C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9A4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9AC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9B4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9BC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9C4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9CC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9D4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9DC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9E4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9EC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9F4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85F9FC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA04|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA0C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA14|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA1C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA24|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA2C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA34|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA3C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA44|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA4C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA54|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA5C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA64|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA6C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA74|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA7C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA84|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA8C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA94|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FA9C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAA4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAAC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAB4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FABC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAC4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FACC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAD4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FADC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAE4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAEC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAF4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FAFC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB04|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB0C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB14|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB1C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB24|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB2C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB34|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB3C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB44|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB4C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB54|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB5C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB64|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB6C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB74|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB7C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB84|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB8C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB94|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FB9C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBA4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBAC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBB4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBBC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBC4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBCC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBD4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBDC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBE4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBEC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBF4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FBFC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC04|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC0C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC14|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC1C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC24|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC2C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC34|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC3C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC44|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC4C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC54|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC5C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC64|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC6C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC74|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC7C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC84|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC8C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC94|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FC9C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCA4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCAC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCB4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCBC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCC4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCCC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCD4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCDC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCE4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCEC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCF4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FCFC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD04|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD0C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD14|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD1C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD24|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD2C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD34|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD3C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD44|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD4C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD54|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD5C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD64|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD6C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD74|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD7C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD84|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD8C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD94|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FD9C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDA4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDAC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDB4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDBC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDC4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDCC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDD4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDDC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDE4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDEC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDF4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FDFC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE04|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE0C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE14|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE1C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE24|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE2C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE34|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE3C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE44|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE4C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE54|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE5C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE64|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE6C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE74|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE7C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE84|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE8C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE94|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FE9C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEA4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEAC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEB4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEBC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEC4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FECC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FED4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEDC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEE4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEEC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEF4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FEFC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF04|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF0C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF14|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF1C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF24|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF2C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF34|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF3C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF44|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF4C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF54|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF5C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF64|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF6C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF74|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF7C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF84|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF8C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF94|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FF9C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFA4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFAC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFB4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFBC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFC4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFCC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFD4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFDC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFE4|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFEC|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;85FFF4|        |      ;
                       db $00,$00,$00,$00                   ;85FFFC|        |      ;
