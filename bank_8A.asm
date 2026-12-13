 
                       ORG $8A8000
 
 
       CODE_FL_8A8000:
                       PHB                                  ;8A8000|8B      |      ;
                       PHK                                  ;8A8001|4B      |      ;
                       PLB                                  ;8A8002|AB      |      ;
                       REP #$30                             ;8A8003|C230    |      ;
                       LDA.L $7E63A7                        ;8A8005|AFA7637E|7E63A7;
                       BNE +                                ;8A8009|D002    |8A800D;
                       PLB                                  ;8A800B|AB      |      ;
                       RTL                                  ;8A800C|6B      |      ;
 
                     + JSR.W CODE_FN_8A8169                 ;8A800D|206981  |8A8169;
                       LDA.L $7E63A9                        ;8A8010|AFA9637E|7E63A9;
                       INC A                                ;8A8014|1A      |      ;
                       STA.L $7E63A9                        ;8A8015|8FA9637E|7E63A9;
                       LDA.W #$0001                         ;8A8019|A90100  |      ;
                       STA.B $D3                            ;8A801C|85D3    |0000D3;
                       LDA.W #$8100                         ;8A801E|A90081  |      ;
                       STA.B $D6                            ;8A8021|85D6    |0000D6;
                       LDA.W #$8000                         ;8A8023|A90080  |      ;
                       STA.B $D5                            ;8A8026|85D5    |0000D5;
                       LDA.W #$F1FF                         ;8A8028|A9FFF1  |      ;
                       STA.B $D8                            ;8A802B|85D8    |0000D8;
                       LDA.W #$0070                         ;8A802D|A97000  |      ;
                       STA.B $CF                            ;8A8030|85CF    |0000CF;
                       LDA.W #$00B0                         ;8A8032|A9B000  |      ;
                       STA.B $D1                            ;8A8035|85D1    |0000D1;
                       LDA.L $7E3918                        ;8A8037|AF18397E|7E3918;
                       BNE +                                ;8A803B|D006    |8A8043;
                       LDA.W #$00B0                         ;8A803D|A9B000  |      ;
                       JSR.W CODE_FN_8A8136                 ;8A8040|203681  |8A8136;
 
                     + LDA.L $7E3918                        ;8A8043|AF18397E|7E3918;
                       BNE +                                ;8A8047|D006    |8A804F;
                       LDA.W #$0400                         ;8A8049|A90004  |      ;
                       JMP.W CODE_JP_8A8052                 ;8A804C|4C5280  |8A8052;
 
                     + LDA.W #$0600                         ;8A804F|A90006  |      ;
 
       CODE_JP_8A8052:
                       STA.B $DA                            ;8A8052|85DA    |0000DA;
                       JSL.L CODE_FL_80BC55                 ;8A8054|2255BC80|80BC55;
                       LDA.W #$0002                         ;8A8058|A90200  |      ;
                       STA.B $D3                            ;8A805B|85D3    |0000D3;
                       LDA.W #$8100                         ;8A805D|A90081  |      ;
                       STA.B $D6                            ;8A8060|85D6    |0000D6;
                       LDA.W #$8000                         ;8A8062|A90080  |      ;
                       STA.B $D5                            ;8A8065|85D5    |0000D5;
                       LDA.W #$F1FF                         ;8A8067|A9FFF1  |      ;
                       STA.B $D8                            ;8A806A|85D8    |0000D8;
                       LDA.W #$00A0                         ;8A806C|A9A000  |      ;
                       STA.B $CF                            ;8A806F|85CF    |0000CF;
                       LDA.W #$00B0                         ;8A8071|A9B000  |      ;
                       STA.B $D1                            ;8A8074|85D1    |0000D1;
                       LDA.L $7E3918                        ;8A8076|AF18397E|7E3918;
                       BEQ +                                ;8A807A|F006    |8A8082;
                       LDA.W #$00B0                         ;8A807C|A9B000  |      ;
                       JSR.W CODE_FN_8A8136                 ;8A807F|203681  |8A8136;
 
                     + LDA.L $7E3918                        ;8A8082|AF18397E|7E3918;
                       BEQ +                                ;8A8086|F006    |8A808E;
                       LDA.W #$0400                         ;8A8088|A90004  |      ;
                       JMP.W CODE_JP_8A8091                 ;8A808B|4C9180  |8A8091;
 
                     + LDA.W #$0600                         ;8A808E|A90006  |      ;
 
       CODE_JP_8A8091:
                       STA.B $DA                            ;8A8091|85DA    |0000DA;
                       JSL.L CODE_FL_80BC55                 ;8A8093|2255BC80|80BC55;
                       LDA.W #$0000                         ;8A8097|A90000  |      ;
                       STA.B $D3                            ;8A809A|85D3    |0000D3;
                       LDA.W #$8100                         ;8A809C|A90081  |      ;
                       STA.B $D6                            ;8A809F|85D6    |0000D6;
                       LDA.W #$8000                         ;8A80A1|A90080  |      ;
                       STA.B $D5                            ;8A80A4|85D5    |0000D5;
                       LDA.W #$F1FF                         ;8A80A6|A9FFF1  |      ;
                       STA.B $D8                            ;8A80A9|85D8    |0000D8;
                       LDA.W #$0400                         ;8A80AB|A90004  |      ;
                       STA.B $DA                            ;8A80AE|85DA    |0000DA;
                       LDA.W #$0088                         ;8A80B0|A98800  |      ;
                       STA.B $CF                            ;8A80B3|85CF    |0000CF;
                       LDA.W #$0090                         ;8A80B5|A99000  |      ;
                       STA.B $D1                            ;8A80B8|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8A80BA|2255BC80|80BC55;
                       LDA.W #$0003                         ;8A80BE|A90300  |      ;
                       STA.B $D3                            ;8A80C1|85D3    |0000D3;
                       LDA.W #$8100                         ;8A80C3|A90081  |      ;
                       STA.B $D6                            ;8A80C6|85D6    |0000D6;
                       LDA.W #$8000                         ;8A80C8|A90080  |      ;
                       STA.B $D5                            ;8A80CB|85D5    |0000D5;
                       LDA.W #$F1FF                         ;8A80CD|A9FFF1  |      ;
                       STA.B $D8                            ;8A80D0|85D8    |0000D8;
                       LDA.W #$0400                         ;8A80D2|A90004  |      ;
                       STA.B $DA                            ;8A80D5|85DA    |0000DA;
                       LDA.L $7E3918                        ;8A80D7|AF18397E|7E3918;
                       BNE +                                ;8A80DB|D006    |8A80E3;
                       LDA.W #$0070                         ;8A80DD|A97000  |      ;
                       JMP.W CODE_JP_8A80E6                 ;8A80E0|4CE680  |8A80E6;
 
                     + LDA.W #$00A0                         ;8A80E3|A9A000  |      ;
 
       CODE_JP_8A80E6:
                       STA.B $CF                            ;8A80E6|85CF    |0000CF;
                       LDA.W #$00B0                         ;8A80E8|A9B000  |      ;
                       JSR.W CODE_FN_8A8136                 ;8A80EB|203681  |8A8136;
                       LDA.B $B7                            ;8A80EE|A5B7    |0000B7;
                       AND.W #$2000                         ;8A80F0|290020  |      ;
                       BEQ +                                ;8A80F3|F011    |8A8106;
                       LDA.L $7E3918                        ;8A80F5|AF18397E|7E3918;
                       EOR.W #$0001                         ;8A80F9|490100  |      ;
                       STA.L $7E3918                        ;8A80FC|8F18397E|7E3918;
                       LDA.W #$0001                         ;8A8100|A90100  |      ;
                       STA.W $1988                          ;8A8103|8D8819  |8A1988;
 
                     + LDA.B $B7                            ;8A8106|A5B7    |0000B7;
                       AND.W #$0200                         ;8A8108|290002  |      ;
                       CMP.W #$0200                         ;8A810B|C90002  |      ;
                       BEQ +                                ;8A810E|F00D    |8A811D;
                       LDA.B $B7                            ;8A8110|A5B7    |0000B7;
                       AND.W #$0100                         ;8A8112|290001  |      ;
                       CMP.W #$0100                         ;8A8115|C90001  |      ;
                       BEQ ++                               ;8A8118|F009    |8A8123;
                       JMP.W CODE_JP_8A8130                 ;8A811A|4C3081  |8A8130;
 
                     + LDA.W #$0000                         ;8A811D|A90000  |      ;
                       JMP.W CODE_JP_8A8126                 ;8A8120|4C2681  |8A8126;
 
                    ++ LDA.W #$0001                         ;8A8123|A90100  |      ;
 
       CODE_JP_8A8126:
                       STA.L $7E3918                        ;8A8126|8F18397E|7E3918;
                       LDA.W #$0001                         ;8A812A|A90100  |      ;
                       STA.W $1988                          ;8A812D|8D8819  |8A1988;
 
       CODE_JP_8A8130:
                       JSL.L CODE_FL_80BC55                 ;8A8130|2255BC80|80BC55;
                       PLB                                  ;8A8134|AB      |      ;
                       RTL                                  ;8A8135|6B      |      ;
 
       CODE_FN_8A8136:
                       TAY                                  ;8A8136|A8      |      ;
                       LDA.L $7E63A9                        ;8A8137|AFA9637E|7E63A9;
                       TAX                                  ;8A813B|AA      |      ;
                       LDA.W DATA8_8A8157,X                 ;8A813C|BD5781  |8A8157;
                       AND.W #$00FF                         ;8A813F|29FF00  |      ;
                       CMP.W #$0080                         ;8A8142|C98000  |      ;
                       BNE +                                ;8A8145|D007    |8A814E;
                       LDA.W #$0000                         ;8A8147|A90000  |      ;
                       STA.L $7E63A9                        ;8A814A|8FA9637E|7E63A9;
 
                     + STA.B $00                            ;8A814E|8500    |000000;
                       TYA                                  ;8A8150|98      |      ;
                       CLC                                  ;8A8151|18      |      ;
                       ADC.B $00                            ;8A8152|6500    |000000;
                       STA.B $D1                            ;8A8154|85D1    |0000D1;
                       RTS                                  ;8A8156|60      |      ;
 
         DATA8_8A8157:
                       db $00,$00,$00,$00,$00,$01,$02,$03   ;8A8157|        |      ;
                       db $04,$05,$05,$05,$04,$03,$02,$01   ;8A815F|        |      ;
                       db $01,$80                           ;8A8167|        |      ;
 
       CODE_FN_8A8169:
                       LDA.L $7E528A                        ;8A8169|AF8A527E|7E528A;
                       BEQ +                                ;8A816D|F006    |8A8175;
                       DEC A                                ;8A816F|3A      |      ;
                       STA.L $7E528A                        ;8A8170|8F8A527E|7E528A;
                       RTS                                  ;8A8174|60      |      ;
 
                     + LDA.L $7E5288                        ;8A8175|AF88527E|7E5288;
                       ASL A                                ;8A8179|0A      |      ;
                       TAX                                  ;8A817A|AA      |      ;
                       LDA.W DATA8_8A81A1,X                 ;8A817B|BDA181  |8A81A1;
                       AND.W #$00FF                         ;8A817E|29FF00  |      ;
                       STA.L $7E528A                        ;8A8181|8F8A527E|7E528A;
                       LDA.W DATA8_8A81A2,X                 ;8A8185|BDA281  |8A81A2;
                       AND.W #$00FF                         ;8A8188|29FF00  |      ;
                       STA.L $7E8840                        ;8A818B|8F40887E|7E8840;
                       LDA.L $7E5288                        ;8A818F|AF88527E|7E5288;
                       INC A                                ;8A8193|1A      |      ;
                       CMP.W #$0006                         ;8A8194|C90600  |      ;
                       BNE +                                ;8A8197|D003    |8A819C;
                       LDA.W #$0000                         ;8A8199|A90000  |      ;
 
                     + STA.L $7E5288                        ;8A819C|8F88527E|7E5288;
                       RTS                                  ;8A81A0|60      |      ;
 
         DATA8_8A81A1:
                       db $06                               ;8A81A1|        |      ;
 
         DATA8_8A81A2:
                       db $00,$02,$0A,$02,$15,$14,$1E,$02   ;8A81A2|        |      ;
                       db $15,$02,$0A,$C2                   ;8A81AA|        |      ;
                       db $30,$A9,$50,$00,$85,$00,$A2,$58   ;8A81AE|        |8A8159;
                       db $00,$A0,$18,$00,$A9,$77,$EE,$22   ;8A81B6|        |      ;
                       db $6B,$C6,$80,$A2,$70,$00,$A0,$18   ;8A81BE|        |      ;
                       db $00,$A9,$89,$EE,$22,$6B,$C6,$80   ;8A81C6|        |      ;
                       db $A2,$60,$00,$A0,$12,$00,$A9,$77   ;8A81CE|        |      ;
                       db $EE,$22,$6B,$C6,$80,$A2,$AA,$00   ;8A81D6|        |006B22;
                       db $A0,$20,$00,$A9,$89,$EE,$22,$6B   ;8A81DE|        |      ;
                       db $C6,$80,$A2,$78,$00,$A0,$2D,$00   ;8A81E6|        |000080;
                       db $A9,$77,$EE,$22,$6B,$C6,$80,$A2   ;8A81EE|        |      ;
                       db $92,$00,$A0,$1E,$00,$A9,$7D,$EE   ;8A81F6|        |000000;
                       db $22,$6B                           ;8A81FE|        |80C66B;
 
       UNREACH_8A8200:
                       db $C6,$80,$A2,$6D,$00,$A0,$25,$00   ;8A8200|        |000080;
                       db $A9,$83,$EE,$22,$6B,$C6,$80,$A2   ;8A8208|        |      ;
                       db $A2,$00,$A0,$29,$00,$A9,$89,$EE   ;8A8210|        |      ;
                       db $22,$6B,$C6,$80,$A2,$80,$00,$A0   ;8A8218|        |80C66B;
                       db $18,$00,$A9,$77,$EE,$22,$6B,$C6   ;8A8220|        |      ;
                       db $80,$A2,$A3,$00,$A0,$30,$00,$A9   ;8A8228|        |8A81CC;
                       db $7D,$EE,$22,$6B,$C6,$80,$A2,$88   ;8A8230|        |0022EE;
                       db $00,$A0,$50,$00,$A9,$83,$EE,$22   ;8A8238|        |      ;
                       db $6B,$C6,$80,$A2,$58,$00,$A0,$55   ;8A8240|        |      ;
                       db $00,$A9,$89,$EE,$22,$6B,$C6,$80   ;8A8248|        |      ;
                       db $A2,$90,$00,$A0,$68,$00,$A9,$77   ;8A8250|        |      ;
                       db $EE,$22,$6B,$C6,$80,$A2,$77,$00   ;8A8258|        |006B22;
                       db $A0,$70,$00,$A9,$7D,$EE,$22,$6B   ;8A8260|        |      ;
                       db $C6,$80,$A2,$61,$00,$A0,$78,$00   ;8A8268|        |000080;
                       db $A9,$83,$EE,$22,$6B,$C6,$80,$A2   ;8A8270|        |      ;
                       db $7F,$00,$A0,$78,$00,$A9,$89,$EE   ;8A8278|        |78A000;
                       db $22,$6B,$C6,$80,$A2,$6D,$00,$A0   ;8A8280|        |80C66B;
                       db $26,$00,$A9,$77,$EE,$22,$6B,$C6   ;8A8288|        |000000;
                       db $80,$A2,$82,$00,$A0,$80,$00,$A9   ;8A8290|        |8A8234;
                       db $89,$EE,$22,$6B,$C6,$80,$A2,$88   ;8A8298|        |      ;
                       db $00,$A0,$6D,$00,$A9,$77,$EE,$22   ;8A82A0|        |      ;
                       db $6B,$C6,$80,$A2,$A0,$00,$A0,$77   ;8A82A8|        |      ;
                       db $00,$A9,$89,$EE,$22,$6B,$C6,$80   ;8A82B0|        |      ;
                       db $A2,$50,$00,$A0,$77,$00,$A9,$77   ;8A82B8|        |      ;
                       db $EE,$22,$6B,$C6,$80,$6B           ;8A82C0|        |006B22;
 
       CODE_FL_8A82C6:
                       PHB                                  ;8A82C6|8B      |      ;
                       PHK                                  ;8A82C7|4B      |      ;
                       PLB                                  ;8A82C8|AB      |      ;
                       JSL.L StartDecompression             ;8A82C9|222DBB80|80BB2D;
                       dl DATA8_93F234                      ;8A82CD|        |93F234;
                       dl $7F5D00                           ;8A82D0|        |7F5D00;
                       PHB                                  ;8A82D3|8B      |      ;
                       PHK                                  ;8A82D4|4B      |      ;
                       PLB                                  ;8A82D5|AB      |      ;
                       LDY.W #$82E0                         ;8A82D6|A0E082  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A82D9|22CAA080|80A0CA;
                       PLB                                  ;8A82DD|AB      |      ;
                       BRA +                                ;8A82DE|8008    |8A82E8;
                       db $00,$5D,$7F,$80,$01,$80,$00,$25   ;8A82E0|        |      ;
 
                     + LDA.W Difficulty_1P                  ;8A82E8|ADAC02  |8A02AC;
                       DEC A                                ;8A82EB|3A      |      ;
                       ASL A                                ;8A82EC|0A      |      ;
                       TAX                                  ;8A82ED|AA      |      ;
                       JSR.W (PTR16_8A82FC,X)               ;8A82EE|FCFC82  |8A82FC;
                       LDA.W Difficulty_2P                  ;8A82F1|ADAE02  |8A02AE;
                       DEC A                                ;8A82F4|3A      |      ;
                       ASL A                                ;8A82F5|0A      |      ;
                       TAX                                  ;8A82F6|AA      |      ;
                       JSR.W (PTR16_8A8310,X)               ;8A82F7|FC1083  |8A8310;
                       PLB                                  ;8A82FA|AB      |      ;
                       RTL                                  ;8A82FB|6B      |      ;
         PTR16_8A82FC:
                       dw CODE_8A8324                       ;8A82FC|        |8A8324;
                       dw CODE_8A833A                       ;8A82FE|        |8A833A;
                       dw CODE_8A8350                       ;8A8300|        |8A8350;
                       dw CODE_8A8366                       ;8A8302|        |8A8366;
                       dw CODE_8A837C                       ;8A8304|        |8A837C;
                       dw CODE_8A8392                       ;8A8306|        |8A8392;
                       dw CODE_8A83A8                       ;8A8308|        |8A83A8;
                       dw CODE_8A83BE                       ;8A830A|        |8A83BE;
                       dw CODE_8A83D4                       ;8A830C|        |8A83D4;
                       dw CODE_8A83EA                       ;8A830E|        |8A83EA;
         PTR16_8A8310:
                       dw CODE_8A8400                       ;8A8310|        |8A8400;
                       dw CODE_8A8416                       ;8A8312|        |8A8416;
                       dw CODE_8A842C                       ;8A8314|        |8A842C;
                       dw CODE_8A8442                       ;8A8316|        |8A8442;
                       dw CODE_8A8458                       ;8A8318|        |8A8458;
                       dw CODE_8A846E                       ;8A831A|        |8A846E;
                       dw CODE_8A8484                       ;8A831C|        |8A8484;
                       dw CODE_8A849A                       ;8A831E|        |8A849A;
                       dw CODE_8A84B0                       ;8A8320|        |8A84B0;
                       dw CODE_8A84C6                       ;8A8322|        |8A84C6;
 
          CODE_8A8324:
                       PHB                                  ;8A8324|8B      |      ;
                       PHK                                  ;8A8325|4B      |      ;
                       PLB                                  ;8A8326|AB      |      ;
                       LDY.W #$8331                         ;8A8327|A03183  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A832A|22CAA080|80A0CA;
                       PLB                                  ;8A832E|AB      |      ;
                       BRA +                                ;8A832F|8008    |8A8339;
                       db $00,$5F,$7F,$80,$00,$80,$00,$26   ;8A8331|        |      ;
 
                     + RTS                                  ;8A8339|60      |      ;
 
          CODE_8A833A:
                       PHB                                  ;8A833A|8B      |      ;
                       PHK                                  ;8A833B|4B      |      ;
                       PLB                                  ;8A833C|AB      |      ;
                       LDY.W #$8347                         ;8A833D|A04783  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8340|22CAA080|80A0CA;
                       PLB                                  ;8A8344|AB      |      ;
                       BRA +                                ;8A8345|8008    |8A834F;
                       db $80,$5F,$7F,$80,$00,$80,$00,$26   ;8A8347|        |      ;
 
                     + RTS                                  ;8A834F|60      |      ;
 
          CODE_8A8350:
                       PHB                                  ;8A8350|8B      |      ;
                       PHK                                  ;8A8351|4B      |      ;
                       PLB                                  ;8A8352|AB      |      ;
                       LDY.W #$835D                         ;8A8353|A05D83  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8356|22CAA080|80A0CA;
                       PLB                                  ;8A835A|AB      |      ;
                       BRA +                                ;8A835B|8008    |8A8365;
                       db $00,$60,$7F,$80,$00,$80,$00,$26   ;8A835D|        |      ;
 
                     + RTS                                  ;8A8365|60      |      ;
 
          CODE_8A8366:
                       PHB                                  ;8A8366|8B      |      ;
                       PHK                                  ;8A8367|4B      |      ;
                       PLB                                  ;8A8368|AB      |      ;
                       LDY.W #$8373                         ;8A8369|A07383  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A836C|22CAA080|80A0CA;
                       PLB                                  ;8A8370|AB      |      ;
                       BRA +                                ;8A8371|8008    |8A837B;
 
                       db $80,$60,$7F,$80,$00,$80,$00,$26   ;8A8373|        |      ;
 
                     + RTS                                  ;8A837B|60      |      ;
 
 
          CODE_8A837C:
                       PHB                                  ;8A837C|8B      |      ;
                       PHK                                  ;8A837D|4B      |      ;
                       PLB                                  ;8A837E|AB      |      ;
                       LDY.W #$8389                         ;8A837F|A08983  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8382|22CAA080|80A0CA;
                       PLB                                  ;8A8386|AB      |      ;
                       BRA +                                ;8A8387|8008    |8A8391;
                       db $00,$61,$7F,$80,$00,$80,$00,$26   ;8A8389|        |      ;
 
                     + RTS                                  ;8A8391|60      |      ;
 
          CODE_8A8392:
                       PHB                                  ;8A8392|8B      |      ;
                       PHK                                  ;8A8393|4B      |      ;
                       PLB                                  ;8A8394|AB      |      ;
                       LDY.W #$839F                         ;8A8395|A09F83  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8398|22CAA080|80A0CA;
                       PLB                                  ;8A839C|AB      |      ;
                       BRA +                                ;8A839D|8008    |8A83A7;
 
                       db $80,$61,$7F,$80,$00,$80,$00,$26   ;8A839F|        |      ;
 
                     + RTS                                  ;8A83A7|60      |      ;
 
 
          CODE_8A83A8:
                       PHB                                  ;8A83A8|8B      |      ;
                       PHK                                  ;8A83A9|4B      |      ;
                       PLB                                  ;8A83AA|AB      |      ;
                       LDY.W #$83B5                         ;8A83AB|A0B583  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A83AE|22CAA080|80A0CA;
                       PLB                                  ;8A83B2|AB      |      ;
                       BRA +                                ;8A83B3|8008    |8A83BD;
                       db $00,$62,$7F,$80,$00,$80,$00,$26   ;8A83B5|        |      ;
 
                     + RTS                                  ;8A83BD|60      |      ;
 
          CODE_8A83BE:
                       PHB                                  ;8A83BE|8B      |      ;
                       PHK                                  ;8A83BF|4B      |      ;
                       PLB                                  ;8A83C0|AB      |      ;
                       LDY.W #$83CB                         ;8A83C1|A0CB83  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A83C4|22CAA080|80A0CA;
                       PLB                                  ;8A83C8|AB      |      ;
                       BRA +                                ;8A83C9|8008    |8A83D3;
 
                       db $80,$62,$7F,$80,$00,$80,$00,$26   ;8A83CB|        |      ;
 
                     + RTS                                  ;8A83D3|60      |      ;
 
 
          CODE_8A83D4:
                       PHB                                  ;8A83D4|8B      |      ;
                       PHK                                  ;8A83D5|4B      |      ;
                       PLB                                  ;8A83D6|AB      |      ;
                       LDY.W #$83E1                         ;8A83D7|A0E183  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A83DA|22CAA080|80A0CA;
                       PLB                                  ;8A83DE|AB      |      ;
                       BRA +                                ;8A83DF|8008    |8A83E9;
 
                       db $00,$63,$7F,$80,$00,$80,$00,$26   ;8A83E1|        |      ;
 
                     + RTS                                  ;8A83E9|60      |      ;
 
 
          CODE_8A83EA:
                       PHB                                  ;8A83EA|8B      |      ;
                       PHK                                  ;8A83EB|4B      |      ;
                       PLB                                  ;8A83EC|AB      |      ;
                       LDY.W #$83F7                         ;8A83ED|A0F783  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A83F0|22CAA080|80A0CA;
                       PLB                                  ;8A83F4|AB      |      ;
                       BRA +                                ;8A83F5|8008    |8A83FF;
 
                       db $80,$63,$7F,$80,$00,$80,$00,$26   ;8A83F7|        |      ;
 
                     + RTS                                  ;8A83FF|60      |      ;
 
 
          CODE_8A8400:
                       PHB                                  ;8A8400|8B      |      ;
                       PHK                                  ;8A8401|4B      |      ;
                       PLB                                  ;8A8402|AB      |      ;
                       LDY.W #$840D                         ;8A8403|A00D84  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8406|22CAA080|80A0CA;
                       PLB                                  ;8A840A|AB      |      ;
                       BRA +                                ;8A840B|8008    |8A8415;
 
                       db $00,$5F,$7F,$80,$00,$80,$40,$26   ;8A840D|        |      ;
 
                     + RTS                                  ;8A8415|60      |      ;
 
 
          CODE_8A8416:
                       PHB                                  ;8A8416|8B      |      ;
                       PHK                                  ;8A8417|4B      |      ;
                       PLB                                  ;8A8418|AB      |      ;
                       LDY.W #$8423                         ;8A8419|A02384  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A841C|22CAA080|80A0CA;
                       PLB                                  ;8A8420|AB      |      ;
                       BRA +                                ;8A8421|8008    |8A842B;
                       db $80,$5F,$7F,$80,$00,$80,$40,$26   ;8A8423|        |      ;
 
                     + RTS                                  ;8A842B|60      |      ;
 
          CODE_8A842C:
                       PHB                                  ;8A842C|8B      |      ;
                       PHK                                  ;8A842D|4B      |      ;
                       PLB                                  ;8A842E|AB      |      ;
                       LDY.W #$8439                         ;8A842F|A03984  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8432|22CAA080|80A0CA;
                       PLB                                  ;8A8436|AB      |      ;
                       BRA +                                ;8A8437|8008    |8A8441;
 
                       db $00,$60,$7F,$80,$00,$80,$40,$26   ;8A8439|        |      ;
 
                     + RTS                                  ;8A8441|60      |      ;
 
 
          CODE_8A8442:
                       PHB                                  ;8A8442|8B      |      ;
                       PHK                                  ;8A8443|4B      |      ;
                       PLB                                  ;8A8444|AB      |      ;
                       LDY.W #$844F                         ;8A8445|A04F84  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8448|22CAA080|80A0CA;
                       PLB                                  ;8A844C|AB      |      ;
                       BRA +                                ;8A844D|8008    |8A8457;
 
                       db $80,$60,$7F,$80,$00,$80,$40,$26   ;8A844F|        |      ;
 
                     + RTS                                  ;8A8457|60      |      ;
 
 
          CODE_8A8458:
                       PHB                                  ;8A8458|8B      |      ;
                       PHK                                  ;8A8459|4B      |      ;
                       PLB                                  ;8A845A|AB      |      ;
                       LDY.W #$8465                         ;8A845B|A06584  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A845E|22CAA080|80A0CA;
                       PLB                                  ;8A8462|AB      |      ;
                       BRA +                                ;8A8463|8008    |8A846D;
                       db $00,$61,$7F,$80,$00,$80,$40,$26   ;8A8465|        |      ;
 
                     + RTS                                  ;8A846D|60      |      ;
 
          CODE_8A846E:
                       PHB                                  ;8A846E|8B      |      ;
                       PHK                                  ;8A846F|4B      |      ;
                       PLB                                  ;8A8470|AB      |      ;
                       LDY.W #$847B                         ;8A8471|A07B84  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8474|22CAA080|80A0CA;
                       PLB                                  ;8A8478|AB      |      ;
                       BRA +                                ;8A8479|8008    |8A8483;
                       db $80,$61,$7F,$80,$00,$80,$40,$26   ;8A847B|        |      ;
 
                     + RTS                                  ;8A8483|60      |      ;
 
          CODE_8A8484:
                       PHB                                  ;8A8484|8B      |      ;
                       PHK                                  ;8A8485|4B      |      ;
                       PLB                                  ;8A8486|AB      |      ;
                       LDY.W #$8491                         ;8A8487|A09184  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A848A|22CAA080|80A0CA;
                       PLB                                  ;8A848E|AB      |      ;
                       BRA +                                ;8A848F|8008    |8A8499;
                       db $00,$62,$7F,$80,$00,$80,$40,$26   ;8A8491|        |      ;
 
                     + RTS                                  ;8A8499|60      |      ;
 
          CODE_8A849A:
                       PHB                                  ;8A849A|8B      |      ;
                       PHK                                  ;8A849B|4B      |      ;
                       PLB                                  ;8A849C|AB      |      ;
                       LDY.W #$84A7                         ;8A849D|A0A784  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A84A0|22CAA080|80A0CA;
                       PLB                                  ;8A84A4|AB      |      ;
                       BRA +                                ;8A84A5|8008    |8A84AF;
 
                       db $80,$62,$7F,$80,$00,$80,$40,$26   ;8A84A7|        |      ;
 
                     + RTS                                  ;8A84AF|60      |      ;
 
 
          CODE_8A84B0:
                       PHB                                  ;8A84B0|8B      |      ;
                       PHK                                  ;8A84B1|4B      |      ;
                       PLB                                  ;8A84B2|AB      |      ;
                       LDY.W #$84BD                         ;8A84B3|A0BD84  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A84B6|22CAA080|80A0CA;
                       PLB                                  ;8A84BA|AB      |      ;
                       BRA +                                ;8A84BB|8008    |8A84C5;
 
                       db $00,$63,$7F,$80,$00,$80,$40,$26   ;8A84BD|        |      ;
 
                     + RTS                                  ;8A84C5|60      |      ;
 
 
          CODE_8A84C6:
                       PHB                                  ;8A84C6|8B      |      ;
                       PHK                                  ;8A84C7|4B      |      ;
                       PLB                                  ;8A84C8|AB      |      ;
                       LDY.W #$84D3                         ;8A84C9|A0D384  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A84CC|22CAA080|80A0CA;
                       PLB                                  ;8A84D0|AB      |      ;
                       BRA +                                ;8A84D1|8008    |8A84DB;
 
                       db $80,$63,$7F,$80,$00,$80,$40,$26   ;8A84D3|        |      ;
 
                     + RTS                                  ;8A84DB|60      |      ;
 
 
       CODE_FL_8A84DC:
                       LDX.W #$0BFF                         ;8A84DC|A2FF0B  |      ;
 
                     - STZ.W $0D7C,X                        ;8A84DF|9E7C0D  |870D7C;
                       DEX                                  ;8A84E2|CA      |      ;
                       BNE -                                ;8A84E3|D0FA    |8A84DF;
                       STZ.W $0D7C                          ;8A84E5|9C7C0D  |870D7C;
                       LDX.W #$0273                         ;8A84E8|A27302  |      ;
                       LDA.W #$0000                         ;8A84EB|A90000  |      ;
 
                     - STA.W $04E8,X                        ;8A84EE|9DE804  |8704E8;
                       DEX                                  ;8A84F1|CA      |      ;
                       BNE -                                ;8A84F2|D0FA    |8A84EE;
                       STZ.W $04E8                          ;8A84F4|9CE804  |8704E8;
                       LDX.W #$1615                         ;8A84F7|A21516  |      ;
                       LDA.W #$0000                         ;8A84FA|A90000  |      ;
 
                     - STA.L $7E66E0,X                      ;8A84FD|9FE0667E|7E66E0;
                       DEX                                  ;8A8501|CA      |      ;
                       BNE -                                ;8A8502|D0F9    |8A84FD;
                       STA.L $7E66E0                        ;8A8504|8FE0667E|7E66E0;
                       LDX.W #$00FE                         ;8A8508|A2FE00  |      ;
 
                     - LDA.W #$00FF                         ;8A850B|A9FF00  |      ;
                       STA.W Board,X                        ;8A850E|9D7C0F  |870F7C;
                       STA.W $0D7C,X                        ;8A8511|9D7C0D  |870D7C;
                       DEX                                  ;8A8514|CA      |      ;
                       DEX                                  ;8A8515|CA      |      ;
                       BNE -                                ;8A8516|D0F3    |8A850B;
                       JSL.L CODE_FL_86D459                 ;8A8518|2259D486|86D459;
                       JSL.L CODE_FL_89B18A                 ;8A851C|228AB189|89B18A;
                       RTL                                  ;8A8520|6B      |      ;
 
       CODE_FL_8A8521:
                       JSL.L CODE_FL_809E38                 ;8A8521|22389E80|809E38;
                       LDA.W #$0000                         ;8A8525|A90000  |      ;
                       JSL.L CODE_FL_80A1CF                 ;8A8528|22CFA180|80A1CF;
                       LDA.W #$0000                         ;8A852C|A90000  |      ;
                       JSL.L CODE_FL_80A1E0                 ;8A852F|22E0A180|80A1E0;
                       LDA.W #$0000                         ;8A8533|A90000  |      ;
                       JSL.L CODE_FL_80A1F1                 ;8A8536|22F1A180|80A1F1;
                       SEP #$30                             ;8A853A|E230    |      ;
                       LDA.B #$80                           ;8A853C|A980    |      ;
                       STA.W $01B6                          ;8A853E|8DB601  |8701B6;
                       LDA.B #$02                           ;8A8541|A902    |      ;
                       STA.W $01BA                          ;8A8543|8DBA01  |8701BA;
                       LDA.B #$72                           ;8A8546|A972    |      ;
                       STA.W $01BC                          ;8A8548|8DBC01  |8701BC;
                       LDA.B #$78                           ;8A854B|A978    |      ;
                       STA.W $01BD                          ;8A854D|8DBD01  |8701BD;
                       LDA.B #$60                           ;8A8550|A960    |      ;
                       STA.W $01BE                          ;8A8552|8DBE01  |8701BE;
                       STZ.W $01BF                          ;8A8555|9CBF01  |8701BF;
                       LDA.B #$22                           ;8A8558|A922    |      ;
                       STA.W $01C0                          ;8A855A|8DC001  |8701C0;
                       STZ.W $01C1                          ;8A855D|9CC101  |8701C1;
                       STZ.W $01B7                          ;8A8560|9CB701  |8701B7;
                       STZ.W BG1HOFS                        ;8A8563|9C0D21  |87210D;
                       STZ.W BG1HOFS                        ;8A8566|9C0D21  |87210D;
                       STZ.W BG1VOFS                        ;8A8569|9C0E21  |87210E;
                       STZ.W BG1VOFS                        ;8A856C|9C0E21  |87210E;
                       STZ.W BG2HOFS                        ;8A856F|9C0F21  |87210F;
                       STZ.W BG2HOFS                        ;8A8572|9C0F21  |87210F;
                       STZ.W BG2VOFS                        ;8A8575|9C1021  |872110;
                       STZ.W BG2VOFS                        ;8A8578|9C1021  |872110;
                       STZ.W BG3HOFS                        ;8A857B|9C1121  |872111;
                       STZ.W BG3HOFS                        ;8A857E|9C1121  |872111;
                       STZ.W BG3VOFS                        ;8A8581|9C1221  |872112;
                       STZ.W BG3VOFS                        ;8A8584|9C1221  |872112;
                       STZ.W BG4HOFS                        ;8A8587|9C1321  |872113;
                       STZ.W BG4HOFS                        ;8A858A|9C1321  |872113;
                       STZ.W BG4VOFS                        ;8A858D|9C1421  |872114;
                       STZ.W BG4VOFS                        ;8A8590|9C1421  |872114;
                       STZ.W VMAINC                         ;8A8593|9C1521  |872115;
                       STZ.W $01C2                          ;8A8596|9CC201  |8701C2;
                       STZ.W $01C3                          ;8A8599|9CC301  |8701C3;
                       STZ.W $01C4                          ;8A859C|9CC401  |8701C4;
                       STZ.W $01C5                          ;8A859F|9CC501  |8701C5;
                       STZ.W $01C6                          ;8A85A2|9CC601  |8701C6;
                       STZ.W $01C7                          ;8A85A5|9CC701  |8701C7;
                       STZ.W $01C8                          ;8A85A8|9CC801  |8701C8;
                       STZ.W $01C9                          ;8A85AB|9CC901  |8701C9;
                       STZ.W $01CA                          ;8A85AE|9CCA01  |8701CA;
                       STZ.W $01DB                          ;8A85B1|9CDB01  |8701DB;
                       STZ.W $01DC                          ;8A85B4|9CDC01  |8701DC;
                       STZ.W $01DD                          ;8A85B7|9CDD01  |8701DD;
                       STZ.W $01DE                          ;8A85BA|9CDE01  |8701DE;
                       STZ.W $01DF                          ;8A85BD|9CDF01  |8701DF;
                       STZ.W $01E0                          ;8A85C0|9CE001  |8701E0;
                       STZ.W $01E1                          ;8A85C3|9CE101  |8701E1;
                       LDA.B #$13                           ;8A85C6|A913    |      ;
                       STA.W $01E2                          ;8A85C8|8DE201  |8701E2;
                       STZ.W $01E4                          ;8A85CB|9CE401  |8701E4;
                       LDA.B #$00                           ;8A85CE|A900    |      ;
                       STA.W $01E3                          ;8A85D0|8DE301  |8701E3;
                       STZ.W $01E5                          ;8A85D3|9CE501  |8701E5;
                       STZ.W CGADD                          ;8A85D6|9C2121  |872121;
                       STZ.W $01E6                          ;8A85D9|9CE601  |8701E6;
                       STZ.W $01E7                          ;8A85DC|9CE701  |8701E7;
                       LDA.B #$E0                           ;8A85DF|A9E0    |      ;
                       STA.W $01EA                          ;8A85E1|8DEA01  |8701EA;
                       LDA.B #$00                           ;8A85E4|A900    |      ;
                       STA.W $01EB                          ;8A85E6|8DEB01  |8701EB;
                       LDA.B #$81                           ;8A85E9|A981    |      ;
                       STA.W $01EC                          ;8A85EB|8DEC01  |8701EC;
                       STZ.W MDMAEN                         ;8A85EE|9C0B42  |87420B;
                       STZ.W $01F1                          ;8A85F1|9CF101  |8701F1;
                       STZ.W $021E                          ;8A85F4|9C1E02  |87021E;
                       STZ.W $01F1                          ;8A85F7|9CF101  |8701F1;
                       STZ.W HDMAEN                         ;8A85FA|9C0C42  |87420C;
                       REP #$30                             ;8A85FD|C230    |      ;
                       RTL                                  ;8A85FF|6B      |      ;
 
       CODE_FL_8A8600:
                       REP #$30                             ;8A8600|C230    |      ;
                       LDA.W #$0003                         ;8A8602|A90300  |      ;
                       STA.W $03A4                          ;8A8605|8DA403  |8703A4;
                       STA.W $03A6                          ;8A8608|8DA603  |8703A6;
                       LDA.W #$0009                         ;8A860B|A90900  |      ;
                       STA.W $03A8                          ;8A860E|8DA803  |8703A8;
                       STA.W $03AA                          ;8A8611|8DAA03  |8703AA;
                       LDA.W #$0004                         ;8A8614|A90400  |      ;
                       STA.W $03AC                          ;8A8617|8DAC03  |8703AC;
                       STA.W $03AE                          ;8A861A|8DAE03  |8703AE;
                       LDA.W #$0009                         ;8A861D|A90900  |      ;
                       STA.W $03B0                          ;8A8620|8DB003  |8703B0;
                       STA.W $03B2                          ;8A8623|8DB203  |8703B2;
                       JSL.L CODE_FL_86D3C7                 ;8A8626|22C7D386|86D3C7;
                       JSL.L CODE_FL_86D459                 ;8A862A|2259D486|86D459;
                       STZ.W $03DA                          ;8A862E|9CDA03  |8703DA;
                       STZ.W $03DC                          ;8A8631|9CDC03  |8703DC;
                       STZ.W $03D6                          ;8A8634|9CD603  |8703D6;
                       STZ.W $03D8                          ;8A8637|9CD803  |8703D8;
                       STZ.W $0324                          ;8A863A|9C2403  |870324;
                       STZ.W $0326                          ;8A863D|9C2603  |870326;
                       STZ.W Board_Speed                    ;8A8640|9CDE02  |8702DE;
                       STZ.W $02E0                          ;8A8643|9CE002  |8702E0;
                       STZ.W $03E2                          ;8A8646|9CE203  |8703E2;
                       STZ.W $03E4                          ;8A8649|9CE403  |8703E4;
                       STZ.W $02E2                          ;8A864C|9CE202  |8702E2;
                       STZ.W $02E4                          ;8A864F|9CE402  |8702E4;
                       STZ.W $030E                          ;8A8652|9C0E03  |87030E;
                       STZ.W $0310                          ;8A8655|9C1003  |870310;
                       STZ.W $0312                          ;8A8658|9C1203  |870312;
                       STZ.W $0314                          ;8A865B|9C1403  |870314;
                       STZ.W $0316                          ;8A865E|9C1603  |870316;
                       STZ.W $0318                          ;8A8661|9C1803  |870318;
                       STZ.W $031A                          ;8A8664|9C1A03  |87031A;
                       STZ.W $031C                          ;8A8667|9C1C03  |87031C;
                       STZ.W $031E                          ;8A866A|9C1E03  |87031E;
                       STZ.W $0320                          ;8A866D|9C2003  |870320;
                       STZ.W $04F4                          ;8A8670|9CF404  |8704F4;
                       STZ.W $04F6                          ;8A8673|9CF604  |8704F6;
                       STZ.W $0504                          ;8A8676|9C0405  |870504;
                       STZ.W $0506                          ;8A8679|9C0605  |870506;
                       STZ.W $0508                          ;8A867C|9C0805  |870508;
                       STZ.W $050A                          ;8A867F|9C0A05  |87050A;
                       STZ.W $050E                          ;8A8682|9C0E05  |87050E;
                       STZ.W $0510                          ;8A8685|9C1005  |870510;
                       STZ.W $0512                          ;8A8688|9C1205  |870512;
                       STZ.W $0514                          ;8A868B|9C1405  |870514;
                       STZ.W $0516                          ;8A868E|9C1605  |870516;
                       STZ.W $0630                          ;8A8691|9C3006  |870630;
                       STZ.W $0632                          ;8A8694|9C3206  |870632;
                       STZ.W $0634                          ;8A8697|9C3406  |870634;
                       STZ.W $0636                          ;8A869A|9C3606  |870636;
                       STZ.W $0638                          ;8A869D|9C3806  |870638;
                       STZ.W $063A                          ;8A86A0|9C3A06  |87063A;
                       STZ.W $063C                          ;8A86A3|9C3C06  |87063C;
                       STZ.W $063E                          ;8A86A6|9C3E06  |87063E;
                       STZ.W $0640                          ;8A86A9|9C4006  |870640;
                       STZ.W $0642                          ;8A86AC|9C4206  |870642;
                       STZ.W $0518                          ;8A86AF|9C1805  |870518;
                       STZ.W $0644                          ;8A86B2|9C4406  |870644;
                       STZ.W $0460                          ;8A86B5|9C6004  |870460;
                       STZ.W $0462                          ;8A86B8|9C6204  |870462;
                       STZ.W $0464                          ;8A86BB|9C6404  |870464;
                       STZ.W $0466                          ;8A86BE|9C6604  |870466;
                       STZ.W $0468                          ;8A86C1|9C6804  |870468;
                       STZ.W $046A                          ;8A86C4|9C6A04  |87046A;
                       STZ.W $0480                          ;8A86C7|9C8004  |870480;
                       STZ.W $0482                          ;8A86CA|9C8204  |870482;
                       LDA.W $02A8                          ;8A86CD|ADA802  |8702A8;
                       CMP.W #$0000                         ;8A86D0|C90000  |      ;
                       BNE +                                ;8A86D3|D01E    |8A86F3;
                       LDA.L GameMode                       ;8A86D5|AFFE387E|7E38FE;
                       CMP.W #$0000                         ;8A86D9|C90000  |      ;
                       BEQ +                                ;8A86DC|F015    |8A86F3;
                       CMP.W #$0001                         ;8A86DE|C90100  |      ;
                       BEQ +                                ;8A86E1|F010    |8A86F3;
                       CMP.W #$0002                         ;8A86E3|C90200  |      ;
                       BEQ ++                               ;8A86E6|F014    |8A86FC;
                       CMP.W #$0003                         ;8A86E8|C90300  |      ;
                       BEQ ++                               ;8A86EB|F00F    |8A86FC;
                       LDA.L $7E943C                        ;8A86ED|AF3C947E|7E943C;
                       BNE ++                               ;8A86F1|D009    |8A86FC;
 
                     + STZ.W Timer_Hours                    ;8A86F3|9C3203  |870332;
                       STZ.W Timer_Minutes                  ;8A86F6|9C3403  |870334;
                       STZ.W Timer_Seconds                  ;8A86F9|9C3603  |870336;
 
                    ++ STZ.W TimerEnabled                   ;8A86FC|9C8003  |870380;
                       STZ.W $037C                          ;8A86FF|9C7C03  |87037C;
                       STZ.W $037E                          ;8A8702|9C7E03  |87037E;
                       STZ.W $03D6                          ;8A8705|9CD603  |8703D6;
                       STZ.W $03D8                          ;8A8708|9CD803  |8703D8;
                       STZ.W $04D2                          ;8A870B|9CD204  |8704D2;
                       STZ.W $04D4                          ;8A870E|9CD404  |8704D4;
                       STZ.W $0404                          ;8A8711|9C0404  |870404;
                       STZ.W $0406                          ;8A8714|9C0604  |870406;
                       STZ.W $0408                          ;8A8717|9C0804  |870408;
                       STZ.W $040A                          ;8A871A|9C0A04  |87040A;
                       STZ.W $04DE                          ;8A871D|9CDE04  |8704DE;
                       STZ.W $04E0                          ;8A8720|9CE004  |8704E0;
                       STZ.W TimeTrial_Minutes              ;8A8723|9C8E03  |87038E;
                       STZ.W TimeTrial_Seconds              ;8A8726|9C9003  |870390;
                       STZ.W TimeTrial_Finished             ;8A8729|9C9203  |870392;
                       LDA.W #$0000                         ;8A872C|A90000  |      ;
                       STA.L $7E8FC0                        ;8A872F|8FC08F7E|7E8FC0;
                       STA.L $7E8FC2                        ;8A8733|8FC28F7E|7E8FC2;
                       STA.L $7E8FC4                        ;8A8737|8FC48F7E|7E8FC4;
                       STA.L $7E903A                        ;8A873B|8F3A907E|7E903A;
                       STA.L $7E903C                        ;8A873F|8F3C907E|7E903C;
                       STA.L $7E903E                        ;8A8743|8F3E907E|7E903E;
                       STA.L $7E8F42                        ;8A8747|8F428F7E|7E8F42;
                       STA.L $7E8F44                        ;8A874B|8F448F7E|7E8F44;
                       STA.L $7E8F46                        ;8A874F|8F468F7E|7E8F46;
                       STA.L $7E9040                        ;8A8753|8F40907E|7E9040;
                       STA.L $7E9042                        ;8A8757|8F42907E|7E9042;
                       STA.L $7E9044                        ;8A875B|8F44907E|7E9044;
                       STA.L $7E9046                        ;8A875F|8F46907E|7E9046;
                       STA.L $7E9048                        ;8A8763|8F48907E|7E9048;
                       STA.L $7E904A                        ;8A8767|8F4A907E|7E904A;
                       STA.L $7E904C                        ;8A876B|8F4C907E|7E904C;
                       STA.W $0460                          ;8A876F|8D6004  |870460;
                       STA.W $0462                          ;8A8772|8D6204  |870462;
                       STA.W $0464                          ;8A8775|8D6404  |870464;
                       STA.W $0466                          ;8A8778|8D6604  |870466;
                       STA.W $0468                          ;8A877B|8D6804  |870468;
                       STA.W $046A                          ;8A877E|8D6A04  |87046A;
                       STA.W $0438                          ;8A8781|8D3804  |870438;
                       STA.W $043A                          ;8A8784|8D3A04  |87043A;
                       LDA.W #$0002                         ;8A8787|A90200  |      ;
                       STA.W $03BC                          ;8A878A|8DBC03  |8703BC;
                       LDA.W #$0004                         ;8A878D|A90400  |      ;
                       STA.W $03C0                          ;8A8790|8DC003  |8703C0;
                       LDA.W #$0006                         ;8A8793|A90600  |      ;
                       STA.W $03BE                          ;8A8796|8DBE03  |8703BE;
                       LDA.W #$0008                         ;8A8799|A90800  |      ;
                       STA.W $03C2                          ;8A879C|8DC203  |8703C2;
                       RTL                                  ;8A879F|6B      |      ;
 
       CODE_FL_8A87A0:
                       SEP #$20                             ;8A87A0|E220    |      ;
                       LDX.W #$0067                         ;8A87A2|A26700  |      ;
 
                     - STZ.W $02CA,X                        ;8A87A5|9ECA02  |8302CA;
                       DEX                                  ;8A87A8|CA      |      ;
                       BNE -                                ;8A87A9|D0FA    |8A87A5;
                       STZ.W $02CA                          ;8A87AB|9CCA02  |8302CA;
                       JSL.L CODE_FL_8A88F3                 ;8A87AE|22F3888A|8A88F3;
                       REP #$20                             ;8A87B2|C220    |      ;
                       RTL                                  ;8A87B4|6B      |      ;
 
       CODE_FL_8A87B5:
                       LDY.W #$0040                         ;8A87B5|A04000  |      ;
                       LDX.W #$0000                         ;8A87B8|A20000  |      ;
 
                     - LDA.L $7E8716,X                      ;8A87BB|BF16877E|7E8716;
                       STA.L $7E509C,X                      ;8A87BF|9F9C507E|7E509C;
                       INX                                  ;8A87C3|E8      |      ;
                       DEY                                  ;8A87C4|88      |      ;
                       INX                                  ;8A87C5|E8      |      ;
                       DEY                                  ;8A87C6|88      |      ;
                       BNE -                                ;8A87C7|D0F2    |8A87BB;
                       LDY.W #$001E                         ;8A87C9|A01E00  |      ;
                       LDX.W #$0000                         ;8A87CC|A20000  |      ;
 
                     - LDA.W #$0000                         ;8A87CF|A90000  |      ;
                       STA.L $7E8718,X                      ;8A87D2|9F18877E|7E8718;
                       INX                                  ;8A87D6|E8      |      ;
                       INX                                  ;8A87D7|E8      |      ;
                       DEY                                  ;8A87D8|88      |      ;
                       DEY                                  ;8A87D9|88      |      ;
                       BNE -                                ;8A87DA|D0F3    |8A87CF;
                       LDY.W #$001E                         ;8A87DC|A01E00  |      ;
                       LDX.W #$0000                         ;8A87DF|A20000  |      ;
 
                     - LDA.W #$0000                         ;8A87E2|A90000  |      ;
                       STA.L $7E8738,X                      ;8A87E5|9F38877E|7E8738;
                       INX                                  ;8A87E9|E8      |      ;
                       INX                                  ;8A87EA|E8      |      ;
                       DEY                                  ;8A87EB|88      |      ;
                       DEY                                  ;8A87EC|88      |      ;
                       BNE -                                ;8A87ED|D0F3    |8A87E2;
                       RTL                                  ;8A87EF|6B      |      ;
 
       CODE_FL_8A87F0:
                       LDA.W #$0000                         ;8A87F0|A90000  |      ;
                       STA.L $7E52D6                        ;8A87F3|8FD6527E|7E52D6;
                       STA.L $7E52D4                        ;8A87F7|8FD4527E|7E52D4;
                       JSL.L StartDecompression             ;8A87FB|222DBB80|80BB2D;
                       dl DATA8_8CEC8F                      ;8A87FF|        |8CEC8F;
                       dl $7E3D1C                           ;8A8802|        |7E3D1C;
                       LDA.W #$0000                         ;8A8805|A90000  |      ;
                       STA.L $7E52CE                        ;8A8808|8FCE527E|7E52CE;
                       STA.L $7E52CC                        ;8A880C|8FCC527E|7E52CC;
                       LDA.W #$FFFE                         ;8A8810|A9FEFF  |      ;
                       STA.L $7E52D0                        ;8A8813|8FD0527E|7E52D0;
                       LDA.W #$0000                         ;8A8817|A90000  |      ;
                       STA.L $7E52D2                        ;8A881A|8FD2527E|7E52D2;
                       RTL                                  ;8A881E|6B      |      ;
 
       CODE_FL_8A881F:
                       LDA.W #$0000                         ;8A881F|A90000  |      ;
                       STA.L $7E9349                        ;8A8822|8F49937E|7E9349;
                       STA.L $7E935B                        ;8A8826|8F5B937E|7E935B;
                       SEP #$20                             ;8A882A|E220    |      ;
                       REP #$10                             ;8A882C|C210    |      ;
                       LDX.W #$023D                         ;8A882E|A23D02  |      ;
 
                     - STZ.W Difficulty,X                   ;8A8831|9EAA02  |8A02AA;
                       DEX                                  ;8A8834|CA      |      ;
                       BNE -                                ;8A8835|D0FA    |8A8831;
                       STZ.W Difficulty                     ;8A8837|9CAA02  |8A02AA;
                       LDX.W #$061F                         ;8A883A|A21F06  |      ;
 
                     - STZ.W $075C,X                        ;8A883D|9E5C07  |8A075C;
                       DEX                                  ;8A8840|CA      |      ;
                       BNE -                                ;8A8841|D0FA    |8A883D;
                       STZ.W $075C                          ;8A8843|9C5C07  |8A075C;
                       LDX.W #$0BFF                         ;8A8846|A2FF0B  |      ;
 
                     - STZ.W $0D7C,X                        ;8A8849|9E7C0D  |8A0D7C;
                       DEX                                  ;8A884C|CA      |      ;
                       BNE -                                ;8A884D|D0FA    |8A8849;
                       STZ.W $0D7C                          ;8A884F|9C7C0D  |8A0D7C;
                       LDX.W #$0193                         ;8A8852|A29301  |      ;
 
                     - STZ.W $0354,X                        ;8A8855|9E5403  |8A0354;
                       DEX                                  ;8A8858|CA      |      ;
                       BNE -                                ;8A8859|D0FA    |8A8855;
                       STZ.W $0354                          ;8A885B|9C5403  |8A0354;
                       LDX.W #$0BFF                         ;8A885E|A2FF0B  |      ;
 
                     - STZ.W $0D7C,X                        ;8A8861|9E7C0D  |8A0D7C;
                       DEX                                  ;8A8864|CA      |      ;
                       BNE -                                ;8A8865|D0FA    |8A8861;
                       STZ.W $0D7C                          ;8A8867|9C7C0D  |8A0D7C;
                       LDX.W #$0273                         ;8A886A|A27302  |      ;
                       LDA.B #$00                           ;8A886D|A900    |      ;
 
                     - STA.W $04E8,X                        ;8A886F|9DE804  |8A04E8;
                       DEX                                  ;8A8872|CA      |      ;
                       BNE -                                ;8A8873|D0FA    |8A886F;
                       STZ.W $04E8                          ;8A8875|9CE804  |8A04E8;
                       LDX.W #$0027                         ;8A8878|A22700  |      ;
                       LDA.B #$00                           ;8A887B|A900    |      ;
 
                     - STA.L $7E9438,X                      ;8A887D|9F38947E|7E9438;
                       DEX                                  ;8A8881|CA      |      ;
                       BNE -                                ;8A8882|D0F9    |8A887D;
                       STA.L $7E9438                        ;8A8884|8F38947E|7E9438;
                       LDX.W #$1615                         ;8A8888|A21516  |      ;
                       LDA.B #$00                           ;8A888B|A900    |      ;
 
                     - STA.L $7E66E0,X                      ;8A888D|9FE0667E|7E66E0;
                       DEX                                  ;8A8891|CA      |      ;
                       BNE -                                ;8A8892|D0F9    |8A888D;
                       STA.L $7E66E0                        ;8A8894|8FE0667E|7E66E0;
                       LDX.W #$03E3                         ;8A8898|A2E303  |      ;
                       LDA.B #$00                           ;8A889B|A900    |      ;
 
                     - STA.L $7E8AF6,X                      ;8A889D|9FF68A7E|7E8AF6;
                       DEX                                  ;8A88A1|CA      |      ;
                       BNE -                                ;8A88A2|D0F9    |8A889D;
                       STA.L $7E8AF6                        ;8A88A4|8FF68A7E|7E8AF6;
                       LDX.W #$09FF                         ;8A88A8|A2FF09  |      ;
                       LDA.B #$00                           ;8A88AB|A900    |      ;
 
                     - STA.L $7E7CF6,X                      ;8A88AD|9FF67C7E|7E7CF6;
                       DEX                                  ;8A88B1|CA      |      ;
                       BNE -                                ;8A88B2|D0F9    |8A88AD;
                       STA.L $7E7CF6                        ;8A88B4|8FF67C7E|7E7CF6;
                       JSL.L CODE_FL_8A8AB6                 ;8A88B8|22B68A8A|8A8AB6;
                       SEP #$20                             ;8A88BC|E220    |      ;
                       REP #$10                             ;8A88BE|C210    |      ;
                       LDX.W #$001B                         ;8A88C0|A21B00  |      ;
                       LDA.B #$00                           ;8A88C3|A900    |      ;
 
                     - STA.L $7E3900,X                      ;8A88C5|9F00397E|7E3900;
                       DEX                                  ;8A88C9|CA      |      ;
                       BNE -                                ;8A88CA|D0F9    |8A88C5;
                       STA.L $7E3900                        ;8A88CC|8F00397E|7E3900;
                       LDX.W #$0462                         ;8A88D0|A26204  |      ;
                       LDA.B #$00                           ;8A88D3|A900    |      ;
 
                     - STA.L $7E8EDA,X                      ;8A88D5|9FDA8E7E|7E8EDA;
                       DEX                                  ;8A88D9|CA      |      ;
                       BNE -                                ;8A88DA|D0F9    |8A88D5;
                       STA.L $7E8EDA                        ;8A88DC|8FDA8E7E|7E8EDA;
                       LDX.W #$2DCB                         ;8A88E0|A2CB2D  |      ;
                       LDA.B #$00                           ;8A88E3|A900    |      ;
 
                     - STA.L $7E3900,X                      ;8A88E5|9F00397E|7E3900;
                       DEX                                  ;8A88E9|CA      |      ;
                       BNE -                                ;8A88EA|D0F9    |8A88E5;
                       STA.L $7E3900                        ;8A88EC|8F00397E|7E3900;
                       REP #$20                             ;8A88F0|C220    |      ;
                       RTL                                  ;8A88F2|6B      |      ;
 
       CODE_FL_8A88F3:
                       SEP #$20                             ;8A88F3|E220    |      ;
                       LDX.W #$0193                         ;8A88F5|A29301  |      ;
 
                     - STZ.W $0354,X                        ;8A88F8|9E5403  |830354;
                       DEX                                  ;8A88FB|CA      |      ;
                       BNE -                                ;8A88FC|D0FA    |8A88F8;
                       STZ.W $0354                          ;8A88FE|9C5403  |830354;
                       LDX.W #$0BFF                         ;8A8901|A2FF0B  |      ;
 
                     - STZ.W $0D7C,X                        ;8A8904|9E7C0D  |830D7C;
                       DEX                                  ;8A8907|CA      |      ;
                       BNE -                                ;8A8908|D0FA    |8A8904;
                       STZ.W $0D7C                          ;8A890A|9C7C0D  |830D7C;
                       LDX.W #$0273                         ;8A890D|A27302  |      ;
                       LDA.B #$00                           ;8A8910|A900    |      ;
 
                     - STA.W $04E8,X                        ;8A8912|9DE804  |8304E8;
                       DEX                                  ;8A8915|CA      |      ;
                       BNE -                                ;8A8916|D0FA    |8A8912;
                       STZ.W $04E8                          ;8A8918|9CE804  |8304E8;
                       LDX.W #$1615                         ;8A891B|A21516  |      ;
                       LDA.B #$00                           ;8A891E|A900    |      ;
 
                     - STA.L $7E66E0,X                      ;8A8920|9FE0667E|7E66E0;
                       DEX                                  ;8A8924|CA      |      ;
                       BNE -                                ;8A8925|D0F9    |8A8920;
                       STA.L $7E66E0                        ;8A8927|8FE0667E|7E66E0;
                       LDX.W #$03FF                         ;8A892B|A2FF03  |      ;
                       LDA.B #$00                           ;8A892E|A900    |      ;
 
                     - STA.L Palette_Buffer,X               ;8A8930|9FF6867E|7E86F6;
                       DEX                                  ;8A8934|CA      |      ;
                       BNE -                                ;8A8935|D0F9    |8A8930;
                       STA.L Palette_Buffer                 ;8A8937|8FF6867E|7E86F6;
                       LDX.W #$03E3                         ;8A893B|A2E303  |      ;
                       LDA.B #$00                           ;8A893E|A900    |      ;
 
                     - STA.L $7E8AF6,X                      ;8A8940|9FF68A7E|7E8AF6;
                       DEX                                  ;8A8944|CA      |      ;
                       BNE -                                ;8A8945|D0F9    |8A8940;
                       STA.L $7E8AF6                        ;8A8947|8FF68A7E|7E8AF6;
                       LDX.W #$2DCB                         ;8A894B|A2CB2D  |      ;
                       LDA.B #$00                           ;8A894E|A900    |      ;
 
                     - STA.L $7E3900,X                      ;8A8950|9F00397E|7E3900;
                       DEX                                  ;8A8954|CA      |      ;
                       BNE -                                ;8A8955|D0F9    |8A8950;
                       STA.L $7E3900                        ;8A8957|8F00397E|7E3900;
                       LDX.W #$0462                         ;8A895B|A26204  |      ;
                       LDA.B #$00                           ;8A895E|A900    |      ;
 
                     - STA.L $7E8EDA,X                      ;8A8960|9FDA8E7E|7E8EDA;
                       DEX                                  ;8A8964|CA      |      ;
                       BNE -                                ;8A8965|D0F9    |8A8960;
                       STA.L $7E8EDA                        ;8A8967|8FDA8E7E|7E8EDA;
                       LDX.W #$09FF                         ;8A896B|A2FF09  |      ;
                       LDA.B #$00                           ;8A896E|A900    |      ;
 
                     - STA.L $7E7CF6,X                      ;8A8970|9FF67C7E|7E7CF6;
                       DEX                                  ;8A8974|CA      |      ;
                       BNE -                                ;8A8975|D0F9    |8A8970;
                       STA.L $7E7CF6                        ;8A8977|8FF67C7E|7E7CF6;
                       JSL.L CODE_FL_8A8AB6                 ;8A897B|22B68A8A|8A8AB6;
                       SEP #$20                             ;8A897F|E220    |      ;
                       REP #$10                             ;8A8981|C210    |      ;
                       LDX.W #$0059                         ;8A8983|A25900  |      ;
                       LDA.B #$00                           ;8A8986|A900    |      ;
 
                     - STA.L $7E9478,X                      ;8A8988|9F78947E|7E9478;
                       DEX                                  ;8A898C|CA      |      ;
                       BNE -                                ;8A898D|D0F9    |8A8988;
                       STA.L $7E9478                        ;8A898F|8F78947E|7E9478;
                       REP #$20                             ;8A8993|C220    |      ;
                       RTL                                  ;8A8995|6B      |      ;
 
       CODE_FL_8A8996:
                       SEP #$20                             ;8A8996|E220    |      ;
                       LDX.W #$0193                         ;8A8998|A29301  |      ;
 
                     - STZ.W $0354,X                        ;8A899B|9E5403  |870354;
                       DEX                                  ;8A899E|CA      |      ;
                       BNE -                                ;8A899F|D0FA    |8A899B;
                       STZ.W $0354                          ;8A89A1|9C5403  |870354;
                       LDX.W #$0BFF                         ;8A89A4|A2FF0B  |      ;
 
                     - STZ.W $0D7C,X                        ;8A89A7|9E7C0D  |870D7C;
                       DEX                                  ;8A89AA|CA      |      ;
                       BNE -                                ;8A89AB|D0FA    |8A89A7;
                       STZ.W $0D7C                          ;8A89AD|9C7C0D  |870D7C;
                       LDX.W #$0273                         ;8A89B0|A27302  |      ;
                       LDA.B #$00                           ;8A89B3|A900    |      ;
 
                     - STA.W $04E8,X                        ;8A89B5|9DE804  |8704E8;
                       DEX                                  ;8A89B8|CA      |      ;
                       BNE -                                ;8A89B9|D0FA    |8A89B5;
                       STZ.W $04E8                          ;8A89BB|9CE804  |8704E8;
                       LDX.W #$1615                         ;8A89BE|A21516  |      ;
                       LDA.B #$00                           ;8A89C1|A900    |      ;
 
                     - STA.L $7E66E0,X                      ;8A89C3|9FE0667E|7E66E0;
                       DEX                                  ;8A89C7|CA      |      ;
                       BNE -                                ;8A89C8|D0F9    |8A89C3;
                       STA.L $7E66E0                        ;8A89CA|8FE0667E|7E66E0;
                       LDX.W #$03E3                         ;8A89CE|A2E303  |      ;
                       LDA.B #$00                           ;8A89D1|A900    |      ;
 
                     - STA.L $7E8AF6,X                      ;8A89D3|9FF68A7E|7E8AF6;
                       DEX                                  ;8A89D7|CA      |      ;
                       BNE -                                ;8A89D8|D0F9    |8A89D3;
                       STA.L $7E8AF6                        ;8A89DA|8FF68A7E|7E8AF6;
                       REP #$20                             ;8A89DE|C220    |      ;
                       RTL                                  ;8A89E0|6B      |      ;
 
       CODE_FL_8A89E1:
                       SEP #$20                             ;8A89E1|E220    |      ;
                       LDX.W #$0193                         ;8A89E3|A29301  |      ;
 
                     - STZ.W $0354,X                        ;8A89E6|9E5403  |870354;
                       DEX                                  ;8A89E9|CA      |      ;
                       BNE -                                ;8A89EA|D0FA    |8A89E6;
                       STZ.W $0354                          ;8A89EC|9C5403  |870354;
                       LDX.W #$0BFF                         ;8A89EF|A2FF0B  |      ;
 
                     - STZ.W $0D7C,X                        ;8A89F2|9E7C0D  |870D7C;
                       DEX                                  ;8A89F5|CA      |      ;
                       BNE -                                ;8A89F6|D0FA    |8A89F2;
                       STZ.W $0D7C                          ;8A89F8|9C7C0D  |870D7C;
                       LDX.W #$0273                         ;8A89FB|A27302  |      ;
                       LDA.B #$00                           ;8A89FE|A900    |      ;
 
                     - STA.W $04E8,X                        ;8A8A00|9DE804  |8704E8;
                       DEX                                  ;8A8A03|CA      |      ;
                       BNE -                                ;8A8A04|D0FA    |8A8A00;
                       STZ.W $04E8                          ;8A8A06|9CE804  |8704E8;
                       LDX.W #$1615                         ;8A8A09|A21516  |      ;
                       LDA.B #$00                           ;8A8A0C|A900    |      ;
 
                     - STA.L $7E66E0,X                      ;8A8A0E|9FE0667E|7E66E0;
                       DEX                                  ;8A8A12|CA      |      ;
                       BNE -                                ;8A8A13|D0F9    |8A8A0E;
                       STA.L $7E66E0                        ;8A8A15|8FE0667E|7E66E0;
                       LDX.W #$03E3                         ;8A8A19|A2E303  |      ;
                       LDA.B #$00                           ;8A8A1C|A900    |      ;
 
                     - STA.L $7E8AF6,X                      ;8A8A1E|9FF68A7E|7E8AF6;
                       DEX                                  ;8A8A22|CA      |      ;
                       BNE -                                ;8A8A23|D0F9    |8A8A1E;
                       STA.L $7E8AF6                        ;8A8A25|8FF68A7E|7E8AF6;
                       LDX.W #$09FF                         ;8A8A29|A2FF09  |      ;
                       LDA.B #$00                           ;8A8A2C|A900    |      ;
 
                     - STA.L $7E7CF6,X                      ;8A8A2E|9FF67C7E|7E7CF6;
                       DEX                                  ;8A8A32|CA      |      ;
                       BNE -                                ;8A8A33|D0F9    |8A8A2E;
                       STA.L $7E7CF6                        ;8A8A35|8FF67C7E|7E7CF6;
                       JSL.L CODE_FL_8A8AB6                 ;8A8A39|22B68A8A|8A8AB6;
                       SEP #$20                             ;8A8A3D|E220    |      ;
                       REP #$10                             ;8A8A3F|C210    |      ;
                       LDX.W #$001B                         ;8A8A41|A21B00  |      ;
                       LDA.B #$00                           ;8A8A44|A900    |      ;
 
                     - STA.L $7E3900,X                      ;8A8A46|9F00397E|7E3900;
                       DEX                                  ;8A8A4A|CA      |      ;
                       BNE -                                ;8A8A4B|D0F9    |8A8A46;
                       STA.L $7E3900                        ;8A8A4D|8F00397E|7E3900;
                       LDA.B #$00                           ;8A8A51|A900    |      ;
                       STA.L $7E5294                        ;8A8A53|8F94527E|7E5294;
                       STA.L $7E5298                        ;8A8A57|8F98527E|7E5298;
                       STA.L $7E529C                        ;8A8A5B|8F9C527E|7E529C;
                       STA.L $7E52A0                        ;8A8A5F|8FA0527E|7E52A0;
                       STA.L $7E52A4                        ;8A8A63|8FA4527E|7E52A4;
                       STA.L $7E52A8                        ;8A8A67|8FA8527E|7E52A8;
                       STA.L $7E5296                        ;8A8A6B|8F96527E|7E5296;
                       STA.L $7E529A                        ;8A8A6F|8F9A527E|7E529A;
                       STA.L $7E529E                        ;8A8A73|8F9E527E|7E529E;
                       STA.L $7E52A2                        ;8A8A77|8FA2527E|7E52A2;
                       STA.L $7E52A6                        ;8A8A7B|8FA6527E|7E52A6;
                       STA.L $7E52AA                        ;8A8A7F|8FAA527E|7E52AA;
                       STA.L $7E52AC                        ;8A8A83|8FAC527E|7E52AC;
                       STA.L $7E52B0                        ;8A8A87|8FB0527E|7E52B0;
                       STA.L $7E52B4                        ;8A8A8B|8FB4527E|7E52B4;
                       STA.L $7E52B8                        ;8A8A8F|8FB8527E|7E52B8;
                       STA.L $7E52BC                        ;8A8A93|8FBC527E|7E52BC;
                       STA.L $7E52C0                        ;8A8A97|8FC0527E|7E52C0;
                       STA.L $7E52AE                        ;8A8A9B|8FAE527E|7E52AE;
                       STA.L $7E52B2                        ;8A8A9F|8FB2527E|7E52B2;
                       STA.L $7E52B6                        ;8A8AA3|8FB6527E|7E52B6;
                       STA.L $7E52BA                        ;8A8AA7|8FBA527E|7E52BA;
                       STA.L $7E52BE                        ;8A8AAB|8FBE527E|7E52BE;
                       STA.L $7E52C2                        ;8A8AAF|8FC2527E|7E52C2;
                       REP #$20                             ;8A8AB3|C220    |      ;
                       RTL                                  ;8A8AB5|6B      |      ;
 
       CODE_FL_8A8AB6:
                       SEP #$20                             ;8A8AB6|E220    |      ;
                       REP #$10                             ;8A8AB8|C210    |      ;
                       LDX.W #$2CFF                         ;8A8ABA|A2FF2C  |      ;
                       LDA.B #$00                           ;8A8ABD|A900    |      ;
 
                     - STA.L $7F0000,X                      ;8A8ABF|9F00007F|7F0000;
                       DEX                                  ;8A8AC3|CA      |      ;
                       BNE -                                ;8A8AC4|D0F9    |8A8ABF;
                       STA.L $7F0000                        ;8A8AC6|8F00007F|7F0000;
                       RTL                                  ;8A8ACA|6B      |      ;
 
       CODE_FL_8A8ACB:
                       SEP #$20                             ;8A8ACB|E220    |      ;
                       LDA.B #$00                           ;8A8ACD|A900    |      ;
                       STA.L $7E9349                        ;8A8ACF|8F49937E|7E9349;
                       LDX.W #$023D                         ;8A8AD3|A23D02  |      ;
 
                     - STZ.W Difficulty,X                   ;8A8AD6|9EAA02  |8302AA;
                       DEX                                  ;8A8AD9|CA      |      ;
                       BNE -                                ;8A8ADA|D0FA    |8A8AD6;
                       STZ.W Difficulty                     ;8A8ADC|9CAA02  |8302AA;
                       JMP.W CODE_JP_8A8AF6                 ;8A8ADF|4CF68A  |8A8AF6;
                       SEP #$20                             ;8A8AE2|E220    |      ;
                       LDA.B #$00                           ;8A8AE4|A900    |      ;
                       STA.L $7E9349                        ;8A8AE6|8F49937E|7E9349;
                       LDX.W #$021D                         ;8A8AEA|A21D02  |      ;
 
                     - STZ.W $02CA,X                        ;8A8AED|9ECA02  |8302CA;
                       DEX                                  ;8A8AF0|CA      |      ;
                       BNE -                                ;8A8AF1|D0FA    |8A8AED;
                       STZ.W $02CA                          ;8A8AF3|9CCA02  |8302CA;
 
       CODE_JP_8A8AF6:
                       LDX.W #$061F                         ;8A8AF6|A21F06  |      ;
 
                     - STZ.W $075C,X                        ;8A8AF9|9E5C07  |83075C;
                       DEX                                  ;8A8AFC|CA      |      ;
                       BNE -                                ;8A8AFD|D0FA    |8A8AF9;
                       STZ.W $075C                          ;8A8AFF|9C5C07  |83075C;
                       LDX.W #$0BFF                         ;8A8B02|A2FF0B  |      ;
 
                     - STZ.W $0D7C,X                        ;8A8B05|9E7C0D  |830D7C;
                       DEX                                  ;8A8B08|CA      |      ;
                       BNE -                                ;8A8B09|D0FA    |8A8B05;
                       STZ.W $0D7C                          ;8A8B0B|9C7C0D  |830D7C;
                       LDX.W #$0027                         ;8A8B0E|A22700  |      ;
                       LDA.B #$00                           ;8A8B11|A900    |      ;
 
                     - STA.L $7E9438,X                      ;8A8B13|9F38947E|7E9438;
                       DEX                                  ;8A8B17|CA      |      ;
                       BNE -                                ;8A8B18|D0F9    |8A8B13;
                       STA.L $7E9438                        ;8A8B1A|8F38947E|7E9438;
                       LDX.W #$0462                         ;8A8B1E|A26204  |      ;
                       LDA.B #$00                           ;8A8B21|A900    |      ;
 
                     - STA.L $7E8EDA,X                      ;8A8B23|9FDA8E7E|7E8EDA;
                       DEX                                  ;8A8B27|CA      |      ;
                       BNE -                                ;8A8B28|D0F9    |8A8B23;
                       STA.L $7E8EDA                        ;8A8B2A|8FDA8E7E|7E8EDA;
                       REP #$20                             ;8A8B2E|C220    |      ;
                       RTL                                  ;8A8B30|6B      |      ;
 
GameState_EndlessPointsSum:
                       PHP                                  ;8A8B31|08      |      ;
                       PHK                                  ;8A8B32|4B      |      ;
                       PLB                                  ;8A8B33|AB      |      ;
                       REP #$30                             ;8A8B34|C230    |      ;
                       LDA.W #$0001                         ;8A8B36|A90100  |      ;
                       STA.L $7E6495                        ;8A8B39|8F95647E|7E6495;
                       LDA.W Game_State_State               ;8A8B3D|ADA202  |0002A2;
                       ASL A                                ;8A8B40|0A      |      ;
                       TAX                                  ;8A8B41|AA      |      ;
                       JSR.W (EndlessPointsSum_Pointers,X)  ;8A8B42|FC5C8B  |8A8B5C;
                       PHB                                  ;8A8B45|8B      |      ;
                       PHK                                  ;8A8B46|4B      |      ;
                       PLB                                  ;8A8B47|AB      |      ;
                       LDY.W #$8B52                         ;8A8B48|A0528B  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8B4B|22CAA080|80A0CA;
                       PLB                                  ;8A8B4F|AB      |      ;
                       BRA +                                ;8A8B50|8008    |8A8B5A;
                       db $00,$20,$7E,$C0,$07,$80,$00,$70   ;8A8B52|        |      ;
 
                     + PLP                                  ;8A8B5A|28      |      ;
                       RTL                                  ;8A8B5B|6B      |      ;
EndlessPointsSum_Pointers:
                       dw CODE_8A8C61                       ;8A8B5C|        |8A8C61;
                       dw CODE_8A8DE6                       ;8A8B5E|        |8A8DE6;
                       dw CODE_8A8EE8                       ;8A8B60|        |8A8EE8;
                       dw CODE_8A8F7C                       ;8A8B62|        |8A8F7C;
                       dw CODE_8A913E                       ;8A8B64|        |8A913E;
 
GameState_EndlessEnding:
                       PHP                                  ;8A8B66|08      |      ;
                       PHK                                  ;8A8B67|4B      |      ;
                       PLB                                  ;8A8B68|AB      |      ;
                       REP #$30                             ;8A8B69|C230    |      ;
                       LDA.W Game_State_State               ;8A8B6B|ADA202  |0002A2;
                       ASL A                                ;8A8B6E|0A      |      ;
                       TAX                                  ;8A8B6F|AA      |      ;
                       JSR.W (EndlessEnding_Pointers,X)     ;8A8B70|FCA08B  |8A8BA0;
                       JSR.W CODE_FN_8A9539                 ;8A8B73|203995  |8A9539;
                       PHB                                  ;8A8B76|8B      |      ;
                       PHK                                  ;8A8B77|4B      |      ;
                       PLB                                  ;8A8B78|AB      |      ;
                       LDY.W #$8B83                         ;8A8B79|A0838B  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8B7C|22CAA080|80A0CA;
                       PLB                                  ;8A8B80|AB      |      ;
                       BRA +                                ;8A8B81|8008    |8A8B8B;
                       db $00,$20,$7E,$C0,$07,$80,$00,$70   ;8A8B83|        |      ;
 
                     + PHB                                  ;8A8B8B|8B      |      ;
                       PHK                                  ;8A8B8C|4B      |      ;
                       PLB                                  ;8A8B8D|AB      |      ;
                       LDY.W #$8B98                         ;8A8B8E|A0988B  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8A8B91|227FA080|80A07F;
                       PLB                                  ;8A8B95|AB      |      ;
                       BRA +                                ;8A8B96|8006    |8A8B9E;
                       db $F6,$86,$7E,$00,$02,$00           ;8A8B98|        |      ;
 
                     + PLP                                  ;8A8B9E|28      |      ;
                       RTL                                  ;8A8B9F|6B      |      ;
EndlessEnding_Pointers:
                       dw CODE_8A9152                       ;8A8BA0|        |8A9152;
                       dw CODE_8A9182                       ;8A8BA2|        |8A9182;
                       dw CODE_8A92ED                       ;8A8BA4|        |8A92ED;
                       dw CODE_8A92F8                       ;8A8BA6|        |8A92F8;
                       dw CODE_8A9325                       ;8A8BA8|        |8A9325;
                       dw CODE_8A93DF                       ;8A8BAA|        |8A93DF;
                       dw CODE_8A9452                       ;8A8BAC|        |8A9452;
                       dw CODE_8A9494                       ;8A8BAE|        |8A9494;
                       dw CODE_8A94CE                       ;8A8BB0|        |8A94CE;
                       dw CODE_8A9508                       ;8A8BB2|        |8A9508;
                       dw CODE_8A952C                       ;8A8BB4|        |8A952C;
                       dw CODE_8A91CD                       ;8A8BB6|        |8A91CD;
                       dw CODE_8A93D1                       ;8A8BB8|        |8A93D1;
                       dw CODE_8A9515                       ;8A8BBA|        |8A9515;
 
GameState_EndlessCredits:
                       PHP                                  ;8A8BBC|08      |      ;
                       PHK                                  ;8A8BBD|4B      |      ;
                       PLB                                  ;8A8BBE|AB      |      ;
                       REP #$30                             ;8A8BBF|C230    |      ;
                       LDA.W Game_State_State               ;8A8BC1|ADA202  |0002A2;
                       ASL A                                ;8A8BC4|0A      |      ;
                       TAX                                  ;8A8BC5|AA      |      ;
                       JSR.W (PTR16_8A8BF3,X)               ;8A8BC6|FCF38B  |8A8BF3;
                       PHB                                  ;8A8BC9|8B      |      ;
                       PHK                                  ;8A8BCA|4B      |      ;
                       PLB                                  ;8A8BCB|AB      |      ;
                       LDY.W #$8BD6                         ;8A8BCC|A0D68B  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8BCF|22CAA080|80A0CA;
                       PLB                                  ;8A8BD3|AB      |      ;
                       BRA +                                ;8A8BD4|8008    |8A8BDE;
 
                       db $00,$20,$7E,$C0,$07,$80,$00,$70   ;8A8BD6|        |      ;
 
                     + PHB                                  ;8A8BDE|8B      |      ;
                       PHK                                  ;8A8BDF|4B      |      ;
                       PLB                                  ;8A8BE0|AB      |      ;
                       LDY.W #$8BEB                         ;8A8BE1|A0EB8B  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8A8BE4|227FA080|80A07F;
                       PLB                                  ;8A8BE8|AB      |      ;
                       BRA +                                ;8A8BE9|8006    |8A8BF1;
 
                       db $F6,$86,$7E,$00,$02,$00           ;8A8BEB|        |      ;
 
                     + PLP                                  ;8A8BF1|28      |      ;
                       RTL                                  ;8A8BF2|6B      |      ;
 
         PTR16_8A8BF3:
                       dw CODE_8A9675                       ;8A8BF3|        |8A9675;
                       dw CODE_8A96BF                       ;8A8BF5|        |8A96BF;
                       dw CODE_8A96C3                       ;8A8BF7|        |8A96C3;
                       dw CODE_8A96C7                       ;8A8BF9|        |8A96C7;
                       dw CODE_8A979B                       ;8A8BFB|        |8A979B;
                       dw CODE_8A97C9                       ;8A8BFD|        |8A97C9;
                       dw CODE_8A981F                       ;8A8BFF|        |8A981F;
                       dw CODE_8A9884                       ;8A8C01|        |8A9884;
                       dw CODE_8A9898                       ;8A8C03|        |8A9898;
                       dw CODE_8A98A3                       ;8A8C05|        |8A98A3;
                       dw CODE_8A98AA                       ;8A8C07|        |8A98AA;
                       dw CODE_8A98AE                       ;8A8C09|        |8A98AE;
                       dw CODE_FN_8AA15D                    ;8A8C0B|        |8AA15D;
                       dw CODE_8A98CF                       ;8A8C0D|        |8A98CF;
                       dw CODE_8A9B7E                       ;8A8C0F|        |8A9B7E;
                       dw CODE_FN_8AA15D                    ;8A8C11|        |8AA15D;
                       dw CODE_8A9919                       ;8A8C13|        |8A9919;
                       dw CODE_8A9B7E                       ;8A8C15|        |8A9B7E;
                       dw CODE_FN_8AA15D                    ;8A8C17|        |8AA15D;
                       dw CODE_8A995C                       ;8A8C19|        |8A995C;
                       dw CODE_8A9B7E                       ;8A8C1B|        |8A9B7E;
                       dw CODE_FN_8AA15D                    ;8A8C1D|        |8AA15D;
                       dw CODE_8A9998                       ;8A8C1F|        |8A9998;
                       dw CODE_8A9B7E                       ;8A8C21|        |8A9B7E;
                       dw CODE_FN_8AA15D                    ;8A8C23|        |8AA15D;
                       dw CODE_8A9A17                       ;8A8C25|        |8A9A17;
                       dw CODE_8A9B7E                       ;8A8C27|        |8A9B7E;
                       dw CODE_FN_8AA15D                    ;8A8C29|        |8AA15D;
                       dw CODE_8A9ABB                       ;8A8C2B|        |8A9ABB;
                       dw CODE_8A9B7E                       ;8A8C2D|        |8A9B7E;
                       dw CODE_8A9B83                       ;8A8C2F|        |8A9B83;
                       dw CODE_8A9B8E                       ;8A8C31|        |8A9B8E;
                       dw CODE_8A9BE4                       ;8A8C33|        |8A9BE4;
                       dw CODE_8A9BFF                       ;8A8C35|        |8A9BFF;
                       dw CODE_8A9CCB                       ;8A8C37|        |8A9CCB;
                       dw CODE_8A9CDB                       ;8A8C39|        |8A9CDB;
                       dw CODE_8A9CEF                       ;8A8C3B|        |8A9CEF;
                       dw CODE_8A9D01                       ;8A8C3D|        |8A9D01;
                       dw CODE_8A9D0C                       ;8A8C3F|        |8A9D0C;
                       dw CODE_8A9DEA                       ;8A8C41|        |8A9DEA;
                       dw CODE_8A9DFE                       ;8A8C43|        |8A9DFE;
                       dw CODE_8A9E41                       ;8A8C45|        |8A9E41;
                       dw CODE_8A9E26                       ;8A8C47|        |8A9E26;
                       dw CODE_8A8C5D                       ;8A8C49|        |8A8C5D;
                       dw CODE_8A8C60                       ;8A8C4B|        |8A8C60;
                       dw CODE_FN_8AA15D                    ;8A8C4D|        |8AA15D;
                       dw CODE_8A9A69                       ;8A8C4F|        |8A9A69;
                       dw CODE_8A9B7E                       ;8A8C51|        |8A9B7E;
                       dw CODE_FN_8AA15D                    ;8A8C53|        |8AA15D;
                       dw CODE_8A9B16                       ;8A8C55|        |8A9B16;
                       dw CODE_8A9B7E                       ;8A8C57|        |8A9B7E;
                       dw CODE_8A9B06                       ;8A8C59|        |8A9B06;
                       dw CODE_8A9B7E                       ;8A8C5B|        |8A9B7E;
 
          CODE_8A8C5D:
                       INC.W Game_State_State               ;8A8C5D|EEA202  |8A02A2;
 
          CODE_8A8C60:
                       RTS                                  ;8A8C60|60      |      ;
 
          CODE_8A8C61:
                       LDA.L $7E3904                        ;8A8C61|AF04397E|7E3904;
                       ASL A                                ;8A8C65|0A      |      ;
                       TAX                                  ;8A8C66|AA      |      ;
                       JSR.W (PTR16_8A8C74,X)               ;8A8C67|FC748C  |8A8C74;
                       LDA.L $7E3904                        ;8A8C6A|AF04397E|7E3904;
                       INC A                                ;8A8C6E|1A      |      ;
                       STA.L $7E3904                        ;8A8C6F|8F04397E|7E3904;
                       RTS                                  ;8A8C73|60      |      ;
         PTR16_8A8C74:
                       dw CODE_8A8C84                       ;8A8C74|        |8A8C84;
                       dw CODE_8A8C8F                       ;8A8C76|        |8A8C8F;
                       dw CODE_8A8CA5                       ;8A8C78|        |8A8CA5;
                       dw CODE_8A8CBB                       ;8A8C7A|        |8A8CBB;
                       dw CODE_8A8CD1                       ;8A8C7C|        |8A8CD1;
                       dw CODE_8A8CE7                       ;8A8C7E|        |8A8CE7;
                       dw CODE_8A8CFD                       ;8A8C80|        |8A8CFD;
                       dw CODE_8A8D08                       ;8A8C82|        |8A8D08;
 
          CODE_8A8C84:
                       JSL.L StartDecompression             ;8A8C84|222DBB80|80BB2D;
                       dl DATA8_93F49B                      ;8A8C88|        |93F49B;
                       dl $7F5D00                           ;8A8C8B|        |7F5D00;
                       RTS                                  ;8A8C8E|60      |      ;
 
          CODE_8A8C8F:
                       PHB                                  ;8A8C8F|8B      |      ;
                       PHK                                  ;8A8C90|4B      |      ;
                       PLB                                  ;8A8C91|AB      |      ;
                       LDY.W #$8C9C                         ;8A8C92|A09C8C  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8C95|22CAA080|80A0CA;
                       PLB                                  ;8A8C99|AB      |      ;
                       BRA +                                ;8A8C9A|8008    |8A8CA4;
                       db $00,$5D,$7F,$00,$04,$80,$00,$37   ;8A8C9C|        |      ;
 
                     + RTS                                  ;8A8CA4|60      |      ;
 
          CODE_8A8CA5:
                       PHB                                  ;8A8CA5|8B      |      ;
                       PHK                                  ;8A8CA6|4B      |      ;
                       PLB                                  ;8A8CA7|AB      |      ;
                       LDY.W #$8CB2                         ;8A8CA8|A0B28C  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8CAB|22CAA080|80A0CA;
                       PLB                                  ;8A8CAF|AB      |      ;
                       BRA +                                ;8A8CB0|8008    |8A8CBA;
                       db $00,$61,$7F,$00,$04,$80,$00,$39   ;8A8CB2|        |      ;
 
                     + RTS                                  ;8A8CBA|60      |      ;
 
          CODE_8A8CBB:
                       PHB                                  ;8A8CBB|8B      |      ;
                       PHK                                  ;8A8CBC|4B      |      ;
                       PLB                                  ;8A8CBD|AB      |      ;
                       LDY.W #$8CC8                         ;8A8CBE|A0C88C  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8CC1|22CAA080|80A0CA;
                       PLB                                  ;8A8CC5|AB      |      ;
                       BRA +                                ;8A8CC6|8008    |8A8CD0;
                       db $00,$65,$7F,$00,$04,$80,$00,$3B   ;8A8CC8|        |      ;
 
                     + RTS                                  ;8A8CD0|60      |      ;
 
          CODE_8A8CD1:
                       PHB                                  ;8A8CD1|8B      |      ;
                       PHK                                  ;8A8CD2|4B      |      ;
                       PLB                                  ;8A8CD3|AB      |      ;
                       LDY.W #$8CDE                         ;8A8CD4|A0DE8C  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8CD7|22CAA080|80A0CA;
                       PLB                                  ;8A8CDB|AB      |      ;
                       BRA +                                ;8A8CDC|8008    |8A8CE6;
                       db $00,$69,$7F,$00,$04,$80,$00,$3D   ;8A8CDE|        |      ;
 
                     + RTS                                  ;8A8CE6|60      |      ;
 
          CODE_8A8CE7:
                       PHB                                  ;8A8CE7|8B      |      ;
                       PHK                                  ;8A8CE8|4B      |      ;
                       PLB                                  ;8A8CE9|AB      |      ;
                       LDY.W #$8CF4                         ;8A8CEA|A0F48C  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8A8CED|22CAA080|80A0CA;
                       PLB                                  ;8A8CF1|AB      |      ;
                       BRA +                                ;8A8CF2|8008    |8A8CFC;
                       db $00,$6D,$7F,$00,$02,$80,$00,$3F   ;8A8CF4|        |      ;
 
                     + RTS                                  ;8A8CFC|60      |      ;
 
          CODE_8A8CFD:
                       JSL.L StartDecompression             ;8A8CFD|222DBB80|80BB2D;
                       dl DATA8_93FD29                      ;8A8D01|        |93FD29;
                       dl $7F5D00                           ;8A8D04|        |7F5D00;
                       RTS                                  ;8A8D07|60      |      ;
 
          CODE_8A8D08:
                       LDY.W #$001E                         ;8A8D08|A01E00  |      ;
                       LDX.W #$0000                         ;8A8D0B|A20000  |      ;
 
                     - LDA.L $7F5D02,X                      ;8A8D0E|BF025D7F|7F5D02;
                       STA.L $7E86F8,X                      ;8A8D12|9FF8867E|7E86F8;
                       STA.L $7E6437,X                      ;8A8D16|9F37647E|7E6437;
                       INX                                  ;8A8D1A|E8      |      ;
                       INX                                  ;8A8D1B|E8      |      ;
                       DEY                                  ;8A8D1C|88      |      ;
                       DEY                                  ;8A8D1D|88      |      ;
                       BNE -                                ;8A8D1E|D0EE    |8A8D0E;
                       LDY.W #$001E                         ;8A8D20|A01E00  |      ;
                       LDX.W #$0000                         ;8A8D23|A20000  |      ;
 
                     - LDA.L $7F5D22,X                      ;8A8D26|BF225D7F|7F5D22;
                       STA.L $7E8718,X                      ;8A8D2A|9F18877E|7E8718;
                       STA.L $7E6455,X                      ;8A8D2E|9F55647E|7E6455;
                       INX                                  ;8A8D32|E8      |      ;
                       INX                                  ;8A8D33|E8      |      ;
                       DEY                                  ;8A8D34|88      |      ;
                       DEY                                  ;8A8D35|88      |      ;
                       BNE -                                ;8A8D36|D0EE    |8A8D26;
                       LDY.W #$001E                         ;8A8D38|A01E00  |      ;
                       LDX.W #$0000                         ;8A8D3B|A20000  |      ;
 
                     - LDA.L $7F5D42,X                      ;8A8D3E|BF425D7F|7F5D42;
                       STA.L $7E8738,X                      ;8A8D42|9F38877E|7E8738;
                       STA.L $7E6473,X                      ;8A8D46|9F73647E|7E6473;
                       INX                                  ;8A8D4A|E8      |      ;
                       INX                                  ;8A8D4B|E8      |      ;
                       DEY                                  ;8A8D4C|88      |      ;
                       DEY                                  ;8A8D4D|88      |      ;
                       BNE -                                ;8A8D4E|D0EE    |8A8D3E;
                       PHB                                  ;8A8D50|8B      |      ;
                       PHK                                  ;8A8D51|4B      |      ;
                       PLB                                  ;8A8D52|AB      |      ;
                       LDY.W #$8D5D                         ;8A8D53|A05D8D  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8A8D56|227FA080|80A07F;
                       PLB                                  ;8A8D5A|AB      |      ;
                       BRA +                                ;8A8D5B|8006    |8A8D63;
                       db $F6,$86,$7E,$00,$02,$00           ;8A8D5D|        |      ;
 
                     + LDA.W #$0000                         ;8A8D63|A90000  |      ;
                       STA.L $7E3904                        ;8A8D66|8F04397E|7E3904;
                       STA.L $7E6417                        ;8A8D6A|8F17647E|7E6417;
                       STA.L $7E6419                        ;8A8D6E|8F19647E|7E6419;
                       LDA.W #$0019                         ;8A8D72|A91900  |      ;
                       STA.L $7E6415                        ;8A8D75|8F15647E|7E6415;
                       LDX.W #$01F0                         ;8A8D79|A2F001  |      ;
                       LDA.L $7E2000,X                      ;8A8D7C|BF00207E|7E2000;
                       STA.L $7F5D00                        ;8A8D80|8F005D7F|7F5D00;
                       LDA.L $7E2002,X                      ;8A8D84|BF02207E|7E2002;
                       STA.L $7F5D02                        ;8A8D88|8F025D7F|7F5D02;
                       LDA.L $7E2004,X                      ;8A8D8C|BF04207E|7E2004;
                       STA.L $7F5D04                        ;8A8D90|8F045D7F|7F5D04;
                       LDA.L $7E2006,X                      ;8A8D94|BF06207E|7E2006;
                       STA.L $7F5D06                        ;8A8D98|8F065D7F|7F5D06;
                       LDA.L $7E2008,X                      ;8A8D9C|BF08207E|7E2008;
                       STA.L $7F5D08                        ;8A8DA0|8F085D7F|7F5D08;
                       LDA.L $7E200A,X                      ;8A8DA4|BF0A207E|7E200A;
                       STA.L $7F5D0A                        ;8A8DA8|8F0A5D7F|7F5D0A;
                       LDA.L $7E2040,X                      ;8A8DAC|BF40207E|7E2040;
                       STA.L $7F5D0C                        ;8A8DB0|8F0C5D7F|7F5D0C;
                       LDA.L $7E2042,X                      ;8A8DB4|BF42207E|7E2042;
                       STA.L $7F5D0E                        ;8A8DB8|8F0E5D7F|7F5D0E;
                       LDA.L $7E2044,X                      ;8A8DBC|BF44207E|7E2044;
                       STA.L $7F5D10                        ;8A8DC0|8F105D7F|7F5D10;
                       LDA.L $7E2046,X                      ;8A8DC4|BF46207E|7E2046;
                       STA.L $7F5D12                        ;8A8DC8|8F125D7F|7F5D12;
                       LDA.L $7E2048,X                      ;8A8DCC|BF48207E|7E2048;
                       STA.L $7F5D14                        ;8A8DD0|8F145D7F|7F5D14;
                       LDA.L $7E204A,X                      ;8A8DD4|BF4A207E|7E204A;
                       STA.L $7F5D16                        ;8A8DD8|8F165D7F|7F5D16;
                       LDA.W #$00E2                         ;8A8DDC|A9E200  |      ;
                       STA.W $1986                          ;8A8DDF|8D8619  |001986;
                       INC.W Game_State_State               ;8A8DE2|EEA202  |0002A2;
                       RTS                                  ;8A8DE5|60      |      ;
 
          CODE_8A8DE6:
                       LDA.L $7E6417                        ;8A8DE6|AF17647E|7E6417;
                       BEQ +                                ;8A8DEA|F006    |8A8DF2;
                       DEC A                                ;8A8DEC|3A      |      ;
                       STA.L $7E6417                        ;8A8DED|8F17647E|7E6417;
                       RTS                                  ;8A8DF1|60      |      ;
 
                     + LDA.W #$0008                         ;8A8DF2|A90800  |      ;
                       STA.L $7E6417                        ;8A8DF5|8F17647E|7E6417;
                       LDA.L $7E6419                        ;8A8DF9|AF19647E|7E6419;
                       BNE +                                ;8A8DFD|D005    |8A8E04;
                       JSR.W CODE_FN_8A8EB1                 ;8A8DFF|20B18E  |8A8EB1;
                       BRA ++                               ;8A8E02|8003    |8A8E07;
 
                     + JSR.W CODE_FN_8A8E4D                 ;8A8E04|204D8E  |8A8E4D;
 
                    ++ LDA.L $7E6415                        ;8A8E07|AF15647E|7E6415;
                       DEC A                                ;8A8E0B|3A      |      ;
                       STA.L $7E6415                        ;8A8E0C|8F15647E|7E6415;
                       BEQ +                                ;8A8E10|F00C    |8A8E1E;
                       LDA.L $7E6419                        ;8A8E12|AF19647E|7E6419;
                       EOR.W #$0001                         ;8A8E16|490100  |      ;
                       STA.L $7E6419                        ;8A8E19|8F19647E|7E6419;
                       RTS                                  ;8A8E1D|60      |      ;
 
                     + LDA.L $7E6413                        ;8A8E1E|AF13647E|7E6413;
                       CMP.W #$0003                         ;8A8E22|C90300  |      ;
                       BNE +                                ;8A8E25|D008    |8A8E2F;
                       LDA.W #$001A                         ;8A8E27|A91A00  |      ;
                       STA.W $199C                          ;8A8E2A|8D9C19  |00199C;
                       BRA ++                               ;8A8E2D|8006    |8A8E35;
 
 
                     + LDA.W #$0004                         ;8A8E2F|A90400  |      ;
                       STA.W $199C                          ;8A8E32|8D9C19  |00199C;
 
                    ++ LDA.W #$00D1                         ;8A8E35|A9D100  |      ;
                       STA.W $1986                          ;8A8E38|8D8619  |001986;
                       LDA.W #$0000                         ;8A8E3B|A90000  |      ;
                       STA.L $7E641D                        ;8A8E3E|8F1D647E|7E641D;
                       STA.L $7E641B                        ;8A8E42|8F1B647E|7E641B;
                       JSR.W CODE_FN_8A8E4D                 ;8A8E46|204D8E  |8A8E4D;
                       INC.W Game_State_State               ;8A8E49|EEA202  |0002A2;
                       RTS                                  ;8A8E4C|60      |      ;
 
       CODE_FN_8A8E4D:
                       LDX.W #$01F0                         ;8A8E4D|A2F001  |      ;
                       LDA.L $7F5D00                        ;8A8E50|AF005D7F|7F5D00;
                       STA.L $7E2000,X                      ;8A8E54|9F00207E|7E2000;
                       LDA.L $7F5D02                        ;8A8E58|AF025D7F|7F5D02;
                       STA.L $7E2002,X                      ;8A8E5C|9F02207E|7E2002;
                       LDA.L $7F5D04                        ;8A8E60|AF045D7F|7F5D04;
                       STA.L $7E2004,X                      ;8A8E64|9F04207E|7E2004;
                       LDA.L $7F5D06                        ;8A8E68|AF065D7F|7F5D06;
                       STA.L $7E2006,X                      ;8A8E6C|9F06207E|7E2006;
                       LDA.L $7F5D08                        ;8A8E70|AF085D7F|7F5D08;
                       STA.L $7E2008,X                      ;8A8E74|9F08207E|7E2008;
                       LDA.L $7F5D0A                        ;8A8E78|AF0A5D7F|7F5D0A;
                       STA.L $7E200A,X                      ;8A8E7C|9F0A207E|7E200A;
                       LDA.L $7F5D0C                        ;8A8E80|AF0C5D7F|7F5D0C;
                       STA.L $7E2040,X                      ;8A8E84|9F40207E|7E2040;
                       LDA.L $7F5D0E                        ;8A8E88|AF0E5D7F|7F5D0E;
                       STA.L $7E2042,X                      ;8A8E8C|9F42207E|7E2042;
                       LDA.L $7F5D10                        ;8A8E90|AF105D7F|7F5D10;
                       STA.L $7E2044,X                      ;8A8E94|9F44207E|7E2044;
                       LDA.L $7F5D12                        ;8A8E98|AF125D7F|7F5D12;
                       STA.L $7E2046,X                      ;8A8E9C|9F46207E|7E2046;
                       LDA.L $7F5D14                        ;8A8EA0|AF145D7F|7F5D14;
                       STA.L $7E2048,X                      ;8A8EA4|9F48207E|7E2048;
                       LDA.L $7F5D16                        ;8A8EA8|AF165D7F|7F5D16;
                       STA.L $7E204A,X                      ;8A8EAC|9F4A207E|7E204A;
                       RTS                                  ;8A8EB0|60      |      ;
 
       CODE_FN_8A8EB1:
                       LDX.W #$01F0                         ;8A8EB1|A2F001  |      ;
                       LDA.W #$0000                         ;8A8EB4|A90000  |      ;
                       STA.L $7E2000,X                      ;8A8EB7|9F00207E|7E2000;
                       STA.L $7E2002,X                      ;8A8EBB|9F02207E|7E2002;
                       STA.L $7E2004,X                      ;8A8EBF|9F04207E|7E2004;
                       STA.L $7E2006,X                      ;8A8EC3|9F06207E|7E2006;
                       STA.L $7E2008,X                      ;8A8EC7|9F08207E|7E2008;
                       STA.L $7E200A,X                      ;8A8ECB|9F0A207E|7E200A;
                       STA.L $7E2040,X                      ;8A8ECF|9F40207E|7E2040;
                       STA.L $7E2042,X                      ;8A8ED3|9F42207E|7E2042;
                       STA.L $7E2044,X                      ;8A8ED7|9F44207E|7E2044;
                       STA.L $7E2046,X                      ;8A8EDB|9F46207E|7E2046;
                       STA.L $7E2048,X                      ;8A8EDF|9F48207E|7E2048;
                       STA.L $7E204A,X                      ;8A8EE3|9F4A207E|7E204A;
                       RTS                                  ;8A8EE7|60      |      ;
 
          CODE_8A8EE8:
                       LDA.L $7E641B                        ;8A8EE8|AF1B647E|7E641B;
                       BEQ +                                ;8A8EEC|F006    |8A8EF4;
                       DEC A                                ;8A8EEE|3A      |      ;
                       STA.L $7E641B                        ;8A8EEF|8F1B647E|7E641B;
                       RTS                                  ;8A8EF3|60      |      ;
 
                     + LDA.W #$0004                         ;8A8EF4|A90400  |      ;
                       STA.L $7E641B                        ;8A8EF7|8F1B647E|7E641B;
                       LDA.L $7E641D                        ;8A8EFB|AF1D647E|7E641D;
                       ASL A                                ;8A8EFF|0A      |      ;
                       TAX                                  ;8A8F00|AA      |      ;
                       LDA.W LOOSE_OP_008F64,X              ;8A8F01|BD648F  |008F64;
                       STA.B $00                            ;8A8F04|8500    |000000;
                       LDA.W LOOSE_OP_008F4A,X              ;8A8F06|BD4A8F  |008F4A;
                       CMP.W #$FFFF                         ;8A8F09|C9FFFF  |      ;
                       BEQ +                                ;8A8F0C|F026    |8A8F34;
                       TAX                                  ;8A8F0E|AA      |      ;
                       LDA.B $00                            ;8A8F0F|A500    |000000;
                       ORA.W #$8000                         ;8A8F11|090080  |      ;
                       STA.L $7E1FC0,X                      ;8A8F14|9FC01F7E|7E1FC0;
                       LDA.W #$01C0                         ;8A8F18|A9C001  |      ;
                       CLC                                  ;8A8F1B|18      |      ;
                       ADC.L $7E641D                        ;8A8F1C|6F1D647E|7E641D;
                       STA.L $7E2000,X                      ;8A8F20|9F00207E|7E2000;
                       LDA.B $00                            ;8A8F24|A500    |000000;
                       STA.L $7E2040,X                      ;8A8F26|9F40207E|7E2040;
                       LDA.L $7E641D                        ;8A8F2A|AF1D647E|7E641D;
                       INC A                                ;8A8F2E|1A      |      ;
                       STA.L $7E641D                        ;8A8F2F|8F1D647E|7E641D;
                       RTS                                  ;8A8F33|60      |      ;
 
                     + LDA.W #$0000                         ;8A8F34|A90000  |      ;
                       STA.L $7E6417                        ;8A8F37|8F17647E|7E6417;
                       STA.L $7E6419                        ;8A8F3B|8F19647E|7E6419;
                       LDA.W #$0019                         ;8A8F3F|A91900  |      ;
                       STA.L $7E6415                        ;8A8F42|8F15647E|7E6415;
                       INC.W Game_State_State               ;8A8F46|EEA202  |0002A2;
                       RTS                                  ;8A8F49|60      |      ;
                       db $D6,$02,$D8,$02,$DA,$02,$DC,$02   ;8A8F4A|        |      ;
                       db $DE,$02,$E0,$02,$E2,$02,$E4,$02   ;8A8F52|        |      ;
                       db $E6,$02,$E8,$02,$EA,$02,$EC,$02   ;8A8F5A|        |      ;
                       db $FF,$FF,$00,$00,$3F,$0C,$3F,$0C   ;8A8F62|        |      ;
                       db $3F,$0C,$3F,$0C,$3F,$0C,$3F,$0C   ;8A8F6A|        |      ;
                       db $3F,$0C,$3F,$0C,$3F,$0C,$3F,$0C   ;8A8F72|        |      ;
                       db $00,$00                           ;8A8F7A|        |      ;
 
          CODE_8A8F7C:
                       LDA.L $7E6417                        ;8A8F7C|AF17647E|7E6417;
                       BEQ +                                ;8A8F80|F006    |8A8F88;
                       DEC A                                ;8A8F82|3A      |      ;
                       STA.L $7E6417                        ;8A8F83|8F17647E|7E6417;
                       RTS                                  ;8A8F87|60      |      ;
 
                     + LDA.W #$0002                         ;8A8F88|A90200  |      ;
                       STA.L $7E6417                        ;8A8F8B|8F17647E|7E6417;
                       LDA.L $7E6419                        ;8A8F8F|AF19647E|7E6419;
                       BNE +                                ;8A8F93|D005    |8A8F9A;
                       JSR.W CODE_FN_8A8FC2                 ;8A8F95|20C28F  |8A8FC2;
                       BRA ++                               ;8A8F98|8003    |8A8F9D;
 
                     + JSR.W CODE_FN_8A8FF9                 ;8A8F9A|20F98F  |8A8FF9;
 
                    ++ LDA.L $7E6415                        ;8A8F9D|AF15647E|7E6415;
                       DEC A                                ;8A8FA1|3A      |      ;
                       STA.L $7E6415                        ;8A8FA2|8F15647E|7E6415;
                       BEQ +                                ;8A8FA6|F00C    |8A8FB4;
                       LDA.L $7E6419                        ;8A8FA8|AF19647E|7E6419;
                       EOR.W #$0001                         ;8A8FAC|490100  |      ;
                       STA.L $7E6419                        ;8A8FAF|8F19647E|7E6419;
                       RTS                                  ;8A8FB3|60      |      ;
 
                     + JSR.W CODE_FN_8A8FF9                 ;8A8FB4|20F98F  |8A8FF9;
                       JSR.W CODE_FN_8A9051                 ;8A8FB7|205190  |8A9051;
                       STZ.B $A7                            ;8A8FBA|64A7    |0000A7;
                       STZ.B $AD                            ;8A8FBC|64AD    |0000AD;
                       INC.W Game_State_State               ;8A8FBE|EEA202  |0002A2;
                       RTS                                  ;8A8FC1|60      |      ;
 
       CODE_FN_8A8FC2:
                       LDX.W #$02D6                         ;8A8FC2|A2D602  |      ;
                       LDA.W #$0000                         ;8A8FC5|A90000  |      ;
                       STA.L $7E2000,X                      ;8A8FC8|9F00207E|7E2000;
                       STA.L $7E2002,X                      ;8A8FCC|9F02207E|7E2002;
                       STA.L $7E2004,X                      ;8A8FD0|9F04207E|7E2004;
                       STA.L $7E2006,X                      ;8A8FD4|9F06207E|7E2006;
                       STA.L $7E2008,X                      ;8A8FD8|9F08207E|7E2008;
                       STA.L $7E200A,X                      ;8A8FDC|9F0A207E|7E200A;
                       STA.L $7E200C,X                      ;8A8FE0|9F0C207E|7E200C;
                       STA.L $7E200E,X                      ;8A8FE4|9F0E207E|7E200E;
                       STA.L $7E2010,X                      ;8A8FE8|9F10207E|7E2010;
                       STA.L $7E2012,X                      ;8A8FEC|9F12207E|7E2012;
                       STA.L $7E2014,X                      ;8A8FF0|9F14207E|7E2014;
                       STA.L $7E2016,X                      ;8A8FF4|9F16207E|7E2016;
                       RTS                                  ;8A8FF8|60      |      ;
 
       CODE_FN_8A8FF9:
                       LDX.W #$02D6                         ;8A8FF9|A2D602  |      ;
                       LDA.W #$01C0                         ;8A8FFC|A9C001  |      ;
                       STA.L $7E2000,X                      ;8A8FFF|9F00207E|7E2000;
                       LDA.W #$01C1                         ;8A9003|A9C101  |      ;
                       STA.L $7E2002,X                      ;8A9006|9F02207E|7E2002;
                       LDA.W #$01C2                         ;8A900A|A9C201  |      ;
                       STA.L $7E2004,X                      ;8A900D|9F04207E|7E2004;
                       LDA.W #$01C3                         ;8A9011|A9C301  |      ;
                       STA.L $7E2006,X                      ;8A9014|9F06207E|7E2006;
                       LDA.W #$01C4                         ;8A9018|A9C401  |      ;
                       STA.L $7E2008,X                      ;8A901B|9F08207E|7E2008;
                       LDA.W #$01C5                         ;8A901F|A9C501  |      ;
                       STA.L $7E200A,X                      ;8A9022|9F0A207E|7E200A;
                       LDA.W #$01C6                         ;8A9026|A9C601  |      ;
                       STA.L $7E200C,X                      ;8A9029|9F0C207E|7E200C;
                       LDA.W #$01C7                         ;8A902D|A9C701  |      ;
                       STA.L $7E200E,X                      ;8A9030|9F0E207E|7E200E;
                       LDA.W #$01C8                         ;8A9034|A9C801  |      ;
                       STA.L $7E2010,X                      ;8A9037|9F10207E|7E2010;
                       LDA.W #$01C9                         ;8A903B|A9C901  |      ;
                       STA.L $7E2012,X                      ;8A903E|9F12207E|7E2012;
                       LDA.W #$01CA                         ;8A9042|A9CA01  |      ;
                       STA.L $7E2014,X                      ;8A9045|9F14207E|7E2014;
                       LDA.W #$01CB                         ;8A9049|A9CB01  |      ;
                       STA.L $7E2016,X                      ;8A904C|9F16207E|7E2016;
                       RTS                                  ;8A9050|60      |      ;
 
       CODE_FN_8A9051:
                       LDX.W #$049C                         ;8A9051|A29C04  |      ;
                       LDA.W #$0C6B                         ;8A9054|A96B0C  |      ;
                       STA.L $7E2000,X                      ;8A9057|9F00207E|7E2000;
                       LDA.W #$0C6C                         ;8A905B|A96C0C  |      ;
                       STA.L $7E2002,X                      ;8A905E|9F02207E|7E2002;
                       LDA.W #$0C6D                         ;8A9062|A96D0C  |      ;
                       STA.L $7E2004,X                      ;8A9065|9F04207E|7E2004;
                       LDA.W #$0C6E                         ;8A9069|A96E0C  |      ;
                       STA.L $7E2006,X                      ;8A906C|9F06207E|7E2006;
                       LDA.W #$0C6F                         ;8A9070|A96F0C  |      ;
                       STA.L $7E2008,X                      ;8A9073|9F08207E|7E2008;
                       LDX.W #$01F0                         ;8A9077|A2F001  |      ;
                       LDA.L $7E2000,X                      ;8A907A|BF00207E|7E2000;
                       STA.L $7F5D00                        ;8A907E|8F005D7F|7F5D00;
                       LDA.L $7E2002,X                      ;8A9082|BF02207E|7E2002;
                       STA.L $7F5D02                        ;8A9086|8F025D7F|7F5D02;
                       LDA.L $7E2004,X                      ;8A908A|BF04207E|7E2004;
                       STA.L $7F5D04                        ;8A908E|8F045D7F|7F5D04;
                       LDA.L $7E2006,X                      ;8A9092|BF06207E|7E2006;
                       STA.L $7F5D06                        ;8A9096|8F065D7F|7F5D06;
                       LDA.L $7E2008,X                      ;8A909A|BF08207E|7E2008;
                       STA.L $7F5D08                        ;8A909E|8F085D7F|7F5D08;
                       LDA.L $7E200A,X                      ;8A90A2|BF0A207E|7E200A;
                       STA.L $7F5D0A                        ;8A90A6|8F0A5D7F|7F5D0A;
                       LDA.L $7E2040,X                      ;8A90AA|BF40207E|7E2040;
                       STA.L $7F5D0C                        ;8A90AE|8F0C5D7F|7F5D0C;
                       LDA.L $7E2042,X                      ;8A90B2|BF42207E|7E2042;
                       STA.L $7F5D0E                        ;8A90B6|8F0E5D7F|7F5D0E;
                       LDA.L $7E2044,X                      ;8A90BA|BF44207E|7E2044;
                       STA.L $7F5D10                        ;8A90BE|8F105D7F|7F5D10;
                       LDA.L $7E2046,X                      ;8A90C2|BF46207E|7E2046;
                       STA.L $7F5D12                        ;8A90C6|8F125D7F|7F5D12;
                       LDA.L $7E2048,X                      ;8A90CA|BF48207E|7E2048;
                       STA.L $7F5D14                        ;8A90CE|8F145D7F|7F5D14;
                       LDA.L $7E204A,X                      ;8A90D2|BF4A207E|7E204A;
                       STA.L $7F5D16                        ;8A90D6|8F165D7F|7F5D16;
                       LDX.W #$051C                         ;8A90DA|A21C05  |      ;
                       LDA.L $7F5D00                        ;8A90DD|AF005D7F|7F5D00;
                       STA.L $7E2000,X                      ;8A90E1|9F00207E|7E2000;
                       LDA.L $7F5D02                        ;8A90E5|AF025D7F|7F5D02;
                       STA.L $7E2002,X                      ;8A90E9|9F02207E|7E2002;
                       LDA.L $7F5D04                        ;8A90ED|AF045D7F|7F5D04;
                       STA.L $7E2004,X                      ;8A90F1|9F04207E|7E2004;
                       LDA.L $7F5D06                        ;8A90F5|AF065D7F|7F5D06;
                       STA.L $7E2006,X                      ;8A90F9|9F06207E|7E2006;
                       LDA.L $7F5D08                        ;8A90FD|AF085D7F|7F5D08;
                       STA.L $7E2008,X                      ;8A9101|9F08207E|7E2008;
                       LDA.L $7F5D0A                        ;8A9105|AF0A5D7F|7F5D0A;
                       STA.L $7E200A,X                      ;8A9109|9F0A207E|7E200A;
                       LDA.L $7F5D0C                        ;8A910D|AF0C5D7F|7F5D0C;
                       STA.L $7E2040,X                      ;8A9111|9F40207E|7E2040;
                       LDA.L $7F5D0E                        ;8A9115|AF0E5D7F|7F5D0E;
                       STA.L $7E2042,X                      ;8A9119|9F42207E|7E2042;
                       LDA.L $7F5D10                        ;8A911D|AF105D7F|7F5D10;
                       STA.L $7E2044,X                      ;8A9121|9F44207E|7E2044;
                       LDA.L $7F5D12                        ;8A9125|AF125D7F|7F5D12;
                       STA.L $7E2046,X                      ;8A9129|9F46207E|7E2046;
                       LDA.L $7F5D14                        ;8A912D|AF145D7F|7F5D14;
                       STA.L $7E2048,X                      ;8A9131|9F48207E|7E2048;
                       LDA.L $7F5D16                        ;8A9135|AF165D7F|7F5D16;
                       STA.L $7E204A,X                      ;8A9139|9F4A207E|7E204A;
                       RTS                                  ;8A913D|60      |      ;
 
          CODE_8A913E:
                       LDA.B $AD                            ;8A913E|A5AD    |0000AD;
                       CMP.W #$0002                         ;8A9140|C90200  |      ;
                       BNE +                                ;8A9143|D00C    |8A9151;
                       JSR.W CODE_FN_8AA0C4                 ;8A9145|20C4A0  |8AA0C4;
                       LDA.W #$000F                         ;8A9148|A90F00  |      ;
                       STA.W Game_State                     ;8A914B|8DA002  |0002A0;
                       STZ.W Game_State_State               ;8A914E|9CA202  |0002A2;
 
                     + RTS                                  ;8A9151|60      |      ;
 
          CODE_8A9152:
                       LDA.W #$0000                         ;8A9152|A90000  |      ;
                       STA.B $A9                            ;8A9155|85A9    |0000A9;
                       STA.L $7E6425                        ;8A9157|8F25647E|7E6425;
                       STA.L $7E6427                        ;8A915B|8F27647E|7E6427;
                       STA.W $03FC                          ;8A915F|8DFC03  |0003FC;
                       STA.L $7E6429                        ;8A9162|8F29647E|7E6429;
                       STA.L $7E642B                        ;8A9166|8F2B647E|7E642B;
                       STA.L $7E642D                        ;8A916A|8F2D647E|7E642D;
                       STA.L $7E642F                        ;8A916E|8F2F647E|7E642F;
                       STA.L $7E6431                        ;8A9172|8F31647E|7E6431;
                       STA.L $7E6433                        ;8A9176|8F33647E|7E6433;
                       STA.L $7E6435                        ;8A917A|8F35647E|7E6435;
                       INC.W Game_State_State               ;8A917E|EEA202  |0002A2;
                       RTS                                  ;8A9181|60      |      ;
 
          CODE_8A9182:
                       LDA.L $7E6427                        ;8A9182|AF27647E|7E6427;
                       ASL A                                ;8A9186|0A      |      ;
                       TAX                                  ;8A9187|AA      |      ;
                       LDA.W CODE_009235,X                  ;8A9188|BD3592  |009235;
                       CMP.W #$FFFF                         ;8A918B|C9FFFF  |      ;
                       BEQ +                                ;8A918E|F032    |8A91C2;
                       LDA.L $7E9478,X                      ;8A9190|BF78947E|7E9478;
                       BEQ ++                               ;8A9194|F021    |8A91B7;
                       LDA.L $7E6435                        ;8A9196|AF35647E|7E6435;
                       BNE +++                              ;8A919A|D015    |8A91B1;
                       JSR.W CODE_FN_8A91DD                 ;8A919C|20DD91  |8A91DD;
                       LDA.W #$0001                         ;8A919F|A90100  |      ;
                       STA.L $7E6435                        ;8A91A2|8F35647E|7E6435;
                       LDA.W #$000B                         ;8A91A6|A90B00  |      ;
                       STA.W Game_State_State               ;8A91A9|8DA202  |0002A2;
                       STZ.B $A7                            ;8A91AC|64A7    |0000A7;
                       STZ.B $AD                            ;8A91AE|64AD    |0000AD;
                       RTS                                  ;8A91B0|60      |      ;
 
                   +++ STZ.B $A9                            ;8A91B1|64A9    |0000A9;
                       INC.W Game_State_State               ;8A91B3|EEA202  |0002A2;
                       RTS                                  ;8A91B6|60      |      ;
 
                    ++ LDA.L $7E6427                        ;8A91B7|AF27647E|7E6427;
                       INC A                                ;8A91BB|1A      |      ;
                       STA.L $7E6427                        ;8A91BC|8F27647E|7E6427;
                       BRA CODE_8A9182                      ;8A91C0|80C0    |8A9182;
 
                     + STZ.B $A7                            ;8A91C2|64A7    |0000A7;
                       STZ.B $AD                            ;8A91C4|64AD    |0000AD;
                       LDA.W #$0006                         ;8A91C6|A90600  |      ;
                       STA.W Game_State_State               ;8A91C9|8DA202  |0002A2;
                       RTS                                  ;8A91CC|60      |      ;
 
          CODE_8A91CD:
                       LDA.B $AD                            ;8A91CD|A5AD    |0000AD;
                       CMP.W #$0002                         ;8A91CF|C90200  |      ;
                       BNE +                                ;8A91D2|D008    |8A91DC;
                       STZ.B $A9                            ;8A91D4|64A9    |0000A9;
                       LDA.W #$0002                         ;8A91D6|A90200  |      ;
                       STA.W Game_State_State               ;8A91D9|8DA202  |0002A2;
 
                     + RTS                                  ;8A91DC|60      |      ;
 
       CODE_FN_8A91DD:
                       LDX.W #$011A                         ;8A91DD|A21A01  |      ;
                       LDA.W #$09B1                         ;8A91E0|A9B109  |      ;
                       STA.L $7E2000,X                      ;8A91E3|9F00207E|7E2000;
                       LDA.W #$09A4                         ;8A91E7|A9A409  |      ;
                       STA.L $7E2002,X                      ;8A91EA|9F02207E|7E2002;
                       LDA.W #$09B2                         ;8A91EE|A9B209  |      ;
                       STA.L $7E2004,X                      ;8A91F1|9F04207E|7E2004;
                       LDA.W #$09B4                         ;8A91F5|A9B409  |      ;
                       STA.L $7E2006,X                      ;8A91F8|9F06207E|7E2006;
                       LDA.W #$09AB                         ;8A91FC|A9AB09  |      ;
                       STA.L $7E2008,X                      ;8A91FF|9F08207E|7E2008;
                       LDA.W #$09B3                         ;8A9203|A9B309  |      ;
                       STA.L $7E200A,X                      ;8A9206|9F0A207E|7E200A;
                       LDA.W #$09B2                         ;8A920A|A9B209  |      ;
                       STA.L $7E200C,X                      ;8A920D|9F0C207E|7E200C;
                       RTS                                  ;8A9211|60      |      ;
 
       CODE_FN_8A9212:
                       LDA.L $7E6427                        ;8A9212|AF27647E|7E6427;
                       ASL A                                ;8A9216|0A      |      ;
                       TAX                                  ;8A9217|AA      |      ;
                       LDA.W CODE_009235,X                  ;8A9218|BD3592  |009235;
                       STA.B $00                            ;8A921B|8500    |000000;
                       LDA.W LOOSE_OP_009291,X              ;8A921D|BD9192  |009291;
                       STA.B $02                            ;8A9220|8502    |000002;
                       LDA.L $7E6425                        ;8A9222|AF25647E|7E6425;
                       TAX                                  ;8A9226|AA      |      ;
                       LDA.W LOOSE_OP_00922F,X              ;8A9227|BD2F92  |00922F;
                       AND.W #$00FF                         ;8A922A|29FF00  |      ;
                       TAY                                  ;8A922D|A8      |      ;
                       RTS                                  ;8A922E|60      |      ;
                       db $40,$58,$70,$88,$A0,$B8,$24,$00   ;8A922F|        |      ;
                       db $25,$00,$26,$00,$27,$00,$28,$00   ;8A9237|        |      ;
                       db $29,$00,$2A,$00,$2B,$00,$2C,$00   ;8A923F|        |      ;
                       db $2D,$00,$2E,$00,$2F,$00,$30,$00   ;8A9247|        |      ;
                       db $13,$00,$14,$00,$04,$00,$05,$00   ;8A924F|        |      ;
                       db $06,$00,$07,$00,$08,$00,$09,$00   ;8A9257|        |      ;
                       db $0A,$00,$0B,$00,$0C,$00,$0D,$00   ;8A925F|        |      ;
                       db $0E,$00,$0F,$00,$10,$00,$11,$00   ;8A9267|        |      ;
                       db $15,$00,$16,$00,$17,$00,$18,$00   ;8A926F|        |      ;
                       db $19,$00,$1A,$00,$1B,$00,$1C,$00   ;8A9277|        |      ;
                       db $1D,$00,$1E,$00,$1F,$00,$20,$00   ;8A927F|        |      ;
                       db $21,$00,$22,$00,$23,$00,$12,$00   ;8A9287|        |      ;
                       db $FF,$FF,$00,$02,$00,$02           ;8A928F|        |      ;
                       db $00,$02,$00,$02,$00,$02,$00,$02   ;8A9295|        |      ;
                       db $00,$02,$00,$02,$00,$02,$00,$02   ;8A929D|        |      ;
                       db $00,$02,$00,$02,$00,$02           ;8A92A5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8A92AB|        |      ;
                       db $00,$00                           ;8A92B3|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8A92B5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8A92BD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8A92C5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8A92CD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8A92D5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8A92DD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8A92E5|        |      ;
 
          CODE_8A92ED:
                       JSR.W CODE_FN_8A9212                 ;8A92ED|201292  |8A9212;
                       LDX.B $02                            ;8A92F0|A602    |000002;
                       LDA.B $00                            ;8A92F2|A500    |000000;
                       JSR.W CODE_FN_8A9E5D                 ;8A92F4|205D9E  |8A9E5D;
                       RTS                                  ;8A92F7|60      |      ;
 
          CODE_8A92F8:
                       LDA.L $7E6423                        ;8A92F8|AF23647E|7E6423;
                       CMP.W #$00AA                         ;8A92FC|C9AA00  |      ;
                       BEQ +                                ;8A92FF|F008    |8A9309;
                       INC A                                ;8A9301|1A      |      ;
                       INC A                                ;8A9302|1A      |      ;
                       STA.L $7E6423                        ;8A9303|8F23647E|7E6423;
                       BRA ++                               ;8A9307|8011    |8A931A;
 
                     + LDA.L $7E6427                        ;8A9309|AF27647E|7E6427;
                       ASL A                                ;8A930D|0A      |      ;
                       TAX                                  ;8A930E|AA      |      ;
                       LDA.L $7E9478,X                      ;8A930F|BF78947E|7E9478;
                       JSL.L CODE_FL_80AF68                 ;8A9313|2268AF80|80AF68;
                       INC.W Game_State_State               ;8A9317|EEA202  |0002A2;
 
                    ++ JSR.W CODE_FN_8A9212                 ;8A931A|201292  |8A9212;
                       LDX.B $02                            ;8A931D|A602    |000002;
                       LDA.B $00                            ;8A931F|A500    |000000;
                       JSR.W CODE_FN_8A9EDD                 ;8A9321|20DD9E  |8A9EDD;
                       RTS                                  ;8A9324|60      |      ;
 
          CODE_8A9325:
                       LDA.L $7E6425                        ;8A9325|AF25647E|7E6425;
                       ASL A                                ;8A9329|0A      |      ;
                       TAX                                  ;8A932A|AA      |      ;
                       LDA.W LOOSE_OP_0093C5,X              ;8A932B|BDC593  |0093C5;
                       TAX                                  ;8A932E|AA      |      ;
                       LDA.L $7E6423                        ;8A932F|AF23647E|7E6423;
                       CMP.W #$00AA                         ;8A9333|C9AA00  |      ;
                       BNE +                                ;8A9336|D005    |8A933D;
                       JSR.W CODE_FN_8A95C0                 ;8A9338|20C095  |8A95C0;
                       BRA ++                               ;8A933B|801C    |8A9359;
 
                     + CMP.W #$009A                         ;8A933D|C99A00  |      ;
                       BNE +                                ;8A9340|D005    |8A9347;
                       JSR.W CODE_FN_8A960A                 ;8A9342|200A96  |8A960A;
                       BRA ++                               ;8A9345|8012    |8A9359;
 
                     + CMP.W #$008A                         ;8A9347|C98A00  |      ;
                       BNE +                                ;8A934A|D005    |8A9351;
                       JSR.W CODE_FN_8A9669                 ;8A934C|206996  |8A9669;
                       BRA ++                               ;8A934F|8008    |8A9359;
 
                     + CMP.W #$007A                         ;8A9351|C97A00  |      ;
                       BNE ++                               ;8A9354|D003    |8A9359;
                       JSR.W CODE_FN_8A9662                 ;8A9356|206296  |8A9662;
 
                    ++ LDA.L $7E6423                        ;8A9359|AF23647E|7E6423;
                       CMP.W #$006E                         ;8A935D|C96E00  |      ;
                       BEQ +                                ;8A9360|F011    |8A9373;
                       DEC A                                ;8A9362|3A      |      ;
                       DEC A                                ;8A9363|3A      |      ;
                       STA.L $7E6423                        ;8A9364|8F23647E|7E6423;
                       JSR.W CODE_FN_8A9212                 ;8A9368|201292  |8A9212;
                       LDX.B $02                            ;8A936B|A602    |000002;
                       LDA.B $00                            ;8A936D|A500    |000000;
                       JSR.W CODE_FN_8A9EDD                 ;8A936F|20DD9E  |8A9EDD;
                       RTS                                  ;8A9372|60      |      ;
 
                     + LDA.L $7E6425                        ;8A9373|AF25647E|7E6425;
                       ASL A                                ;8A9377|0A      |      ;
                       TAX                                  ;8A9378|AA      |      ;
                       LDA.L $7E6427                        ;8A9379|AF27647E|7E6427;
                       STA.L $7E6429,X                      ;8A937D|9F29647E|7E6429;
                       LDA.L $7E6427                        ;8A9381|AF27647E|7E6427;
                       INC A                                ;8A9385|1A      |      ;
                       STA.L $7E6427                        ;8A9386|8F27647E|7E6427;
                       LDA.L $7E6425                        ;8A938A|AF25647E|7E6425;
                       STA.B $00                            ;8A938E|8500    |000000;
                       LDA.L $7E6425                        ;8A9390|AF25647E|7E6425;
                       CMP.W #$0000                         ;8A9394|C90000  |      ;
                       BMI +                                ;8A9397|3005    |8A939E;
                       CMP.W #$0005                         ;8A9399|C90500  |      ;
                       BMI ++                               ;8A939C|3005    |8A93A3;
 
                     + LDA.W #$0000                         ;8A939E|A90000  |      ;
                       BRA +                                ;8A93A1|8001    |8A93A4;
 
                    ++ INC A                                ;8A93A3|1A      |      ;
 
                     + STA.L $7E6425                        ;8A93A4|8F25647E|7E6425;
                       LDA.L $7E6425                        ;8A93A8|AF25647E|7E6425;
                       BNE +                                ;8A93AC|D00E    |8A93BC;
                       LDA.B $00                            ;8A93AE|A500    |000000;
                       STA.L $7E6425                        ;8A93B0|8F25647E|7E6425;
                       STZ.B $A7                            ;8A93B4|64A7    |0000A7;
                       STZ.B $AD                            ;8A93B6|64AD    |0000AD;
                       INC.W Game_State_State               ;8A93B8|EEA202  |0002A2;
                       RTS                                  ;8A93BB|60      |      ;
 
                     + STZ.B $A7                            ;8A93BC|64A7    |0000A7;
                       LDA.W #$000C                         ;8A93BE|A90C00  |      ;
                       STA.W Game_State_State               ;8A93C1|8DA202  |0002A2;
                       RTS                                  ;8A93C4|60      |      ;
                       db $DE,$01,$9E,$02,$5E,$03,$1E,$04   ;8A93C5|        |      ;
                       db $DE,$04,$9E,$05                   ;8A93CD|        |      ;
 
          CODE_8A93D1:
                       LDA.B $A7                            ;8A93D1|A5A7    |0000A7;
                       CMP.W #$001E                         ;8A93D3|C91E00  |      ;
                       BNE +                                ;8A93D6|D006    |8A93DE;
                       LDA.W #$0001                         ;8A93D8|A90100  |      ;
                       STA.W Game_State_State               ;8A93DB|8DA202  |0002A2;
 
                     + RTS                                  ;8A93DE|60      |      ;
 
          CODE_8A93DF:
                       LDA.B $AD                            ;8A93DF|A5AD    |0000AD;
                       CMP.W #$0002                         ;8A93E1|C90200  |      ;
                       BNE +                                ;8A93E4|D06B    |8A9451;
                       LDA.W #$0001                         ;8A93E6|A90100  |      ;
                       STA.W Game_State_State               ;8A93E9|8DA202  |0002A2;
                       LDA.W #$0000                         ;8A93EC|A90000  |      ;
                       STA.L $7E6429                        ;8A93EF|8F29647E|7E6429;
                       STA.L $7E642B                        ;8A93F3|8F2B647E|7E642B;
                       STA.L $7E642D                        ;8A93F7|8F2D647E|7E642D;
                       STA.L $7E642F                        ;8A93FB|8F2F647E|7E642F;
                       STA.L $7E6431                        ;8A93FF|8F31647E|7E6431;
                       STA.L $7E6433                        ;8A9403|8F33647E|7E6433;
                       LDA.L $7E6425                        ;8A9407|AF25647E|7E6425;
                       CMP.W #$0000                         ;8A940B|C90000  |      ;
                       BMI ++                               ;8A940E|3005    |8A9415;
                       CMP.W #$0005                         ;8A9410|C90500  |      ;
                       BMI +++                              ;8A9413|3005    |8A941A;
 
                    ++ LDA.W #$0000                         ;8A9415|A90000  |      ;
                       BRA ++                               ;8A9418|8001    |8A941B;
 
                   +++ INC A                                ;8A941A|1A      |      ;
 
                    ++ STA.L $7E6425                        ;8A941B|8F25647E|7E6425;
                       LDA.W #$000C                         ;8A941F|A90C00  |      ;
                       STA.B $00                            ;8A9422|8500    |000000;
                       STA.B $02                            ;8A9424|8502    |000002;
                       LDA.W #$0015                         ;8A9426|A91500  |      ;
                       STA.B $04                            ;8A9429|8504    |000004;
                       LDX.W #$0156                         ;8A942B|A25601  |      ;
                       STX.B $06                            ;8A942E|8606    |000006;
 
       CODE_JP_8A9430:
                       LDA.W #$0000                         ;8A9430|A90000  |      ;
 
                     - STA.L $7E2000,X                      ;8A9433|9F00207E|7E2000;
                       INX                                  ;8A9437|E8      |      ;
                       INX                                  ;8A9438|E8      |      ;
                       DEC.B $00                            ;8A9439|C600    |000000;
                       BNE -                                ;8A943B|D0F6    |8A9433;
                       LDA.B $02                            ;8A943D|A502    |000002;
                       STA.B $00                            ;8A943F|8500    |000000;
                       DEC.B $04                            ;8A9441|C604    |000004;
                       BEQ +                                ;8A9443|F00C    |8A9451;
                       LDA.B $06                            ;8A9445|A506    |000006;
                       CLC                                  ;8A9447|18      |      ;
                       ADC.W #$0040                         ;8A9448|694000  |      ;
                       STA.B $06                            ;8A944B|8506    |000006;
                       TAX                                  ;8A944D|AA      |      ;
                       JMP.W CODE_JP_8A9430                 ;8A944E|4C3094  |8A9430;
 
                     + RTS                                  ;8A9451|60      |      ;
 
          CODE_8A9452:
                       JSL.L CODE_FL_86D7D8                 ;8A9452|22D8D786|86D7D8;
                       LDA.B $AD                            ;8A9456|A5AD    |0000AD;
                       CMP.W #$0002                         ;8A9458|C90200  |      ;
                       BNE +                                ;8A945B|D036    |8A9493;
                       LDA.W #$0000                         ;8A945D|A90000  |      ;
                       STA.L $7E6429                        ;8A9460|8F29647E|7E6429;
                       STA.L $7E642B                        ;8A9464|8F2B647E|7E642B;
                       STA.L $7E642D                        ;8A9468|8F2D647E|7E642D;
                       STA.L $7E642F                        ;8A946C|8F2F647E|7E642F;
                       STA.L $7E6431                        ;8A9470|8F31647E|7E6431;
                       STA.L $7E6433                        ;8A9474|8F33647E|7E6433;
                       STA.L $7E6425                        ;8A9478|8F25647E|7E6425;
                       STA.L $7E6427                        ;8A947C|8F27647E|7E6427;
                       JSR.W CODE_FN_8AA0C4                 ;8A9480|20C4A0  |8AA0C4;
                       LDA.L $7E6413                        ;8A9483|AF13647E|7E6413;
                       BEQ ++                               ;8A9487|F007    |8A9490;
                       LDA.W #$000A                         ;8A9489|A90A00  |      ;
                       STA.W Game_State_State               ;8A948C|8DA202  |0002A2;
                       RTS                                  ;8A948F|60      |      ;
 
 
                    ++ INC.W Game_State_State               ;8A9490|EEA202  |0002A2;
 
                     + RTS                                  ;8A9493|60      |      ;
 
          CODE_8A9494:
                       JSR.W CODE_FN_8A9D19                 ;8A9494|20199D  |8A9D19;
                       LDA.L $7E8738                        ;8A9497|AF38877E|7E8738;
                       STA.L $7F5D00                        ;8A949B|8F005D7F|7F5D00;
                       LDA.L $7E873A                        ;8A949F|AF3A877E|7E873A;
                       STA.L $7F5D02                        ;8A94A3|8F025D7F|7F5D02;
                       LDA.L $7E873C                        ;8A94A7|AF3C877E|7E873C;
                       STA.L $7F5D04                        ;8A94AB|8F045D7F|7F5D04;
                       LDA.L $7E873E                        ;8A94AF|AF3E877E|7E873E;
                       STA.L $7F5D06                        ;8A94B3|8F065D7F|7F5D06;
                       LDA.L $7E8740                        ;8A94B7|AF40877E|7E8740;
                       STA.L $7F5D08                        ;8A94BB|8F085D7F|7F5D08;
                       LDA.L $7E8742                        ;8A94BF|AF42877E|7E8742;
                       STA.L $7F5D0A                        ;8A94C3|8F0A5D7F|7F5D0A;
                       JSR.W CODE_FN_8AA1E8                 ;8A94C7|20E8A1  |8AA1E8;
                       INC.W Game_State_State               ;8A94CA|EEA202  |0002A2;
                       RTS                                  ;8A94CD|60      |      ;
 
          CODE_8A94CE:
                       JSL.L CODE_FL_8A94DF                 ;8A94CE|22DF948A|8A94DF;
                       LDA.W $0366                          ;8A94D2|AD6603  |000366;
                       BNE +                                ;8A94D5|D007    |8A94DE;
                       STZ.B $A7                            ;8A94D7|64A7    |0000A7;
                       STZ.B $AD                            ;8A94D9|64AD    |0000AD;
                       INC.W Game_State_State               ;8A94DB|EEA202  |0002A2;
 
                     + RTS                                  ;8A94DE|60      |      ;
 
       CODE_FL_8A94DF:
                       STZ.W $0366                          ;8A94DF|9C6603  |000366;
                       LDX.W #$000A                         ;8A94E2|A20A00  |      ;
 
                     - LDA.L $7F5D00,X                      ;8A94E5|BF005D7F|7F5D00;
                       CMP.L $7E8738,X                      ;8A94E9|DF38877E|7E8738;
                       BEQ +                                ;8A94ED|F014    |8A9503;
                       STA.B $02                            ;8A94EF|8502    |000002;
                       LDA.W #$0001                         ;8A94F1|A90100  |      ;
                       STA.W $0366                          ;8A94F4|8D6603  |000366;
                       LDA.L $7E8738,X                      ;8A94F7|BF38877E|7E8738;
                       JSL.L CODE_FL_80B32C                 ;8A94FB|222CB380|80B32C;
                       STA.L $7E8738,X                      ;8A94FF|9F38877E|7E8738;
 
                     + DEX                                  ;8A9503|CA      |      ;
                       DEX                                  ;8A9504|CA      |      ;
                       BPL -                                ;8A9505|10DE    |8A94E5;
                       RTL                                  ;8A9507|6B      |      ;
 
          CODE_8A9508:
                       LDA.B $B7                            ;8A9508|A5B7    |0000B7;
                       ORA.B $B9                            ;8A950A|05B9    |0000B9;
                       BEQ +                                ;8A950C|F006    |8A9514;
                       LDA.W #$000D                         ;8A950E|A90D00  |      ;
                       STA.W Game_State_State               ;8A9511|8DA202  |0002A2;
 
                     + RTS                                  ;8A9514|60      |      ;
 
          CODE_8A9515:
                       LDY.W #$0001                         ;8A9515|A00100  |      ;
                       JSL.L DoFadeOut                      ;8A9518|2218AF80|80AF18;
                       BCC +                                ;8A951C|900B    |8A9529;
                       REP #$20                             ;8A951E|C220    |      ;
                       LDA.W #$0000                         ;8A9520|A90000  |      ;
                       STA.W Game_State                     ;8A9523|8DA002  |0002A0;
                       STZ.W Game_State_State               ;8A9526|9CA202  |0002A2;
 
                     + REP #$20                             ;8A9529|C220    |      ;
                       RTS                                  ;8A952B|60      |      ;
 
          CODE_8A952C:
                       JSR.W CODE_FN_8AA0C4                 ;8A952C|20C4A0  |8AA0C4;
                       LDA.W #$0010                         ;8A952F|A91000  |      ;
                       STA.W Game_State                     ;8A9532|8DA002  |0002A0;
                       STZ.W Game_State_State               ;8A9535|9CA202  |0002A2;
                       RTS                                  ;8A9538|60      |      ;
 
 
       CODE_FN_8A9539:
                       LDA.L $7E6425                        ;8A9539|AF25647E|7E6425;
                       BNE +                                ;8A953D|D003    |8A9542;
                       JMP.W CODE_JP_8A95B2                 ;8A953F|4CB295  |8A95B2;
 
                     + LDA.L $7E6429                        ;8A9542|AF29647E|7E6429;
                       JSR.W CODE_FN_8A95B3                 ;8A9546|20B395  |8A95B3;
                       LDX.B $02                            ;8A9549|A602    |000002;
                       LDY.W #$0040                         ;8A954B|A04000  |      ;
                       LDA.B $00                            ;8A954E|A500    |000000;
                       JSR.W CODE_FN_8A9EFD                 ;8A9550|20FD9E  |8A9EFD;
                       LDA.L $7E642B                        ;8A9553|AF2B647E|7E642B;
                       BEQ CODE_JP_8A95B2                   ;8A9557|F059    |8A95B2;
                       JSR.W CODE_FN_8A95B3                 ;8A9559|20B395  |8A95B3;
                       LDX.B $02                            ;8A955C|A602    |000002;
                       LDY.W #$0058                         ;8A955E|A05800  |      ;
                       LDA.B $00                            ;8A9561|A500    |000000;
                       JSR.W CODE_FN_8A9EFD                 ;8A9563|20FD9E  |8A9EFD;
                       LDA.L $7E642D                        ;8A9566|AF2D647E|7E642D;
                       BEQ CODE_JP_8A95B2                   ;8A956A|F046    |8A95B2;
                       JSR.W CODE_FN_8A95B3                 ;8A956C|20B395  |8A95B3;
                       LDX.B $02                            ;8A956F|A602    |000002;
                       LDY.W #$0070                         ;8A9571|A07000  |      ;
                       LDA.B $00                            ;8A9574|A500    |000000;
                       JSR.W CODE_FN_8A9EFD                 ;8A9576|20FD9E  |8A9EFD;
                       LDA.L $7E642F                        ;8A9579|AF2F647E|7E642F;
                       BEQ CODE_JP_8A95B2                   ;8A957D|F033    |8A95B2;
                       JSR.W CODE_FN_8A95B3                 ;8A957F|20B395  |8A95B3;
                       LDX.B $02                            ;8A9582|A602    |000002;
                       LDY.W #$0088                         ;8A9584|A08800  |      ;
                       LDA.B $00                            ;8A9587|A500    |000000;
                       JSR.W CODE_FN_8A9EFD                 ;8A9589|20FD9E  |8A9EFD;
                       LDA.L $7E6431                        ;8A958C|AF31647E|7E6431;
                       BEQ CODE_JP_8A95B2                   ;8A9590|F020    |8A95B2;
                       JSR.W CODE_FN_8A95B3                 ;8A9592|20B395  |8A95B3;
                       LDX.B $02                            ;8A9595|A602    |000002;
                       LDY.W #$00A0                         ;8A9597|A0A000  |      ;
                       LDA.B $00                            ;8A959A|A500    |000000;
                       JSR.W CODE_FN_8A9EFD                 ;8A959C|20FD9E  |8A9EFD;
                       LDA.L $7E6433                        ;8A959F|AF33647E|7E6433;
                       BEQ CODE_JP_8A95B2                   ;8A95A3|F00D    |8A95B2;
                       JSR.W CODE_FN_8A95B3                 ;8A95A5|20B395  |8A95B3;
                       LDX.B $02                            ;8A95A8|A602    |000002;
                       LDY.W #$00B8                         ;8A95AA|A0B800  |      ;
                       LDA.B $00                            ;8A95AD|A500    |000000;
                       JSR.W CODE_FN_8A9EFD                 ;8A95AF|20FD9E  |8A9EFD;
 
       CODE_JP_8A95B2:
                       RTS                                  ;8A95B2|60      |      ;
 
       CODE_FN_8A95B3:
                       ASL A                                ;8A95B3|0A      |      ;
                       TAX                                  ;8A95B4|AA      |      ;
                       LDA.W CODE_009235,X                  ;8A95B5|BD3592  |009235;
                       STA.B $00                            ;8A95B8|8500    |000000;
                       LDA.W LOOSE_OP_009291,X              ;8A95BA|BD9192  |009291;
                       STA.B $02                            ;8A95BD|8502    |000002;
                       RTS                                  ;8A95BF|60      |      ;
 
       CODE_FN_8A95C0:
                       LDA.W $0376                          ;8A95C0|AD7603  |000376;
                       BNE +                                ;8A95C3|D018    |8A95DD;
                       LDA.W $0374                          ;8A95C5|AD7403  |000374;
                       BNE +                                ;8A95C8|D013    |8A95DD;
                       LDA.W $0372                          ;8A95CA|AD7203  |000372;
                       BNE +                                ;8A95CD|D00E    |8A95DD;
                       LDA.W $0370                          ;8A95CF|AD7003  |000370;
                       BNE +                                ;8A95D2|D009    |8A95DD;
                       LDA.W #$0995                         ;8A95D4|A99509  |      ;
                       STA.L $7E204A,X                      ;8A95D7|9F4A207E|7E204A;
                       BRA ++                               ;8A95DB|8016    |8A95F3;
 
                     + LDA.W $0376                          ;8A95DD|AD7603  |000376;
                       CLC                                  ;8A95E0|18      |      ;
                       ADC.W #$0C10                         ;8A95E1|69100C  |      ;
                       STA.L $7E200A,X                      ;8A95E4|9F0A207E|7E200A;
                       LDA.W $0376                          ;8A95E8|AD7603  |000376;
                       CLC                                  ;8A95EB|18      |      ;
                       ADC.W #$0C20                         ;8A95EC|69200C  |      ;
                       STA.L $7E204A,X                      ;8A95EF|9F4A207E|7E204A;
 
                    ++ LDA.W $0378                          ;8A95F3|AD7803  |000378;
                       CLC                                  ;8A95F6|18      |      ;
                       ADC.W #$0C10                         ;8A95F7|69100C  |      ;
                       STA.L $7E200C,X                      ;8A95FA|9F0C207E|7E200C;
                       LDA.W $0378                          ;8A95FE|AD7803  |000378;
                       CLC                                  ;8A9601|18      |      ;
                       ADC.W #$0C20                         ;8A9602|69200C  |      ;
                       STA.L $7E204C,X                      ;8A9605|9F4C207E|7E204C;
                       RTS                                  ;8A9609|60      |      ;
 
       CODE_FN_8A960A:
                       LDA.W $0372                          ;8A960A|AD7203  |000372;
                       BNE +                                ;8A960D|D00E    |8A961D;
                       LDA.W $0370                          ;8A960F|AD7003  |000370;
                       BNE +                                ;8A9612|D009    |8A961D;
                       LDA.W #$0995                         ;8A9614|A99509  |      ;
                       STA.L $7E2046,X                      ;8A9617|9F46207E|7E2046;
                       BRA ++                               ;8A961B|8016    |8A9633;
 
                     + LDA.W $0372                          ;8A961D|AD7203  |000372;
                       CLC                                  ;8A9620|18      |      ;
                       ADC.W #$0C10                         ;8A9621|69100C  |      ;
                       STA.L $7E2006,X                      ;8A9624|9F06207E|7E2006;
                       LDA.W $0372                          ;8A9628|AD7203  |000372;
                       CLC                                  ;8A962B|18      |      ;
                       ADC.W #$0C20                         ;8A962C|69200C  |      ;
                       STA.L $7E2046,X                      ;8A962F|9F46207E|7E2046;
 
                    ++ LDA.W $0374                          ;8A9633|AD7403  |000374;
                       BNE +                                ;8A9636|D013    |8A964B;
                       LDA.W $0372                          ;8A9638|AD7203  |000372;
                       BNE +                                ;8A963B|D00E    |8A964B;
                       LDA.W $0370                          ;8A963D|AD7003  |000370;
                       BNE +                                ;8A9640|D009    |8A964B;
                       LDA.W #$0995                         ;8A9642|A99509  |      ;
                       STA.L $7E2048,X                      ;8A9645|9F48207E|7E2048;
                       BRA ++                               ;8A9649|8016    |8A9661;
 
                     + LDA.W $0374                          ;8A964B|AD7403  |000374;
                       CLC                                  ;8A964E|18      |      ;
                       ADC.W #$0C10                         ;8A964F|69100C  |      ;
                       STA.L $7E2008,X                      ;8A9652|9F08207E|7E2008;
                       LDA.W $0374                          ;8A9656|AD7403  |000374;
                       CLC                                  ;8A9659|18      |      ;
                       ADC.W #$0C20                         ;8A965A|69200C  |      ;
                       STA.L $7E2048,X                      ;8A965D|9F48207E|7E2048;
 
                    ++ RTS                                  ;8A9661|60      |      ;
 
       CODE_FN_8A9662:
                       LDA.W #$0995                         ;8A9662|A99509  |      ;
                       STA.L $7E2040,X                      ;8A9665|9F40207E|7E2040;
 
       CODE_FN_8A9669:
                       LDA.W #$0995                         ;8A9669|A99509  |      ;
                       STA.L $7E2042,X                      ;8A966C|9F42207E|7E2042;
                       STA.L $7E2044,X                      ;8A9670|9F44207E|7E2044;
                       RTS                                  ;8A9674|60      |      ;
 
          CODE_8A9675:
                       LDA.W #$0000                         ;8A9675|A90000  |      ;
                       STA.L $7E641B                        ;8A9678|8F1B647E|7E641B;
                       STA.L $7E641D                        ;8A967C|8F1D647E|7E641D;
                       STA.L $7E6421                        ;8A9680|8F21647E|7E6421;
                       LDA.W #$000A                         ;8A9684|A90A00  |      ;
                       STA.W $03FC                          ;8A9687|8DFC03  |0003FC;
                       LDA.W #$02D8                         ;8A968A|A9D802  |      ;
                       STA.L $7E6491                        ;8A968D|8F91647E|7E6491;
                       LDA.W #$046A                         ;8A9691|A96A04  |      ;
                       STA.L $7E6493                        ;8A9694|8F93647E|7E6493;
                       JSR.W CODE_FN_8AA1B0                 ;8A9698|20B0A1  |8AA1B0;
                       JSR.W CODE_FN_8AA1CC                 ;8A969B|20CCA1  |8AA1CC;
                       LDA.L $7E6413                        ;8A969E|AF13647E|7E6413;
                       CMP.W #$0003                         ;8A96A2|C90300  |      ;
                       BNE +                                ;8A96A5|D008    |8A96AF;
                       LDA.W #$0018                         ;8A96A7|A91800  |      ;
                       STA.W $199C                          ;8A96AA|8D9C19  |00199C;
                       BRA ++                               ;8A96AD|8006    |8A96B5;
 
 
                     + LDA.W #$0016                         ;8A96AF|A91600  |      ;
                       STA.W $199C                          ;8A96B2|8D9C19  |00199C;
 
                    ++ LDA.W #$00D1                         ;8A96B5|A9D100  |      ;
                       STA.W $1986                          ;8A96B8|8D8619  |001986;
                       INC.W Game_State_State               ;8A96BB|EEA202  |0002A2;
                       RTS                                  ;8A96BE|60      |      ;
 
 
          CODE_8A96BF:
                       INC.W Game_State_State               ;8A96BF|EEA202  |0002A2;
                       RTS                                  ;8A96C2|60      |      ;
 
 
          CODE_8A96C3:
                       JSR.W CODE_FN_8AA15D                 ;8A96C3|205DA1  |8AA15D;
                       RTS                                  ;8A96C6|60      |      ;
 
 
          CODE_8A96C7:
                       JSL.L CODE_FL_80B509                 ;8A96C7|2209B580|80B509;
                       JSL.L CODE_FL_80B52F                 ;8A96CB|222FB580|80B52F;
                       LDA.L $7E641B                        ;8A96CF|AF1B647E|7E641B;
                       BEQ +                                ;8A96D3|F007    |8A96DC;
                       DEC A                                ;8A96D5|3A      |      ;
                       STA.L $7E641B                        ;8A96D6|8F1B647E|7E641B;
                       BRA ++                               ;8A96DA|8029    |8A9705;
 
 
                     + LDA.W #$0004                         ;8A96DC|A90400  |      ;
                       STA.L $7E641B                        ;8A96DF|8F1B647E|7E641B;
                       LDA.L $7E641D                        ;8A96E3|AF1D647E|7E641D;
                       ASL A                                ;8A96E7|0A      |      ;
                       TAX                                  ;8A96E8|AA      |      ;
                       LDA.W DATA16_009743,X                ;8A96E9|BD4397  |009743;
                       STA.B $00                            ;8A96EC|8500    |000000;
                       LDA.W DATA16_009757,X                ;8A96EE|BD5797  |009757;
                       LDX.B $00                            ;8A96F1|A600    |000000;
                       STA.L $7E2000,X                      ;8A96F3|9F00207E|7E2000;
                       LDA.L $7E641D                        ;8A96F7|AF1D647E|7E641D;
                       CMP.W #$0009                         ;8A96FB|C90900  |      ;
                       BEQ +                                ;8A96FE|F001    |8A9701;
                       INC A                                ;8A9700|1A      |      ;
 
                     + STA.L $7E641D                        ;8A9701|8F1D647E|7E641D;
 
                    ++ LDA.L $7E641F                        ;8A9705|AF1F647E|7E641F;
                       BEQ +                                ;8A9709|F006    |8A9711;
                       DEC A                                ;8A970B|3A      |      ;
                       STA.L $7E641F                        ;8A970C|8F1F647E|7E641F;
                       RTS                                  ;8A9710|60      |      ;
 
 
                     + LDA.W #$0006                         ;8A9711|A90600  |      ;
                       STA.L $7E641F                        ;8A9714|8F1F647E|7E641F;
                       LDA.L $7E6421                        ;8A9718|AF21647E|7E6421;
                       ASL A                                ;8A971C|0A      |      ;
                       TAX                                  ;8A971D|AA      |      ;
                       LDA.W DATA16_00976B,X                ;8A971E|BD6B97  |00976B;
                       STA.B $00                            ;8A9721|8500    |000000;
                       LDA.W DATA16_009783,X                ;8A9723|BD8397  |009783;
                       LDX.B $00                            ;8A9726|A600    |000000;
                       STA.L $7E2000,X                      ;8A9728|9F00207E|7E2000;
                       LDA.L $7E6421                        ;8A972C|AF21647E|7E6421;
                       CMP.W #$000B                         ;8A9730|C90B00  |      ;
                       BNE +                                ;8A9733|D008    |8A973D;
                       STZ.B $A7                            ;8A9735|64A7    |0000A7;
                       STZ.B $AD                            ;8A9737|64AD    |0000AD;
                       INC.W Game_State_State               ;8A9739|EEA202  |0002A2;
                       RTS                                  ;8A973C|60      |      ;
 
 
                     + INC A                                ;8A973D|1A      |      ;
                       STA.L $7E6421                        ;8A973E|8F21647E|7E6421;
                       RTS                                  ;8A9742|60      |      ;
 
                       db $18,$03,$1A,$03,$1C,$03,$1E,$03   ;8A9743|        |      ;
                       db $20,$03,$22,$03,$64,$03,$66,$03   ;8A974B|        |      ;
                       db $68,$03,$6A,$03,$89,$05,$8E,$05   ;8A9753|        |      ;
                       db $93,$05,$93,$05,$85,$05,$7E,$05   ;8A975B|        |      ;
                       db $80,$05,$7A,$05,$86,$05,$7E,$05   ;8A9763|        |      ;
                       db $D8,$03,$DA,$03,$DC,$03,$DE,$03   ;8A976B|        |      ;
                       db $E0,$03,$E2,$03,$20,$04,$22,$04   ;8A9773|        |      ;
                       db $24,$04,$26,$04,$28,$04,$2A,$04   ;8A977B|        |      ;
                       db $B3,$01,$A4,$01,$B3,$01,$B1,$01   ;8A9783|        |      ;
                       db $A8,$01,$B2,$01,$A0,$01,$B3,$01   ;8A978B|        |      ;
                       db $B3,$01,$A0,$01,$A2,$01,$AA,$01   ;8A9793|        |      ;
 
          CODE_8A979B:
                       LDA.B $AD                            ;8A979B|A5AD    |0000AD;
                       CMP.W #$0003                         ;8A979D|C90300  |      ;
                       BNE +                                ;8A97A0|D026    |8A97C8;
                       LDA.W #$0000                         ;8A97A2|A90000  |      ;
                       STA.L $7E641B                        ;8A97A5|8F1B647E|7E641B;
                       STA.L $7E641D                        ;8A97A9|8F1D647E|7E641D;
                       STA.L $7E6421                        ;8A97AD|8F21647E|7E6421;
                       LDA.W #$000A                         ;8A97B1|A90A00  |      ;
                       STA.W $03FC                          ;8A97B4|8DFC03  |0003FC;
                       LDA.W #$02D8                         ;8A97B7|A9D802  |      ;
                       STA.L $7E6491                        ;8A97BA|8F91647E|7E6491;
                       LDA.W #$046A                         ;8A97BE|A96A04  |      ;
                       STA.L $7E6493                        ;8A97C1|8F93647E|7E6493;
                       INC.W Game_State_State               ;8A97C5|EEA202  |0002A2;
 
                     + RTS                                  ;8A97C8|60      |      ;
 
 
          CODE_8A97C9:
                       LDA.L $7E641B                        ;8A97C9|AF1B647E|7E641B;
                       BEQ +                                ;8A97CD|F006    |8A97D5;
                       DEC A                                ;8A97CF|3A      |      ;
                       STA.L $7E641B                        ;8A97D0|8F1B647E|7E641B;
                       RTS                                  ;8A97D4|60      |      ;
 
 
                     + LDA.W #$0002                         ;8A97D5|A90200  |      ;
                       STA.L $7E641B                        ;8A97D8|8F1B647E|7E641B;
                       LDA.L $7E6491                        ;8A97DC|AF91647E|7E6491;
                       TAX                                  ;8A97E0|AA      |      ;
                       LDA.W #$0000                         ;8A97E1|A90000  |      ;
                       STA.L $7E2000,X                      ;8A97E4|9F00207E|7E2000;
                       LDA.L $7E6491                        ;8A97E8|AF91647E|7E6491;
                       INC A                                ;8A97EC|1A      |      ;
                       INC A                                ;8A97ED|1A      |      ;
                       STA.L $7E6491                        ;8A97EE|8F91647E|7E6491;
                       LDA.L $7E6493                        ;8A97F2|AF93647E|7E6493;
                       TAX                                  ;8A97F6|AA      |      ;
                       LDA.W #$0000                         ;8A97F7|A90000  |      ;
                       STA.L $7E2000,X                      ;8A97FA|9F00207E|7E2000;
                       LDA.L $7E6493                        ;8A97FE|AF93647E|7E6493;
                       DEC A                                ;8A9802|3A      |      ;
                       DEC A                                ;8A9803|3A      |      ;
                       STA.L $7E6493                        ;8A9804|8F93647E|7E6493;
                       DEC.W $03FC                          ;8A9808|CEFC03  |0003FC;
                       BNE +                                ;8A980B|D011    |8A981E;
                       LDA.W #$0000                         ;8A980D|A90000  |      ;
                       STA.L $7E641B                        ;8A9810|8F1B647E|7E641B;
                       STA.L $7E641F                        ;8A9814|8F1F647E|7E641F;
                       JSR.W CODE_FN_8AA0C4                 ;8A9818|20C4A0  |8AA0C4;
                       INC.W Game_State_State               ;8A981B|EEA202  |0002A2;
 
                     + RTS                                  ;8A981E|60      |      ;
 
 
          CODE_8A981F:
                       JSR.W CODE_FN_8AA1CC                 ;8A981F|20CCA1  |8AA1CC;
                       LDX.W #$031A                         ;8A9822|A21A03  |      ;
                       LDA.W #$05A2                         ;8A9825|A9A205  |      ;
                       STA.L $7E2000,X                      ;8A9828|9F00207E|7E2000;
                       LDA.W #$05B1                         ;8A982C|A9B105  |      ;
                       STA.L $7E2002,X                      ;8A982F|9F02207E|7E2002;
                       LDA.W #$05A4                         ;8A9833|A9A405  |      ;
                       STA.L $7E2004,X                      ;8A9836|9F04207E|7E2004;
                       LDA.W #$05A0                         ;8A983A|A9A005  |      ;
                       STA.L $7E2006,X                      ;8A983D|9F06207E|7E2006;
                       LDA.W #$05B3                         ;8A9841|A9B305  |      ;
                       STA.L $7E2008,X                      ;8A9844|9F08207E|7E2008;
                       LDA.W #$05A8                         ;8A9848|A9A805  |      ;
                       STA.L $7E200A,X                      ;8A984B|9F0A207E|7E200A;
                       LDA.W #$05B5                         ;8A984F|A9B505  |      ;
                       STA.L $7E200C,X                      ;8A9852|9F0C207E|7E200C;
                       LDA.W #$05A4                         ;8A9856|A9A405  |      ;
                       STA.L $7E200E,X                      ;8A9859|9F0E207E|7E200E;
                       LDX.W #$03A0                         ;8A985D|A2A003  |      ;
                       LDA.W #$05B2                         ;8A9860|A9B205  |      ;
                       STA.L $7E2000,X                      ;8A9863|9F00207E|7E2000;
                       LDA.W #$05B3                         ;8A9867|A9B305  |      ;
                       STA.L $7E2002,X                      ;8A986A|9F02207E|7E2002;
                       LDA.W #$05A0                         ;8A986E|A9A005  |      ;
                       STA.L $7E2004,X                      ;8A9871|9F04207E|7E2004;
                       LDA.W #$05A5                         ;8A9875|A9A505  |      ;
                       STA.L $7E2006,X                      ;8A9878|9F06207E|7E2006;
                       STA.L $7E2008,X                      ;8A987C|9F08207E|7E2008;
                       INC.W Game_State_State               ;8A9880|EEA202  |0002A2;
                       RTS                                  ;8A9883|60      |      ;
 
 
          CODE_8A9884:
                       STZ.W $0366                          ;8A9884|9C6603  |000366;
                       JSL.L CODE_FL_80B52F                 ;8A9887|222FB580|80B52F;
                       LDA.W $0366                          ;8A988B|AD6603  |000366;
                       BNE +                                ;8A988E|D007    |8A9897;
                       STZ.B $A7                            ;8A9890|64A7    |0000A7;
                       STZ.B $AD                            ;8A9892|64AD    |0000AD;
                       INC.W Game_State_State               ;8A9894|EEA202  |0002A2;
 
                     + RTS                                  ;8A9897|60      |      ;
 
 
          CODE_8A9898:
                       LDA.B $AD                            ;8A9898|A5AD    |0000AD;
                       CMP.W #$0002                         ;8A989A|C90200  |      ;
                       BNE +                                ;8A989D|D003    |8A98A2;
                       INC.W Game_State_State               ;8A989F|EEA202  |0002A2;
 
                     + RTS                                  ;8A98A2|60      |      ;
 
 
          CODE_8A98A3:
                       JSR.W CODE_FN_8AA0C4                 ;8A98A3|20C4A0  |8AA0C4;
                       INC.W Game_State_State               ;8A98A6|EEA202  |0002A2;
                       RTS                                  ;8A98A9|60      |      ;
 
 
          CODE_8A98AA:
                       INC.W Game_State_State               ;8A98AA|EEA202  |0002A2;
                       RTS                                  ;8A98AD|60      |      ;
 
 
          CODE_8A98AE:
                       PHB                                  ;8A98AE|8B      |      ;
                       PEA.W $7E00                          ;8A98AF|F4007E  |007E00;
                       PLB                                  ;8A98B2|AB      |      ;
                       PLB                                  ;8A98B3|AB      |      ;
                       LDY.W #$6563                         ;8A98B4|A06365  |      ;
                       JSL.L CODE_FL_8499C4                 ;8A98B7|22C49984|8499C4;
                       BCS +                                ;8A98BB|B010    |8A98CD;
                       PLB                                  ;8A98BD|AB      |      ;
                       JSR.W CODE_FN_8AA0C4                 ;8A98BE|20C4A0  |8AA0C4;
                       JSL.L CODE_FL_8A9FC4                 ;8A98C1|22C49F8A|8A9FC4;
                       JSL.L CODE_FL_8A9F86                 ;8A98C5|22869F8A|8A9F86;
                       INC.W Game_State_State               ;8A98C9|EEA202  |0002A2;
                       RTS                                  ;8A98CC|60      |      ;
 
 
                     + PLB                                  ;8A98CD|AB      |      ;
                       RTS                                  ;8A98CE|60      |      ;
 
 
          CODE_8A98CF:
                       LDX.W #$0158                         ;8A98CF|A25801  |      ;
                       LDA.W #$01AF                         ;8A98D2|A9AF01  |      ;
                       STA.L $7E2000,X                      ;8A98D5|9F00207E|7E2000;
                       LDA.W #$01B1                         ;8A98D9|A9B101  |      ;
                       STA.L $7E2002,X                      ;8A98DC|9F02207E|7E2002;
                       LDA.W #$01AE                         ;8A98E0|A9AE01  |      ;
                       STA.L $7E2004,X                      ;8A98E3|9F04207E|7E2004;
                       LDA.W #$01A6                         ;8A98E7|A9A601  |      ;
                       STA.L $7E2006,X                      ;8A98EA|9F06207E|7E2006;
                       LDA.W #$01B1                         ;8A98EE|A9B101  |      ;
                       STA.L $7E2008,X                      ;8A98F1|9F08207E|7E2008;
                       LDA.W #$01A0                         ;8A98F5|A9A001  |      ;
                       STA.L $7E200A,X                      ;8A98F8|9F0A207E|7E200A;
                       LDA.W #$01AC                         ;8A98FC|A9AC01  |      ;
                       STA.L $7E200C,X                      ;8A98FF|9F0C207E|7E200C;
                       LDX.W #$019C                         ;8A9903|A29C01  |      ;
                       JSR.W CODE_FN_8AA204                 ;8A9906|2004A2  |8AA204;
                       STZ.W $0366                          ;8A9909|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A990C|2209B580|80B509;
                       LDA.W $0366                          ;8A9910|AD6603  |000366;
                       BNE +                                ;8A9913|D003    |8A9918;
                       INC.W Game_State_State               ;8A9915|EEA202  |0002A2;
 
                     + RTS                                  ;8A9918|60      |      ;
 
 
          CODE_8A9919:
                       LDX.W #$0158                         ;8A9919|A25801  |      ;
                       LDA.W #$01A3                         ;8A991C|A9A301  |      ;
                       STA.L $7E2000,X                      ;8A991F|9F00207E|7E2000;
                       LDA.W #$01A4                         ;8A9923|A9A401  |      ;
                       STA.L $7E2002,X                      ;8A9926|9F02207E|7E2002;
                       LDA.W #$01B2                         ;8A992A|A9B201  |      ;
                       STA.L $7E2004,X                      ;8A992D|9F04207E|7E2004;
                       LDA.W #$01A8                         ;8A9931|A9A801  |      ;
                       STA.L $7E2006,X                      ;8A9934|9F06207E|7E2006;
                       LDA.W #$01A6                         ;8A9938|A9A601  |      ;
                       STA.L $7E2008,X                      ;8A993B|9F08207E|7E2008;
                       LDA.W #$01AD                         ;8A993F|A9AD01  |      ;
                       STA.L $7E200A,X                      ;8A9942|9F0A207E|7E200A;
                       LDX.W #$019C                         ;8A9946|A29C01  |      ;
                       JSR.W CODE_FN_8AA204                 ;8A9949|2004A2  |8AA204;
                       STZ.W $0366                          ;8A994C|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A994F|2209B580|80B509;
                       LDA.W $0366                          ;8A9953|AD6603  |000366;
                       BNE +                                ;8A9956|D003    |8A995B;
                       INC.W Game_State_State               ;8A9958|EEA202  |0002A2;
 
                     + RTS                                  ;8A995B|60      |      ;
 
 
          CODE_8A995C:
                       LDX.W #$0158                         ;8A995C|A25801  |      ;
                       LDA.W #$01B2                         ;8A995F|A9B201  |      ;
                       STA.L $7E2000,X                      ;8A9962|9F00207E|7E2000;
                       LDA.W #$01AE                         ;8A9966|A9AE01  |      ;
                       STA.L $7E2002,X                      ;8A9969|9F02207E|7E2002;
                       LDA.W #$01B4                         ;8A996D|A9B401  |      ;
                       STA.L $7E2004,X                      ;8A9970|9F04207E|7E2004;
                       LDA.W #$01AD                         ;8A9974|A9AD01  |      ;
                       STA.L $7E2006,X                      ;8A9977|9F06207E|7E2006;
                       LDA.W #$01A3                         ;8A997B|A9A301  |      ;
                       STA.L $7E2008,X                      ;8A997E|9F08207E|7E2008;
                       LDX.W #$019C                         ;8A9982|A29C01  |      ;
                       JSR.W CODE_FN_8AA204                 ;8A9985|2004A2  |8AA204;
                       STZ.W $0366                          ;8A9988|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A998B|2209B580|80B509;
                       LDA.W $0366                          ;8A998F|AD6603  |000366;
                       BNE +                                ;8A9992|D003    |8A9997;
                       INC.W Game_State_State               ;8A9994|EEA202  |0002A2;
 
                     + RTS                                  ;8A9997|60      |      ;
 
 
          CODE_8A9998:
                       LDX.W #$0158                         ;8A9998|A25801  |      ;
                       LDA.W #$01B2                         ;8A999B|A9B201  |      ;
                       STA.L $7E2000,X                      ;8A999E|9F00207E|7E2000;
                       LDA.W #$01AF                         ;8A99A2|A9AF01  |      ;
                       STA.L $7E2002,X                      ;8A99A5|9F02207E|7E2002;
                       LDA.W #$01A4                         ;8A99A9|A9A401  |      ;
                       STA.L $7E2004,X                      ;8A99AC|9F04207E|7E2004;
                       LDA.W #$01A2                         ;8A99B0|A9A201  |      ;
                       STA.L $7E2006,X                      ;8A99B3|9F06207E|7E2006;
                       LDA.W #$01A8                         ;8A99B7|A9A801  |      ;
                       STA.L $7E2008,X                      ;8A99BA|9F08207E|7E2008;
                       LDA.W #$01A0                         ;8A99BE|A9A001  |      ;
                       STA.L $7E200A,X                      ;8A99C1|9F0A207E|7E200A;
                       LDA.W #$01AB                         ;8A99C5|A9AB01  |      ;
                       STA.L $7E200C,X                      ;8A99C8|9F0C207E|7E200C;
                       LDX.W #$01DA                         ;8A99CC|A2DA01  |      ;
                       LDA.W #$01B3                         ;8A99CF|A9B301  |      ;
                       STA.L $7E2000,X                      ;8A99D2|9F00207E|7E2000;
                       LDA.W #$01A7                         ;8A99D6|A9A701  |      ;
                       STA.L $7E2002,X                      ;8A99D9|9F02207E|7E2002;
                       LDA.W #$01A0                         ;8A99DD|A9A001  |      ;
                       STA.L $7E2004,X                      ;8A99E0|9F04207E|7E2004;
                       LDA.W #$01AD                         ;8A99E4|A9AD01  |      ;
                       STA.L $7E2006,X                      ;8A99E7|9F06207E|7E2006;
                       LDA.W #$01AA                         ;8A99EB|A9AA01  |      ;
                       STA.L $7E2008,X                      ;8A99EE|9F08207E|7E2008;
                       LDA.W #$01B2                         ;8A99F2|A9B201  |      ;
                       STA.L $7E200A,X                      ;8A99F5|9F0A207E|7E200A;
                       LDA.W #$01B3                         ;8A99F9|A9B301  |      ;
                       STA.L $7E200E,X                      ;8A99FC|9F0E207E|7E200E;
                       LDA.W #$01AE                         ;8A9A00|A9AE01  |      ;
                       STA.L $7E2010,X                      ;8A9A03|9F10207E|7E2010;
                       STZ.W $0366                          ;8A9A07|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A9A0A|2209B580|80B509;
                       LDA.W $0366                          ;8A9A0E|AD6603  |000366;
                       BNE +                                ;8A9A11|D003    |8A9A16;
                       INC.W Game_State_State               ;8A9A13|EEA202  |0002A2;
 
                     + RTS                                  ;8A9A16|60      |      ;
 
 
          CODE_8A9A17:
                       LDX.W #$0198                         ;8A9A17|A29801  |      ;
                       LDA.W #$01A3                         ;8A9A1A|A9A301  |      ;
                       STA.L $7E2000,X                      ;8A9A1D|9F00207E|7E2000;
                       LDA.W #$01A8                         ;8A9A21|A9A801  |      ;
                       STA.L $7E2002,X                      ;8A9A24|9F02207E|7E2002;
                       LDA.W #$01B1                         ;8A9A28|A9B101  |      ;
                       STA.L $7E2004,X                      ;8A9A2B|9F04207E|7E2004;
                       LDA.W #$01A4                         ;8A9A2F|A9A401  |      ;
                       STA.L $7E2006,X                      ;8A9A32|9F06207E|7E2006;
                       LDA.W #$01A2                         ;8A9A36|A9A201  |      ;
                       STA.L $7E2008,X                      ;8A9A39|9F08207E|7E2008;
                       LDA.W #$01B3                         ;8A9A3D|A9B301  |      ;
                       STA.L $7E200A,X                      ;8A9A40|9F0A207E|7E200A;
                       LDA.W #$01AE                         ;8A9A44|A9AE01  |      ;
                       STA.L $7E200C,X                      ;8A9A47|9F0C207E|7E200C;
                       LDA.W #$01B1                         ;8A9A4B|A9B101  |      ;
                       STA.L $7E200E,X                      ;8A9A4E|9F0E207E|7E200E;
                       LDA.W #$01B2                         ;8A9A52|A9B201  |      ;
                       STA.L $7E2010,X                      ;8A9A55|9F10207E|7E2010;
                       STZ.W $0366                          ;8A9A59|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A9A5C|2209B580|80B509;
                       LDA.W $0366                          ;8A9A60|AD6603  |000366;
                       BNE +                                ;8A9A63|D003    |8A9A68;
                       INC.W Game_State_State               ;8A9A65|EEA202  |0002A2;
 
                     + RTS                                  ;8A9A68|60      |      ;
 
 
          CODE_8A9A69:
                       LDX.W #$0198                         ;8A9A69|A29801  |      ;
                       LDA.W #$01A0                         ;8A9A6C|A9A001  |      ;
                       STA.L $7E2000,X                      ;8A9A6F|9F00207E|7E2000;
                       LDA.W #$01B2                         ;8A9A73|A9B201  |      ;
                       STA.L $7E2002,X                      ;8A9A76|9F02207E|7E2002;
                       LDA.W #$01B2                         ;8A9A7A|A9B201  |      ;
                       STA.L $7E2004,X                      ;8A9A7D|9F04207E|7E2004;
                       LDA.W #$01A8                         ;8A9A81|A9A801  |      ;
                       STA.L $7E2006,X                      ;8A9A84|9F06207E|7E2006;
                       LDA.W #$01B2                         ;8A9A88|A9B201  |      ;
                       STA.L $7E2008,X                      ;8A9A8B|9F08207E|7E2008;
                       LDA.W #$01B3                         ;8A9A8F|A9B301  |      ;
                       STA.L $7E200A,X                      ;8A9A92|9F0A207E|7E200A;
                       LDA.W #$01A0                         ;8A9A96|A9A001  |      ;
                       STA.L $7E200C,X                      ;8A9A99|9F0C207E|7E200C;
                       LDA.W #$01AD                         ;8A9A9D|A9AD01  |      ;
                       STA.L $7E200E,X                      ;8A9AA0|9F0E207E|7E200E;
                       LDA.W #$01B3                         ;8A9AA4|A9B301  |      ;
                       STA.L $7E2010,X                      ;8A9AA7|9F10207E|7E2010;
                       STZ.W $0366                          ;8A9AAB|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A9AAE|2209B580|80B509;
                       LDA.W $0366                          ;8A9AB2|AD6603  |000366;
                       BNE +                                ;8A9AB5|D003    |8A9ABA;
                       INC.W Game_State_State               ;8A9AB7|EEA202  |0002A2;
 
                     + RTS                                  ;8A9ABA|60      |      ;
 
 
          CODE_8A9ABB:
                       LDX.W #$019A                         ;8A9ABB|A29A01  |      ;
                       LDA.W #$01AF                         ;8A9ABE|A9AF01  |      ;
                       STA.L $7E2000,X                      ;8A9AC1|9F00207E|7E2000;
                       LDA.W #$01B1                         ;8A9AC5|A9B101  |      ;
                       STA.L $7E2002,X                      ;8A9AC8|9F02207E|7E2002;
                       LDA.W #$01AE                         ;8A9ACC|A9AE01  |      ;
                       STA.L $7E2004,X                      ;8A9ACF|9F04207E|7E2004;
                       LDA.W #$01A3                         ;8A9AD3|A9A301  |      ;
                       STA.L $7E2006,X                      ;8A9AD6|9F06207E|7E2006;
                       LDA.W #$01B4                         ;8A9ADA|A9B401  |      ;
                       STA.L $7E2008,X                      ;8A9ADD|9F08207E|7E2008;
                       LDA.W #$01A2                         ;8A9AE1|A9A201  |      ;
                       STA.L $7E200A,X                      ;8A9AE4|9F0A207E|7E200A;
                       LDA.W #$01A4                         ;8A9AE8|A9A401  |      ;
                       STA.L $7E200C,X                      ;8A9AEB|9F0C207E|7E200C;
                       LDA.W #$01B1                         ;8A9AEF|A9B101  |      ;
                       STA.L $7E200E,X                      ;8A9AF2|9F0E207E|7E200E;
                       STZ.W $0366                          ;8A9AF6|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A9AF9|2209B580|80B509;
                       LDA.W $0366                          ;8A9AFD|AD6603  |000366;
                       BNE +                                ;8A9B00|D003    |8A9B05;
                       INC.W Game_State_State               ;8A9B02|EEA202  |0002A2;
 
                     + RTS                                  ;8A9B05|60      |      ;
 
 
          CODE_8A9B06:
                       STZ.W $0366                          ;8A9B06|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A9B09|2209B580|80B509;
                       LDA.W $0366                          ;8A9B0D|AD6603  |000366;
                       BNE +                                ;8A9B10|D003    |8A9B15;
                       INC.W Game_State_State               ;8A9B12|EEA202  |0002A2;
 
                     + RTS                                  ;8A9B15|60      |      ;
 
 
          CODE_8A9B16:
                       LDX.W #$0196                         ;8A9B16|A29601  |      ;
                       LDA.W #$01FF                         ;8A9B19|A9FF01  |      ;
                       STA.L $7E2000,X                      ;8A9B1C|9F00207E|7E2000;
                       LDA.W #$01DC                         ;8A9B20|A9DC01  |      ;
                       STA.L $7E2002,X                      ;8A9B23|9F02207E|7E2002;
                       LDA.W #$01DD                         ;8A9B27|A9DD01  |      ;
                       STA.L $7E2004,X                      ;8A9B2A|9F04207E|7E2004;
                       LDA.W #$01DE                         ;8A9B2E|A9DE01  |      ;
                       STA.L $7E2006,X                      ;8A9B31|9F06207E|7E2006;
                       LDA.W #$01DF                         ;8A9B35|A9DF01  |      ;
                       STA.L $7E2008,X                      ;8A9B38|9F08207E|7E2008;
                       LDA.W #$01E8                         ;8A9B3C|A9E801  |      ;
                       STA.L $7E200A,X                      ;8A9B3F|9F0A207E|7E200A;
                       LDA.W #$01E9                         ;8A9B43|A9E901  |      ;
                       STA.L $7E200C,X                      ;8A9B46|9F0C207E|7E200C;
                       LDA.W #$01EA                         ;8A9B4A|A9EA01  |      ;
                       STA.L $7E200E,X                      ;8A9B4D|9F0E207E|7E200E;
                       LDA.W #$01EB                         ;8A9B51|A9EB01  |      ;
                       STA.L $7E2010,X                      ;8A9B54|9F10207E|7E2010;
                       LDA.W #$01EC                         ;8A9B58|A9EC01  |      ;
                       STA.L $7E2012,X                      ;8A9B5B|9F12207E|7E2012;
                       LDA.W #$01ED                         ;8A9B5F|A9ED01  |      ;
                       STA.L $7E2014,X                      ;8A9B62|9F14207E|7E2014;
                       LDA.W #$01FF                         ;8A9B66|A9FF01  |      ;
                       STA.L $7E2016,X                      ;8A9B69|9F16207E|7E2016;
                       STZ.W $0366                          ;8A9B6D|9C6603  |000366;
                       JSL.L CODE_FL_80B509                 ;8A9B70|2209B580|80B509;
                       LDA.W $0366                          ;8A9B74|AD6603  |000366;
                       BNE +                                ;8A9B77|D003    |8A9B7C;
                       INC.W Game_State_State               ;8A9B79|EEA202  |0002A2;
 
                     + RTS                                  ;8A9B7C|60      |      ;
 
                       RTS                                  ;8A9B7D|60      |      ;
 
 
          CODE_8A9B7E:
                       JSL.L CODE_FL_86D68E                 ;8A9B7E|228ED686|86D68E;
                       RTS                                  ;8A9B82|60      |      ;
 
 
          CODE_8A9B83:
                       LDA.B $AD                            ;8A9B83|A5AD    |0000AD;
                       CMP.W #$0003                         ;8A9B85|C90300  |      ;
                       BNE +                                ;8A9B88|D003    |8A9B8D;
                       INC.W Game_State_State               ;8A9B8A|EEA202  |0002A2;
 
                     + RTS                                  ;8A9B8D|60      |      ;
 
 
          CODE_8A9B8E:
                       JSR.W CODE_FN_8AA0C4                 ;8A9B8E|20C4A0  |8AA0C4;
                       LDX.W #$02DA                         ;8A9B91|A2DA02  |      ;
                       LDA.W #$0589                         ;8A9B94|A98905  |      ;
                       STA.L $7E2000,X                      ;8A9B97|9F00207E|7E2000;
                       LDA.W #$058B                         ;8A9B9B|A98B05  |      ;
                       STA.L $7E2002,X                      ;8A9B9E|9F02207E|7E2002;
                       LDA.W #$0588                         ;8A9BA2|A98805  |      ;
                       STA.L $7E2004,X                      ;8A9BA5|9F04207E|7E2004;
                       LDA.W #$057D                         ;8A9BA9|A97D05  |      ;
                       STA.L $7E2006,X                      ;8A9BAC|9F06207E|7E2006;
                       LDA.W #$058E                         ;8A9BB0|A98E05  |      ;
                       STA.L $7E2008,X                      ;8A9BB3|9F08207E|7E2008;
                       LDA.W #$057C                         ;8A9BB7|A97C05  |      ;
                       STA.L $7E200A,X                      ;8A9BBA|9F0A207E|7E200A;
                       LDA.W #$057E                         ;8A9BBE|A97E05  |      ;
                       STA.L $7E200C,X                      ;8A9BC1|9F0C207E|7E200C;
                       LDA.W #$057D                         ;8A9BC5|A97D05  |      ;
                       STA.L $7E200E,X                      ;8A9BC8|9F0E207E|7E200E;
                       LDX.W #$0320                         ;8A9BCC|A22003  |      ;
                       LDA.W #$057B                         ;8A9BCF|A97B05  |      ;
                       STA.L $7E2000,X                      ;8A9BD2|9F00207E|7E2000;
                       LDA.W #$0592                         ;8A9BD6|A99205  |      ;
                       STA.L $7E2002,X                      ;8A9BD9|9F02207E|7E2002;
                       JSR.W CODE_FN_8AA1CC                 ;8A9BDD|20CCA1  |8AA1CC;
                       INC.W Game_State_State               ;8A9BE0|EEA202  |0002A2;
                       RTS                                  ;8A9BE3|60      |      ;
 
 
          CODE_8A9BE4:
                       STZ.W $0366                          ;8A9BE4|9C6603  |000366;
                       JSL.L CODE_FL_80B52F                 ;8A9BE7|222FB580|80B52F;
                       LDA.W $0366                          ;8A9BEB|AD6603  |000366;
                       BNE +                                ;8A9BEE|D00E    |8A9BFE;
                       LDA.W #$0000                         ;8A9BF0|A90000  |      ;
                       STA.L $7E641D                        ;8A9BF3|8F1D647E|7E641D;
                       STA.L $7E641B                        ;8A9BF7|8F1B647E|7E641B;
                       INC.W Game_State_State               ;8A9BFB|EEA202  |0002A2;
 
                     + RTS                                  ;8A9BFE|60      |      ;
 
 
          CODE_8A9BFF:
                       LDA.L $7E641B                        ;8A9BFF|AF1B647E|7E641B;
                       BEQ +                                ;8A9C03|F006    |8A9C0B;
                       DEC A                                ;8A9C05|3A      |      ;
                       STA.L $7E641B                        ;8A9C06|8F1B647E|7E641B;
                       RTS                                  ;8A9C0A|60      |      ;
 
 
                     + LDA.W #$0004                         ;8A9C0B|A90400  |      ;
                       STA.L $7E641B                        ;8A9C0E|8F1B647E|7E641B;
                       LDA.L $7E641D                        ;8A9C12|AF1D647E|7E641D;
                       ASL A                                ;8A9C16|0A      |      ;
                       TAX                                  ;8A9C17|AA      |      ;
                       LDA.W LOOSE_OP_009CA3,X              ;8A9C18|BDA39C  |009CA3;
                       STA.B $00                            ;8A9C1B|8500    |000000;
                       LDA.W LOOSE_OP_009C77,X              ;8A9C1D|BD779C  |009C77;
                       CMP.W #$FFFF                         ;8A9C20|C9FFFF  |      ;
                       BEQ +                                ;8A9C23|F026    |8A9C4B;
                       TAX                                  ;8A9C25|AA      |      ;
                       LDA.B $00                            ;8A9C26|A500    |000000;
                       STA.L $7E2000,X                      ;8A9C28|9F00207E|7E2000;
                       LDA.L $7E641D                        ;8A9C2C|AF1D647E|7E641D;
                       ASL A                                ;8A9C30|0A      |      ;
                       TAX                                  ;8A9C31|AA      |      ;
                       LDA.W LOOSE_OP_009CB7,X              ;8A9C32|BDB79C  |009CB7;
                       STA.B $00                            ;8A9C35|8500    |000000;
                       LDA.W CODE_009C8D,X                  ;8A9C37|BD8D9C  |009C8D;
                       TAX                                  ;8A9C3A|AA      |      ;
                       LDA.B $00                            ;8A9C3B|A500    |000000;
                       STA.L $7E2000,X                      ;8A9C3D|9F00207E|7E2000;
                       LDA.L $7E641D                        ;8A9C41|AF1D647E|7E641D;
                       INC A                                ;8A9C45|1A      |      ;
                       STA.L $7E641D                        ;8A9C46|8F1D647E|7E641D;
                       RTS                                  ;8A9C4A|60      |      ;
 
 
                     + LDA.L $7E86FA                        ;8A9C4B|AFFA867E|7E86FA;
                       STA.L $7F5D00                        ;8A9C4F|8F005D7F|7F5D00;
                       LDA.L $7E86FC                        ;8A9C53|AFFC867E|7E86FC;
                       STA.L $7F5D02                        ;8A9C57|8F025D7F|7F5D02;
                       LDA.L $7E86FE                        ;8A9C5B|AFFE867E|7E86FE;
                       STA.L $7F5D04                        ;8A9C5F|8F045D7F|7F5D04;
                       LDA.L $7E8700                        ;8A9C63|AF00877E|7E8700;
                       STA.L $7F5D06                        ;8A9C67|8F065D7F|7F5D06;
                       LDA.L $7E8702                        ;8A9C6B|AF02877E|7E8702;
                       STA.L $7F5D08                        ;8A9C6F|8F085D7F|7F5D08;
                       INC.W Game_State_State               ;8A9C73|EEA202  |0002A2;
                       RTS                                  ;8A9C76|60      |      ;
 
                       db $D8,$03,$DA,$03,$DC,$03,$DE,$03   ;8A9C77|        |      ;
                       db $E0,$03,$E2,$03,$E4,$03,$E6,$03   ;8A9C7F|        |      ;
                       db $E8,$03,$EA,$03,$FF,$FF,$98,$03   ;8A9C87|        |      ;
                       db $9A,$03,$9C,$03,$9E,$03,$A0,$03   ;8A9C8F|        |      ;
                       db $A2,$03,$A4,$03,$A6,$03,$A8,$03   ;8A9C97|        |      ;
                       db $AA,$03,$FF,$FF,$F0,$01,$F1,$01   ;8A9C9F|        |      ;
                       db $F2,$01,$F3,$01,$F4,$01,$F5,$01   ;8A9CA7|        |      ;
                       db $F6,$01,$F7,$01,$F8,$01,$F9,$01   ;8A9CAF|        |      ;
                       db $00,$00,$00,$00,$00,$00,$8D,$01   ;8A9CB7|        |      ;
                       db $7E,$01,$7A,$01,$86,$01,$00,$00   ;8A9CBF|        |      ;
                       db $00,$00,$00,$00                   ;8A9CC7|        |      ;
 
          CODE_8A9CCB:
                       STZ.W $0366                          ;8A9CCB|9C6603  |000366;
                       JSL.L CODE_FL_80B41F                 ;8A9CCE|221FB480|80B41F;
                       LDA.W $0366                          ;8A9CD2|AD6603  |000366;
                       BNE +                                ;8A9CD5|D003    |8A9CDA;
                       INC.W Game_State_State               ;8A9CD7|EEA202  |0002A2;
 
                     + RTS                                  ;8A9CDA|60      |      ;
 
 
          CODE_8A9CDB:
                       STZ.W $0366                          ;8A9CDB|9C6603  |000366;
                       JSL.L CODE_FL_80B444                 ;8A9CDE|2244B480|80B444;
                       LDA.W $0366                          ;8A9CE2|AD6603  |000366;
                       BNE +                                ;8A9CE5|D007    |8A9CEE;
                       STZ.B $A7                            ;8A9CE7|64A7    |0000A7;
                       STZ.B $AD                            ;8A9CE9|64AD    |0000AD;
                       INC.W Game_State_State               ;8A9CEB|EEA202  |0002A2;
 
                     + RTS                                  ;8A9CEE|60      |      ;
 
 
          CODE_8A9CEF:
                       LDA.B $AD                            ;8A9CEF|A5AD    |0000AD;
                       CMP.W #$0005                         ;8A9CF1|C90500  |      ;
                       BNE +                                ;8A9CF4|D00A    |8A9D00;
                       STZ.B $A7                            ;8A9CF6|64A7    |0000A7;
                       STZ.B $AD                            ;8A9CF8|64AD    |0000AD;
                       JSR.W CODE_FN_8AA0C4                 ;8A9CFA|20C4A0  |8AA0C4;
                       INC.W Game_State_State               ;8A9CFD|EEA202  |0002A2;
 
                     + RTS                                  ;8A9D00|60      |      ;
 
 
          CODE_8A9D01:
                       LDA.B $AD                            ;8A9D01|A5AD    |0000AD;
                       CMP.W #$0003                         ;8A9D03|C90300  |      ;
                       BNE +                                ;8A9D06|D003    |8A9D0B;
                       INC.W Game_State_State               ;8A9D08|EEA202  |0002A2;
 
                     + RTS                                  ;8A9D0B|60      |      ;
 
 
          CODE_8A9D0C:
                       JSR.W CODE_FN_8AA0C4                 ;8A9D0C|20C4A0  |8AA0C4;
                       JSR.W CODE_FN_8A9D19                 ;8A9D0F|20199D  |8A9D19;
                       JSR.W CODE_FN_8AA1E8                 ;8A9D12|20E8A1  |8AA1E8;
                       INC.W Game_State_State               ;8A9D15|EEA202  |0002A2;
                       RTS                                  ;8A9D18|60      |      ;
 
 
       CODE_FN_8A9D19:
                       LDX.W #$0356                         ;8A9D19|A25603  |      ;
                       LDA.W #$09BA                         ;8A9D1C|A9BA09  |      ;
                       STA.L $7E2000,X                      ;8A9D1F|9F00207E|7E2000;
                       LDA.W #$09BB                         ;8A9D23|A9BB09  |      ;
                       STA.L $7E2002,X                      ;8A9D26|9F02207E|7E2002;
                       LDA.W #$09BC                         ;8A9D2A|A9BC09  |      ;
                       STA.L $7E2004,X                      ;8A9D2D|9F04207E|7E2004;
                       LDA.W #$09BD                         ;8A9D31|A9BD09  |      ;
                       STA.L $7E2006,X                      ;8A9D34|9F06207E|7E2006;
                       LDA.W #$09BE                         ;8A9D38|A9BE09  |      ;
                       STA.L $7E2008,X                      ;8A9D3B|9F08207E|7E2008;
                       LDA.W #$09BF                         ;8A9D3F|A9BF09  |      ;
                       STA.L $7E200A,X                      ;8A9D42|9F0A207E|7E200A;
                       LDA.W #$09CC                         ;8A9D46|A9CC09  |      ;
                       STA.L $7E200C,X                      ;8A9D49|9F0C207E|7E200C;
                       LDA.W #$09CD                         ;8A9D4D|A9CD09  |      ;
                       STA.L $7E200E,X                      ;8A9D50|9F0E207E|7E200E;
                       LDX.W #$0396                         ;8A9D54|A29603  |      ;
                       LDA.W #$09BA                         ;8A9D57|A9BA09  |      ;
                       STA.L $7E2000,X                      ;8A9D5A|9F00207E|7E2000;
                       LDA.W #$09BB                         ;8A9D5E|A9BB09  |      ;
                       STA.L $7E2002,X                      ;8A9D61|9F02207E|7E2002;
                       LDA.W #$09CE                         ;8A9D65|A9CE09  |      ;
                       STA.L $7E2004,X                      ;8A9D68|9F04207E|7E2004;
                       LDA.W #$09BD                         ;8A9D6C|A9BD09  |      ;
                       STA.L $7E2006,X                      ;8A9D6F|9F06207E|7E2006;
                       LDA.W #$09BE                         ;8A9D73|A9BE09  |      ;
                       STA.L $7E2008,X                      ;8A9D76|9F08207E|7E2008;
                       LDA.W #$09BF                         ;8A9D7A|A9BF09  |      ;
                       STA.L $7E200A,X                      ;8A9D7D|9F0A207E|7E200A;
                       LDA.W #$09CC                         ;8A9D81|A9CC09  |      ;
                       STA.L $7E200C,X                      ;8A9D84|9F0C207E|7E200C;
                       LDA.W #$09CD                         ;8A9D88|A9CD09  |      ;
                       STA.L $7E200E,X                      ;8A9D8B|9F0E207E|7E200E;
                       LDA.W #$099D                         ;8A9D8F|A99D09  |      ;
                       STA.L $7E2010,X                      ;8A9D92|9F10207E|7E2010;
                       LDX.W #$03E0                         ;8A9D96|A2E003  |      ;
                       LDA.W #$09D8                         ;8A9D99|A9D809  |      ;
                       STA.L $7E2000,X                      ;8A9D9C|9F00207E|7E2000;
                       LDA.W #$09D9                         ;8A9DA0|A9D909  |      ;
                       STA.L $7E2002,X                      ;8A9DA3|9F02207E|7E2002;
                       LDA.W #$09DA                         ;8A9DA7|A9DA09  |      ;
                       STA.L $7E2004,X                      ;8A9DAA|9F04207E|7E2004;
                       LDA.W #$09DB                         ;8A9DAE|A9DB09  |      ;
                       STA.L $7E2006,X                      ;8A9DB1|9F06207E|7E2006;
                       LDA.W #$09EE                         ;8A9DB5|A9EE09  |      ;
                       STA.L $7E2008,X                      ;8A9DB8|9F08207E|7E2008;
                       LDA.W #$09EF                         ;8A9DBC|A9EF09  |      ;
                       STA.L $7E200A,X                      ;8A9DBF|9F0A207E|7E200A;
                       LDX.W #$0424                         ;8A9DC3|A22404  |      ;
                       LDA.W #$09FA                         ;8A9DC6|A9FA09  |      ;
                       STA.L $7E2000,X                      ;8A9DC9|9F00207E|7E2000;
                       LDA.W #$09FB                         ;8A9DCD|A9FB09  |      ;
                       STA.L $7E2002,X                      ;8A9DD0|9F02207E|7E2002;
                       LDA.W #$09FC                         ;8A9DD4|A9FC09  |      ;
                       STA.L $7E2004,X                      ;8A9DD7|9F04207E|7E2004;
                       LDA.W #$09FD                         ;8A9DDB|A9FD09  |      ;
                       STA.L $7E2006,X                      ;8A9DDE|9F06207E|7E2006;
                       LDA.W #$09FE                         ;8A9DE2|A9FE09  |      ;
                       STA.L $7E2008,X                      ;8A9DE5|9F08207E|7E2008;
                       RTS                                  ;8A9DE9|60      |      ;
 
          CODE_8A9DEA:
                       STZ.W $0366                          ;8A9DEA|9C6603  |000366;
                       JSL.L CODE_FL_80B555                 ;8A9DED|2255B580|80B555;
                       LDA.W $0366                          ;8A9DF1|AD6603  |000366;
                       BNE +                                ;8A9DF4|D007    |8A9DFD;
                       STZ.B $A7                            ;8A9DF6|64A7    |0000A7;
                       STZ.B $AD                            ;8A9DF8|64AD    |0000AD;
                       INC.W Game_State_State               ;8A9DFA|EEA202  |0002A2;
 
                     + RTS                                  ;8A9DFD|60      |      ;
 
 
          CODE_8A9DFE:
                       LDA.L $7E6413                        ;8A9DFE|AF13647E|7E6413;
                       CMP.W #$0002                         ;8A9E02|C90200  |      ;
                       BCC +                                ;8A9E05|9012    |8A9E19;
                       LDA.B $B7                            ;8A9E07|A5B7    |0000B7;
                       AND.W #$FFF0                         ;8A9E09|29F0FF  |      ;
                       BNE ++                               ;8A9E0C|D007    |8A9E15;
                       LDA.B $AD                            ;8A9E0E|A5AD    |0000AD;
                       CMP.W #$000A                         ;8A9E10|C90A00  |      ;
                       BNE +++                              ;8A9E13|D003    |8A9E18;
 
                    ++ INC.W Game_State_State               ;8A9E15|EEA202  |0002A2;
 
                   +++ RTS                                  ;8A9E18|60      |      ;
 
 
                     + LDA.B $B7                            ;8A9E19|A5B7    |0000B7;
                       ORA.B $B9                            ;8A9E1B|05B9    |0000B9;
                       BEQ +                                ;8A9E1D|F006    |8A9E25;
                       LDA.W #$002A                         ;8A9E1F|A92A00  |      ;
                       STA.W Game_State_State               ;8A9E22|8DA202  |0002A2;
 
                     + RTS                                  ;8A9E25|60      |      ;
 
 
          CODE_8A9E26:
                       LDY.W #$0001                         ;8A9E26|A00100  |      ;
                       JSL.L DoFadeOut                      ;8A9E29|2218AF80|80AF18;
                       BCC +                                ;8A9E2D|900F    |8A9E3E;
                       REP #$20                             ;8A9E2F|C220    |      ;
                       LDA.W #$0000                         ;8A9E31|A90000  |      ;
                       STA.W Game_State                     ;8A9E34|8DA002  |0002A0;
                       STZ.W Game_State_State               ;8A9E37|9CA202  |0002A2;
                       JSL.L CODE_FL_86D7D8                 ;8A9E3A|22D8D786|86D7D8;
 
                     + REP #$20                             ;8A9E3E|C220    |      ;
                       RTS                                  ;8A9E40|60      |      ;
 
 
          CODE_8A9E41:
                       LDA.W #$00E6                         ;8A9E41|A9E600  |      ;
                       STA.W $1986                          ;8A9E44|8D8619  |001986;
                       LDY.W #$0008                         ;8A9E47|A00800  |      ;
                       JSL.L DoFadeOut                      ;8A9E4A|2218AF80|80AF18;
                       BCC +                                ;8A9E4E|900A    |8A9E5A;
                       JSL.L CODE_FL_80A145                 ;8A9E50|2245A180|80A145;
                       REP #$20                             ;8A9E54|C220    |      ;
                       JSL.L CODE_FL_86D8A6                 ;8A9E56|22A6D886|86D8A6;
 
                     + REP #$20                             ;8A9E5A|C220    |      ;
                       RTS                                  ;8A9E5C|60      |      ;
 
 
       CODE_FN_8A9E5D:
                       STA.B $D3                            ;8A9E5D|85D3    |0000D3;
                       STX.B $DA                            ;8A9E5F|86DA    |0000DA;
                       STY.B $00                            ;8A9E61|8400    |000000;
                       LDA.W #$0070                         ;8A9E63|A97000  |      ;
                       STA.B $CF                            ;8A9E66|85CF    |0000CF;
                       LDX.B $A9                            ;8A9E68|A6A9    |0000A9;
                       LDA.W CODE_009EA6,X                  ;8A9E6A|BDA69E  |009EA6;
                       AND.W #$00FF                         ;8A9E6D|29FF00  |      ;
                       CLC                                  ;8A9E70|18      |      ;
                       ADC.B $00                            ;8A9E71|6500    |000000;
                       AND.W #$00FF                         ;8A9E73|29FF00  |      ;
                       STA.B $D1                            ;8A9E76|85D1    |0000D1;
                       LDA.W #$8100                         ;8A9E78|A90081  |      ;
                       STA.B $D6                            ;8A9E7B|85D6    |0000D6;
                       LDA.W #$8000                         ;8A9E7D|A90080  |      ;
                       STA.B $D5                            ;8A9E80|85D5    |0000D5;
                       LDA.W #$F1FF                         ;8A9E82|A9FFF1  |      ;
                       STA.B $D8                            ;8A9E85|85D8    |0000D8;
                       JSL.L CODE_FL_80BC55                 ;8A9E87|2255BC80|80BC55;
                       LDX.B $A9                            ;8A9E8B|A6A9    |0000A9;
                       INX                                  ;8A9E8D|E8      |      ;
                       LDA.W CODE_009EA6,X                  ;8A9E8E|BDA69E  |009EA6;
                       AND.W #$00FF                         ;8A9E91|29FF00  |      ;
                       CMP.W #$0080                         ;8A9E94|C98000  |      ;
                       BNE +                                ;8A9E97|D00C    |8A9EA5;
                       STZ.B $A9                            ;8A9E99|64A9    |0000A9;
                       LDA.W #$0070                         ;8A9E9B|A97000  |      ;
                       STA.L $7E6423                        ;8A9E9E|8F23647E|7E6423;
                       INC.W Game_State_State               ;8A9EA2|EEA202  |0002A2;
 
                     + RTS                                  ;8A9EA5|60      |      ;
                       db $04,$02,$01,$00,$00,$00,$FF,$FE   ;8A9EA6|        |      ;
                       db $FC,$00,$02,$02,$01,$00,$00,$FF   ;8A9EAE|        |      ;
                       db $FE,$FE,$00,$02,$01,$00,$FF,$FE   ;8A9EB6|        |      ;
                       db $00,$02,$00,$FE,$00,$02,$00,$FE   ;8A9EBE|        |      ;
                       db $00,$01,$00,$FF,$00,$01,$00,$FF   ;8A9EC6|        |      ;
                       db $01,$FF,$00,$00,$00,$00,$00,$00   ;8A9ECE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$80       ;8A9ED6|        |      ;
 
       CODE_FN_8A9EDD:
                       STA.B $D3                            ;8A9EDD|85D3    |0000D3;
                       STX.B $DA                            ;8A9EDF|86DA    |0000DA;
                       STY.B $D1                            ;8A9EE1|84D1    |0000D1;
                       LDA.L $7E6423                        ;8A9EE3|AF23647E|7E6423;
                       STA.B $CF                            ;8A9EE7|85CF    |0000CF;
                       LDA.W #$8100                         ;8A9EE9|A90081  |      ;
                       STA.B $D6                            ;8A9EEC|85D6    |0000D6;
                       LDA.W #$8000                         ;8A9EEE|A90080  |      ;
                       STA.B $D5                            ;8A9EF1|85D5    |0000D5;
                       LDA.W #$F1FF                         ;8A9EF3|A9FFF1  |      ;
                       STA.B $D8                            ;8A9EF6|85D8    |0000D8;
                       JSL.L CODE_FL_80BC55                 ;8A9EF8|2255BC80|80BC55;
                       RTS                                  ;8A9EFC|60      |      ;
 
       CODE_FN_8A9EFD:
                       STA.B $D3                            ;8A9EFD|85D3    |0000D3;
                       STX.B $DA                            ;8A9EFF|86DA    |0000DA;
                       STY.B $D1                            ;8A9F01|84D1    |0000D1;
                       LDA.W #$0070                         ;8A9F03|A97000  |      ;
                       STA.B $CF                            ;8A9F06|85CF    |0000CF;
                       LDA.W #$8100                         ;8A9F08|A90081  |      ;
                       STA.B $D6                            ;8A9F0B|85D6    |0000D6;
                       LDA.W #$8000                         ;8A9F0D|A90080  |      ;
                       STA.B $D5                            ;8A9F10|85D5    |0000D5;
                       LDA.W #$F1FF                         ;8A9F12|A9FFF1  |      ;
                       STA.B $D8                            ;8A9F15|85D8    |0000D8;
                       JSL.L CODE_FL_80BC55                 ;8A9F17|2255BC80|80BC55;
                       RTS                                  ;8A9F1B|60      |      ;
                       PHB                                  ;8A9F1C|8B      |      ;
                       PHK                                  ;8A9F1D|4B      |      ;
                       PLB                                  ;8A9F1E|AB      |      ;
                       LDA.W #$000F                         ;8A9F1F|A90F00  |      ;
                       STA.W Game_State_State               ;8A9F22|8DA202  |0002A2;
                       PLB                                  ;8A9F25|AB      |      ;
                       RTL                                  ;8A9F26|6B      |      ;
 
                       PHB                                  ;8A9F27|8B      |      ;
                       PHK                                  ;8A9F28|4B      |      ;
                       PLB                                  ;8A9F29|AB      |      ;
                       LDA.W #$0012                         ;8A9F2A|A91200  |      ;
                       STA.W Game_State_State               ;8A9F2D|8DA202  |0002A2;
                       PLB                                  ;8A9F30|AB      |      ;
                       RTL                                  ;8A9F31|6B      |      ;
 
                       PHB                                  ;8A9F32|8B      |      ;
                       PHK                                  ;8A9F33|4B      |      ;
                       PLB                                  ;8A9F34|AB      |      ;
                       LDA.W #$0015                         ;8A9F35|A91500  |      ;
                       STA.W Game_State_State               ;8A9F38|8DA202  |0002A2;
                       PLB                                  ;8A9F3B|AB      |      ;
                       RTL                                  ;8A9F3C|6B      |      ;
 
                       PHB                                  ;8A9F3D|8B      |      ;
                       PHK                                  ;8A9F3E|4B      |      ;
                       PLB                                  ;8A9F3F|AB      |      ;
                       LDA.W #$0018                         ;8A9F40|A91800  |      ;
                       STA.W Game_State_State               ;8A9F43|8DA202  |0002A2;
                       PLB                                  ;8A9F46|AB      |      ;
                       RTL                                  ;8A9F47|6B      |      ;
 
                       PHB                                  ;8A9F48|8B      |      ;
                       PHK                                  ;8A9F49|4B      |      ;
                       PLB                                  ;8A9F4A|AB      |      ;
                       LDA.W #$0033                         ;8A9F4B|A93300  |      ;
                       STA.W Game_State_State               ;8A9F4E|8DA202  |0002A2;
                       PLB                                  ;8A9F51|AB      |      ;
                       RTL                                  ;8A9F52|6B      |      ;
 
                       PHB                                  ;8A9F53|8B      |      ;
                       PHK                                  ;8A9F54|4B      |      ;
                       PLB                                  ;8A9F55|AB      |      ;
                       LDA.W #$002D                         ;8A9F56|A92D00  |      ;
                       STA.W Game_State_State               ;8A9F59|8DA202  |0002A2;
                       PLB                                  ;8A9F5C|AB      |      ;
                       RTL                                  ;8A9F5D|6B      |      ;
 
                       PHB                                  ;8A9F5E|8B      |      ;
                       PHK                                  ;8A9F5F|4B      |      ;
                       PLB                                  ;8A9F60|AB      |      ;
                       LDA.W #$0030                         ;8A9F61|A93000  |      ;
                       STA.W Game_State_State               ;8A9F64|8DA202  |0002A2;
                       PLB                                  ;8A9F67|AB      |      ;
                       RTL                                  ;8A9F68|6B      |      ;
 
                       PHB                                  ;8A9F69|8B      |      ;
                       PHK                                  ;8A9F6A|4B      |      ;
                       PLB                                  ;8A9F6B|AB      |      ;
                       LDA.W #$001B                         ;8A9F6C|A91B00  |      ;
                       STA.W Game_State_State               ;8A9F6F|8DA202  |0002A2;
                       PLB                                  ;8A9F72|AB      |      ;
                       RTL                                  ;8A9F73|6B      |      ;
 
                       PHB                                  ;8A9F74|8B      |      ;
                       PHK                                  ;8A9F75|4B      |      ;
                       PLB                                  ;8A9F76|AB      |      ;
                       LDA.W #$001E                         ;8A9F77|A91E00  |      ;
                       STA.W Game_State_State               ;8A9F7A|8DA202  |0002A2;
                       JSR.W CODE_FN_8AA0C4                 ;8A9F7D|20C4A0  |8AA0C4;
                       STZ.B $A7                            ;8A9F80|64A7    |0000A7;
                       STZ.B $AD                            ;8A9F82|64AD    |0000AD;
                       PLB                                  ;8A9F84|AB      |      ;
                       RTL                                  ;8A9F85|6B      |      ;
 
 
       CODE_FL_8A9F86:
                       PHB                                  ;8A9F86|8B      |      ;
                       PHK                                  ;8A9F87|4B      |      ;
                       PLB                                  ;8A9F88|AB      |      ;
                       JSR.W CODE_FN_8AA0F7                 ;8A9F89|20F7A0  |8AA0F7;
                       LDA.W #$0118                         ;8A9F8C|A91801  |      ;
                       STA.L $7E6491                        ;8A9F8F|8F91647E|7E6491;
                       LDA.W #$022A                         ;8A9F93|A92A02  |      ;
                       STA.L $7E6493                        ;8A9F96|8F93647E|7E6493;
                       LDA.W #$000A                         ;8A9F9A|A90A00  |      ;
                       STA.W $03FC                          ;8A9F9D|8DFC03  |0003FC;
                       JSR.W CODE_FN_8AA1B0                 ;8A9FA0|20B0A1  |8AA1B0;
                       PLB                                  ;8A9FA3|AB      |      ;
                       RTL                                  ;8A9FA4|6B      |      ;
 
                       PHB                                  ;8A9FA5|8B      |      ;
                       PHK                                  ;8A9FA6|4B      |      ;
                       PLB                                  ;8A9FA7|AB      |      ;
                       JSR.W CODE_FN_8AA0F7                 ;8A9FA8|20F7A0  |8AA0F7;
                       LDA.W #$0158                         ;8A9FAB|A95801  |      ;
                       STA.L $7E6491                        ;8A9FAE|8F91647E|7E6491;
                       LDA.W #$01EA                         ;8A9FB2|A9EA01  |      ;
                       STA.L $7E6493                        ;8A9FB5|8F93647E|7E6493;
                       LDA.W #$000A                         ;8A9FB9|A90A00  |      ;
                       STA.W $03FC                          ;8A9FBC|8DFC03  |0003FC;
                       JSR.W CODE_FN_8AA1B0                 ;8A9FBF|20B0A1  |8AA1B0;
                       PLB                                  ;8A9FC2|AB      |      ;
                       RTL                                  ;8A9FC3|6B      |      ;
 
 
       CODE_FL_8A9FC4:
                       PHB                                  ;8A9FC4|8B      |      ;
                       PHK                                  ;8A9FC5|4B      |      ;
                       PLB                                  ;8A9FC6|AB      |      ;
                       PHP                                  ;8A9FC7|08      |      ;
                       REP #$30                             ;8A9FC8|C230    |      ;
                       LDX.W #$02D8                         ;8A9FCA|A2D802  |      ;
                       LDY.W #$000A                         ;8A9FCD|A00A00  |      ;
                       LDA.W #$0000                         ;8A9FD0|A90000  |      ;
                       JSR.W CODE_FN_8AA045                 ;8A9FD3|2045A0  |8AA045;
                       PLP                                  ;8A9FD6|28      |      ;
                       PLB                                  ;8A9FD7|AB      |      ;
                       RTL                                  ;8A9FD8|6B      |      ;
 
                       PHB                                  ;8A9FD9|8B      |      ;
                       PHK                                  ;8A9FDA|4B      |      ;
                       PLB                                  ;8A9FDB|AB      |      ;
                       PHP                                  ;8A9FDC|08      |      ;
                       REP #$30                             ;8A9FDD|C230    |      ;
                       JSR.W CODE_FN_8AA12A                 ;8A9FDF|202AA1  |8AA12A;
                       LDX.W #$02D8                         ;8A9FE2|A2D802  |      ;
                       LDY.W #$0004                         ;8A9FE5|A00400  |      ;
                       LDA.W #$0000                         ;8A9FE8|A90000  |      ;
                       JSR.W CODE_FN_8AA045                 ;8A9FEB|2045A0  |8AA045;
                       LDX.W #$0418                         ;8A9FEE|A21804  |      ;
                       LDY.W #$0002                         ;8A9FF1|A00200  |      ;
                       LDA.W #$0040                         ;8A9FF4|A94000  |      ;
                       JSR.W CODE_FN_8AA045                 ;8A9FF7|2045A0  |8AA045;
                       LDX.W #$04D8                         ;8A9FFA|A2D804  |      ;
                       LDY.W #$0002                         ;8A9FFD|A00200  |      ;
                       LDA.W #$0060                         ;8AA000|A96000  |      ;
                       JSR.W CODE_FN_8AA045                 ;8AA003|2045A0  |8AA045;
                       PLP                                  ;8AA006|28      |      ;
                       PLB                                  ;8AA007|AB      |      ;
                       RTL                                  ;8AA008|6B      |      ;
 
                       PHB                                  ;8AA009|8B      |      ;
                       PHK                                  ;8AA00A|4B      |      ;
                       PLB                                  ;8AA00B|AB      |      ;
                       PHP                                  ;8AA00C|08      |      ;
                       REP #$30                             ;8AA00D|C230    |      ;
                       JSR.W CODE_FN_8AA12A                 ;8AA00F|202AA1  |8AA12A;
                       LDX.W #$02D8                         ;8AA012|A2D802  |      ;
                       LDY.W #$0002                         ;8AA015|A00200  |      ;
                       LDA.W #$0000                         ;8AA018|A90000  |      ;
                       JSR.W CODE_FN_8AA045                 ;8AA01B|2045A0  |8AA045;
                       LDX.W #$0398                         ;8AA01E|A29803  |      ;
                       LDY.W #$0001                         ;8AA021|A00100  |      ;
                       LDA.W #$0020                         ;8AA024|A92000  |      ;
                       JSR.W CODE_FN_8AA045                 ;8AA027|2045A0  |8AA045;
                       LDX.W #$0418                         ;8AA02A|A21804  |      ;
                       LDY.W #$0002                         ;8AA02D|A00200  |      ;
                       LDA.W #$0030                         ;8AA030|A93000  |      ;
                       JSR.W CODE_FN_8AA045                 ;8AA033|2045A0  |8AA045;
                       LDX.W #$04D8                         ;8AA036|A2D804  |      ;
                       LDY.W #$0002                         ;8AA039|A00200  |      ;
                       LDA.W #$0050                         ;8AA03C|A95000  |      ;
                       JSR.W CODE_FN_8AA045                 ;8AA03F|2045A0  |8AA045;
                       PLP                                  ;8AA042|28      |      ;
                       PLB                                  ;8AA043|AB      |      ;
                       RTL                                  ;8AA044|6B      |      ;
 
 
       CODE_FN_8AA045:
                       STA.B $00                            ;8AA045|8500    |000000;
                       STY.W $03FC                          ;8AA047|8CFC03  |0003FC;
 
                     - LDA.W #$00C0                         ;8AA04A|A9C000  |      ;
                       CLC                                  ;8AA04D|18      |      ;
                       ADC.B $00                            ;8AA04E|6500    |000000;
                       STA.L $7E2000,X                      ;8AA050|9F00207E|7E2000;
                       LDA.W #$00C1                         ;8AA054|A9C100  |      ;
                       CLC                                  ;8AA057|18      |      ;
                       ADC.B $00                            ;8AA058|6500    |000000;
                       STA.L $7E2002,X                      ;8AA05A|9F02207E|7E2002;
                       LDA.W #$00C2                         ;8AA05E|A9C200  |      ;
                       CLC                                  ;8AA061|18      |      ;
                       ADC.B $00                            ;8AA062|6500    |000000;
                       STA.L $7E2004,X                      ;8AA064|9F04207E|7E2004;
                       LDA.W #$00C3                         ;8AA068|A9C300  |      ;
                       CLC                                  ;8AA06B|18      |      ;
                       ADC.B $00                            ;8AA06C|6500    |000000;
                       STA.L $7E2006,X                      ;8AA06E|9F06207E|7E2006;
                       LDA.W #$00C4                         ;8AA072|A9C400  |      ;
                       CLC                                  ;8AA075|18      |      ;
                       ADC.B $00                            ;8AA076|6500    |000000;
                       STA.L $7E2008,X                      ;8AA078|9F08207E|7E2008;
                       LDA.W #$00C5                         ;8AA07C|A9C500  |      ;
                       CLC                                  ;8AA07F|18      |      ;
                       ADC.B $00                            ;8AA080|6500    |000000;
                       STA.L $7E200A,X                      ;8AA082|9F0A207E|7E200A;
                       LDA.W #$00C6                         ;8AA086|A9C600  |      ;
                       CLC                                  ;8AA089|18      |      ;
                       ADC.B $00                            ;8AA08A|6500    |000000;
                       STA.L $7E200C,X                      ;8AA08C|9F0C207E|7E200C;
                       LDA.W #$00C7                         ;8AA090|A9C700  |      ;
                       CLC                                  ;8AA093|18      |      ;
                       ADC.B $00                            ;8AA094|6500    |000000;
                       STA.L $7E200E,X                      ;8AA096|9F0E207E|7E200E;
                       LDA.W #$00C8                         ;8AA09A|A9C800  |      ;
                       CLC                                  ;8AA09D|18      |      ;
                       ADC.B $00                            ;8AA09E|6500    |000000;
                       STA.L $7E2010,X                      ;8AA0A0|9F10207E|7E2010;
                       LDA.W #$00C9                         ;8AA0A4|A9C900  |      ;
                       CLC                                  ;8AA0A7|18      |      ;
                       ADC.B $00                            ;8AA0A8|6500    |000000;
                       STA.L $7E2012,X                      ;8AA0AA|9F12207E|7E2012;
                       DEC.W $03FC                          ;8AA0AE|CEFC03  |0003FC;
                       BEQ +                                ;8AA0B1|F010    |8AA0C3;
                       TXA                                  ;8AA0B3|8A      |      ;
                       CLC                                  ;8AA0B4|18      |      ;
                       ADC.W #$0040                         ;8AA0B5|694000  |      ;
                       TAX                                  ;8AA0B8|AA      |      ;
                       LDA.B $00                            ;8AA0B9|A500    |000000;
                       CLC                                  ;8AA0BB|18      |      ;
                       ADC.W #$0010                         ;8AA0BC|691000  |      ;
                       STA.B $00                            ;8AA0BF|8500    |000000;
                       BRA -                                ;8AA0C1|8087    |8AA04A;
 
 
                     + RTS                                  ;8AA0C3|60      |      ;
 
 
       CODE_FN_8AA0C4:
                       LDA.W #$000C                         ;8AA0C4|A90C00  |      ;
                       STA.B $00                            ;8AA0C7|8500    |000000;
                       STA.B $02                            ;8AA0C9|8502    |000002;
                       LDA.W #$0017                         ;8AA0CB|A91700  |      ;
                       STA.B $04                            ;8AA0CE|8504    |000004;
                       LDX.W #$00D6                         ;8AA0D0|A2D600  |      ;
                       STX.B $06                            ;8AA0D3|8606    |000006;
 
       CODE_JP_8AA0D5:
                       LDA.W #$0000                         ;8AA0D5|A90000  |      ;
 
                     - STA.L $7E2000,X                      ;8AA0D8|9F00207E|7E2000;
                       INX                                  ;8AA0DC|E8      |      ;
                       INX                                  ;8AA0DD|E8      |      ;
                       DEC.B $00                            ;8AA0DE|C600    |000000;
                       BNE -                                ;8AA0E0|D0F6    |8AA0D8;
                       LDA.B $02                            ;8AA0E2|A502    |000002;
                       STA.B $00                            ;8AA0E4|8500    |000000;
                       DEC.B $04                            ;8AA0E6|C604    |000004;
                       BEQ +                                ;8AA0E8|F00C    |8AA0F6;
                       LDA.B $06                            ;8AA0EA|A506    |000006;
                       CLC                                  ;8AA0EC|18      |      ;
                       ADC.W #$0040                         ;8AA0ED|694000  |      ;
                       STA.B $06                            ;8AA0F0|8506    |000006;
                       TAX                                  ;8AA0F2|AA      |      ;
                       JMP.W CODE_JP_8AA0D5                 ;8AA0F3|4CD5A0  |8AA0D5;
 
                     + RTS                                  ;8AA0F6|60      |      ;
 
       CODE_FN_8AA0F7:
                       LDA.W #$000C                         ;8AA0F7|A90C00  |      ;
                       STA.B $00                            ;8AA0FA|8500    |000000;
                       STA.B $02                            ;8AA0FC|8502    |000002;
                       LDA.W #$0005                         ;8AA0FE|A90500  |      ;
                       STA.B $04                            ;8AA101|8504    |000004;
                       LDX.W #$0116                         ;8AA103|A21601  |      ;
                       STX.B $06                            ;8AA106|8606    |000006;
 
       CODE_JP_8AA108:
                       LDA.W #$0000                         ;8AA108|A90000  |      ;
 
                     - STA.L $7E2000,X                      ;8AA10B|9F00207E|7E2000;
                       INX                                  ;8AA10F|E8      |      ;
                       INX                                  ;8AA110|E8      |      ;
                       DEC.B $00                            ;8AA111|C600    |000000;
                       BNE -                                ;8AA113|D0F6    |8AA10B;
                       LDA.B $02                            ;8AA115|A502    |000002;
                       STA.B $00                            ;8AA117|8500    |000000;
                       DEC.B $04                            ;8AA119|C604    |000004;
                       BEQ +                                ;8AA11B|F00C    |8AA129;
                       LDA.B $06                            ;8AA11D|A506    |000006;
                       CLC                                  ;8AA11F|18      |      ;
                       ADC.W #$0040                         ;8AA120|694000  |      ;
                       STA.B $06                            ;8AA123|8506    |000006;
                       TAX                                  ;8AA125|AA      |      ;
                       JMP.W CODE_JP_8AA108                 ;8AA126|4C08A1  |8AA108;
 
 
                     + RTS                                  ;8AA129|60      |      ;
 
 
       CODE_FN_8AA12A:
                       LDA.W #$000C                         ;8AA12A|A90C00  |      ;
                       STA.B $00                            ;8AA12D|8500    |000000;
                       STA.B $02                            ;8AA12F|8502    |000002;
                       LDA.W #$000A                         ;8AA131|A90A00  |      ;
                       STA.B $04                            ;8AA134|8504    |000004;
                       LDX.W #$02D6                         ;8AA136|A2D602  |      ;
                       STX.B $06                            ;8AA139|8606    |000006;
 
       CODE_JP_8AA13B:
                       LDA.W #$0000                         ;8AA13B|A90000  |      ;
 
                     - STA.L $7E2000,X                      ;8AA13E|9F00207E|7E2000;
                       INX                                  ;8AA142|E8      |      ;
                       INX                                  ;8AA143|E8      |      ;
                       DEC.B $00                            ;8AA144|C600    |000000;
                       BNE -                                ;8AA146|D0F6    |8AA13E;
                       LDA.B $02                            ;8AA148|A502    |000002;
                       STA.B $00                            ;8AA14A|8500    |000000;
                       DEC.B $04                            ;8AA14C|C604    |000004;
                       BEQ +                                ;8AA14E|F00C    |8AA15C;
                       LDA.B $06                            ;8AA150|A506    |000006;
                       CLC                                  ;8AA152|18      |      ;
                       ADC.W #$0040                         ;8AA153|694000  |      ;
                       STA.B $06                            ;8AA156|8506    |000006;
                       TAX                                  ;8AA158|AA      |      ;
                       JMP.W CODE_JP_8AA13B                 ;8AA159|4C3BA1  |8AA13B;
 
 
                     + RTS                                  ;8AA15C|60      |      ;
 
 
       CODE_FN_8AA15D:
                       LDA.L $7E641B                        ;8AA15D|AF1B647E|7E641B;
                       BEQ +                                ;8AA161|F006    |8AA169;
                       DEC A                                ;8AA163|3A      |      ;
                       STA.L $7E641B                        ;8AA164|8F1B647E|7E641B;
                       RTS                                  ;8AA168|60      |      ;
 
 
                     + LDA.W #$0004                         ;8AA169|A90400  |      ;
                       STA.L $7E641B                        ;8AA16C|8F1B647E|7E641B;
                       LDA.L $7E6491                        ;8AA170|AF91647E|7E6491;
                       TAX                                  ;8AA174|AA      |      ;
                       LDA.W #$8C3F                         ;8AA175|A93F8C  |      ;
                       STA.L $7E2000,X                      ;8AA178|9F00207E|7E2000;
                       LDA.L $7E6491                        ;8AA17C|AF91647E|7E6491;
                       INC A                                ;8AA180|1A      |      ;
                       INC A                                ;8AA181|1A      |      ;
                       STA.L $7E6491                        ;8AA182|8F91647E|7E6491;
                       LDA.L $7E6493                        ;8AA186|AF93647E|7E6493;
                       TAX                                  ;8AA18A|AA      |      ;
                       LDA.W #$0C3F                         ;8AA18B|A93F0C  |      ;
                       STA.L $7E2000,X                      ;8AA18E|9F00207E|7E2000;
                       LDA.L $7E6493                        ;8AA192|AF93647E|7E6493;
                       DEC A                                ;8AA196|3A      |      ;
                       DEC A                                ;8AA197|3A      |      ;
                       STA.L $7E6493                        ;8AA198|8F93647E|7E6493;
                       DEC.W $03FC                          ;8AA19C|CEFC03  |0003FC;
                       BNE +                                ;8AA19F|D00E    |8AA1AF;
                       LDA.W #$0000                         ;8AA1A1|A90000  |      ;
                       STA.L $7E641B                        ;8AA1A4|8F1B647E|7E641B;
                       STA.L $7E641F                        ;8AA1A8|8F1F647E|7E641F;
                       INC.W Game_State_State               ;8AA1AC|EEA202  |0002A2;
 
                     + RTS                                  ;8AA1AF|60      |      ;
 
 
       CODE_FN_8AA1B0:
                       LDA.W #$0000                         ;8AA1B0|A90000  |      ;
                       STA.L $7E86F8                        ;8AA1B3|8FF8867E|7E86F8;
                       STA.L $7E86FA                        ;8AA1B7|8FFA867E|7E86FA;
                       STA.L $7E86FC                        ;8AA1BB|8FFC867E|7E86FC;
                       STA.L $7E86FE                        ;8AA1BF|8FFE867E|7E86FE;
                       STA.L $7E8700                        ;8AA1C3|8F00877E|7E8700;
                       STA.L $7E8702                        ;8AA1C7|8F02877E|7E8702;
                       RTS                                  ;8AA1CB|60      |      ;
 
 
       CODE_FN_8AA1CC:
                       LDA.W #$0000                         ;8AA1CC|A90000  |      ;
                       STA.L $7E8718                        ;8AA1CF|8F18877E|7E8718;
                       STA.L $7E871A                        ;8AA1D3|8F1A877E|7E871A;
                       STA.L $7E871C                        ;8AA1D7|8F1C877E|7E871C;
                       STA.L $7E871E                        ;8AA1DB|8F1E877E|7E871E;
                       STA.L $7E8720                        ;8AA1DF|8F20877E|7E8720;
                       STA.L $7E8722                        ;8AA1E3|8F22877E|7E8722;
                       RTS                                  ;8AA1E7|60      |      ;
 
 
       CODE_FN_8AA1E8:
                       LDA.W #$0000                         ;8AA1E8|A90000  |      ;
                       STA.L $7E8738                        ;8AA1EB|8F38877E|7E8738;
                       STA.L $7E873A                        ;8AA1EF|8F3A877E|7E873A;
                       STA.L $7E873C                        ;8AA1F3|8F3C877E|7E873C;
                       STA.L $7E873E                        ;8AA1F7|8F3E877E|7E873E;
                       STA.L $7E8740                        ;8AA1FB|8F40877E|7E8740;
                       STA.L $7E8742                        ;8AA1FF|8F42877E|7E8742;
                       RTS                                  ;8AA203|60      |      ;
 
       CODE_FN_8AA204:
                       LDA.W #$01D0                         ;8AA204|A9D001  |      ;
                       STA.L $7E2000,X                      ;8AA207|9F00207E|7E2000;
                       LDA.W #$01D1                         ;8AA20B|A9D101  |      ;
                       STA.L $7E2002,X                      ;8AA20E|9F02207E|7E2002;
                       LDA.W #$01D2                         ;8AA212|A9D201  |      ;
                       STA.L $7E2004,X                      ;8AA215|9F04207E|7E2004;
                       LDA.W #$01D3                         ;8AA219|A9D301  |      ;
                       STA.L $7E2006,X                      ;8AA21C|9F06207E|7E2006;
                       LDA.W #$01D4                         ;8AA220|A9D401  |      ;
                       STA.L $7E2008,X                      ;8AA223|9F08207E|7E2008;
                       LDA.W #$01D5                         ;8AA227|A9D501  |      ;
                       STA.L $7E200A,X                      ;8AA22A|9F0A207E|7E200A;
                       LDA.W #$01D6                         ;8AA22E|A9D601  |      ;
                       STA.L $7E200C,X                      ;8AA231|9F0C207E|7E200C;
                       LDA.W #$01D7                         ;8AA235|A9D701  |      ;
                       STA.L $7E200E,X                      ;8AA238|9F0E207E|7E200E;
                       LDA.W #$01E0                         ;8AA23C|A9E001  |      ;
                       STA.L $7E2040,X                      ;8AA23F|9F40207E|7E2040;
                       LDA.W #$01E1                         ;8AA243|A9E101  |      ;
                       STA.L $7E2042,X                      ;8AA246|9F42207E|7E2042;
                       LDA.W #$01E2                         ;8AA24A|A9E201  |      ;
                       STA.L $7E2044,X                      ;8AA24D|9F44207E|7E2044;
                       LDA.W #$01E3                         ;8AA251|A9E301  |      ;
                       STA.L $7E2046,X                      ;8AA254|9F46207E|7E2046;
                       LDA.W #$01E4                         ;8AA258|A9E401  |      ;
                       STA.L $7E2048,X                      ;8AA25B|9F48207E|7E2048;
                       LDA.W #$01E5                         ;8AA25F|A9E501  |      ;
                       STA.L $7E204A,X                      ;8AA262|9F4A207E|7E204A;
                       LDA.W #$01E6                         ;8AA266|A9E601  |      ;
                       STA.L $7E204C,X                      ;8AA269|9F4C207E|7E204C;
                       LDA.W #$01E7                         ;8AA26D|A9E701  |      ;
                       STA.L $7E204E,X                      ;8AA270|9F4E207E|7E204E;
                       RTS                                  ;8AA274|60      |      ;
 
                       PHB                                  ;8AA275|8B      |      ;
                       PHK                                  ;8AA276|4B      |      ;
                       PLB                                  ;8AA277|AB      |      ;
                       LDA.W #$0000                         ;8AA278|A90000  |      ;
                       STA.L $7E86F8                        ;8AA27B|8FF8867E|7E86F8;
                       PLB                                  ;8AA27F|AB      |      ;
                       RTL                                  ;8AA280|6B      |      ;
 
                       PHB                                  ;8AA281|8B      |      ;
                       PHK                                  ;8AA282|4B      |      ;
                       PLB                                  ;8AA283|AB      |      ;
                       LDA.W #$0000                         ;8AA284|A90000  |      ;
                       STA.L $7E8718                        ;8AA287|8F18877E|7E8718;
                       PLB                                  ;8AA28B|AB      |      ;
                       RTL                                  ;8AA28C|6B      |      ;
 
                       PHB                                  ;8AA28D|8B      |      ;
                       PHK                                  ;8AA28E|4B      |      ;
                       PLB                                  ;8AA28F|AB      |      ;
                       LDA.W #$0000                         ;8AA290|A90000  |      ;
                       STA.L $7E8738                        ;8AA293|8F38877E|7E8738;
                       PLB                                  ;8AA297|AB      |      ;
                       RTL                                  ;8AA298|6B      |      ;
 
                       LDA.W #$0001                         ;8AA299|A90100  |      ;
                       STA.L $7E6397                        ;8AA29C|8F97637E|7E6397;
                       RTL                                  ;8AA2A0|6B      |      ;
 
                       db $02,$08,$1E,$FF,$02,$04,$1E,$FF   ;8AA2A1|        |      ;
                       db $02,$01,$1E,$FF,$02,$02,$1E,$FF   ;8AA2A9|        |      ;
                       db $06,$08,$0C,$08,$0C,$02,$0C,$02   ;8AA2B1|        |      ;
                       db $0C,$02,$0C,$04,$0C,$04,$0C,$04   ;8AA2B9|        |      ;
                       db $06,$04,$0C,$01,$0C,$01,$0C,$01   ;8AA2C1|        |      ;
                       db $0C,$08,$0C,$08,$06,$FF,$0F,$02   ;8AA2C9|        |      ;
                       db $1E,$02,$1E,$02,$1E,$FF,$1E,$10   ;8AA2D1|        |      ;
                       db $1E,$10,$1E,$20,$1E,$20,$1E,$FF   ;8AA2D9|        |      ;
                       db $1E,$20,$1E,$04,$1E,$20,$1E,$02   ;8AA2E1|        |      ;
                       db $1E,$20,$01,$FF,$06,$04,$0C,$01   ;8AA2E9|        |      ;
                       db $0C,$01,$06,$20,$06,$08,$06,$20   ;8AA2F1|        |      ;
                       db $06,$08,$06,$20,$06,$08,$06,$20   ;8AA2F9|        |      ;
                       db $06,$FF,$0F,$04,$1E,$04,$1E,$04   ;8AA301|        |      ;
                       db $1E,$02,$0F,$FF,$0F,$20,$78,$FF   ;8AA309|        |      ;
                       db $06,$02,$0C,$08,$0C,$08,$06,$20   ;8AA311|        |      ;
                       db $78,$04,$06,$20,$06,$02,$0C,$08   ;8AA319|        |      ;
                       db $06,$20,$78,$01,$06,$20,$5A,$08   ;8AA321|        |      ;
                       db $0C,$08,$06,$20,$06,$04,$06,$20   ;8AA329|        |      ;
                       db $06,$04,$0C,$04,$0C,$02,$0C,$20   ;8AA331|        |      ;
                       db $78,$FF,$02,$80,$1E,$80,$1E,$40   ;8AA339|        |      ;
                       db $1E,$40,$01,$FF,$13,$80,$13,$80   ;8AA341|        |      ;
                       db $13,$80,$13,$80,$13,$80,$13,$80   ;8AA349|        |      ;
                       db $13,$FF,$1E,$02,$1E,$02,$1E,$02   ;8AA351|        |      ;
                       db $1E,$02,$1E,$02,$1E,$02,$1E,$02   ;8AA359|        |      ;
                       db $1E,$02,$1E,$08,$1E,$08,$1E,$08   ;8AA361|        |      ;
                       db $01,$FF,$06,$20,$3C,$04,$0C,$04   ;8AA369|        |      ;
                       db $0C,$04,$0C,$04,$06,$FF,$06,$20   ;8AA371|        |      ;
                       db $B4,$FF,$06,$02,$3C,$FF,$06,$20   ;8AA379|        |      ;
                       db $5A,$01,$0C,$08,$0C,$08,$0C,$08   ;8AA381|        |      ;
                       db $0C,$08,$06,$FF,$06,$20,$B4,$FF   ;8AA389|        |      ;
                       db $06,$02,$0C,$02,$06,$FF,$06,$20   ;8AA391|        |      ;
                       db $FF,$2D,$FF,$06,$20,$FF,$69,$FF   ;8AA399|        |      ;
                       db $06,$02,$0C,$02,$0C,$02,$0C,$02   ;8AA3A1|        |      ;
                       db $0C,$02,$0C,$08,$0C,$08,$06,$FF   ;8AA3A9|        |      ;
                       db $06,$20,$09,$FF,$06,$04,$0C,$04   ;8AA3B1|        |      ;
                       db $0C,$04,$0C,$04,$06,$20,$78,$FF   ;8AA3B9|        |      ;
                       db $06,$01,$06,$20,$09,$FF,$06,$01   ;8AA3C1|        |      ;
                       db $0C,$08,$06,$20,$06,$08,$06,$20   ;8AA3C9|        |      ;
                       db $43,$FF,$06,$02,$0C,$02,$0C,$02   ;8AA3D1|        |      ;
                       db $0C,$08,$0C,$08,$03,$FF,$03,$20   ;8AA3D9|        |      ;
                       db $78,$FF,$0C,$04,$0C,$04,$0C,$04   ;8AA3E1|        |      ;
                       db $0C,$01,$0C,$01,$0C,$20,$0C,$01   ;8AA3E9|        |      ;
                       db $0C,$08,$0C,$08,$0C,$20,$28,$04   ;8AA3F1|        |      ;
                       db $0C,$04,$0C,$02,$0C,$02,$0C,$20   ;8AA3F9|        |      ;
                       db $0C,$02,$0C,$08,$0C,$20,$0C,$08   ;8AA401|        |      ;
                       db $0C,$20,$0C,$01,$0C,$01,$0C,$01   ;8AA409|        |      ;
                       db $0C,$04,$0C,$04,$0C,$04,$32,$20   ;8AA411|        |      ;
                       db $0C,$02,$0C,$02,$50,$20,$0C,$08   ;8AA419|        |      ;
                       db $0C,$08,$0C,$08,$0C,$02,$0C,$20   ;8AA421|        |      ;
                       db $0C,$01,$0C,$20,$0C,$04,$0C,$04   ;8AA429|        |      ;
                       db $0C,$04,$06,$20,$06,$08,$06,$20   ;8AA431|        |      ;
                       db $06,$08,$06,$08,$06,$08,$06,$20   ;8AA439|        |      ;
                       db $06,$04,$06,$01,$06,$20,$06,$08   ;8AA441|        |      ;
                       db $06,$20,$06,$04,$06,$20,$06,$04   ;8AA449|        |      ;
                       db $06,$20,$06,$04,$06,$04,$06,$02   ;8AA451|        |      ;
                       db $06,$02,$06,$20,$06,$08,$06,$08   ;8AA459|        |      ;
                       db $06,$08,$06,$08,$06,$01,$1E,$20   ;8AA461|        |      ;
                       db $06,$04,$06,$20,$FF,$2D,$FF,$0B   ;8AA469|        |      ;
                       db $04,$0E,$04,$0F,$01,$0A,$01,$10   ;8AA471|        |      ;
                       db $20,$20,$01,$0A,$01,$0A,$01,$12   ;8AA479|        |      ;
                       db $20,$0E,$08,$0D,$01,$08,$01,$0F   ;8AA481|        |      ;
                       db $20,$0D,$08,$0A,$08,$13,$20,$06   ;8AA489|        |      ;
                       db $04,$09,$20,$0C,$08,$10,$02,$07   ;8AA491|        |      ;
                       db $02,$14,$20,$11,$02,$0D,$02,$0B   ;8AA499|        |      ;
                       db $02,$07,$02,$0A,$04,$10,$20,$06   ;8AA4A1|        |      ;
                       db $08,$0A,$20,$0D,$04,$0C,$04,$0B   ;8AA4A9|        |      ;
                       db $04,$0A,$04,$0B,$01,$12,$20,$15   ;8AA4B1|        |      ;
                       db $02,$13,$08,$13,$08,$18,$20,$30   ;8AA4B9|        |      ;
                       db $01,$30,$02,$01,$FF,$3F,$20,$06   ;8AA4C1|        |      ;
                       db $04,$0A,$20,$0D,$08,$0B,$08,$32   ;8AA4C9|        |      ;
                       db $01,$10,$01,$0A,$01,$12,$01,$09   ;8AA4D1|        |      ;
                       db $01,$10,$20,$10,$04,$0F,$01,$0A   ;8AA4D9|        |      ;
                       db $01,$08,$20,$0E,$02,$0A,$02,$13   ;8AA4E1|        |      ;
                       db $04,$07,$20,$07,$02,$09,$02,$08   ;8AA4E9|        |      ;
                       db $08,$07,$20,$13,$08,$14,$01,$0D   ;8AA4F1|        |      ;
                       db $20,$13,$08,$0D,$02,$0A,$02,$0A   ;8AA4F9|        |      ;
                       db $02,$1A,$20,$09,$02,$09,$04,$05   ;8AA501|        |      ;
                       db $20,$1E,$04,$0B,$04,$1A,$01,$0E   ;8AA509|        |      ;
                       db $01,$1C,$04,$0B,$01,$0C,$08,$08   ;8AA511|        |      ;
                       db $20,$0E,$04,$0A,$20,$06,$08,$09   ;8AA519|        |      ;
                       db $08,$07,$20,$07,$04,$07,$20,$06   ;8AA521|        |      ;
                       db $04,$05,$20,$0D,$02,$0C,$02,$08   ;8AA529|        |      ;
                       db $20,$05,$08,$0B,$01,$08,$20,$05   ;8AA531|        |      ;
                       db $04,$06,$20,$1C,$08,$09,$08,$0A   ;8AA539|        |      ;
                       db $08,$09,$08,$0E,$20,$0B,$01,$06   ;8AA541|        |      ;
                       db $20,$10,$20,$0F,$04,$01,$FF,$0B   ;8AA549|        |      ;
                       db $02,$15,$02,$0D,$02,$0E,$04,$0E   ;8AA551|        |      ;
                       db $20,$0A,$08,$17,$02,$0C,$02,$10   ;8AA559|        |      ;
                       db $20,$B4,$FF,$06,$01,$06,$01,$06   ;8AA561|        |      ;
                       db $04,$06,$04,$0C,$20,$B4,$FF,$06   ;8AA569|        |      ;
                       db $08,$0C,$20,$F0,$FF,$06,$08,$0C   ;8AA571|        |      ;
                       db $20,$F0,$FF,$06,$08,$06,$08,$0C   ;8AA579|        |      ;
                       db $20,$F0,$FF,$06,$02,$06,$04,$0C   ;8AA581|        |      ;
                       db $20,$FF,$2D,$FF,$06,$04,$0C,$20   ;8AA589|        |      ;
                       db $FF,$A5,$FF,$06,$04,$06,$04,$0C   ;8AA591|        |      ;
                       db $20,$FF,$FF,$1E,$FF,$03,$02,$0B   ;8AA599|        |      ;
                       db $02,$0B,$08,$0C,$20,$0A,$02,$0A   ;8AA5A1|        |      ;
                       db $04,$0B,$20,$0B,$08,$0B,$FF,$0B   ;8AA5A9|        |      ;
                       db $20,$B4,$FF,$14,$01,$0E,$04,$09   ;8AA5B1|        |      ;
                       db $20,$0C,$04,$08,$20,$08,$04,$07   ;8AA5B9|        |      ;
                       db $20,$09,$02,$0A,$02,$11,$08,$0A   ;8AA5C1|        |      ;
                       db $08,$0B,$08,$07,$08,$0C,$20,$08   ;8AA5C9|        |      ;
                       db $04,$0E,$20,$1F,$04,$0B,$04,$1A   ;8AA5D1|        |      ;
                       db $04,$0C,$01,$07,$01,$07,$20,$0C   ;8AA5D9|        |      ;
                       db $02,$0F,$08,$12,$20,$06,$08,$0D   ;8AA5E1|        |      ;
                       db $08,$08,$08,$0A,$20,$05,$04,$06   ;8AA5E9|        |      ;
                       db $20,$06,$04,$0A,$20,$3C,$FF,$12   ;8AA5F1|        |      ;
                       db $04,$0D,$01,$0C,$20,$0B,$02,$0A   ;8AA5F9|        |      ;
                       db $02,$08,$02,$11,$20,$B4,$FF,$1E   ;8AA601|        |      ;
                       db $01,$0A,$20,$0E,$08,$0C,$20,$FF   ;8AA609|        |      ;
                       db $0F,$FF,$3C,$FF,$0E,$01,$0D,$01   ;8AA611|        |      ;
                       db $0F,$04,$0C,$04,$0E,$20,$09,$08   ;8AA619|        |      ;
                       db $09,$08,$0A,$08,$0B,$01,$09,$20   ;8AA621|        |      ;
                       db $07,$04,$09,$20,$0A,$04,$06,$20   ;8AA629|        |      ;
                       db $0B,$04,$0D,$20,$BA,$08,$0F,$01   ;8AA631|        |      ;
                       db $12,$20,$F6,$08,$0B,$08,$09,$08   ;8AA639|        |      ;
                       db $0D,$01,$07,$20,$B4,$FF,$02,$01   ;8AA641|        |      ;
                       db $0A,$04,$0A,$04,$0A,$04,$0A,$20   ;8AA649|        |      ;
                       db $0A,$08,$0A,$20,$FF,$4B,$08,$0D   ;8AA651|        |      ;
                       db $20,$06,$04,$0A,$20,$08,$02,$0E   ;8AA659|        |      ;
                       db $08,$0B,$08,$0F,$20,$09,$04,$09   ;8AA661|        |      ;
                       db $20,$08,$04,$0C,$20,$FF,$06,$01   ;8AA669|        |      ;
                       db $0C,$01,$0C,$04,$10,$20,$25,$08   ;8AA671|        |      ;
                       db $0C,$02,$10,$20,$B4,$FF           ;8AA679|        |      ;
 
         DATA8_8AA67F:
                       db $01,$05,$04,$03,$02,$01,$03,$04   ;8AA67F|        |      ;
                       db $02,$05,$02,$05,$05,$02,$01,$04   ;8AA687|        |      ;
                       db $05,$04,$05,$03,$02,$02,$03,$01   ;8AA68F|        |      ;
                       db $04,$05,$03,$04,$03,$04,$05,$05   ;8AA697|        |      ;
                       db $02,$05,$03,$05,$02,$03,$01,$04   ;8AA69F|        |      ;
                       db $04,$02,$03,$05,$02,$01,$04,$05   ;8AA6A7|        |      ;
                       db $01,$02,$03,$04,$03,$02,$04,$01   ;8AA6AF|        |      ;
                       db $04,$05,$02,$01,$02,$03,$05,$03   ;8AA6B7|        |      ;
                       db $04,$03,$01,$02,$03,$01           ;8AA6BF|        |      ;
                       db $01                               ;8AA6C5|        |0000DE;
                       db $DE,$D5,$8A,$DE,$D5,$8A,$AB,$E8   ;8AA6C6|        |      ;
                       db $8A,$AB,$E8,$8A,$7D,$D5,$8A,$86   ;8AA6CE|        |      ;
                       db $D5,$8A,$8F,$D5,$8A,$98,$D5,$8A   ;8AA6D6|        |      ;
 
         DATA8_8AA6DE:
                       db $A1                               ;8AA6DE|        |      ;
 
         DATA8_8AA6DF:
                       db $A2,$8A,$A1,$A3,$8A,$50,$A5,$8A   ;8AA6DF|        |      ;
                       db $9E,$A5,$8A                       ;8AA6E7|        |      ;
 
         DATA8_8AA6EA:
                       db $B5,$BA,$BF,$C2                   ;8AA6EA|        |      ;
 
       CODE_FL_8AA6EE:
                       PHP                                  ;8AA6EE|08      |      ;
                       REP #$30                             ;8AA6EF|C230    |      ;
                       PHB                                  ;8AA6F1|8B      |      ;
                       PEA.W $7E00                          ;8AA6F2|F4007E  |897E00;
                       PLB                                  ;8AA6F5|AB      |      ;
                       PLB                                  ;8AA6F6|AB      |      ;
                       LDY.W #$D224                         ;8AA6F7|A024D2  |      ;
                       JSL.L CODE_FL_849406                 ;8AA6FA|22069484|849406;
                       BCS +                                ;8AA6FE|B000    |8AA700;
 
                     + PHK                                  ;8AA700|4B      |      ;
                       PLB                                  ;8AA701|AB      |      ;
                       JSL.L CODE_FL_8AA728                 ;8AA702|2228A78A|8AA728;
                       JSL.L CODE_FL_8AA9E9                 ;8AA706|22E9A98A|8AA9E9;
                       JSL.L CODE_FL_8AAD7A                 ;8AA70A|227AAD8A|8AAD7A;
                       JSL.L CODE_FL_8AA864                 ;8AA70E|2264A88A|8AA864;
                       PLB                                  ;8AA712|AB      |      ;
                       PLP                                  ;8AA713|28      |      ;
                       RTL                                  ;8AA714|6B      |      ;
 
       CODE_FL_8AA715:
                       LDA.L $7ED1E0                        ;8AA715|AFE0D17E|7ED1E0;
                       ORA.W #$4000                         ;8AA719|090040  |      ;
                       AND.W #$DFFF                         ;8AA71C|29FFDF  |      ;
                       STA.L $7ED1E0                        ;8AA71F|8FE0D17E|7ED1E0;
                       JSL.L CODE_FL_8BF135                 ;8AA723|2235F18B|8BF135;
                       RTL                                  ;8AA727|6B      |      ;
 
       CODE_FL_8AA728:
                       LDA.L $7ED1E0                        ;8AA728|AFE0D17E|7ED1E0;
                       BIT.W #$4000                         ;8AA72C|890040  |      ;
                       BNE +                                ;8AA72F|D03D    |8AA76E;
                       LDA.L $0001B6                        ;8AA731|AFB60100|0001B6;
                       AND.W #$00FF                         ;8AA735|29FF00  |      ;
                       CMP.W #$000F                         ;8AA738|C90F00  |      ;
                       BNE CODE_8AA76D                      ;8AA73B|D030    |8AA76D;
                       LDA.L VS_Stage                       ;8AA73D|AFE2D17E|7ED1E2;
                       ASL A                                ;8AA741|0A      |      ;
                       TAX                                  ;8AA742|AA      |      ;
                       LDA.L $0000B7                        ;8AA743|AFB70000|0000B7;
                       ORA.L $0000B9                        ;8AA747|0FB90000|0000B9;
                       AND.L DATA8_8AA799,X                 ;8AA74B|3F99A78A|8AA799;
                       BEQ CODE_8AA76D                      ;8AA74F|F01C    |8AA76D;
                       JSL.L CODE_FL_8AA715                 ;8AA751|2215A78A|8AA715;
                       LDA.L VS_Stage                       ;8AA755|AFE2D17E|7ED1E2;
                       CMP.W #$0004                         ;8AA759|C90400  |      ;
                       BCC ++                               ;8AA75C|9004    |8AA762;
                       JSL.L CODE_FL_8BF151                 ;8AA75E|2251F18B|8BF151;
 
                    ++ LDA.L $7ED1E0                        ;8AA762|AFE0D17E|7ED1E0;
                       ORA.W #$2000                         ;8AA766|090020  |      ;
                       STA.L $7ED1E0                        ;8AA769|8FE0D17E|7ED1E0;
 
          CODE_8AA76D:
                       RTL                                  ;8AA76D|6B      |      ;
 
                     + SEP #$20                             ;8AA76E|E220    |      ;
                       LDA.W $01B6                          ;8AA770|ADB601  |8A01B6;
                       AND.B #$0F                           ;8AA773|290F    |      ;
                       BNE +                                ;8AA775|D011    |8AA788;
                       REP #$20                             ;8AA777|C220    |      ;
                       JSL.L BlankScreen                    ;8AA779|22F79C80|809CF7;
                       LDA.L VS_Stage                       ;8AA77D|AFE2D17E|7ED1E2;
                       ASL A                                ;8AA781|0A      |      ;
                       TAX                                  ;8AA782|AA      |      ;
                       JSR.W (PTR16_8AA7A9,X)               ;8AA783|FCA9A7  |8AA7A9;
                       BRA CODE_8AA76D                      ;8AA786|80E5    |8AA76D;
 
                     + SEP #$20                             ;8AA788|E220    |      ;
                       LDA.L $0001B6                        ;8AA78A|AFB60100|0001B6;
                       DEC A                                ;8AA78E|3A      |      ;
                       AND.B #$0F                           ;8AA78F|290F    |      ;
                       STA.L $0001B6                        ;8AA791|8FB60100|0001B6;
                       REP #$20                             ;8AA795|C220    |      ;
                       BRA CODE_8AA76D                      ;8AA797|80D4    |8AA76D;
 
         DATA8_8AA799:
                       db $F0,$FF,$F0,$FF,$F0,$FF,$F0,$FF   ;8AA799|        |      ;
                       db $00,$90,$00,$90,$00,$90,$00,$90   ;8AA7A1|        |      ;
         PTR16_8AA7A9:
                       dw CODE_8AA7BE                       ;8AA7A9|        |8AA7BE;
                       dw CODE_8AA7BE                       ;8AA7AB|        |8AA7BE;
                       dw CODE_8AA7BE                       ;8AA7AD|        |8AA7BE;
                       dw CODE_8AA7BE                       ;8AA7AF|        |8AA7BE;
                       dw CODE_8AA7CC                       ;8AA7B1|        |8AA7CC;
                       dw CODE_8AA7CC                       ;8AA7B3|        |8AA7CC;
                       dw CODE_8AA7CC                       ;8AA7B5|        |8AA7CC;
                       dw CODE_8AA7CC                       ;8AA7B7|        |8AA7CC;
 
                     - JSL.L CODE_FL_80ADCB                 ;8AA7B9|22CBAD80|80ADCB;
                       RTS                                  ;8AA7BD|60      |      ;
 
          CODE_8AA7BE:
                       LDA.L $7ED1E0                        ;8AA7BE|AFE0D17E|7ED1E0;
                       BIT.W #$2000                         ;8AA7C2|890020  |      ;
                       BNE -                                ;8AA7C5|D0F2    |8AA7B9;
                       JSL.L CODE_FL_80ADDD                 ;8AA7C7|22DDAD80|80ADDD;
                       RTS                                  ;8AA7CB|60      |      ;
 
          CODE_8AA7CC:
                       JSL.L CODE_FL_83BDE7                 ;8AA7CC|22E7BD83|83BDE7;
                       RTS                                  ;8AA7D0|60      |      ;
 
       CODE_FL_8AA7D1:
                       JSL.L InitVS_ClearMoreRAM            ;8AA7D1|22F1948B|8B94F1;
                       JSL.L CODE_FL_8AA7DE                 ;8AA7D5|22DEA78A|8AA7DE;
                       JSL.L CODE_FL_8AA943                 ;8AA7D9|2243A98A|8AA943;
                       RTL                                  ;8AA7DD|6B      |      ;
 
       CODE_FL_8AA7DE:
                       PHP                                  ;8AA7DE|08      |      ;
                       REP #$30                             ;8AA7DF|C230    |      ;
                       PHB                                  ;8AA7E1|8B      |      ;
                       PEA.W $7E00                          ;8AA7E2|F4007E  |897E00;
                       PLB                                  ;8AA7E5|AB      |      ;
                       PLB                                  ;8AA7E6|AB      |      ;
                       LDY.W #$D224                         ;8AA7E7|A024D2  |      ;
                       JSL.L CODE_FL_84AD73                 ;8AA7EA|2273AD84|84AD73;
                       LDA.L $7E9341                        ;8AA7EE|AF41937E|7E9341;
                       JSL.L CODE_FL_84AE27                 ;8AA7F2|2227AE84|84AE27;
                       db $C6,$A6,$8A                       ;8AA7F6|        |      ;
                       JSL.L CODE_FL_8493FF                 ;8AA7F9|22FF9384|8493FF;
                       JSL.L CODE_FL_84ADF2                 ;8AA7FD|22F2AD84|84ADF2;
                       db $D1,$D5,$8A                       ;8AA801|        |      ;
                       LDA.L $7ED1E0                        ;8AA804|AFE0D17E|7ED1E0;
                       BIT.W #$8000                         ;8AA808|890080  |      ;
                       BEQ +                                ;8AA80B|F007    |8AA814;
                       JSL.L CODE_FL_84ADF2                 ;8AA80D|22F2AD84|84ADF2;
                       db $D4,$D5,$8A                       ;8AA811|        |      ;
 
                     + JSL.L CODE_FL_8493FF                 ;8AA814|22FF9384|8493FF;
                       LDA.L $7E9341                        ;8AA818|AF41937E|7E9341;
                       JSL.L CODE_FL_84AE27                 ;8AA81C|2227AE84|84AE27;
                       db $D2,$A6,$8A                       ;8AA820|        |      ;
                       PLB                                  ;8AA823|AB      |      ;
                       PLP                                  ;8AA824|28      |      ;
                       RTL                                  ;8AA825|6B      |      ;
                       LDA.L $0000A9                        ;8AA826|AFA90000|0000A9;
                       AND.W #$0008                         ;8AA82A|290800  |      ;
                       BEQ +                                ;8AA82D|F021    |8AA850;
                       LDA.W #$3CE0                         ;8AA82F|A9E03C  |      ;
                       STA.B $D3                            ;8AA832|85D3    |0000D3;
                       LDA.W #$005D                         ;8AA834|A95D00  |      ;
                       STA.B $D1                            ;8AA837|85D1    |0000D1;
                       LDA.W #$00B0                         ;8AA839|A9B000  |      ;
                       STA.B $CF                            ;8AA83C|85CF    |0000CF;
                       LDA.L $7E9341                        ;8AA83E|AF41937E|7E9341;
                       CMP.W #$0002                         ;8AA842|C90200  |      ;
                       BCC ++                               ;8AA845|9005    |8AA84C;
                       LDA.W #$00C4                         ;8AA847|A9C400  |      ;
                       STA.B $CF                            ;8AA84A|85CF    |0000CF;
 
                    ++ JSL.L CODE_FL_85BB73                 ;8AA84C|2273BB85|85BB73;
 
                     + SEC                                  ;8AA850|38      |      ;
                       RTL                                  ;8AA851|6B      |      ;
                       LDA.L $7ED2D4                        ;8AA852|AFD4D27E|7ED2D4;
                       BNE +                                ;8AA856|D002    |8AA85A;
                       CLC                                  ;8AA858|18      |      ;
                       RTL                                  ;8AA859|6B      |      ;
 
                     + SEC                                  ;8AA85A|38      |      ;
                       RTL                                  ;8AA85B|6B      |      ;
                       LDA.W #$0001                         ;8AA85C|A90100  |      ;
                       STA.L $7ED2D4                        ;8AA85F|8FD4D27E|7ED2D4;
                       RTL                                  ;8AA863|6B      |      ;
 
       CODE_FL_8AA864:
                       PHP                                  ;8AA864|08      |      ;
                       REP #$30                             ;8AA865|C230    |      ;
                       LDA.W #$0000                         ;8AA867|A90000  |      ;
                       STA.L $0000B3                        ;8AA86A|8FB30000|0000B3;
                       STA.L $0000B7                        ;8AA86E|8FB70000|0000B7;
                       STA.L $0000BB                        ;8AA872|8FBB0000|0000BB;
                       STA.L $0000B5                        ;8AA876|8FB50000|0000B5;
                       STA.L $0000B9                        ;8AA87A|8FB90000|0000B9;
                       STA.L $0000BD                        ;8AA87E|8FBD0000|0000BD;
                       LDA.L $7ED2D4                        ;8AA882|AFD4D27E|7ED2D4;
                       BNE +                                ;8AA886|D003    |8AA88B;
                       JMP.W CODE_JP_8AA941                 ;8AA888|4C41A9  |8AA941;
 
                     + LDA.L $7ED2D0                        ;8AA88B|AFD0D27E|7ED2D0;
                       BEQ +                                ;8AA88F|F003    |8AA894;
                       JMP.W CODE_JP_8AA938                 ;8AA891|4C38A9  |8AA938;
 
                     + LDA.L $7ED2D2                        ;8AA894|AFD2D27E|7ED2D2;
                       CMP.W #$00FF                         ;8AA898|C9FF00  |      ;
                       BNE +                                ;8AA89B|D00E    |8AA8AB;
                       LDA.W #$0000                         ;8AA89D|A90000  |      ;
                       STA.L $7ED2D4                        ;8AA8A0|8FD4D27E|7ED2D4;
                       STA.L $7ED2D2                        ;8AA8A4|8FD2D27E|7ED2D2;
                       JMP.W CODE_JP_8AA941                 ;8AA8A8|4C41A9  |8AA941;
 
                     + LDA.L $7ED2D2                        ;8AA8AB|AFD2D27E|7ED2D2;
                       STA.L $0000B3                        ;8AA8AF|8FB30000|0000B3;
                       STA.L $0000B7                        ;8AA8B3|8FB70000|0000B7;
                       STA.L $0000BB                        ;8AA8B7|8FBB0000|0000BB;
                       LDA.L $7ED2CE                        ;8AA8BB|AFCED27E|7ED2CE;
                       STA.B $28                            ;8AA8BF|8528    |000028;
                       LDA.L $7ED2CD                        ;8AA8C1|AFCDD27E|7ED2CD;
                       STA.B $27                            ;8AA8C5|8527    |000027;
                       LDA.W #$0000                         ;8AA8C7|A90000  |      ;
                       STA.L $7ED2D0                        ;8AA8CA|8FD0D27E|7ED2D0;
 
                     - LDA.B [$27]                          ;8AA8CE|A727    |000027;
                       AND.W #$00FF                         ;8AA8D0|29FF00  |      ;
                       CMP.W #$00FF                         ;8AA8D3|C9FF00  |      ;
                       BNE +                                ;8AA8D6|D00D    |8AA8E5;
                       CLC                                  ;8AA8D8|18      |      ;
                       ADC.L $7ED2D0                        ;8AA8D9|6FD0D27E|7ED2D0;
                       STA.L $7ED2D0                        ;8AA8DD|8FD0D27E|7ED2D0;
                       INC.B $27                            ;8AA8E1|E627    |000027;
                       BRA -                                ;8AA8E3|80E9    |8AA8CE;
 
                     + CLC                                  ;8AA8E5|18      |      ;
                       ADC.L $7ED2D0                        ;8AA8E6|6FD0D27E|7ED2D0;
                       STA.L $7ED2D0                        ;8AA8EA|8FD0D27E|7ED2D0;
                       INC.B $27                            ;8AA8EE|E627    |000027;
                       LDA.B [$27]                          ;8AA8F0|A727    |000027;
                       AND.W #$00FF                         ;8AA8F2|29FF00  |      ;
                       CMP.W #$00FF                         ;8AA8F5|C9FF00  |      ;
                       BNE +                                ;8AA8F8|D006    |8AA900;
                       STA.L $7ED2D2                        ;8AA8FA|8FD2D27E|7ED2D2;
                       BRA ++                               ;8AA8FE|802F    |8AA92F;
 
                     + LDA.W #$0000                         ;8AA900|A90000  |      ;
                       STA.L $7ED2D2                        ;8AA903|8FD2D27E|7ED2D2;
                       LDX.W #$0000                         ;8AA907|A20000  |      ;
 
                     - LDA.L DATA8_8AAE1A,X                 ;8AA90A|BF1AAE8A|8AAE1A;
                       CMP.W #$FFFF                         ;8AA90E|C9FFFF  |      ;
                       BEQ ++                               ;8AA911|F01C    |8AA92F;
                       LDA.B [$27]                          ;8AA913|A727    |000027;
                       AND.L DATA8_8AAE1E,X                 ;8AA915|3F1EAE8A|8AAE1E;
                       BEQ +                                ;8AA919|F00C    |8AA927;
                       LDA.L DATA8_8AAE1C,X                 ;8AA91B|BF1CAE8A|8AAE1C;
                       ORA.L $7ED2D2                        ;8AA91F|0FD2D27E|7ED2D2;
                       STA.L $7ED2D2                        ;8AA923|8FD2D27E|7ED2D2;
 
                     + TXA                                  ;8AA927|8A      |      ;
                       CLC                                  ;8AA928|18      |      ;
                       ADC.W #$0006                         ;8AA929|690600  |      ;
                       TAX                                  ;8AA92C|AA      |      ;
                       BRA -                                ;8AA92D|80DB    |8AA90A;
 
                    ++ LDA.L $000027                        ;8AA92F|AF270000|000027;
                       INC A                                ;8AA933|1A      |      ;
                       STA.L $7ED2CD                        ;8AA934|8FCDD27E|7ED2CD;
 
       CODE_JP_8AA938:
                       LDA.L $7ED2D0                        ;8AA938|AFD0D27E|7ED2D0;
                       DEC A                                ;8AA93C|3A      |      ;
                       STA.L $7ED2D0                        ;8AA93D|8FD0D27E|7ED2D0;
 
       CODE_JP_8AA941:
                       PLP                                  ;8AA941|28      |      ;
                       RTL                                  ;8AA942|6B      |      ;
 
       CODE_FL_8AA943:
                       PHP                                  ;8AA943|08      |      ;
                       REP #$30                             ;8AA944|C230    |      ;
                       LDA.L $7E9341                        ;8AA946|AF41937E|7E9341;
                       ASL A                                ;8AA94A|0A      |      ;
                       CLC                                  ;8AA94B|18      |      ;
                       ADC.L $7E9341                        ;8AA94C|6F41937E|7E9341;
                       TAX                                  ;8AA950|AA      |      ;
                       LDA.L DATA8_8AA6DF,X                 ;8AA951|BFDFA68A|8AA6DF;
                       STA.L $7ED2CE                        ;8AA955|8FCED27E|7ED2CE;
                       LDA.L DATA8_8AA6DE,X                 ;8AA959|BFDEA68A|8AA6DE;
                       STA.L $7ED2CD                        ;8AA95D|8FCDD27E|7ED2CD;
                       PLP                                  ;8AA961|28      |      ;
                       RTL                                  ;8AA962|6B      |      ;
                       LDX.W #$0000                         ;8AA963|A20000  |      ;
                       JMP.W CODE_JP_8AA981                 ;8AA966|4C81A9  |8AA981;
                       LDX.W #$0004                         ;8AA969|A20400  |      ;
                       JMP.W CODE_JP_8AA981                 ;8AA96C|4C81A9  |8AA981;
                       LDX.W #$0008                         ;8AA96F|A20800  |      ;
                       JMP.W CODE_JP_8AA981                 ;8AA972|4C81A9  |8AA981;
 
         DATA8_8AA975:
                       db $00,$08                           ;8AA975|        |      ;
 
         DATA8_8AA977:
                       db $FE,$31,$00,$0C,$FE,$29,$00,$18   ;8AA977|        |      ;
                       db $FE,$31                           ;8AA97F|        |      ;
 
       CODE_JP_8AA981:
                       LDA.W #$0078                         ;8AA981|A97800  |      ;
                       STA.L $7ED2E0                        ;8AA984|8FE0D27E|7ED2E0;
                       LDA.W #$0000                         ;8AA988|A90000  |      ;
                       STA.L $7ED2E2                        ;8AA98B|8FE2D27E|7ED2E2;
                       LDA.L DATA8_8AA975,X                 ;8AA98F|BF75A98A|8AA975;
                       STA.L $7ED2DC                        ;8AA993|8FDCD27E|7ED2DC;
                       LDA.L DATA8_8AA977,X                 ;8AA997|BF77A98A|8AA977;
                       STA.L $7ED2DE                        ;8AA99B|8FDED27E|7ED2DE;
                       LDA.W $004F,Y                        ;8AA99F|B94F00  |7E004F;
                       CLC                                  ;8AA9A2|18      |      ;
                       ADC.W #$0090                         ;8AA9A3|699000  |      ;
                       AND.W #$01FF                         ;8AA9A6|29FF01  |      ;
                       ASL A                                ;8AA9A9|0A      |      ;
                       ASL A                                ;8AA9AA|0A      |      ;
                       ASL A                                ;8AA9AB|0A      |      ;
                       ASL A                                ;8AA9AC|0A      |      ;
                       ASL A                                ;8AA9AD|0A      |      ;
                       ASL A                                ;8AA9AE|0A      |      ;
                       STA.L $7ED2D8                        ;8AA9AF|8FD8D27E|7ED2D8;
                       LDA.W $0051,Y                        ;8AA9B3|B95100  |7E0051;
                       CLC                                  ;8AA9B6|18      |      ;
                       ADC.W #$FEA0                         ;8AA9B7|69A0FE  |      ;
                       AND.W #$01FF                         ;8AA9BA|29FF01  |      ;
                       ASL A                                ;8AA9BD|0A      |      ;
                       ASL A                                ;8AA9BE|0A      |      ;
                       ASL A                                ;8AA9BF|0A      |      ;
                       ASL A                                ;8AA9C0|0A      |      ;
                       ASL A                                ;8AA9C1|0A      |      ;
                       ASL A                                ;8AA9C2|0A      |      ;
                       STA.L $7ED2DA                        ;8AA9C3|8FDAD27E|7ED2DA;
                       RTL                                  ;8AA9C7|6B      |      ;
                       LDA.W #$0000                         ;8AA9C8|A90000  |      ;
                       STA.L $7ED2E0                        ;8AA9CB|8FE0D27E|7ED2E0;
                       CLC                                  ;8AA9CF|18      |      ;
                       RTL                                  ;8AA9D0|6B      |      ;
                       LDA.L $7ED2D8                        ;8AA9D1|AFD8D27E|7ED2D8;
                       CMP.L $7ED2DC                        ;8AA9D5|CFDCD27E|7ED2DC;
                       BNE +                                ;8AA9D9|D00C    |8AA9E7;
                       LDA.L $7ED2DA                        ;8AA9DB|AFDAD27E|7ED2DA;
                       CMP.L $7ED2DE                        ;8AA9DF|CFDED27E|7ED2DE;
                       BNE +                                ;8AA9E3|D002    |8AA9E7;
                       CLC                                  ;8AA9E5|18      |      ;
                       RTL                                  ;8AA9E6|6B      |      ;
 
                     + SEC                                  ;8AA9E7|38      |      ;
                       RTL                                  ;8AA9E8|6B      |      ;
 
       CODE_FL_8AA9E9:
                       PHB                                  ;8AA9E9|8B      |      ;
                       PHK                                  ;8AA9EA|4B      |      ;
                       PLB                                  ;8AA9EB|AB      |      ;
                       LDA.L $7ED2E0                        ;8AA9EC|AFE0D27E|7ED2E0;
                       BNE +                                ;8AA9F0|D003    |8AA9F5;
                       JMP.W CODE_JP_8AAB62                 ;8AA9F2|4C62AB  |8AAB62;
 
                     + LDA.L $7ED2D8                        ;8AA9F5|AFD8D27E|7ED2D8;
                       SEC                                  ;8AA9F9|38      |      ;
                       SBC.L $7ED2DC                        ;8AA9FA|EFDCD27E|7ED2DC;
                       CMP.W #$0240                         ;8AA9FE|C94002  |      ;
                       BPL +                                ;8AAA01|102B    |8AAA2E;
                       CMP.W #$FE00                         ;8AAA03|C900FE  |      ;
                       BMI +                                ;8AAA06|3026    |8AAA2E;
                       LDA.L $7ED2DA                        ;8AAA08|AFDAD27E|7ED2DA;
                       SEC                                  ;8AAA0C|38      |      ;
                       SBC.L $7ED2DE                        ;8AAA0D|EFDED27E|7ED2DE;
                       CMP.W #$0240                         ;8AAA11|C94002  |      ;
                       BPL +                                ;8AAA14|1018    |8AAA2E;
                       CMP.W #$FE00                         ;8AAA16|C900FE  |      ;
                       BMI +                                ;8AAA19|3013    |8AAA2E;
                       LDA.L $7ED2DC                        ;8AAA1B|AFDCD27E|7ED2DC;
                       STA.L $7ED2D8                        ;8AAA1F|8FD8D27E|7ED2D8;
                       LDA.L $7ED2DE                        ;8AAA23|AFDED27E|7ED2DE;
                       STA.L $7ED2DA                        ;8AAA27|8FDAD27E|7ED2DA;
                       JMP.W CODE_JP_8AAAE0                 ;8AAA2B|4CE0AA  |8AAAE0;
 
                     + LDA.L $7ED2D8                        ;8AAA2E|AFD8D27E|7ED2D8;
                       BPL +                                ;8AAA32|100E    |8AAA42;
                       XBA                                  ;8AAA34|EB      |      ;
                       ASL A                                ;8AAA35|0A      |      ;
                       ADC.W #$0000                         ;8AAA36|690000  |      ;
                       ASL A                                ;8AAA39|0A      |      ;
                       ADC.W #$0000                         ;8AAA3A|690000  |      ;
                       ORA.W #$FC00                         ;8AAA3D|0900FC  |      ;
                       BRA ++                               ;8AAA40|800C    |8AAA4E;
 
 
                     + XBA                                  ;8AAA42|EB      |      ;
                       ASL A                                ;8AAA43|0A      |      ;
                       ADC.W #$0000                         ;8AAA44|690000  |      ;
                       ASL A                                ;8AAA47|0A      |      ;
                       ADC.W #$0000                         ;8AAA48|690000  |      ;
                       AND.W #$03FF                         ;8AAA4B|29FF03  |      ;
 
                    ++ STA.B $00                            ;8AAA4E|8500    |000000;
                       LDA.L $7ED2DA                        ;8AAA50|AFDAD27E|7ED2DA;
                       BPL +                                ;8AAA54|100E    |8AAA64;
                       XBA                                  ;8AAA56|EB      |      ;
                       ASL A                                ;8AAA57|0A      |      ;
                       ADC.W #$0000                         ;8AAA58|690000  |      ;
                       ASL A                                ;8AAA5B|0A      |      ;
                       ADC.W #$0000                         ;8AAA5C|690000  |      ;
                       ORA.W #$FC00                         ;8AAA5F|0900FC  |      ;
                       BRA ++                               ;8AAA62|800C    |8AAA70;
 
 
                     + XBA                                  ;8AAA64|EB      |      ;
                       ASL A                                ;8AAA65|0A      |      ;
                       ADC.W #$0000                         ;8AAA66|690000  |      ;
                       ASL A                                ;8AAA69|0A      |      ;
                       ADC.W #$0000                         ;8AAA6A|690000  |      ;
                       AND.W #$03FF                         ;8AAA6D|29FF03  |      ;
 
                    ++ STA.B $02                            ;8AAA70|8502    |000002;
                       LDA.L $7ED2DC                        ;8AAA72|AFDCD27E|7ED2DC;
                       BPL +                                ;8AAA76|100E    |8AAA86;
                       XBA                                  ;8AAA78|EB      |      ;
                       ASL A                                ;8AAA79|0A      |      ;
                       ADC.W #$0000                         ;8AAA7A|690000  |      ;
                       ASL A                                ;8AAA7D|0A      |      ;
                       ADC.W #$0000                         ;8AAA7E|690000  |      ;
                       ORA.W #$FC00                         ;8AAA81|0900FC  |      ;
                       BRA ++                               ;8AAA84|800C    |8AAA92;
 
 
                     + XBA                                  ;8AAA86|EB      |      ;
                       ASL A                                ;8AAA87|0A      |      ;
                       ADC.W #$0000                         ;8AAA88|690000  |      ;
                       ASL A                                ;8AAA8B|0A      |      ;
                       ADC.W #$0000                         ;8AAA8C|690000  |      ;
                       AND.W #$03FF                         ;8AAA8F|29FF03  |      ;
 
                    ++ STA.B $04                            ;8AAA92|8504    |000004;
                       LDA.L $7ED2DE                        ;8AAA94|AFDED27E|7ED2DE;
                       BPL +                                ;8AAA98|100E    |8AAAA8;
                       XBA                                  ;8AAA9A|EB      |      ;
                       ASL A                                ;8AAA9B|0A      |      ;
                       ADC.W #$0000                         ;8AAA9C|690000  |      ;
                       ASL A                                ;8AAA9F|0A      |      ;
                       ADC.W #$0000                         ;8AAAA0|690000  |      ;
                       ORA.W #$FC00                         ;8AAAA3|0900FC  |      ;
                       BRA ++                               ;8AAAA6|800C    |8AAAB4;
 
 
                     + XBA                                  ;8AAAA8|EB      |      ;
                       ASL A                                ;8AAAA9|0A      |      ;
                       ADC.W #$0000                         ;8AAAAA|690000  |      ;
                       ASL A                                ;8AAAAD|0A      |      ;
                       ADC.W #$0000                         ;8AAAAE|690000  |      ;
                       AND.W #$03FF                         ;8AAAB1|29FF03  |      ;
 
                    ++ STA.B $06                            ;8AAAB4|8506    |000006;
                       JSL.L CODE_FL_89BE42                 ;8AAAB6|2242BE89|89BE42;
                       ASL A                                ;8AAABA|0A      |      ;
                       ASL A                                ;8AAABB|0A      |      ;
                       STA.B $00                            ;8AAABC|8500    |000000;
                       LDA.L DATA8_89C2EA                   ;8AAABE|AFEAC289|89C2EA;
                       CLC                                  ;8AAAC2|18      |      ;
                       ADC.B $00                            ;8AAAC3|6500    |000000;
                       TAX                                  ;8AAAC5|AA      |      ;
                       LDA.L DATA8_89C2E2,X                 ;8AAAC6|BFE2C289|89C2E2;
                       CLC                                  ;8AAACA|18      |      ;
                       ADC.L $7ED2D8                        ;8AAACB|6FD8D27E|7ED2D8;
                       STA.L $7ED2D8                        ;8AAACF|8FD8D27E|7ED2D8;
                       LDA.L DATA8_89C2E4,X                 ;8AAAD3|BFE4C289|89C2E4;
                       CLC                                  ;8AAAD7|18      |      ;
                       ADC.L $7ED2DA                        ;8AAAD8|6FDAD27E|7ED2DA;
                       STA.L $7ED2DA                        ;8AAADC|8FDAD27E|7ED2DA;
 
       CODE_JP_8AAAE0:
                       LDA.L $7ED2E2                        ;8AAAE0|AFE2D27E|7ED2E2;
                       CMP.W #$0019                         ;8AAAE4|C91900  |      ;
                       BCS +                                ;8AAAE7|B04D    |8AAB36;
                       LDA.L $7ED2D8                        ;8AAAE9|AFD8D27E|7ED2D8;
                       LSR A                                ;8AAAED|4A      |      ;
                       LSR A                                ;8AAAEE|4A      |      ;
                       LSR A                                ;8AAAEF|4A      |      ;
                       LSR A                                ;8AAAF0|4A      |      ;
                       LSR A                                ;8AAAF1|4A      |      ;
                       LSR A                                ;8AAAF2|4A      |      ;
                       STA.L $0000CF                        ;8AAAF3|8FCF0000|0000CF;
                       LDA.L $7ED2DA                        ;8AAAF7|AFDAD27E|7ED2DA;
                       LSR A                                ;8AAAFB|4A      |      ;
                       LSR A                                ;8AAAFC|4A      |      ;
                       LSR A                                ;8AAAFD|4A      |      ;
                       LSR A                                ;8AAAFE|4A      |      ;
                       LSR A                                ;8AAAFF|4A      |      ;
                       LSR A                                ;8AAB00|4A      |      ;
                       STA.L $0000D1                        ;8AAB01|8FD10000|0000D1;
                       LDA.W #$8100                         ;8AAB05|A90081  |      ;
                       STA.B $D6                            ;8AAB08|85D6    |0000D6;
                       LDA.W #$8000                         ;8AAB0A|A90080  |      ;
                       STA.B $D5                            ;8AAB0D|85D5    |0000D5;
                       LDA.W #$032C                         ;8AAB0F|A92C03  |      ;
                       STA.L $0000D3                        ;8AAB12|8FD30000|0000D3;
                       LDA.W #$F1FF                         ;8AAB16|A9FFF1  |      ;
                       STA.L $0000D8                        ;8AAB19|8FD80000|0000D8;
                       LDA.W #$0200                         ;8AAB1D|A90002  |      ;
                       STA.L $0000DA                        ;8AAB20|8FDA0000|0000DA;
                       LDA.W #$0000                         ;8AAB24|A90000  |      ;
                       STA.L $0000DC                        ;8AAB27|8FDC0000|0000DC;
                       LDA.W #$4000                         ;8AAB2B|A90040  |      ;
                       STA.L $0000DE                        ;8AAB2E|8FDE0000|0000DE;
                       JSL.L CODE_FL_80BCFF                 ;8AAB32|22FFBC80|80BCFF;
 
                     + LDA.L $7ED2D8                        ;8AAB36|AFD8D27E|7ED2D8;
                       CMP.L $7ED2DC                        ;8AAB3A|CFDCD27E|7ED2DC;
                       BNE CODE_JP_8AAB62                   ;8AAB3E|D022    |8AAB62;
                       LDA.L $7ED2DA                        ;8AAB40|AFDAD27E|7ED2DA;
                       CMP.L $7ED2DE                        ;8AAB44|CFDED27E|7ED2DE;
                       BNE CODE_JP_8AAB62                   ;8AAB48|D018    |8AAB62;
                       LDA.L $7ED2E2                        ;8AAB4A|AFE2D27E|7ED2E2;
                       CMP.W #$0000                         ;8AAB4E|C90000  |      ;
                       BMI +                                ;8AAB51|3005    |8AAB58;
                       CMP.W #$001E                         ;8AAB53|C91E00  |      ;
                       BMI ++                               ;8AAB56|3005    |8AAB5D;
 
                     + LDA.W #$0000                         ;8AAB58|A90000  |      ;
                       BRA +                                ;8AAB5B|8001    |8AAB5E;
 
                    ++ INC A                                ;8AAB5D|1A      |      ;
 
                     + STA.L $7ED2E2                        ;8AAB5E|8FE2D27E|7ED2E2;
 
       CODE_JP_8AAB62:
                       PLB                                  ;8AAB62|AB      |      ;
                       RTL                                  ;8AAB63|6B      |      ;
 
         DATA8_8AAB64:
                       db $00,$4A                           ;8AAB64|        |      ;
 
         DATA8_8AAB66:
                       db $C0,$2C                           ;8AAB66|        |      ;
 
         DATA8_8AAB68:
                       db $80,$33                           ;8AAB68|        |      ;
 
         DATA8_8AAB6A:
                       db $C0,$32,$00,$4A,$C0,$2C,$00,$31   ;8AAB6A|        |      ;
                       db $C0,$32,$00,$31,$C0,$32,$00,$1C   ;8AAB72|        |      ;
                       db $C0,$1E,$00,$1C,$C0,$1E,$00,$31   ;8AAB7A|        |      ;
                       db $C0,$32                           ;8AAB82|        |      ;
 
       CODE_JP_8AAB84:
                       LDA.L DATA8_8AAB64,X                 ;8AAB84|BF64AB8A|8AAB64;
                       STA.L $7ED2E4                        ;8AAB88|8FE4D27E|7ED2E4;
                       LDA.L DATA8_8AAB66,X                 ;8AAB8C|BF66AB8A|8AAB66;
                       STA.L $7ED2E6                        ;8AAB90|8FE6D27E|7ED2E6;
                       LDA.L DATA8_8AAB68,X                 ;8AAB94|BF68AB8A|8AAB68;
                       STA.L $7ED2E8                        ;8AAB98|8FE8D27E|7ED2E8;
                       LDA.L DATA8_8AAB6A,X                 ;8AAB9C|BF6AAB8A|8AAB6A;
                       STA.L $7ED2EA                        ;8AABA0|8FEAD27E|7ED2EA;
                       LDA.W #$0001                         ;8AABA4|A90100  |      ;
                       STA.L $7E936E                        ;8AABA7|8F6E937E|7E936E;
                       RTL                                  ;8AABAB|6B      |      ;
                       LDX.W #$0000                         ;8AABAC|A20000  |      ;
                       JMP.W CODE_JP_8AAB84                 ;8AABAF|4C84AB  |8AAB84;
                       LDX.W #$0008                         ;8AABB2|A20800  |      ;
                       JMP.W CODE_JP_8AAB84                 ;8AABB5|4C84AB  |8AAB84;
                       LDX.W #$0010                         ;8AABB8|A21000  |      ;
                       JMP.W CODE_JP_8AAB84                 ;8AABBB|4C84AB  |8AAB84;
                       LDX.W #$0018                         ;8AABBE|A21800  |      ;
                       JMP.W CODE_JP_8AAB84                 ;8AABC1|4C84AB  |8AAB84;
 
       CODE_FL_8AABC4:
                       LDA.L $7ED2E4                        ;8AABC4|AFE4D27E|7ED2E4;
                       SEC                                  ;8AABC8|38      |      ;
                       SBC.L $7ED2E8                        ;8AABC9|EFE8D27E|7ED2E8;
                       CMP.W #$0240                         ;8AABCD|C94002  |      ;
                       BPL +                                ;8AABD0|102B    |8AABFD;
                       CMP.W #$FE00                         ;8AABD2|C900FE  |      ;
                       BMI +                                ;8AABD5|3026    |8AABFD;
                       LDA.L $7ED2E6                        ;8AABD7|AFE6D27E|7ED2E6;
                       SEC                                  ;8AABDB|38      |      ;
                       SBC.L $7ED2EA                        ;8AABDC|EFEAD27E|7ED2EA;
                       CMP.W #$0240                         ;8AABE0|C94002  |      ;
                       BPL +                                ;8AABE3|1018    |8AABFD;
                       CMP.W #$FE00                         ;8AABE5|C900FE  |      ;
                       BMI +                                ;8AABE8|3013    |8AABFD;
                       LDA.L $7ED2E8                        ;8AABEA|AFE8D27E|7ED2E8;
                       STA.L $7ED2E4                        ;8AABEE|8FE4D27E|7ED2E4;
                       LDA.L $7ED2EA                        ;8AABF2|AFEAD27E|7ED2EA;
                       STA.L $7ED2E6                        ;8AABF6|8FE6D27E|7ED2E6;
                       JMP.W CODE_JP_8AACAF                 ;8AABFA|4CAFAC  |8AACAF;
 
                     + LDA.L $7ED2E4                        ;8AABFD|AFE4D27E|7ED2E4;
                       BPL +                                ;8AAC01|100E    |8AAC11;
                       XBA                                  ;8AAC03|EB      |      ;
                       ASL A                                ;8AAC04|0A      |      ;
                       ADC.W #$0000                         ;8AAC05|690000  |      ;
                       ASL A                                ;8AAC08|0A      |      ;
                       ADC.W #$0000                         ;8AAC09|690000  |      ;
                       ORA.W #$FC00                         ;8AAC0C|0900FC  |      ;
                       BRA ++                               ;8AAC0F|800C    |8AAC1D;
 
 
                     + XBA                                  ;8AAC11|EB      |      ;
                       ASL A                                ;8AAC12|0A      |      ;
                       ADC.W #$0000                         ;8AAC13|690000  |      ;
                       ASL A                                ;8AAC16|0A      |      ;
                       ADC.W #$0000                         ;8AAC17|690000  |      ;
                       AND.W #$03FF                         ;8AAC1A|29FF03  |      ;
 
                    ++ STA.B $00                            ;8AAC1D|8500    |000000;
                       LDA.L $7ED2E6                        ;8AAC1F|AFE6D27E|7ED2E6;
                       BPL +                                ;8AAC23|100E    |8AAC33;
                       XBA                                  ;8AAC25|EB      |      ;
                       ASL A                                ;8AAC26|0A      |      ;
                       ADC.W #$0000                         ;8AAC27|690000  |      ;
                       ASL A                                ;8AAC2A|0A      |      ;
                       ADC.W #$0000                         ;8AAC2B|690000  |      ;
                       ORA.W #$FC00                         ;8AAC2E|0900FC  |      ;
                       BRA ++                               ;8AAC31|800C    |8AAC3F;
 
 
                     + XBA                                  ;8AAC33|EB      |      ;
                       ASL A                                ;8AAC34|0A      |      ;
                       ADC.W #$0000                         ;8AAC35|690000  |      ;
                       ASL A                                ;8AAC38|0A      |      ;
                       ADC.W #$0000                         ;8AAC39|690000  |      ;
                       AND.W #$03FF                         ;8AAC3C|29FF03  |      ;
 
                    ++ STA.B $02                            ;8AAC3F|8502    |000002;
                       LDA.L $7ED2E8                        ;8AAC41|AFE8D27E|7ED2E8;
                       BPL +                                ;8AAC45|100E    |8AAC55;
                       XBA                                  ;8AAC47|EB      |      ;
                       ASL A                                ;8AAC48|0A      |      ;
                       ADC.W #$0000                         ;8AAC49|690000  |      ;
                       ASL A                                ;8AAC4C|0A      |      ;
                       ADC.W #$0000                         ;8AAC4D|690000  |      ;
                       ORA.W #$FC00                         ;8AAC50|0900FC  |      ;
                       BRA ++                               ;8AAC53|800C    |8AAC61;
 
 
                     + XBA                                  ;8AAC55|EB      |      ;
                       ASL A                                ;8AAC56|0A      |      ;
                       ADC.W #$0000                         ;8AAC57|690000  |      ;
                       ASL A                                ;8AAC5A|0A      |      ;
                       ADC.W #$0000                         ;8AAC5B|690000  |      ;
                       AND.W #$03FF                         ;8AAC5E|29FF03  |      ;
 
                    ++ STA.B $04                            ;8AAC61|8504    |000004;
                       LDA.L $7ED2EA                        ;8AAC63|AFEAD27E|7ED2EA;
                       BPL +                                ;8AAC67|100E    |8AAC77;
                       XBA                                  ;8AAC69|EB      |      ;
                       ASL A                                ;8AAC6A|0A      |      ;
                       ADC.W #$0000                         ;8AAC6B|690000  |      ;
                       ASL A                                ;8AAC6E|0A      |      ;
                       ADC.W #$0000                         ;8AAC6F|690000  |      ;
                       ORA.W #$FC00                         ;8AAC72|0900FC  |      ;
                       BRA ++                               ;8AAC75|800C    |8AAC83;
 
 
                     + XBA                                  ;8AAC77|EB      |      ;
                       ASL A                                ;8AAC78|0A      |      ;
                       ADC.W #$0000                         ;8AAC79|690000  |      ;
                       ASL A                                ;8AAC7C|0A      |      ;
                       ADC.W #$0000                         ;8AAC7D|690000  |      ;
                       AND.W #$03FF                         ;8AAC80|29FF03  |      ;
 
                    ++ STA.B $06                            ;8AAC83|8506    |000006;
                       JSL.L CODE_FL_89BE42                 ;8AAC85|2242BE89|89BE42;
                       ASL A                                ;8AAC89|0A      |      ;
                       ASL A                                ;8AAC8A|0A      |      ;
                       STA.B $00                            ;8AAC8B|8500    |000000;
                       LDA.L DATA8_89C2E8                   ;8AAC8D|AFE8C289|89C2E8;
                       CLC                                  ;8AAC91|18      |      ;
                       ADC.B $00                            ;8AAC92|6500    |000000;
                       TAX                                  ;8AAC94|AA      |      ;
                       LDA.L DATA8_89C2E2,X                 ;8AAC95|BFE2C289|89C2E2;
                       CLC                                  ;8AAC99|18      |      ;
                       ADC.L $7ED2E4                        ;8AAC9A|6FE4D27E|7ED2E4;
                       STA.L $7ED2E4                        ;8AAC9E|8FE4D27E|7ED2E4;
                       LDA.L DATA8_89C2E4,X                 ;8AACA2|BFE4C289|89C2E4;
                       CLC                                  ;8AACA6|18      |      ;
                       ADC.L $7ED2E6                        ;8AACA7|6FE6D27E|7ED2E6;
                       STA.L $7ED2E6                        ;8AACAB|8FE6D27E|7ED2E6;
 
       CODE_JP_8AACAF:
                       LDA.L $7ED2E4                        ;8AACAF|AFE4D27E|7ED2E4;
                       LSR A                                ;8AACB3|4A      |      ;
                       LSR A                                ;8AACB4|4A      |      ;
                       LSR A                                ;8AACB5|4A      |      ;
                       LSR A                                ;8AACB6|4A      |      ;
                       LSR A                                ;8AACB7|4A      |      ;
                       LSR A                                ;8AACB8|4A      |      ;
                       STA.L $0000CF                        ;8AACB9|8FCF0000|0000CF;
                       LDA.L $7ED2E6                        ;8AACBD|AFE6D27E|7ED2E6;
                       LSR A                                ;8AACC1|4A      |      ;
                       LSR A                                ;8AACC2|4A      |      ;
                       LSR A                                ;8AACC3|4A      |      ;
                       LSR A                                ;8AACC4|4A      |      ;
                       LSR A                                ;8AACC5|4A      |      ;
                       LSR A                                ;8AACC6|4A      |      ;
                       STA.L $0000D1                        ;8AACC7|8FD10000|0000D1;
                       RTL                                  ;8AACCB|6B      |      ;
                       PHB                                  ;8AACCC|8B      |      ;
                       PHK                                  ;8AACCD|4B      |      ;
                       PLB                                  ;8AACCE|AB      |      ;
                       LDX.W #$ACD8                         ;8AACCF|A2D8AC  |      ;
                       JSL.L CODE_FL_8AAD05                 ;8AACD2|2205AD8A|8AAD05;
                       PLB                                  ;8AACD6|AB      |      ;
                       RTL                                  ;8AACD7|6B      |      ;
                       db $03,$0E,$04,$0E,$05,$0E,$FF       ;8AACD8|        |      ;
                       PHB                                  ;8AACDF|8B      |      ;
                       PHK                                  ;8AACE0|4B      |      ;
                       PLB                                  ;8AACE1|AB      |      ;
                       LDX.W #$ACEB                         ;8AACE2|A2EBAC  |      ;
                       JSL.L CODE_FL_8AAD05                 ;8AACE5|2205AD8A|8AAD05;
                       PLB                                  ;8AACE9|AB      |      ;
                       RTL                                  ;8AACEA|6B      |      ;
                       db $02,$0D,$03,$0D,$04,$0D,$FF       ;8AACEB|        |      ;
                       PHB                                  ;8AACF2|8B      |      ;
                       PHK                                  ;8AACF3|4B      |      ;
                       PLB                                  ;8AACF4|AB      |      ;
                       LDX.W #$ACFE                         ;8AACF5|A2FEAC  |      ;
                       JSL.L CODE_FL_8AAD05                 ;8AACF8|2205AD8A|8AAD05;
                       PLB                                  ;8AACFC|AB      |      ;
                       RTL                                  ;8AACFD|6B      |      ;
                       db $04,$0D,$05,$0D,$06,$0D,$FF       ;8AACFE|        |      ;
 
       CODE_FL_8AAD05:
                       LDA.W $0000,X                        ;8AAD05|BD0000  |8A0000;
                       AND.W #$00FF                         ;8AAD08|29FF00  |      ;
                       CMP.W #$00FF                         ;8AAD0B|C9FF00  |      ;
                       BEQ +                                ;8AAD0E|F018    |8AAD28;
                       PHX                                  ;8AAD10|DA      |      ;
                       LDA.W $0001,X                        ;8AAD11|BD0100  |8A0001;
                       AND.W #$00FF                         ;8AAD14|29FF00  |      ;
                       TAY                                  ;8AAD17|A8      |      ;
                       LDA.W $0000,X                        ;8AAD18|BD0000  |8A0000;
                       AND.W #$00FF                         ;8AAD1B|29FF00  |      ;
                       TAX                                  ;8AAD1E|AA      |      ;
                       JSL.L CODE_FL_8AB7C3                 ;8AAD1F|22C3B78A|8AB7C3;
                       PLX                                  ;8AAD23|FA      |      ;
                       INX                                  ;8AAD24|E8      |      ;
                       INX                                  ;8AAD25|E8      |      ;
                       BRA CODE_FL_8AAD05                   ;8AAD26|80DD    |8AAD05;
 
                     + RTL                                  ;8AAD28|6B      |      ;
                       LDA.W #$0001                         ;8AAD29|A90100  |      ;
                       STA.L $7E942E                        ;8AAD2C|8F2E947E|7E942E;
                       LDA.W #$0014                         ;8AAD30|A91400  |      ;
                       STA.L $0002B0                        ;8AAD33|8FB00200|0002B0;
                       RTL                                  ;8AAD37|6B      |      ;
                       LDA.W #$0000                         ;8AAD38|A90000  |      ;
                       STA.L $7E942E                        ;8AAD3B|8F2E947E|7E942E;
                       RTL                                  ;8AAD3F|6B      |      ;
                       LDA.W #$0001                         ;8AAD40|A90100  |      ;
                       STA.L $7E9430                        ;8AAD43|8F30947E|7E9430;
                       LDA.W #$0014                         ;8AAD47|A91400  |      ;
                       STA.L $0002B0                        ;8AAD4A|8FB00200|0002B0;
                       RTL                                  ;8AAD4E|6B      |      ;
 
                       LDA.W #$0000                         ;8AAD4F|A90000  |      ;
                       STA.L $7E9430                        ;8AAD52|8F30947E|7E9430;
                       RTL                                  ;8AAD56|6B      |      ;
 
                       LDA.W $004F,Y                        ;8AAD57|B94F00  |7E004F;
                       CLC                                  ;8AAD5A|18      |      ;
                       ADC.W #$00A8                         ;8AAD5B|69A800  |      ;
                       STA.L $7ED2EC                        ;8AAD5E|8FECD27E|7ED2EC;
                       LDA.W $0051,Y                        ;8AAD62|B95100  |7E0051;
                       CLC                                  ;8AAD65|18      |      ;
                       ADC.W #$FEA8                         ;8AAD66|69A8FE  |      ;
                       STA.L $7ED2EE                        ;8AAD69|8FEED27E|7ED2EE;
                       RTL                                  ;8AAD6D|6B      |      ;
                       LDA.W #$0000                         ;8AAD6E|A90000  |      ;
                       STA.L $7ED2EC                        ;8AAD71|8FECD27E|7ED2EC;
                       STA.L $7ED2EE                        ;8AAD75|8FEED27E|7ED2EE;
                       RTL                                  ;8AAD79|6B      |      ;
 
       CODE_FL_8AAD7A:
                       LDA.L $7ED2EC                        ;8AAD7A|AFECD27E|7ED2EC;
                       ORA.L $7ED2EE                        ;8AAD7E|0FEED27E|7ED2EE;
                       BEQ +                                ;8AAD82|F02C    |8AADB0;
                       LDA.L $0000A9                        ;8AAD84|AFA90000|0000A9;
                       LSR A                                ;8AAD88|4A      |      ;
                       LSR A                                ;8AAD89|4A      |      ;
                       AND.W #$000F                         ;8AAD8A|290F00  |      ;
                       TAX                                  ;8AAD8D|AA      |      ;
                       LDA.L DATA8_8AADB1,X                 ;8AAD8E|BFB1AD8A|8AADB1;
                       BIT.W #$0080                         ;8AAD92|898000  |      ;
                       BNE ++                               ;8AAD95|D005    |8AAD9C;
                       AND.W #$007F                         ;8AAD97|297F00  |      ;
                       BRA +++                              ;8AAD9A|8003    |8AAD9F;
 
                    ++ ORA.W #$FF80                         ;8AAD9C|0980FF  |      ;
 
                   +++ CLC                                  ;8AAD9F|18      |      ;
                       ADC.L $7ED2EE                        ;8AADA0|6FEED27E|7ED2EE;
                       STA.B $D1                            ;8AADA4|85D1    |0000D1;
                       LDA.L $7ED2EC                        ;8AADA6|AFECD27E|7ED2EC;
                       STA.B $CF                            ;8AADAA|85CF    |0000CF;
                       JSL.L CODE_FL_89D26E                 ;8AADAC|226ED289|89D26E;
 
                     + RTL                                  ;8AADB0|6B      |      ;
 
         DATA8_8AADB1:
                       db $FF,$FE,$FE,$FE,$FF,$00,$FF,$FF   ;8AADB1|        |      ;
                       db $FF,$00,$FF,$FF,$00,$00,$00,$00   ;8AADB9|        |      ;
 
       CODE_FL_8AADC1:
                       LDA.W #$0000                         ;8AADC1|A90000  |      ;
                       STA.W $042C                          ;8AADC4|8D2C04  |7E042C;
                       STA.W $0444                          ;8AADC7|8D4404  |7E0444;
                       STA.W $044C                          ;8AADCA|8D4C04  |7E044C;
                       STA.W $0454                          ;8AADCD|8D5404  |7E0454;
                       STA.W $045C                          ;8AADD0|8D5C04  |7E045C;
                       STA.W $0470                          ;8AADD3|8D7004  |7E0470;
                       RTL                                  ;8AADD6|6B      |      ;
                       JSL.L CODE_FL_8AADC1                 ;8AADD7|22C1AD8A|8AADC1;
                       LDA.W #$0001                         ;8AADDB|A90100  |      ;
                       STA.W $0470                          ;8AADDE|8D7004  |7E0470;
                       RTL                                  ;8AADE1|6B      |      ;
                       JSL.L CODE_FL_8AADC1                 ;8AADE2|22C1AD8A|8AADC1;
                       LDA.W #$0001                         ;8AADE6|A90100  |      ;
                       STA.W $045C                          ;8AADE9|8D5C04  |7E045C;
                       RTL                                  ;8AADEC|6B      |      ;
                       JSL.L CODE_FL_8AADC1                 ;8AADED|22C1AD8A|8AADC1;
                       LDA.W #$0001                         ;8AADF1|A90100  |      ;
                       STA.W $044C                          ;8AADF4|8D4C04  |7E044C;
                       STA.W $0454                          ;8AADF7|8D5404  |7E0454;
                       STA.W $045C                          ;8AADFA|8D5C04  |7E045C;
                       RTL                                  ;8AADFD|6B      |      ;
                       JSL.L CODE_FL_8AADC1                 ;8AADFE|22C1AD8A|8AADC1;
                       LDA.W #$0001                         ;8AAE02|A90100  |      ;
                       STA.W $045C                          ;8AAE05|8D5C04  |7E045C;
                       LDA.W #$0002                         ;8AAE08|A90200  |      ;
                       STA.W $0470                          ;8AAE0B|8D7004  |7E0470;
                       RTL                                  ;8AAE0E|6B      |      ;
                       JSL.L CODE_FL_8AADC1                 ;8AAE0F|22C1AD8A|8AADC1;
                       LDA.W #$0003                         ;8AAE13|A90300  |      ;
                       STA.W $042C                          ;8AAE16|8D2C04  |7E042C;
                       RTL                                  ;8AAE19|6B      |      ;
 
         DATA8_8AAE1A:
                       db $BB,$00                           ;8AAE1A|        |      ;
 
         DATA8_8AAE1C:
                       db $00,$08                           ;8AAE1C|        |      ;
 
         DATA8_8AAE1E:
                       db $01,$00,$BB,$00,$00,$04,$02,$00   ;8AAE1E|        |      ;
                       db $BB,$00,$00,$02,$04,$00,$BB,$00   ;8AAE26|        |      ;
                       db $00,$01,$08,$00,$B7,$00,$80,$00   ;8AAE2E|        |      ;
                       db $10,$00,$B7,$00,$00,$80,$20,$00   ;8AAE36|        |      ;
                       db $B3,$00,$20,$00,$40,$00,$B3,$00   ;8AAE3E|        |      ;
                       db $10,$00,$80,$00,$FF,$FF           ;8AAE46|        |      ;
 
         DATA8_8AAE4C:
                       db $00,$00                           ;8AAE4C|        |      ;
 
         DATA8_8AAE4E:
                       db $00,$00                           ;8AAE4E|        |      ;
 
         DATA8_8AAE50:
                       db $00,$00,$01,$00,$01,$00,$00,$00   ;8AAE50|        |      ;
                       db $02,$00,$02,$00,$00,$00,$03,$00   ;8AAE58|        |      ;
                       db $03,$00,$00,$00,$00,$00,$04,$00   ;8AAE60|        |      ;
                       db $00,$80,$01,$00,$05,$00,$00,$80   ;8AAE68|        |      ;
                       db $02,$00,$06,$00,$00,$80,$03,$00   ;8AAE70|        |      ;
                       db $07,$00,$00,$80                   ;8AAE78|        |      ;
 
       CODE_JP_8AAE7C:
                       LDA.L DATA8_8AAE4C,X                 ;8AAE7C|BF4CAE8A|8AAE4C;
                       STA.L $7E9341                        ;8AAE80|8F41937E|7E9341;
                       LDA.L DATA8_8AAE4E,X                 ;8AAE84|BF4EAE8A|8AAE4E;
                       STA.L VS_Stage                       ;8AAE88|8FE2D17E|7ED1E2;
                       LDA.L DATA8_8AAE50,X                 ;8AAE8C|BF50AE8A|8AAE50;
                       STA.L $7ED1E0                        ;8AAE90|8FE0D17E|7ED1E0;
                       LDA.W #$0008                         ;8AAE94|A90800  |      ;
                       STA.L Game_State-$7E0000             ;8AAE97|8FA00200|0002A0;
                       LDA.W #$0000                         ;8AAE9B|A90000  |      ;
                       STA.L $7E9357                        ;8AAE9E|8F57937E|7E9357;
                       RTL                                  ;8AAEA2|6B      |      ;
 
       CODE_FL_8AAEA3:
                       LDX.W #$0000                         ;8AAEA3|A20000  |      ;
                       JMP.W CODE_JP_8AAE7C                 ;8AAEA6|4C7CAE  |8AAE7C;
 
       CODE_FL_8AAEA9:
                       LDX.W #$0006                         ;8AAEA9|A20600  |      ;
                       JMP.W CODE_JP_8AAE7C                 ;8AAEAC|4C7CAE  |8AAE7C;
 
       CODE_FL_8AAEAF:
                       LDX.W #$000C                         ;8AAEAF|A20C00  |      ;
                       JMP.W CODE_JP_8AAE7C                 ;8AAEB2|4C7CAE  |8AAE7C;
 
       CODE_FL_8AAEB5:
                       LDX.W #$0012                         ;8AAEB5|A21200  |      ;
                       JMP.W CODE_JP_8AAE7C                 ;8AAEB8|4C7CAE  |8AAE7C;
                       LDX.W #$0018                         ;8AAEBB|A21800  |      ;
                       JMP.W CODE_JP_8AAE7C                 ;8AAEBE|4C7CAE  |8AAE7C;
                       LDX.W #$001E                         ;8AAEC1|A21E00  |      ;
                       JMP.W CODE_JP_8AAE7C                 ;8AAEC4|4C7CAE  |8AAE7C;
                       LDX.W #$0024                         ;8AAEC7|A22400  |      ;
                       JMP.W CODE_JP_8AAE7C                 ;8AAECA|4C7CAE  |8AAE7C;
                       LDX.W #$002A                         ;8AAECD|A22A00  |      ;
                       JMP.W CODE_JP_8AAE7C                 ;8AAED0|4C7CAE  |8AAE7C;
 
GameState_Congratulations:
                       PHP                                  ;8AAED3|08      |      ;
                       PHK                                  ;8AAED4|4B      |      ;
                       PLB                                  ;8AAED5|AB      |      ;
                       REP #$30                             ;8AAED6|C230    |      ;
                       LDA.W Game_State_State               ;8AAED8|ADA202  |8A02A2;
                       ASL A                                ;8AAEDB|0A      |      ;
                       TAX                                  ;8AAEDC|AA      |      ;
                       JSR.W (Congratulations_Pointers,X)   ;8AAEDD|FC07AF  |8AAF07;
                       JSR.W CODE_FN_8AB1B9                 ;8AAEE0|20B9B1  |8AB1B9;
                       JSR.W CODE_FN_8AB1F0                 ;8AAEE3|20F0B1  |8AB1F0;
                       JSR.W CODE_FN_8AB317                 ;8AAEE6|2017B3  |8AB317;
                       JSR.W CODE_FN_8AB253                 ;8AAEE9|2053B2  |8AB253;
                       JSR.W CODE_FN_8AB4AA                 ;8AAEEC|20AAB4  |8AB4AA;
                       JSR.W CODE_FN_8AB4A5                 ;8AAEEF|20A5B4  |8AB4A5;
                       PHB                                  ;8AAEF2|8B      |      ;
                       PHK                                  ;8AAEF3|4B      |      ;
                       PLB                                  ;8AAEF4|AB      |      ;
                       LDY.W #$AEFF                         ;8AAEF5|A0FFAE  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8AAEF8|227FA080|80A07F;
                       PLB                                  ;8AAEFC|AB      |      ;
                       BRA +                                ;8AAEFD|8006    |8AAF05;
                       db $F6,$86,$7E,$00,$02,$00           ;8AAEFF|        |      ;
 
                     + PLB                                  ;8AAF05|AB      |      ;
                       RTL                                  ;8AAF06|6B      |      ;
Congratulations_Pointers:
                       dw Congratulations_Init              ;8AAF07|        |8AAF0F;
                       dw Congratulations_FadeIn            ;8AAF09|        |8AB18F;
                       dw Congratulations_Loop              ;8AAF0B|        |8AB194;
                       dw Congratulations_FadeOut           ;8AAF0D|        |8AB19E;
 
 Congratulations_Init:
                       JSL.L BlankScreen                    ;8AAF0F|22F79C80|809CF7;
                       JSL.L CODE_FL_809C8A                 ;8AAF13|228A9C80|809C8A;
                       JSR.W CODE_FN_8AB0AA                 ;8AAF17|20AAB0  |8AB0AA;
                       JSL.L StartDecompression             ;8AAF1A|222DBB80|80BB2D;
                       dl CompGFX_CongratulationsTextbox    ;8AAF1E|        |94A41F;
                       dl $7F5D00                           ;8AAF21|        |7F5D00;
                       PHB                                  ;8AAF24|8B      |      ;
                       PHK                                  ;8AAF25|4B      |      ;
                       PLB                                  ;8AAF26|AB      |      ;
                       LDY.W #$AF31                         ;8AAF27|A031AF  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AAF2A|22CAA080|80A0CA;
                       PLB                                  ;8AAF2E|AB      |      ;
                       BRA +                                ;8AAF2F|8008    |8AAF39;
                       db $00,$5D,$7F,$00,$12,$80,$00,$20   ;8AAF31|        |      ;
 
                     + JSL.L StartDecompression             ;8AAF39|222DBB80|80BB2D;
                       dl CompGFX_PushAnyKeyTimeOver        ;8AAF3D|        |8CE813;
                       dl $7F5D00                           ;8AAF40|        |7F5D00;
                       PHB                                  ;8AAF43|8B      |      ;
                       PHK                                  ;8AAF44|4B      |      ;
                       PLB                                  ;8AAF45|AB      |      ;
                       LDY.W #$AF50                         ;8AAF46|A050AF  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AAF49|22CAA080|80A0CA;
                       PLB                                  ;8AAF4D|AB      |      ;
                       BRA +                                ;8AAF4E|8008    |8AAF58;
                       db $00,$5D,$7F,$00,$0A,$80,$00,$00   ;8AAF50|        |      ;
 
                     + JSL.L StartDecompression             ;8AAF58|222DBB80|80BB2D;
                       dl CompGFX_MenuYoshi                 ;8AAF5C|        |93B039;
                       dl $7F5D00                           ;8AAF5F|        |7F5D00;
                       PHB                                  ;8AAF62|8B      |      ;
                       PHK                                  ;8AAF63|4B      |      ;
                       PLB                                  ;8AAF64|AB      |      ;
                       LDY.W #$AF6F                         ;8AAF65|A06FAF  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AAF68|22CAA080|80A0CA;
                       PLB                                  ;8AAF6C|AB      |      ;
                       BRA +                                ;8AAF6D|8008    |8AAF77;
                       db $00,$5D,$7F,$00,$20,$80,$00,$10   ;8AAF6F|        |      ;
 
                     + JSL.L StartDecompression             ;8AAF77|222DBB80|80BB2D;
                       dl DATA8_94A7F6                      ;8AAF7B|        |94A7F6;
                       dl $7E2000                           ;8AAF7E|        |7E2000;
                       PHB                                  ;8AAF81|8B      |      ;
                       PHK                                  ;8AAF82|4B      |      ;
                       PLB                                  ;8AAF83|AB      |      ;
                       LDY.W #$AF8E                         ;8AAF84|A08EAF  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AAF87|22CAA080|80A0CA;
                       PLB                                  ;8AAF8B|AB      |      ;
                       BRA +                                ;8AAF8C|8008    |8AAF96;
                       db $00,$20,$7E,$00,$08,$80,$00,$70   ;8AAF8E|        |      ;
 
                     + JSL.L StartDecompression             ;8AAF96|222DBB80|80BB2D;
                       dl CompGFX_MenuandOptions            ;8AAF9A|        |91C0BB;
                       dl $7F5D00                           ;8AAF9D|        |7F5D00;
                       PHB                                  ;8AAFA0|8B      |      ;
                       PHK                                  ;8AAFA1|4B      |      ;
                       PLB                                  ;8AAFA2|AB      |      ;
                       LDY.W #$AFAD                         ;8AAFA3|A0ADAF  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AAFA6|22CAA080|80A0CA;
                       PLB                                  ;8AAFAA|AB      |      ;
                       BRA +                                ;8AAFAB|8008    |8AAFB5;
                       db $00,$5D,$7F,$00,$08,$80,$00,$30   ;8AAFAD|        |      ;
 
                     + JSL.L StartDecompression             ;8AAFB5|222DBB80|80BB2D;
                       dl DATA8_91FB7B                      ;8AAFB9|        |91FB7B;
                       dl $7E2800                           ;8AAFBC|        |7E2800;
                       PHB                                  ;8AAFBF|8B      |      ;
                       PHK                                  ;8AAFC0|4B      |      ;
                       PLB                                  ;8AAFC1|AB      |      ;
                       LDY.W #$AFCC                         ;8AAFC2|A0CCAF  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AAFC5|22CAA080|80A0CA;
                       PLB                                  ;8AAFC9|AB      |      ;
                       BRA +                                ;8AAFCA|8008    |8AAFD4;
                       db $00,$28,$7E,$00,$08,$80,$00,$78   ;8AAFCC|        |      ;
 
                     + JSL.L StartDecompression             ;8AAFD4|222DBB80|80BB2D;
                       dl DATA8_94A76E                      ;8AAFD8|        |94A76E;
                       dl $7E86F6                           ;8AAFDB|        |7E86F6;
                       LDA.W #$7E6F                         ;8AAFDE|A96F7E  |      ;
                       STA.L $7E87D8                        ;8AAFE1|8FD8877E|7E87D8;
                       LDA.W #$7E2C                         ;8AAFE5|A92C7E  |      ;
                       STA.L $7E87DA                        ;8AAFE8|8FDA877E|7E87DA;
                       LDA.W #$6DE8                         ;8AAFEC|A9E86D  |      ;
                       STA.L $7E87DC                        ;8AAFEF|8FDC877E|7E87DC;
                       LDA.W #$61A5                         ;8AAFF3|A9A561  |      ;
                       STA.L $7E87DE                        ;8AAFF6|8FDE877E|7E87DE;
                       PHB                                  ;8AAFFA|8B      |      ;
                       PHK                                  ;8AAFFB|4B      |      ;
                       PLB                                  ;8AAFFC|AB      |      ;
                       LDY.W #$B007                         ;8AAFFD|A007B0  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8AB000|227FA080|80A07F;
                       PLB                                  ;8AB004|AB      |      ;
                       BRA +                                ;8AB005|8006    |8AB00D;
                       db $F6,$86,$7E,$00,$02,$00           ;8AB007|        |      ;
 
                     + JSL.L StartDecompression             ;8AB00D|222DBB80|80BB2D;
                       dl DATA8_94A8BF                      ;8AB011|        |94A8BF;
                       dl $7F5D00                           ;8AB014|        |7F5D00;
                       LDA.W #$0000                         ;8AB017|A90000  |      ;
                       STA.L $7E935B                        ;8AB01A|8F5B937E|7E935B;
                       STA.L $7E654D                        ;8AB01E|8F4D657E|7E654D;
                       STA.L $7E654F                        ;8AB022|8F4F657E|7E654F;
                       LDY.W #$000A                         ;8AB026|A00A00  |      ;
                       LDX.W #$0000                         ;8AB029|A20000  |      ;
 
                     - LDA.L DATA8_8AB0A0,X                 ;8AB02C|BFA0B08A|8AB0A0;
                       STA.L $7E391C,X                      ;8AB030|9F1C397E|7E391C;
                       INX                                  ;8AB034|E8      |      ;
                       DEY                                  ;8AB035|88      |      ;
                       INX                                  ;8AB036|E8      |      ;
                       DEY                                  ;8AB037|88      |      ;
                       BNE -                                ;8AB038|D0F2    |8AB02C;
                       SEP #$20                             ;8AB03A|E220    |      ;
                       LDA.B #$02                           ;8AB03C|A902    |      ;
                       STA.W DMA7PARAM                      ;8AB03E|8D7043  |8A4370;
                       LDA.B #$0E                           ;8AB041|A90E    |      ;
                       STA.W DMA7REG                        ;8AB043|8D7143  |8A4371;
                       LDA.B #$1C                           ;8AB046|A91C    |      ;
                       STA.W DMA7ADDRL                      ;8AB048|8D7243  |8A4372;
                       LDA.B #$39                           ;8AB04B|A939    |      ;
                       STA.W DMA7ADDRM                      ;8AB04D|8D7343  |8A4373;
                       LDA.B #$7E                           ;8AB050|A97E    |      ;
                       STA.W DMA7ADDRH                      ;8AB052|8D7443  |8A4374;
                       REP #$20                             ;8AB055|C220    |      ;
                       SEP #$20                             ;8AB057|E220    |      ;
                       LDA.B #$80                           ;8AB059|A980    |      ;
                       STA.W $021E                          ;8AB05B|8D1E02  |8A021E;
                       REP #$20                             ;8AB05E|C220    |      ;
                       LDA.W #$0000                         ;8AB060|A90000  |      ;
                       STA.L $7E9370                        ;8AB063|8F70937E|7E9370;
                       STA.W $0394                          ;8AB067|8D9403  |8A0394;
                       STA.W $0396                          ;8AB06A|8D9603  |8A0396;
                       STA.W $0398                          ;8AB06D|8D9803  |8A0398;
                       JSR.W CODE_FN_8AB2A9                 ;8AB070|20A9B2  |8AB2A9;
                       LDA.W #$0022                         ;8AB073|A92200  |      ;
                       STA.L $7E660C                        ;8AB076|8F0C667E|7E660C;
                       JSL.L CODE_FL_86D69D                 ;8AB07A|229DD686|86D69D;
                       PHB                                  ;8AB07E|8B      |      ;
                       PEA.W $7E00                          ;8AB07F|F4007E  |8A7E00;
                       PLB                                  ;8AB082|AB      |      ;
                       PLB                                  ;8AB083|AB      |      ;
                       LDY.W #$6563                         ;8AB084|A06365  |      ;
                       JSL.L CODE_FL_8493FF                 ;8AB087|22FF9384|8493FF;
                       PLB                                  ;8AB08B|AB      |      ;
                       LDA.W #$0002                         ;8AB08C|A90200  |      ;
                       STA.W $199C                          ;8AB08F|8D9C19  |8A199C;
                       LDA.W #$00D1                         ;8AB092|A9D100  |      ;
                       STA.W $1986                          ;8AB095|8D8619  |8A1986;
                       INC.W Game_State_State               ;8AB098|EEA202  |8A02A2;
                       JSL.L CODE_FL_809D0B                 ;8AB09B|220B9D80|809D0B;
                       RTS                                  ;8AB09F|60      |      ;
 
         DATA8_8AB0A0:
                       db $50,$00,$00,$70,$00,$00,$01,$00   ;8AB0A0|        |      ;
                       db $00,$00                           ;8AB0A8|        |      ;
 
       CODE_FN_8AB0AA:
                       JSL.L CODE_FL_809E38                 ;8AB0AA|22389E80|809E38;
                       LDA.W #$0000                         ;8AB0AE|A90000  |      ;
                       JSL.L CODE_FL_80A1CF                 ;8AB0B1|22CFA180|80A1CF;
                       LDA.W #$0000                         ;8AB0B5|A90000  |      ;
                       JSL.L CODE_FL_80A1E0                 ;8AB0B8|22E0A180|80A1E0;
                       LDA.W #$0000                         ;8AB0BC|A90000  |      ;
                       JSL.L CODE_FL_80A1F1                 ;8AB0BF|22F1A180|80A1F1;
                       SEP #$30                             ;8AB0C3|E230    |      ;
                       LDA.B #$80                           ;8AB0C5|A980    |      ;
                       STA.W $01B6                          ;8AB0C7|8DB601  |8A01B6;
                       LDA.B #$01                           ;8AB0CA|A901    |      ;
                       STA.W $01BA                          ;8AB0CC|8DBA01  |8A01BA;
                       LDA.B #$70                           ;8AB0CF|A970    |      ;
                       STA.W $01BC                          ;8AB0D1|8DBC01  |8A01BC;
                       LDA.B #$78                           ;8AB0D4|A978    |      ;
                       STA.W $01BD                          ;8AB0D6|8DBD01  |8A01BD;
                       STZ.W $01BE                          ;8AB0D9|9CBE01  |8A01BE;
                       STZ.W $01BF                          ;8AB0DC|9CBF01  |8A01BF;
                       LDA.B #$22                           ;8AB0DF|A922    |      ;
                       STA.W $01C0                          ;8AB0E1|8DC001  |8A01C0;
                       STZ.W $01C1                          ;8AB0E4|9CC101  |8A01C1;
                       STZ.W $01B7                          ;8AB0E7|9CB701  |8A01B7;
                       STZ.W BG1HOFS                        ;8AB0EA|9C0D21  |8A210D;
                       STZ.W BG1HOFS                        ;8AB0ED|9C0D21  |8A210D;
                       STZ.W BG1VOFS                        ;8AB0F0|9C0E21  |8A210E;
                       STZ.W BG1VOFS                        ;8AB0F3|9C0E21  |8A210E;
                       STZ.W BG2HOFS                        ;8AB0F6|9C0F21  |8A210F;
                       STZ.W BG2HOFS                        ;8AB0F9|9C0F21  |8A210F;
                       STZ.W BG2VOFS                        ;8AB0FC|9C1021  |8A2110;
                       STZ.W BG2VOFS                        ;8AB0FF|9C1021  |8A2110;
                       STZ.W BG3HOFS                        ;8AB102|9C1121  |8A2111;
                       STZ.W BG3HOFS                        ;8AB105|9C1121  |8A2111;
                       STZ.W BG3VOFS                        ;8AB108|9C1221  |8A2112;
                       STZ.W BG3VOFS                        ;8AB10B|9C1221  |8A2112;
                       STZ.W BG4HOFS                        ;8AB10E|9C1321  |8A2113;
                       STZ.W BG4HOFS                        ;8AB111|9C1321  |8A2113;
                       STZ.W BG4VOFS                        ;8AB114|9C1421  |8A2114;
                       STZ.W BG4VOFS                        ;8AB117|9C1421  |8A2114;
                       STZ.W VMAINC                         ;8AB11A|9C1521  |8A2115;
                       STZ.W $01C2                          ;8AB11D|9CC201  |8A01C2;
                       STZ.W $01C3                          ;8AB120|9CC301  |8A01C3;
                       STZ.W $01C4                          ;8AB123|9CC401  |8A01C4;
                       STZ.W $01C5                          ;8AB126|9CC501  |8A01C5;
                       STZ.W $01C6                          ;8AB129|9CC601  |8A01C6;
                       STZ.W $01C7                          ;8AB12C|9CC701  |8A01C7;
                       STZ.W $01C8                          ;8AB12F|9CC801  |8A01C8;
                       STZ.W $01C9                          ;8AB132|9CC901  |8A01C9;
                       STZ.W $01CA                          ;8AB135|9CCA01  |8A01CA;
                       LDA.B #$20                           ;8AB138|A920    |      ;
                       STA.W $01DB                          ;8AB13A|8DDB01  |8A01DB;
                       STZ.W $01E0                          ;8AB13D|9CE001  |8A01E0;
                       STZ.W $01E1                          ;8AB140|9CE101  |8A01E1;
                       STZ.W $01E4                          ;8AB143|9CE401  |8A01E4;
                       STZ.W $01E5                          ;8AB146|9CE501  |8A01E5;
                       LDA.B #$13                           ;8AB149|A913    |      ;
                       STA.W $01E2                          ;8AB14B|8DE201  |8A01E2;
                       STZ.W $01E3                          ;8AB14E|9CE301  |8A01E3;
                       STZ.W $01DC                          ;8AB151|9CDC01  |8A01DC;
                       STZ.W $01DE                          ;8AB154|9CDE01  |8A01DE;
                       STZ.W $01DD                          ;8AB157|9CDD01  |8A01DD;
                       STZ.W $01DF                          ;8AB15A|9CDF01  |8A01DF;
                       LDA.B #$12                           ;8AB15D|A912    |      ;
                       STA.W $01E6                          ;8AB15F|8DE601  |8A01E6;
                       LDA.B #$B6                           ;8AB162|A9B6    |      ;
                       STA.W $01E7                          ;8AB164|8DE701  |8A01E7;
                       LDA.B #$E0                           ;8AB167|A9E0    |      ;
                       STA.W $01E8                          ;8AB169|8DE801  |8A01E8;
                       STA.W $01E9                          ;8AB16C|8DE901  |8A01E9;
                       STA.W $01EA                          ;8AB16F|8DEA01  |8A01EA;
                       STZ.W CGADD                          ;8AB172|9C2121  |8A2121;
                       STZ.W $01EB                          ;8AB175|9CEB01  |8A01EB;
                       LDA.B #$81                           ;8AB178|A981    |      ;
                       STA.W $01EC                          ;8AB17A|8DEC01  |8A01EC;
                       STZ.W MDMAEN                         ;8AB17D|9C0B42  |8A420B;
                       STZ.W $01F1                          ;8AB180|9CF101  |8A01F1;
                       STZ.W $021E                          ;8AB183|9C1E02  |8A021E;
                       STZ.W $01F1                          ;8AB186|9CF101  |8A01F1;
                       STZ.W HDMAEN                         ;8AB189|9C0C42  |8A420C;
                       REP #$30                             ;8AB18C|C230    |      ;
                       RTS                                  ;8AB18E|60      |      ;
 
Congratulations_FadeIn:
                       JSL.L Common_FadeIn                  ;8AB18F|227DD686|86D67D;
                       RTS                                  ;8AB193|60      |      ;
 
 Congratulations_Loop:
                       LDA.B $B7                            ;8AB194|A5B7    |0000B7;
                       ORA.B $B9                            ;8AB196|05B9    |0000B9;
                       BEQ +                                ;8AB198|F003    |8AB19D;
                       INC.W Game_State_State               ;8AB19A|EEA202  |8A02A2;
 
                     + RTS                                  ;8AB19D|60      |      ;
 
Congratulations_FadeOut:
                       LDY.W #$0001                         ;8AB19E|A00100  |      ;
                       JSL.L DoFadeOut                      ;8AB1A1|2218AF80|80AF18;
                       BCC +                                ;8AB1A5|900F    |8AB1B6;
                       REP #$20                             ;8AB1A7|C220    |      ;
                       LDA.W #$0000                         ;8AB1A9|A90000  |      ;
                       STA.W Game_State                     ;8AB1AC|8DA002  |8A02A0;
                       STZ.W Game_State_State               ;8AB1AF|9CA202  |8A02A2;
                       JSL.L CODE_FL_86D7D8                 ;8AB1B2|22D8D786|86D7D8;
 
                     + REP #$20                             ;8AB1B6|C220    |      ;
                       RTS                                  ;8AB1B8|60      |      ;
 
       CODE_FN_8AB1B9:
                       LDA.L $7E935B                        ;8AB1B9|AF5B937E|7E935B;
                       BEQ +                                ;8AB1BD|F007    |8AB1C6;
                       DEC A                                ;8AB1BF|3A      |      ;
                       STA.L $7E935B                        ;8AB1C0|8F5B937E|7E935B;
                       BRA ++                               ;8AB1C4|8029    |8AB1EF;
 
                     + SEP #$20                             ;8AB1C6|E220    |      ;
                       DEC.W $01D1                          ;8AB1C8|CED101  |8A01D1;
                       INC.W $01CF                          ;8AB1CB|EECF01  |8A01CF;
                       LDA.W $01CF                          ;8AB1CE|ADCF01  |8A01CF;
                       STA.W BG2HOFS                        ;8AB1D1|8D0F21  |8A210F;
                       LDA.W $01D0                          ;8AB1D4|ADD001  |8A01D0;
                       STA.W BG2HOFS                        ;8AB1D7|8D0F21  |8A210F;
                       LDA.W $01D1                          ;8AB1DA|ADD101  |8A01D1;
                       STA.W BG2VOFS                        ;8AB1DD|8D1021  |8A2110;
                       LDA.W $01D2                          ;8AB1E0|ADD201  |8A01D2;
                       STA.W BG2VOFS                        ;8AB1E3|8D1021  |8A2110;
                       REP #$20                             ;8AB1E6|C220    |      ;
                       LDA.W #$0001                         ;8AB1E8|A90100  |      ;
                       STA.L $7E935B                        ;8AB1EB|8F5B937E|7E935B;
 
                    ++ RTS                                  ;8AB1EF|60      |      ;
 
       CODE_FN_8AB1F0:
                       LDA.L $7E654F                        ;8AB1F0|AF4F657E|7E654F;
                       BEQ +                                ;8AB1F4|F006    |8AB1FC;
                       DEC A                                ;8AB1F6|3A      |      ;
                       STA.L $7E654F                        ;8AB1F7|8F4F657E|7E654F;
                       RTS                                  ;8AB1FB|60      |      ;
 
                     + LDA.W #$0002                         ;8AB1FC|A90200  |      ;
                       STA.L $7E654F                        ;8AB1FF|8F4F657E|7E654F;
                       LDA.L $7E654D                        ;8AB203|AF4D657E|7E654D;
                       ASL A                                ;8AB207|0A      |      ;
                       TAX                                  ;8AB208|AA      |      ;
                       LDA.L $7F5D00,X                      ;8AB209|BF005D7F|7F5D00;
                       STA.L $7E8718                        ;8AB20D|8F18877E|7E8718;
                       LDA.L $7F5D02,X                      ;8AB211|BF025D7F|7F5D02;
                       STA.L $7E871A                        ;8AB215|8F1A877E|7E871A;
                       LDA.L $7F5D04,X                      ;8AB219|BF045D7F|7F5D04;
                       STA.L $7E871C                        ;8AB21D|8F1C877E|7E871C;
                       LDA.L $7F5D06,X                      ;8AB221|BF065D7F|7F5D06;
                       STA.L $7E871E                        ;8AB225|8F1E877E|7E871E;
                       LDA.L $7F5D08,X                      ;8AB229|BF085D7F|7F5D08;
                       STA.L $7E8720                        ;8AB22D|8F20877E|7E8720;
                       LDA.L $7F5D0A,X                      ;8AB231|BF0A5D7F|7F5D0A;
                       STA.L $7E8722                        ;8AB235|8F22877E|7E8722;
                       LDA.L $7F5D0C,X                      ;8AB239|BF0C5D7F|7F5D0C;
                       STA.L $7E8724                        ;8AB23D|8F24877E|7E8724;
                       LDA.L $7E654D                        ;8AB241|AF4D657E|7E654D;
                       INC A                                ;8AB245|1A      |      ;
                       CMP.W #$0059                         ;8AB246|C95900  |      ;
                       BNE +                                ;8AB249|D003    |8AB24E;
                       LDA.W #$0000                         ;8AB24B|A90000  |      ;
 
                     + STA.L $7E654D                        ;8AB24E|8F4D657E|7E654D;
                       RTS                                  ;8AB252|60      |      ;
 
       CODE_FN_8AB253:
                       LDX.W $0396                          ;8AB253|AE9603  |8A0396;
                       LDA.W DATA8_8AB27C,X                 ;8AB256|BD7CB2  |8AB27C;
                       AND.W #$00FF                         ;8AB259|29FF00  |      ;
                       CMP.W #$0080                         ;8AB25C|C98000  |      ;
                       BNE +                                ;8AB25F|D009    |8AB26A;
                       LDX.W #$0000                         ;8AB261|A20000  |      ;
                       STX.W $0396                          ;8AB264|8E9603  |8A0396;
                       LDA.W DATA8_8AB27C,X                 ;8AB267|BD7CB2  |8AB27C;
 
                     + STA.W $0398                          ;8AB26A|8D9803  |8A0398;
                       LDA.W #$0000                         ;8AB26D|A90000  |      ;
                       CLC                                  ;8AB270|18      |      ;
                       ADC.W $0398                          ;8AB271|6D9803  |8A0398;
                       STA.L $7E391D                        ;8AB274|8F1D397E|7E391D;
                       INC.W $0396                          ;8AB278|EE9603  |8A0396;
                       RTS                                  ;8AB27B|60      |      ;
 
         DATA8_8AB27C:
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AB27C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$01,$01   ;8AB284|        |      ;
                       db $01,$01,$01,$02,$03,$04,$04,$05   ;8AB28C|        |      ;
                       db $05,$05,$05,$05,$05,$05,$05,$05   ;8AB294|        |      ;
                       db $05,$04,$04,$04,$04,$03,$02,$01   ;8AB29C|        |      ;
                       db $01,$01,$01,$01,$80               ;8AB2A4|        |      ;
 
       CODE_FN_8AB2A9:
                       LDA.W #$7E00                         ;8AB2A9|A9007E  |      ;
                       STA.B $97                            ;8AB2AC|8597    |000097;
                       LDA.W #$9056                         ;8AB2AE|A95690  |      ;
                       STA.B $96                            ;8AB2B1|8596    |000096;
                       JSL.L CODE_FL_89A450                 ;8AB2B3|2250A489|89A450;
                       JSL.L CODE_FL_89A62C                 ;8AB2B7|222CA689|89A62C;
                       db $B7,$B3,$8A                       ;8AB2BB|        |      ;
                       LDA.W #$9067                         ;8AB2BE|A96790  |      ;
                       STA.B $96                            ;8AB2C1|8596    |000096;
                       JSL.L CODE_FL_89A450                 ;8AB2C3|2250A489|89A450;
                       JSL.L CODE_FL_89A62C                 ;8AB2C7|222CA689|89A62C;
                       db $09,$B4,$8A                       ;8AB2CB|        |      ;
                       LDA.W #$9078                         ;8AB2CE|A97890  |      ;
                       STA.B $96                            ;8AB2D1|8596    |000096;
                       JSL.L CODE_FL_89A450                 ;8AB2D3|2250A489|89A450;
                       JSL.L CODE_FL_89A62C                 ;8AB2D7|222CA689|89A62C;
                       db $47,$B4,$8A                       ;8AB2DB|        |      ;
                       LDA.W #$9089                         ;8AB2DE|A98990  |      ;
                       STA.B $96                            ;8AB2E1|8596    |000096;
                       JSL.L CODE_FL_89A450                 ;8AB2E3|2250A489|89A450;
                       JSL.L CODE_FL_89A62C                 ;8AB2E7|222CA689|89A62C;
                       db $53,$B4,$8A                       ;8AB2EB|        |      ;
                       LDA.W #$935D                         ;8AB2EE|A95D93  |      ;
                       STA.B $96                            ;8AB2F1|8596    |000096;
                       JSL.L CODE_FL_89A450                 ;8AB2F3|2250A489|89A450;
                       JSL.L CODE_FL_89A62C                 ;8AB2F7|222CA689|89A62C;
                       db $69,$B4,$8A                       ;8AB2FB|        |      ;
                       RTS                                  ;8AB2FE|60      |      ;
                       PHB                                  ;8AB2FF|8B      |      ;
                       PHK                                  ;8AB300|4B      |      ;
                       PLB                                  ;8AB301|AB      |      ;
                       LDA.W #$0000                         ;8AB302|A90000  |      ;
                       STA.L $7E9370                        ;8AB305|8F70937E|7E9370;
                       PLB                                  ;8AB309|AB      |      ;
                       RTL                                  ;8AB30A|6B      |      ;
 
                       PHB                                  ;8AB30B|8B      |      ;
                       PHK                                  ;8AB30C|4B      |      ;
                       PLB                                  ;8AB30D|AB      |      ;
                       LDA.W #$0001                         ;8AB30E|A90100  |      ;
                       STA.L $7E9370                        ;8AB311|8F70937E|7E9370;
                       PLB                                  ;8AB315|AB      |      ;
                       RTL                                  ;8AB316|6B      |      ;
 
 
       CODE_FN_8AB317:
                       LDA.W #$7E00                         ;8AB317|A9007E  |      ;
                       STA.B $97                            ;8AB31A|8597    |000097;
                       LDA.W #$9056                         ;8AB31C|A95690  |      ;
                       STA.B $96                            ;8AB31F|8596    |000096;
                       LDA.W #$8600                         ;8AB321|A90086  |      ;
                       STA.B $D6                            ;8AB324|85D6    |0000D6;
                       LDA.W #$E18D                         ;8AB326|A98DE1  |      ;
                       STA.B $D5                            ;8AB329|85D5    |0000D5;
                       LDA.W #$9056                         ;8AB32B|A95690  |      ;
                       STA.B $96                            ;8AB32E|8596    |000096;
                       LDA.W #$00C0                         ;8AB330|A9C000  |      ;
                       STA.B $CF                            ;8AB333|85CF    |0000CF;
                       JSR.W CODE_FN_8AB39A                 ;8AB335|209AB3  |8AB39A;
                       JSL.L LittleGuy_FrameCountdown       ;8AB338|2266A389|89A366;
                       LDA.W #$9067                         ;8AB33C|A96790  |      ;
                       STA.B $96                            ;8AB33F|8596    |000096;
                       LDA.W #$00C0                         ;8AB341|A9C000  |      ;
                       STA.B $CF                            ;8AB344|85CF    |0000CF;
                       JSR.W CODE_FN_8AB39A                 ;8AB346|209AB3  |8AB39A;
                       JSL.L LittleGuy_FrameCountdown       ;8AB349|2266A389|89A366;
                       LDA.W #$935D                         ;8AB34D|A95D93  |      ;
                       STA.B $96                            ;8AB350|8596    |000096;
                       LDA.W #$00C0                         ;8AB352|A9C000  |      ;
                       STA.B $CF                            ;8AB355|85CF    |0000CF;
                       JSR.W CODE_FN_8AB39A                 ;8AB357|209AB3  |8AB39A;
                       JSL.L LittleGuy_FrameCountdown       ;8AB35A|2266A389|89A366;
                       LDA.W #$9078                         ;8AB35E|A97890  |      ;
                       STA.B $96                            ;8AB361|8596    |000096;
                       JSL.L LittleGuy_FrameCountdown       ;8AB363|2266A389|89A366;
                       LDA.W #$00C0                         ;8AB367|A9C000  |      ;
                       STA.B $CF                            ;8AB36A|85CF    |0000CF;
                       JSR.W CODE_FN_8AB39A                 ;8AB36C|209AB3  |8AB39A;
                       LDA.L $7E907B                        ;8AB36F|AF7B907E|7E907B;
                       STA.B $D3                            ;8AB373|85D3    |0000D3;
                       JSL.L CODE_FL_80BBAF                 ;8AB375|22AFBB80|80BBAF;
                       INC.W $0394                          ;8AB379|EE9403  |8A0394;
                       LDA.W #$9089                         ;8AB37C|A98990  |      ;
                       STA.B $96                            ;8AB37F|8596    |000096;
                       JSL.L LittleGuy_FrameCountdown       ;8AB381|2266A389|89A366;
                       LDA.W #$00C0                         ;8AB385|A9C000  |      ;
                       STA.B $CF                            ;8AB388|85CF    |0000CF;
                       LDA.W #$00DC                         ;8AB38A|A9DC00  |      ;
                       STA.B $D1                            ;8AB38D|85D1    |0000D1;
                       LDA.L $7E908C                        ;8AB38F|AF8C907E|7E908C;
                       STA.B $D3                            ;8AB393|85D3    |0000D3;
                       JSL.L CODE_FL_80BBAF                 ;8AB395|22AFBB80|80BBAF;
                       RTS                                  ;8AB399|60      |      ;
 
       CODE_FN_8AB39A:
                       LDA.W $0394                          ;8AB39A|AD9403  |8A0394;
                       TAX                                  ;8AB39D|AA      |      ;
                       LDA.L DATA8_88E42C,X                 ;8AB39E|BF2CE488|88E42C;
                       AND.W #$00FF                         ;8AB3A2|29FF00  |      ;
                       CMP.W #$0080                         ;8AB3A5|C98000  |      ;
                       BNE +                                ;8AB3A8|D006    |8AB3B0;
                       LDA.W #$0000                         ;8AB3AA|A90000  |      ;
                       STA.W $0394                          ;8AB3AD|8D9403  |8A0394;
 
                     + CLC                                  ;8AB3B0|18      |      ;
                       ADC.W #$00C0                         ;8AB3B1|69C000  |      ;
                       STA.B $D1                            ;8AB3B4|85D1    |0000D1;
                       RTS                                  ;8AB3B6|60      |      ;
                       db $80,$C2,$B3,$01,$00,$FF,$D6,$A4   ;8AB3B7|        |      ;
                       db $89,$B7,$B3                       ;8AB3BF|        |      ;
                       LDA.L $7E9370                        ;8AB3C2|AF70937E|7E9370;
                       BEQ +                                ;8AB3C6|F008    |8AB3D0;
                       db $22,$2C,$A6,$89,$DB,$B3,$8A,$6B   ;8AB3C8|        |      ;
 
                     + LDA.L $7E9059                        ;8AB3D0|AF59907E|7E9059;
                       STA.B $D3                            ;8AB3D4|85D3    |0000D3;
                       JSL.L CODE_FL_80BBAF                 ;8AB3D6|22AFBB80|80BBAF;
                       RTL                                  ;8AB3DA|6B      |      ;
                       db $02,$F0,$B3,$02,$00,$06,$F0,$B3   ;8AB3DB|        |      ;
                       db $01,$00,$02,$F0,$B3,$02,$00,$FF   ;8AB3E3|        |000000;
                       db $D6,$A4,$89,$DB,$B3,$AF,$70,$93   ;8AB3EB|        |0000A4;
                       db $7E,$D0,$08,$22,$2C,$A6,$89,$B7   ;8AB3F3|        |0008D0;
                       db $B3,$8A,$6B                       ;8AB3FB|        |00008A;
                       db $AF,$59,$90,$7E,$85,$D3,$22,$AF   ;8AB3FE|        |      ;
                       db $BB,$80,$6B,$70,$46,$B4,$FF,$FF   ;8AB406|        |      ;
                       db $02,$3C,$B4,$0C,$00,$08,$3C,$B4   ;8AB40E|        |      ;
                       db $0D,$00,$50,$46,$B4,$FF,$FF,$02   ;8AB416|        |      ;
                       db $3C,$B4,$0C,$00,$08,$3C,$B4,$0D   ;8AB41E|        |      ;
                       db $00,$08,$46,$B4,$FF,$FF,$02,$3C   ;8AB426|        |      ;
                       db $B4,$0C,$00,$08,$3C,$B4,$0D,$00   ;8AB42E|        |      ;
                       db $FF,$D6,$A4,$89,$09,$B4           ;8AB436|        |      ;
                       LDA.L $7E906A                        ;8AB43C|AF6A907E|7E906A;
                       STA.B $D3                            ;8AB440|85D3    |0000D3;
                       JSL.L CODE_FL_80BBAF                 ;8AB442|22AFBB80|80BBAF;
                       RTL                                  ;8AB446|6B      |      ;
                       db $80,$52,$B4,$00,$00,$FF,$D6,$A4   ;8AB447|        |      ;
                       db $89,$47,$B4                       ;8AB44F|        |      ;
                       RTL                                  ;8AB452|6B      |      ;
                       db $0E,$68,$B4,$0A,$00,$18,$68,$B4   ;8AB453|        |      ;
                       db $09,$00,$0B,$68,$B4,$0A,$00,$FF   ;8AB45B|        |      ;
                       db $D6,$A4,$89,$53,$B4               ;8AB463|        |      ;
                       RTL                                  ;8AB468|6B      |      ;
                       db $7F,$89,$B4,$10,$00,$FF,$D6,$A4   ;8AB469|        |      ;
                       db $89,$69,$B4,$03,$9A,$B4,$11,$00   ;8AB471|        |      ;
                       db $03,$9A,$B4,$12,$00,$03,$9A,$B4   ;8AB479|        |      ;
                       db $11,$00,$FF,$D6,$A4,$89,$69,$B4   ;8AB481|        |      ;
                       JSL.L CODE_FL_8481D6                 ;8AB489|22D68184|8481D6;
                       CMP.W #$0004                         ;8AB48D|C90400  |      ;
                       BCS +                                ;8AB490|B008    |8AB49A;
                       JSL.L CODE_FL_89A62C                 ;8AB492|222CA689|89A62C;
                       db $74,$B4,$8A                       ;8AB496|        |      ;
                       RTL                                  ;8AB499|6B      |      ;
 
                     + LDA.L $7E9360                        ;8AB49A|AF60937E|7E9360;
                       STA.B $D3                            ;8AB49E|85D3    |0000D3;
                       JSL.L CODE_FL_80BBAF                 ;8AB4A0|22AFBB80|80BBAF;
                       RTL                                  ;8AB4A4|6B      |      ;
 
       CODE_FN_8AB4A5:
                       JSL.L CODE_FL_86D68E                 ;8AB4A5|228ED686|86D68E;
                       RTS                                  ;8AB4A9|60      |      ;
 
       CODE_FN_8AB4AA:
                       LDA.W #$8100                         ;8AB4AA|A90081  |      ;
                       STA.B $D6                            ;8AB4AD|85D6    |0000D6;
                       LDA.W #$8000                         ;8AB4AF|A90080  |      ;
                       STA.B $D5                            ;8AB4B2|85D5    |0000D5;
                       LDA.B $A9                            ;8AB4B4|A5A9    |0000A9;
                       AND.W #$000F                         ;8AB4B6|290F00  |      ;
                       TAX                                  ;8AB4B9|AA      |      ;
                       LDA.W DATA8_8AB68F,X                 ;8AB4BA|BD8FB6  |8AB68F;
                       AND.W #$00FF                         ;8AB4BD|29FF00  |      ;
                       CLC                                  ;8AB4C0|18      |      ;
                       ADC.W #$0068                         ;8AB4C1|696800  |      ;
                       STA.B $D3                            ;8AB4C4|85D3    |0000D3;
                       LDA.W #$F1FF                         ;8AB4C6|A9FFF1  |      ;
                       STA.B $D8                            ;8AB4C9|85D8    |0000D8;
                       LDA.B $A9                            ;8AB4CB|A5A9    |0000A9;
                       AND.W #$0006                         ;8AB4CD|290600  |      ;
                       TAX                                  ;8AB4D0|AA      |      ;
                       LDA.W DATA8_8AB69F,X                 ;8AB4D1|BD9FB6  |8AB69F;
                       STA.B $DA                            ;8AB4D4|85DA    |0000DA;
                       LDA.W #$0037                         ;8AB4D6|A93700  |      ;
                       STA.B $CF                            ;8AB4D9|85CF    |0000CF;
                       LDA.W $0398                          ;8AB4DB|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB4DE|49FFFF  |      ;
                       INC A                                ;8AB4E1|1A      |      ;
                       CLC                                  ;8AB4E2|18      |      ;
                       ADC.W #$0032                         ;8AB4E3|693200  |      ;
                       STA.B $D1                            ;8AB4E6|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB4E8|2255BC80|80BC55;
                       LDA.W #$0044                         ;8AB4EC|A94400  |      ;
                       STA.B $CF                            ;8AB4EF|85CF    |0000CF;
                       LDA.W $0398                          ;8AB4F1|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB4F4|49FFFF  |      ;
                       INC A                                ;8AB4F7|1A      |      ;
                       CLC                                  ;8AB4F8|18      |      ;
                       ADC.W #$0028                         ;8AB4F9|692800  |      ;
                       STA.B $D1                            ;8AB4FC|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB4FE|2255BC80|80BC55;
                       LDA.W #$0054                         ;8AB502|A95400  |      ;
                       STA.B $CF                            ;8AB505|85CF    |0000CF;
                       LDA.W $0398                          ;8AB507|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB50A|49FFFF  |      ;
                       INC A                                ;8AB50D|1A      |      ;
                       CLC                                  ;8AB50E|18      |      ;
                       ADC.W #$0023                         ;8AB50F|692300  |      ;
                       STA.B $D1                            ;8AB512|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB514|2255BC80|80BC55;
                       LDA.W #$0064                         ;8AB518|A96400  |      ;
                       STA.B $CF                            ;8AB51B|85CF    |0000CF;
                       LDA.W $0398                          ;8AB51D|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB520|49FFFF  |      ;
                       INC A                                ;8AB523|1A      |      ;
                       CLC                                  ;8AB524|18      |      ;
                       ADC.W #$0021                         ;8AB525|692100  |      ;
                       STA.B $D1                            ;8AB528|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB52A|2255BC80|80BC55;
                       LDA.W #$0074                         ;8AB52E|A97400  |      ;
                       STA.B $CF                            ;8AB531|85CF    |0000CF;
                       LDA.W $0398                          ;8AB533|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB536|49FFFF  |      ;
                       INC A                                ;8AB539|1A      |      ;
                       CLC                                  ;8AB53A|18      |      ;
                       ADC.W #$0020                         ;8AB53B|692000  |      ;
                       STA.B $D1                            ;8AB53E|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB540|2255BC80|80BC55;
                       LDA.W #$0084                         ;8AB544|A98400  |      ;
                       STA.B $CF                            ;8AB547|85CF    |0000CF;
                       LDA.W $0398                          ;8AB549|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB54C|49FFFF  |      ;
                       INC A                                ;8AB54F|1A      |      ;
                       CLC                                  ;8AB550|18      |      ;
                       ADC.W #$0020                         ;8AB551|692000  |      ;
                       STA.B $D1                            ;8AB554|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB556|2255BC80|80BC55;
                       LDA.W #$0094                         ;8AB55A|A99400  |      ;
                       STA.B $CF                            ;8AB55D|85CF    |0000CF;
                       LDA.W $0398                          ;8AB55F|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB562|49FFFF  |      ;
                       INC A                                ;8AB565|1A      |      ;
                       CLC                                  ;8AB566|18      |      ;
                       ADC.W #$0021                         ;8AB567|692100  |      ;
                       STA.B $D1                            ;8AB56A|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB56C|2255BC80|80BC55;
                       LDA.W #$00A4                         ;8AB570|A9A400  |      ;
                       STA.B $CF                            ;8AB573|85CF    |0000CF;
                       LDA.W $0398                          ;8AB575|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB578|49FFFF  |      ;
                       INC A                                ;8AB57B|1A      |      ;
                       CLC                                  ;8AB57C|18      |      ;
                       ADC.W #$0023                         ;8AB57D|692300  |      ;
                       STA.B $D1                            ;8AB580|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB582|2255BC80|80BC55;
                       LDA.W #$00B4                         ;8AB586|A9B400  |      ;
                       STA.B $CF                            ;8AB589|85CF    |0000CF;
                       LDA.W $0398                          ;8AB58B|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB58E|49FFFF  |      ;
                       INC A                                ;8AB591|1A      |      ;
                       CLC                                  ;8AB592|18      |      ;
                       ADC.W #$0028                         ;8AB593|692800  |      ;
                       STA.B $D1                            ;8AB596|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB598|2255BC80|80BC55;
                       LDA.W #$00C1                         ;8AB59C|A9C100  |      ;
                       STA.B $CF                            ;8AB59F|85CF    |0000CF;
                       LDA.W $0398                          ;8AB5A1|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB5A4|49FFFF  |      ;
                       INC A                                ;8AB5A7|1A      |      ;
                       CLC                                  ;8AB5A8|18      |      ;
                       ADC.W #$0032                         ;8AB5A9|693200  |      ;
                       STA.B $D1                            ;8AB5AC|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB5AE|2255BC80|80BC55;
                       LDA.W #$0037                         ;8AB5B2|A93700  |      ;
                       STA.B $CF                            ;8AB5B5|85CF    |0000CF;
                       LDA.W $0398                          ;8AB5B7|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB5BA|49FFFF  |      ;
                       INC A                                ;8AB5BD|1A      |      ;
                       CLC                                  ;8AB5BE|18      |      ;
                       ADC.W #$0042                         ;8AB5BF|694200  |      ;
                       STA.B $D1                            ;8AB5C2|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB5C4|2255BC80|80BC55;
                       LDA.W #$0044                         ;8AB5C8|A94400  |      ;
                       STA.B $CF                            ;8AB5CB|85CF    |0000CF;
                       LDA.W $0398                          ;8AB5CD|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB5D0|49FFFF  |      ;
                       INC A                                ;8AB5D3|1A      |      ;
                       CLC                                  ;8AB5D4|18      |      ;
                       ADC.W #$004C                         ;8AB5D5|694C00  |      ;
                       STA.B $D1                            ;8AB5D8|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB5DA|2255BC80|80BC55;
                       LDA.W #$0054                         ;8AB5DE|A95400  |      ;
                       STA.B $CF                            ;8AB5E1|85CF    |0000CF;
                       LDA.W $0398                          ;8AB5E3|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB5E6|49FFFF  |      ;
                       INC A                                ;8AB5E9|1A      |      ;
                       CLC                                  ;8AB5EA|18      |      ;
                       ADC.W #$0051                         ;8AB5EB|695100  |      ;
                       STA.B $D1                            ;8AB5EE|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB5F0|2255BC80|80BC55;
                       LDA.W #$0064                         ;8AB5F4|A96400  |      ;
                       STA.B $CF                            ;8AB5F7|85CF    |0000CF;
                       LDA.W $0398                          ;8AB5F9|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB5FC|49FFFF  |      ;
                       INC A                                ;8AB5FF|1A      |      ;
                       CLC                                  ;8AB600|18      |      ;
                       ADC.W #$0053                         ;8AB601|695300  |      ;
                       STA.B $D1                            ;8AB604|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB606|2255BC80|80BC55;
                       LDA.W #$0074                         ;8AB60A|A97400  |      ;
                       STA.B $CF                            ;8AB60D|85CF    |0000CF;
                       LDA.W $0398                          ;8AB60F|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB612|49FFFF  |      ;
                       INC A                                ;8AB615|1A      |      ;
                       CLC                                  ;8AB616|18      |      ;
                       ADC.W #$0054                         ;8AB617|695400  |      ;
                       STA.B $D1                            ;8AB61A|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB61C|2255BC80|80BC55;
                       LDA.W #$0084                         ;8AB620|A98400  |      ;
                       STA.B $CF                            ;8AB623|85CF    |0000CF;
                       LDA.W $0398                          ;8AB625|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB628|49FFFF  |      ;
                       INC A                                ;8AB62B|1A      |      ;
                       CLC                                  ;8AB62C|18      |      ;
                       ADC.W #$0054                         ;8AB62D|695400  |      ;
                       STA.B $D1                            ;8AB630|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB632|2255BC80|80BC55;
                       LDA.W #$0094                         ;8AB636|A99400  |      ;
                       STA.B $CF                            ;8AB639|85CF    |0000CF;
                       LDA.W $0398                          ;8AB63B|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB63E|49FFFF  |      ;
                       INC A                                ;8AB641|1A      |      ;
                       CLC                                  ;8AB642|18      |      ;
                       ADC.W #$0053                         ;8AB643|695300  |      ;
                       STA.B $D1                            ;8AB646|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB648|2255BC80|80BC55;
                       LDA.W #$00A4                         ;8AB64C|A9A400  |      ;
                       STA.B $CF                            ;8AB64F|85CF    |0000CF;
                       LDA.W $0398                          ;8AB651|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB654|49FFFF  |      ;
                       INC A                                ;8AB657|1A      |      ;
                       CLC                                  ;8AB658|18      |      ;
                       ADC.W #$0051                         ;8AB659|695100  |      ;
                       STA.B $D1                            ;8AB65C|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB65E|2255BC80|80BC55;
                       LDA.W #$00B4                         ;8AB662|A9B400  |      ;
                       STA.B $CF                            ;8AB665|85CF    |0000CF;
                       LDA.W $0398                          ;8AB667|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB66A|49FFFF  |      ;
                       INC A                                ;8AB66D|1A      |      ;
                       CLC                                  ;8AB66E|18      |      ;
                       ADC.W #$004C                         ;8AB66F|694C00  |      ;
                       STA.B $D1                            ;8AB672|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB674|2255BC80|80BC55;
                       LDA.W #$00C1                         ;8AB678|A9C100  |      ;
                       STA.B $CF                            ;8AB67B|85CF    |0000CF;
                       LDA.W $0398                          ;8AB67D|AD9803  |8A0398;
                       EOR.W #$FFFF                         ;8AB680|49FFFF  |      ;
                       INC A                                ;8AB683|1A      |      ;
                       CLC                                  ;8AB684|18      |      ;
                       ADC.W #$0042                         ;8AB685|694200  |      ;
                       STA.B $D1                            ;8AB688|85D1    |0000D1;
                       JSL.L CODE_FL_80BC55                 ;8AB68A|2255BC80|80BC55;
                       RTS                                  ;8AB68E|60      |      ;
 
         DATA8_8AB68F:
                       db $00,$01,$02,$03,$04,$05,$06,$07   ;8AB68F|        |      ;
                       db $08,$09,$09,$0A,$0B,$0C,$0D,$0E   ;8AB697|        |      ;
 
         DATA8_8AB69F:
                       db $00,$00,$00,$02,$00,$04,$00,$06   ;8AB69F|        |      ;
 
       CODE_FL_8AB6A7:
                       LDY.W #$0040                         ;8AB6A7|A04000  |      ;
                       LDX.W #$0000                         ;8AB6AA|A20000  |      ;
 
                     - LDA.L $7E8716,X                      ;8AB6AD|BF16877E|7E8716;
                       STA.L $7E509C,X                      ;8AB6B1|9F9C507E|7E509C;
                       INX                                  ;8AB6B5|E8      |      ;
                       DEY                                  ;8AB6B6|88      |      ;
                       INX                                  ;8AB6B7|E8      |      ;
                       DEY                                  ;8AB6B8|88      |      ;
                       BNE -                                ;8AB6B9|D0F2    |8AB6AD;
 
       CODE_FL_8AB6BB:
                       LDY.W #$001E                         ;8AB6BB|A01E00  |      ;
                       LDX.W #$0000                         ;8AB6BE|A20000  |      ;
 
                     - LDA.W #$0000                         ;8AB6C1|A90000  |      ;
                       STA.L $7E8718,X                      ;8AB6C4|9F18877E|7E8718;
                       INX                                  ;8AB6C8|E8      |      ;
                       INX                                  ;8AB6C9|E8      |      ;
                       DEY                                  ;8AB6CA|88      |      ;
                       DEY                                  ;8AB6CB|88      |      ;
                       BNE -                                ;8AB6CC|D0F3    |8AB6C1;
                       LDY.W #$001E                         ;8AB6CE|A01E00  |      ;
                       LDX.W #$0000                         ;8AB6D1|A20000  |      ;
 
                     - LDA.W #$0000                         ;8AB6D4|A90000  |      ;
                       STA.L $7E8738,X                      ;8AB6D7|9F38877E|7E8738;
                       INX                                  ;8AB6DB|E8      |      ;
                       INX                                  ;8AB6DC|E8      |      ;
                       DEY                                  ;8AB6DD|88      |      ;
                       DEY                                  ;8AB6DE|88      |      ;
                       BNE -                                ;8AB6DF|D0F3    |8AB6D4;
                       RTL                                  ;8AB6E1|6B      |      ;
                       PHB                                  ;8AB6E2|8B      |      ;
                       PHK                                  ;8AB6E3|4B      |      ;
                       PLB                                  ;8AB6E4|AB      |      ;
                       REP #$30                             ;8AB6E5|C230    |      ;
                       JSL.L CODE_FL_86D3C7                 ;8AB6E7|22C7D386|86D3C7;
                       JSL.L CODE_FL_86D459                 ;8AB6EB|2259D486|86D459;
                       LDA.W #$0000                         ;8AB6EF|A90000  |      ;
                       STA.B $25                            ;8AB6F2|8525    |000025;
                       LDA.W #$0F7C                         ;8AB6F4|A97C0F  |      ;
                       STA.B $24                            ;8AB6F7|8524    |000024;
                       LDA.W #$8900                         ;8AB6F9|A90089  |      ;
                       STA.B $28                            ;8AB6FC|8528    |000028;
                       LDA.W #$8000                         ;8AB6FE|A90080  |      ;
                       STA.B $27                            ;8AB701|8527    |000027;
                       LDA.L $7E942C                        ;8AB703|AF2C947E|7E942C;
                       DEC A                                ;8AB707|3A      |      ;
                       JSL.L CODE_FL_89A6CB                 ;8AB708|22CBA689|89A6CB;
                       JSL.L CODE_FL_86BC5C                 ;8AB70C|225CBC86|86BC5C;
                       LDA.L $7E942C                        ;8AB710|AF2C947E|7E942C;
                       INC A                                ;8AB714|1A      |      ;
                       STA.L $7E942C                        ;8AB715|8F2C947E|7E942C;
                       JSL.L CODE_FL_8AB6BB                 ;8AB719|22BBB68A|8AB6BB;
                       CLC                                  ;8AB71D|18      |      ;
                       PLB                                  ;8AB71E|AB      |      ;
                       RTL                                  ;8AB71F|6B      |      ;
                       PHB                                  ;8AB720|8B      |      ;
                       PHK                                  ;8AB721|4B      |      ;
                       PLB                                  ;8AB722|AB      |      ;
                       REP #$30                             ;8AB723|C230    |      ;
                       STZ.W $0366                          ;8AB725|9C6603  |8A0366;
                       JSL.L CODE_FL_80B1D9                 ;8AB728|22D9B180|80B1D9;
                       LDA.W $0366                          ;8AB72C|AD6603  |8A0366;
                       BNE +                                ;8AB72F|D006    |8AB737;
                       STZ.W $0366                          ;8AB731|9C6603  |8A0366;
                       CLC                                  ;8AB734|18      |      ;
                       BRA ++                               ;8AB735|8001    |8AB738;
 
                     + SEC                                  ;8AB737|38      |      ;
 
                    ++ PLB                                  ;8AB738|AB      |      ;
                       RTL                                  ;8AB739|6B      |      ;
                       PHB                                  ;8AB73A|8B      |      ;
                       PHK                                  ;8AB73B|4B      |      ;
                       PLB                                  ;8AB73C|AB      |      ;
                       REP #$30                             ;8AB73D|C230    |      ;
                       LDA.W #$000C                         ;8AB73F|A90C00  |      ;
                       STA.W $03FC                          ;8AB742|8DFC03  |8A03FC;
                       LDA.W #$990F                         ;8AB745|A90F99  |      ;
                       LDY.W #$0032                         ;8AB748|A03200  |      ;
 
                     - JSR.W CODE_FN_8AB776                 ;8AB74B|2076B7  |8AB776;
                       INY                                  ;8AB74E|C8      |      ;
                       INY                                  ;8AB74F|C8      |      ;
                       JSR.W CODE_FN_8AB776                 ;8AB750|2076B7  |8AB776;
                       INY                                  ;8AB753|C8      |      ;
                       INY                                  ;8AB754|C8      |      ;
                       JSR.W CODE_FN_8AB776                 ;8AB755|2076B7  |8AB776;
                       INY                                  ;8AB758|C8      |      ;
                       INY                                  ;8AB759|C8      |      ;
                       JSR.W CODE_FN_8AB776                 ;8AB75A|2076B7  |8AB776;
                       INY                                  ;8AB75D|C8      |      ;
                       INY                                  ;8AB75E|C8      |      ;
                       JSR.W CODE_FN_8AB776                 ;8AB75F|2076B7  |8AB776;
                       INY                                  ;8AB762|C8      |      ;
                       INY                                  ;8AB763|C8      |      ;
                       JSR.W CODE_FN_8AB776                 ;8AB764|2076B7  |8AB776;
                       DEC.W $03FC                          ;8AB767|CEFC03  |8A03FC;
                       BEQ +                                ;8AB76A|F008    |8AB774;
                       TYA                                  ;8AB76C|98      |      ;
                       CLC                                  ;8AB76D|18      |      ;
                       ADC.W #$0006                         ;8AB76E|690600  |      ;
                       TAY                                  ;8AB771|A8      |      ;
                       BRA -                                ;8AB772|80D7    |8AB74B;
 
                     + PLB                                  ;8AB774|AB      |      ;
                       RTL                                  ;8AB775|6B      |      ;
 
       CODE_FN_8AB776:
                       LDA.W Board,Y                        ;8AB776|B97C0F  |8A0F7C;
                       BEQ +                                ;8AB779|F00D    |8AB788;
                       AND.W #$00FF                         ;8AB77B|29FF00  |      ;
                       ORA.W #$1000                         ;8AB77E|090010  |      ;
                       STA.W Board,Y                        ;8AB781|997C0F  |8A0F7C;
                       JSL.L CODE_FL_85851D                 ;8AB784|221D8585|85851D;
 
                     + RTS                                  ;8AB788|60      |      ;
                       PHB                                  ;8AB789|8B      |      ;
                       PHK                                  ;8AB78A|4B      |      ;
                       PLB                                  ;8AB78B|AB      |      ;
                       REP #$30                             ;8AB78C|C230    |      ;
                       LDA.B $A7                            ;8AB78E|A5A7    |0000A7;
                       LSR A                                ;8AB790|4A      |      ;
                       BCC +                                ;8AB791|900C    |8AB79F;
                       JSL.L CODE_FL_80B0C1                 ;8AB793|22C1B080|80B0C1;
                       LDA.W $0366                          ;8AB797|AD6603  |8A0366;
                       BNE +                                ;8AB79A|D003    |8AB79F;
                       CLC                                  ;8AB79C|18      |      ;
                       PLB                                  ;8AB79D|AB      |      ;
                       RTL                                  ;8AB79E|6B      |      ;
 
                     + PHB                                  ;8AB79F|8B      |      ;
                       PEA.W UNREACH_8A8200                 ;8AB7A0|F40082  |8A8200;
                       PLB                                  ;8AB7A3|AB      |      ;
                       PLB                                  ;8AB7A4|AB      |      ;
                       LDY.W $041C                          ;8AB7A5|AC1C04  |82041C;
                       LDA.W DATA8_828FFB,Y                 ;8AB7A8|B9FB8F  |828FFB;
                       BEQ +                                ;8AB7AB|F00C    |8AB7B9;
                       CMP.W #$8000                         ;8AB7AD|C90080  |      ;
                       BEQ ++                               ;8AB7B0|F00D    |8AB7BF;
                       CLC                                  ;8AB7B2|18      |      ;
                       ADC.W $0404                          ;8AB7B3|6D0404  |820404;
                       STA.W $0404                          ;8AB7B6|8D0404  |820404;
 
                     + INC.W $041C                          ;8AB7B9|EE1C04  |82041C;
                       INC.W $041C                          ;8AB7BC|EE1C04  |82041C;
 
                    ++ SEC                                  ;8AB7BF|38      |      ;
                       PLB                                  ;8AB7C0|AB      |      ;
                       PLB                                  ;8AB7C1|AB      |      ;
                       RTL                                  ;8AB7C2|6B      |      ;
 
       CODE_FL_8AB7C3:
                       PHB                                  ;8AB7C3|8B      |      ;
                       PHK                                  ;8AB7C4|4B      |      ;
                       PLB                                  ;8AB7C5|AB      |      ;
                       REP #$30                             ;8AB7C6|C230    |      ;
                       STX.B $00                            ;8AB7C8|8600    |000000;
                       TYA                                  ;8AB7CA|98      |      ;
                       ASL A                                ;8AB7CB|0A      |      ;
                       ASL A                                ;8AB7CC|0A      |      ;
                       ASL A                                ;8AB7CD|0A      |      ;
                       ADC.B $00                            ;8AB7CE|6500    |000000;
                       ASL A                                ;8AB7D0|0A      |      ;
                       TAY                                  ;8AB7D1|A8      |      ;
                       LDA.W Board,Y                        ;8AB7D2|B97C0F  |8A0F7C;
                       BEQ +                                ;8AB7D5|F004    |8AB7DB;
                       JSL.L CODE_FL_8586E1                 ;8AB7D7|22E18685|8586E1;
 
                     + PLB                                  ;8AB7DB|AB      |      ;
                       RTL                                  ;8AB7DC|6B      |      ;
                       PHB                                  ;8AB7DD|8B      |      ;
                       PHK                                  ;8AB7DE|4B      |      ;
                       PLB                                  ;8AB7DF|AB      |      ;
                       REP #$30                             ;8AB7E0|C230    |      ;
                       STX.B $00                            ;8AB7E2|8600    |000000;
                       TYA                                  ;8AB7E4|98      |      ;
                       ASL A                                ;8AB7E5|0A      |      ;
                       ASL A                                ;8AB7E6|0A      |      ;
                       ASL A                                ;8AB7E7|0A      |      ;
                       ADC.B $00                            ;8AB7E8|6500    |000000;
                       ASL A                                ;8AB7EA|0A      |      ;
                       TAY                                  ;8AB7EB|A8      |      ;
                       LDA.W Board,Y                        ;8AB7EC|B97C0F  |8A0F7C;
                       BEQ +                                ;8AB7EF|F007    |8AB7F8;
                       STA.W Board,Y                        ;8AB7F1|997C0F  |8A0F7C;
                       JSL.L CODE_FL_85851D                 ;8AB7F4|221D8585|85851D;
 
                     + PLB                                  ;8AB7F8|AB      |      ;
                       RTL                                  ;8AB7F9|6B      |      ;
 
                       PHP                                  ;8AB7FA|08      |      ;
                       REP #$30                             ;8AB7FB|C230    |      ;
                       LDA.W #$0001                         ;8AB7FD|A90100  |      ;
                       STA.L $7E9432                        ;8AB800|8F32947E|7E9432;
                       PLP                                  ;8AB804|28      |      ;
                       RTL                                  ;8AB805|6B      |      ;
                       PHP                                  ;8AB806|08      |      ;
                       REP #$30                             ;8AB807|C230    |      ;
                       LDA.W #$0000                         ;8AB809|A90000  |      ;
                       STA.L $7E9432                        ;8AB80C|8F32947E|7E9432;
                       PLP                                  ;8AB810|28      |      ;
                       RTL                                  ;8AB811|6B      |      ;
                       PHB                                  ;8AB812|8B      |      ;
                       PHK                                  ;8AB813|4B      |      ;
                       PLB                                  ;8AB814|AB      |      ;
                       PHP                                  ;8AB815|08      |      ;
                       REP #$30                             ;8AB816|C230    |      ;
                       LDA.W #$990F                         ;8AB818|A90F99  |      ;
                       STA.W $03F2                          ;8AB81B|8DF203  |8A03F2;
                       LDY.W #$00C4                         ;8AB81E|A0C400  |      ;
                       LDA.W #$0007                         ;8AB821|A90700  |      ;
                       STA.W Board,Y                        ;8AB824|997C0F  |8A0F7C;
                       JSL.L CODE_FL_85851D                 ;8AB827|221D8585|85851D;
                       LDY.W #$00D6                         ;8AB82B|A0D600  |      ;
                       LDA.W #$0007                         ;8AB82E|A90700  |      ;
                       STA.W Board,Y                        ;8AB831|997C0F  |8A0F7C;
                       JSL.L CODE_FL_85851D                 ;8AB834|221D8585|85851D;
                       LDY.W #$00E8                         ;8AB838|A0E800  |      ;
                       LDA.W #$0007                         ;8AB83B|A90700  |      ;
                       STA.W Board,Y                        ;8AB83E|997C0F  |8A0F7C;
                       JSL.L CODE_FL_85851D                 ;8AB841|221D8585|85851D;
                       PLP                                  ;8AB845|28      |      ;
                       PLB                                  ;8AB846|AB      |      ;
                       RTL                                  ;8AB847|6B      |      ;
                       PHB                                  ;8AB848|8B      |      ;
                       PHK                                  ;8AB849|4B      |      ;
                       PLB                                  ;8AB84A|AB      |      ;
                       PHP                                  ;8AB84B|08      |      ;
                       REP #$30                             ;8AB84C|C230    |      ;
                       LDA.W #$000C                         ;8AB84E|A90C00  |      ;
                       STA.B $00                            ;8AB851|8500    |000000;
                       STA.B $02                            ;8AB853|8502    |000002;
                       LDA.W #$0018                         ;8AB855|A91800  |      ;
                       STA.B $04                            ;8AB858|8504    |000004;
                       LDX.W #$00E6                         ;8AB85A|A2E600  |      ;
                       STX.B $06                            ;8AB85D|8606    |000006;
 
       CODE_JP_8AB85F:
                       LDA.W #$0000                         ;8AB85F|A90000  |      ;
 
                     - STA.L $7E2000,X                      ;8AB862|9F00207E|7E2000;
                       INX                                  ;8AB866|E8      |      ;
                       INX                                  ;8AB867|E8      |      ;
                       DEC.B $00                            ;8AB868|C600    |000000;
                       BNE -                                ;8AB86A|D0F6    |8AB862;
                       LDA.B $02                            ;8AB86C|A502    |000002;
                       STA.B $00                            ;8AB86E|8500    |000000;
                       DEC.B $04                            ;8AB870|C604    |000004;
                       BEQ +                                ;8AB872|F00C    |8AB880;
                       LDA.B $06                            ;8AB874|A506    |000006;
                       CLC                                  ;8AB876|18      |      ;
                       ADC.W #$0040                         ;8AB877|694000  |      ;
                       STA.B $06                            ;8AB87A|8506    |000006;
                       TAX                                  ;8AB87C|AA      |      ;
                       JMP.W CODE_JP_8AB85F                 ;8AB87D|4C5FB8  |8AB85F;
 
                     + PLP                                  ;8AB880|28      |      ;
                       PLB                                  ;8AB881|AB      |      ;
                       RTL                                  ;8AB882|6B      |      ;
 
     TitleScreen_Init:
                       JSL.L BlankScreen                    ;8AB883|22F79C80|809CF7;
                       JSL.L CODE_FL_809C8A                 ;8AB887|228A9C80|809C8A;
                       JSR.W CODE_FN_8ABB58                 ;8AB88B|2058BB  |8ABB58;
                       JSL.L CODE_FL_80A145                 ;8AB88E|2245A180|80A145;
                       JSL.L CODE_FL_8A881F                 ;8AB892|221F888A|8A881F;
                       LDA.W #$000A                         ;8AB896|A90A00  |      ;
                       STA.B $AF                            ;8AB899|85AF    |0000AF;
                       LDA.W #$0002                         ;8AB89B|A90200  |      ;
                       STA.B $B1                            ;8AB89E|85B1    |0000B1;
                       LDA.W #$0001                         ;8AB8A0|A90100  |      ;
                       STA.L $7E6610                        ;8AB8A3|8F10667E|7E6610;
                       LDA.W #$0000                         ;8AB8A7|A90000  |      ;
                       STA.L GameMode                       ;8AB8AA|8FFE387E|7E38FE;
                       LDA.W #$FFFF                         ;8AB8AE|A9FFFF  |      ;
                       STA.W $02A8                          ;8AB8B1|8DA802  |8A02A8;
                       LDA.W #$0001                         ;8AB8B4|A90100  |      ;
                       STA.L $7E933D                        ;8AB8B7|8F3D937E|7E933D;
                       JSL.L StartDecompression             ;8AB8BB|222DBB80|80BB2D;
                       dl CompGFX_TitleScreenForegroundYoshi;8AB8BF|        |97DC9A;
                       dl $7F5D00                           ;8AB8C2|        |7F5D00;
                       PHB                                  ;8AB8C5|8B      |      ;
                       PHK                                  ;8AB8C6|4B      |      ;
                       PLB                                  ;8AB8C7|AB      |      ;
                       LDY.W #$B8D2                         ;8AB8C8|A0D2B8  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AB8CB|22CAA080|80A0CA;
                       PLB                                  ;8AB8CF|AB      |      ;
                       BRA +                                ;8AB8D0|8008    |8AB8DA;
                       db $00,$5D,$7F,$00,$80,$80,$00,$20   ;8AB8D2|        |      ;
 
                     + JSL.L StartDecompression             ;8AB8DA|222DBB80|80BB2D;
                       dl DATA8_98AA62                      ;8AB8DE|        |98AA62;
                       dl $7F5D00                           ;8AB8E1|        |7F5D00;
                       PHB                                  ;8AB8E4|8B      |      ;
                       PHK                                  ;8AB8E5|4B      |      ;
                       PLB                                  ;8AB8E6|AB      |      ;
                       LDY.W #$B8F1                         ;8AB8E7|A0F1B8  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AB8EA|22CAA080|80A0CA;
                       PLB                                  ;8AB8EE|AB      |      ;
                       BRA +                                ;8AB8EF|8008    |8AB8F9;
                       db $00,$5D,$7F,$00,$2E,$80,$00,$00   ;8AB8F1|        |      ;
 
                     + JSL.L StartDecompression             ;8AB8F9|222DBB80|80BB2D;
                       dl DATA8_98C0FE                      ;8AB8FD|        |98C0FE;
                       dl $7E86F6                           ;8AB900|        |7E86F6;
                       LDA.W #$1485                         ;8AB903|A98514  |      ;
                       STA.L $7E8792                        ;8AB906|8F92877E|7E8792;
                       LDA.W #$6F7B                         ;8AB90A|A97B6F  |      ;
                       STA.L $7E8710                        ;8AB90D|8F10877E|7E8710;
                       LDA.W #$7C00                         ;8AB911|A9007C  |      ;
                       STA.L $7E8712                        ;8AB914|8F12877E|7E8712;
                       PHB                                  ;8AB918|8B      |      ;
                       PHK                                  ;8AB919|4B      |      ;
                       PLB                                  ;8AB91A|AB      |      ;
                       LDY.W #$B925                         ;8AB91B|A025B9  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8AB91E|227FA080|80A07F;
                       PLB                                  ;8AB922|AB      |      ;
                       BRA +                                ;8AB923|8006    |8AB92B;
                       db $F6,$86,$7E,$00,$02,$00           ;8AB925|        |      ;
 
                     + JSL.L StartDecompression             ;8AB92B|222DBB80|80BB2D;
                       dl CompGFX_PushAnyKeyTimeOver        ;8AB92F|        |8CE813;
                       dl $7F5D00                           ;8AB932|        |7F5D00;
                       PHB                                  ;8AB935|8B      |      ;
                       PHK                                  ;8AB936|4B      |      ;
                       PLB                                  ;8AB937|AB      |      ;
                       LDY.W #$B942                         ;8AB938|A042B9  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AB93B|22CAA080|80A0CA;
                       PLB                                  ;8AB93F|AB      |      ;
                       BRA +                                ;8AB940|8008    |8AB94A;
                       db $00,$61,$7F,$00,$02,$80,$00,$1C   ;8AB942|        |      ;
 
                     + JSL.L StartDecompression             ;8AB94A|222DBB80|80BB2D;
                       dl DATA8_8DFECA                      ;8AB94E|        |8DFECA;
                       dl $7F5D00                           ;8AB951|        |7F5D00;
                       PHB                                  ;8AB954|8B      |      ;
                       PHK                                  ;8AB955|4B      |      ;
                       PLB                                  ;8AB956|AB      |      ;
                       LDY.W #$B961                         ;8AB957|A061B9  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AB95A|22CAA080|80A0CA;
                       PLB                                  ;8AB95E|AB      |      ;
                       BRA +                                ;8AB95F|8008    |8AB969;
                       db $00,$5D,$7F,$00,$04,$80,$00,$1D   ;8AB961|        |      ;
 
                     + LDX.W #$0FFE                         ;8AB969|A2FE0F  |      ;
                       LDA.W #$0000                         ;8AB96C|A90000  |      ;
 
                     - STA.L $7F5D00,X                      ;8AB96F|9F005D7F|7F5D00;
                       DEX                                  ;8AB973|CA      |      ;
                       DEX                                  ;8AB974|CA      |      ;
                       BPL -                                ;8AB975|10F8    |8AB96F;
                       JSL.L StartDecompression             ;8AB977|222DBB80|80BB2D;
                       dl DATA8_98C2F2                      ;8AB97B|        |98C2F2;
                       dl $7F67C0                           ;8AB97E|        |7F67C0;
                       PHB                                  ;8AB981|8B      |      ;
                       PHK                                  ;8AB982|4B      |      ;
                       PLB                                  ;8AB983|AB      |      ;
                       LDY.W #$B98E                         ;8AB984|A08EB9  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AB987|22CAA080|80A0CA;
                       PLB                                  ;8AB98B|AB      |      ;
                       BRA +                                ;8AB98C|8008    |8AB996;
                       db $00,$5D,$7F,$00,$10,$80,$00,$70   ;8AB98E|        |      ;
 
                     + JSL.L StartDecompression             ;8AB996|222DBB80|80BB2D;
                       dl DATA8_98C2F2                      ;8AB99A|        |98C2F2;
                       dl $7E22C0                           ;8AB99D|        |7E22C0;
                       JSL.L StartDecompression             ;8AB9A0|222DBB80|80BB2D;
                       dl DATA8_98C40F                      ;8AB9A4|        |98C40F;
                       dl $7E2800                           ;8AB9A7|        |7E2800;
                       PHB                                  ;8AB9AA|8B      |      ;
                       PHK                                  ;8AB9AB|4B      |      ;
                       PLB                                  ;8AB9AC|AB      |      ;
                       LDY.W #$B9B7                         ;8AB9AD|A0B7B9  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AB9B0|22CAA080|80A0CA;
                       PLB                                  ;8AB9B4|AB      |      ;
                       BRA +                                ;8AB9B5|8008    |8AB9BF;
                       db $00,$28,$7E,$00,$08,$80,$00,$78   ;8AB9B7|        |      ;
 
                     + JSL.L StartDecompression             ;8AB9BF|222DBB80|80BB2D;
                       dl DATA8_98C85B                      ;8AB9C3|        |98C85B;
                       dl $7F5D00                           ;8AB9C6|        |7F5D00;
                       PHB                                  ;8AB9C9|8B      |      ;
                       PHK                                  ;8AB9CA|4B      |      ;
                       PLB                                  ;8AB9CB|AB      |      ;
                       LDY.W #$B9D6                         ;8AB9CC|A0D6B9  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AB9CF|22CAA080|80A0CA;
                       PLB                                  ;8AB9D3|AB      |      ;
                       BRA +                                ;8AB9D4|8008    |8AB9DE;
                       db $00,$5D,$7F,$00,$07,$80,$00,$60   ;8AB9D6|        |      ;
 
                     + JSL.L StartDecompression             ;8AB9DE|222DBB80|80BB2D;
                       dl DATA8_98CD91                      ;8AB9E2|        |98CD91;
                       dl $7E3000                           ;8AB9E5|        |7E3000;
                       PHB                                  ;8AB9E8|8B      |      ;
                       PHK                                  ;8AB9E9|4B      |      ;
                       PLB                                  ;8AB9EA|AB      |      ;
                       LDY.W #$B9F5                         ;8AB9EB|A0F5B9  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AB9EE|22CAA080|80A0CA;
                       PLB                                  ;8AB9F2|AB      |      ;
                       BRA +                                ;8AB9F3|8008    |8AB9FD;
                       db $00,$30,$7E,$00,$08,$80,$00,$7C   ;8AB9F5|        |      ;
 
                     + SEP #$20                             ;8AB9FD|E220    |      ;
                       LDA.B #$41                           ;8AB9FF|A941    |      ;
                       STA.W DMA6PARAM                      ;8ABA01|8D6043  |8A4360;
                       LDA.B #$26                           ;8ABA04|A926    |      ;
                       STA.W DMA6REG                        ;8ABA06|8D6143  |8A4361;
                       LDA.B #$1F                           ;8ABA09|A91F    |      ;
                       STA.W DMA6ADDRL                      ;8ABA0B|8D6243  |8A4362;
                       LDA.B #$BB                           ;8ABA0E|A9BB    |      ;
                       STA.W DMA6ADDRM                      ;8ABA10|8D6343  |8A4363;
                       LDA.B #$8A                           ;8ABA13|A98A    |      ;
                       STA.W DMA6ADDRH                      ;8ABA15|8D6443  |8A4364;
                       LDA.B #$7E                           ;8ABA18|A97E    |      ;
                       STA.W HDMA6BANK                      ;8ABA1A|8D6743  |8A4367;
                       REP #$20                             ;8ABA1D|C220    |      ;
                       LDY.W #$0010                         ;8ABA1F|A01000  |      ;
                       LDX.W #$0000                         ;8ABA22|A20000  |      ;
 
                     - LDA.L DATA8_8ABB2C,X                 ;8ABA25|BF2CBB8A|8ABB2C;
                       STA.L $7E633B,X                      ;8ABA29|9F3B637E|7E633B;
                       INX                                  ;8ABA2D|E8      |      ;
                       DEY                                  ;8ABA2E|88      |      ;
                       INX                                  ;8ABA2F|E8      |      ;
                       DEY                                  ;8ABA30|88      |      ;
                       BNE -                                ;8ABA31|D0F2    |8ABA25;
                       SEP #$20                             ;8ABA33|E220    |      ;
                       LDA.B #$02                           ;8ABA35|A902    |      ;
                       STA.W DMA5PARAM                      ;8ABA37|8D5043  |8A4350;
                       LDA.B #$0E                           ;8ABA3A|A90E    |      ;
                       STA.W DMA5REG                        ;8ABA3C|8D5143  |8A4351;
                       LDA.B #$3B                           ;8ABA3F|A93B    |      ;
                       STA.W DMA5ADDRL                      ;8ABA41|8D5243  |8A4352;
                       LDA.B #$63                           ;8ABA44|A963    |      ;
                       STA.W DMA5ADDRM                      ;8ABA46|8D5343  |8A4353;
                       LDA.B #$7E                           ;8ABA49|A97E    |      ;
                       STA.W DMA5ADDRH                      ;8ABA4B|8D5443  |8A4354;
                       REP #$20                             ;8ABA4E|C220    |      ;
                       JSL.L StartDecompression             ;8ABA50|222DBB80|80BB2D;
                       dl DATA8_98C271                      ;8ABA54|        |98C271;
                       dl $7E4C1C                           ;8ABA57|        |7E4C1C;
                       JSL.L StartDecompression             ;8ABA5A|222DBB80|80BB2D;
                       dl DATA8_98C2A9                      ;8ABA5E|        |98C2A9;
                       dl $7E4E1C                           ;8ABA61|        |7E4E1C;
                       SEP #$20                             ;8ABA64|E220    |      ;
                       LDA.B #$43                           ;8ABA66|A943    |      ;
                       STA.W DMA4PARAM                      ;8ABA68|8D4043  |8A4340;
                       LDA.B #$21                           ;8ABA6B|A921    |      ;
                       STA.W DMA4REG                        ;8ABA6D|8D4143  |8A4341;
                       LDA.B #$09                           ;8ABA70|A909    |      ;
                       STA.W DMA4ADDRL                      ;8ABA72|8D4243  |8A4342;
                       LDA.B #$02                           ;8ABA75|A902    |      ;
                       STA.W DMA4ADDRM                      ;8ABA77|8D4343  |8A4343;
                       LDA.B #$00                           ;8ABA7A|A900    |      ;
                       STA.W DMA4ADDRH                      ;8ABA7C|8D4443  |8A4344;
                       LDA.B #$7E                           ;8ABA7F|A97E    |      ;
                       STA.W HDMA4BANK                      ;8ABA81|8D4743  |8A4347;
                       REP #$20                             ;8ABA84|C220    |      ;
                       JSL.L CODE_FL_80B38F                 ;8ABA86|228FB380|80B38F;
                       SEP #$20                             ;8ABA8A|E220    |      ;
                       LDA.B #$70                           ;8ABA8C|A970    |      ;
                       TSB.W $021E                          ;8ABA8E|0C1E02  |8A021E;
                       LDA.B #$80                           ;8ABA91|A980    |      ;
                       STA.L $7E633F                        ;8ABA93|8F3F637E|7E633F;
                       REP #$20                             ;8ABA97|C220    |      ;
                       JSL.L StartDecompression             ;8ABA99|222DBB80|80BB2D;
                       dl DATA8_94AB19                      ;8ABA9D|        |94AB19;
                       dl $7E533B                           ;8ABAA0|        |7E533B;
                       LDA.W #$7E00                         ;8ABAA3|A9007E  |      ;
                       STA.W $19BD                          ;8ABAA6|8DBD19  |8A19BD;
                       LDA.W #$533B                         ;8ABAA9|A93B53  |      ;
                       STA.W $19BC                          ;8ABAAC|8DBC19  |8A19BC;
                       JSL.L CODE_FL_899DE6                 ;8ABAAF|22E69D89|899DE6;
                       LDA.W #$7E00                         ;8ABAB3|A9007E  |      ;
                       STA.W $19BD                          ;8ABAB6|8DBD19  |8A19BD;
                       LDA.W #$533B                         ;8ABAB9|A93B53  |      ;
                       STA.W $19BC                          ;8ABABC|8DBC19  |8A19BC;
                       LDX.W #$0000                         ;8ABABF|A20000  |      ;
                       LDY.W #$0000                         ;8ABAC2|A00000  |      ;
                       JSL.L CODE_FL_899E35                 ;8ABAC5|22359E89|899E35;
                       LDX.W #$0001                         ;8ABAC9|A20100  |      ;
                       LDY.W #$0001                         ;8ABACC|A00100  |      ;
                       JSL.L CODE_FL_899E35                 ;8ABACF|22359E89|899E35;
                       LDX.W #$0002                         ;8ABAD3|A20200  |      ;
                       LDY.W #$0002                         ;8ABAD6|A00200  |      ;
                       JSL.L CODE_FL_899E35                 ;8ABAD9|22359E89|899E35;
                       JSL.L CODE_FL_8ABF0B                 ;8ABADD|220BBF8A|8ABF0B;
                       JSL.L CODE_FL_8AC1B7                 ;8ABAE1|22B7C18A|8AC1B7;
                       JSL.L CODE_FL_848BE5                 ;8ABAE5|22E58B84|848BE5;
                       LDA.W #$0001                         ;8ABAE9|A90100  |      ;
                       STA.W $199C                          ;8ABAEC|8D9C19  |8A199C;
                       LDA.W #$00D1                         ;8ABAEF|A9D100  |      ;
                       STA.W $1986                          ;8ABAF2|8D8619  |8A1986;
                       LDA.W #$0000                         ;8ABAF5|A90000  |      ;
                       STA.L $7E6618                        ;8ABAF8|8F18667E|7E6618;
                       STA.L $7E661E                        ;8ABAFC|8F1E667E|7E661E;
                       STA.L $7E661A                        ;8ABB00|8F1A667E|7E661A;
                       STA.L $7E935B                        ;8ABB04|8F5B937E|7E935B;
                       STA.L $7E662C                        ;8ABB08|8F2C667E|7E662C;
                       STA.L $7E6630                        ;8ABB0C|8F30667E|7E6630;
                       STA.L $7E6632                        ;8ABB10|8F32667E|7E6632;
                       JSR.W CODE_FN_8AD1E2                 ;8ABB14|20E2D1  |8AD1E2;
                       JSL.L CODE_FL_809D0B                 ;8ABB17|220B9D80|809D0B;
                       INC.W Game_State_State               ;8ABB1B|EEA202  |8A02A2;
                       RTS                                  ;8ABB1E|60      |      ;
                       db $88,$A3,$D5,$E8,$B3,$D5,$E7,$83   ;8ABB1F|        |      ;
                       db $D6,$A8,$51,$D7,$00               ;8ABB27|        |      ;
 
         DATA8_8ABB2C:
                       db $5A,$00,$00,$01,$00,$00,$00       ;8ABB2C|        |      ;
 
          CODE_8ABB33:
                       LDA.L $7E661A                        ;8ABB33|AF1A667E|7E661A;
                       BNE +                                ;8ABB37|D014    |8ABB4D;
                       LDA.L $7E6622                        ;8ABB39|AF22667E|7E6622;
                       BEQ ++                               ;8ABB3D|F018    |8ABB57;
                       LDA.L $7E633F                        ;8ABB3F|AF3F637E|7E633F;
                       INC A                                ;8ABB43|1A      |      ;
                       STA.L $7E633F                        ;8ABB44|8F3F637E|7E633F;
                       CMP.W #$0100                         ;8ABB48|C90001  |      ;
                       BNE ++                               ;8ABB4B|D00A    |8ABB57;
 
                     + LDA.W #$0000                         ;8ABB4D|A90000  |      ;
                       STA.L $7E633F                        ;8ABB50|8F3F637E|7E633F;
                       INC.W Game_State_State               ;8ABB54|EEA202  |8A02A2;
 
                    ++ RTS                                  ;8ABB57|60      |      ;
 
       CODE_FN_8ABB58:
                       JSL.L CODE_FL_809E38                 ;8ABB58|22389E80|809E38;
                       LDA.W #$0000                         ;8ABB5C|A90000  |      ;
                       JSL.L CODE_FL_80A1CF                 ;8ABB5F|22CFA180|80A1CF;
                       LDA.W #$0000                         ;8ABB63|A90000  |      ;
                       JSL.L CODE_FL_80A1E0                 ;8ABB66|22E0A180|80A1E0;
                       LDA.W #$0000                         ;8ABB6A|A90000  |      ;
                       JSL.L CODE_FL_80A1F1                 ;8ABB6D|22F1A180|80A1F1;
                       SEP #$30                             ;8ABB71|E230    |      ;
                       LDA.B #$80                           ;8ABB73|A980    |      ;
                       STA.W $01B6                          ;8ABB75|8DB601  |8A01B6;
                       LDA.B #$09                           ;8ABB78|A909    |      ;
                       STA.W $01BA                          ;8ABB7A|8DBA01  |8A01BA;
                       LDA.B #$72                           ;8ABB7D|A972    |      ;
                       STA.W $01BC                          ;8ABB7F|8DBC01  |8A01BC;
                       LDA.B #$78                           ;8ABB82|A978    |      ;
                       STA.W $01BD                          ;8ABB84|8DBD01  |8A01BD;
                       LDA.B #$7C                           ;8ABB87|A97C    |      ;
                       STA.W $01BE                          ;8ABB89|8DBE01  |8A01BE;
                       STZ.W $01BF                          ;8ABB8C|9CBF01  |8A01BF;
                       LDA.B #$22                           ;8ABB8F|A922    |      ;
                       STA.W $01C0                          ;8ABB91|8DC001  |8A01C0;
                       LDA.B #$06                           ;8ABB94|A906    |      ;
                       STA.W $01C1                          ;8ABB96|8DC101  |8A01C1;
                       STZ.W $01B7                          ;8ABB99|9CB701  |8A01B7;
                       STZ.W BG1HOFS                        ;8ABB9C|9C0D21  |8A210D;
                       STZ.W BG1HOFS                        ;8ABB9F|9C0D21  |8A210D;
                       STZ.W BG1VOFS                        ;8ABBA2|9C0E21  |8A210E;
                       STZ.W BG1VOFS                        ;8ABBA5|9C0E21  |8A210E;
                       STZ.W BG2HOFS                        ;8ABBA8|9C0F21  |8A210F;
                       STZ.W BG2HOFS                        ;8ABBAB|9C0F21  |8A210F;
                       STZ.W BG2VOFS                        ;8ABBAE|9C1021  |8A2110;
                       STZ.W BG2VOFS                        ;8ABBB1|9C1021  |8A2110;
                       STZ.W BG3HOFS                        ;8ABBB4|9C1121  |8A2111;
                       STZ.W BG3HOFS                        ;8ABBB7|9C1121  |8A2111;
                       STZ.W BG3VOFS                        ;8ABBBA|9C1221  |8A2112;
                       STZ.W BG3VOFS                        ;8ABBBD|9C1221  |8A2112;
                       STZ.W BG4HOFS                        ;8ABBC0|9C1321  |8A2113;
                       STZ.W BG4HOFS                        ;8ABBC3|9C1321  |8A2113;
                       STZ.W BG4VOFS                        ;8ABBC6|9C1421  |8A2114;
                       STZ.W BG4VOFS                        ;8ABBC9|9C1421  |8A2114;
                       STZ.W $01D5                          ;8ABBCC|9CD501  |8A01D5;
                       STZ.W $01D6                          ;8ABBCF|9CD601  |8A01D6;
                       LDA.B #$02                           ;8ABBD2|A902    |      ;
                       STA.W $01D5                          ;8ABBD4|8DD501  |8A01D5;
                       STZ.W VMAINC                         ;8ABBD7|9C1521  |8A2115;
                       STZ.W $01C2                          ;8ABBDA|9CC201  |8A01C2;
                       STZ.W $01C3                          ;8ABBDD|9CC301  |8A01C3;
                       STZ.W $01C4                          ;8ABBE0|9CC401  |8A01C4;
                       STZ.W $01C5                          ;8ABBE3|9CC501  |8A01C5;
                       STZ.W $01C6                          ;8ABBE6|9CC601  |8A01C6;
                       STZ.W $01C7                          ;8ABBE9|9CC701  |8A01C7;
                       STZ.W $01C8                          ;8ABBEC|9CC801  |8A01C8;
                       LDA.B #$30                           ;8ABBEF|A930    |      ;
                       STA.W $01C9                          ;8ABBF1|8DC901  |8A01C9;
                       STZ.W $01CA                          ;8ABBF4|9CCA01  |8A01CA;
                       LDA.B #$20                           ;8ABBF7|A920    |      ;
                       STA.W $01DB                          ;8ABBF9|8DDB01  |8A01DB;
                       STZ.W $01E0                          ;8ABBFC|9CE001  |8A01E0;
                       STZ.W $01E1                          ;8ABBFF|9CE101  |8A01E1;
                       LDA.B #$13                           ;8ABC02|A913    |      ;
                       STA.W $01E2                          ;8ABC04|8DE201  |8A01E2;
                       STZ.W $01E3                          ;8ABC07|9CE301  |8A01E3;
                       STZ.W $01E4                          ;8ABC0A|9CE401  |8A01E4;
                       STZ.W $01E5                          ;8ABC0D|9CE501  |8A01E5;
                       STZ.W $01DC                          ;8ABC10|9CDC01  |8A01DC;
                       STZ.W $01DE                          ;8ABC13|9CDE01  |8A01DE;
                       STZ.W $01DD                          ;8ABC16|9CDD01  |8A01DD;
                       STZ.W $01DF                          ;8ABC19|9CDF01  |8A01DF;
                       LDA.B #$20                           ;8ABC1C|A920    |      ;
                       STA.W $01E6                          ;8ABC1E|8DE601  |8A01E6;
                       LDA.B #$B2                           ;8ABC21|A9B2    |      ;
                       STA.W $01E7                          ;8ABC23|8DE701  |8A01E7;
                       LDA.B #$FF                           ;8ABC26|A9FF    |      ;
                       STA.W $01E8                          ;8ABC28|8DE801  |8A01E8;
                       STA.W $01E9                          ;8ABC2B|8DE901  |8A01E9;
                       STA.W $01EA                          ;8ABC2E|8DEA01  |8A01EA;
                       STZ.W CGADD                          ;8ABC31|9C2121  |8A2121;
                       STZ.W $01EB                          ;8ABC34|9CEB01  |8A01EB;
                       LDA.B #$81                           ;8ABC37|A981    |      ;
                       STA.W $01EC                          ;8ABC39|8DEC01  |8A01EC;
                       STZ.W MDMAEN                         ;8ABC3C|9C0B42  |8A420B;
                       STZ.W $01F1                          ;8ABC3F|9CF101  |8A01F1;
                       STZ.W $021E                          ;8ABC42|9C1E02  |8A021E;
                       STZ.W $01F1                          ;8ABC45|9CF101  |8A01F1;
                       STZ.W HDMAEN                         ;8ABC48|9C0C42  |8A420C;
                       REP #$30                             ;8ABC4B|C230    |      ;
                       RTS                                  ;8ABC4D|60      |      ;
 
          CODE_8ABC4E:
                       LDA.L $7E661A                        ;8ABC4E|AF1A667E|7E661A;
                       BEQ +                                ;8ABC52|F01D    |8ABC71;
                       LDA.B $B7                            ;8ABC54|A5B7    |0000B7;
                       ORA.B $B9                            ;8ABC56|05B9    |0000B9;
                       BEQ +                                ;8ABC58|F017    |8ABC71;
                       LDA.W #$0000                         ;8ABC5A|A90000  |      ;
                       STA.L $7E6612                        ;8ABC5D|8F12667E|7E6612;
                       LDA.W #$C905                         ;8ABC61|A905C9  |      ;
                       STA.L $7E6614                        ;8ABC64|8F14667E|7E6614;
                       LDA.W #$0005                         ;8ABC68|A90500  |      ;
                       STA.W $1988                          ;8ABC6B|8D8819  |8A1988;
                       INC.W Game_State_State               ;8ABC6E|EEA202  |8A02A2;
 
                     + RTS                                  ;8ABC71|60      |      ;
 
TitleScreen_ExitToMenu:
                       LDY.W #$0001                         ;8ABC72|A00100  |      ;
                       JSL.L DoFadeOut                      ;8ABC75|2218AF80|80AF18;
                       BCC +                                ;8ABC79|901F    |8ABC9A;
                       SEP #$20                             ;8ABC7B|E220    |      ;
                       STZ.W $01D5                          ;8ABC7D|9CD501  |8A01D5;
                       REP #$20                             ;8ABC80|C220    |      ;
                       LDA.W #$0001                         ;8ABC82|A90100  |      ;
                       STA.W Game_State                     ;8ABC85|8DA002  |8A02A0;
                       STZ.W Game_State_State               ;8ABC88|9CA202  |8A02A2;
                       LDA.W #$0000                         ;8ABC8B|A90000  |      ;
                       STA.L $7E6610                        ;8ABC8E|8F10667E|7E6610;
                       JSL.L CODE_FL_86D7D8                 ;8ABC92|22D8D786|86D7D8;
                       JSL.L CODE_FL_80A145                 ;8ABC96|2245A180|80A145;
 
                     + REP #$20                             ;8ABC9A|C220    |      ;
                       RTS                                  ;8ABC9C|60      |      ;
 
TitleScreen_ExitToDemo:
                       LDY.W #$0001                         ;8ABC9D|A00100  |      ;
                       JSL.L DoFadeOut                      ;8ABCA0|2218AF80|80AF18;
                       BCC +                                ;8ABCA4|900F    |8ABCB5;
                       SEP #$20                             ;8ABCA6|E220    |      ;
                       STZ.W $01D5                          ;8ABCA8|9CD501  |8A01D5;
                       REP #$20                             ;8ABCAB|C220    |      ;
                       JSL.L CODE_FL_80AD35                 ;8ABCAD|2235AD80|80AD35;
                       JSL.L CODE_FL_80A145                 ;8ABCB1|2245A180|80A145;
 
                     + REP #$20                             ;8ABCB5|C220    |      ;
                       RTS                                  ;8ABCB7|60      |      ;
 
       CODE_FN_8ABCB8:
                       LDA.L $7E6632                        ;8ABCB8|AF32667E|7E6632;
                       BEQ CODE_8ABCC5                      ;8ABCBC|F007    |8ABCC5;
                       DEC A                                ;8ABCBE|3A      |      ;
                       STA.L $7E6632                        ;8ABCBF|8F32667E|7E6632;
                       BRA +                                ;8ABCC3|8054    |8ABD19;
 
          CODE_8ABCC5:
                       LDA.L $7E6630                        ;8ABCC5|AF30667E|7E6630;
                       ASL A                                ;8ABCC9|0A      |      ;
                       ASL A                                ;8ABCCA|0A      |      ;
                       TAX                                  ;8ABCCB|AA      |      ;
                       LDA.W DATA8_8ABD2D,X                 ;8ABCCC|BD2DBD  |8ABD2D;
                       CMP.W #$8000                         ;8ABCCF|C90080  |      ;
                       BNE ++                               ;8ABCD2|D009    |8ABCDD;
                       LDA.W #$0000                         ;8ABCD4|A90000  |      ;
                       STA.L $7E6630                        ;8ABCD7|8F30667E|7E6630;
                       BRA CODE_8ABCC5                      ;8ABCDB|80E8    |8ABCC5;
 
                    ++ STA.L $7E8710                        ;8ABCDD|8F10877E|7E8710;
                       LDA.W DATA8_8ABD2F,X                 ;8ABCE1|BD2FBD  |8ABD2F;
                       STA.L $7E8712                        ;8ABCE4|8F12877E|7E8712;
                       LDA.L $7E6630                        ;8ABCE8|AF30667E|7E6630;
                       TAX                                  ;8ABCEC|AA      |      ;
                       LDA.W DATA8_8ABD47,X                 ;8ABCED|BD47BD  |8ABD47;
                       AND.W #$00FF                         ;8ABCF0|29FF00  |      ;
                       STA.L $7E6632                        ;8ABCF3|8F32667E|7E6632;
                       LDA.W Game_State_State               ;8ABCF7|ADA202  |8A02A2;
                       CMP.W #$0004                         ;8ABCFA|C90400  |      ;
                       BEQ ++                               ;8ABCFD|F005    |8ABD04;
                       CMP.W #$0005                         ;8ABCFF|C90500  |      ;
                       BNE +++                              ;8ABD02|D00C    |8ABD10;
 
                    ++ LDA.L $7E6632                        ;8ABD04|AF32667E|7E6632;
                       LSR A                                ;8ABD08|4A      |      ;
                       LSR A                                ;8ABD09|4A      |      ;
                       LSR A                                ;8ABD0A|4A      |      ;
                       LSR A                                ;8ABD0B|4A      |      ;
                       STA.L $7E6632                        ;8ABD0C|8F32667E|7E6632;
 
                   +++ LDA.L $7E6630                        ;8ABD10|AF30667E|7E6630;
                       INC A                                ;8ABD14|1A      |      ;
                       STA.L $7E6630                        ;8ABD15|8F30667E|7E6630;
 
                     + PHB                                  ;8ABD19|8B      |      ;
                       PHK                                  ;8ABD1A|4B      |      ;
                       PLB                                  ;8ABD1B|AB      |      ;
                       LDY.W #$BD26                         ;8ABD1C|A026BD  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8ABD1F|227FA080|80A07F;
                       PLB                                  ;8ABD23|AB      |      ;
                       BRA +                                ;8ABD24|8006    |8ABD2C;
                       db $10,$87,$7E,$04,$00,$0D           ;8ABD26|        |      ;
 
                     + RTS                                  ;8ABD2C|60      |      ;
 
         DATA8_8ABD2D:
                       db $7B,$6F                           ;8ABD2D|        |      ;
 
         DATA8_8ABD2F:
                       db $00,$7C,$9C,$73,$0A,$7C,$DE,$7B   ;8ABD2F|        |      ;
                       db $15,$7C,$FF,$7F,$1F,$7C,$DE,$7B   ;8ABD37|        |      ;
                       db $15,$7C,$9C,$73,$0A,$7C,$00,$80   ;8ABD3F|        |      ;
 
         DATA8_8ABD47:
                       db $10,$01,$01,$0C,$01,$01           ;8ABD47|        |      ;
 
       CODE_FN_8ABD4D:
                       LDA.L $7E661E                        ;8ABD4D|AF1E667E|7E661E;
                       BEQ +                                ;8ABD51|F021    |8ABD74;
                       JSR.W CODE_FN_8ABCB8                 ;8ABD53|20B8BC  |8ABCB8;
                       SEP #$20                             ;8ABD56|E220    |      ;
                       LDA.B #$04                           ;8ABD58|A904    |      ;
                       TSB.W $01E2                          ;8ABD5A|0CE201  |8A01E2;
                       REP #$20                             ;8ABD5D|C220    |      ;
                       LDA.L $7E662E                        ;8ABD5F|AF2E667E|7E662E;
                       INC A                                ;8ABD63|1A      |      ;
                       STA.L $7E662E                        ;8ABD64|8F2E667E|7E662E;
                       CMP.W #$003C                         ;8ABD68|C93C00  |      ;
                       BNE +                                ;8ABD6B|D007    |8ABD74;
                       LDA.W #$0001                         ;8ABD6D|A90100  |      ;
                       STA.L $7E662C                        ;8ABD70|8F2C667E|7E662C;
 
                     + RTS                                  ;8ABD74|60      |      ;
 
       CODE_FN_8ABD75:
                       LDA.L $7E661C                        ;8ABD75|AF1C667E|7E661C;
                       ASL A                                ;8ABD79|0A      |      ;
                       ASL A                                ;8ABD7A|0A      |      ;
                       ASL A                                ;8ABD7B|0A      |      ;
                       TAX                                  ;8ABD7C|AA      |      ;
                       LDA.W DATA8_8ABDB9,X                 ;8ABD7D|BDB9BD  |8ABDB9;
                       STA.L $7E87F8                        ;8ABD80|8FF8877E|7E87F8;
                       LDA.W DATA8_8ABDBB,X                 ;8ABD84|BDBBBD  |8ABDBB;
                       STA.L $7E87FA                        ;8ABD87|8FFA877E|7E87FA;
                       LDA.W DATA8_8ABDBD,X                 ;8ABD8B|BDBDBD  |8ABDBD;
                       STA.L $7E87FC                        ;8ABD8E|8FFC877E|7E87FC;
                       LDA.W DATA8_8ABDBF,X                 ;8ABD92|BDBFBD  |8ABDBF;
                       STA.L $7E87FE                        ;8ABD95|8FFE877E|7E87FE;
                       LDA.L $7E661C                        ;8ABD99|AF1C667E|7E661C;
                       INC A                                ;8ABD9D|1A      |      ;
                       AND.W #$0007                         ;8ABD9E|290700  |      ;
                       STA.L $7E661C                        ;8ABDA1|8F1C667E|7E661C;
                       PHB                                  ;8ABDA5|8B      |      ;
                       PHK                                  ;8ABDA6|4B      |      ;
                       PLB                                  ;8ABDA7|AB      |      ;
                       LDY.W #$BDB2                         ;8ABDA8|A0B2BD  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8ABDAB|227FA080|80A07F;
                       PLB                                  ;8ABDAF|AB      |      ;
                       BRA +                                ;8ABDB0|8006    |8ABDB8;
                       db $F8,$87,$7E,$08,$00,$81           ;8ABDB2|        |      ;
 
                     + RTS                                  ;8ABDB8|60      |      ;
 
         DATA8_8ABDB9:
                       db $85,$76                           ;8ABDB9|        |      ;
 
         DATA8_8ABDBB:
                       db $43,$72                           ;8ABDBB|        |      ;
 
         DATA8_8ABDBD:
                       db $02,$72                           ;8ABDBD|        |      ;
 
         DATA8_8ABDBF:
                       db $C0,$6D,$85,$76,$43,$72,$02,$72   ;8ABDBF|        |      ;
                       db $C0,$6D,$1E,$3F,$DE,$2A,$9D,$16   ;8ABDC7|        |      ;
                       db $5D,$02,$1E,$3F,$DE,$2A,$9D,$16   ;8ABDCF|        |      ;
                       db $5D,$02,$E9,$26,$A6,$1A,$84,$12   ;8ABDD7|        |      ;
                       db $40,$02,$E9,$26,$A6,$1A,$84,$12   ;8ABDDF|        |      ;
                       db $40,$02,$5E,$7A,$DF,$7D,$3F,$7D   ;8ABDE7|        |      ;
                       db $BF,$7C,$5E,$7A,$DF,$7D,$3F,$7D   ;8ABDEF|        |      ;
                       db $BF,$7C                           ;8ABDF7|        |      ;
 
          CODE_8ABDF9:
                       LDA.L $7E662C                        ;8ABDF9|AF2C667E|7E662C;
                       BEQ +                                ;8ABDFD|F003    |8ABE02;
                       INC.W Game_State_State               ;8ABDFF|EEA202  |8A02A2;
 
                     + RTS                                  ;8ABE02|60      |      ;
 
GameState_TitleScreen:
                       PHP                                  ;8ABE03|08      |      ;
                       PHK                                  ;8ABE04|4B      |      ;
                       PLB                                  ;8ABE05|AB      |      ;
                       REP #$30                             ;8ABE06|C230    |      ;
                       LDA.W Game_State_State               ;8ABE08|ADA202  |8A02A2;
                       ASL A                                ;8ABE0B|0A      |      ;
                       TAX                                  ;8ABE0C|AA      |      ;
                       JSR.W (TitleScreen_Pointers,X)       ;8ABE0D|FC91BE  |8ABE91;
                       LDA.W Game_State_State               ;8ABE10|ADA202  |8A02A2;
                       CMP.W #$0001                         ;8ABE13|C90100  |      ;
                       BEQ +                                ;8ABE16|F077    |8ABE8F;
                       JSL.L CODE_FL_848FC7                 ;8ABE18|22C78F84|848FC7;
                       JSL.L CODE_FL_899E69                 ;8ABE1C|22699E89|899E69;
                       JSR.W CODE_FN_8ABD4D                 ;8ABE20|204DBD  |8ABD4D;
                       JSR.W CODE_FN_8ABD75                 ;8ABE23|2075BD  |8ABD75;
                       JSL.L CODE_FL_848C5F                 ;8ABE26|225F8C84|848C5F;
                       JSL.L CODE_FL_848F1E                 ;8ABE2A|221E8F84|848F1E;
                       JSR.W CODE_FN_8ABEA3                 ;8ABE2E|20A3BE  |8ABEA3;
                       JSL.L CODE_FL_8AC1D5                 ;8ABE31|22D5C18A|8AC1D5;
                       JSR.W CODE_FN_8AC352                 ;8ABE35|2052C3  |8AC352;
                       JSR.W CODE_FN_8AC37A                 ;8ABE38|207AC3  |8AC37A;
                       JSR.W CODE_FN_8AC3A2                 ;8ABE3B|20A2C3  |8AC3A2;
                       JSR.W CODE_FN_8AC3CA                 ;8ABE3E|20CAC3  |8AC3CA;
                       JSL.L CODE_FL_8AC087                 ;8ABE41|2287C08A|8AC087;
                       JSL.L CODE_FL_84908B                 ;8ABE45|228B9084|84908B;
                       LDA.L $7E6620                        ;8ABE49|AF20667E|7E6620;
                       BEQ ++                               ;8ABE4D|F014    |8ABE63;
                       BMI ++                               ;8ABE4F|3012    |8ABE63;
                       LDY.W #$0004                         ;8ABE51|A00400  |      ;
                       JSL.L DoFadeIn                       ;8ABE54|22CBAE80|80AECB;
                       BCC ++                               ;8ABE58|9009    |8ABE63;
                       REP #$20                             ;8ABE5A|C220    |      ;
                       LDA.W #$FFFF                         ;8ABE5C|A9FFFF  |      ;
                       STA.L $7E6620                        ;8ABE5F|8F20667E|7E6620;
 
                    ++ REP #$20                             ;8ABE63|C220    |      ;
                       PHB                                  ;8ABE65|8B      |      ;
                       PHK                                  ;8ABE66|4B      |      ;
                       PLB                                  ;8ABE67|AB      |      ;
                       LDY.W #$BE72                         ;8ABE68|A072BE  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8ABE6B|22CAA080|80A0CA;
                       PLB                                  ;8ABE6F|AB      |      ;
                       BRA ++                               ;8ABE70|8008    |8ABE7A;
                       db $00,$20,$7E,$40,$07,$80,$00,$70   ;8ABE72|        |      ;
 
                    ++ PHB                                  ;8ABE7A|8B      |      ;
                       PHK                                  ;8ABE7B|4B      |      ;
                       PLB                                  ;8ABE7C|AB      |      ;
                       LDY.W #$BE87                         ;8ABE7D|A087BE  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8ABE80|22CAA080|80A0CA;
                       PLB                                  ;8ABE84|AB      |      ;
                       BRA +                                ;8ABE85|8008    |8ABE8F;
                       db $00,$28,$7E,$00,$02,$80,$00,$78   ;8ABE87|        |      ;
 
                     + PLP                                  ;8ABE8F|28      |      ;
                       RTL                                  ;8ABE90|6B      |      ;
 TitleScreen_Pointers:
                       dw TitleScreen_Init                  ;8ABE91|        |8AB883;
                       dw CODE_8ABE9F                       ;8ABE93|        |8ABE9F;
                       dw CODE_8ABB33                       ;8ABE95|        |8ABB33;
                       dw CODE_8ABC4E                       ;8ABE97|        |8ABC4E;
                       dw CODE_8ABDF9                       ;8ABE99|        |8ABDF9;
                       dw TitleScreen_ExitToMenu            ;8ABE9B|        |8ABC72;
                       dw TitleScreen_ExitToDemo            ;8ABE9D|        |8ABC9D;
 
          CODE_8ABE9F:
                       INC.W Game_State_State               ;8ABE9F|EEA202  |8A02A2;
                       RTS                                  ;8ABEA2|60      |      ;
 
       CODE_FN_8ABEA3:
                       LDA.L $7E661A                        ;8ABEA3|AF1A667E|7E661A;
                       BNE +                                ;8ABEA7|D061    |8ABF0A;
                       LDA.B $B7                            ;8ABEA9|A5B7    |0000B7;
                       ORA.B $B9                            ;8ABEAB|05B9    |0000B9;
                       BEQ +                                ;8ABEAD|F05B    |8ABF0A;
                       JSL.L CODE_FL_848C10                 ;8ABEAF|22108C84|848C10;
                       JSL.L CODE_FL_8AC1C6                 ;8ABEB3|22C6C18A|8AC1C6;
                       SEP #$20                             ;8ABEB7|E220    |      ;
                       LDA.B #$00                           ;8ABEB9|A900    |      ;
                       STA.L $7E633F                        ;8ABEBB|8F3F637E|7E633F;
                       STA.L $7E6340                        ;8ABEBF|8F40637E|7E6340;
                       LDA.B #$0F                           ;8ABEC3|A90F    |      ;
                       TSB.W $01B6                          ;8ABEC5|0CB601  |8A01B6;
                       STZ.W $029F                          ;8ABEC8|9C9F02  |8A029F;
                       REP #$20                             ;8ABECB|C220    |      ;
                       LDA.W #$0000                         ;8ABECD|A90000  |      ;
                       STA.L $7E662E                        ;8ABED0|8F2E667E|7E662E;
                       LDA.W #$0001                         ;8ABED4|A90100  |      ;
                       STA.L $7E661A                        ;8ABED7|8F1A667E|7E661A;
                       STA.L $7E661E                        ;8ABEDB|8F1E667E|7E661E;
                       STA.L $7E6622                        ;8ABEDF|8F22667E|7E6622;
                       LDA.W #$FFFF                         ;8ABEE3|A9FFFF  |      ;
                       STA.L $7E6620                        ;8ABEE6|8F20667E|7E6620;
                       LDA.W #$2509                         ;8ABEEA|A90925  |      ;
                       STA.L $7E8792                        ;8ABEED|8F92877E|7E8792;
                       PHB                                  ;8ABEF1|8B      |      ;
                       PHK                                  ;8ABEF2|4B      |      ;
                       PLB                                  ;8ABEF3|AB      |      ;
                       LDY.W #$BEFE                         ;8ABEF4|A0FEBE  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8ABEF7|227FA080|80A07F;
                       PLB                                  ;8ABEFB|AB      |      ;
                       BRA ++                               ;8ABEFC|8006    |8ABF04;
                       db $92,$87,$7E,$02,$00,$4E           ;8ABEFE|        |      ;
 
                    ++ LDA.W #$00D2                         ;8ABF04|A9D200  |      ;
                       STA.W $1986                          ;8ABF07|8D8619  |8A1986;
 
                     + RTS                                  ;8ABF0A|60      |      ;
 
       CODE_FL_8ABF0B:
                       PHB                                  ;8ABF0B|8B      |      ;
                       PHK                                  ;8ABF0C|4B      |      ;
                       PLB                                  ;8ABF0D|AB      |      ;
                       REP #$30                             ;8ABF0E|C230    |      ;
                       LDA.W #$7E00                         ;8ABF10|A9007E  |      ;
                       STA.B $97                            ;8ABF13|8597    |000097;
                       LDA.W #$909A                         ;8ABF15|A99A90  |      ;
                       STA.B $96                            ;8ABF18|8596    |000096;
                       LDA.W #$0000                         ;8ABF1A|A90000  |      ;
                       STA.L $7E933B                        ;8ABF1D|8F3B937E|7E933B;
                       LDY.W #$0000                         ;8ABF21|A00000  |      ;
                       LDA.W DATA8_8AC008,Y                 ;8ABF24|B908C0  |8AC008;
                       AND.W #$00FF                         ;8ABF27|29FF00  |      ;
                       STA.B $00                            ;8ABF2A|8500    |000000;
                       INY                                  ;8ABF2C|C8      |      ;
 
       CODE_JP_8ABF2D:
                       PHY                                  ;8ABF2D|5A      |      ;
                       JSL.L CODE_FL_89A450                 ;8ABF2E|2250A489|89A450;
                       PLY                                  ;8ABF32|7A      |      ;
                       LDA.L $7E933B                        ;8ABF33|AF3B937E|7E933B;
                       TAX                                  ;8ABF37|AA      |      ;
                       LDA.W DATA8_8AC008,Y                 ;8ABF38|B908C0  |8AC008;
                       STA.L $7E909A,X                      ;8ABF3B|9F9A907E|7E909A;
                       LDA.W DATA8_8AC009,Y                 ;8ABF3F|B909C0  |8AC009;
                       STA.L $7E909B,X                      ;8ABF42|9F9B907E|7E909B;
                       LDA.W DATA8_8AC00B,Y                 ;8ABF46|B90BC0  |8AC00B;
                       STA.L $7E90AB,X                      ;8ABF49|9FAB907E|7E90AB;
                       STA.L $7E90B7,X                      ;8ABF4D|9FB7907E|7E90B7;
                       LDA.W DATA8_8AC00D,Y                 ;8ABF51|B90DC0  |8AC00D;
                       STA.L $7E90AD,X                      ;8ABF54|9FAD907E|7E90AD;
                       STA.L $7E90B9,X                      ;8ABF58|9FB9907E|7E90B9;
                       SEP #$20                             ;8ABF5C|E220    |      ;
                       LDA.W DATA8_8AC00F,Y                 ;8ABF5E|B90FC0  |8AC00F;
                       STA.L $7E90AF,X                      ;8ABF61|9FAF907E|7E90AF;
                       LDA.W DATA8_8AC010,Y                 ;8ABF65|B910C0  |8AC010;
                       STA.L $7E90B0,X                      ;8ABF68|9FB0907E|7E90B0;
                       REP #$20                             ;8ABF6C|C220    |      ;
                       LDA.W #$0000                         ;8ABF6E|A90000  |      ;
                       STA.L $7E90B1,X                      ;8ABF71|9FB1907E|7E90B1;
                       STA.L $7E90B3,X                      ;8ABF75|9FB3907E|7E90B3;
                       STA.L $7E90B5,X                      ;8ABF79|9FB5907E|7E90B5;
                       LDA.W #$83E9                         ;8ABF7D|A9E983  |      ;
                       STA.L $7E90A2,X                      ;8ABF80|9FA2907E|7E90A2;
                       TYA                                  ;8ABF84|98      |      ;
                       CLC                                  ;8ABF85|18      |      ;
                       ADC.W #$0009                         ;8ABF86|690900  |      ;
                       TAY                                  ;8ABF89|A8      |      ;
                       LDA.L $7E933B                        ;8ABF8A|AF3B937E|7E933B;
                       CLC                                  ;8ABF8E|18      |      ;
                       ADC.W #$0021                         ;8ABF8F|692100  |      ;
                       STA.L $7E933B                        ;8ABF92|8F3B937E|7E933B;
                       LDA.B $96                            ;8ABF96|A596    |000096;
                       CLC                                  ;8ABF98|18      |      ;
                       ADC.W #$0021                         ;8ABF99|692100  |      ;
                       STA.B $96                            ;8ABF9C|8596    |000096;
                       DEC.B $00                            ;8ABF9E|C600    |000000;
                       BEQ +                                ;8ABFA0|F003    |8ABFA5;
                       JMP.W CODE_JP_8ABF2D                 ;8ABFA2|4C2DBF  |8ABF2D;
 
                     + PEA.W $7E00                          ;8ABFA5|F4007E  |8A7E00;
                       PLB                                  ;8ABFA8|AB      |      ;
                       PLB                                  ;8ABFA9|AB      |      ;
                       LDA.W #$4000                         ;8ABFAA|A90040  |      ;
                       TSB.W $90E2                          ;8ABFAD|0CE290  |7E90E2;
                       TSB.W $9103                          ;8ABFB0|0C0391  |7E9103;
                       TSB.W $9124                          ;8ABFB3|0C2491  |7E9124;
                       TSB.W $9145                          ;8ABFB6|0C4591  |7E9145;
                       TSB.W $91C9                          ;8ABFB9|0CC991  |7E91C9;
                       LDA.W #$0600                         ;8ABFBC|A90006  |      ;
                       TSB.W $90A0                          ;8ABFBF|0CA090  |7E90A0;
                       TSB.W $90C1                          ;8ABFC2|0CC190  |7E90C1;
                       TSB.W $90E2                          ;8ABFC5|0CE290  |7E90E2;
                       TSB.W $9103                          ;8ABFC8|0C0391  |7E9103;
                       LDA.W #$0200                         ;8ABFCB|A90002  |      ;
                       TSB.W $9124                          ;8ABFCE|0C2491  |7E9124;
                       TSB.W $9145                          ;8ABFD1|0C4591  |7E9145;
                       LDA.W #$0400                         ;8ABFD4|A90004  |      ;
                       TSB.W $9166                          ;8ABFD7|0C6691  |7E9166;
                       TSB.W $9187                          ;8ABFDA|0C8791  |7E9187;
                       LDA.W #$0E00                         ;8ABFDD|A9000E  |      ;
                       TSB.W $91C9                          ;8ABFE0|0CC991  |7E91C9;
                       TSB.W $91EA                          ;8ABFE3|0CEA91  |7E91EA;
                       TSB.W $920B                          ;8ABFE6|0C0B92  |7E920B;
                       PLB                                  ;8ABFE9|AB      |      ;
                       RTL                                  ;8ABFEA|6B      |      ;
 
       CODE_FL_8ABFEB:
                       PHB                                  ;8ABFEB|8B      |      ;
                       PHX                                  ;8ABFEC|DA      |      ;
                       LDX.B $96                            ;8ABFED|A696    |000096;
                       SEP #$20                             ;8ABFEF|E220    |      ;
                       LDA.L $000098                        ;8ABFF1|AF980000|000098;
                       PHA                                  ;8ABFF5|48      |      ;
                       PLB                                  ;8ABFF6|AB      |      ;
                       STZ.W $0005,X                        ;8ABFF7|9E0500  |7E0005;
                       REP #$20                             ;8ABFFA|C220    |      ;
                       LDA.W $0006,X                        ;8ABFFC|BD0600  |7E0006;
                       ORA.W #$0001                         ;8ABFFF|090100  |      ;
                       STA.W $0006,X                        ;8AC002|9D0600  |7E0006;
                       PLX                                  ;8AC005|FA      |      ;
                       PLB                                  ;8AC006|AB      |      ;
                       RTL                                  ;8AC007|6B      |      ;
 
         DATA8_8AC008:
                       db $0E                               ;8AC008|        |      ;
 
         DATA8_8AC009:
                       db $5E,$CA                           ;8AC009|        |      ;
 
         DATA8_8AC00B:
                       db $8A,$31                           ;8AC00B|        |      ;
 
         DATA8_8AC00D:
                       db $00,$BF                           ;8AC00D|        |      ;
 
         DATA8_8AC00F:
                       db $00                               ;8AC00F|        |      ;
 
         DATA8_8AC010:
                       db $00,$01,$5E,$CA,$8A,$31,$00,$BF   ;8AC010|        |      ;
                       db $00,$00,$01,$5E,$CA,$8A,$D2,$00   ;8AC018|        |      ;
                       db $BF,$00,$00,$01,$5E,$CA,$8A,$D2   ;8AC020|        |      ;
                       db $00,$BF,$00,$00,$01,$94,$CC,$8A   ;8AC028|        |      ;
                       db $B2,$00,$98,$00,$00,$01,$94,$CC   ;8AC030|        |      ;
                       db $8A,$B2,$00,$98,$00,$00,$01,$94   ;8AC038|        |      ;
                       db $CC,$8A,$53,$00,$98,$00,$00,$01   ;8AC040|        |      ;
                       db $94,$CC,$8A,$53,$00,$98,$00,$00   ;8AC048|        |      ;
                       db $01,$A7,$CE,$8A,$00,$00,$00,$00   ;8AC050|        |      ;
                       db $00,$01,$6C,$CD,$8A,$B3,$00,$CF   ;8AC058|        |      ;
                       db $00,$01,$01,$6C,$CD,$8A,$10,$00   ;8AC060|        |      ;
                       db $67,$00,$01,$01,$6C,$CD,$8A,$2A   ;8AC068|        |      ;
                       db $00,$8D,$00,$01,$01,$D3,$CD,$8A   ;8AC070|        |      ;
                       db $00,$00,$00,$00,$00,$01,$F1,$CD   ;8AC078|        |      ;
                       db $8A,$00,$00,$00,$00,$00,$01       ;8AC080|        |      ;
 
       CODE_FL_8AC087:
                       PHB                                  ;8AC087|8B      |      ;
                       PHK                                  ;8AC088|4B      |      ;
                       PLB                                  ;8AC089|AB      |      ;
                       REP #$30                             ;8AC08A|C230    |      ;
                       LDA.W #$8600                         ;8AC08C|A90086  |      ;
                       STA.B $D6                            ;8AC08F|85D6    |0000D6;
                       LDA.W #$E18D                         ;8AC091|A98DE1  |      ;
                       STA.B $D5                            ;8AC094|85D5    |0000D5;
                       LDA.W #$7E00                         ;8AC096|A9007E  |      ;
                       STA.B $97                            ;8AC099|8597    |000097;
                       LDA.W #$909A                         ;8AC09B|A99A90  |      ;
                       STA.B $96                            ;8AC09E|8596    |000096;
                       LDA.W #$0000                         ;8AC0A0|A90000  |      ;
                       STA.L $7E933B                        ;8AC0A3|8F3B937E|7E933B;
                       LDX.W #$0014                         ;8AC0A7|A21400  |      ;
 
                     - PHX                                  ;8AC0AA|DA      |      ;
                       LDA.L $7E933B                        ;8AC0AB|AF3B937E|7E933B;
                       TAX                                  ;8AC0AF|AA      |      ;
                       LDA.L $7E90B0,X                      ;8AC0B0|BFB0907E|7E90B0;
                       AND.W #$00FF                         ;8AC0B4|29FF00  |      ;
                       BEQ +                                ;8AC0B7|F004    |8AC0BD;
                       JSL.L LittleGuy_FrameCountdown       ;8AC0B9|2266A389|89A366;
 
                     + JSR.W CODE_FN_8AC0EC                 ;8AC0BD|20ECC0  |8AC0EC;
                       LDA.L $7E933B                        ;8AC0C0|AF3B937E|7E933B;
                       TAX                                  ;8AC0C4|AA      |      ;
                       LDA.L $7E90AF,X                      ;8AC0C5|BFAF907E|7E90AF;
                       AND.W #$00FF                         ;8AC0C9|29FF00  |      ;
                       BEQ +                                ;8AC0CC|F004    |8AC0D2;
                       JSL.L CODE_FL_8AC939                 ;8AC0CE|2239C98A|8AC939;
 
                     + LDA.L $7E933B                        ;8AC0D2|AF3B937E|7E933B;
                       CLC                                  ;8AC0D6|18      |      ;
                       ADC.W #$0021                         ;8AC0D7|692100  |      ;
                       STA.L $7E933B                        ;8AC0DA|8F3B937E|7E933B;
                       LDA.B $96                            ;8AC0DE|A596    |000096;
                       CLC                                  ;8AC0E0|18      |      ;
                       ADC.W #$0021                         ;8AC0E1|692100  |      ;
                       STA.B $96                            ;8AC0E4|8596    |000096;
                       PLX                                  ;8AC0E6|FA      |      ;
                       DEX                                  ;8AC0E7|CA      |      ;
                       BNE -                                ;8AC0E8|D0C0    |8AC0AA;
                       PLB                                  ;8AC0EA|AB      |      ;
                       RTL                                  ;8AC0EB|6B      |      ;
 
       CODE_FN_8AC0EC:
                       LDA.L $7E90B3,X                      ;8AC0EC|BFB3907E|7E90B3;
                       BEQ CODE_8AC106                      ;8AC0F0|F014    |8AC106;
                       PHX                                  ;8AC0F2|DA      |      ;
                       LDA.L $7E90B1,X                      ;8AC0F3|BFB1907E|7E90B1;
                       ASL A                                ;8AC0F7|0A      |      ;
                       TAX                                  ;8AC0F8|AA      |      ;
                       JSR.W (PTR16_8AC10F,X)               ;8AC0F9|FC0FC1  |8AC10F;
                       PLX                                  ;8AC0FC|FA      |      ;
                       LDA.L $7E90B5,X                      ;8AC0FD|BFB5907E|7E90B5;
                       ASL A                                ;8AC101|0A      |      ;
                       TAX                                  ;8AC102|AA      |      ;
                       JSR.W (PTR16_8AC107,X)               ;8AC103|FC07C1  |8AC107;
 
          CODE_8AC106:
                       RTS                                  ;8AC106|60      |      ;
         PTR16_8AC107:
                       dw CODE_8AC111                       ;8AC107|        |8AC111;
                       dw CODE_8AC140                       ;8AC109|        |8AC140;
                       dw DATA8_8AC16C                      ;8AC10B|        |8AC16C;
                       dw CODE_8AC173                       ;8AC10D|        |8AC173;
         PTR16_8AC10F:
                       dw CODE_8AC106                       ;8AC10F|        |8AC106;
 
          CODE_8AC111:
                       LDA.L $7E933B                        ;8AC111|AF3B937E|7E933B;
                       TAX                                  ;8AC115|AA      |      ;
                       LDA.L $7E90B3,X                      ;8AC116|BFB3907E|7E90B3;
                       TAY                                  ;8AC11A|A8      |      ;
                       LDA.W $0000,Y                        ;8AC11B|B90000  |000000;
                       CMP.W #$8000                         ;8AC11E|C90080  |      ;
                       BNE +                                ;8AC121|D003    |8AC126;
                       JMP.W CODE_JP_8AC1AF                 ;8AC123|4CAFC1  |8AC1AF;
 
 
                     + AND.W #$00FF                         ;8AC126|29FF00  |      ;
                       CLC                                  ;8AC129|18      |      ;
                       ADC.L $7E90B7,X                      ;8AC12A|7FB7907E|7E90B7;
                       AND.W #$00FF                         ;8AC12E|29FF00  |      ;
                       STA.L $7E90AB,X                      ;8AC131|9FAB907E|7E90AB;
                       LDA.L $7E90B3,X                      ;8AC135|BFB3907E|7E90B3;
                       INC A                                ;8AC139|1A      |      ;
                       STA.L $7E90B3,X                      ;8AC13A|9FB3907E|7E90B3;
                       BRA +                                ;8AC13E|8066    |8AC1A6;
 
 
          CODE_8AC140:
                       LDA.L $7E933B                        ;8AC140|AF3B937E|7E933B;
                       TAX                                  ;8AC144|AA      |      ;
                       LDA.L $7E90B3,X                      ;8AC145|BFB3907E|7E90B3;
                       TAY                                  ;8AC149|A8      |      ;
                       LDA.W $0000,Y                        ;8AC14A|B90000  |8A0000;
                       CMP.W #$8000                         ;8AC14D|C90080  |      ;
                       BEQ CODE_JP_8AC1AF                   ;8AC150|F05D    |8AC1AF;
                       AND.W #$00FF                         ;8AC152|29FF00  |      ;
                       CLC                                  ;8AC155|18      |      ;
                       ADC.L $7E90B9,X                      ;8AC156|7FB9907E|7E90B9;
                       AND.W #$00FF                         ;8AC15A|29FF00  |      ;
                       STA.L $7E90AD,X                      ;8AC15D|9FAD907E|7E90AD;
                       LDA.L $7E90B3,X                      ;8AC161|BFB3907E|7E90B3;
                       INC A                                ;8AC165|1A      |      ;
                       STA.L $7E90B3,X                      ;8AC166|9FB3907E|7E90B3;
                       BRA +                                ;8AC16A|803A    |8AC1A6;
 
         DATA8_8AC16C:
                       db $20,$5E,$83,$20,$8A,$83           ;8AC16C|        |      ;
                       RTS                                  ;8AC172|60      |      ;
 
 
          CODE_8AC173:
                       LDA.L $7E933B                        ;8AC173|AF3B937E|7E933B;
                       TAX                                  ;8AC177|AA      |      ;
                       LDA.L $7E90B3,X                      ;8AC178|BFB3907E|7E90B3;
                       TAY                                  ;8AC17C|A8      |      ;
                       LDA.W $0000,Y                        ;8AC17D|B90000  |8A0000;
                       CMP.W #$8000                         ;8AC180|C90080  |      ;
                       BEQ CODE_JP_8AC1AF                   ;8AC183|F02A    |8AC1AF;
                       BIT.W #$0080                         ;8AC185|898000  |      ;
                       BNE ++                               ;8AC188|D005    |8AC18F;
                       AND.W #$007F                         ;8AC18A|297F00  |      ;
                       BRA +++                              ;8AC18D|8003    |8AC192;
 
 
                    ++ ORA.W #$FF80                         ;8AC18F|0980FF  |      ;
 
                   +++ CLC                                  ;8AC192|18      |      ;
                       ADC.L $7E90AD,X                      ;8AC193|7FAD907E|7E90AD;
                       STA.L $7E90AD,X                      ;8AC197|9FAD907E|7E90AD;
                       LDA.L $7E90B3,X                      ;8AC19B|BFB3907E|7E90B3;
                       INC A                                ;8AC19F|1A      |      ;
                       STA.L $7E90B3,X                      ;8AC1A0|9FB3907E|7E90B3;
                       BRA +                                ;8AC1A4|8000    |8AC1A6;
 
 
                     + LDA.W $0001,Y                        ;8AC1A6|B90100  |8A0001;
                       CMP.W #$8000                         ;8AC1A9|C90080  |      ;
                       BEQ CODE_JP_8AC1AF                   ;8AC1AC|F001    |8AC1AF;
                       RTS                                  ;8AC1AE|60      |      ;
 
       CODE_JP_8AC1AF:
                       LDA.W #$0000                         ;8AC1AF|A90000  |      ;
                       STA.L $7E90B3,X                      ;8AC1B2|9FB3907E|7E90B3;
                       RTS                                  ;8AC1B6|60      |      ;
 
       CODE_FL_8AC1B7:
                       LDA.W #$0000                         ;8AC1B7|A90000  |      ;
                       STA.L $7E6612                        ;8AC1BA|8F12667E|7E6612;
                       LDA.W #$C5B0                         ;8AC1BE|A9B0C5  |      ;
                       STA.L $7E6614                        ;8AC1C1|8F14667E|7E6614;
                       RTL                                  ;8AC1C5|6B      |      ;
 
       CODE_FL_8AC1C6:
                       LDA.W #$0000                         ;8AC1C6|A90000  |      ;
                       STA.L $7E6612                        ;8AC1C9|8F12667E|7E6612;
                       LDA.W #$C90C                         ;8AC1CD|A90CC9  |      ;
                       STA.L $7E6614                        ;8AC1D0|8F14667E|7E6614;
                       RTL                                  ;8AC1D4|6B      |      ;
 
       CODE_FL_8AC1D5:
                       PHB                                  ;8AC1D5|8B      |      ;
                       LDA.B $96                            ;8AC1D6|A596    |000096;
                       PHA                                  ;8AC1D8|48      |      ;
                       PEA.W $7E00                          ;8AC1D9|F4007E  |8A7E00;
                       PLB                                  ;8AC1DC|AB      |      ;
                       PLB                                  ;8AC1DD|AB      |      ;
                       LDA.W $6612                          ;8AC1DE|AD1266  |7E6612;
                       BNE +                                ;8AC1E1|D033    |8AC216;
 
                     - LDX.W $6614                          ;8AC1E3|AE1466  |7E6614;
                       LDA.L $8A0000,X                      ;8AC1E6|BF00008A|8A0000;
                       AND.W #$00FF                         ;8AC1EA|29FF00  |      ;
                       BEQ ++                               ;8AC1ED|F00D    |8AC1FC;
                       CMP.W #$00FF                         ;8AC1EF|C9FF00  |      ;
                       BEQ +++                              ;8AC1F2|F02A    |8AC21E;
                       CMP.W #$00FE                         ;8AC1F4|C9FE00  |      ;
                       BEQ ++++                             ;8AC1F7|F031    |8AC22A;
                       JSR.W CODE_FN_8AC244                 ;8AC1F9|2044C2  |8AC244;
 
                    ++ LDX.W $6614                          ;8AC1FC|AE1466  |7E6614;
                       LDA.L $8A0001,X                      ;8AC1FF|BF01008A|8A0001;
                       AND.W #$00FF                         ;8AC203|29FF00  |      ;
                       STA.W $6612                          ;8AC206|8D1266  |7E6612;
                       LDA.W $6614                          ;8AC209|AD1466  |7E6614;
                       INC A                                ;8AC20C|1A      |      ;
                       INC A                                ;8AC20D|1A      |      ;
                       STA.W $6614                          ;8AC20E|8D1466  |7E6614;
                       LDA.W $6612                          ;8AC211|AD1266  |7E6612;
                       BEQ -                                ;8AC214|F0CD    |8AC1E3;
 
                     + DEC.W $6612                          ;8AC216|CE1266  |7E6612;
                       PLA                                  ;8AC219|68      |      ;
                       STA.B $96                            ;8AC21A|8596    |000096;
                       PLB                                  ;8AC21C|AB      |      ;
                       RTL                                  ;8AC21D|6B      |      ;
 
                   +++ LDX.W $6614                          ;8AC21E|AE1466  |7E6614;
                       LDA.L $8A0001,X                      ;8AC221|BF01008A|8A0001;
                       STA.W $6614                          ;8AC225|8D1466  |7E6614;
                       BRA -                                ;8AC228|80B9    |8AC1E3;
 
                  ++++ LDX.W $6614                          ;8AC22A|AE1466  |7E6614;
                       LDA.L $8A0001,X                      ;8AC22D|BF01008A|8A0001;
                       STA.B $00                            ;8AC231|8500    |000000;
                       JSR.W CODE_FN_8AC241                 ;8AC233|2041C2  |8AC241;
                       LDA.W $6614                          ;8AC236|AD1466  |7E6614;
                       INC A                                ;8AC239|1A      |      ;
                       INC A                                ;8AC23A|1A      |      ;
                       INC A                                ;8AC23B|1A      |      ;
                       STA.W $6614                          ;8AC23C|8D1466  |7E6614;
                       BRA -                                ;8AC23F|80A2    |8AC1E3;
 
       CODE_FN_8AC241:
                       JMP.W ($0000)                        ;8AC241|6C0000  |000000;
 
       CODE_FN_8AC244:
                       PHA                                  ;8AC244|48      |      ;
                       ASL A                                ;8AC245|0A      |      ;
                       CLC                                  ;8AC246|18      |      ;
                       ADC.B $01,S                          ;8AC247|6301    |000001;
                       ASL A                                ;8AC249|0A      |      ;
                       TAX                                  ;8AC24A|AA      |      ;
                       PLA                                  ;8AC24B|68      |      ;
                       LDA.L UNREACH_8AC418,X               ;8AC24C|BF18C48A|8AC418;
                       STA.B $96                            ;8AC250|8596    |000096;
                       LDA.L UNREACH_8AC419,X               ;8AC252|BF19C48A|8AC419;
                       STA.B $97                            ;8AC256|8597    |000097;
                       JSL.L CODE_FL_8ABFEB                 ;8AC258|22EBBF8A|8ABFEB;
                       LDY.W #$0000                         ;8AC25C|A00000  |      ;
                       LDA.L UNREACH_8AC41B,X               ;8AC25F|BF1BC48A|8AC41B;
                       STA.B [$96],Y                        ;8AC263|9796    |000096;
                       SEP #$20                             ;8AC265|E220    |      ;
                       LDY.W #$0002                         ;8AC267|A00200  |      ;
                       LDA.L UNREACH_8AC41D,X               ;8AC26A|BF1DC48A|8AC41D;
                       STA.B [$96],Y                        ;8AC26E|9796    |000096;
                       LDY.W #$0005                         ;8AC270|A00500  |      ;
                       LDA.B #$00                           ;8AC273|A900    |      ;
                       STA.B [$96],Y                        ;8AC275|9796    |000096;
                       REP #$20                             ;8AC277|C220    |      ;
                       RTS                                  ;8AC279|60      |      ;
                       LDA.L $7E933B                        ;8AC27A|AF3B937E|7E933B;
                       TAX                                  ;8AC27E|AA      |      ;
                       LDA.L $7E90B7,X                      ;8AC27F|BFB7907E|7E90B7;
                       STA.L $7E90AB,X                      ;8AC283|9FAB907E|7E90AB;
                       LDA.L $7E90B9,X                      ;8AC287|BFB9907E|7E90B9;
                       STA.L $7E90AD,X                      ;8AC28B|9FAD907E|7E90AD;
                       RTL                                  ;8AC28F|6B      |      ;
                       SEP #$20                             ;8AC290|E220    |      ;
                       LDA.B #$01                           ;8AC292|A901    |      ;
                       STA.L $7E90D0                        ;8AC294|8FD0907E|7E90D0;
                       STA.L $7E9112                        ;8AC298|8F12917E|7E9112;
                       STA.L $7E9154                        ;8AC29C|8F54917E|7E9154;
                       STA.L $7E9196                        ;8AC2A0|8F96917E|7E9196;
                       REP #$20                             ;8AC2A4|C220    |      ;
                       RTS                                  ;8AC2A6|60      |      ;
                       RTS                                  ;8AC2A7|60      |      ;
 
                       RTS                                  ;8AC2A8|60      |      ;
 
                       LDA.W #$001C                         ;8AC2A9|A91C00  |      ;
                       STA.W $198A                          ;8AC2AC|8D8A19  |7E198A;
                       RTS                                  ;8AC2AF|60      |      ;
                       JSL.L CODE_FL_848BB2                 ;8AC2B0|22B28B84|848BB2;
                       RTS                                  ;8AC2B4|60      |      ;
                       JSL.L CODE_FL_848BBA                 ;8AC2B5|22BA8B84|848BBA;
                       RTS                                  ;8AC2B9|60      |      ;
                       JSL.L CODE_FL_848BC2                 ;8AC2BA|22C28B84|848BC2;
                       RTS                                  ;8AC2BE|60      |      ;
                       LDA.W #$0001                         ;8AC2BF|A90100  |      ;
                       STA.L $7E661A                        ;8AC2C2|8F1A667E|7E661A;
                       STA.L $7E661E                        ;8AC2C6|8F1E667E|7E661E;
                       LDA.W #$0000                         ;8AC2CA|A90000  |      ;
                       STA.L $7E662E                        ;8AC2CD|8F2E667E|7E662E;
                       RTS                                  ;8AC2D1|60      |      ;
                       PHB                                  ;8AC2D2|8B      |      ;
                       PHK                                  ;8AC2D3|4B      |      ;
                       PLB                                  ;8AC2D4|AB      |      ;
                       LDA.B $96                            ;8AC2D5|A596    |000096;
                       PHA                                  ;8AC2D7|48      |      ;
                       LDA.W #$909A                         ;8AC2D8|A99A90  |      ;
                       BRA +                                ;8AC2DB|801B    |8AC2F8;
                       PHB                                  ;8AC2DD|8B      |      ;
                       PHK                                  ;8AC2DE|4B      |      ;
                       PLB                                  ;8AC2DF|AB      |      ;
                       LDA.B $96                            ;8AC2E0|A596    |000096;
                       PHA                                  ;8AC2E2|48      |      ;
                       LDA.W #$90DC                         ;8AC2E3|A9DC90  |      ;
                       STA.B $96                            ;8AC2E6|8596    |000096;
                       JSL.L CODE_FL_8ABFEB                 ;8AC2E8|22EBBF8A|8ABFEB;
                       JSL.L CODE_FL_89A62C                 ;8AC2EC|222CA689|89A62C;
                       db $62,$CA,$8A                       ;8AC2F0|        |      ;
                       PLA                                  ;8AC2F3|68      |      ;
                       STA.B $96                            ;8AC2F4|8596    |000096;
                       PLB                                  ;8AC2F6|AB      |      ;
                       RTS                                  ;8AC2F7|60      |      ;
 
                     + STA.B $96                            ;8AC2F8|8596    |000096;
                       JSL.L CODE_FL_8ABFEB                 ;8AC2FA|22EBBF8A|8ABFEB;
                       JSL.L CODE_FL_89A62C                 ;8AC2FE|222CA689|89A62C;
                       db $21,$CA,$8A                       ;8AC302|        |      ;
                       PLA                                  ;8AC305|68      |      ;
                       STA.B $96                            ;8AC306|8596    |000096;
                       PLB                                  ;8AC308|AB      |      ;
                       RTS                                  ;8AC309|60      |      ;
                       PHB                                  ;8AC30A|8B      |      ;
                       PHK                                  ;8AC30B|4B      |      ;
                       PLB                                  ;8AC30C|AB      |      ;
                       LDA.B $96                            ;8AC30D|A596    |000096;
                       PHA                                  ;8AC30F|48      |      ;
                       LDA.W #$911E                         ;8AC310|A91E91  |      ;
                       BRA +                                ;8AC313|801B    |8AC330;
                       PHB                                  ;8AC315|8B      |      ;
                       PHK                                  ;8AC316|4B      |      ;
                       PLB                                  ;8AC317|AB      |      ;
                       LDA.B $96                            ;8AC318|A596    |000096;
                       PHA                                  ;8AC31A|48      |      ;
                       LDA.W #$9160                         ;8AC31B|A96091  |      ;
                       STA.B $96                            ;8AC31E|8596    |000096;
                       JSL.L CODE_FL_8ABFEB                 ;8AC320|22EBBF8A|8ABFEB;
                       JSL.L CODE_FL_89A62C                 ;8AC324|222CA689|89A62C;
                       db $5F,$CC,$8A                       ;8AC328|        |      ;
                       PLA                                  ;8AC32B|68      |      ;
                       STA.B $96                            ;8AC32C|8596    |000096;
                       PLB                                  ;8AC32E|AB      |      ;
                       RTS                                  ;8AC32F|60      |      ;
 
                     + STA.B $96                            ;8AC330|8596    |000096;
                       JSL.L CODE_FL_8ABFEB                 ;8AC332|22EBBF8A|8ABFEB;
                       JSL.L CODE_FL_89A62C                 ;8AC336|222CA689|89A62C;
                       db $22,$CC,$8A                       ;8AC33A|        |      ;
                       PLA                                  ;8AC33D|68      |      ;
                       STA.B $96                            ;8AC33E|8596    |000096;
                       PLB                                  ;8AC340|AB      |      ;
                       RTS                                  ;8AC341|60      |      ;
 
       CODE_FN_8AC342:
                       LDA.W #$0001                         ;8AC342|A90100  |      ;
                       STA.L $7E6624                        ;8AC345|8F24667E|7E6624;
                       RTS                                  ;8AC349|60      |      ;
 
       CODE_FN_8AC34A:
                       LDA.W #$0000                         ;8AC34A|A90000  |      ;
                       STA.L $7E6624                        ;8AC34D|8F24667E|7E6624;
                       RTS                                  ;8AC351|60      |      ;
 
       CODE_FN_8AC352:
                       LDA.L $7E6624                        ;8AC352|AF24667E|7E6624;
                       BEQ +                                ;8AC356|F011    |8AC369;
                       JSL.L Move_TitleScreenLittleYoshi    ;8AC358|22DC8084|8480DC;
                       CLC                                  ;8AC35C|18      |      ;
                       ADC.L $7E90B9                        ;8AC35D|6FB9907E|7E90B9;
                       STA.L $7E90AD                        ;8AC361|8FAD907E|7E90AD;
                       STA.L $7E90CE                        ;8AC365|8FCE907E|7E90CE;
 
                     + RTS                                  ;8AC369|60      |      ;
 
       CODE_FN_8AC36A:
                       LDA.W #$0001                         ;8AC36A|A90100  |      ;
                       STA.L $7E6626                        ;8AC36D|8F26667E|7E6626;
                       RTS                                  ;8AC371|60      |      ;
 
       CODE_FN_8AC372:
                       LDA.W #$0000                         ;8AC372|A90000  |      ;
                       STA.L $7E6626                        ;8AC375|8F26667E|7E6626;
                       RTS                                  ;8AC379|60      |      ;
 
       CODE_FN_8AC37A:
                       LDA.L $7E6626                        ;8AC37A|AF26667E|7E6626;
                       BEQ +                                ;8AC37E|F011    |8AC391;
                       JSL.L Move_TitleScreenLittleYoshi    ;8AC380|22DC8084|8480DC;
                       CLC                                  ;8AC384|18      |      ;
                       ADC.L $7E90FB                        ;8AC385|6FFB907E|7E90FB;
                       STA.L $7E90EF                        ;8AC389|8FEF907E|7E90EF;
                       STA.L $7E9110                        ;8AC38D|8F10917E|7E9110;
 
                     + RTS                                  ;8AC391|60      |      ;
 
       CODE_FN_8AC392:
                       LDA.W #$0001                         ;8AC392|A90100  |      ;
                       STA.L $7E6628                        ;8AC395|8F28667E|7E6628;
                       RTS                                  ;8AC399|60      |      ;
 
       CODE_FN_8AC39A:
                       LDA.W #$0000                         ;8AC39A|A90000  |      ;
                       STA.L $7E6628                        ;8AC39D|8F28667E|7E6628;
                       RTS                                  ;8AC3A1|60      |      ;
 
       CODE_FN_8AC3A2:
                       LDA.L $7E6628                        ;8AC3A2|AF28667E|7E6628;
                       BEQ +                                ;8AC3A6|F011    |8AC3B9;
                       JSL.L Move_TitleScreenLittleYoshi    ;8AC3A8|22DC8084|8480DC;
                       CLC                                  ;8AC3AC|18      |      ;
                       ADC.L $7E913D                        ;8AC3AD|6F3D917E|7E913D;
                       STA.L $7E9131                        ;8AC3B1|8F31917E|7E9131;
                       STA.L $7E9152                        ;8AC3B5|8F52917E|7E9152;
 
                     + RTS                                  ;8AC3B9|60      |      ;
 
       CODE_FN_8AC3BA:
                       LDA.W #$0001                         ;8AC3BA|A90100  |      ;
                       STA.L $7E662A                        ;8AC3BD|8F2A667E|7E662A;
                       RTS                                  ;8AC3C1|60      |      ;
 
       CODE_FN_8AC3C2:
                       LDA.W #$0000                         ;8AC3C2|A90000  |      ;
                       STA.L $7E662A                        ;8AC3C5|8F2A667E|7E662A;
                       RTS                                  ;8AC3C9|60      |      ;
 
       CODE_FN_8AC3CA:
                       LDA.L $7E662A                        ;8AC3CA|AF2A667E|7E662A;
                       BEQ +                                ;8AC3CE|F011    |8AC3E1;
                       JSL.L Move_TitleScreenLittleYoshi    ;8AC3D0|22DC8084|8480DC;
                       CLC                                  ;8AC3D4|18      |      ;
                       ADC.L $7E917F                        ;8AC3D5|6F7F917E|7E917F;
                       STA.L $7E9173                        ;8AC3D9|8F73917E|7E9173;
                       STA.L $7E9194                        ;8AC3DD|8F94917E|7E9194;
 
                     + RTS                                  ;8AC3E1|60      |      ;
                       LDA.W #$0001                         ;8AC3E2|A90100  |      ;
                       STA.L $7E6622                        ;8AC3E5|8F22667E|7E6622;
                       RTS                                  ;8AC3E9|60      |      ;
                       LDA.W #$0001                         ;8AC3EA|A90100  |      ;
                       STA.L $7E6620                        ;8AC3ED|8F20667E|7E6620;
                       RTS                                  ;8AC3F1|60      |      ;
                       LDA.W #$0006                         ;8AC3F2|A90600  |      ;
                       STA.W Game_State_State               ;8AC3F5|8DA202  |7E02A2;
                       RTS                                  ;8AC3F8|60      |      ;
                       LDA.W #$2509                         ;8AC3F9|A90925  |      ;
                       STA.L $7E8792                        ;8AC3FC|8F92877E|7E8792;
                       PHB                                  ;8AC400|8B      |      ;
                       PHK                                  ;8AC401|4B      |      ;
                       PLB                                  ;8AC402|AB      |      ;
                       LDY.W #$C40D                         ;8AC403|A00DC4  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8AC406|227FA080|80A07F;
                       PLB                                  ;8AC40A|AB      |      ;
                       BRA +                                ;8AC40B|8006    |8AC413;
                       db $92,$87,$7E,$02,$00,$4E           ;8AC40D|        |      ;
 
                     + RTS                                  ;8AC413|60      |      ;
                       INC.W Game_State_State               ;8AC414|EEA202  |7E02A2;
                       RTS                                  ;8AC417|60      |      ;
 
 
       UNREACH_8AC418:
                       db $00                               ;8AC418|        |      ;
 
       UNREACH_8AC419:
                       db $00,$00                           ;8AC419|        |      ;
 
       UNREACH_8AC41B:
                       db $00,$00                           ;8AC41B|        |      ;
 
       UNREACH_8AC41D:
                       db $00                               ;8AC41D|        |      ;
                       db $BB,$90,$7E,$6E,$C9,$8A,$BB,$90   ;8AC41E|        |      ;
                       db $7E,$99,$C9,$8A                   ;8AC426|        |      ;
                       db $BB,$90,$7E,$AE,$C9,$8A           ;8AC42A|        |      ;
                       db $BB,$90,$7E,$9F,$CA,$8A,$BB,$90   ;8AC430|        |      ;
                       db $7E,$CD,$CA,$8A,$FD,$90,$7E,$6E   ;8AC438|        |      ;
                       db $C9,$8A,$FD,$90,$7E,$99,$C9,$8A   ;8AC440|        |      ;
                       db $FD,$90,$7E,$AE,$C9,$8A           ;8AC448|        |007E90;
                       db $FD,$90,$7E,$B6,$CA,$8A,$FD,$90   ;8AC44E|        |      ;
                       db $7E,$FF,$CA,$8A,$3F,$91,$7E,$6F   ;8AC456|        |      ;
                       db $CB,$8A,$3F,$91,$7E,$9A,$CB,$8A   ;8AC45E|        |      ;
                       db $3F,$91,$7E,$AF,$CB,$8A           ;8AC466|        |AF7E91;
                       db $3F,$91,$7E,$9C,$CC,$8A,$3F,$91   ;8AC46C|        |      ;
                       db $7E,$CA,$CC,$8A,$81,$91,$7E,$6F   ;8AC474|        |      ;
                       db $CB,$8A,$81,$91,$7E,$9A,$CB,$8A   ;8AC47C|        |      ;
                       db $81,$91,$7E,$AF,$CB,$8A           ;8AC484|        |000091;
                       db $81,$91,$7E,$B3,$CC,$8A,$81,$91   ;8AC48A|        |      ;
                       db $7E,$FC,$CC,$8A,$C3,$91,$7E,$7B   ;8AC492|        |      ;
                       db $CD,$8A,$C3,$91,$7E,$8F,$CD,$8A   ;8AC49A|        |      ;
                       db $E4,$91,$7E,$7B,$CD,$8A,$E4,$91   ;8AC4A2|        |      ;
                       db $7E,$8F,$CD,$8A,$05,$92,$7E,$7B   ;8AC4AA|        |      ;
                       db $CD,$8A,$05,$92,$7E,$8F,$CD,$8A   ;8AC4B2|        |      ;
                       db $26,$92,$7E,$D7,$CD,$8A           ;8AC4BA|        |000092;
                       db $26,$92,$7E,$D7,$CD,$8A,$47,$92   ;8AC4C0|        |      ;
                       db $7E,$F1,$CD,$8A                   ;8AC4C8|        |      ;
                       db $47,$92,$7E,$0B,$CE,$8A,$47,$92   ;8AC4CC|        |000092;
                       db $7E,$25,$CE,$8A                   ;8AC4D4|        |00CE25;
                       db $47,$92,$7E,$3F,$CE,$8A,$47,$92   ;8AC4D8|        |      ;
                       db $7E,$59,$CE,$8A,$BB,$90,$7E,$BE   ;8AC4E0|        |      ;
                       db $C9,$8A,$FD,$90,$7E,$BE,$C9,$8A   ;8AC4E8|        |      ;
                       db $3F,$91,$7E,$BF,$CB,$8A,$81,$91   ;8AC4F0|        |      ;
                       db $7E,$BF,$CB,$8A,$BB,$90,$7E,$C9   ;8AC4F8|        |      ;
                       db $C9,$8A,$FD,$90,$7E,$C9,$C9,$8A   ;8AC500|        |      ;
                       db $3F,$91,$7E,$CA,$CB,$8A,$81,$91   ;8AC508|        |      ;
                       db $7E,$CA,$CB,$8A,$BB,$90,$7E,$D4   ;8AC510|        |      ;
                       db $C9,$8A,$FD,$90,$7E,$D4,$C9,$8A   ;8AC518|        |      ;
                       db $3F,$91,$7E,$D5,$CB,$8A,$81,$91   ;8AC520|        |      ;
                       db $7E,$D5,$CB,$8A,$BB,$90,$7E,$DF   ;8AC528|        |      ;
                       db $C9,$8A,$FD,$90,$7E,$DF,$C9,$8A   ;8AC530|        |      ;
                       db $3F,$91,$7E,$E0,$CB,$8A,$81,$91   ;8AC538|        |      ;
                       db $7E,$E0,$CB,$8A,$BB,$90,$7E,$EA   ;8AC540|        |      ;
                       db $C9,$8A,$FD,$90,$7E,$EA,$C9,$8A   ;8AC548|        |      ;
                       db $3F,$91,$7E,$EB,$CB,$8A,$81,$91   ;8AC550|        |      ;
                       db $7E,$EB,$CB,$8A,$BB,$90,$7E,$F5   ;8AC558|        |      ;
                       db $C9,$8A,$FD,$90,$7E,$F5,$C9,$8A   ;8AC560|        |      ;
                       db $3F,$91,$7E,$F6,$CB,$8A,$81,$91   ;8AC568|        |      ;
                       db $7E,$F6,$CB,$8A,$BB,$90,$7E,$00   ;8AC570|        |      ;
                       db $CA,$8A,$FD,$90,$7E,$00,$CA,$8A   ;8AC578|        |      ;
                       db $3F,$91,$7E,$01,$CC,$8A,$81,$91   ;8AC580|        |      ;
                       db $7E,$01,$CC,$8A,$47,$92,$7E,$73   ;8AC588|        |      ;
                       db $CE,$8A,$47,$92,$7E,$8D,$CE,$8A   ;8AC590|        |      ;
                       db $9A,$90,$7E,$5E,$CA,$8A,$DC,$90   ;8AC598|        |      ;
                       db $7E,$5E,$CA,$8A,$1E,$91,$7E,$94   ;8AC5A0|        |      ;
                       db $CC,$8A,$60,$91,$7E,$94,$CC,$8A   ;8AC5A8|        |      ;
                       db $00,$18,$FE,$E2,$C3,$00,$18,$FE   ;8AC5B0|        |      ;
                       db $EA,$C3,$00,$B7,$00,$38,$20,$60   ;8AC5B8|        |      ;
                       db $21,$10,$00,$3D,$FE,$B0,$C2,$00   ;8AC5C0|        |      ;
                       db $BD,$FE,$A9,$C2,$FE,$B5,$C2,$FE   ;8AC5C8|        |      ;
                       db $BA,$C2,$05,$00,$0A,$00,$0F,$00   ;8AC5D0|        |      ;
                       db $14,$00,$FE,$90,$C2,$1C,$00,$FE   ;8AC5D8|        |      ;
                       db $F9,$C3,$00,$20,$FE,$BF,$C2,$1D   ;8AC5E0|        |      ;
                       db $00,$22,$00,$23,$00,$24,$00,$25   ;8AC5E8|        |      ;
                       db $00,$15,$00,$17,$00,$19,$00,$00   ;8AC5F0|        |      ;
                       db $17,$1D,$00,$26,$00,$27,$00,$28   ;8AC5F8|        |      ;
                       db $00,$29,$00,$00,$08,$15,$00,$17   ;8AC600|        |      ;
                       db $00,$19,$00,$00,$20,$15,$00,$17   ;8AC608|        |      ;
                       db $00,$19,$00,$00,$1B,$02,$00,$07   ;8AC610|        |      ;
                       db $00,$0C,$00,$11,$00,$00,$04,$16   ;8AC618|        |      ;
                       db $00,$18,$04,$1A,$00,$00,$0C,$2A   ;8AC620|        |      ;
                       db $00,$2B,$00,$2C,$00,$2D,$00,$00   ;8AC628|        |      ;
                       db $0B,$32,$00,$33,$00,$34,$00,$35   ;8AC630|        |      ;
                       db $00,$00,$05,$2E,$00,$2F,$00,$30   ;8AC638|        |      ;
                       db $00,$31,$00,$00,$03,$15,$00,$17   ;8AC640|        |      ;
                       db $00,$19,$00,$00,$0F,$32,$00,$33   ;8AC648|        |      ;
                       db $00,$34,$00,$35,$00,$00,$06,$2E   ;8AC650|        |      ;
                       db $00,$2F,$00,$30,$00,$31,$00,$00   ;8AC658|        |      ;
                       db $0A,$15,$00,$17,$00,$19,$00,$00   ;8AC660|        |      ;
                       db $07,$32,$00,$33,$00,$34,$00,$35   ;8AC668|        |      ;
                       db $00,$00,$07,$2E,$00,$2F,$00,$30   ;8AC670|        |      ;
                       db $00,$31,$00,$00,$10,$1D,$00,$36   ;8AC678|        |      ;
                       db $00,$37,$00,$38,$00,$39,$00,$15   ;8AC680|        |      ;
                       db $00,$17,$00,$19,$00,$00,$1B,$FE   ;8AC688|        |      ;
                       db $D2,$C2,$04,$00,$FE,$DD,$C2,$09   ;8AC690|        |      ;
                       db $03,$16,$00,$18,$02,$FE,$0A,$C3   ;8AC698|        |      ;
                       db $0E,$00,$FE,$15,$C3,$13,$00,$00   ;8AC6A0|        |      ;
                       db $04,$1A,$00,$00,$1E,$22,$00,$23   ;8AC6A8|        |      ;
                       db $00,$24,$00,$25,$00,$15,$00,$17   ;8AC6B0|        |      ;
                       db $00,$19,$00,$00,$17,$2E,$00,$2F   ;8AC6B8|        |      ;
                       db $00,$30,$00,$31,$00,$00,$08,$15   ;8AC6C0|        |      ;
                       db $00,$17,$00,$19,$00,$00,$0A,$32   ;8AC6C8|        |      ;
                       db $00,$33,$00,$34,$00,$35,$00,$00   ;8AC6D0|        |      ;
                       db $06,$2E,$00,$2F,$00,$30,$00,$31   ;8AC6D8|        |      ;
                       db $00,$00,$10,$22,$00,$23,$00,$24   ;8AC6E0|        |      ;
                       db $00,$25,$00,$15,$00,$17,$00,$19   ;8AC6E8|        |      ;
                       db $00,$00,$18,$22,$00,$23,$00,$24   ;8AC6F0|        |      ;
                       db $00,$25,$00,$00,$08,$16,$00,$18   ;8AC6F8|        |      ;
                       db $02,$1A,$00,$00,$0E,$02,$00,$07   ;8AC700|        |      ;
                       db $00,$0C,$00,$11,$00,$00,$0F,$22   ;8AC708|        |      ;
                       db $00,$23,$00,$24,$00,$25,$00,$15   ;8AC710|        |      ;
                       db $00,$17,$00,$19,$00,$00,$18,$2E   ;8AC718|        |      ;
                       db $00,$2F,$00,$30,$00,$31,$00,$00   ;8AC720|        |      ;
                       db $07,$15,$00,$17,$00,$19,$00,$00   ;8AC728|        |      ;
                       db $0A,$32,$00,$33,$00,$34,$00,$35   ;8AC730|        |      ;
                       db $00,$00,$07,$2E,$00,$2F,$00,$30   ;8AC738|        |      ;
                       db $00,$31,$00,$00,$10,$36,$00,$37   ;8AC740|        |      ;
                       db $00,$38,$00,$39,$00,$15,$00,$17   ;8AC748|        |      ;
                       db $00,$19,$00,$00,$1B,$FE,$D2,$C2   ;8AC750|        |      ;
                       db $04,$00,$FE,$DD,$C2,$09,$03,$16   ;8AC758|        |      ;
                       db $00,$18,$02,$FE,$0A,$C3,$0E,$00   ;8AC760|        |      ;
                       db $FE,$15,$C3,$13,$00,$00,$04,$1A   ;8AC768|        |      ;
                       db $00,$00,$1E,$1D,$00,$22,$00,$23   ;8AC770|        |      ;
                       db $00,$24,$00,$25,$00,$15,$00,$17   ;8AC778|        |      ;
                       db $00,$19,$00,$00,$17,$1D,$00,$26   ;8AC780|        |      ;
                       db $00,$27,$00,$28,$00,$29,$00,$00   ;8AC788|        |      ;
                       db $08,$15,$00,$17,$00,$19,$00,$00   ;8AC790|        |      ;
                       db $20,$15,$00,$17,$00,$19,$00,$00   ;8AC798|        |      ;
                       db $1B,$02,$00,$07,$00,$0C,$00,$11   ;8AC7A0|        |      ;
                       db $00,$00,$04,$16,$00,$18,$04,$1A   ;8AC7A8|        |      ;
                       db $00,$00,$0C,$2A,$00,$2B,$00,$2C   ;8AC7B0|        |      ;
                       db $00,$2D,$00,$00,$0B,$32,$00,$33   ;8AC7B8|        |      ;
                       db $00,$34,$00,$35,$00,$00,$05,$2E   ;8AC7C0|        |      ;
                       db $00,$2F,$00,$30,$00,$31,$00,$00   ;8AC7C8|        |      ;
                       db $03,$15,$00,$17,$00,$19,$00,$00   ;8AC7D0|        |      ;
                       db $0F,$32,$00,$33,$00,$34,$00,$35   ;8AC7D8|        |      ;
                       db $00,$00,$06,$2E,$00,$2F,$00,$30   ;8AC7E0|        |      ;
                       db $00,$31,$00,$00,$0A,$15,$00,$17   ;8AC7E8|        |      ;
                       db $00,$19,$00,$00,$07,$32,$00,$33   ;8AC7F0|        |      ;
                       db $00,$34,$00,$35,$00,$00,$07,$32   ;8AC7F8|        |      ;
                       db $00,$33,$00,$34,$00,$35,$00,$00   ;8AC800|        |      ;
                       db $09,$32,$00,$33,$00,$34,$00,$35   ;8AC808|        |      ;
                       db $00,$00,$07,$1D,$00,$36,$00,$37   ;8AC810|        |      ;
                       db $00,$38,$00,$39,$00,$15,$00,$17   ;8AC818|        |      ;
                       db $00,$19,$00,$00,$1B,$FE,$D2,$C2   ;8AC820|        |      ;
                       db $04,$00,$FE,$DD,$C2,$09,$03,$16   ;8AC828|        |      ;
                       db $00,$18,$02,$FE,$0A,$C3,$0E,$00   ;8AC830|        |      ;
                       db $FE,$15,$C3,$13,$00,$00,$04,$1A   ;8AC838|        |      ;
                       db $00,$00,$1E,$22,$00,$23,$00,$24   ;8AC840|        |      ;
                       db $00,$25,$00,$15,$00,$17,$00,$19   ;8AC848|        |      ;
                       db $00,$00,$17,$2E,$00,$2F,$00,$30   ;8AC850|        |      ;
                       db $00,$31,$00,$00,$08,$15,$00,$17   ;8AC858|        |      ;
                       db $00,$19,$00,$00,$0A,$32,$00,$33   ;8AC860|        |      ;
                       db $00,$34,$00,$35,$00,$00,$06,$2E   ;8AC868|        |      ;
                       db $00,$2F,$00,$30,$00,$31,$00,$00   ;8AC870|        |      ;
                       db $10,$3A,$00,$3B,$00,$3C,$00,$3D   ;8AC878|        |      ;
                       db $00,$15,$00,$17,$00,$19,$00,$00   ;8AC880|        |      ;
                       db $1F,$3A,$00,$3B,$00,$3C,$00,$3D   ;8AC888|        |      ;
                       db $00,$16,$00,$18,$02,$1A,$00,$00   ;8AC890|        |      ;
                       db $1E,$22,$00,$23,$00,$24,$00,$25   ;8AC898|        |      ;
                       db $00,$15,$00,$17,$00,$19,$00,$00   ;8AC8A0|        |      ;
                       db $18,$2E,$00,$2F,$00,$30,$00,$31   ;8AC8A8|        |      ;
                       db $00,$00,$07,$15,$00,$17,$00,$19   ;8AC8B0|        |      ;
                       db $00,$00,$0A,$32,$00,$33,$00,$34   ;8AC8B8|        |      ;
                       db $00,$35,$00,$00,$07,$32,$00,$33   ;8AC8C0|        |      ;
                       db $00,$34,$00,$35,$00,$00,$08,$36   ;8AC8C8|        |      ;
                       db $00,$37,$00,$38,$00,$39,$00,$00   ;8AC8D0|        |      ;
                       db $08,$15,$00,$17,$00,$19,$00,$00   ;8AC8D8|        |      ;
                       db $1B,$FE,$D2,$C2,$04,$00,$FE,$DD   ;8AC8E0|        |      ;
                       db $C2,$09,$03,$16,$00,$18,$02,$FE   ;8AC8E8|        |      ;
                       db $0A,$C3,$0E,$00,$FE,$15,$C3,$13   ;8AC8F0|        |      ;
                       db $00,$00,$04,$1A,$00,$00,$1E,$FE   ;8AC8F8|        |      ;
                       db $F2,$C3,$FF,$E4,$C5,$3E,$04,$00   ;8AC900|        |      ;
                       db $01,$FF,$07,$C9,$3F,$00,$1C,$00   ;8AC908|        |      ;
                       db $40,$00,$41,$00,$42,$00,$43,$00   ;8AC910|        |      ;
                       db $FE,$F9,$C3,$FE,$90,$C2,$01,$00   ;8AC918|        |      ;
                       db $06,$00,$0B,$00,$10,$00,$00,$0A   ;8AC920|        |      ;
                       db $FF,$E4,$C5                       ;8AC928|        |      ;
                       JSL.L CODE_FL_8481D6                 ;8AC92B|22D68184|8481D6;
                       CMP.W #$0004                         ;8AC92F|C90400  |      ;
                       BCS +                                ;8AC932|B004    |8AC938;
                       JSL.L CODE_FL_89A509                 ;8AC934|2209A589|89A509;
 
                     + RTL                                  ;8AC938|6B      |      ;
 
       CODE_FL_8AC939:
                       LDA.L $7E933B                        ;8AC939|AF3B937E|7E933B;
                       TAX                                  ;8AC93D|AA      |      ;
                       LDA.L $7E90AB,X                      ;8AC93E|BFAB907E|7E90AB;
                       STA.B $CF                            ;8AC942|85CF    |0000CF;
                       LDA.L $7E90AD,X                      ;8AC944|BFAD907E|7E90AD;
                       STA.B $D1                            ;8AC948|85D1    |0000D1;
                       LDA.L $7E909D,X                      ;8AC94A|BF9D907E|7E909D;
                       STA.B $D3                            ;8AC94E|85D3    |0000D3;
                       LDA.L $7E90A0,X                      ;8AC950|BFA0907E|7E90A0;
                       AND.W #$4000                         ;8AC954|290040  |      ;
                       STA.B $DE                            ;8AC957|85DE    |0000DE;
                       LDA.L $7E90A0,X                      ;8AC959|BFA0907E|7E90A0;
                       AND.W #$0E00                         ;8AC95D|29000E  |      ;
                       STA.B $DA                            ;8AC960|85DA    |0000DA;
                       STZ.B $DC                            ;8AC962|64DC    |0000DC;
                       LDA.W #$F1FF                         ;8AC964|A9FFF1  |      ;
                       STA.B $D8                            ;8AC967|85D8    |0000D8;
                       JSL.L CODE_FL_80C08D                 ;8AC969|228DC080|80C08D;
 
                       RTL                                  ;8AC96D|6B      |      ;
                       db $FF,$92,$C9,$8A,$01,$6D,$C9,$1D   ;8AC96E|        |      ;
                       db $00,$FF,$26,$A5,$89,$2B,$C9,$02   ;8AC976|        |      ;
                       db $6D,$C9,$20,$00,$04,$6D,$C9,$21   ;8AC97E|        |      ;
                       db $00,$02,$6D,$C9,$20,$00,$FF,$D6   ;8AC986|        |      ;
                       db $A4,$89,$72,$C9                   ;8AC98E|        |      ;
                       JSR.W CODE_FN_8AC342                 ;8AC992|2042C3  |8AC342;
                       JSR.W CODE_FN_8AC36A                 ;8AC995|206AC3  |8AC36A;
                       RTL                                  ;8AC998|6B      |      ;
                       db $02,$6D,$C9,$1E,$00,$04,$6D,$C9   ;8AC999|        |      ;
                       db $1F,$00,$02,$6D,$C9,$1E,$00,$FF   ;8AC9A1|        |      ;
                       db $D6,$A4,$89,$6E,$C9               ;8AC9A9|        |      ;
                       db $10,$6D,$C9,$1C,$00,$10,$6D,$C9   ;8AC9AE|        |8ACA1D;
                       db $1D,$00,$FF,$D6,$A4,$89,$6E,$C9   ;8AC9B6|        |00FF00;
                       db $12,$6D,$C9,$1C,$00,$FF,$D6,$A4   ;8AC9BE|        |      ;
                       db $89,$6E,$C9,$43,$6D,$C9,$1C,$00   ;8AC9C6|        |      ;
                       db $FF,$D6,$A4,$89,$6E,$C9,$05,$6D   ;8AC9CE|        |      ;
                       db $C9,$1C,$00,$FF,$D6,$A4,$89,$6E   ;8AC9D6|        |      ;
                       db $C9,$0C,$6D,$C9,$1C,$00,$FF,$D6   ;8AC9DE|        |      ;
                       db $A4,$89,$6E,$C9,$03,$6D,$C9,$1C   ;8AC9E6|        |      ;
                       db $00,$FF,$D6,$A4,$89,$6E,$C9,$1E   ;8AC9EE|        |      ;
                       db $6D,$C9,$1C,$00,$FF,$D6,$A4,$89   ;8AC9F6|        |      ;
                       db $6E,$C9,$17,$6D,$C9,$1C,$00,$FF   ;8AC9FE|        |      ;
                       db $D6,$A4,$89,$6E,$C9               ;8ACA06|        |      ;
                       db $10,$6D,$C9,$1C,$00,$FF,$D6,$A4   ;8ACA0B|        |8ACA7A;
                       db $89,$0B,$CA,$10,$6D,$C9,$1D,$00   ;8ACA13|        |      ;
                       db $FF,$D6,$A4,$89,$16,$CA           ;8ACA1B|        |89A4D6;
                       db $FF,$7A,$C2,$8A,$FF,$5A,$CA,$8A   ;8ACA21|        |      ;
                       db $FF,$8F,$A5,$88,$28,$CF,$01,$00   ;8ACA29|        |      ;
                       db $FF,$5D,$A5,$89,$4A,$8F,$7E,$05   ;8ACA31|        |      ;
                       db $02,$39,$C9,$24,$00,$01,$39,$C9   ;8ACA39|        |      ;
                       db $23,$00,$02,$39,$C9,$22,$00,$01   ;8ACA41|        |      ;
                       db $39,$C9,$23,$00,$FF,$A8,$A5,$89   ;8ACA49|        |      ;
                       db $4A,$8F,$7E,$39,$CA,$FF,$E9,$A4   ;8ACA51|        |      ;
                       db $89                               ;8ACA59|        |      ;
                       JSR.W CODE_FN_8AC34A                 ;8ACA5A|204AC3  |8AC34A;
                       RTL                                  ;8ACA5D|6B      |      ;
                       db $FF,$E9,$A4,$89,$FF,$7A,$C2,$8A   ;8ACA5E|        |      ;
                       db $FF,$9B,$CA,$8A,$FF,$8F,$A5,$88   ;8ACA66|        |      ;
                       db $28,$CF,$01,$00,$FF,$5D,$A5,$89   ;8ACA6E|        |      ;
                       db $4B,$8F,$7E,$05,$02,$39,$C9,$24   ;8ACA76|        |      ;
                       db $00,$01,$39,$C9,$23,$00,$02,$39   ;8ACA7E|        |      ;
                       db $C9,$22,$00,$01,$39,$C9,$23,$00   ;8ACA86|        |      ;
                       db $FF,$A8,$A5,$89,$4B,$8F,$7E,$7A   ;8ACA8E|        |      ;
                       db $CA,$FF,$E9,$A4,$89               ;8ACA96|        |      ;
                       JSR.W CODE_FN_8AC372                 ;8ACA9B|2072C3  |8AC372;
                       RTL                                  ;8ACA9E|6B      |      ;
                       db $FF,$7A,$C2,$8A,$1E,$6D,$C9,$25   ;8ACA9F|        |      ;
                       db $00,$FF,$8F,$A5,$88,$48,$CF,$01   ;8ACAA7|        |      ;
                       db $00,$FF,$D6,$A4,$89,$6E,$C9,$FF   ;8ACAAF|        |      ;
                       db $7A,$C2,$8A,$1E,$6D,$C9,$25,$00   ;8ACAB7|        |      ;
                       db $FF,$8F,$A5,$88,$48,$CF,$01,$00   ;8ACABF|        |      ;
                       db $FF,$D6,$A4,$89,$6E,$C9,$FF,$7A   ;8ACAC7|        |      ;
                       db $C2,$8A,$FF,$E8,$CA,$8A,$1E,$6D   ;8ACACF|        |      ;
                       db $C9,$25,$00,$FF,$8F,$A5,$88,$48   ;8ACAD7|        |      ;
                       db $CF,$01,$00,$FF,$D6,$A4,$89,$6E   ;8ACADF|        |      ;
                       db $C9                               ;8ACAE7|        |      ;
                       LDA.B $96                            ;8ACAE8|A596    |000096;
                       PHA                                  ;8ACAEA|48      |      ;
                       LDA.W #$909A                         ;8ACAEB|A99A90  |      ;
                       STA.B $96                            ;8ACAEE|8596    |000096;
                       JSL.L CODE_FL_8ABFEB                 ;8ACAF0|22EBBF8A|8ABFEB;
                       JSL.L CODE_FL_89A62C                 ;8ACAF4|222CA689|89A62C;
                       db $31,$CB,$8A                       ;8ACAF8|        |      ;
                       PLA                                  ;8ACAFB|68      |      ;
                       STA.B $96                            ;8ACAFC|8596    |000096;
                       RTL                                  ;8ACAFE|6B      |      ;
                       db $FF,$7A,$C2,$8A,$FF,$1A,$CB,$8A   ;8ACAFF|        |      ;
                       db $1E,$6D,$C9,$25,$00,$FF,$8F,$A5   ;8ACB07|        |      ;
                       db $88,$48,$CF,$01,$00,$FF,$D6,$A4   ;8ACB0F|        |      ;
                       db $89,$6E,$C9                       ;8ACB17|        |      ;
                       LDA.B $96                            ;8ACB1A|A596    |000096;
                       PHA                                  ;8ACB1C|48      |      ;
                       LDA.W #$90DC                         ;8ACB1D|A9DC90  |      ;
                       STA.B $96                            ;8ACB20|8596    |000096;
                       JSL.L CODE_FL_8ABFEB                 ;8ACB22|22EBBF8A|8ABFEB;
                       JSL.L CODE_FL_89A62C                 ;8ACB26|222CA689|89A62C;
                       db $50,$CB,$8A                       ;8ACB2A|        |      ;
                       PLA                                  ;8ACB2D|68      |      ;
                       STA.B $96                            ;8ACB2E|8596    |000096;
                       RTL                                  ;8ACB30|6B      |      ;
                       db $FF,$7A,$C2,$8A,$FF,$8F,$A5,$88   ;8ACB31|        |      ;
                       db $08,$CF,$01,$00,$04,$39,$C9,$24   ;8ACB39|        |      ;
                       db $00,$04,$39,$C9,$23,$00,$16,$39   ;8ACB41|        |      ;
                       db $C9,$22,$00,$FF,$E9,$A4,$89,$FF   ;8ACB49|        |      ;
                       db $7A,$C2,$8A,$FF,$8F,$A5,$88,$08   ;8ACB51|        |      ;
                       db $CF,$01,$00,$04,$39,$C9,$24,$00   ;8ACB59|        |      ;
                       db $04,$39,$C9,$23,$00,$16,$39,$C9   ;8ACB61|        |      ;
                       db $22,$00,$FF,$E9,$A4,$89,$FF,$93   ;8ACB69|        |      ;
                       db $CB,$8A,$01,$6D,$C9,$27,$00,$FF   ;8ACB71|        |      ;
                       db $26,$A5,$89,$2B,$C9,$02,$6D,$C9   ;8ACB79|        |      ;
                       db $2A,$00,$04,$6D,$C9,$2B,$00,$02   ;8ACB81|        |      ;
                       db $6D,$C9,$2A,$00,$FF,$D6,$A4,$89   ;8ACB89|        |      ;
                       db $73,$CB                           ;8ACB91|        |      ;
                       JSR.W CODE_FN_8AC392                 ;8ACB93|2092C3  |8AC392;
                       JSR.W CODE_FN_8AC3BA                 ;8ACB96|20BAC3  |8AC3BA;
                       RTL                                  ;8ACB99|6B      |      ;
                       db $02,$6D,$C9,$28,$00,$04,$6D,$C9   ;8ACB9A|        |      ;
                       db $29,$00,$02,$6D,$C9,$28,$00,$FF   ;8ACBA2|        |      ;
                       db $D6,$A4,$89,$6F,$CB               ;8ACBAA|        |      ;
                       db $10,$6D,$C9,$26,$00,$10,$6D,$C9   ;8ACBAF|        |8ACC1E;
                       db $27,$00,$FF,$D6,$A4,$89,$6F,$CB   ;8ACBB7|        |000000;
                       db $12,$6D,$C9,$26,$00,$FF,$D6,$A4   ;8ACBBF|        |      ;
                       db $89,$6F,$CB,$43,$6D,$C9,$26,$00   ;8ACBC7|        |      ;
                       db $FF,$D6,$A4,$89,$6F,$CB,$05,$6D   ;8ACBCF|        |      ;
                       db $C9,$26,$00,$FF,$D6,$A4,$89,$6F   ;8ACBD7|        |      ;
                       db $CB,$0C,$6D,$C9,$26,$00,$FF,$D6   ;8ACBDF|        |      ;
                       db $A4,$89,$6F,$CB,$03,$6D,$C9,$26   ;8ACBE7|        |      ;
                       db $00,$FF,$D6,$A4,$89,$6F,$CB,$1E   ;8ACBEF|        |      ;
                       db $6D,$C9,$26,$00,$FF,$D6,$A4,$89   ;8ACBF7|        |      ;
                       db $6F,$CB,$17,$6D,$C9,$26,$00,$FF   ;8ACBFF|        |      ;
                       db $D6,$A4,$89,$6F,$CB               ;8ACC07|        |      ;
                       db $10,$6D,$C9,$26,$00,$FF,$D6,$A4   ;8ACC0C|        |8ACC7B;
                       db $89,$0C,$CC,$10,$6D,$C9,$27,$00   ;8ACC14|        |      ;
                       db $FF,$D6,$A4,$89,$17,$CC           ;8ACC1C|        |89A4D6;
                       db $FF,$7A,$C2,$8A,$FF,$5B,$CC,$8A   ;8ACC22|        |      ;
                       db $FF,$8F,$A5,$88,$08,$CF,$01,$00   ;8ACC2A|        |      ;
                       db $FF,$5D,$A5,$89,$4C,$8F,$7E,$05   ;8ACC32|        |      ;
                       db $02,$39,$C9,$2E,$00,$01,$39,$C9   ;8ACC3A|        |      ;
                       db $2D,$00,$02,$39,$C9,$2C,$00,$01   ;8ACC42|        |      ;
                       db $39,$C9,$2D,$00,$FF,$A8,$A5,$89   ;8ACC4A|        |      ;
                       db $4C,$8F,$7E,$3A,$CC,$FF,$E9,$A4   ;8ACC52|        |      ;
                       db $89                               ;8ACC5A|        |      ;
                       JSR.W CODE_FN_8AC39A                 ;8ACC5B|209AC3  |8AC39A;
                       RTL                                  ;8ACC5E|6B      |      ;
                       db $FF,$7A,$C2,$8A,$FF,$98,$CC,$8A   ;8ACC5F|        |      ;
                       db $FF,$8F,$A5,$88,$08,$CF,$01,$00   ;8ACC67|        |      ;
                       db $FF,$5D,$A5,$89,$4D,$8F,$7E,$05   ;8ACC6F|        |      ;
                       db $02,$39,$C9,$2E,$00,$01,$39,$C9   ;8ACC77|        |      ;
                       db $2D,$00,$02,$39,$C9,$2C,$00,$01   ;8ACC7F|        |      ;
                       db $39,$C9,$2D,$00,$FF,$A8,$A5,$89   ;8ACC87|        |      ;
                       db $4D,$8F,$7E,$77,$CC,$FF,$E9,$A4   ;8ACC8F|        |      ;
                       db $89                               ;8ACC97|        |      ;
                       JSR.W CODE_FN_8AC3C2                 ;8ACC98|20C2C3  |8AC3C2;
                       RTL                                  ;8ACC9B|6B      |      ;
                       db $FF,$7A,$C2,$8A,$1E,$6D,$C9,$2F   ;8ACC9C|        |      ;
                       db $00,$FF,$8F,$A5,$88,$48,$CF,$01   ;8ACCA4|        |      ;
                       db $00,$FF,$D6,$A4,$89,$6F,$CB,$FF   ;8ACCAC|        |      ;
                       db $7A,$C2,$8A,$1E,$6D,$C9,$2F,$00   ;8ACCB4|        |      ;
                       db $FF,$8F,$A5,$88,$48,$CF,$01,$00   ;8ACCBC|        |      ;
                       db $FF,$D6,$A4,$89,$6F,$CB,$FF,$7A   ;8ACCC4|        |      ;
                       db $C2,$8A,$FF,$E5,$CC,$8A,$1E,$6D   ;8ACCCC|        |      ;
                       db $C9,$2F,$00,$FF,$8F,$A5,$88,$48   ;8ACCD4|        |      ;
                       db $CF,$01,$00,$FF,$D6,$A4,$89,$6F   ;8ACCDC|        |      ;
                       db $CB                               ;8ACCE4|        |      ;
                       LDA.B $96                            ;8ACCE5|A596    |000096;
                       PHA                                  ;8ACCE7|48      |      ;
                       LDA.W #$911E                         ;8ACCE8|A91E91  |      ;
                       STA.B $96                            ;8ACCEB|8596    |000096;
                       JSL.L CODE_FL_8ABFEB                 ;8ACCED|22EBBF8A|8ABFEB;
                       JSL.L CODE_FL_89A62C                 ;8ACCF1|222CA689|89A62C;
                       db $2E,$CD,$8A                       ;8ACCF5|        |      ;
                       PLA                                  ;8ACCF8|68      |      ;
                       STA.B $96                            ;8ACCF9|8596    |000096;
                       RTL                                  ;8ACCFB|6B      |      ;
                       db $FF,$7A,$C2,$8A,$FF,$17,$CD,$8A   ;8ACCFC|        |      ;
                       db $1E,$6D,$C9,$2F,$00,$FF,$8F,$A5   ;8ACD04|        |      ;
                       db $88,$48,$CF,$01,$00,$FF,$D6,$A4   ;8ACD0C|        |      ;
                       db $89,$6F,$CB                       ;8ACD14|        |      ;
                       LDA.B $96                            ;8ACD17|A596    |000096;
                       PHA                                  ;8ACD19|48      |      ;
                       LDA.W #$9160                         ;8ACD1A|A96091  |      ;
                       STA.B $96                            ;8ACD1D|8596    |000096;
                       JSL.L CODE_FL_8ABFEB                 ;8ACD1F|22EBBF8A|8ABFEB;
                       JSL.L CODE_FL_89A62C                 ;8ACD23|222CA689|89A62C;
                       db $4D,$CD,$8A                       ;8ACD27|        |      ;
                       PLA                                  ;8ACD2A|68      |      ;
                       STA.B $96                            ;8ACD2B|8596    |000096;
                       RTL                                  ;8ACD2D|6B      |      ;
                       db $FF,$7A,$C2,$8A,$FF,$8F,$A5,$88   ;8ACD2E|        |      ;
                       db $08,$CF,$01,$00,$04,$39,$C9,$2E   ;8ACD36|        |      ;
                       db $00,$04,$39,$C9,$2D,$00,$16,$39   ;8ACD3E|        |      ;
                       db $C9,$2C,$00,$FF,$E9,$A4,$89,$FF   ;8ACD46|        |      ;
                       db $7A,$C2,$8A,$FF,$8F,$A5,$88,$08   ;8ACD4E|        |      ;
                       db $CF,$01,$00,$04,$39,$C9,$2E,$00   ;8ACD56|        |      ;
                       db $04,$39,$C9,$2D,$00,$16,$39,$C9   ;8ACD5E|        |      ;
                       db $2C,$00,$FF,$E9,$A4,$89,$FF,$7A   ;8ACD66|        |      ;
                       db $C2,$8A,$10,$6D,$C9,$33,$00,$FF   ;8ACD6E|        |      ;
                       db $D6,$A4,$89,$70,$CD,$FF,$7A,$C2   ;8ACD76|        |      ;
                       db $8A,$10,$6D,$C9,$32,$00,$10,$6D   ;8ACD7E|        |      ;
                       db $C9,$33,$00,$FF,$D6,$A4,$89,$6C   ;8ACD86|        |      ;
                       db $CD,$FF,$7A,$C2,$8A,$FF,$8F,$A5   ;8ACD8E|        |      ;
                       db $88,$08,$CF,$01,$00,$03,$6D,$C9   ;8ACD96|        |      ;
                       db $32,$00,$03,$6D,$C9,$33,$00,$03   ;8ACD9E|        |      ;
                       db $6D,$C9,$32,$00,$03,$6D,$C9,$33   ;8ACDA6|        |      ;
                       db $00,$03,$6D,$C9,$32,$00,$03,$6D   ;8ACDAE|        |      ;
                       db $C9,$33,$00,$03,$6D,$C9,$32,$00   ;8ACDB6|        |      ;
                       db $03,$6D,$C9,$33,$00,$03,$6D,$C9   ;8ACDBE|        |      ;
                       db $32,$00,$03,$6D,$C9,$33,$00,$FF   ;8ACDC6|        |      ;
                       db $D6,$A4,$89,$6C,$CD,$FF,$E9,$A4   ;8ACDCE|        |      ;
                       db $89,$FF,$E6,$CD,$8A,$FE,$6D,$C9   ;8ACDD6|        |      ;
                       db $FF,$FF,$FF,$D6,$A4,$89,$DB,$CD   ;8ACDDE|        |      ;
                       LDX.W #$0004                         ;8ACDE6|A20400  |      ;
                       LDY.W #$0008                         ;8ACDE9|A00800  |      ;
                       JSL.L CODE_FL_899E35                 ;8ACDEC|22359E89|899E35;
                       RTL                                  ;8ACDF0|6B      |      ;
                       db $FF,$00,$CE,$8A,$FE,$6D,$C9,$FF   ;8ACDF1|        |      ;
                       db $FF,$FF,$D6,$A4,$89,$F5,$CD       ;8ACDF9|        |      ;
                       LDX.W #$0002                         ;8ACE00|A20200  |      ;
                       LDY.W #$0002                         ;8ACE03|A00200  |      ;
                       JSL.L CODE_FL_899E35                 ;8ACE06|22359E89|899E35;
                       RTL                                  ;8ACE0A|6B      |      ;
                       db $FF,$1A,$CE,$8A,$FE,$6D,$C9,$FF   ;8ACE0B|        |8ACE1A;
                       db $FF,$FF,$D6,$A4,$89,$0F,$CE,$A2   ;8ACE13|        |A4D6FF;
                       db $03,$00,$A0,$03,$00,$22,$35,$9E   ;8ACE1B|        |000000;
                       db $89,$6B,$FF,$34,$CE,$8A,$FE,$6D   ;8ACE23|        |      ;
                       db $C9,$FF,$FF,$FF,$D6,$A4,$89,$29   ;8ACE2B|        |      ;
                       db $CE,$A2,$03,$00,$A0,$04,$00,$22   ;8ACE33|        |0003A2;
                       db $35,$9E,$89,$6B                   ;8ACE3B|        |00009E;
                       db $FF,$4E,$CE,$8A,$FE,$6D,$C9,$FF   ;8ACE3F|        |      ;
                       db $FF                               ;8ACE47|        |      ;
                       db $FF,$D6,$A4,$89,$43,$CE           ;8ACE48|        |89A4D6;
                       LDX.W #$0002                         ;8ACE4E|A20200  |      ;
                       LDY.W #$0005                         ;8ACE51|A00500  |      ;
                       JSL.L CODE_FL_899E35                 ;8ACE54|22359E89|899E35;
                       RTL                                  ;8ACE58|6B      |      ;
                       db $FF,$68,$CE,$8A,$FE,$6D,$C9,$FF   ;8ACE59|        |      ;
                       db $FF,$FF,$D6,$A4,$89,$5D,$CE       ;8ACE61|        |      ;
                       LDX.W #$0002                         ;8ACE68|A20200  |      ;
                       LDY.W #$0006                         ;8ACE6B|A00600  |      ;
                       JSL.L CODE_FL_899E35                 ;8ACE6E|22359E89|899E35;
                       RTL                                  ;8ACE72|6B      |      ;
                       db $FF,$82,$CE,$8A,$FE,$6D,$C9,$FF   ;8ACE73|        |      ;
                       db $FF                               ;8ACE7B|        |      ;
                       db $FF,$D6,$A4,$89,$77,$CE           ;8ACE7C|        |89A4D6;
                       LDX.W #$0002                         ;8ACE82|A20200  |      ;
                       LDY.W #$0007                         ;8ACE85|A00700  |      ;
                       JSL.L CODE_FL_899E35                 ;8ACE88|22359E89|899E35;
                       RTL                                  ;8ACE8C|6B      |      ;
                       db $FF,$9C,$CE,$8A,$FE,$6D,$C9,$FF   ;8ACE8D|        |      ;
                       db $FF                               ;8ACE95|        |      ;
                       db $FF,$D6,$A4,$89,$91,$CE           ;8ACE96|        |89A4D6;
                       LDX.W #$0002                         ;8ACE9C|A20200  |      ;
                       LDY.W #$0009                         ;8ACE9F|A00900  |      ;
                       JSL.L CODE_FL_899E35                 ;8ACEA2|22359E89|899E35;
                       RTL                                  ;8ACEA6|6B      |      ;
                       db $FF,$26,$A5,$89,$FB,$D2           ;8ACEA7|        |      ;
                       db $FF,$FC,$FC,$FB,$FA,$F8,$F8,$F7   ;8ACEAD|        |FBFCFC;
                       db $F6,$F5,$F5,$F9,$FC,$F9,$07,$04   ;8ACEB5|        |0000F5;
                       db $02,$01,$00,$00,$00,$FF,$FE,$FC   ;8ACEBD|        |      ;
                       db $F9,$00,$00,$05,$03,$02,$01,$00   ;8ACEC5|        |000000;
                       db $00,$FF,$FE,$FD,$FB,$00,$04,$02   ;8ACECD|        |      ;
                       db $01,$00,$00,$FF,$FE,$FC,$00,$02   ;8ACED5|        |000000;
                       db $01,$00,$00,$FF,$FE,$00,$00,$01   ;8ACEDD|        |000000;
                       db $00,$00,$FF,$00,$01,$00,$FF,$00   ;8ACEE5|        |      ;
                       db $01,$00,$FF,$00,$FF,$00,$01,$FF   ;8ACEED|        |000000;
                       db $00,$01,$FF,$01,$FF,$01,$FF,$01   ;8ACEF5|        |      ;
                       db $FF,$01,$FF,$01,$FF,$01,$FF,$01   ;8ACEFD|        |01FF01;
                       db $FF,$00,$80                       ;8ACF05|        |FC8000;
                       db $FC,$FA,$F8,$F7,$F6,$F6,$F5,$F5   ;8ACF08|        |      ;
                       db $F5,$F4,$F4,$F4,$F4,$F4,$F4,$F4   ;8ACF10|        |      ;
                       db $F4,$F4,$F4,$F4,$F5,$F5,$F5,$F6   ;8ACF18|        |      ;
                       db $F6,$F7,$F8,$FA,$FC,$00,$00,$80   ;8ACF20|        |      ;
                       db $FD,$FB,$F9,$F8,$F7,$F6,$F6,$F5   ;8ACF28|        |      ;
                       db $F5,$F4,$F4,$F4,$F3,$F3,$F3,$F3   ;8ACF30|        |      ;
                       db $F3,$F4,$F4,$F4,$F5,$F5,$F6,$F6   ;8ACF38|        |      ;
                       db $F7,$F8,$F9,$FB,$FD,$00,$00,$80   ;8ACF40|        |      ;
                       db $02,$04,$05,$06,$07,$07,$08,$08   ;8ACF48|        |      ;
                       db $08,$08,$08,$07,$07,$06,$05,$04   ;8ACF50|        |      ;
                       db $02,$00,$00,$80                   ;8ACF58|        |      ;
                       db $04,$02,$02,$02,$01,$01,$01,$00   ;8ACF5C|        |000002;
                       db $01,$00,$00,$00,$00,$00,$FF,$00   ;8ACF64|        |000000;
                       db $FF,$FF,$FF,$FE,$FE,$FE,$FC,$03   ;8ACF6C|        |FEFFFF;
                       db $02,$01,$00,$00,$FF,$FE,$FD,$02   ;8ACF74|        |      ;
                       db $01,$01,$00,$FF,$FF,$FE,$01,$01   ;8ACF7C|        |000001;
                       db $00,$FF,$FF,$01,$00,$FF,$01,$00   ;8ACF84|        |      ;
                       db $FF,$01,$00,$FF,$01,$FF,$01,$FF   ;8ACF8C|        |FF0001;
                       db $01,$FF,$01,$FF,$01,$FF,$01,$FF   ;8ACF94|        |0000FF;
                       db $01,$FF,$00,$80                   ;8ACF9C|        |0000FF;
 
       CODE_FL_8ACFA0:
                       PHB                                  ;8ACFA0|8B      |      ;
 
                       PHK                                  ;8ACFA1|4B      |      ;
                       PLB                                  ;8ACFA2|AB      |      ;
                       JSL.L CODE_FL_809C8A                 ;8ACFA3|228A9C80|809C8A;
                       JSR.W CODE_FN_8ABB58                 ;8ACFA7|2058BB  |8ABB58;
                       SEP #$20                             ;8ACFAA|E220    |      ;
                       LDA.B #$72                           ;8ACFAC|A972    |      ;
                       STA.W $01BC                          ;8ACFAE|8DBC01  |0001BC;
                       LDA.B #$78                           ;8ACFB1|A978    |      ;
                       STA.W $01BD                          ;8ACFB3|8DBD01  |0001BD;
                       LDA.B #$7C                           ;8ACFB6|A97C    |      ;
                       STA.W $01BE                          ;8ACFB8|8DBE01  |0001BE;
                       STZ.W $01BF                          ;8ACFBB|9CBF01  |0001BF;
                       LDA.B #$22                           ;8ACFBE|A922    |      ;
                       STA.W $01C0                          ;8ACFC0|8DC001  |0001C0;
                       LDA.B #$06                           ;8ACFC3|A906    |      ;
                       STA.W $01C1                          ;8ACFC5|8DC101  |0001C1;
                       LDA.B #$30                           ;8ACFC8|A930    |      ;
                       STA.W $01C9                          ;8ACFCA|8DC901  |0001C9;
                       STZ.W $01CA                          ;8ACFCD|9CCA01  |0001CA;
                       LDA.B #$16                           ;8ACFD0|A916    |      ;
                       STA.W $01E2                          ;8ACFD2|8DE201  |0001E2;
                       STZ.W $01E3                          ;8ACFD5|9CE301  |0001E3;
                       LDA.B #$20                           ;8ACFD8|A920    |      ;
                       STA.W $01E6                          ;8ACFDA|8DE601  |0001E6;
                       LDA.B #$B6                           ;8ACFDD|A9B6    |      ;
                       STA.W $01E7                          ;8ACFDF|8DE701  |0001E7;
                       JSL.L StartDecompression             ;8ACFE2|222DBB80|80BB2D;
                       dl CompGFX_TitleScreenForegroundYoshi;8ACFE6|        |97DC9A;
                       dl $7F5D00                           ;8ACFE9|        |7F5D00;
                       PHB                                  ;8ACFEC|8B      |      ;
                       PHK                                  ;8ACFED|4B      |      ;
                       PLB                                  ;8ACFEE|AB      |      ;
                       LDY.W #$CFF9                         ;8ACFEF|A0F9CF  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8ACFF2|22CAA080|80A0CA;
                       PLB                                  ;8ACFF6|AB      |      ;
                       BRA +                                ;8ACFF7|8008    |8AD001;
                       db $00,$5D,$7F,$00,$80,$80,$00,$20   ;8ACFF9|        |      ;
 
                     + JSL.L StartDecompression             ;8AD001|222DBB80|80BB2D;
                       dl DATA8_98AA62                      ;8AD005|        |98AA62;
                       dl $7F5D00                           ;8AD008|        |7F5D00;
                       PHB                                  ;8AD00B|8B      |      ;
                       PHK                                  ;8AD00C|4B      |      ;
                       PLB                                  ;8AD00D|AB      |      ;
                       LDY.W #$D018                         ;8AD00E|A018D0  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AD011|22CAA080|80A0CA;
                       PLB                                  ;8AD015|AB      |      ;
                       BRA +                                ;8AD016|8008    |8AD020;
                       db $00,$5D,$7F,$00,$2E,$80,$00,$00   ;8AD018|        |      ;
 
                     + JSL.L StartDecompression             ;8AD020|222DBB80|80BB2D;
                       dl CompGFX_PushAnyKeyTimeOver        ;8AD024|        |8CE813;
                       dl $7F5D00                           ;8AD027|        |7F5D00;
                       PHB                                  ;8AD02A|8B      |      ;
                       PHK                                  ;8AD02B|4B      |      ;
                       PLB                                  ;8AD02C|AB      |      ;
                       LDY.W #$D037                         ;8AD02D|A037D0  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AD030|22CAA080|80A0CA;
                       PLB                                  ;8AD034|AB      |      ;
                       BRA +                                ;8AD035|8008    |8AD03F;
                       db $00,$61,$7F,$00,$02,$80,$00,$1C   ;8AD037|        |      ;
 
                     + JSL.L StartDecompression             ;8AD03F|222DBB80|80BB2D;
                       dl DATA8_8DFECA                      ;8AD043|        |8DFECA;
                       dl $7F5D00                           ;8AD046|        |7F5D00;
                       PHB                                  ;8AD049|8B      |      ;
                       PHK                                  ;8AD04A|4B      |      ;
                       PLB                                  ;8AD04B|AB      |      ;
                       LDY.W #$D056                         ;8AD04C|A056D0  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AD04F|22CAA080|80A0CA;
                       PLB                                  ;8AD053|AB      |      ;
                       BRA +                                ;8AD054|8008    |8AD05E;
                       db $00,$5D,$7F,$00,$04,$80,$00,$1D   ;8AD056|        |      ;
 
                     + JSL.L StartDecompression             ;8AD05E|222DBB80|80BB2D;
                       dl DATA8_98C40F                      ;8AD062|        |98C40F;
                       dl $7E2800                           ;8AD065|        |7E2800;
                       PHB                                  ;8AD068|8B      |      ;
                       PHK                                  ;8AD069|4B      |      ;
                       PLB                                  ;8AD06A|AB      |      ;
                       LDY.W #$D075                         ;8AD06B|A075D0  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AD06E|22CAA080|80A0CA;
                       PLB                                  ;8AD072|AB      |      ;
                       BRA +                                ;8AD073|8008    |8AD07D;
                       db $00,$28,$7E,$00,$08,$80,$00,$78   ;8AD075|        |      ;
 
                     + LDA.L $7E391A                        ;8AD07D|AF1A397E|7E391A;
                       BNE +                                ;8AD081|D04F    |8AD0D2;
                       JSL.L StartDecompression             ;8AD083|222DBB80|80BB2D;
                       dl DATA8_98C0FE                      ;8AD087|        |98C0FE;
                       dl $7E86F6                           ;8AD08A|        |7E86F6;
                       JSL.L StartDecompression             ;8AD08D|222DBB80|80BB2D;
                       dl DATA8_98C271                      ;8AD091|        |98C271;
                       dl $7E4C1C                           ;8AD094|        |7E4C1C;
                       JSL.L StartDecompression             ;8AD097|222DBB80|80BB2D;
                       dl DATA8_98C2A9                      ;8AD09B|        |98C2A9;
                       dl $7E4E1C                           ;8AD09E|        |7E4E1C;
                       JSL.L StartDecompression             ;8AD0A1|222DBB80|80BB2D;
                       dl DATA8_98D2E9                      ;8AD0A5|        |98D2E9;
                       dl $7F5D00                           ;8AD0A8|        |7F5D00;
                       LDY.W #$0040                         ;8AD0AB|A04000  |      ;
                       LDX.W #$0000                         ;8AD0AE|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;8AD0B1|BF005D7F|7F5D00;
                       STA.L Palette_Buffer,X               ;8AD0B5|9FF6867E|7E86F6;
                       INX                                  ;8AD0B9|E8      |      ;
                       DEY                                  ;8AD0BA|88      |      ;
                       BNE -                                ;8AD0BB|D0F4    |8AD0B1;
                       PHB                                  ;8AD0BD|8B      |      ;
                       PHK                                  ;8AD0BE|4B      |      ;
                       PLB                                  ;8AD0BF|AB      |      ;
                       LDY.W #$D0CA                         ;8AD0C0|A0CAD0  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8AD0C3|227FA080|80A07F;
                       PLB                                  ;8AD0C7|AB      |      ;
                       BRA ++                               ;8AD0C8|8006    |8AD0D0;
                       db $F6,$86,$7E,$00,$02,$00           ;8AD0CA|        |      ;
 
                    ++ BRA ++                               ;8AD0D0|8051    |8AD123;
 
                     + JSL.L CODE_FL_848BE5                 ;8AD0D2|22E58B84|848BE5;
                       JSL.L StartDecompression             ;8AD0D6|222DBB80|80BB2D;
                       dl DATA8_98D32B                      ;8AD0DA|        |98D32B;
                       dl $7E86F6                           ;8AD0DD|        |7E86F6;
                       JSL.L StartDecompression             ;8AD0E0|222DBB80|80BB2D;
                       dl DATA8_98D560                      ;8AD0E4|        |98D560;
                       dl $7E4C1C                           ;8AD0E7|        |7E4C1C;
                       JSL.L StartDecompression             ;8AD0EA|222DBB80|80BB2D;
                       dl DATA8_98D5AE                      ;8AD0EE|        |98D5AE;
                       dl $7E4E1C                           ;8AD0F1|        |7E4E1C;
                       JSL.L StartDecompression             ;8AD0F4|222DBB80|80BB2D;
                       dl DATA8_98D2E9                      ;8AD0F8|        |98D2E9;
                       dl $7F5D00                           ;8AD0FB|        |7F5D00;
                       LDY.W #$0040                         ;8AD0FE|A04000  |      ;
                       LDX.W #$0000                         ;8AD101|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;8AD104|BF005D7F|7F5D00;
                       STA.L Palette_Buffer,X               ;8AD108|9FF6867E|7E86F6;
                       INX                                  ;8AD10C|E8      |      ;
                       DEY                                  ;8AD10D|88      |      ;
                       BNE -                                ;8AD10E|D0F4    |8AD104;
                       PHB                                  ;8AD110|8B      |      ;
                       PHK                                  ;8AD111|4B      |      ;
                       PLB                                  ;8AD112|AB      |      ;
                       LDY.W #$D11D                         ;8AD113|A01DD1  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;8AD116|227FA080|80A07F;
                       PLB                                  ;8AD11A|AB      |      ;
                       BRA ++                               ;8AD11B|8006    |8AD123;
                       db $F6,$86,$7E,$00,$02,$00           ;8AD11D|        |      ;
 
                    ++ LDA.B #$43                           ;8AD123|A943    |      ;
                       STA.W DMA7PARAM                      ;8AD125|8D7043  |004370;
                       LDA.B #$21                           ;8AD128|A921    |      ;
                       STA.W DMA7REG                        ;8AD12A|8D7143  |004371;
                       LDA.B #$09                           ;8AD12D|A909    |      ;
                       STA.W DMA7ADDRL                      ;8AD12F|8D7243  |004372;
                       LDA.B #$02                           ;8AD132|A902    |      ;
                       STA.W DMA7ADDRM                      ;8AD134|8D7343  |004373;
                       LDA.B #$00                           ;8AD137|A900    |      ;
                       STA.W DMA7ADDRH                      ;8AD139|8D7443  |004374;
                       LDA.B #$7E                           ;8AD13C|A97E    |      ;
                       STA.W HDMA7BANK                      ;8AD13E|8D7743  |004377;
                       JSL.L CODE_FL_80B38F                 ;8AD141|228FB380|80B38F;
                       LDA.B #$01                           ;8AD145|A901    |      ;
                       STA.W DMA6PARAM                      ;8AD147|8D6043  |004360;
                       LDA.B #$26                           ;8AD14A|A926    |      ;
                       STA.W DMA6REG                        ;8AD14C|8D6143  |004361;
                       LDA.B #$A6                           ;8AD14F|A9A6    |      ;
                       STA.W DMA6ADDRL                      ;8AD151|8D6243  |004362;
                       LDA.B #$D1                           ;8AD154|A9D1    |      ;
                       STA.W DMA6ADDRM                      ;8AD156|8D6343  |004363;
                       LDA.B #$8A                           ;8AD159|A98A    |      ;
                       STA.W DMA6ADDRH                      ;8AD15B|8D6443  |004364;
                       SEP #$20                             ;8AD15E|E220    |      ;
                       LDA.B #$C0                           ;8AD160|A9C0    |      ;
                       TSB.W $021E                          ;8AD162|0C1E02  |00021E;
                       REP #$20                             ;8AD165|C220    |      ;
                       JSL.L StartDecompression             ;8AD167|222DBB80|80BB2D;
                       dl DATA8_94AB19                      ;8AD16B|        |94AB19;
                       dl $7E533B                           ;8AD16E|        |7E533B;
                       LDA.W #$7E00                         ;8AD171|A9007E  |      ;
                       STA.W $19BD                          ;8AD174|8DBD19  |0019BD;
                       LDA.W #$533B                         ;8AD177|A93B53  |      ;
                       STA.W $19BC                          ;8AD17A|8DBC19  |0019BC;
                       JSL.L CODE_FL_899DE6                 ;8AD17D|22E69D89|899DE6;
                       LDA.W #$7E00                         ;8AD181|A9007E  |      ;
                       STA.W $19BD                          ;8AD184|8DBD19  |0019BD;
                       LDA.W #$533B                         ;8AD187|A93B53  |      ;
                       STA.W $19BC                          ;8AD18A|8DBC19  |0019BC;
                       LDX.W #$0000                         ;8AD18D|A20000  |      ;
                       LDY.W #$0000                         ;8AD190|A00000  |      ;
                       JSL.L CODE_FL_899E35                 ;8AD193|22359E89|899E35;
                       LDX.W #$0001                         ;8AD197|A20100  |      ;
                       LDY.W #$0001                         ;8AD19A|A00100  |      ;
                       JSL.L CODE_FL_899E35                 ;8AD19D|22359E89|899E35;
                       JSR.W CODE_FN_8AD1E2                 ;8AD1A1|20E2D1  |8AD1E2;
                       PLB                                  ;8AD1A4|AB      |      ;
                       RTL                                  ;8AD1A5|6B      |      ;
                       db $08,$01,$00,$68,$00,$FF,$67,$00   ;8AD1A6|        |      ;
                       db $FF,$28,$01,$00,$00               ;8AD1AE|        |      ;
 
       CODE_FL_8AD1B3:
                       PHB                                  ;8AD1B3|8B      |      ;
                       PHK                                  ;8AD1B4|4B      |      ;
                       PLB                                  ;8AD1B5|AB      |      ;
                       JSL.L CODE_FL_899E69                 ;8AD1B6|22699E89|899E69;
                       PHB                                  ;8AD1BA|8B      |      ;
                       PHK                                  ;8AD1BB|4B      |      ;
                       PLB                                  ;8AD1BC|AB      |      ;
                       LDY.W #$D1C7                         ;8AD1BD|A0C7D1  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;8AD1C0|22CAA080|80A0CA;
                       PLB                                  ;8AD1C4|AB      |      ;
                       BRA +                                ;8AD1C5|8008    |8AD1CF;
                       db $00,$28,$7E,$00,$02,$80,$00,$78   ;8AD1C7|        |      ;
 
                     + LDA.L $7E391A                        ;8AD1CF|AF1A397E|7E391A;
                       BEQ +                                ;8AD1D3|F007    |8AD1DC;
                       JSL.L CODE_FL_84908B                 ;8AD1D5|228B9084|84908B;
                       JSR.W CODE_FN_8ABD75                 ;8AD1D9|2075BD  |8ABD75;
 
                     + JSL.L CODE_FL_8AD2FB                 ;8AD1DC|22FBD28A|8AD2FB;
                       PLB                                  ;8AD1E0|AB      |      ;
                       RTL                                  ;8AD1E1|6B      |      ;
 
       CODE_FN_8AD1E2:
                       PHB                                  ;8AD1E2|8B      |      ;
                       PEA.W $7E00                          ;8AD1E3|F4007E  |8A7E00;
                       PLB                                  ;8AD1E6|AB      |      ;
                       PLB                                  ;8AD1E7|AB      |      ;
                       LDA.W #$00FF                         ;8AD1E8|A9FF00  |      ;
                       STA.W $036E                          ;8AD1EB|8D6E03  |7E036E;
                       JSR.W CODE_FN_8AD1F9                 ;8AD1EE|20F9D1  |8AD1F9;
                       JSR.W CODE_FN_8AD24F                 ;8AD1F1|204FD2  |8AD24F;
                       JSR.W CODE_FN_8AD2A5                 ;8AD1F4|20A5D2  |8AD2A5;
                       PLB                                  ;8AD1F7|AB      |      ;
                       RTS                                  ;8AD1F8|60      |      ;
 
       CODE_FN_8AD1F9:
                       LDX.W #$0000                         ;8AD1F9|A20000  |      ;
 
                     - STZ.W $6652,X                        ;8AD1FC|9E5266  |7E6652;
                       LDA.W #$0004                         ;8AD1FF|A90400  |      ;
                       STA.W $66AC,X                        ;8AD202|9DAC66  |7E66AC;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD205|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD209|29FF00  |      ;
                       BEQ --                               ;8AD20C|F0F7    |8AD205;
                       CMP.W #$0080                         ;8AD20E|C98000  |      ;
                       BCC --                               ;8AD211|90F2    |8AD205;
                       CMP.W #$00FF                         ;8AD213|C9FF00  |      ;
                       BCS --                               ;8AD216|B0ED    |8AD205;
                       STA.W $6670,X                        ;8AD218|9D7066  |7E6670;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD21B|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD21F|29FF00  |      ;
                       BEQ --                               ;8AD222|F0F7    |8AD21B;
                       CMP.W #$0010                         ;8AD224|C91000  |      ;
                       BCC --                               ;8AD227|90F2    |8AD21B;
                       CMP.W #$00E0                         ;8AD229|C9E000  |      ;
                       BCS --                               ;8AD22C|B0ED    |8AD21B;
                       STA.W $668E,X                        ;8AD22E|9D8E66  |7E668E;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD231|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD235|29FF00  |      ;
                       BEQ --                               ;8AD238|F0F7    |8AD231;
                       CMP.W #$0000                         ;8AD23A|C90000  |      ;
                       BCC --                               ;8AD23D|90F2    |8AD231;
                       CMP.W #$0004                         ;8AD23F|C90400  |      ;
                       BCS --                               ;8AD242|B0ED    |8AD231;
                       STA.W $6634,X                        ;8AD244|9D3466  |7E6634;
                       INX                                  ;8AD247|E8      |      ;
                       INX                                  ;8AD248|E8      |      ;
                       CPX.W #$000E                         ;8AD249|E00E00  |      ;
                       BNE -                                ;8AD24C|D0AE    |8AD1FC;
                       RTS                                  ;8AD24E|60      |      ;
 
       CODE_FN_8AD24F:
                       LDX.W #$0000                         ;8AD24F|A20000  |      ;
 
                     - STZ.W $6660,X                        ;8AD252|9E6066  |7E6660;
                       LDA.W #$0003                         ;8AD255|A90300  |      ;
                       STA.W $66BA,X                        ;8AD258|9DBA66  |7E66BA;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD25B|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD25F|29FF00  |      ;
                       BEQ --                               ;8AD262|F0F7    |8AD25B;
                       CMP.W #$0080                         ;8AD264|C98000  |      ;
                       BCC --                               ;8AD267|90F2    |8AD25B;
                       CMP.W #$00FF                         ;8AD269|C9FF00  |      ;
                       BCS --                               ;8AD26C|B0ED    |8AD25B;
                       STA.W $667E,X                        ;8AD26E|9D7E66  |7E667E;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD271|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD275|29FF00  |      ;
                       BEQ --                               ;8AD278|F0F7    |8AD271;
                       CMP.W #$0010                         ;8AD27A|C91000  |      ;
                       BCC --                               ;8AD27D|90F2    |8AD271;
                       CMP.W #$00E0                         ;8AD27F|C9E000  |      ;
                       BCS --                               ;8AD282|B0ED    |8AD271;
                       STA.W $669C,X                        ;8AD284|9D9C66  |7E669C;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD287|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD28B|29FF00  |      ;
                       BEQ --                               ;8AD28E|F0F7    |8AD287;
                       CMP.W #$0000                         ;8AD290|C90000  |      ;
                       BCC --                               ;8AD293|90F2    |8AD287;
                       CMP.W #$0004                         ;8AD295|C90400  |      ;
                       BCS --                               ;8AD298|B0ED    |8AD287;
                       STA.W $6642,X                        ;8AD29A|9D4266  |7E6642;
                       INX                                  ;8AD29D|E8      |      ;
                       INX                                  ;8AD29E|E8      |      ;
                       CPX.W #$000A                         ;8AD29F|E00A00  |      ;
                       BNE -                                ;8AD2A2|D0AE    |8AD252;
                       RTS                                  ;8AD2A4|60      |      ;
 
       CODE_FN_8AD2A5:
                       LDX.W #$0000                         ;8AD2A5|A20000  |      ;
 
                     - STZ.W $666A,X                        ;8AD2A8|9E6A66  |7E666A;
                       LDA.W #$0002                         ;8AD2AB|A90200  |      ;
                       STA.W $66C4,X                        ;8AD2AE|9DC466  |7E66C4;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD2B1|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD2B5|29FF00  |      ;
                       BEQ --                               ;8AD2B8|F0F7    |8AD2B1;
                       CMP.W #$0080                         ;8AD2BA|C98000  |      ;
                       BCC --                               ;8AD2BD|90F2    |8AD2B1;
                       CMP.W #$00FF                         ;8AD2BF|C9FF00  |      ;
                       BCS --                               ;8AD2C2|B0ED    |8AD2B1;
                       STA.W $6688,X                        ;8AD2C4|9D8866  |7E6688;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD2C7|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD2CB|29FF00  |      ;
                       BEQ --                               ;8AD2CE|F0F7    |8AD2C7;
                       CMP.W #$0010                         ;8AD2D0|C91000  |      ;
                       BCC --                               ;8AD2D3|90F2    |8AD2C7;
                       CMP.W #$00E0                         ;8AD2D5|C9E000  |      ;
                       BCS --                               ;8AD2D8|B0ED    |8AD2C7;
                       STA.W $66A6,X                        ;8AD2DA|9DA666  |7E66A6;
 
                    -- JSL.L CODE_FL_8481CD                 ;8AD2DD|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD2E1|29FF00  |      ;
                       BEQ --                               ;8AD2E4|F0F7    |8AD2DD;
                       CMP.W #$0000                         ;8AD2E6|C90000  |      ;
                       BCC --                               ;8AD2E9|90F2    |8AD2DD;
                       CMP.W #$0004                         ;8AD2EB|C90400  |      ;
                       BCS --                               ;8AD2EE|B0ED    |8AD2DD;
                       STA.W $664C,X                        ;8AD2F0|9D4C66  |7E664C;
                       INX                                  ;8AD2F3|E8      |      ;
                       INX                                  ;8AD2F4|E8      |      ;
                       CPX.W #$0006                         ;8AD2F5|E00600  |      ;
                       BNE -                                ;8AD2F8|D0AE    |8AD2A8;
                       RTS                                  ;8AD2FA|60      |      ;
 
       CODE_FL_8AD2FB:
                       LDA.W #$8600                         ;8AD2FB|A90086  |      ;
                       STA.B $D6                            ;8AD2FE|85D6    |0000D6;
                       LDA.W #$E18D                         ;8AD300|A98DE1  |      ;
                       STA.B $D5                            ;8AD303|85D5    |0000D5;
                       PHB                                  ;8AD305|8B      |      ;
                       PEA.W $7E00                          ;8AD306|F4007E  |8A7E00;
                       PLB                                  ;8AD309|AB      |      ;
                       PLB                                  ;8AD30A|AB      |      ;
                       JSR.W CODE_FN_8AD316                 ;8AD30B|2016D3  |8AD316;
                       JSR.W CODE_FN_8AD3E3                 ;8AD30E|20E3D3  |8AD3E3;
                       JSR.W CODE_FN_8AD4B0                 ;8AD311|20B0D4  |8AD4B0;
                       PLB                                  ;8AD314|AB      |      ;
                       RTL                                  ;8AD315|6B      |      ;
 
       CODE_FN_8AD316:
                       STZ.B $00                            ;8AD316|6400    |000000;
 
       CODE_JP_8AD318:
                       LDY.B $00                            ;8AD318|A400    |000000;
                       LDA.W $6634,Y                        ;8AD31A|B93466  |7E6634;
                       ASL A                                ;8AD31D|0A      |      ;
                       TAX                                  ;8AD31E|AA      |      ;
                       LDA.W $6652,Y                        ;8AD31F|B95266  |7E6652;
                       BNE +                                ;8AD322|D019    |8AD33D;
                       LDA.W $6634,Y                        ;8AD324|B93466  |7E6634;
                       INC A                                ;8AD327|1A      |      ;
                       STA.W $6634,Y                        ;8AD328|993466  |7E6634;
                       AND.W #$0004                         ;8AD32B|290400  |      ;
                       BEQ ++                               ;8AD32E|F006    |8AD336;
                       LDA.W #$0000                         ;8AD330|A90000  |      ;
                       STA.W $6634,Y                        ;8AD333|993466  |7E6634;
 
                    ++ LDA.L DATA8_8AD3D3,X                 ;8AD336|BFD3D38A|8AD3D3;
                       STA.W $6652,Y                        ;8AD33A|995266  |7E6652;
 
                     + LDA.W $66AC,Y                        ;8AD33D|B9AC66  |7E66AC;
                       DEC A                                ;8AD340|3A      |      ;
                       STA.W $66AC,Y                        ;8AD341|99AC66  |7E66AC;
                       BNE +                                ;8AD344|D014    |8AD35A;
                       LDA.W #$0004                         ;8AD346|A90400  |      ;
                       STA.W $66AC,Y                        ;8AD349|99AC66  |7E66AC;
                       LDA.W $6670,Y                        ;8AD34C|B97066  |7E6670;
                       DEC A                                ;8AD34F|3A      |      ;
                       STA.W $6670,Y                        ;8AD350|997066  |7E6670;
                       LDA.W $668E,Y                        ;8AD353|B98E66  |7E668E;
                       DEC A                                ;8AD356|3A      |      ;
                       STA.W $668E,Y                        ;8AD357|998E66  |7E668E;
 
                     + LDA.L DATA8_8AD3DB,X                 ;8AD35A|BFDBD38A|8AD3DB;
                       STA.B $D3                            ;8AD35E|85D3    |0000D3;
                       LDA.W $6670,Y                        ;8AD360|B97066  |7E6670;
                       STA.B $CF                            ;8AD363|85CF    |0000CF;
                       LDA.W $668E,Y                        ;8AD365|B98E66  |7E668E;
                       STA.B $D1                            ;8AD368|85D1    |0000D1;
                       PHY                                  ;8AD36A|5A      |      ;
                       JSL.L CODE_FL_80BBAF                 ;8AD36B|22AFBB80|80BBAF;
                       PLY                                  ;8AD36F|7A      |      ;
                       LDA.W $6652,Y                        ;8AD370|B95266  |7E6652;
                       DEC A                                ;8AD373|3A      |      ;
                       STA.W $6652,Y                        ;8AD374|995266  |7E6652;
                       LDA.W $6670,Y                        ;8AD377|B97066  |7E6670;
                       CMP.W #$FFF8                         ;8AD37A|C9F8FF  |      ;
                       BEQ +                                ;8AD37D|F008    |8AD387;
                       LDA.W $668E,Y                        ;8AD37F|B98E66  |7E668E;
                       CMP.W #$FFF8                         ;8AD382|C9F8FF  |      ;
                       BNE ++                               ;8AD385|D03F    |8AD3C6;
 
                     + LDA.B $A9                            ;8AD387|A5A9    |0000A9;
                       LSR A                                ;8AD389|4A      |      ;
                       BCC +                                ;8AD38A|901E    |8AD3AA;
 
                     - JSL.L CODE_FL_8481CD                 ;8AD38C|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD390|29FF00  |      ;
                       BEQ -                                ;8AD393|F0F7    |8AD38C;
                       CMP.W #$0030                         ;8AD395|C93000  |      ;
                       BCC -                                ;8AD398|90F2    |8AD38C;
                       CMP.W #$00FF                         ;8AD39A|C9FF00  |      ;
                       BCS -                                ;8AD39D|B0ED    |8AD38C;
                       STA.W $6670,Y                        ;8AD39F|997066  |7E6670;
                       LDA.W #$00FF                         ;8AD3A2|A9FF00  |      ;
                       STA.W $668E,Y                        ;8AD3A5|998E66  |7E668E;
                       BRA ++                               ;8AD3A8|801C    |8AD3C6;
 
                     + LDA.W #$00FF                         ;8AD3AA|A9FF00  |      ;
                       STA.W $6670,Y                        ;8AD3AD|997066  |7E6670;
 
                     - JSL.L CODE_FL_8481CD                 ;8AD3B0|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD3B4|29FF00  |      ;
                       BEQ -                                ;8AD3B7|F0F7    |8AD3B0;
                       CMP.W #$0030                         ;8AD3B9|C93000  |      ;
                       BCC -                                ;8AD3BC|90F2    |8AD3B0;
                       CMP.W #$00FF                         ;8AD3BE|C9FF00  |      ;
                       BCS -                                ;8AD3C1|B0ED    |8AD3B0;
                       STA.W $668E,Y                        ;8AD3C3|998E66  |7E668E;
 
                    ++ INY                                  ;8AD3C6|C8      |      ;
                       INY                                  ;8AD3C7|C8      |      ;
                       STY.B $00                            ;8AD3C8|8400    |000000;
                       CPY.W #$000E                         ;8AD3CA|C00E00  |      ;
                       BEQ +                                ;8AD3CD|F003    |8AD3D2;
                       JMP.W CODE_JP_8AD318                 ;8AD3CF|4C18D3  |8AD318;
 
                     + RTS                                  ;8AD3D2|60      |      ;
 
         DATA8_8AD3D3:
                       db $0E,$00,$06,$00,$0E,$00,$06,$00   ;8AD3D3|        |      ;
 
         DATA8_8AD3DB:
                       db $35,$00,$36,$00,$37,$00,$36,$00   ;8AD3DB|        |      ;
 
       CODE_FN_8AD3E3:
                       STZ.B $00                            ;8AD3E3|6400    |000000;
 
       CODE_JP_8AD3E5:
                       LDY.B $00                            ;8AD3E5|A400    |000000;
                       LDA.W $6642,Y                        ;8AD3E7|B94266  |7E6642;
                       ASL A                                ;8AD3EA|0A      |      ;
                       TAX                                  ;8AD3EB|AA      |      ;
                       LDA.W $6660,Y                        ;8AD3EC|B96066  |7E6660;
                       BNE +                                ;8AD3EF|D019    |8AD40A;
                       LDA.W $6642,Y                        ;8AD3F1|B94266  |7E6642;
                       INC A                                ;8AD3F4|1A      |      ;
                       STA.W $6642,Y                        ;8AD3F5|994266  |7E6642;
                       AND.W #$0004                         ;8AD3F8|290400  |      ;
                       BEQ ++                               ;8AD3FB|F006    |8AD403;
                       LDA.W #$0000                         ;8AD3FD|A90000  |      ;
                       STA.W $6642,Y                        ;8AD400|994266  |7E6642;
 
                    ++ LDA.L DATA8_8AD4A0,X                 ;8AD403|BFA0D48A|8AD4A0;
                       STA.W $6660,Y                        ;8AD407|996066  |7E6660;
 
                     + LDA.W $66BA,Y                        ;8AD40A|B9BA66  |7E66BA;
                       DEC A                                ;8AD40D|3A      |      ;
                       STA.W $66BA,Y                        ;8AD40E|99BA66  |7E66BA;
                       BNE +                                ;8AD411|D014    |8AD427;
                       LDA.W #$0003                         ;8AD413|A90300  |      ;
                       STA.W $66BA,Y                        ;8AD416|99BA66  |7E66BA;
                       LDA.W $667E,Y                        ;8AD419|B97E66  |7E667E;
                       DEC A                                ;8AD41C|3A      |      ;
                       STA.W $667E,Y                        ;8AD41D|997E66  |7E667E;
                       LDA.W $669C,Y                        ;8AD420|B99C66  |7E669C;
                       DEC A                                ;8AD423|3A      |      ;
                       STA.W $669C,Y                        ;8AD424|999C66  |7E669C;
 
                     + LDA.L DATA8_8AD4A8,X                 ;8AD427|BFA8D48A|8AD4A8;
                       STA.B $D3                            ;8AD42B|85D3    |0000D3;
                       LDA.W $667E,Y                        ;8AD42D|B97E66  |7E667E;
                       STA.B $CF                            ;8AD430|85CF    |0000CF;
                       LDA.W $669C,Y                        ;8AD432|B99C66  |7E669C;
                       STA.B $D1                            ;8AD435|85D1    |0000D1;
                       PHY                                  ;8AD437|5A      |      ;
                       JSL.L CODE_FL_80BBAF                 ;8AD438|22AFBB80|80BBAF;
                       PLY                                  ;8AD43C|7A      |      ;
                       LDA.W $6660,Y                        ;8AD43D|B96066  |7E6660;
                       DEC A                                ;8AD440|3A      |      ;
                       STA.W $6660,Y                        ;8AD441|996066  |7E6660;
                       LDA.W $667E,Y                        ;8AD444|B97E66  |7E667E;
                       CMP.W #$FFF8                         ;8AD447|C9F8FF  |      ;
                       BEQ +                                ;8AD44A|F008    |8AD454;
                       LDA.W $669C,Y                        ;8AD44C|B99C66  |7E669C;
                       CMP.W #$FFF8                         ;8AD44F|C9F8FF  |      ;
                       BNE ++                               ;8AD452|D03F    |8AD493;
 
                     + LDA.B $A9                            ;8AD454|A5A9    |0000A9;
                       LSR A                                ;8AD456|4A      |      ;
                       BCC +                                ;8AD457|901E    |8AD477;
 
                     - JSL.L CODE_FL_8481CD                 ;8AD459|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD45D|29FF00  |      ;
                       BEQ -                                ;8AD460|F0F7    |8AD459;
                       CMP.W #$0030                         ;8AD462|C93000  |      ;
                       BCC -                                ;8AD465|90F2    |8AD459;
                       CMP.W #$00FF                         ;8AD467|C9FF00  |      ;
                       BCS -                                ;8AD46A|B0ED    |8AD459;
                       STA.W $667E,Y                        ;8AD46C|997E66  |7E667E;
                       LDA.W #$00FF                         ;8AD46F|A9FF00  |      ;
                       STA.W $669C,Y                        ;8AD472|999C66  |7E669C;
                       BRA ++                               ;8AD475|801C    |8AD493;
 
                     + LDA.W #$00FF                         ;8AD477|A9FF00  |      ;
                       STA.W $667E,Y                        ;8AD47A|997E66  |7E667E;
 
                     - JSL.L CODE_FL_8481CD                 ;8AD47D|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD481|29FF00  |      ;
                       BEQ -                                ;8AD484|F0F7    |8AD47D;
                       CMP.W #$0030                         ;8AD486|C93000  |      ;
                       BCC -                                ;8AD489|90F2    |8AD47D;
                       CMP.W #$00FF                         ;8AD48B|C9FF00  |      ;
                       BCS -                                ;8AD48E|B0ED    |8AD47D;
                       STA.W $669C,Y                        ;8AD490|999C66  |7E669C;
 
                    ++ INY                                  ;8AD493|C8      |      ;
                       INY                                  ;8AD494|C8      |      ;
                       STY.B $00                            ;8AD495|8400    |000000;
                       CPY.W #$000A                         ;8AD497|C00A00  |      ;
                       BEQ +                                ;8AD49A|F003    |8AD49F;
                       JMP.W CODE_JP_8AD3E5                 ;8AD49C|4CE5D3  |8AD3E5;
 
                     + RTS                                  ;8AD49F|60      |      ;
 
         DATA8_8AD4A0:
                       db $10,$00,$06,$00,$10,$00,$06,$00   ;8AD4A0|        |      ;
 
         DATA8_8AD4A8:
                       db $38,$00,$39,$00,$3A,$00,$39,$00   ;8AD4A8|        |      ;
 
       CODE_FN_8AD4B0:
                       STZ.B $00                            ;8AD4B0|6400    |000000;
 
       CODE_JP_8AD4B2:
                       LDY.B $00                            ;8AD4B2|A400    |000000;
                       LDA.W $664C,Y                        ;8AD4B4|B94C66  |7E664C;
                       ASL A                                ;8AD4B7|0A      |      ;
                       TAX                                  ;8AD4B8|AA      |      ;
                       LDA.W $666A,Y                        ;8AD4B9|B96A66  |7E666A;
                       BNE +                                ;8AD4BC|D019    |8AD4D7;
                       LDA.W $664C,Y                        ;8AD4BE|B94C66  |7E664C;
                       INC A                                ;8AD4C1|1A      |      ;
                       STA.W $664C,Y                        ;8AD4C2|994C66  |7E664C;
                       AND.W #$0004                         ;8AD4C5|290400  |      ;
                       BEQ ++                               ;8AD4C8|F006    |8AD4D0;
                       LDA.W #$0000                         ;8AD4CA|A90000  |      ;
                       STA.W $664C,Y                        ;8AD4CD|994C66  |7E664C;
 
                    ++ LDA.L DATA8_8AD56D,X                 ;8AD4D0|BF6DD58A|8AD56D;
                       STA.W $666A,Y                        ;8AD4D4|996A66  |7E666A;
 
                     + LDA.W $66C4,Y                        ;8AD4D7|B9C466  |7E66C4;
                       DEC A                                ;8AD4DA|3A      |      ;
                       STA.W $66C4,Y                        ;8AD4DB|99C466  |7E66C4;
                       BNE +                                ;8AD4DE|D014    |8AD4F4;
                       LDA.W #$0002                         ;8AD4E0|A90200  |      ;
                       STA.W $66C4,Y                        ;8AD4E3|99C466  |7E66C4;
                       LDA.W $6688,Y                        ;8AD4E6|B98866  |7E6688;
                       DEC A                                ;8AD4E9|3A      |      ;
                       STA.W $6688,Y                        ;8AD4EA|998866  |7E6688;
                       LDA.W $66A6,Y                        ;8AD4ED|B9A666  |7E66A6;
                       DEC A                                ;8AD4F0|3A      |      ;
                       STA.W $66A6,Y                        ;8AD4F1|99A666  |7E66A6;
 
                     + LDA.L DATA8_8AD575,X                 ;8AD4F4|BF75D58A|8AD575;
                       STA.B $D3                            ;8AD4F8|85D3    |0000D3;
                       LDA.W $6688,Y                        ;8AD4FA|B98866  |7E6688;
                       STA.B $CF                            ;8AD4FD|85CF    |0000CF;
                       LDA.W $66A6,Y                        ;8AD4FF|B9A666  |7E66A6;
                       STA.B $D1                            ;8AD502|85D1    |0000D1;
                       PHY                                  ;8AD504|5A      |      ;
                       JSL.L CODE_FL_80BBAF                 ;8AD505|22AFBB80|80BBAF;
                       PLY                                  ;8AD509|7A      |      ;
                       LDA.W $666A,Y                        ;8AD50A|B96A66  |7E666A;
                       DEC A                                ;8AD50D|3A      |      ;
                       STA.W $666A,Y                        ;8AD50E|996A66  |7E666A;
                       LDA.W $6688,Y                        ;8AD511|B98866  |7E6688;
                       CMP.W #$FFF8                         ;8AD514|C9F8FF  |      ;
                       BEQ +                                ;8AD517|F008    |8AD521;
                       LDA.W $66A6,Y                        ;8AD519|B9A666  |7E66A6;
                       CMP.W #$FFF8                         ;8AD51C|C9F8FF  |      ;
                       BNE ++                               ;8AD51F|D03F    |8AD560;
 
                     + LDA.B $A9                            ;8AD521|A5A9    |0000A9;
                       LSR A                                ;8AD523|4A      |      ;
                       BCC +                                ;8AD524|901E    |8AD544;
 
                     - JSL.L CODE_FL_8481CD                 ;8AD526|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD52A|29FF00  |      ;
                       BEQ -                                ;8AD52D|F0F7    |8AD526;
                       CMP.W #$0030                         ;8AD52F|C93000  |      ;
                       BCC -                                ;8AD532|90F2    |8AD526;
                       CMP.W #$00FF                         ;8AD534|C9FF00  |      ;
                       BCS -                                ;8AD537|B0ED    |8AD526;
                       STA.W $6688,Y                        ;8AD539|998866  |7E6688;
                       LDA.W #$00FF                         ;8AD53C|A9FF00  |      ;
                       STA.W $66A6,Y                        ;8AD53F|99A666  |7E66A6;
                       BRA ++                               ;8AD542|801C    |8AD560;
 
                     + LDA.W #$00FF                         ;8AD544|A9FF00  |      ;
                       STA.W $6688,Y                        ;8AD547|998866  |7E6688;
 
                     - JSL.L CODE_FL_8481CD                 ;8AD54A|22CD8184|8481CD;
                       AND.W #$00FF                         ;8AD54E|29FF00  |      ;
                       BEQ -                                ;8AD551|F0F7    |8AD54A;
                       CMP.W #$0030                         ;8AD553|C93000  |      ;
                       BCC -                                ;8AD556|90F2    |8AD54A;
                       CMP.W #$00FF                         ;8AD558|C9FF00  |      ;
                       BCS -                                ;8AD55B|B0ED    |8AD54A;
                       STA.W $66A6,Y                        ;8AD55D|99A666  |7E66A6;
 
                    ++ INY                                  ;8AD560|C8      |      ;
                       INY                                  ;8AD561|C8      |      ;
                       STY.B $00                            ;8AD562|8400    |000000;
                       CPY.W #$0006                         ;8AD564|C00600  |      ;
                       BEQ +                                ;8AD567|F003    |8AD56C;
                       JMP.W CODE_JP_8AD4B2                 ;8AD569|4CB2D4  |8AD4B2;
 
                     + RTS                                  ;8AD56C|60      |      ;
 
         DATA8_8AD56D:
                       db $0F,$00,$07,$00,$0F,$00,$07,$00   ;8AD56D|        |      ;
 
         DATA8_8AD575:
                       db $3B,$00,$3C,$00,$3D,$00,$3C,$00   ;8AD575|        |      ;
                       db $C2,$E8,$D5,$3C,$E1,$00,$00,$00   ;8AD57D|        |      ;
                       db $00,$C2,$C3,$DA,$84,$E4,$00,$00   ;8AD585|        |      ;
                       db $00,$00,$C2,$B5,$E8,$F0,$EF,$00   ;8AD58D|        |      ;
                       db $00,$00,$00,$C2,$40,$EC,$49,$F2   ;8AD595|        |      ;
                       db $00,$00,$00,$00,$D5,$00,$20,$FB   ;8AD59D|        |      ;
                       db $02,$FC,$0E,$FA,$03,$D3,$74,$F1   ;8AD5A5|        |      ;
                       db $8B,$ED,$00,$5C,$A8,$8A,$ED,$01   ;8AD5AD|        |      ;
                       db $52,$A8,$8A,$DF,$06,$DE,$26,$A8   ;8AD5B5|        |      ;
                       db $8A,$D1,$F5,$C2,$C9,$D5,$CE,$D5   ;8AD5BD|        |      ;
                       db $C9,$D5,$C9,$D5,$C6,$02,$F9,$02   ;8AD5C5|        |      ;
                       db $D8,$F9,$04,$D8,$D0,$CD,$FF,$CF   ;8AD5CD|        |      ;
                       db $CE,$C5,$01,$C4,$80,$00,$80,$00   ;8AD5D5|        |      ;
                       db $FF,$F8,$00,$30,$0C,$37,$D9,$A1   ;8AD5DD|        |      ;
                       db $D5,$8A,$FF,$EF,$AC,$AB,$8A,$E5   ;8AD5E5|        |      ;
                       db $C8,$00,$11,$32,$3A,$27,$3C,$3F   ;8AD5ED|        |      ;
                       db $FD,$12,$37,$48,$36,$F2,$30,$28   ;8AD5F5|        |      ;
                       db $44,$F2,$FB,$05,$22,$32,$36,$2B   ;8AD5FD|        |      ;
                       db $2C,$FB,$02,$3F,$3F,$E0,$F5,$EE   ;8AD605|        |      ;
                       db $E2,$B6,$8A,$EE,$20,$B7,$8A,$12   ;8AD60D|        |      ;
                       db $48,$30,$F2,$2B,$28,$35,$28,$F2   ;8AD615|        |      ;
                       db $37,$32,$F2,$36,$2B,$32,$3A,$F2   ;8AD61D|        |      ;
                       db $3C,$32,$38,$FD,$2B,$32,$3A,$F2   ;8AD625|        |      ;
                       db $37,$32,$F2,$33,$2F,$24,$3C,$F2   ;8AD62D|        |      ;
                       db $37,$2B,$2C,$36,$F2,$2A,$24,$30   ;8AD635|        |      ;
                       db $28,$47,$FD,$12,$48,$39,$28,$F2   ;8AD63D|        |      ;
                       db $2A,$32,$37,$F2,$2F,$32,$37,$36   ;8AD645|        |      ;
                       db $F2,$37,$32,$F2,$36,$2B,$32,$3A   ;8AD64D|        |      ;
                       db $44,$FD,$36,$32,$F2,$33,$24,$3C   ;8AD655|        |      ;
                       db $F2,$24,$37,$37,$28,$31,$37,$2C   ;8AD65D|        |      ;
                       db $32,$31,$47,$E0,$F5,$1D,$2B,$2C   ;8AD665|        |      ;
                       db $36,$F2,$2C,$36,$F2,$37,$2B,$28   ;8AD66D|        |      ;
                       db $F2,$FB,$03,$26,$38,$35,$36,$32   ;8AD675|        |      ;
                       db $35,$FB,$02,$3F,$FD,$E4,$EC,$1D   ;8AD67D|        |      ;
                       db $32,$F2,$37,$2B,$28,$F2,$35,$2C   ;8AD685|        |      ;
                       db $2A,$2B,$37,$44,$F2,$E8,$EC,$32   ;8AD68D|        |      ;
                       db $35,$F2,$2F,$28,$29,$37,$47,$FD   ;8AD695|        |      ;
                       db $E8,$EC,$0F,$35,$32,$30,$F2,$37   ;8AD69D|        |      ;
                       db $32,$33,$44,$F2,$E8,$EC,$37,$32   ;8AD6A5|        |      ;
                       db $F2,$25,$32,$37,$37,$32,$30,$47   ;8AD6AD|        |      ;
                       db $FD,$E8,$E5,$EC,$12,$37,$F2,$26   ;8AD6B5|        |      ;
                       db $24,$31,$F2,$30,$32,$39,$28,$F2   ;8AD6BD|        |      ;
                       db $29,$35,$28,$28,$2F,$3C,$3F,$E8   ;8AD6C5|        |      ;
                       db $E0,$F5,$EC,$22,$32,$38,$F2,$26   ;8AD6CD|        |      ;
                       db $24,$31,$F2,$38,$36,$28,$F2,$28   ;8AD6D5|        |      ;
                       db $2C,$37,$2B,$28,$35,$FD,$37,$2B   ;8AD6DD|        |      ;
                       db $28,$F2,$FB,$04,$C8,$0B,$0A,$FB   ;8AD6E5|        |      ;
                       db $02,$F2,$C8,$00,$32,$35,$F2,$FB   ;8AD6ED|        |      ;
                       db $04,$C8,$0B,$0B,$FB,$02,$F2,$C8   ;8AD6F5|        |      ;
                       db $00,$0B,$38,$37,$37,$32,$31,$47   ;8AD6FD|        |      ;
                       db $FD,$E8,$EC,$E8,$1D,$2B,$2C,$36   ;8AD705|        |      ;
                       db $F2,$2C,$36,$F2,$2B,$32,$3A,$F2   ;8AD70D|        |      ;
                       db $3C,$32,$38,$F2,$26,$24,$31,$FD   ;8AD715|        |      ;
                       db $24,$35,$35,$24,$31,$2A,$28,$F2   ;8AD71D|        |      ;
                       db $37,$2B,$28,$F2,$33,$24,$31,$28   ;8AD725|        |      ;
                       db $2F,$36,$3F,$EC,$E8,$E0,$F5,$EC   ;8AD72D|        |      ;
                       db $12,$29,$F2,$3C,$32,$38,$F2,$3A   ;8AD735|        |      ;
                       db $24,$31,$37,$44,$F2,$3C,$32,$38   ;8AD73D|        |      ;
                       db $F2,$26,$24,$31,$FD,$27,$35,$32   ;8AD745|        |      ;
                       db $33,$F2,$37,$2B,$28,$30,$44,$F2   ;8AD74D|        |      ;
                       db $2D,$38,$36,$37,$F2,$2F,$2C,$2E   ;8AD755|        |      ;
                       db $28,$FD,$37,$2B,$2C,$36,$3F,$E8   ;8AD75D|        |      ;
                       db $E0,$F5,$EC,$0A,$2F,$2C,$2A,$31   ;8AD765|        |      ;
                       db $F2,$37,$2B,$35,$28,$28,$F2,$32   ;8AD76D|        |      ;
                       db $35,$F2,$30,$32,$35,$28,$FD,$2F   ;8AD775|        |      ;
                       db $2C,$2E,$28,$F2,$33,$24,$31,$28   ;8AD77D|        |      ;
                       db $2F,$36,$F2,$39,$28,$35,$37,$2C   ;8AD785|        |      ;
                       db $26,$24,$2F,$2F,$3C,$FD,$32,$35   ;8AD78D|        |      ;
                       db $F2,$2B,$32,$35,$2C,$3D,$32,$31   ;8AD795|        |      ;
                       db $37,$24,$2F,$2F,$3C,$44,$F2,$24   ;8AD79D|        |      ;
                       db $31,$27,$FD,$37,$2B,$28,$3C,$F2   ;8AD7A5|        |      ;
                       db $3A,$2C,$2F,$2F,$F2,$27,$2C,$36   ;8AD7AD|        |      ;
                       db $24,$33,$33,$28,$24,$35,$3F,$3F   ;8AD7B5|        |      ;
                       db $E8,$EC,$E8,$E0,$F5,$EC,$22,$32   ;8AD7BD|        |      ;
                       db $38,$F2,$26,$24,$31,$F2,$30,$24   ;8AD7C5|        |      ;
                       db $2E,$28,$F2,$30,$32,$35,$28,$FD   ;8AD7CD|        |      ;
                       db $27,$2C,$36,$24,$33,$33,$28,$24   ;8AD7D5|        |      ;
                       db $35,$47,$F2,$E4,$14,$28,$28,$33   ;8AD7DD|        |      ;
                       db $F2,$2A,$32,$2C,$31,$2A,$44,$FD   ;8AD7E5|        |      ;
                       db $E4,$24,$31,$27,$F2,$27,$32,$31   ;8AD7ED|        |      ;
                       db $48,$37,$F2,$30,$2C,$36,$36,$F2   ;8AD7F5|        |      ;
                       db $24,$31,$3C,$47,$FD,$E3,$0A,$2B   ;8AD7FD|        |      ;
                       db $44,$F2,$37,$2B,$28,$35,$28,$48   ;8AD805|        |      ;
                       db $36,$F2,$32,$31,$28,$F2,$30,$32   ;8AD80D|        |      ;
                       db $35,$28,$3F,$E8,$E0,$F5,$22,$32   ;8AD815|        |      ;
                       db $38,$F2,$26,$24,$31,$F2,$28,$39   ;8AD81D|        |      ;
                       db $28,$31,$F2,$35,$24,$2C,$36,$28   ;8AD825|        |      ;
                       db $FD,$37,$2B,$28,$F2,$3A,$2B,$32   ;8AD82D|        |      ;
                       db $2F,$28,$F2,$36,$37,$24,$26,$2E   ;8AD835|        |      ;
                       db $F2,$25,$3C,$FD,$33,$35,$28,$36   ;8AD83D|        |      ;
                       db $36,$2C,$31,$2A,$F2,$28,$2C,$37   ;8AD845|        |      ;
                       db $2B,$28,$35,$F2,$37,$2B,$28,$FD   ;8AD84D|        |      ;
                       db $FB,$04,$C8,$0B,$15,$FB,$02,$F2   ;8AD855|        |      ;
                       db $C8,$00,$32,$35,$F2,$FB,$04,$C8   ;8AD85D|        |      ;
                       db $0B,$1B,$FB,$02,$F2,$C8,$00,$0B   ;8AD865|        |      ;
                       db $38,$37,$37,$32,$31,$47,$EC,$E8   ;8AD86D|        |      ;
                       db $E0,$F5,$EC,$0B,$38,$37,$F2,$27   ;8AD875|        |      ;
                       db $32,$31,$48,$37,$F2,$2B,$2C,$37   ;8AD87D|        |      ;
                       db $F2,$37,$2B,$28,$F2,$37,$32,$33   ;8AD885|        |      ;
                       db $FD,$32,$35,$F2,$37,$2B,$28,$F2   ;8AD88D|        |      ;
                       db $FB,$0F,$10,$24,$30,$28,$F2,$FB   ;8AD895|        |      ;
                       db $02,$2C,$36,$F2,$FB,$0F,$18,$39   ;8AD89D|        |      ;
                       db $28,$35,$FB,$02,$3F,$3F,$E8,$EF   ;8AD8A5|        |      ;
                       db $3A,$B7,$8A,$EE,$89,$B7,$8A,$E0   ;8AD8AD|        |      ;
                       db $F5,$17,$32,$3A,$F2,$2C,$37,$48   ;8AD8B5|        |      ;
                       db $36,$F2,$37,$2C,$30,$28,$EE,$E2   ;8AD8BD|        |      ;
                       db $B6,$8A,$EE,$20,$B7,$8A,$EC,$F2   ;8AD8C5|        |      ;
                       db $37,$32,$FD,$37,$28,$24,$26,$2B   ;8AD8CD|        |      ;
                       db $F2,$3C,$32,$38,$F2,$24,$25,$32   ;8AD8D5|        |      ;
                       db $38,$37,$FD,$FB,$07,$0C,$32,$30   ;8AD8DD|        |      ;
                       db $25,$32,$36,$FB,$02,$F2,$24,$31   ;8AD8E5|        |      ;
                       db $27,$F2,$FB,$05,$0C,$2B,$24,$2C   ;8AD8ED|        |      ;
                       db $31,$36,$FB,$02,$3F,$E0,$F5,$12   ;8AD8F5|        |      ;
                       db $37,$48,$36,$F2,$24,$F2,$2F,$2C   ;8AD8FD|        |      ;
                       db $37,$37,$2F,$28,$F2,$2B,$24,$35   ;8AD905|        |      ;
                       db $27,$28,$35,$FD,$37,$32,$F2,$26   ;8AD90D|        |      ;
                       db $2F,$28,$24,$35,$F2,$37,$2B,$2C   ;8AD915|        |      ;
                       db $36,$F2,$3A,$24,$3C,$44,$F2,$36   ;8AD91D|        |      ;
                       db $32,$FD,$3C,$32,$38,$48,$35,$28   ;8AD925|        |      ;
                       db $F2,$35,$28,$3A,$24,$35,$27,$28   ;8AD92D|        |      ;
                       db $27,$F2,$3A,$2C,$37,$2B,$FD,$24   ;8AD935|        |      ;
                       db $F2,$2B,$2C,$2A,$2B,$28,$35,$F2   ;8AD93D|        |      ;
                       db $36,$26,$32,$35,$28,$3F,$E0,$F5   ;8AD945|        |      ;
                       db $0A,$F2,$FB,$07,$F2,$0C,$32,$30   ;8AD94D|        |      ;
                       db $25,$32,$FB,$02,$F2,$2C,$36,$F2   ;8AD955|        |      ;
                       db $3A,$2B,$28,$31,$F2,$3C,$32,$38   ;8AD95D|        |      ;
                       db $FD,$3C,$32,$38,$F2,$26,$2F,$28   ;8AD965|        |      ;
                       db $24,$35,$F2,$30,$24,$31,$3C,$F2   ;8AD96D|        |      ;
                       db $33,$24,$31,$28,$2F,$36,$FD,$36   ;8AD975|        |      ;
                       db $2C,$30,$38,$2F,$37,$24,$31,$28   ;8AD97D|        |      ;
                       db $32,$38,$36,$2F,$3C,$47,$FD,$E5   ;8AD985|        |      ;
                       db $20,$24,$37,$26,$2B,$F2,$37,$2B   ;8AD98D|        |      ;
                       db $2C,$36,$3F,$E8,$E0,$F5,$EC,$FB   ;8AD995|        |      ;
                       db $07,$0C,$2F,$28,$24,$35,$F2,$04   ;8AD99D|        |      ;
                       db $FB,$02,$47,$47,$47,$FD,$E8,$EC   ;8AD9A5|        |      ;
                       db $FB,$07,$0C,$2F,$28,$24,$35,$F2   ;8AD9AD|        |      ;
                       db $05,$FB,$02,$47,$47,$47,$FD,$E8   ;8AD9B5|        |      ;
                       db $EC,$EE,$E2,$B6,$8A,$EE,$20,$B7   ;8AD9BD|        |      ;
                       db $8A,$E8,$EC,$FB,$07,$0C,$2F,$28   ;8AD9C5|        |      ;
                       db $24,$35,$F2,$06,$FB,$02,$47,$47   ;8AD9CD|        |      ;
                       db $47,$FD,$E4,$0A,$31,$27,$47,$47   ;8AD9D5|        |      ;
                       db $47,$F2,$28,$39,$28,$31,$F2,$E8   ;8AD9DD|        |      ;
                       db $EC,$FB,$07,$0C,$2F,$28,$24,$35   ;8AD9E5|        |      ;
                       db $F2,$01,$00,$FB,$02,$3F,$3F,$E8   ;8AD9ED|        |      ;
                       db $E0,$F5,$17,$32,$3A,$44,$F2,$32   ;8AD9F5|        |      ;
                       db $31,$F2,$37,$32,$F2,$FB,$05,$0C   ;8AD9FD|        |      ;
                       db $2B,$24,$2C,$31,$36,$FB,$02,$3F   ;8ADA05|        |      ;
                       db $FD,$EE,$E2,$B6,$8A,$EE,$20,$B7   ;8ADA0D|        |      ;
                       db $8A,$E4,$EC,$0F,$2C,$35,$36,$37   ;8ADA15|        |      ;
                       db $F2,$24,$F2,$E8,$EC,$FB,$05,$3B   ;8ADA1D|        |      ;
                       db $02,$F2,$0C,$2B,$24,$2C,$31,$FB   ;8ADA25|        |      ;
                       db $02,$3F,$FD,$E8,$EE,$E2,$B6,$8A   ;8ADA2D|        |      ;
                       db $EE,$20,$B7,$8A,$18,$35,$F2,$30   ;8ADA35|        |      ;
                       db $24,$3C,$25,$28,$F2,$24,$F2,$EC   ;8ADA3D|        |      ;
                       db $FB,$05,$3B,$03,$F2,$0C,$2B,$24   ;8ADA45|        |      ;
                       db $2C,$31,$FB,$02,$3F,$3F,$E8,$E0   ;8ADA4D|        |      ;
                       db $F5,$20,$28,$2F,$2F,$44,$F2,$37   ;8ADA55|        |      ;
                       db $2B,$24,$37,$48,$36,$F2,$2C,$37   ;8ADA5D|        |      ;
                       db $F2,$29,$32,$35,$FD,$37,$2B,$2C   ;8ADA65|        |      ;
                       db $36,$F2,$2F,$28,$36,$36,$32,$31   ;8ADA6D|        |      ;
                       db $3F,$E0,$F5,$12,$31,$F2,$37,$2B   ;8ADA75|        |      ;
                       db $28,$F2,$31,$28,$3B,$37,$F2,$2F   ;8ADA7D|        |      ;
                       db $28,$36,$36,$32,$31,$44,$FD,$12   ;8ADA85|        |      ;
                       db $48,$2F,$2F,$F2,$37,$28,$24,$26   ;8ADA8D|        |      ;
                       db $2B,$F2,$3C,$32,$38,$F2,$36,$32   ;8ADA95|        |      ;
                       db $30,$28,$FD,$24,$27,$39,$24,$31   ;8ADA9D|        |      ;
                       db $26,$28,$27,$F2,$37,$28,$26,$2B   ;8ADAA5|        |      ;
                       db $31,$2C,$34,$38,$28,$36,$3F,$FD   ;8ADAAD|        |      ;
                       db $E4,$1C,$28,$28,$F2,$3C,$24,$3F   ;8ADAB5|        |      ;
                       db $E0,$EF,$15,$A7,$8A,$FF,$EF,$AC   ;8ADABD|        |      ;
                       db $AB,$8A,$E5,$C8,$00,$20,$28,$2F   ;8ADAC5|        |      ;
                       db $26,$32,$30,$28,$F2,$25,$24,$26   ;8ADACD|        |      ;
                       db $2E,$3F,$FD,$12,$48,$39,$28,$F2   ;8ADAD5|        |      ;
                       db $25,$28,$28,$31,$F2,$3A,$24,$2C   ;8ADADD|        |      ;
                       db $37,$2C,$31,$2A,$FD,$29,$32,$35   ;8ADAE5|        |      ;
                       db $F2,$3C,$32,$38,$47,$E0,$F5,$1D   ;8ADAED|        |      ;
                       db $2B,$2C,$36,$F2,$2F,$28,$36,$36   ;8ADAF5|        |      ;
                       db $32,$31,$F2,$2C,$36,$F2,$24,$F2   ;8ADAFD|        |      ;
                       db $25,$2C,$37,$FD,$30,$32,$35,$28   ;8ADB05|        |      ;
                       db $F2,$27,$2C,$29,$29,$2C,$26,$38   ;8ADB0D|        |      ;
                       db $2F,$37,$44,$F2,$36,$32,$F2,$2C   ;8ADB15|        |      ;
                       db $29,$FD,$3C,$32,$38,$F2,$27,$32   ;8ADB1D|        |      ;
                       db $31,$48,$37,$F2,$30,$2C,$31,$27   ;8ADB25|        |      ;
                       db $47,$47,$47,$FD,$19,$24,$3C,$F2   ;8ADB2D|        |      ;
                       db $24,$37,$37,$28,$31,$37,$2C,$32   ;8ADB35|        |      ;
                       db $31,$3F,$E0,$F5,$EE,$E2,$B6,$8A   ;8ADB3D|        |      ;
                       db $EE,$20,$B7,$8A,$15,$28,$37,$48   ;8ADB45|        |      ;
                       db $36,$F2,$26,$32,$39,$28,$35,$F2   ;8ADB4D|        |      ;
                       db $FB,$05,$0C,$2B,$24,$2C,$31,$36   ;8ADB55|        |      ;
                       db $FB,$02,$47,$FD,$1B,$28,$24,$2F   ;8ADB5D|        |      ;
                       db $2F,$3C,$44,$F2,$37,$2B,$28,$3C   ;8ADB65|        |      ;
                       db $48,$35,$28,$F2,$33,$35,$28,$37   ;8ADB6D|        |      ;
                       db $37,$3C,$FD,$28,$24,$36,$3C,$44   ;8ADB75|        |      ;
                       db $F2,$24,$31,$27,$F2,$24,$2F,$2F   ;8ADB7D|        |      ;
                       db $F2,$37,$2B,$28,$F2,$2E,$2C,$27   ;8ADB85|        |      ;
                       db $36,$FD,$24,$35,$28,$F2,$27,$32   ;8ADB8D|        |      ;
                       db $2C,$31,$2A,$F2,$37,$2B,$28,$30   ;8ADB95|        |      ;
                       db $47,$E0,$F5,$EC,$0F,$2C,$35,$36   ;8ADB9D|        |      ;
                       db $37,$44,$F2,$33,$2F,$24,$26,$28   ;8ADBA5|        |      ;
                       db $F2,$37,$2B,$28,$36,$28,$47,$47   ;8ADBAD|        |      ;
                       db $47,$FD,$E8,$EC,$E8,$EF,$FA,$B7   ;8ADBB5|        |      ;
                       db $8A,$EF,$CC,$AC,$8A,$24,$31,$27   ;8ADBBD|        |      ;
                       db $F2,$30,$32,$36,$37,$F2,$2C,$30   ;8ADBC5|        |      ;
                       db $33,$32,$35,$37,$24,$31,$37,$2F   ;8ADBCD|        |      ;
                       db $3C,$44,$EF,$63,$A9,$8A,$EE,$D1   ;8ADBD5|        |      ;
                       db $A9,$8A,$FD,$2C,$29,$F2,$3C,$32   ;8ADBDD|        |      ;
                       db $38,$F2,$30,$32,$39,$28,$F2,$37   ;8ADBE5|        |      ;
                       db $2B,$2C,$36,$F2,$33,$24,$31,$28   ;8ADBED|        |      ;
                       db $2F,$44,$FD,$3C,$32,$38,$F2,$26   ;8ADBF5|        |      ;
                       db $24,$31,$F2,$29,$32,$35,$30,$F2   ;8ADBFD|        |      ;
                       db $24,$F2,$FB,$05,$0C,$2B,$24,$2C   ;8ADC05|        |      ;
                       db $31,$FB,$02,$3F,$E0,$EF,$C8,$A9   ;8ADC0D|        |      ;
                       db $8A,$F5,$EF,$06,$B8,$8A,$EC,$11   ;8ADC15|        |      ;
                       db $38,$35,$35,$3C,$3F,$F2,$F2,$E6   ;8ADC1D|        |      ;
                       db $11,$38,$35,$35,$3C,$3F,$FD,$E6   ;8ADC25|        |      ;
                       db $E4,$1C,$28,$28,$3F,$F2,$E5,$12   ;8ADC2D|        |      ;
                       db $F2,$27,$2C,$27,$F2,$2C,$37,$F2   ;8ADC35|        |      ;
                       db $12,$F2,$2A,$32,$37,$FD,$24,$F2   ;8ADC3D|        |      ;
                       db $FB,$05,$3B,$02,$F2,$0C,$2B,$24   ;8ADC45|        |      ;
                       db $2C,$31,$FB,$02,$3F,$E8,$E0,$F5   ;8ADC4D|        |      ;
                       db $12,$48,$2F,$2F,$F2,$27,$32,$F2   ;8ADC55|        |      ;
                       db $2C,$37,$F2,$24,$2A,$24,$2C,$31   ;8ADC5D|        |      ;
                       db $44,$FD,$EE,$E2,$B6,$8A,$EE,$20   ;8ADC65|        |      ;
                       db $B7,$8A,$24,$F2,$25,$2C,$37,$F2   ;8ADC6D|        |      ;
                       db $36,$2F,$32,$3A,$28,$35,$F2,$37   ;8ADC75|        |      ;
                       db $2B,$32,$38,$2A,$2B,$47,$47,$47   ;8ADC7D|        |      ;
                       db $FD,$0F,$2C,$35,$36,$37,$44,$F2   ;8ADC85|        |      ;
                       db $3C,$32,$38,$F2,$33,$2F,$24,$26   ;8ADC8D|        |      ;
                       db $28,$FD,$32,$31,$28,$44,$F2,$37   ;8ADC95|        |      ;
                       db $2B,$28,$31,$47,$47,$47,$EC,$E8   ;8ADC9D|        |      ;
                       db $EF,$FA,$B7,$8A,$EF,$DF,$AC,$8A   ;8ADCA5|        |      ;
                       db $E0,$F5,$1C,$2F,$2C,$27,$28,$F2   ;8ADCAD|        |      ;
                       db $EF,$69,$A9,$8A,$EE,$D1,$A9,$8A   ;8ADCB5|        |      ;
                       db $37,$2B,$2C,$36,$F2,$32,$31,$28   ;8ADCBD|        |      ;
                       db $F2,$32,$39,$28,$35,$47,$FD,$E4   ;8ADCC5|        |      ;
                       db $EF,$C8,$A9,$8A,$EF,$06,$B8,$8A   ;8ADCCD|        |      ;
                       db $EC,$E8,$EF,$FA,$B7,$8A,$EF,$F2   ;8ADCD5|        |      ;
                       db $AC,$8A,$0A,$F2,$FB,$05,$3B,$02   ;8ADCDD|        |      ;
                       db $F2,$0C,$2B,$24,$2C,$31,$FB,$02   ;8ADCE5|        |      ;
                       db $3F,$E0,$F5,$17,$28,$3B,$37,$44   ;8ADCED|        |      ;
                       db $F2,$EF,$6F,$A9,$8A,$EE,$D1,$A9   ;8ADCF5|        |      ;
                       db $8A,$37,$2B,$2C,$36,$F2,$32,$31   ;8ADCFD|        |      ;
                       db $28,$47,$47,$47,$FD,$E4,$EF,$C8   ;8ADD05|        |      ;
                       db $A9,$8A,$EF,$06,$B8,$8A,$EC,$E8   ;8ADD0D|        |      ;
                       db $EC,$12,$37,$48,$36,$F2,$24,$F2   ;8ADD15|        |      ;
                       db $FB,$05,$3B,$03,$F2,$0C,$2B,$24   ;8ADD1D|        |      ;
                       db $2C,$31,$FB,$02,$3F,$E8,$E0,$F5   ;8ADD25|        |      ;
                       db $22,$32,$38,$F2,$26,$24,$31,$F2   ;8ADD2D|        |      ;
                       db $26,$2F,$28,$24,$35,$F2,$2F,$32   ;8ADD35|        |      ;
                       db $37,$36,$FD,$32,$29,$F2,$33,$24   ;8ADD3D|        |      ;
                       db $31,$28,$2F,$36,$F2,$29,$32,$35   ;8ADD45|        |      ;
                       db $30,$2C,$31,$2A,$FD,$FB,$05,$0C   ;8ADD4D|        |      ;
                       db $2B,$24,$2C,$31,$36,$FB,$02,$F2   ;8ADD55|        |      ;
                       db $37,$2B,$2C,$36,$F2,$3A,$24,$3C   ;8ADD5D|        |      ;
                       db $3F,$E0,$F5,$EE,$E2,$B6,$8A,$EE   ;8ADD65|        |      ;
                       db $20,$B7,$8A,$EC,$0F,$32,$35,$30   ;8ADD6D|        |      ;
                       db $2C,$31,$2A,$F2,$FB,$05,$0C,$2B   ;8ADD75|        |      ;
                       db $24,$2C,$31,$36,$FB,$02,$F2,$2F   ;8ADD7D|        |      ;
                       db $2C,$2E,$28,$FD,$37,$2B,$2C,$36   ;8ADD85|        |      ;
                       db $F2,$24,$35,$28,$F2,$26,$24,$2F   ;8ADD8D|        |      ;
                       db $2F,$28,$27,$FD,$FB,$05,$1C,$2E   ;8ADD95|        |      ;
                       db $2C,$2F,$2F,$F2,$0C,$2B,$24,$2C   ;8ADD9D|        |      ;
                       db $31,$36,$FB,$02,$47,$E0,$F5,$1D   ;8ADDA5|        |      ;
                       db $2B,$2C,$36,$F2,$2C,$36,$F2,$24   ;8ADDAD|        |      ;
                       db $F2,$39,$28,$35,$3C,$FD,$2C,$30   ;8ADDB5|        |      ;
                       db $33,$32,$35,$37,$24,$31,$37,$F2   ;8ADDBD|        |      ;
                       db $37,$28,$26,$2B,$31,$2C,$34,$38   ;8ADDC5|        |      ;
                       db $28,$47,$FD,$1C,$32,$44,$F2,$2E   ;8ADDCD|        |      ;
                       db $28,$28,$33,$F2,$33,$35,$24,$26   ;8ADDD5|        |      ;
                       db $37,$2C,$26,$2C,$31,$2A,$44,$FD   ;8ADDDD|        |      ;
                       db $24,$31,$27,$F2,$2C,$37,$48,$2F   ;8ADDE5|        |      ;
                       db $2F,$F2,$26,$32,$30,$28,$F2,$28   ;8ADDED|        |      ;
                       db $24,$36,$3C,$3F,$E0,$F5,$18,$18   ;8ADDF5|        |      ;
                       db $19,$1C,$3F,$FD,$E5,$12,$F2,$29   ;8ADDFD|        |      ;
                       db $32,$35,$2A,$32,$37,$F2,$37,$32   ;8ADE05|        |      ;
                       db $F2,$37,$28,$2F,$2F,$F2,$3C,$32   ;8ADE0D|        |      ;
                       db $38,$FD,$24,$F2,$2F,$2C,$37,$37   ;8ADE15|        |      ;
                       db $2F,$28,$F2,$36,$32,$30,$28,$37   ;8ADE1D|        |      ;
                       db $2B,$2C,$31,$2A,$3F,$E0,$F5,$20   ;8ADE25|        |      ;
                       db $2B,$28,$31,$F2,$3C,$32,$38,$F2   ;8ADE2D|        |      ;
                       db $29,$32,$35,$30,$F2,$FB,$05,$0C   ;8ADE35|        |      ;
                       db $2B,$24,$2C,$31,$36,$FB,$02,$FD   ;8ADE3D|        |      ;
                       db $37,$2B,$28,$F2,$36,$32,$38,$31   ;8ADE45|        |      ;
                       db $27,$F2,$37,$2B,$28,$F2,$33,$24   ;8ADE4D|        |      ;
                       db $31,$28,$2F,$36,$FD,$30,$24,$2E   ;8ADE55|        |      ;
                       db $28,$F2,$3A,$2B,$28,$31,$F2,$37   ;8ADE5D|        |      ;
                       db $2B,$28,$3C,$FD,$27,$2C,$36,$24   ;8ADE65|        |      ;
                       db $33,$33,$28,$24,$35,$F2,$26,$2B   ;8ADE6D|        |      ;
                       db $24,$31,$2A,$28,$36,$3F,$E0,$F5   ;8ADE75|        |      ;
                       db $0A,$31,$27,$47,$47,$47,$FD,$36   ;8ADE7D|        |      ;
                       db $2B,$32,$38,$2F,$27,$F2,$3C,$32   ;8ADE85|        |      ;
                       db $38,$F2,$29,$32,$35,$30,$F2,$24   ;8ADE8D|        |      ;
                       db $FD,$1C,$38,$33,$28,$35,$F2,$FB   ;8ADE95|        |      ;
                       db $05,$0C,$2B,$24,$2C,$31,$FB,$02   ;8ADE9D|        |      ;
                       db $44,$F2,$24,$F2,$2F,$32,$39,$28   ;8ADEA5|        |      ;
                       db $2F,$3C,$FD,$29,$24,$31,$29,$24   ;8ADEAD|        |      ;
                       db $35,$28,$F2,$3A,$2C,$2F,$2F,$F2   ;8ADEB5|        |      ;
                       db $36,$32,$38,$31,$27,$3F,$3F,$E8   ;8ADEBD|        |      ;
                       db $E0,$F5,$11,$30,$30,$47,$47,$47   ;8ADEC5|        |      ;
                       db $FD,$E5,$15,$28,$37,$48,$36,$F2   ;8ADECD|        |      ;
                       db $36,$28,$28,$47,$47,$47,$FD,$0D   ;8ADED5|        |      ;
                       db $2C,$27,$F2,$12,$F2,$37,$28,$2F   ;8ADEDD|        |      ;
                       db $2F,$F2,$3C,$32,$38,$FD,$24,$25   ;8ADEE5|        |      ;
                       db $32,$38,$37,$F2,$49,$FB,$08,$1C   ;8ADEED|        |      ;
                       db $37,$32,$33,$FB,$02,$49,$40,$E0   ;8ADEF5|        |      ;
                       db $F5,$EE,$E2,$B6,$8A,$EE,$20,$B7   ;8ADEFD|        |      ;
                       db $8A,$20,$2B,$28,$31,$F2,$3C,$32   ;8ADF05|        |      ;
                       db $38,$F2,$27,$32,$F2,$24,$F2,$FB   ;8ADF0D|        |      ;
                       db $05,$0C,$2B,$24,$2C,$31,$FD,$FB   ;8ADF15|        |      ;
                       db $02,$32,$35,$F2,$FB,$07,$0C,$32   ;8ADF1D|        |      ;
                       db $30,$25,$32,$FB,$02,$44,$F2,$37   ;8ADF25|        |      ;
                       db $2B,$28,$F2,$36,$37,$24,$26,$2E   ;8ADF2D|        |      ;
                       db $FD,$3A,$2C,$2F,$2F,$F2,$FB,$08   ;8ADF35|        |      ;
                       db $36,$37,$32,$33,$FB,$02,$F2,$35   ;8ADF3D|        |      ;
                       db $2C,$36,$2C,$31,$2A,$F2,$29,$32   ;8ADF45|        |      ;
                       db $35,$FD,$24,$F2,$36,$2B,$32,$35   ;8ADF4D|        |      ;
                       db $37,$F2,$37,$2C,$30,$28,$47,$E0   ;8ADF55|        |      ;
                       db $F5,$EF,$29,$AD,$8A,$EC,$22,$28   ;8ADF5D|        |      ;
                       db $36,$3F,$F2,$F2,$E4,$FB,$07,$04   ;8ADF65|        |      ;
                       db $F2,$0C,$2F,$28,$24,$35,$28,$27   ;8ADF6D|        |      ;
                       db $FB,$02,$3F,$FD,$E4,$20,$2B,$2C   ;8ADF75|        |      ;
                       db $2F,$28,$F2,$37,$2B,$28,$F2,$29   ;8ADF7D|        |      ;
                       db $2C,$35,$28,$3A,$32,$35,$2E,$36   ;8ADF85|        |      ;
                       db $FD,$2A,$32,$F2,$32,$29,$29,$44   ;8ADF8D|        |      ;
                       db $F2,$2E,$28,$28,$33,$F2,$26,$2F   ;8ADF95|        |      ;
                       db $28,$24,$35,$2C,$31,$2A,$FD,$33   ;8ADF9D|        |      ;
                       db $24,$31,$28,$2F,$36,$47,$F2,$0D   ;8ADFA5|        |      ;
                       db $32,$31,$48,$37,$F2,$2B,$28,$36   ;8ADFAD|        |      ;
                       db $2C,$37,$24,$37,$28,$3F,$E8,$EF   ;8ADFB5|        |      ;
                       db $38,$AD,$8A,$E0,$F5,$20,$2B,$28   ;8ADFBD|        |      ;
                       db $31,$F2,$3C,$32,$38,$F2,$24,$35   ;8ADFC5|        |      ;
                       db $28,$F2,$2C,$31,$F2,$25,$2C,$2A   ;8ADFCD|        |      ;
                       db $FD,$37,$35,$32,$38,$25,$2F,$28   ;8ADFD5|        |      ;
                       db $44,$F2,$37,$2B,$28,$3C,$48,$2F   ;8ADFDD|        |      ;
                       db $2F,$F2,$FB,$08,$36,$37,$32,$33   ;8ADFE5|        |      ;
                       db $FB,$02,$FD,$24,$F2,$2F,$2C,$37   ;8ADFED|        |      ;
                       db $37,$2F,$28,$F2,$2F,$32,$31,$2A   ;8ADFF5|        |      ;
                       db $28,$35,$47,$E0,$F5,$0A,$37,$F2   ;8ADFFD|        |      ;
                       db $37,$2B,$24,$37,$F2,$37,$2C,$30   ;8AE005|        |      ;
                       db $28,$44,$F2,$24,$FD,$49,$FB,$08   ;8AE00D|        |      ;
                       db $1C,$37,$32,$33,$FB,$02,$49,$F2   ;8AE015|        |      ;
                       db $30,$24,$35,$2E,$F2,$3A,$2C,$2F   ;8AE01D|        |      ;
                       db $2F,$FD,$24,$33,$33,$28,$24,$35   ;8AE025|        |      ;
                       db $47,$E0,$F5,$1D,$2B,$28,$31,$44   ;8AE02D|        |      ;
                       db $F2,$3C,$32,$38,$48,$2F,$2F,$F2   ;8AE035|        |      ;
                       db $2B,$28,$24,$35,$FD,$36,$32,$30   ;8AE03D|        |      ;
                       db $28,$32,$31,$28,$F2,$36,$2B,$32   ;8AE045|        |      ;
                       db $38,$37,$F2,$34,$38,$2C,$37,$28   ;8AE04D|        |      ;
                       db $FD,$2F,$32,$38,$27,$2F,$3C,$44   ;8AE055|        |      ;
                       db $F2,$49,$FB,$08,$1C,$37,$32,$33   ;8AE05D|        |      ;
                       db $3F,$FB,$02,$49,$44,$F2,$24,$31   ;8AE065|        |      ;
                       db $27,$FD,$37,$2B,$28,$F2,$36,$37   ;8AE06D|        |      ;
                       db $24,$26,$2E,$F2,$3A,$2C,$2F,$2F   ;8AE075|        |      ;
                       db $F2,$36,$37,$32,$33,$47,$E0,$F5   ;8AE07D|        |      ;
                       db $EE,$E2,$B6,$8A,$EE,$20,$B7,$8A   ;8AE085|        |      ;
                       db $18,$2B,$F2,$31,$32,$44,$F2,$E5   ;8AE08D|        |      ;
                       db $2C,$37,$F2,$2F,$32,$32,$2E,$36   ;8AE095|        |      ;
                       db $F2,$2F,$2C,$2E,$28,$FD,$37,$2B   ;8AE09D|        |      ;
                       db $28,$F2,$FB,$0F,$10,$24,$30,$28   ;8AE0A5|        |      ;
                       db $F2,$FB,$02,$3A,$2C,$2F,$2F,$F2   ;8AE0AD|        |      ;
                       db $25,$28,$F2,$FB,$0F,$18,$39,$28   ;8AE0B5|        |      ;
                       db $35,$FB,$02,$3F,$3F,$FD,$EF,$29   ;8AE0BD|        |      ;
                       db $AD,$8A,$EC,$E8,$EF,$38,$AD,$8A   ;8AE0C5|        |      ;
                       db $20,$2B,$28,$3A,$47,$47,$47,$F2   ;8AE0CD|        |      ;
                       db $F2,$E5,$12,$37,$48,$36,$F2,$18   ;8AE0D5|        |      ;
                       db $14,$F2,$31,$32,$3A,$47,$47,$47   ;8AE0DD|        |      ;
                       db $E0,$F5,$12,$31,$F2,$37,$2B,$28   ;8AE0E5|        |      ;
                       db $F2,$31,$28,$3B,$37,$F2,$2F,$28   ;8AE0ED|        |      ;
                       db $36,$36,$32,$31,$44,$F2,$12,$48   ;8AE0F5|        |      ;
                       db $2F,$2F,$FD,$2C,$31,$37,$35,$32   ;8AE0FD|        |      ;
                       db $27,$38,$26,$28,$F2,$3C,$32,$38   ;8AE105|        |      ;
                       db $F2,$37,$32,$F2,$37,$2B,$28,$FD   ;8AE10D|        |      ;
                       db $FB,$05,$1F,$1C,$FB,$02,$47,$F2   ;8AE115|        |      ;
                       db $30,$32,$27,$28,$3F,$FD,$E5,$12   ;8AE11D|        |      ;
                       db $F2,$2D,$38,$36,$37,$F2,$26,$24   ;8AE125|        |      ;
                       db $31,$48,$37,$F2,$3A,$24,$2C,$37   ;8AE12D|        |      ;
                       db $3F,$E0,$EF,$15,$A7,$8A,$FF,$EF   ;8AE135|        |      ;
                       db $AC,$AB,$8A,$E5,$C8,$0F,$7D,$A9   ;8AE13D|        |      ;
                       db $77,$AB,$C8,$0B,$3F,$FD,$E5,$C8   ;8AE145|        |      ;
                       db $0F,$9B,$61,$F1,$FB,$05,$7F,$A9   ;8AE14D|        |      ;
                       db $65,$AB,$FB,$02,$C8,$0B,$3F,$3F   ;8AE155|        |      ;
                       db $E0,$F5,$EE,$E2,$B6,$8A,$EE,$20   ;8AE15D|        |      ;
                       db $B7,$8A,$C8,$0F,$13,$33,$0F,$30   ;8AE165|        |      ;
                       db $FB,$04,$F1,$6C,$6D,$81,$66,$5A   ;8AE16D|        |      ;
                       db $69,$A9,$61,$FD,$FB,$02,$22,$0A   ;8AE175|        |      ;
                       db $18,$48,$0F,$19,$36,$FD,$0E,$15   ;8AE17D|        |      ;
                       db $0D,$1C,$0A,$3B,$32,$21,$FD,$E5   ;8AE185|        |      ;
                       db $14,$0B,$3C,$28,$45,$F1,$29,$1C   ;8AE18D|        |      ;
                       db $2F,$C8,$0B,$3F,$E0,$F5,$C8,$0F   ;8AE195|        |      ;
                       db $28,$3F,$23,$F1,$FB,$03,$5F,$AB   ;8AE19D|        |      ;
                       db $68,$82,$FB,$02,$C8,$0B,$3F,$FD   ;8AE1A5|        |      ;
                       db $E4,$EC,$C8,$0F,$29,$39,$26,$F1   ;8AE1AD|        |      ;
                       db $E8,$EC,$24,$42,$31,$26,$FD,$E8   ;8AE1B5|        |      ;
                       db $EC,$0C,$0D,$26,$F1,$E8,$EC,$15   ;8AE1BD|        |      ;
                       db $19,$26,$FD,$E8,$E6,$EC,$3E,$2E   ;8AE1C5|        |      ;
                       db $0C,$1F,$F1,$0C,$3C,$0F,$17,$32   ;8AE1CD|        |      ;
                       db $2F,$C8,$0B,$3F,$E8,$E0,$F5,$EC   ;8AE1D5|        |      ;
                       db $FB,$07,$0A,$C8,$0F,$9B,$69,$87   ;8AE1DD|        |      ;
                       db $FB,$02,$0F,$F1,$FB,$06,$C8,$0B   ;8AE1E5|        |      ;
                       db $0B,$C8,$0F,$9B,$69,$87,$FB,$02   ;8AE1ED|        |      ;
                       db $45,$FD,$9C,$71,$82,$36,$F1,$0B   ;8AE1F5|        |      ;
                       db $33,$0F,$0D,$32,$37,$42,$FD,$E8   ;8AE1FD|        |      ;
                       db $EC,$E8,$13,$0C,$2D,$59,$1C,$F1   ;8AE205|        |      ;
                       db $9C,$71,$82,$36,$FD,$23,$13,$49   ;8AE20D|        |      ;
                       db $37,$42,$2F,$EC,$E8,$E0,$F5,$EC   ;8AE215|        |      ;
                       db $13,$37,$1E,$25,$0C,$1F,$FD,$0E   ;8AE21D|        |      ;
                       db $1D,$16,$13,$1D,$2C,$F1,$45,$10   ;8AE225|        |      ;
                       db $32,$2F,$C8,$0B,$3F,$E8,$E0,$F5   ;8AE22D|        |      ;
                       db $EC,$C8,$0F,$19,$1C,$0F,$F1,$2F   ;8AE235|        |      ;
                       db $13,$1F,$FD,$0E,$1E,$3E,$9C,$71   ;8AE23D|        |      ;
                       db $82,$36,$FD,$C8,$0B,$03,$C8,$0F   ;8AE245|        |      ;
                       db $1B,$0B,$3E,$58,$0C,$F1,$18,$34   ;8AE24D|        |      ;
                       db $0D,$32,$1D,$FD,$10,$0D,$1A,$56   ;8AE255|        |      ;
                       db $0C,$37,$42,$C8,$0B,$3F,$E8,$EC   ;8AE25D|        |      ;
                       db $E8,$E0,$F5,$EC,$C8,$0F,$28,$42   ;8AE265|        |      ;
                       db $28,$42,$F1,$12,$17,$32,$2F,$FD   ;8AE26D|        |      ;
                       db $E4,$29,$22,$38,$14,$1E,$0B,$45   ;8AE275|        |      ;
                       db $21,$FD,$E4,$E4,$28,$42,$F1,$12   ;8AE27D|        |      ;
                       db $17,$32,$37,$42,$2F,$FD,$E4,$E4   ;8AE285|        |      ;
                       db $0A,$1D,$F1,$C8,$0B,$01,$C8,$0F   ;8AE28D|        |      ;
                       db $0F,$0B,$C8,$0B,$3F,$E8,$E0,$F5   ;8AE295|        |      ;
                       db $FB,$08,$15,$C8,$0F,$9B,$69,$87   ;8AE29D|        |      ;
                       db $FB,$02,$0F,$F1,$FB,$08,$C8,$0B   ;8AE2A5|        |      ;
                       db $1B,$C8,$0F,$9B,$69,$87,$FB,$02   ;8AE2AD|        |      ;
                       db $45,$FD,$40,$37,$19,$0B,$36,$F1   ;8AE2B5|        |      ;
                       db $0A,$3B,$30,$33,$32,$2F,$EC,$E8   ;8AE2BD|        |      ;
                       db $E0,$F5,$EC,$45,$2C,$F1,$0C,$0D   ;8AE2C5|        |      ;
                       db $1F,$F1,$0A,$19,$32,$1D,$FD,$FB   ;8AE2CD|        |      ;
                       db $0F,$8B,$AB,$7A,$5E,$AB,$97,$AB   ;8AE2D5|        |      ;
                       db $FB,$02,$C8,$0B,$3F,$3F,$E8,$EF   ;8AE2DD|        |      ;
                       db $3A,$B7,$8A,$EE,$89,$B7,$8A,$E0   ;8AE2E5|        |      ;
                       db $F5,$C8,$0F,$13,$37,$46,$23,$F1   ;8AE2ED|        |      ;
                       db $FD,$EE,$E2,$B6,$8A,$EE,$20,$B7   ;8AE2F5|        |      ;
                       db $8A,$EC,$FB,$07,$46,$0C,$3E,$12   ;8AE2FD|        |      ;
                       db $15,$FB,$02,$1D,$F1,$FB,$05,$33   ;8AE305|        |      ;
                       db $37,$14,$FB,$02,$22,$FD,$13,$1D   ;8AE30D|        |      ;
                       db $36,$F1,$0E,$15,$0D,$1C,$0A,$3B   ;8AE315|        |      ;
                       db $32,$21,$C8,$0B,$3F,$E0,$F5,$C8   ;8AE31D|        |      ;
                       db $0F,$16,$13,$15,$42,$12,$F1,$2A   ;8AE325|        |      ;
                       db $3F,$0F,$15,$0B,$FD,$12,$15,$0F   ;8AE32D|        |      ;
                       db $19,$F1,$42,$0F,$30,$FD,$1D,$11   ;8AE335|        |      ;
                       db $1C,$37,$38,$F1,$19,$0F,$0B,$37   ;8AE33D|        |      ;
                       db $42,$C8,$0B,$3F,$E0,$F5,$FB,$07   ;8AE345|        |      ;
                       db $C8,$0F,$46,$0C,$3E,$12,$15,$FB   ;8AE34D|        |      ;
                       db $02,$59,$1C,$F1,$0B,$0C,$22,$23   ;8AE355|        |      ;
                       db $21,$FD,$0B,$1A,$46,$1F,$F1,$19   ;8AE35D|        |      ;
                       db $11,$14,$37,$22,$FD,$9C,$71,$82   ;8AE365|        |      ;
                       db $36,$F1,$12,$16,$F1,$13,$1D,$1E   ;8AE36D|        |      ;
                       db $37,$42,$FD,$E6,$3E,$56,$0A,$F1   ;8AE375|        |      ;
                       db $2D,$59,$1C,$29,$32,$21,$C8,$0B   ;8AE37D|        |      ;
                       db $3F,$E8,$E0,$F5,$EC,$FB,$07,$04   ;8AE385|        |      ;
                       db $C8,$0F,$63,$12,$15,$FB,$02,$AD   ;8AE38D|        |      ;
                       db $FD,$E8,$EC,$FB,$07,$C8,$0B,$05   ;8AE395|        |      ;
                       db $C8,$0F,$63,$12,$15,$FB,$02,$AD   ;8AE39D|        |      ;
                       db $FD,$E8,$EC,$EE,$E2,$B6,$8A,$EE   ;8AE3A5|        |      ;
                       db $20,$B7,$8A,$E8,$EC,$FB,$07,$C8   ;8AE3AD|        |      ;
                       db $0B,$06,$C8,$0F,$63,$12,$15,$FB   ;8AE3B5|        |      ;
                       db $02,$AD,$FD,$E4,$18,$33,$0F,$30   ;8AE3BD|        |      ;
                       db $AD,$F1,$E8,$EC,$FB,$07,$C8,$0B   ;8AE3C5|        |      ;
                       db $01,$00,$C8,$0F,$63,$12,$15,$FB   ;8AE3CD|        |      ;
                       db $02,$C8,$0B,$3F,$3F,$E8,$E0,$F5   ;8AE3D5|        |      ;
                       db $C8,$0F,$1B,$39,$23,$F1,$FB,$05   ;8AE3DD|        |      ;
                       db $33,$37,$14,$FB,$02,$C8,$0B,$3F   ;8AE3E5|        |      ;
                       db $FD,$EE,$E2,$B6,$8A,$EE,$20,$B7   ;8AE3ED|        |      ;
                       db $8A,$E4,$EC,$C8,$0F,$13,$33,$38   ;8AE3F5|        |      ;
                       db $AD,$F1,$E8,$EC,$FB,$05,$C8,$0B   ;8AE3FD|        |      ;
                       db $02,$C8,$0F,$33,$37,$14,$FB,$02   ;8AE405|        |      ;
                       db $C8,$0B,$3F,$FD,$E8,$EE,$E2,$B6   ;8AE40D|        |      ;
                       db $8A,$EE,$20,$B7,$8A,$C8,$0F,$13   ;8AE415|        |      ;
                       db $33,$42,$1D,$AD,$F1,$EC,$FB,$05   ;8AE41D|        |      ;
                       db $C8,$0B,$03,$C8,$0F,$33,$37,$14   ;8AE425|        |      ;
                       db $FB,$02,$C8,$0B,$3F,$3F,$FD,$E8   ;8AE42D|        |      ;
                       db $E0,$F5,$C8,$0F,$18,$33,$3E,$56   ;8AE435|        |      ;
                       db $FD,$13,$37,$0F,$0B,$23,$F1,$13   ;8AE43D|        |      ;
                       db $13,$28,$45,$C8,$0B,$3F,$FD,$E0   ;8AE445|        |      ;
                       db $F5,$C8,$0F,$1B,$39,$23,$F1,$16   ;8AE44D|        |      ;
                       db $13,$15,$F1,$83,$9A,$82,$22,$FD   ;8AE455|        |      ;
                       db $19,$0F,$0B,$13,$1D,$36,$F1,$0E   ;8AE45D|        |      ;
                       db $15,$0D,$1C,$FD,$0A,$3B,$32,$2F   ;8AE465|        |      ;
                       db $C8,$0B,$3F,$FD,$E4,$C8,$0F,$0E   ;8AE46D|        |      ;
                       db $19,$22,$15,$29,$1F,$C8,$0B,$3F   ;8AE475|        |      ;
                       db $E0,$EF,$15,$A7,$8A,$FF,$F5,$EF   ;8AE47D|        |      ;
                       db $AC,$AB,$8A,$E5,$FB,$05,$C8,$0F   ;8AE485|        |      ;
                       db $7F,$A9,$65,$AB,$F1,$FB,$02,$45   ;8AE48D|        |      ;
                       db $AB,$16,$FD,$19,$22,$15,$29,$1F   ;8AE495|        |      ;
                       db $F1,$15,$1C,$0B,$1C,$FD,$11,$33   ;8AE49D|        |      ;
                       db $19,$0F,$1E,$C8,$0B,$40,$E0,$F5   ;8AE4A5|        |      ;
                       db $C8,$0F,$13,$37,$0F,$0B,$23,$F1   ;8AE4AD|        |      ;
                       db $16,$13,$15,$FD,$2A,$3F,$0F,$15   ;8AE4B5|        |      ;
                       db $0B,$0F,$30,$F1,$15,$59,$0F,$31   ;8AE4BD|        |      ;
                       db $FD,$29,$1C,$0B,$1C,$21,$C8,$0B   ;8AE4C5|        |      ;
                       db $3F,$E0,$F5,$EE,$E2,$B6,$8A,$EE   ;8AE4CD|        |      ;
                       db $20,$B7,$8A,$FB,$05,$C8,$0F,$33   ;8AE4D5|        |      ;
                       db $37,$14,$FB,$02,$1E,$37,$42,$12   ;8AE4DD|        |      ;
                       db $46,$FD,$13,$37,$1E,$13,$1D,$38   ;8AE4E5|        |      ;
                       db $F1,$45,$10,$32,$37,$42,$E0,$F5   ;8AE4ED|        |      ;
                       db $EC,$1D,$31,$0A,$0D,$3F,$F1,$18   ;8AE4F5|        |      ;
                       db $34,$0D,$1C,$AD,$FD,$E8,$EC,$E8   ;8AE4FD|        |      ;
                       db $EF,$FA,$B7,$8A,$EF,$CC,$AC,$8A   ;8AE505|        |      ;
                       db $13,$13,$45,$F1,$2F,$11,$29,$1C   ;8AE50D|        |      ;
                       db $C8,$0B,$3F,$EF,$63,$A9,$8A,$EE   ;8AE515|        |      ;
                       db $D1,$A9,$8A,$FD,$C8,$0F,$13,$22   ;8AE51D|        |      ;
                       db $9C,$71,$82,$36,$F1,$0C,$3C,$0F   ;8AE525|        |      ;
                       db $17,$47,$FD,$FB,$05,$33,$37,$14   ;8AE52D|        |      ;
                       db $FB,$02,$38,$F1,$45,$10,$32,$2F   ;8AE535|        |      ;
                       db $C8,$0B,$3F,$E0,$F5,$EF,$C8,$A9   ;8AE53D|        |      ;
                       db $8A,$EF,$06,$B8,$8A,$EC,$C8,$0F   ;8AE545|        |      ;
                       db $0B,$18,$3B,$C8,$0B,$3F,$F1,$C8   ;8AE54D|        |      ;
                       db $0F,$0B,$18,$3B,$C8,$0B,$3F,$FD   ;8AE555|        |      ;
                       db $C8,$0F,$27,$30,$C8,$0B,$3F,$F1   ;8AE55D|        |      ;
                       db $E4,$FB,$05,$02,$C8,$0F,$33,$37   ;8AE565|        |      ;
                       db $14,$FB,$02,$1F,$FD,$1E,$59,$1A   ;8AE56D|        |      ;
                       db $56,$59,$19,$C8,$0B,$3F,$E8,$E0   ;8AE575|        |      ;
                       db $F5,$C8,$0F,$2C,$0C,$C8,$0B,$01   ;8AE57D|        |      ;
                       db $C8,$0F,$0F,$0B,$F1,$2D,$59,$1C   ;8AE585|        |      ;
                       db $29,$32,$2F,$C8,$0B,$3F,$FD,$EE   ;8AE58D|        |      ;
                       db $E2,$B6,$8A,$EE,$20,$B7,$8A,$C8   ;8AE595|        |      ;
                       db $0F,$23,$3E,$2B,$1F,$F1,$C8,$0B   ;8AE59D|        |      ;
                       db $01,$C8,$0F,$1B,$F1,$18,$34,$0D   ;8AE5A5|        |      ;
                       db $1C,$FD,$0F,$30,$AD,$EC,$E8,$EF   ;8AE5AD|        |      ;
                       db $FA,$B7,$8A,$EF,$DF,$AC,$8A,$E0   ;8AE5B5|        |      ;
                       db $F5,$13,$33,$36,$EF,$69,$A9,$8A   ;8AE5BD|        |      ;
                       db $EE,$D1,$A9,$8A,$F1,$0C,$3C,$0F   ;8AE5C5|        |      ;
                       db $16,$1D,$AD,$FD,$E4,$EF,$C8,$A9   ;8AE5CD|        |      ;
                       db $8A,$EF,$06,$B8,$8A,$EC,$E8,$EF   ;8AE5D5|        |      ;
                       db $FA,$B7,$8A,$EF,$F2,$AC,$8A,$FB   ;8AE5DD|        |      ;
                       db $05,$C8,$0B,$02,$C8,$0F,$33,$37   ;8AE5E5|        |      ;
                       db $14,$FB,$02,$C8,$0B,$3F,$E0,$F5   ;8AE5ED|        |      ;
                       db $C8,$0F,$1B,$39,$23,$AD,$EF,$6F   ;8AE5F5|        |      ;
                       db $A9,$8A,$EE,$D1,$A9,$8A,$F1,$13   ;8AE5FD|        |      ;
                       db $33,$21,$C8,$0B,$3F,$FD,$E4,$EF   ;8AE605|        |      ;
                       db $C8,$A9,$8A,$EF,$06,$B8,$8A,$EC   ;8AE60D|        |      ;
                       db $E8,$EC,$FB,$05,$03,$C8,$0F,$33   ;8AE615|        |      ;
                       db $37,$14,$FB,$02,$C8,$0B,$3F,$E8   ;8AE61D|        |      ;
                       db $E0,$F5,$C8,$0F,$13,$37,$1E,$25   ;8AE625|        |      ;
                       db $0C,$1F,$F1,$12,$15,$1E,$38,$30   ;8AE62D|        |      ;
                       db $FD,$46,$37,$46,$37,$F1,$FB,$05   ;8AE635|        |      ;
                       db $33,$37,$14,$FB,$02,$36,$FD,$1B   ;8AE63D|        |      ;
                       db $11,$59,$1C,$F1,$0B,$12,$32,$37   ;8AE645|        |      ;
                       db $42,$C8,$0B,$3F,$FD,$E0,$F5,$EE   ;8AE64D|        |      ;
                       db $E2,$B6,$8A,$EE,$20,$B7,$8A,$EC   ;8AE655|        |      ;
                       db $C8,$0F,$13,$37,$1E,$FB,$05,$33   ;8AE65D|        |      ;
                       db $37,$14,$FB,$02,$22,$13,$1D,$36   ;8AE665|        |      ;
                       db $FD,$FB,$05,$5A,$61,$6C,$A2,$99   ;8AE66D|        |      ;
                       db $33,$37,$14,$FB,$02,$59,$1C,$FD   ;8AE675|        |      ;
                       db $0B,$0C,$37,$42,$E0,$F5,$1D,$59   ;8AE67D|        |      ;
                       db $1C,$2C,$F1,$19,$0B,$17,$1B,$1E   ;8AE685|        |      ;
                       db $FD,$6C,$61,$6F,$A9,$61,$1E,$37   ;8AE68D|        |      ;
                       db $42,$FD,$29,$37,$1E,$2C,$F1,$38   ;8AE695|        |      ;
                       db $37,$47,$59,$1C,$FD,$33,$37,$15   ;8AE69D|        |      ;
                       db $57,$0C,$15,$1C,$21,$C8,$0B,$3F   ;8AE6A5|        |      ;
                       db $E0,$F5,$C8,$0F,$18,$0C,$42,$C8   ;8AE6AD|        |      ;
                       db $0B,$3F,$FD,$C8,$0F,$0B,$0B,$35   ;8AE6B5|        |      ;
                       db $16,$33,$1C,$19,$C8,$0B,$3F,$E0   ;8AE6BD|        |      ;
                       db $F5,$FB,$05,$C8,$0F,$33,$37,$14   ;8AE6C5|        |      ;
                       db $FB,$02,$16,$32,$1D,$21,$C8,$0B   ;8AE6CD|        |      ;
                       db $3F,$FD,$C8,$0F,$9C,$71,$82,$38   ;8AE6D5|        |      ;
                       db $F1,$10,$0D,$32,$1D,$10,$22,$FD   ;8AE6DD|        |      ;
                       db $47,$11,$23,$1B,$2D,$F1,$0E,$1D   ;8AE6E5|        |      ;
                       db $38,$FD,$0F,$35,$32,$37,$42,$2F   ;8AE6ED|        |      ;
                       db $C8,$0B,$3F,$E0,$F5,$C8,$0F,$18   ;8AE6F5|        |      ;
                       db $33,$0F,$30,$FD,$16,$3C,$0B,$FB   ;8AE6FD|        |      ;
                       db $05,$33,$37,$14,$FB,$02,$36,$F1   ;8AE705|        |      ;
                       db $16,$32,$1D,$21,$C8,$0B,$3F,$FD   ;8AE70D|        |      ;
                       db $C8,$0F,$75,$A1,$87,$75,$A1,$AB   ;8AE715|        |      ;
                       db $83,$38,$FD,$1E,$32,$37,$42,$2F   ;8AE71D|        |      ;
                       db $C8,$0B,$3F,$E8,$E0,$F5,$C8,$0F   ;8AE725|        |      ;
                       db $0D,$AB,$59,$1D,$AD,$FD,$FB,$08   ;8AE72D|        |      ;
                       db $66,$6D,$A9,$9E,$FB,$02,$22,$13   ;8AE735|        |      ;
                       db $1D,$23,$FD,$23,$1E,$15,$19,$59   ;8AE73D|        |      ;
                       db $12,$C8,$0B,$40,$E0,$F5,$EE,$E2   ;8AE745|        |      ;
                       db $B6,$8A,$EE,$20,$B7,$8A,$FB,$05   ;8AE74D|        |      ;
                       db $C8,$0F,$33,$37,$14,$FB,$02,$2D   ;8AE755|        |      ;
                       db $F1,$FB,$07,$46,$0C,$3E,$12,$15   ;8AE75D|        |      ;
                       db $FB,$02,$36,$FD,$16,$32,$1D,$F1   ;8AE765|        |      ;
                       db $9C,$71,$82,$22,$FD,$17,$31,$0A   ;8AE76D|        |      ;
                       db $38,$31,$38,$F1,$16,$13,$15,$42   ;8AE775|        |      ;
                       db $12,$FD,$FB,$08,$66,$6D,$A9,$9E   ;8AE77D|        |      ;
                       db $FB,$02,$16,$32,$37,$42,$2F,$E0   ;8AE785|        |      ;
                       db $F5,$EF,$29,$AD,$8A,$EC,$18,$33   ;8AE78D|        |      ;
                       db $C8,$0B,$3F,$F1,$E4,$FB,$07,$04   ;8AE795|        |      ;
                       db $C8,$0F,$63,$12,$15,$FB,$02,$42   ;8AE79D|        |      ;
                       db $C8,$0B,$3F,$FD,$E4,$C8,$0F,$0B   ;8AE7A5|        |      ;
                       db $28,$22,$0C,$1A,$1F,$FD,$9C,$71   ;8AE7AD|        |      ;
                       db $82,$36,$F1,$12,$15,$1A,$56,$0D   ;8AE7B5|        |      ;
                       db $C8,$0B,$3F,$E8,$EF,$38,$AD,$8A   ;8AE7BD|        |      ;
                       db $E0,$F5,$C8,$0F,$16,$3C,$11,$F1   ;8AE7C5|        |      ;
                       db $9D,$87,$6A,$22,$F1,$1D,$10,$1F   ;8AE7CD|        |      ;
                       db $23,$FD,$2C,$0C,$16,$13,$15,$F1   ;8AE7D5|        |      ;
                       db $19,$11,$14,$37,$FD,$FB,$08,$66   ;8AE7DD|        |      ;
                       db $6D,$A9,$9E,$FB,$02,$15,$1C,$11   ;8AE7E5|        |      ;
                       db $33,$32,$2F,$E0,$F5,$18,$22,$1D   ;8AE7ED|        |      ;
                       db $10,$23,$FD,$C8,$0B,$49,$FB,$08   ;8AE7F5|        |      ;
                       db $C8,$0F,$66,$6D,$A9,$9E,$FB,$02   ;8AE7FD|        |      ;
                       db $C8,$0B,$49,$F1,$C8,$0F,$1D,$0B   ;8AE805|        |      ;
                       db $0C,$FD,$78,$AB,$61,$38,$F1,$45   ;8AE80D|        |      ;
                       db $32,$15,$E0,$F5,$C8,$0B,$49,$FB   ;8AE815|        |      ;
                       db $07,$C8,$0F,$66,$6D,$A9,$9E,$C8   ;8AE81D|        |      ;
                       db $0B,$3F,$FB,$02,$49,$F1,$C8,$0F   ;8AE825|        |      ;
                       db $59,$1C,$FD,$13,$0D,$38,$16,$32   ;8AE82D|        |      ;
                       db $0F,$30,$21,$C8,$0B,$3F,$E0,$F5   ;8AE835|        |      ;
                       db $EE,$E2,$B6,$8A,$EE,$20,$B7,$8A   ;8AE83D|        |      ;
                       db $C8,$0F,$0A,$59,$F1,$FB,$0F,$8B   ;8AE845|        |      ;
                       db $AB,$7A,$5E,$AB,$97,$AB,$FB,$02   ;8AE84D|        |      ;
                       db $1F,$FD,$1E,$59,$1A,$56,$0C,$C8   ;8AE855|        |      ;
                       db $0B,$3F,$3F,$FD,$EF,$29,$AD,$8A   ;8AE85D|        |      ;
                       db $EC,$E8,$EF,$38,$AD,$8A,$C8,$0F   ;8AE865|        |      ;
                       db $25,$53,$F1,$19,$16,$0F,$59,$19   ;8AE86D|        |      ;
                       db $AD,$E0,$F5,$3E,$0F,$0B,$23,$F1   ;8AE875|        |      ;
                       db $FB,$05,$C8,$0B,$1F,$1C,$FB,$02   ;8AE87D|        |      ;
                       db $C8,$0F,$36,$FD,$15,$58,$0C,$0F   ;8AE885|        |      ;
                       db $0B,$16,$32,$21,$C8,$0B,$3F,$FD   ;8AE88D|        |      ;
                       db $E6,$C8,$0F,$19,$22,$15,$29,$1F   ;8AE895|        |      ;
                       db $15,$1C,$0B,$1C,$21,$C8,$0B,$3F   ;8AE89D|        |      ;
                       db $E0,$EF,$15,$A7,$8A,$FF,$F8,$00   ;8AE8A5|        |      ;
                       db $30,$09,$37,$D9,$A1,$D5,$8A,$FF   ;8AE8AD|        |      ;
                       db $EF,$B2,$AB,$8A,$E5,$C8,$00,$12   ;8AE8B5|        |      ;
                       db $48,$39,$28,$F2,$25,$28,$28,$31   ;8AE8BD|        |      ;
                       db $F2,$3A,$24,$2C,$37,$2C,$31,$2A   ;8AE8C5|        |      ;
                       db $FD,$29,$32,$35,$F2,$3C,$32,$38   ;8AE8CD|        |      ;
                       db $3F,$F2,$F2,$E5,$12,$48,$30,$F2   ;8AE8D5|        |      ;
                       db $36,$32,$FD,$2A,$2F,$24,$27,$F2   ;8AE8DD|        |      ;
                       db $3C,$32,$38,$F2,$26,$24,$30,$28   ;8AE8E5|        |      ;
                       db $F2,$37,$32,$FD,$36,$28,$28,$F2   ;8AE8ED|        |      ;
                       db $30,$28,$F2,$24,$2A,$24,$2C,$31   ;8AE8F5|        |      ;
                       db $47,$E0,$F5,$1D,$2B,$2C,$36,$F2   ;8AE8FD|        |      ;
                       db $37,$2C,$30,$28,$44,$F2,$37,$2B   ;8AE905|        |      ;
                       db $28,$FD,$2F,$28,$36,$36,$32,$31   ;8AE90D|        |      ;
                       db $F2,$2C,$36,$F2,$24,$25,$32,$38   ;8AE915|        |      ;
                       db $37,$FD,$37,$2B,$28,$F2,$FB,$05   ;8AE91D|        |      ;
                       db $1F,$1C,$FB,$02,$47,$F2,$30,$32   ;8AE925|        |      ;
                       db $27,$28,$47,$E0,$F5,$12,$31,$F2   ;8AE92D|        |      ;
                       db $FB,$05,$1F,$1C,$FB,$02,$47,$F2   ;8AE935|        |      ;
                       db $3C,$32,$38,$35,$F2,$2A,$32,$24   ;8AE93D|        |      ;
                       db $2F,$FD,$2C,$36,$F2,$36,$2C,$30   ;8AE945|        |      ;
                       db $33,$2F,$28,$47,$F2,$16,$24,$2E   ;8AE94D|        |      ;
                       db $28,$FD,$3C,$32,$38,$35,$F2,$32   ;8AE955|        |      ;
                       db $33,$33,$32,$31,$28,$31,$37,$FD   ;8AE95D|        |      ;
                       db $FB,$04,$2F,$32,$36,$28,$FB,$02   ;8AE965|        |      ;
                       db $F2,$37,$2B,$28,$F2,$2A,$24,$30   ;8AE96D|        |      ;
                       db $28,$47,$E0,$F5,$EE,$E2,$B6,$8A   ;8AE975|        |      ;
                       db $EF,$12,$B8,$8A,$EE,$20,$B7,$8A   ;8AE97D|        |      ;
                       db $0A,$36,$F2,$3C,$32,$38,$F2,$33   ;8AE985|        |      ;
                       db $2F,$24,$3C,$44,$F2,$37,$2B,$28   ;8AE98D|        |      ;
                       db $FD,$EF,$57,$AD,$8A,$F6,$18,$33   ;8AE995|        |      ;
                       db $24,$31,$28,$2F,$FD,$3A,$2C,$2F   ;8AE99D|        |      ;
                       db $2F,$F2,$24,$33,$33,$28,$24,$35   ;8AE9A5|        |      ;
                       db $47,$E0,$EF,$6E,$AD,$8A,$F5,$0C   ;8AE9AD|        |      ;
                       db $2F,$28,$24,$35,$F2,$37,$2B,$28   ;8AE9B5|        |      ;
                       db $F2,$EF,$57,$AD,$8A,$FD,$33,$24   ;8AE9BD|        |      ;
                       db $31,$28,$2F,$F2,$24,$31,$27,$F2   ;8AE9C5|        |      ;
                       db $3C,$32,$38,$48,$2F,$2F,$FD,$24   ;8AE9CD|        |      ;
                       db $37,$37,$24,$26,$2E,$F2,$3C,$32   ;8AE9D5|        |      ;
                       db $38,$35,$FD,$32,$33,$33,$32,$31   ;8AE9DD|        |      ;
                       db $28,$31,$37,$47,$E0,$EF,$6E,$AD   ;8AE9E5|        |      ;
                       db $8A,$F5,$1C,$28,$28,$3F,$FD,$EC   ;8AE9ED|        |      ;
                       db $E6,$0A,$F2,$31,$2C,$26,$28,$F2   ;8AE9F5|        |      ;
                       db $2A,$24,$35,$25,$24,$2A,$28,$FD   ;8AE9FD|        |      ;
                       db $25,$2F,$32,$26,$2E,$F2,$3A,$2C   ;8AEA05|        |      ;
                       db $2F,$2F,$F2,$27,$35,$32,$33,$FD   ;8AEA0D|        |      ;
                       db $32,$31,$37,$32,$F2,$3C,$32,$38   ;8AEA15|        |      ;
                       db $35,$F2,$25,$38,$27,$27,$3C,$3F   ;8AEA1D|        |      ;
                       db $EF,$B8,$AB,$8A,$E8,$E0,$F5,$22   ;8AEA25|        |      ;
                       db $32,$38,$F2,$26,$24,$31,$F2,$24   ;8AEA2D|        |      ;
                       db $2F,$36,$32,$FD,$24,$37,$37,$24   ;8AEA35|        |      ;
                       db $26,$2E,$F2,$25,$3C,$F2,$38,$36   ;8AEA3D|        |      ;
                       db $2C,$31,$2A,$FD,$FB,$07,$0C,$32   ;8AEA45|        |      ;
                       db $30,$25,$32,$36,$FB,$02,$F2,$24   ;8AEA4D|        |      ;
                       db $31,$27,$FD,$FB,$05,$0C,$2B,$24   ;8AEA55|        |      ;
                       db $2C,$31,$36,$FB,$02,$3F,$EF,$48   ;8AEA5D|        |      ;
                       db $B8,$8A,$EE,$E2,$B6,$8A,$EE,$20   ;8AEA65|        |      ;
                       db $B7,$8A,$E0,$F5,$EC,$1D,$2B,$2C   ;8AEA6D|        |      ;
                       db $36,$F2,$28,$3B,$24,$30,$33,$2F   ;8AEA75|        |      ;
                       db $28,$FD,$36,$2B,$32,$3A,$36,$F2   ;8AEA7D|        |      ;
                       db $3A,$2B,$24,$37,$FD,$2B,$24,$33   ;8AEA85|        |      ;
                       db $33,$28,$31,$36,$F2,$3A,$2B,$28   ;8AEA8D|        |      ;
                       db $31,$FD,$3C,$32,$38,$F2,$FB,$07   ;8AEA95|        |      ;
                       db $0C,$2F,$28,$24,$35,$F2,$04,$FB   ;8AEA9D|        |      ;
                       db $02,$3F,$E8,$E0,$F5,$EC,$FB,$07   ;8AEAA5|        |      ;
                       db $0C,$2F,$28,$24,$35,$F2,$05,$FB   ;8AEAAD|        |      ;
                       db $02,$3F,$FD,$E8,$EC,$FB,$07,$0C   ;8AEAB5|        |      ;
                       db $2F,$28,$24,$35,$F2,$06,$FB,$02   ;8AEABD|        |      ;
                       db $3F,$3F,$FD,$E8,$EC,$FB,$07,$0C   ;8AEAC5|        |      ;
                       db $2F,$28,$24,$35,$F2,$01,$00,$FB   ;8AEACD|        |      ;
                       db $02,$3F,$3F,$3F,$E8,$E0,$F5,$1D   ;8AEAD5|        |      ;
                       db $2B,$28,$F2,$30,$32,$35,$28,$FD   ;8AEADD|        |      ;
                       db $26,$2F,$28,$24,$35,$28,$27,$F2   ;8AEAE5|        |      ;
                       db $24,$37,$F2,$32,$31,$26,$28,$44   ;8AEAED|        |      ;
                       db $FD,$37,$2B,$28,$F2,$30,$32,$35   ;8AEAF5|        |      ;
                       db $28,$F2,$36,$28,$39,$28,$35,$28   ;8AEAFD|        |      ;
                       db $FD,$3C,$32,$38,$35,$F2,$24,$37   ;8AEB05|        |      ;
                       db $37,$24,$26,$2E,$3F,$E0,$EF,$48   ;8AEB0D|        |      ;
                       db $B8,$8A,$EE,$E2,$B6,$8A,$EE,$20   ;8AEB15|        |      ;
                       db $B7,$8A,$F5,$EF,$BE,$AB,$8A,$17   ;8AEB1D|        |      ;
                       db $32,$3A,$47,$47,$47,$FD,$2F,$28   ;8AEB25|        |      ;
                       db $37,$48,$36,$F2,$36,$28,$28,$F2   ;8AEB2D|        |      ;
                       db $2B,$32,$3A,$FD,$FB,$05,$0C,$2B   ;8AEB35|        |      ;
                       db $24,$2C,$31,$FB,$02,$F2,$24,$37   ;8AEB3D|        |      ;
                       db $37,$24,$26,$2E,$36,$FD,$3A,$32   ;8AEB45|        |      ;
                       db $35,$2E,$47,$E0,$F5,$EC,$FB,$05   ;8AEB4D|        |      ;
                       db $3B,$02,$F2,$0C,$2B,$24,$2C,$31   ;8AEB55|        |      ;
                       db $FB,$02,$3F,$FD,$EF,$B8,$AB,$8A   ;8AEB5D|        |      ;
                       db $E8,$EC,$FB,$05,$3B,$03,$F2,$0C   ;8AEB65|        |      ;
                       db $2B,$24,$2C,$31,$FB,$02,$3F,$3F   ;8AEB6D|        |      ;
                       db $FD,$E8,$EC,$FB,$05,$3B,$04,$F2   ;8AEB75|        |      ;
                       db $0C,$2B,$24,$2C,$31,$FB,$02,$3F   ;8AEB7D|        |      ;
                       db $3F,$3F,$E8,$E0,$F5,$19,$35,$32   ;8AEB85|        |      ;
                       db $2A,$35,$28,$36,$36,$2C,$39,$28   ;8AEB8D|        |      ;
                       db $FD,$FB,$05,$0C,$2B,$24,$2C,$31   ;8AEB95|        |      ;
                       db $36,$FB,$02,$F2,$3A,$2C,$2F,$2F   ;8AEB9D|        |      ;
                       db $FD,$26,$35,$28,$24,$37,$28,$F2   ;8AEBA5|        |      ;
                       db $37,$2B,$2C,$26,$2E,$28,$35,$FD   ;8AEBAD|        |      ;
                       db $2A,$24,$35,$25,$24,$2A,$28,$F2   ;8AEBB5|        |      ;
                       db $25,$2F,$32,$26,$2E,$36,$47,$E0   ;8AEBBD|        |      ;
                       db $F5,$1D,$32,$F2,$26,$2F,$28,$24   ;8AEBC5|        |      ;
                       db $35,$F2,$37,$2B,$28,$FD,$2A,$24   ;8AEBCD|        |      ;
                       db $35,$25,$24,$2A,$28,$F2,$25,$2F   ;8AEBD5|        |      ;
                       db $32,$26,$2E,$36,$44,$FD,$3C,$32   ;8AEBDD|        |      ;
                       db $38,$F2,$31,$28,$28,$27,$F2,$37   ;8AEBE5|        |      ;
                       db $32,$47,$47,$47,$E0,$F5,$F4,$01   ;8AEBED|        |      ;
                       db $18,$2B,$44,$F2,$12,$F2,$2A,$38   ;8AEBF5|        |      ;
                       db $28,$36,$36,$F2,$12,$48,$2F,$2F   ;8AEBFD|        |      ;
                       db $F2,$3A,$24,$2C,$37,$FD,$48,$37   ;8AEC05|        |      ;
                       db $2C,$2F,$F2,$37,$2B,$28,$F2,$31   ;8AEC0D|        |      ;
                       db $28,$3B,$37,$F2,$2F,$28,$36,$36   ;8AEC15|        |      ;
                       db $32,$31,$FD,$37,$32,$F2,$37,$28   ;8AEC1D|        |      ;
                       db $24,$26,$2B,$F2,$3C,$32,$38,$F2   ;8AEC25|        |      ;
                       db $37,$2B,$24,$37,$47,$FD,$E5,$0B   ;8AEC2D|        |      ;
                       db $3C,$28,$3F,$F4,$02,$E0,$EF,$15   ;8AEC35|        |      ;
                       db $A7,$8A,$FF,$EF,$B2,$AB,$8A,$EE   ;8AEC3D|        |      ;
                       db $E2,$B6,$8A,$EE,$20,$B7,$8A,$C8   ;8AEC45|        |      ;
                       db $00,$1D,$2B,$2C,$36,$F2,$37,$2C   ;8AEC4D|        |      ;
                       db $30,$28,$44,$F2,$3A,$28,$48,$2F   ;8AEC55|        |      ;
                       db $2F,$FD,$2F,$28,$24,$35,$31,$F2   ;8AEC5D|        |      ;
                       db $2B,$32,$3A,$F2,$37,$32,$FD,$26   ;8AEC65|        |      ;
                       db $2F,$28,$24,$35,$F2,$2A,$24,$35   ;8AEC6D|        |      ;
                       db $25,$24,$2A,$28,$FD,$25,$2F,$32   ;8AEC75|        |      ;
                       db $26,$2E,$36,$3F,$E0,$F5,$EF,$D7   ;8AEC7D|        |      ;
                       db $AD,$8A,$1E,$2B,$44,$F2,$32,$2B   ;8AEC85|        |      ;
                       db $3F,$3F,$FD,$16,$3C,$F2,$32,$33   ;8AEC8D|        |      ;
                       db $33,$32,$31,$28,$31,$37,$FD,$2D   ;8AEC95|        |      ;
                       db $38,$36,$37,$F2,$36,$28,$31,$37   ;8AEC9D|        |      ;
                       db $F2,$30,$28,$F2,$24,$FD,$33,$35   ;8AECA5|        |      ;
                       db $28,$36,$28,$31,$37,$3F,$E0,$F5   ;8AECAD|        |      ;
                       db $0A,$37,$F2,$24,$F2,$37,$2C,$30   ;8AECB5|        |      ;
                       db $28,$F2,$2F,$2C,$2E,$28,$FD,$37   ;8AECBD|        |      ;
                       db $2B,$2C,$36,$44,$F2,$3A,$2B,$28   ;8AECC5|        |      ;
                       db $35,$28,$F2,$3C,$32,$38,$FD,$26   ;8AECCD|        |      ;
                       db $2F,$28,$24,$35,$F2,$33,$24,$31   ;8AECD5|        |      ;
                       db $28,$2F,$36,$F2,$2C,$36,$FD,$2C   ;8AECDD|        |      ;
                       db $30,$33,$32,$35,$37,$24,$31,$37   ;8AECE5|        |      ;
                       db $47,$E0,$F5,$EC,$12,$29,$F2,$37   ;8AECED|        |      ;
                       db $2B,$28,$F2,$33,$24,$31,$28,$2F   ;8AECF5|        |      ;
                       db $36,$F2,$24,$35,$28,$FD,$37,$32   ;8AECFD|        |      ;
                       db $38,$26,$2B,$2C,$31,$2A,$F2,$37   ;8AED05|        |      ;
                       db $2B,$28,$FD,$2A,$24,$35,$25,$24   ;8AED0D|        |      ;
                       db $2A,$28,$F2,$25,$2F,$32,$26,$2E   ;8AED15|        |      ;
                       db $44,$FD,$37,$2B,$28,$31,$47,$47   ;8AED1D|        |      ;
                       db $47,$E8,$EC,$E8,$E0,$F5,$12,$37   ;8AED25|        |      ;
                       db $48,$2F,$2F,$F2,$37,$35,$24,$31   ;8AED2D|        |      ;
                       db $36,$29,$32,$35,$30,$FD,$2C,$31   ;8AED35|        |      ;
                       db $37,$32,$F2,$33,$24,$31,$28,$2F   ;8AED3D|        |      ;
                       db $36,$3F,$FD,$E5,$EC,$1A,$38,$2C   ;8AED45|        |      ;
                       db $26,$2E,$2F,$3C,$44,$F2,$26,$32   ;8AED4D|        |      ;
                       db $31,$37,$2C,$31,$38,$28,$FD,$37   ;8AED55|        |      ;
                       db $32,$F2,$26,$2F,$28,$24,$35,$F2   ;8AED5D|        |      ;
                       db $37,$2B,$28,$30,$3F,$E8,$E0,$F5   ;8AED65|        |      ;
                       db $EF,$E2,$AD,$8A,$12,$31,$26,$32   ;8AED6D|        |      ;
                       db $30,$2C,$31,$2A,$3F,$3F,$3F,$FD   ;8AED75|        |      ;
                       db $E5,$EC,$0D,$2C,$29,$29,$28,$35   ;8AED7D|        |      ;
                       db $28,$31,$37,$F2,$26,$32,$2F,$32   ;8AED85|        |      ;
                       db $35,$36,$FD,$24,$35,$28,$F2,$26   ;8AED8D|        |      ;
                       db $2F,$28,$24,$35,$28,$27,$F2,$37   ;8AED95|        |      ;
                       db $2B,$28,$FD,$36,$24,$30,$28,$F2   ;8AED9D|        |      ;
                       db $3A,$24,$3C,$3F,$E8,$E0,$F5,$EF   ;8AEDA5|        |      ;
                       db $ED,$AD,$8A,$12,$29,$F2,$2F,$2C   ;8AEDAD|        |      ;
                       db $2E,$28,$F2,$26,$32,$2F,$32,$35   ;8AEDB5|        |      ;
                       db $28,$27,$FD,$2A,$24,$35,$25,$24   ;8AEDBD|        |      ;
                       db $2A,$28,$F2,$25,$2F,$32,$26,$2E   ;8AEDC5|        |      ;
                       db $36,$FD,$24,$35,$28,$F2,$37,$32   ;8AEDCD|        |      ;
                       db $38,$26,$2B,$2C,$31,$2A,$47,$47   ;8AEDD5|        |      ;
                       db $47,$E0,$F5,$EC,$1D,$2B,$28,$3C   ;8AEDDD|        |      ;
                       db $F2,$3A,$2C,$2F,$2F,$F2,$24,$2F   ;8AEDE5|        |      ;
                       db $2F,$F2,$25,$28,$FD,$37,$35,$24   ;8AEDED|        |      ;
                       db $31,$36,$29,$32,$35,$30,$28,$27   ;8AEDF5|        |      ;
                       db $F2,$24,$37,$FD,$32,$31,$28,$F2   ;8AEDFD|        |      ;
                       db $37,$2C,$30,$28,$3F,$E8,$E0,$F5   ;8AEE05|        |      ;
                       db $EF,$FE,$AD,$8A,$EC,$E8,$EF,$E2   ;8AEE0D|        |      ;
                       db $AD,$8A,$EC,$0B,$38,$37,$44,$F2   ;8AEE15|        |      ;
                       db $24,$31,$3C,$F2,$27,$2C,$29,$29   ;8AEE1D|        |      ;
                       db $28,$35,$28,$31,$37,$FD,$26,$32   ;8AEE25|        |      ;
                       db $2F,$32,$35,$28,$27,$F2,$25,$2F   ;8AEE2D|        |      ;
                       db $32,$26,$2E,$36,$FD,$3A,$32,$31   ;8AEE35|        |      ;
                       db $48,$37,$F2,$37,$35,$24,$31,$36   ;8AEE3D|        |      ;
                       db $29,$32,$35,$30,$3F,$E0,$F5,$22   ;8AEE45|        |      ;
                       db $32,$38,$F2,$3A,$2C,$2F,$2F,$F2   ;8AEE4D|        |      ;
                       db $31,$28,$28,$27,$F2,$37,$32,$FD   ;8AEE55|        |      ;
                       db $37,$35,$24,$31,$36,$29,$32,$35   ;8AEE5D|        |      ;
                       db $30,$F2,$28,$24,$26,$2B,$FD,$2C   ;8AEE65|        |      ;
                       db $31,$27,$2C,$39,$2C,$27,$38,$24   ;8AEE6D|        |      ;
                       db $2F,$2F,$3C,$47,$E8,$E0,$F5,$EF   ;8AEE75|        |      ;
                       db $0F,$AE,$8A,$EC,$20,$2B,$28,$31   ;8AEE7D|        |      ;
                       db $F2,$27,$28,$24,$2F,$2C,$31,$2A   ;8AEE85|        |      ;
                       db $FD,$3A,$2C,$37,$2B,$F2,$37,$2B   ;8AEE8D|        |      ;
                       db $2C,$26,$2E,$FD,$2A,$24,$35,$25   ;8AEE95|        |      ;
                       db $24,$2A,$28,$F2,$25,$2F,$32,$26   ;8AEE9D|        |      ;
                       db $2E,$36,$47,$47,$47,$E5,$E0,$F5   ;8AEEA5|        |      ;
                       db $18,$31,$2F,$3C,$F2,$37,$2B,$28   ;8AEEAD|        |      ;
                       db $F2,$25,$32,$37,$37,$32,$30,$FD   ;8AEEB5|        |      ;
                       db $2F,$2C,$31,$28,$F2,$3A,$2C,$2F   ;8AEEBD|        |      ;
                       db $2F,$F2,$37,$35,$24,$31,$36,$29   ;8AEEC5|        |      ;
                       db $32,$35,$30,$47,$E5,$E0,$F5,$0E   ;8AEECD|        |      ;
                       db $24,$26,$2B,$F2,$2F,$24,$3C,$28   ;8AEED5|        |      ;
                       db $35,$F2,$30,$38,$36,$37,$FD,$25   ;8AEEDD|        |      ;
                       db $28,$F2,$37,$35,$24,$31,$36,$29   ;8AEEE5|        |      ;
                       db $32,$35,$30,$28,$27,$FD,$36,$28   ;8AEEED|        |      ;
                       db $33,$28,$35,$24,$37,$28,$2F,$3C   ;8AEEF5|        |      ;
                       db $47,$E5,$E0,$F5,$12,$37,$48,$36   ;8AEEFD|        |      ;
                       db $F2,$2E,$2C,$31,$27,$F2,$32,$29   ;8AEF05|        |      ;
                       db $F2,$2B,$24,$35,$27,$FD,$37,$2B   ;8AEF0D|        |      ;
                       db $32,$38,$2A,$2B,$3F,$E8,$E0,$F5   ;8AEF15|        |      ;
                       db $1D,$2B,$24,$37,$48,$36,$F2,$2C   ;8AEF1D|        |      ;
                       db $37,$3F,$FD,$15,$28,$36,$36,$32   ;8AEF25|        |      ;
                       db $31,$48,$36,$F2,$32,$39,$28,$35   ;8AEF2D|        |      ;
                       db $3F,$3F,$FD,$1C,$26,$2B,$32,$32   ;8AEF35|        |      ;
                       db $2F,$48,$36,$F2,$32,$38,$37,$3F   ;8AEF3D|        |      ;
                       db $3F,$3F,$3F,$FD,$17,$32,$3A,$F2   ;8AEF45|        |      ;
                       db $2A,$32,$F2,$33,$2F,$24,$3C,$3F   ;8AEF4D|        |      ;
                       db $3F,$3F,$3F,$3F,$E0,$F5,$12,$29   ;8AEF55|        |      ;
                       db $F2,$30,$3C,$F2,$28,$3B,$33,$2F   ;8AEF5D|        |      ;
                       db $24,$31,$24,$37,$2C,$32,$31,$36   ;8AEF65|        |      ;
                       db $FD,$3A,$28,$35,$28,$F2,$37,$32   ;8AEF6D|        |      ;
                       db $32,$F2,$29,$24,$36,$37,$F2,$37   ;8AEF75|        |      ;
                       db $32,$FD,$38,$31,$27,$28,$35,$36   ;8AEF7D|        |      ;
                       db $37,$24,$31,$27,$47,$47,$47,$E0   ;8AEF85|        |      ;
                       db $F5,$0C,$2B,$32,$32,$36,$28,$FD   ;8AEF8D|        |      ;
                       db $49,$FB,$06,$11,$18,$20,$F2,$1D   ;8AEF95|        |      ;
                       db $18,$F2,$19,$15,$0A,$22,$FB,$02   ;8AEF9D|        |      ;
                       db $49,$FD,$32,$31,$F2,$37,$2B,$28   ;8AEFA5|        |      ;
                       db $F2,$49,$FB,$07,$1C,$0E,$15,$0E   ;8AEFAD|        |      ;
                       db $0C,$1D,$FB,$02,$49,$FD,$36,$26   ;8AEFB5|        |      ;
                       db $35,$28,$28,$31,$F2,$24,$2A,$24   ;8AEFBD|        |      ;
                       db $2C,$31,$3F,$E0,$F5,$20,$28,$2F   ;8AEFC5|        |      ;
                       db $2F,$47,$47,$47,$FD,$36,$28,$28   ;8AEFCD|        |      ;
                       db $F2,$3C,$32,$38,$F2,$24,$2A,$24   ;8AEFD5|        |      ;
                       db $2C,$31,$3F,$FD,$E5,$0B,$3C,$28   ;8AEFDD|        |      ;
                       db $F2,$25,$3C,$28,$3F,$E0,$EF,$15   ;8AEFE5|        |      ;
                       db $A7,$8A,$FF,$EF,$B2,$AB,$8A,$E5   ;8AEFED|        |      ;
                       db $C8,$0F,$28,$59,$1C,$1C,$11,$33   ;8AEFF5|        |      ;
                       db $19,$37,$42,$C8,$0B,$3F,$FD,$C8   ;8AEFFD|        |      ;
                       db $0F,$28,$19,$F1,$0A,$0D,$1C,$FD   ;8AF005|        |      ;
                       db $0C,$33,$15,$0B,$1E,$C8,$0B,$3F   ;8AF00D|        |      ;
                       db $E0,$F5,$C8,$0F,$13,$37,$46,$23   ;8AF015|        |      ;
                       db $FD,$FB,$05,$C8,$0B,$1F,$1C,$FB   ;8AF01D|        |      ;
                       db $02,$C8,$0F,$22,$F1,$0A,$18,$48   ;8AF025|        |      ;
                       db $0F,$19,$36,$FD,$0E,$15,$0D,$1C   ;8AF02D|        |      ;
                       db $0A,$3B,$32,$21,$C8,$0B,$3F,$E0   ;8AF035|        |      ;
                       db $F5,$FB,$05,$1F,$1C,$FB,$02,$C8   ;8AF03D|        |      ;
                       db $0F,$23,$F1,$0A,$0B,$1C,$36,$FD   ;8AF045|        |      ;
                       db $FB,$0F,$8B,$AB,$7A,$5E,$AB,$97   ;8AF04D|        |      ;
                       db $AB,$FB,$02,$1F,$FD,$15,$1C,$15   ;8AF055|        |      ;
                       db $28,$0D,$47,$FD,$0B,$0B,$37,$42   ;8AF05D|        |      ;
                       db $E0,$F5,$EE,$E2,$B6,$8A,$EF,$12   ;8AF065|        |      ;
                       db $B8,$8A,$EE,$20,$B7,$8A,$9C,$71   ;8AF06D|        |      ;
                       db $82,$36,$F1,$12,$15,$1C,$32,$1D   ;8AF075|        |      ;
                       db $FD,$EF,$57,$AD,$8A,$F1,$F1,$F1   ;8AF07D|        |      ;
                       db $9C,$71,$82,$38,$FD,$45,$1C,$11   ;8AF085|        |      ;
                       db $32,$37,$42,$E0,$EF,$6E,$AD,$8A   ;8AF08D|        |      ;
                       db $F5,$EF,$57,$AD,$8A,$F1,$F1,$F1   ;8AF095|        |      ;
                       db $9C,$71,$82,$36,$FD,$12,$16,$1D   ;8AF09D|        |      ;
                       db $FD,$0A,$0B,$1C,$36,$F1,$13,$0C   ;8AF0A5|        |      ;
                       db $3B,$10,$FD,$45,$10,$32,$2F,$E0   ;8AF0AD|        |      ;
                       db $EF,$6E,$AD,$8A,$F5,$18,$33,$59   ;8AF0B5|        |      ;
                       db $C8,$0B,$3F,$FD,$EC,$C8,$0F,$0A   ;8AF0BD|        |      ;
                       db $0B,$1C,$1F,$FD,$0E,$3E,$56,$28   ;8AF0C5|        |      ;
                       db $9C,$71,$82,$36,$FD,$0E,$1D,$15   ;8AF0CD|        |      ;
                       db $1A,$56,$0D,$C8,$0B,$3F,$EF,$B8   ;8AF0D5|        |      ;
                       db $AB,$8A,$E8,$E0,$F5,$FB,$07,$C8   ;8AF0DD|        |      ;
                       db $0F,$46,$0C,$3E,$12,$15,$FB,$02   ;8AF0E5|        |      ;
                       db $2D,$FD,$FB,$05,$33,$37,$14,$FB   ;8AF0ED|        |      ;
                       db $02,$45,$2C,$FD,$13,$0C,$3B,$10   ;8AF0F5|        |      ;
                       db $45,$10,$32,$2F,$C8,$0B,$3F,$EF   ;8AF0FD|        |      ;
                       db $48,$B8,$8A,$EE,$E2,$B6,$8A,$EE   ;8AF105|        |      ;
                       db $20,$B7,$8A,$E0,$F5,$EC,$FB,$07   ;8AF10D|        |      ;
                       db $04,$C8,$0F,$63,$12,$15,$FB,$02   ;8AF115|        |      ;
                       db $45,$23,$FD,$13,$37,$1E,$22,$C8   ;8AF11D|        |      ;
                       db $0B,$3F,$E8,$E0,$F5,$EC,$FB,$07   ;8AF125|        |      ;
                       db $05,$C8,$0F,$63,$12,$15,$FB,$02   ;8AF12D|        |      ;
                       db $C8,$0B,$3F,$FD,$E8,$EC,$FB,$07   ;8AF135|        |      ;
                       db $06,$C8,$0F,$63,$12,$15,$FB,$02   ;8AF13D|        |      ;
                       db $C8,$0B,$3F,$3F,$FD,$E8,$EC,$FB   ;8AF145|        |      ;
                       db $07,$01,$00,$C8,$0F,$63,$12,$15   ;8AF14D|        |      ;
                       db $FB,$02,$C8,$0B,$3F,$3F,$3F,$E8   ;8AF155|        |      ;
                       db $E0,$F5,$C8,$0F,$0B,$1A,$46,$1F   ;8AF15D|        |      ;
                       db $F1,$19,$11,$14,$37,$FD,$12,$17   ;8AF165|        |      ;
                       db $47,$F1,$12,$16,$27,$46,$FD,$19   ;8AF16D|        |      ;
                       db $11,$14,$37,$FD,$13,$0C,$3B,$10   ;8AF175|        |      ;
                       db $45,$10,$32,$37,$42,$C8,$0B,$3F   ;8AF17D|        |      ;
                       db $E0,$EF,$48,$B8,$8A,$EE,$E2,$B6   ;8AF185|        |      ;
                       db $8A,$EE,$20,$B7,$8A,$F5,$EF,$BE   ;8AF18D|        |      ;
                       db $AB,$8A,$C8,$0F,$3E,$56,$0A,$F1   ;8AF195|        |      ;
                       db $13,$37,$46,$23,$FD,$FB,$05,$33   ;8AF19D|        |      ;
                       db $37,$14,$FB,$02,$45,$FD,$13,$0C   ;8AF1A5|        |      ;
                       db $3B,$10,$15,$1C,$29,$32,$21,$C8   ;8AF1AD|        |      ;
                       db $0B,$3F,$E0,$F5,$EC,$FB,$05,$02   ;8AF1B5|        |      ;
                       db $C8,$0F,$33,$37,$14,$FB,$02,$C8   ;8AF1BD|        |      ;
                       db $0B,$3F,$FD,$EF,$B8,$AB,$8A,$E8   ;8AF1C5|        |      ;
                       db $EC,$FB,$05,$03,$C8,$0F,$33,$37   ;8AF1CD|        |      ;
                       db $14,$FB,$02,$C8,$0B,$3F,$3F,$FD   ;8AF1D5|        |      ;
                       db $E8,$EC,$FB,$05,$04,$C8,$0F,$33   ;8AF1DD|        |      ;
                       db $37,$14,$FB,$02,$C8,$0B,$3F,$3F   ;8AF1E5|        |      ;
                       db $3F,$E8,$E0,$F5,$FB,$05,$C8,$0F   ;8AF1ED|        |      ;
                       db $33,$37,$14,$FB,$02,$36,$16,$32   ;8AF1F5|        |      ;
                       db $1D,$FD,$0E,$3E,$56,$28,$9C,$71   ;8AF1FD|        |      ;
                       db $82,$23,$FD,$46,$37,$46,$37,$FD   ;8AF205|        |      ;
                       db $25,$1D,$11,$1E,$32,$2F,$E0,$F5   ;8AF20D|        |      ;
                       db $0E,$3E,$56,$28,$9C,$71,$82,$22   ;8AF215|        |      ;
                       db $FD,$12,$15,$0F,$19,$23,$AD,$E0   ;8AF21D|        |      ;
                       db $F5,$3E,$0F,$0B,$22,$FD,$0E,$19   ;8AF225|        |      ;
                       db $22,$15,$29,$C8,$0B,$3F,$FD,$E5   ;8AF22D|        |      ;
                       db $C8,$0F,$18,$33,$3E,$56,$F1,$28   ;8AF235|        |      ;
                       db $19,$21,$C8,$0B,$3F,$E0,$EF,$15   ;8AF23D|        |      ;
                       db $A7,$8A,$FF,$F5,$EF,$B2,$AB,$8A   ;8AF245|        |      ;
                       db $EE,$E2,$B6,$8A,$EE,$20,$B7,$8A   ;8AF24D|        |      ;
                       db $C8,$0F,$13,$37,$0F,$0B,$23,$FD   ;8AF255|        |      ;
                       db $0E,$3E,$56,$28,$9C,$71,$82,$22   ;8AF25D|        |      ;
                       db $FD,$12,$15,$0F,$19,$C8,$0B,$3F   ;8AF265|        |      ;
                       db $E0,$F5,$EF,$D7,$AD,$8A,$C8,$0F   ;8AF26D|        |      ;
                       db $0C,$35,$59,$C8,$0B,$3F,$3F,$FD   ;8AF275|        |      ;
                       db $C8,$0F,$0A,$0B,$1C,$0F,$30,$22   ;8AF27D|        |      ;
                       db $FD,$13,$0C,$3B,$10,$42,$C8,$0B   ;8AF285|        |      ;
                       db $3F,$E0,$F5,$C8,$0F,$13,$37,$1E   ;8AF28D|        |      ;
                       db $1D,$10,$23,$FD,$9C,$71,$82,$36   ;8AF295|        |      ;
                       db $FD,$18,$34,$0D,$32,$1D,$10,$1F   ;8AF29D|        |      ;
                       db $E0,$F5,$EC,$0E,$3E,$56,$28,$9C   ;8AF2A5|        |      ;
                       db $71,$82,$1F,$FD,$11,$59,$1B,$12   ;8AF2AD|        |      ;
                       db $1C,$FD,$18,$34,$0D,$32,$37,$42   ;8AF2B5|        |      ;
                       db $FD,$16,$32,$1D,$AD,$E8,$EC,$E8   ;8AF2BD|        |      ;
                       db $E0,$F5,$25,$1B,$0C,$22,$9C,$71   ;8AF2C5|        |      ;
                       db $82,$1F,$FD,$26,$37,$15,$37,$16   ;8AF2CD|        |      ;
                       db $32,$37,$42,$2F,$C8,$0B,$3F,$FD   ;8AF2D5|        |      ;
                       db $E5,$EC,$C8,$0F,$18,$33,$59,$C8   ;8AF2DD|        |      ;
                       db $0B,$3F,$FD,$C8,$0F,$23,$2D,$11   ;8AF2E5|        |      ;
                       db $F1,$12,$15,$1A,$56,$0D,$C8,$0B   ;8AF2ED|        |      ;
                       db $3F,$E8,$E0,$F5,$EF,$E2,$AD,$8A   ;8AF2F5|        |      ;
                       db $C8,$0F,$28,$19,$F1,$25,$59,$1C   ;8AF2FD|        |      ;
                       db $10,$19,$C8,$0B,$3F,$FD,$EC,$C8   ;8AF305|        |      ;
                       db $0F,$14,$59,$10,$1D,$F1,$0B,$34   ;8AF30D|        |      ;
                       db $38,$FD,$1A,$38,$0C,$12,$46,$FD   ;8AF315|        |      ;
                       db $12,$15,$0F,$19,$23,$F1,$0E,$1E   ;8AF31D|        |      ;
                       db $3E,$C8,$0B,$3F,$E8,$E0,$F5,$EF   ;8AF325|        |      ;
                       db $ED,$AD,$8A,$C8,$0F,$0E,$37,$1E   ;8AF32D|        |      ;
                       db $3E,$F1,$0B,$34,$22,$FD,$0E,$3E   ;8AF335|        |      ;
                       db $56,$28,$9C,$71,$82,$38,$FD,$11   ;8AF33D|        |      ;
                       db $59,$1B,$0B,$1C,$0B,$19,$30,$E0   ;8AF345|        |      ;
                       db $F5,$EC,$0B,$1A,$46,$1F,$F1,$26   ;8AF34D|        |      ;
                       db $37,$15,$37,$FD,$14,$17,$30,$33   ;8AF355|        |      ;
                       db $32,$2F,$C8,$0B,$3F,$E8,$E0,$F5   ;8AF35D|        |      ;
                       db $EF,$FE,$AD,$8A,$EC,$E8,$EF,$E2   ;8AF365|        |      ;
                       db $AD,$8A,$EC,$C8,$0F,$45,$2C,$F1   ;8AF36D|        |      ;
                       db $13,$37,$1E,$25,$0C,$1F,$FD,$0B   ;8AF375|        |      ;
                       db $34,$1A,$38,$0B,$F1,$42,$1D,$FD   ;8AF37D|        |      ;
                       db $0B,$1A,$46,$1F,$F1,$26,$37,$15   ;8AF385|        |      ;
                       db $37,$FD,$15,$1C,$11,$33,$1E,$0B   ;8AF38D|        |      ;
                       db $C8,$0B,$3F,$E0,$F5,$01,$C8,$0F   ;8AF395|        |      ;
                       db $1B,$C8,$0B,$01,$C8,$0F,$1B,$FD   ;8AF39D|        |      ;
                       db $26,$37,$15,$37,$14,$17,$1E,$0B   ;8AF3A5|        |      ;
                       db $1D,$FD,$0B,$12,$1E,$0B,$37,$42   ;8AF3AD|        |      ;
                       db $2F,$E8,$E0,$F5,$EF,$0F,$AE,$8A   ;8AF3B5|        |      ;
                       db $EC,$25,$1D,$0B,$FD,$0E,$3E,$56   ;8AF3BD|        |      ;
                       db $28,$9C,$71,$82,$23,$AD,$FD,$E5   ;8AF3C5|        |      ;
                       db $E0,$F5,$15,$19,$22,$F1,$C8,$0B   ;8AF3CD|        |      ;
                       db $01,$C8,$0F,$33,$1B,$15,$0F,$FD   ;8AF3D5|        |      ;
                       db $26,$37,$15,$37,$F1,$15,$1E,$0B   ;8AF3DD|        |      ;
                       db $37,$42,$E5,$E0,$F5,$25,$1D,$14   ;8AF3E5|        |      ;
                       db $22,$F1,$49,$37,$42,$12,$FD,$26   ;8AF3ED|        |      ;
                       db $37,$15,$37,$14,$17,$1E,$11,$1C   ;8AF3F5|        |      ;
                       db $23,$FD,$0B,$12,$1E,$0B,$37,$42   ;8AF3FD|        |      ;
                       db $2F,$E5,$E0,$F5,$1A,$58,$59,$1D   ;8AF405|        |      ;
                       db $FD,$19,$0B,$26,$37,$42,$21,$C8   ;8AF40D|        |      ;
                       db $0B,$3F,$E8,$E0,$F5,$C8,$0F,$13   ;8AF415|        |      ;
                       db $33,$45,$F1,$9B,$61,$0F,$30,$22   ;8AF41D|        |      ;
                       db $FD,$17,$1B,$2B,$0B,$23,$F1,$40   ;8AF425|        |      ;
                       db $37,$49,$FD,$0E,$15,$28,$0B,$FD   ;8AF42D|        |      ;
                       db $E0,$F5,$17,$1B,$2B,$0B,$38,$F1   ;8AF435|        |      ;
                       db $23,$2D,$11,$1C,$FD,$2F,$11,$F1   ;8AF43D|        |      ;
                       db $35,$0F,$30,$1E,$0F,$59,$19,$FD   ;8AF445|        |      ;
                       db $1D,$F1,$0B,$0C,$24,$1D,$23,$AD   ;8AF44D|        |      ;
                       db $E0,$F5,$C8,$0B,$49,$FB,$07,$C8   ;8AF455|        |      ;
                       db $0F,$67,$83,$61,$6D,$FB,$02,$C8   ;8AF45D|        |      ;
                       db $0B,$49,$C8,$0F,$22,$FD,$C8,$0B   ;8AF465|        |      ;
                       db $49,$FB,$06,$C8,$00,$11,$18,$20   ;8AF46D|        |      ;
                       db $F2,$1D,$18,$F2,$19,$15,$0A,$22   ;8AF475|        |      ;
                       db $FB,$02,$C8,$0B,$49,$C8,$0F,$36   ;8AF47D|        |      ;
                       db $FD,$0D,$30,$37,$45,$29,$1C,$21   ;8AF485|        |      ;
                       db $C8,$0B,$3F,$E0,$F5,$C8,$0F,$3E   ;8AF48D|        |      ;
                       db $56,$0A,$F1,$28,$19,$21,$C8,$0B   ;8AF495|        |      ;
                       db $3F,$FD,$C8,$0F,$97,$5B,$97,$5B   ;8AF49D|        |      ;
                       db $C8,$0B,$3F,$E0,$EF,$15,$A7,$8A   ;8AF4A5|        |      ;
                       db $FF,$00,$00,$00,$00,$00,$00,$00   ;8AF4AD|        |      ;
                       db $00                               ;8AF4B5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4B6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4BE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4C6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4CE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4D6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4DE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4E6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4EE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4F6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF4FE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF506|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF50E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF516|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF51E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF526|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF52E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF536|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF53E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF546|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF54E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF556|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF55E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF566|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF56E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF576|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF57E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF586|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF58E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF596|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF59E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5A6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5AE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5B6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5BE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5C6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5CE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5D6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5DE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5E6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5EE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5F6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF5FE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF606|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF60E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF616|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF61E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF626|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF62E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF636|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF63E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF646|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF64E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF656|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF65E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF666|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF66E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF676|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF67E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF686|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF68E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF696|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF69E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6A6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6AE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6B6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6BE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6C6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6CE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6D6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6DE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6E6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6EE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6F6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF6FE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF706|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF70E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF716|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF71E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF726|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF72E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF736|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF73E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF746|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF74E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF756|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF75E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF766|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF76E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF776|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF77E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF786|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF78E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF796|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF79E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7A6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7AE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7B6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7BE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7C6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7CE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7D6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7DE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7E6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7EE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7F6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF7FE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF806|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF80E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF816|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF81E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF826|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF82E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF836|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF83E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF846|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF84E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF856|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF85E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF866|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF86E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF876|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF87E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF886|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF88E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF896|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF89E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8A6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8AE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8B6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8BE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8C6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8CE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8D6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8DE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8E6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8EE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8F6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF8FE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF906|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF90E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF916|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF91E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF926|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF92E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF936|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF93E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF946|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF94E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF956|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF95E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF966|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF96E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF976|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF97E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF986|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF98E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF996|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF99E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9A6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9AE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9B6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9BE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9C6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9CE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9D6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9DE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9E6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9EE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9F6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AF9FE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA06|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA0E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA16|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA1E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA26|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA2E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA36|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA3E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA46|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA4E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA56|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA5E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA66|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA6E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA76|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA7E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA86|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA8E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA96|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFA9E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAA6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAAE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAB6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFABE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAC6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFACE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAD6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFADE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAE6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAEE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAF6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFAFE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB06|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB0E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB16|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB1E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB26|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB2E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB36|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB3E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB46|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB4E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB56|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB5E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB66|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB6E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB76|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB7E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB86|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB8E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB96|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFB9E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBA6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBAE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBB6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBBE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBC6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBCE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBD6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBDE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBE6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBEE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBF6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFBFE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC06|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC0E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC16|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC1E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC26|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC2E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC36|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC3E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC46|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC4E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC56|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC5E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC66|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC6E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC76|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC7E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC86|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC8E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC96|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFC9E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCA6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCAE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCB6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCBE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCC6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCCE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCD6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCDE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCE6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCEE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCF6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFCFE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD06|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD0E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD16|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD1E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD26|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD2E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD36|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD3E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD46|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD4E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD56|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD5E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD66|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD6E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD76|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD7E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD86|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD8E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD96|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFD9E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDA6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDAE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDB6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDBE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDC6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDCE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDD6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDDE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDE6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDEE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDF6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFDFE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE06|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE0E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE16|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE1E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE26|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE2E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE36|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE3E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE46|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE4E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE56|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE5E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE66|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE6E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE76|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE7E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE86|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE8E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE96|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFE9E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEA6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEAE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEB6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEBE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEC6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFECE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFED6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEDE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEE6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEEE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEF6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFEFE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF06|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF0E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF16|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF1E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF26|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF2E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF36|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF3E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF46|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF4E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF56|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF5E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF66|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF6E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF76|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF7E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF86|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF8E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF96|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFF9E|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFA6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFAE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFB6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFBE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFC6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFCE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFD6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFDE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFE6|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFEE|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;8AFFF6|        |      ;
                       db $00,$00                           ;8AFFFE|        |      ;
