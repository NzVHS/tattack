 
                       ORG $868000
 
 
       CODE_FL_868000:
                       LDA.W #$000C                         ;868000|A90C00  |      ;
                       STA.W $03FC                          ;868003|8DFC03  |8203FC;
                       LDA.W $0364                          ;868006|AD6403  |820364;
                       SEC                                  ;868009|38      |      ;
                       SBC.W #$0010                         ;86800A|E91000  |      ;
                       TAX                                  ;86800D|AA      |      ;
 
       CODE_JP_86800E:
                       STZ.B $00                            ;86800E|6400    |000000;
                       LDA.W $177C,X                        ;868010|BD7C17  |82177C;
                       BEQ +                                ;868013|F05A    |86806F;
                       CMP.W $177E,X                        ;868015|DD7E17  |82177E;
                       BNE +                                ;868018|D055    |86806F;
                       CMP.W $1780,X                        ;86801A|DD8017  |821780;
                       BNE +                                ;86801D|D050    |86806F;
                       TXA                                  ;86801F|8A      |      ;
                       JSR.W CODE_FN_868138                 ;868020|203881  |868138;
                       TXA                                  ;868023|8A      |      ;
                       CLC                                  ;868024|18      |      ;
                       ADC.W #$0002                         ;868025|690200  |      ;
                       JSR.W CODE_FN_868138                 ;868028|203881  |868138;
                       TXA                                  ;86802B|8A      |      ;
                       CLC                                  ;86802C|18      |      ;
                       ADC.W #$0004                         ;86802D|690400  |      ;
                       JSR.W CODE_FN_868138                 ;868030|203881  |868138;
                       LDA.W $177C,X                        ;868033|BD7C17  |82177C;
                       CMP.W $1782,X                        ;868036|DD8217  |821782;
                       BEQ ++                               ;868039|F003    |86803E;
                       JMP.W CODE_JP_8680F3                 ;86803B|4CF380  |8680F3;
 
                    ++ TXA                                  ;86803E|8A      |      ;
                       CLC                                  ;86803F|18      |      ;
                       ADC.W #$0006                         ;868040|690600  |      ;
                       JSR.W CODE_FN_868138                 ;868043|203881  |868138;
                       LDA.W $177C,X                        ;868046|BD7C17  |82177C;
                       CMP.W $1784,X                        ;868049|DD8417  |821784;
                       BEQ ++                               ;86804C|F003    |868051;
                       JMP.W CODE_JP_86811A                 ;86804E|4C1A81  |86811A;
 
                    ++ TXA                                  ;868051|8A      |      ;
                       CLC                                  ;868052|18      |      ;
                       ADC.W #$0008                         ;868053|690800  |      ;
                       JSR.W CODE_FN_868138                 ;868056|203881  |868138;
                       LDA.W $177C,X                        ;868059|BD7C17  |82177C;
                       CMP.W $1786,X                        ;86805C|DD8617  |821786;
                       BEQ ++                               ;86805F|F003    |868064;
                       JMP.W CODE_JP_86811A                 ;868061|4C1A81  |86811A;
 
                    ++ TXA                                  ;868064|8A      |      ;
                       CLC                                  ;868065|18      |      ;
                       ADC.W #$000A                         ;868066|690A00  |      ;
                       JSR.W CODE_FN_868138                 ;868069|203881  |868138;
                       JMP.W CODE_JP_86811A                 ;86806C|4C1A81  |86811A;
 
                     + LDA.W $177E,X                        ;86806F|BD7E17  |82177E;
                       BEQ +                                ;868072|F045    |8680B9;
                       CMP.W $1780,X                        ;868074|DD8017  |821780;
                       BNE +                                ;868077|D040    |8680B9;
                       CMP.W $1782,X                        ;868079|DD8217  |821782;
                       BNE +                                ;86807C|D03B    |8680B9;
                       TXA                                  ;86807E|8A      |      ;
                       CLC                                  ;86807F|18      |      ;
                       ADC.W #$0002                         ;868080|690200  |      ;
                       JSR.W CODE_FN_868138                 ;868083|203881  |868138;
                       TXA                                  ;868086|8A      |      ;
                       CLC                                  ;868087|18      |      ;
                       ADC.W #$0004                         ;868088|690400  |      ;
                       JSR.W CODE_FN_868138                 ;86808B|203881  |868138;
                       TXA                                  ;86808E|8A      |      ;
                       CLC                                  ;86808F|18      |      ;
                       ADC.W #$0006                         ;868090|690600  |      ;
                       JSR.W CODE_FN_868138                 ;868093|203881  |868138;
                       LDA.W $177E,X                        ;868096|BD7E17  |82177E;
                       CMP.W $1784,X                        ;868099|DD8417  |821784;
                       BNE CODE_JP_86811A                   ;86809C|D07C    |86811A;
                       TXA                                  ;86809E|8A      |      ;
                       CLC                                  ;86809F|18      |      ;
                       ADC.W #$0008                         ;8680A0|690800  |      ;
                       JSR.W CODE_FN_868138                 ;8680A3|203881  |868138;
                       LDA.W $177E,X                        ;8680A6|BD7E17  |82177E;
                       CMP.W $1786,X                        ;8680A9|DD8617  |821786;
                       BNE CODE_JP_86811A                   ;8680AC|D06C    |86811A;
                       TXA                                  ;8680AE|8A      |      ;
                       CLC                                  ;8680AF|18      |      ;
                       ADC.W #$000A                         ;8680B0|690A00  |      ;
                       JSR.W CODE_FN_868138                 ;8680B3|203881  |868138;
                       JMP.W CODE_JP_86811A                 ;8680B6|4C1A81  |86811A;
 
                     + LDA.W $1780,X                        ;8680B9|BD8017  |821780;
                       BEQ CODE_JP_8680F3                   ;8680BC|F035    |8680F3;
                       CMP.W $1782,X                        ;8680BE|DD8217  |821782;
                       BNE CODE_JP_8680F3                   ;8680C1|D030    |8680F3;
                       CMP.W $1784,X                        ;8680C3|DD8417  |821784;
                       BNE CODE_JP_8680F3                   ;8680C6|D02B    |8680F3;
                       TXA                                  ;8680C8|8A      |      ;
                       CLC                                  ;8680C9|18      |      ;
                       ADC.W #$0004                         ;8680CA|690400  |      ;
                       JSR.W CODE_FN_868138                 ;8680CD|203881  |868138;
                       TXA                                  ;8680D0|8A      |      ;
                       CLC                                  ;8680D1|18      |      ;
                       ADC.W #$0006                         ;8680D2|690600  |      ;
                       JSR.W CODE_FN_868138                 ;8680D5|203881  |868138;
                       TXA                                  ;8680D8|8A      |      ;
                       CLC                                  ;8680D9|18      |      ;
                       ADC.W #$0008                         ;8680DA|690800  |      ;
                       JSR.W CODE_FN_868138                 ;8680DD|203881  |868138;
                       LDA.W $1780,X                        ;8680E0|BD8017  |821780;
                       CMP.W $1786,X                        ;8680E3|DD8617  |821786;
                       BNE CODE_JP_86811A                   ;8680E6|D032    |86811A;
                       TXA                                  ;8680E8|8A      |      ;
                       CLC                                  ;8680E9|18      |      ;
                       ADC.W #$000A                         ;8680EA|690A00  |      ;
                       JSR.W CODE_FN_868138                 ;8680ED|203881  |868138;
                       JMP.W CODE_JP_86811A                 ;8680F0|4C1A81  |86811A;
 
       CODE_JP_8680F3:
                       LDA.W $1782,X                        ;8680F3|BD8217  |821782;
                       BEQ CODE_JP_86811A                   ;8680F6|F022    |86811A;
                       CMP.W $1784,X                        ;8680F8|DD8417  |821784;
                       BNE CODE_JP_86811A                   ;8680FB|D01D    |86811A;
                       CMP.W $1786,X                        ;8680FD|DD8617  |821786;
                       BNE CODE_JP_86811A                   ;868100|D018    |86811A;
                       TXA                                  ;868102|8A      |      ;
                       CLC                                  ;868103|18      |      ;
                       ADC.W #$0006                         ;868104|690600  |      ;
                       JSR.W CODE_FN_868138                 ;868107|203881  |868138;
                       TXA                                  ;86810A|8A      |      ;
                       CLC                                  ;86810B|18      |      ;
                       ADC.W #$0008                         ;86810C|690800  |      ;
                       JSR.W CODE_FN_868138                 ;86810F|203881  |868138;
                       TXA                                  ;868112|8A      |      ;
                       CLC                                  ;868113|18      |      ;
                       ADC.W #$000A                         ;868114|690A00  |      ;
                       JSR.W CODE_FN_868138                 ;868117|203881  |868138;
 
       CODE_JP_86811A:
                       LDA.B $00                            ;86811A|A500    |000000;
                       BEQ +                                ;86811C|F00B    |868129;
                       LDA.L $7E66E2                        ;86811E|AFE2667E|7E66E2;
                       BNE +                                ;868122|D005    |868129;
                       INC A                                ;868124|1A      |      ;
                       STA.L $7E66E2                        ;868125|8FE2667E|7E66E2;
 
                     + DEC.W $03FC                          ;868129|CEFC03  |8203FC;
                       BEQ +                                ;86812C|F009    |868137;
                       TXA                                  ;86812E|8A      |      ;
                       CLC                                  ;86812F|18      |      ;
                       ADC.W #$0010                         ;868130|691000  |      ;
                       TAX                                  ;868133|AA      |      ;
                       JMP.W CODE_JP_86800E                 ;868134|4C0E80  |86800E;
 
                     + RTL                                  ;868137|6B      |      ;
 
       CODE_FN_868138:
                       TAY                                  ;868138|A8      |      ;
                       LDA.W $0D7C,Y                        ;868139|B97C0D  |820D7C;
                       BIT.W #$0010                         ;86813C|891000  |      ;
                       BNE +                                ;86813F|D03F    |868180;
                       LDA.W Board,Y                        ;868141|B97C0F  |820F7C;
                       AND.W #$7FFF                         ;868144|29FF7F  |      ;
                       STA.W Board,Y                        ;868147|997C0F  |820F7C;
                       AND.W #$00FF                         ;86814A|29FF00  |      ;
                       CMP.W #$0007                         ;86814D|C90700  |      ;
                       BNE ++                               ;868150|D003    |868155;
                       INC.W $03CE                          ;868152|EECE03  |8203CE;
 
                    ++ LDA.W $0D7C,Y                        ;868155|B97C0D  |820D7C;
                       BIT.W #$0200                         ;868158|890002  |      ;
                       BEQ ++                               ;86815B|F00D    |86816A;
                       ORA.W #$0410                         ;86815D|091004  |      ;
                       STA.W $0D7C,Y                        ;868160|997C0D  |820D7C;
                       LDA.W #$0001                         ;868163|A90100  |      ;
                       STA.B $00                            ;868166|8500    |000000;
                       BRA +++                              ;868168|8006    |868170;
 
                    ++ ORA.W #$0010                         ;86816A|091000  |      ;
                       STA.W $0D7C,Y                        ;86816D|997C0D  |820D7C;
 
                   +++ LDA.W #$0001                         ;868170|A90100  |      ;
                       STA.L $7E66E0                        ;868173|8FE0667E|7E66E0;
                       INC.W $03CA                          ;868177|EECA03  |8203CA;
                       LDA.W #$0000                         ;86817A|A90000  |      ;
                       STA.W $117C,Y                        ;86817D|997C11  |82117C;
 
                     + RTS                                  ;868180|60      |      ;
 
       CODE_FL_868181:
                       LDA.W #$0006                         ;868181|A90600  |      ;
                       STA.W $03FC                          ;868184|8DFC03  |8203FC;
                       LDA.W $0364                          ;868187|AD6403  |820364;
                       SEC                                  ;86818A|38      |      ;
                       SBC.W #$0010                         ;86818B|E91000  |      ;
                       TAX                                  ;86818E|AA      |      ;
 
       CODE_JP_86818F:
                       STZ.B $00                            ;86818F|6400    |000000;
                       LDA.W $177C,X                        ;868191|BD7C17  |82177C;
                       BNE +                                ;868194|D003    |868199;
                       JMP.W CODE_JP_86826F                 ;868196|4C6F82  |86826F;
 
                     + CMP.W $178C,X                        ;868199|DD8C17  |82178C;
                       BEQ +                                ;86819C|F003    |8681A1;
                       JMP.W CODE_JP_86826F                 ;86819E|4C6F82  |86826F;
 
                     + CMP.W $179C,X                        ;8681A1|DD9C17  |82179C;
                       BEQ +                                ;8681A4|F003    |8681A9;
                       JMP.W CODE_JP_86826F                 ;8681A6|4C6F82  |86826F;
 
                     + TXA                                  ;8681A9|8A      |      ;
                       CLC                                  ;8681AA|18      |      ;
                       ADC.W #$0000                         ;8681AB|690000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8681AE|20FD86  |8686FD;
                       TXA                                  ;8681B1|8A      |      ;
                       CLC                                  ;8681B2|18      |      ;
                       ADC.W #$0010                         ;8681B3|691000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8681B6|20FD86  |8686FD;
                       TXA                                  ;8681B9|8A      |      ;
                       CLC                                  ;8681BA|18      |      ;
                       ADC.W #$0020                         ;8681BB|692000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8681BE|20FD86  |8686FD;
                       LDA.W $177C,X                        ;8681C1|BD7C17  |82177C;
                       CMP.W $17AC,X                        ;8681C4|DDAC17  |8217AC;
                       BEQ +                                ;8681C7|F003    |8681CC;
                       JMP.W CODE_JP_8683F2                 ;8681C9|4CF283  |8683F2;
 
                     + TXA                                  ;8681CC|8A      |      ;
                       CLC                                  ;8681CD|18      |      ;
                       ADC.W #$0030                         ;8681CE|693000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8681D1|20FD86  |8686FD;
                       LDA.W $177C,X                        ;8681D4|BD7C17  |82177C;
                       CMP.W $17BC,X                        ;8681D7|DDBC17  |8217BC;
                       BEQ +                                ;8681DA|F003    |8681DF;
                       JMP.W CODE_JP_868497                 ;8681DC|4C9784  |868497;
 
 
                     + TXA                                  ;8681DF|8A      |      ;
                       CLC                                  ;8681E0|18      |      ;
                       ADC.W #$0040                         ;8681E1|694000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8681E4|20FD86  |8686FD;
                       LDA.W $177C,X                        ;8681E7|BD7C17  |82177C;
                       CMP.W $17CC,X                        ;8681EA|DDCC17  |8217CC;
                       BEQ +                                ;8681ED|F003    |8681F2;
                       JMP.W CODE_JP_868529                 ;8681EF|4C2985  |868529;
 
 
                     + TXA                                  ;8681F2|8A      |      ;
                       CLC                                  ;8681F3|18      |      ;
                       ADC.W #$0050                         ;8681F4|695000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8681F7|20FD86  |8686FD;
                       LDA.W $177C,X                        ;8681FA|BD7C17  |82177C;
                       CMP.W $17DC,X                        ;8681FD|DDDC17  |8217DC;
                       BEQ +                                ;868200|F003    |868205;
                       JMP.W CODE_JP_8685A8                 ;868202|4CA885  |8685A8;
 
 
                     + TXA                                  ;868205|8A      |      ;
                       CLC                                  ;868206|18      |      ;
                       ADC.W #$0060                         ;868207|696000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86820A|20FD86  |8686FD;
                       LDA.W $177C,X                        ;86820D|BD7C17  |82177C;
                       CMP.W $17EC,X                        ;868210|DDEC17  |8217EC;
                       BEQ +                                ;868213|F003    |868218;
                       JMP.W CODE_JP_868614                 ;868215|4C1486  |868614;
 
 
                     + TXA                                  ;868218|8A      |      ;
                       CLC                                  ;868219|18      |      ;
                       ADC.W #$0070                         ;86821A|697000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86821D|20FD86  |8686FD;
                       LDA.W $177C,X                        ;868220|BD7C17  |00177C;
                       CMP.W $17FC,X                        ;868223|DDFC17  |0017FC;
                       BEQ +                                ;868226|F003    |86822B;
                       JMP.W CODE_JP_86866D                 ;868228|4C6D86  |86866D;
 
 
                     + TXA                                  ;86822B|8A      |      ;
                       CLC                                  ;86822C|18      |      ;
                       ADC.W #$0080                         ;86822D|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868230|20FD86  |8686FD;
                       LDA.W $177C,X                        ;868233|BD7C17  |00177C;
                       CMP.W $180C,X                        ;868236|DD0C18  |00180C;
                       BEQ +                                ;868239|F003    |86823E;
                       JMP.W CODE_JP_8686B3                 ;86823B|4CB386  |8686B3;
 
 
                     + TXA                                  ;86823E|8A      |      ;
                       CLC                                  ;86823F|18      |      ;
                       ADC.W #$0090                         ;868240|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868243|20FD86  |8686FD;
                       LDA.W $177C,X                        ;868246|BD7C17  |00177C;
                       CMP.W $181C,X                        ;868249|DD1C18  |00181C;
                       BEQ +                                ;86824C|F003    |868251;
                       JMP.W CODE_JP_8686E3                 ;86824E|4CE386  |8686E3;
 
 
                     + TXA                                  ;868251|8A      |      ;
                       CLC                                  ;868252|18      |      ;
                       ADC.W #$00A0                         ;868253|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868256|20FD86  |8686FD;
                       LDA.W $177C,X                        ;868259|BD7C17  |00177C;
                       CMP.W $182C,X                        ;86825C|DD2C18  |00182C;
                       BEQ +                                ;86825F|F003    |868264;
                       JMP.W CODE_JP_8686E3                 ;868261|4CE386  |8686E3;
 
 
                     + TXA                                  ;868264|8A      |      ;
                       CLC                                  ;868265|18      |      ;
                       ADC.W #$00B0                         ;868266|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868269|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;86826C|4CE386  |8686E3;
 
 
       CODE_JP_86826F:
                       LDA.W $178C,X                        ;86826F|BD8C17  |82178C;
                       BNE +                                ;868272|D003    |868277;
                       JMP.W CODE_JP_86833A                 ;868274|4C3A83  |86833A;
 
                     + CMP.W $179C,X                        ;868277|DD9C17  |82179C;
                       BEQ +                                ;86827A|F003    |86827F;
                       JMP.W CODE_JP_86833A                 ;86827C|4C3A83  |86833A;
 
                     + CMP.W $17AC,X                        ;86827F|DDAC17  |8217AC;
                       BEQ +                                ;868282|F003    |868287;
                       JMP.W CODE_JP_86833A                 ;868284|4C3A83  |86833A;
 
                     + TXA                                  ;868287|8A      |      ;
                       CLC                                  ;868288|18      |      ;
                       ADC.W #$0010                         ;868289|691000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86828C|20FD86  |8686FD;
                       TXA                                  ;86828F|8A      |      ;
                       CLC                                  ;868290|18      |      ;
                       ADC.W #$0020                         ;868291|692000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868294|20FD86  |8686FD;
                       TXA                                  ;868297|8A      |      ;
                       CLC                                  ;868298|18      |      ;
                       ADC.W #$0030                         ;868299|693000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86829C|20FD86  |8686FD;
                       LDA.W $178C,X                        ;86829F|BD8C17  |82178C;
                       CMP.W $17BC,X                        ;8682A2|DDBC17  |8217BC;
                       BEQ +                                ;8682A5|F003    |8682AA;
                       JMP.W CODE_JP_868497                 ;8682A7|4C9784  |868497;
 
                     + TXA                                  ;8682AA|8A      |      ;
                       CLC                                  ;8682AB|18      |      ;
                       ADC.W #$0040                         ;8682AC|694000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8682AF|20FD86  |8686FD;
                       LDA.W $178C,X                        ;8682B2|BD8C17  |00178C;
                       CMP.W $17CC,X                        ;8682B5|DDCC17  |0017CC;
                       BEQ +                                ;8682B8|F003    |8682BD;
                       JMP.W CODE_JP_868529                 ;8682BA|4C2985  |868529;
 
 
                     + TXA                                  ;8682BD|8A      |      ;
                       CLC                                  ;8682BE|18      |      ;
                       ADC.W #$0050                         ;8682BF|695000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8682C2|20FD86  |8686FD;
                       LDA.W $178C,X                        ;8682C5|BD8C17  |00178C;
                       CMP.W $17DC,X                        ;8682C8|DDDC17  |0017DC;
                       BEQ +                                ;8682CB|F003    |8682D0;
                       JMP.W CODE_JP_8685A8                 ;8682CD|4CA885  |8685A8;
 
                     + TXA                                  ;8682D0|8A      |      ;
                       CLC                                  ;8682D1|18      |      ;
                       ADC.W #$0060                         ;8682D2|696000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8682D5|20FD86  |8686FD;
                       LDA.W $178C,X                        ;8682D8|BD8C17  |00178C;
                       CMP.W $17EC,X                        ;8682DB|DDEC17  |0017EC;
                       BEQ +                                ;8682DE|F003    |8682E3;
                       JMP.W CODE_JP_868614                 ;8682E0|4C1486  |868614;
 
 
                     + TXA                                  ;8682E3|8A      |      ;
                       CLC                                  ;8682E4|18      |      ;
                       ADC.W #$0070                         ;8682E5|697000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8682E8|20FD86  |8686FD;
                       LDA.W $178C,X                        ;8682EB|BD8C17  |00178C;
                       CMP.W $17FC,X                        ;8682EE|DDFC17  |0017FC;
                       BEQ +                                ;8682F1|F003    |8682F6;
                       JMP.W CODE_JP_86866D                 ;8682F3|4C6D86  |86866D;
 
 
                     + TXA                                  ;8682F6|8A      |      ;
                       CLC                                  ;8682F7|18      |      ;
                       ADC.W #$0080                         ;8682F8|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8682FB|20FD86  |8686FD;
                       LDA.W $178C,X                        ;8682FE|BD8C17  |00178C;
                       CMP.W $180C,X                        ;868301|DD0C18  |00180C;
                       BEQ +                                ;868304|F003    |868309;
                       JMP.W CODE_JP_8686B3                 ;868306|4CB386  |8686B3;
 
 
                     + TXA                                  ;868309|8A      |      ;
                       CLC                                  ;86830A|18      |      ;
                       ADC.W #$0090                         ;86830B|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86830E|20FD86  |8686FD;
                       LDA.W $178C,X                        ;868311|BD8C17  |00178C;
                       CMP.W $181C,X                        ;868314|DD1C18  |00181C;
                       BEQ +                                ;868317|F003    |86831C;
                       JMP.W CODE_JP_8686E3                 ;868319|4CE386  |8686E3;
 
 
                     + TXA                                  ;86831C|8A      |      ;
                       CLC                                  ;86831D|18      |      ;
                       ADC.W #$00A0                         ;86831E|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868321|20FD86  |8686FD;
                       LDA.W $178C,X                        ;868324|BD8C17  |00178C;
                       CMP.W $182C,X                        ;868327|DD2C18  |00182C;
                       BEQ +                                ;86832A|F003    |86832F;
                       JMP.W CODE_JP_8686E3                 ;86832C|4CE386  |8686E3;
 
 
                     + TXA                                  ;86832F|8A      |      ;
                       CLC                                  ;868330|18      |      ;
                       ADC.W #$00B0                         ;868331|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868334|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;868337|4CE386  |8686E3;
 
 
       CODE_JP_86833A:
                       LDA.W $179C,X                        ;86833A|BD9C17  |82179C;
                       BNE +                                ;86833D|D003    |868342;
                       JMP.W CODE_JP_8683F2                 ;86833F|4CF283  |8683F2;
 
                     + CMP.W $17AC,X                        ;868342|DDAC17  |8217AC;
                       BEQ +                                ;868345|F003    |86834A;
                       JMP.W CODE_JP_8683F2                 ;868347|4CF283  |8683F2;
 
                     + CMP.W $17BC,X                        ;86834A|DDBC17  |8217BC;
                       BEQ +                                ;86834D|F003    |868352;
                       JMP.W CODE_JP_8683F2                 ;86834F|4CF283  |8683F2;
 
                     + TXA                                  ;868352|8A      |      ;
                       CLC                                  ;868353|18      |      ;
                       ADC.W #$0020                         ;868354|692000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868357|20FD86  |8686FD;
                       TXA                                  ;86835A|8A      |      ;
                       CLC                                  ;86835B|18      |      ;
                       ADC.W #$0030                         ;86835C|693000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86835F|20FD86  |8686FD;
                       TXA                                  ;868362|8A      |      ;
                       CLC                                  ;868363|18      |      ;
                       ADC.W #$0040                         ;868364|694000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868367|20FD86  |8686FD;
                       LDA.W $179C,X                        ;86836A|BD9C17  |82179C;
                       CMP.W $17CC,X                        ;86836D|DDCC17  |8217CC;
                       BEQ +                                ;868370|F003    |868375;
                       JMP.W CODE_JP_868529                 ;868372|4C2985  |868529;
 
                     + TXA                                  ;868375|8A      |      ;
                       CLC                                  ;868376|18      |      ;
                       ADC.W #$0050                         ;868377|695000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86837A|20FD86  |8686FD;
                       LDA.W $179C,X                        ;86837D|BD9C17  |82179C;
                       CMP.W $17DC,X                        ;868380|DDDC17  |8217DC;
                       BEQ +                                ;868383|F003    |868388;
                       JMP.W CODE_JP_8685A8                 ;868385|4CA885  |8685A8;
 
                     + TXA                                  ;868388|8A      |      ;
                       CLC                                  ;868389|18      |      ;
                       ADC.W #$0060                         ;86838A|696000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86838D|20FD86  |8686FD;
                       LDA.W $179C,X                        ;868390|BD9C17  |82179C;
                       CMP.W $17EC,X                        ;868393|DDEC17  |8217EC;
                       BEQ +                                ;868396|F003    |86839B;
                       JMP.W CODE_JP_868614                 ;868398|4C1486  |868614;
 
 
                     + TXA                                  ;86839B|8A      |      ;
                       CLC                                  ;86839C|18      |      ;
                       ADC.W #$0070                         ;86839D|697000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8683A0|20FD86  |8686FD;
                       LDA.W $179C,X                        ;8683A3|BD9C17  |82179C;
                       CMP.W $17FC,X                        ;8683A6|DDFC17  |8217FC;
                       BEQ +                                ;8683A9|F003    |8683AE;
                       JMP.W CODE_JP_86866D                 ;8683AB|4C6D86  |86866D;
 
 
                     + TXA                                  ;8683AE|8A      |      ;
                       CLC                                  ;8683AF|18      |      ;
                       ADC.W #$0080                         ;8683B0|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8683B3|20FD86  |8686FD;
                       LDA.W $179C,X                        ;8683B6|BD9C17  |82179C;
                       CMP.W $180C,X                        ;8683B9|DD0C18  |82180C;
                       BEQ +                                ;8683BC|F003    |8683C1;
                       JMP.W CODE_JP_8686B3                 ;8683BE|4CB386  |8686B3;
 
 
                     + TXA                                  ;8683C1|8A      |      ;
                       CLC                                  ;8683C2|18      |      ;
                       ADC.W #$0090                         ;8683C3|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8683C6|20FD86  |8686FD;
                       LDA.W $179C,X                        ;8683C9|BD9C17  |82179C;
                       CMP.W $181C,X                        ;8683CC|DD1C18  |82181C;
                       BEQ +                                ;8683CF|F003    |8683D4;
                       JMP.W CODE_JP_8686E3                 ;8683D1|4CE386  |8686E3;
 
 
                     + TXA                                  ;8683D4|8A      |      ;
                       CLC                                  ;8683D5|18      |      ;
                       ADC.W #$00A0                         ;8683D6|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8683D9|20FD86  |8686FD;
                       LDA.W $179C,X                        ;8683DC|BD9C17  |82179C;
                       CMP.W $182C,X                        ;8683DF|DD2C18  |82182C;
                       BEQ +                                ;8683E2|F003    |8683E7;
                       JMP.W CODE_JP_8686E3                 ;8683E4|4CE386  |8686E3;
 
 
                     + TXA                                  ;8683E7|8A      |      ;
                       CLC                                  ;8683E8|18      |      ;
                       ADC.W #$00B0                         ;8683E9|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8683EC|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;8683EF|4CE386  |8686E3;
 
 
       CODE_JP_8683F2:
                       LDA.W $17AC,X                        ;8683F2|BDAC17  |8217AC;
                       BNE +                                ;8683F5|D003    |8683FA;
                       JMP.W CODE_JP_868497                 ;8683F7|4C9784  |868497;
 
                     + CMP.W $17BC,X                        ;8683FA|DDBC17  |8217BC;
                       BEQ +                                ;8683FD|F003    |868402;
                       JMP.W CODE_JP_868497                 ;8683FF|4C9784  |868497;
 
                     + CMP.W $17CC,X                        ;868402|DDCC17  |8217CC;
                       BEQ +                                ;868405|F003    |86840A;
                       JMP.W CODE_JP_868497                 ;868407|4C9784  |868497;
 
                     + TXA                                  ;86840A|8A      |      ;
                       CLC                                  ;86840B|18      |      ;
                       ADC.W #$0030                         ;86840C|693000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86840F|20FD86  |8686FD;
                       TXA                                  ;868412|8A      |      ;
                       CLC                                  ;868413|18      |      ;
                       ADC.W #$0040                         ;868414|694000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868417|20FD86  |8686FD;
                       TXA                                  ;86841A|8A      |      ;
                       CLC                                  ;86841B|18      |      ;
                       ADC.W #$0050                         ;86841C|695000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86841F|20FD86  |8686FD;
                       LDA.W $17AC,X                        ;868422|BDAC17  |8217AC;
                       CMP.W $17DC,X                        ;868425|DDDC17  |8217DC;
                       BEQ +                                ;868428|F003    |86842D;
                       JMP.W CODE_JP_8685A8                 ;86842A|4CA885  |8685A8;
 
                     + TXA                                  ;86842D|8A      |      ;
                       CLC                                  ;86842E|18      |      ;
                       ADC.W #$0060                         ;86842F|696000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868432|20FD86  |8686FD;
                       LDA.W $17AC,X                        ;868435|BDAC17  |8217AC;
                       CMP.W $17EC,X                        ;868438|DDEC17  |8217EC;
                       BEQ +                                ;86843B|F003    |868440;
                       JMP.W CODE_JP_868614                 ;86843D|4C1486  |868614;
 
                     + TXA                                  ;868440|8A      |      ;
                       CLC                                  ;868441|18      |      ;
                       ADC.W #$0070                         ;868442|697000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868445|20FD86  |8686FD;
                       LDA.W $17AC,X                        ;868448|BDAC17  |0017AC;
                       CMP.W $17FC,X                        ;86844B|DDFC17  |0017FC;
                       BEQ +                                ;86844E|F003    |868453;
                       JMP.W CODE_JP_86866D                 ;868450|4C6D86  |86866D;
 
                     + TXA                                  ;868453|8A      |      ;
                       CLC                                  ;868454|18      |      ;
                       ADC.W #$0080                         ;868455|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868458|20FD86  |8686FD;
                       LDA.W $17AC,X                        ;86845B|BDAC17  |0017AC;
                       CMP.W $180C,X                        ;86845E|DD0C18  |00180C;
                       BEQ +                                ;868461|F003    |868466;
                       JMP.W CODE_JP_8686B3                 ;868463|4CB386  |8686B3;
 
 
                     + TXA                                  ;868466|8A      |      ;
                       CLC                                  ;868467|18      |      ;
                       ADC.W #$0090                         ;868468|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86846B|20FD86  |8686FD;
                       LDA.W $17AC,X                        ;86846E|BDAC17  |0017AC;
                       CMP.W $181C,X                        ;868471|DD1C18  |00181C;
                       BEQ +                                ;868474|F003    |868479;
                       JMP.W CODE_JP_8686E3                 ;868476|4CE386  |8686E3;
 
 
                     + TXA                                  ;868479|8A      |      ;
                       CLC                                  ;86847A|18      |      ;
                       ADC.W #$00A0                         ;86847B|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86847E|20FD86  |8686FD;
                       LDA.W $17AC,X                        ;868481|BDAC17  |0017AC;
                       CMP.W $182C,X                        ;868484|DD2C18  |00182C;
                       BEQ +                                ;868487|F003    |86848C;
                       JMP.W CODE_JP_8686E3                 ;868489|4CE386  |8686E3;
 
 
                     + TXA                                  ;86848C|8A      |      ;
                       CLC                                  ;86848D|18      |      ;
                       ADC.W #$00B0                         ;86848E|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868491|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;868494|4CE386  |8686E3;
 
 
       CODE_JP_868497:
                       LDA.W $17BC,X                        ;868497|BDBC17  |8217BC;
                       BNE +                                ;86849A|D003    |86849F;
                       JMP.W CODE_JP_868529                 ;86849C|4C2985  |868529;
 
                     + CMP.W $17CC,X                        ;86849F|DDCC17  |8217CC;
                       BEQ +                                ;8684A2|F003    |8684A7;
                       JMP.W CODE_JP_868529                 ;8684A4|4C2985  |868529;
 
                     + CMP.W $17DC,X                        ;8684A7|DDDC17  |8217DC;
                       BEQ +                                ;8684AA|F003    |8684AF;
                       JMP.W CODE_JP_868529                 ;8684AC|4C2985  |868529;
 
                     + TXA                                  ;8684AF|8A      |      ;
                       CLC                                  ;8684B0|18      |      ;
                       ADC.W #$0040                         ;8684B1|694000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8684B4|20FD86  |8686FD;
                       TXA                                  ;8684B7|8A      |      ;
                       CLC                                  ;8684B8|18      |      ;
                       ADC.W #$0050                         ;8684B9|695000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8684BC|20FD86  |8686FD;
                       TXA                                  ;8684BF|8A      |      ;
                       CLC                                  ;8684C0|18      |      ;
                       ADC.W #$0060                         ;8684C1|696000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8684C4|20FD86  |8686FD;
                       LDA.W $17BC,X                        ;8684C7|BDBC17  |8217BC;
                       CMP.W $17EC,X                        ;8684CA|DDEC17  |8217EC;
                       BEQ +                                ;8684CD|F003    |8684D2;
                       JMP.W CODE_JP_868614                 ;8684CF|4C1486  |868614;
 
                     + TXA                                  ;8684D2|8A      |      ;
                       CLC                                  ;8684D3|18      |      ;
                       ADC.W #$0070                         ;8684D4|697000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8684D7|20FD86  |8686FD;
                       LDA.W $17BC,X                        ;8684DA|BDBC17  |8217BC;
                       CMP.W $17FC,X                        ;8684DD|DDFC17  |8217FC;
                       BEQ +                                ;8684E0|F003    |8684E5;
                       JMP.W CODE_JP_86866D                 ;8684E2|4C6D86  |86866D;
 
                     + TXA                                  ;8684E5|8A      |      ;
                       CLC                                  ;8684E6|18      |      ;
                       ADC.W #$0080                         ;8684E7|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8684EA|20FD86  |8686FD;
                       LDA.W $17BC,X                        ;8684ED|BDBC17  |8217BC;
                       CMP.W $180C,X                        ;8684F0|DD0C18  |82180C;
                       BEQ +                                ;8684F3|F003    |8684F8;
                       JMP.W CODE_JP_8686B3                 ;8684F5|4CB386  |8686B3;
 
                     + TXA                                  ;8684F8|8A      |      ;
                       CLC                                  ;8684F9|18      |      ;
                       ADC.W #$0090                         ;8684FA|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8684FD|20FD86  |8686FD;
                       LDA.W $17BC,X                        ;868500|BDBC17  |8217BC;
                       CMP.W $181C,X                        ;868503|DD1C18  |82181C;
                       BEQ +                                ;868506|F003    |86850B;
                       JMP.W CODE_JP_8686E3                 ;868508|4CE386  |8686E3;
 
 
                     + TXA                                  ;86850B|8A      |      ;
                       CLC                                  ;86850C|18      |      ;
                       ADC.W #$00A0                         ;86850D|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868510|20FD86  |8686FD;
                       LDA.W $17BC,X                        ;868513|BDBC17  |8217BC;
                       CMP.W $182C,X                        ;868516|DD2C18  |82182C;
                       BEQ +                                ;868519|F003    |86851E;
                       JMP.W CODE_JP_8686E3                 ;86851B|4CE386  |8686E3;
 
 
                     + TXA                                  ;86851E|8A      |      ;
                       CLC                                  ;86851F|18      |      ;
                       ADC.W #$00B0                         ;868520|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868523|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;868526|4CE386  |8686E3;
 
 
       CODE_JP_868529:
                       LDA.W $17CC,X                        ;868529|BDCC17  |8217CC;
                       BNE +                                ;86852C|D003    |868531;
                       JMP.W CODE_JP_8685A8                 ;86852E|4CA885  |8685A8;
 
                     + CMP.W $17DC,X                        ;868531|DDDC17  |8217DC;
                       BEQ +                                ;868534|F003    |868539;
                       JMP.W CODE_JP_8685A8                 ;868536|4CA885  |8685A8;
 
                     + CMP.W $17EC,X                        ;868539|DDEC17  |8217EC;
                       BEQ +                                ;86853C|F003    |868541;
                       JMP.W CODE_JP_8685A8                 ;86853E|4CA885  |8685A8;
 
                     + TXA                                  ;868541|8A      |      ;
                       CLC                                  ;868542|18      |      ;
                       ADC.W #$0050                         ;868543|695000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868546|20FD86  |8686FD;
                       TXA                                  ;868549|8A      |      ;
                       CLC                                  ;86854A|18      |      ;
                       ADC.W #$0060                         ;86854B|696000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86854E|20FD86  |8686FD;
                       TXA                                  ;868551|8A      |      ;
                       CLC                                  ;868552|18      |      ;
                       ADC.W #$0070                         ;868553|697000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868556|20FD86  |8686FD;
                       LDA.W $17CC,X                        ;868559|BDCC17  |8217CC;
                       CMP.W $17FC,X                        ;86855C|DDFC17  |8217FC;
                       BEQ +                                ;86855F|F003    |868564;
                       JMP.W CODE_JP_86866D                 ;868561|4C6D86  |86866D;
 
                     + TXA                                  ;868564|8A      |      ;
                       CLC                                  ;868565|18      |      ;
                       ADC.W #$0080                         ;868566|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868569|20FD86  |8686FD;
                       LDA.W $17CC,X                        ;86856C|BDCC17  |8217CC;
                       CMP.W $180C,X                        ;86856F|DD0C18  |82180C;
                       BEQ +                                ;868572|F003    |868577;
                       JMP.W CODE_JP_8686B3                 ;868574|4CB386  |8686B3;
 
                     + TXA                                  ;868577|8A      |      ;
                       CLC                                  ;868578|18      |      ;
                       ADC.W #$0090                         ;868579|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86857C|20FD86  |8686FD;
                       LDA.W $17CC,X                        ;86857F|BDCC17  |0017CC;
                       CMP.W $181C,X                        ;868582|DD1C18  |00181C;
                       BEQ +                                ;868585|F003    |86858A;
                       JMP.W CODE_JP_8686E3                 ;868587|4CE386  |8686E3;
 
                     + TXA                                  ;86858A|8A      |      ;
                       CLC                                  ;86858B|18      |      ;
                       ADC.W #$00A0                         ;86858C|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86858F|20FD86  |8686FD;
                       LDA.W $17CC,X                        ;868592|BDCC17  |0017CC;
                       CMP.W $182C,X                        ;868595|DD2C18  |00182C;
                       BEQ +                                ;868598|F003    |86859D;
                       JMP.W CODE_JP_8686E3                 ;86859A|4CE386  |8686E3;
 
 
                     + TXA                                  ;86859D|8A      |      ;
                       CLC                                  ;86859E|18      |      ;
                       ADC.W #$00B0                         ;86859F|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8685A2|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;8685A5|4CE386  |8686E3;
 
 
       CODE_JP_8685A8:
                       LDA.W $17DC,X                        ;8685A8|BDDC17  |8217DC;
                       BNE +                                ;8685AB|D003    |8685B0;
                       JMP.W CODE_JP_868614                 ;8685AD|4C1486  |868614;
 
                     + CMP.W $17EC,X                        ;8685B0|DDEC17  |8217EC;
                       BEQ +                                ;8685B3|F003    |8685B8;
                       JMP.W CODE_JP_868614                 ;8685B5|4C1486  |868614;
 
                     + CMP.W $17FC,X                        ;8685B8|DDFC17  |8217FC;
                       BEQ +                                ;8685BB|F003    |8685C0;
                       JMP.W CODE_JP_868614                 ;8685BD|4C1486  |868614;
 
                     + TXA                                  ;8685C0|8A      |      ;
                       CLC                                  ;8685C1|18      |      ;
                       ADC.W #$0060                         ;8685C2|696000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8685C5|20FD86  |8686FD;
                       TXA                                  ;8685C8|8A      |      ;
                       CLC                                  ;8685C9|18      |      ;
                       ADC.W #$0070                         ;8685CA|697000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8685CD|20FD86  |8686FD;
                       TXA                                  ;8685D0|8A      |      ;
                       CLC                                  ;8685D1|18      |      ;
                       ADC.W #$0080                         ;8685D2|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8685D5|20FD86  |8686FD;
                       LDA.W $17DC,X                        ;8685D8|BDDC17  |8217DC;
                       CMP.W $180C,X                        ;8685DB|DD0C18  |82180C;
                       BEQ +                                ;8685DE|F003    |8685E3;
                       JMP.W CODE_JP_8686B3                 ;8685E0|4CB386  |8686B3;
 
                     + TXA                                  ;8685E3|8A      |      ;
                       CLC                                  ;8685E4|18      |      ;
                       ADC.W #$0090                         ;8685E5|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8685E8|20FD86  |8686FD;
                       LDA.W $17DC,X                        ;8685EB|BDDC17  |8217DC;
                       CMP.W $181C,X                        ;8685EE|DD1C18  |82181C;
                       BEQ +                                ;8685F1|F003    |8685F6;
                       JMP.W CODE_JP_8686E3                 ;8685F3|4CE386  |8686E3;
 
                     + TXA                                  ;8685F6|8A      |      ;
                       CLC                                  ;8685F7|18      |      ;
                       ADC.W #$00A0                         ;8685F8|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8685FB|20FD86  |8686FD;
                       LDA.W $17DC,X                        ;8685FE|BDDC17  |8217DC;
                       CMP.W $182C,X                        ;868601|DD2C18  |82182C;
                       BEQ +                                ;868604|F003    |868609;
                       JMP.W CODE_JP_8686E3                 ;868606|4CE386  |8686E3;
 
                     + TXA                                  ;868609|8A      |      ;
                       CLC                                  ;86860A|18      |      ;
                       ADC.W #$00B0                         ;86860B|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86860E|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;868611|4CE386  |8686E3;
 
 
       CODE_JP_868614:
                       LDA.W $17EC,X                        ;868614|BDEC17  |8217EC;
                       BNE +                                ;868617|D003    |86861C;
                       JMP.W CODE_JP_86866D                 ;868619|4C6D86  |86866D;
 
                     + CMP.W $17FC,X                        ;86861C|DDFC17  |8217FC;
                       BEQ +                                ;86861F|F003    |868624;
                       JMP.W CODE_JP_86866D                 ;868621|4C6D86  |86866D;
 
                     + CMP.W $180C,X                        ;868624|DD0C18  |82180C;
                       BEQ +                                ;868627|F003    |86862C;
                       JMP.W CODE_JP_86866D                 ;868629|4C6D86  |86866D;
 
                     + TXA                                  ;86862C|8A      |      ;
                       CLC                                  ;86862D|18      |      ;
                       ADC.W #$0070                         ;86862E|697000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868631|20FD86  |8686FD;
                       TXA                                  ;868634|8A      |      ;
                       CLC                                  ;868635|18      |      ;
                       ADC.W #$0080                         ;868636|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868639|20FD86  |8686FD;
                       TXA                                  ;86863C|8A      |      ;
                       CLC                                  ;86863D|18      |      ;
                       ADC.W #$0090                         ;86863E|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868641|20FD86  |8686FD;
                       LDA.W $17EC,X                        ;868644|BDEC17  |8217EC;
                       CMP.W $181C,X                        ;868647|DD1C18  |82181C;
                       BEQ +                                ;86864A|F003    |86864F;
                       JMP.W CODE_JP_8686E3                 ;86864C|4CE386  |8686E3;
 
                     + TXA                                  ;86864F|8A      |      ;
                       CLC                                  ;868650|18      |      ;
                       ADC.W #$00A0                         ;868651|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868654|20FD86  |8686FD;
                       LDA.W $17EC,X                        ;868657|BDEC17  |8217EC;
                       CMP.W $182C,X                        ;86865A|DD2C18  |82182C;
                       BEQ +                                ;86865D|F003    |868662;
                       JMP.W CODE_JP_8686E3                 ;86865F|4CE386  |8686E3;
 
                     + TXA                                  ;868662|8A      |      ;
                       CLC                                  ;868663|18      |      ;
                       ADC.W #$00B0                         ;868664|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868667|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;86866A|4CE386  |8686E3;
 
       CODE_JP_86866D:
                       LDA.W $17FC,X                        ;86866D|BDFC17  |8217FC;
                       BNE +                                ;868670|D003    |868675;
                       JMP.W CODE_JP_8686B3                 ;868672|4CB386  |8686B3;
 
                     + CMP.W $180C,X                        ;868675|DD0C18  |82180C;
                       BEQ +                                ;868678|F003    |86867D;
                       JMP.W CODE_JP_8686B3                 ;86867A|4CB386  |8686B3;
 
                     + CMP.W $181C,X                        ;86867D|DD1C18  |82181C;
                       BEQ +                                ;868680|F003    |868685;
                       JMP.W CODE_JP_8686B3                 ;868682|4CB386  |8686B3;
 
                     + TXA                                  ;868685|8A      |      ;
                       CLC                                  ;868686|18      |      ;
                       ADC.W #$0080                         ;868687|698000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86868A|20FD86  |8686FD;
                       TXA                                  ;86868D|8A      |      ;
                       CLC                                  ;86868E|18      |      ;
                       ADC.W #$0090                         ;86868F|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;868692|20FD86  |8686FD;
                       TXA                                  ;868695|8A      |      ;
                       CLC                                  ;868696|18      |      ;
                       ADC.W #$00A0                         ;868697|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;86869A|20FD86  |8686FD;
                       LDA.W $17FC,X                        ;86869D|BDFC17  |8217FC;
                       CMP.W $182C,X                        ;8686A0|DD2C18  |82182C;
                       BEQ +                                ;8686A3|F003    |8686A8;
                       JMP.W CODE_JP_8686E3                 ;8686A5|4CE386  |8686E3;
 
                     + TXA                                  ;8686A8|8A      |      ;
                       CLC                                  ;8686A9|18      |      ;
                       ADC.W #$00B0                         ;8686AA|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8686AD|20FD86  |8686FD;
                       JMP.W CODE_JP_8686E3                 ;8686B0|4CE386  |8686E3;
 
       CODE_JP_8686B3:
                       LDA.W $180C,X                        ;8686B3|BD0C18  |82180C;
                       BNE +                                ;8686B6|D003    |8686BB;
                       JMP.W CODE_JP_8686E3                 ;8686B8|4CE386  |8686E3;
 
                     + CMP.W $181C,X                        ;8686BB|DD1C18  |82181C;
                       BEQ +                                ;8686BE|F003    |8686C3;
                       JMP.W CODE_JP_8686E3                 ;8686C0|4CE386  |8686E3;
 
                     + CMP.W $182C,X                        ;8686C3|DD2C18  |82182C;
                       BEQ +                                ;8686C6|F003    |8686CB;
                       JMP.W CODE_JP_8686E3                 ;8686C8|4CE386  |8686E3;
 
                     + TXA                                  ;8686CB|8A      |      ;
                       CLC                                  ;8686CC|18      |      ;
                       ADC.W #$0090                         ;8686CD|699000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8686D0|20FD86  |8686FD;
                       TXA                                  ;8686D3|8A      |      ;
                       CLC                                  ;8686D4|18      |      ;
                       ADC.W #$00A0                         ;8686D5|69A000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8686D8|20FD86  |8686FD;
                       TXA                                  ;8686DB|8A      |      ;
                       CLC                                  ;8686DC|18      |      ;
                       ADC.W #$00B0                         ;8686DD|69B000  |      ;
                       JSR.W CODE_FN_8686FD                 ;8686E0|20FD86  |8686FD;
 
       CODE_JP_8686E3:
                       LDA.B $00                            ;8686E3|A500    |000000;
                       BEQ +                                ;8686E5|F00B    |8686F2;
                       LDA.L $7E66E2                        ;8686E7|AFE2667E|7E66E2;
                       BNE +                                ;8686EB|D005    |8686F2;
                       INC A                                ;8686ED|1A      |      ;
                       STA.L $7E66E2                        ;8686EE|8FE2667E|7E66E2;
 
                     + DEC.W $03FC                          ;8686F2|CEFC03  |8203FC;
                       BEQ +                                ;8686F5|F005    |8686FC;
                       INX                                  ;8686F7|E8      |      ;
                       INX                                  ;8686F8|E8      |      ;
                       JMP.W CODE_JP_86818F                 ;8686F9|4C8F81  |86818F;
 
                     + RTL                                  ;8686FC|6B      |      ;
 
       CODE_FN_8686FD:
                       TAY                                  ;8686FD|A8      |      ;
                       LDA.W $0D7C,Y                        ;8686FE|B97C0D  |820D7C;
                       BIT.W #$0010                         ;868701|891000  |      ;
                       BNE +                                ;868704|D03F    |868745;
                       LDA.W Board,Y                        ;868706|B97C0F  |820F7C;
                       AND.W #$7FFF                         ;868709|29FF7F  |      ;
                       STA.W Board,Y                        ;86870C|997C0F  |820F7C;
                       AND.W #$00FF                         ;86870F|29FF00  |      ;
                       CMP.W #$0007                         ;868712|C90700  |      ;
                       BNE ++                               ;868715|D003    |86871A;
                       INC.W $03CE                          ;868717|EECE03  |8203CE;
 
                    ++ LDA.W $0D7C,Y                        ;86871A|B97C0D  |820D7C;
                       BIT.W #$0200                         ;86871D|890002  |      ;
                       BEQ ++                               ;868720|F00D    |86872F;
                       ORA.W #$0410                         ;868722|091004  |      ;
                       STA.W $0D7C,Y                        ;868725|997C0D  |820D7C;
                       LDA.W #$0001                         ;868728|A90100  |      ;
                       STA.B $00                            ;86872B|8500    |000000;
                       BRA +++                              ;86872D|8006    |868735;
 
                    ++ ORA.W #$0010                         ;86872F|091000  |      ;
                       STA.W $0D7C,Y                        ;868732|997C0D  |820D7C;
 
                   +++ LDA.W #$0001                         ;868735|A90100  |      ;
                       STA.L $7E66E0                        ;868738|8FE0667E|7E66E0;
                       INC.W $03CA                          ;86873C|EECA03  |8203CA;
                       LDA.W #$0000                         ;86873F|A90000  |      ;
                       STA.W $117C,Y                        ;868742|997C11  |82117C;
 
                     + RTS                                  ;868745|60      |      ;
 
       CODE_FL_868746:
                       REP #$30                             ;868746|C230    |      ;
                       LDA.W #$000C                         ;868748|A90C00  |      ;
                       STA.W $03FC                          ;86874B|8DFC03  |8203FC;
                       LDA.W $0364                          ;86874E|AD6403  |820364;
                       SEC                                  ;868751|38      |      ;
                       SBC.W #$0010                         ;868752|E91000  |      ;
                       TAX                                  ;868755|AA      |      ;
                       LDY.W #$0001                         ;868756|A00100  |      ;
 
       CODE_JP_868759:
                       LDA.W $0D7C,X                        ;868759|BD7C0D  |820D7C;
                       BEQ +                                ;86875C|F00B    |868769;
                       BIT.W #$0010                         ;86875E|891000  |      ;
                       BEQ +                                ;868761|F006    |868769;
                       TYA                                  ;868763|98      |      ;
                       STA.L $7E7AF6,X                      ;868764|9FF67A7E|7E7AF6;
                       INY                                  ;868768|C8      |      ;
 
                     + LDA.W $0D7E,X                        ;868769|BD7E0D  |820D7E;
                       BEQ +                                ;86876C|F00B    |868779;
                       BIT.W #$0010                         ;86876E|891000  |      ;
                       BEQ +                                ;868771|F006    |868779;
                       TYA                                  ;868773|98      |      ;
                       STA.L $7E7AF8,X                      ;868774|9FF87A7E|7E7AF8;
                       INY                                  ;868778|C8      |      ;
 
                     + LDA.W $0D80,X                        ;868779|BD800D  |820D80;
                       BEQ +                                ;86877C|F00B    |868789;
                       BIT.W #$0010                         ;86877E|891000  |      ;
                       BEQ +                                ;868781|F006    |868789;
                       TYA                                  ;868783|98      |      ;
                       STA.L $7E7AFA,X                      ;868784|9FFA7A7E|7E7AFA;
                       INY                                  ;868788|C8      |      ;
 
                     + LDA.W $0D82,X                        ;868789|BD820D  |820D82;
                       BEQ +                                ;86878C|F00B    |868799;
                       BIT.W #$0010                         ;86878E|891000  |      ;
                       BEQ +                                ;868791|F006    |868799;
                       TYA                                  ;868793|98      |      ;
                       STA.L $7E7AFC,X                      ;868794|9FFC7A7E|7E7AFC;
                       INY                                  ;868798|C8      |      ;
 
                     + LDA.W $0D84,X                        ;868799|BD840D  |820D84;
                       BEQ +                                ;86879C|F00B    |8687A9;
                       BIT.W #$0010                         ;86879E|891000  |      ;
                       BEQ +                                ;8687A1|F006    |8687A9;
                       TYA                                  ;8687A3|98      |      ;
                       STA.L $7E7AFE,X                      ;8687A4|9FFE7A7E|7E7AFE;
                       INY                                  ;8687A8|C8      |      ;
 
                     + LDA.W $0D86,X                        ;8687A9|BD860D  |820D86;
                       BEQ +                                ;8687AC|F00B    |8687B9;
                       BIT.W #$0010                         ;8687AE|891000  |      ;
                       BEQ +                                ;8687B1|F006    |8687B9;
                       TYA                                  ;8687B3|98      |      ;
                       STA.L $7E7B00,X                      ;8687B4|9F007B7E|7E7B00;
                       INY                                  ;8687B8|C8      |      ;
 
                     + DEC.W $03FC                          ;8687B9|CEFC03  |8203FC;
                       BEQ +                                ;8687BC|F009    |8687C7;
                       TXA                                  ;8687BE|8A      |      ;
                       CLC                                  ;8687BF|18      |      ;
                       ADC.W #$0010                         ;8687C0|691000  |      ;
                       TAX                                  ;8687C3|AA      |      ;
                       JMP.W CODE_JP_868759                 ;8687C4|4C5987  |868759;
 
                     + RTL                                  ;8687C7|6B      |      ;
 
       CODE_FL_8687C8:
                       REP #$30                             ;8687C8|C230    |      ;
                       LDA.W $0364                          ;8687CA|AD6403  |820364;
                       SEC                                  ;8687CD|38      |      ;
                       SBC.W #$0010                         ;8687CE|E91000  |      ;
                       TAX                                  ;8687D1|AA      |      ;
                       LDA.L $7E66CC                        ;8687D2|AFCC667E|7E66CC;
                       BEQ +                                ;8687D6|F00B    |8687E3;
                       LDA.W Board,X                        ;8687D8|BD7C0F  |820F7C;
                       AND.W #$00FF                         ;8687DB|29FF00  |      ;
                       CMP.W #$0006                         ;8687DE|C90600  |      ;
                       BEQ ++                               ;8687E1|F012    |8687F5;
 
                     + LDA.W $0D7C,X                        ;8687E3|BD7C0D  |820D7C;
                       BIT.W #$0060                         ;8687E6|896000  |      ;
                       BNE ++                               ;8687E9|D00A    |8687F5;
                       LDA.W Board,X                        ;8687EB|BD7C0F  |820F7C;
                       BEQ +                                ;8687EE|F00D    |8687FD;
                       BIT.W #$0D00                         ;8687F0|89000D  |      ;
                       BEQ +++                              ;8687F3|F005    |8687FA;
 
                    ++ LDA.W #$0000                         ;8687F5|A90000  |      ;
                       BRA +                                ;8687F8|8003    |8687FD;
 
                   +++ AND.W #$40FF                         ;8687FA|29FF40  |      ;
 
                     + STA.W $177C,X                        ;8687FD|9D7C17  |82177C;
                       LDA.L $7E66CC                        ;868800|AFCC667E|7E66CC;
                       BEQ +                                ;868804|F00B    |868811;
                       LDA.W $0F7E,X                        ;868806|BD7E0F  |820F7E;
                       AND.W #$00FF                         ;868809|29FF00  |      ;
                       CMP.W #$0006                         ;86880C|C90600  |      ;
                       BEQ ++                               ;86880F|F012    |868823;
 
                     + LDA.W $0D7E,X                        ;868811|BD7E0D  |820D7E;
                       BIT.W #$0060                         ;868814|896000  |      ;
                       BNE ++                               ;868817|D00A    |868823;
                       LDA.W $0F7E,X                        ;868819|BD7E0F  |820F7E;
                       BEQ +                                ;86881C|F00D    |86882B;
                       BIT.W #$0D00                         ;86881E|89000D  |      ;
                       BEQ +++                              ;868821|F005    |868828;
 
                    ++ LDA.W #$0000                         ;868823|A90000  |      ;
                       BRA +                                ;868826|8003    |86882B;
 
                   +++ AND.W #$40FF                         ;868828|29FF40  |      ;
 
                     + STA.W $177E,X                        ;86882B|9D7E17  |82177E;
                       LDA.L $7E66CC                        ;86882E|AFCC667E|7E66CC;
                       BEQ +                                ;868832|F00B    |86883F;
                       LDA.W $0F80,X                        ;868834|BD800F  |820F80;
                       AND.W #$00FF                         ;868837|29FF00  |      ;
                       CMP.W #$0006                         ;86883A|C90600  |      ;
                       BEQ ++                               ;86883D|F012    |868851;
 
                     + LDA.W $0D80,X                        ;86883F|BD800D  |820D80;
                       BIT.W #$0060                         ;868842|896000  |      ;
                       BNE ++                               ;868845|D00A    |868851;
                       LDA.W $0F80,X                        ;868847|BD800F  |820F80;
                       BEQ +                                ;86884A|F00D    |868859;
                       BIT.W #$0D00                         ;86884C|89000D  |      ;
                       BEQ +++                              ;86884F|F005    |868856;
 
                    ++ LDA.W #$0000                         ;868851|A90000  |      ;
                       BRA +                                ;868854|8003    |868859;
 
                   +++ AND.W #$40FF                         ;868856|29FF40  |      ;
 
                     + STA.W $1780,X                        ;868859|9D8017  |821780;
                       LDA.L $7E66CC                        ;86885C|AFCC667E|7E66CC;
                       BEQ +                                ;868860|F00B    |86886D;
                       LDA.W $0F82,X                        ;868862|BD820F  |820F82;
                       AND.W #$00FF                         ;868865|29FF00  |      ;
                       CMP.W #$0006                         ;868868|C90600  |      ;
                       BEQ ++                               ;86886B|F012    |86887F;
 
                     + LDA.W $0D82,X                        ;86886D|BD820D  |820D82;
                       BIT.W #$0060                         ;868870|896000  |      ;
                       BNE ++                               ;868873|D00A    |86887F;
                       LDA.W $0F82,X                        ;868875|BD820F  |820F82;
                       BEQ +                                ;868878|F00D    |868887;
                       BIT.W #$0D00                         ;86887A|89000D  |      ;
                       BEQ +++                              ;86887D|F005    |868884;
 
                    ++ LDA.W #$0000                         ;86887F|A90000  |      ;
                       BRA +                                ;868882|8003    |868887;
 
                   +++ AND.W #$40FF                         ;868884|29FF40  |      ;
 
                     + STA.W $1782,X                        ;868887|9D8217  |821782;
                       LDA.L $7E66CC                        ;86888A|AFCC667E|7E66CC;
                       BEQ +                                ;86888E|F00B    |86889B;
                       LDA.W $0F84,X                        ;868890|BD840F  |820F84;
                       AND.W #$00FF                         ;868893|29FF00  |      ;
                       CMP.W #$0006                         ;868896|C90600  |      ;
                       BEQ ++                               ;868899|F012    |8688AD;
 
                     + LDA.W $0D84,X                        ;86889B|BD840D  |820D84;
                       BIT.W #$0060                         ;86889E|896000  |      ;
                       BNE ++                               ;8688A1|D00A    |8688AD;
                       LDA.W $0F84,X                        ;8688A3|BD840F  |820F84;
                       BEQ +                                ;8688A6|F00D    |8688B5;
                       BIT.W #$0D00                         ;8688A8|89000D  |      ;
                       BEQ +++                              ;8688AB|F005    |8688B2;
 
                    ++ LDA.W #$0000                         ;8688AD|A90000  |      ;
                       BRA +                                ;8688B0|8003    |8688B5;
 
                   +++ AND.W #$40FF                         ;8688B2|29FF40  |      ;
 
                     + STA.W $1784,X                        ;8688B5|9D8417  |821784;
                       LDA.L $7E66CC                        ;8688B8|AFCC667E|7E66CC;
                       BEQ +                                ;8688BC|F00B    |8688C9;
                       LDA.W $0F86,X                        ;8688BE|BD860F  |820F86;
                       AND.W #$00FF                         ;8688C1|29FF00  |      ;
                       CMP.W #$0006                         ;8688C4|C90600  |      ;
                       BEQ ++                               ;8688C7|F012    |8688DB;
 
                     + LDA.W $0D86,X                        ;8688C9|BD860D  |820D86;
                       BIT.W #$0060                         ;8688CC|896000  |      ;
                       BNE ++                               ;8688CF|D00A    |8688DB;
                       LDA.W $0F86,X                        ;8688D1|BD860F  |820F86;
                       BEQ +                                ;8688D4|F00D    |8688E3;
                       BIT.W #$0D00                         ;8688D6|89000D  |      ;
                       BEQ +++                              ;8688D9|F005    |8688E0;
 
                    ++ LDA.W #$0000                         ;8688DB|A90000  |      ;
                       BRA +                                ;8688DE|8003    |8688E3;
 
                   +++ AND.W #$40FF                         ;8688E0|29FF40  |      ;
 
                     + STA.W $1786,X                        ;8688E3|9D8617  |821786;
                       LDA.L $7E66CC                        ;8688E6|AFCC667E|7E66CC;
                       BEQ +                                ;8688EA|F00B    |8688F7;
                       LDA.W $0F8C,X                        ;8688EC|BD8C0F  |820F8C;
                       AND.W #$00FF                         ;8688EF|29FF00  |      ;
                       CMP.W #$0006                         ;8688F2|C90600  |      ;
                       BEQ ++                               ;8688F5|F012    |868909;
 
                     + LDA.W $0D8C,X                        ;8688F7|BD8C0D  |820D8C;
                       BIT.W #$0060                         ;8688FA|896000  |      ;
                       BNE ++                               ;8688FD|D00A    |868909;
                       LDA.W $0F8C,X                        ;8688FF|BD8C0F  |820F8C;
                       BEQ +                                ;868902|F00D    |868911;
                       BIT.W #$0D00                         ;868904|89000D  |      ;
                       BEQ +++                              ;868907|F005    |86890E;
 
                    ++ LDA.W #$0000                         ;868909|A90000  |      ;
                       BRA +                                ;86890C|8003    |868911;
 
                   +++ AND.W #$40FF                         ;86890E|29FF40  |      ;
 
                     + STA.W $178C,X                        ;868911|9D8C17  |82178C;
                       LDA.L $7E66CC                        ;868914|AFCC667E|7E66CC;
                       BEQ +                                ;868918|F00B    |868925;
                       LDA.W $0F8E,X                        ;86891A|BD8E0F  |820F8E;
                       AND.W #$00FF                         ;86891D|29FF00  |      ;
                       CMP.W #$0006                         ;868920|C90600  |      ;
                       BEQ ++                               ;868923|F012    |868937;
 
                     + LDA.W $0D8E,X                        ;868925|BD8E0D  |820D8E;
                       BIT.W #$0060                         ;868928|896000  |      ;
                       BNE ++                               ;86892B|D00A    |868937;
                       LDA.W $0F8E,X                        ;86892D|BD8E0F  |820F8E;
                       BEQ +                                ;868930|F00D    |86893F;
                       BIT.W #$0D00                         ;868932|89000D  |      ;
                       BEQ +++                              ;868935|F005    |86893C;
 
                    ++ LDA.W #$0000                         ;868937|A90000  |      ;
                       BRA +                                ;86893A|8003    |86893F;
 
                   +++ AND.W #$40FF                         ;86893C|29FF40  |      ;
 
                     + STA.W $178E,X                        ;86893F|9D8E17  |82178E;
                       LDA.L $7E66CC                        ;868942|AFCC667E|7E66CC;
                       BEQ +                                ;868946|F00B    |868953;
                       LDA.W $0F90,X                        ;868948|BD900F  |820F90;
                       AND.W #$00FF                         ;86894B|29FF00  |      ;
                       CMP.W #$0006                         ;86894E|C90600  |      ;
                       BEQ ++                               ;868951|F012    |868965;
 
                     + LDA.W $0D90,X                        ;868953|BD900D  |820D90;
                       BIT.W #$0060                         ;868956|896000  |      ;
                       BNE ++                               ;868959|D00A    |868965;
                       LDA.W $0F90,X                        ;86895B|BD900F  |820F90;
                       BEQ +                                ;86895E|F00D    |86896D;
                       BIT.W #$0D00                         ;868960|89000D  |      ;
                       BEQ +++                              ;868963|F005    |86896A;
 
                    ++ LDA.W #$0000                         ;868965|A90000  |      ;
                       BRA +                                ;868968|8003    |86896D;
 
                   +++ AND.W #$40FF                         ;86896A|29FF40  |      ;
 
                     + STA.W $1790,X                        ;86896D|9D9017  |821790;
                       LDA.L $7E66CC                        ;868970|AFCC667E|7E66CC;
                       BEQ +                                ;868974|F00B    |868981;
                       LDA.W $0F92,X                        ;868976|BD920F  |820F92;
                       AND.W #$00FF                         ;868979|29FF00  |      ;
                       CMP.W #$0006                         ;86897C|C90600  |      ;
                       BEQ ++                               ;86897F|F012    |868993;
 
                     + LDA.W $0D92,X                        ;868981|BD920D  |820D92;
                       BIT.W #$0060                         ;868984|896000  |      ;
                       BNE ++                               ;868987|D00A    |868993;
                       LDA.W $0F92,X                        ;868989|BD920F  |820F92;
                       BEQ +                                ;86898C|F00D    |86899B;
                       BIT.W #$0D00                         ;86898E|89000D  |      ;
                       BEQ +++                              ;868991|F005    |868998;
 
                    ++ LDA.W #$0000                         ;868993|A90000  |      ;
                       BRA +                                ;868996|8003    |86899B;
 
                   +++ AND.W #$40FF                         ;868998|29FF40  |      ;
 
                     + STA.W $1792,X                        ;86899B|9D9217  |821792;
                       LDA.L $7E66CC                        ;86899E|AFCC667E|7E66CC;
                       BEQ +                                ;8689A2|F00B    |8689AF;
                       LDA.W $0F94,X                        ;8689A4|BD940F  |820F94;
                       AND.W #$00FF                         ;8689A7|29FF00  |      ;
                       CMP.W #$0006                         ;8689AA|C90600  |      ;
                       BEQ ++                               ;8689AD|F012    |8689C1;
 
                     + LDA.W $0D94,X                        ;8689AF|BD940D  |820D94;
                       BIT.W #$0060                         ;8689B2|896000  |      ;
                       BNE ++                               ;8689B5|D00A    |8689C1;
                       LDA.W $0F94,X                        ;8689B7|BD940F  |820F94;
                       BEQ +                                ;8689BA|F00D    |8689C9;
                       BIT.W #$0D00                         ;8689BC|89000D  |      ;
                       BEQ +++                              ;8689BF|F005    |8689C6;
 
                    ++ LDA.W #$0000                         ;8689C1|A90000  |      ;
                       BRA +                                ;8689C4|8003    |8689C9;
 
                   +++ AND.W #$40FF                         ;8689C6|29FF40  |      ;
 
                     + STA.W $1794,X                        ;8689C9|9D9417  |821794;
                       LDA.L $7E66CC                        ;8689CC|AFCC667E|7E66CC;
                       BEQ +                                ;8689D0|F00B    |8689DD;
                       LDA.W $0F96,X                        ;8689D2|BD960F  |820F96;
                       AND.W #$00FF                         ;8689D5|29FF00  |      ;
                       CMP.W #$0006                         ;8689D8|C90600  |      ;
                       BEQ ++                               ;8689DB|F012    |8689EF;
 
                     + LDA.W $0D96,X                        ;8689DD|BD960D  |820D96;
                       BIT.W #$0060                         ;8689E0|896000  |      ;
                       BNE ++                               ;8689E3|D00A    |8689EF;
                       LDA.W $0F96,X                        ;8689E5|BD960F  |820F96;
                       BEQ +                                ;8689E8|F00D    |8689F7;
                       BIT.W #$0D00                         ;8689EA|89000D  |      ;
                       BEQ +++                              ;8689ED|F005    |8689F4;
 
                    ++ LDA.W #$0000                         ;8689EF|A90000  |      ;
                       BRA +                                ;8689F2|8003    |8689F7;
 
                   +++ AND.W #$40FF                         ;8689F4|29FF40  |      ;
 
                     + STA.W $1796,X                        ;8689F7|9D9617  |821796;
                       LDA.L $7E66CC                        ;8689FA|AFCC667E|7E66CC;
                       BEQ +                                ;8689FE|F00B    |868A0B;
                       LDA.W $0F9C,X                        ;868A00|BD9C0F  |820F9C;
                       AND.W #$00FF                         ;868A03|29FF00  |      ;
                       CMP.W #$0006                         ;868A06|C90600  |      ;
                       BEQ ++                               ;868A09|F012    |868A1D;
 
                     + LDA.W $0D9C,X                        ;868A0B|BD9C0D  |820D9C;
                       BIT.W #$0060                         ;868A0E|896000  |      ;
                       BNE ++                               ;868A11|D00A    |868A1D;
                       LDA.W $0F9C,X                        ;868A13|BD9C0F  |820F9C;
                       BEQ +                                ;868A16|F00D    |868A25;
                       BIT.W #$0D00                         ;868A18|89000D  |      ;
                       BEQ +++                              ;868A1B|F005    |868A22;
 
                    ++ LDA.W #$0000                         ;868A1D|A90000  |      ;
                       BRA +                                ;868A20|8003    |868A25;
 
                   +++ AND.W #$40FF                         ;868A22|29FF40  |      ;
 
                     + STA.W $179C,X                        ;868A25|9D9C17  |82179C;
                       LDA.L $7E66CC                        ;868A28|AFCC667E|7E66CC;
                       BEQ +                                ;868A2C|F00B    |868A39;
                       LDA.W $0F9E,X                        ;868A2E|BD9E0F  |820F9E;
                       AND.W #$00FF                         ;868A31|29FF00  |      ;
                       CMP.W #$0006                         ;868A34|C90600  |      ;
                       BEQ ++                               ;868A37|F012    |868A4B;
 
                     + LDA.W $0D9E,X                        ;868A39|BD9E0D  |820D9E;
                       BIT.W #$0060                         ;868A3C|896000  |      ;
                       BNE ++                               ;868A3F|D00A    |868A4B;
                       LDA.W $0F9E,X                        ;868A41|BD9E0F  |820F9E;
                       BEQ +                                ;868A44|F00D    |868A53;
                       BIT.W #$0D00                         ;868A46|89000D  |      ;
                       BEQ +++                              ;868A49|F005    |868A50;
 
                    ++ LDA.W #$0000                         ;868A4B|A90000  |      ;
                       BRA +                                ;868A4E|8003    |868A53;
 
                   +++ AND.W #$40FF                         ;868A50|29FF40  |      ;
 
                     + STA.W $179E,X                        ;868A53|9D9E17  |82179E;
                       LDA.L $7E66CC                        ;868A56|AFCC667E|7E66CC;
                       BEQ +                                ;868A5A|F00B    |868A67;
                       LDA.W $0FA0,X                        ;868A5C|BDA00F  |820FA0;
                       AND.W #$00FF                         ;868A5F|29FF00  |      ;
                       CMP.W #$0006                         ;868A62|C90600  |      ;
                       BEQ ++                               ;868A65|F012    |868A79;
 
                     + LDA.W $0DA0,X                        ;868A67|BDA00D  |820DA0;
                       BIT.W #$0060                         ;868A6A|896000  |      ;
                       BNE ++                               ;868A6D|D00A    |868A79;
                       LDA.W $0FA0,X                        ;868A6F|BDA00F  |820FA0;
                       BEQ +                                ;868A72|F00D    |868A81;
                       BIT.W #$0D00                         ;868A74|89000D  |      ;
                       BEQ +++                              ;868A77|F005    |868A7E;
 
                    ++ LDA.W #$0000                         ;868A79|A90000  |      ;
                       BRA +                                ;868A7C|8003    |868A81;
 
                   +++ AND.W #$40FF                         ;868A7E|29FF40  |      ;
 
                     + STA.W $17A0,X                        ;868A81|9DA017  |8217A0;
                       LDA.L $7E66CC                        ;868A84|AFCC667E|7E66CC;
                       BEQ +                                ;868A88|F00B    |868A95;
                       LDA.W $0FA2,X                        ;868A8A|BDA20F  |820FA2;
                       AND.W #$00FF                         ;868A8D|29FF00  |      ;
                       CMP.W #$0006                         ;868A90|C90600  |      ;
                       BEQ ++                               ;868A93|F012    |868AA7;
 
                     + LDA.W $0DA2,X                        ;868A95|BDA20D  |820DA2;
                       BIT.W #$0060                         ;868A98|896000  |      ;
                       BNE ++                               ;868A9B|D00A    |868AA7;
                       LDA.W $0FA2,X                        ;868A9D|BDA20F  |820FA2;
                       BEQ +                                ;868AA0|F00D    |868AAF;
                       BIT.W #$0D00                         ;868AA2|89000D  |      ;
                       BEQ +++                              ;868AA5|F005    |868AAC;
 
                    ++ LDA.W #$0000                         ;868AA7|A90000  |      ;
                       BRA +                                ;868AAA|8003    |868AAF;
 
                   +++ AND.W #$40FF                         ;868AAC|29FF40  |      ;
 
                     + STA.W $17A2,X                        ;868AAF|9DA217  |8217A2;
                       LDA.L $7E66CC                        ;868AB2|AFCC667E|7E66CC;
                       BEQ +                                ;868AB6|F00B    |868AC3;
                       LDA.W $0FA4,X                        ;868AB8|BDA40F  |820FA4;
                       AND.W #$00FF                         ;868ABB|29FF00  |      ;
                       CMP.W #$0006                         ;868ABE|C90600  |      ;
                       BEQ ++                               ;868AC1|F012    |868AD5;
 
                     + LDA.W $0DA4,X                        ;868AC3|BDA40D  |820DA4;
                       BIT.W #$0060                         ;868AC6|896000  |      ;
                       BNE ++                               ;868AC9|D00A    |868AD5;
                       LDA.W $0FA4,X                        ;868ACB|BDA40F  |820FA4;
                       BEQ +                                ;868ACE|F00D    |868ADD;
                       BIT.W #$0D00                         ;868AD0|89000D  |      ;
                       BEQ +++                              ;868AD3|F005    |868ADA;
 
                    ++ LDA.W #$0000                         ;868AD5|A90000  |      ;
                       BRA +                                ;868AD8|8003    |868ADD;
 
                   +++ AND.W #$40FF                         ;868ADA|29FF40  |      ;
 
                     + STA.W $17A4,X                        ;868ADD|9DA417  |8217A4;
                       LDA.L $7E66CC                        ;868AE0|AFCC667E|7E66CC;
                       BEQ +                                ;868AE4|F00B    |868AF1;
                       LDA.W $0FA6,X                        ;868AE6|BDA60F  |820FA6;
                       AND.W #$00FF                         ;868AE9|29FF00  |      ;
                       CMP.W #$0006                         ;868AEC|C90600  |      ;
                       BEQ ++                               ;868AEF|F012    |868B03;
 
                     + LDA.W $0DA6,X                        ;868AF1|BDA60D  |820DA6;
                       BIT.W #$0060                         ;868AF4|896000  |      ;
                       BNE ++                               ;868AF7|D00A    |868B03;
                       LDA.W $0FA6,X                        ;868AF9|BDA60F  |820FA6;
                       BEQ +                                ;868AFC|F00D    |868B0B;
                       BIT.W #$0D00                         ;868AFE|89000D  |      ;
                       BEQ +++                              ;868B01|F005    |868B08;
 
                    ++ LDA.W #$0000                         ;868B03|A90000  |      ;
                       BRA +                                ;868B06|8003    |868B0B;
 
                   +++ AND.W #$40FF                         ;868B08|29FF40  |      ;
 
                     + STA.W $17A6,X                        ;868B0B|9DA617  |8217A6;
                       LDA.L $7E66CC                        ;868B0E|AFCC667E|7E66CC;
                       BEQ +                                ;868B12|F00B    |868B1F;
                       LDA.W $0FAC,X                        ;868B14|BDAC0F  |820FAC;
                       AND.W #$00FF                         ;868B17|29FF00  |      ;
                       CMP.W #$0006                         ;868B1A|C90600  |      ;
                       BEQ ++                               ;868B1D|F012    |868B31;
 
                     + LDA.W $0DAC,X                        ;868B1F|BDAC0D  |820DAC;
                       BIT.W #$0060                         ;868B22|896000  |      ;
                       BNE ++                               ;868B25|D00A    |868B31;
                       LDA.W $0FAC,X                        ;868B27|BDAC0F  |820FAC;
                       BEQ +                                ;868B2A|F00D    |868B39;
                       BIT.W #$0D00                         ;868B2C|89000D  |      ;
                       BEQ +++                              ;868B2F|F005    |868B36;
 
                    ++ LDA.W #$0000                         ;868B31|A90000  |      ;
                       BRA +                                ;868B34|8003    |868B39;
 
                   +++ AND.W #$40FF                         ;868B36|29FF40  |      ;
 
                     + STA.W $17AC,X                        ;868B39|9DAC17  |8217AC;
                       LDA.L $7E66CC                        ;868B3C|AFCC667E|7E66CC;
                       BEQ +                                ;868B40|F00B    |868B4D;
                       LDA.W $0FAE,X                        ;868B42|BDAE0F  |820FAE;
                       AND.W #$00FF                         ;868B45|29FF00  |      ;
                       CMP.W #$0006                         ;868B48|C90600  |      ;
                       BEQ ++                               ;868B4B|F012    |868B5F;
 
                     + LDA.W $0DAE,X                        ;868B4D|BDAE0D  |820DAE;
                       BIT.W #$0060                         ;868B50|896000  |      ;
                       BNE ++                               ;868B53|D00A    |868B5F;
                       LDA.W $0FAE,X                        ;868B55|BDAE0F  |820FAE;
                       BEQ +                                ;868B58|F00D    |868B67;
                       BIT.W #$0D00                         ;868B5A|89000D  |      ;
                       BEQ +++                              ;868B5D|F005    |868B64;
 
                    ++ LDA.W #$0000                         ;868B5F|A90000  |      ;
                       BRA +                                ;868B62|8003    |868B67;
 
                   +++ AND.W #$40FF                         ;868B64|29FF40  |      ;
 
                     + STA.W $17AE,X                        ;868B67|9DAE17  |8217AE;
                       LDA.L $7E66CC                        ;868B6A|AFCC667E|7E66CC;
                       BEQ +                                ;868B6E|F00B    |868B7B;
                       LDA.W $0FB0,X                        ;868B70|BDB00F  |820FB0;
                       AND.W #$00FF                         ;868B73|29FF00  |      ;
                       CMP.W #$0006                         ;868B76|C90600  |      ;
                       BEQ ++                               ;868B79|F012    |868B8D;
 
                     + LDA.W $0DB0,X                        ;868B7B|BDB00D  |820DB0;
                       BIT.W #$0060                         ;868B7E|896000  |      ;
                       BNE ++                               ;868B81|D00A    |868B8D;
                       LDA.W $0FB0,X                        ;868B83|BDB00F  |820FB0;
                       BEQ +                                ;868B86|F00D    |868B95;
                       BIT.W #$0D00                         ;868B88|89000D  |      ;
                       BEQ +++                              ;868B8B|F005    |868B92;
 
                    ++ LDA.W #$0000                         ;868B8D|A90000  |      ;
                       BRA +                                ;868B90|8003    |868B95;
 
                   +++ AND.W #$40FF                         ;868B92|29FF40  |      ;
 
                     + STA.W $17B0,X                        ;868B95|9DB017  |8217B0;
                       LDA.L $7E66CC                        ;868B98|AFCC667E|7E66CC;
                       BEQ +                                ;868B9C|F00B    |868BA9;
                       LDA.W $0FB2,X                        ;868B9E|BDB20F  |820FB2;
                       AND.W #$00FF                         ;868BA1|29FF00  |      ;
                       CMP.W #$0006                         ;868BA4|C90600  |      ;
                       BEQ ++                               ;868BA7|F012    |868BBB;
 
                     + LDA.W $0DB2,X                        ;868BA9|BDB20D  |820DB2;
                       BIT.W #$0060                         ;868BAC|896000  |      ;
                       BNE ++                               ;868BAF|D00A    |868BBB;
                       LDA.W $0FB2,X                        ;868BB1|BDB20F  |820FB2;
                       BEQ +                                ;868BB4|F00D    |868BC3;
                       BIT.W #$0D00                         ;868BB6|89000D  |      ;
                       BEQ +++                              ;868BB9|F005    |868BC0;
 
                    ++ LDA.W #$0000                         ;868BBB|A90000  |      ;
                       BRA +                                ;868BBE|8003    |868BC3;
 
                   +++ AND.W #$40FF                         ;868BC0|29FF40  |      ;
 
                     + STA.W $17B2,X                        ;868BC3|9DB217  |8217B2;
                       LDA.L $7E66CC                        ;868BC6|AFCC667E|7E66CC;
                       BEQ +                                ;868BCA|F00B    |868BD7;
                       LDA.W $0FB4,X                        ;868BCC|BDB40F  |820FB4;
                       AND.W #$00FF                         ;868BCF|29FF00  |      ;
                       CMP.W #$0006                         ;868BD2|C90600  |      ;
                       BEQ ++                               ;868BD5|F012    |868BE9;
 
                     + LDA.W $0DB4,X                        ;868BD7|BDB40D  |820DB4;
                       BIT.W #$0060                         ;868BDA|896000  |      ;
                       BNE ++                               ;868BDD|D00A    |868BE9;
                       LDA.W $0FB4,X                        ;868BDF|BDB40F  |820FB4;
                       BEQ +                                ;868BE2|F00D    |868BF1;
                       BIT.W #$0D00                         ;868BE4|89000D  |      ;
                       BEQ +++                              ;868BE7|F005    |868BEE;
 
                    ++ LDA.W #$0000                         ;868BE9|A90000  |      ;
                       BRA +                                ;868BEC|8003    |868BF1;
 
                   +++ AND.W #$40FF                         ;868BEE|29FF40  |      ;
 
                     + STA.W $17B4,X                        ;868BF1|9DB417  |8217B4;
                       LDA.L $7E66CC                        ;868BF4|AFCC667E|7E66CC;
                       BEQ +                                ;868BF8|F00B    |868C05;
                       LDA.W $0FB6,X                        ;868BFA|BDB60F  |820FB6;
                       AND.W #$00FF                         ;868BFD|29FF00  |      ;
                       CMP.W #$0006                         ;868C00|C90600  |      ;
                       BEQ ++                               ;868C03|F012    |868C17;
 
                     + LDA.W $0DB6,X                        ;868C05|BDB60D  |820DB6;
                       BIT.W #$0060                         ;868C08|896000  |      ;
                       BNE ++                               ;868C0B|D00A    |868C17;
                       LDA.W $0FB6,X                        ;868C0D|BDB60F  |820FB6;
                       BEQ +                                ;868C10|F00D    |868C1F;
                       BIT.W #$0D00                         ;868C12|89000D  |      ;
                       BEQ +++                              ;868C15|F005    |868C1C;
 
                    ++ LDA.W #$0000                         ;868C17|A90000  |      ;
                       BRA +                                ;868C1A|8003    |868C1F;
 
                   +++ AND.W #$40FF                         ;868C1C|29FF40  |      ;
 
                     + STA.W $17B6,X                        ;868C1F|9DB617  |8217B6;
                       LDA.L $7E66CC                        ;868C22|AFCC667E|7E66CC;
                       BEQ +                                ;868C26|F00B    |868C33;
                       LDA.W $0FBC,X                        ;868C28|BDBC0F  |820FBC;
                       AND.W #$00FF                         ;868C2B|29FF00  |      ;
                       CMP.W #$0006                         ;868C2E|C90600  |      ;
                       BEQ ++                               ;868C31|F012    |868C45;
 
                     + LDA.W $0DBC,X                        ;868C33|BDBC0D  |820DBC;
                       BIT.W #$0060                         ;868C36|896000  |      ;
                       BNE ++                               ;868C39|D00A    |868C45;
                       LDA.W $0FBC,X                        ;868C3B|BDBC0F  |820FBC;
                       BEQ +                                ;868C3E|F00D    |868C4D;
                       BIT.W #$0D00                         ;868C40|89000D  |      ;
                       BEQ +++                              ;868C43|F005    |868C4A;
 
                    ++ LDA.W #$0000                         ;868C45|A90000  |      ;
                       BRA +                                ;868C48|8003    |868C4D;
 
                   +++ AND.W #$40FF                         ;868C4A|29FF40  |      ;
 
                     + STA.W $17BC,X                        ;868C4D|9DBC17  |8217BC;
                       LDA.L $7E66CC                        ;868C50|AFCC667E|7E66CC;
                       BEQ +                                ;868C54|F00B    |868C61;
                       LDA.W $0FBE,X                        ;868C56|BDBE0F  |820FBE;
                       AND.W #$00FF                         ;868C59|29FF00  |      ;
                       CMP.W #$0006                         ;868C5C|C90600  |      ;
                       BEQ ++                               ;868C5F|F012    |868C73;
 
                     + LDA.W $0DBE,X                        ;868C61|BDBE0D  |820DBE;
                       BIT.W #$0060                         ;868C64|896000  |      ;
                       BNE ++                               ;868C67|D00A    |868C73;
                       LDA.W $0FBE,X                        ;868C69|BDBE0F  |820FBE;
                       BEQ +                                ;868C6C|F00D    |868C7B;
                       BIT.W #$0D00                         ;868C6E|89000D  |      ;
                       BEQ +++                              ;868C71|F005    |868C78;
 
                    ++ LDA.W #$0000                         ;868C73|A90000  |      ;
                       BRA +                                ;868C76|8003    |868C7B;
 
                   +++ AND.W #$40FF                         ;868C78|29FF40  |      ;
 
                     + STA.W $17BE,X                        ;868C7B|9DBE17  |8217BE;
                       LDA.L $7E66CC                        ;868C7E|AFCC667E|7E66CC;
                       BEQ +                                ;868C82|F00B    |868C8F;
                       LDA.W $0FC0,X                        ;868C84|BDC00F  |820FC0;
                       AND.W #$00FF                         ;868C87|29FF00  |      ;
                       CMP.W #$0006                         ;868C8A|C90600  |      ;
                       BEQ ++                               ;868C8D|F012    |868CA1;
 
                     + LDA.W $0DC0,X                        ;868C8F|BDC00D  |820DC0;
                       BIT.W #$0060                         ;868C92|896000  |      ;
                       BNE ++                               ;868C95|D00A    |868CA1;
                       LDA.W $0FC0,X                        ;868C97|BDC00F  |820FC0;
                       BEQ +                                ;868C9A|F00D    |868CA9;
                       BIT.W #$0D00                         ;868C9C|89000D  |      ;
                       BEQ +++                              ;868C9F|F005    |868CA6;
 
                    ++ LDA.W #$0000                         ;868CA1|A90000  |      ;
                       BRA +                                ;868CA4|8003    |868CA9;
 
                   +++ AND.W #$40FF                         ;868CA6|29FF40  |      ;
 
                     + STA.W $17C0,X                        ;868CA9|9DC017  |8217C0;
                       LDA.L $7E66CC                        ;868CAC|AFCC667E|7E66CC;
                       BEQ +                                ;868CB0|F00B    |868CBD;
                       LDA.W $0FC2,X                        ;868CB2|BDC20F  |820FC2;
                       AND.W #$00FF                         ;868CB5|29FF00  |      ;
                       CMP.W #$0006                         ;868CB8|C90600  |      ;
                       BEQ ++                               ;868CBB|F012    |868CCF;
 
                     + LDA.W $0DC2,X                        ;868CBD|BDC20D  |820DC2;
                       BIT.W #$0060                         ;868CC0|896000  |      ;
                       BNE ++                               ;868CC3|D00A    |868CCF;
                       LDA.W $0FC2,X                        ;868CC5|BDC20F  |820FC2;
                       BEQ +                                ;868CC8|F00D    |868CD7;
                       BIT.W #$0D00                         ;868CCA|89000D  |      ;
                       BEQ +++                              ;868CCD|F005    |868CD4;
 
                    ++ LDA.W #$0000                         ;868CCF|A90000  |      ;
                       BRA +                                ;868CD2|8003    |868CD7;
 
                   +++ AND.W #$40FF                         ;868CD4|29FF40  |      ;
 
                     + STA.W $17C2,X                        ;868CD7|9DC217  |8217C2;
                       LDA.L $7E66CC                        ;868CDA|AFCC667E|7E66CC;
                       BEQ +                                ;868CDE|F00B    |868CEB;
                       LDA.W $0FC4,X                        ;868CE0|BDC40F  |820FC4;
                       AND.W #$00FF                         ;868CE3|29FF00  |      ;
                       CMP.W #$0006                         ;868CE6|C90600  |      ;
                       BEQ ++                               ;868CE9|F012    |868CFD;
 
                     + LDA.W $0DC4,X                        ;868CEB|BDC40D  |820DC4;
                       BIT.W #$0060                         ;868CEE|896000  |      ;
                       BNE ++                               ;868CF1|D00A    |868CFD;
                       LDA.W $0FC4,X                        ;868CF3|BDC40F  |820FC4;
                       BEQ +                                ;868CF6|F00D    |868D05;
                       BIT.W #$0D00                         ;868CF8|89000D  |      ;
                       BEQ +++                              ;868CFB|F005    |868D02;
 
                    ++ LDA.W #$0000                         ;868CFD|A90000  |      ;
                       BRA +                                ;868D00|8003    |868D05;
 
                   +++ AND.W #$40FF                         ;868D02|29FF40  |      ;
 
                     + STA.W $17C4,X                        ;868D05|9DC417  |8217C4;
                       LDA.L $7E66CC                        ;868D08|AFCC667E|7E66CC;
                       BEQ +                                ;868D0C|F00B    |868D19;
                       LDA.W $0FC6,X                        ;868D0E|BDC60F  |820FC6;
                       AND.W #$00FF                         ;868D11|29FF00  |      ;
                       CMP.W #$0006                         ;868D14|C90600  |      ;
                       BEQ ++                               ;868D17|F012    |868D2B;
 
                     + LDA.W $0DC6,X                        ;868D19|BDC60D  |820DC6;
                       BIT.W #$0060                         ;868D1C|896000  |      ;
                       BNE ++                               ;868D1F|D00A    |868D2B;
                       LDA.W $0FC6,X                        ;868D21|BDC60F  |820FC6;
                       BEQ +                                ;868D24|F00D    |868D33;
                       BIT.W #$0D00                         ;868D26|89000D  |      ;
                       BEQ +++                              ;868D29|F005    |868D30;
 
                    ++ LDA.W #$0000                         ;868D2B|A90000  |      ;
                       BRA +                                ;868D2E|8003    |868D33;
 
                   +++ AND.W #$40FF                         ;868D30|29FF40  |      ;
 
                     + STA.W $17C6,X                        ;868D33|9DC617  |8217C6;
                       LDA.L $7E66CC                        ;868D36|AFCC667E|7E66CC;
                       BEQ +                                ;868D3A|F00B    |868D47;
                       LDA.W $0FCC,X                        ;868D3C|BDCC0F  |820FCC;
                       AND.W #$00FF                         ;868D3F|29FF00  |      ;
                       CMP.W #$0006                         ;868D42|C90600  |      ;
                       BEQ ++                               ;868D45|F012    |868D59;
 
                     + LDA.W $0DCC,X                        ;868D47|BDCC0D  |820DCC;
                       BIT.W #$0060                         ;868D4A|896000  |      ;
                       BNE ++                               ;868D4D|D00A    |868D59;
                       LDA.W $0FCC,X                        ;868D4F|BDCC0F  |820FCC;
                       BEQ +                                ;868D52|F00D    |868D61;
                       BIT.W #$0D00                         ;868D54|89000D  |      ;
                       BEQ +++                              ;868D57|F005    |868D5E;
 
                    ++ LDA.W #$0000                         ;868D59|A90000  |      ;
                       BRA +                                ;868D5C|8003    |868D61;
 
                   +++ AND.W #$40FF                         ;868D5E|29FF40  |      ;
 
                     + STA.W $17CC,X                        ;868D61|9DCC17  |8217CC;
                       LDA.L $7E66CC                        ;868D64|AFCC667E|7E66CC;
                       BEQ +                                ;868D68|F00B    |868D75;
                       LDA.W $0FCE,X                        ;868D6A|BDCE0F  |820FCE;
                       AND.W #$00FF                         ;868D6D|29FF00  |      ;
                       CMP.W #$0006                         ;868D70|C90600  |      ;
                       BEQ ++                               ;868D73|F012    |868D87;
 
                     + LDA.W $0DCE,X                        ;868D75|BDCE0D  |820DCE;
                       BIT.W #$0060                         ;868D78|896000  |      ;
                       BNE ++                               ;868D7B|D00A    |868D87;
                       LDA.W $0FCE,X                        ;868D7D|BDCE0F  |820FCE;
                       BEQ +                                ;868D80|F00D    |868D8F;
                       BIT.W #$0D00                         ;868D82|89000D  |      ;
                       BEQ +++                              ;868D85|F005    |868D8C;
 
                    ++ LDA.W #$0000                         ;868D87|A90000  |      ;
                       BRA +                                ;868D8A|8003    |868D8F;
 
                   +++ AND.W #$40FF                         ;868D8C|29FF40  |      ;
 
                     + STA.W $17CE,X                        ;868D8F|9DCE17  |8217CE;
                       LDA.L $7E66CC                        ;868D92|AFCC667E|7E66CC;
                       BEQ +                                ;868D96|F00B    |868DA3;
                       LDA.W $0FD0,X                        ;868D98|BDD00F  |820FD0;
                       AND.W #$00FF                         ;868D9B|29FF00  |      ;
                       CMP.W #$0006                         ;868D9E|C90600  |      ;
                       BEQ ++                               ;868DA1|F012    |868DB5;
 
                     + LDA.W $0DD0,X                        ;868DA3|BDD00D  |820DD0;
                       BIT.W #$0060                         ;868DA6|896000  |      ;
                       BNE ++                               ;868DA9|D00A    |868DB5;
                       LDA.W $0FD0,X                        ;868DAB|BDD00F  |820FD0;
                       BEQ +                                ;868DAE|F00D    |868DBD;
                       BIT.W #$0D00                         ;868DB0|89000D  |      ;
                       BEQ +++                              ;868DB3|F005    |868DBA;
 
                    ++ LDA.W #$0000                         ;868DB5|A90000  |      ;
                       BRA +                                ;868DB8|8003    |868DBD;
 
                   +++ AND.W #$40FF                         ;868DBA|29FF40  |      ;
 
                     + STA.W $17D0,X                        ;868DBD|9DD017  |8217D0;
                       LDA.L $7E66CC                        ;868DC0|AFCC667E|7E66CC;
                       BEQ +                                ;868DC4|F00B    |868DD1;
                       LDA.W $0FD2,X                        ;868DC6|BDD20F  |820FD2;
                       AND.W #$00FF                         ;868DC9|29FF00  |      ;
                       CMP.W #$0006                         ;868DCC|C90600  |      ;
                       BEQ ++                               ;868DCF|F012    |868DE3;
 
                     + LDA.W $0DD2,X                        ;868DD1|BDD20D  |820DD2;
                       BIT.W #$0060                         ;868DD4|896000  |      ;
                       BNE ++                               ;868DD7|D00A    |868DE3;
                       LDA.W $0FD2,X                        ;868DD9|BDD20F  |820FD2;
                       BEQ +                                ;868DDC|F00D    |868DEB;
                       BIT.W #$0D00                         ;868DDE|89000D  |      ;
                       BEQ +++                              ;868DE1|F005    |868DE8;
 
                    ++ LDA.W #$0000                         ;868DE3|A90000  |      ;
                       BRA +                                ;868DE6|8003    |868DEB;
 
                   +++ AND.W #$40FF                         ;868DE8|29FF40  |      ;
 
                     + STA.W $17D2,X                        ;868DEB|9DD217  |8217D2;
                       LDA.L $7E66CC                        ;868DEE|AFCC667E|7E66CC;
                       BEQ +                                ;868DF2|F00B    |868DFF;
                       LDA.W $0FD4,X                        ;868DF4|BDD40F  |820FD4;
                       AND.W #$00FF                         ;868DF7|29FF00  |      ;
                       CMP.W #$0006                         ;868DFA|C90600  |      ;
                       BEQ ++                               ;868DFD|F012    |868E11;
 
                     + LDA.W $0DD4,X                        ;868DFF|BDD40D  |820DD4;
                       BIT.W #$0060                         ;868E02|896000  |      ;
                       BNE ++                               ;868E05|D00A    |868E11;
                       LDA.W $0FD4,X                        ;868E07|BDD40F  |820FD4;
                       BEQ +                                ;868E0A|F00D    |868E19;
                       BIT.W #$0D00                         ;868E0C|89000D  |      ;
                       BEQ +++                              ;868E0F|F005    |868E16;
 
                    ++ LDA.W #$0000                         ;868E11|A90000  |      ;
                       BRA +                                ;868E14|8003    |868E19;
 
                   +++ AND.W #$40FF                         ;868E16|29FF40  |      ;
 
                     + STA.W $17D4,X                        ;868E19|9DD417  |8217D4;
                       LDA.L $7E66CC                        ;868E1C|AFCC667E|7E66CC;
                       BEQ +                                ;868E20|F00B    |868E2D;
                       LDA.W $0FD6,X                        ;868E22|BDD60F  |820FD6;
                       AND.W #$00FF                         ;868E25|29FF00  |      ;
                       CMP.W #$0006                         ;868E28|C90600  |      ;
                       BEQ ++                               ;868E2B|F012    |868E3F;
 
                     + LDA.W $0DD6,X                        ;868E2D|BDD60D  |820DD6;
                       BIT.W #$0060                         ;868E30|896000  |      ;
                       BNE ++                               ;868E33|D00A    |868E3F;
                       LDA.W $0FD6,X                        ;868E35|BDD60F  |820FD6;
                       BEQ +                                ;868E38|F00D    |868E47;
                       BIT.W #$0D00                         ;868E3A|89000D  |      ;
                       BEQ +++                              ;868E3D|F005    |868E44;
 
                    ++ LDA.W #$0000                         ;868E3F|A90000  |      ;
                       BRA +                                ;868E42|8003    |868E47;
 
                   +++ AND.W #$40FF                         ;868E44|29FF40  |      ;
 
                     + STA.W $17D6,X                        ;868E47|9DD617  |8217D6;
                       LDA.L $7E66CC                        ;868E4A|AFCC667E|7E66CC;
                       BEQ +                                ;868E4E|F00B    |868E5B;
                       LDA.W $0FDC,X                        ;868E50|BDDC0F  |820FDC;
                       AND.W #$00FF                         ;868E53|29FF00  |      ;
                       CMP.W #$0006                         ;868E56|C90600  |      ;
                       BEQ ++                               ;868E59|F012    |868E6D;
 
                     + LDA.W $0DDC,X                        ;868E5B|BDDC0D  |820DDC;
                       BIT.W #$0060                         ;868E5E|896000  |      ;
                       BNE ++                               ;868E61|D00A    |868E6D;
                       LDA.W $0FDC,X                        ;868E63|BDDC0F  |820FDC;
                       BEQ +                                ;868E66|F00D    |868E75;
                       BIT.W #$0D00                         ;868E68|89000D  |      ;
                       BEQ +++                              ;868E6B|F005    |868E72;
 
                    ++ LDA.W #$0000                         ;868E6D|A90000  |      ;
                       BRA +                                ;868E70|8003    |868E75;
 
                   +++ AND.W #$40FF                         ;868E72|29FF40  |      ;
 
                     + STA.W $17DC,X                        ;868E75|9DDC17  |8217DC;
                       LDA.L $7E66CC                        ;868E78|AFCC667E|7E66CC;
                       BEQ +                                ;868E7C|F00B    |868E89;
                       LDA.W $0FDE,X                        ;868E7E|BDDE0F  |820FDE;
                       AND.W #$00FF                         ;868E81|29FF00  |      ;
                       CMP.W #$0006                         ;868E84|C90600  |      ;
                       BEQ ++                               ;868E87|F012    |868E9B;
 
                     + LDA.W $0DDE,X                        ;868E89|BDDE0D  |820DDE;
                       BIT.W #$0060                         ;868E8C|896000  |      ;
                       BNE ++                               ;868E8F|D00A    |868E9B;
                       LDA.W $0FDE,X                        ;868E91|BDDE0F  |820FDE;
                       BEQ +                                ;868E94|F00D    |868EA3;
                       BIT.W #$0D00                         ;868E96|89000D  |      ;
                       BEQ +++                              ;868E99|F005    |868EA0;
 
                    ++ LDA.W #$0000                         ;868E9B|A90000  |      ;
                       BRA +                                ;868E9E|8003    |868EA3;
 
                   +++ AND.W #$40FF                         ;868EA0|29FF40  |      ;
 
                     + STA.W $17DE,X                        ;868EA3|9DDE17  |8217DE;
                       LDA.L $7E66CC                        ;868EA6|AFCC667E|7E66CC;
                       BEQ +                                ;868EAA|F00B    |868EB7;
                       LDA.W $0FE0,X                        ;868EAC|BDE00F  |820FE0;
                       AND.W #$00FF                         ;868EAF|29FF00  |      ;
                       CMP.W #$0006                         ;868EB2|C90600  |      ;
                       BEQ ++                               ;868EB5|F012    |868EC9;
 
                     + LDA.W $0DE0,X                        ;868EB7|BDE00D  |820DE0;
                       BIT.W #$0060                         ;868EBA|896000  |      ;
                       BNE ++                               ;868EBD|D00A    |868EC9;
                       LDA.W $0FE0,X                        ;868EBF|BDE00F  |820FE0;
                       BEQ +                                ;868EC2|F00D    |868ED1;
                       BIT.W #$0D00                         ;868EC4|89000D  |      ;
                       BEQ +++                              ;868EC7|F005    |868ECE;
 
                    ++ LDA.W #$0000                         ;868EC9|A90000  |      ;
                       BRA +                                ;868ECC|8003    |868ED1;
 
                   +++ AND.W #$40FF                         ;868ECE|29FF40  |      ;
 
                     + STA.W $17E0,X                        ;868ED1|9DE017  |8217E0;
                       LDA.L $7E66CC                        ;868ED4|AFCC667E|7E66CC;
                       BEQ +                                ;868ED8|F00B    |868EE5;
                       LDA.W $0FE2,X                        ;868EDA|BDE20F  |820FE2;
                       AND.W #$00FF                         ;868EDD|29FF00  |      ;
                       CMP.W #$0006                         ;868EE0|C90600  |      ;
                       BEQ ++                               ;868EE3|F012    |868EF7;
 
                     + LDA.W $0DE2,X                        ;868EE5|BDE20D  |820DE2;
                       BIT.W #$0060                         ;868EE8|896000  |      ;
                       BNE ++                               ;868EEB|D00A    |868EF7;
                       LDA.W $0FE2,X                        ;868EED|BDE20F  |820FE2;
                       BEQ +                                ;868EF0|F00D    |868EFF;
                       BIT.W #$0D00                         ;868EF2|89000D  |      ;
                       BEQ +++                              ;868EF5|F005    |868EFC;
 
                    ++ LDA.W #$0000                         ;868EF7|A90000  |      ;
                       BRA +                                ;868EFA|8003    |868EFF;
 
                   +++ AND.W #$40FF                         ;868EFC|29FF40  |      ;
 
                     + STA.W $17E2,X                        ;868EFF|9DE217  |8217E2;
                       LDA.L $7E66CC                        ;868F02|AFCC667E|7E66CC;
                       BEQ +                                ;868F06|F00B    |868F13;
                       LDA.W $0FE4,X                        ;868F08|BDE40F  |820FE4;
                       AND.W #$00FF                         ;868F0B|29FF00  |      ;
                       CMP.W #$0006                         ;868F0E|C90600  |      ;
                       BEQ ++                               ;868F11|F012    |868F25;
 
                     + LDA.W $0DE4,X                        ;868F13|BDE40D  |820DE4;
                       BIT.W #$0060                         ;868F16|896000  |      ;
                       BNE ++                               ;868F19|D00A    |868F25;
                       LDA.W $0FE4,X                        ;868F1B|BDE40F  |820FE4;
                       BEQ +                                ;868F1E|F00D    |868F2D;
                       BIT.W #$0D00                         ;868F20|89000D  |      ;
                       BEQ +++                              ;868F23|F005    |868F2A;
 
                    ++ LDA.W #$0000                         ;868F25|A90000  |      ;
                       BRA +                                ;868F28|8003    |868F2D;
 
                   +++ AND.W #$40FF                         ;868F2A|29FF40  |      ;
 
                     + STA.W $17E4,X                        ;868F2D|9DE417  |8217E4;
                       LDA.L $7E66CC                        ;868F30|AFCC667E|7E66CC;
                       BEQ +                                ;868F34|F00B    |868F41;
                       LDA.W $0FE6,X                        ;868F36|BDE60F  |820FE6;
                       AND.W #$00FF                         ;868F39|29FF00  |      ;
                       CMP.W #$0006                         ;868F3C|C90600  |      ;
                       BEQ ++                               ;868F3F|F012    |868F53;
 
                     + LDA.W $0DE6,X                        ;868F41|BDE60D  |820DE6;
                       BIT.W #$0060                         ;868F44|896000  |      ;
                       BNE ++                               ;868F47|D00A    |868F53;
                       LDA.W $0FE6,X                        ;868F49|BDE60F  |820FE6;
                       BEQ +                                ;868F4C|F00D    |868F5B;
                       BIT.W #$0D00                         ;868F4E|89000D  |      ;
                       BEQ +++                              ;868F51|F005    |868F58;
 
                    ++ LDA.W #$0000                         ;868F53|A90000  |      ;
                       BRA +                                ;868F56|8003    |868F5B;
 
                   +++ AND.W #$40FF                         ;868F58|29FF40  |      ;
 
                     + STA.W $17E6,X                        ;868F5B|9DE617  |8217E6;
                       LDA.L $7E66CC                        ;868F5E|AFCC667E|7E66CC;
                       BEQ +                                ;868F62|F00B    |868F6F;
                       LDA.W $0FEC,X                        ;868F64|BDEC0F  |820FEC;
                       AND.W #$00FF                         ;868F67|29FF00  |      ;
                       CMP.W #$0006                         ;868F6A|C90600  |      ;
                       BEQ ++                               ;868F6D|F012    |868F81;
 
                     + LDA.W $0DEC,X                        ;868F6F|BDEC0D  |820DEC;
                       BIT.W #$0060                         ;868F72|896000  |      ;
                       BNE ++                               ;868F75|D00A    |868F81;
                       LDA.W $0FEC,X                        ;868F77|BDEC0F  |820FEC;
                       BEQ +                                ;868F7A|F00D    |868F89;
                       BIT.W #$0D00                         ;868F7C|89000D  |      ;
                       BEQ +++                              ;868F7F|F005    |868F86;
 
                    ++ LDA.W #$0000                         ;868F81|A90000  |      ;
                       BRA +                                ;868F84|8003    |868F89;
 
                   +++ AND.W #$40FF                         ;868F86|29FF40  |      ;
 
                     + STA.W $17EC,X                        ;868F89|9DEC17  |8217EC;
                       LDA.L $7E66CC                        ;868F8C|AFCC667E|7E66CC;
                       BEQ +                                ;868F90|F00B    |868F9D;
                       LDA.W $0FEE,X                        ;868F92|BDEE0F  |820FEE;
                       AND.W #$00FF                         ;868F95|29FF00  |      ;
                       CMP.W #$0006                         ;868F98|C90600  |      ;
                       BEQ ++                               ;868F9B|F012    |868FAF;
 
                     + LDA.W $0DEE,X                        ;868F9D|BDEE0D  |820DEE;
                       BIT.W #$0060                         ;868FA0|896000  |      ;
                       BNE ++                               ;868FA3|D00A    |868FAF;
                       LDA.W $0FEE,X                        ;868FA5|BDEE0F  |820FEE;
                       BEQ +                                ;868FA8|F00D    |868FB7;
                       BIT.W #$0D00                         ;868FAA|89000D  |      ;
                       BEQ +++                              ;868FAD|F005    |868FB4;
 
                    ++ LDA.W #$0000                         ;868FAF|A90000  |      ;
                       BRA +                                ;868FB2|8003    |868FB7;
 
                   +++ AND.W #$40FF                         ;868FB4|29FF40  |      ;
 
                     + STA.W $17EE,X                        ;868FB7|9DEE17  |8217EE;
                       LDA.L $7E66CC                        ;868FBA|AFCC667E|7E66CC;
                       BEQ +                                ;868FBE|F00B    |868FCB;
                       LDA.W $0FF0,X                        ;868FC0|BDF00F  |820FF0;
                       AND.W #$00FF                         ;868FC3|29FF00  |      ;
                       CMP.W #$0006                         ;868FC6|C90600  |      ;
                       BEQ ++                               ;868FC9|F012    |868FDD;
 
                     + LDA.W $0DF0,X                        ;868FCB|BDF00D  |820DF0;
                       BIT.W #$0060                         ;868FCE|896000  |      ;
                       BNE ++                               ;868FD1|D00A    |868FDD;
                       LDA.W $0FF0,X                        ;868FD3|BDF00F  |820FF0;
                       BEQ +                                ;868FD6|F00D    |868FE5;
                       BIT.W #$0D00                         ;868FD8|89000D  |      ;
                       BEQ +++                              ;868FDB|F005    |868FE2;
 
                    ++ LDA.W #$0000                         ;868FDD|A90000  |      ;
                       BRA +                                ;868FE0|8003    |868FE5;
 
                   +++ AND.W #$40FF                         ;868FE2|29FF40  |      ;
 
                     + STA.W $17F0,X                        ;868FE5|9DF017  |8217F0;
                       LDA.L $7E66CC                        ;868FE8|AFCC667E|7E66CC;
                       BEQ +                                ;868FEC|F00B    |868FF9;
                       LDA.W $0FF2,X                        ;868FEE|BDF20F  |820FF2;
                       AND.W #$00FF                         ;868FF1|29FF00  |      ;
                       CMP.W #$0006                         ;868FF4|C90600  |      ;
                       BEQ ++                               ;868FF7|F012    |86900B;
 
                     + LDA.W $0DF2,X                        ;868FF9|BDF20D  |820DF2;
                       BIT.W #$0060                         ;868FFC|896000  |      ;
                       BNE ++                               ;868FFF|D00A    |86900B;
                       LDA.W $0FF2,X                        ;869001|BDF20F  |820FF2;
                       BEQ +                                ;869004|F00D    |869013;
                       BIT.W #$0D00                         ;869006|89000D  |      ;
                       BEQ +++                              ;869009|F005    |869010;
 
                    ++ LDA.W #$0000                         ;86900B|A90000  |      ;
                       BRA +                                ;86900E|8003    |869013;
 
                   +++ AND.W #$40FF                         ;869010|29FF40  |      ;
 
                     + STA.W $17F2,X                        ;869013|9DF217  |8217F2;
                       LDA.L $7E66CC                        ;869016|AFCC667E|7E66CC;
                       BEQ +                                ;86901A|F00B    |869027;
                       LDA.W $0FF4,X                        ;86901C|BDF40F  |820FF4;
                       AND.W #$00FF                         ;86901F|29FF00  |      ;
                       CMP.W #$0006                         ;869022|C90600  |      ;
                       BEQ ++                               ;869025|F012    |869039;
 
                     + LDA.W $0DF4,X                        ;869027|BDF40D  |820DF4;
                       BIT.W #$0060                         ;86902A|896000  |      ;
                       BNE ++                               ;86902D|D00A    |869039;
                       LDA.W $0FF4,X                        ;86902F|BDF40F  |820FF4;
                       BEQ +                                ;869032|F00D    |869041;
                       BIT.W #$0D00                         ;869034|89000D  |      ;
                       BEQ +++                              ;869037|F005    |86903E;
 
                    ++ LDA.W #$0000                         ;869039|A90000  |      ;
                       BRA +                                ;86903C|8003    |869041;
 
                   +++ AND.W #$40FF                         ;86903E|29FF40  |      ;
 
                     + STA.W $17F4,X                        ;869041|9DF417  |8217F4;
                       LDA.L $7E66CC                        ;869044|AFCC667E|7E66CC;
                       BEQ +                                ;869048|F00B    |869055;
                       LDA.W $0FF6,X                        ;86904A|BDF60F  |820FF6;
                       AND.W #$00FF                         ;86904D|29FF00  |      ;
                       CMP.W #$0006                         ;869050|C90600  |      ;
                       BEQ ++                               ;869053|F012    |869067;
 
                     + LDA.W $0DF6,X                        ;869055|BDF60D  |820DF6;
                       BIT.W #$0060                         ;869058|896000  |      ;
                       BNE ++                               ;86905B|D00A    |869067;
                       LDA.W $0FF6,X                        ;86905D|BDF60F  |820FF6;
                       BEQ +                                ;869060|F00D    |86906F;
                       BIT.W #$0D00                         ;869062|89000D  |      ;
                       BEQ +++                              ;869065|F005    |86906C;
 
                    ++ LDA.W #$0000                         ;869067|A90000  |      ;
                       BRA +                                ;86906A|8003    |86906F;
 
                   +++ AND.W #$40FF                         ;86906C|29FF40  |      ;
 
                     + STA.W $17F6,X                        ;86906F|9DF617  |8217F6;
                       LDA.L $7E66CC                        ;869072|AFCC667E|7E66CC;
                       BEQ +                                ;869076|F00B    |869083;
                       LDA.W $0FFC,X                        ;869078|BDFC0F  |820FFC;
                       AND.W #$00FF                         ;86907B|29FF00  |      ;
                       CMP.W #$0006                         ;86907E|C90600  |      ;
                       BEQ ++                               ;869081|F012    |869095;
 
                     + LDA.W $0DFC,X                        ;869083|BDFC0D  |820DFC;
                       BIT.W #$0060                         ;869086|896000  |      ;
                       BNE ++                               ;869089|D00A    |869095;
                       LDA.W $0FFC,X                        ;86908B|BDFC0F  |820FFC;
                       BEQ +                                ;86908E|F00D    |86909D;
                       BIT.W #$0D00                         ;869090|89000D  |      ;
                       BEQ +++                              ;869093|F005    |86909A;
 
                    ++ LDA.W #$0000                         ;869095|A90000  |      ;
                       BRA +                                ;869098|8003    |86909D;
 
                   +++ AND.W #$40FF                         ;86909A|29FF40  |      ;
 
                     + STA.W $17FC,X                        ;86909D|9DFC17  |8217FC;
                       LDA.L $7E66CC                        ;8690A0|AFCC667E|7E66CC;
                       BEQ +                                ;8690A4|F00B    |8690B1;
                       LDA.W $0FFE,X                        ;8690A6|BDFE0F  |820FFE;
                       AND.W #$00FF                         ;8690A9|29FF00  |      ;
                       CMP.W #$0006                         ;8690AC|C90600  |      ;
                       BEQ ++                               ;8690AF|F012    |8690C3;
 
                     + LDA.W $0DFE,X                        ;8690B1|BDFE0D  |820DFE;
                       BIT.W #$0060                         ;8690B4|896000  |      ;
                       BNE ++                               ;8690B7|D00A    |8690C3;
                       LDA.W $0FFE,X                        ;8690B9|BDFE0F  |820FFE;
                       BEQ +                                ;8690BC|F00D    |8690CB;
                       BIT.W #$0D00                         ;8690BE|89000D  |      ;
                       BEQ +++                              ;8690C1|F005    |8690C8;
 
                    ++ LDA.W #$0000                         ;8690C3|A90000  |      ;
                       BRA +                                ;8690C6|8003    |8690CB;
 
                   +++ AND.W #$40FF                         ;8690C8|29FF40  |      ;
 
                     + STA.W $17FE,X                        ;8690CB|9DFE17  |8217FE;
                       LDA.L $7E66CC                        ;8690CE|AFCC667E|7E66CC;
                       BEQ +                                ;8690D2|F00B    |8690DF;
                       LDA.W $1000,X                        ;8690D4|BD0010  |821000;
                       AND.W #$00FF                         ;8690D7|29FF00  |      ;
                       CMP.W #$0006                         ;8690DA|C90600  |      ;
                       BEQ ++                               ;8690DD|F012    |8690F1;
 
                     + LDA.W $0E00,X                        ;8690DF|BD000E  |820E00;
                       BIT.W #$0060                         ;8690E2|896000  |      ;
                       BNE ++                               ;8690E5|D00A    |8690F1;
                       LDA.W $1000,X                        ;8690E7|BD0010  |821000;
                       BEQ +                                ;8690EA|F00D    |8690F9;
                       BIT.W #$0D00                         ;8690EC|89000D  |      ;
                       BEQ +++                              ;8690EF|F005    |8690F6;
 
                    ++ LDA.W #$0000                         ;8690F1|A90000  |      ;
                       BRA +                                ;8690F4|8003    |8690F9;
 
                   +++ AND.W #$40FF                         ;8690F6|29FF40  |      ;
 
                     + STA.W $1800,X                        ;8690F9|9D0018  |821800;
                       LDA.L $7E66CC                        ;8690FC|AFCC667E|7E66CC;
                       BEQ +                                ;869100|F00B    |86910D;
                       LDA.W $1002,X                        ;869102|BD0210  |821002;
                       AND.W #$00FF                         ;869105|29FF00  |      ;
                       CMP.W #$0006                         ;869108|C90600  |      ;
                       BEQ ++                               ;86910B|F012    |86911F;
 
                     + LDA.W $0E02,X                        ;86910D|BD020E  |820E02;
                       BIT.W #$0060                         ;869110|896000  |      ;
                       BNE ++                               ;869113|D00A    |86911F;
                       LDA.W $1002,X                        ;869115|BD0210  |821002;
                       BEQ +                                ;869118|F00D    |869127;
                       BIT.W #$0D00                         ;86911A|89000D  |      ;
                       BEQ +++                              ;86911D|F005    |869124;
 
                    ++ LDA.W #$0000                         ;86911F|A90000  |      ;
                       BRA +                                ;869122|8003    |869127;
 
                   +++ AND.W #$40FF                         ;869124|29FF40  |      ;
 
                     + STA.W $1802,X                        ;869127|9D0218  |821802;
                       LDA.L $7E66CC                        ;86912A|AFCC667E|7E66CC;
                       BEQ +                                ;86912E|F00B    |86913B;
                       LDA.W $1004,X                        ;869130|BD0410  |821004;
                       AND.W #$00FF                         ;869133|29FF00  |      ;
                       CMP.W #$0006                         ;869136|C90600  |      ;
                       BEQ ++                               ;869139|F012    |86914D;
 
                     + LDA.W $0E04,X                        ;86913B|BD040E  |820E04;
                       BIT.W #$0060                         ;86913E|896000  |      ;
                       BNE ++                               ;869141|D00A    |86914D;
                       LDA.W $1004,X                        ;869143|BD0410  |821004;
                       BEQ +                                ;869146|F00D    |869155;
                       BIT.W #$0D00                         ;869148|89000D  |      ;
                       BEQ +++                              ;86914B|F005    |869152;
 
                    ++ LDA.W #$0000                         ;86914D|A90000  |      ;
                       BRA +                                ;869150|8003    |869155;
 
                   +++ AND.W #$40FF                         ;869152|29FF40  |      ;
 
                     + STA.W $1804,X                        ;869155|9D0418  |821804;
                       LDA.L $7E66CC                        ;869158|AFCC667E|7E66CC;
                       BEQ +                                ;86915C|F00B    |869169;
                       LDA.W $1006,X                        ;86915E|BD0610  |821006;
                       AND.W #$00FF                         ;869161|29FF00  |      ;
                       CMP.W #$0006                         ;869164|C90600  |      ;
                       BEQ ++                               ;869167|F012    |86917B;
 
                     + LDA.W $0E06,X                        ;869169|BD060E  |820E06;
                       BIT.W #$0060                         ;86916C|896000  |      ;
                       BNE ++                               ;86916F|D00A    |86917B;
                       LDA.W $1006,X                        ;869171|BD0610  |821006;
                       BEQ +                                ;869174|F00D    |869183;
                       BIT.W #$0D00                         ;869176|89000D  |      ;
                       BEQ +++                              ;869179|F005    |869180;
 
                    ++ LDA.W #$0000                         ;86917B|A90000  |      ;
                       BRA +                                ;86917E|8003    |869183;
 
                   +++ AND.W #$40FF                         ;869180|29FF40  |      ;
 
                     + STA.W $1806,X                        ;869183|9D0618  |821806;
                       LDA.L $7E66CC                        ;869186|AFCC667E|7E66CC;
                       BEQ +                                ;86918A|F00B    |869197;
                       LDA.W $100C,X                        ;86918C|BD0C10  |82100C;
                       AND.W #$00FF                         ;86918F|29FF00  |      ;
                       CMP.W #$0006                         ;869192|C90600  |      ;
                       BEQ ++                               ;869195|F012    |8691A9;
 
                     + LDA.W $0E0C,X                        ;869197|BD0C0E  |820E0C;
                       BIT.W #$0060                         ;86919A|896000  |      ;
                       BNE ++                               ;86919D|D00A    |8691A9;
                       LDA.W $100C,X                        ;86919F|BD0C10  |82100C;
                       BEQ +                                ;8691A2|F00D    |8691B1;
                       BIT.W #$0D00                         ;8691A4|89000D  |      ;
                       BEQ +++                              ;8691A7|F005    |8691AE;
 
                    ++ LDA.W #$0000                         ;8691A9|A90000  |      ;
                       BRA +                                ;8691AC|8003    |8691B1;
 
                   +++ AND.W #$40FF                         ;8691AE|29FF40  |      ;
 
                     + STA.W $180C,X                        ;8691B1|9D0C18  |82180C;
                       LDA.L $7E66CC                        ;8691B4|AFCC667E|7E66CC;
                       BEQ +                                ;8691B8|F00B    |8691C5;
                       LDA.W $100E,X                        ;8691BA|BD0E10  |82100E;
                       AND.W #$00FF                         ;8691BD|29FF00  |      ;
                       CMP.W #$0006                         ;8691C0|C90600  |      ;
                       BEQ ++                               ;8691C3|F012    |8691D7;
 
                     + LDA.W $0E0E,X                        ;8691C5|BD0E0E  |820E0E;
                       BIT.W #$0060                         ;8691C8|896000  |      ;
                       BNE ++                               ;8691CB|D00A    |8691D7;
                       LDA.W $100E,X                        ;8691CD|BD0E10  |82100E;
                       BEQ +                                ;8691D0|F00D    |8691DF;
                       BIT.W #$0D00                         ;8691D2|89000D  |      ;
                       BEQ +++                              ;8691D5|F005    |8691DC;
 
                    ++ LDA.W #$0000                         ;8691D7|A90000  |      ;
                       BRA +                                ;8691DA|8003    |8691DF;
 
                   +++ AND.W #$40FF                         ;8691DC|29FF40  |      ;
 
                     + STA.W $180E,X                        ;8691DF|9D0E18  |82180E;
                       LDA.L $7E66CC                        ;8691E2|AFCC667E|7E66CC;
                       BEQ +                                ;8691E6|F00B    |8691F3;
                       LDA.W $1010,X                        ;8691E8|BD1010  |821010;
                       AND.W #$00FF                         ;8691EB|29FF00  |      ;
                       CMP.W #$0006                         ;8691EE|C90600  |      ;
                       BEQ ++                               ;8691F1|F012    |869205;
 
                     + LDA.W $0E10,X                        ;8691F3|BD100E  |820E10;
                       BIT.W #$0060                         ;8691F6|896000  |      ;
                       BNE ++                               ;8691F9|D00A    |869205;
                       LDA.W $1010,X                        ;8691FB|BD1010  |821010;
                       BEQ +                                ;8691FE|F00D    |86920D;
                       BIT.W #$0D00                         ;869200|89000D  |      ;
                       BEQ +++                              ;869203|F005    |86920A;
 
                    ++ LDA.W #$0000                         ;869205|A90000  |      ;
                       BRA +                                ;869208|8003    |86920D;
 
                   +++ AND.W #$40FF                         ;86920A|29FF40  |      ;
 
                     + STA.W $1810,X                        ;86920D|9D1018  |821810;
                       LDA.L $7E66CC                        ;869210|AFCC667E|7E66CC;
                       BEQ +                                ;869214|F00B    |869221;
                       LDA.W $1012,X                        ;869216|BD1210  |821012;
                       AND.W #$00FF                         ;869219|29FF00  |      ;
                       CMP.W #$0006                         ;86921C|C90600  |      ;
                       BEQ ++                               ;86921F|F012    |869233;
 
                     + LDA.W $0E12,X                        ;869221|BD120E  |820E12;
                       BIT.W #$0060                         ;869224|896000  |      ;
                       BNE ++                               ;869227|D00A    |869233;
                       LDA.W $1012,X                        ;869229|BD1210  |821012;
                       BEQ +                                ;86922C|F00D    |86923B;
                       BIT.W #$0D00                         ;86922E|89000D  |      ;
                       BEQ +++                              ;869231|F005    |869238;
 
                    ++ LDA.W #$0000                         ;869233|A90000  |      ;
                       BRA +                                ;869236|8003    |86923B;
 
                   +++ AND.W #$40FF                         ;869238|29FF40  |      ;
 
                     + STA.W $1812,X                        ;86923B|9D1218  |821812;
                       LDA.L $7E66CC                        ;86923E|AFCC667E|7E66CC;
                       BEQ +                                ;869242|F00B    |86924F;
                       LDA.W $1014,X                        ;869244|BD1410  |821014;
                       AND.W #$00FF                         ;869247|29FF00  |      ;
                       CMP.W #$0006                         ;86924A|C90600  |      ;
                       BEQ ++                               ;86924D|F012    |869261;
 
                     + LDA.W $0E14,X                        ;86924F|BD140E  |820E14;
                       BIT.W #$0060                         ;869252|896000  |      ;
                       BNE ++                               ;869255|D00A    |869261;
                       LDA.W $1014,X                        ;869257|BD1410  |821014;
                       BEQ +                                ;86925A|F00D    |869269;
                       BIT.W #$0D00                         ;86925C|89000D  |      ;
                       BEQ +++                              ;86925F|F005    |869266;
 
                    ++ LDA.W #$0000                         ;869261|A90000  |      ;
                       BRA +                                ;869264|8003    |869269;
 
                   +++ AND.W #$40FF                         ;869266|29FF40  |      ;
 
                     + STA.W $1814,X                        ;869269|9D1418  |821814;
                       LDA.L $7E66CC                        ;86926C|AFCC667E|7E66CC;
                       BEQ +                                ;869270|F00B    |86927D;
                       LDA.W $1016,X                        ;869272|BD1610  |821016;
                       AND.W #$00FF                         ;869275|29FF00  |      ;
                       CMP.W #$0006                         ;869278|C90600  |      ;
                       BEQ ++                               ;86927B|F012    |86928F;
 
                     + LDA.W $0E16,X                        ;86927D|BD160E  |820E16;
                       BIT.W #$0060                         ;869280|896000  |      ;
                       BNE ++                               ;869283|D00A    |86928F;
                       LDA.W $1016,X                        ;869285|BD1610  |821016;
                       BEQ +                                ;869288|F00D    |869297;
                       BIT.W #$0D00                         ;86928A|89000D  |      ;
                       BEQ +++                              ;86928D|F005    |869294;
 
                    ++ LDA.W #$0000                         ;86928F|A90000  |      ;
                       BRA +                                ;869292|8003    |869297;
 
                   +++ AND.W #$40FF                         ;869294|29FF40  |      ;
 
                     + STA.W $1816,X                        ;869297|9D1618  |821816;
                       LDA.L $7E66CC                        ;86929A|AFCC667E|7E66CC;
                       BEQ +                                ;86929E|F00B    |8692AB;
                       LDA.W $101C,X                        ;8692A0|BD1C10  |82101C;
                       AND.W #$00FF                         ;8692A3|29FF00  |      ;
                       CMP.W #$0006                         ;8692A6|C90600  |      ;
                       BEQ ++                               ;8692A9|F012    |8692BD;
 
                     + LDA.W $0E1C,X                        ;8692AB|BD1C0E  |820E1C;
                       BIT.W #$0060                         ;8692AE|896000  |      ;
                       BNE ++                               ;8692B1|D00A    |8692BD;
                       LDA.W $101C,X                        ;8692B3|BD1C10  |82101C;
                       BEQ +                                ;8692B6|F00D    |8692C5;
                       BIT.W #$0D00                         ;8692B8|89000D  |      ;
                       BEQ +++                              ;8692BB|F005    |8692C2;
 
                    ++ LDA.W #$0000                         ;8692BD|A90000  |      ;
                       BRA +                                ;8692C0|8003    |8692C5;
 
                   +++ AND.W #$40FF                         ;8692C2|29FF40  |      ;
 
                     + STA.W $181C,X                        ;8692C5|9D1C18  |82181C;
                       LDA.L $7E66CC                        ;8692C8|AFCC667E|7E66CC;
                       BEQ +                                ;8692CC|F00B    |8692D9;
                       LDA.W $101E,X                        ;8692CE|BD1E10  |82101E;
                       AND.W #$00FF                         ;8692D1|29FF00  |      ;
                       CMP.W #$0006                         ;8692D4|C90600  |      ;
                       BEQ ++                               ;8692D7|F012    |8692EB;
 
                     + LDA.W $0E1E,X                        ;8692D9|BD1E0E  |820E1E;
                       BIT.W #$0060                         ;8692DC|896000  |      ;
                       BNE ++                               ;8692DF|D00A    |8692EB;
                       LDA.W $101E,X                        ;8692E1|BD1E10  |82101E;
                       BEQ +                                ;8692E4|F00D    |8692F3;
                       BIT.W #$0D00                         ;8692E6|89000D  |      ;
                       BEQ +++                              ;8692E9|F005    |8692F0;
 
                    ++ LDA.W #$0000                         ;8692EB|A90000  |      ;
                       BRA +                                ;8692EE|8003    |8692F3;
 
                   +++ AND.W #$40FF                         ;8692F0|29FF40  |      ;
 
                     + STA.W $181E,X                        ;8692F3|9D1E18  |82181E;
                       LDA.L $7E66CC                        ;8692F6|AFCC667E|7E66CC;
                       BEQ +                                ;8692FA|F00B    |869307;
                       LDA.W $1020,X                        ;8692FC|BD2010  |821020;
                       AND.W #$00FF                         ;8692FF|29FF00  |      ;
                       CMP.W #$0006                         ;869302|C90600  |      ;
                       BEQ ++                               ;869305|F012    |869319;
 
                     + LDA.W $0E20,X                        ;869307|BD200E  |820E20;
                       BIT.W #$0060                         ;86930A|896000  |      ;
                       BNE ++                               ;86930D|D00A    |869319;
                       LDA.W $1020,X                        ;86930F|BD2010  |821020;
                       BEQ +                                ;869312|F00D    |869321;
                       BIT.W #$0D00                         ;869314|89000D  |      ;
                       BEQ +++                              ;869317|F005    |86931E;
 
                    ++ LDA.W #$0000                         ;869319|A90000  |      ;
                       BRA +                                ;86931C|8003    |869321;
 
                   +++ AND.W #$40FF                         ;86931E|29FF40  |      ;
 
                     + STA.W $1820,X                        ;869321|9D2018  |821820;
                       LDA.L $7E66CC                        ;869324|AFCC667E|7E66CC;
                       BEQ +                                ;869328|F00B    |869335;
                       LDA.W $1022,X                        ;86932A|BD2210  |821022;
                       AND.W #$00FF                         ;86932D|29FF00  |      ;
                       CMP.W #$0006                         ;869330|C90600  |      ;
                       BEQ ++                               ;869333|F012    |869347;
 
                     + LDA.W $0E22,X                        ;869335|BD220E  |820E22;
                       BIT.W #$0060                         ;869338|896000  |      ;
                       BNE ++                               ;86933B|D00A    |869347;
                       LDA.W $1022,X                        ;86933D|BD2210  |821022;
                       BEQ +                                ;869340|F00D    |86934F;
                       BIT.W #$0D00                         ;869342|89000D  |      ;
                       BEQ +++                              ;869345|F005    |86934C;
 
                    ++ LDA.W #$0000                         ;869347|A90000  |      ;
                       BRA +                                ;86934A|8003    |86934F;
 
                   +++ AND.W #$40FF                         ;86934C|29FF40  |      ;
 
                     + STA.W $1822,X                        ;86934F|9D2218  |821822;
                       LDA.L $7E66CC                        ;869352|AFCC667E|7E66CC;
                       BEQ +                                ;869356|F00B    |869363;
                       LDA.W $1024,X                        ;869358|BD2410  |821024;
                       AND.W #$00FF                         ;86935B|29FF00  |      ;
                       CMP.W #$0006                         ;86935E|C90600  |      ;
                       BEQ ++                               ;869361|F012    |869375;
 
                     + LDA.W $0E24,X                        ;869363|BD240E  |820E24;
                       BIT.W #$0060                         ;869366|896000  |      ;
                       BNE ++                               ;869369|D00A    |869375;
                       LDA.W $1024,X                        ;86936B|BD2410  |821024;
                       BEQ +                                ;86936E|F00D    |86937D;
                       BIT.W #$0D00                         ;869370|89000D  |      ;
                       BEQ +++                              ;869373|F005    |86937A;
 
                    ++ LDA.W #$0000                         ;869375|A90000  |      ;
                       BRA +                                ;869378|8003    |86937D;
 
                   +++ AND.W #$40FF                         ;86937A|29FF40  |      ;
 
                     + STA.W $1824,X                        ;86937D|9D2418  |821824;
                       LDA.L $7E66CC                        ;869380|AFCC667E|7E66CC;
                       BEQ +                                ;869384|F00B    |869391;
                       LDA.W $1026,X                        ;869386|BD2610  |821026;
                       AND.W #$00FF                         ;869389|29FF00  |      ;
                       CMP.W #$0006                         ;86938C|C90600  |      ;
                       BEQ ++                               ;86938F|F012    |8693A3;
 
                     + LDA.W $0E26,X                        ;869391|BD260E  |820E26;
                       BIT.W #$0060                         ;869394|896000  |      ;
                       BNE ++                               ;869397|D00A    |8693A3;
                       LDA.W $1026,X                        ;869399|BD2610  |821026;
                       BEQ +                                ;86939C|F00D    |8693AB;
                       BIT.W #$0D00                         ;86939E|89000D  |      ;
                       BEQ +++                              ;8693A1|F005    |8693A8;
 
                    ++ LDA.W #$0000                         ;8693A3|A90000  |      ;
                       BRA +                                ;8693A6|8003    |8693AB;
 
                   +++ AND.W #$40FF                         ;8693A8|29FF40  |      ;
 
                     + STA.W $1826,X                        ;8693AB|9D2618  |821826;
                       LDA.L $7E66CC                        ;8693AE|AFCC667E|7E66CC;
                       BEQ +                                ;8693B2|F00B    |8693BF;
                       LDA.W $102C,X                        ;8693B4|BD2C10  |82102C;
                       AND.W #$00FF                         ;8693B7|29FF00  |      ;
                       CMP.W #$0006                         ;8693BA|C90600  |      ;
                       BEQ ++                               ;8693BD|F012    |8693D1;
 
                     + LDA.W $0E2C,X                        ;8693BF|BD2C0E  |820E2C;
                       BIT.W #$0060                         ;8693C2|896000  |      ;
                       BNE ++                               ;8693C5|D00A    |8693D1;
                       LDA.W $102C,X                        ;8693C7|BD2C10  |82102C;
                       BEQ +                                ;8693CA|F00D    |8693D9;
                       BIT.W #$0D00                         ;8693CC|89000D  |      ;
                       BEQ +++                              ;8693CF|F005    |8693D6;
 
                    ++ LDA.W #$0000                         ;8693D1|A90000  |      ;
                       BRA +                                ;8693D4|8003    |8693D9;
 
                   +++ AND.W #$40FF                         ;8693D6|29FF40  |      ;
 
                     + STA.W $182C,X                        ;8693D9|9D2C18  |82182C;
                       LDA.L $7E66CC                        ;8693DC|AFCC667E|7E66CC;
                       BEQ +                                ;8693E0|F00B    |8693ED;
                       LDA.W $102E,X                        ;8693E2|BD2E10  |82102E;
                       AND.W #$00FF                         ;8693E5|29FF00  |      ;
                       CMP.W #$0006                         ;8693E8|C90600  |      ;
                       BEQ ++                               ;8693EB|F012    |8693FF;
 
                     + LDA.W $0E2E,X                        ;8693ED|BD2E0E  |820E2E;
                       BIT.W #$0060                         ;8693F0|896000  |      ;
                       BNE ++                               ;8693F3|D00A    |8693FF;
                       LDA.W $102E,X                        ;8693F5|BD2E10  |82102E;
                       BEQ +                                ;8693F8|F00D    |869407;
                       BIT.W #$0D00                         ;8693FA|89000D  |      ;
                       BEQ +++                              ;8693FD|F005    |869404;
 
                    ++ LDA.W #$0000                         ;8693FF|A90000  |      ;
                       BRA +                                ;869402|8003    |869407;
 
                   +++ AND.W #$40FF                         ;869404|29FF40  |      ;
 
                     + STA.W $182E,X                        ;869407|9D2E18  |82182E;
                       LDA.L $7E66CC                        ;86940A|AFCC667E|7E66CC;
                       BEQ +                                ;86940E|F00B    |86941B;
                       LDA.W $1030,X                        ;869410|BD3010  |821030;
                       AND.W #$00FF                         ;869413|29FF00  |      ;
                       CMP.W #$0006                         ;869416|C90600  |      ;
                       BEQ ++                               ;869419|F012    |86942D;
 
                     + LDA.W $0E30,X                        ;86941B|BD300E  |820E30;
                       BIT.W #$0060                         ;86941E|896000  |      ;
                       BNE ++                               ;869421|D00A    |86942D;
                       LDA.W $1030,X                        ;869423|BD3010  |821030;
                       BEQ +                                ;869426|F00D    |869435;
                       BIT.W #$0D00                         ;869428|89000D  |      ;
                       BEQ +++                              ;86942B|F005    |869432;
 
                    ++ LDA.W #$0000                         ;86942D|A90000  |      ;
                       BRA +                                ;869430|8003    |869435;
 
                   +++ AND.W #$40FF                         ;869432|29FF40  |      ;
 
                     + STA.W $1830,X                        ;869435|9D3018  |821830;
                       LDA.L $7E66CC                        ;869438|AFCC667E|7E66CC;
                       BEQ +                                ;86943C|F00B    |869449;
                       LDA.W $1032,X                        ;86943E|BD3210  |821032;
                       AND.W #$00FF                         ;869441|29FF00  |      ;
                       CMP.W #$0006                         ;869444|C90600  |      ;
                       BEQ ++                               ;869447|F012    |86945B;
 
                     + LDA.W $0E32,X                        ;869449|BD320E  |820E32;
                       BIT.W #$0060                         ;86944C|896000  |      ;
                       BNE ++                               ;86944F|D00A    |86945B;
                       LDA.W $1032,X                        ;869451|BD3210  |821032;
                       BEQ +                                ;869454|F00D    |869463;
                       BIT.W #$0D00                         ;869456|89000D  |      ;
                       BEQ +++                              ;869459|F005    |869460;
 
                    ++ LDA.W #$0000                         ;86945B|A90000  |      ;
                       BRA +                                ;86945E|8003    |869463;
 
                   +++ AND.W #$40FF                         ;869460|29FF40  |      ;
 
                     + STA.W $1832,X                        ;869463|9D3218  |821832;
                       LDA.L $7E66CC                        ;869466|AFCC667E|7E66CC;
                       BEQ +                                ;86946A|F00B    |869477;
                       LDA.W $1034,X                        ;86946C|BD3410  |821034;
                       AND.W #$00FF                         ;86946F|29FF00  |      ;
                       CMP.W #$0006                         ;869472|C90600  |      ;
                       BEQ ++                               ;869475|F012    |869489;
 
                     + LDA.W $0E34,X                        ;869477|BD340E  |820E34;
                       BIT.W #$0060                         ;86947A|896000  |      ;
                       BNE ++                               ;86947D|D00A    |869489;
                       LDA.W $1034,X                        ;86947F|BD3410  |821034;
                       BEQ +                                ;869482|F00D    |869491;
                       BIT.W #$0D00                         ;869484|89000D  |      ;
                       BEQ +++                              ;869487|F005    |86948E;
 
                    ++ LDA.W #$0000                         ;869489|A90000  |      ;
                       BRA +                                ;86948C|8003    |869491;
 
                   +++ AND.W #$40FF                         ;86948E|29FF40  |      ;
 
                     + STA.W $1834,X                        ;869491|9D3418  |821834;
                       LDA.L $7E66CC                        ;869494|AFCC667E|7E66CC;
                       BEQ +                                ;869498|F00B    |8694A5;
                       LDA.W $1036,X                        ;86949A|BD3610  |821036;
                       AND.W #$00FF                         ;86949D|29FF00  |      ;
                       CMP.W #$0006                         ;8694A0|C90600  |      ;
                       BEQ ++                               ;8694A3|F012    |8694B7;
 
                     + LDA.W $0E36,X                        ;8694A5|BD360E  |820E36;
                       BIT.W #$0060                         ;8694A8|896000  |      ;
                       BNE ++                               ;8694AB|D00A    |8694B7;
                       LDA.W $1036,X                        ;8694AD|BD3610  |821036;
                       BEQ +                                ;8694B0|F00D    |8694BF;
                       BIT.W #$0D00                         ;8694B2|89000D  |      ;
                       BEQ +++                              ;8694B5|F005    |8694BC;
 
                    ++ LDA.W #$0000                         ;8694B7|A90000  |      ;
                       BRA +                                ;8694BA|8003    |8694BF;
 
                   +++ AND.W #$40FF                         ;8694BC|29FF40  |      ;
 
                     + STA.W $1836,X                        ;8694BF|9D3618  |821836;
                       RTL                                  ;8694C2|6B      |      ;
 
       CODE_FN_8694C3:
                       LDA.W $0364                          ;8694C3|AD6403  |820364;
                       SEC                                  ;8694C6|38      |      ;
                       SBC.W #$0010                         ;8694C7|E91000  |      ;
                       TAY                                  ;8694CA|A8      |      ;
                       LDA.W Board,Y                        ;8694CB|B97C0F  |820F7C;
                       BNE +                                ;8694CE|D01B    |8694EB;
                       LDA.W $0F7E,Y                        ;8694D0|B97E0F  |820F7E;
                       BNE +                                ;8694D3|D016    |8694EB;
                       LDA.W $0F80,Y                        ;8694D5|B9800F  |820F80;
                       BNE +                                ;8694D8|D011    |8694EB;
                       LDA.W $0F82,Y                        ;8694DA|B9820F  |820F82;
                       BNE +                                ;8694DD|D00C    |8694EB;
                       LDA.W $0F84,Y                        ;8694DF|B9840F  |820F84;
                       BNE +                                ;8694E2|D007    |8694EB;
                       LDA.W $0F86,Y                        ;8694E4|B9860F  |820F86;
                       BNE +                                ;8694E7|D002    |8694EB;
                       CLC                                  ;8694E9|18      |      ;
                       RTS                                  ;8694EA|60      |      ;
 
                     + SEC                                  ;8694EB|38      |      ;
                       RTS                                  ;8694EC|60      |      ;
 
 
       CODE_FL_8694ED:
                       JSR.W CODE_FN_8694C3                 ;8694ED|20C394  |8694C3;
                       BCC +                                ;8694F0|9001    |8694F3;
                       RTL                                  ;8694F2|6B      |      ;
 
 
                     + LDA.W $04BE                          ;8694F3|ADBE04  |8204BE;
                       BNE +                                ;8694F6|D00A    |869502;
                       LDA.W $04F8                          ;8694F8|ADF804  |8204F8;
                       BNE +                                ;8694FB|D005    |869502;
                       LDA.W $03EE                          ;8694FD|ADEE03  |8203EE;
                       BEQ ++                               ;869500|F010    |869512;
 
                     + LDX.W $0430                          ;869502|AE3004  |820430;
                       LDA.L $7F1680,X                      ;869505|BF80167F|7F1680;
                       AND.W #$00FF                         ;869509|29FF00  |      ;
                       CMP.W #$0001                         ;86950C|C90100  |      ;
                       BNE ++                               ;86950F|D001    |869512;
                       RTL                                  ;869511|6B      |      ;
 
                    ++ LDX.W $0430                          ;869512|AE3004  |820430;
                       LDA.L $7F1680,X                      ;869515|BF80167F|7F1680;
                       BNE +                                ;869519|D003    |86951E;
                       JMP.W CODE_JP_869652                 ;86951B|4C5296  |869652;
 
 
                     + AND.W #$00FF                         ;86951E|29FF00  |      ;
                       ORA.W #$0400                         ;869521|090004  |      ;
                       STA.W Board,Y                        ;869524|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869527|221D8585|85851D;
                       LDA.W #$0006                         ;86952B|A90600  |      ;
                       STA.W $0D7C,Y                        ;86952E|997C0D  |820D7C;
                       LDA.L $7F0000,X                      ;869531|BF00007F|7F0000;
                       ORA.W #$8000                         ;869535|090080  |      ;
                       TYX                                  ;869538|BB      |      ;
                       STA.L $7E84F6,X                      ;869539|9FF6847E|7E84F6;
                       INY                                  ;86953D|C8      |      ;
                       INY                                  ;86953E|C8      |      ;
                       LDX.W $0430                          ;86953F|AE3004  |820430;
                       LDA.L $7F1682,X                      ;869542|BF82167F|7F1682;
                       BNE +                                ;869546|D003    |86954B;
                       JMP.W CODE_JP_869652                 ;869548|4C5296  |869652;
 
 
                     + AND.W #$00FF                         ;86954B|29FF00  |      ;
                       ORA.W #$0400                         ;86954E|090004  |      ;
                       STA.W Board,Y                        ;869551|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869554|221D8585|85851D;
                       LDA.W #$0006                         ;869558|A90600  |      ;
                       STA.W $0D7C,Y                        ;86955B|997C0D  |820D7C;
                       LDA.L $7F0002,X                      ;86955E|BF02007F|7F0002;
                       ORA.W #$8000                         ;869562|090080  |      ;
                       TYX                                  ;869565|BB      |      ;
                       STA.L $7E84F6,X                      ;869566|9FF6847E|7E84F6;
                       INY                                  ;86956A|C8      |      ;
                       INY                                  ;86956B|C8      |      ;
                       LDX.W $0430                          ;86956C|AE3004  |820430;
                       LDA.L $7F1684,X                      ;86956F|BF84167F|7F1684;
                       BNE +                                ;869573|D003    |869578;
                       JMP.W CODE_JP_869652                 ;869575|4C5296  |869652;
 
 
                     + AND.W #$00FF                         ;869578|29FF00  |      ;
                       ORA.W #$0400                         ;86957B|090004  |      ;
                       STA.W Board,Y                        ;86957E|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869581|221D8585|85851D;
                       LDA.W #$0006                         ;869585|A90600  |      ;
                       STA.W $0D7C,Y                        ;869588|997C0D  |820D7C;
                       LDA.L $7F0004,X                      ;86958B|BF04007F|7F0004;
                       ORA.W #$8000                         ;86958F|090080  |      ;
                       TYX                                  ;869592|BB      |      ;
                       STA.L $7E84F6,X                      ;869593|9FF6847E|7E84F6;
                       INY                                  ;869597|C8      |      ;
                       INY                                  ;869598|C8      |      ;
                       LDX.W $0430                          ;869599|AE3004  |820430;
                       LDA.L $7F1686,X                      ;86959C|BF86167F|7F1686;
                       BNE +                                ;8695A0|D003    |8695A5;
                       JMP.W CODE_JP_869652                 ;8695A2|4C5296  |869652;
 
 
                     + AND.W #$00FF                         ;8695A5|29FF00  |      ;
                       ORA.W #$0400                         ;8695A8|090004  |      ;
                       STA.W Board,Y                        ;8695AB|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8695AE|221D8585|85851D;
                       LDA.W #$0006                         ;8695B2|A90600  |      ;
                       STA.W $0D7C,Y                        ;8695B5|997C0D  |820D7C;
                       LDA.L $7F0006,X                      ;8695B8|BF06007F|7F0006;
                       ORA.W #$8000                         ;8695BC|090080  |      ;
                       TYX                                  ;8695BF|BB      |      ;
                       STA.L $7E84F6,X                      ;8695C0|9FF6847E|7E84F6;
                       INY                                  ;8695C4|C8      |      ;
                       INY                                  ;8695C5|C8      |      ;
                       LDX.W $0430                          ;8695C6|AE3004  |820430;
                       LDA.L $7F1688,X                      ;8695C9|BF88167F|7F1688;
                       BNE +                                ;8695CD|D003    |8695D2;
                       JMP.W CODE_JP_869652                 ;8695CF|4C5296  |869652;
 
 
                     + AND.W #$00FF                         ;8695D2|29FF00  |      ;
                       ORA.W #$0400                         ;8695D5|090004  |      ;
                       STA.W Board,Y                        ;8695D8|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8695DB|221D8585|85851D;
                       LDA.W #$0006                         ;8695DF|A90600  |      ;
                       STA.W $0D7C,Y                        ;8695E2|997C0D  |820D7C;
                       LDA.L $7F0008,X                      ;8695E5|BF08007F|7F0008;
                       ORA.W #$8000                         ;8695E9|090080  |      ;
                       TYX                                  ;8695EC|BB      |      ;
                       STA.L $7E84F6,X                      ;8695ED|9FF6847E|7E84F6;
                       INY                                  ;8695F1|C8      |      ;
                       INY                                  ;8695F2|C8      |      ;
                       LDX.W $0430                          ;8695F3|AE3004  |820430;
                       LDA.L $7F168A,X                      ;8695F6|BF8A167F|7F168A;
                       BNE +                                ;8695FA|D003    |8695FF;
                       JMP.W CODE_JP_869652                 ;8695FC|4C5296  |869652;
 
 
                     + AND.W #$00FF                         ;8695FF|29FF00  |      ;
                       ORA.W #$0400                         ;869602|090004  |      ;
                       STA.W Board,Y                        ;869605|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869608|221D8585|85851D;
                       LDA.W #$0006                         ;86960C|A90600  |      ;
                       STA.W $0D7C,Y                        ;86960F|997C0D  |820D7C;
                       LDA.L $7F000A,X                      ;869612|BF0A007F|7F000A;
                       ORA.W #$8000                         ;869616|090080  |      ;
                       TYX                                  ;869619|BB      |      ;
                       STA.L $7E84F6,X                      ;86961A|9FF6847E|7E84F6;
                       LDX.W $0430                          ;86961E|AE3004  |820430;
                       TDC                                  ;869621|7B      |      ;
                       STA.L $7F1680,X                      ;869622|9F80167F|7F1680;
                       STA.L $7F0000,X                      ;869626|9F00007F|7F0000;
                       STA.L $7F1682,X                      ;86962A|9F82167F|7F1682;
                       STA.L $7F0002,X                      ;86962E|9F02007F|7F0002;
                       STA.L $7F1684,X                      ;869632|9F84167F|7F1684;
                       STA.L $7F0004,X                      ;869636|9F04007F|7F0004;
                       STA.L $7F1686,X                      ;86963A|9F86167F|7F1686;
                       STA.L $7F0006,X                      ;86963E|9F06007F|7F0006;
                       STA.L $7F1688,X                      ;869642|9F88167F|7F1688;
                       STA.L $7F0008,X                      ;869646|9F08007F|7F0008;
                       STA.L $7F168A,X                      ;86964A|9F8A167F|7F168A;
                       STA.L $7F000A,X                      ;86964E|9F0A007F|7F000A;
 
       CODE_JP_869652:
                       LDA.W $0430                          ;869652|AD3004  |820430;
                       CLC                                  ;869655|18      |      ;
                       ADC.W #$000C                         ;869656|690C00  |      ;
                       CMP.W #$0B40                         ;869659|C9400B  |      ;
                       BNE +                                ;86965C|D001    |86965F;
                       TDC                                  ;86965E|7B      |      ;
 
                     + STA.W $0430                          ;86965F|8D3004  |820430;
                       DEC.W $0428                          ;869662|CE2804  |820428;
                       LDA.W #$0001                         ;869665|A90100  |      ;
                       STA.W $0420                          ;869668|8D2004  |820420;
                       RTL                                  ;86966B|6B      |      ;
 
       CODE_FL_86966C:
                       JSR.W CODE_FN_8694C3                 ;86966C|20C394  |8694C3;
                       BCC +                                ;86966F|9001    |869672;
                       RTL                                  ;869671|6B      |      ;
 
 
                     + LDA.W $04C0                          ;869672|ADC004  |8204C0;
                       BNE +                                ;869675|D00A    |869681;
                       LDA.W $04FA                          ;869677|ADFA04  |8204FA;
                       BNE +                                ;86967A|D005    |869681;
                       LDA.W $03F0                          ;86967C|ADF003  |8203F0;
                       BEQ ++                               ;86967F|F010    |869691;
 
                     + LDX.W $0432                          ;869681|AE3204  |820432;
                       LDA.L $7F21C0,X                      ;869684|BFC0217F|7F21C0;
                       AND.W #$00FF                         ;869688|29FF00  |      ;
                       CMP.W #$0001                         ;86968B|C90100  |      ;
                       BNE ++                               ;86968E|D001    |869691;
                       RTL                                  ;869690|6B      |      ;
 
                    ++ LDX.W $0432                          ;869691|AE3204  |820432;
                       LDA.L $7F21C0,X                      ;869694|BFC0217F|7F21C0;
                       BNE +                                ;869698|D003    |86969D;
                       JMP.W CODE_JP_8697D1                 ;86969A|4CD197  |8697D1;
 
 
                     + AND.W #$00FF                         ;86969D|29FF00  |      ;
                       ORA.W #$0400                         ;8696A0|090004  |      ;
                       STA.W Board,Y                        ;8696A3|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8696A6|221D8585|85851D;
                       LDA.W #$0006                         ;8696AA|A90600  |      ;
                       STA.W $0D7C,Y                        ;8696AD|997C0D  |820D7C;
                       LDA.L $7F0B40,X                      ;8696B0|BF400B7F|7F0B40;
                       ORA.W #$8000                         ;8696B4|090080  |      ;
                       TYX                                  ;8696B7|BB      |      ;
                       STA.L $7E84F6,X                      ;8696B8|9FF6847E|7E84F6;
                       INY                                  ;8696BC|C8      |      ;
                       INY                                  ;8696BD|C8      |      ;
                       LDX.W $0432                          ;8696BE|AE3204  |820432;
                       LDA.L $7F21C2,X                      ;8696C1|BFC2217F|7F21C2;
                       BNE +                                ;8696C5|D003    |8696CA;
                       JMP.W CODE_JP_8697D1                 ;8696C7|4CD197  |8697D1;
 
 
                     + AND.W #$00FF                         ;8696CA|29FF00  |      ;
                       ORA.W #$0400                         ;8696CD|090004  |      ;
                       STA.W Board,Y                        ;8696D0|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8696D3|221D8585|85851D;
                       LDA.W #$0006                         ;8696D7|A90600  |      ;
                       STA.W $0D7C,Y                        ;8696DA|997C0D  |820D7C;
                       LDA.L $7F0B42,X                      ;8696DD|BF420B7F|7F0B42;
                       ORA.W #$8000                         ;8696E1|090080  |      ;
                       TYX                                  ;8696E4|BB      |      ;
                       STA.L $7E84F6,X                      ;8696E5|9FF6847E|7E84F6;
                       INY                                  ;8696E9|C8      |      ;
                       INY                                  ;8696EA|C8      |      ;
                       LDX.W $0432                          ;8696EB|AE3204  |820432;
                       LDA.L $7F21C4,X                      ;8696EE|BFC4217F|7F21C4;
                       BNE +                                ;8696F2|D003    |8696F7;
                       JMP.W CODE_JP_8697D1                 ;8696F4|4CD197  |8697D1;
 
 
                     + AND.W #$00FF                         ;8696F7|29FF00  |      ;
                       ORA.W #$0400                         ;8696FA|090004  |      ;
                       STA.W Board,Y                        ;8696FD|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869700|221D8585|85851D;
                       LDA.W #$0006                         ;869704|A90600  |      ;
                       STA.W $0D7C,Y                        ;869707|997C0D  |820D7C;
                       LDA.L $7F0B44,X                      ;86970A|BF440B7F|7F0B44;
                       ORA.W #$8000                         ;86970E|090080  |      ;
                       TYX                                  ;869711|BB      |      ;
                       STA.L $7E84F6,X                      ;869712|9FF6847E|7E84F6;
                       INY                                  ;869716|C8      |      ;
                       INY                                  ;869717|C8      |      ;
                       LDX.W $0432                          ;869718|AE3204  |820432;
                       LDA.L $7F21C6,X                      ;86971B|BFC6217F|7F21C6;
                       BNE +                                ;86971F|D003    |869724;
                       JMP.W CODE_JP_8697D1                 ;869721|4CD197  |8697D1;
 
 
                     + AND.W #$00FF                         ;869724|29FF00  |      ;
                       ORA.W #$0400                         ;869727|090004  |      ;
                       STA.W Board,Y                        ;86972A|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86972D|221D8585|85851D;
                       LDA.W #$0006                         ;869731|A90600  |      ;
                       STA.W $0D7C,Y                        ;869734|997C0D  |820D7C;
                       LDA.L $7F0B46,X                      ;869737|BF460B7F|7F0B46;
                       ORA.W #$8000                         ;86973B|090080  |      ;
                       TYX                                  ;86973E|BB      |      ;
                       STA.L $7E84F6,X                      ;86973F|9FF6847E|7E84F6;
                       INY                                  ;869743|C8      |      ;
                       INY                                  ;869744|C8      |      ;
                       LDX.W $0432                          ;869745|AE3204  |820432;
                       LDA.L $7F21C8,X                      ;869748|BFC8217F|7F21C8;
                       BNE +                                ;86974C|D003    |869751;
                       JMP.W CODE_JP_8697D1                 ;86974E|4CD197  |8697D1;
 
 
                     + AND.W #$00FF                         ;869751|29FF00  |      ;
                       ORA.W #$0400                         ;869754|090004  |      ;
                       STA.W Board,Y                        ;869757|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86975A|221D8585|85851D;
                       LDA.W #$0006                         ;86975E|A90600  |      ;
                       STA.W $0D7C,Y                        ;869761|997C0D  |820D7C;
                       LDA.L $7F0B48,X                      ;869764|BF480B7F|7F0B48;
                       ORA.W #$8000                         ;869768|090080  |      ;
                       TYX                                  ;86976B|BB      |      ;
                       STA.L $7E84F6,X                      ;86976C|9FF6847E|7E84F6;
                       INY                                  ;869770|C8      |      ;
                       INY                                  ;869771|C8      |      ;
                       LDX.W $0432                          ;869772|AE3204  |820432;
                       LDA.L $7F21CA,X                      ;869775|BFCA217F|7F21CA;
                       BNE +                                ;869779|D003    |86977E;
                       JMP.W CODE_JP_8697D1                 ;86977B|4CD197  |8697D1;
 
 
                     + AND.W #$00FF                         ;86977E|29FF00  |      ;
                       ORA.W #$0400                         ;869781|090004  |      ;
                       STA.W Board,Y                        ;869784|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869787|221D8585|85851D;
                       LDA.W #$0006                         ;86978B|A90600  |      ;
                       STA.W $0D7C,Y                        ;86978E|997C0D  |820D7C;
                       LDA.L $7F0B4A,X                      ;869791|BF4A0B7F|7F0B4A;
                       ORA.W #$8000                         ;869795|090080  |      ;
                       TYX                                  ;869798|BB      |      ;
                       STA.L $7E84F6,X                      ;869799|9FF6847E|7E84F6;
                       LDX.W $0432                          ;86979D|AE3204  |820432;
                       TDC                                  ;8697A0|7B      |      ;
                       STA.L $7F21C0,X                      ;8697A1|9FC0217F|7F21C0;
                       STA.L $7F0B40,X                      ;8697A5|9F400B7F|7F0B40;
                       STA.L $7F21C2,X                      ;8697A9|9FC2217F|7F21C2;
                       STA.L $7F0B42,X                      ;8697AD|9F420B7F|7F0B42;
                       STA.L $7F21C4,X                      ;8697B1|9FC4217F|7F21C4;
                       STA.L $7F0B44,X                      ;8697B5|9F440B7F|7F0B44;
                       STA.L $7F21C6,X                      ;8697B9|9FC6217F|7F21C6;
                       STA.L $7F0B46,X                      ;8697BD|9F460B7F|7F0B46;
                       STA.L $7F21C8,X                      ;8697C1|9FC8217F|7F21C8;
                       STA.L $7F0B48,X                      ;8697C5|9F480B7F|7F0B48;
                       STA.L $7F21CA,X                      ;8697C9|9FCA217F|7F21CA;
                       STA.L $7F0B4A,X                      ;8697CD|9F4A0B7F|7F0B4A;
 
       CODE_JP_8697D1:
                       LDA.W $0432                          ;8697D1|AD3204  |820432;
                       CLC                                  ;8697D4|18      |      ;
                       ADC.W #$000C                         ;8697D5|690C00  |      ;
                       CMP.W #$0B40                         ;8697D8|C9400B  |      ;
                       BNE +                                ;8697DB|D001    |8697DE;
                       TDC                                  ;8697DD|7B      |      ;
 
                     + STA.W $0432                          ;8697DE|8D3204  |820432;
                       DEC.W $042A                          ;8697E1|CE2A04  |82042A;
                       LDA.W #$0001                         ;8697E4|A90100  |      ;
                       STA.W $0422                          ;8697E7|8D2204  |820422;
                       RTL                                  ;8697EA|6B      |      ;
 
       CODE_FL_8697EB:
                       JSR.W CODE_FN_8694C3                 ;8697EB|20C394  |8694C3;
                       BCC +                                ;8697EE|9001    |8697F1;
                       RTL                                  ;8697F0|6B      |      ;
 
 
                     + LDX.W $0360                          ;8697F1|AE6003  |820360;
                       LDA.W $0460,X                        ;8697F4|BD6004  |820460;
                       ASL A                                ;8697F7|0A      |      ;
                       STA.B $00                            ;8697F8|8500    |000000;
                       LDA.W $0364                          ;8697FA|AD6403  |820364;
                       SEC                                  ;8697FD|38      |      ;
                       SBC.W #$0010                         ;8697FE|E91000  |      ;
                       CLC                                  ;869801|18      |      ;
                       ADC.B $00                            ;869802|6500    |000000;
                       TAY                                  ;869804|A8      |      ;
                       LDA.W #$0401                         ;869805|A90104  |      ;
                       STA.W Board,Y                        ;869808|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86980B|221D8585|85851D;
                       LDA.W #$0003                         ;86980F|A90300  |      ;
                       STA.W $0D7C,Y                        ;869812|997C0D  |820D7C;
                       TYX                                  ;869815|BB      |      ;
                       LDA.W #$8001                         ;869816|A90180  |      ;
                       STA.L $7E84F6,X                      ;869819|9FF6847E|7E84F6;
                       INY                                  ;86981D|C8      |      ;
                       INY                                  ;86981E|C8      |      ;
                       LDA.W #$0402                         ;86981F|A90204  |      ;
                       STA.W Board,Y                        ;869822|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869825|221D8585|85851D;
                       LDA.W #$0003                         ;869829|A90300  |      ;
                       STA.W $0D7C,Y                        ;86982C|997C0D  |820D7C;
                       TYX                                  ;86982F|BB      |      ;
                       LDA.W #$8001                         ;869830|A90180  |      ;
                       STA.L $7E84F6,X                      ;869833|9FF6847E|7E84F6;
                       INY                                  ;869837|C8      |      ;
                       INY                                  ;869838|C8      |      ;
                       LDA.W #$0403                         ;869839|A90304  |      ;
                       STA.W Board,Y                        ;86983C|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86983F|221D8585|85851D;
                       LDA.W #$0003                         ;869843|A90300  |      ;
                       STA.W $0D7C,Y                        ;869846|997C0D  |820D7C;
                       TYX                                  ;869849|BB      |      ;
                       LDA.W #$8001                         ;86984A|A90180  |      ;
                       STA.L $7E84F6,X                      ;86984D|9FF6847E|7E84F6;
                       LDX.W $0360                          ;869851|AE6003  |820360;
                       DEC.W $0440,X                        ;869854|DE4004  |820440;
                       LDA.W #$0001                         ;869857|A90100  |      ;
                       STA.W $0420,X                        ;86985A|9D2004  |820420;
                       LDA.W $0460,X                        ;86985D|BD6004  |820460;
                       EOR.W #$0003                         ;869860|490300  |      ;
                       STA.W $0460,X                        ;869863|9D6004  |820460;
                       RTL                                  ;869866|6B      |      ;
 
       CODE_FL_869867:
                       JSR.W CODE_FN_8694C3                 ;869867|20C394  |8694C3;
                       BCC +                                ;86986A|9001    |86986D;
                       RTL                                  ;86986C|6B      |      ;
 
 
                     + LDX.W $0360                          ;86986D|AE6003  |820360;
                       LDA.W $0464,X                        ;869870|BD6404  |820464;
                       ASL A                                ;869873|0A      |      ;
                       STA.B $00                            ;869874|8500    |000000;
                       LDA.W $0364                          ;869876|AD6403  |820364;
                       SEC                                  ;869879|38      |      ;
                       SBC.W #$0010                         ;86987A|E91000  |      ;
                       CLC                                  ;86987D|18      |      ;
                       ADC.B $00                            ;86987E|6500    |000000;
                       TAY                                  ;869880|A8      |      ;
                       LDA.W #$0401                         ;869881|A90104  |      ;
                       STA.W Board,Y                        ;869884|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869887|221D8585|85851D;
                       LDA.W #$0004                         ;86988B|A90400  |      ;
                       STA.W $0D7C,Y                        ;86988E|997C0D  |820D7C;
                       TYX                                  ;869891|BB      |      ;
                       LDA.W #$8001                         ;869892|A90180  |      ;
                       STA.L $7E84F6,X                      ;869895|9FF6847E|7E84F6;
                       INY                                  ;869899|C8      |      ;
                       INY                                  ;86989A|C8      |      ;
                       LDA.W #$0404                         ;86989B|A90404  |      ;
                       STA.W Board,Y                        ;86989E|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8698A1|221D8585|85851D;
                       LDA.W #$0004                         ;8698A5|A90400  |      ;
                       STA.W $0D7C,Y                        ;8698A8|997C0D  |820D7C;
                       TYX                                  ;8698AB|BB      |      ;
                       LDA.W #$8001                         ;8698AC|A90180  |      ;
                       STA.L $7E84F6,X                      ;8698AF|9FF6847E|7E84F6;
                       INY                                  ;8698B3|C8      |      ;
                       INY                                  ;8698B4|C8      |      ;
                       LDA.W #$0405                         ;8698B5|A90504  |      ;
                       STA.W Board,Y                        ;8698B8|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8698BB|221D8585|85851D;
                       LDA.W #$0004                         ;8698BF|A90400  |      ;
                       STA.W $0D7C,Y                        ;8698C2|997C0D  |820D7C;
                       TYX                                  ;8698C5|BB      |      ;
                       LDA.W #$8001                         ;8698C6|A90180  |      ;
                       STA.L $7E84F6,X                      ;8698C9|9FF6847E|7E84F6;
                       INY                                  ;8698CD|C8      |      ;
                       INY                                  ;8698CE|C8      |      ;
                       LDA.W #$0403                         ;8698CF|A90304  |      ;
                       STA.W Board,Y                        ;8698D2|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8698D5|221D8585|85851D;
                       LDA.W #$0004                         ;8698D9|A90400  |      ;
                       STA.W $0D7C,Y                        ;8698DC|997C0D  |820D7C;
                       TYX                                  ;8698DF|BB      |      ;
                       LDA.W #$8001                         ;8698E0|A90180  |      ;
                       STA.L $7E84F6,X                      ;8698E3|9FF6847E|7E84F6;
                       LDX.W $0360                          ;8698E7|AE6003  |820360;
                       DEC.W $0448,X                        ;8698EA|DE4804  |820448;
                       LDA.W #$0001                         ;8698ED|A90100  |      ;
                       STA.W $0420,X                        ;8698F0|9D2004  |820420;
                       LDA.W $0464,X                        ;8698F3|BD6404  |820464;
                       CMP.W #$0002                         ;8698F6|C90200  |      ;
                       BNE +                                ;8698F9|D003    |8698FE;
                       LDA.W #$FFFF                         ;8698FB|A9FFFF  |      ;
 
                     + INC A                                ;8698FE|1A      |      ;
                       STA.W $0464,X                        ;8698FF|9D6404  |820464;
                       RTL                                  ;869902|6B      |      ;
 
       CODE_FL_869903:
                       JSR.W CODE_FN_8694C3                 ;869903|20C394  |8694C3;
                       BCC +                                ;869906|9001    |869909;
                       RTL                                  ;869908|6B      |      ;
 
 
                     + LDX.W $0360                          ;869909|AE6003  |820360;
                       LDA.W $0468,X                        ;86990C|BD6804  |820468;
                       ASL A                                ;86990F|0A      |      ;
                       STA.B $00                            ;869910|8500    |000000;
                       LDA.W $0364                          ;869912|AD6403  |820364;
                       SEC                                  ;869915|38      |      ;
                       SBC.W #$0010                         ;869916|E91000  |      ;
                       CLC                                  ;869919|18      |      ;
                       ADC.B $00                            ;86991A|6500    |000000;
                       TAY                                  ;86991C|A8      |      ;
                       LDA.W #$0401                         ;86991D|A90104  |      ;
                       STA.W Board,Y                        ;869920|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869923|221D8585|85851D;
                       LDA.W #$0005                         ;869927|A90500  |      ;
                       STA.W $0D7C,Y                        ;86992A|997C0D  |820D7C;
                       TYX                                  ;86992D|BB      |      ;
                       LDA.W #$8001                         ;86992E|A90180  |      ;
                       STA.L $7E84F6,X                      ;869931|9FF6847E|7E84F6;
                       INY                                  ;869935|C8      |      ;
                       INY                                  ;869936|C8      |      ;
                       LDA.W #$0406                         ;869937|A90604  |      ;
                       STA.W Board,Y                        ;86993A|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86993D|221D8585|85851D;
                       LDA.W #$0005                         ;869941|A90500  |      ;
                       STA.W $0D7C,Y                        ;869944|997C0D  |820D7C;
                       TYX                                  ;869947|BB      |      ;
                       LDA.W #$8001                         ;869948|A90180  |      ;
                       STA.L $7E84F6,X                      ;86994B|9FF6847E|7E84F6;
                       INY                                  ;86994F|C8      |      ;
                       INY                                  ;869950|C8      |      ;
                       LDA.W #$0402                         ;869951|A90204  |      ;
                       STA.W Board,Y                        ;869954|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869957|221D8585|85851D;
                       LDA.W #$0005                         ;86995B|A90500  |      ;
                       STA.W $0D7C,Y                        ;86995E|997C0D  |820D7C;
                       TYX                                  ;869961|BB      |      ;
                       LDA.W #$8001                         ;869962|A90180  |      ;
                       STA.L $7E84F6,X                      ;869965|9FF6847E|7E84F6;
                       INY                                  ;869969|C8      |      ;
                       INY                                  ;86996A|C8      |      ;
                       LDA.W #$0406                         ;86996B|A90604  |      ;
                       STA.W Board,Y                        ;86996E|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869971|221D8585|85851D;
                       LDA.W #$0005                         ;869975|A90500  |      ;
                       STA.W $0D7C,Y                        ;869978|997C0D  |820D7C;
                       TYX                                  ;86997B|BB      |      ;
                       LDA.W #$8001                         ;86997C|A90180  |      ;
                       STA.L $7E84F6,X                      ;86997F|9FF6847E|7E84F6;
                       INY                                  ;869983|C8      |      ;
                       INY                                  ;869984|C8      |      ;
                       LDA.W #$0403                         ;869985|A90304  |      ;
                       STA.W Board,Y                        ;869988|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86998B|221D8585|85851D;
                       LDA.W #$0005                         ;86998F|A90500  |      ;
                       STA.W $0D7C,Y                        ;869992|997C0D  |820D7C;
                       TYX                                  ;869995|BB      |      ;
                       LDA.W #$8001                         ;869996|A90180  |      ;
                       STA.L $7E84F6,X                      ;869999|9FF6847E|7E84F6;
                       LDX.W $0360                          ;86999D|AE6003  |820360;
                       DEC.W $0450,X                        ;8699A0|DE5004  |820450;
                       LDA.W #$0001                         ;8699A3|A90100  |      ;
                       STA.W $0420,X                        ;8699A6|9D2004  |820420;
                       LDA.W $0468,X                        ;8699A9|BD6804  |820468;
                       CMP.W #$0001                         ;8699AC|C90100  |      ;
                       BNE +                                ;8699AF|D003    |8699B4;
                       LDA.W #$FFFF                         ;8699B1|A9FFFF  |      ;
 
                     + INC A                                ;8699B4|1A      |      ;
                       STA.W $0468,X                        ;8699B5|9D6804  |820468;
                       RTL                                  ;8699B8|6B      |      ;
 
       CODE_FL_8699B9:
                       JSR.W CODE_FN_8694C3                 ;8699B9|20C394  |8694C3;
                       BCC +                                ;8699BC|9001    |8699BF;
                       RTL                                  ;8699BE|6B      |      ;
 
 
                     + LDA.W #$0401                         ;8699BF|A90104  |      ;
                       STA.W Board,Y                        ;8699C2|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8699C5|221D8585|85851D;
                       LDA.W #$0006                         ;8699C9|A90600  |      ;
                       STA.W $0D7C,Y                        ;8699CC|997C0D  |820D7C;
                       TYX                                  ;8699CF|BB      |      ;
                       LDA.W #$8001                         ;8699D0|A90180  |      ;
                       STA.L $7E84F6,X                      ;8699D3|9FF6847E|7E84F6;
                       INY                                  ;8699D7|C8      |      ;
                       INY                                  ;8699D8|C8      |      ;
                       LDA.W #$0406                         ;8699D9|A90604  |      ;
                       STA.W Board,Y                        ;8699DC|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8699DF|221D8585|85851D;
                       LDA.W #$0006                         ;8699E3|A90600  |      ;
                       STA.W $0D7C,Y                        ;8699E6|997C0D  |820D7C;
                       TYX                                  ;8699E9|BB      |      ;
                       LDA.W #$8001                         ;8699EA|A90180  |      ;
                       STA.L $7E84F6,X                      ;8699ED|9FF6847E|7E84F6;
                       INY                                  ;8699F1|C8      |      ;
                       INY                                  ;8699F2|C8      |      ;
                       LDA.W #$0404                         ;8699F3|A90404  |      ;
                       STA.W Board,Y                        ;8699F6|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;8699F9|221D8585|85851D;
                       LDA.W #$0006                         ;8699FD|A90600  |      ;
                       STA.W $0D7C,Y                        ;869A00|997C0D  |820D7C;
                       TYX                                  ;869A03|BB      |      ;
                       LDA.W #$8001                         ;869A04|A90180  |      ;
                       STA.L $7E84F6,X                      ;869A07|9FF6847E|7E84F6;
                       INY                                  ;869A0B|C8      |      ;
                       INY                                  ;869A0C|C8      |      ;
                       LDA.W #$0405                         ;869A0D|A90504  |      ;
                       STA.W Board,Y                        ;869A10|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869A13|221D8585|85851D;
                       LDA.W #$0006                         ;869A17|A90600  |      ;
                       STA.W $0D7C,Y                        ;869A1A|997C0D  |820D7C;
                       TYX                                  ;869A1D|BB      |      ;
                       LDA.W #$8001                         ;869A1E|A90180  |      ;
                       STA.L $7E84F6,X                      ;869A21|9FF6847E|7E84F6;
                       INY                                  ;869A25|C8      |      ;
                       INY                                  ;869A26|C8      |      ;
                       LDA.W #$0406                         ;869A27|A90604  |      ;
                       STA.W Board,Y                        ;869A2A|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869A2D|221D8585|85851D;
                       LDA.W #$0006                         ;869A31|A90600  |      ;
                       STA.W $0D7C,Y                        ;869A34|997C0D  |820D7C;
                       TYX                                  ;869A37|BB      |      ;
                       LDA.W #$8001                         ;869A38|A90180  |      ;
                       STA.L $7E84F6,X                      ;869A3B|9FF6847E|7E84F6;
                       INY                                  ;869A3F|C8      |      ;
                       INY                                  ;869A40|C8      |      ;
                       LDA.W #$0403                         ;869A41|A90304  |      ;
                       STA.W Board,Y                        ;869A44|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869A47|221D8585|85851D;
                       LDA.W #$0006                         ;869A4B|A90600  |      ;
                       STA.W $0D7C,Y                        ;869A4E|997C0D  |820D7C;
                       TYX                                  ;869A51|BB      |      ;
                       LDA.W #$8001                         ;869A52|A90180  |      ;
                       STA.L $7E84F6,X                      ;869A55|9FF6847E|7E84F6;
                       LDX.W $0360                          ;869A59|AE6003  |820360;
                       DEC.W $0458,X                        ;869A5C|DE5804  |820458;
                       LDA.W #$0001                         ;869A5F|A90100  |      ;
                       STA.W $0420,X                        ;869A62|9D2004  |820420;
                       RTL                                  ;869A65|6B      |      ;
 
       CODE_FL_869A66:
                       JSR.W CODE_FN_8694C3                 ;869A66|20C394  |8694C3;
                       BCC +                                ;869A69|9001    |869A6C;
                       RTL                                  ;869A6B|6B      |      ;
 
 
                     + LDA.W #$0801                         ;869A6C|A90108  |      ;
                       STA.W Board,Y                        ;869A6F|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869A72|221D8585|85851D;
                       LDA.W #$0006                         ;869A76|A90600  |      ;
                       STA.W $0D7C,Y                        ;869A79|997C0D  |820D7C;
                       TYX                                  ;869A7C|BB      |      ;
                       LDA.W #$8001                         ;869A7D|A90180  |      ;
                       STA.L $7E84F6,X                      ;869A80|9FF6847E|7E84F6;
                       INY                                  ;869A84|C8      |      ;
                       INY                                  ;869A85|C8      |      ;
                       LDA.W #$0802                         ;869A86|A90208  |      ;
                       STA.W Board,Y                        ;869A89|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869A8C|221D8585|85851D;
                       LDA.W #$0006                         ;869A90|A90600  |      ;
                       STA.W $0D7C,Y                        ;869A93|997C0D  |820D7C;
                       TYX                                  ;869A96|BB      |      ;
                       LDA.W #$8001                         ;869A97|A90180  |      ;
                       STA.L $7E84F6,X                      ;869A9A|9FF6847E|7E84F6;
                       INY                                  ;869A9E|C8      |      ;
                       INY                                  ;869A9F|C8      |      ;
                       LDA.W #$0802                         ;869AA0|A90208  |      ;
                       STA.W Board,Y                        ;869AA3|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869AA6|221D8585|85851D;
                       LDA.W #$0006                         ;869AAA|A90600  |      ;
                       STA.W $0D7C,Y                        ;869AAD|997C0D  |820D7C;
                       TYX                                  ;869AB0|BB      |      ;
                       LDA.W #$8001                         ;869AB1|A90180  |      ;
                       STA.L $7E84F6,X                      ;869AB4|9FF6847E|7E84F6;
                       INY                                  ;869AB8|C8      |      ;
                       INY                                  ;869AB9|C8      |      ;
                       LDA.W #$0802                         ;869ABA|A90208  |      ;
                       STA.W Board,Y                        ;869ABD|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869AC0|221D8585|85851D;
                       LDA.W #$0006                         ;869AC4|A90600  |      ;
                       STA.W $0D7C,Y                        ;869AC7|997C0D  |820D7C;
                       TYX                                  ;869ACA|BB      |      ;
                       LDA.W #$8001                         ;869ACB|A90180  |      ;
                       STA.L $7E84F6,X                      ;869ACE|9FF6847E|7E84F6;
                       INY                                  ;869AD2|C8      |      ;
                       INY                                  ;869AD3|C8      |      ;
                       LDA.W #$0802                         ;869AD4|A90208  |      ;
                       STA.W Board,Y                        ;869AD7|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869ADA|221D8585|85851D;
                       LDA.W #$0006                         ;869ADE|A90600  |      ;
                       STA.W $0D7C,Y                        ;869AE1|997C0D  |820D7C;
                       TYX                                  ;869AE4|BB      |      ;
                       LDA.W #$8001                         ;869AE5|A90180  |      ;
                       STA.L $7E84F6,X                      ;869AE8|9FF6847E|7E84F6;
                       INY                                  ;869AEC|C8      |      ;
                       INY                                  ;869AED|C8      |      ;
                       LDA.W #$0803                         ;869AEE|A90308  |      ;
                       STA.W Board,Y                        ;869AF1|997C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;869AF4|221D8585|85851D;
                       LDA.W #$0006                         ;869AF8|A90600  |      ;
                       STA.W $0D7C,Y                        ;869AFB|997C0D  |820D7C;
                       TYX                                  ;869AFE|BB      |      ;
                       LDA.W #$8001                         ;869AFF|A90180  |      ;
                       STA.L $7E84F6,X                      ;869B02|9FF6847E|7E84F6;
                       LDX.W $0360                          ;869B06|AE6003  |820360;
                       DEC.W $046C,X                        ;869B09|DE6C04  |82046C;
                       LDA.W #$0001                         ;869B0C|A90100  |      ;
                       STA.W $0420,X                        ;869B0F|9D2004  |820420;
                       RTL                                  ;869B12|6B      |      ;
 
       CODE_FL_869B13:
                       LDA.W #$000C                         ;869B13|A90C00  |      ;
                       STA.W $03FC                          ;869B16|8DFC03  |8203FC;
                       LDA.W #$000D                         ;869B19|A90D00  |      ;
                       STA.W $03FA                          ;869B1C|8DFA03  |8203FA;
                       LDA.W $0364                          ;869B1F|AD6403  |820364;
                       CLC                                  ;869B22|18      |      ;
                       ADC.W #$00A0                         ;869B23|69A000  |      ;
                       STA.W $0394                          ;869B26|8D9403  |820394;
                       TAY                                  ;869B29|A8      |      ;
 
       CODE_JP_869B2A:
                       LDA.W Board,Y                        ;869B2A|B97C0F  |820F7C;
                       BIT.W #$0C00                         ;869B2D|89000C  |      ;
                       BEQ +                                ;869B30|F027    |869B59;
                       LDA.W $0D7C,Y                        ;869B32|B97C0D  |820D7C;
                       BIT.W #$0020                         ;869B35|892000  |      ;
                       BEQ ++                               ;869B38|F003    |869B3D;
                       JMP.W CODE_JP_869BE8                 ;869B3A|4CE89B  |869BE8;
 
                    ++ AND.W #$000F                         ;869B3D|290F00  |      ;
                       ASL A                                ;869B40|0A      |      ;
                       TAX                                  ;869B41|AA      |      ;
                       JSR.W (PTR16_869C00,X)               ;869B42|FC009C  |869C00;
                       LDA.W $0D7C,Y                        ;869B45|B97C0D  |820D7C;
                       AND.W #$000F                         ;869B48|290F00  |      ;
                       CMP.W #$0003                         ;869B4B|C90300  |      ;
                       BEQ ++                               ;869B4E|F003    |869B53;
                       JMP.W CODE_JP_869BE8                 ;869B50|4CE89B  |869BE8;
 
                    ++ INY                                  ;869B53|C8      |      ;
                       INY                                  ;869B54|C8      |      ;
                       INY                                  ;869B55|C8      |      ;
                       INY                                  ;869B56|C8      |      ;
                       BRA ++                               ;869B57|8038    |869B91;
 
                     + INY                                  ;869B59|C8      |      ;
                       INY                                  ;869B5A|C8      |      ;
                       LDA.W Board,Y                        ;869B5B|B97C0F  |820F7C;
                       BIT.W #$0C00                         ;869B5E|89000C  |      ;
                       BEQ +                                ;869B61|F012    |869B75;
                       LDA.W $0D7C,Y                        ;869B63|B97C0D  |820D7C;
                       BIT.W #$0020                         ;869B66|892000  |      ;
                       BNE CODE_JP_869BE8                   ;869B69|D07D    |869BE8;
                       AND.W #$000F                         ;869B6B|290F00  |      ;
                       ASL A                                ;869B6E|0A      |      ;
                       TAX                                  ;869B6F|AA      |      ;
                       JSR.W (PTR16_869C00,X)               ;869B70|FC009C  |869C00;
                       BRA CODE_JP_869BE8                   ;869B73|8073    |869BE8;
 
                     + INY                                  ;869B75|C8      |      ;
                       INY                                  ;869B76|C8      |      ;
                       LDA.W Board,Y                        ;869B77|B97C0F  |820F7C;
                       BIT.W #$0C00                         ;869B7A|89000C  |      ;
                       BEQ ++                               ;869B7D|F012    |869B91;
                       LDA.W $0D7C,Y                        ;869B7F|B97C0D  |000D7C;
                       BIT.W #$0020                         ;869B82|892000  |      ;
                       BNE CODE_JP_869BE8                   ;869B85|D061    |869BE8;
                       AND.W #$000F                         ;869B87|290F00  |      ;
                       ASL A                                ;869B8A|0A      |      ;
                       TAX                                  ;869B8B|AA      |      ;
                       JSR.W (PTR16_869C00,X)               ;869B8C|FC009C  |869C00;
                       BRA CODE_JP_869BE8                   ;869B8F|8057    |869BE8;
 
                    ++ INY                                  ;869B91|C8      |      ;
                       INY                                  ;869B92|C8      |      ;
                       LDA.W Board,Y                        ;869B93|B97C0F  |820F7C;
                       BIT.W #$0C00                         ;869B96|89000C  |      ;
                       BNE +                                ;869B99|D003    |869B9E;
                       JMP.W CODE_JP_869BE8                 ;869B9B|4CE89B  |869BE8;
 
                     + LDA.W $0D7C,Y                        ;869B9E|B97C0D  |820D7C;
                       BIT.W #$0020                         ;869BA1|892000  |      ;
                       BNE CODE_JP_869BE8                   ;869BA4|D042    |869BE8;
                       AND.W #$000F                         ;869BA6|290F00  |      ;
                       ASL A                                ;869BA9|0A      |      ;
                       TAX                                  ;869BAA|AA      |      ;
                       JSR.W (PTR16_869C00,X)               ;869BAB|FC009C  |869C00;
                       BRA CODE_JP_869BE8                   ;869BAE|8038    |869BE8;
                       INY                                  ;869BB0|C8      |      ;
                       INY                                  ;869BB1|C8      |      ;
                       LDA.W Board,Y                        ;869BB2|B97C0F  |820F7C;
                       BIT.W #$0C00                         ;869BB5|89000C  |      ;
                       BEQ +                                ;869BB8|F012    |869BCC;
                       LDA.W $0D7C,Y                        ;869BBA|B97C0D  |820D7C;
                       BIT.W #$0020                         ;869BBD|892000  |      ;
                       BNE CODE_JP_869BE8                   ;869BC0|D026    |869BE8;
                       AND.W #$000F                         ;869BC2|290F00  |      ;
                       ASL A                                ;869BC5|0A      |      ;
                       TAX                                  ;869BC6|AA      |      ;
                       JSR.W (PTR16_869C00,X)               ;869BC7|FC009C  |869C00;
                       BRA CODE_JP_869BE8                   ;869BCA|801C    |869BE8;
 
 
                     + INY                                  ;869BCC|C8      |      ;
                       INY                                  ;869BCD|C8      |      ;
                       LDA.W Board,Y                        ;869BCE|B97C0F  |820F7C;
                       BIT.W #$0C00                         ;869BD1|89000C  |      ;
                       BEQ CODE_JP_869BE8                   ;869BD4|F012    |869BE8;
                       LDA.W $0D7C,Y                        ;869BD6|B97C0D  |820D7C;
                       BIT.W #$0020                         ;869BD9|892000  |      ;
                       BNE CODE_JP_869BE8                   ;869BDC|D00A    |869BE8;
                       AND.W #$000F                         ;869BDE|290F00  |      ;
                       ASL A                                ;869BE1|0A      |      ;
                       TAX                                  ;869BE2|AA      |      ;
                       JSR.W (PTR16_869C00,X)               ;869BE3|FC009C  |869C00;
                       BRA CODE_JP_869BE8                   ;869BE6|8000    |869BE8;
 
 
       CODE_JP_869BE8:
                       DEC.W $03FC                          ;869BE8|CEFC03  |8203FC;
                       BEQ +                                ;869BEB|F011    |869BFE;
                       LDA.W $0394                          ;869BED|AD9403  |820394;
                       SEC                                  ;869BF0|38      |      ;
                       SBC.W #$0010                         ;869BF1|E91000  |      ;
                       STA.W $0394                          ;869BF4|8D9403  |820394;
                       TAY                                  ;869BF7|A8      |      ;
                       DEC.W $03FA                          ;869BF8|CEFA03  |8203FA;
                       JMP.W CODE_JP_869B2A                 ;869BFB|4C2A9B  |869B2A;
 
                     + RTL                                  ;869BFE|6B      |      ;
 
          CODE_869BFF:
                       RTS                                  ;869BFF|60      |      ;
         PTR16_869C00:
                       dw CODE_869BFF                       ;869C00|        |869BFF;
                       dw CODE_869BFF                       ;869C02|        |869BFF;
                       dw CODE_869BFF                       ;869C04|        |869BFF;
                       dw CODE_869C0E                       ;869C06|        |869C0E;
                       dw CODE_869D19                       ;869C08|        |869D19;
                       dw CODE_869E7A                       ;869C0A|        |869E7A;
                       dw CODE_86A031                       ;869C0C|        |86A031;
 
          CODE_869C0E:
                       LDA.W $138C,Y                        ;869C0E|B98C13  |82138C;
                       BEQ +                                ;869C11|F003    |869C16;
                       JMP.W CODE_JP_869CD8                 ;869C13|4CD89C  |869CD8;
 
                     + LDA.W $138E,Y                        ;869C16|B98E13  |82138E;
                       BEQ +                                ;869C19|F003    |869C1E;
                       JMP.W CODE_JP_869CD8                 ;869C1B|4CD89C  |869CD8;
 
                     + LDA.W $1390,Y                        ;869C1E|B99013  |821390;
                       BEQ +                                ;869C21|F003    |869C26;
                       JMP.W CODE_JP_869CD8                 ;869C23|4CD89C  |869CD8;
 
                     + LDA.W $0F8C,Y                        ;869C26|B98C0F  |820F8C;
                       BEQ +                                ;869C29|F003    |869C2E;
                       JMP.W CODE_JP_869C41                 ;869C2B|4C419C  |869C41;
 
                     + LDA.W $0F8E,Y                        ;869C2E|B98E0F  |820F8E;
                       BEQ +                                ;869C31|F003    |869C36;
                       JMP.W CODE_JP_869C41                 ;869C33|4C419C  |869C41;
 
                     + LDA.W $0F90,Y                        ;869C36|B9900F  |820F90;
                       BEQ +                                ;869C39|F003    |869C3E;
                       JMP.W CODE_JP_869C41                 ;869C3B|4C419C  |869C41;
 
                     + JMP.W CODE_JP_869CB3                 ;869C3E|4CB39C  |869CB3;
 
       CODE_JP_869C41:
                       LDA.W $0D8C,Y                        ;869C41|B98C0D  |820D8C;
                       BIT.W #$0040                         ;869C44|894000  |      ;
                       BNE +                                ;869C47|D003    |869C4C;
                       JMP.W CODE_JP_869CD8                 ;869C49|4CD89C  |869CD8;
 
                     + BIT.W #$0020                         ;869C4C|892000  |      ;
                       BEQ +                                ;869C4F|F003    |869C54;
                       JMP.W CODE_JP_869CD8                 ;869C51|4CD89C  |869CD8;
 
                     + LDA.W $0D8E,Y                        ;869C54|B98E0D  |820D8E;
                       BIT.W #$0040                         ;869C57|894000  |      ;
                       BNE +                                ;869C5A|D003    |869C5F;
                       JMP.W CODE_JP_869CD8                 ;869C5C|4CD89C  |869CD8;
 
                     + BIT.W #$0020                         ;869C5F|892000  |      ;
                       BEQ +                                ;869C62|F003    |869C67;
                       JMP.W CODE_JP_869CD8                 ;869C64|4CD89C  |869CD8;
 
 
                     + LDA.W $0D90,Y                        ;869C67|B9900D  |820D90;
                       BIT.W #$0040                         ;869C6A|894000  |      ;
                       BNE +                                ;869C6D|D003    |869C72;
                       JMP.W CODE_JP_869CD8                 ;869C6F|4CD89C  |869CD8;
 
                     + BIT.W #$0020                         ;869C72|892000  |      ;
                       BEQ +                                ;869C75|F003    |869C7A;
                       JMP.W CODE_JP_869CD8                 ;869C77|4CD89C  |869CD8;
 
 
                     + LDA.W $0F8C,Y                        ;869C7A|B98C0F  |820F8C;
                       BIT.W #$2100                         ;869C7D|890021  |      ;
                       BEQ +                                ;869C80|F003    |869C85;
                       JMP.W CODE_JP_869CD8                 ;869C82|4CD89C  |869CD8;
 
                     + CMP.W #$00FF                         ;869C85|C9FF00  |      ;
                       BNE +                                ;869C88|D003    |869C8D;
                       JMP.W CODE_JP_869CD8                 ;869C8A|4CD89C  |869CD8;
 
                     + LDA.W $0F8E,Y                        ;869C8D|B98E0F  |820F8E;
                       BIT.W #$2100                         ;869C90|890021  |      ;
                       BEQ +                                ;869C93|F003    |869C98;
                       JMP.W CODE_JP_869CD8                 ;869C95|4CD89C  |869CD8;
 
                     + CMP.W #$00FF                         ;869C98|C9FF00  |      ;
                       BNE +                                ;869C9B|D003    |869CA0;
                       JMP.W CODE_JP_869CD8                 ;869C9D|4CD89C  |869CD8;
 
                     + LDA.W $0F90,Y                        ;869CA0|B9900F  |820F90;
                       BIT.W #$2100                         ;869CA3|890021  |      ;
                       BEQ +                                ;869CA6|F003    |869CAB;
                       JMP.W CODE_JP_869CD8                 ;869CA8|4CD89C  |869CD8;
 
                     + CMP.W #$00FF                         ;869CAB|C9FF00  |      ;
                       BNE CODE_JP_869CB3                   ;869CAE|D003    |869CB3;
                       JMP.W CODE_JP_869CD8                 ;869CB0|4CD89C  |869CD8;
 
 
       CODE_JP_869CB3:
                       LDA.W $0D7C,Y                        ;869CB3|B97C0D  |820D7C;
                       ORA.W #$0040                         ;869CB6|094000  |      ;
                       STA.W $0D7C,Y                        ;869CB9|997C0D  |820D7C;
                       JSR.W CODE_FN_86A4A2                 ;869CBC|20A2A4  |86A4A2;
                       LDA.W $0D7E,Y                        ;869CBF|B97E0D  |820D7E;
                       ORA.W #$0040                         ;869CC2|094000  |      ;
                       STA.W $0D7E,Y                        ;869CC5|997E0D  |820D7E;
                       JSR.W CODE_FN_86A4CD                 ;869CC8|20CDA4  |86A4CD;
                       LDA.W $0D80,Y                        ;869CCB|B9800D  |820D80;
                       ORA.W #$0040                         ;869CCE|094000  |      ;
                       STA.W $0D80,Y                        ;869CD1|99800D  |820D80;
                       JSR.W CODE_FN_86A4F8                 ;869CD4|20F8A4  |86A4F8;
                       RTS                                  ;869CD7|60      |      ;
 
       CODE_JP_869CD8:
                       LDA.W $0D7C,Y                        ;869CD8|B97C0D  |820D7C;
                       AND.W #$FFBF                         ;869CDB|29BFFF  |      ;
                       STA.W $0D7C,Y                        ;869CDE|997C0D  |820D7C;
                       LDA.W $0D7E,Y                        ;869CE1|B97E0D  |820D7E;
                       AND.W #$FFBF                         ;869CE4|29BFFF  |      ;
                       STA.W $0D7E,Y                        ;869CE7|997E0D  |820D7E;
                       LDA.W $0D80,Y                        ;869CEA|B9800D  |820D80;
                       AND.W #$FFBF                         ;869CED|29BFFF  |      ;
                       STA.W $0D80,Y                        ;869CF0|99800D  |820D80;
                       JSR.W CODE_FN_86A286                 ;869CF3|2086A2  |86A286;
                       TYX                                  ;869CF6|BB      |      ;
                       LDA.L $7E84F6,X                      ;869CF7|BFF6847E|7E84F6;
                       AND.W #$7FFF                         ;869CFB|29FF7F  |      ;
                       STA.L $7E84F6,X                      ;869CFE|9FF6847E|7E84F6;
                       LDA.L $7E84F8,X                      ;869D02|BFF8847E|7E84F8;
                       AND.W #$7FFF                         ;869D06|29FF7F  |      ;
                       STA.L $7E84F8,X                      ;869D09|9FF8847E|7E84F8;
                       LDA.L $7E84FA,X                      ;869D0D|BFFA847E|7E84FA;
                       AND.W #$7FFF                         ;869D11|29FF7F  |      ;
                       STA.L $7E84FA,X                      ;869D14|9FFA847E|7E84FA;
                       RTS                                  ;869D18|60      |      ;
 
          CODE_869D19:
                       LDA.W $138C,Y                        ;869D19|B98C13  |82138C;
                       BEQ +                                ;869D1C|F003    |869D21;
                       JMP.W CODE_JP_869E25                 ;869D1E|4C259E  |869E25;
 
                     + LDA.W $138E,Y                        ;869D21|B98E13  |82138E;
                       BEQ +                                ;869D24|F003    |869D29;
                       JMP.W CODE_JP_869E25                 ;869D26|4C259E  |869E25;
 
                     + LDA.W $1390,Y                        ;869D29|B99013  |821390;
                       BEQ +                                ;869D2C|F003    |869D31;
                       JMP.W CODE_JP_869E25                 ;869D2E|4C259E  |869E25;
 
                     + LDA.W $1392,Y                        ;869D31|B99213  |821392;
                       BEQ +                                ;869D34|F003    |869D39;
                       JMP.W CODE_JP_869E25                 ;869D36|4C259E  |869E25;
 
                     + LDA.W $0F8C,Y                        ;869D39|B98C0F  |820F8C;
                       BEQ +                                ;869D3C|F003    |869D41;
                       JMP.W CODE_JP_869D5C                 ;869D3E|4C5C9D  |869D5C;
 
                     + LDA.W $0F8E,Y                        ;869D41|B98E0F  |820F8E;
                       BEQ +                                ;869D44|F003    |869D49;
                       JMP.W CODE_JP_869D5C                 ;869D46|4C5C9D  |869D5C;
 
                     + LDA.W $0F90,Y                        ;869D49|B9900F  |820F90;
                       BEQ +                                ;869D4C|F003    |869D51;
                       JMP.W CODE_JP_869D5C                 ;869D4E|4C5C9D  |869D5C;
 
                     + LDA.W $0F92,Y                        ;869D51|B9920F  |820F92;
                       BEQ +                                ;869D54|F003    |869D59;
                       JMP.W CODE_JP_869D5C                 ;869D56|4C5C9D  |869D5C;
 
                     + JMP.W CODE_JP_869DF4                 ;869D59|4CF49D  |869DF4;
 
       CODE_JP_869D5C:
                       LDA.W $0D8C,Y                        ;869D5C|B98C0D  |820D8C;
                       BIT.W #$0040                         ;869D5F|894000  |      ;
                       BNE +                                ;869D62|D003    |869D67;
                       JMP.W CODE_JP_869E25                 ;869D64|4C259E  |869E25;
 
                     + BIT.W #$0020                         ;869D67|892000  |      ;
                       BEQ +                                ;869D6A|F003    |869D6F;
                       JMP.W CODE_JP_869E25                 ;869D6C|4C259E  |869E25;
 
                     + LDA.W $0D8E,Y                        ;869D6F|B98E0D  |820D8E;
                       BIT.W #$0040                         ;869D72|894000  |      ;
                       BNE +                                ;869D75|D003    |869D7A;
                       JMP.W CODE_JP_869E25                 ;869D77|4C259E  |869E25;
 
                     + BIT.W #$0020                         ;869D7A|892000  |      ;
                       BEQ +                                ;869D7D|F003    |869D82;
                       JMP.W CODE_JP_869E25                 ;869D7F|4C259E  |869E25;
 
                     + LDA.W $0D90,Y                        ;869D82|B9900D  |820D90;
                       BIT.W #$0040                         ;869D85|894000  |      ;
                       BNE +                                ;869D88|D003    |869D8D;
                       JMP.W CODE_JP_869E25                 ;869D8A|4C259E  |869E25;
 
                     + BIT.W #$0020                         ;869D8D|892000  |      ;
                       BEQ +                                ;869D90|F003    |869D95;
                       JMP.W CODE_JP_869E25                 ;869D92|4C259E  |869E25;
 
                     + LDA.W $0D92,Y                        ;869D95|B9920D  |820D92;
                       BIT.W #$0040                         ;869D98|894000  |      ;
                       BNE +                                ;869D9B|D003    |869DA0;
                       JMP.W CODE_JP_869E25                 ;869D9D|4C259E  |869E25;
 
                     + BIT.W #$0020                         ;869DA0|892000  |      ;
                       BEQ +                                ;869DA3|F003    |869DA8;
                       JMP.W CODE_JP_869E25                 ;869DA5|4C259E  |869E25;
 
                     + LDA.W $0F8C,Y                        ;869DA8|B98C0F  |820F8C;
                       BIT.W #$2100                         ;869DAB|890021  |      ;
                       BEQ +                                ;869DAE|F003    |869DB3;
                       JMP.W CODE_JP_869E25                 ;869DB0|4C259E  |869E25;
 
                     + CMP.W #$00FF                         ;869DB3|C9FF00  |      ;
                       BNE +                                ;869DB6|D003    |869DBB;
                       JMP.W CODE_JP_869E25                 ;869DB8|4C259E  |869E25;
 
                     + LDA.W $0F8E,Y                        ;869DBB|B98E0F  |820F8E;
                       BIT.W #$2100                         ;869DBE|890021  |      ;
                       BEQ +                                ;869DC1|F003    |869DC6;
                       JMP.W CODE_JP_869E25                 ;869DC3|4C259E  |869E25;
 
                     + CMP.W #$00FF                         ;869DC6|C9FF00  |      ;
                       BNE +                                ;869DC9|D003    |869DCE;
                       JMP.W CODE_JP_869E25                 ;869DCB|4C259E  |869E25;
 
                     + LDA.W $0F90,Y                        ;869DCE|B9900F  |820F90;
                       BIT.W #$2100                         ;869DD1|890021  |      ;
                       BEQ +                                ;869DD4|F003    |869DD9;
                       JMP.W CODE_JP_869E25                 ;869DD6|4C259E  |869E25;
 
                     + CMP.W #$00FF                         ;869DD9|C9FF00  |      ;
                       BNE +                                ;869DDC|D003    |869DE1;
                       JMP.W CODE_JP_869E25                 ;869DDE|4C259E  |869E25;
 
                     + LDA.W $0F92,Y                        ;869DE1|B9920F  |820F92;
                       BIT.W #$2100                         ;869DE4|890021  |      ;
                       BEQ +                                ;869DE7|F003    |869DEC;
                       JMP.W CODE_JP_869E25                 ;869DE9|4C259E  |869E25;
 
                     + CMP.W #$00FF                         ;869DEC|C9FF00  |      ;
                       BNE CODE_JP_869DF4                   ;869DEF|D003    |869DF4;
                       JMP.W CODE_JP_869E25                 ;869DF1|4C259E  |869E25;
 
       CODE_JP_869DF4:
                       LDA.W $0D7C,Y                        ;869DF4|B97C0D  |820D7C;
                       ORA.W #$0040                         ;869DF7|094000  |      ;
                       STA.W $0D7C,Y                        ;869DFA|997C0D  |820D7C;
                       JSR.W CODE_FN_86A4A2                 ;869DFD|20A2A4  |86A4A2;
                       LDA.W $0D7E,Y                        ;869E00|B97E0D  |820D7E;
                       ORA.W #$0040                         ;869E03|094000  |      ;
                       STA.W $0D7E,Y                        ;869E06|997E0D  |820D7E;
                       JSR.W CODE_FN_86A4CD                 ;869E09|20CDA4  |86A4CD;
                       LDA.W $0D80,Y                        ;869E0C|B9800D  |820D80;
                       ORA.W #$0040                         ;869E0F|094000  |      ;
                       STA.W $0D80,Y                        ;869E12|99800D  |820D80;
                       JSR.W CODE_FN_86A4F8                 ;869E15|20F8A4  |86A4F8;
                       LDA.W $0D82,Y                        ;869E18|B9820D  |820D82;
                       ORA.W #$0040                         ;869E1B|094000  |      ;
                       STA.W $0D82,Y                        ;869E1E|99820D  |820D82;
                       JSR.W CODE_FN_86A523                 ;869E21|2023A5  |86A523;
                       RTS                                  ;869E24|60      |      ;
 
       CODE_JP_869E25:
                       LDA.W $0D7C,Y                        ;869E25|B97C0D  |820D7C;
                       AND.W #$FFBF                         ;869E28|29BFFF  |      ;
                       STA.W $0D7C,Y                        ;869E2B|997C0D  |820D7C;
                       LDA.W $0D7E,Y                        ;869E2E|B97E0D  |820D7E;
                       AND.W #$FFBF                         ;869E31|29BFFF  |      ;
                       STA.W $0D7E,Y                        ;869E34|997E0D  |820D7E;
                       LDA.W $0D80,Y                        ;869E37|B9800D  |820D80;
                       AND.W #$FFBF                         ;869E3A|29BFFF  |      ;
                       STA.W $0D80,Y                        ;869E3D|99800D  |820D80;
                       LDA.W $0D82,Y                        ;869E40|B9820D  |820D82;
                       AND.W #$FFBF                         ;869E43|29BFFF  |      ;
                       STA.W $0D82,Y                        ;869E46|99820D  |820D82;
                       JSR.W CODE_FN_86A286                 ;869E49|2086A2  |86A286;
                       TYX                                  ;869E4C|BB      |      ;
                       LDA.L $7E84F6,X                      ;869E4D|BFF6847E|7E84F6;
                       AND.W #$7FFF                         ;869E51|29FF7F  |      ;
                       STA.L $7E84F6,X                      ;869E54|9FF6847E|7E84F6;
                       LDA.L $7E84F8,X                      ;869E58|BFF8847E|7E84F8;
                       AND.W #$7FFF                         ;869E5C|29FF7F  |      ;
                       STA.L $7E84F8,X                      ;869E5F|9FF8847E|7E84F8;
                       LDA.L $7E84FA,X                      ;869E63|BFFA847E|7E84FA;
                       AND.W #$7FFF                         ;869E67|29FF7F  |      ;
                       STA.L $7E84FA,X                      ;869E6A|9FFA847E|7E84FA;
                       LDA.L $7E84FC,X                      ;869E6E|BFFC847E|7E84FC;
                       AND.W #$7FFF                         ;869E72|29FF7F  |      ;
                       STA.L $7E84FC,X                      ;869E75|9FFC847E|7E84FC;
                       RTS                                  ;869E79|60      |      ;
 
          CODE_869E7A:
                       LDA.W $138C,Y                        ;869E7A|B98C13  |82138C;
                       BEQ +                                ;869E7D|F003    |869E82;
                       JMP.W CODE_JP_869FC8                 ;869E7F|4CC89F  |869FC8;
 
                     + LDA.W $138E,Y                        ;869E82|B98E13  |82138E;
                       BEQ +                                ;869E85|F003    |869E8A;
                       JMP.W CODE_JP_869FC8                 ;869E87|4CC89F  |869FC8;
 
                     + LDA.W $1390,Y                        ;869E8A|B99013  |821390;
                       BEQ +                                ;869E8D|F003    |869E92;
                       JMP.W CODE_JP_869FC8                 ;869E8F|4CC89F  |869FC8;
 
                     + LDA.W $1392,Y                        ;869E92|B99213  |821392;
                       BEQ +                                ;869E95|F003    |869E9A;
                       JMP.W CODE_JP_869FC8                 ;869E97|4CC89F  |869FC8;
 
                     + LDA.W $1394,Y                        ;869E9A|B99413  |821394;
                       BEQ +                                ;869E9D|F003    |869EA2;
                       JMP.W CODE_JP_869FC8                 ;869E9F|4CC89F  |869FC8;
 
                     + LDA.W $0F8C,Y                        ;869EA2|B98C0F  |820F8C;
                       BEQ +                                ;869EA5|F003    |869EAA;
                       JMP.W CODE_JP_869ECD                 ;869EA7|4CCD9E  |869ECD;
 
                     + LDA.W $0F8E,Y                        ;869EAA|B98E0F  |820F8E;
                       BEQ +                                ;869EAD|F003    |869EB2;
                       JMP.W CODE_JP_869ECD                 ;869EAF|4CCD9E  |869ECD;
 
                     + LDA.W $0F90,Y                        ;869EB2|B9900F  |820F90;
                       BEQ +                                ;869EB5|F003    |869EBA;
                       JMP.W CODE_JP_869ECD                 ;869EB7|4CCD9E  |869ECD;
 
                     + LDA.W $0F92,Y                        ;869EBA|B9920F  |820F92;
                       BEQ +                                ;869EBD|F003    |869EC2;
                       JMP.W CODE_JP_869ECD                 ;869EBF|4CCD9E  |869ECD;
 
                     + LDA.W $0F94,Y                        ;869EC2|B9940F  |820F94;
                       BEQ +                                ;869EC5|F003    |869ECA;
                       JMP.W CODE_JP_869ECD                 ;869EC7|4CCD9E  |869ECD;
 
                     + JMP.W CODE_JP_869F8B                 ;869ECA|4C8B9F  |869F8B;
 
       CODE_JP_869ECD:
                       LDA.W $0D8C,Y                        ;869ECD|B98C0D  |820D8C;
                       BIT.W #$0040                         ;869ED0|894000  |      ;
                       BNE +                                ;869ED3|D003    |869ED8;
                       JMP.W CODE_JP_869FC8                 ;869ED5|4CC89F  |869FC8;
 
                     + BIT.W #$0020                         ;869ED8|892000  |      ;
                       BEQ +                                ;869EDB|F003    |869EE0;
                       JMP.W CODE_JP_869FC8                 ;869EDD|4CC89F  |869FC8;
 
                     + LDA.W $0D8E,Y                        ;869EE0|B98E0D  |820D8E;
                       BIT.W #$0040                         ;869EE3|894000  |      ;
                       BNE +                                ;869EE6|D003    |869EEB;
                       JMP.W CODE_JP_869FC8                 ;869EE8|4CC89F  |869FC8;
 
 
                     + BIT.W #$0020                         ;869EEB|892000  |      ;
                       BEQ +                                ;869EEE|F003    |869EF3;
                       JMP.W CODE_JP_869FC8                 ;869EF0|4CC89F  |869FC8;
 
 
                     + LDA.W $0D90,Y                        ;869EF3|B9900D  |820D90;
                       BIT.W #$0040                         ;869EF6|894000  |      ;
                       BNE +                                ;869EF9|D003    |869EFE;
                       JMP.W CODE_JP_869FC8                 ;869EFB|4CC89F  |869FC8;
 
                     + BIT.W #$0020                         ;869EFE|892000  |      ;
                       BEQ +                                ;869F01|F003    |869F06;
                       JMP.W CODE_JP_869FC8                 ;869F03|4CC89F  |869FC8;
 
 
                     + LDA.W $0D92,Y                        ;869F06|B9920D  |820D92;
                       BIT.W #$0040                         ;869F09|894000  |      ;
                       BNE +                                ;869F0C|D003    |869F11;
                       JMP.W CODE_JP_869FC8                 ;869F0E|4CC89F  |869FC8;
 
                     + BIT.W #$0020                         ;869F11|892000  |      ;
                       BEQ +                                ;869F14|F003    |869F19;
                       JMP.W CODE_JP_869FC8                 ;869F16|4CC89F  |869FC8;
 
 
                     + LDA.W $0D94,Y                        ;869F19|B9940D  |820D94;
                       BIT.W #$0040                         ;869F1C|894000  |      ;
                       BNE +                                ;869F1F|D003    |869F24;
                       JMP.W CODE_JP_869FC8                 ;869F21|4CC89F  |869FC8;
 
                     + BIT.W #$0020                         ;869F24|892000  |      ;
                       BEQ +                                ;869F27|F003    |869F2C;
                       JMP.W CODE_JP_869FC8                 ;869F29|4CC89F  |869FC8;
 
 
                     + LDA.W $0F8C,Y                        ;869F2C|B98C0F  |820F8C;
                       BIT.W #$2100                         ;869F2F|890021  |      ;
                       BEQ +                                ;869F32|F003    |869F37;
                       JMP.W CODE_JP_869FC8                 ;869F34|4CC89F  |869FC8;
 
 
                     + CMP.W #$00FF                         ;869F37|C9FF00  |      ;
                       BNE +                                ;869F3A|D003    |869F3F;
                       JMP.W CODE_JP_869FC8                 ;869F3C|4CC89F  |869FC8;
 
 
                     + LDA.W $0F8E,Y                        ;869F3F|B98E0F  |820F8E;
                       BIT.W #$2100                         ;869F42|890021  |      ;
                       BEQ +                                ;869F45|F003    |869F4A;
                       JMP.W CODE_JP_869FC8                 ;869F47|4CC89F  |869FC8;
 
 
                     + CMP.W #$00FF                         ;869F4A|C9FF00  |      ;
                       BNE +                                ;869F4D|D003    |869F52;
                       JMP.W CODE_JP_869FC8                 ;869F4F|4CC89F  |869FC8;
 
 
                     + LDA.W $0F90,Y                        ;869F52|B9900F  |820F90;
                       BIT.W #$2100                         ;869F55|890021  |      ;
                       BEQ +                                ;869F58|F003    |869F5D;
                       JMP.W CODE_JP_869FC8                 ;869F5A|4CC89F  |869FC8;
 
 
                     + CMP.W #$00FF                         ;869F5D|C9FF00  |      ;
                       BNE +                                ;869F60|D003    |869F65;
                       JMP.W CODE_JP_869FC8                 ;869F62|4CC89F  |869FC8;
 
 
                     + LDA.W $0F92,Y                        ;869F65|B9920F  |820F92;
                       BIT.W #$2100                         ;869F68|890021  |      ;
                       BEQ +                                ;869F6B|F003    |869F70;
                       JMP.W CODE_JP_869FC8                 ;869F6D|4CC89F  |869FC8;
 
 
                     + CMP.W #$00FF                         ;869F70|C9FF00  |      ;
                       BNE +                                ;869F73|D003    |869F78;
                       JMP.W CODE_JP_869FC8                 ;869F75|4CC89F  |869FC8;
 
 
                     + LDA.W $0F94,Y                        ;869F78|B9940F  |820F94;
                       BIT.W #$2100                         ;869F7B|890021  |      ;
                       BEQ +                                ;869F7E|F003    |869F83;
                       JMP.W CODE_JP_869FC8                 ;869F80|4CC89F  |869FC8;
 
 
                     + CMP.W #$00FF                         ;869F83|C9FF00  |      ;
                       BNE CODE_JP_869F8B                   ;869F86|D003    |869F8B;
                       JMP.W CODE_JP_869FC8                 ;869F88|4CC89F  |869FC8;
 
 
       CODE_JP_869F8B:
                       LDA.W $0D7C,Y                        ;869F8B|B97C0D  |820D7C;
                       ORA.W #$0040                         ;869F8E|094000  |      ;
                       STA.W $0D7C,Y                        ;869F91|997C0D  |820D7C;
                       JSR.W CODE_FN_86A4A2                 ;869F94|20A2A4  |86A4A2;
                       LDA.W $0D7E,Y                        ;869F97|B97E0D  |820D7E;
                       ORA.W #$0040                         ;869F9A|094000  |      ;
                       STA.W $0D7E,Y                        ;869F9D|997E0D  |820D7E;
                       JSR.W CODE_FN_86A4CD                 ;869FA0|20CDA4  |86A4CD;
                       LDA.W $0D80,Y                        ;869FA3|B9800D  |820D80;
                       ORA.W #$0040                         ;869FA6|094000  |      ;
                       STA.W $0D80,Y                        ;869FA9|99800D  |820D80;
                       JSR.W CODE_FN_86A4F8                 ;869FAC|20F8A4  |86A4F8;
                       LDA.W $0D82,Y                        ;869FAF|B9820D  |820D82;
                       ORA.W #$0040                         ;869FB2|094000  |      ;
                       STA.W $0D82,Y                        ;869FB5|99820D  |820D82;
                       JSR.W CODE_FN_86A523                 ;869FB8|2023A5  |86A523;
                       LDA.W $0D84,Y                        ;869FBB|B9840D  |820D84;
                       ORA.W #$0040                         ;869FBE|094000  |      ;
                       STA.W $0D84,Y                        ;869FC1|99840D  |820D84;
                       JSR.W CODE_FN_86A54E                 ;869FC4|204EA5  |86A54E;
                       RTS                                  ;869FC7|60      |      ;
 
       CODE_JP_869FC8:
                       LDA.W $0D7C,Y                        ;869FC8|B97C0D  |820D7C;
                       AND.W #$FFBF                         ;869FCB|29BFFF  |      ;
                       STA.W $0D7C,Y                        ;869FCE|997C0D  |820D7C;
                       LDA.W $0D7E,Y                        ;869FD1|B97E0D  |820D7E;
                       AND.W #$FFBF                         ;869FD4|29BFFF  |      ;
                       STA.W $0D7E,Y                        ;869FD7|997E0D  |820D7E;
                       LDA.W $0D80,Y                        ;869FDA|B9800D  |820D80;
                       AND.W #$FFBF                         ;869FDD|29BFFF  |      ;
                       STA.W $0D80,Y                        ;869FE0|99800D  |820D80;
                       LDA.W $0D82,Y                        ;869FE3|B9820D  |820D82;
                       AND.W #$FFBF                         ;869FE6|29BFFF  |      ;
                       STA.W $0D82,Y                        ;869FE9|99820D  |820D82;
                       LDA.W $0D84,Y                        ;869FEC|B9840D  |820D84;
                       AND.W #$FFBF                         ;869FEF|29BFFF  |      ;
                       STA.W $0D84,Y                        ;869FF2|99840D  |820D84;
                       JSR.W CODE_FN_86A286                 ;869FF5|2086A2  |86A286;
                       TYX                                  ;869FF8|BB      |      ;
                       LDA.L $7E84F6,X                      ;869FF9|BFF6847E|7E84F6;
                       AND.W #$7FFF                         ;869FFD|29FF7F  |      ;
                       STA.L $7E84F6,X                      ;86A000|9FF6847E|7E84F6;
                       LDA.L $7E84F8,X                      ;86A004|BFF8847E|7E84F8;
                       AND.W #$7FFF                         ;86A008|29FF7F  |      ;
                       STA.L $7E84F8,X                      ;86A00B|9FF8847E|7E84F8;
                       LDA.L $7E84FA,X                      ;86A00F|BFFA847E|7E84FA;
                       AND.W #$7FFF                         ;86A013|29FF7F  |      ;
                       STA.L $7E84FA,X                      ;86A016|9FFA847E|7E84FA;
                       LDA.L $7E84FC,X                      ;86A01A|BFFC847E|7E84FC;
                       AND.W #$7FFF                         ;86A01E|29FF7F  |      ;
                       STA.L $7E84FC,X                      ;86A021|9FFC847E|7E84FC;
                       LDA.L $7E84FE,X                      ;86A025|BFFE847E|7E84FE;
                       AND.W #$7FFF                         ;86A029|29FF7F  |      ;
                       STA.L $7E84FE,X                      ;86A02C|9FFE847E|7E84FE;
                       RTS                                  ;86A030|60      |      ;
 
          CODE_86A031:
                       LDA.W $138C,Y                        ;86A031|B98C13  |82138C;
                       BEQ +                                ;86A034|F003    |86A039;
                       JMP.W CODE_JP_86A1C1                 ;86A036|4CC1A1  |86A1C1;
 
                     + LDA.W $138E,Y                        ;86A039|B98E13  |82138E;
                       BEQ +                                ;86A03C|F003    |86A041;
                       JMP.W CODE_JP_86A1C1                 ;86A03E|4CC1A1  |86A1C1;
 
                     + LDA.W $1390,Y                        ;86A041|B99013  |821390;
                       BEQ +                                ;86A044|F003    |86A049;
                       JMP.W CODE_JP_86A1C1                 ;86A046|4CC1A1  |86A1C1;
 
                     + LDA.W $1392,Y                        ;86A049|B99213  |821392;
                       BEQ +                                ;86A04C|F003    |86A051;
                       JMP.W CODE_JP_86A1C1                 ;86A04E|4CC1A1  |86A1C1;
 
                     + LDA.W $1394,Y                        ;86A051|B99413  |821394;
                       BEQ +                                ;86A054|F003    |86A059;
                       JMP.W CODE_JP_86A1C1                 ;86A056|4CC1A1  |86A1C1;
 
                     + LDA.W $1396,Y                        ;86A059|B99613  |821396;
                       BEQ +                                ;86A05C|F003    |86A061;
                       JMP.W CODE_JP_86A1C1                 ;86A05E|4CC1A1  |86A1C1;
 
                     + LDA.W $0F8C,Y                        ;86A061|B98C0F  |820F8C;
                       BEQ +                                ;86A064|F003    |86A069;
                       JMP.W CODE_JP_86A094                 ;86A066|4C94A0  |86A094;
 
                     + LDA.W $0F8E,Y                        ;86A069|B98E0F  |820F8E;
                       BEQ +                                ;86A06C|F003    |86A071;
                       JMP.W CODE_JP_86A094                 ;86A06E|4C94A0  |86A094;
 
                     + LDA.W $0F90,Y                        ;86A071|B9900F  |820F90;
                       BEQ +                                ;86A074|F003    |86A079;
                       JMP.W CODE_JP_86A094                 ;86A076|4C94A0  |86A094;
 
                     + LDA.W $0F92,Y                        ;86A079|B9920F  |820F92;
                       BEQ +                                ;86A07C|F003    |86A081;
                       JMP.W CODE_JP_86A094                 ;86A07E|4C94A0  |86A094;
 
                     + LDA.W $0F94,Y                        ;86A081|B9940F  |820F94;
                       BEQ +                                ;86A084|F003    |86A089;
                       JMP.W CODE_JP_86A094                 ;86A086|4C94A0  |86A094;
 
                     + LDA.W $0F96,Y                        ;86A089|B9960F  |820F96;
                       BEQ +                                ;86A08C|F003    |86A091;
                       JMP.W CODE_JP_86A094                 ;86A08E|4C94A0  |86A094;
 
                     + JMP.W CODE_JP_86A178                 ;86A091|4C78A1  |86A178;
 
       CODE_JP_86A094:
                       LDA.W $0D8C,Y                        ;86A094|B98C0D  |820D8C;
                       BIT.W #$0040                         ;86A097|894000  |      ;
                       BNE +                                ;86A09A|D003    |86A09F;
                       JMP.W CODE_JP_86A1C1                 ;86A09C|4CC1A1  |86A1C1;
 
                     + BIT.W #$0020                         ;86A09F|892000  |      ;
                       BEQ +                                ;86A0A2|F003    |86A0A7;
                       JMP.W CODE_JP_86A1C1                 ;86A0A4|4CC1A1  |86A1C1;
 
                     + LDA.W $0D8E,Y                        ;86A0A7|B98E0D  |820D8E;
                       BIT.W #$0040                         ;86A0AA|894000  |      ;
                       BNE +                                ;86A0AD|D003    |86A0B2;
                       JMP.W CODE_JP_86A1C1                 ;86A0AF|4CC1A1  |86A1C1;
 
                     + BIT.W #$0020                         ;86A0B2|892000  |      ;
                       BEQ +                                ;86A0B5|F003    |86A0BA;
                       JMP.W CODE_JP_86A1C1                 ;86A0B7|4CC1A1  |86A1C1;
 
                     + LDA.W $0D90,Y                        ;86A0BA|B9900D  |820D90;
                       BIT.W #$0040                         ;86A0BD|894000  |      ;
                       BNE +                                ;86A0C0|D003    |86A0C5;
                       JMP.W CODE_JP_86A1C1                 ;86A0C2|4CC1A1  |86A1C1;
 
                     + BIT.W #$0020                         ;86A0C5|892000  |      ;
                       BEQ +                                ;86A0C8|F003    |86A0CD;
                       JMP.W CODE_JP_86A1C1                 ;86A0CA|4CC1A1  |86A1C1;
 
                     + LDA.W $0D92,Y                        ;86A0CD|B9920D  |820D92;
                       BIT.W #$0040                         ;86A0D0|894000  |      ;
                       BNE +                                ;86A0D3|D003    |86A0D8;
                       JMP.W CODE_JP_86A1C1                 ;86A0D5|4CC1A1  |86A1C1;
 
                     + BIT.W #$0020                         ;86A0D8|892000  |      ;
                       BEQ +                                ;86A0DB|F003    |86A0E0;
                       JMP.W CODE_JP_86A1C1                 ;86A0DD|4CC1A1  |86A1C1;
 
                     + LDA.W $0D94,Y                        ;86A0E0|B9940D  |820D94;
                       BIT.W #$0040                         ;86A0E3|894000  |      ;
                       BNE +                                ;86A0E6|D003    |86A0EB;
                       JMP.W CODE_JP_86A1C1                 ;86A0E8|4CC1A1  |86A1C1;
 
                     + BIT.W #$0020                         ;86A0EB|892000  |      ;
                       BEQ +                                ;86A0EE|F003    |86A0F3;
                       JMP.W CODE_JP_86A1C1                 ;86A0F0|4CC1A1  |86A1C1;
 
                     + LDA.W $0D96,Y                        ;86A0F3|B9960D  |820D96;
                       BIT.W #$0040                         ;86A0F6|894000  |      ;
                       BNE +                                ;86A0F9|D003    |86A0FE;
                       JMP.W CODE_JP_86A1C1                 ;86A0FB|4CC1A1  |86A1C1;
 
                     + BIT.W #$0020                         ;86A0FE|892000  |      ;
                       BEQ +                                ;86A101|F003    |86A106;
                       JMP.W CODE_JP_86A1C1                 ;86A103|4CC1A1  |86A1C1;
 
                     + LDA.W $0F8C,Y                        ;86A106|B98C0F  |820F8C;
                       BIT.W #$2100                         ;86A109|890021  |      ;
                       BEQ +                                ;86A10C|F003    |86A111;
                       JMP.W CODE_JP_86A1C1                 ;86A10E|4CC1A1  |86A1C1;
 
                     + CMP.W #$00FF                         ;86A111|C9FF00  |      ;
                       BNE +                                ;86A114|D003    |86A119;
                       JMP.W CODE_JP_86A1C1                 ;86A116|4CC1A1  |86A1C1;
 
                     + LDA.W $0F8E,Y                        ;86A119|B98E0F  |820F8E;
                       BIT.W #$2100                         ;86A11C|890021  |      ;
                       BEQ +                                ;86A11F|F003    |86A124;
                       JMP.W CODE_JP_86A1C1                 ;86A121|4CC1A1  |86A1C1;
 
                     + CMP.W #$00FF                         ;86A124|C9FF00  |      ;
                       BNE +                                ;86A127|D003    |86A12C;
                       JMP.W CODE_JP_86A1C1                 ;86A129|4CC1A1  |86A1C1;
 
                     + LDA.W $0F90,Y                        ;86A12C|B9900F  |820F90;
                       BIT.W #$2100                         ;86A12F|890021  |      ;
                       BEQ +                                ;86A132|F003    |86A137;
                       JMP.W CODE_JP_86A1C1                 ;86A134|4CC1A1  |86A1C1;
 
                     + CMP.W #$00FF                         ;86A137|C9FF00  |      ;
                       BNE +                                ;86A13A|D003    |86A13F;
                       JMP.W CODE_JP_86A1C1                 ;86A13C|4CC1A1  |86A1C1;
 
                     + LDA.W $0F92,Y                        ;86A13F|B9920F  |820F92;
                       BIT.W #$2100                         ;86A142|890021  |      ;
                       BEQ +                                ;86A145|F003    |86A14A;
                       JMP.W CODE_JP_86A1C1                 ;86A147|4CC1A1  |86A1C1;
 
                     + CMP.W #$00FF                         ;86A14A|C9FF00  |      ;
                       BNE +                                ;86A14D|D003    |86A152;
                       JMP.W CODE_JP_86A1C1                 ;86A14F|4CC1A1  |86A1C1;
 
                     + LDA.W $0F94,Y                        ;86A152|B9940F  |820F94;
                       BIT.W #$2100                         ;86A155|890021  |      ;
                       BEQ +                                ;86A158|F003    |86A15D;
                       JMP.W CODE_JP_86A1C1                 ;86A15A|4CC1A1  |86A1C1;
 
                     + CMP.W #$00FF                         ;86A15D|C9FF00  |      ;
                       BNE +                                ;86A160|D003    |86A165;
                       JMP.W CODE_JP_86A1C1                 ;86A162|4CC1A1  |86A1C1;
 
                     + LDA.W $0F96,Y                        ;86A165|B9960F  |820F96;
                       BIT.W #$2100                         ;86A168|890021  |      ;
                       BEQ +                                ;86A16B|F003    |86A170;
                       JMP.W CODE_JP_86A1C1                 ;86A16D|4CC1A1  |86A1C1;
 
                     + CMP.W #$00FF                         ;86A170|C9FF00  |      ;
                       BNE CODE_JP_86A178                   ;86A173|D003    |86A178;
                       JMP.W CODE_JP_86A1C1                 ;86A175|4CC1A1  |86A1C1;
 
       CODE_JP_86A178:
                       LDA.W $0D7C,Y                        ;86A178|B97C0D  |820D7C;
                       ORA.W #$0040                         ;86A17B|094000  |      ;
                       STA.W $0D7C,Y                        ;86A17E|997C0D  |820D7C;
                       JSR.W CODE_FN_86A4A2                 ;86A181|20A2A4  |86A4A2;
                       LDA.W $0D7E,Y                        ;86A184|B97E0D  |820D7E;
                       ORA.W #$0040                         ;86A187|094000  |      ;
                       STA.W $0D7E,Y                        ;86A18A|997E0D  |820D7E;
                       JSR.W CODE_FN_86A4CD                 ;86A18D|20CDA4  |86A4CD;
                       LDA.W $0D80,Y                        ;86A190|B9800D  |820D80;
                       ORA.W #$0040                         ;86A193|094000  |      ;
                       STA.W $0D80,Y                        ;86A196|99800D  |820D80;
                       JSR.W CODE_FN_86A4F8                 ;86A199|20F8A4  |86A4F8;
                       LDA.W $0D82,Y                        ;86A19C|B9820D  |820D82;
                       ORA.W #$0040                         ;86A19F|094000  |      ;
                       STA.W $0D82,Y                        ;86A1A2|99820D  |820D82;
                       JSR.W CODE_FN_86A523                 ;86A1A5|2023A5  |86A523;
                       LDA.W $0D84,Y                        ;86A1A8|B9840D  |820D84;
                       ORA.W #$0040                         ;86A1AB|094000  |      ;
                       STA.W $0D84,Y                        ;86A1AE|99840D  |820D84;
                       JSR.W CODE_FN_86A54E                 ;86A1B1|204EA5  |86A54E;
                       LDA.W $0D86,Y                        ;86A1B4|B9860D  |820D86;
                       ORA.W #$0040                         ;86A1B7|094000  |      ;
                       STA.W $0D86,Y                        ;86A1BA|99860D  |820D86;
                       JSR.W CODE_FN_86A579                 ;86A1BD|2079A5  |86A579;
                       RTS                                  ;86A1C0|60      |      ;
 
       CODE_JP_86A1C1:
                       TYX                                  ;86A1C1|BB      |      ;
                       LDA.L $7E84F6,X                      ;86A1C2|BFF6847E|7E84F6;
                       AND.W #$1F00                         ;86A1C6|29001F  |      ;
                       XBA                                  ;86A1C9|EB      |      ;
                       STA.B $04                            ;86A1CA|8504    |000004;
                       JSR.W CODE_FN_86A254                 ;86A1CC|2054A2  |86A254;
                       LDA.B $02                            ;86A1CF|A502    |000002;
                       PHA                                  ;86A1D1|48      |      ;
                       LDA.W $0D7C,Y                        ;86A1D2|B97C0D  |820D7C;
                       AND.W #$FFBF                         ;86A1D5|29BFFF  |      ;
                       STA.W $0D7C,Y                        ;86A1D8|997C0D  |820D7C;
                       LDA.W $0D7E,Y                        ;86A1DB|B97E0D  |820D7E;
                       AND.W #$FFBF                         ;86A1DE|29BFFF  |      ;
                       STA.W $0D7E,Y                        ;86A1E1|997E0D  |820D7E;
                       LDA.W $0D80,Y                        ;86A1E4|B9800D  |820D80;
                       AND.W #$FFBF                         ;86A1E7|29BFFF  |      ;
                       STA.W $0D80,Y                        ;86A1EA|99800D  |820D80;
                       LDA.W $0D82,Y                        ;86A1ED|B9820D  |820D82;
                       AND.W #$FFBF                         ;86A1F0|29BFFF  |      ;
                       STA.W $0D82,Y                        ;86A1F3|99820D  |820D82;
                       LDA.W $0D84,Y                        ;86A1F6|B9840D  |820D84;
                       AND.W #$FFBF                         ;86A1F9|29BFFF  |      ;
                       STA.W $0D84,Y                        ;86A1FC|99840D  |820D84;
                       LDA.W $0D86,Y                        ;86A1FF|B9860D  |820D86;
                       AND.W #$FFBF                         ;86A202|29BFFF  |      ;
                       STA.W $0D86,Y                        ;86A205|99860D  |820D86;
                       JSR.W CODE_FN_86A286                 ;86A208|2086A2  |86A286;
                       PLA                                  ;86A20B|68      |      ;
                       STA.B $02                            ;86A20C|8502    |000002;
                       BNE +                                ;86A20E|D043    |86A253;
                       TYX                                  ;86A210|BB      |      ;
                       LDA.L $7E84F6,X                      ;86A211|BFF6847E|7E84F6;
                       AND.W #$7FFF                         ;86A215|29FF7F  |      ;
                       STA.L $7E84F6,X                      ;86A218|9FF6847E|7E84F6;
                       LDA.L $7E84F8,X                      ;86A21C|BFF8847E|7E84F8;
                       AND.W #$7FFF                         ;86A220|29FF7F  |      ;
                       STA.L $7E84F8,X                      ;86A223|9FF8847E|7E84F8;
                       LDA.L $7E84FA,X                      ;86A227|BFFA847E|7E84FA;
                       AND.W #$7FFF                         ;86A22B|29FF7F  |      ;
                       STA.L $7E84FA,X                      ;86A22E|9FFA847E|7E84FA;
                       LDA.L $7E84FC,X                      ;86A232|BFFC847E|7E84FC;
                       AND.W #$7FFF                         ;86A236|29FF7F  |      ;
                       STA.L $7E84FC,X                      ;86A239|9FFC847E|7E84FC;
                       LDA.L $7E84FE,X                      ;86A23D|BFFE847E|7E84FE;
                       AND.W #$7FFF                         ;86A241|29FF7F  |      ;
                       STA.L $7E84FE,X                      ;86A244|9FFE847E|7E84FE;
                       LDA.L $7E8500,X                      ;86A248|BF00857E|7E8500;
                       AND.W #$7FFF                         ;86A24C|29FF7F  |      ;
                       STA.L $7E8500,X                      ;86A24F|9F00857E|7E8500;
 
                     + RTS                                  ;86A253|60      |      ;
 
       CODE_FN_86A254:
                       STZ.B $02                            ;86A254|6402    |000002;
                       LDA.W $03FA                          ;86A256|ADFA03  |8203FA;
                       DEC A                                ;86A259|3A      |      ;
                       DEC A                                ;86A25A|3A      |      ;
                       STA.B $00                            ;86A25B|8500    |000000;
 
                     - LDA.L $7E84F6,X                      ;86A25D|BFF6847E|7E84F6;
                       AND.W #$1F00                         ;86A261|29001F  |      ;
                       XBA                                  ;86A264|EB      |      ;
                       BEQ +                                ;86A265|F014    |86A27B;
                       CMP.B $04                            ;86A267|C504    |000004;
                       BNE ++                               ;86A269|D01A    |86A285;
                       LDA.W $0D7C,X                        ;86A26B|BD7C0D  |820D7C;
                       BIT.W #$0040                         ;86A26E|894000  |      ;
                       BNE +++                              ;86A271|D005    |86A278;
                       LDA.W $0D7C,X                        ;86A273|BD7C0D  |820D7C;
                       BNE +                                ;86A276|D003    |86A27B;
 
                   +++ INC.B $02                            ;86A278|E602    |000002;
                       RTS                                  ;86A27A|60      |      ;
 
                     + TXA                                  ;86A27B|8A      |      ;
                       SEC                                  ;86A27C|38      |      ;
                       SBC.W #$0010                         ;86A27D|E91000  |      ;
                       TAX                                  ;86A280|AA      |      ;
                       DEC.B $00                            ;86A281|C600    |000000;
                       BPL -                                ;86A283|10D8    |86A25D;
 
                    ++ RTS                                  ;86A285|60      |      ;
 
       CODE_FN_86A286:
                       TYX                                  ;86A286|BB      |      ;
                       LDA.L $7E84F6,X                      ;86A287|BFF6847E|7E84F6;
                       BIT.W #$8000                         ;86A28B|890080  |      ;
                       BEQ CODE_86A2CD                      ;86A28E|F03D    |86A2CD;
                       LDX.W $0360                          ;86A290|AE6003  |820360;
                       LDA.W $0420,X                        ;86A293|BD2004  |820420;
                       BEQ CODE_86A2CD                      ;86A296|F035    |86A2CD;
                       STA.W $0414,X                        ;86A298|9D1404  |820414;
                       STA.L $7E8EEC,X                      ;86A29B|9FEC8E7E|7E8EEC;
                       STZ.W $0420,X                        ;86A29F|9E2004  |820420;
                       STY.B $02                            ;86A2A2|8402    |000002;
                       LDA.W $0408,X                        ;86A2A4|BD0804  |820408;
                       STA.B $00                            ;86A2A7|8500    |000000;
                       STZ.W $0408,X                        ;86A2A9|9E0804  |820408;
                       STZ.W $0410,X                        ;86A2AC|9E1004  |820410;
                       LDY.B $02                            ;86A2AF|A402    |000002;
                       LDA.W $0354                          ;86A2B1|AD5403  |820354;
                       BNE +                                ;86A2B4|D00C    |86A2C2;
                       LDA.W $0D7C,Y                        ;86A2B6|B97C0D  |820D7C;
                       AND.W #$000F                         ;86A2B9|290F00  |      ;
                       ASL A                                ;86A2BC|0A      |      ;
                       TAX                                  ;86A2BD|AA      |      ;
                       JSR.W (PTR16_86A2CE,X)               ;86A2BE|FCCEA2  |86A2CE;
                       RTS                                  ;86A2C1|60      |      ;
 
                     + LDA.W $0D7C,Y                        ;86A2C2|B97C0D  |820D7C;
                       AND.W #$000F                         ;86A2C5|290F00  |      ;
                       ASL A                                ;86A2C8|0A      |      ;
                       TAX                                  ;86A2C9|AA      |      ;
                       JSR.W (PTR16_86A2DC,X)               ;86A2CA|FCDCA2  |86A2DC;
 
          CODE_86A2CD:
                       RTS                                  ;86A2CD|60      |      ;
         PTR16_86A2CE:
                       dw CODE_86A2CD                       ;86A2CE|        |86A2CD;
                       dw CODE_86A2CD                       ;86A2D0|        |86A2CD;
                       dw CODE_86A2CD                       ;86A2D2|        |86A2CD;
                       dw CODE_86A2EA                       ;86A2D4|        |86A2EA;
                       dw CODE_86A302                       ;86A2D6|        |86A302;
                       dw CODE_86A31C                       ;86A2D8|        |86A31C;
                       dw CODE_86A336                       ;86A2DA|        |86A336;
         PTR16_86A2DC:
                       dw CODE_86A2CD                       ;86A2DC|        |86A2CD;
                       dw CODE_86A2CD                       ;86A2DE|        |86A2CD;
                       dw CODE_86A2CD                       ;86A2E0|        |86A2CD;
                       dw CODE_86A3C6                       ;86A2E2|        |86A3C6;
                       dw CODE_86A3DE                       ;86A2E4|        |86A3DE;
                       dw CODE_86A3F8                       ;86A2E6|        |86A3F8;
                       dw CODE_86A412                       ;86A2E8|        |86A412;
 
          CODE_86A2EA:
                       TDC                                  ;86A2EA|7B      |      ;
                       CMP.L $7E649B                        ;86A2EB|CF9B647E|7E649B;
                       BCC +                                ;86A2EF|900D    |86A2FE;
                       STA.W $0418                          ;86A2F1|8D1804  |820418;
                       STA.L $7E649B                        ;86A2F4|8F9B647E|7E649B;
                       LDA.W #$00AD                         ;86A2F8|A9AD00  |      ;
                       STA.W $198C                          ;86A2FB|8D8C19  |82198C;
 
                     + STZ.W $041C                          ;86A2FE|9C1C04  |82041C;
                       RTS                                  ;86A301|60      |      ;
 
          CODE_86A302:
                       LDA.W #$0001                         ;86A302|A90100  |      ;
                       CMP.L $7E649B                        ;86A305|CF9B647E|7E649B;
                       BCC +                                ;86A309|900D    |86A318;
                       STA.W $0418                          ;86A30B|8D1804  |820418;
                       STA.L $7E649B                        ;86A30E|8F9B647E|7E649B;
                       LDA.W #$00AD                         ;86A312|A9AD00  |      ;
                       STA.W $198C                          ;86A315|8D8C19  |82198C;
 
                     + STZ.W $041C                          ;86A318|9C1C04  |82041C;
                       RTS                                  ;86A31B|60      |      ;
 
          CODE_86A31C:
                       LDA.W #$0002                         ;86A31C|A90200  |      ;
                       CMP.L $7E649B                        ;86A31F|CF9B647E|7E649B;
                       BCC +                                ;86A323|900D    |86A332;
                       STA.W $0418                          ;86A325|8D1804  |820418;
                       STA.L $7E649B                        ;86A328|8F9B647E|7E649B;
                       LDA.W #$00AD                         ;86A32C|A9AD00  |      ;
                       STA.W $198C                          ;86A32F|8D8C19  |82198C;
 
                     + STZ.W $041C                          ;86A332|9C1C04  |82041C;
                       RTS                                  ;86A335|60      |      ;
 
          CODE_86A336:
                       TYX                                  ;86A336|BB      |      ;
                       LDA.L $7E84F6,X                      ;86A337|BFF6847E|7E84F6;
                       AND.W #$000F                         ;86A33B|290F00  |      ;
                       ASL A                                ;86A33E|0A      |      ;
                       TAX                                  ;86A33F|AA      |      ;
                       JSR.W (PTR16_86A344,X)               ;86A340|FC44A3  |86A344;
 
          CODE_86A343:
                       RTS                                  ;86A343|60      |      ;
         PTR16_86A344:
                       dw CODE_86A343                       ;86A344|        |86A343;
                       dw CODE_86A35E                       ;86A346|        |86A35E;
                       dw CODE_86A378                       ;86A348|        |86A378;
                       dw CODE_86A392                       ;86A34A|        |86A392;
                       dw CODE_86A3AC                       ;86A34C|        |86A3AC;
                       dw CODE_86A3AC                       ;86A34E|        |86A3AC;
                       dw CODE_86A3AC                       ;86A350|        |86A3AC;
                       dw CODE_86A3AC                       ;86A352|        |86A3AC;
                       dw CODE_86A3AC                       ;86A354|        |86A3AC;
                       dw CODE_86A3AC                       ;86A356|        |86A3AC;
                       dw CODE_86A3AC                       ;86A358|        |86A3AC;
                       dw CODE_86A3AC                       ;86A35A|        |86A3AC;
                       dw CODE_86A3AC                       ;86A35C|        |86A3AC;
 
          CODE_86A35E:
                       LDA.W #$0003                         ;86A35E|A90300  |      ;
                       CMP.L $7E649B                        ;86A361|CF9B647E|7E649B;
                       BCC +                                ;86A365|900D    |86A374;
                       STA.W $0418                          ;86A367|8D1804  |820418;
                       STA.L $7E649B                        ;86A36A|8F9B647E|7E649B;
                       LDA.W #$00AD                         ;86A36E|A9AD00  |      ;
                       STA.W $198C                          ;86A371|8D8C19  |82198C;
 
                     + STZ.W $041C                          ;86A374|9C1C04  |82041C;
                       RTS                                  ;86A377|60      |      ;
 
          CODE_86A378:
                       LDA.W #$0004                         ;86A378|A90400  |      ;
                       CMP.L $7E649B                        ;86A37B|CF9B647E|7E649B;
                       BCC +                                ;86A37F|900D    |86A38E;
                       STA.W $0418                          ;86A381|8D1804  |820418;
                       STA.L $7E649B                        ;86A384|8F9B647E|7E649B;
                       LDA.W #$00AE                         ;86A388|A9AE00  |      ;
                       STA.W $198C                          ;86A38B|8D8C19  |82198C;
 
                     + STZ.W $041C                          ;86A38E|9C1C04  |82041C;
                       RTS                                  ;86A391|60      |      ;
 
          CODE_86A392:
                       LDA.W #$0004                         ;86A392|A90400  |      ;
                       CMP.L $7E649B                        ;86A395|CF9B647E|7E649B;
                       BCC +                                ;86A399|900D    |86A3A8;
                       STA.W $0418                          ;86A39B|8D1804  |820418;
                       STA.L $7E649B                        ;86A39E|8F9B647E|7E649B;
                       LDA.W #$00AE                         ;86A3A2|A9AE00  |      ;
                       STA.W $198C                          ;86A3A5|8D8C19  |82198C;
 
                     + STZ.W $041C                          ;86A3A8|9C1C04  |82041C;
                       RTS                                  ;86A3AB|60      |      ;
 
          CODE_86A3AC:
                       LDA.W #$0005                         ;86A3AC|A90500  |      ;
                       CMP.L $7E649B                        ;86A3AF|CF9B647E|7E649B;
                       BCC +                                ;86A3B3|900D    |86A3C2;
                       STA.W $0418                          ;86A3B5|8D1804  |820418;
                       STA.L $7E649B                        ;86A3B8|8F9B647E|7E649B;
                       LDA.W #$00AF                         ;86A3BC|A9AF00  |      ;
                       STA.W $198C                          ;86A3BF|8D8C19  |82198C;
 
                     + STZ.W $041C                          ;86A3C2|9C1C04  |82041C;
                       RTS                                  ;86A3C5|60      |      ;
 
          CODE_86A3C6:
                       TDC                                  ;86A3C6|7B      |      ;
                       CMP.L $7E649D                        ;86A3C7|CF9D647E|7E649D;
                       BCC +                                ;86A3CB|900D    |86A3DA;
                       STA.W $041A                          ;86A3CD|8D1A04  |82041A;
                       STA.L $7E649D                        ;86A3D0|8F9D647E|7E649D;
                       LDA.W #$007D                         ;86A3D4|A97D00  |      ;
                       STA.W $198A                          ;86A3D7|8D8A19  |82198A;
 
                     + STZ.W $041E                          ;86A3DA|9C1E04  |82041E;
                       RTS                                  ;86A3DD|60      |      ;
 
          CODE_86A3DE:
                       LDA.W #$0001                         ;86A3DE|A90100  |      ;
                       CMP.L $7E649D                        ;86A3E1|CF9D647E|7E649D;
                       BCC +                                ;86A3E5|900D    |86A3F4;
                       STA.W $041A                          ;86A3E7|8D1A04  |82041A;
                       STA.L $7E649D                        ;86A3EA|8F9D647E|7E649D;
                       LDA.W #$007D                         ;86A3EE|A97D00  |      ;
                       STA.W $198A                          ;86A3F1|8D8A19  |82198A;
 
                     + STZ.W $041E                          ;86A3F4|9C1E04  |82041E;
                       RTS                                  ;86A3F7|60      |      ;
 
          CODE_86A3F8:
                       LDA.W #$0002                         ;86A3F8|A90200  |      ;
                       CMP.L $7E649D                        ;86A3FB|CF9D647E|7E649D;
                       BCC +                                ;86A3FF|900D    |86A40E;
                       STA.W $041A                          ;86A401|8D1A04  |82041A;
                       STA.L $7E649D                        ;86A404|8F9D647E|7E649D;
                       LDA.W #$007D                         ;86A408|A97D00  |      ;
                       STA.W $198A                          ;86A40B|8D8A19  |82198A;
 
                     + STZ.W $041E                          ;86A40E|9C1E04  |82041E;
                       RTS                                  ;86A411|60      |      ;
 
          CODE_86A412:
                       TYX                                  ;86A412|BB      |      ;
                       LDA.L $7E84F6,X                      ;86A413|BFF6847E|7E84F6;
                       AND.W #$000F                         ;86A417|290F00  |      ;
                       ASL A                                ;86A41A|0A      |      ;
                       TAX                                  ;86A41B|AA      |      ;
                       JSR.W (PTR16_86A420,X)               ;86A41C|FC20A4  |86A420;
 
          CODE_86A41F:
                       RTS                                  ;86A41F|60      |      ;
         PTR16_86A420:
                       dw CODE_86A41F                       ;86A420|        |86A41F;
                       dw CODE_86A43A                       ;86A422|        |86A43A;
                       dw CODE_86A454                       ;86A424|        |86A454;
                       dw CODE_86A46E                       ;86A426|        |86A46E;
                       dw CODE_86A488                       ;86A428|        |86A488;
                       dw CODE_86A488                       ;86A42A|        |86A488;
                       dw CODE_86A488                       ;86A42C|        |86A488;
                       dw CODE_86A488                       ;86A42E|        |86A488;
                       dw CODE_86A488                       ;86A430|        |86A488;
                       dw CODE_86A488                       ;86A432|        |86A488;
                       dw CODE_86A488                       ;86A434|        |86A488;
                       dw CODE_86A488                       ;86A436|        |86A488;
                       dw CODE_86A488                       ;86A438|        |86A488;
 
          CODE_86A43A:
                       LDA.W #$0003                         ;86A43A|A90300  |      ;
                       CMP.L $7E649D                        ;86A43D|CF9D647E|7E649D;
                       BCC +                                ;86A441|900D    |86A450;
                       STA.W $041A                          ;86A443|8D1A04  |82041A;
                       STA.L $7E649D                        ;86A446|8F9D647E|7E649D;
                       LDA.W #$007D                         ;86A44A|A97D00  |      ;
                       STA.W $198A                          ;86A44D|8D8A19  |82198A;
 
                     + STZ.W $041E                          ;86A450|9C1E04  |82041E;
                       RTS                                  ;86A453|60      |      ;
 
          CODE_86A454:
                       LDA.W #$0004                         ;86A454|A90400  |      ;
                       CMP.L $7E649D                        ;86A457|CF9D647E|7E649D;
                       BCC +                                ;86A45B|900D    |86A46A;
                       STA.W $041A                          ;86A45D|8D1A04  |82041A;
                       STA.L $7E649D                        ;86A460|8F9D647E|7E649D;
                       LDA.W #$007E                         ;86A464|A97E00  |      ;
                       STA.W $198A                          ;86A467|8D8A19  |82198A;
 
                     + STZ.W $041E                          ;86A46A|9C1E04  |82041E;
                       RTS                                  ;86A46D|60      |      ;
 
          CODE_86A46E:
                       LDA.W #$0004                         ;86A46E|A90400  |      ;
                       CMP.L $7E649D                        ;86A471|CF9D647E|7E649D;
                       BCC +                                ;86A475|900D    |86A484;
                       STA.W $041A                          ;86A477|8D1A04  |82041A;
                       STA.L $7E649D                        ;86A47A|8F9D647E|7E649D;
                       LDA.W #$007E                         ;86A47E|A97E00  |      ;
                       STA.W $198A                          ;86A481|8D8A19  |82198A;
 
                     + STZ.W $041E                          ;86A484|9C1E04  |82041E;
                       RTS                                  ;86A487|60      |      ;
 
          CODE_86A488:
                       LDA.W #$0005                         ;86A488|A90500  |      ;
                       CMP.L $7E649D                        ;86A48B|CF9D647E|7E649D;
                       BCC +                                ;86A48F|900D    |86A49E;
                       STA.W $041A                          ;86A491|8D1A04  |82041A;
                       STA.L $7E649D                        ;86A494|8F9D647E|7E649D;
                       LDA.W #$007F                         ;86A498|A97F00  |      ;
                       STA.W $198A                          ;86A49B|8D8A19  |82198A;
 
                     + STZ.W $041E                          ;86A49E|9C1E04  |82041E;
                       RTS                                  ;86A4A1|60      |      ;
 
       CODE_FN_86A4A2:
                       TYX                                  ;86A4A2|BB      |      ;
                       LDA.W $03FA                          ;86A4A3|ADFA03  |8203FA;
                       DEC A                                ;86A4A6|3A      |      ;
                       DEC A                                ;86A4A7|3A      |      ;
                       STA.B $00                            ;86A4A8|8500    |000000;
 
                     - LDA.W Board,X                        ;86A4AA|BD7C0F  |820F7C;
                       BEQ +                                ;86A4AD|F013    |86A4C2;
                       BIT.W #$0100                         ;86A4AF|890001  |      ;
                       BNE ++                               ;86A4B2|D018    |86A4CC;
                       BIT.W #$0C00                         ;86A4B4|89000C  |      ;
                       BNE +                                ;86A4B7|D009    |86A4C2;
                       LDA.W $0D7C,X                        ;86A4B9|BD7C0D  |820D7C;
                       ORA.W #$0040                         ;86A4BC|094000  |      ;
                       STA.W $0D7C,X                        ;86A4BF|9D7C0D  |820D7C;
 
                     + TXA                                  ;86A4C2|8A      |      ;
                       SEC                                  ;86A4C3|38      |      ;
                       SBC.W #$0010                         ;86A4C4|E91000  |      ;
                       TAX                                  ;86A4C7|AA      |      ;
                       DEC.B $00                            ;86A4C8|C600    |000000;
                       BPL -                                ;86A4CA|10DE    |86A4AA;
 
                    ++ RTS                                  ;86A4CC|60      |      ;
 
       CODE_FN_86A4CD:
                       TYX                                  ;86A4CD|BB      |      ;
                       LDA.W $03FA                          ;86A4CE|ADFA03  |8203FA;
                       DEC A                                ;86A4D1|3A      |      ;
                       DEC A                                ;86A4D2|3A      |      ;
                       STA.B $00                            ;86A4D3|8500    |000000;
 
                     - LDA.W $0F7E,X                        ;86A4D5|BD7E0F  |820F7E;
                       BEQ +                                ;86A4D8|F013    |86A4ED;
                       BIT.W #$0100                         ;86A4DA|890001  |      ;
                       BNE ++                               ;86A4DD|D018    |86A4F7;
                       BIT.W #$0C00                         ;86A4DF|89000C  |      ;
                       BNE +                                ;86A4E2|D009    |86A4ED;
                       LDA.W $0D7E,X                        ;86A4E4|BD7E0D  |820D7E;
                       ORA.W #$0040                         ;86A4E7|094000  |      ;
                       STA.W $0D7E,X                        ;86A4EA|9D7E0D  |820D7E;
 
                     + TXA                                  ;86A4ED|8A      |      ;
                       SEC                                  ;86A4EE|38      |      ;
                       SBC.W #$0010                         ;86A4EF|E91000  |      ;
                       TAX                                  ;86A4F2|AA      |      ;
                       DEC.B $00                            ;86A4F3|C600    |000000;
                       BPL -                                ;86A4F5|10DE    |86A4D5;
 
                    ++ RTS                                  ;86A4F7|60      |      ;
 
       CODE_FN_86A4F8:
                       TYX                                  ;86A4F8|BB      |      ;
                       LDA.W $03FA                          ;86A4F9|ADFA03  |8203FA;
                       DEC A                                ;86A4FC|3A      |      ;
                       DEC A                                ;86A4FD|3A      |      ;
                       STA.B $00                            ;86A4FE|8500    |000000;
 
                     - LDA.W $0F80,X                        ;86A500|BD800F  |820F80;
                       BEQ +                                ;86A503|F013    |86A518;
                       BIT.W #$0100                         ;86A505|890001  |      ;
                       BNE ++                               ;86A508|D018    |86A522;
                       BIT.W #$0C00                         ;86A50A|89000C  |      ;
                       BNE +                                ;86A50D|D009    |86A518;
                       LDA.W $0D80,X                        ;86A50F|BD800D  |820D80;
                       ORA.W #$0040                         ;86A512|094000  |      ;
                       STA.W $0D80,X                        ;86A515|9D800D  |820D80;
 
                     + TXA                                  ;86A518|8A      |      ;
                       SEC                                  ;86A519|38      |      ;
                       SBC.W #$0010                         ;86A51A|E91000  |      ;
                       TAX                                  ;86A51D|AA      |      ;
                       DEC.B $00                            ;86A51E|C600    |000000;
                       BPL -                                ;86A520|10DE    |86A500;
 
                    ++ RTS                                  ;86A522|60      |      ;
 
       CODE_FN_86A523:
                       TYX                                  ;86A523|BB      |      ;
                       LDA.W $03FA                          ;86A524|ADFA03  |8203FA;
                       DEC A                                ;86A527|3A      |      ;
                       DEC A                                ;86A528|3A      |      ;
                       STA.B $00                            ;86A529|8500    |000000;
 
                     - LDA.W $0F82,X                        ;86A52B|BD820F  |820F82;
                       BEQ +                                ;86A52E|F013    |86A543;
                       BIT.W #$0100                         ;86A530|890001  |      ;
                       BNE ++                               ;86A533|D018    |86A54D;
                       BIT.W #$0C00                         ;86A535|89000C  |      ;
                       BNE +                                ;86A538|D009    |86A543;
                       LDA.W $0D82,X                        ;86A53A|BD820D  |820D82;
                       ORA.W #$0040                         ;86A53D|094000  |      ;
                       STA.W $0D82,X                        ;86A540|9D820D  |820D82;
 
                     + TXA                                  ;86A543|8A      |      ;
                       SEC                                  ;86A544|38      |      ;
                       SBC.W #$0010                         ;86A545|E91000  |      ;
                       TAX                                  ;86A548|AA      |      ;
                       DEC.B $00                            ;86A549|C600    |000000;
                       BPL -                                ;86A54B|10DE    |86A52B;
 
                    ++ RTS                                  ;86A54D|60      |      ;
 
       CODE_FN_86A54E:
                       TYX                                  ;86A54E|BB      |      ;
                       LDA.W $03FA                          ;86A54F|ADFA03  |8203FA;
                       DEC A                                ;86A552|3A      |      ;
                       DEC A                                ;86A553|3A      |      ;
                       STA.B $00                            ;86A554|8500    |000000;
 
                     - LDA.W $0F84,X                        ;86A556|BD840F  |820F84;
                       BEQ +                                ;86A559|F013    |86A56E;
                       BIT.W #$0100                         ;86A55B|890001  |      ;
                       BNE ++                               ;86A55E|D018    |86A578;
                       BIT.W #$0C00                         ;86A560|89000C  |      ;
                       BNE +                                ;86A563|D009    |86A56E;
                       LDA.W $0D84,X                        ;86A565|BD840D  |820D84;
                       ORA.W #$0040                         ;86A568|094000  |      ;
                       STA.W $0D84,X                        ;86A56B|9D840D  |820D84;
 
                     + TXA                                  ;86A56E|8A      |      ;
                       SEC                                  ;86A56F|38      |      ;
                       SBC.W #$0010                         ;86A570|E91000  |      ;
                       TAX                                  ;86A573|AA      |      ;
                       DEC.B $00                            ;86A574|C600    |000000;
                       BPL -                                ;86A576|10DE    |86A556;
 
                    ++ RTS                                  ;86A578|60      |      ;
 
       CODE_FN_86A579:
                       TYX                                  ;86A579|BB      |      ;
                       LDA.W $03FA                          ;86A57A|ADFA03  |8203FA;
                       DEC A                                ;86A57D|3A      |      ;
                       DEC A                                ;86A57E|3A      |      ;
                       STA.B $00                            ;86A57F|8500    |000000;
 
                     - LDA.W $0F86,X                        ;86A581|BD860F  |820F86;
                       BEQ +                                ;86A584|F013    |86A599;
                       BIT.W #$0100                         ;86A586|890001  |      ;
                       BNE ++                               ;86A589|D018    |86A5A3;
                       BIT.W #$0C00                         ;86A58B|89000C  |      ;
                       BNE +                                ;86A58E|D009    |86A599;
                       LDA.W $0D86,X                        ;86A590|BD860D  |820D86;
                       ORA.W #$0040                         ;86A593|094000  |      ;
                       STA.W $0D86,X                        ;86A596|9D860D  |820D86;
 
                     + TXA                                  ;86A599|8A      |      ;
                       SEC                                  ;86A59A|38      |      ;
                       SBC.W #$0010                         ;86A59B|E91000  |      ;
                       TAX                                  ;86A59E|AA      |      ;
                       DEC.B $00                            ;86A59F|C600    |000000;
                       BPL -                                ;86A5A1|10DE    |86A581;
 
                    ++ RTS                                  ;86A5A3|60      |      ;
 
       CODE_FL_86A5A4:
                       LDA.W $0364                          ;86A5A4|AD6403  |820364;
                       SEC                                  ;86A5A7|38      |      ;
                       SBC.W #$0042                         ;86A5A8|E94200  |      ;
                       STA.W $0398                          ;86A5AB|8D9803  |820398;
                       LDY.W #$0032                         ;86A5AE|A03200  |      ;
                       LDA.B [$2A],Y                        ;86A5B1|B72A    |00002A;
                       BEQ +                                ;86A5B3|F009    |86A5BE;
                       STY.W $0394                          ;86A5B5|8C9403  |820394;
                       JSR.W CODE_FN_86ABA7                 ;86A5B8|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A5BB|20DAAB  |86ABDA;
 
                     + LDY.W #$0034                         ;86A5BE|A03400  |      ;
                       LDA.B [$2A],Y                        ;86A5C1|B72A    |00002A;
                       BEQ +                                ;86A5C3|F00C    |86A5D1;
                       STY.W $0394                          ;86A5C5|8C9403  |820394;
                       JSR.W CODE_FN_86ABA7                 ;86A5C8|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A5CB|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A5CE|200DAC  |86AC0D;
 
                     + LDY.W #$0036                         ;86A5D1|A03600  |      ;
                       LDA.B [$2A],Y                        ;86A5D4|B72A    |00002A;
                       BEQ +                                ;86A5D6|F00C    |86A5E4;
                       STY.W $0394                          ;86A5D8|8C9403  |000394;
                       JSR.W CODE_FN_86ABA7                 ;86A5DB|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A5DE|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A5E1|200DAC  |86AC0D;
 
                     + LDY.W #$0038                         ;86A5E4|A03800  |      ;
                       LDA.B [$2A],Y                        ;86A5E7|B72A    |00002A;
                       BEQ +                                ;86A5E9|F00C    |86A5F7;
                       STY.W $0394                          ;86A5EB|8C9403  |000394;
                       JSR.W CODE_FN_86ABA7                 ;86A5EE|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A5F1|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A5F4|200DAC  |86AC0D;
 
                     + LDY.W #$003A                         ;86A5F7|A03A00  |      ;
                       LDA.B [$2A],Y                        ;86A5FA|B72A    |00002A;
                       BEQ +                                ;86A5FC|F00C    |86A60A;
                       STY.W $0394                          ;86A5FE|8C9403  |000394;
                       JSR.W CODE_FN_86ABA7                 ;86A601|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A604|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A607|200DAC  |86AC0D;
 
                     + LDY.W #$003C                         ;86A60A|A03C00  |      ;
                       LDA.B [$2A],Y                        ;86A60D|B72A    |00002A;
                       BEQ +                                ;86A60F|F009    |86A61A;
                       STY.W $0394                          ;86A611|8C9403  |820394;
                       JSR.W CODE_FN_86ABA7                 ;86A614|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86A617|200DAC  |86AC0D;
 
                     + LDY.W #$0042                         ;86A61A|A04200  |      ;
                       LDA.B [$2A],Y                        ;86A61D|B72A    |00002A;
                       BEQ +                                ;86A61F|F00C    |86A62D;
                       STY.W $0394                          ;86A621|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A624|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A627|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A62A|20DAAB  |86ABDA;
 
                     + LDY.W #$0044                         ;86A62D|A04400  |      ;
                       LDA.B [$2A],Y                        ;86A630|B72A    |00002A;
                       BEQ +                                ;86A632|F00F    |86A643;
                       STY.W $0394                          ;86A634|8C9403  |000394;
                       JSR.W CODE_FN_86AB73                 ;86A637|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A63A|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A63D|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A640|200DAC  |86AC0D;
 
                     + LDY.W #$0046                         ;86A643|A04600  |      ;
                       LDA.B [$2A],Y                        ;86A646|B72A    |00002A;
                       BEQ +                                ;86A648|F00F    |86A659;
                       STY.W $0394                          ;86A64A|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A64D|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A650|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A653|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A656|200DAC  |86AC0D;
 
                     + LDY.W #$0048                         ;86A659|A04800  |      ;
                       LDA.B [$2A],Y                        ;86A65C|B72A    |00002A;
                       BEQ +                                ;86A65E|F00F    |86A66F;
                       STY.W $0394                          ;86A660|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A663|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A666|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A669|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A66C|200DAC  |86AC0D;
 
                     + LDY.W #$004A                         ;86A66F|A04A00  |      ;
                       LDA.B [$2A],Y                        ;86A672|B72A    |00002A;
                       BEQ +                                ;86A674|F00F    |86A685;
                       STY.W $0394                          ;86A676|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A679|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A67C|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A67F|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A682|200DAC  |86AC0D;
 
                     + LDY.W #$004C                         ;86A685|A04C00  |      ;
                       LDA.B [$2A],Y                        ;86A688|B72A    |00002A;
                       BEQ +                                ;86A68A|F00C    |86A698;
                       STY.W $0394                          ;86A68C|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A68F|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A692|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86A695|200DAC  |86AC0D;
 
                     + LDY.W #$0052                         ;86A698|A05200  |      ;
                       LDA.B [$2A],Y                        ;86A69B|B72A    |00002A;
                       BEQ +                                ;86A69D|F00C    |86A6AB;
                       STY.W $0394                          ;86A69F|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A6A2|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A6A5|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A6A8|20DAAB  |86ABDA;
 
                     + LDY.W #$0054                         ;86A6AB|A05400  |      ;
                       LDA.B [$2A],Y                        ;86A6AE|B72A    |00002A;
                       BEQ +                                ;86A6B0|F00F    |86A6C1;
                       STY.W $0394                          ;86A6B2|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A6B5|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A6B8|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A6BB|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A6BE|200DAC  |86AC0D;
 
                     + LDY.W #$0056                         ;86A6C1|A05600  |      ;
                       LDA.B [$2A],Y                        ;86A6C4|B72A    |00002A;
                       BEQ +                                ;86A6C6|F00F    |86A6D7;
                       STY.W $0394                          ;86A6C8|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A6CB|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A6CE|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A6D1|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A6D4|200DAC  |86AC0D;
 
                     + LDY.W #$0058                         ;86A6D7|A05800  |      ;
                       LDA.B [$2A],Y                        ;86A6DA|B72A    |00002A;
                       BEQ +                                ;86A6DC|F00F    |86A6ED;
                       STY.W $0394                          ;86A6DE|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A6E1|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A6E4|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A6E7|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A6EA|200DAC  |86AC0D;
 
                     + LDY.W #$005A                         ;86A6ED|A05A00  |      ;
                       LDA.B [$2A],Y                        ;86A6F0|B72A    |00002A;
                       BEQ +                                ;86A6F2|F00F    |86A703;
                       STY.W $0394                          ;86A6F4|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A6F7|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A6FA|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A6FD|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A700|200DAC  |86AC0D;
 
                     + LDY.W #$005C                         ;86A703|A05C00  |      ;
                       LDA.B [$2A],Y                        ;86A706|B72A    |00002A;
                       BEQ +                                ;86A708|F00C    |86A716;
                       STY.W $0394                          ;86A70A|8C9403  |000394;
                       JSR.W CODE_FN_86AB73                 ;86A70D|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A710|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86A713|200DAC  |86AC0D;
 
                     + LDY.W #$0062                         ;86A716|A06200  |      ;
                       LDA.B [$2A],Y                        ;86A719|B72A    |00002A;
                       BEQ +                                ;86A71B|F00C    |86A729;
                       STY.W $0394                          ;86A71D|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A720|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A723|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A726|20DAAB  |86ABDA;
 
                     + LDY.W #$0064                         ;86A729|A06400  |      ;
                       LDA.B [$2A],Y                        ;86A72C|B72A    |00002A;
                       BEQ +                                ;86A72E|F00F    |86A73F;
                       STY.W $0394                          ;86A730|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A733|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A736|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A739|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A73C|200DAC  |86AC0D;
 
                     + LDY.W #$0066                         ;86A73F|A06600  |      ;
                       LDA.B [$2A],Y                        ;86A742|B72A    |00002A;
                       BEQ +                                ;86A744|F00F    |86A755;
                       STY.W $0394                          ;86A746|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A749|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A74C|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A74F|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A752|200DAC  |86AC0D;
 
                     + LDY.W #$0068                         ;86A755|A06800  |      ;
                       LDA.B [$2A],Y                        ;86A758|B72A    |00002A;
                       BEQ +                                ;86A75A|F00F    |86A76B;
                       STY.W $0394                          ;86A75C|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A75F|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A762|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A765|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A768|200DAC  |86AC0D;
 
                     + LDY.W #$006A                         ;86A76B|A06A00  |      ;
                       LDA.B [$2A],Y                        ;86A76E|B72A    |00002A;
                       BEQ +                                ;86A770|F00F    |86A781;
                       STY.W $0394                          ;86A772|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A775|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A778|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A77B|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A77E|200DAC  |86AC0D;
 
                     + LDY.W #$006C                         ;86A781|A06C00  |      ;
                       LDA.B [$2A],Y                        ;86A784|B72A    |00002A;
                       BEQ +                                ;86A786|F00C    |86A794;
                       STY.W $0394                          ;86A788|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A78B|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A78E|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86A791|200DAC  |86AC0D;
 
                     + LDY.W #$0072                         ;86A794|A07200  |      ;
                       LDA.B [$2A],Y                        ;86A797|B72A    |00002A;
                       BEQ +                                ;86A799|F00C    |86A7A7;
                       STY.W $0394                          ;86A79B|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A79E|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A7A1|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A7A4|20DAAB  |86ABDA;
 
                     + LDY.W #$0074                         ;86A7A7|A07400  |      ;
                       LDA.B [$2A],Y                        ;86A7AA|B72A    |00002A;
                       BEQ +                                ;86A7AC|F00F    |86A7BD;
                       STY.W $0394                          ;86A7AE|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A7B1|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A7B4|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A7B7|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A7BA|200DAC  |86AC0D;
 
                     + LDY.W #$0076                         ;86A7BD|A07600  |      ;
                       LDA.B [$2A],Y                        ;86A7C0|B72A    |00002A;
                       BEQ +                                ;86A7C2|F00F    |86A7D3;
                       STY.W $0394                          ;86A7C4|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A7C7|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A7CA|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A7CD|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A7D0|200DAC  |86AC0D;
 
                     + LDY.W #$0078                         ;86A7D3|A07800  |      ;
                       LDA.B [$2A],Y                        ;86A7D6|B72A    |00002A;
                       BEQ +                                ;86A7D8|F00F    |86A7E9;
                       STY.W $0394                          ;86A7DA|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A7DD|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A7E0|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A7E3|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A7E6|200DAC  |86AC0D;
 
                     + LDY.W #$007A                         ;86A7E9|A07A00  |      ;
                       LDA.B [$2A],Y                        ;86A7EC|B72A    |00002A;
                       BEQ +                                ;86A7EE|F00F    |86A7FF;
                       STY.W $0394                          ;86A7F0|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A7F3|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A7F6|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A7F9|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A7FC|200DAC  |86AC0D;
 
                     + LDY.W #$007C                         ;86A7FF|A07C00  |      ;
                       LDA.B [$2A],Y                        ;86A802|B72A    |00002A;
                       BEQ +                                ;86A804|F00C    |86A812;
                       STY.W $0394                          ;86A806|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A809|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A80C|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86A80F|200DAC  |86AC0D;
 
                     + LDY.W #$0082                         ;86A812|A08200  |      ;
                       LDA.B [$2A],Y                        ;86A815|B72A    |00002A;
                       BEQ +                                ;86A817|F00C    |86A825;
                       STY.W $0394                          ;86A819|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A81C|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A81F|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A822|20DAAB  |86ABDA;
 
                     + LDY.W #$0084                         ;86A825|A08400  |      ;
                       LDA.B [$2A],Y                        ;86A828|B72A    |00002A;
                       BEQ +                                ;86A82A|F00F    |86A83B;
                       STY.W $0394                          ;86A82C|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A82F|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A832|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A835|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A838|200DAC  |86AC0D;
 
                     + LDY.W #$0086                         ;86A83B|A08600  |      ;
                       LDA.B [$2A],Y                        ;86A83E|B72A    |00002A;
                       BEQ +                                ;86A840|F00F    |86A851;
                       STY.W $0394                          ;86A842|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A845|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A848|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A84B|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A84E|200DAC  |86AC0D;
 
                     + LDY.W #$0088                         ;86A851|A08800  |      ;
                       LDA.B [$2A],Y                        ;86A854|B72A    |00002A;
                       BEQ +                                ;86A856|F00F    |86A867;
                       STY.W $0394                          ;86A858|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A85B|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A85E|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A861|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A864|200DAC  |86AC0D;
 
                     + LDY.W #$008A                         ;86A867|A08A00  |      ;
                       LDA.B [$2A],Y                        ;86A86A|B72A    |00002A;
                       BEQ +                                ;86A86C|F00F    |86A87D;
                       STY.W $0394                          ;86A86E|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A871|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A874|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A877|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A87A|200DAC  |86AC0D;
 
                     + LDY.W #$008C                         ;86A87D|A08C00  |      ;
                       LDA.B [$2A],Y                        ;86A880|B72A    |00002A;
                       BEQ +                                ;86A882|F00C    |86A890;
                       STY.W $0394                          ;86A884|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A887|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A88A|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86A88D|200DAC  |86AC0D;
 
                     + LDY.W #$0092                         ;86A890|A09200  |      ;
                       LDA.B [$2A],Y                        ;86A893|B72A    |00002A;
                       BEQ +                                ;86A895|F00C    |86A8A3;
                       STY.W $0394                          ;86A897|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A89A|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A89D|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A8A0|20DAAB  |86ABDA;
 
                     + LDY.W #$0094                         ;86A8A3|A09400  |      ;
                       LDA.B [$2A],Y                        ;86A8A6|B72A    |00002A;
                       BEQ +                                ;86A8A8|F00F    |86A8B9;
                       STY.W $0394                          ;86A8AA|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A8AD|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A8B0|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A8B3|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A8B6|200DAC  |86AC0D;
 
                     + LDY.W #$0096                         ;86A8B9|A09600  |      ;
                       LDA.B [$2A],Y                        ;86A8BC|B72A    |00002A;
                       BEQ +                                ;86A8BE|F00F    |86A8CF;
                       STY.W $0394                          ;86A8C0|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A8C3|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A8C6|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A8C9|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A8CC|200DAC  |86AC0D;
 
                     + LDY.W #$0098                         ;86A8CF|A09800  |      ;
                       LDA.B [$2A],Y                        ;86A8D2|B72A    |00002A;
                       BEQ +                                ;86A8D4|F00F    |86A8E5;
                       STY.W $0394                          ;86A8D6|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A8D9|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A8DC|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A8DF|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A8E2|200DAC  |86AC0D;
 
                     + LDY.W #$009A                         ;86A8E5|A09A00  |      ;
                       LDA.B [$2A],Y                        ;86A8E8|B72A    |00002A;
                       BEQ +                                ;86A8EA|F00F    |86A8FB;
                       STY.W $0394                          ;86A8EC|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A8EF|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A8F2|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A8F5|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A8F8|200DAC  |86AC0D;
 
                     + LDY.W #$009C                         ;86A8FB|A09C00  |      ;
                       LDA.B [$2A],Y                        ;86A8FE|B72A    |00002A;
                       BEQ +                                ;86A900|F00C    |86A90E;
                       STY.W $0394                          ;86A902|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A905|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A908|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86A90B|200DAC  |86AC0D;
 
                     + LDY.W #$00A2                         ;86A90E|A0A200  |      ;
                       LDA.B [$2A],Y                        ;86A911|B72A    |00002A;
                       BEQ +                                ;86A913|F00C    |86A921;
                       STY.W $0394                          ;86A915|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A918|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A91B|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A91E|20DAAB  |86ABDA;
 
                     + LDY.W #$00A4                         ;86A921|A0A400  |      ;
                       LDA.B [$2A],Y                        ;86A924|B72A    |00002A;
                       BEQ +                                ;86A926|F00F    |86A937;
                       STY.W $0394                          ;86A928|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A92B|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A92E|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A931|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A934|200DAC  |86AC0D;
 
                     + LDY.W #$00A6                         ;86A937|A0A600  |      ;
                       LDA.B [$2A],Y                        ;86A93A|B72A    |00002A;
                       BEQ +                                ;86A93C|F00F    |86A94D;
                       STY.W $0394                          ;86A93E|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A941|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A944|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A947|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A94A|200DAC  |86AC0D;
 
                     + LDY.W #$00A8                         ;86A94D|A0A800  |      ;
                       LDA.B [$2A],Y                        ;86A950|B72A    |00002A;
                       BEQ +                                ;86A952|F00F    |86A963;
                       STY.W $0394                          ;86A954|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A957|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A95A|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A95D|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A960|200DAC  |86AC0D;
 
                     + LDY.W #$00AA                         ;86A963|A0AA00  |      ;
                       LDA.B [$2A],Y                        ;86A966|B72A    |00002A;
                       BEQ +                                ;86A968|F00F    |86A979;
                       STY.W $0394                          ;86A96A|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A96D|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A970|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A973|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A976|200DAC  |86AC0D;
 
                     + LDY.W #$00AC                         ;86A979|A0AC00  |      ;
                       LDA.B [$2A],Y                        ;86A97C|B72A    |00002A;
                       BEQ +                                ;86A97E|F00C    |86A98C;
                       STY.W $0394                          ;86A980|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A983|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A986|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86A989|200DAC  |86AC0D;
 
                     + LDY.W #$00B2                         ;86A98C|A0B200  |      ;
                       LDA.B [$2A],Y                        ;86A98F|B72A    |00002A;
                       BEQ +                                ;86A991|F00C    |86A99F;
                       STY.W $0394                          ;86A993|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A996|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A999|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A99C|20DAAB  |86ABDA;
 
                     + LDY.W #$00B4                         ;86A99F|A0B400  |      ;
                       LDA.B [$2A],Y                        ;86A9A2|B72A    |00002A;
                       BEQ +                                ;86A9A4|F00F    |86A9B5;
                       STY.W $0394                          ;86A9A6|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A9A9|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A9AC|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A9AF|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A9B2|200DAC  |86AC0D;
 
                     + LDY.W #$00B6                         ;86A9B5|A0B600  |      ;
                       LDA.B [$2A],Y                        ;86A9B8|B72A    |00002A;
                       BEQ +                                ;86A9BA|F00F    |86A9CB;
                       STY.W $0394                          ;86A9BC|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A9BF|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A9C2|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A9C5|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A9C8|200DAC  |86AC0D;
 
                     + LDY.W #$00B8                         ;86A9CB|A0B800  |      ;
                       LDA.B [$2A],Y                        ;86A9CE|B72A    |00002A;
                       BEQ +                                ;86A9D0|F00F    |86A9E1;
                       STY.W $0394                          ;86A9D2|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A9D5|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A9D8|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A9DB|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A9DE|200DAC  |86AC0D;
 
                     + LDY.W #$00BA                         ;86A9E1|A0BA00  |      ;
                       LDA.B [$2A],Y                        ;86A9E4|B72A    |00002A;
                       BEQ +                                ;86A9E6|F00F    |86A9F7;
                       STY.W $0394                          ;86A9E8|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86A9EB|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86A9EE|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86A9F1|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86A9F4|200DAC  |86AC0D;
 
                     + LDY.W #$00BC                         ;86A9F7|A0BC00  |      ;
                       LDA.B [$2A],Y                        ;86A9FA|B72A    |00002A;
                       BEQ +                                ;86A9FC|F00C    |86AA0A;
                       STY.W $0394                          ;86A9FE|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AA01|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AA04|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86AA07|200DAC  |86AC0D;
 
                     + LDY.W #$00C2                         ;86AA0A|A0C200  |      ;
                       LDA.B [$2A],Y                        ;86AA0D|B72A    |00002A;
                       BEQ +                                ;86AA0F|F00C    |86AA1D;
                       STY.W $0394                          ;86AA11|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AA14|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AA17|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AA1A|20DAAB  |86ABDA;
 
                     + LDY.W #$00C4                         ;86AA1D|A0C400  |      ;
                       LDA.B [$2A],Y                        ;86AA20|B72A    |00002A;
                       BEQ +                                ;86AA22|F00F    |86AA33;
                       STY.W $0394                          ;86AA24|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AA27|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AA2A|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AA2D|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AA30|200DAC  |86AC0D;
 
                     + LDY.W #$00C6                         ;86AA33|A0C600  |      ;
                       LDA.B [$2A],Y                        ;86AA36|B72A    |00002A;
                       BEQ +                                ;86AA38|F00F    |86AA49;
                       STY.W $0394                          ;86AA3A|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AA3D|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AA40|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AA43|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AA46|200DAC  |86AC0D;
 
                     + LDY.W #$00C8                         ;86AA49|A0C800  |      ;
                       LDA.B [$2A],Y                        ;86AA4C|B72A    |00002A;
                       BEQ +                                ;86AA4E|F00F    |86AA5F;
                       STY.W $0394                          ;86AA50|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AA53|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AA56|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AA59|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AA5C|200DAC  |86AC0D;
 
                     + LDY.W #$00CA                         ;86AA5F|A0CA00  |      ;
                       LDA.B [$2A],Y                        ;86AA62|B72A    |00002A;
                       BEQ +                                ;86AA64|F00F    |86AA75;
                       STY.W $0394                          ;86AA66|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AA69|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AA6C|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AA6F|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AA72|200DAC  |86AC0D;
 
                     + LDY.W #$00CC                         ;86AA75|A0CC00  |      ;
                       LDA.B [$2A],Y                        ;86AA78|B72A    |00002A;
                       BEQ +                                ;86AA7A|F00C    |86AA88;
                       STY.W $0394                          ;86AA7C|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AA7F|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AA82|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86AA85|200DAC  |86AC0D;
 
                     + LDY.W #$00D2                         ;86AA88|A0D200  |      ;
                       LDA.B [$2A],Y                        ;86AA8B|B72A    |00002A;
                       BEQ +                                ;86AA8D|F00C    |86AA9B;
                       STY.W $0394                          ;86AA8F|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AA92|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AA95|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AA98|20DAAB  |86ABDA;
 
                     + LDY.W #$00D4                         ;86AA9B|A0D400  |      ;
                       LDA.B [$2A],Y                        ;86AA9E|B72A    |00002A;
                       BEQ +                                ;86AAA0|F00F    |86AAB1;
                       STY.W $0394                          ;86AAA2|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AAA5|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AAA8|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AAAB|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AAAE|200DAC  |86AC0D;
 
                     + LDY.W #$00D6                         ;86AAB1|A0D600  |      ;
                       LDA.B [$2A],Y                        ;86AAB4|B72A    |00002A;
                       BEQ +                                ;86AAB6|F00F    |86AAC7;
                       STY.W $0394                          ;86AAB8|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AABB|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AABE|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AAC1|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AAC4|200DAC  |86AC0D;
 
                     + LDY.W #$00D8                         ;86AAC7|A0D800  |      ;
                       LDA.B [$2A],Y                        ;86AACA|B72A    |00002A;
                       BEQ +                                ;86AACC|F00F    |86AADD;
                       STY.W $0394                          ;86AACE|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AAD1|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AAD4|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AAD7|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AADA|200DAC  |86AC0D;
 
                     + LDY.W #$00DA                         ;86AADD|A0DA00  |      ;
                       LDA.B [$2A],Y                        ;86AAE0|B72A    |00002A;
                       BEQ +                                ;86AAE2|F00F    |86AAF3;
                       STY.W $0394                          ;86AAE4|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AAE7|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AAEA|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86ABDA                 ;86AAED|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AAF0|200DAC  |86AC0D;
 
                     + LDY.W #$00DC                         ;86AAF3|A0DC00  |      ;
                       LDA.B [$2A],Y                        ;86AAF6|B72A    |00002A;
                       BEQ +                                ;86AAF8|F00C    |86AB06;
                       STY.W $0394                          ;86AAFA|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AAFD|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABA7                 ;86AB00|20A7AB  |86ABA7;
                       JSR.W CODE_FN_86AC0D                 ;86AB03|200DAC  |86AC0D;
 
                     + LDY.W #$00E2                         ;86AB06|A0E200  |      ;
                       LDA.B [$2A],Y                        ;86AB09|B72A    |00002A;
                       BEQ +                                ;86AB0B|F009    |86AB16;
                       STY.W $0394                          ;86AB0D|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AB10|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABDA                 ;86AB13|20DAAB  |86ABDA;
 
                     + LDY.W #$00E4                         ;86AB16|A0E400  |      ;
                       LDA.B [$2A],Y                        ;86AB19|B72A    |00002A;
                       BEQ +                                ;86AB1B|F00C    |86AB29;
                       STY.W $0394                          ;86AB1D|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AB20|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABDA                 ;86AB23|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AB26|200DAC  |86AC0D;
 
                     + LDY.W #$00E6                         ;86AB29|A0E600  |      ;
                       LDA.B [$2A],Y                        ;86AB2C|B72A    |00002A;
                       BEQ +                                ;86AB2E|F00C    |86AB3C;
                       STY.W $0394                          ;86AB30|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AB33|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABDA                 ;86AB36|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AB39|200DAC  |86AC0D;
 
                     + LDY.W #$00E8                         ;86AB3C|A0E800  |      ;
                       LDA.B [$2A],Y                        ;86AB3F|B72A    |00002A;
                       BEQ +                                ;86AB41|F00C    |86AB4F;
                       STY.W $0394                          ;86AB43|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AB46|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABDA                 ;86AB49|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AB4C|200DAC  |86AC0D;
 
                     + LDY.W #$00EA                         ;86AB4F|A0EA00  |      ;
                       LDA.B [$2A],Y                        ;86AB52|B72A    |00002A;
                       BEQ +                                ;86AB54|F00C    |86AB62;
                       STY.W $0394                          ;86AB56|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AB59|2073AB  |86AB73;
                       JSR.W CODE_FN_86ABDA                 ;86AB5C|20DAAB  |86ABDA;
                       JSR.W CODE_FN_86AC0D                 ;86AB5F|200DAC  |86AC0D;
 
                     + LDY.W #$00EC                         ;86AB62|A0EC00  |      ;
                       LDA.B [$2A],Y                        ;86AB65|B72A    |00002A;
                       BEQ +                                ;86AB67|F009    |86AB72;
                       STY.W $0394                          ;86AB69|8C9403  |820394;
                       JSR.W CODE_FN_86AB73                 ;86AB6C|2073AB  |86AB73;
                       JSR.W CODE_FN_86AC0D                 ;86AB6F|200DAC  |86AC0D;
 
                     + RTL                                  ;86AB72|6B      |      ;
 
       CODE_FN_86AB73:
                       LDA.W $0394                          ;86AB73|AD9403  |820394;
                       CLC                                  ;86AB76|18      |      ;
                       ADC.W $0398                          ;86AB77|6D9803  |820398;
                       SEC                                  ;86AB7A|38      |      ;
                       SBC.W #$0010                         ;86AB7B|E91000  |      ;
                       TAX                                  ;86AB7E|AA      |      ;
                       LDA.W Board,X                        ;86AB7F|BD7C0F  |820F7C;
                       BIT.W #$0C00                         ;86AB82|89000C  |      ;
                       BEQ +                                ;86AB85|F01F    |86ABA6;
                       LDA.W $0D7C,X                        ;86AB87|BD7C0D  |820D7C;
                       BIT.W #$00A0                         ;86AB8A|89A000  |      ;
                       BNE +                                ;86AB8D|D017    |86ABA6;
                       BIT.W #$0200                         ;86AB8F|890002  |      ;
                       BEQ ++                               ;86AB92|F006    |86AB9A;
                       ORA.W #$0410                         ;86AB94|091004  |      ;
                       STA.W $0D7C,X                        ;86AB97|9D7C0D  |820D7C;
 
                    ++ LDA.W $0354                          ;86AB9A|AD5403  |820354;
                       BNE ++                               ;86AB9D|D004    |86ABA3;
                       JSR.W CODE_FN_86AC41                 ;86AB9F|2041AC  |86AC41;
                       RTS                                  ;86ABA2|60      |      ;
 
                    ++ JSR.W CODE_FN_86ACC8                 ;86ABA3|20C8AC  |86ACC8;
 
                     + RTS                                  ;86ABA6|60      |      ;
 
       CODE_FN_86ABA7:
                       LDA.W $0394                          ;86ABA7|AD9403  |820394;
                       CLC                                  ;86ABAA|18      |      ;
                       ADC.W $0398                          ;86ABAB|6D9803  |820398;
                       ADC.W #$0010                         ;86ABAE|691000  |      ;
                       TAX                                  ;86ABB1|AA      |      ;
                       LDA.W Board,X                        ;86ABB2|BD7C0F  |820F7C;
                       BIT.W #$0C00                         ;86ABB5|89000C  |      ;
                       BEQ +                                ;86ABB8|F01F    |86ABD9;
                       LDA.W $0D7C,X                        ;86ABBA|BD7C0D  |820D7C;
                       BIT.W #$00A0                         ;86ABBD|89A000  |      ;
                       BNE +                                ;86ABC0|D017    |86ABD9;
                       BIT.W #$0200                         ;86ABC2|890002  |      ;
                       BEQ ++                               ;86ABC5|F006    |86ABCD;
                       ORA.W #$0410                         ;86ABC7|091004  |      ;
                       STA.W $0D7C,X                        ;86ABCA|9D7C0D  |820D7C;
 
                    ++ LDA.W $0354                          ;86ABCD|AD5403  |820354;
                       BNE ++                               ;86ABD0|D004    |86ABD6;
                       JSR.W CODE_FN_86AC41                 ;86ABD2|2041AC  |86AC41;
                       RTS                                  ;86ABD5|60      |      ;
 
                    ++ JSR.W CODE_FN_86ACC8                 ;86ABD6|20C8AC  |86ACC8;
 
                     + RTS                                  ;86ABD9|60      |      ;
 
       CODE_FN_86ABDA:
                       LDA.W $0394                          ;86ABDA|AD9403  |820394;
                       CLC                                  ;86ABDD|18      |      ;
                       ADC.W $0398                          ;86ABDE|6D9803  |820398;
                       ADC.W #$0002                         ;86ABE1|690200  |      ;
                       TAX                                  ;86ABE4|AA      |      ;
                       LDA.W Board,X                        ;86ABE5|BD7C0F  |820F7C;
                       BIT.W #$0C00                         ;86ABE8|89000C  |      ;
                       BEQ +                                ;86ABEB|F01F    |86AC0C;
                       LDA.W $0D7C,X                        ;86ABED|BD7C0D  |820D7C;
                       BIT.W #$00A0                         ;86ABF0|89A000  |      ;
                       BNE +                                ;86ABF3|D017    |86AC0C;
                       BIT.W #$0200                         ;86ABF5|890002  |      ;
                       BEQ ++                               ;86ABF8|F006    |86AC00;
                       ORA.W #$0410                         ;86ABFA|091004  |      ;
                       STA.W $0D7C,X                        ;86ABFD|9D7C0D  |820D7C;
 
                    ++ LDA.W $0354                          ;86AC00|AD5403  |820354;
                       BNE ++                               ;86AC03|D004    |86AC09;
                       JSR.W CODE_FN_86AC41                 ;86AC05|2041AC  |86AC41;
                       RTS                                  ;86AC08|60      |      ;
 
                    ++ JSR.W CODE_FN_86ACC8                 ;86AC09|20C8AC  |86ACC8;
 
                     + RTS                                  ;86AC0C|60      |      ;
 
       CODE_FN_86AC0D:
                       LDA.W $0394                          ;86AC0D|AD9403  |820394;
                       CLC                                  ;86AC10|18      |      ;
                       ADC.W $0398                          ;86AC11|6D9803  |820398;
                       SEC                                  ;86AC14|38      |      ;
                       SBC.W #$0002                         ;86AC15|E90200  |      ;
                       TAX                                  ;86AC18|AA      |      ;
                       LDA.W Board,X                        ;86AC19|BD7C0F  |820F7C;
                       BIT.W #$0C00                         ;86AC1C|89000C  |      ;
                       BEQ +                                ;86AC1F|F01F    |86AC40;
                       LDA.W $0D7C,X                        ;86AC21|BD7C0D  |820D7C;
                       BIT.W #$00A0                         ;86AC24|89A000  |      ;
                       BNE +                                ;86AC27|D017    |86AC40;
                       BIT.W #$0200                         ;86AC29|890002  |      ;
                       BEQ ++                               ;86AC2C|F006    |86AC34;
                       ORA.W #$0410                         ;86AC2E|091004  |      ;
                       STA.W $0D7C,X                        ;86AC31|9D7C0D  |820D7C;
 
                    ++ LDA.W $0354                          ;86AC34|AD5403  |820354;
                       BNE ++                               ;86AC37|D004    |86AC3D;
                       JSR.W CODE_FN_86AC41                 ;86AC39|2041AC  |86AC41;
                       RTS                                  ;86AC3C|60      |      ;
 
                    ++ JSR.W CODE_FN_86ACC8                 ;86AC3D|20C8AC  |86ACC8;
 
                     + RTS                                  ;86AC40|60      |      ;
 
       CODE_FN_86AC41:
                       PHB                                  ;86AC41|8B      |      ;
                       PHK                                  ;86AC42|4B      |      ;
                       PLB                                  ;86AC43|AB      |      ;
                       TXA                                  ;86AC44|8A      |      ;
                       STA.L $7E80F6                        ;86AC45|8FF6807E|7E80F6;
                       LDA.L $7E7CF6,X                      ;86AC49|BFF67C7E|7E7CF6;
                       BNE +                                ;86AC4D|D003    |86AC52;
                       JMP.W CODE_JP_86ACBE                 ;86AC4F|4CBEAC  |86ACBE;
 
 
                     + STA.W $04AC                          ;86AC52|8DAC04  |8604AC;
                       LDX.W #$0000                         ;86AC55|A20000  |      ;
                       STX.W $04AE                          ;86AC58|8EAE04  |8604AE;
 
       CODE_JP_86AC5B:
                       LDA.L $7E80F6,X                      ;86AC5B|BFF6807E|7E80F6;
                       TAX                                  ;86AC5F|AA      |      ;
                       LDA.W #$0001                         ;86AC60|A90100  |      ;
                       STA.L $7E7EF6,X                      ;86AC63|9FF67E7E|7E7EF6;
                       INC.B $00                            ;86AC67|E600    |000000;
                       LDX.W $04AE                          ;86AC69|AEAE04  |8604AE;
                       LDA.W #$0006                         ;86AC6C|A90600  |      ;
                       STA.L $7E82F6,X                      ;86AC6F|9FF6827E|7E82F6;
 
                     - LDA.L $7E82F6,X                      ;86AC73|BFF6827E|7E82F6;
                       TAY                                  ;86AC77|A8      |      ;
                       LDA.W DATA8_86ACC0,Y                 ;86AC78|B9C0AC  |86ACC0;
                       CLC                                  ;86AC7B|18      |      ;
                       ADC.L $7E80F6,X                      ;86AC7C|7FF6807E|7E80F6;
                       STA.W $04B0                          ;86AC80|8DB004  |8604B0;
                       TAX                                  ;86AC83|AA      |      ;
                       LDA.L $7E7EF6,X                      ;86AC84|BFF67E7E|7E7EF6;
                       BNE CODE_86ACA5                      ;86AC88|D01B    |86ACA5;
                       LDA.L $7E7CF6,X                      ;86AC8A|BFF67C7E|7E7CF6;
                       CMP.W $04AC                          ;86AC8E|CDAC04  |8604AC;
                       BNE CODE_86ACA5                      ;86AC91|D012    |86ACA5;
                       LDX.W $04AE                          ;86AC93|AEAE04  |8604AE;
                       INX                                  ;86AC96|E8      |      ;
                       INX                                  ;86AC97|E8      |      ;
                       STX.W $04AE                          ;86AC98|8EAE04  |8604AE;
                       LDA.W $04B0                          ;86AC9B|ADB004  |8604B0;
                       STA.L $7E80F6,X                      ;86AC9E|9FF6807E|7E80F6;
                       JMP.W CODE_JP_86AC5B                 ;86ACA2|4C5BAC  |86AC5B;
 
          CODE_86ACA5:
                       LDX.W $04AE                          ;86ACA5|AEAE04  |8604AE;
                       LDA.L $7E82F6,X                      ;86ACA8|BFF6827E|7E82F6;
                       DEC A                                ;86ACAC|3A      |      ;
                       DEC A                                ;86ACAD|3A      |      ;
                       STA.L $7E82F6,X                      ;86ACAE|9FF6827E|7E82F6;
                       BPL -                                ;86ACB2|10BF    |86AC73;
                       LDA.W $04AE                          ;86ACB4|ADAE04  |8604AE;
                       DEC A                                ;86ACB7|3A      |      ;
                       DEC A                                ;86ACB8|3A      |      ;
                       STA.W $04AE                          ;86ACB9|8DAE04  |8604AE;
                       BPL CODE_86ACA5                      ;86ACBC|10E7    |86ACA5;
 
       CODE_JP_86ACBE:
                       PLB                                  ;86ACBE|AB      |      ;
                       RTS                                  ;86ACBF|60      |      ;
 
         DATA8_86ACC0:
                       db $F0,$FF,$02,$00,$10,$00,$FE,$FF   ;86ACC0|        |      ;
 
       CODE_FN_86ACC8:
                       PHB                                  ;86ACC8|8B      |      ;
                       PHK                                  ;86ACC9|4B      |      ;
                       PLB                                  ;86ACCA|AB      |      ;
                       TXA                                  ;86ACCB|8A      |      ;
                       STA.L $7E81F6                        ;86ACCC|8FF6817E|7E81F6;
                       LDA.L $7E7CF6,X                      ;86ACD0|BFF67C7E|7E7CF6;
                       BNE +                                ;86ACD4|D003    |86ACD9;
                       JMP.W CODE_JP_86AD45                 ;86ACD6|4C45AD  |86AD45;
 
 
                     + STA.W $04AC                          ;86ACD9|8DAC04  |8604AC;
                       LDX.W #$0000                         ;86ACDC|A20000  |      ;
                       STX.W $04AE                          ;86ACDF|8EAE04  |8604AE;
 
       CODE_JP_86ACE2:
                       LDA.L $7E81F6,X                      ;86ACE2|BFF6817E|7E81F6;
                       TAX                                  ;86ACE6|AA      |      ;
                       LDA.W #$0001                         ;86ACE7|A90100  |      ;
                       STA.L $7E7EF6,X                      ;86ACEA|9FF67E7E|7E7EF6;
                       INC.B $00                            ;86ACEE|E600    |000000;
                       LDX.W $04AE                          ;86ACF0|AEAE04  |8604AE;
                       LDA.W #$0006                         ;86ACF3|A90600  |      ;
                       STA.L $7E83F6,X                      ;86ACF6|9FF6837E|7E83F6;
 
                     - LDA.L $7E83F6,X                      ;86ACFA|BFF6837E|7E83F6;
                       TAY                                  ;86ACFE|A8      |      ;
                       LDA.W DATA8_86AD47,Y                 ;86ACFF|B947AD  |86AD47;
                       CLC                                  ;86AD02|18      |      ;
                       ADC.L $7E81F6,X                      ;86AD03|7FF6817E|7E81F6;
                       STA.W $04B0                          ;86AD07|8DB004  |8604B0;
                       TAX                                  ;86AD0A|AA      |      ;
                       LDA.L $7E7EF6,X                      ;86AD0B|BFF67E7E|7E7EF6;
                       BNE CODE_86AD2C                      ;86AD0F|D01B    |86AD2C;
                       LDA.L $7E7CF6,X                      ;86AD11|BFF67C7E|7E7CF6;
                       CMP.W $04AC                          ;86AD15|CDAC04  |8604AC;
                       BNE CODE_86AD2C                      ;86AD18|D012    |86AD2C;
                       LDX.W $04AE                          ;86AD1A|AEAE04  |8604AE;
                       INX                                  ;86AD1D|E8      |      ;
                       INX                                  ;86AD1E|E8      |      ;
                       STX.W $04AE                          ;86AD1F|8EAE04  |8604AE;
                       LDA.W $04B0                          ;86AD22|ADB004  |8604B0;
                       STA.L $7E81F6,X                      ;86AD25|9FF6817E|7E81F6;
                       JMP.W CODE_JP_86ACE2                 ;86AD29|4CE2AC  |86ACE2;
 
          CODE_86AD2C:
                       LDX.W $04AE                          ;86AD2C|AEAE04  |8604AE;
                       LDA.L $7E83F6,X                      ;86AD2F|BFF6837E|7E83F6;
                       DEC A                                ;86AD33|3A      |      ;
                       DEC A                                ;86AD34|3A      |      ;
                       STA.L $7E83F6,X                      ;86AD35|9FF6837E|7E83F6;
                       BPL -                                ;86AD39|10BF    |86ACFA;
                       LDA.W $04AE                          ;86AD3B|ADAE04  |8604AE;
                       DEC A                                ;86AD3E|3A      |      ;
                       DEC A                                ;86AD3F|3A      |      ;
                       STA.W $04AE                          ;86AD40|8DAE04  |8604AE;
                       BPL CODE_86AD2C                      ;86AD43|10E7    |86AD2C;
 
       CODE_JP_86AD45:
                       PLB                                  ;86AD45|AB      |      ;
                       RTS                                  ;86AD46|60      |      ;
 
         DATA8_86AD47:
                       db $F0,$FF,$02,$00,$10,$00,$FE,$FF   ;86AD47|        |      ;
 
       CODE_FN_86AD4F:
                       LDA.B $02                            ;86AD4F|A502    |000002;
                       STA.B [$2A],Y                        ;86AD51|972A    |00002A;
                       DEC.B $02                            ;86AD53|C602    |000002;
                       LDA.W $0D7C,X                        ;86AD55|BD7C0D  |820D7C;
                       ORA.W #$0020                         ;86AD58|092000  |      ;
                       STA.W $0D7C,X                        ;86AD5B|9D7C0D  |820D7C;
                       LDA.W Board,X                        ;86AD5E|BD7C0F  |820F7C;
                       AND.W #$FF00                         ;86AD61|2900FF  |      ;
                       STA.W Board,X                        ;86AD64|9D7C0F  |820F7C;
                       TXY                                  ;86AD67|9B      |      ;
                       JSL.L CODE_FL_85851D                 ;86AD68|221D8585|85851D;
                       RTS                                  ;86AD6C|60      |      ;
 
       CODE_FL_86AD6D:
                       DEC A                                ;86AD6D|3A      |      ;
                       STA.B $02                            ;86AD6E|8502    |000002;
                       LDA.L $7E7F28                        ;86AD70|AF287F7E|7E7F28;
                       BEQ +                                ;86AD74|F009    |86AD7F;
                       LDX.W #$0032                         ;86AD76|A23200  |      ;
                       LDY.W #$0032                         ;86AD79|A03200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AD7C|204FAD  |86AD4F;
 
                     + LDA.L $7E7F2A                        ;86AD7F|AF2A7F7E|7E7F2A;
                       BEQ +                                ;86AD83|F009    |86AD8E;
                       LDX.W #$0034                         ;86AD85|A23400  |      ;
                       LDY.W #$0034                         ;86AD88|A03400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AD8B|204FAD  |86AD4F;
 
                     + LDA.L $7E7F2C                        ;86AD8E|AF2C7F7E|7E7F2C;
                       BEQ +                                ;86AD92|F009    |86AD9D;
                       LDX.W #$0036                         ;86AD94|A23600  |      ;
                       LDY.W #$0036                         ;86AD97|A03600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AD9A|204FAD  |86AD4F;
 
                     + LDA.L $7E7F2E                        ;86AD9D|AF2E7F7E|7E7F2E;
                       BEQ +                                ;86ADA1|F009    |86ADAC;
                       LDX.W #$0038                         ;86ADA3|A23800  |      ;
                       LDY.W #$0038                         ;86ADA6|A03800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86ADA9|204FAD  |86AD4F;
 
                     + LDA.L $7E7F30                        ;86ADAC|AF307F7E|7E7F30;
                       BEQ +                                ;86ADB0|F009    |86ADBB;
                       LDX.W #$003A                         ;86ADB2|A23A00  |      ;
                       LDY.W #$003A                         ;86ADB5|A03A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86ADB8|204FAD  |86AD4F;
 
                     + LDA.L $7E7F32                        ;86ADBB|AF327F7E|7E7F32;
                       BEQ +                                ;86ADBF|F009    |86ADCA;
                       LDX.W #$003C                         ;86ADC1|A23C00  |      ;
                       LDY.W #$003C                         ;86ADC4|A03C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86ADC7|204FAD  |86AD4F;
 
                     + LDA.L $7E7F38                        ;86ADCA|AF387F7E|7E7F38;
                       BEQ +                                ;86ADCE|F009    |86ADD9;
                       LDX.W #$0042                         ;86ADD0|A24200  |      ;
                       LDY.W #$0042                         ;86ADD3|A04200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86ADD6|204FAD  |86AD4F;
 
                     + LDA.L $7E7F3A                        ;86ADD9|AF3A7F7E|7E7F3A;
                       BEQ +                                ;86ADDD|F009    |86ADE8;
                       LDX.W #$0044                         ;86ADDF|A24400  |      ;
                       LDY.W #$0044                         ;86ADE2|A04400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86ADE5|204FAD  |86AD4F;
 
                     + LDA.L $7E7F3C                        ;86ADE8|AF3C7F7E|7E7F3C;
                       BEQ +                                ;86ADEC|F009    |86ADF7;
                       LDX.W #$0046                         ;86ADEE|A24600  |      ;
                       LDY.W #$0046                         ;86ADF1|A04600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86ADF4|204FAD  |86AD4F;
 
                     + LDA.L $7E7F3E                        ;86ADF7|AF3E7F7E|7E7F3E;
                       BEQ +                                ;86ADFB|F009    |86AE06;
                       LDX.W #$0048                         ;86ADFD|A24800  |      ;
                       LDY.W #$0048                         ;86AE00|A04800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE03|204FAD  |86AD4F;
 
                     + LDA.L $7E7F40                        ;86AE06|AF407F7E|7E7F40;
                       BEQ +                                ;86AE0A|F009    |86AE15;
                       LDX.W #$004A                         ;86AE0C|A24A00  |      ;
                       LDY.W #$004A                         ;86AE0F|A04A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE12|204FAD  |86AD4F;
 
                     + LDA.L $7E7F42                        ;86AE15|AF427F7E|7E7F42;
                       BEQ +                                ;86AE19|F009    |86AE24;
                       LDX.W #$004C                         ;86AE1B|A24C00  |      ;
                       LDY.W #$004C                         ;86AE1E|A04C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE21|204FAD  |86AD4F;
 
                     + LDA.L $7E7F48                        ;86AE24|AF487F7E|7E7F48;
                       BEQ +                                ;86AE28|F009    |86AE33;
                       LDX.W #$0052                         ;86AE2A|A25200  |      ;
                       LDY.W #$0052                         ;86AE2D|A05200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE30|204FAD  |86AD4F;
 
                     + LDA.L $7E7F4A                        ;86AE33|AF4A7F7E|7E7F4A;
                       BEQ +                                ;86AE37|F009    |86AE42;
                       LDX.W #$0054                         ;86AE39|A25400  |      ;
                       LDY.W #$0054                         ;86AE3C|A05400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE3F|204FAD  |86AD4F;
 
                     + LDA.L $7E7F4C                        ;86AE42|AF4C7F7E|7E7F4C;
                       BEQ +                                ;86AE46|F009    |86AE51;
                       LDX.W #$0056                         ;86AE48|A25600  |      ;
                       LDY.W #$0056                         ;86AE4B|A05600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE4E|204FAD  |86AD4F;
 
                     + LDA.L $7E7F4E                        ;86AE51|AF4E7F7E|7E7F4E;
                       BEQ +                                ;86AE55|F009    |86AE60;
                       LDX.W #$0058                         ;86AE57|A25800  |      ;
                       LDY.W #$0058                         ;86AE5A|A05800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE5D|204FAD  |86AD4F;
 
                     + LDA.L $7E7F50                        ;86AE60|AF507F7E|7E7F50;
                       BEQ +                                ;86AE64|F009    |86AE6F;
                       LDX.W #$005A                         ;86AE66|A25A00  |      ;
                       LDY.W #$005A                         ;86AE69|A05A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE6C|204FAD  |86AD4F;
 
                     + LDA.L $7E7F52                        ;86AE6F|AF527F7E|7E7F52;
                       BEQ +                                ;86AE73|F009    |86AE7E;
                       LDX.W #$005C                         ;86AE75|A25C00  |      ;
                       LDY.W #$005C                         ;86AE78|A05C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE7B|204FAD  |86AD4F;
 
                     + LDA.L $7E7F58                        ;86AE7E|AF587F7E|7E7F58;
                       BEQ +                                ;86AE82|F009    |86AE8D;
                       LDX.W #$0062                         ;86AE84|A26200  |      ;
                       LDY.W #$0062                         ;86AE87|A06200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE8A|204FAD  |86AD4F;
 
                     + LDA.L $7E7F5A                        ;86AE8D|AF5A7F7E|7E7F5A;
                       BEQ +                                ;86AE91|F009    |86AE9C;
                       LDX.W #$0064                         ;86AE93|A26400  |      ;
                       LDY.W #$0064                         ;86AE96|A06400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AE99|204FAD  |86AD4F;
 
                     + LDA.L $7E7F5C                        ;86AE9C|AF5C7F7E|7E7F5C;
                       BEQ +                                ;86AEA0|F009    |86AEAB;
                       LDX.W #$0066                         ;86AEA2|A26600  |      ;
                       LDY.W #$0066                         ;86AEA5|A06600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AEA8|204FAD  |86AD4F;
 
                     + LDA.L $7E7F5E                        ;86AEAB|AF5E7F7E|7E7F5E;
                       BEQ +                                ;86AEAF|F009    |86AEBA;
                       LDX.W #$0068                         ;86AEB1|A26800  |      ;
                       LDY.W #$0068                         ;86AEB4|A06800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AEB7|204FAD  |86AD4F;
 
                     + LDA.L $7E7F60                        ;86AEBA|AF607F7E|7E7F60;
                       BEQ +                                ;86AEBE|F009    |86AEC9;
                       LDX.W #$006A                         ;86AEC0|A26A00  |      ;
                       LDY.W #$006A                         ;86AEC3|A06A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AEC6|204FAD  |86AD4F;
 
                     + LDA.L $7E7F62                        ;86AEC9|AF627F7E|7E7F62;
                       BEQ +                                ;86AECD|F009    |86AED8;
                       LDX.W #$006C                         ;86AECF|A26C00  |      ;
                       LDY.W #$006C                         ;86AED2|A06C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AED5|204FAD  |86AD4F;
 
                     + LDA.L $7E7F68                        ;86AED8|AF687F7E|7E7F68;
                       BEQ +                                ;86AEDC|F009    |86AEE7;
                       LDX.W #$0072                         ;86AEDE|A27200  |      ;
                       LDY.W #$0072                         ;86AEE1|A07200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AEE4|204FAD  |86AD4F;
 
                     + LDA.L $7E7F6A                        ;86AEE7|AF6A7F7E|7E7F6A;
                       BEQ +                                ;86AEEB|F009    |86AEF6;
                       LDX.W #$0074                         ;86AEED|A27400  |      ;
                       LDY.W #$0074                         ;86AEF0|A07400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AEF3|204FAD  |86AD4F;
 
                     + LDA.L $7E7F6C                        ;86AEF6|AF6C7F7E|7E7F6C;
                       BEQ +                                ;86AEFA|F009    |86AF05;
                       LDX.W #$0076                         ;86AEFC|A27600  |      ;
                       LDY.W #$0076                         ;86AEFF|A07600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF02|204FAD  |86AD4F;
 
                     + LDA.L $7E7F6E                        ;86AF05|AF6E7F7E|7E7F6E;
                       BEQ +                                ;86AF09|F009    |86AF14;
                       LDX.W #$0078                         ;86AF0B|A27800  |      ;
                       LDY.W #$0078                         ;86AF0E|A07800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF11|204FAD  |86AD4F;
 
                     + LDA.L $7E7F70                        ;86AF14|AF707F7E|7E7F70;
                       BEQ +                                ;86AF18|F009    |86AF23;
                       LDX.W #$007A                         ;86AF1A|A27A00  |      ;
                       LDY.W #$007A                         ;86AF1D|A07A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF20|204FAD  |86AD4F;
 
                     + LDA.L $7E7F72                        ;86AF23|AF727F7E|7E7F72;
                       BEQ +                                ;86AF27|F009    |86AF32;
                       LDX.W #$007C                         ;86AF29|A27C00  |      ;
                       LDY.W #$007C                         ;86AF2C|A07C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF2F|204FAD  |86AD4F;
 
                     + LDA.L $7E7F78                        ;86AF32|AF787F7E|7E7F78;
                       BEQ +                                ;86AF36|F009    |86AF41;
                       LDX.W #$0082                         ;86AF38|A28200  |      ;
                       LDY.W #$0082                         ;86AF3B|A08200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF3E|204FAD  |86AD4F;
 
                     + LDA.L $7E7F7A                        ;86AF41|AF7A7F7E|7E7F7A;
                       BEQ +                                ;86AF45|F009    |86AF50;
                       LDX.W #$0084                         ;86AF47|A28400  |      ;
                       LDY.W #$0084                         ;86AF4A|A08400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF4D|204FAD  |86AD4F;
 
                     + LDA.L $7E7F7C                        ;86AF50|AF7C7F7E|7E7F7C;
                       BEQ +                                ;86AF54|F009    |86AF5F;
                       LDX.W #$0086                         ;86AF56|A28600  |      ;
                       LDY.W #$0086                         ;86AF59|A08600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF5C|204FAD  |86AD4F;
 
                     + LDA.L $7E7F7E                        ;86AF5F|AF7E7F7E|7E7F7E;
                       BEQ +                                ;86AF63|F009    |86AF6E;
                       LDX.W #$0088                         ;86AF65|A28800  |      ;
                       LDY.W #$0088                         ;86AF68|A08800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF6B|204FAD  |86AD4F;
 
                     + LDA.L $7E7F80                        ;86AF6E|AF807F7E|7E7F80;
                       BEQ +                                ;86AF72|F009    |86AF7D;
                       LDX.W #$008A                         ;86AF74|A28A00  |      ;
                       LDY.W #$008A                         ;86AF77|A08A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF7A|204FAD  |86AD4F;
 
                     + LDA.L $7E7F82                        ;86AF7D|AF827F7E|7E7F82;
                       BEQ +                                ;86AF81|F009    |86AF8C;
                       LDX.W #$008C                         ;86AF83|A28C00  |      ;
                       LDY.W #$008C                         ;86AF86|A08C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF89|204FAD  |86AD4F;
 
                     + LDA.L $7E7F88                        ;86AF8C|AF887F7E|7E7F88;
                       BEQ +                                ;86AF90|F009    |86AF9B;
                       LDX.W #$0092                         ;86AF92|A29200  |      ;
                       LDY.W #$0092                         ;86AF95|A09200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AF98|204FAD  |86AD4F;
 
                     + LDA.L $7E7F8A                        ;86AF9B|AF8A7F7E|7E7F8A;
                       BEQ +                                ;86AF9F|F009    |86AFAA;
                       LDX.W #$0094                         ;86AFA1|A29400  |      ;
                       LDY.W #$0094                         ;86AFA4|A09400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AFA7|204FAD  |86AD4F;
 
                     + LDA.L $7E7F8C                        ;86AFAA|AF8C7F7E|7E7F8C;
                       BEQ +                                ;86AFAE|F009    |86AFB9;
                       LDX.W #$0096                         ;86AFB0|A29600  |      ;
                       LDY.W #$0096                         ;86AFB3|A09600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AFB6|204FAD  |86AD4F;
 
                     + LDA.L $7E7F8E                        ;86AFB9|AF8E7F7E|7E7F8E;
                       BEQ +                                ;86AFBD|F009    |86AFC8;
                       LDX.W #$0098                         ;86AFBF|A29800  |      ;
                       LDY.W #$0098                         ;86AFC2|A09800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AFC5|204FAD  |86AD4F;
 
                     + LDA.L $7E7F90                        ;86AFC8|AF907F7E|7E7F90;
                       BEQ +                                ;86AFCC|F009    |86AFD7;
                       LDX.W #$009A                         ;86AFCE|A29A00  |      ;
                       LDY.W #$009A                         ;86AFD1|A09A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AFD4|204FAD  |86AD4F;
 
                     + LDA.L $7E7F92                        ;86AFD7|AF927F7E|7E7F92;
                       BEQ +                                ;86AFDB|F009    |86AFE6;
                       LDX.W #$009C                         ;86AFDD|A29C00  |      ;
                       LDY.W #$009C                         ;86AFE0|A09C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AFE3|204FAD  |86AD4F;
 
                     + LDA.L $7E7F98                        ;86AFE6|AF987F7E|7E7F98;
                       BEQ +                                ;86AFEA|F009    |86AFF5;
                       LDX.W #$00A2                         ;86AFEC|A2A200  |      ;
                       LDY.W #$00A2                         ;86AFEF|A0A200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86AFF2|204FAD  |86AD4F;
 
                     + LDA.L $7E7F9A                        ;86AFF5|AF9A7F7E|7E7F9A;
                       BEQ +                                ;86AFF9|F009    |86B004;
                       LDX.W #$00A4                         ;86AFFB|A2A400  |      ;
                       LDY.W #$00A4                         ;86AFFE|A0A400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B001|204FAD  |86AD4F;
 
                     + LDA.L $7E7F9C                        ;86B004|AF9C7F7E|7E7F9C;
                       BEQ +                                ;86B008|F009    |86B013;
                       LDX.W #$00A6                         ;86B00A|A2A600  |      ;
                       LDY.W #$00A6                         ;86B00D|A0A600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B010|204FAD  |86AD4F;
 
                     + LDA.L $7E7F9E                        ;86B013|AF9E7F7E|7E7F9E;
                       BEQ +                                ;86B017|F009    |86B022;
                       LDX.W #$00A8                         ;86B019|A2A800  |      ;
                       LDY.W #$00A8                         ;86B01C|A0A800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B01F|204FAD  |86AD4F;
 
                     + LDA.L $7E7FA0                        ;86B022|AFA07F7E|7E7FA0;
                       BEQ +                                ;86B026|F009    |86B031;
                       LDX.W #$00AA                         ;86B028|A2AA00  |      ;
                       LDY.W #$00AA                         ;86B02B|A0AA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B02E|204FAD  |86AD4F;
 
                     + LDA.L $7E7FA2                        ;86B031|AFA27F7E|7E7FA2;
                       BEQ +                                ;86B035|F009    |86B040;
                       LDX.W #$00AC                         ;86B037|A2AC00  |      ;
                       LDY.W #$00AC                         ;86B03A|A0AC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B03D|204FAD  |86AD4F;
 
                     + LDA.L $7E7FA8                        ;86B040|AFA87F7E|7E7FA8;
                       BEQ +                                ;86B044|F009    |86B04F;
                       LDX.W #$00B2                         ;86B046|A2B200  |      ;
                       LDY.W #$00B2                         ;86B049|A0B200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B04C|204FAD  |86AD4F;
 
                     + LDA.L $7E7FAA                        ;86B04F|AFAA7F7E|7E7FAA;
                       BEQ +                                ;86B053|F009    |86B05E;
                       LDX.W #$00B4                         ;86B055|A2B400  |      ;
                       LDY.W #$00B4                         ;86B058|A0B400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B05B|204FAD  |86AD4F;
 
                     + LDA.L $7E7FAC                        ;86B05E|AFAC7F7E|7E7FAC;
                       BEQ +                                ;86B062|F009    |86B06D;
                       LDX.W #$00B6                         ;86B064|A2B600  |      ;
                       LDY.W #$00B6                         ;86B067|A0B600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B06A|204FAD  |86AD4F;
 
                     + LDA.L $7E7FAE                        ;86B06D|AFAE7F7E|7E7FAE;
                       BEQ +                                ;86B071|F009    |86B07C;
                       LDX.W #$00B8                         ;86B073|A2B800  |      ;
                       LDY.W #$00B8                         ;86B076|A0B800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B079|204FAD  |86AD4F;
 
                     + LDA.L $7E7FB0                        ;86B07C|AFB07F7E|7E7FB0;
                       BEQ +                                ;86B080|F009    |86B08B;
                       LDX.W #$00BA                         ;86B082|A2BA00  |      ;
                       LDY.W #$00BA                         ;86B085|A0BA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B088|204FAD  |86AD4F;
 
                     + LDA.L $7E7FB2                        ;86B08B|AFB27F7E|7E7FB2;
                       BEQ +                                ;86B08F|F009    |86B09A;
                       LDX.W #$00BC                         ;86B091|A2BC00  |      ;
                       LDY.W #$00BC                         ;86B094|A0BC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B097|204FAD  |86AD4F;
 
                     + LDA.L $7E7FB8                        ;86B09A|AFB87F7E|7E7FB8;
                       BEQ +                                ;86B09E|F009    |86B0A9;
                       LDX.W #$00C2                         ;86B0A0|A2C200  |      ;
                       LDY.W #$00C2                         ;86B0A3|A0C200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B0A6|204FAD  |86AD4F;
 
                     + LDA.L $7E7FBA                        ;86B0A9|AFBA7F7E|7E7FBA;
                       BEQ +                                ;86B0AD|F009    |86B0B8;
                       LDX.W #$00C4                         ;86B0AF|A2C400  |      ;
                       LDY.W #$00C4                         ;86B0B2|A0C400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B0B5|204FAD  |86AD4F;
 
                     + LDA.L $7E7FBC                        ;86B0B8|AFBC7F7E|7E7FBC;
                       BEQ +                                ;86B0BC|F009    |86B0C7;
                       LDX.W #$00C6                         ;86B0BE|A2C600  |      ;
                       LDY.W #$00C6                         ;86B0C1|A0C600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B0C4|204FAD  |86AD4F;
 
                     + LDA.L $7E7FBE                        ;86B0C7|AFBE7F7E|7E7FBE;
                       BEQ +                                ;86B0CB|F009    |86B0D6;
                       LDX.W #$00C8                         ;86B0CD|A2C800  |      ;
                       LDY.W #$00C8                         ;86B0D0|A0C800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B0D3|204FAD  |86AD4F;
 
                     + LDA.L $7E7FC0                        ;86B0D6|AFC07F7E|7E7FC0;
                       BEQ +                                ;86B0DA|F009    |86B0E5;
                       LDX.W #$00CA                         ;86B0DC|A2CA00  |      ;
                       LDY.W #$00CA                         ;86B0DF|A0CA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B0E2|204FAD  |86AD4F;
 
                     + LDA.L $7E7FC2                        ;86B0E5|AFC27F7E|7E7FC2;
                       BEQ +                                ;86B0E9|F009    |86B0F4;
                       LDX.W #$00CC                         ;86B0EB|A2CC00  |      ;
                       LDY.W #$00CC                         ;86B0EE|A0CC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B0F1|204FAD  |86AD4F;
 
                     + LDA.L $7E7FC8                        ;86B0F4|AFC87F7E|7E7FC8;
                       BEQ +                                ;86B0F8|F009    |86B103;
                       LDX.W #$00D2                         ;86B0FA|A2D200  |      ;
                       LDY.W #$00D2                         ;86B0FD|A0D200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B100|204FAD  |86AD4F;
 
                     + LDA.L $7E7FCA                        ;86B103|AFCA7F7E|7E7FCA;
                       BEQ +                                ;86B107|F009    |86B112;
                       LDX.W #$00D4                         ;86B109|A2D400  |      ;
                       LDY.W #$00D4                         ;86B10C|A0D400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B10F|204FAD  |86AD4F;
 
                     + LDA.L $7E7FCC                        ;86B112|AFCC7F7E|7E7FCC;
                       BEQ +                                ;86B116|F009    |86B121;
                       LDX.W #$00D6                         ;86B118|A2D600  |      ;
                       LDY.W #$00D6                         ;86B11B|A0D600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B11E|204FAD  |86AD4F;
 
                     + LDA.L $7E7FCE                        ;86B121|AFCE7F7E|7E7FCE;
                       BEQ +                                ;86B125|F009    |86B130;
                       LDX.W #$00D8                         ;86B127|A2D800  |      ;
                       LDY.W #$00D8                         ;86B12A|A0D800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B12D|204FAD  |86AD4F;
 
                     + LDA.L $7E7FD0                        ;86B130|AFD07F7E|7E7FD0;
                       BEQ +                                ;86B134|F009    |86B13F;
                       LDX.W #$00DA                         ;86B136|A2DA00  |      ;
                       LDY.W #$00DA                         ;86B139|A0DA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B13C|204FAD  |86AD4F;
 
                     + LDA.L $7E7FD2                        ;86B13F|AFD27F7E|7E7FD2;
                       BEQ +                                ;86B143|F009    |86B14E;
                       LDX.W #$00DC                         ;86B145|A2DC00  |      ;
                       LDY.W #$00DC                         ;86B148|A0DC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B14B|204FAD  |86AD4F;
 
                     + LDA.L $7E7FD8                        ;86B14E|AFD87F7E|7E7FD8;
                       BEQ +                                ;86B152|F009    |86B15D;
                       LDX.W #$00E2                         ;86B154|A2E200  |      ;
                       LDY.W #$00E2                         ;86B157|A0E200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B15A|204FAD  |86AD4F;
 
                     + LDA.L $7E7FDA                        ;86B15D|AFDA7F7E|7E7FDA;
                       BEQ +                                ;86B161|F009    |86B16C;
                       LDX.W #$00E4                         ;86B163|A2E400  |      ;
                       LDY.W #$00E4                         ;86B166|A0E400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B169|204FAD  |86AD4F;
 
                     + LDA.L $7E7FDC                        ;86B16C|AFDC7F7E|7E7FDC;
                       BEQ +                                ;86B170|F009    |86B17B;
                       LDX.W #$00E6                         ;86B172|A2E600  |      ;
                       LDY.W #$00E6                         ;86B175|A0E600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B178|204FAD  |86AD4F;
 
                     + LDA.L $7E7FDE                        ;86B17B|AFDE7F7E|7E7FDE;
                       BEQ +                                ;86B17F|F009    |86B18A;
                       LDX.W #$00E8                         ;86B181|A2E800  |      ;
                       LDY.W #$00E8                         ;86B184|A0E800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B187|204FAD  |86AD4F;
 
                     + LDA.L $7E7FE0                        ;86B18A|AFE07F7E|7E7FE0;
                       BEQ +                                ;86B18E|F009    |86B199;
                       LDX.W #$00EA                         ;86B190|A2EA00  |      ;
                       LDY.W #$00EA                         ;86B193|A0EA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B196|204FAD  |86AD4F;
 
                     + LDA.L $7E7FE2                        ;86B199|AFE27F7E|7E7FE2;
                       BEQ +                                ;86B19D|F009    |86B1A8;
                       LDX.W #$00EC                         ;86B19F|A2EC00  |      ;
                       LDY.W #$00EC                         ;86B1A2|A0EC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B1A5|204FAD  |86AD4F;
 
                     + RTL                                  ;86B1A8|6B      |      ;
 
       CODE_FL_86B1A9:
                       DEC A                                ;86B1A9|3A      |      ;
                       STA.B $02                            ;86B1AA|8502    |000002;
                       LDA.L $7E8028                        ;86B1AC|AF28807E|7E8028;
                       BEQ +                                ;86B1B0|F009    |86B1BB;
                       LDX.W #$0132                         ;86B1B2|A23201  |      ;
                       LDY.W #$0032                         ;86B1B5|A03200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B1B8|204FAD  |86AD4F;
 
                     + LDA.L $7E802A                        ;86B1BB|AF2A807E|7E802A;
                       BEQ +                                ;86B1BF|F009    |86B1CA;
                       LDX.W #$0134                         ;86B1C1|A23401  |      ;
                       LDY.W #$0034                         ;86B1C4|A03400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B1C7|204FAD  |86AD4F;
 
                     + LDA.L $7E802C                        ;86B1CA|AF2C807E|7E802C;
                       BEQ +                                ;86B1CE|F009    |86B1D9;
                       LDX.W #$0136                         ;86B1D0|A23601  |      ;
                       LDY.W #$0036                         ;86B1D3|A03600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B1D6|204FAD  |86AD4F;
 
                     + LDA.L $7E802E                        ;86B1D9|AF2E807E|7E802E;
                       BEQ +                                ;86B1DD|F009    |86B1E8;
                       LDX.W #$0138                         ;86B1DF|A23801  |      ;
                       LDY.W #$0038                         ;86B1E2|A03800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B1E5|204FAD  |86AD4F;
 
                     + LDA.L $7E8030                        ;86B1E8|AF30807E|7E8030;
                       BEQ +                                ;86B1EC|F009    |86B1F7;
                       LDX.W #$013A                         ;86B1EE|A23A01  |      ;
                       LDY.W #$003A                         ;86B1F1|A03A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B1F4|204FAD  |86AD4F;
 
                     + LDA.L $7E8032                        ;86B1F7|AF32807E|7E8032;
                       BEQ +                                ;86B1FB|F009    |86B206;
                       LDX.W #$013C                         ;86B1FD|A23C01  |      ;
                       LDY.W #$003C                         ;86B200|A03C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B203|204FAD  |86AD4F;
 
                     + LDA.L $7E8038                        ;86B206|AF38807E|7E8038;
                       BEQ +                                ;86B20A|F009    |86B215;
                       LDX.W #$0142                         ;86B20C|A24201  |      ;
                       LDY.W #$0042                         ;86B20F|A04200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B212|204FAD  |86AD4F;
 
                     + LDA.L $7E803A                        ;86B215|AF3A807E|7E803A;
                       BEQ +                                ;86B219|F009    |86B224;
                       LDX.W #$0144                         ;86B21B|A24401  |      ;
                       LDY.W #$0044                         ;86B21E|A04400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B221|204FAD  |86AD4F;
 
                     + LDA.L $7E803C                        ;86B224|AF3C807E|7E803C;
                       BEQ +                                ;86B228|F009    |86B233;
                       LDX.W #$0146                         ;86B22A|A24601  |      ;
                       LDY.W #$0046                         ;86B22D|A04600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B230|204FAD  |86AD4F;
 
                     + LDA.L $7E803E                        ;86B233|AF3E807E|7E803E;
                       BEQ +                                ;86B237|F009    |86B242;
                       LDX.W #$0148                         ;86B239|A24801  |      ;
                       LDY.W #$0048                         ;86B23C|A04800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B23F|204FAD  |86AD4F;
 
                     + LDA.L $7E8040                        ;86B242|AF40807E|7E8040;
                       BEQ +                                ;86B246|F009    |86B251;
                       LDX.W #$014A                         ;86B248|A24A01  |      ;
                       LDY.W #$004A                         ;86B24B|A04A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B24E|204FAD  |86AD4F;
 
                     + LDA.L $7E8042                        ;86B251|AF42807E|7E8042;
                       BEQ +                                ;86B255|F009    |86B260;
                       LDX.W #$014C                         ;86B257|A24C01  |      ;
                       LDY.W #$004C                         ;86B25A|A04C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B25D|204FAD  |86AD4F;
 
                     + LDA.L $7E8048                        ;86B260|AF48807E|7E8048;
                       BEQ +                                ;86B264|F009    |86B26F;
                       LDX.W #$0152                         ;86B266|A25201  |      ;
                       LDY.W #$0052                         ;86B269|A05200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B26C|204FAD  |86AD4F;
 
                     + LDA.L $7E804A                        ;86B26F|AF4A807E|7E804A;
                       BEQ +                                ;86B273|F009    |86B27E;
                       LDX.W #$0154                         ;86B275|A25401  |      ;
                       LDY.W #$0054                         ;86B278|A05400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B27B|204FAD  |86AD4F;
 
                     + LDA.L $7E804C                        ;86B27E|AF4C807E|7E804C;
                       BEQ +                                ;86B282|F009    |86B28D;
                       LDX.W #$0156                         ;86B284|A25601  |      ;
                       LDY.W #$0056                         ;86B287|A05600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B28A|204FAD  |86AD4F;
 
                     + LDA.L $7E804E                        ;86B28D|AF4E807E|7E804E;
                       BEQ +                                ;86B291|F009    |86B29C;
                       LDX.W #$0158                         ;86B293|A25801  |      ;
                       LDY.W #$0058                         ;86B296|A05800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B299|204FAD  |86AD4F;
 
                     + LDA.L $7E8050                        ;86B29C|AF50807E|7E8050;
                       BEQ +                                ;86B2A0|F009    |86B2AB;
                       LDX.W #$015A                         ;86B2A2|A25A01  |      ;
                       LDY.W #$005A                         ;86B2A5|A05A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B2A8|204FAD  |86AD4F;
 
                     + LDA.L $7E8052                        ;86B2AB|AF52807E|7E8052;
                       BEQ +                                ;86B2AF|F009    |86B2BA;
                       LDX.W #$015C                         ;86B2B1|A25C01  |      ;
                       LDY.W #$005C                         ;86B2B4|A05C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B2B7|204FAD  |86AD4F;
 
                     + LDA.L $7E8058                        ;86B2BA|AF58807E|7E8058;
                       BEQ +                                ;86B2BE|F009    |86B2C9;
                       LDX.W #$0162                         ;86B2C0|A26201  |      ;
                       LDY.W #$0062                         ;86B2C3|A06200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B2C6|204FAD  |86AD4F;
 
                     + LDA.L $7E805A                        ;86B2C9|AF5A807E|7E805A;
                       BEQ +                                ;86B2CD|F009    |86B2D8;
                       LDX.W #$0164                         ;86B2CF|A26401  |      ;
                       LDY.W #$0064                         ;86B2D2|A06400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B2D5|204FAD  |86AD4F;
 
                     + LDA.L $7E805C                        ;86B2D8|AF5C807E|7E805C;
                       BEQ +                                ;86B2DC|F009    |86B2E7;
                       LDX.W #$0166                         ;86B2DE|A26601  |      ;
                       LDY.W #$0066                         ;86B2E1|A06600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B2E4|204FAD  |86AD4F;
 
                     + LDA.L $7E805E                        ;86B2E7|AF5E807E|7E805E;
                       BEQ +                                ;86B2EB|F009    |86B2F6;
                       LDX.W #$0168                         ;86B2ED|A26801  |      ;
                       LDY.W #$0068                         ;86B2F0|A06800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B2F3|204FAD  |86AD4F;
 
                     + LDA.L $7E8060                        ;86B2F6|AF60807E|7E8060;
                       BEQ +                                ;86B2FA|F009    |86B305;
                       LDX.W #$016A                         ;86B2FC|A26A01  |      ;
                       LDY.W #$006A                         ;86B2FF|A06A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B302|204FAD  |86AD4F;
 
                     + LDA.L $7E8062                        ;86B305|AF62807E|7E8062;
                       BEQ +                                ;86B309|F009    |86B314;
                       LDX.W #$016C                         ;86B30B|A26C01  |      ;
                       LDY.W #$006C                         ;86B30E|A06C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B311|204FAD  |86AD4F;
 
                     + LDA.L $7E8068                        ;86B314|AF68807E|7E8068;
                       BEQ +                                ;86B318|F009    |86B323;
                       LDX.W #$0172                         ;86B31A|A27201  |      ;
                       LDY.W #$0072                         ;86B31D|A07200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B320|204FAD  |86AD4F;
 
                     + LDA.L $7E806A                        ;86B323|AF6A807E|7E806A;
                       BEQ +                                ;86B327|F009    |86B332;
                       LDX.W #$0174                         ;86B329|A27401  |      ;
                       LDY.W #$0074                         ;86B32C|A07400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B32F|204FAD  |86AD4F;
 
                     + LDA.L $7E806C                        ;86B332|AF6C807E|7E806C;
                       BEQ +                                ;86B336|F009    |86B341;
                       LDX.W #$0176                         ;86B338|A27601  |      ;
                       LDY.W #$0076                         ;86B33B|A07600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B33E|204FAD  |86AD4F;
 
                     + LDA.L $7E806E                        ;86B341|AF6E807E|7E806E;
                       BEQ +                                ;86B345|F009    |86B350;
                       LDX.W #$0178                         ;86B347|A27801  |      ;
                       LDY.W #$0078                         ;86B34A|A07800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B34D|204FAD  |86AD4F;
 
                     + LDA.L $7E8070                        ;86B350|AF70807E|7E8070;
                       BEQ +                                ;86B354|F009    |86B35F;
                       LDX.W #$017A                         ;86B356|A27A01  |      ;
                       LDY.W #$007A                         ;86B359|A07A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B35C|204FAD  |86AD4F;
 
                     + LDA.L $7E8072                        ;86B35F|AF72807E|7E8072;
                       BEQ +                                ;86B363|F009    |86B36E;
                       LDX.W #$017C                         ;86B365|A27C01  |      ;
                       LDY.W #$007C                         ;86B368|A07C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B36B|204FAD  |86AD4F;
 
                     + LDA.L $7E8078                        ;86B36E|AF78807E|7E8078;
                       BEQ +                                ;86B372|F009    |86B37D;
                       LDX.W #$0182                         ;86B374|A28201  |      ;
                       LDY.W #$0082                         ;86B377|A08200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B37A|204FAD  |86AD4F;
 
                     + LDA.L $7E807A                        ;86B37D|AF7A807E|7E807A;
                       BEQ +                                ;86B381|F009    |86B38C;
                       LDX.W #$0184                         ;86B383|A28401  |      ;
                       LDY.W #$0084                         ;86B386|A08400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B389|204FAD  |86AD4F;
 
                     + LDA.L $7E807C                        ;86B38C|AF7C807E|7E807C;
                       BEQ +                                ;86B390|F009    |86B39B;
                       LDX.W #$0186                         ;86B392|A28601  |      ;
                       LDY.W #$0086                         ;86B395|A08600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B398|204FAD  |86AD4F;
 
                     + LDA.L $7E807E                        ;86B39B|AF7E807E|7E807E;
                       BEQ +                                ;86B39F|F009    |86B3AA;
                       LDX.W #$0188                         ;86B3A1|A28801  |      ;
                       LDY.W #$0088                         ;86B3A4|A08800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B3A7|204FAD  |86AD4F;
 
                     + LDA.L $7E8080                        ;86B3AA|AF80807E|7E8080;
                       BEQ +                                ;86B3AE|F009    |86B3B9;
                       LDX.W #$018A                         ;86B3B0|A28A01  |      ;
                       LDY.W #$008A                         ;86B3B3|A08A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B3B6|204FAD  |86AD4F;
 
                     + LDA.L $7E8082                        ;86B3B9|AF82807E|7E8082;
                       BEQ +                                ;86B3BD|F009    |86B3C8;
                       LDX.W #$018C                         ;86B3BF|A28C01  |      ;
                       LDY.W #$008C                         ;86B3C2|A08C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B3C5|204FAD  |86AD4F;
 
                     + LDA.L $7E8088                        ;86B3C8|AF88807E|7E8088;
                       BEQ +                                ;86B3CC|F009    |86B3D7;
                       LDX.W #$0192                         ;86B3CE|A29201  |      ;
                       LDY.W #$0092                         ;86B3D1|A09200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B3D4|204FAD  |86AD4F;
 
                     + LDA.L $7E808A                        ;86B3D7|AF8A807E|7E808A;
                       BEQ +                                ;86B3DB|F009    |86B3E6;
                       LDX.W #$0194                         ;86B3DD|A29401  |      ;
                       LDY.W #$0094                         ;86B3E0|A09400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B3E3|204FAD  |86AD4F;
 
                     + LDA.L $7E808C                        ;86B3E6|AF8C807E|7E808C;
                       BEQ +                                ;86B3EA|F009    |86B3F5;
                       LDX.W #$0196                         ;86B3EC|A29601  |      ;
                       LDY.W #$0096                         ;86B3EF|A09600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B3F2|204FAD  |86AD4F;
 
                     + LDA.L $7E808E                        ;86B3F5|AF8E807E|7E808E;
                       BEQ +                                ;86B3F9|F009    |86B404;
                       LDX.W #$0198                         ;86B3FB|A29801  |      ;
                       LDY.W #$0098                         ;86B3FE|A09800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B401|204FAD  |86AD4F;
 
                     + LDA.L $7E8090                        ;86B404|AF90807E|7E8090;
                       BEQ +                                ;86B408|F009    |86B413;
                       LDX.W #$019A                         ;86B40A|A29A01  |      ;
                       LDY.W #$009A                         ;86B40D|A09A00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B410|204FAD  |86AD4F;
 
                     + LDA.L $7E8092                        ;86B413|AF92807E|7E8092;
                       BEQ +                                ;86B417|F009    |86B422;
                       LDX.W #$019C                         ;86B419|A29C01  |      ;
                       LDY.W #$009C                         ;86B41C|A09C00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B41F|204FAD  |86AD4F;
 
                     + LDA.L $7E8098                        ;86B422|AF98807E|7E8098;
                       BEQ +                                ;86B426|F009    |86B431;
                       LDX.W #$01A2                         ;86B428|A2A201  |      ;
                       LDY.W #$00A2                         ;86B42B|A0A200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B42E|204FAD  |86AD4F;
 
                     + LDA.L $7E809A                        ;86B431|AF9A807E|7E809A;
                       BEQ +                                ;86B435|F009    |86B440;
                       LDX.W #$01A4                         ;86B437|A2A401  |      ;
                       LDY.W #$00A4                         ;86B43A|A0A400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B43D|204FAD  |86AD4F;
 
                     + LDA.L $7E809C                        ;86B440|AF9C807E|7E809C;
                       BEQ +                                ;86B444|F009    |86B44F;
                       LDX.W #$01A6                         ;86B446|A2A601  |      ;
                       LDY.W #$00A6                         ;86B449|A0A600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B44C|204FAD  |86AD4F;
 
                     + LDA.L $7E809E                        ;86B44F|AF9E807E|7E809E;
                       BEQ +                                ;86B453|F009    |86B45E;
                       LDX.W #$01A8                         ;86B455|A2A801  |      ;
                       LDY.W #$00A8                         ;86B458|A0A800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B45B|204FAD  |86AD4F;
 
                     + LDA.L $7E80A0                        ;86B45E|AFA0807E|7E80A0;
                       BEQ +                                ;86B462|F009    |86B46D;
                       LDX.W #$01AA                         ;86B464|A2AA01  |      ;
                       LDY.W #$00AA                         ;86B467|A0AA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B46A|204FAD  |86AD4F;
 
                     + LDA.L $7E80A2                        ;86B46D|AFA2807E|7E80A2;
                       BEQ +                                ;86B471|F009    |86B47C;
                       LDX.W #$01AC                         ;86B473|A2AC01  |      ;
                       LDY.W #$00AC                         ;86B476|A0AC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B479|204FAD  |86AD4F;
 
                     + LDA.L $7E80A8                        ;86B47C|AFA8807E|7E80A8;
                       BEQ +                                ;86B480|F009    |86B48B;
                       LDX.W #$01B2                         ;86B482|A2B201  |      ;
                       LDY.W #$00B2                         ;86B485|A0B200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B488|204FAD  |86AD4F;
 
                     + LDA.L $7E80AA                        ;86B48B|AFAA807E|7E80AA;
                       BEQ +                                ;86B48F|F009    |86B49A;
                       LDX.W #$01B4                         ;86B491|A2B401  |      ;
                       LDY.W #$00B4                         ;86B494|A0B400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B497|204FAD  |86AD4F;
 
                     + LDA.L $7E80AC                        ;86B49A|AFAC807E|7E80AC;
                       BEQ +                                ;86B49E|F009    |86B4A9;
                       LDX.W #$01B6                         ;86B4A0|A2B601  |      ;
                       LDY.W #$00B6                         ;86B4A3|A0B600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B4A6|204FAD  |86AD4F;
 
                     + LDA.L $7E80AE                        ;86B4A9|AFAE807E|7E80AE;
                       BEQ +                                ;86B4AD|F009    |86B4B8;
                       LDX.W #$01B8                         ;86B4AF|A2B801  |      ;
                       LDY.W #$00B8                         ;86B4B2|A0B800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B4B5|204FAD  |86AD4F;
 
                     + LDA.L $7E80B0                        ;86B4B8|AFB0807E|7E80B0;
                       BEQ +                                ;86B4BC|F009    |86B4C7;
                       LDX.W #$01BA                         ;86B4BE|A2BA01  |      ;
                       LDY.W #$00BA                         ;86B4C1|A0BA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B4C4|204FAD  |86AD4F;
 
                     + LDA.L $7E80B2                        ;86B4C7|AFB2807E|7E80B2;
                       BEQ +                                ;86B4CB|F009    |86B4D6;
                       LDX.W #$01BC                         ;86B4CD|A2BC01  |      ;
                       LDY.W #$00BC                         ;86B4D0|A0BC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B4D3|204FAD  |86AD4F;
 
                     + LDA.L $7E80B8                        ;86B4D6|AFB8807E|7E80B8;
                       BEQ +                                ;86B4DA|F009    |86B4E5;
                       LDX.W #$01C2                         ;86B4DC|A2C201  |      ;
                       LDY.W #$00C2                         ;86B4DF|A0C200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B4E2|204FAD  |86AD4F;
 
                     + LDA.L $7E80BA                        ;86B4E5|AFBA807E|7E80BA;
                       BEQ +                                ;86B4E9|F009    |86B4F4;
                       LDX.W #$01C4                         ;86B4EB|A2C401  |      ;
                       LDY.W #$00C4                         ;86B4EE|A0C400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B4F1|204FAD  |86AD4F;
 
                     + LDA.L $7E80BC                        ;86B4F4|AFBC807E|7E80BC;
                       BEQ +                                ;86B4F8|F009    |86B503;
                       LDX.W #$01C6                         ;86B4FA|A2C601  |      ;
                       LDY.W #$00C6                         ;86B4FD|A0C600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B500|204FAD  |86AD4F;
 
                     + LDA.L $7E80BE                        ;86B503|AFBE807E|7E80BE;
                       BEQ +                                ;86B507|F009    |86B512;
                       LDX.W #$01C8                         ;86B509|A2C801  |      ;
                       LDY.W #$00C8                         ;86B50C|A0C800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B50F|204FAD  |86AD4F;
 
                     + LDA.L $7E80C0                        ;86B512|AFC0807E|7E80C0;
                       BEQ +                                ;86B516|F009    |86B521;
                       LDX.W #$01CA                         ;86B518|A2CA01  |      ;
                       LDY.W #$00CA                         ;86B51B|A0CA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B51E|204FAD  |86AD4F;
 
                     + LDA.L $7E80C2                        ;86B521|AFC2807E|7E80C2;
                       BEQ +                                ;86B525|F009    |86B530;
                       LDX.W #$01CC                         ;86B527|A2CC01  |      ;
                       LDY.W #$00CC                         ;86B52A|A0CC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B52D|204FAD  |86AD4F;
 
                     + LDA.L $7E80C8                        ;86B530|AFC8807E|7E80C8;
                       BEQ +                                ;86B534|F009    |86B53F;
                       LDX.W #$01D2                         ;86B536|A2D201  |      ;
                       LDY.W #$00D2                         ;86B539|A0D200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B53C|204FAD  |86AD4F;
 
                     + LDA.L $7E80CA                        ;86B53F|AFCA807E|7E80CA;
                       BEQ +                                ;86B543|F009    |86B54E;
                       LDX.W #$01D4                         ;86B545|A2D401  |      ;
                       LDY.W #$00D4                         ;86B548|A0D400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B54B|204FAD  |86AD4F;
 
                     + LDA.L $7E80CC                        ;86B54E|AFCC807E|7E80CC;
                       BEQ +                                ;86B552|F009    |86B55D;
                       LDX.W #$01D6                         ;86B554|A2D601  |      ;
                       LDY.W #$00D6                         ;86B557|A0D600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B55A|204FAD  |86AD4F;
 
                     + LDA.L $7E80CE                        ;86B55D|AFCE807E|7E80CE;
                       BEQ +                                ;86B561|F009    |86B56C;
                       LDX.W #$01D8                         ;86B563|A2D801  |      ;
                       LDY.W #$00D8                         ;86B566|A0D800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B569|204FAD  |86AD4F;
 
                     + LDA.L $7E80D0                        ;86B56C|AFD0807E|7E80D0;
                       BEQ +                                ;86B570|F009    |86B57B;
                       LDX.W #$01DA                         ;86B572|A2DA01  |      ;
                       LDY.W #$00DA                         ;86B575|A0DA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B578|204FAD  |86AD4F;
 
                     + LDA.L $7E80D2                        ;86B57B|AFD2807E|7E80D2;
                       BEQ +                                ;86B57F|F009    |86B58A;
                       LDX.W #$01DC                         ;86B581|A2DC01  |      ;
                       LDY.W #$00DC                         ;86B584|A0DC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B587|204FAD  |86AD4F;
 
                     + LDA.L $7E80D8                        ;86B58A|AFD8807E|7E80D8;
                       BEQ +                                ;86B58E|F009    |86B599;
                       LDX.W #$01E2                         ;86B590|A2E201  |      ;
                       LDY.W #$00E2                         ;86B593|A0E200  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B596|204FAD  |86AD4F;
 
                     + LDA.L $7E80DA                        ;86B599|AFDA807E|7E80DA;
                       BEQ +                                ;86B59D|F009    |86B5A8;
                       LDX.W #$01E4                         ;86B59F|A2E401  |      ;
                       LDY.W #$00E4                         ;86B5A2|A0E400  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B5A5|204FAD  |86AD4F;
 
                     + LDA.L $7E80DC                        ;86B5A8|AFDC807E|7E80DC;
                       BEQ +                                ;86B5AC|F009    |86B5B7;
                       LDX.W #$01E6                         ;86B5AE|A2E601  |      ;
                       LDY.W #$00E6                         ;86B5B1|A0E600  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B5B4|204FAD  |86AD4F;
 
                     + LDA.L $7E80DE                        ;86B5B7|AFDE807E|7E80DE;
                       BEQ +                                ;86B5BB|F009    |86B5C6;
                       LDX.W #$01E8                         ;86B5BD|A2E801  |      ;
                       LDY.W #$00E8                         ;86B5C0|A0E800  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B5C3|204FAD  |86AD4F;
 
                     + LDA.L $7E80E0                        ;86B5C6|AFE0807E|7E80E0;
                       BEQ +                                ;86B5CA|F009    |86B5D5;
                       LDX.W #$01EA                         ;86B5CC|A2EA01  |      ;
                       LDY.W #$00EA                         ;86B5CF|A0EA00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B5D2|204FAD  |86AD4F;
 
                     + LDA.L $7E80E2                        ;86B5D5|AFE2807E|7E80E2;
                       BEQ +                                ;86B5D9|F009    |86B5E4;
                       LDX.W #$01EC                         ;86B5DB|A2EC01  |      ;
                       LDY.W #$00EC                         ;86B5DE|A0EC00  |      ;
                       JSR.W CODE_FN_86AD4F                 ;86B5E1|204FAD  |86AD4F;
 
                     + RTL                                  ;86B5E4|6B      |      ;
 
       CODE_FL_86B5E5:
                       PHB                                  ;86B5E5|8B      |      ;
                       PEA.W $7E00                          ;86B5E6|F4007E  |827E00;
                       PLB                                  ;86B5E9|AB      |      ;
                       PLB                                  ;86B5EA|AB      |      ;
                       LDY.W #$0006                         ;86B5EB|A00600  |      ;
                       LDA.W $0364                          ;86B5EE|AD6403  |7E0364;
                       SEC                                  ;86B5F1|38      |      ;
                       SBC.W #$0010                         ;86B5F2|E91000  |      ;
                       TAX                                  ;86B5F5|AA      |      ;
 
                     - STZ.W $7CF6,X                        ;86B5F6|9EF67C  |7E7CF6;
                       STZ.W $7EF6,X                        ;86B5F9|9EF67E  |7E7EF6;
                       STZ.W $7D06,X                        ;86B5FC|9E067D  |7E7D06;
                       STZ.W $7F06,X                        ;86B5FF|9E067F  |7E7F06;
                       STZ.W $7D16,X                        ;86B602|9E167D  |7E7D16;
                       STZ.W $7F16,X                        ;86B605|9E167F  |7E7F16;
                       STZ.W $7D26,X                        ;86B608|9E267D  |7E7D26;
                       STZ.W $7F26,X                        ;86B60B|9E267F  |7E7F26;
                       STZ.W $7D36,X                        ;86B60E|9E367D  |7E7D36;
                       STZ.W $7F36,X                        ;86B611|9E367F  |7E7F36;
                       STZ.W $7D46,X                        ;86B614|9E467D  |7E7D46;
                       STZ.W $7F46,X                        ;86B617|9E467F  |7E7F46;
                       STZ.W $7D56,X                        ;86B61A|9E567D  |7E7D56;
                       STZ.W $7F56,X                        ;86B61D|9E567F  |7E7F56;
                       STZ.W $7D66,X                        ;86B620|9E667D  |7E7D66;
                       STZ.W $7F66,X                        ;86B623|9E667F  |7E7F66;
                       STZ.W $7D76,X                        ;86B626|9E767D  |7E7D76;
                       STZ.W $7F76,X                        ;86B629|9E767F  |7E7F76;
                       STZ.W $7D86,X                        ;86B62C|9E867D  |7E7D86;
                       STZ.W $7F86,X                        ;86B62F|9E867F  |7E7F86;
                       STZ.W $7D96,X                        ;86B632|9E967D  |7E7D96;
                       STZ.W $7F96,X                        ;86B635|9E967F  |7E7F96;
                       STZ.W $7DA6,X                        ;86B638|9EA67D  |7E7DA6;
                       STZ.W $7FA6,X                        ;86B63B|9EA67F  |7E7FA6;
                       INX                                  ;86B63E|E8      |      ;
                       INX                                  ;86B63F|E8      |      ;
                       DEY                                  ;86B640|88      |      ;
                       BNE -                                ;86B641|D0B3    |86B5F6;
                       PLB                                  ;86B643|AB      |      ;
                       RTL                                  ;86B644|6B      |      ;
 
       CODE_FL_86B645:
                       LDA.W $0364                          ;86B645|AD6403  |820364;
                       SEC                                  ;86B648|38      |      ;
                       SBC.W #$0010                         ;86B649|E91000  |      ;
                       TAX                                  ;86B64C|AA      |      ;
                       LDA.W Board,X                        ;86B64D|BD7C0F  |820F7C;
                       BIT.W #$0C00                         ;86B650|89000C  |      ;
                       BEQ +                                ;86B653|F010    |86B665;
                       LDA.W $0D7C,X                        ;86B655|BD7C0D  |820D7C;
                       BIT.W #$0020                         ;86B658|892000  |      ;
                       BNE +                                ;86B65B|D008    |86B665;
                       AND.W #$000F                         ;86B65D|290F00  |      ;
                       CMP.W #$0006                         ;86B660|C90600  |      ;
                       BEQ ++                               ;86B663|F001    |86B666;
 
                     + RTL                                  ;86B665|6B      |      ;
 
                    ++ LDA.W $0F8C,X                        ;86B666|BD8C0F  |820F8C;
                       BIT.W #$0C00                         ;86B669|89000C  |      ;
                       BEQ +                                ;86B66C|F055    |86B6C3;
                       LDA.W #$0040                         ;86B66E|A94000  |      ;
                       BIT.W $0D8C,X                        ;86B671|3C8C0D  |820D8C;
                       BEQ +                                ;86B674|F04D    |86B6C3;
                       BIT.W $0D8E,X                        ;86B676|3C8E0D  |820D8E;
                       BEQ +                                ;86B679|F048    |86B6C3;
                       BIT.W $0D90,X                        ;86B67B|3C900D  |820D90;
                       BEQ +                                ;86B67E|F043    |86B6C3;
                       BIT.W $0D92,X                        ;86B680|3C920D  |820D92;
                       BEQ +                                ;86B683|F03E    |86B6C3;
                       BIT.W $0D94,X                        ;86B685|3C940D  |820D94;
                       BEQ +                                ;86B688|F039    |86B6C3;
                       BIT.W $0D96,X                        ;86B68A|3C960D  |820D96;
                       BEQ +                                ;86B68D|F034    |86B6C3;
                       SEP #$20                             ;86B68F|E220    |      ;
                       LDA.W $0D7C,X                        ;86B691|BD7C0D  |820D7C;
                       ORA.B #$40                           ;86B694|0940    |      ;
                       STA.W $0D7C,X                        ;86B696|9D7C0D  |820D7C;
                       LDA.W $0D7E,X                        ;86B699|BD7E0D  |820D7E;
                       ORA.B #$40                           ;86B69C|0940    |      ;
                       STA.W $0D7E,X                        ;86B69E|9D7E0D  |820D7E;
                       LDA.W $0D80,X                        ;86B6A1|BD800D  |820D80;
                       ORA.B #$40                           ;86B6A4|0940    |      ;
                       STA.W $0D80,X                        ;86B6A6|9D800D  |820D80;
                       LDA.W $0D82,X                        ;86B6A9|BD820D  |820D82;
                       ORA.B #$40                           ;86B6AC|0940    |      ;
                       STA.W $0D82,X                        ;86B6AE|9D820D  |820D82;
                       LDA.W $0D84,X                        ;86B6B1|BD840D  |820D84;
                       ORA.B #$40                           ;86B6B4|0940    |      ;
                       STA.W $0D84,X                        ;86B6B6|9D840D  |820D84;
                       LDA.W $0D86,X                        ;86B6B9|BD860D  |820D86;
                       ORA.B #$40                           ;86B6BC|0940    |      ;
                       STA.W $0D86,X                        ;86B6BE|9D860D  |820D86;
                       REP #$20                             ;86B6C1|C220    |      ;
 
                     + RTL                                  ;86B6C3|6B      |      ;
 
       CODE_FL_86B6C4:
                       PHB                                  ;86B6C4|8B      |      ;
                       PHK                                  ;86B6C5|4B      |      ;
                       PLB                                  ;86B6C6|AB      |      ;
                       REP #$30                             ;86B6C7|C230    |      ;
                       LDA.W #$000C                         ;86B6C9|A90C00  |      ;
                       STA.W $03FC                          ;86B6CC|8DFC03  |8603FC;
                       LDA.W $0364                          ;86B6CF|AD6403  |860364;
                       SEC                                  ;86B6D2|38      |      ;
                       SBC.W #$0010                         ;86B6D3|E91000  |      ;
                       STA.W $0394                          ;86B6D6|8D9403  |860394;
 
       CODE_JP_86B6D9:
                       LDY.W $0394                          ;86B6D9|AC9403  |860394;
                       JSR.W CODE_FN_86B70C                 ;86B6DC|200CB7  |86B70C;
                       INY                                  ;86B6DF|C8      |      ;
                       INY                                  ;86B6E0|C8      |      ;
                       JSR.W CODE_FN_86B70C                 ;86B6E1|200CB7  |86B70C;
                       INY                                  ;86B6E4|C8      |      ;
                       INY                                  ;86B6E5|C8      |      ;
                       JSR.W CODE_FN_86B70C                 ;86B6E6|200CB7  |86B70C;
                       INY                                  ;86B6E9|C8      |      ;
                       INY                                  ;86B6EA|C8      |      ;
                       JSR.W CODE_FN_86B70C                 ;86B6EB|200CB7  |86B70C;
                       INY                                  ;86B6EE|C8      |      ;
                       INY                                  ;86B6EF|C8      |      ;
                       JSR.W CODE_FN_86B70C                 ;86B6F0|200CB7  |86B70C;
                       INY                                  ;86B6F3|C8      |      ;
                       INY                                  ;86B6F4|C8      |      ;
                       JSR.W CODE_FN_86B70C                 ;86B6F5|200CB7  |86B70C;
                       DEC.W $03FC                          ;86B6F8|CEFC03  |8603FC;
                       BEQ +                                ;86B6FB|F00D    |86B70A;
                       LDA.W $0394                          ;86B6FD|AD9403  |860394;
                       CLC                                  ;86B700|18      |      ;
                       ADC.W #$0010                         ;86B701|691000  |      ;
                       STA.W $0394                          ;86B704|8D9403  |860394;
                       JMP.W CODE_JP_86B6D9                 ;86B707|4CD9B6  |86B6D9;
 
                     + PLB                                  ;86B70A|AB      |      ;
                       RTL                                  ;86B70B|6B      |      ;
 
       CODE_FN_86B70C:
                       LDA.W Board,Y                        ;86B70C|B97C0F  |860F7C;
                       BEQ +                                ;86B70F|F012    |86B723;
                       BIT.W #$8000                         ;86B711|890080  |      ;
                       BEQ +                                ;86B714|F00D    |86B723;
                       AND.W #$00FF                         ;86B716|29FF00  |      ;
                       STA.B $00                            ;86B719|8500    |000000;
                       LDA.W $117C,Y                        ;86B71B|B97C11  |86117C;
                       ASL A                                ;86B71E|0A      |      ;
                       TAX                                  ;86B71F|AA      |      ;
                       JSR.W (PTR16_86B724,X)               ;86B720|FC24B7  |86B724;
 
                     + RTS                                  ;86B723|60      |      ;
         PTR16_86B724:
                       dw CODE_86B770                       ;86B724|        |86B770;
                       dw CODE_86B73E                       ;86B726|        |86B73E;
                       dw CODE_86B73E                       ;86B728|        |86B73E;
                       dw CODE_86B743                       ;86B72A|        |86B743;
                       dw CODE_86B73E                       ;86B72C|        |86B73E;
                       dw CODE_86B73E                       ;86B72E|        |86B73E;
                       dw CODE_86B752                       ;86B730|        |86B752;
                       dw CODE_86B73E                       ;86B732|        |86B73E;
                       dw CODE_86B73E                       ;86B734|        |86B73E;
                       dw CODE_86B761                       ;86B736|        |86B761;
                       dw CODE_86B73E                       ;86B738|        |86B73E;
                       dw CODE_86B73E                       ;86B73A|        |86B73E;
                       dw CODE_86B77F                       ;86B73C|        |86B77F;
 
          CODE_86B73E:
                       TYX                                  ;86B73E|BB      |      ;
                       INC.W $117C,X                        ;86B73F|FE7C11  |86117C;
                       RTS                                  ;86B742|60      |      ;
 
          CODE_86B743:
                       LDA.B $00                            ;86B743|A500    |000000;
                       CLC                                  ;86B745|18      |      ;
                       ADC.W #$0000                         ;86B746|690000  |      ;
                       JSL.L CODE_FL_85851D                 ;86B749|221D8585|85851D;
                       TYX                                  ;86B74D|BB      |      ;
                       INC.W $117C,X                        ;86B74E|FE7C11  |86117C;
                       RTS                                  ;86B751|60      |      ;
 
          CODE_86B752:
                       LDA.B $00                            ;86B752|A500    |000000;
                       CLC                                  ;86B754|18      |      ;
                       ADC.W #$0007                         ;86B755|690700  |      ;
                       JSL.L CODE_FL_85851D                 ;86B758|221D8585|85851D;
                       TYX                                  ;86B75C|BB      |      ;
                       INC.W $117C,X                        ;86B75D|FE7C11  |86117C;
                       RTS                                  ;86B760|60      |      ;
 
          CODE_86B761:
                       LDA.B $00                            ;86B761|A500    |000000;
                       CLC                                  ;86B763|18      |      ;
                       ADC.W #$000E                         ;86B764|690E00  |      ;
                       JSL.L CODE_FL_85851D                 ;86B767|221D8585|85851D;
                       TYX                                  ;86B76B|BB      |      ;
                       INC.W $117C,X                        ;86B76C|FE7C11  |86117C;
                       RTS                                  ;86B76F|60      |      ;
 
          CODE_86B770:
                       LDA.B $00                            ;86B770|A500    |000000;
                       CLC                                  ;86B772|18      |      ;
                       ADC.W #$0015                         ;86B773|691500  |      ;
                       JSL.L CODE_FL_85851D                 ;86B776|221D8585|85851D;
                       TYX                                  ;86B77A|BB      |      ;
                       INC.W $117C,X                        ;86B77B|FE7C11  |86117C;
                       RTS                                  ;86B77E|60      |      ;
 
          CODE_86B77F:
                       LDA.B $00                            ;86B77F|A500    |000000;
                       CLC                                  ;86B781|18      |      ;
                       ADC.W #$001C                         ;86B782|691C00  |      ;
                       JSL.L CODE_FL_85851D                 ;86B785|221D8585|85851D;
                       LDA.W Board,Y                        ;86B789|B97C0F  |860F7C;
                       AND.W #$7FFF                         ;86B78C|29FF7F  |      ;
                       STA.W Board,Y                        ;86B78F|997C0F  |860F7C;
                       TYX                                  ;86B792|BB      |      ;
                       STA.W $117C,X                        ;86B793|9D7C11  |86117C;
                       RTS                                  ;86B796|60      |      ;
 
       CODE_FL_86B797:
                       PHB                                  ;86B797|8B      |      ;
                       PHK                                  ;86B798|4B      |      ;
                       PLB                                  ;86B799|AB      |      ;
                       LDY.W $0394                          ;86B79A|AC9403  |860394;
                       LDA.W Board,Y                        ;86B79D|B97C0F  |860F7C;
                       BEQ +                                ;86B7A0|F01F    |86B7C1;
                       AND.W #$FD00                         ;86B7A2|2900FD  |      ;
                       BNE +                                ;86B7A5|D01A    |86B7C1;
                       LDA.W $0D7C,Y                        ;86B7A7|B97C0D  |860D7C;
                       BNE +                                ;86B7AA|D015    |86B7C1;
                       LDA.W Board,Y                        ;86B7AC|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B7AF|090002  |      ;
                       STA.W Board,Y                        ;86B7B2|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B7B5|29FF00  |      ;
                       STA.B $00                            ;86B7B8|8500    |000000;
                       LDA.B $00                            ;86B7BA|A500    |000000;
                       ASL A                                ;86B7BC|0A      |      ;
                       TAX                                  ;86B7BD|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B7BE|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B7C1|98      |      ;
                       CLC                                  ;86B7C2|18      |      ;
                       ADC.W #$0010                         ;86B7C3|691000  |      ;
                       TAY                                  ;86B7C6|A8      |      ;
                       LDA.W Board,Y                        ;86B7C7|B97C0F  |860F7C;
                       BEQ +                                ;86B7CA|F01F    |86B7EB;
                       AND.W #$FD00                         ;86B7CC|2900FD  |      ;
                       BNE +                                ;86B7CF|D01A    |86B7EB;
                       LDA.W $0D7C,Y                        ;86B7D1|B97C0D  |860D7C;
                       BNE +                                ;86B7D4|D015    |86B7EB;
                       LDA.W Board,Y                        ;86B7D6|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B7D9|090002  |      ;
                       STA.W Board,Y                        ;86B7DC|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B7DF|29FF00  |      ;
                       STA.B $00                            ;86B7E2|8500    |000000;
                       LDA.B $00                            ;86B7E4|A500    |000000;
                       ASL A                                ;86B7E6|0A      |      ;
                       TAX                                  ;86B7E7|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B7E8|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B7EB|98      |      ;
                       CLC                                  ;86B7EC|18      |      ;
                       ADC.W #$0010                         ;86B7ED|691000  |      ;
                       TAY                                  ;86B7F0|A8      |      ;
                       LDA.W Board,Y                        ;86B7F1|B97C0F  |860F7C;
                       BEQ +                                ;86B7F4|F01F    |86B815;
                       AND.W #$FD00                         ;86B7F6|2900FD  |      ;
                       BNE +                                ;86B7F9|D01A    |86B815;
                       LDA.W $0D7C,Y                        ;86B7FB|B97C0D  |860D7C;
                       BNE +                                ;86B7FE|D015    |86B815;
                       LDA.W Board,Y                        ;86B800|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B803|090002  |      ;
                       STA.W Board,Y                        ;86B806|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B809|29FF00  |      ;
                       STA.B $00                            ;86B80C|8500    |000000;
                       LDA.B $00                            ;86B80E|A500    |000000;
                       ASL A                                ;86B810|0A      |      ;
                       TAX                                  ;86B811|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B812|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B815|98      |      ;
                       CLC                                  ;86B816|18      |      ;
                       ADC.W #$0010                         ;86B817|691000  |      ;
                       TAY                                  ;86B81A|A8      |      ;
                       LDA.W Board,Y                        ;86B81B|B97C0F  |860F7C;
                       BEQ +                                ;86B81E|F01F    |86B83F;
                       AND.W #$FD00                         ;86B820|2900FD  |      ;
                       BNE +                                ;86B823|D01A    |86B83F;
                       LDA.W $0D7C,Y                        ;86B825|B97C0D  |860D7C;
                       BNE +                                ;86B828|D015    |86B83F;
                       LDA.W Board,Y                        ;86B82A|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B82D|090002  |      ;
                       STA.W Board,Y                        ;86B830|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B833|29FF00  |      ;
                       STA.B $00                            ;86B836|8500    |000000;
                       LDA.B $00                            ;86B838|A500    |000000;
                       ASL A                                ;86B83A|0A      |      ;
                       TAX                                  ;86B83B|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B83C|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B83F|98      |      ;
                       CLC                                  ;86B840|18      |      ;
                       ADC.W #$0010                         ;86B841|691000  |      ;
                       TAY                                  ;86B844|A8      |      ;
                       LDA.W Board,Y                        ;86B845|B97C0F  |860F7C;
                       BEQ +                                ;86B848|F01F    |86B869;
                       AND.W #$FD00                         ;86B84A|2900FD  |      ;
                       BNE +                                ;86B84D|D01A    |86B869;
                       LDA.W $0D7C,Y                        ;86B84F|B97C0D  |860D7C;
                       BNE +                                ;86B852|D015    |86B869;
                       LDA.W Board,Y                        ;86B854|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B857|090002  |      ;
                       STA.W Board,Y                        ;86B85A|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B85D|29FF00  |      ;
                       STA.B $00                            ;86B860|8500    |000000;
                       LDA.B $00                            ;86B862|A500    |000000;
                       ASL A                                ;86B864|0A      |      ;
                       TAX                                  ;86B865|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B866|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B869|98      |      ;
                       CLC                                  ;86B86A|18      |      ;
                       ADC.W #$0010                         ;86B86B|691000  |      ;
                       TAY                                  ;86B86E|A8      |      ;
                       LDA.W Board,Y                        ;86B86F|B97C0F  |860F7C;
                       BEQ +                                ;86B872|F01F    |86B893;
                       AND.W #$FD00                         ;86B874|2900FD  |      ;
                       BNE +                                ;86B877|D01A    |86B893;
                       LDA.W $0D7C,Y                        ;86B879|B97C0D  |860D7C;
                       BNE +                                ;86B87C|D015    |86B893;
                       LDA.W Board,Y                        ;86B87E|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B881|090002  |      ;
                       STA.W Board,Y                        ;86B884|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B887|29FF00  |      ;
                       STA.B $00                            ;86B88A|8500    |000000;
                       LDA.B $00                            ;86B88C|A500    |000000;
                       ASL A                                ;86B88E|0A      |      ;
                       TAX                                  ;86B88F|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B890|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B893|98      |      ;
                       CLC                                  ;86B894|18      |      ;
                       ADC.W #$0010                         ;86B895|691000  |      ;
                       TAY                                  ;86B898|A8      |      ;
                       LDA.W Board,Y                        ;86B899|B97C0F  |860F7C;
                       BEQ +                                ;86B89C|F01F    |86B8BD;
                       AND.W #$FD00                         ;86B89E|2900FD  |      ;
                       BNE +                                ;86B8A1|D01A    |86B8BD;
                       LDA.W $0D7C,Y                        ;86B8A3|B97C0D  |860D7C;
                       BNE +                                ;86B8A6|D015    |86B8BD;
                       LDA.W Board,Y                        ;86B8A8|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B8AB|090002  |      ;
                       STA.W Board,Y                        ;86B8AE|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B8B1|29FF00  |      ;
                       STA.B $00                            ;86B8B4|8500    |000000;
                       LDA.B $00                            ;86B8B6|A500    |000000;
                       ASL A                                ;86B8B8|0A      |      ;
                       TAX                                  ;86B8B9|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B8BA|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B8BD|98      |      ;
                       CLC                                  ;86B8BE|18      |      ;
                       ADC.W #$0010                         ;86B8BF|691000  |      ;
                       TAY                                  ;86B8C2|A8      |      ;
                       LDA.W Board,Y                        ;86B8C3|B97C0F  |860F7C;
                       BEQ +                                ;86B8C6|F01F    |86B8E7;
                       AND.W #$FD00                         ;86B8C8|2900FD  |      ;
                       BNE +                                ;86B8CB|D01A    |86B8E7;
                       LDA.W $0D7C,Y                        ;86B8CD|B97C0D  |860D7C;
                       BNE +                                ;86B8D0|D015    |86B8E7;
                       LDA.W Board,Y                        ;86B8D2|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B8D5|090002  |      ;
                       STA.W Board,Y                        ;86B8D8|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B8DB|29FF00  |      ;
                       STA.B $00                            ;86B8DE|8500    |000000;
                       LDA.B $00                            ;86B8E0|A500    |000000;
                       ASL A                                ;86B8E2|0A      |      ;
                       TAX                                  ;86B8E3|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B8E4|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B8E7|98      |      ;
                       CLC                                  ;86B8E8|18      |      ;
                       ADC.W #$0010                         ;86B8E9|691000  |      ;
                       TAY                                  ;86B8EC|A8      |      ;
                       LDA.W Board,Y                        ;86B8ED|B97C0F  |860F7C;
                       BEQ +                                ;86B8F0|F01F    |86B911;
                       AND.W #$FD00                         ;86B8F2|2900FD  |      ;
                       BNE +                                ;86B8F5|D01A    |86B911;
                       LDA.W $0D7C,Y                        ;86B8F7|B97C0D  |860D7C;
                       BNE +                                ;86B8FA|D015    |86B911;
                       LDA.W Board,Y                        ;86B8FC|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B8FF|090002  |      ;
                       STA.W Board,Y                        ;86B902|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B905|29FF00  |      ;
                       STA.B $00                            ;86B908|8500    |000000;
                       LDA.B $00                            ;86B90A|A500    |000000;
                       ASL A                                ;86B90C|0A      |      ;
                       TAX                                  ;86B90D|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B90E|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B911|98      |      ;
                       CLC                                  ;86B912|18      |      ;
                       ADC.W #$0010                         ;86B913|691000  |      ;
                       TAY                                  ;86B916|A8      |      ;
                       LDA.W Board,Y                        ;86B917|B97C0F  |860F7C;
                       BEQ +                                ;86B91A|F01F    |86B93B;
                       AND.W #$FD00                         ;86B91C|2900FD  |      ;
                       BNE +                                ;86B91F|D01A    |86B93B;
                       LDA.W $0D7C,Y                        ;86B921|B97C0D  |860D7C;
                       BNE +                                ;86B924|D015    |86B93B;
                       LDA.W Board,Y                        ;86B926|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B929|090002  |      ;
                       STA.W Board,Y                        ;86B92C|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B92F|29FF00  |      ;
                       STA.B $00                            ;86B932|8500    |000000;
                       LDA.B $00                            ;86B934|A500    |000000;
                       ASL A                                ;86B936|0A      |      ;
                       TAX                                  ;86B937|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B938|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B93B|98      |      ;
                       CLC                                  ;86B93C|18      |      ;
                       ADC.W #$0010                         ;86B93D|691000  |      ;
                       TAY                                  ;86B940|A8      |      ;
                       LDA.W Board,Y                        ;86B941|B97C0F  |860F7C;
                       BEQ +                                ;86B944|F01F    |86B965;
                       AND.W #$FD00                         ;86B946|2900FD  |      ;
                       BNE +                                ;86B949|D01A    |86B965;
                       LDA.W $0D7C,Y                        ;86B94B|B97C0D  |860D7C;
                       BNE +                                ;86B94E|D015    |86B965;
                       LDA.W Board,Y                        ;86B950|B97C0F  |860F7C;
                       ORA.W #$0200                         ;86B953|090002  |      ;
                       STA.W Board,Y                        ;86B956|997C0F  |860F7C;
                       AND.W #$00FF                         ;86B959|29FF00  |      ;
                       STA.B $00                            ;86B95C|8500    |000000;
                       LDA.B $00                            ;86B95E|A500    |000000;
                       ASL A                                ;86B960|0A      |      ;
                       TAX                                  ;86B961|AA      |      ;
                       JSR.W (PTR16_86B96D,X)               ;86B962|FC6DB9  |86B96D;
 
                     + TYA                                  ;86B965|98      |      ;
                       CLC                                  ;86B966|18      |      ;
                       ADC.W #$0010                         ;86B967|691000  |      ;
                       TAY                                  ;86B96A|A8      |      ;
                       PLB                                  ;86B96B|AB      |      ;
                       RTL                                  ;86B96C|6B      |      ;
         PTR16_86B96D:
                       dw CODE_86B97D                       ;86B96D|        |86B97D;
                       dw CODE_86B97E                       ;86B96F|        |86B97E;
                       dw CODE_86B988                       ;86B971|        |86B988;
                       dw CODE_86B992                       ;86B973|        |86B992;
                       dw CODE_86B99C                       ;86B975|        |86B99C;
                       dw CODE_86B9A6                       ;86B977|        |86B9A6;
                       dw CODE_86B9B0                       ;86B979|        |86B9B0;
                       dw CODE_86B9BA                       ;86B97B|        |86B9BA;
 
          CODE_86B97D:
                       RTS                                  ;86B97D|60      |      ;
 
          CODE_86B97E:
                       LDA.L $7E52C4                        ;86B97E|AFC4527E|7E52C4;
                       ASL A                                ;86B982|0A      |      ;
                       TAX                                  ;86B983|AA      |      ;
                       JSR.W (PTR16_86B9C4,X)               ;86B984|FCC4B9  |86B9C4;
                       RTS                                  ;86B987|60      |      ;
 
          CODE_86B988:
                       LDA.L $7E52C4                        ;86B988|AFC4527E|7E52C4;
                       ASL A                                ;86B98C|0A      |      ;
                       TAX                                  ;86B98D|AA      |      ;
                       JSR.W (PTR16_86B9D0,X)               ;86B98E|FCD0B9  |86B9D0;
                       RTS                                  ;86B991|60      |      ;
 
          CODE_86B992:
                       LDA.L $7E52C4                        ;86B992|AFC4527E|7E52C4;
                       ASL A                                ;86B996|0A      |      ;
                       TAX                                  ;86B997|AA      |      ;
                       JSR.W (PTR16_86B9DC,X)               ;86B998|FCDCB9  |86B9DC;
                       RTS                                  ;86B99B|60      |      ;
 
          CODE_86B99C:
                       LDA.L $7E52C4                        ;86B99C|AFC4527E|7E52C4;
                       ASL A                                ;86B9A0|0A      |      ;
                       TAX                                  ;86B9A1|AA      |      ;
                       JSR.W (PTR16_86B9E8,X)               ;86B9A2|FCE8B9  |86B9E8;
                       RTS                                  ;86B9A5|60      |      ;
 
          CODE_86B9A6:
                       LDA.L $7E52C4                        ;86B9A6|AFC4527E|7E52C4;
                       ASL A                                ;86B9AA|0A      |      ;
                       TAX                                  ;86B9AB|AA      |      ;
                       JSR.W (PTR16_86B9F4,X)               ;86B9AC|FCF4B9  |86B9F4;
                       RTS                                  ;86B9AF|60      |      ;
 
          CODE_86B9B0:
                       LDA.L $7E52C4                        ;86B9B0|AFC4527E|7E52C4;
                       ASL A                                ;86B9B4|0A      |      ;
                       TAX                                  ;86B9B5|AA      |      ;
                       JSR.W (PTR16_86BA00,X)               ;86B9B6|FC00BA  |86BA00;
                       RTS                                  ;86B9B9|60      |      ;
 
          CODE_86B9BA:
                       LDA.L $7E52C4                        ;86B9BA|AFC4527E|7E52C4;
                       ASL A                                ;86B9BE|0A      |      ;
                       TAX                                  ;86B9BF|AA      |      ;
                       JSR.W (PTR16_86BA0C,X)               ;86B9C0|FC0CBA  |86BA0C;
                       RTS                                  ;86B9C3|60      |      ;
         PTR16_86B9C4:
                       dw CODE_86BA18                       ;86B9C4|        |86BA18;
                       dw CODE_86BA23                       ;86B9C6|        |86BA23;
                       dw CODE_86BA2E                       ;86B9C8|        |86BA2E;
                       dw CODE_86BA39                       ;86B9CA|        |86BA39;
                       dw CODE_86BA2E                       ;86B9CC|        |86BA2E;
                       dw CODE_86BA23                       ;86B9CE|        |86BA23;
         PTR16_86B9D0:
                       dw CODE_86BA18                       ;86B9D0|        |86BA18;
                       dw CODE_86BA23                       ;86B9D2|        |86BA23;
                       dw CODE_86BA2E                       ;86B9D4|        |86BA2E;
                       dw CODE_86BA39                       ;86B9D6|        |86BA39;
                       dw CODE_86BA2E                       ;86B9D8|        |86BA2E;
                       dw CODE_86BA23                       ;86B9DA|        |86BA23;
         PTR16_86B9DC:
                       dw CODE_86BA18                       ;86B9DC|        |86BA18;
                       dw CODE_86BA23                       ;86B9DE|        |86BA23;
                       dw CODE_86BA2E                       ;86B9E0|        |86BA2E;
                       dw CODE_86BA39                       ;86B9E2|        |86BA39;
                       dw CODE_86BA2E                       ;86B9E4|        |86BA2E;
                       dw CODE_86BA23                       ;86B9E6|        |86BA23;
         PTR16_86B9E8:
                       dw CODE_86BA18                       ;86B9E8|        |86BA18;
                       dw CODE_86BA23                       ;86B9EA|        |86BA23;
                       dw CODE_86BA2E                       ;86B9EC|        |86BA2E;
                       dw CODE_86BA39                       ;86B9EE|        |86BA39;
                       dw CODE_86BA2E                       ;86B9F0|        |86BA2E;
                       dw CODE_86BA23                       ;86B9F2|        |86BA23;
         PTR16_86B9F4:
                       dw CODE_86BA18                       ;86B9F4|        |86BA18;
                       dw CODE_86BA23                       ;86B9F6|        |86BA23;
                       dw CODE_86BA2E                       ;86B9F8|        |86BA2E;
                       dw CODE_86BA39                       ;86B9FA|        |86BA39;
                       dw CODE_86BA2E                       ;86B9FC|        |86BA2E;
                       dw CODE_86BA23                       ;86B9FE|        |86BA23;
         PTR16_86BA00:
                       dw CODE_86BA18                       ;86BA00|        |86BA18;
                       dw CODE_86BA23                       ;86BA02|        |86BA23;
                       dw CODE_86BA2E                       ;86BA04|        |86BA2E;
                       dw CODE_86BA39                       ;86BA06|        |86BA39;
                       dw CODE_86BA2E                       ;86BA08|        |86BA2E;
                       dw CODE_86BA23                       ;86BA0A|        |86BA23;
         PTR16_86BA0C:
                       dw CODE_86BA18                       ;86BA0C|        |86BA18;
                       dw CODE_86BA23                       ;86BA0E|        |86BA23;
                       dw CODE_86BA2E                       ;86BA10|        |86BA2E;
                       dw CODE_86BA39                       ;86BA12|        |86BA39;
                       dw CODE_86BA2E                       ;86BA14|        |86BA2E;
                       dw CODE_86BA23                       ;86BA16|        |86BA23;
 
          CODE_86BA18:
                       LDA.B $00                            ;86BA18|A500    |000000;
                       CLC                                  ;86BA1A|18      |      ;
                       ADC.W #$0000                         ;86BA1B|690000  |      ;
                       JSL.L CODE_FL_85851D                 ;86BA1E|221D8585|85851D;
                       RTS                                  ;86BA22|60      |      ;
 
          CODE_86BA23:
                       LDA.B $00                            ;86BA23|A500    |000000;
                       CLC                                  ;86BA25|18      |      ;
                       ADC.W #$0007                         ;86BA26|690700  |      ;
                       JSL.L CODE_FL_85851D                 ;86BA29|221D8585|85851D;
                       RTS                                  ;86BA2D|60      |      ;
 
          CODE_86BA2E:
                       LDA.B $00                            ;86BA2E|A500    |000000;
                       CLC                                  ;86BA30|18      |      ;
                       ADC.W #$000E                         ;86BA31|690E00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BA34|221D8585|85851D;
                       RTS                                  ;86BA38|60      |      ;
 
          CODE_86BA39:
                       LDA.B $00                            ;86BA39|A500    |000000;
                       CLC                                  ;86BA3B|18      |      ;
                       ADC.W #$0015                         ;86BA3C|691500  |      ;
                       JSL.L CODE_FL_85851D                 ;86BA3F|221D8585|85851D;
                       RTS                                  ;86BA43|60      |      ;
 
       CODE_FL_86BA44:
                       PHB                                  ;86BA44|8B      |      ;
                       PHK                                  ;86BA45|4B      |      ;
                       PLB                                  ;86BA46|AB      |      ;
                       LDY.W $0394                          ;86BA47|AC9403  |860394;
                       LDA.W Board,Y                        ;86BA4A|B97C0F  |860F7C;
                       BEQ +                                ;86BA4D|F025    |86BA74;
                       AND.W #$FD00                         ;86BA4F|2900FD  |      ;
                       BNE ++                               ;86BA52|D017    |86BA6B;
                       LDA.W $0D7C,Y                        ;86BA54|B97C0D  |860D7C;
                       BNE ++                               ;86BA57|D012    |86BA6B;
                       LDA.W Board,Y                        ;86BA59|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BA5C|29FFFD  |      ;
                       STA.W Board,Y                        ;86BA5F|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BA62|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BA65|221D8585|85851D;
                       BRA +                                ;86BA69|8009    |86BA74;
 
 
                    ++ LDA.W Board,Y                        ;86BA6B|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BA6E|29FFFD  |      ;
                       STA.W Board,Y                        ;86BA71|997C0F  |860F7C;
 
                     + TYA                                  ;86BA74|98      |      ;
                       CLC                                  ;86BA75|18      |      ;
                       ADC.W #$0010                         ;86BA76|691000  |      ;
                       TAY                                  ;86BA79|A8      |      ;
                       LDA.W Board,Y                        ;86BA7A|B97C0F  |860F7C;
                       BEQ +                                ;86BA7D|F025    |86BAA4;
                       AND.W #$FD00                         ;86BA7F|2900FD  |      ;
                       BNE ++                               ;86BA82|D017    |86BA9B;
                       LDA.W $0D7C,Y                        ;86BA84|B97C0D  |860D7C;
                       BNE ++                               ;86BA87|D012    |86BA9B;
                       LDA.W Board,Y                        ;86BA89|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BA8C|29FFFD  |      ;
                       STA.W Board,Y                        ;86BA8F|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BA92|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BA95|221D8585|85851D;
                       BRA +                                ;86BA99|8009    |86BAA4;
 
                    ++ LDA.W Board,Y                        ;86BA9B|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BA9E|29FFFD  |      ;
                       STA.W Board,Y                        ;86BAA1|997C0F  |860F7C;
 
                     + TYA                                  ;86BAA4|98      |      ;
                       CLC                                  ;86BAA5|18      |      ;
                       ADC.W #$0010                         ;86BAA6|691000  |      ;
                       TAY                                  ;86BAA9|A8      |      ;
                       LDA.W Board,Y                        ;86BAAA|B97C0F  |860F7C;
                       BEQ +                                ;86BAAD|F025    |86BAD4;
                       AND.W #$FD00                         ;86BAAF|2900FD  |      ;
                       BNE ++                               ;86BAB2|D017    |86BACB;
                       LDA.W $0D7C,Y                        ;86BAB4|B97C0D  |860D7C;
                       BNE ++                               ;86BAB7|D012    |86BACB;
                       LDA.W Board,Y                        ;86BAB9|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BABC|29FFFD  |      ;
                       STA.W Board,Y                        ;86BABF|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BAC2|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BAC5|221D8585|85851D;
                       BRA +                                ;86BAC9|8009    |86BAD4;
 
                    ++ LDA.W Board,Y                        ;86BACB|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BACE|29FFFD  |      ;
                       STA.W Board,Y                        ;86BAD1|997C0F  |860F7C;
 
                     + TYA                                  ;86BAD4|98      |      ;
                       CLC                                  ;86BAD5|18      |      ;
                       ADC.W #$0010                         ;86BAD6|691000  |      ;
                       TAY                                  ;86BAD9|A8      |      ;
                       LDA.W Board,Y                        ;86BADA|B97C0F  |860F7C;
                       BEQ +                                ;86BADD|F025    |86BB04;
                       AND.W #$FD00                         ;86BADF|2900FD  |      ;
                       BNE ++                               ;86BAE2|D017    |86BAFB;
                       LDA.W $0D7C,Y                        ;86BAE4|B97C0D  |860D7C;
                       BNE ++                               ;86BAE7|D012    |86BAFB;
                       LDA.W Board,Y                        ;86BAE9|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BAEC|29FFFD  |      ;
                       STA.W Board,Y                        ;86BAEF|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BAF2|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BAF5|221D8585|85851D;
                       BRA +                                ;86BAF9|8009    |86BB04;
 
                    ++ LDA.W Board,Y                        ;86BAFB|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BAFE|29FFFD  |      ;
                       STA.W Board,Y                        ;86BB01|997C0F  |860F7C;
 
                     + TYA                                  ;86BB04|98      |      ;
                       CLC                                  ;86BB05|18      |      ;
                       ADC.W #$0010                         ;86BB06|691000  |      ;
                       TAY                                  ;86BB09|A8      |      ;
                       LDA.W Board,Y                        ;86BB0A|B97C0F  |860F7C;
                       BEQ +                                ;86BB0D|F025    |86BB34;
                       AND.W #$FD00                         ;86BB0F|2900FD  |      ;
                       BNE ++                               ;86BB12|D017    |86BB2B;
                       LDA.W $0D7C,Y                        ;86BB14|B97C0D  |860D7C;
                       BNE ++                               ;86BB17|D012    |86BB2B;
                       LDA.W Board,Y                        ;86BB19|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BB1C|29FFFD  |      ;
                       STA.W Board,Y                        ;86BB1F|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BB22|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BB25|221D8585|85851D;
                       BRA +                                ;86BB29|8009    |86BB34;
 
                    ++ LDA.W Board,Y                        ;86BB2B|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BB2E|29FFFD  |      ;
                       STA.W Board,Y                        ;86BB31|997C0F  |860F7C;
 
                     + TYA                                  ;86BB34|98      |      ;
                       CLC                                  ;86BB35|18      |      ;
                       ADC.W #$0010                         ;86BB36|691000  |      ;
                       TAY                                  ;86BB39|A8      |      ;
                       LDA.W Board,Y                        ;86BB3A|B97C0F  |860F7C;
                       BEQ +                                ;86BB3D|F025    |86BB64;
                       AND.W #$FD00                         ;86BB3F|2900FD  |      ;
                       BNE ++                               ;86BB42|D017    |86BB5B;
                       LDA.W $0D7C,Y                        ;86BB44|B97C0D  |860D7C;
                       BNE ++                               ;86BB47|D012    |86BB5B;
                       LDA.W Board,Y                        ;86BB49|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BB4C|29FFFD  |      ;
                       STA.W Board,Y                        ;86BB4F|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BB52|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BB55|221D8585|85851D;
                       BRA +                                ;86BB59|8009    |86BB64;
 
                    ++ LDA.W Board,Y                        ;86BB5B|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BB5E|29FFFD  |      ;
                       STA.W Board,Y                        ;86BB61|997C0F  |860F7C;
 
                     + TYA                                  ;86BB64|98      |      ;
                       CLC                                  ;86BB65|18      |      ;
                       ADC.W #$0010                         ;86BB66|691000  |      ;
                       TAY                                  ;86BB69|A8      |      ;
                       LDA.W Board,Y                        ;86BB6A|B97C0F  |860F7C;
                       BEQ +                                ;86BB6D|F025    |86BB94;
                       AND.W #$FD00                         ;86BB6F|2900FD  |      ;
                       BNE ++                               ;86BB72|D017    |86BB8B;
                       LDA.W $0D7C,Y                        ;86BB74|B97C0D  |860D7C;
                       BNE ++                               ;86BB77|D012    |86BB8B;
                       LDA.W Board,Y                        ;86BB79|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BB7C|29FFFD  |      ;
                       STA.W Board,Y                        ;86BB7F|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BB82|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BB85|221D8585|85851D;
                       BRA +                                ;86BB89|8009    |86BB94;
 
                    ++ LDA.W Board,Y                        ;86BB8B|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BB8E|29FFFD  |      ;
                       STA.W Board,Y                        ;86BB91|997C0F  |860F7C;
 
                     + TYA                                  ;86BB94|98      |      ;
                       CLC                                  ;86BB95|18      |      ;
                       ADC.W #$0010                         ;86BB96|691000  |      ;
                       TAY                                  ;86BB99|A8      |      ;
                       LDA.W Board,Y                        ;86BB9A|B97C0F  |860F7C;
                       BEQ +                                ;86BB9D|F025    |86BBC4;
                       AND.W #$FD00                         ;86BB9F|2900FD  |      ;
                       BNE ++                               ;86BBA2|D017    |86BBBB;
                       LDA.W $0D7C,Y                        ;86BBA4|B97C0D  |860D7C;
                       BNE ++                               ;86BBA7|D012    |86BBBB;
                       LDA.W Board,Y                        ;86BBA9|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BBAC|29FFFD  |      ;
                       STA.W Board,Y                        ;86BBAF|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BBB2|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BBB5|221D8585|85851D;
                       BRA +                                ;86BBB9|8009    |86BBC4;
 
                    ++ LDA.W Board,Y                        ;86BBBB|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BBBE|29FFFD  |      ;
                       STA.W Board,Y                        ;86BBC1|997C0F  |860F7C;
 
                     + TYA                                  ;86BBC4|98      |      ;
                       CLC                                  ;86BBC5|18      |      ;
                       ADC.W #$0010                         ;86BBC6|691000  |      ;
                       TAY                                  ;86BBC9|A8      |      ;
                       LDA.W Board,Y                        ;86BBCA|B97C0F  |860F7C;
                       BEQ +                                ;86BBCD|F025    |86BBF4;
                       AND.W #$FD00                         ;86BBCF|2900FD  |      ;
                       BNE ++                               ;86BBD2|D017    |86BBEB;
                       LDA.W $0D7C,Y                        ;86BBD4|B97C0D  |860D7C;
                       BNE ++                               ;86BBD7|D012    |86BBEB;
                       LDA.W Board,Y                        ;86BBD9|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BBDC|29FFFD  |      ;
                       STA.W Board,Y                        ;86BBDF|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BBE2|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BBE5|221D8585|85851D;
                       BRA +                                ;86BBE9|8009    |86BBF4;
 
                    ++ LDA.W Board,Y                        ;86BBEB|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BBEE|29FFFD  |      ;
                       STA.W Board,Y                        ;86BBF1|997C0F  |860F7C;
 
                     + TYA                                  ;86BBF4|98      |      ;
                       CLC                                  ;86BBF5|18      |      ;
                       ADC.W #$0010                         ;86BBF6|691000  |      ;
                       TAY                                  ;86BBF9|A8      |      ;
                       LDA.W Board,Y                        ;86BBFA|B97C0F  |860F7C;
                       BEQ +                                ;86BBFD|F025    |86BC24;
                       AND.W #$FD00                         ;86BBFF|2900FD  |      ;
                       BNE ++                               ;86BC02|D017    |86BC1B;
                       LDA.W $0D7C,Y                        ;86BC04|B97C0D  |860D7C;
                       BNE ++                               ;86BC07|D012    |86BC1B;
                       LDA.W Board,Y                        ;86BC09|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BC0C|29FFFD  |      ;
                       STA.W Board,Y                        ;86BC0F|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BC12|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BC15|221D8585|85851D;
                       BRA +                                ;86BC19|8009    |86BC24;
 
                    ++ LDA.W Board,Y                        ;86BC1B|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BC1E|29FFFD  |      ;
                       STA.W Board,Y                        ;86BC21|997C0F  |860F7C;
 
                     + TYA                                  ;86BC24|98      |      ;
                       CLC                                  ;86BC25|18      |      ;
                       ADC.W #$0010                         ;86BC26|691000  |      ;
                       TAY                                  ;86BC29|A8      |      ;
                       LDA.W Board,Y                        ;86BC2A|B97C0F  |860F7C;
                       BEQ +                                ;86BC2D|F025    |86BC54;
                       AND.W #$FD00                         ;86BC2F|2900FD  |      ;
                       BNE ++                               ;86BC32|D017    |86BC4B;
                       LDA.W $0D7C,Y                        ;86BC34|B97C0D  |860D7C;
                       BNE ++                               ;86BC37|D012    |86BC4B;
                       LDA.W Board,Y                        ;86BC39|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BC3C|29FFFD  |      ;
                       STA.W Board,Y                        ;86BC3F|997C0F  |860F7C;
                       AND.W #$00FF                         ;86BC42|29FF00  |      ;
                       JSL.L CODE_FL_85851D                 ;86BC45|221D8585|85851D;
                       BRA +                                ;86BC49|8009    |86BC54;
 
                    ++ LDA.W Board,Y                        ;86BC4B|B97C0F  |860F7C;
                       AND.W #$FDFF                         ;86BC4E|29FFFD  |      ;
                       STA.W Board,Y                        ;86BC51|997C0F  |860F7C;
 
                     + TYA                                  ;86BC54|98      |      ;
                       CLC                                  ;86BC55|18      |      ;
                       ADC.W #$0010                         ;86BC56|691000  |      ;
                       TAY                                  ;86BC59|A8      |      ;
                       PLB                                  ;86BC5A|AB      |      ;
                       RTL                                  ;86BC5B|6B      |      ;
 
       CODE_FL_86BC5C:
                       REP #$30                             ;86BC5C|C230    |      ;
                       LDX.W #$0032                         ;86BC5E|A23200  |      ;
                       LDA.W Board,X                        ;86BC61|BD7C0F  |820F7C;
                       BIT.W #$0100                         ;86BC64|890001  |      ;
                       BNE +                                ;86BC67|D007    |86BC70;
                       LDY.W #$00C2                         ;86BC69|A0C200  |      ;
                       JSL.L CODE_FL_858660                 ;86BC6C|22608685|858660;
 
                     + LDA.W $0F7E,X                        ;86BC70|BD7E0F  |820F7E;
                       BIT.W #$0100                         ;86BC73|890001  |      ;
                       BNE +                                ;86BC76|D007    |86BC7F;
                       LDY.W #$00C6                         ;86BC78|A0C600  |      ;
                       JSL.L CODE_FL_858660                 ;86BC7B|22608685|858660;
 
                     + LDA.W $0F80,X                        ;86BC7F|BD800F  |820F80;
                       BIT.W #$0100                         ;86BC82|890001  |      ;
                       BNE +                                ;86BC85|D007    |86BC8E;
                       LDY.W #$00CA                         ;86BC87|A0CA00  |      ;
                       JSL.L CODE_FL_858660                 ;86BC8A|22608685|858660;
 
                     + LDA.W $0F82,X                        ;86BC8E|BD820F  |820F82;
                       BIT.W #$0100                         ;86BC91|890001  |      ;
                       BNE +                                ;86BC94|D007    |86BC9D;
                       LDY.W #$00CE                         ;86BC96|A0CE00  |      ;
                       JSL.L CODE_FL_858660                 ;86BC99|22608685|858660;
 
                     + LDA.W $0F84,X                        ;86BC9D|BD840F  |820F84;
                       BIT.W #$0100                         ;86BCA0|890001  |      ;
                       BNE +                                ;86BCA3|D007    |86BCAC;
                       LDY.W #$00D2                         ;86BCA5|A0D200  |      ;
                       JSL.L CODE_FL_858660                 ;86BCA8|22608685|858660;
 
                     + LDA.W $0F86,X                        ;86BCAC|BD860F  |820F86;
                       BIT.W #$0100                         ;86BCAF|890001  |      ;
                       BNE +                                ;86BCB2|D007    |86BCBB;
                       LDY.W #$00D6                         ;86BCB4|A0D600  |      ;
                       JSL.L CODE_FL_858660                 ;86BCB7|22608685|858660;
 
                     + LDA.W $0F8C,X                        ;86BCBB|BD8C0F  |820F8C;
                       BIT.W #$0100                         ;86BCBE|890001  |      ;
                       BNE +                                ;86BCC1|D007    |86BCCA;
                       LDY.W #$0142                         ;86BCC3|A04201  |      ;
                       JSL.L CODE_FL_858660                 ;86BCC6|22608685|858660;
 
                     + LDA.W $0F8E,X                        ;86BCCA|BD8E0F  |820F8E;
                       BIT.W #$0100                         ;86BCCD|890001  |      ;
                       BNE +                                ;86BCD0|D007    |86BCD9;
                       LDY.W #$0146                         ;86BCD2|A04601  |      ;
                       JSL.L CODE_FL_858660                 ;86BCD5|22608685|858660;
 
                     + LDA.W $0F90,X                        ;86BCD9|BD900F  |820F90;
                       BIT.W #$0100                         ;86BCDC|890001  |      ;
                       BNE +                                ;86BCDF|D007    |86BCE8;
                       LDY.W #$014A                         ;86BCE1|A04A01  |      ;
                       JSL.L CODE_FL_858660                 ;86BCE4|22608685|858660;
 
                     + LDA.W $0F92,X                        ;86BCE8|BD920F  |820F92;
                       BIT.W #$0100                         ;86BCEB|890001  |      ;
                       BNE +                                ;86BCEE|D007    |86BCF7;
                       LDY.W #$014E                         ;86BCF0|A04E01  |      ;
                       JSL.L CODE_FL_858660                 ;86BCF3|22608685|858660;
 
                     + LDA.W $0F94,X                        ;86BCF7|BD940F  |820F94;
                       BIT.W #$0100                         ;86BCFA|890001  |      ;
                       BNE +                                ;86BCFD|D007    |86BD06;
                       LDY.W #$0152                         ;86BCFF|A05201  |      ;
                       JSL.L CODE_FL_858660                 ;86BD02|22608685|858660;
 
                     + LDA.W $0F96,X                        ;86BD06|BD960F  |820F96;
                       BIT.W #$0100                         ;86BD09|890001  |      ;
                       BNE +                                ;86BD0C|D007    |86BD15;
                       LDY.W #$0156                         ;86BD0E|A05601  |      ;
                       JSL.L CODE_FL_858660                 ;86BD11|22608685|858660;
 
                     + LDA.W $0F9C,X                        ;86BD15|BD9C0F  |820F9C;
                       BIT.W #$0100                         ;86BD18|890001  |      ;
                       BNE +                                ;86BD1B|D007    |86BD24;
                       LDY.W #$01C2                         ;86BD1D|A0C201  |      ;
                       JSL.L CODE_FL_858660                 ;86BD20|22608685|858660;
 
                     + LDA.W $0F9E,X                        ;86BD24|BD9E0F  |820F9E;
                       BIT.W #$0100                         ;86BD27|890001  |      ;
                       BNE +                                ;86BD2A|D007    |86BD33;
                       LDY.W #$01C6                         ;86BD2C|A0C601  |      ;
                       JSL.L CODE_FL_858660                 ;86BD2F|22608685|858660;
 
                     + LDA.W $0FA0,X                        ;86BD33|BDA00F  |820FA0;
                       BIT.W #$0100                         ;86BD36|890001  |      ;
                       BNE +                                ;86BD39|D007    |86BD42;
                       LDY.W #$01CA                         ;86BD3B|A0CA01  |      ;
                       JSL.L CODE_FL_858660                 ;86BD3E|22608685|858660;
 
                     + LDA.W $0FA2,X                        ;86BD42|BDA20F  |820FA2;
                       BIT.W #$0100                         ;86BD45|890001  |      ;
                       BNE +                                ;86BD48|D007    |86BD51;
                       LDY.W #$01CE                         ;86BD4A|A0CE01  |      ;
                       JSL.L CODE_FL_858660                 ;86BD4D|22608685|858660;
 
                     + LDA.W $0FA4,X                        ;86BD51|BDA40F  |820FA4;
                       BIT.W #$0100                         ;86BD54|890001  |      ;
                       BNE +                                ;86BD57|D007    |86BD60;
                       LDY.W #$01D2                         ;86BD59|A0D201  |      ;
                       JSL.L CODE_FL_858660                 ;86BD5C|22608685|858660;
 
                     + LDA.W $0FA6,X                        ;86BD60|BDA60F  |820FA6;
                       BIT.W #$0100                         ;86BD63|890001  |      ;
                       BNE +                                ;86BD66|D007    |86BD6F;
                       LDY.W #$01D6                         ;86BD68|A0D601  |      ;
                       JSL.L CODE_FL_858660                 ;86BD6B|22608685|858660;
 
                     + LDA.W $0FAC,X                        ;86BD6F|BDAC0F  |820FAC;
                       BIT.W #$0100                         ;86BD72|890001  |      ;
                       BNE +                                ;86BD75|D007    |86BD7E;
                       LDY.W #$0242                         ;86BD77|A04202  |      ;
                       JSL.L CODE_FL_858660                 ;86BD7A|22608685|858660;
 
                     + LDA.W $0FAE,X                        ;86BD7E|BDAE0F  |820FAE;
                       BIT.W #$0100                         ;86BD81|890001  |      ;
                       BNE +                                ;86BD84|D007    |86BD8D;
                       LDY.W #$0246                         ;86BD86|A04602  |      ;
                       JSL.L CODE_FL_858660                 ;86BD89|22608685|858660;
 
                     + LDA.W $0FB0,X                        ;86BD8D|BDB00F  |820FB0;
                       BIT.W #$0100                         ;86BD90|890001  |      ;
                       BNE +                                ;86BD93|D007    |86BD9C;
                       LDY.W #$024A                         ;86BD95|A04A02  |      ;
                       JSL.L CODE_FL_858660                 ;86BD98|22608685|858660;
 
                     + LDA.W $0FB2,X                        ;86BD9C|BDB20F  |820FB2;
                       BIT.W #$0100                         ;86BD9F|890001  |      ;
                       BNE +                                ;86BDA2|D007    |86BDAB;
                       LDY.W #$024E                         ;86BDA4|A04E02  |      ;
                       JSL.L CODE_FL_858660                 ;86BDA7|22608685|858660;
 
                     + LDA.W $0FB4,X                        ;86BDAB|BDB40F  |820FB4;
                       BIT.W #$0100                         ;86BDAE|890001  |      ;
                       BNE +                                ;86BDB1|D007    |86BDBA;
                       LDY.W #$0252                         ;86BDB3|A05202  |      ;
                       JSL.L CODE_FL_858660                 ;86BDB6|22608685|858660;
 
                     + LDA.W $0FB6,X                        ;86BDBA|BDB60F  |820FB6;
                       BIT.W #$0100                         ;86BDBD|890001  |      ;
                       BNE +                                ;86BDC0|D007    |86BDC9;
                       LDY.W #$0256                         ;86BDC2|A05602  |      ;
                       JSL.L CODE_FL_858660                 ;86BDC5|22608685|858660;
 
                     + LDA.W $0FBC,X                        ;86BDC9|BDBC0F  |820FBC;
                       BIT.W #$0100                         ;86BDCC|890001  |      ;
                       BNE +                                ;86BDCF|D007    |86BDD8;
                       LDY.W #$02C2                         ;86BDD1|A0C202  |      ;
                       JSL.L CODE_FL_858660                 ;86BDD4|22608685|858660;
 
                     + LDA.W $0FBE,X                        ;86BDD8|BDBE0F  |820FBE;
                       BIT.W #$0100                         ;86BDDB|890001  |      ;
                       BNE +                                ;86BDDE|D007    |86BDE7;
                       LDY.W #$02C6                         ;86BDE0|A0C602  |      ;
                       JSL.L CODE_FL_858660                 ;86BDE3|22608685|858660;
 
                     + LDA.W $0FC0,X                        ;86BDE7|BDC00F  |820FC0;
                       BIT.W #$0100                         ;86BDEA|890001  |      ;
                       BNE +                                ;86BDED|D007    |86BDF6;
                       LDY.W #$02CA                         ;86BDEF|A0CA02  |      ;
                       JSL.L CODE_FL_858660                 ;86BDF2|22608685|858660;
 
                     + LDA.W $0FC2,X                        ;86BDF6|BDC20F  |820FC2;
                       BIT.W #$0100                         ;86BDF9|890001  |      ;
                       BNE +                                ;86BDFC|D007    |86BE05;
                       LDY.W #$02CE                         ;86BDFE|A0CE02  |      ;
                       JSL.L CODE_FL_858660                 ;86BE01|22608685|858660;
 
                     + LDA.W $0FC4,X                        ;86BE05|BDC40F  |820FC4;
                       BIT.W #$0100                         ;86BE08|890001  |      ;
                       BNE +                                ;86BE0B|D007    |86BE14;
                       LDY.W #$02D2                         ;86BE0D|A0D202  |      ;
                       JSL.L CODE_FL_858660                 ;86BE10|22608685|858660;
 
                     + LDA.W $0FC6,X                        ;86BE14|BDC60F  |820FC6;
                       BIT.W #$0100                         ;86BE17|890001  |      ;
                       BNE +                                ;86BE1A|D007    |86BE23;
                       LDY.W #$02D6                         ;86BE1C|A0D602  |      ;
                       JSL.L CODE_FL_858660                 ;86BE1F|22608685|858660;
 
                     + LDA.W $0FCC,X                        ;86BE23|BDCC0F  |820FCC;
                       BIT.W #$0100                         ;86BE26|890001  |      ;
                       BNE +                                ;86BE29|D007    |86BE32;
                       LDY.W #$0342                         ;86BE2B|A04203  |      ;
                       JSL.L CODE_FL_858660                 ;86BE2E|22608685|858660;
 
                     + LDA.W $0FCE,X                        ;86BE32|BDCE0F  |820FCE;
                       BIT.W #$0100                         ;86BE35|890001  |      ;
                       BNE +                                ;86BE38|D007    |86BE41;
                       LDY.W #$0346                         ;86BE3A|A04603  |      ;
                       JSL.L CODE_FL_858660                 ;86BE3D|22608685|858660;
 
                     + LDA.W $0FD0,X                        ;86BE41|BDD00F  |820FD0;
                       BIT.W #$0100                         ;86BE44|890001  |      ;
                       BNE +                                ;86BE47|D007    |86BE50;
                       LDY.W #$034A                         ;86BE49|A04A03  |      ;
                       JSL.L CODE_FL_858660                 ;86BE4C|22608685|858660;
 
                     + LDA.W $0FD2,X                        ;86BE50|BDD20F  |820FD2;
                       BIT.W #$0100                         ;86BE53|890001  |      ;
                       BNE +                                ;86BE56|D007    |86BE5F;
                       LDY.W #$034E                         ;86BE58|A04E03  |      ;
                       JSL.L CODE_FL_858660                 ;86BE5B|22608685|858660;
 
                     + LDA.W $0FD4,X                        ;86BE5F|BDD40F  |820FD4;
                       BIT.W #$0100                         ;86BE62|890001  |      ;
                       BNE +                                ;86BE65|D007    |86BE6E;
                       LDY.W #$0352                         ;86BE67|A05203  |      ;
                       JSL.L CODE_FL_858660                 ;86BE6A|22608685|858660;
 
                     + LDA.W $0FD6,X                        ;86BE6E|BDD60F  |820FD6;
                       BIT.W #$0100                         ;86BE71|890001  |      ;
                       BNE +                                ;86BE74|D007    |86BE7D;
                       LDY.W #$0356                         ;86BE76|A05603  |      ;
                       JSL.L CODE_FL_858660                 ;86BE79|22608685|858660;
 
                     + LDA.W $0FDC,X                        ;86BE7D|BDDC0F  |820FDC;
                       BIT.W #$0100                         ;86BE80|890001  |      ;
                       BNE +                                ;86BE83|D007    |86BE8C;
                       LDY.W #$03C2                         ;86BE85|A0C203  |      ;
                       JSL.L CODE_FL_858660                 ;86BE88|22608685|858660;
 
                     + LDA.W $0FDE,X                        ;86BE8C|BDDE0F  |820FDE;
                       BIT.W #$0100                         ;86BE8F|890001  |      ;
                       BNE +                                ;86BE92|D007    |86BE9B;
                       LDY.W #$03C6                         ;86BE94|A0C603  |      ;
                       JSL.L CODE_FL_858660                 ;86BE97|22608685|858660;
 
                     + LDA.W $0FE0,X                        ;86BE9B|BDE00F  |820FE0;
                       BIT.W #$0100                         ;86BE9E|890001  |      ;
                       BNE +                                ;86BEA1|D007    |86BEAA;
                       LDY.W #$03CA                         ;86BEA3|A0CA03  |      ;
                       JSL.L CODE_FL_858660                 ;86BEA6|22608685|858660;
 
                     + LDA.W $0FE2,X                        ;86BEAA|BDE20F  |820FE2;
                       BIT.W #$0100                         ;86BEAD|890001  |      ;
                       BNE +                                ;86BEB0|D007    |86BEB9;
                       LDY.W #$03CE                         ;86BEB2|A0CE03  |      ;
                       JSL.L CODE_FL_858660                 ;86BEB5|22608685|858660;
 
                     + LDA.W $0FE4,X                        ;86BEB9|BDE40F  |820FE4;
                       BIT.W #$0100                         ;86BEBC|890001  |      ;
                       BNE +                                ;86BEBF|D007    |86BEC8;
                       LDY.W #$03D2                         ;86BEC1|A0D203  |      ;
                       JSL.L CODE_FL_858660                 ;86BEC4|22608685|858660;
 
                     + LDA.W $0FE6,X                        ;86BEC8|BDE60F  |820FE6;
                       BIT.W #$0100                         ;86BECB|890001  |      ;
                       BNE +                                ;86BECE|D007    |86BED7;
                       LDY.W #$03D6                         ;86BED0|A0D603  |      ;
                       JSL.L CODE_FL_858660                 ;86BED3|22608685|858660;
 
                     + LDA.W $0FEC,X                        ;86BED7|BDEC0F  |820FEC;
                       BIT.W #$0100                         ;86BEDA|890001  |      ;
                       BNE +                                ;86BEDD|D007    |86BEE6;
                       LDY.W #$0442                         ;86BEDF|A04204  |      ;
                       JSL.L CODE_FL_858660                 ;86BEE2|22608685|858660;
 
                     + LDA.W $0FEE,X                        ;86BEE6|BDEE0F  |820FEE;
                       BIT.W #$0100                         ;86BEE9|890001  |      ;
                       BNE +                                ;86BEEC|D007    |86BEF5;
                       LDY.W #$0446                         ;86BEEE|A04604  |      ;
                       JSL.L CODE_FL_858660                 ;86BEF1|22608685|858660;
 
                     + LDA.W $0FF0,X                        ;86BEF5|BDF00F  |820FF0;
                       BIT.W #$0100                         ;86BEF8|890001  |      ;
                       BNE +                                ;86BEFB|D007    |86BF04;
                       LDY.W #$044A                         ;86BEFD|A04A04  |      ;
                       JSL.L CODE_FL_858660                 ;86BF00|22608685|858660;
 
                     + LDA.W $0FF2,X                        ;86BF04|BDF20F  |820FF2;
                       BIT.W #$0100                         ;86BF07|890001  |      ;
                       BNE +                                ;86BF0A|D007    |86BF13;
                       LDY.W #$044E                         ;86BF0C|A04E04  |      ;
                       JSL.L CODE_FL_858660                 ;86BF0F|22608685|858660;
 
                     + LDA.W $0FF4,X                        ;86BF13|BDF40F  |820FF4;
                       BIT.W #$0100                         ;86BF16|890001  |      ;
                       BNE +                                ;86BF19|D007    |86BF22;
                       LDY.W #$0452                         ;86BF1B|A05204  |      ;
                       JSL.L CODE_FL_858660                 ;86BF1E|22608685|858660;
 
                     + LDA.W $0FF6,X                        ;86BF22|BDF60F  |820FF6;
                       BIT.W #$0100                         ;86BF25|890001  |      ;
                       BNE +                                ;86BF28|D007    |86BF31;
                       LDY.W #$0456                         ;86BF2A|A05604  |      ;
                       JSL.L CODE_FL_858660                 ;86BF2D|22608685|858660;
 
                     + LDA.W $0FFC,X                        ;86BF31|BDFC0F  |820FFC;
                       BIT.W #$0100                         ;86BF34|890001  |      ;
                       BNE +                                ;86BF37|D007    |86BF40;
                       LDY.W #$04C2                         ;86BF39|A0C204  |      ;
                       JSL.L CODE_FL_858660                 ;86BF3C|22608685|858660;
 
                     + LDA.W $0FFE,X                        ;86BF40|BDFE0F  |820FFE;
                       BIT.W #$0100                         ;86BF43|890001  |      ;
                       BNE +                                ;86BF46|D007    |86BF4F;
                       LDY.W #$04C6                         ;86BF48|A0C604  |      ;
                       JSL.L CODE_FL_858660                 ;86BF4B|22608685|858660;
 
                     + LDA.W $1000,X                        ;86BF4F|BD0010  |821000;
                       BIT.W #$0100                         ;86BF52|890001  |      ;
                       BNE +                                ;86BF55|D007    |86BF5E;
                       LDY.W #$04CA                         ;86BF57|A0CA04  |      ;
                       JSL.L CODE_FL_858660                 ;86BF5A|22608685|858660;
 
                     + LDA.W $1002,X                        ;86BF5E|BD0210  |821002;
                       BIT.W #$0100                         ;86BF61|890001  |      ;
                       BNE +                                ;86BF64|D007    |86BF6D;
                       LDY.W #$04CE                         ;86BF66|A0CE04  |      ;
                       JSL.L CODE_FL_858660                 ;86BF69|22608685|858660;
 
                     + LDA.W $1004,X                        ;86BF6D|BD0410  |821004;
                       BIT.W #$0100                         ;86BF70|890001  |      ;
                       BNE +                                ;86BF73|D007    |86BF7C;
                       LDY.W #$04D2                         ;86BF75|A0D204  |      ;
                       JSL.L CODE_FL_858660                 ;86BF78|22608685|858660;
 
                     + LDA.W $1006,X                        ;86BF7C|BD0610  |821006;
                       BIT.W #$0100                         ;86BF7F|890001  |      ;
                       BNE +                                ;86BF82|D007    |86BF8B;
                       LDY.W #$04D6                         ;86BF84|A0D604  |      ;
                       JSL.L CODE_FL_858660                 ;86BF87|22608685|858660;
 
                     + LDA.W $100C,X                        ;86BF8B|BD0C10  |82100C;
                       BIT.W #$0100                         ;86BF8E|890001  |      ;
                       BNE +                                ;86BF91|D007    |86BF9A;
                       LDY.W #$0542                         ;86BF93|A04205  |      ;
                       JSL.L CODE_FL_858660                 ;86BF96|22608685|858660;
 
                     + LDA.W $100E,X                        ;86BF9A|BD0E10  |82100E;
                       BIT.W #$0100                         ;86BF9D|890001  |      ;
                       BNE +                                ;86BFA0|D007    |86BFA9;
                       LDY.W #$0546                         ;86BFA2|A04605  |      ;
                       JSL.L CODE_FL_858660                 ;86BFA5|22608685|858660;
 
                     + LDA.W $1010,X                        ;86BFA9|BD1010  |821010;
                       BIT.W #$0100                         ;86BFAC|890001  |      ;
                       BNE +                                ;86BFAF|D007    |86BFB8;
                       LDY.W #$054A                         ;86BFB1|A04A05  |      ;
                       JSL.L CODE_FL_858660                 ;86BFB4|22608685|858660;
 
                     + LDA.W $1012,X                        ;86BFB8|BD1210  |821012;
                       BIT.W #$0100                         ;86BFBB|890001  |      ;
                       BNE +                                ;86BFBE|D007    |86BFC7;
                       LDY.W #$054E                         ;86BFC0|A04E05  |      ;
                       JSL.L CODE_FL_858660                 ;86BFC3|22608685|858660;
 
                     + LDA.W $1014,X                        ;86BFC7|BD1410  |821014;
                       BIT.W #$0100                         ;86BFCA|890001  |      ;
                       BNE +                                ;86BFCD|D007    |86BFD6;
                       LDY.W #$0552                         ;86BFCF|A05205  |      ;
                       JSL.L CODE_FL_858660                 ;86BFD2|22608685|858660;
 
                     + LDA.W $1016,X                        ;86BFD6|BD1610  |821016;
                       BIT.W #$0100                         ;86BFD9|890001  |      ;
                       BNE +                                ;86BFDC|D007    |86BFE5;
                       LDY.W #$0556                         ;86BFDE|A05605  |      ;
                       JSL.L CODE_FL_858660                 ;86BFE1|22608685|858660;
 
                     + LDA.W $101C,X                        ;86BFE5|BD1C10  |82101C;
                       BIT.W #$0100                         ;86BFE8|890001  |      ;
                       BNE +                                ;86BFEB|D007    |86BFF4;
                       LDY.W #$05C2                         ;86BFED|A0C205  |      ;
                       JSL.L CODE_FL_858660                 ;86BFF0|22608685|858660;
 
                     + LDA.W $101E,X                        ;86BFF4|BD1E10  |82101E;
                       BIT.W #$0100                         ;86BFF7|890001  |      ;
                       BNE +                                ;86BFFA|D007    |86C003;
                       LDY.W #$05C6                         ;86BFFC|A0C605  |      ;
                       JSL.L CODE_FL_858660                 ;86BFFF|22608685|858660;
 
                     + LDA.W $1020,X                        ;86C003|BD2010  |821020;
                       BIT.W #$0100                         ;86C006|890001  |      ;
                       BNE +                                ;86C009|D007    |86C012;
                       LDY.W #$05CA                         ;86C00B|A0CA05  |      ;
                       JSL.L CODE_FL_858660                 ;86C00E|22608685|858660;
 
                     + LDA.W $1022,X                        ;86C012|BD2210  |821022;
                       BIT.W #$0100                         ;86C015|890001  |      ;
                       BNE +                                ;86C018|D007    |86C021;
                       LDY.W #$05CE                         ;86C01A|A0CE05  |      ;
                       JSL.L CODE_FL_858660                 ;86C01D|22608685|858660;
 
                     + LDA.W $1024,X                        ;86C021|BD2410  |821024;
                       BIT.W #$0100                         ;86C024|890001  |      ;
                       BNE +                                ;86C027|D007    |86C030;
                       LDY.W #$05D2                         ;86C029|A0D205  |      ;
                       JSL.L CODE_FL_858660                 ;86C02C|22608685|858660;
 
                     + LDA.W $1026,X                        ;86C030|BD2610  |821026;
                       BIT.W #$0100                         ;86C033|890001  |      ;
                       BNE +                                ;86C036|D007    |86C03F;
                       LDY.W #$05D6                         ;86C038|A0D605  |      ;
                       JSL.L CODE_FL_858660                 ;86C03B|22608685|858660;
 
                     + LDA.W $102C,X                        ;86C03F|BD2C10  |82102C;
                       BIT.W #$0100                         ;86C042|890001  |      ;
                       BNE +                                ;86C045|D007    |86C04E;
                       LDY.W #$0642                         ;86C047|A04206  |      ;
                       JSL.L CODE_FL_858660                 ;86C04A|22608685|858660;
 
                     + LDA.W $102E,X                        ;86C04E|BD2E10  |82102E;
                       BIT.W #$0100                         ;86C051|890001  |      ;
                       BNE +                                ;86C054|D007    |86C05D;
                       LDY.W #$0646                         ;86C056|A04606  |      ;
                       JSL.L CODE_FL_858660                 ;86C059|22608685|858660;
 
                     + LDA.W $1030,X                        ;86C05D|BD3010  |821030;
                       BIT.W #$0100                         ;86C060|890001  |      ;
                       BNE +                                ;86C063|D007    |86C06C;
                       LDY.W #$064A                         ;86C065|A04A06  |      ;
                       JSL.L CODE_FL_858660                 ;86C068|22608685|858660;
 
                     + LDA.W $1032,X                        ;86C06C|BD3210  |821032;
                       BIT.W #$0100                         ;86C06F|890001  |      ;
                       BNE +                                ;86C072|D007    |86C07B;
                       LDY.W #$064E                         ;86C074|A04E06  |      ;
                       JSL.L CODE_FL_858660                 ;86C077|22608685|858660;
 
                     + LDA.W $1034,X                        ;86C07B|BD3410  |821034;
                       BIT.W #$0100                         ;86C07E|890001  |      ;
                       BNE +                                ;86C081|D007    |86C08A;
                       LDY.W #$0652                         ;86C083|A05206  |      ;
                       JSL.L CODE_FL_858660                 ;86C086|22608685|858660;
 
                     + LDA.W $1036,X                        ;86C08A|BD3610  |821036;
                       BIT.W #$0100                         ;86C08D|890001  |      ;
                       BNE +                                ;86C090|D007    |86C099;
                       LDY.W #$0656                         ;86C092|A05606  |      ;
                       JSL.L CODE_FL_858660                 ;86C095|22608685|858660;
 
                     + RTL                                  ;86C099|6B      |      ;
 
       CODE_FL_86C09A:
                       REP #$30                             ;86C09A|C230    |      ;
                       LDX.W #$0132                         ;86C09C|A23201  |      ;
                       LDA.W Board,X                        ;86C09F|BD7C0F  |820F7C;
                       BIT.W #$0100                         ;86C0A2|890001  |      ;
                       BNE +                                ;86C0A5|D007    |86C0AE;
                       LDY.W #$00E6                         ;86C0A7|A0E600  |      ;
                       JSL.L CODE_FL_858660                 ;86C0AA|22608685|858660;
 
                     + LDA.W $0F7E,X                        ;86C0AE|BD7E0F  |820F7E;
                       BIT.W #$0100                         ;86C0B1|890001  |      ;
                       BNE +                                ;86C0B4|D007    |86C0BD;
                       LDY.W #$00EA                         ;86C0B6|A0EA00  |      ;
                       JSL.L CODE_FL_858660                 ;86C0B9|22608685|858660;
 
                     + LDA.W $0F80,X                        ;86C0BD|BD800F  |820F80;
                       BIT.W #$0100                         ;86C0C0|890001  |      ;
                       BNE +                                ;86C0C3|D007    |86C0CC;
                       LDY.W #$00EE                         ;86C0C5|A0EE00  |      ;
                       JSL.L CODE_FL_858660                 ;86C0C8|22608685|858660;
 
                     + LDA.W $0F82,X                        ;86C0CC|BD820F  |820F82;
                       BIT.W #$0100                         ;86C0CF|890001  |      ;
                       BNE +                                ;86C0D2|D007    |86C0DB;
                       LDY.W #$00F2                         ;86C0D4|A0F200  |      ;
                       JSL.L CODE_FL_858660                 ;86C0D7|22608685|858660;
 
                     + LDA.W $0F84,X                        ;86C0DB|BD840F  |820F84;
                       BIT.W #$0100                         ;86C0DE|890001  |      ;
                       BNE +                                ;86C0E1|D007    |86C0EA;
                       LDY.W #$00F6                         ;86C0E3|A0F600  |      ;
                       JSL.L CODE_FL_858660                 ;86C0E6|22608685|858660;
 
                     + LDA.W $0F86,X                        ;86C0EA|BD860F  |820F86;
                       BIT.W #$0100                         ;86C0ED|890001  |      ;
                       BNE +                                ;86C0F0|D007    |86C0F9;
                       LDY.W #$00FA                         ;86C0F2|A0FA00  |      ;
                       JSL.L CODE_FL_858660                 ;86C0F5|22608685|858660;
 
                     + LDA.W $0F8C,X                        ;86C0F9|BD8C0F  |820F8C;
                       BIT.W #$0100                         ;86C0FC|890001  |      ;
                       BNE +                                ;86C0FF|D007    |86C108;
                       LDY.W #$0166                         ;86C101|A06601  |      ;
                       JSL.L CODE_FL_858660                 ;86C104|22608685|858660;
 
                     + LDA.W $0F8E,X                        ;86C108|BD8E0F  |820F8E;
                       BIT.W #$0100                         ;86C10B|890001  |      ;
                       BNE +                                ;86C10E|D007    |86C117;
                       LDY.W #$016A                         ;86C110|A06A01  |      ;
                       JSL.L CODE_FL_858660                 ;86C113|22608685|858660;
 
                     + LDA.W $0F90,X                        ;86C117|BD900F  |820F90;
                       BIT.W #$0100                         ;86C11A|890001  |      ;
                       BNE +                                ;86C11D|D007    |86C126;
                       LDY.W #$016E                         ;86C11F|A06E01  |      ;
                       JSL.L CODE_FL_858660                 ;86C122|22608685|858660;
 
                     + LDA.W $0F92,X                        ;86C126|BD920F  |820F92;
                       BIT.W #$0100                         ;86C129|890001  |      ;
                       BNE +                                ;86C12C|D007    |86C135;
                       LDY.W #$0172                         ;86C12E|A07201  |      ;
                       JSL.L CODE_FL_858660                 ;86C131|22608685|858660;
 
                     + LDA.W $0F94,X                        ;86C135|BD940F  |820F94;
                       BIT.W #$0100                         ;86C138|890001  |      ;
                       BNE +                                ;86C13B|D007    |86C144;
                       LDY.W #$0176                         ;86C13D|A07601  |      ;
                       JSL.L CODE_FL_858660                 ;86C140|22608685|858660;
 
                     + LDA.W $0F96,X                        ;86C144|BD960F  |820F96;
                       BIT.W #$0100                         ;86C147|890001  |      ;
                       BNE +                                ;86C14A|D007    |86C153;
                       LDY.W #$017A                         ;86C14C|A07A01  |      ;
                       JSL.L CODE_FL_858660                 ;86C14F|22608685|858660;
 
                     + LDA.W $0F9C,X                        ;86C153|BD9C0F  |820F9C;
                       BIT.W #$0100                         ;86C156|890001  |      ;
                       BNE +                                ;86C159|D007    |86C162;
                       LDY.W #$01E6                         ;86C15B|A0E601  |      ;
                       JSL.L CODE_FL_858660                 ;86C15E|22608685|858660;
 
                     + LDA.W $0F9E,X                        ;86C162|BD9E0F  |820F9E;
                       BIT.W #$0100                         ;86C165|890001  |      ;
                       BNE +                                ;86C168|D007    |86C171;
                       LDY.W #$01EA                         ;86C16A|A0EA01  |      ;
                       JSL.L CODE_FL_858660                 ;86C16D|22608685|858660;
 
                     + LDA.W $0FA0,X                        ;86C171|BDA00F  |820FA0;
                       BIT.W #$0100                         ;86C174|890001  |      ;
                       BNE +                                ;86C177|D007    |86C180;
                       LDY.W #$01EE                         ;86C179|A0EE01  |      ;
                       JSL.L CODE_FL_858660                 ;86C17C|22608685|858660;
 
                     + LDA.W $0FA2,X                        ;86C180|BDA20F  |820FA2;
                       BIT.W #$0100                         ;86C183|890001  |      ;
                       BNE +                                ;86C186|D007    |86C18F;
                       LDY.W #$01F2                         ;86C188|A0F201  |      ;
                       JSL.L CODE_FL_858660                 ;86C18B|22608685|858660;
 
                     + LDA.W $0FA4,X                        ;86C18F|BDA40F  |820FA4;
                       BIT.W #$0100                         ;86C192|890001  |      ;
                       BNE +                                ;86C195|D007    |86C19E;
                       LDY.W #$01F6                         ;86C197|A0F601  |      ;
                       JSL.L CODE_FL_858660                 ;86C19A|22608685|858660;
 
                     + LDA.W $0FA6,X                        ;86C19E|BDA60F  |820FA6;
                       BIT.W #$0100                         ;86C1A1|890001  |      ;
                       BNE +                                ;86C1A4|D007    |86C1AD;
                       LDY.W #$01FA                         ;86C1A6|A0FA01  |      ;
                       JSL.L CODE_FL_858660                 ;86C1A9|22608685|858660;
 
                     + LDA.W $0FAC,X                        ;86C1AD|BDAC0F  |820FAC;
                       BIT.W #$0100                         ;86C1B0|890001  |      ;
                       BNE +                                ;86C1B3|D007    |86C1BC;
                       LDY.W #$0266                         ;86C1B5|A06602  |      ;
                       JSL.L CODE_FL_858660                 ;86C1B8|22608685|858660;
 
                     + LDA.W $0FAE,X                        ;86C1BC|BDAE0F  |820FAE;
                       BIT.W #$0100                         ;86C1BF|890001  |      ;
                       BNE +                                ;86C1C2|D007    |86C1CB;
                       LDY.W #$026A                         ;86C1C4|A06A02  |      ;
                       JSL.L CODE_FL_858660                 ;86C1C7|22608685|858660;
 
                     + LDA.W $0FB0,X                        ;86C1CB|BDB00F  |820FB0;
                       BIT.W #$0100                         ;86C1CE|890001  |      ;
                       BNE +                                ;86C1D1|D007    |86C1DA;
                       LDY.W #$026E                         ;86C1D3|A06E02  |      ;
                       JSL.L CODE_FL_858660                 ;86C1D6|22608685|858660;
 
                     + LDA.W $0FB2,X                        ;86C1DA|BDB20F  |820FB2;
                       BIT.W #$0100                         ;86C1DD|890001  |      ;
                       BNE +                                ;86C1E0|D007    |86C1E9;
                       LDY.W #$0272                         ;86C1E2|A07202  |      ;
                       JSL.L CODE_FL_858660                 ;86C1E5|22608685|858660;
 
                     + LDA.W $0FB4,X                        ;86C1E9|BDB40F  |820FB4;
                       BIT.W #$0100                         ;86C1EC|890001  |      ;
                       BNE +                                ;86C1EF|D007    |86C1F8;
                       LDY.W #$0276                         ;86C1F1|A07602  |      ;
                       JSL.L CODE_FL_858660                 ;86C1F4|22608685|858660;
 
                     + LDA.W $0FB6,X                        ;86C1F8|BDB60F  |820FB6;
                       BIT.W #$0100                         ;86C1FB|890001  |      ;
                       BNE +                                ;86C1FE|D007    |86C207;
                       LDY.W #$027A                         ;86C200|A07A02  |      ;
                       JSL.L CODE_FL_858660                 ;86C203|22608685|858660;
 
                     + LDA.W $0FBC,X                        ;86C207|BDBC0F  |820FBC;
                       BIT.W #$0100                         ;86C20A|890001  |      ;
                       BNE +                                ;86C20D|D007    |86C216;
                       LDY.W #$02E6                         ;86C20F|A0E602  |      ;
                       JSL.L CODE_FL_858660                 ;86C212|22608685|858660;
 
                     + LDA.W $0FBE,X                        ;86C216|BDBE0F  |820FBE;
                       BIT.W #$0100                         ;86C219|890001  |      ;
                       BNE +                                ;86C21C|D007    |86C225;
                       LDY.W #$02EA                         ;86C21E|A0EA02  |      ;
                       JSL.L CODE_FL_858660                 ;86C221|22608685|858660;
 
                     + LDA.W $0FC0,X                        ;86C225|BDC00F  |820FC0;
                       BIT.W #$0100                         ;86C228|890001  |      ;
                       BNE +                                ;86C22B|D007    |86C234;
                       LDY.W #$02EE                         ;86C22D|A0EE02  |      ;
                       JSL.L CODE_FL_858660                 ;86C230|22608685|858660;
 
                     + LDA.W $0FC2,X                        ;86C234|BDC20F  |820FC2;
                       BIT.W #$0100                         ;86C237|890001  |      ;
                       BNE +                                ;86C23A|D007    |86C243;
                       LDY.W #$02F2                         ;86C23C|A0F202  |      ;
                       JSL.L CODE_FL_858660                 ;86C23F|22608685|858660;
 
                     + LDA.W $0FC4,X                        ;86C243|BDC40F  |820FC4;
                       BIT.W #$0100                         ;86C246|890001  |      ;
                       BNE +                                ;86C249|D007    |86C252;
                       LDY.W #$02F6                         ;86C24B|A0F602  |      ;
                       JSL.L CODE_FL_858660                 ;86C24E|22608685|858660;
 
                     + LDA.W $0FC6,X                        ;86C252|BDC60F  |820FC6;
                       BIT.W #$0100                         ;86C255|890001  |      ;
                       BNE +                                ;86C258|D007    |86C261;
                       LDY.W #$02FA                         ;86C25A|A0FA02  |      ;
                       JSL.L CODE_FL_858660                 ;86C25D|22608685|858660;
 
                     + LDA.W $0FCC,X                        ;86C261|BDCC0F  |820FCC;
                       BIT.W #$0100                         ;86C264|890001  |      ;
                       BNE +                                ;86C267|D007    |86C270;
                       LDY.W #$0366                         ;86C269|A06603  |      ;
                       JSL.L CODE_FL_858660                 ;86C26C|22608685|858660;
 
                     + LDA.W $0FCE,X                        ;86C270|BDCE0F  |820FCE;
                       BIT.W #$0100                         ;86C273|890001  |      ;
                       BNE +                                ;86C276|D007    |86C27F;
                       LDY.W #$036A                         ;86C278|A06A03  |      ;
                       JSL.L CODE_FL_858660                 ;86C27B|22608685|858660;
 
                     + LDA.W $0FD0,X                        ;86C27F|BDD00F  |820FD0;
                       BIT.W #$0100                         ;86C282|890001  |      ;
                       BNE +                                ;86C285|D007    |86C28E;
                       LDY.W #$036E                         ;86C287|A06E03  |      ;
                       JSL.L CODE_FL_858660                 ;86C28A|22608685|858660;
 
                     + LDA.W $0FD2,X                        ;86C28E|BDD20F  |820FD2;
                       BIT.W #$0100                         ;86C291|890001  |      ;
                       BNE +                                ;86C294|D007    |86C29D;
                       LDY.W #$0372                         ;86C296|A07203  |      ;
                       JSL.L CODE_FL_858660                 ;86C299|22608685|858660;
 
                     + LDA.W $0FD4,X                        ;86C29D|BDD40F  |820FD4;
                       BIT.W #$0100                         ;86C2A0|890001  |      ;
                       BNE +                                ;86C2A3|D007    |86C2AC;
                       LDY.W #$0376                         ;86C2A5|A07603  |      ;
                       JSL.L CODE_FL_858660                 ;86C2A8|22608685|858660;
 
                     + LDA.W $0FD6,X                        ;86C2AC|BDD60F  |820FD6;
                       BIT.W #$0100                         ;86C2AF|890001  |      ;
                       BNE +                                ;86C2B2|D007    |86C2BB;
                       LDY.W #$037A                         ;86C2B4|A07A03  |      ;
                       JSL.L CODE_FL_858660                 ;86C2B7|22608685|858660;
 
                     + LDA.W $0FDC,X                        ;86C2BB|BDDC0F  |820FDC;
                       BIT.W #$0100                         ;86C2BE|890001  |      ;
                       BNE +                                ;86C2C1|D007    |86C2CA;
                       LDY.W #$03E6                         ;86C2C3|A0E603  |      ;
                       JSL.L CODE_FL_858660                 ;86C2C6|22608685|858660;
 
                     + LDA.W $0FDE,X                        ;86C2CA|BDDE0F  |820FDE;
                       BIT.W #$0100                         ;86C2CD|890001  |      ;
                       BNE +                                ;86C2D0|D007    |86C2D9;
                       LDY.W #$03EA                         ;86C2D2|A0EA03  |      ;
                       JSL.L CODE_FL_858660                 ;86C2D5|22608685|858660;
 
                     + LDA.W $0FE0,X                        ;86C2D9|BDE00F  |820FE0;
                       BIT.W #$0100                         ;86C2DC|890001  |      ;
                       BNE +                                ;86C2DF|D007    |86C2E8;
                       LDY.W #$03EE                         ;86C2E1|A0EE03  |      ;
                       JSL.L CODE_FL_858660                 ;86C2E4|22608685|858660;
 
                     + LDA.W $0FE2,X                        ;86C2E8|BDE20F  |820FE2;
                       BIT.W #$0100                         ;86C2EB|890001  |      ;
                       BNE +                                ;86C2EE|D007    |86C2F7;
                       LDY.W #$03F2                         ;86C2F0|A0F203  |      ;
                       JSL.L CODE_FL_858660                 ;86C2F3|22608685|858660;
 
                     + LDA.W $0FE4,X                        ;86C2F7|BDE40F  |820FE4;
                       BIT.W #$0100                         ;86C2FA|890001  |      ;
                       BNE +                                ;86C2FD|D007    |86C306;
                       LDY.W #$03F6                         ;86C2FF|A0F603  |      ;
                       JSL.L CODE_FL_858660                 ;86C302|22608685|858660;
 
                     + LDA.W $0FE6,X                        ;86C306|BDE60F  |820FE6;
                       BIT.W #$0100                         ;86C309|890001  |      ;
                       BNE +                                ;86C30C|D007    |86C315;
                       LDY.W #$03FA                         ;86C30E|A0FA03  |      ;
                       JSL.L CODE_FL_858660                 ;86C311|22608685|858660;
 
                     + LDA.W $0FEC,X                        ;86C315|BDEC0F  |820FEC;
                       BIT.W #$0100                         ;86C318|890001  |      ;
                       BNE +                                ;86C31B|D007    |86C324;
                       LDY.W #$0466                         ;86C31D|A06604  |      ;
                       JSL.L CODE_FL_858660                 ;86C320|22608685|858660;
 
                     + LDA.W $0FEE,X                        ;86C324|BDEE0F  |820FEE;
                       BIT.W #$0100                         ;86C327|890001  |      ;
                       BNE +                                ;86C32A|D007    |86C333;
                       LDY.W #$046A                         ;86C32C|A06A04  |      ;
                       JSL.L CODE_FL_858660                 ;86C32F|22608685|858660;
 
                     + LDA.W $0FF0,X                        ;86C333|BDF00F  |820FF0;
                       BIT.W #$0100                         ;86C336|890001  |      ;
                       BNE +                                ;86C339|D007    |86C342;
                       LDY.W #$046E                         ;86C33B|A06E04  |      ;
                       JSL.L CODE_FL_858660                 ;86C33E|22608685|858660;
 
                     + LDA.W $0FF2,X                        ;86C342|BDF20F  |820FF2;
                       BIT.W #$0100                         ;86C345|890001  |      ;
                       BNE +                                ;86C348|D007    |86C351;
                       LDY.W #$0472                         ;86C34A|A07204  |      ;
                       JSL.L CODE_FL_858660                 ;86C34D|22608685|858660;
 
                     + LDA.W $0FF4,X                        ;86C351|BDF40F  |820FF4;
                       BIT.W #$0100                         ;86C354|890001  |      ;
                       BNE +                                ;86C357|D007    |86C360;
                       LDY.W #$0476                         ;86C359|A07604  |      ;
                       JSL.L CODE_FL_858660                 ;86C35C|22608685|858660;
 
                     + LDA.W $0FF6,X                        ;86C360|BDF60F  |820FF6;
                       BIT.W #$0100                         ;86C363|890001  |      ;
                       BNE +                                ;86C366|D007    |86C36F;
                       LDY.W #$047A                         ;86C368|A07A04  |      ;
                       JSL.L CODE_FL_858660                 ;86C36B|22608685|858660;
 
                     + LDA.W $0FFC,X                        ;86C36F|BDFC0F  |820FFC;
                       BIT.W #$0100                         ;86C372|890001  |      ;
                       BNE +                                ;86C375|D007    |86C37E;
                       LDY.W #$04E6                         ;86C377|A0E604  |      ;
                       JSL.L CODE_FL_858660                 ;86C37A|22608685|858660;
 
                     + LDA.W $0FFE,X                        ;86C37E|BDFE0F  |820FFE;
                       BIT.W #$0100                         ;86C381|890001  |      ;
                       BNE +                                ;86C384|D007    |86C38D;
                       LDY.W #$04EA                         ;86C386|A0EA04  |      ;
                       JSL.L CODE_FL_858660                 ;86C389|22608685|858660;
 
                     + LDA.W $1000,X                        ;86C38D|BD0010  |821000;
                       BIT.W #$0100                         ;86C390|890001  |      ;
                       BNE +                                ;86C393|D007    |86C39C;
                       LDY.W #$04EE                         ;86C395|A0EE04  |      ;
                       JSL.L CODE_FL_858660                 ;86C398|22608685|858660;
 
                     + LDA.W $1002,X                        ;86C39C|BD0210  |821002;
                       BIT.W #$0100                         ;86C39F|890001  |      ;
                       BNE +                                ;86C3A2|D007    |86C3AB;
                       LDY.W #$04F2                         ;86C3A4|A0F204  |      ;
                       JSL.L CODE_FL_858660                 ;86C3A7|22608685|858660;
 
                     + LDA.W $1004,X                        ;86C3AB|BD0410  |821004;
                       BIT.W #$0100                         ;86C3AE|890001  |      ;
                       BNE +                                ;86C3B1|D007    |86C3BA;
                       LDY.W #$04F6                         ;86C3B3|A0F604  |      ;
                       JSL.L CODE_FL_858660                 ;86C3B6|22608685|858660;
 
                     + LDA.W $1006,X                        ;86C3BA|BD0610  |821006;
                       BIT.W #$0100                         ;86C3BD|890001  |      ;
                       BNE +                                ;86C3C0|D007    |86C3C9;
                       LDY.W #$04FA                         ;86C3C2|A0FA04  |      ;
                       JSL.L CODE_FL_858660                 ;86C3C5|22608685|858660;
 
                     + LDA.W $100C,X                        ;86C3C9|BD0C10  |82100C;
                       BIT.W #$0100                         ;86C3CC|890001  |      ;
                       BNE +                                ;86C3CF|D007    |86C3D8;
                       LDY.W #$0566                         ;86C3D1|A06605  |      ;
                       JSL.L CODE_FL_858660                 ;86C3D4|22608685|858660;
 
                     + LDA.W $100E,X                        ;86C3D8|BD0E10  |82100E;
                       BIT.W #$0100                         ;86C3DB|890001  |      ;
                       BNE +                                ;86C3DE|D007    |86C3E7;
                       LDY.W #$056A                         ;86C3E0|A06A05  |      ;
                       JSL.L CODE_FL_858660                 ;86C3E3|22608685|858660;
 
                     + LDA.W $1010,X                        ;86C3E7|BD1010  |821010;
                       BIT.W #$0100                         ;86C3EA|890001  |      ;
                       BNE +                                ;86C3ED|D007    |86C3F6;
                       LDY.W #$056E                         ;86C3EF|A06E05  |      ;
                       JSL.L CODE_FL_858660                 ;86C3F2|22608685|858660;
 
                     + LDA.W $1012,X                        ;86C3F6|BD1210  |821012;
                       BIT.W #$0100                         ;86C3F9|890001  |      ;
                       BNE +                                ;86C3FC|D007    |86C405;
                       LDY.W #$0572                         ;86C3FE|A07205  |      ;
                       JSL.L CODE_FL_858660                 ;86C401|22608685|858660;
 
                     + LDA.W $1014,X                        ;86C405|BD1410  |821014;
                       BIT.W #$0100                         ;86C408|890001  |      ;
                       BNE +                                ;86C40B|D007    |86C414;
                       LDY.W #$0576                         ;86C40D|A07605  |      ;
                       JSL.L CODE_FL_858660                 ;86C410|22608685|858660;
 
                     + LDA.W $1016,X                        ;86C414|BD1610  |821016;
                       BIT.W #$0100                         ;86C417|890001  |      ;
                       BNE +                                ;86C41A|D007    |86C423;
                       LDY.W #$057A                         ;86C41C|A07A05  |      ;
                       JSL.L CODE_FL_858660                 ;86C41F|22608685|858660;
 
                     + LDA.W $101C,X                        ;86C423|BD1C10  |82101C;
                       BIT.W #$0100                         ;86C426|890001  |      ;
                       BNE +                                ;86C429|D007    |86C432;
                       LDY.W #$05E6                         ;86C42B|A0E605  |      ;
                       JSL.L CODE_FL_858660                 ;86C42E|22608685|858660;
 
                     + LDA.W $101E,X                        ;86C432|BD1E10  |82101E;
                       BIT.W #$0100                         ;86C435|890001  |      ;
                       BNE +                                ;86C438|D007    |86C441;
                       LDY.W #$05EA                         ;86C43A|A0EA05  |      ;
                       JSL.L CODE_FL_858660                 ;86C43D|22608685|858660;
 
                     + LDA.W $1020,X                        ;86C441|BD2010  |821020;
                       BIT.W #$0100                         ;86C444|890001  |      ;
                       BNE +                                ;86C447|D007    |86C450;
                       LDY.W #$05EE                         ;86C449|A0EE05  |      ;
                       JSL.L CODE_FL_858660                 ;86C44C|22608685|858660;
 
                     + LDA.W $1022,X                        ;86C450|BD2210  |821022;
                       BIT.W #$0100                         ;86C453|890001  |      ;
                       BNE +                                ;86C456|D007    |86C45F;
                       LDY.W #$05F2                         ;86C458|A0F205  |      ;
                       JSL.L CODE_FL_858660                 ;86C45B|22608685|858660;
 
                     + LDA.W $1024,X                        ;86C45F|BD2410  |821024;
                       BIT.W #$0100                         ;86C462|890001  |      ;
                       BNE +                                ;86C465|D007    |86C46E;
                       LDY.W #$05F6                         ;86C467|A0F605  |      ;
                       JSL.L CODE_FL_858660                 ;86C46A|22608685|858660;
 
                     + LDA.W $1026,X                        ;86C46E|BD2610  |821026;
                       BIT.W #$0100                         ;86C471|890001  |      ;
                       BNE +                                ;86C474|D007    |86C47D;
                       LDY.W #$05FA                         ;86C476|A0FA05  |      ;
                       JSL.L CODE_FL_858660                 ;86C479|22608685|858660;
 
                     + LDA.W $102C,X                        ;86C47D|BD2C10  |82102C;
                       BIT.W #$0100                         ;86C480|890001  |      ;
                       BNE +                                ;86C483|D007    |86C48C;
                       LDY.W #$0666                         ;86C485|A06606  |      ;
                       JSL.L CODE_FL_858660                 ;86C488|22608685|858660;
 
                     + LDA.W $102E,X                        ;86C48C|BD2E10  |82102E;
                       BIT.W #$0100                         ;86C48F|890001  |      ;
                       BNE +                                ;86C492|D007    |86C49B;
                       LDY.W #$066A                         ;86C494|A06A06  |      ;
                       JSL.L CODE_FL_858660                 ;86C497|22608685|858660;
 
                     + LDA.W $1030,X                        ;86C49B|BD3010  |821030;
                       BIT.W #$0100                         ;86C49E|890001  |      ;
                       BNE +                                ;86C4A1|D007    |86C4AA;
                       LDY.W #$066E                         ;86C4A3|A06E06  |      ;
                       JSL.L CODE_FL_858660                 ;86C4A6|22608685|858660;
 
                     + LDA.W $1032,X                        ;86C4AA|BD3210  |821032;
                       BIT.W #$0100                         ;86C4AD|890001  |      ;
                       BNE +                                ;86C4B0|D007    |86C4B9;
                       LDY.W #$0672                         ;86C4B2|A07206  |      ;
                       JSL.L CODE_FL_858660                 ;86C4B5|22608685|858660;
 
                     + LDA.W $1034,X                        ;86C4B9|BD3410  |821034;
                       BIT.W #$0100                         ;86C4BC|890001  |      ;
                       BNE +                                ;86C4BF|D007    |86C4C8;
                       LDY.W #$0676                         ;86C4C1|A07606  |      ;
                       JSL.L CODE_FL_858660                 ;86C4C4|22608685|858660;
 
                     + LDA.W $1036,X                        ;86C4C8|BD3610  |821036;
                       BIT.W #$0100                         ;86C4CB|890001  |      ;
                       BNE +                                ;86C4CE|D007    |86C4D7;
                       LDY.W #$067A                         ;86C4D0|A07A06  |      ;
                       JSL.L CODE_FL_858660                 ;86C4D3|22608685|858660;
 
                     + RTL                                  ;86C4D7|6B      |      ;
 
       CODE_FL_86C4D8:
                       REP #$30                             ;86C4D8|C230    |      ;
                       LDA.W #$000C                         ;86C4DA|A90C00  |      ;
                       STA.W $03FC                          ;86C4DD|8DFC03  |8203FC;
                       LDA.W $0364                          ;86C4E0|AD6403  |820364;
                       SEC                                  ;86C4E3|38      |      ;
                       SBC.W #$0010                         ;86C4E4|E91000  |      ;
                       TAY                                  ;86C4E7|A8      |      ;
 
                     - LDA.W $0D7C,Y                        ;86C4E8|B97C0D  |820D7C;
                       BIT.W #$0010                         ;86C4EB|891000  |      ;
                       BEQ +                                ;86C4EE|F009    |86C4F9;
                       AND.W #$FF0F                         ;86C4F0|290FFF  |      ;
                       ORA.W #$0020                         ;86C4F3|092000  |      ;
                       STA.W $0D7C,Y                        ;86C4F6|997C0D  |820D7C;
 
                     + LDA.W $0D7E,Y                        ;86C4F9|B97E0D  |820D7E;
                       BIT.W #$0010                         ;86C4FC|891000  |      ;
                       BEQ +                                ;86C4FF|F009    |86C50A;
                       AND.W #$FF0F                         ;86C501|290FFF  |      ;
                       ORA.W #$0020                         ;86C504|092000  |      ;
                       STA.W $0D7E,Y                        ;86C507|997E0D  |820D7E;
 
                     + LDA.W $0D80,Y                        ;86C50A|B9800D  |820D80;
                       BIT.W #$0010                         ;86C50D|891000  |      ;
                       BEQ +                                ;86C510|F009    |86C51B;
                       AND.W #$FF0F                         ;86C512|290FFF  |      ;
                       ORA.W #$0020                         ;86C515|092000  |      ;
                       STA.W $0D80,Y                        ;86C518|99800D  |820D80;
 
                     + LDA.W $0D82,Y                        ;86C51B|B9820D  |820D82;
                       BIT.W #$0010                         ;86C51E|891000  |      ;
                       BEQ +                                ;86C521|F009    |86C52C;
                       AND.W #$FF0F                         ;86C523|290FFF  |      ;
                       ORA.W #$0020                         ;86C526|092000  |      ;
                       STA.W $0D82,Y                        ;86C529|99820D  |820D82;
 
                     + LDA.W $0D84,Y                        ;86C52C|B9840D  |820D84;
                       BIT.W #$0010                         ;86C52F|891000  |      ;
                       BEQ +                                ;86C532|F009    |86C53D;
                       AND.W #$FF0F                         ;86C534|290FFF  |      ;
                       ORA.W #$0020                         ;86C537|092000  |      ;
                       STA.W $0D84,Y                        ;86C53A|99840D  |820D84;
 
                     + LDA.W $0D86,Y                        ;86C53D|B9860D  |820D86;
                       BIT.W #$0010                         ;86C540|891000  |      ;
                       BEQ +                                ;86C543|F009    |86C54E;
                       AND.W #$FF0F                         ;86C545|290FFF  |      ;
                       ORA.W #$0020                         ;86C548|092000  |      ;
                       STA.W $0D86,Y                        ;86C54B|99860D  |820D86;
 
                     + DEC.W $03FC                          ;86C54E|CEFC03  |8203FC;
                       BEQ +                                ;86C551|F008    |86C55B;
                       TYA                                  ;86C553|98      |      ;
                       CLC                                  ;86C554|18      |      ;
                       ADC.W #$0010                         ;86C555|691000  |      ;
                       TAY                                  ;86C558|A8      |      ;
                       BRA -                                ;86C559|808D    |86C4E8;
 
                     + RTL                                  ;86C55B|6B      |      ;
 
       CODE_FL_86C55C:
                       REP #$30                             ;86C55C|C230    |      ;
                       LDY.W $0362                          ;86C55E|AC6203  |820362;
                       LDA.W $0E5E,Y                        ;86C561|B95E0E  |820E5E;
                       BIT.W #$03F0                         ;86C564|89F003  |      ;
                       BEQ +                                ;86C567|F003    |86C56C;
                       JMP.W CODE_JP_86C87A                 ;86C569|4C7AC8  |86C87A;
 
 
                     + LDA.W $0E60,Y                        ;86C56C|B9600E  |820E60;
                       BIT.W #$03F0                         ;86C56F|89F003  |      ;
                       BEQ +                                ;86C572|F003    |86C577;
                       JMP.W CODE_JP_86C87A                 ;86C574|4C7AC8  |86C87A;
 
                     + LDA.W $0E62,Y                        ;86C577|B9620E  |820E62;
                       BIT.W #$03F0                         ;86C57A|89F003  |      ;
                       BEQ +                                ;86C57D|F003    |86C582;
                       JMP.W CODE_JP_86C87A                 ;86C57F|4C7AC8  |86C87A;
 
                     + LDA.W $0E64,Y                        ;86C582|B9640E  |820E64;
                       BIT.W #$03F0                         ;86C585|89F003  |      ;
                       BEQ +                                ;86C588|F003    |86C58D;
                       JMP.W CODE_JP_86C87A                 ;86C58A|4C7AC8  |86C87A;
 
                     + LDA.W $0E66,Y                        ;86C58D|B9660E  |820E66;
                       BIT.W #$03F0                         ;86C590|89F003  |      ;
                       BEQ +                                ;86C593|F003    |86C598;
                       JMP.W CODE_JP_86C87A                 ;86C595|4C7AC8  |86C87A;
 
                     + LDA.W $0E68,Y                        ;86C598|B9680E  |820E68;
                       BIT.W #$03F0                         ;86C59B|89F003  |      ;
                       BEQ +                                ;86C59E|F003    |86C5A3;
                       JMP.W CODE_JP_86C87A                 ;86C5A0|4C7AC8  |86C87A;
 
                     + LDA.W $0E4E,Y                        ;86C5A3|B94E0E  |820E4E;
                       BIT.W #$03F0                         ;86C5A6|89F003  |      ;
                       BEQ +                                ;86C5A9|F003    |86C5AE;
                       JMP.W CODE_JP_86C87A                 ;86C5AB|4C7AC8  |86C87A;
 
                     + LDA.W $0E50,Y                        ;86C5AE|B9500E  |820E50;
                       BIT.W #$03F0                         ;86C5B1|89F003  |      ;
                       BEQ +                                ;86C5B4|F003    |86C5B9;
                       JMP.W CODE_JP_86C87A                 ;86C5B6|4C7AC8  |86C87A;
 
                     + LDA.W $0E52,Y                        ;86C5B9|B9520E  |820E52;
                       BIT.W #$03F0                         ;86C5BC|89F003  |      ;
                       BEQ +                                ;86C5BF|F003    |86C5C4;
                       JMP.W CODE_JP_86C87A                 ;86C5C1|4C7AC8  |86C87A;
 
                     + LDA.W $0E54,Y                        ;86C5C4|B9540E  |820E54;
                       BIT.W #$03F0                         ;86C5C7|89F003  |      ;
                       BEQ +                                ;86C5CA|F003    |86C5CF;
                       JMP.W CODE_JP_86C87A                 ;86C5CC|4C7AC8  |86C87A;
 
                     + LDA.W $0E56,Y                        ;86C5CF|B9560E  |820E56;
                       BIT.W #$03F0                         ;86C5D2|89F003  |      ;
                       BEQ +                                ;86C5D5|F003    |86C5DA;
                       JMP.W CODE_JP_86C87A                 ;86C5D7|4C7AC8  |86C87A;
 
                     + LDA.W $0E58,Y                        ;86C5DA|B9580E  |820E58;
                       BIT.W #$03F0                         ;86C5DD|89F003  |      ;
                       BEQ +                                ;86C5E0|F003    |86C5E5;
                       JMP.W CODE_JP_86C87A                 ;86C5E2|4C7AC8  |86C87A;
 
                     + LDA.W $0E3E,Y                        ;86C5E5|B93E0E  |820E3E;
                       BIT.W #$03F0                         ;86C5E8|89F003  |      ;
                       BEQ +                                ;86C5EB|F003    |86C5F0;
                       JMP.W CODE_JP_86C87A                 ;86C5ED|4C7AC8  |86C87A;
 
                     + LDA.W $0E40,Y                        ;86C5F0|B9400E  |820E40;
                       BIT.W #$03F0                         ;86C5F3|89F003  |      ;
                       BEQ +                                ;86C5F6|F003    |86C5FB;
                       JMP.W CODE_JP_86C87A                 ;86C5F8|4C7AC8  |86C87A;
 
                     + LDA.W $0E42,Y                        ;86C5FB|B9420E  |820E42;
                       BIT.W #$03F0                         ;86C5FE|89F003  |      ;
                       BEQ +                                ;86C601|F003    |86C606;
                       JMP.W CODE_JP_86C87A                 ;86C603|4C7AC8  |86C87A;
 
                     + LDA.W $0E44,Y                        ;86C606|B9440E  |820E44;
                       BIT.W #$03F0                         ;86C609|89F003  |      ;
                       BEQ +                                ;86C60C|F003    |86C611;
                       JMP.W CODE_JP_86C87A                 ;86C60E|4C7AC8  |86C87A;
 
                     + LDA.W $0E46,Y                        ;86C611|B9460E  |820E46;
                       BIT.W #$03F0                         ;86C614|89F003  |      ;
                       BEQ +                                ;86C617|F003    |86C61C;
                       JMP.W CODE_JP_86C87A                 ;86C619|4C7AC8  |86C87A;
 
                     + LDA.W $0E48,Y                        ;86C61C|B9480E  |820E48;
                       BIT.W #$03F0                         ;86C61F|89F003  |      ;
                       BEQ +                                ;86C622|F003    |86C627;
                       JMP.W CODE_JP_86C87A                 ;86C624|4C7AC8  |86C87A;
 
                     + LDA.W $0E2E,Y                        ;86C627|B92E0E  |820E2E;
                       BIT.W #$03F0                         ;86C62A|89F003  |      ;
                       BEQ +                                ;86C62D|F003    |86C632;
                       JMP.W CODE_JP_86C87A                 ;86C62F|4C7AC8  |86C87A;
 
                     + LDA.W $0E30,Y                        ;86C632|B9300E  |820E30;
                       BIT.W #$03F0                         ;86C635|89F003  |      ;
                       BEQ +                                ;86C638|F003    |86C63D;
                       JMP.W CODE_JP_86C87A                 ;86C63A|4C7AC8  |86C87A;
 
                     + LDA.W $0E32,Y                        ;86C63D|B9320E  |820E32;
                       BIT.W #$03F0                         ;86C640|89F003  |      ;
                       BEQ +                                ;86C643|F003    |86C648;
                       JMP.W CODE_JP_86C87A                 ;86C645|4C7AC8  |86C87A;
 
                     + LDA.W $0E34,Y                        ;86C648|B9340E  |820E34;
                       BIT.W #$03F0                         ;86C64B|89F003  |      ;
                       BEQ +                                ;86C64E|F003    |86C653;
                       JMP.W CODE_JP_86C87A                 ;86C650|4C7AC8  |86C87A;
 
                     + LDA.W $0E36,Y                        ;86C653|B9360E  |820E36;
                       BIT.W #$03F0                         ;86C656|89F003  |      ;
                       BEQ +                                ;86C659|F003    |86C65E;
                       JMP.W CODE_JP_86C87A                 ;86C65B|4C7AC8  |86C87A;
 
                     + LDA.W $0E38,Y                        ;86C65E|B9380E  |820E38;
                       BIT.W #$03F0                         ;86C661|89F003  |      ;
                       BEQ +                                ;86C664|F003    |86C669;
                       JMP.W CODE_JP_86C87A                 ;86C666|4C7AC8  |86C87A;
 
                     + LDA.W $0E1E,Y                        ;86C669|B91E0E  |820E1E;
                       BIT.W #$03F0                         ;86C66C|89F003  |      ;
                       BEQ +                                ;86C66F|F003    |86C674;
                       JMP.W CODE_JP_86C87A                 ;86C671|4C7AC8  |86C87A;
 
                     + LDA.W $0E20,Y                        ;86C674|B9200E  |820E20;
                       BIT.W #$03F0                         ;86C677|89F003  |      ;
                       BEQ +                                ;86C67A|F003    |86C67F;
                       JMP.W CODE_JP_86C87A                 ;86C67C|4C7AC8  |86C87A;
 
                     + LDA.W $0E22,Y                        ;86C67F|B9220E  |820E22;
                       BIT.W #$03F0                         ;86C682|89F003  |      ;
                       BEQ +                                ;86C685|F003    |86C68A;
                       JMP.W CODE_JP_86C87A                 ;86C687|4C7AC8  |86C87A;
 
                     + LDA.W $0E24,Y                        ;86C68A|B9240E  |820E24;
                       BIT.W #$03F0                         ;86C68D|89F003  |      ;
                       BEQ +                                ;86C690|F003    |86C695;
                       JMP.W CODE_JP_86C87A                 ;86C692|4C7AC8  |86C87A;
 
                     + LDA.W $0E26,Y                        ;86C695|B9260E  |820E26;
                       BIT.W #$03F0                         ;86C698|89F003  |      ;
                       BEQ +                                ;86C69B|F003    |86C6A0;
                       JMP.W CODE_JP_86C87A                 ;86C69D|4C7AC8  |86C87A;
 
                     + LDA.W $0E28,Y                        ;86C6A0|B9280E  |820E28;
                       BIT.W #$03F0                         ;86C6A3|89F003  |      ;
                       BEQ +                                ;86C6A6|F003    |86C6AB;
                       JMP.W CODE_JP_86C87A                 ;86C6A8|4C7AC8  |86C87A;
 
                     + LDA.W $0E0E,Y                        ;86C6AB|B90E0E  |820E0E;
                       BIT.W #$03F0                         ;86C6AE|89F003  |      ;
                       BEQ +                                ;86C6B1|F003    |86C6B6;
                       JMP.W CODE_JP_86C87A                 ;86C6B3|4C7AC8  |86C87A;
 
                     + LDA.W $0E10,Y                        ;86C6B6|B9100E  |820E10;
                       BIT.W #$03F0                         ;86C6B9|89F003  |      ;
                       BEQ +                                ;86C6BC|F003    |86C6C1;
                       JMP.W CODE_JP_86C87A                 ;86C6BE|4C7AC8  |86C87A;
 
                     + LDA.W $0E12,Y                        ;86C6C1|B9120E  |820E12;
                       BIT.W #$03F0                         ;86C6C4|89F003  |      ;
                       BEQ +                                ;86C6C7|F003    |86C6CC;
                       JMP.W CODE_JP_86C87A                 ;86C6C9|4C7AC8  |86C87A;
 
                     + LDA.W $0E14,Y                        ;86C6CC|B9140E  |820E14;
                       BIT.W #$03F0                         ;86C6CF|89F003  |      ;
                       BEQ +                                ;86C6D2|F003    |86C6D7;
                       JMP.W CODE_JP_86C87A                 ;86C6D4|4C7AC8  |86C87A;
 
                     + LDA.W $0E16,Y                        ;86C6D7|B9160E  |820E16;
                       BIT.W #$03F0                         ;86C6DA|89F003  |      ;
                       BEQ +                                ;86C6DD|F003    |86C6E2;
                       JMP.W CODE_JP_86C87A                 ;86C6DF|4C7AC8  |86C87A;
 
                     + LDA.W $0E18,Y                        ;86C6E2|B9180E  |820E18;
                       BIT.W #$03F0                         ;86C6E5|89F003  |      ;
                       BEQ +                                ;86C6E8|F003    |86C6ED;
                       JMP.W CODE_JP_86C87A                 ;86C6EA|4C7AC8  |86C87A;
 
                     + LDA.W $0DFE,Y                        ;86C6ED|B9FE0D  |820DFE;
                       BIT.W #$03F0                         ;86C6F0|89F003  |      ;
                       BEQ +                                ;86C6F3|F003    |86C6F8;
                       JMP.W CODE_JP_86C87A                 ;86C6F5|4C7AC8  |86C87A;
 
                     + LDA.W $0E00,Y                        ;86C6F8|B9000E  |820E00;
                       BIT.W #$03F0                         ;86C6FB|89F003  |      ;
                       BEQ +                                ;86C6FE|F003    |86C703;
                       JMP.W CODE_JP_86C87A                 ;86C700|4C7AC8  |86C87A;
 
                     + LDA.W $0E02,Y                        ;86C703|B9020E  |820E02;
                       BIT.W #$03F0                         ;86C706|89F003  |      ;
                       BEQ +                                ;86C709|F003    |86C70E;
                       JMP.W CODE_JP_86C87A                 ;86C70B|4C7AC8  |86C87A;
 
                     + LDA.W $0E04,Y                        ;86C70E|B9040E  |820E04;
                       BIT.W #$03F0                         ;86C711|89F003  |      ;
                       BEQ +                                ;86C714|F003    |86C719;
                       JMP.W CODE_JP_86C87A                 ;86C716|4C7AC8  |86C87A;
 
                     + LDA.W $0E06,Y                        ;86C719|B9060E  |820E06;
                       BIT.W #$03F0                         ;86C71C|89F003  |      ;
                       BEQ +                                ;86C71F|F003    |86C724;
                       JMP.W CODE_JP_86C87A                 ;86C721|4C7AC8  |86C87A;
 
                     + LDA.W $0E08,Y                        ;86C724|B9080E  |820E08;
                       BIT.W #$03F0                         ;86C727|89F003  |      ;
                       BEQ +                                ;86C72A|F003    |86C72F;
                       JMP.W CODE_JP_86C87A                 ;86C72C|4C7AC8  |86C87A;
 
                     + LDA.W $0DEE,Y                        ;86C72F|B9EE0D  |820DEE;
                       BIT.W #$03F0                         ;86C732|89F003  |      ;
                       BEQ +                                ;86C735|F003    |86C73A;
                       JMP.W CODE_JP_86C87A                 ;86C737|4C7AC8  |86C87A;
 
                     + LDA.W $0DF0,Y                        ;86C73A|B9F00D  |820DF0;
                       BIT.W #$03F0                         ;86C73D|89F003  |      ;
                       BEQ +                                ;86C740|F003    |86C745;
                       JMP.W CODE_JP_86C87A                 ;86C742|4C7AC8  |86C87A;
 
                     + LDA.W $0DF2,Y                        ;86C745|B9F20D  |820DF2;
                       BIT.W #$03F0                         ;86C748|89F003  |      ;
                       BEQ +                                ;86C74B|F003    |86C750;
                       JMP.W CODE_JP_86C87A                 ;86C74D|4C7AC8  |86C87A;
 
                     + LDA.W $0DF4,Y                        ;86C750|B9F40D  |820DF4;
                       BIT.W #$03F0                         ;86C753|89F003  |      ;
                       BEQ +                                ;86C756|F003    |86C75B;
                       JMP.W CODE_JP_86C87A                 ;86C758|4C7AC8  |86C87A;
 
                     + LDA.W $0DF6,Y                        ;86C75B|B9F60D  |820DF6;
                       BIT.W #$03F0                         ;86C75E|89F003  |      ;
                       BEQ +                                ;86C761|F003    |86C766;
                       JMP.W CODE_JP_86C87A                 ;86C763|4C7AC8  |86C87A;
 
                     + LDA.W $0DF8,Y                        ;86C766|B9F80D  |820DF8;
                       BIT.W #$03F0                         ;86C769|89F003  |      ;
                       BEQ +                                ;86C76C|F003    |86C771;
                       JMP.W CODE_JP_86C87A                 ;86C76E|4C7AC8  |86C87A;
 
                     + LDA.W $0DDE,Y                        ;86C771|B9DE0D  |820DDE;
                       BIT.W #$03F0                         ;86C774|89F003  |      ;
                       BEQ +                                ;86C777|F003    |86C77C;
                       JMP.W CODE_JP_86C87A                 ;86C779|4C7AC8  |86C87A;
 
                     + LDA.W $0DE0,Y                        ;86C77C|B9E00D  |820DE0;
                       BIT.W #$03F0                         ;86C77F|89F003  |      ;
                       BEQ +                                ;86C782|F003    |86C787;
                       JMP.W CODE_JP_86C87A                 ;86C784|4C7AC8  |86C87A;
 
                     + LDA.W $0DE2,Y                        ;86C787|B9E20D  |820DE2;
                       BIT.W #$03F0                         ;86C78A|89F003  |      ;
                       BEQ +                                ;86C78D|F003    |86C792;
                       JMP.W CODE_JP_86C87A                 ;86C78F|4C7AC8  |86C87A;
 
                     + LDA.W $0DE4,Y                        ;86C792|B9E40D  |820DE4;
                       BIT.W #$03F0                         ;86C795|89F003  |      ;
                       BEQ +                                ;86C798|F003    |86C79D;
                       JMP.W CODE_JP_86C87A                 ;86C79A|4C7AC8  |86C87A;
 
                     + LDA.W $0DE6,Y                        ;86C79D|B9E60D  |820DE6;
                       BIT.W #$03F0                         ;86C7A0|89F003  |      ;
                       BEQ +                                ;86C7A3|F003    |86C7A8;
                       JMP.W CODE_JP_86C87A                 ;86C7A5|4C7AC8  |86C87A;
 
                     + LDA.W $0DE8,Y                        ;86C7A8|B9E80D  |820DE8;
                       BIT.W #$03F0                         ;86C7AB|89F003  |      ;
                       BEQ +                                ;86C7AE|F003    |86C7B3;
                       JMP.W CODE_JP_86C87A                 ;86C7B0|4C7AC8  |86C87A;
 
                     + LDA.W $0DCE,Y                        ;86C7B3|B9CE0D  |820DCE;
                       BIT.W #$03F0                         ;86C7B6|89F003  |      ;
                       BEQ +                                ;86C7B9|F003    |86C7BE;
                       JMP.W CODE_JP_86C87A                 ;86C7BB|4C7AC8  |86C87A;
 
                     + LDA.W $0DD0,Y                        ;86C7BE|B9D00D  |820DD0;
                       BIT.W #$03F0                         ;86C7C1|89F003  |      ;
                       BEQ +                                ;86C7C4|F003    |86C7C9;
                       JMP.W CODE_JP_86C87A                 ;86C7C6|4C7AC8  |86C87A;
 
                     + LDA.W $0DD2,Y                        ;86C7C9|B9D20D  |820DD2;
                       BIT.W #$03F0                         ;86C7CC|89F003  |      ;
                       BEQ +                                ;86C7CF|F003    |86C7D4;
                       JMP.W CODE_JP_86C87A                 ;86C7D1|4C7AC8  |86C87A;
 
                     + LDA.W $0DD4,Y                        ;86C7D4|B9D40D  |820DD4;
                       BIT.W #$03F0                         ;86C7D7|89F003  |      ;
                       BEQ +                                ;86C7DA|F003    |86C7DF;
                       JMP.W CODE_JP_86C87A                 ;86C7DC|4C7AC8  |86C87A;
 
                     + LDA.W $0DD6,Y                        ;86C7DF|B9D60D  |820DD6;
                       BIT.W #$03F0                         ;86C7E2|89F003  |      ;
                       BEQ +                                ;86C7E5|F003    |86C7EA;
                       JMP.W CODE_JP_86C87A                 ;86C7E7|4C7AC8  |86C87A;
 
                     + LDA.W $0DD8,Y                        ;86C7EA|B9D80D  |820DD8;
                       BIT.W #$03F0                         ;86C7ED|89F003  |      ;
                       BEQ +                                ;86C7F0|F003    |86C7F5;
                       JMP.W CODE_JP_86C87A                 ;86C7F2|4C7AC8  |86C87A;
 
                     + LDA.W $0DBE,Y                        ;86C7F5|B9BE0D  |820DBE;
                       BIT.W #$03F0                         ;86C7F8|89F003  |      ;
                       BEQ +                                ;86C7FB|F003    |86C800;
                       JMP.W CODE_JP_86C87A                 ;86C7FD|4C7AC8  |86C87A;
 
                     + LDA.W $0DC0,Y                        ;86C800|B9C00D  |820DC0;
                       BIT.W #$03F0                         ;86C803|89F003  |      ;
                       BEQ +                                ;86C806|F003    |86C80B;
                       JMP.W CODE_JP_86C87A                 ;86C808|4C7AC8  |86C87A;
 
                     + LDA.W $0DC2,Y                        ;86C80B|B9C20D  |820DC2;
                       BIT.W #$03F0                         ;86C80E|89F003  |      ;
                       BEQ +                                ;86C811|F003    |86C816;
                       JMP.W CODE_JP_86C87A                 ;86C813|4C7AC8  |86C87A;
 
                     + LDA.W $0DC4,Y                        ;86C816|B9C40D  |820DC4;
                       BIT.W #$03F0                         ;86C819|89F003  |      ;
                       BEQ +                                ;86C81C|F003    |86C821;
                       JMP.W CODE_JP_86C87A                 ;86C81E|4C7AC8  |86C87A;
 
                     + LDA.W $0DC6,Y                        ;86C821|B9C60D  |820DC6;
                       BIT.W #$03F0                         ;86C824|89F003  |      ;
                       BEQ +                                ;86C827|F003    |86C82C;
                       JMP.W CODE_JP_86C87A                 ;86C829|4C7AC8  |86C87A;
 
                     + LDA.W $0DC8,Y                        ;86C82C|B9C80D  |820DC8;
                       BIT.W #$03F0                         ;86C82F|89F003  |      ;
                       BEQ +                                ;86C832|F003    |86C837;
                       JMP.W CODE_JP_86C87A                 ;86C834|4C7AC8  |86C87A;
 
                     + LDA.W $0DAE,Y                        ;86C837|B9AE0D  |820DAE;
                       BIT.W #$03F0                         ;86C83A|89F003  |      ;
                       BEQ +                                ;86C83D|F003    |86C842;
                       JMP.W CODE_JP_86C87A                 ;86C83F|4C7AC8  |86C87A;
 
                     + LDA.W $0DB0,Y                        ;86C842|B9B00D  |820DB0;
                       BIT.W #$03F0                         ;86C845|89F003  |      ;
                       BEQ +                                ;86C848|F003    |86C84D;
                       JMP.W CODE_JP_86C87A                 ;86C84A|4C7AC8  |86C87A;
 
 
                     + LDA.W $0DB2,Y                        ;86C84D|B9B20D  |820DB2;
                       BIT.W #$03F0                         ;86C850|89F003  |      ;
                       BEQ +                                ;86C853|F003    |86C858;
                       JMP.W CODE_JP_86C87A                 ;86C855|4C7AC8  |86C87A;
 
 
                     + LDA.W $0DB4,Y                        ;86C858|B9B40D  |820DB4;
                       BIT.W #$03F0                         ;86C85B|89F003  |      ;
                       BEQ +                                ;86C85E|F003    |86C863;
                       JMP.W CODE_JP_86C87A                 ;86C860|4C7AC8  |86C87A;
 
 
                     + LDA.W $0DB6,Y                        ;86C863|B9B60D  |820DB6;
                       BIT.W #$03F0                         ;86C866|89F003  |      ;
                       BEQ +                                ;86C869|F003    |86C86E;
                       JMP.W CODE_JP_86C87A                 ;86C86B|4C7AC8  |86C87A;
 
 
                     + LDA.W $0DB8,Y                        ;86C86E|B9B80D  |820DB8;
                       BIT.W #$03F0                         ;86C871|89F003  |      ;
                       BEQ +                                ;86C874|F003    |86C879;
                       JMP.W CODE_JP_86C87A                 ;86C876|4C7AC8  |86C87A;
 
 
                     + RTL                                  ;86C879|6B      |      ;
 
       CODE_JP_86C87A:
                       STZ.W $04D2,X                        ;86C87A|9ED204  |8204D2;
                       RTL                                  ;86C87D|6B      |      ;
 
       CODE_FL_86C87E:
                       REP #$30                             ;86C87E|C230    |      ;
                       BNE +                                ;86C880|D00C    |86C88E;
                       LDA.W #$0F7C                         ;86C882|A97C0F  |      ;
                       STA.B $2A                            ;86C885|852A    |00002A;
                       LDA.W #$157C                         ;86C887|A97C15  |      ;
                       STA.B $2D                            ;86C88A|852D    |00002D;
                       BRA ++                               ;86C88C|800A    |86C898;
 
                     + LDA.W #$157C                         ;86C88E|A97C15  |      ;
                       STA.B $2A                            ;86C891|852A    |00002A;
                       LDA.W #$0F7C                         ;86C893|A97C0F  |      ;
                       STA.B $2D                            ;86C896|852D    |00002D;
 
                    ++ LDA.W #$000D                         ;86C898|A90D00  |      ;
                       STA.W $03FC                          ;86C89B|8DFC03  |8203FC;
 
       CODE_JP_86C89E:
                       LDA.B ($2A),Y                        ;86C89E|B12A    |00002A;
                       STA.B ($2D),Y                        ;86C8A0|912D    |00002D;
                       LDA.W #$0000                         ;86C8A2|A90000  |      ;
                       STA.B ($2A),Y                        ;86C8A5|912A    |00002A;
                       LDA.W $0D7C,Y                        ;86C8A7|B97C0D  |820D7C;
                       CMP.W #$00FF                         ;86C8AA|C9FF00  |      ;
                       BEQ +                                ;86C8AD|F005    |86C8B4;
                       BIT.W #$0080                         ;86C8AF|898000  |      ;
                       BNE ++                               ;86C8B2|D010    |86C8C4;
 
                     + LDA.W Board,Y                        ;86C8B4|B97C0F  |820F7C;
                       CMP.W #$00FF                         ;86C8B7|C9FF00  |      ;
                       BEQ CODE_JP_86C8F1                   ;86C8BA|F035    |86C8F1;
                       BIT.W #$0100                         ;86C8BC|890001  |      ;
                       BNE CODE_JP_86C8F1                   ;86C8BF|D030    |86C8F1;
                       JMP.W CODE_JP_86C8E2                 ;86C8C1|4CE2C8  |86C8E2;
 
                    ++ LDA.W Board,Y                        ;86C8C4|B97C0F  |820F7C;
                       BEQ CODE_JP_86C8E2                   ;86C8C7|F019    |86C8E2;
                       BIT.W #$0C00                         ;86C8C9|89000C  |      ;
                       BEQ CODE_JP_86C8F1                   ;86C8CC|F023    |86C8F1;
                       BNE CODE_JP_86C8E2                   ;86C8CE|D012    |86C8E2;
                       BIT.W #$0100                         ;86C8D0|890001  |      ;
                       BNE CODE_JP_86C8F1                   ;86C8D3|D01C    |86C8F1;
 
                     - LDA.W Board,Y                        ;86C8D5|B97C0F  |820F7C;
                       AND.W #$F3FF                         ;86C8D8|29FFF3  |      ;
                       JSL.L CODE_FL_8585C0                 ;86C8DB|22C08585|8585C0;
                       JMP.W CODE_JP_86C8F1                 ;86C8DF|4CF1C8  |86C8F1;
 
 
       CODE_JP_86C8E2:
                       LDA.W $0D7C,Y                        ;86C8E2|B97C0D  |820D7C;
                       BIT.W #$0100                         ;86C8E5|890001  |      ;
                       BNE -                                ;86C8E8|D0EB    |86C8D5;
                       LDA.W Board,Y                        ;86C8EA|B97C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86C8ED|221D8585|85851D;
 
       CODE_JP_86C8F1:
                       INY                                  ;86C8F1|C8      |      ;
                       INY                                  ;86C8F2|C8      |      ;
                       LDA.B ($2A),Y                        ;86C8F3|B12A    |00002A;
                       STA.B ($2D),Y                        ;86C8F5|912D    |00002D;
                       LDA.W #$0000                         ;86C8F7|A90000  |      ;
                       STA.B ($2A),Y                        ;86C8FA|912A    |00002A;
                       LDA.W $0D7C,Y                        ;86C8FC|B97C0D  |820D7C;
                       CMP.W #$00FF                         ;86C8FF|C9FF00  |      ;
                       BEQ +                                ;86C902|F005    |86C909;
                       BIT.W #$0080                         ;86C904|898000  |      ;
                       BNE ++                               ;86C907|D010    |86C919;
 
                     + LDA.W Board,Y                        ;86C909|B97C0F  |820F7C;
                       CMP.W #$00FF                         ;86C90C|C9FF00  |      ;
                       BEQ CODE_JP_86C946                   ;86C90F|F035    |86C946;
                       BIT.W #$0100                         ;86C911|890001  |      ;
                       BNE CODE_JP_86C946                   ;86C914|D030    |86C946;
                       JMP.W CODE_JP_86C937                 ;86C916|4C37C9  |86C937;
 
                    ++ LDA.W Board,Y                        ;86C919|B97C0F  |820F7C;
                       BEQ CODE_JP_86C937                   ;86C91C|F019    |86C937;
                       BIT.W #$0C00                         ;86C91E|89000C  |      ;
                       BEQ CODE_JP_86C946                   ;86C921|F023    |86C946;
                       BNE CODE_JP_86C937                   ;86C923|D012    |86C937;
                       BIT.W #$0100                         ;86C925|890001  |      ;
                       BNE CODE_JP_86C946                   ;86C928|D01C    |86C946;
 
                     - LDA.W Board,Y                        ;86C92A|B97C0F  |820F7C;
                       AND.W #$F3FF                         ;86C92D|29FFF3  |      ;
                       JSL.L CODE_FL_8585C0                 ;86C930|22C08585|8585C0;
                       JMP.W CODE_JP_86C946                 ;86C934|4C46C9  |86C946;
 
 
       CODE_JP_86C937:
                       LDA.W $0D7C,Y                        ;86C937|B97C0D  |820D7C;
                       BIT.W #$0100                         ;86C93A|890001  |      ;
                       BNE -                                ;86C93D|D0EB    |86C92A;
                       LDA.W Board,Y                        ;86C93F|B97C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86C942|221D8585|85851D;
 
       CODE_JP_86C946:
                       INY                                  ;86C946|C8      |      ;
                       INY                                  ;86C947|C8      |      ;
                       LDA.B ($2A),Y                        ;86C948|B12A    |00002A;
                       STA.B ($2D),Y                        ;86C94A|912D    |00002D;
                       LDA.W #$0000                         ;86C94C|A90000  |      ;
                       STA.B ($2A),Y                        ;86C94F|912A    |00002A;
                       LDA.W $0D7C,Y                        ;86C951|B97C0D  |820D7C;
                       CMP.W #$00FF                         ;86C954|C9FF00  |      ;
                       BEQ +                                ;86C957|F005    |86C95E;
                       BIT.W #$0080                         ;86C959|898000  |      ;
                       BNE ++                               ;86C95C|D010    |86C96E;
 
                     + LDA.W Board,Y                        ;86C95E|B97C0F  |820F7C;
                       CMP.W #$00FF                         ;86C961|C9FF00  |      ;
                       BEQ CODE_JP_86C99B                   ;86C964|F035    |86C99B;
                       BIT.W #$0100                         ;86C966|890001  |      ;
                       BNE CODE_JP_86C99B                   ;86C969|D030    |86C99B;
                       JMP.W CODE_JP_86C98C                 ;86C96B|4C8CC9  |86C98C;
 
                    ++ LDA.W Board,Y                        ;86C96E|B97C0F  |820F7C;
                       BEQ CODE_JP_86C98C                   ;86C971|F019    |86C98C;
                       BIT.W #$0C00                         ;86C973|89000C  |      ;
                       BEQ CODE_JP_86C99B                   ;86C976|F023    |86C99B;
                       BNE CODE_JP_86C98C                   ;86C978|D012    |86C98C;
                       BIT.W #$0100                         ;86C97A|890001  |      ;
                       BNE CODE_JP_86C99B                   ;86C97D|D01C    |86C99B;
 
                     - LDA.W Board,Y                        ;86C97F|B97C0F  |820F7C;
                       AND.W #$F3FF                         ;86C982|29FFF3  |      ;
                       JSL.L CODE_FL_8585C0                 ;86C985|22C08585|8585C0;
                       JMP.W CODE_JP_86C99B                 ;86C989|4C9BC9  |86C99B;
 
 
       CODE_JP_86C98C:
                       LDA.W $0D7C,Y                        ;86C98C|B97C0D  |820D7C;
                       BIT.W #$0100                         ;86C98F|890001  |      ;
                       BNE -                                ;86C992|D0EB    |86C97F;
                       LDA.W Board,Y                        ;86C994|B97C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86C997|221D8585|85851D;
 
       CODE_JP_86C99B:
                       INY                                  ;86C99B|C8      |      ;
                       INY                                  ;86C99C|C8      |      ;
                       LDA.B ($2A),Y                        ;86C99D|B12A    |00002A;
                       STA.B ($2D),Y                        ;86C99F|912D    |00002D;
                       LDA.W #$0000                         ;86C9A1|A90000  |      ;
                       STA.B ($2A),Y                        ;86C9A4|912A    |00002A;
                       LDA.W $0D7C,Y                        ;86C9A6|B97C0D  |820D7C;
                       CMP.W #$00FF                         ;86C9A9|C9FF00  |      ;
                       BEQ +                                ;86C9AC|F005    |86C9B3;
                       BIT.W #$0080                         ;86C9AE|898000  |      ;
                       BNE ++                               ;86C9B1|D010    |86C9C3;
 
                     + LDA.W Board,Y                        ;86C9B3|B97C0F  |820F7C;
                       CMP.W #$00FF                         ;86C9B6|C9FF00  |      ;
                       BEQ CODE_JP_86C9F0                   ;86C9B9|F035    |86C9F0;
                       BIT.W #$0100                         ;86C9BB|890001  |      ;
                       BNE CODE_JP_86C9F0                   ;86C9BE|D030    |86C9F0;
                       JMP.W CODE_JP_86C9E1                 ;86C9C0|4CE1C9  |86C9E1;
 
                    ++ LDA.W Board,Y                        ;86C9C3|B97C0F  |000F7C;
                       BEQ CODE_JP_86C9E1                   ;86C9C6|F019    |86C9E1;
                       BIT.W #$0C00                         ;86C9C8|89000C  |      ;
                       BEQ CODE_JP_86C9F0                   ;86C9CB|F023    |86C9F0;
                       BNE CODE_JP_86C9E1                   ;86C9CD|D012    |86C9E1;
                       BIT.W #$0100                         ;86C9CF|890001  |      ;
                       BNE CODE_JP_86C9F0                   ;86C9D2|D01C    |86C9F0;
 
                     - LDA.W Board,Y                        ;86C9D4|B97C0F  |000F7C;
                       AND.W #$F3FF                         ;86C9D7|29FFF3  |      ;
                       JSL.L CODE_FL_8585C0                 ;86C9DA|22C08585|8585C0;
                       JMP.W CODE_JP_86C9F0                 ;86C9DE|4CF0C9  |86C9F0;
 
 
       CODE_JP_86C9E1:
                       LDA.W $0D7C,Y                        ;86C9E1|B97C0D  |820D7C;
                       BIT.W #$0100                         ;86C9E4|890001  |      ;
                       BNE -                                ;86C9E7|D0EB    |86C9D4;
                       LDA.W Board,Y                        ;86C9E9|B97C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86C9EC|221D8585|85851D;
 
       CODE_JP_86C9F0:
                       INY                                  ;86C9F0|C8      |      ;
                       INY                                  ;86C9F1|C8      |      ;
                       LDA.B ($2A),Y                        ;86C9F2|B12A    |00002A;
                       STA.B ($2D),Y                        ;86C9F4|912D    |00002D;
                       LDA.W #$0000                         ;86C9F6|A90000  |      ;
                       STA.B ($2A),Y                        ;86C9F9|912A    |00002A;
                       LDA.W $0D7C,Y                        ;86C9FB|B97C0D  |820D7C;
                       CMP.W #$00FF                         ;86C9FE|C9FF00  |      ;
                       BEQ +                                ;86CA01|F005    |86CA08;
                       BIT.W #$0080                         ;86CA03|898000  |      ;
                       BNE ++                               ;86CA06|D010    |86CA18;
 
                     + LDA.W Board,Y                        ;86CA08|B97C0F  |820F7C;
                       CMP.W #$00FF                         ;86CA0B|C9FF00  |      ;
                       BEQ CODE_JP_86CA45                   ;86CA0E|F035    |86CA45;
                       BIT.W #$0100                         ;86CA10|890001  |      ;
                       BNE CODE_JP_86CA45                   ;86CA13|D030    |86CA45;
                       JMP.W CODE_JP_86CA36                 ;86CA15|4C36CA  |86CA36;
 
                    ++ LDA.W Board,Y                        ;86CA18|B97C0F  |000F7C;
                       BEQ CODE_JP_86CA36                   ;86CA1B|F019    |86CA36;
                       BIT.W #$0C00                         ;86CA1D|89000C  |      ;
                       BEQ CODE_JP_86CA45                   ;86CA20|F023    |86CA45;
                       BNE CODE_JP_86CA36                   ;86CA22|D012    |86CA36;
                       BIT.W #$0100                         ;86CA24|890001  |      ;
                       BNE CODE_JP_86CA45                   ;86CA27|D01C    |86CA45;
 
                     - LDA.W Board,Y                        ;86CA29|B97C0F  |000F7C;
                       AND.W #$F3FF                         ;86CA2C|29FFF3  |      ;
                       JSL.L CODE_FL_8585C0                 ;86CA2F|22C08585|8585C0;
                       JMP.W CODE_JP_86CA45                 ;86CA33|4C45CA  |86CA45;
 
 
       CODE_JP_86CA36:
                       LDA.W $0D7C,Y                        ;86CA36|B97C0D  |820D7C;
                       BIT.W #$0100                         ;86CA39|890001  |      ;
                       BNE -                                ;86CA3C|D0EB    |86CA29;
                       LDA.W Board,Y                        ;86CA3E|B97C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86CA41|221D8585|85851D;
 
       CODE_JP_86CA45:
                       INY                                  ;86CA45|C8      |      ;
                       INY                                  ;86CA46|C8      |      ;
                       LDA.B ($2A),Y                        ;86CA47|B12A    |00002A;
                       STA.B ($2D),Y                        ;86CA49|912D    |00002D;
                       LDA.W #$0000                         ;86CA4B|A90000  |      ;
                       STA.B ($2A),Y                        ;86CA4E|912A    |00002A;
                       LDA.W $0D7C,Y                        ;86CA50|B97C0D  |820D7C;
                       CMP.W #$00FF                         ;86CA53|C9FF00  |      ;
                       BEQ +                                ;86CA56|F005    |86CA5D;
                       BIT.W #$0080                         ;86CA58|898000  |      ;
                       BNE ++                               ;86CA5B|D010    |86CA6D;
 
                     + LDA.W Board,Y                        ;86CA5D|B97C0F  |820F7C;
                       CMP.W #$00FF                         ;86CA60|C9FF00  |      ;
                       BEQ CODE_JP_86CA9A                   ;86CA63|F035    |86CA9A;
                       BIT.W #$0100                         ;86CA65|890001  |      ;
                       BNE CODE_JP_86CA9A                   ;86CA68|D030    |86CA9A;
                       JMP.W CODE_JP_86CA8B                 ;86CA6A|4C8BCA  |86CA8B;
 
                    ++ LDA.W Board,Y                        ;86CA6D|B97C0F  |820F7C;
                       BEQ CODE_JP_86CA8B                   ;86CA70|F019    |86CA8B;
                       BIT.W #$0C00                         ;86CA72|89000C  |      ;
                       BEQ CODE_JP_86CA9A                   ;86CA75|F023    |86CA9A;
                       BNE CODE_JP_86CA8B                   ;86CA77|D012    |86CA8B;
                       BIT.W #$0100                         ;86CA79|890001  |      ;
                       BNE CODE_JP_86CA9A                   ;86CA7C|D01C    |86CA9A;
 
                     - LDA.W Board,Y                        ;86CA7E|B97C0F  |820F7C;
                       AND.W #$F3FF                         ;86CA81|29FFF3  |      ;
                       JSL.L CODE_FL_8585C0                 ;86CA84|22C08585|8585C0;
                       JMP.W CODE_JP_86CA9A                 ;86CA88|4C9ACA  |86CA9A;
 
 
       CODE_JP_86CA8B:
                       LDA.W $0D7C,Y                        ;86CA8B|B97C0D  |820D7C;
                       BIT.W #$0100                         ;86CA8E|890001  |      ;
                       BNE -                                ;86CA91|D0EB    |86CA7E;
                       LDA.W Board,Y                        ;86CA93|B97C0F  |820F7C;
                       JSL.L CODE_FL_85851D                 ;86CA96|221D8585|85851D;
 
       CODE_JP_86CA9A:
                       DEC.W $03FC                          ;86CA9A|CEFC03  |8203FC;
                       BEQ +                                ;86CA9D|F009    |86CAA8;
                       TYA                                  ;86CA9F|98      |      ;
                       CLC                                  ;86CAA0|18      |      ;
                       ADC.W #$0006                         ;86CAA1|690600  |      ;
                       TAY                                  ;86CAA4|A8      |      ;
                       JMP.W CODE_JP_86C89E                 ;86CAA5|4C9EC8  |86C89E;
 
                     + RTL                                  ;86CAA8|6B      |      ;
 
       CODE_FL_86CAA9:
                       PHB                                  ;86CAA9|8B      |      ;
                       PHK                                  ;86CAAA|4B      |      ;
                       PLB                                  ;86CAAB|AB      |      ;
                       LDA.W #$0042                         ;86CAAC|A94200  |      ;
                       STA.W $0394                          ;86CAAF|8D9403  |860394;
                       STA.W $0396                          ;86CAB2|8D9603  |860396;
                       LDA.L $7E52CA                        ;86CAB5|AFCA527E|7E52CA;
                       ASL A                                ;86CAB9|0A      |      ;
                       TAX                                  ;86CABA|AA      |      ;
                       JSR.W (PTR16_86CAC0,X)               ;86CABB|FCC0CA  |86CAC0;
                       PLB                                  ;86CABE|AB      |      ;
                       RTL                                  ;86CABF|6B      |      ;
         PTR16_86CAC0:
                       dw CODE_86CAC6                       ;86CAC0|        |86CAC6;
                       dw CODE_86CACD                       ;86CAC2|        |86CACD;
                       dw CODE_86CAD4                       ;86CAC4|        |86CAD4;
 
          CODE_86CAC6:
                       JSR.W CODE_FN_86CADB                 ;86CAC6|20DBCA  |86CADB;
                       JSR.W CODE_FN_86CB26                 ;86CAC9|2026CB  |86CB26;
                       RTS                                  ;86CACC|60      |      ;
 
          CODE_86CACD:
                       JSR.W CODE_FN_86CB79                 ;86CACD|2079CB  |86CB79;
                       JSR.W CODE_FN_86CBCC                 ;86CAD0|20CCCB  |86CBCC;
                       RTS                                  ;86CAD3|60      |      ;
 
          CODE_86CAD4:
                       JSR.W CODE_FN_86CC1F                 ;86CAD4|201FCC  |86CC1F;
                       JSR.W CODE_FN_86CC72                 ;86CAD7|2072CC  |86CC72;
                       RTS                                  ;86CADA|60      |      ;
 
       CODE_FN_86CADB:
                       LDY.W $0394                          ;86CADB|AC9403  |860394;
                       LDA.W $0F8C,Y                        ;86CADE|B98C0F  |860F8C;
                       BNE +                                ;86CAE1|D005    |86CAE8;
                       LDA.W $0F8E,Y                        ;86CAE3|B98E0F  |860F8E;
                       BEQ ++                               ;86CAE6|F005    |86CAED;
 
                     + LDA.W #$0001                         ;86CAE8|A90100  |      ;
                       BRA +                                ;86CAEB|8006    |86CAF3;
 
                    ++ LDA.L $7E5294                        ;86CAED|AF94527E|7E5294;
                       BNE ++                               ;86CAF1|D004    |86CAF7;
 
                     + STA.L $7E52AC                        ;86CAF3|8FAC527E|7E52AC;
 
                    ++ LDA.W Board,Y                        ;86CAF7|B97C0F  |860F7C;
                       BEQ +                                ;86CAFA|F018    |86CB14;
                       LDA.W $0D7C,Y                        ;86CAFC|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CAFF|894000  |      ;
                       BNE +                                ;86CB02|D010    |86CB14;
                       LDA.W #$0001                         ;86CB04|A90100  |      ;
                       STA.L $7E5294                        ;86CB07|8F94527E|7E5294;
                       STA.L $7E52AC                        ;86CB0B|8FAC527E|7E52AC;
                       JSL.L CODE_FL_86B797                 ;86CB0F|2297B786|86B797;
                       RTS                                  ;86CB13|60      |      ;
 
                     + LDA.L $7E5294                        ;86CB14|AF94527E|7E5294;
                       BEQ +                                ;86CB18|F00B    |86CB25;
                       LDA.W #$0000                         ;86CB1A|A90000  |      ;
                       STA.L $7E5294                        ;86CB1D|8F94527E|7E5294;
                       JSL.L CODE_FL_86BA44                 ;86CB21|2244BA86|86BA44;
 
                     + RTS                                  ;86CB25|60      |      ;
 
       CODE_FN_86CB26:
                       LDA.W $0396                          ;86CB26|AD9603  |860396;
                       CLC                                  ;86CB29|18      |      ;
                       ADC.W #$0002                         ;86CB2A|690200  |      ;
                       STA.W $0394                          ;86CB2D|8D9403  |860394;
                       TAY                                  ;86CB30|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CB31|B98C0F  |860F8C;
                       BNE +                                ;86CB34|D005    |86CB3B;
                       LDA.W $0F8E,Y                        ;86CB36|B98E0F  |860F8E;
                       BEQ ++                               ;86CB39|F005    |86CB40;
 
                     + LDA.W #$0001                         ;86CB3B|A90100  |      ;
                       BRA +                                ;86CB3E|8006    |86CB46;
 
                    ++ LDA.L $7E5298                        ;86CB40|AF98527E|7E5298;
                       BNE ++                               ;86CB44|D004    |86CB4A;
 
                     + STA.L $7E52B0                        ;86CB46|8FB0527E|7E52B0;
 
                    ++ LDA.W Board,Y                        ;86CB4A|B97C0F  |860F7C;
                       BEQ +                                ;86CB4D|F018    |86CB67;
                       LDA.W $0D7C,Y                        ;86CB4F|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CB52|894000  |      ;
                       BNE +                                ;86CB55|D010    |86CB67;
                       LDA.W #$0001                         ;86CB57|A90100  |      ;
                       STA.L $7E5298                        ;86CB5A|8F98527E|7E5298;
                       STA.L $7E52B0                        ;86CB5E|8FB0527E|7E52B0;
                       JSL.L CODE_FL_86B797                 ;86CB62|2297B786|86B797;
                       RTS                                  ;86CB66|60      |      ;
 
                     + LDA.L $7E5298                        ;86CB67|AF98527E|7E5298;
                       BEQ +                                ;86CB6B|F00B    |86CB78;
                       LDA.W #$0000                         ;86CB6D|A90000  |      ;
                       STA.L $7E5298                        ;86CB70|8F98527E|7E5298;
                       JSL.L CODE_FL_86BA44                 ;86CB74|2244BA86|86BA44;
 
                     + RTS                                  ;86CB78|60      |      ;
 
       CODE_FN_86CB79:
                       LDA.W $0396                          ;86CB79|AD9603  |860396;
                       CLC                                  ;86CB7C|18      |      ;
                       ADC.W #$0004                         ;86CB7D|690400  |      ;
                       STA.W $0394                          ;86CB80|8D9403  |860394;
                       TAY                                  ;86CB83|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CB84|B98C0F  |860F8C;
                       BNE +                                ;86CB87|D005    |86CB8E;
                       LDA.W $0F8E,Y                        ;86CB89|B98E0F  |860F8E;
                       BEQ ++                               ;86CB8C|F005    |86CB93;
 
                     + LDA.W #$0001                         ;86CB8E|A90100  |      ;
                       BRA +                                ;86CB91|8006    |86CB99;
 
                    ++ LDA.L $7E529C                        ;86CB93|AF9C527E|7E529C;
                       BNE ++                               ;86CB97|D004    |86CB9D;
 
                     + STA.L $7E52B4                        ;86CB99|8FB4527E|7E52B4;
 
                    ++ LDA.W Board,Y                        ;86CB9D|B97C0F  |860F7C;
                       BEQ +                                ;86CBA0|F018    |86CBBA;
                       LDA.W $0D7C,Y                        ;86CBA2|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CBA5|894000  |      ;
                       BNE +                                ;86CBA8|D010    |86CBBA;
                       LDA.W #$0001                         ;86CBAA|A90100  |      ;
                       STA.L $7E529C                        ;86CBAD|8F9C527E|7E529C;
                       STA.L $7E52B4                        ;86CBB1|8FB4527E|7E52B4;
                       JSL.L CODE_FL_86B797                 ;86CBB5|2297B786|86B797;
                       RTS                                  ;86CBB9|60      |      ;
 
                     + LDA.L $7E529C                        ;86CBBA|AF9C527E|7E529C;
                       BEQ +                                ;86CBBE|F00B    |86CBCB;
                       LDA.W #$0000                         ;86CBC0|A90000  |      ;
                       STA.L $7E529C                        ;86CBC3|8F9C527E|7E529C;
                       JSL.L CODE_FL_86BA44                 ;86CBC7|2244BA86|86BA44;
 
                     + RTS                                  ;86CBCB|60      |      ;
 
       CODE_FN_86CBCC:
                       LDA.W $0396                          ;86CBCC|AD9603  |860396;
                       CLC                                  ;86CBCF|18      |      ;
                       ADC.W #$0006                         ;86CBD0|690600  |      ;
                       STA.W $0394                          ;86CBD3|8D9403  |860394;
                       TAY                                  ;86CBD6|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CBD7|B98C0F  |860F8C;
                       BNE +                                ;86CBDA|D005    |86CBE1;
                       LDA.W $0F8E,Y                        ;86CBDC|B98E0F  |860F8E;
                       BEQ ++                               ;86CBDF|F005    |86CBE6;
 
                     + LDA.W #$0001                         ;86CBE1|A90100  |      ;
                       BRA +                                ;86CBE4|8006    |86CBEC;
 
                    ++ LDA.L $7E52A0                        ;86CBE6|AFA0527E|7E52A0;
                       BNE ++                               ;86CBEA|D004    |86CBF0;
 
                     + STA.L $7E52B8                        ;86CBEC|8FB8527E|7E52B8;
 
                    ++ LDA.W Board,Y                        ;86CBF0|B97C0F  |860F7C;
                       BEQ +                                ;86CBF3|F018    |86CC0D;
                       LDA.W $0D7C,Y                        ;86CBF5|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CBF8|894000  |      ;
                       BNE +                                ;86CBFB|D010    |86CC0D;
                       LDA.W #$0001                         ;86CBFD|A90100  |      ;
                       STA.L $7E52A0                        ;86CC00|8FA0527E|7E52A0;
                       STA.L $7E52B8                        ;86CC04|8FB8527E|7E52B8;
                       JSL.L CODE_FL_86B797                 ;86CC08|2297B786|86B797;
                       RTS                                  ;86CC0C|60      |      ;
 
                     + LDA.L $7E52A0                        ;86CC0D|AFA0527E|7E52A0;
                       BEQ +                                ;86CC11|F00B    |86CC1E;
                       LDA.W #$0000                         ;86CC13|A90000  |      ;
                       STA.L $7E52A0                        ;86CC16|8FA0527E|7E52A0;
                       JSL.L CODE_FL_86BA44                 ;86CC1A|2244BA86|86BA44;
 
                     + RTS                                  ;86CC1E|60      |      ;
 
       CODE_FN_86CC1F:
                       LDA.W $0396                          ;86CC1F|AD9603  |860396;
                       CLC                                  ;86CC22|18      |      ;
                       ADC.W #$0008                         ;86CC23|690800  |      ;
                       STA.W $0394                          ;86CC26|8D9403  |860394;
                       TAY                                  ;86CC29|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CC2A|B98C0F  |860F8C;
                       BNE +                                ;86CC2D|D005    |86CC34;
                       LDA.W $0F8E,Y                        ;86CC2F|B98E0F  |860F8E;
                       BEQ ++                               ;86CC32|F005    |86CC39;
 
                     + LDA.W #$0001                         ;86CC34|A90100  |      ;
                       BRA +                                ;86CC37|8006    |86CC3F;
 
                    ++ LDA.L $7E52A4                        ;86CC39|AFA4527E|7E52A4;
                       BNE ++                               ;86CC3D|D004    |86CC43;
 
                     + STA.L $7E52BC                        ;86CC3F|8FBC527E|7E52BC;
 
                    ++ LDA.W Board,Y                        ;86CC43|B97C0F  |860F7C;
                       BEQ +                                ;86CC46|F018    |86CC60;
                       LDA.W $0D7C,Y                        ;86CC48|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CC4B|894000  |      ;
                       BNE +                                ;86CC4E|D010    |86CC60;
                       LDA.W #$0001                         ;86CC50|A90100  |      ;
                       STA.L $7E52A4                        ;86CC53|8FA4527E|7E52A4;
                       STA.L $7E52BC                        ;86CC57|8FBC527E|7E52BC;
                       JSL.L CODE_FL_86B797                 ;86CC5B|2297B786|86B797;
                       RTS                                  ;86CC5F|60      |      ;
 
                     + LDA.L $7E52A4                        ;86CC60|AFA4527E|7E52A4;
                       BEQ +                                ;86CC64|F00B    |86CC71;
                       LDA.W #$0000                         ;86CC66|A90000  |      ;
                       STA.L $7E52A4                        ;86CC69|8FA4527E|7E52A4;
                       JSL.L CODE_FL_86BA44                 ;86CC6D|2244BA86|86BA44;
 
                     + RTS                                  ;86CC71|60      |      ;
 
       CODE_FN_86CC72:
                       LDA.W $0396                          ;86CC72|AD9603  |860396;
                       CLC                                  ;86CC75|18      |      ;
                       ADC.W #$000A                         ;86CC76|690A00  |      ;
                       STA.W $0394                          ;86CC79|8D9403  |860394;
                       TAY                                  ;86CC7C|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CC7D|B98C0F  |860F8C;
                       BEQ +                                ;86CC80|F005    |86CC87;
                       LDA.W #$0001                         ;86CC82|A90100  |      ;
                       BRA ++                               ;86CC85|8006    |86CC8D;
 
                     + LDA.L $7E52A8                        ;86CC87|AFA8527E|7E52A8;
                       BNE +                                ;86CC8B|D004    |86CC91;
 
                    ++ STA.L $7E52C0                        ;86CC8D|8FC0527E|7E52C0;
 
                     + LDA.W Board,Y                        ;86CC91|B97C0F  |860F7C;
                       BEQ +                                ;86CC94|F018    |86CCAE;
                       LDA.W $0D7C,Y                        ;86CC96|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CC99|894000  |      ;
                       BNE +                                ;86CC9C|D010    |86CCAE;
                       LDA.W #$0001                         ;86CC9E|A90100  |      ;
                       STA.L $7E52A8                        ;86CCA1|8FA8527E|7E52A8;
                       STA.L $7E52C0                        ;86CCA5|8FC0527E|7E52C0;
                       JSL.L CODE_FL_86B797                 ;86CCA9|2297B786|86B797;
                       RTS                                  ;86CCAD|60      |      ;
 
                     + LDA.L $7E52A8                        ;86CCAE|AFA8527E|7E52A8;
                       BEQ +                                ;86CCB2|F00B    |86CCBF;
                       LDA.W #$0000                         ;86CCB4|A90000  |      ;
                       STA.L $7E52A8                        ;86CCB7|8FA8527E|7E52A8;
                       JSL.L CODE_FL_86BA44                 ;86CCBB|2244BA86|86BA44;
 
                     + RTS                                  ;86CCBF|60      |      ;
 
       CODE_FL_86CCC0:
                       PHB                                  ;86CCC0|8B      |      ;
                       PHK                                  ;86CCC1|4B      |      ;
                       PLB                                  ;86CCC2|AB      |      ;
                       LDA.W #$0142                         ;86CCC3|A94201  |      ;
                       STA.W $0394                          ;86CCC6|8D9403  |860394;
                       STA.W $0396                          ;86CCC9|8D9603  |860396;
                       LDA.L $7E52CA                        ;86CCCC|AFCA527E|7E52CA;
                       ASL A                                ;86CCD0|0A      |      ;
                       TAX                                  ;86CCD1|AA      |      ;
                       JSR.W (PTR16_86CCD7,X)               ;86CCD2|FCD7CC  |86CCD7;
                       PLB                                  ;86CCD5|AB      |      ;
                       RTL                                  ;86CCD6|6B      |      ;
         PTR16_86CCD7:
                       dw CODE_86CCDD                       ;86CCD7|        |86CCDD;
                       dw CODE_86CCE4                       ;86CCD9|        |86CCE4;
                       dw CODE_86CCEB                       ;86CCDB|        |86CCEB;
 
          CODE_86CCDD:
                       JSR.W CODE_FN_86CCF2                 ;86CCDD|20F2CC  |86CCF2;
                       JSR.W CODE_FN_86CD3D                 ;86CCE0|203DCD  |86CD3D;
                       RTS                                  ;86CCE3|60      |      ;
 
          CODE_86CCE4:
                       JSR.W CODE_FN_86CD90                 ;86CCE4|2090CD  |86CD90;
                       JSR.W CODE_FN_86CDE3                 ;86CCE7|20E3CD  |86CDE3;
                       RTS                                  ;86CCEA|60      |      ;
 
          CODE_86CCEB:
                       JSR.W CODE_FN_86CE36                 ;86CCEB|2036CE  |86CE36;
                       JSR.W CODE_FN_86CE89                 ;86CCEE|2089CE  |86CE89;
                       RTS                                  ;86CCF1|60      |      ;
 
       CODE_FN_86CCF2:
                       LDY.W $0394                          ;86CCF2|AC9403  |860394;
                       LDA.W $0F8C,Y                        ;86CCF5|B98C0F  |860F8C;
                       BNE +                                ;86CCF8|D005    |86CCFF;
                       LDA.W $0F8E,Y                        ;86CCFA|B98E0F  |860F8E;
                       BEQ ++                               ;86CCFD|F005    |86CD04;
 
                     + LDA.W #$0001                         ;86CCFF|A90100  |      ;
                       BRA +                                ;86CD02|8006    |86CD0A;
 
                    ++ LDA.L $7E5296                        ;86CD04|AF96527E|7E5296;
                       BNE ++                               ;86CD08|D004    |86CD0E;
 
                     + STA.L $7E52AE                        ;86CD0A|8FAE527E|7E52AE;
 
                    ++ LDA.W Board,Y                        ;86CD0E|B97C0F  |860F7C;
                       BEQ +                                ;86CD11|F018    |86CD2B;
                       LDA.W $0D7C,Y                        ;86CD13|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CD16|894000  |      ;
                       BNE +                                ;86CD19|D010    |86CD2B;
                       LDA.W #$0001                         ;86CD1B|A90100  |      ;
                       STA.L $7E5296                        ;86CD1E|8F96527E|7E5296;
                       STA.L $7E52AE                        ;86CD22|8FAE527E|7E52AE;
                       JSL.L CODE_FL_86B797                 ;86CD26|2297B786|86B797;
                       RTS                                  ;86CD2A|60      |      ;
 
                     + LDA.L $7E5296                        ;86CD2B|AF96527E|7E5296;
                       BEQ +                                ;86CD2F|F00B    |86CD3C;
                       LDA.W #$0000                         ;86CD31|A90000  |      ;
                       STA.L $7E5296                        ;86CD34|8F96527E|7E5296;
                       JSL.L CODE_FL_86BA44                 ;86CD38|2244BA86|86BA44;
 
                     + RTS                                  ;86CD3C|60      |      ;
 
       CODE_FN_86CD3D:
                       LDA.W $0396                          ;86CD3D|AD9603  |860396;
                       CLC                                  ;86CD40|18      |      ;
                       ADC.W #$0002                         ;86CD41|690200  |      ;
                       STA.W $0394                          ;86CD44|8D9403  |860394;
                       TAY                                  ;86CD47|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CD48|B98C0F  |860F8C;
                       BNE +                                ;86CD4B|D005    |86CD52;
                       LDA.W $0F8E,Y                        ;86CD4D|B98E0F  |860F8E;
                       BEQ ++                               ;86CD50|F005    |86CD57;
 
                     + LDA.W #$0001                         ;86CD52|A90100  |      ;
                       BRA +                                ;86CD55|8006    |86CD5D;
 
                    ++ LDA.L $7E529A                        ;86CD57|AF9A527E|7E529A;
                       BNE ++                               ;86CD5B|D004    |86CD61;
 
                     + STA.L $7E52B2                        ;86CD5D|8FB2527E|7E52B2;
 
                    ++ LDA.W Board,Y                        ;86CD61|B97C0F  |860F7C;
                       BEQ +                                ;86CD64|F018    |86CD7E;
                       LDA.W $0D7C,Y                        ;86CD66|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CD69|894000  |      ;
                       BNE +                                ;86CD6C|D010    |86CD7E;
                       LDA.W #$0001                         ;86CD6E|A90100  |      ;
                       STA.L $7E529A                        ;86CD71|8F9A527E|7E529A;
                       STA.L $7E52B2                        ;86CD75|8FB2527E|7E52B2;
                       JSL.L CODE_FL_86B797                 ;86CD79|2297B786|86B797;
                       RTS                                  ;86CD7D|60      |      ;
 
                     + LDA.L $7E529A                        ;86CD7E|AF9A527E|7E529A;
                       BEQ +                                ;86CD82|F00B    |86CD8F;
                       LDA.W #$0000                         ;86CD84|A90000  |      ;
                       STA.L $7E529A                        ;86CD87|8F9A527E|7E529A;
                       JSL.L CODE_FL_86BA44                 ;86CD8B|2244BA86|86BA44;
 
                     + RTS                                  ;86CD8F|60      |      ;
 
       CODE_FN_86CD90:
                       LDA.W $0396                          ;86CD90|AD9603  |860396;
                       CLC                                  ;86CD93|18      |      ;
                       ADC.W #$0004                         ;86CD94|690400  |      ;
                       STA.W $0394                          ;86CD97|8D9403  |860394;
                       TAY                                  ;86CD9A|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CD9B|B98C0F  |860F8C;
                       BNE +                                ;86CD9E|D005    |86CDA5;
                       LDA.W $0F8E,Y                        ;86CDA0|B98E0F  |860F8E;
                       BEQ ++                               ;86CDA3|F005    |86CDAA;
 
                     + LDA.W #$0001                         ;86CDA5|A90100  |      ;
                       BRA +                                ;86CDA8|8006    |86CDB0;
 
                    ++ LDA.L $7E529E                        ;86CDAA|AF9E527E|7E529E;
                       BNE ++                               ;86CDAE|D004    |86CDB4;
 
                     + STA.L $7E52B6                        ;86CDB0|8FB6527E|7E52B6;
 
                    ++ LDA.W Board,Y                        ;86CDB4|B97C0F  |860F7C;
                       BEQ +                                ;86CDB7|F018    |86CDD1;
                       LDA.W $0D7C,Y                        ;86CDB9|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CDBC|894000  |      ;
                       BNE +                                ;86CDBF|D010    |86CDD1;
                       LDA.W #$0001                         ;86CDC1|A90100  |      ;
                       STA.L $7E529E                        ;86CDC4|8F9E527E|7E529E;
                       STA.L $7E52B6                        ;86CDC8|8FB6527E|7E52B6;
                       JSL.L CODE_FL_86B797                 ;86CDCC|2297B786|86B797;
                       RTS                                  ;86CDD0|60      |      ;
 
                     + LDA.L $7E529E                        ;86CDD1|AF9E527E|7E529E;
                       BEQ +                                ;86CDD5|F00B    |86CDE2;
                       LDA.W #$0000                         ;86CDD7|A90000  |      ;
                       STA.L $7E529E                        ;86CDDA|8F9E527E|7E529E;
                       JSL.L CODE_FL_86BA44                 ;86CDDE|2244BA86|86BA44;
 
                     + RTS                                  ;86CDE2|60      |      ;
 
       CODE_FN_86CDE3:
                       LDA.W $0396                          ;86CDE3|AD9603  |860396;
                       CLC                                  ;86CDE6|18      |      ;
                       ADC.W #$0006                         ;86CDE7|690600  |      ;
                       STA.W $0394                          ;86CDEA|8D9403  |860394;
                       TAY                                  ;86CDED|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CDEE|B98C0F  |860F8C;
                       BNE +                                ;86CDF1|D005    |86CDF8;
                       LDA.W $0F8E,Y                        ;86CDF3|B98E0F  |860F8E;
                       BEQ ++                               ;86CDF6|F005    |86CDFD;
 
                     + LDA.W #$0001                         ;86CDF8|A90100  |      ;
                       BRA +                                ;86CDFB|8006    |86CE03;
 
                    ++ LDA.L $7E52A2                        ;86CDFD|AFA2527E|7E52A2;
                       BNE ++                               ;86CE01|D004    |86CE07;
 
                     + STA.L $7E52BA                        ;86CE03|8FBA527E|7E52BA;
 
                    ++ LDA.W Board,Y                        ;86CE07|B97C0F  |860F7C;
                       BEQ +                                ;86CE0A|F018    |86CE24;
                       LDA.W $0D7C,Y                        ;86CE0C|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CE0F|894000  |      ;
                       BNE +                                ;86CE12|D010    |86CE24;
                       LDA.W #$0001                         ;86CE14|A90100  |      ;
                       STA.L $7E52A2                        ;86CE17|8FA2527E|7E52A2;
                       STA.L $7E52BA                        ;86CE1B|8FBA527E|7E52BA;
                       JSL.L CODE_FL_86B797                 ;86CE1F|2297B786|86B797;
                       RTS                                  ;86CE23|60      |      ;
 
                     + LDA.L $7E52A2                        ;86CE24|AFA2527E|7E52A2;
                       BEQ +                                ;86CE28|F00B    |86CE35;
                       LDA.W #$0000                         ;86CE2A|A90000  |      ;
                       STA.L $7E52A2                        ;86CE2D|8FA2527E|7E52A2;
                       JSL.L CODE_FL_86BA44                 ;86CE31|2244BA86|86BA44;
 
                     + RTS                                  ;86CE35|60      |      ;
 
       CODE_FN_86CE36:
                       LDA.W $0396                          ;86CE36|AD9603  |860396;
                       CLC                                  ;86CE39|18      |      ;
                       ADC.W #$0008                         ;86CE3A|690800  |      ;
                       STA.W $0394                          ;86CE3D|8D9403  |860394;
                       TAY                                  ;86CE40|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CE41|B98C0F  |860F8C;
                       BNE +                                ;86CE44|D005    |86CE4B;
                       LDA.W $0F8E,Y                        ;86CE46|B98E0F  |860F8E;
                       BEQ ++                               ;86CE49|F005    |86CE50;
 
                     + LDA.W #$0001                         ;86CE4B|A90100  |      ;
                       BRA +                                ;86CE4E|8006    |86CE56;
 
                    ++ LDA.L $7E52A6                        ;86CE50|AFA6527E|7E52A6;
                       BNE ++                               ;86CE54|D004    |86CE5A;
 
                     + STA.L $7E52BE                        ;86CE56|8FBE527E|7E52BE;
 
                    ++ LDA.W Board,Y                        ;86CE5A|B97C0F  |860F7C;
                       BEQ +                                ;86CE5D|F018    |86CE77;
                       LDA.W $0D7C,Y                        ;86CE5F|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CE62|894000  |      ;
                       BNE +                                ;86CE65|D010    |86CE77;
                       LDA.W #$0001                         ;86CE67|A90100  |      ;
                       STA.L $7E52A6                        ;86CE6A|8FA6527E|7E52A6;
                       STA.L $7E52BE                        ;86CE6E|8FBE527E|7E52BE;
                       JSL.L CODE_FL_86B797                 ;86CE72|2297B786|86B797;
                       RTS                                  ;86CE76|60      |      ;
 
                     + LDA.L $7E52A6                        ;86CE77|AFA6527E|7E52A6;
                       BEQ +                                ;86CE7B|F00B    |86CE88;
                       LDA.W #$0000                         ;86CE7D|A90000  |      ;
                       STA.L $7E52A6                        ;86CE80|8FA6527E|7E52A6;
                       JSL.L CODE_FL_86BA44                 ;86CE84|2244BA86|86BA44;
 
                     + RTS                                  ;86CE88|60      |      ;
 
       CODE_FN_86CE89:
                       LDA.W $0396                          ;86CE89|AD9603  |860396;
                       CLC                                  ;86CE8C|18      |      ;
                       ADC.W #$000A                         ;86CE8D|690A00  |      ;
                       STA.W $0394                          ;86CE90|8D9403  |860394;
                       TAY                                  ;86CE93|A8      |      ;
                       LDA.W $0F8C,Y                        ;86CE94|B98C0F  |860F8C;
                       BEQ +                                ;86CE97|F005    |86CE9E;
                       LDA.W #$0001                         ;86CE99|A90100  |      ;
                       BRA ++                               ;86CE9C|8006    |86CEA4;
 
                     + LDA.L $7E52AA                        ;86CE9E|AFAA527E|7E52AA;
                       BNE +                                ;86CEA2|D004    |86CEA8;
 
                    ++ STA.L $7E52C2                        ;86CEA4|8FC2527E|7E52C2;
 
                     + LDA.W Board,Y                        ;86CEA8|B97C0F  |860F7C;
                       BEQ +                                ;86CEAB|F018    |86CEC5;
                       LDA.W $0D7C,Y                        ;86CEAD|B97C0D  |860D7C;
                       BIT.W #$0040                         ;86CEB0|894000  |      ;
                       BNE +                                ;86CEB3|D010    |86CEC5;
                       LDA.W #$0001                         ;86CEB5|A90100  |      ;
                       STA.L $7E52AA                        ;86CEB8|8FAA527E|7E52AA;
                       STA.L $7E52C2                        ;86CEBC|8FC2527E|7E52C2;
                       JSL.L CODE_FL_86B797                 ;86CEC0|2297B786|86B797;
                       RTS                                  ;86CEC4|60      |      ;
 
                     + LDA.L $7E52AA                        ;86CEC5|AFAA527E|7E52AA;
                       BEQ +                                ;86CEC9|F00B    |86CED6;
                       LDA.W #$0000                         ;86CECB|A90000  |      ;
                       STA.L $7E52AA                        ;86CECE|8FAA527E|7E52AA;
                       JSL.L CODE_FL_86BA44                 ;86CED2|2244BA86|86BA44;
 
                     + RTS                                  ;86CED6|60      |      ;
 
       CODE_FL_86CED7:
                       LDA.B $AB                            ;86CED7|A5AB    |0000AB;
                       BNE +                                ;86CED9|D00C    |86CEE7;
                       LDA.B $AD                            ;86CEDB|A5AD    |0000AD;
                       BNE +                                ;86CEDD|D008    |86CEE7;
                       LDA.B $A7                            ;86CEDF|A5A7    |0000A7;
                       CMP.W #$001E                         ;86CEE1|C91E00  |      ;
                       BCS +                                ;86CEE4|B001    |86CEE7;
                       RTL                                  ;86CEE6|6B      |      ;
 
                     + LDA.L $7E52AC                        ;86CEE7|AFAC527E|7E52AC;
                       BNE +                                ;86CEEB|D049    |86CF36;
                       LDA.L $7E52B0                        ;86CEED|AFB0527E|7E52B0;
                       BNE +                                ;86CEF1|D043    |86CF36;
                       LDA.L $7E52B4                        ;86CEF3|AFB4527E|7E52B4;
                       BNE +                                ;86CEF7|D03D    |86CF36;
                       LDA.L $7E52B8                        ;86CEF9|AFB8527E|7E52B8;
                       BNE +                                ;86CEFD|D037    |86CF36;
                       LDA.L $7E52BC                        ;86CEFF|AFBC527E|7E52BC;
                       BNE +                                ;86CF03|D031    |86CF36;
                       LDA.L $7E52C0                        ;86CF05|AFC0527E|7E52C0;
                       BNE +                                ;86CF09|D02B    |86CF36;
                       LDA.L $7E52AE                        ;86CF0B|AFAE527E|7E52AE;
                       BNE +                                ;86CF0F|D025    |86CF36;
                       LDA.L $7E52B2                        ;86CF11|AFB2527E|7E52B2;
                       BNE +                                ;86CF15|D01F    |86CF36;
                       LDA.L $7E52B6                        ;86CF17|AFB6527E|7E52B6;
                       BNE +                                ;86CF1B|D019    |86CF36;
                       LDA.L $7E52BA                        ;86CF1D|AFBA527E|7E52BA;
                       BNE +                                ;86CF21|D013    |86CF36;
                       LDA.L $7E52BE                        ;86CF23|AFBE527E|7E52BE;
                       BNE +                                ;86CF27|D00D    |86CF36;
                       LDA.L $7E52C2                        ;86CF29|AFC2527E|7E52C2;
                       BNE +                                ;86CF2D|D007    |86CF36;
                       LDA.W #$00D1                         ;86CF2F|A9D100  |      ;
                       STA.W $1986                          ;86CF32|8D8619  |821986;
                       RTL                                  ;86CF35|6B      |      ;
 
                     + LDA.W #$00D2                         ;86CF36|A9D200  |      ;
                       STA.W $1986                          ;86CF39|8D8619  |821986;
                       RTL                                  ;86CF3C|6B      |      ;
 
       CODE_FL_86CF3D:
                       REP #$30                             ;86CF3D|C230    |      ;
                       LDA.W #$000C                         ;86CF3F|A90C00  |      ;
                       STA.W $03FC                          ;86CF42|8DFC03  |8203FC;
                       STZ.B $00                            ;86CF45|6400    |000000;
                       LDA.W $0364                          ;86CF47|AD6403  |820364;
                       SEC                                  ;86CF4A|38      |      ;
                       SBC.W #$0010                         ;86CF4B|E91000  |      ;
                       TAY                                  ;86CF4E|A8      |      ;
 
       CODE_JP_86CF4F:
                       JSR.W CODE_FN_86CF88                 ;86CF4F|2088CF  |86CF88;
                       LDA.B $00                            ;86CF52|A500    |000000;
                       BNE +                                ;86CF54|D031    |86CF87;
                       INY                                  ;86CF56|C8      |      ;
                       INY                                  ;86CF57|C8      |      ;
                       JSR.W CODE_FN_86CF88                 ;86CF58|2088CF  |86CF88;
                       BNE +                                ;86CF5B|D02A    |86CF87;
                       INY                                  ;86CF5D|C8      |      ;
                       INY                                  ;86CF5E|C8      |      ;
                       JSR.W CODE_FN_86CF88                 ;86CF5F|2088CF  |86CF88;
                       BNE +                                ;86CF62|D023    |86CF87;
                       INY                                  ;86CF64|C8      |      ;
                       INY                                  ;86CF65|C8      |      ;
                       JSR.W CODE_FN_86CF88                 ;86CF66|2088CF  |86CF88;
                       BNE +                                ;86CF69|D01C    |86CF87;
                       INY                                  ;86CF6B|C8      |      ;
                       INY                                  ;86CF6C|C8      |      ;
                       JSR.W CODE_FN_86CF88                 ;86CF6D|2088CF  |86CF88;
                       BNE +                                ;86CF70|D015    |86CF87;
                       INY                                  ;86CF72|C8      |      ;
                       INY                                  ;86CF73|C8      |      ;
                       JSR.W CODE_FN_86CF88                 ;86CF74|2088CF  |86CF88;
                       BNE +                                ;86CF77|D00E    |86CF87;
                       DEC.W $03FC                          ;86CF79|CEFC03  |8203FC;
                       BEQ +                                ;86CF7C|F009    |86CF87;
                       TYA                                  ;86CF7E|98      |      ;
                       CLC                                  ;86CF7F|18      |      ;
                       ADC.W #$0006                         ;86CF80|690600  |      ;
                       TAY                                  ;86CF83|A8      |      ;
                       JMP.W CODE_JP_86CF4F                 ;86CF84|4C4FCF  |86CF4F;
 
                     + RTL                                  ;86CF87|6B      |      ;
 
       CODE_FN_86CF88:
                       LDA.W Board,Y                        ;86CF88|B97C0F  |820F7C;
                       BEQ +                                ;86CF8B|F005    |86CF92;
                       LDA.W #$0001                         ;86CF8D|A90100  |      ;
                       STA.B $00                            ;86CF90|8500    |000000;
 
                     + RTS                                  ;86CF92|60      |      ;
 
       CODE_FL_86CF93:
                       REP #$30                             ;86CF93|C230    |      ;
                       LDA.W #$000C                         ;86CF95|A90C00  |      ;
                       STA.W $03FC                          ;86CF98|8DFC03  |8203FC;
                       STZ.B $00                            ;86CF9B|6400    |000000;
                       LDY.W #$0032                         ;86CF9D|A03200  |      ;
 
       CODE_JP_86CFA0:
                       JSR.W CODE_FN_86CFCB                 ;86CFA0|20CBCF  |86CFCB;
                       INY                                  ;86CFA3|C8      |      ;
                       INY                                  ;86CFA4|C8      |      ;
                       JSR.W CODE_FN_86CFCB                 ;86CFA5|20CBCF  |86CFCB;
                       INY                                  ;86CFA8|C8      |      ;
                       INY                                  ;86CFA9|C8      |      ;
                       JSR.W CODE_FN_86CFCB                 ;86CFAA|20CBCF  |86CFCB;
                       INY                                  ;86CFAD|C8      |      ;
                       INY                                  ;86CFAE|C8      |      ;
                       JSR.W CODE_FN_86CFCB                 ;86CFAF|20CBCF  |86CFCB;
                       INY                                  ;86CFB2|C8      |      ;
                       INY                                  ;86CFB3|C8      |      ;
                       JSR.W CODE_FN_86CFCB                 ;86CFB4|20CBCF  |86CFCB;
                       INY                                  ;86CFB7|C8      |      ;
                       INY                                  ;86CFB8|C8      |      ;
                       JSR.W CODE_FN_86CFCB                 ;86CFB9|20CBCF  |86CFCB;
                       DEC.W $03FC                          ;86CFBC|CEFC03  |8203FC;
                       BEQ +                                ;86CFBF|F009    |86CFCA;
                       TYA                                  ;86CFC1|98      |      ;
                       CLC                                  ;86CFC2|18      |      ;
                       ADC.W #$0006                         ;86CFC3|690600  |      ;
                       TAY                                  ;86CFC6|A8      |      ;
                       JMP.W CODE_JP_86CFA0                 ;86CFC7|4CA0CF  |86CFA0;
 
                     + RTL                                  ;86CFCA|6B      |      ;
 
       CODE_FN_86CFCB:
                       LDA.W $0D7C,Y                        ;86CFCB|B97C0D  |820D7C;
                       BIT.W #$07F0                         ;86CFCE|89F007  |      ;
                       BEQ +                                ;86CFD1|F005    |86CFD8;
                       LDA.W #$0001                         ;86CFD3|A90100  |      ;
                       STA.B $00                            ;86CFD6|8500    |000000;
 
                     + RTS                                  ;86CFD8|60      |      ;
 
       CODE_FL_86CFD9:
                       REP #$30                             ;86CFD9|C230    |      ;
                       LDA.W #$000C                         ;86CFDB|A90C00  |      ;
                       STA.W $03FC                          ;86CFDE|8DFC03  |8203FC;
                       LDA.L $7E638F                        ;86CFE1|AF8F637E|7E638F;
                       ASL A                                ;86CFE5|0A      |      ;
                       ASL A                                ;86CFE6|0A      |      ;
                       ASL A                                ;86CFE7|0A      |      ;
                       ASL A                                ;86CFE8|0A      |      ;
                       ASL A                                ;86CFE9|0A      |      ;
                       ASL A                                ;86CFEA|0A      |      ;
                       ASL A                                ;86CFEB|0A      |      ;
                       ASL A                                ;86CFEC|0A      |      ;
                       ASL A                                ;86CFED|0A      |      ;
                       TAX                                  ;86CFEE|AA      |      ;
                       LDA.W $0364                          ;86CFEF|AD6403  |820364;
                       SEC                                  ;86CFF2|38      |      ;
                       SBC.W #$0010                         ;86CFF3|E91000  |      ;
                       TAY                                  ;86CFF6|A8      |      ;
 
       CODE_JP_86CFF7:
                       JSR.W CODE_FN_86D032                 ;86CFF7|2032D0  |86D032;
                       INY                                  ;86CFFA|C8      |      ;
                       INY                                  ;86CFFB|C8      |      ;
                       INX                                  ;86CFFC|E8      |      ;
                       INX                                  ;86CFFD|E8      |      ;
                       JSR.W CODE_FN_86D032                 ;86CFFE|2032D0  |86D032;
                       INY                                  ;86D001|C8      |      ;
                       INY                                  ;86D002|C8      |      ;
                       INX                                  ;86D003|E8      |      ;
                       INX                                  ;86D004|E8      |      ;
                       JSR.W CODE_FN_86D032                 ;86D005|2032D0  |86D032;
                       INY                                  ;86D008|C8      |      ;
                       INY                                  ;86D009|C8      |      ;
                       INX                                  ;86D00A|E8      |      ;
                       INX                                  ;86D00B|E8      |      ;
                       JSR.W CODE_FN_86D032                 ;86D00C|2032D0  |86D032;
                       INY                                  ;86D00F|C8      |      ;
                       INY                                  ;86D010|C8      |      ;
                       INX                                  ;86D011|E8      |      ;
                       INX                                  ;86D012|E8      |      ;
                       JSR.W CODE_FN_86D032                 ;86D013|2032D0  |86D032;
                       INY                                  ;86D016|C8      |      ;
                       INY                                  ;86D017|C8      |      ;
                       INX                                  ;86D018|E8      |      ;
                       INX                                  ;86D019|E8      |      ;
                       JSR.W CODE_FN_86D032                 ;86D01A|2032D0  |86D032;
                       DEC.W $03FC                          ;86D01D|CEFC03  |8203FC;
                       BEQ +                                ;86D020|F00F    |86D031;
                       TYA                                  ;86D022|98      |      ;
                       CLC                                  ;86D023|18      |      ;
                       ADC.W #$0006                         ;86D024|690600  |      ;
                       TAY                                  ;86D027|A8      |      ;
                       TXA                                  ;86D028|8A      |      ;
                       CLC                                  ;86D029|18      |      ;
                       ADC.W #$0006                         ;86D02A|690600  |      ;
                       TAX                                  ;86D02D|AA      |      ;
                       JMP.W CODE_JP_86CFF7                 ;86D02E|4CF7CF  |86CFF7;
 
                     + RTL                                  ;86D031|6B      |      ;
 
       CODE_FN_86D032:
                       LDA.W Board,Y                        ;86D032|B97C0F  |820F7C;
                       AND.W #$00FF                         ;86D035|29FF00  |      ;
                       STA.L $7F9D32,X                      ;86D038|9F329D7F|7F9D32;
                       LDA.W $0D7C,Y                        ;86D03C|B97C0D  |820D7C;
                       STA.L $7F9E32,X                      ;86D03F|9F329E7F|7F9E32;
                       RTS                                  ;86D043|60      |      ;
 
       CODE_FL_86D044:
                       REP #$30                             ;86D044|C230    |      ;
                       LDA.W #$000C                         ;86D046|A90C00  |      ;
                       STA.W $03FC                          ;86D049|8DFC03  |8203FC;
                       LDA.W #$0000                         ;86D04C|A90000  |      ;
                       STA.L $7E6391                        ;86D04F|8F91637E|7E6391;
                       LDA.L $7E638F                        ;86D053|AF8F637E|7E638F;
                       ASL A                                ;86D057|0A      |      ;
                       ASL A                                ;86D058|0A      |      ;
                       ASL A                                ;86D059|0A      |      ;
                       ASL A                                ;86D05A|0A      |      ;
                       ASL A                                ;86D05B|0A      |      ;
                       ASL A                                ;86D05C|0A      |      ;
                       ASL A                                ;86D05D|0A      |      ;
                       ASL A                                ;86D05E|0A      |      ;
                       ASL A                                ;86D05F|0A      |      ;
                       TAX                                  ;86D060|AA      |      ;
                       LDA.W $0364                          ;86D061|AD6403  |820364;
                       SEC                                  ;86D064|38      |      ;
                       SBC.W #$0010                         ;86D065|E91000  |      ;
                       TAY                                  ;86D068|A8      |      ;
 
       CODE_JP_86D069:
                       JSR.W CODE_FN_86D0A4                 ;86D069|20A4D0  |86D0A4;
                       INY                                  ;86D06C|C8      |      ;
                       INY                                  ;86D06D|C8      |      ;
                       INX                                  ;86D06E|E8      |      ;
                       INX                                  ;86D06F|E8      |      ;
                       JSR.W CODE_FN_86D0A4                 ;86D070|20A4D0  |86D0A4;
                       INY                                  ;86D073|C8      |      ;
                       INY                                  ;86D074|C8      |      ;
                       INX                                  ;86D075|E8      |      ;
                       INX                                  ;86D076|E8      |      ;
                       JSR.W CODE_FN_86D0A4                 ;86D077|20A4D0  |86D0A4;
                       INY                                  ;86D07A|C8      |      ;
                       INY                                  ;86D07B|C8      |      ;
                       INX                                  ;86D07C|E8      |      ;
                       INX                                  ;86D07D|E8      |      ;
                       JSR.W CODE_FN_86D0A4                 ;86D07E|20A4D0  |86D0A4;
                       INY                                  ;86D081|C8      |      ;
                       INY                                  ;86D082|C8      |      ;
                       INX                                  ;86D083|E8      |      ;
                       INX                                  ;86D084|E8      |      ;
                       JSR.W CODE_FN_86D0A4                 ;86D085|20A4D0  |86D0A4;
                       INY                                  ;86D088|C8      |      ;
                       INY                                  ;86D089|C8      |      ;
                       INX                                  ;86D08A|E8      |      ;
                       INX                                  ;86D08B|E8      |      ;
                       JSR.W CODE_FN_86D0A4                 ;86D08C|20A4D0  |86D0A4;
                       DEC.W $03FC                          ;86D08F|CEFC03  |8203FC;
                       BEQ +                                ;86D092|F00F    |86D0A3;
                       TYA                                  ;86D094|98      |      ;
                       CLC                                  ;86D095|18      |      ;
                       ADC.W #$0006                         ;86D096|690600  |      ;
                       TAY                                  ;86D099|A8      |      ;
                       TXA                                  ;86D09A|8A      |      ;
                       CLC                                  ;86D09B|18      |      ;
                       ADC.W #$0006                         ;86D09C|690600  |      ;
                       TAX                                  ;86D09F|AA      |      ;
                       JMP.W CODE_JP_86D069                 ;86D0A0|4C69D0  |86D069;
 
 
                     + RTL                                  ;86D0A3|6B      |      ;
 
 
       CODE_FN_86D0A4:
                       LDA.L $7F9D32,X                      ;86D0A4|BF329D7F|7F9D32;
                       STA.W Board,Y                        ;86D0A8|997C0F  |820F7C;
                       LDA.L $7F9E32,X                      ;86D0AB|BF329E7F|7F9E32;
                       BEQ +                                ;86D0AF|F01A    |86D0CB;
                       LDA.L $7E6391                        ;86D0B1|AF91637E|7E6391;
                       INC A                                ;86D0B5|1A      |      ;
                       STA.L $7E6391                        ;86D0B6|8F91637E|7E6391;
                       LDA.W #$0010                         ;86D0BA|A91000  |      ;
                       STA.L $7E6393                        ;86D0BD|8F93637E|7E6393;
                       LDA.L $7F9D32,X                      ;86D0C1|BF329D7F|7F9D32;
                       ORA.W #$1000                         ;86D0C5|090010  |      ;
                       STA.W Board,Y                        ;86D0C8|997C0F  |820F7C;
 
                     + RTS                                  ;86D0CB|60      |      ;
 
 
       CODE_FL_86D0CC:
                       PHB                                  ;86D0CC|8B      |      ;
                       PHK                                  ;86D0CD|4B      |      ;
                       PLB                                  ;86D0CE|AB      |      ;
                       REP #$30                             ;86D0CF|C230    |      ;
                       STZ.B $BB                            ;86D0D1|64BB    |0000BB;
                       STZ.B $B7                            ;86D0D3|64B7    |0000B7;
                       STZ.B $B3                            ;86D0D5|64B3    |0000B3;
                       LDA.L $7E66D6                        ;86D0D7|AFD6667E|7E66D6;
                       BEQ +                                ;86D0DB|F014    |86D0F1;
                       DEC A                                ;86D0DD|3A      |      ;
                       STA.L $7E66D6                        ;86D0DE|8FD6667E|7E66D6;
                       BNE ++                               ;86D0E2|D00B    |86D0EF;
                       LDA.L $7E66D0                        ;86D0E4|AFD0667E|7E66D0;
                       INC A                                ;86D0E8|1A      |      ;
                       STA.L $7E66D0                        ;86D0E9|8FD0667E|7E66D0;
                       BRA +                                ;86D0ED|8002    |86D0F1;
 
                    ++ PLB                                  ;86D0EF|AB      |      ;
                       RTL                                  ;86D0F0|6B      |      ;
 
                     + LDA.L $7E66D0                        ;86D0F1|AFD0667E|7E66D0;
                       ASL A                                ;86D0F5|0A      |      ;
                       TAX                                  ;86D0F6|AA      |      ;
                       LDA.L $7F9D00,X                      ;86D0F7|BF009D7F|7F9D00;
                       BEQ +                                ;86D0FB|F04D    |86D14A;
                       CMP.W #$FFFF                         ;86D0FD|C9FFFF  |      ;
                       BEQ ++                               ;86D100|F053    |86D155;
                       BIT.W #$8000                         ;86D102|890080  |      ;
                       BEQ +++                              ;86D105|F009    |86D110;
                       AND.W #$7FFF                         ;86D107|29FF7F  |      ;
                       STA.L $7E66D6                        ;86D10A|8FD6667E|7E66D6;
                       PLB                                  ;86D10E|AB      |      ;
                       RTL                                  ;86D10F|6B      |      ;
 
                   +++ CMP.W #$0001                         ;86D110|C90100  |      ;
                       BNE +++                              ;86D113|D007    |86D11C;
                       LDA.W #$0800                         ;86D115|A90008  |      ;
                       STA.B $BB                            ;86D118|85BB    |0000BB;
                       BRA +                                ;86D11A|802E    |86D14A;
 
                   +++ CMP.W #$0002                         ;86D11C|C90200  |      ;
                       BNE +++                              ;86D11F|D007    |86D128;
                       LDA.W #$0400                         ;86D121|A90004  |      ;
                       STA.B $BB                            ;86D124|85BB    |0000BB;
                       BRA +                                ;86D126|8022    |86D14A;
 
                   +++ CMP.W #$0003                         ;86D128|C90300  |      ;
                       BNE +++                              ;86D12B|D007    |86D134;
                       LDA.W #$0100                         ;86D12D|A90001  |      ;
                       STA.B $BB                            ;86D130|85BB    |0000BB;
                       BRA +                                ;86D132|8016    |86D14A;
 
                   +++ CMP.W #$0004                         ;86D134|C90400  |      ;
                       BNE CODE_86D140                      ;86D137|D007    |86D140;
                       LDA.W #$0200                         ;86D139|A90002  |      ;
                       STA.B $BB                            ;86D13C|85BB    |0000BB;
                       BRA +                                ;86D13E|800A    |86D14A;
 
          CODE_86D140:
                       CMP.W #$0005                         ;86D140|C90500  |      ;
                       BNE CODE_86D140                      ;86D143|D0FB    |86D140;
                       LDA.W #$0080                         ;86D145|A98000  |      ;
                       STA.B $B7                            ;86D148|85B7    |0000B7;
 
                     + LDA.L $7E66D0                        ;86D14A|AFD0667E|7E66D0;
                       INC A                                ;86D14E|1A      |      ;
                       STA.L $7E66D0                        ;86D14F|8FD0667E|7E66D0;
                       PLB                                  ;86D153|AB      |      ;
                       RTL                                  ;86D154|6B      |      ;
 
                    ++ JSL.L CODE_FL_86D15B                 ;86D155|225BD186|86D15B;
                       PLB                                  ;86D159|AB      |      ;
                       RTL                                  ;86D15A|6B      |      ;
 
       CODE_FL_86D15B:
                       LDA.W #$0000                         ;86D15B|A90000  |      ;
                       STA.L $7E66D6                        ;86D15E|8FD6667E|7E66D6;
                       STA.L $7E66D0                        ;86D162|8FD0667E|7E66D0;
                       LDA.W #$0003                         ;86D166|A90300  |      ;
                       STA.W $03A4                          ;86D169|8DA403  |8603A4;
                       LDA.W #$0009                         ;86D16C|A90900  |      ;
                       STA.W $03A8                          ;86D16F|8DA803  |8603A8;
                       LDA.W #$0004                         ;86D172|A90400  |      ;
                       STA.W $03AC                          ;86D175|8DAC03  |8603AC;
                       LDA.W #$0009                         ;86D178|A90900  |      ;
                       STA.W $03B0                          ;86D17B|8DB003  |8603B0;
                       LDA.W #$0004                         ;86D17E|A90400  |      ;
                       JSL.L CODE_FL_80C612                 ;86D181|2212C680|80C612;
                       LDA.W #$0005                         ;86D185|A90500  |      ;
                       JSL.L CODE_FL_80C612                 ;86D188|2212C680|80C612;
                       LDA.W #$0002                         ;86D18C|A90200  |      ;
                       JSL.L CODE_FL_80C612                 ;86D18F|2212C680|80C612;
                       LDA.W #$0003                         ;86D193|A90300  |      ;
                       JSL.L CODE_FL_80C612                 ;86D196|2212C680|80C612;
                       JSL.L CODE_FL_8A84DC                 ;86D19A|22DC848A|8A84DC;
                       JSL.L CODE_FL_89B1A3                 ;86D19E|22A3B189|89B1A3;
                       LDA.W #$0000                         ;86D1A2|A90000  |      ;
                       STA.B $25                            ;86D1A5|8525    |000025;
                       LDA.W #$0F7C                         ;86D1A7|A97C0F  |      ;
                       STA.B $24                            ;86D1AA|8524    |000024;
                       LDA.W #$8900                         ;86D1AC|A90089  |      ;
                       STA.B $28                            ;86D1AF|8528    |000028;
                       LDA.W #$8000                         ;86D1B1|A90080  |      ;
                       STA.B $27                            ;86D1B4|8527    |000027;
                       LDA.L $7E66D8                        ;86D1B6|AFD8667E|7E66D8;
                       DEC A                                ;86D1BA|3A      |      ;
                       JSL.L CODE_FL_89A6CB                 ;86D1BB|22CBA689|89A6CB;
                       JSL.L CODE_FL_82B73F                 ;86D1BF|223FB782|82B73F;
                       JSR.W CODE_FN_86D1DE                 ;86D1C3|20DED1  |86D1DE;
                       JSL.L CODE_FL_829655                 ;86D1C6|22559682|829655;
                       LDA.W #$0003                         ;86D1CA|A90300  |      ;
                       STA.W Game_State                     ;86D1CD|8DA002  |8602A0;
                       LDA.W #$0005                         ;86D1D0|A90500  |      ;
                       STA.W Game_State_State               ;86D1D3|8DA202  |8602A2;
                       LDA.W #$0001                         ;86D1D6|A90100  |      ;
                       STA.L $7E66CC                        ;86D1D9|8FCC667E|7E66CC;
                       RTL                                  ;86D1DD|6B      |      ;
 
       CODE_FN_86D1DE:
                       PHB                                  ;86D1DE|8B      |      ;
                       PHK                                  ;86D1DF|4B      |      ;
                       PLB                                  ;86D1E0|AB      |      ;
                       LDA.L HowtoImprove_SubSubSelection   ;86D1E1|AFD4667E|7E66D4;
                       CMP.W #$0005                         ;86D1E5|C90500  |      ;
                       BEQ +                                ;86D1E8|F03F    |86D229;
                       DEC A                                ;86D1EA|3A      |      ;
                       ASL A                                ;86D1EB|0A      |      ;
                       TAX                                  ;86D1EC|AA      |      ;
                       LDA.W DATA8_86D22B,X                 ;86D1ED|BD2BD2  |86D22B;
                       TAX                                  ;86D1F0|AA      |      ;
                       LDA.L $7E2000,X                      ;86D1F1|BF00207E|7E2000;
                       AND.W #$E3FF                         ;86D1F5|29FFE3  |      ;
                       ORA.W #$1000                         ;86D1F8|090010  |      ;
                       STA.L $7E2000,X                      ;86D1FB|9F00207E|7E2000;
                       LDA.L $7E2002,X                      ;86D1FF|BF02207E|7E2002;
                       AND.W #$E3FF                         ;86D203|29FFE3  |      ;
                       ORA.W #$1000                         ;86D206|090010  |      ;
                       STA.L $7E2002,X                      ;86D209|9F02207E|7E2002;
                       LDA.L $7E2040,X                      ;86D20D|BF40207E|7E2040;
                       AND.W #$E3FF                         ;86D211|29FFE3  |      ;
                       ORA.W #$1000                         ;86D214|090010  |      ;
                       STA.L $7E2040,X                      ;86D217|9F40207E|7E2040;
                       LDA.L $7E2042,X                      ;86D21B|BF42207E|7E2042;
                       AND.W #$E3FF                         ;86D21F|29FFE3  |      ;
                       ORA.W #$1000                         ;86D222|090010  |      ;
                       STA.L $7E2042,X                      ;86D225|9F42207E|7E2042;
 
                     + PLB                                  ;86D229|AB      |      ;
                       RTS                                  ;86D22A|60      |      ;
 
         DATA8_86D22B:
                       db $DA,$01,$DE,$01,$E2,$01,$E6,$01   ;86D22B|        |      ;
                       db $5E,$02                           ;86D233|        |008B02;
 
       CODE_FL_86D235:
                       PHB                                  ;86D235|8B      |      ;
                       PHK                                  ;86D236|4B      |      ;
                       PLB                                  ;86D237|AB      |      ;
                       LDA.L HowtoImprove_SubSelection      ;86D238|AFD2667E|7E66D2;
                       ASL A                                ;86D23C|0A      |      ;
                       ADC.L HowtoImprove_SubSelection      ;86D23D|6FD2667E|7E66D2;
                       ASL A                                ;86D241|0A      |      ;
                       ASL A                                ;86D242|0A      |      ;
                       STA.B $00                            ;86D243|8500    |000000;
                       LDA.L HowtoImprove_SubSubSelection   ;86D245|AFD4667E|7E66D4;
                       DEC A                                ;86D249|3A      |      ;
                       STA.B $02                            ;86D24A|8502    |000002;
                       ASL A                                ;86D24C|0A      |      ;
                       CLC                                  ;86D24D|18      |      ;
                       ADC.B $02                            ;86D24E|6502    |000002;
                       CLC                                  ;86D250|18      |      ;
                       ADC.B $00                            ;86D251|6500    |000000;
                       TAX                                  ;86D253|AA      |      ;
                       LDA.L $7E66CE                        ;86D254|AFCE667E|7E66CE;
                       BNE +                                ;86D258|D00C    |86D266;
                       LDA.W CODE_00D290,X                  ;86D25A|BD90D2  |00D290;
                       STA.B $7D                            ;86D25D|857D    |00007D;
                       LDA.W LOOSE_OP_00D28F,X              ;86D25F|BD8FD2  |00D28F;
                       STA.B $7C                            ;86D262|857C    |00007C;
                       BRA ++                               ;86D264|8019    |86D27F;
 
                     + DEC A                                ;86D266|3A      |      ;
                       BNE +                                ;86D267|D00C    |86D275;
                       LDA.W CODE_00D2CC,X                  ;86D269|BDCCD2  |00D2CC;
                       STA.B $7D                            ;86D26C|857D    |00007D;
                       LDA.W LOOSE_OP_00D2CB,X              ;86D26E|BDCBD2  |00D2CB;
                       STA.B $7C                            ;86D271|857C    |00007C;
                       BRA ++                               ;86D273|800A    |86D27F;
 
                     + LDA.W PTR24_86D308,X                 ;86D275|BD08D3  |86D308;
                       STA.B $7D                            ;86D278|857D    |00007D;
                       LDA.W PTR24_86D307,X                 ;86D27A|BD07D3  |86D307;
                       STA.B $7C                            ;86D27D|857C    |00007C;
 
                    ++ LDA.W #$7F00                         ;86D27F|A9007F  |      ;
                       STA.B $80                            ;86D282|8580    |000080;
                       LDA.W #$9D00                         ;86D284|A9009D  |      ;
                       STA.B $7F                            ;86D287|857F    |00007F;
                       JSL.L DecompressResource             ;86D289|2221A480|80A421;
                       PLB                                  ;86D28D|AB      |      ;
                       RTL                                  ;86D28E|6B      |      ;
                       dl DATA8_93E9EB                      ;86D28F|        |93E9EB;
                       dl DATA8_93EA01                      ;86D292|        |93EA01;
                       dl DATA8_93EA17                      ;86D295|        |93EA17;
                       dl DATA8_93EA31                      ;86D298|        |93EA31;
                       dl DATA8_93EAD2                      ;86D29B|        |93EAD2;
                       dl DATA8_93EAE8                      ;86D29E|        |93EAE8;
                       dl DATA8_93EAFE                      ;86D2A1|        |93EAFE;
                       dl DATA8_93EB18                      ;86D2A4|        |93EB18;
                       dl DATA8_93EB89                      ;86D2A7|        |93EB89;
                       dl DATA8_93EB9F                      ;86D2AA|        |93EB9F;
                       dl DATA8_93EBB7                      ;86D2AD|        |93EBB7;
                       dl DATA8_93EBD3                      ;86D2B0|        |93EBD3;
                       dl DATA8_93EA5A                      ;86D2B3|        |93EA5A;
                       dl DATA8_93EA70                      ;86D2B6|        |93EA70;
                       dl DATA8_93EA8E                      ;86D2B9|        |93EA8E;
                       dl DATA8_93EAB4                      ;86D2BC|        |93EAB4;
                       dl DATA8_93EB2E                      ;86D2BF|        |93EB2E;
                       dl DATA8_93EB44                      ;86D2C2|        |93EB44;
                       dl DATA8_93EB5A                      ;86D2C5|        |93EB5A;
                       dl DATA8_93EB73                      ;86D2C8|        |93EB73;
                       dl DATA8_93EBEC                      ;86D2CB|        |93EBEC;
                       dl DATA8_93EC06                      ;86D2CE|        |93EC06;
                       dl DATA8_93EC28                      ;86D2D1|        |93EC28;
                       dl DATA8_93EC4A                      ;86D2D4|        |93EC4A;
                       dl DATA8_93ECCF                      ;86D2D7|        |93ECCF;
                       dl DATA8_93ECED                      ;86D2DA|        |93ECED;
                       dl DATA8_93ED0B                      ;86D2DD|        |93ED0B;
                       dl DATA8_93ED29                      ;86D2E0|        |93ED29;
                       dl DATA8_93EDAB                      ;86D2E3|        |93EDAB;
                       dl DATA8_93EDCD                      ;86D2E6|        |93EDCD;
                       dl DATA8_93EDF3                      ;86D2E9|        |93EDF3;
                       dl DATA8_93EE09                      ;86D2EC|        |93EE09;
                       dl DATA8_93EC60                      ;86D2EF|        |93EC60;
                       dl DATA8_93EC7D                      ;86D2F2|        |93EC7D;
                       dl DATA8_93EC9B                      ;86D2F5|        |93EC9B;
                       dl DATA8_93ECB9                      ;86D2F8|        |93ECB9;
                       dl DATA8_93ED45                      ;86D2FB|        |93ED45;
                       dl DATA8_93ED63                      ;86D2FE|        |93ED63;
                       dl DATA8_93ED7B                      ;86D301|        |93ED7B;
                       dl DATA8_93ED95                      ;86D304|        |93ED95;
         PTR24_86D307:
                       dl DATA8_93EE1F                      ;86D307|        |93EE1F;
                       dl DATA8_93EE49                      ;86D30A|        |93EE49;
                       dl DATA8_93EE80                      ;86D30D|        |93EE80;
                       dl DATA8_93EEBE                      ;86D310|        |93EEBE;
                       dl DATA8_93EF77                      ;86D313|        |93EF77;
                       dl DATA8_93EFAF                      ;86D316|        |93EFAF;
                       dl DATA8_93EFFA                      ;86D319|        |93EFFA;
                       dl DATA8_93F059                      ;86D31C|        |93F059;
                       dl DATA8_93F1EC                      ;86D31F|        |93F1EC;
                       dl DATA8_93F1FE                      ;86D322|        |93F1FE;
                       dl DATA8_93F210                      ;86D325|        |93F210;
                       dl DATA8_93F222                      ;86D328|        |93F222;
                       dl DATA8_93EEE8                      ;86D32B|        |93EEE8;
                       dl DATA8_93EF0D                      ;86D32E|        |93EF0D;
                       dl DATA8_93EF27                      ;86D331|        |93EF27;
                       dl DATA8_93EF4C                      ;86D334|        |93EF4C;
                       dl DATA8_93F0DB                      ;86D337|        |93F0DB;
                       dl DATA8_93F10B                      ;86D33A|        |93F10B;
                       dl DATA8_93F13F                      ;86D33D|        |93F13F;
                       dl DATA8_93F177                      ;86D340|        |93F177;
 
       CODE_FL_86D343:
                       REP #$30                             ;86D343|C230    |      ;
                       LDX.W $0360                          ;86D345|AE6003  |820360;
                       LDA.W $0478,X                        ;86D348|BD7804  |820478;
                       BNE +                                ;86D34B|D003    |86D350;
                       JMP.W CODE_JP_86D3C6                 ;86D34D|4CC6D3  |86D3C6;
 
                     + STZ.W $0474,X                        ;86D350|9E7404  |820474;
                       LDA.W #$000C                         ;86D353|A90C00  |      ;
                       STA.W $03FC                          ;86D356|8DFC03  |8203FC;
                       STZ.B $00                            ;86D359|6400    |000000;
                       LDA.W $0364                          ;86D35B|AD6403  |820364;
                       SEC                                  ;86D35E|38      |      ;
                       SBC.W #$0010                         ;86D35F|E91000  |      ;
                       TAY                                  ;86D362|A8      |      ;
 
                     - LDA.W Board,Y                        ;86D363|B97C0F  |820F7C;
                       AND.W #$000F                         ;86D366|290F00  |      ;
                       CMP.W #$0007                         ;86D369|C90700  |      ;
                       BNE +                                ;86D36C|D001    |86D36F;
                       INX                                  ;86D36E|E8      |      ;
 
                     + LDA.W $0F7E,Y                        ;86D36F|B97E0F  |820F7E;
                       AND.W #$000F                         ;86D372|290F00  |      ;
                       CMP.W #$0007                         ;86D375|C90700  |      ;
                       BNE +                                ;86D378|D001    |86D37B;
                       INX                                  ;86D37A|E8      |      ;
 
                     + LDA.W $0F80,Y                        ;86D37B|B9800F  |820F80;
                       AND.W #$000F                         ;86D37E|290F00  |      ;
                       CMP.W #$0007                         ;86D381|C90700  |      ;
                       BNE +                                ;86D384|D001    |86D387;
                       INX                                  ;86D386|E8      |      ;
 
                     + LDA.W $0F82,Y                        ;86D387|B9820F  |820F82;
                       AND.W #$000F                         ;86D38A|290F00  |      ;
                       CMP.W #$0007                         ;86D38D|C90700  |      ;
                       BNE +                                ;86D390|D001    |86D393;
                       INX                                  ;86D392|E8      |      ;
 
                     + LDA.W $0F84,Y                        ;86D393|B9840F  |820F84;
                       AND.W #$000F                         ;86D396|290F00  |      ;
                       CMP.W #$0007                         ;86D399|C90700  |      ;
                       BNE +                                ;86D39C|D001    |86D39F;
                       INX                                  ;86D39E|E8      |      ;
 
                     + LDA.W $0F86,Y                        ;86D39F|B9860F  |820F86;
                       AND.W #$000F                         ;86D3A2|290F00  |      ;
                       CMP.W #$0007                         ;86D3A5|C90700  |      ;
                       BNE +                                ;86D3A8|D001    |86D3AB;
                       INX                                  ;86D3AA|E8      |      ;
 
                     + DEC.W $03FC                          ;86D3AB|CEFC03  |8203FC;
                       BEQ +                                ;86D3AE|F008    |86D3B8;
                       TYA                                  ;86D3B0|98      |      ;
                       CLC                                  ;86D3B1|18      |      ;
                       ADC.W #$0010                         ;86D3B2|691000  |      ;
                       TAY                                  ;86D3B5|A8      |      ;
                       BRA -                                ;86D3B6|80AB    |86D363;
 
                     + CPX.W #$0009                         ;86D3B8|E00900  |      ;
                       BCC CODE_JP_86D3C6                   ;86D3BB|9009    |86D3C6;
                       LDX.W $0360                          ;86D3BD|AE6003  |000360;
                       LDA.W #$0001                         ;86D3C0|A90100  |      ;
                       STA.W $0474,X                        ;86D3C3|9D7404  |000474;
 
       CODE_JP_86D3C6:
                       RTL                                  ;86D3C6|6B      |      ;
 
       CODE_FL_86D3C7:
                       REP #$30                             ;86D3C7|C230    |      ;
                       LDX.W #$0000                         ;86D3C9|A20000  |      ;
 
       CODE_JP_86D3CC:
                       LDA.W #$00FF                         ;86D3CC|A9FF00  |      ;
                       STA.W $0D7C,X                        ;86D3CF|9D7C0D  |870D7C;
                       STA.W $0E7C,X                        ;86D3D2|9D7C0E  |870E7C;
                       STA.W Board,X                        ;86D3D5|9D7C0F  |870F7C;
                       STA.W $107C,X                        ;86D3D8|9D7C10  |87107C;
                       LDA.W #$0000                         ;86D3DB|A90000  |      ;
                       STA.L $7E66F6,X                      ;86D3DE|9FF6667E|7E66F6;
                       STA.L $7E67F6,X                      ;86D3E2|9FF6677E|7E67F6;
                       STA.L $7E68F6,X                      ;86D3E6|9FF6687E|7E68F6;
                       STA.L $7E69F6,X                      ;86D3EA|9FF6697E|7E69F6;
                       STA.L $7E6AF6,X                      ;86D3EE|9FF66A7E|7E6AF6;
                       STA.L $7E70F6,X                      ;86D3F2|9FF6707E|7E70F6;
                       STA.L $7E71F6,X                      ;86D3F6|9FF6717E|7E71F6;
                       STA.L $7E72F6,X                      ;86D3FA|9FF6727E|7E72F6;
                       STA.L $7E73F6,X                      ;86D3FE|9FF6737E|7E73F6;
                       STA.L $7E74F6,X                      ;86D402|9FF6747E|7E74F6;
                       STA.L $7E7AF6,X                      ;86D406|9FF67A7E|7E7AF6;
                       STA.L $7E7BF6,X                      ;86D40A|9FF67B7E|7E7BF6;
                       STA.W $117C,X                        ;86D40E|9D7C11  |87117C;
                       STA.W $127C,X                        ;86D411|9D7C12  |87127C;
                       STA.W $157C,X                        ;86D414|9D7C15  |87157C;
                       STA.W $167C,X                        ;86D417|9D7C16  |87167C;
                       STA.W $137C,X                        ;86D41A|9D7C13  |87137C;
                       STA.W $147C,X                        ;86D41D|9D7C14  |87147C;
                       STA.W $177C,X                        ;86D420|9D7C17  |87177C;
                       STA.W $187C,X                        ;86D423|9D7C18  |87187C;
                       STA.L $7E7CF6,X                      ;86D426|9FF67C7E|7E7CF6;
                       STA.L $7E7DF6,X                      ;86D42A|9FF67D7E|7E7DF6;
                       STA.L $7E7EF6,X                      ;86D42E|9FF67E7E|7E7EF6;
                       STA.L $7E7FF6,X                      ;86D432|9FF67F7E|7E7FF6;
                       STA.L $7E84F6,X                      ;86D436|9FF6847E|7E84F6;
                       STA.L $7E85F6,X                      ;86D43A|9FF6857E|7E85F6;
                       STA.L $7E80F6,X                      ;86D43E|9FF6807E|7E80F6;
                       STA.L $7E81F6,X                      ;86D442|9FF6817E|7E81F6;
                       STA.L $7E82F6,X                      ;86D446|9FF6827E|7E82F6;
                       STA.L $7E83F6,X                      ;86D44A|9FF6837E|7E83F6;
                       INX                                  ;86D44E|E8      |      ;
                       INX                                  ;86D44F|E8      |      ;
                       CPX.W #$0100                         ;86D450|E00001  |      ;
                       BEQ +                                ;86D453|F003    |86D458;
                       JMP.W CODE_JP_86D3CC                 ;86D455|4CCCD3  |86D3CC;
 
                     + RTL                                  ;86D458|6B      |      ;
 
       CODE_FL_86D459:
                       REP #$30                             ;86D459|C230    |      ;
                       LDX.W #$0032                         ;86D45B|A23200  |      ;
                       LDY.W #$000C                         ;86D45E|A00C00  |      ;
 
                     - STZ.W $0D7C,X                        ;86D461|9E7C0D  |870D7C;
                       STZ.W $0E7C,X                        ;86D464|9E7C0E  |870E7C;
                       STZ.W Board,X                        ;86D467|9E7C0F  |870F7C;
                       STZ.W $107C,X                        ;86D46A|9E7C10  |87107C;
                       STZ.W $0D7E,X                        ;86D46D|9E7E0D  |870D7E;
                       STZ.W $0E7E,X                        ;86D470|9E7E0E  |870E7E;
                       STZ.W $0F7E,X                        ;86D473|9E7E0F  |870F7E;
                       STZ.W $107E,X                        ;86D476|9E7E10  |87107E;
                       STZ.W $0D80,X                        ;86D479|9E800D  |870D80;
                       STZ.W $0E80,X                        ;86D47C|9E800E  |870E80;
                       STZ.W $0F80,X                        ;86D47F|9E800F  |870F80;
                       STZ.W $1080,X                        ;86D482|9E8010  |871080;
                       STZ.W $0D82,X                        ;86D485|9E820D  |870D82;
                       STZ.W $0E82,X                        ;86D488|9E820E  |870E82;
                       STZ.W $0F82,X                        ;86D48B|9E820F  |870F82;
                       STZ.W $1082,X                        ;86D48E|9E8210  |871082;
                       STZ.W $0D84,X                        ;86D491|9E840D  |870D84;
                       STZ.W $0E84,X                        ;86D494|9E840E  |870E84;
                       STZ.W $0F84,X                        ;86D497|9E840F  |870F84;
                       STZ.W $1084,X                        ;86D49A|9E8410  |871084;
                       STZ.W $0D86,X                        ;86D49D|9E860D  |870D86;
                       STZ.W $0E86,X                        ;86D4A0|9E860E  |870E86;
                       STZ.W $0F86,X                        ;86D4A3|9E860F  |870F86;
                       STZ.W $1086,X                        ;86D4A6|9E8610  |871086;
                       TXA                                  ;86D4A9|8A      |      ;
                       CLC                                  ;86D4AA|18      |      ;
                       ADC.W #$0010                         ;86D4AB|691000  |      ;
                       TAX                                  ;86D4AE|AA      |      ;
                       DEY                                  ;86D4AF|88      |      ;
                       BNE -                                ;86D4B0|D0AF    |86D461;
                       RTL                                  ;86D4B2|6B      |      ;
 
       CODE_FL_86D4B3:
                       PHB                                  ;86D4B3|8B      |      ;
                       PHK                                  ;86D4B4|4B      |      ;
                       PLB                                  ;86D4B5|AB      |      ;
                       REP #$30                             ;86D4B6|C230    |      ;
                       STA.W $03FE                          ;86D4B8|8DFE03  |8603FE;
                       STA.B $00                            ;86D4BB|8500    |000000;
                       LDA.W #$0006                         ;86D4BD|A90600  |      ;
                       STA.W $03FC                          ;86D4C0|8DFC03  |8603FC;
                       LDA.W #$0001                         ;86D4C3|A90100  |      ;
                       STA.W $03F4                          ;86D4C6|8DF403  |8603F4;
                       LDY.W $03F6                          ;86D4C9|ACF603  |8603F6;
                       LDA.B ($24),Y                        ;86D4CC|B124    |000024;
                       AND.W #$00FF                         ;86D4CE|29FF00  |      ;
                       CLC                                  ;86D4D1|18      |      ;
                       STA.B $02                            ;86D4D2|8502    |000002;
 
       CODE_JP_86D4D4:
                       LDA.B $02                            ;86D4D4|A502    |000002;
                       BEQ +                                ;86D4D6|F035    |86D50D;
                       LDY.W $03FE                          ;86D4D8|ACFE03  |8603FE;
                       JSL.L CODE_FL_8481CD                 ;86D4DB|22CD8184|8481CD;
                       AND.W #$000F                         ;86D4DF|290F00  |      ;
                       BEQ CODE_JP_86D4D4                   ;86D4E2|F0F0    |86D4D4;
                       CMP.W $0322                          ;86D4E4|CD2203  |860322;
                       BCS CODE_JP_86D4D4                   ;86D4E7|B0EB    |86D4D4;
                       AND.W #$00FF                         ;86D4E9|29FF00  |      ;
                       STA.W Board,Y                        ;86D4EC|997C0F  |860F7C;
                       CMP.W $03F4                          ;86D4EF|CDF403  |8603F4;
                       BEQ CODE_JP_86D4D4                   ;86D4F2|F0E0    |86D4D4;
                       CMP.W $0F7A,Y                        ;86D4F4|D97A0F  |860F7A;
                       BEQ CODE_JP_86D4D4                   ;86D4F7|F0DB    |86D4D4;
                       STA.W $03F4                          ;86D4F9|8DF403  |8603F4;
                       DEC.B $02                            ;86D4FC|C602    |000002;
                       BEQ +                                ;86D4FE|F00D    |86D50D;
                       LDA.W $03FE                          ;86D500|ADFE03  |8603FE;
                       SEC                                  ;86D503|38      |      ;
                       SBC.W #$0010                         ;86D504|E91000  |      ;
                       STA.W $03FE                          ;86D507|8DFE03  |8603FE;
                       JMP.W CODE_JP_86D4D4                 ;86D50A|4CD4D4  |86D4D4;
 
                     + DEC.W $03FC                          ;86D50D|CEFC03  |8603FC;
                       BEQ +                                ;86D510|F01B    |86D52D;
                       LDA.B $00                            ;86D512|A500    |000000;
                       INC A                                ;86D514|1A      |      ;
                       INC A                                ;86D515|1A      |      ;
                       STA.B $00                            ;86D516|8500    |000000;
                       STA.W $03FE                          ;86D518|8DFE03  |8603FE;
                       LDY.W $03F6                          ;86D51B|ACF603  |8603F6;
                       INY                                  ;86D51E|C8      |      ;
                       STY.W $03F6                          ;86D51F|8CF603  |8603F6;
                       LDA.B ($24),Y                        ;86D522|B124    |000024;
                       AND.W #$00FF                         ;86D524|29FF00  |      ;
                       CLC                                  ;86D527|18      |      ;
                       STA.B $02                            ;86D528|8502    |000002;
                       JMP.W CODE_JP_86D4D4                 ;86D52A|4CD4D4  |86D4D4;
 
                     + PLB                                  ;86D52D|AB      |      ;
                       RTL                                  ;86D52E|6B      |      ;
                       db $06,$04,$05,$05,$05,$05,$04,$05   ;86D52F|        |      ;
                       db $06,$05,$05,$05,$05,$05,$05,$05   ;86D537|        |      ;
                       db $04,$06,$05,$06,$05,$06,$03,$05   ;86D53F|        |      ;
                       db $06,$05,$06,$01,$06,$06,$06,$00   ;86D547|        |      ;
                       db $06,$06,$06,$06,$06,$06,$06,$00   ;86D54F|        |      ;
                       db $06,$06,$06,$01,$06,$05,$06,$06   ;86D557|        |      ;
                       db $03,$06,$06,$06,$03,$06,$06,$03   ;86D55F|        |      ;
                       db $06,$06,$06,$03,$06,$04,$06,$06   ;86D567|        |      ;
                       db $02,$06,$06,$05,$06,$06,$01,$06   ;86D56F|        |      ;
                       db $06,$02,$03,$07,$06,$06,$05,$07   ;86D577|        |      ;
                       db $03,$06,$06,$03,$03,$04,$02,$03   ;86D57F|        |      ;
                       db $04,$02,$05,$03,$05,$03,$05,$03   ;86D587|        |      ;
                       db $04,$05,$06,$07,$05,$03,$02,$07   ;86D58F|        |      ;
                       db $08,$08,$05,$06,$06,$07,$08,$09   ;86D597|        |      ;
                       db $05,$07,$03,$03,$05,$06,$03,$04   ;86D59F|        |      ;
                       db $04,$05,$06,$06,$05,$04,$05,$07   ;86D5A7|        |      ;
                       db $07,$07,$06,$04,$04,$07,$0A,$09   ;86D5AF|        |      ;
                       db $07,$05,$08,$08,$07,$0A,$07,$08   ;86D5B7|        |      ;
                       db $06,$04,$05,$06,$05,$04,$06,$05   ;86D5BF|        |      ;
                       db $07,$04,$06,$08,$06,$09,$07,$06   ;86D5C7|        |      ;
                       db $06,$08,$07,$08,$08,$09,$08,$08   ;86D5CF|        |      ;
                       db $08,$09,$0A,$09,$09,$09,$04,$06   ;86D5D7|        |      ;
                       db $05,$06,$05,$04,$05,$07,$06,$07   ;86D5DF|        |      ;
                       db $06,$05,$06,$07,$08,$06,$07,$08   ;86D5E7|        |      ;
                       db $09,$09,$07,$08,$08,$07,$09,$08   ;86D5EF|        |      ;
                       db $0A,$0A,$08,$09                   ;86D5F7|        |      ;
 
       CODE_FL_86D5FB:
                       PHP                                  ;86D5FB|08      |      ;
                       PHB                                  ;86D5FC|8B      |      ;
                       REP #$30                             ;86D5FD|C230    |      ;
                       PEA.W $7E00                          ;86D5FF|F4007E  |837E00;
                       PLB                                  ;86D602|AB      |      ;
                       PLB                                  ;86D603|AB      |      ;
                       STX.B $00                            ;86D604|8600    |000000;
                       ASL A                                ;86D606|0A      |      ;
                       ASL A                                ;86D607|0A      |      ;
                       ASL A                                ;86D608|0A      |      ;
                       ASL A                                ;86D609|0A      |      ;
                       ASL A                                ;86D60A|0A      |      ;
                       ASL A                                ;86D60B|0A      |      ;
                       ASL A                                ;86D60C|0A      |      ;
                       ASL A                                ;86D60D|0A      |      ;
                       STA.B $02                            ;86D60E|8502    |000002;
                       TYA                                  ;86D610|98      |      ;
                       ASL A                                ;86D611|0A      |      ;
                       ASL A                                ;86D612|0A      |      ;
                       ASL A                                ;86D613|0A      |      ;
                       CLC                                  ;86D614|18      |      ;
                       ADC.B $02                            ;86D615|6502    |000002;
                       TAX                                  ;86D617|AA      |      ;
                       LDY.B $00                            ;86D618|A400    |000000;
                       LDA.W $391C,X                        ;86D61A|BD1C39  |7E391C;
                       STA.W $2000,Y                        ;86D61D|990020  |7E2000;
                       LDA.W $391E,X                        ;86D620|BD1E39  |7E391E;
                       STA.W $2002,Y                        ;86D623|990220  |7E2002;
                       LDA.W $3920,X                        ;86D626|BD2039  |7E3920;
                       STA.W $2004,Y                        ;86D629|990420  |7E2004;
                       LDA.W $3922,X                        ;86D62C|BD2239  |7E3922;
                       STA.W $2006,Y                        ;86D62F|990620  |7E2006;
                       LDA.W $395C,X                        ;86D632|BD5C39  |7E395C;
                       STA.W $2040,Y                        ;86D635|994020  |7E2040;
                       LDA.W $395E,X                        ;86D638|BD5E39  |7E395E;
                       STA.W $2042,Y                        ;86D63B|994220  |7E2042;
                       LDA.W $3960,X                        ;86D63E|BD6039  |7E3960;
                       STA.W $2044,Y                        ;86D641|994420  |7E2044;
                       LDA.W $3962,X                        ;86D644|BD6239  |7E3962;
                       STA.W $2046,Y                        ;86D647|994620  |7E2046;
                       LDA.W $399C,X                        ;86D64A|BD9C39  |7E399C;
                       STA.W $2080,Y                        ;86D64D|998020  |7E2080;
                       LDA.W $399E,X                        ;86D650|BD9E39  |7E399E;
                       STA.W $2082,Y                        ;86D653|998220  |7E2082;
                       LDA.W $39A0,X                        ;86D656|BDA039  |7E39A0;
                       STA.W $2084,Y                        ;86D659|998420  |7E2084;
                       LDA.W $39A2,X                        ;86D65C|BDA239  |7E39A2;
                       STA.W $2086,Y                        ;86D65F|998620  |7E2086;
                       LDA.W $39DC,X                        ;86D662|BDDC39  |7E39DC;
                       STA.W $20C0,Y                        ;86D665|99C020  |7E20C0;
                       LDA.W $39DE,X                        ;86D668|BDDE39  |7E39DE;
                       STA.W $20C2,Y                        ;86D66B|99C220  |7E20C2;
                       LDA.W $39E0,X                        ;86D66E|BDE039  |7E39E0;
                       STA.W $20C4,Y                        ;86D671|99C420  |7E20C4;
                       LDA.W $39E2,X                        ;86D674|BDE239  |7E39E2;
                       STA.W $20C6,Y                        ;86D677|99C620  |7E20C6;
                       PLB                                  ;86D67A|AB      |      ;
                       PLP                                  ;86D67B|28      |      ;
                       RTL                                  ;86D67C|6B      |      ;
 
        Common_FadeIn:
                       LDY.W #$0001                         ;86D67D|A00100  |      ;
                       JSL.L DoFadeIn                       ;86D680|22CBAE80|80AECB;
                       BCC +                                ;86D684|9005    |86D68B;
                       REP #$20                             ;86D686|C220    |      ;
                       INC.W Game_State_State               ;86D688|EEA202  |8702A2;
 
                     + REP #$20                             ;86D68B|C220    |      ;
                       RTL                                  ;86D68D|6B      |      ;
 
       CODE_FL_86D68E:
                       PHB                                  ;86D68E|8B      |      ;
                       PEA.W $7E00                          ;86D68F|F4007E  |897E00;
                       PLB                                  ;86D692|AB      |      ;
                       PLB                                  ;86D693|AB      |      ;
                       LDY.W #$6563                         ;86D694|A06365  |      ;
                       JSL.L CODE_FL_849406                 ;86D697|22069484|849406;
                       PLB                                  ;86D69B|AB      |      ;
                       RTL                                  ;86D69C|6B      |      ;
 
       CODE_FL_86D69D:
                       LDA.L $7E660C                        ;86D69D|AF0C667E|7E660C;
                       BMI +                                ;86D6A1|3028    |86D6CB;
                       PHB                                  ;86D6A3|8B      |      ;
                       PEA.W $7E00                          ;86D6A4|F4007E  |897E00;
                       PLB                                  ;86D6A7|AB      |      ;
                       PLB                                  ;86D6A8|AB      |      ;
                       LDY.W #$6563                         ;86D6A9|A06365  |      ;
                       JSL.L CODE_FL_84AD73                 ;86D6AC|2273AD84|84AD73;
                       LDA.L $7E660C                        ;86D6B0|AF0C667E|7E660C;
                       JSL.L CODE_FL_84AE27                 ;86D6B4|2227AE84|84AE27;
                       db $CC,$D6,$86                       ;86D6B8|        |      ;
                       JSL.L CODE_FL_8493FF                 ;86D6BB|22FF9384|8493FF;
                       LDA.L $7E660C                        ;86D6BF|AF0C667E|7E660C;
                       JSL.L CODE_FL_84AE27                 ;86D6C3|2227AE84|84AE27;
                       db $47,$D7,$86                       ;86D6C7|        |      ;
                       PLB                                  ;86D6CA|AB      |      ;
 
                     + RTL                                  ;86D6CB|6B      |      ;
                       db $83,$FB,$88,$83,$FB,$88,$91,$DF   ;86D6CC|        |      ;
                       db $99,$91,$DF,$99,$91,$DF,$99,$91   ;86D6D4|        |      ;
                       db $DF,$99,$91,$DF,$99,$91,$DF,$99   ;86D6DC|        |      ;
                       db $91,$DF,$99,$91,$DF,$99,$91,$DF   ;86D6E4|        |      ;
                       db $99,$73,$E2,$99,$73,$E2,$99,$73   ;86D6EC|        |      ;
                       db $E2,$99,$73,$E2,$99,$73,$E2,$99   ;86D6F4|        |      ;
                       db $73,$E2,$99,$73,$E2,$99,$73,$E2   ;86D6FC|        |      ;
                       db $99,$E8,$A6,$99,$E8,$A6,$99,$E8   ;86D704|        |      ;
                       db $A6,$99,$E8,$A6,$99,$E8,$A6,$99   ;86D70C|        |      ;
                       db $E8,$A6,$99,$E8,$A6,$99,$E8,$A6   ;86D714|        |      ;
                       db $99,$E8,$A6,$99,$E8,$A6,$99,$E8   ;86D71C|        |      ;
                       db $A6,$99,$E8,$A6,$99,$E8,$A6,$99   ;86D724|        |      ;
                       db $4F,$EA,$81                       ;86D72C|        |      ;
                       db $62,$9F,$99                       ;86D72F|        |8670D1;
                       db $9F,$DD,$99                       ;86D732|        |      ;
                       db $62,$9F,$99                       ;86D735|        |8670D7;
                       db $62,$9F,$99,$62,$9F,$99,$62,$9F   ;86D738|        |      ;
                       db $99,$62,$9F,$99                   ;86D740|        |      ;
                       db $62,$9F,$99                       ;86D744|        |8670E6;
                       db $A6,$FB,$88,$AF,$FB,$88,$B7,$DF   ;86D747|        |      ;
                       db $99,$C0,$DF,$99,$C9,$DF,$99,$D2   ;86D74F|        |      ;
                       db $DF,$99,$DB,$DF,$99,$E4,$DF,$99   ;86D757|        |      ;
                       db $ED,$DF,$99,$F6,$DF,$99,$FF,$DF   ;86D75F|        |      ;
                       db $99,$A0,$E2,$99,$A9,$E2,$99,$B2   ;86D767|        |      ;
                       db $E2,$99,$BB,$E2,$99,$C4,$E2,$99   ;86D76F|        |      ;
                       db $CD,$E2,$99,$D6,$E2,$99,$DF,$E2   ;86D777|        |      ;
                       db $99,$F3,$A6,$99,$FC,$A6,$99,$05   ;86D77F|        |      ;
                       db $A7,$99,$0E,$A7,$99,$17,$A7,$99   ;86D787|        |      ;
                       db $20,$A7,$99,$29,$A7,$99,$32,$A7   ;86D78F|        |      ;
                       db $99,$3B,$A7,$99,$44,$A7,$99,$4D   ;86D797|        |      ;
                       db $A7,$99,$56,$A7,$99,$5F,$A7,$99   ;86D79F|        |      ;
                       db $76,$EA,$81                       ;86D7A7|        |      ;
                       db $73,$9F,$99                       ;86D7AA|        |00009F;
                       db $B0,$DD,$99                       ;86D7AD|        |      ;
                       db $7C,$9F,$99                       ;86D7B0|        |86999F;
                       db $85,$9F,$99,$8E,$9F,$99,$97,$9F   ;86D7B3|        |      ;
                       db $99,$A0,$9F,$99                   ;86D7BB|        |      ;
                       db $A9,$9F,$99,$6B                   ;86D7BF|        |      ;
                       LDA.W #$004C                         ;86D7C3|A94C00  |      ;
                       STA.W $198C                          ;86D7C6|8D8C19  |7E198C;
                       RTL                                  ;86D7C9|6B      |      ;
                       LDA.W #$004D                         ;86D7CA|A94D00  |      ;
                       STA.W $198C                          ;86D7CD|8D8C19  |7E198C;
                       RTL                                  ;86D7D0|6B      |      ;
                       LDA.W #$004E                         ;86D7D1|A94E00  |      ;
                       STA.W $198C                          ;86D7D4|8D8C19  |7E198C;
                       RTL                                  ;86D7D7|6B      |      ;
 
       CODE_FL_86D7D8:
                       REP #$20                             ;86D7D8|C220    |      ;
                       LDA.W #$00E1                         ;86D7DA|A9E100  |      ;
                       STA.W $1986                          ;86D7DD|8D8619  |821986;
                       RTL                                  ;86D7E0|6B      |      ;
                       REP #$20                             ;86D7E1|C220    |      ;
                       LDA.W #$0001                         ;86D7E3|A90100  |      ;
                       STA.L $7E66CC                        ;86D7E6|8FCC667E|7E66CC;
                       LDA.W #$0000                         ;86D7EA|A90000  |      ;
                       STA.L $7E66CE                        ;86D7ED|8FCE667E|7E66CE;
                       STA.W Character_1P                   ;86D7F1|8DBA02  |8302BA;
                       BRA +                                ;86D7F4|8028    |86D81E;
                       REP #$20                             ;86D7F6|C220    |      ;
                       LDA.W #$0001                         ;86D7F8|A90100  |      ;
                       STA.L $7E66CC                        ;86D7FB|8FCC667E|7E66CC;
                       LDA.W #$0001                         ;86D7FF|A90100  |      ;
                       STA.L $7E66CE                        ;86D802|8FCE667E|7E66CE;
                       STA.W Character_1P                   ;86D806|8DBA02  |8302BA;
                       BRA +                                ;86D809|8013    |86D81E;
                       REP #$20                             ;86D80B|C220    |      ;
                       LDA.W #$0001                         ;86D80D|A90100  |      ;
                       STA.L $7E66CC                        ;86D810|8FCC667E|7E66CC;
                       LDA.W #$0002                         ;86D814|A90200  |      ;
                       STA.L $7E66CE                        ;86D817|8FCE667E|7E66CE;
                       STA.W Character_1P                   ;86D81B|8DBA02  |8302BA;
 
                     + LDA.W #$0000                         ;86D81E|A90000  |      ;
                       STA.W $02A8                          ;86D821|8DA802  |8302A8;
                       STA.L GameMode                       ;86D824|8FFE387E|7E38FE;
                       LDA.W #$0003                         ;86D828|A90300  |      ;
                       STA.W Game_State                     ;86D82B|8DA002  |8302A0;
                       STZ.W Game_State_State               ;86D82E|9CA202  |8302A2;
                       RTL                                  ;86D831|6B      |      ;
                       PHB                                  ;86D832|8B      |      ;
                       PEA.W $8800                          ;86D833|F40088  |7E8800;
                       PLB                                  ;86D836|AB      |      ;
                       PLB                                  ;86D837|AB      |      ;
                       LDA.L $7E3916                        ;86D838|AF16397E|7E3916;
                       TAX                                  ;86D83C|AA      |      ;
                       LDA.W DATA8_88E42C,X                 ;86D83D|BD2CE4  |88E42C;
                       AND.W #$00FF                         ;86D840|29FF00  |      ;
                       CMP.W #$0080                         ;86D843|C98000  |      ;
                       BNE +                                ;86D846|D007    |86D84F;
                       LDA.W #$0000                         ;86D848|A90000  |      ;
                       STA.L $7E3916                        ;86D84B|8F16397E|7E3916;
 
                     + STA.B $00                            ;86D84F|8500    |000000;
                       LDA.W #$00A4                         ;86D851|A9A400  |      ;
                       STA.B $CF                            ;86D854|85CF    |0000CF;
                       LDA.W #$0050                         ;86D856|A95000  |      ;
                       CLC                                  ;86D859|18      |      ;
                       ADC.B $00                            ;86D85A|6500    |000000;
                       AND.W #$00FF                         ;86D85C|29FF00  |      ;
                       STA.B $D1                            ;86D85F|85D1    |0000D1;
                       LDA.W #$0322                         ;86D861|A92203  |      ;
                       STA.B $D3                            ;86D864|85D3    |0000D3;
                       LDA.W #$0200                         ;86D866|A90002  |      ;
                       STA.B $DA                            ;86D869|85DA    |0000DA;
                       JSL.L CODE_FL_80BC55                 ;86D86B|2255BC80|80BC55;
                       PLB                                  ;86D86F|AB      |      ;
                       RTL                                  ;86D870|6B      |      ;
 
       CODE_FL_86D871:
                       PHP                                  ;86D871|08      |      ;
                       REP #$20                             ;86D872|C220    |      ;
                       LDA.W #$000D                         ;86D874|A90D00  |      ;
                       STA.W Game_State                     ;86D877|8DA002  |8302A0;
                       STZ.W Game_State_State               ;86D87A|9CA202  |8302A2;
                       PLP                                  ;86D87D|28      |      ;
                       RTL                                  ;86D87E|6B      |      ;
 
       CODE_FL_86D87F:
                       PHP                                  ;86D87F|08      |      ;
                       REP #$20                             ;86D880|C220    |      ;
                       LDA.W #$000A                         ;86D882|A90A00  |      ;
                       STA.W Game_State                     ;86D885|8DA002  |8302A0;
                       LDA.W #$0000                         ;86D888|A90000  |      ;
                       STA.L $7E9357                        ;86D88B|8F57937E|7E9357;
                       LDA.W #$0001                         ;86D88F|A90100  |      ;
                       STA.L $7E9347                        ;86D892|8F47937E|7E9347;
                       PLP                                  ;86D896|28      |      ;
                       RTL                                  ;86D897|6B      |      ;
                       PHP                                  ;86D898|08      |      ;
                       REP #$20                             ;86D899|C220    |      ;
                       LDA.W #$0012                         ;86D89B|A91200  |      ;
                       STA.W Game_State                     ;86D89E|8DA002  |7E02A0;
                       STZ.W Game_State_State               ;86D8A1|9CA202  |7E02A2;
                       PLP                                  ;86D8A4|28      |      ;
                       RTL                                  ;86D8A5|6B      |      ;
 
       CODE_FL_86D8A6:
                       PHP                                  ;86D8A6|08      |      ;
                       REP #$20                             ;86D8A7|C220    |      ;
                       LDA.W #$0000                         ;86D8A9|A90000  |      ;
                       BRA +                                ;86D8AC|8026    |86D8D4;
 
 
       CODE_FL_86D8AE:
                       PHP                                  ;86D8AE|08      |      ;
                       REP #$20                             ;86D8AF|C220    |      ;
                       LDA.W #$0001                         ;86D8B1|A90100  |      ;
                       BRA +                                ;86D8B4|801E    |86D8D4;
 
 
       CODE_FL_86D8B6:
                       PHP                                  ;86D8B6|08      |      ;
                       REP #$20                             ;86D8B7|C220    |      ;
                       LDA.W #$0002                         ;86D8B9|A90200  |      ;
                       BRA +                                ;86D8BC|8016    |86D8D4;
 
       CODE_FL_86D8BE:
                       PHP                                  ;86D8BE|08      |      ;
                       REP #$20                             ;86D8BF|C220    |      ;
                       LDA.W #$0003                         ;86D8C1|A90300  |      ;
                       BRA +                                ;86D8C4|800E    |86D8D4;
 
       CODE_FL_86D8C6:
                       PHP                                  ;86D8C6|08      |      ;
                       REP #$20                             ;86D8C7|C220    |      ;
                       LDA.W #$0004                         ;86D8C9|A90400  |      ;
                       BRA +                                ;86D8CC|8006    |86D8D4;
                       PHP                                  ;86D8CE|08      |      ;
                       REP #$20                             ;86D8CF|C220    |      ;
                       LDA.W #$0006                         ;86D8D1|A90600  |      ;
 
                     + STA.L $7E660E                        ;86D8D4|8F0E667E|7E660E;
                       LDA.W #$0017                         ;86D8D8|A91700  |      ;
                       STA.W Game_State                     ;86D8DB|8DA002  |0002A0;
                       STZ.W Game_State_State               ;86D8DE|9CA202  |0002A2;
                       PLP                                  ;86D8E1|28      |      ;
                       RTL                                  ;86D8E2|6B      |      ;
 
       CODE_FL_86D8E3:
                       PHP                                  ;86D8E3|08      |      ;
                       REP #$20                             ;86D8E4|C220    |      ;
                       LDA.W #$0005                         ;86D8E6|A90500  |      ;
                       STA.L $7E660E                        ;86D8E9|8F0E667E|7E660E;
                       LDA.W #$0017                         ;86D8ED|A91700  |      ;
                       STA.W Game_State                     ;86D8F0|8DA002  |0002A0;
                       STZ.W Game_State_State               ;86D8F3|9CA202  |0002A2;
                       PLP                                  ;86D8F6|28      |      ;
                       RTL                                  ;86D8F7|6B      |      ;
 
       CODE_FL_86D8F8:
                       REP #$30                             ;86D8F8|C230    |      ;
                       LDA.L $7E94EC                        ;86D8FA|AFEC947E|7E94EC;
                       STA.L $7EF198                        ;86D8FE|8F98F17E|7EF198;
                       LDA.L $7E94EE                        ;86D902|AFEE947E|7E94EE;
                       STA.L $7EF19A                        ;86D906|8F9AF17E|7EF19A;
                       LDA.L $7E94F0                        ;86D90A|AFF0947E|7E94F0;
                       STA.L $7EF19C                        ;86D90E|8F9CF17E|7EF19C;
                       LDA.L $7E94F2                        ;86D912|AFF2947E|7E94F2;
                       STA.L $7EF19E                        ;86D916|8F9EF17E|7EF19E;
                       LDA.L $7E94F4                        ;86D91A|AFF4947E|7E94F4;
                       STA.L $7EF1A0                        ;86D91E|8FA0F17E|7EF1A0;
                       LDA.L $7E94F6                        ;86D922|AFF6947E|7E94F6;
                       STA.L $7EF1A2                        ;86D926|8FA2F17E|7EF1A2;
                       LDA.L $7E94FE                        ;86D92A|AFFE947E|7E94FE;
                       STA.L $7EF1AA                        ;86D92E|8FAAF17E|7EF1AA;
                       LDA.L $7E9500                        ;86D932|AF00957E|7E9500;
                       STA.L $7EF1AC                        ;86D936|8FACF17E|7EF1AC;
                       LDA.L $7E94F8                        ;86D93A|AFF8947E|7E94F8;
                       STA.L $7EF1A4                        ;86D93E|8FA4F17E|7EF1A4;
                       LDA.L $7E94FA                        ;86D942|AFFA947E|7E94FA;
                       STA.L $7EF1A6                        ;86D946|8FA6F17E|7EF1A6;
                       LDA.L $7E94FC                        ;86D94A|AFFC947E|7E94FC;
                       STA.L $7EF1A8                        ;86D94E|8FA8F17E|7EF1A8;
                       LDA.L $7E94E6                        ;86D952|AFE6947E|7E94E6;
                       STA.L $7EF1AE                        ;86D956|8FAEF17E|7EF1AE;
                       LDA.L $7E9502                        ;86D95A|AF02957E|7E9502;
                       STA.L $7EF1B0                        ;86D95E|8FB0F17E|7EF1B0;
                       LDA.L $7E9504                        ;86D962|AF04957E|7E9504;
                       STA.L $7EF1B2                        ;86D966|8FB2F17E|7EF1B2;
                       LDA.L $7E9506                        ;86D96A|AF06957E|7E9506;
                       STA.L $7EF1B4                        ;86D96E|8FB4F17E|7EF1B4;
                       RTL                                  ;86D972|6B      |      ;
 
       CODE_FL_86D973:
                       REP #$30                             ;86D973|C230    |      ;
                       LDA.L $7E94D8                        ;86D975|AFD8947E|7E94D8;
                       STA.L $7EF1B6                        ;86D979|8FB6F17E|7EF1B6;
                       LDA.L $7E94DA                        ;86D97D|AFDA947E|7E94DA;
                       STA.L $7EF1B8                        ;86D981|8FB8F17E|7EF1B8;
                       LDA.L $7E94DC                        ;86D985|AFDC947E|7E94DC;
                       STA.L $7EF1BA                        ;86D989|8FBAF17E|7EF1BA;
                       LDA.L $7E94DE                        ;86D98D|AFDE947E|7E94DE;
                       STA.L $7EF1BC                        ;86D991|8FBCF17E|7EF1BC;
                       LDA.L $7E94E0                        ;86D995|AFE0947E|7E94E0;
                       STA.L $7EF1BE                        ;86D999|8FBEF17E|7EF1BE;
                       LDA.L $7E94E2                        ;86D99D|AFE2947E|7E94E2;
                       STA.L $7EF1C0                        ;86D9A1|8FC0F17E|7EF1C0;
                       LDA.L $7E94E4                        ;86D9A5|AFE4947E|7E94E4;
                       STA.L $7EF1C2                        ;86D9A9|8FC2F17E|7EF1C2;
                       LDA.L $7E94D6                        ;86D9AD|AFD6947E|7E94D6;
                       STA.L $7EF1C4                        ;86D9B1|8FC4F17E|7EF1C4;
                       LDA.L $7E950E                        ;86D9B5|AF0E957E|7E950E;
                       STA.L $7EF1C6                        ;86D9B9|8FC6F17E|7EF1C6;
                       LDA.L $7E9510                        ;86D9BD|AF10957E|7E9510;
                       STA.L $7EF1C8                        ;86D9C1|8FC8F17E|7EF1C8;
                       LDA.L $7E9512                        ;86D9C5|AF12957E|7E9512;
                       STA.L $7EF1CA                        ;86D9C9|8FCAF17E|7EF1CA;
                       RTL                                  ;86D9CD|6B      |      ;
 
       CODE_FL_86D9CE:
                       REP #$30                             ;86D9CE|C230    |      ;
                       LDA.L $7E9526                        ;86D9D0|AF26957E|7E9526;
                       STA.L $7EF1CC                        ;86D9D4|8FCCF17E|7EF1CC;
                       LDA.L $7E951A                        ;86D9D8|AF1A957E|7E951A;
                       STA.L $7EF1CE                        ;86D9DC|8FCEF17E|7EF1CE;
                       LDA.L $7E951C                        ;86D9E0|AF1C957E|7E951C;
                       STA.L $7EF1D0                        ;86D9E4|8FD0F17E|7EF1D0;
                       LDA.L $7E951E                        ;86D9E8|AF1E957E|7E951E;
                       STA.L $7EF1D2                        ;86D9EC|8FD2F17E|7EF1D2;
                       RTL                                  ;86D9F0|6B      |      ;
                       PHB                                  ;86D9F1|8B      |      ;
                       PHK                                  ;86D9F2|4B      |      ;
                       PLB                                  ;86D9F3|AB      |      ;
                       JSL.L CODE_FL_8B80B5                 ;86D9F4|22B5808B|8B80B5;
                       JSL.L CODE_FL_86EFEA                 ;86D9F8|22EAEF86|86EFEA;
                       JSL.L CODE_FL_838312                 ;86D9FC|22128383|838312;
                       LDA.W #$0001                         ;86DA00|A90100  |      ;
                       STA.L $7E9526                        ;86DA03|8F26957E|7E9526;
                       PLB                                  ;86DA07|AB      |      ;
                       RTL                                  ;86DA08|6B      |      ;
 
       CODE_FL_86DA09:
                       REP #$30                             ;86DA09|C230    |      ;
                       LDA.W Difficulty_1P                  ;86DA0B|ADAC02  |8202AC;
                       CLC                                  ;86DA0E|18      |      ;
                       ADC.W Difficulty_2P                  ;86DA0F|6DAE02  |8202AE;
                       STA.B $1A                            ;86DA12|851A    |00001A;
                       LDA.W #$0002                         ;86DA14|A90200  |      ;
                       STA.B $1C                            ;86DA17|851C    |00001C;
                       JSL.L CODE_FL_80A014                 ;86DA19|2214A080|80A014;
                       LDA.B $1A                            ;86DA1D|A51A    |00001A;
                       DEC A                                ;86DA1F|3A      |      ;
                       ASL A                                ;86DA20|0A      |      ;
                       TAX                                  ;86DA21|AA      |      ;
                       LDA.L UNREACH_8283D3,X               ;86DA22|BFD38382|8283D3;
                       STA.W $0330                          ;86DA26|8D3003  |820330;
                       RTL                                  ;86DA29|6B      |      ;
 
       CODE_FL_86DA2A:
                       REP #$30                             ;86DA2A|C230    |      ;
                       LDA.W $02A8                          ;86DA2C|ADA802  |8202A8;
                       CMP.W #$0000                         ;86DA2F|C90000  |      ;
                       BEQ +                                ;86DA32|F006    |86DA3A;
                       LDX.W $0330                          ;86DA34|AE3003  |820330;
 
                     - DEX                                  ;86DA37|CA      |      ;
                       BPL -                                ;86DA38|10FD    |86DA37;
 
                     + RTL                                  ;86DA3A|6B      |      ;
                       db $5A,$00,$00,$5A,$00,$00,$5A,$00   ;86DA3B|        |      ;
                       db $00,$5A,$00,$00,$5A,$00,$00,$5A   ;86DA43|        |      ;
                       db $00,$00,$5A,$00,$00,$5A,$00,$00   ;86DA4B|        |      ;
                       db $5A,$00,$00,$5A,$00,$00,$5A,$00   ;86DA53|        |      ;
                       db $00,$5A,$00,$00,$5A,$00,$00,$5A   ;86DA5B|        |      ;
                       db $00,$00,$5A,$00,$00,$5A,$00,$00   ;86DA63|        |      ;
                       db $61,$00,$00,$68,$00,$00,$6F,$00   ;86DA6B|        |      ;
                       db $00,$76,$00,$00,$7D,$00,$00,$84   ;86DA73|        |      ;
                       db $00,$00                           ;86DA7B|        |      ;
                       db $8B,$00,$00,$8B,$00,$00,$8B,$00   ;86DA7D|        |      ;
                       db $00,$8B,$00,$00,$8B,$00,$00,$8B   ;86DA85|        |      ;
                       db $00,$00,$8B,$00,$00,$8B,$00,$00   ;86DA8D|        |      ;
                       db $01,$00,$FC,$01,$FC,$20,$32       ;86DA95|        |000000;
                       db $01,$00,$F8,$81,$F8,$21,$32,$01   ;86DA9C|        |      ;
                       db $00,$F8,$81,$F8,$23,$32,$01,$00   ;86DAA4|        |      ;
                       db $F8,$81,$F8,$25,$32,$01,$00,$F8   ;86DAAC|        |      ;
                       db $81,$F8,$27,$32,$01,$00,$F8,$81   ;86DAB4|        |      ;
                       db $F8,$29,$32,$01,$00,$01,$00,$F7   ;86DABC|        |      ;
                       db $2B,$32                           ;86DAC4|        |      ;
 
       CODE_FL_86DAC6:
                       PHP                                  ;86DAC6|08      |      ;
                       PHB                                  ;86DAC7|8B      |      ;
                       PHK                                  ;86DAC8|4B      |      ;
                       PLB                                  ;86DAC9|AB      |      ;
                       REP #$30                             ;86DACA|C230    |      ;
                       JSL.L BlankScreen                    ;86DACC|22F79C80|809CF7;
                       JSL.L CODE_FL_89F147                 ;86DAD0|2247F189|89F147;
                       SEP #$20                             ;86DAD4|E220    |      ;
                       LDA.B #$22                           ;86DAD6|A922    |      ;
                       STA.W $01E6                          ;86DAD8|8DE601  |0001E6;
                       LDA.B #$86                           ;86DADB|A986    |      ;
                       STA.W $01E7                          ;86DADD|8DE701  |0001E7;
                       LDA.B #$E0                           ;86DAE0|A9E0    |      ;
                       STA.W $01E8                          ;86DAE2|8DE801  |0001E8;
                       STA.W $01E9                          ;86DAE5|8DE901  |0001E9;
                       STA.W $01EA                          ;86DAE8|8DEA01  |0001EA;
                       REP #$20                             ;86DAEB|C220    |      ;
                       LDA.W #$00FF                         ;86DAED|A9FF00  |      ;
                       STA.W $036E                          ;86DAF0|8D6E03  |00036E;
 
                     - JSL.L CODE_FL_8481CD                 ;86DAF3|22CD8184|8481CD;
                       AND.W #$00FF                         ;86DAF7|29FF00  |      ;
                       CMP.W #$0006                         ;86DAFA|C90600  |      ;
                       BCS -                                ;86DAFD|B0F4    |86DAF3;
                       STA.W Character_1P                   ;86DAFF|8DBA02  |0002BA;
                       JSL.L StartDecompression             ;86DB02|222DBB80|80BB2D;
                       dl DATA8_93FE9F                      ;86DB06|        |93FE9F;
                       dl $7F5D00                           ;86DB09|        |7F5D00;
                       PHB                                  ;86DB0C|8B      |      ;
                       PHK                                  ;86DB0D|4B      |      ;
                       PLB                                  ;86DB0E|AB      |      ;
                       LDY.W #$DB19                         ;86DB0F|A019DB  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DB12|22CAA080|80A0CA;
                       PLB                                  ;86DB16|AB      |      ;
                       BRA +                                ;86DB17|8008    |86DB21;
 
                       db $00,$5D,$7F,$00,$0E,$80,$00,$34   ;86DB19|        |      ;
 
                     + JSL.L StartDecompression             ;86DB21|222DBB80|80BB2D;
                       dl CompGFX_MenuandOptions            ;86DB25|        |91C0BB;
                       dl $7F5D00                           ;86DB28|        |7F5D00;
                       PHB                                  ;86DB2B|8B      |      ;
                       PHK                                  ;86DB2C|4B      |      ;
                       PLB                                  ;86DB2D|AB      |      ;
                       LDY.W #$DB38                         ;86DB2E|A038DB  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DB31|22CAA080|80A0CA;
                       PLB                                  ;86DB35|AB      |      ;
                       BRA +                                ;86DB36|8008    |86DB40;
 
                       db $00,$5D,$7F,$00,$08,$80,$00,$30   ;86DB38|        |      ;
 
                     + JSL.L CODE_FL_859B0F                 ;86DB40|220F9B85|859B0F;
                       JSL.L StartDecompression             ;86DB44|222DBB80|80BB2D;
                       dl CompGFX_MatchGeneric2             ;86DB48|        |8C9F51;
                       dl $7F5D00                           ;86DB4B|        |7F5D00;
                       PHB                                  ;86DB4E|8B      |      ;
                       PHK                                  ;86DB4F|4B      |      ;
                       PLB                                  ;86DB50|AB      |      ;
                       LDY.W #$DB5B                         ;86DB51|A05BDB  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DB54|22CAA080|80A0CA;
                       PLB                                  ;86DB58|AB      |      ;
                       BRA +                                ;86DB59|8008    |86DB63;
 
                       db $00,$5D,$7F,$00,$20,$80,$00,$00   ;86DB5B|        |      ;
 
                     + JSL.L CODE_FL_859B4D                 ;86DB63|224D9B85|859B4D;
                       JSL.L StartDecompression             ;86DB67|222DBB80|80BB2D;
                       dl UNREACH_97DC58                    ;86DB6B|        |97DC58;
                       dl $7F5D00                           ;86DB6E|        |7F5D00;
                       LDY.W #$0040                         ;86DB71|A04000  |      ;
                       LDX.W #$0000                         ;86DB74|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;86DB77|BF005D7F|7F5D00;
                       STA.L Palette_Buffer,X               ;86DB7B|9FF6867E|7E86F6;
                       INX                                  ;86DB7F|E8      |      ;
                       DEY                                  ;86DB80|88      |      ;
                       INX                                  ;86DB81|E8      |      ;
                       DEY                                  ;86DB82|88      |      ;
                       BNE -                                ;86DB83|D0F2    |86DB77;
                       JSL.L StartDecompression             ;86DB85|222DBB80|80BB2D;
                       dl DATA8_93FE7D                      ;86DB89|        |93FE7D;
                       dl $7F5D00                           ;86DB8C|        |7F5D00;
                       LDY.W #$001E                         ;86DB8F|A01E00  |      ;
                       LDX.W #$0000                         ;86DB92|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;86DB95|BF005D7F|7F5D00;
                       STA.L $7E8818,X                      ;86DB99|9F18887E|7E8818;
                       INX                                  ;86DB9D|E8      |      ;
                       DEY                                  ;86DB9E|88      |      ;
                       INX                                  ;86DB9F|E8      |      ;
                       DEY                                  ;86DBA0|88      |      ;
                       BNE -                                ;86DBA1|D0F2    |86DB95;
                       LDA.W #$75B2                         ;86DBA3|A9B275  |      ;
                       STA.L $7E8778                        ;86DBA6|8F78877E|7E8778;
                       LDA.W #$71AF                         ;86DBAA|A9AF71  |      ;
                       STA.L $7E877A                        ;86DBAD|8F7A877E|7E877A;
                       LDA.W #$698C                         ;86DBB1|A98C69  |      ;
                       STA.L $7E877C                        ;86DBB4|8F7C877E|7E877C;
                       LDA.W #$6589                         ;86DBB8|A98965  |      ;
                       STA.L $7E877E                        ;86DBBB|8F7E877E|7E877E;
                       JSL.L CODE_FL_859B8B                 ;86DBBF|228B9B85|859B8B;
                       JSL.L CODE_FL_859BC8                 ;86DBC3|22C89B85|859BC8;
                       JSL.L CODE_FL_859D1A                 ;86DBC7|221A9D85|859D1A;
                       JSL.L CODE_FL_89F531                 ;86DBCB|2231F589|89F531;
                       JSL.L StartDecompression             ;86DBCF|222DBB80|80BB2D;
                       dl DATA8_91FB7B                      ;86DBD3|        |91FB7B;
                       dl $7F5D00                           ;86DBD6|        |7F5D00;
                       LDY.W #$0800                         ;86DBD9|A00008  |      ;
                       LDX.W #$0000                         ;86DBDC|A20000  |      ;
 
                     - LDA.L $7F5D00,X                      ;86DBDF|BF005D7F|7F5D00;
                       AND.W #$E3FF                         ;86DBE3|29FFE3  |      ;
                       ORA.W #$1000                         ;86DBE6|090010  |      ;
                       STA.L $7E2800,X                      ;86DBE9|9F00287E|7E2800;
                       INX                                  ;86DBED|E8      |      ;
                       INX                                  ;86DBEE|E8      |      ;
                       DEY                                  ;86DBEF|88      |      ;
                       DEY                                  ;86DBF0|88      |      ;
                       BNE -                                ;86DBF1|D0EC    |86DBDF;
                       JSL.L CODE_FL_859C7F                 ;86DBF3|227F9C85|859C7F;
                       SEP #$20                             ;86DBF7|E220    |      ;
                       LDA.B #$43                           ;86DBF9|A943    |      ;
                       STA.W DMA7PARAM                      ;86DBFB|8D7043  |004370;
                       LDA.B #$21                           ;86DBFE|A921    |      ;
                       STA.W DMA7REG                        ;86DC00|8D7143  |004371;
                       LDA.B #$09                           ;86DC03|A909    |      ;
                       STA.W DMA7ADDRL                      ;86DC05|8D7243  |004372;
                       LDA.B #$02                           ;86DC08|A902    |      ;
                       STA.W DMA7ADDRM                      ;86DC0A|8D7343  |004373;
                       LDA.B #$00                           ;86DC0D|A900    |      ;
                       STA.W DMA7ADDRH                      ;86DC0F|8D7443  |004374;
                       LDA.B #$7E                           ;86DC12|A97E    |      ;
                       STA.W HDMA7BANK                      ;86DC14|8D7743  |004377;
                       REP #$20                             ;86DC17|C220    |      ;
                       JSL.L CODE_FL_80B38F                 ;86DC19|228FB380|80B38F;
                       SEP #$20                             ;86DC1D|E220    |      ;
                       LDA.B #$00                           ;86DC1F|A900    |      ;
                       STA.W DMA6PARAM                      ;86DC21|8D6043  |004360;
                       LDA.B #$08                           ;86DC24|A908    |      ;
                       STA.W DMA6REG                        ;86DC26|8D6143  |004361;
                       LDA.B #$A7                           ;86DC29|A9A7    |      ;
                       STA.W DMA6ADDRL                      ;86DC2B|8D6243  |004362;
                       LDA.B #$DD                           ;86DC2E|A9DD    |      ;
                       STA.W DMA6ADDRM                      ;86DC30|8D6343  |004363;
                       LDA.B #$86                           ;86DC33|A986    |      ;
                       STA.W DMA6ADDRH                      ;86DC35|8D6443  |004364;
                       REP #$20                             ;86DC38|C220    |      ;
                       LDY.W #$0010                         ;86DC3A|A01000  |      ;
                       LDX.W #$0000                         ;86DC3D|A20000  |      ;
 
                     - LDA.L DATA8_86DDAE,X                 ;86DC40|BFAEDD86|86DDAE;
                       STA.L $7E5321,X                      ;86DC44|9F21537E|7E5321;
                       INX                                  ;86DC48|E8      |      ;
                       DEY                                  ;86DC49|88      |      ;
                       INX                                  ;86DC4A|E8      |      ;
                       DEY                                  ;86DC4B|88      |      ;
                       BNE -                                ;86DC4C|D0F2    |86DC40;
                       SEP #$20                             ;86DC4E|E220    |      ;
                       LDA.B #$03                           ;86DC50|A903    |      ;
                       STA.W DMA5PARAM                      ;86DC52|8D5043  |004350;
                       LDA.B #$0F                           ;86DC55|A90F    |      ;
                       STA.W DMA5REG                        ;86DC57|8D5143  |004351;
                       LDA.B #$21                           ;86DC5A|A921    |      ;
                       STA.W DMA5ADDRL                      ;86DC5C|8D5243  |004352;
                       LDA.B #$53                           ;86DC5F|A953    |      ;
                       STA.W DMA5ADDRM                      ;86DC61|8D5343  |004353;
                       LDA.B #$7E                           ;86DC64|A97E    |      ;
                       STA.W DMA5ADDRH                      ;86DC66|8D5443  |004354;
                       REP #$20                             ;86DC69|C220    |      ;
                       SEP #$20                             ;86DC6B|E220    |      ;
                       LDA.B #$00                           ;86DC6D|A900    |      ;
                       STA.W DMA4PARAM                      ;86DC6F|8D4043  |004340;
                       LDA.B #$32                           ;86DC72|A932    |      ;
                       STA.W DMA4REG                        ;86DC74|8D4143  |004341;
                       LDA.B #$32                           ;86DC77|A932    |      ;
                       STA.W DMA4ADDRL                      ;86DC79|8D4243  |004342;
                       LDA.B #$DD                           ;86DC7C|A9DD    |      ;
                       STA.W DMA4ADDRM                      ;86DC7E|8D4343  |004343;
                       LDA.B #$86                           ;86DC81|A986    |      ;
                       STA.W DMA4ADDRH                      ;86DC83|8D4443  |004344;
                       REP #$20                             ;86DC86|C220    |      ;
                       SEP #$20                             ;86DC88|E220    |      ;
                       LDA.B #$F0                           ;86DC8A|A9F0    |      ;
                       STA.W $021E                          ;86DC8C|8D1E02  |00021E;
                       REP #$20                             ;86DC8F|C220    |      ;
                       PHB                                  ;86DC91|8B      |      ;
                       PHK                                  ;86DC92|4B      |      ;
                       PLB                                  ;86DC93|AB      |      ;
                       LDY.W #$DC9E                         ;86DC94|A09EDC  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DC97|22CAA080|80A0CA;
                       PLB                                  ;86DC9B|AB      |      ;
                       BRA +                                ;86DC9C|8008    |86DCA6;
 
                       db $00,$20,$7E,$00,$08,$80,$00,$70   ;86DC9E|        |      ;
 
                     + PHB                                  ;86DCA6|8B      |      ;
                       PHK                                  ;86DCA7|4B      |      ;
                       PLB                                  ;86DCA8|AB      |      ;
                       LDY.W #$DCB3                         ;86DCA9|A0B3DC  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DCAC|22CAA080|80A0CA;
                       PLB                                  ;86DCB0|AB      |      ;
                       BRA +                                ;86DCB1|8008    |86DCBB;
 
                       db $00,$28,$7E,$00,$08,$80,$00,$78   ;86DCB3|        |      ;
 
                     + PHB                                  ;86DCBB|8B      |      ;
                       PHK                                  ;86DCBC|4B      |      ;
                       PLB                                  ;86DCBD|AB      |      ;
                       LDY.W #$DCC8                         ;86DCBE|A0C8DC  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DCC1|22CAA080|80A0CA;
                       PLB                                  ;86DCC5|AB      |      ;
                       BRA +                                ;86DCC6|8008    |86DCD0;
 
                       db $00,$30,$7E,$00,$08,$80,$00,$68   ;86DCC8|        |      ;
 
                     + PHB                                  ;86DCD0|8B      |      ;
                       PHK                                  ;86DCD1|4B      |      ;
                       PLB                                  ;86DCD2|AB      |      ;
                       LDY.W #$DCDD                         ;86DCD3|A0DDDC  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;86DCD6|227FA080|80A07F;
                       PLB                                  ;86DCDA|AB      |      ;
                       BRA +                                ;86DCDB|8006    |86DCE3;
 
                       db $F6,$86,$7E,$00,$02,$00           ;86DCDD|        |      ;
 
                     + LDX.W #$0462                         ;86DCE3|A26204  |      ;
                       LDA.W #$0000                         ;86DCE6|A90000  |      ;
 
                     - STA.L $7E8EDA,X                      ;86DCE9|9FDA8E7E|7E8EDA;
                       DEX                                  ;86DCED|CA      |      ;
                       BNE -                                ;86DCEE|D0F9    |86DCE9;
                       STA.L $7E8EDA                        ;86DCF0|8FDA8E7E|7E8EDA;
                       JSL.L CODE_FL_88EA80                 ;86DCF4|2280EA88|88EA80;
                       PHP                                  ;86DCF8|08      |      ;
                       REP #$30                             ;86DCF9|C230    |      ;
                       LDA.W Character_1P                   ;86DCFB|ADBA02  |0002BA;
                       ASL A                                ;86DCFE|0A      |      ;
                       CLC                                  ;86DCFF|18      |      ;
                       ADC.W Character_1P                   ;86DD00|6DBA02  |0002BA;
                       TAX                                  ;86DD03|AA      |      ;
                       LDA.W DATA8_00DDBE,X                 ;86DD04|BDBEDD  |00DDBE;
                       STA.B $00                            ;86DD07|8500    |000000;
                       LDA.W DATA8_00DDBF,X                 ;86DD09|BDBFDD  |00DDBF;
                       STA.B $01                            ;86DD0C|8501    |000001;
                       SEP #$20                             ;86DD0E|E220    |      ;
                       LDA.B #$86                           ;86DD10|A986    |      ;
                       PHA                                  ;86DD12|48      |      ;
                       REP #$20                             ;86DD13|C220    |      ;
                       LDA.W #$DD1B                         ;86DD15|A91BDD  |      ;
                       PHA                                  ;86DD18|48      |      ;
                       JML.W [$0000]                        ;86DD19|DC0000  |000000;
 
                       PLP                                  ;86DD1C|28      |      ;
                       LDA.W #$0001                         ;86DD1D|A90100  |      ;
                       STA.W $0358                          ;86DD20|8D5803  |000358;
                       LDA.W #$0019                         ;86DD23|A91900  |      ;
                       STA.W $199C                          ;86DD26|8D9C19  |00199C;
                       LDA.W #$00D1                         ;86DD29|A9D100  |      ;
                       STA.W $1986                          ;86DD2C|8D8619  |001986;
                       PLB                                  ;86DD2F|AB      |      ;
                       PLP                                  ;86DD30|28      |      ;
                       RTL                                  ;86DD31|6B      |      ;
 
                       db $02,$FF,$02,$FF,$02,$FF,$02,$FE   ;86DD32|        |      ;
                       db $02,$FD,$02,$FC,$02,$FB,$02,$F8   ;86DD3A|        |      ;
                       db $02,$F6,$02,$F4,$02,$F2,$02,$F0   ;86DD42|        |      ;
                       db $02,$EF,$02,$EE,$02,$ED,$02,$EC   ;86DD4A|        |      ;
                       db $02,$EB,$02,$EA,$02,$E9,$02,$E8   ;86DD52|        |      ;
                       db $02,$E7,$02,$E6,$02,$E5,$02,$E4   ;86DD5A|        |      ;
                       db $02,$E3,$02,$E2,$02,$E1,$02,$E0   ;86DD62|        |      ;
                       db $40,$E0,$38,$E0,$02,$E0,$02,$E1   ;86DD6A|        |      ;
                       db $02,$E2,$02,$E3,$02,$E4,$02,$E5   ;86DD72|        |      ;
                       db $02,$E6,$02,$E7,$02,$E8,$02,$E9   ;86DD7A|        |      ;
                       db $02,$EA,$02,$EB,$02,$EC,$02,$ED   ;86DD82|        |      ;
                       db $02,$EE,$02,$EF,$02,$F0,$02,$F2   ;86DD8A|        |      ;
                       db $02,$F4,$02,$F6,$02,$F8,$02,$FB   ;86DD92|        |      ;
                       db $02,$FC,$02,$FD,$02,$FE,$02,$FF   ;86DD9A|        |      ;
                       db $02,$FF,$02,$FF,$00,$38,$78,$77   ;86DDA2|        |      ;
                       db $7D,$50,$78,$00                   ;86DDAA|        |      ;
 
         DATA8_86DDAE:
                       db $38,$00,$00,$00,$00,$77,$00,$00   ;86DDAE|        |      ;
                       db $00,$00,$50,$00,$00,$00,$00,$00   ;86DDB6|        |      ;
                       db $47,$F2,$89,$48,$F2,$89,$49,$F2   ;86DDBE|        |      ;
                       db $89,$4A,$F2,$89,$52,$F2,$89,$53   ;86DDC6|        |      ;
                       db $F2,$89                           ;86DDCE|        |      ;
 
       CODE_FL_86DDD0:
                       PHP                                  ;86DDD0|08      |      ;
                       PHB                                  ;86DDD1|8B      |      ;
                       PHK                                  ;86DDD2|4B      |      ;
                       PLB                                  ;86DDD3|AB      |      ;
                       REP #$30                             ;86DDD4|C230    |      ;
                       LDA.L $7E935B                        ;86DDD6|AF5B937E|7E935B;
                       INC A                                ;86DDDA|1A      |      ;
                       STA.L $7E935B                        ;86DDDB|8F5B937E|7E935B;
                       LDA.L $7E935B                        ;86DDDF|AF5B937E|7E935B;
                       LSR A                                ;86DDE3|4A      |      ;
                       BCC +                                ;86DDE4|9024    |86DE0A;
                       LDA.L $7E5322                        ;86DDE6|AF22537E|7E5322;
                       INC A                                ;86DDEA|1A      |      ;
                       STA.L $7E5322                        ;86DDEB|8F22537E|7E5322;
                       LDA.L $7E5324                        ;86DDEF|AF24537E|7E5324;
                       DEC A                                ;86DDF3|3A      |      ;
                       STA.L $7E5324                        ;86DDF4|8F24537E|7E5324;
                       LDA.L $7E532C                        ;86DDF8|AF2C537E|7E532C;
                       INC A                                ;86DDFC|1A      |      ;
                       STA.L $7E532C                        ;86DDFD|8F2C537E|7E532C;
                       LDA.L $7E532E                        ;86DE01|AF2E537E|7E532E;
                       DEC A                                ;86DE05|3A      |      ;
                       STA.L $7E532E                        ;86DE06|8F2E537E|7E532E;
 
                     + LDA.W #$0001                         ;86DE0A|A90100  |      ;
                       STA.L $7E6495                        ;86DE0D|8F95647E|7E6495;
                       LDA.W #$0000                         ;86DE11|A90000  |      ;
                       STA.L $7E9444                        ;86DE14|8F44947E|7E9444;
                       JSL.L CODE_FL_88ECC3                 ;86DE18|22C3EC88|88ECC3;
                       PHB                                  ;86DE1C|8B      |      ;
                       PHK                                  ;86DE1D|4B      |      ;
                       PLB                                  ;86DE1E|AB      |      ;
                       LDY.W #$DE29                         ;86DE1F|A029DE  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DE22|22CAA080|80A0CA;
                       PLB                                  ;86DE26|AB      |      ;
                       BRA +                                ;86DE27|8008    |86DE31;
 
                       db $00,$28,$7E,$00,$08,$80,$00,$78   ;86DE29|        |      ;
 
                     + PLB                                  ;86DE31|AB      |      ;
                       PLP                                  ;86DE32|28      |      ;
                       RTL                                  ;86DE33|6B      |      ;
 
 
GameState_AfterGameHint:
                       PHP                                  ;86DE34|08      |      ;
                       PHK                                  ;86DE35|4B      |      ;
                       PLB                                  ;86DE36|AB      |      ;
                       REP #$30                             ;86DE37|C230    |      ;
                       LDA.W Game_State_State               ;86DE39|ADA202  |0002A2;
                       ASL A                                ;86DE3C|0A      |      ;
                       TAX                                  ;86DE3D|AA      |      ;
                       JSR.W (AfterGameHint_Pointers,X)     ;86DE3E|FC43DE  |86DE43;
                       PLP                                  ;86DE41|28      |      ;
                       RTL                                  ;86DE42|6B      |      ;
AfterGameHint_Pointers:
                       dw AfterGameHint_Init                ;86DE43|        |86DE4B;
                       dw AfterGameHint_FadeIn              ;86DE45|        |86E051;
                       dw AfterGameHint_MainLoop            ;86DE47|        |86E056;
                       dw AfterGameHint_FadeOut             ;86DE49|        |86E092;
 
   AfterGameHint_Init:
                       JSL.L BlankScreen                    ;86DE4B|22F79C80|809CF7;
                       JSL.L CODE_FL_809C8A                 ;86DE4F|228A9C80|809C8A;
                       JSL.L CODE_FL_809E38                 ;86DE53|22389E80|809E38;
                       LDA.W #$0000                         ;86DE57|A90000  |      ;
                       JSL.L CODE_FL_80A1CF                 ;86DE5A|22CFA180|80A1CF;
                       LDA.W #$0000                         ;86DE5E|A90000  |      ;
                       JSL.L CODE_FL_80A1E0                 ;86DE61|22E0A180|80A1E0;
                       LDA.W #$0000                         ;86DE65|A90000  |      ;
                       JSL.L CODE_FL_80A1F1                 ;86DE68|22F1A180|80A1F1;
                       JSL.L CODE_FL_80A145                 ;86DE6C|2245A180|80A145;
                       JSR.W CODE_FN_86E0B1                 ;86DE70|20B1E0  |86E0B1;
                       JSL.L StartDecompression             ;86DE73|222DBB80|80BB2D;
                       dl CompGFX_MenuandOptions            ;86DE77|        |91C0BB;
                       dl $7F5D00                           ;86DE7A|        |7F5D00;
                       PHB                                  ;86DE7D|8B      |      ;
                       PHK                                  ;86DE7E|4B      |      ;
                       PLB                                  ;86DE7F|AB      |      ;
                       LDY.W #$DE8A                         ;86DE80|A08ADE  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DE83|22CAA080|80A0CA;
                       PLB                                  ;86DE87|AB      |      ;
                       BRA +                                ;86DE88|8008    |86DE92;
                       db $00,$5D,$7F,$00,$08,$80,$00,$30   ;86DE8A|        |      ;
 
                     + JSL.L StartDecompression             ;86DE92|222DBB80|80BB2D;
                       dl DATA8_91FB7B                      ;86DE96|        |91FB7B;
                       dl $7E2800                           ;86DE99|        |7E2800;
                       PHB                                  ;86DE9C|8B      |      ;
                       PHK                                  ;86DE9D|4B      |      ;
                       PLB                                  ;86DE9E|AB      |      ;
                       LDY.W #$DEA9                         ;86DE9F|A0A9DE  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DEA2|22CAA080|80A0CA;
                       PLB                                  ;86DEA6|AB      |      ;
                       BRA +                                ;86DEA7|8008    |86DEB1;
                       db $00,$28,$7E,$00,$08,$80,$00,$78   ;86DEA9|        |      ;
 
                     + JSL.L StartDecompression             ;86DEB1|222DBB80|80BB2D;
                       dl DATA8_93FD29                      ;86DEB5|        |93FD29;
                       dl $7F5D00                           ;86DEB8|        |7F5D00;
                       LDY.W #$001E                         ;86DEBB|A01E00  |      ;
                       LDX.W #$0000                         ;86DEBE|A20000  |      ;
 
                     - LDA.L $7F5D02,X                      ;86DEC1|BF025D7F|7F5D02;
                       STA.L $7E86F8,X                      ;86DEC5|9FF8867E|7E86F8;
                       INX                                  ;86DEC9|E8      |      ;
                       DEY                                  ;86DECA|88      |      ;
                       INX                                  ;86DECB|E8      |      ;
                       DEY                                  ;86DECC|88      |      ;
                       BNE -                                ;86DECD|D0F2    |86DEC1;
                       LDY.W #$000C                         ;86DECF|A00C00  |      ;
                       LDX.W #$0000                         ;86DED2|A20000  |      ;
 
                     - LDA.L $7F5D22,X                      ;86DED5|BF225D7F|7F5D22;
                       STA.L $7E8718,X                      ;86DED9|9F18877E|7E8718;
                       INX                                  ;86DEDD|E8      |      ;
                       DEY                                  ;86DEDE|88      |      ;
                       INX                                  ;86DEDF|E8      |      ;
                       DEY                                  ;86DEE0|88      |      ;
                       BNE -                                ;86DEE1|D0F2    |86DED5;
                       LDY.W #$000C                         ;86DEE3|A00C00  |      ;
                       LDX.W #$0000                         ;86DEE6|A20000  |      ;
 
                     - LDA.L $7F5D42,X                      ;86DEE9|BF425D7F|7F5D42;
                       STA.L $7E8738,X                      ;86DEED|9F38877E|7E8738;
                       INX                                  ;86DEF1|E8      |      ;
                       DEY                                  ;86DEF2|88      |      ;
                       INX                                  ;86DEF3|E8      |      ;
                       DEY                                  ;86DEF4|88      |      ;
                       BNE -                                ;86DEF5|D0F2    |86DEE9;
                       LDA.W #$7ECD                         ;86DEF7|A9CD7E  |      ;
                       STA.L $7E87D8                        ;86DEFA|8FD8877E|7E87D8;
                       LDA.W #$7E6A                         ;86DEFE|A96A7E  |      ;
                       STA.L $7E87DA                        ;86DF01|8FDA877E|7E87DA;
                       LDA.W #$7A06                         ;86DF05|A9067A  |      ;
                       STA.L $7E87DC                        ;86DF08|8FDC877E|7E87DC;
                       LDA.W #$7582                         ;86DF0C|A98275  |      ;
                       STA.L $7E87DE                        ;86DF0F|8FDE877E|7E87DE;
                       SEP #$20                             ;86DF13|E220    |      ;
                       STZ.W $021E                          ;86DF15|9C1E02  |00021E;
                       REP #$20                             ;86DF18|C220    |      ;
                       LDA.W #$0000                         ;86DF1A|A90000  |      ;
                       STA.L $7E8F50                        ;86DF1D|8F508F7E|7E8F50;
                       LDA.L $7E660E                        ;86DF21|AF0E667E|7E660E;
                       TAX                                  ;86DF25|AA      |      ;
                       LDA.W DATA8_00DF88,X                 ;86DF26|BD88DF  |00DF88;
                       AND.W #$00FF                         ;86DF29|29FF00  |      ;
                       STA.L $7E660C                        ;86DF2C|8F0C667E|7E660C;
                       JSL.L CODE_FL_86D69D                 ;86DF30|229DD686|86D69D;
                       JSR.W CODE_FN_86DF8F                 ;86DF34|208FDF  |86DF8F;
                       PHB                                  ;86DF37|8B      |      ;
                       PEA.W $7E00                          ;86DF38|F4007E  |007E00;
                       PLB                                  ;86DF3B|AB      |      ;
                       PLB                                  ;86DF3C|AB      |      ;
                       LDY.W #$6563                         ;86DF3D|A06365  |      ;
                       JSL.L CODE_FL_8493FF                 ;86DF40|22FF9384|8493FF;
                       PLB                                  ;86DF44|AB      |      ;
                       LDA.W #$0000                         ;86DF45|A90000  |      ;
                       STA.L $7E6495                        ;86DF48|8F95647E|7E6495;
                       LDA.W #$0002                         ;86DF4C|A90200  |      ;
                       STA.W $199C                          ;86DF4F|8D9C19  |00199C;
                       LDA.W #$00D1                         ;86DF52|A9D100  |      ;
                       STA.W $1986                          ;86DF55|8D8619  |001986;
                       INC.W Game_State_State               ;86DF58|EEA202  |0002A2;
                       JSL.L CODE_FL_809D0B                 ;86DF5B|220B9D80|809D0B;
                       PHB                                  ;86DF5F|8B      |      ;
                       PHK                                  ;86DF60|4B      |      ;
                       PLB                                  ;86DF61|AB      |      ;
                       LDY.W #$DF6C                         ;86DF62|A06CDF  |      ;
                       JSL.L DMA_QueueVRAMCommand           ;86DF65|22CAA080|80A0CA;
                       PLB                                  ;86DF69|AB      |      ;
                       BRA +                                ;86DF6A|8008    |86DF74;
                       db $00,$20,$7E,$C0,$07,$80,$00,$70   ;86DF6C|        |      ;
 
                     + PHB                                  ;86DF74|8B      |      ;
                       PHK                                  ;86DF75|4B      |      ;
                       PLB                                  ;86DF76|AB      |      ;
                       LDY.W #$DF81                         ;86DF77|A081DF  |      ;
                       JSL.L DMA_QueueCGRAMCommand          ;86DF7A|227FA080|80A07F;
                       PLB                                  ;86DF7E|AB      |      ;
                       BRA +                                ;86DF7F|8006    |86DF87;
                       db $F6,$86,$7E,$00,$02,$00           ;86DF81|        |      ;
 
                     + RTS                                  ;86DF87|60      |      ;
                       db $21,$23,$24,$25,$26,$27,$28       ;86DF88|        |      ;
 
       CODE_FN_86DF8F:
                       STZ.B $00                            ;86DF8F|6400    |000000;
                       LDA.W #$0011                         ;86DF91|A91100  |      ;
                       STA.W $03FC                          ;86DF94|8DFC03  |0003FC;
                       LDX.W #$01D2                         ;86DF97|A2D201  |      ;
 
       CODE_JP_86DF9A:
                       LDA.W #$0140                         ;86DF9A|A94001  |      ;
                       CLC                                  ;86DF9D|18      |      ;
                       ADC.B $00                            ;86DF9E|6500    |000000;
                       STA.L $7E2000,X                      ;86DFA0|9F00207E|7E2000;
                       LDA.W #$0141                         ;86DFA4|A94101  |      ;
                       CLC                                  ;86DFA7|18      |      ;
                       ADC.B $00                            ;86DFA8|6500    |000000;
                       STA.L $7E2002,X                      ;86DFAA|9F02207E|7E2002;
                       LDA.W #$0142                         ;86DFAE|A94201  |      ;
                       CLC                                  ;86DFB1|18      |      ;
                       ADC.B $00                            ;86DFB2|6500    |000000;
                       STA.L $7E2004,X                      ;86DFB4|9F04207E|7E2004;
                       LDA.W #$0143                         ;86DFB8|A94301  |      ;
                       CLC                                  ;86DFBB|18      |      ;
                       ADC.B $00                            ;86DFBC|6500    |000000;
                       STA.L $7E2006,X                      ;86DFBE|9F06207E|7E2006;
                       LDA.W #$0144                         ;86DFC2|A94401  |      ;
                       CLC                                  ;86DFC5|18      |      ;
                       ADC.B $00                            ;86DFC6|6500    |000000;
                       STA.L $7E2008,X                      ;86DFC8|9F08207E|7E2008;
                       LDA.W #$0145                         ;86DFCC|A94501  |      ;
                       CLC                                  ;86DFCF|18      |      ;
                       ADC.B $00                            ;86DFD0|6500    |000000;
                       STA.L $7E200A,X                      ;86DFD2|9F0A207E|7E200A;
                       LDA.W #$0146                         ;86DFD6|A94601  |      ;
                       CLC                                  ;86DFD9|18      |      ;
                       ADC.B $00                            ;86DFDA|6500    |000000;
                       STA.L $7E200C,X                      ;86DFDC|9F0C207E|7E200C;
                       LDA.W #$0147                         ;86DFE0|A94701  |      ;
                       CLC                                  ;86DFE3|18      |      ;
                       ADC.B $00                            ;86DFE4|6500    |000000;
                       STA.L $7E200E,X                      ;86DFE6|9F0E207E|7E200E;
                       LDA.W #$0148                         ;86DFEA|A94801  |      ;
                       CLC                                  ;86DFED|18      |      ;
                       ADC.B $00                            ;86DFEE|6500    |000000;
                       STA.L $7E2010,X                      ;86DFF0|9F10207E|7E2010;
                       LDA.W #$0149                         ;86DFF4|A94901  |      ;
                       CLC                                  ;86DFF7|18      |      ;
                       ADC.B $00                            ;86DFF8|6500    |000000;
                       STA.L $7E2012,X                      ;86DFFA|9F12207E|7E2012;
                       LDA.W #$014A                         ;86DFFE|A94A01  |      ;
                       CLC                                  ;86E001|18      |      ;
                       ADC.B $00                            ;86E002|6500    |000000;
                       STA.L $7E2014,X                      ;86E004|9F14207E|7E2014;
                       LDA.W #$014B                         ;86E008|A94B01  |      ;
                       CLC                                  ;86E00B|18      |      ;
                       ADC.B $00                            ;86E00C|6500    |000000;
                       STA.L $7E2016,X                      ;86E00E|9F16207E|7E2016;
                       LDA.W #$014C                         ;86E012|A94C01  |      ;
                       CLC                                  ;86E015|18      |      ;
                       ADC.B $00                            ;86E016|6500    |000000;
                       STA.L $7E2018,X                      ;86E018|9F18207E|7E2018;
                       LDA.W #$014D                         ;86E01C|A94D01  |      ;
                       CLC                                  ;86E01F|18      |      ;
                       ADC.B $00                            ;86E020|6500    |000000;
                       STA.L $7E201A,X                      ;86E022|9F1A207E|7E201A;
                       LDA.W #$014E                         ;86E026|A94E01  |      ;
                       CLC                                  ;86E029|18      |      ;
                       ADC.B $00                            ;86E02A|6500    |000000;
                       STA.L $7E201C,X                      ;86E02C|9F1C207E|7E201C;
                       LDA.W #$014F                         ;86E030|A94F01  |      ;
                       CLC                                  ;86E033|18      |      ;
                       ADC.B $00                            ;86E034|6500    |000000;
                       STA.L $7E201E,X                      ;86E036|9F1E207E|7E201E;
                       DEC.W $03FC                          ;86E03A|CEFC03  |0003FC;
                       BEQ +                                ;86E03D|F011    |86E050;
                       TXA                                  ;86E03F|8A      |      ;
                       CLC                                  ;86E040|18      |      ;
                       ADC.W #$0040                         ;86E041|694000  |      ;
                       TAX                                  ;86E044|AA      |      ;
                       LDA.B $00                            ;86E045|A500    |000000;
                       CLC                                  ;86E047|18      |      ;
                       ADC.W #$0010                         ;86E048|691000  |      ;
                       STA.B $00                            ;86E04B|8500    |000000;
                       JMP.W CODE_JP_86DF9A                 ;86E04D|4C9ADF  |86DF9A;
 
                     + RTS                                  ;86E050|60      |      ;
 
 AfterGameHint_FadeIn:
                       JSL.L Common_FadeIn                  ;86E051|227DD686|86D67D;
                       RTS                                  ;86E055|60      |      ;
 
AfterGameHint_MainLoop:
                       LDA.L $7E935B                        ;86E056|AF5B937E|7E935B;
                       INC A                                ;86E05A|1A      |      ;
                       STA.L $7E935B                        ;86E05B|8F5B937E|7E935B;
                       LDA.L $7E935B                        ;86E05F|AF5B937E|7E935B;
                       LSR A                                ;86E063|4A      |      ;
                       BCC +                                ;86E064|9022    |86E088;
                       SEP #$20                             ;86E066|E220    |      ;
                       DEC.W $01D1                          ;86E068|CED101  |0001D1;
                       INC.W $01CF                          ;86E06B|EECF01  |0001CF;
                       LDA.W $01CF                          ;86E06E|ADCF01  |0001CF;
                       STA.W BG2HOFS                        ;86E071|8D0F21  |00210F;
                       LDA.W $01D0                          ;86E074|ADD001  |0001D0;
                       STA.W BG2HOFS                        ;86E077|8D0F21  |00210F;
                       LDA.W $01D1                          ;86E07A|ADD101  |0001D1;
                       STA.W BG2VOFS                        ;86E07D|8D1021  |002110;
                       LDA.W $01D2                          ;86E080|ADD201  |0001D2;
                       STA.W BG2VOFS                        ;86E083|8D1021  |002110;
                       REP #$20                             ;86E086|C220    |      ;
 
                     + LDA.B $B7                            ;86E088|A5B7    |0000B7;
                       ORA.B $B9                            ;86E08A|05B9    |0000B9;
                       BEQ +                                ;86E08C|F003    |86E091;
                       INC.W Game_State_State               ;86E08E|EEA202  |0002A2;
 
                     + RTS                                  ;86E091|60      |      ;
 
AfterGameHint_FadeOut:
                       LDY.W #$0001                         ;86E092|A00100  |      ;
                       JSL.L DoFadeOut                      ;86E095|2218AF80|80AF18;
                       BCC +                                ;86E099|9013    |86E0AE;
                       REP #$20                             ;86E09B|C220    |      ;
                       LDA.W #$0000                         ;86E09D|A90000  |      ;
                       STA.W Game_State                     ;86E0A0|8DA002  |0002A0; loads title screen
                       STZ.W Game_State_State               ;86E0A3|9CA202  |0002A2;
                       JSL.L CODE_FL_80A145                 ;86E0A6|2245A180|80A145;
                       JSL.L CODE_FL_86D7D8                 ;86E0AA|22D8D786|86D7D8;
 
                     + REP #$20                             ;86E0AE|C220    |      ;
                       RTS                                  ;86E0B0|60      |      ;
 
       CODE_FN_86E0B1:
                       SEP #$20                             ;86E0B1|E220    |      ;
                       LDA.B #$80                           ;86E0B3|A980    |      ;
                       STA.W $01B6                          ;86E0B5|8DB601  |0001B6;
                       LDA.B #$02                           ;86E0B8|A902    |      ;
                       STA.W $01BA                          ;86E0BA|8DBA01  |0001BA;
                       LDA.B #$70                           ;86E0BD|A970    |      ;
                       STA.W $01BC                          ;86E0BF|8DBC01  |0001BC;
                       LDA.B #$78                           ;86E0C2|A978    |      ;
                       STA.W $01BD                          ;86E0C4|8DBD01  |0001BD;
                       STZ.W $01BE                          ;86E0C7|9CBE01  |0001BE;
                       STZ.W $01BF                          ;86E0CA|9CBF01  |0001BF;
                       LDA.B #$22                           ;86E0CD|A922    |      ;
                       STA.W $01C0                          ;86E0CF|8DC001  |0001C0;
                       STZ.W $01C1                          ;86E0D2|9CC101  |0001C1;
                       STZ.W $01B7                          ;86E0D5|9CB701  |0001B7;
                       STZ.W $01CF                          ;86E0D8|9CCF01  |0001CF;
                       STZ.W $01D0                          ;86E0DB|9CD001  |0001D0;
                       STZ.W $01D1                          ;86E0DE|9CD101  |0001D1;
                       STZ.W $01D2                          ;86E0E1|9CD201  |0001D2;
                       STZ.W BG1HOFS                        ;86E0E4|9C0D21  |00210D;
                       STZ.W BG1HOFS                        ;86E0E7|9C0D21  |00210D;
                       STZ.W BG1VOFS                        ;86E0EA|9C0E21  |00210E;
                       STZ.W BG1VOFS                        ;86E0ED|9C0E21  |00210E;
                       STZ.W BG2HOFS                        ;86E0F0|9C0F21  |00210F;
                       STZ.W BG2HOFS                        ;86E0F3|9C0F21  |00210F;
                       STZ.W BG2VOFS                        ;86E0F6|9C1021  |002110;
                       STZ.W BG2VOFS                        ;86E0F9|9C1021  |002110;
                       STZ.W BG3HOFS                        ;86E0FC|9C1121  |002111;
                       STZ.W BG3HOFS                        ;86E0FF|9C1121  |002111;
                       STZ.W BG3VOFS                        ;86E102|9C1221  |002112;
                       STZ.W BG3VOFS                        ;86E105|9C1221  |002112;
                       STZ.W BG4HOFS                        ;86E108|9C1321  |002113;
                       STZ.W BG4HOFS                        ;86E10B|9C1321  |002113;
                       STZ.W BG4VOFS                        ;86E10E|9C1421  |002114;
                       STZ.W BG4VOFS                        ;86E111|9C1421  |002114;
                       STZ.W VMAINC                         ;86E114|9C1521  |002115;
                       STZ.W $01C2                          ;86E117|9CC201  |0001C2;
                       STZ.W $01C3                          ;86E11A|9CC301  |0001C3;
                       STZ.W $01C4                          ;86E11D|9CC401  |0001C4;
                       STZ.W $01C5                          ;86E120|9CC501  |0001C5;
                       STZ.W $01C6                          ;86E123|9CC601  |0001C6;
                       STZ.W $01C7                          ;86E126|9CC701  |0001C7;
                       STZ.W $01C8                          ;86E129|9CC801  |0001C8;
                       STZ.W $01C9                          ;86E12C|9CC901  |0001C9;
                       STZ.W $01CA                          ;86E12F|9CCA01  |0001CA;
                       LDA.B #$20                           ;86E132|A920    |      ;
                       STA.W $01DB                          ;86E134|8DDB01  |0001DB;
                       STZ.W $01E0                          ;86E137|9CE001  |0001E0;
                       STZ.W $01E1                          ;86E13A|9CE101  |0001E1;
                       STZ.W $01E4                          ;86E13D|9CE401  |0001E4;
                       STZ.W $01E5                          ;86E140|9CE501  |0001E5;
                       LDA.B #$03                           ;86E143|A903    |      ;
                       STA.W $01E2                          ;86E145|8DE201  |0001E2;
                       STZ.W $01E3                          ;86E148|9CE301  |0001E3;
                       STZ.W $01DC                          ;86E14B|9CDC01  |0001DC;
                       STZ.W $01DE                          ;86E14E|9CDE01  |0001DE;
                       STZ.W $01DD                          ;86E151|9CDD01  |0001DD;
                       STZ.W $01DF                          ;86E154|9CDF01  |0001DF;
                       LDA.B #$12                           ;86E157|A912    |      ;
                       STA.W $01E6                          ;86E159|8DE601  |0001E6;
                       LDA.B #$B6                           ;86E15C|A9B6    |      ;
                       STA.W $01E7                          ;86E15E|8DE701  |0001E7;
                       LDA.B #$28                           ;86E161|A928    |      ;
                       STA.W $01E8                          ;86E163|8DE801  |0001E8;
                       LDA.B #$48                           ;86E166|A948    |      ;
                       STA.W $01E9                          ;86E168|8DE901  |0001E9;
                       LDA.B #$88                           ;86E16B|A988    |      ;
                       STA.W $01EA                          ;86E16D|8DEA01  |0001EA;
                       STZ.W CGADD                          ;86E170|9C2121  |002121;
                       STZ.W $01EB                          ;86E173|9CEB01  |0001EB;
                       LDA.B #$81                           ;86E176|A981    |      ;
                       STA.W $01EC                          ;86E178|8DEC01  |0001EC;
                       STZ.W MDMAEN                         ;86E17B|9C0B42  |00420B;
                       STZ.W $01F1                          ;86E17E|9CF101  |0001F1;
                       STZ.W $021E                          ;86E181|9C1E02  |00021E;
                       STZ.W $01F1                          ;86E184|9CF101  |0001F1;
                       STZ.W HDMAEN                         ;86E187|9C0C42  |00420C;
                       REP #$20                             ;86E18A|C220    |      ;
                       RTS                                  ;86E18C|60      |      ;
                       db $17,$01,$00,$82,$01,$00,$8E,$01   ;86E18D|        |      ;
                       db $00,$9A,$01,$00,$F1,$01,$00,$48   ;86E195|        |      ;
                       db $02,$00,$95,$02,$00,$E2,$02,$00   ;86E19D|        |      ;
                       db $43,$03,$00,$A4,$03,$00,$BA,$03   ;86E1A5|        |      ;
                       db $00,$D0,$03,$00,$04,$04,$00,$0B   ;86E1AD|        |      ;
                       db $04,$00,$12,$04,$00,$87,$04,$00   ;86E1B5|        |      ;
                       db $FC,$04,$00,$03,$05,$00,$0A,$05   ;86E1BD|        |      ;
                       db $00,$11,$05,$00,$4A,$05,$00,$60   ;86E1C5|        |      ;
                       db $05,$00,$76,$05,$00,$7D,$05,$00   ;86E1CD|        |      ;
                       db $9D,$05,$00,$BD,$05,$00,$C9,$05   ;86E1D5|        |      ;
                       db $00,$D5,$05,$00,$36,$06,$00,$83   ;86E1DD|        |      ;
                       db $06,$00,$D0,$06,$00,$1D,$07,$00   ;86E1E5|        |      ;
                       db $6A,$07,$00,$B7,$07,$00,$04,$08   ;86E1ED|        |      ;
                       db $00,$3D,$08,$00,$7B,$08,$00,$B9   ;86E1F5|        |      ;
                       db $08,$00,$F2,$08,$00,$30,$09,$00   ;86E1FD|        |      ;
                       db $6E,$09,$00,$AC,$09,$00,$EA,$09   ;86E205|        |      ;
                       db $00,$28,$0A,$00,$66,$0A,$00,$95   ;86E20D|        |      ;
                       db $0A,$00,$C4,$0A,$00,$F3,$0A,$00   ;86E215|        |      ;
                       db $13,$0B,$00,$1A,$0B,$00,$21,$0B   ;86E21D|        |      ;
                       db $00,$28,$0B,$00,$2F,$0B,$00,$45   ;86E225|        |      ;
                       db $0B,$00,$4C,$0B,$00,$53,$0B,$00   ;86E22D|        |      ;
                       db $5A,$0B,$00,$66,$0B,$00,$6D,$0B   ;86E235|        |      ;
                       db $00,$79,$0B,$00,$80,$0B,$00,$87   ;86E23D|        |      ;
                       db $0B,$00,$8E,$0B,$00,$C7,$0B,$00   ;86E245|        |      ;
                       db $CE,$0B,$00,$D5,$0B,$00,$DC,$0B   ;86E24D|        |      ;
                       db $00,$E3,$0B,$00,$EA,$0B,$00,$F1   ;86E255|        |      ;
                       db $0B,$00,$F8,$0B,$00,$FF,$0B,$00   ;86E25D|        |      ;
                       db $06,$0C,$00,$0D,$0C,$00,$14,$0C   ;86E265|        |      ;
                       db $00,$1B,$0C,$00,$22,$0C,$00,$29   ;86E26D|        |      ;
                       db $0C,$00,$30,$0C,$00,$37,$0C,$00   ;86E275|        |      ;
                       db $3E,$0C,$00,$45,$0C,$00,$4C,$0C   ;86E27D|        |      ;
                       db $00,$53,$0C,$00,$5A,$0C,$00,$61   ;86E285|        |      ;
                       db $0C,$00,$68,$0C,$00,$6F,$0C,$00   ;86E28D|        |      ;
                       db $76,$0C,$00,$7D,$0C,$00,$84,$0C   ;86E295|        |      ;
                       db $00,$8B,$0C,$00,$92,$0C,$00,$15   ;86E29D|        |      ;
                       db $00,$14,$00,$C8,$00,$3F,$12,$80   ;86E2A5|        |      ;
                       db $F0,$4C,$3F,$02,$80,$F0,$4A,$3F   ;86E2AD|        |      ;
                       db $F2,$81,$F0,$48,$3F,$E2,$81,$F0   ;86E2B5|        |      ;
                       db $46,$3F,$1B,$80,$E0,$2E,$3F,$0B   ;86E2BD|        |      ;
                       db $80,$E0,$2C,$3F,$FB,$81,$E0,$2A   ;86E2C5|        |      ;
                       db $3F,$EB,$81,$E0,$28,$3F,$DB,$81   ;86E2CD|        |      ;
                       db $E0,$26,$3F,$1B,$80,$D0,$0E,$3F   ;86E2D5|        |      ;
                       db $0B,$80,$D0,$0C,$3F,$FB,$81,$D0   ;86E2DD|        |      ;
                       db $0A,$3F,$DB,$81,$D0,$06,$3F,$E4   ;86E2E5|        |      ;
                       db $81,$C0,$40,$3F,$EB,$01,$A8,$10   ;86E2ED|        |      ;
                       db $3F,$03,$80,$A0,$03,$3F,$F3,$81   ;86E2F5|        |      ;
                       db $A0,$01,$3F,$0B,$80,$B0,$24,$3F   ;86E2FD|        |      ;
                       db $FB,$81,$B0,$22,$3F,$EB,$81,$B0   ;86E305|        |      ;
                       db $20,$3F,$02,$00,$04,$80,$C0,$44   ;86E30D|        |      ;
                       db $3F,$F4,$81,$C0,$42,$3F,$02,$00   ;86E315|        |      ;
                       db $04,$80,$C0,$62,$3F,$F4,$81,$C0   ;86E31D|        |      ;
                       db $60,$3F,$11,$00,$00,$00,$0F,$C3   ;86E325|        |      ;
                       db $33,$36,$00,$0F,$BD,$33,$2E,$00   ;86E32D|        |      ;
                       db $0F,$BC,$33,$26,$00,$09,$BB,$33   ;86E335|        |      ;
                       db $1E,$00,$07,$BA,$33,$20,$00,$04   ;86E33D|        |      ;
                       db $D8,$F3,$20,$00,$FC,$D8,$73,$D8   ;86E345|        |      ;
                       db $01,$04,$D8,$B3,$D8,$01,$FC,$D8   ;86E34D|        |      ;
                       db $33,$10,$80,$08,$C6,$B3,$00,$80   ;86E355|        |      ;
                       db $08,$C6,$B3,$F0,$81,$08,$C6,$B3   ;86E35D|        |      ;
                       db $E0,$81,$08,$C6,$B3,$10,$80,$F0   ;86E365|        |      ;
                       db $C6,$33,$00,$80,$F0,$C6,$33,$F0   ;86E36D|        |      ;
                       db $81,$F0,$C6,$33,$E0,$81,$F0,$C6   ;86E375|        |      ;
                       db $33,$11,$00,$00,$00,$0E,$C3,$33   ;86E37D|        |      ;
                       db $35,$00,$0E,$BD,$33,$2D,$00,$0E   ;86E385|        |      ;
                       db $BC,$33,$25,$00,$08,$BB,$33,$1D   ;86E38D|        |      ;
                       db $00,$06,$BA,$33,$20,$00,$04,$D9   ;86E395|        |      ;
                       db $F3,$20,$00,$FC,$D9,$73,$D8,$01   ;86E39D|        |      ;
                       db $04,$D9,$B3,$D8,$01,$FC,$D9,$33   ;86E3A5|        |      ;
                       db $10,$80,$08,$B6,$33,$00,$80,$08   ;86E3AD|        |      ;
                       db $B6,$33,$F0,$81,$08,$B6,$33,$E0   ;86E3B5|        |      ;
                       db $81,$08,$B6,$33,$10,$80,$F0,$B6   ;86E3BD|        |      ;
                       db $B3,$00,$80,$F0,$B6,$B3,$F0,$81   ;86E3C5|        |      ;
                       db $F0,$B6,$B3,$E0,$81,$F0,$B6,$B3   ;86E3CD|        |      ;
                       db $0F,$00,$03,$00,$F9,$CA,$33,$06   ;86E3D5|        |      ;
                       db $00,$F1,$C9,$33,$07,$00,$E9,$C8   ;86E3DD|        |      ;
                       db $33,$10,$80,$08,$C6,$B3,$20,$00   ;86E3E5|        |      ;
                       db $04,$D8,$F3,$20,$00,$FC,$D8,$73   ;86E3ED|        |      ;
                       db $D8,$01,$04,$D8,$B3,$D8,$01,$FC   ;86E3F5|        |      ;
                       db $D8,$33,$00,$80,$08,$C6,$B3,$F0   ;86E3FD|        |      ;
                       db $81,$08,$C6,$B3,$E0,$81,$08,$C6   ;86E405|        |      ;
                       db $B3,$10,$80,$F0,$C6,$33,$00,$80   ;86E40D|        |      ;
                       db $F0,$C6,$33,$F0,$81,$F0,$C6,$33   ;86E415|        |      ;
                       db $E0,$81,$F0,$C6,$33,$0F,$00,$03   ;86E41D|        |      ;
                       db $00,$FA,$CA,$33,$06,$00,$F2,$C9   ;86E425|        |      ;
                       db $33,$07,$00,$EA,$C8,$33,$10,$80   ;86E42D|        |      ;
                       db $08,$B6,$33,$20,$00,$04,$D9,$F3   ;86E435|        |      ;
                       db $20,$00,$FC,$D9,$73,$D8,$01,$04   ;86E43D|        |      ;
                       db $D9,$B3,$D8,$01,$FC,$D9,$33,$00   ;86E445|        |      ;
                       db $80,$08,$B6,$33,$F0,$81,$08,$B6   ;86E44D|        |      ;
                       db $33,$E0,$81,$08,$B6,$33,$10,$80   ;86E455|        |      ;
                       db $F0,$B6,$B3,$00,$80,$F0,$B6,$B3   ;86E45D|        |      ;
                       db $F0,$81,$F0,$B6,$B3,$E0,$81,$F0   ;86E465|        |      ;
                       db $B6,$B3,$13,$00,$20,$00,$08,$D6   ;86E46D|        |      ;
                       db $B3,$20,$00,$F8,$D6,$33,$F9,$01   ;86E475|        |      ;
                       db $F6,$D5,$33,$F5,$01,$EE,$C5,$33   ;86E47D|        |      ;
                       db $F4,$01,$E6,$C4,$33,$E5,$01,$F4   ;86E485|        |      ;
                       db $B3,$33,$E5,$01,$EC,$A3,$33,$F0   ;86E48D|        |      ;
                       db $81,$F0,$C6,$33,$E0,$81,$F0,$C6   ;86E495|        |      ;
                       db $33,$D8,$01,$FC,$D8,$33,$D8,$01   ;86E49D|        |      ;
                       db $04,$D8,$B3,$28,$00,$FC,$D8,$73   ;86E4A5|        |      ;
                       db $28,$00,$04,$D8,$F3,$10,$80,$08   ;86E4AD|        |      ;
                       db $C6,$B3,$00,$80,$08,$C6,$B3,$F0   ;86E4B5|        |      ;
                       db $81,$08,$C6,$B3,$E0,$81,$08,$C6   ;86E4BD|        |      ;
                       db $B3,$00,$80,$F0,$C6,$33,$10,$80   ;86E4C5|        |      ;
                       db $F0,$C6,$33,$13,$00,$20,$00,$F8   ;86E4CD|        |      ;
                       db $B6,$B3,$20,$00,$08,$B6,$33,$F9   ;86E4D5|        |      ;
                       db $01,$F7,$D5,$33,$F5,$01,$EF,$C5   ;86E4DD|        |      ;
                       db $33,$F4,$01,$E7,$C4,$33,$E5,$01   ;86E4E5|        |      ;
                       db $F5,$B3,$33,$E5,$01,$ED,$A3,$33   ;86E4ED|        |      ;
                       db $F0,$81,$F0,$B6,$B3,$E0,$81,$F0   ;86E4F5|        |      ;
                       db $B6,$B3,$D8,$01,$FC,$D9,$33,$D8   ;86E4FD|        |      ;
                       db $01,$04,$D9,$B3,$28,$00,$FC,$D9   ;86E505|        |      ;
                       db $73,$28,$00,$04,$D9,$F3,$10,$80   ;86E50D|        |      ;
                       db $08,$B6,$33,$00,$80,$08,$B6,$33   ;86E515|        |      ;
                       db $F0,$81,$08,$B6,$33,$E0,$81,$08   ;86E51D|        |      ;
                       db $B6,$33,$00,$80,$F0,$B6,$B3,$10   ;86E525|        |      ;
                       db $80,$F0,$B6,$B3,$04,$00,$00,$00   ;86E52D|        |      ;
                       db $F8,$88,$7F,$08,$00,$F8,$87,$7F   ;86E535|        |      ;
                       db $F8,$01,$F8,$88,$3F,$F0,$01,$F8   ;86E53D|        |      ;
                       db $87,$3F,$04,$00,$00,$00,$F8,$98   ;86E545|        |      ;
                       db $7F,$08,$00,$F8,$97,$7F,$F8,$01   ;86E54D|        |      ;
                       db $F8,$98,$3F,$F0,$01,$F8,$97,$3F   ;86E555|        |      ;
                       db $0A,$00,$30,$00,$F8,$96,$33,$30   ;86E55D|        |      ;
                       db $00,$F0,$86,$33,$28,$00,$F8,$7F   ;86E565|        |      ;
                       db $33,$28,$00,$F0,$6F,$33,$18,$80   ;86E56D|        |      ;
                       db $F0,$6D,$33,$08,$00,$F8,$7C,$33   ;86E575|        |      ;
                       db $08,$00,$F0,$6C,$33,$F8,$81,$F0   ;86E57D|        |      ;
                       db $6A,$33,$E0,$81,$F0,$68,$33,$D0   ;86E585|        |      ;
                       db $81,$F0,$66,$33,$01,$00,$01,$80   ;86E58D|        |      ;
                       db $A3,$4E,$3F,$01,$00,$01,$80,$A3   ;86E595|        |      ;
                       db $64,$3F,$17,$00,$F4,$01,$1C,$CC   ;86E59D|        |      ;
                       db $33,$F9,$01,$14,$CD,$33,$F3,$01   ;86E5A5|        |      ;
                       db $24,$CB,$33,$EB,$01,$12,$D1,$33   ;86E5AD|        |      ;
                       db $E9,$01,$1A,$D2,$33,$E9,$01,$22   ;86E5B5|        |      ;
                       db $D3,$33,$E9,$01,$2A,$D4,$33,$D8   ;86E5BD|        |      ;
                       db $01,$04,$B8,$33,$30,$00,$04,$B8   ;86E5C5|        |      ;
                       db $73,$30,$00,$0C,$D8,$F3,$20,$80   ;86E5CD|        |      ;
                       db $10,$C6,$B3,$30,$00,$FC,$D8,$73   ;86E5D5|        |      ;
                       db $20,$80,$F0,$C6,$33,$10,$80,$10   ;86E5DD|        |      ;
                       db $C6,$B3,$D8,$01,$0C,$D8,$B3,$D8   ;86E5E5|        |      ;
                       db $01,$FC,$D8,$33,$00,$80,$10,$C6   ;86E5ED|        |      ;
                       db $B3,$F0,$81,$10,$C6,$B3,$E0,$81   ;86E5F5|        |      ;
                       db $10,$C6,$B3,$10,$80,$F0,$C6,$33   ;86E5FD|        |      ;
                       db $00,$80,$F0,$C6,$33,$F0,$81,$F0   ;86E605|        |      ;
                       db $C6,$33,$E0,$81,$F0,$C6,$33,$17   ;86E60D|        |      ;
                       db $00,$F4,$01,$1B,$CC,$33,$F9,$01   ;86E615|        |      ;
                       db $13,$CD,$33,$F3,$01,$23,$CB,$33   ;86E61D|        |      ;
                       db $EB,$01,$11,$D1,$33,$E9,$01,$19   ;86E625|        |      ;
                       db $D2,$33,$E9,$01,$21,$D3,$33,$E9   ;86E62D|        |      ;
                       db $01,$29,$D4,$33,$D8,$01,$04,$B9   ;86E635|        |      ;
                       db $33,$30,$00,$04,$B9,$73,$30,$00   ;86E63D|        |      ;
                       db $0C,$D9,$F3,$20,$80,$10,$B6,$33   ;86E645|        |      ;
                       db $30,$00,$FC,$D9,$73,$20,$80,$F0   ;86E64D|        |      ;
                       db $B6,$B3,$10,$80,$10,$B6,$33,$D8   ;86E655|        |      ;
                       db $01,$0C,$D9,$B3,$D8,$01,$FC,$D9   ;86E65D|        |      ;
                       db $33,$00,$80,$10,$B6,$33,$F0,$81   ;86E665|        |      ;
                       db $10,$B6,$33,$E0,$81,$10,$B6,$33   ;86E66D|        |      ;
                       db $10,$80,$F0,$B6,$B3,$00,$80,$F0   ;86E675|        |      ;
                       db $B6,$B3,$F0,$81,$F0,$B6,$B3,$E0   ;86E67D|        |      ;
                       db $81,$F0,$B6,$B3,$01,$00,$EB,$81   ;86E685|        |      ;
                       db $D0,$08,$3F,$01,$00,$EB,$81,$D0   ;86E68D|        |      ;
                       db $80,$3F,$01,$00,$EB,$81,$D0,$82   ;86E695|        |      ;
                       db $3F,$0B,$00,$26,$00,$00,$3F,$30   ;86E69D|        |      ;
                       db $1F,$00,$00,$29,$30,$18,$00,$00   ;86E6A5|        |      ;
                       db $2B,$30,$11,$00,$00,$2A,$30,$05   ;86E6AD|        |      ;
                       db $00,$00,$29,$30,$FE,$01,$00,$28   ;86E6B5|        |      ;
                       db $30,$F7,$01,$00,$3B,$30,$EB,$01   ;86E6BD|        |      ;
                       db $00,$3A,$30,$E4,$01,$00,$39,$30   ;86E6C5|        |      ;
                       db $DD,$01,$00,$38,$30,$D6,$01,$00   ;86E6CD|        |      ;
                       db $3E,$30,$04,$00,$2D,$00,$04,$DC   ;86E6D5|        |      ;
                       db $F0,$2D,$00,$FC,$DB,$70,$FE,$01   ;86E6DD|        |      ;
                       db $04,$DC,$B0,$FE,$01,$FC,$DB,$30   ;86E6E5|        |      ;
                       db $04,$00,$2E,$00,$04,$DC,$F0,$2E   ;86E6ED|        |      ;
                       db $00,$FC,$DB,$70,$FD,$01,$04,$DC   ;86E6F5|        |      ;
                       db $B0,$FD,$01,$FC,$DB,$30,$01,$00   ;86E6FD|        |      ;
                       db $00,$00,$00,$DD,$30,$06,$00,$33   ;86E705|        |      ;
                       db $00,$04,$DE,$30,$FC,$01,$04,$DE   ;86E70D|        |      ;
                       db $30,$31,$00,$0C,$DC,$F0,$31,$00   ;86E715|        |      ;
                       db $FC,$DB,$70,$FC,$01,$0C,$DC,$B0   ;86E71D|        |      ;
                       db $FC,$01,$FC,$DB,$30,$06,$00,$34   ;86E725|        |      ;
                       db $00,$04,$DE,$30,$FB,$01,$04,$DE   ;86E72D|        |      ;
                       db $30,$32,$00,$0C,$DC,$F0,$32,$00   ;86E735|        |      ;
                       db $FC,$DB,$70,$FB,$01,$0C,$DC,$B0   ;86E73D|        |      ;
                       db $FB,$01,$FC,$DB,$30,$02,$00,$F9   ;86E745|        |      ;
                       db $01,$F8,$EE,$B2,$F9,$01,$00,$EE   ;86E74D|        |      ;
                       db $32,$02,$00,$F8,$01,$FF,$EF,$72   ;86E755|        |      ;
                       db $00,$00,$FF,$EF,$32,$13,$00,$4E   ;86E75D|        |      ;
                       db $80,$1E,$5A,$32,$3E,$80,$1E,$58   ;86E765|        |      ;
                       db $32,$2E,$80,$1E,$56,$32,$1E,$80   ;86E76D|        |      ;
                       db $1E,$54,$32,$0E,$80,$1E,$52,$32   ;86E775|        |      ;
                       db $FE,$81,$1E,$50,$32,$4E,$80,$0E   ;86E77D|        |      ;
                       db $3A,$32,$3E,$80,$0E,$38,$32,$2E   ;86E785|        |      ;
                       db $80,$0E,$36,$32,$1E,$80,$0E,$34   ;86E78D|        |      ;
                       db $32,$0E,$80,$0E,$32,$32,$FE,$81   ;86E795|        |      ;
                       db $0E,$30,$32,$4E,$80,$FE,$1A,$32   ;86E79D|        |      ;
                       db $3E,$80,$FE,$18,$32,$2E,$80,$FE   ;86E7A5|        |      ;
                       db $16,$32,$1E,$80,$FE,$14,$32,$0E   ;86E7AD|        |      ;
                       db $80,$FE,$12,$32,$FE,$81,$FE,$10   ;86E7B5|        |      ;
                       db $32,$3E,$00,$2C,$DF,$32,$0F,$00   ;86E7BD|        |      ;
                       db $ED,$81,$19,$6C,$36,$05,$80,$10   ;86E7C5|        |      ;
                       db $6C,$76,$FD,$01,$20,$6E,$76,$FD   ;86E7CD|        |      ;
                       db $01,$18,$7E,$76,$FD,$01,$10,$6E   ;86E7D5|        |      ;
                       db $76,$E6,$81,$00,$E4,$76,$F6,$81   ;86E7DD|        |      ;
                       db $00,$E2,$76,$06,$80,$00,$E0,$76   ;86E7E5|        |      ;
                       db $E6,$81,$F0,$C4,$76,$F6,$81,$F0   ;86E7ED|        |      ;
                       db $C2,$76,$06,$80,$F0,$C0,$76,$F2   ;86E7F5|        |      ;
                       db $81,$E0,$A2,$76,$02,$80,$E0,$A0   ;86E7FD|        |      ;
                       db $76,$F0,$81,$D0,$82,$76,$00,$80   ;86E805|        |      ;
                       db $D0,$80,$76,$0F,$00,$F6,$81,$F0   ;86E80D|        |      ;
                       db $AE,$76,$F2,$81,$E0,$AC,$76,$02   ;86E815|        |      ;
                       db $80,$E0,$AA,$76,$ED,$81,$19,$6C   ;86E81D|        |      ;
                       db $36,$05,$80,$10,$6C,$76,$FD,$01   ;86E825|        |      ;
                       db $20,$6E,$76,$FD,$01,$18,$7E,$76   ;86E82D|        |      ;
                       db $FD,$01,$10,$6E,$76,$E6,$81,$00   ;86E835|        |      ;
                       db $E4,$76,$F6,$81,$00,$E2,$76,$06   ;86E83D|        |      ;
                       db $80,$00,$E0,$76,$E6,$81,$F0,$C4   ;86E845|        |      ;
                       db $76,$06,$80,$F0,$C0,$76,$F0,$81   ;86E84D|        |      ;
                       db $D0,$82,$76,$00,$80,$D0,$80,$76   ;86E855|        |      ;
                       db $0F,$00,$E6,$81,$F0,$C4,$76,$EE   ;86E85D|        |      ;
                       db $81,$E0,$86,$76,$FE,$81,$E0,$84   ;86E865|        |      ;
                       db $76,$F6,$81,$F0,$A6,$76,$06,$80   ;86E86D|        |      ;
                       db $F0,$A4,$76,$ED,$81,$19,$6C,$36   ;86E875|        |      ;
                       db $05,$80,$10,$6C,$76,$FD,$01,$20   ;86E87D|        |      ;
                       db $6E,$76,$FD,$01,$18,$7E,$76,$FD   ;86E885|        |      ;
                       db $01,$10,$6E,$76,$E6,$81,$00,$E4   ;86E88D|        |      ;
                       db $76,$F6,$81,$00,$E2,$76,$06,$80   ;86E895|        |      ;
                       db $00,$E0,$76,$F0,$81,$D0,$82,$76   ;86E89D|        |      ;
                       db $00,$80,$D0,$80,$76,$0F,$00,$E6   ;86E8A5|        |      ;
                       db $81,$F0,$C4,$76,$F6,$81,$F0,$8E   ;86E8AD|        |      ;
                       db $76,$06,$80,$F0,$8C,$76,$EE,$81   ;86E8B5|        |      ;
                       db $E0,$8A,$76,$FE,$81,$E0,$88,$76   ;86E8BD|        |      ;
                       db $ED,$81,$19,$6C,$36,$05,$80,$10   ;86E8C5|        |      ;
                       db $6C,$76,$FD,$01,$20,$6E,$76,$FD   ;86E8CD|        |      ;
                       db $01,$18,$7E,$76,$FD,$01,$10,$6E   ;86E8D5|        |      ;
                       db $76,$E6,$81,$00,$E4,$76,$F6,$81   ;86E8DD|        |      ;
                       db $00,$E2,$76,$06,$80,$00,$E0,$76   ;86E8E5|        |      ;
                       db $F0,$81,$D0,$82,$76,$00,$80,$D0   ;86E8ED|        |      ;
                       db $80,$76,$0F,$00,$00,$80,$D0,$C6   ;86E8F5|        |      ;
                       db $76,$ED,$81,$19,$6C,$36,$05,$80   ;86E8FD|        |      ;
                       db $10,$6C,$76,$FD,$01,$20,$6E,$76   ;86E905|        |      ;
                       db $FD,$01,$18,$7E,$76,$FD,$01,$10   ;86E90D|        |      ;
                       db $6E,$76,$E6,$81,$00,$E4,$76,$F6   ;86E915|        |      ;
                       db $81,$00,$E2,$76,$06,$80,$00,$E0   ;86E91D|        |      ;
                       db $76,$E6,$81,$F0,$C4,$76,$F6,$81   ;86E925|        |      ;
                       db $F0,$C2,$76,$06,$80,$F0,$C0,$76   ;86E92D|        |      ;
                       db $F2,$81,$E0,$A2,$76,$02,$80,$E0   ;86E935|        |      ;
                       db $A0,$76,$F0,$81,$D0,$82,$76,$0F   ;86E93D|        |      ;
                       db $00,$00,$80,$D0,$C8,$76,$ED,$81   ;86E945|        |      ;
                       db $19,$6C,$36,$05,$80,$10,$6C,$76   ;86E94D|        |      ;
                       db $FD,$01,$20,$6E,$76,$FD,$01,$18   ;86E955|        |      ;
                       db $7E,$76,$FD,$01,$10,$6E,$76,$E6   ;86E95D|        |      ;
                       db $81,$00,$E4,$76,$F6,$81,$00,$E2   ;86E965|        |      ;
                       db $76,$06,$80,$00,$E0,$76,$E6,$81   ;86E96D|        |      ;
                       db $F0,$C4,$76,$F6,$81,$F0,$C2,$76   ;86E975|        |      ;
                       db $06,$80,$F0,$C0,$76,$F2,$81,$E0   ;86E97D|        |      ;
                       db $A2,$76,$02,$80,$E0,$A0,$76,$F0   ;86E985|        |      ;
                       db $81,$D0,$82,$76,$0B,$00,$FE,$01   ;86E98D|        |      ;
                       db $02,$1F,$67,$06,$00,$02,$1E,$67   ;86E995|        |      ;
                       db $EE,$01,$F2,$0F,$67,$F6,$01,$F2   ;86E99D|        |      ;
                       db $0E,$67,$FE,$81,$F2,$0C,$67,$EF   ;86E9A5|        |      ;
                       db $81,$E2,$02,$67,$FF,$81,$E2,$00   ;86E9AD|        |      ;
                       db $67,$F2,$81,$D2,$A2,$66,$02,$80   ;86E9B5|        |      ;
                       db $D2,$A0,$66,$F0,$81,$C2,$82,$66   ;86E9BD|        |      ;
                       db $00,$80,$C2,$80,$66,$0C,$00,$EE   ;86E9C5|        |      ;
                       db $81,$D2,$86,$66,$FE,$81,$D2,$84   ;86E9CD|        |      ;
                       db $66,$0E,$00,$E2,$6F,$66,$EF,$81   ;86E9D5|        |      ;
                       db $E2,$06,$67,$FF,$81,$E2,$04,$67   ;86E9DD|        |      ;
                       db $FE,$01,$02,$1F,$67,$06,$00,$02   ;86E9E5|        |      ;
                       db $1E,$67,$EE,$01,$F2,$0F,$67,$F6   ;86E9ED|        |      ;
                       db $01,$F2,$0E,$67,$FE,$81,$F2,$0C   ;86E9F5|        |      ;
                       db $67,$F0,$81,$C2,$82,$66,$00,$80   ;86E9FD|        |      ;
                       db $C2,$80,$66,$0C,$00,$EF,$81,$E2   ;86EA05|        |      ;
                       db $0A,$67,$FF,$81,$E2,$08,$67,$0F   ;86EA0D|        |      ;
                       db $00,$E3,$7F,$66,$EE,$81,$D2,$8A   ;86EA15|        |      ;
                       db $66,$FE,$81,$D2,$88,$66,$FE,$01   ;86EA1D|        |      ;
                       db $02,$1F,$67,$06,$00,$02,$1E,$67   ;86EA25|        |      ;
                       db $EE,$01,$F2,$0F,$67,$F6,$01,$F2   ;86EA2D|        |      ;
                       db $0E,$67,$FE,$81,$F2,$0C,$67,$F0   ;86EA35|        |      ;
                       db $81,$C2,$82,$66,$00,$80,$C2,$80   ;86EA3D|        |      ;
                       db $66,$0B,$00,$E6,$81,$F0,$CE,$76   ;86EA45|        |      ;
                       db $F6,$81,$F0,$CC,$76,$06,$80,$F0   ;86EA4D|        |      ;
                       db $CA,$76,$E6,$81,$00,$EE,$76,$F6   ;86EA55|        |      ;
                       db $81,$00,$EC,$76,$06,$80,$00,$EA   ;86EA5D|        |      ;
                       db $76,$ED,$81,$19,$6C,$36,$05,$80   ;86EA65|        |      ;
                       db $10,$6C,$76,$FD,$01,$20,$6E,$76   ;86EA6D|        |      ;
                       db $FD,$01,$18,$7E,$76,$FD,$01,$10   ;86EA75|        |      ;
                       db $6E,$76,$0C,$00,$05,$00,$E0,$12   ;86EA7D|        |      ;
                       db $64,$05,$00,$D8,$02,$64,$F5,$81   ;86EA85|        |      ;
                       db $D8,$03,$64,$ED,$81,$E8,$24,$64   ;86EA8D|        |      ;
                       db $FD,$81,$E8,$22,$64,$0D,$00,$08   ;86EA95|        |      ;
                       db $61,$64,$0D,$00,$00,$51,$64,$0D   ;86EA9D|        |      ;
                       db $00,$F8,$41,$64,$ED,$81,$08,$64   ;86EAA5|        |      ;
                       db $64,$FD,$81,$08,$62,$64,$ED,$81   ;86EAAD|        |      ;
                       db $F8,$44,$64,$FD,$81,$F8,$42,$64   ;86EAB5|        |      ;
                       db $0C,$00,$FD,$81,$E8,$06,$64,$05   ;86EABD|        |      ;
                       db $00,$E0,$12,$64,$05,$00,$D8,$02   ;86EAC5|        |      ;
                       db $64,$F5,$81,$D8,$03,$64,$ED,$81   ;86EACD|        |      ;
                       db $E8,$24,$64,$0D,$00,$08,$61,$64   ;86EAD5|        |      ;
                       db $0D,$00,$00,$51,$64,$0D,$00,$F8   ;86EADD|        |      ;
                       db $41,$64,$ED,$81,$08,$64,$64,$FD   ;86EAE5|        |      ;
                       db $81,$08,$62,$64,$ED,$81,$F8,$44   ;86EAED|        |      ;
                       db $64,$FD,$81,$F8,$42,$64,$0C,$00   ;86EAF5|        |      ;
                       db $ED,$81,$F8,$46,$64,$ED,$81,$E8   ;86EAFD|        |      ;
                       db $26,$64,$05,$00,$E0,$12,$64,$05   ;86EB05|        |      ;
                       db $00,$D8,$02,$64,$F5,$81,$D8,$03   ;86EB0D|        |      ;
                       db $64,$FD,$81,$E8,$22,$64,$0D,$00   ;86EB15|        |      ;
                       db $08,$61,$64,$0D,$00,$00,$51,$64   ;86EB1D|        |      ;
                       db $0D,$00,$F8,$41,$64,$ED,$81,$08   ;86EB25|        |      ;
                       db $64,$64,$FD,$81,$08,$62,$64,$FD   ;86EB2D|        |      ;
                       db $81,$F8,$42,$64,$0C,$00,$ED,$81   ;86EB35|        |      ;
                       db $F8,$28,$64,$ED,$81,$E8,$08,$64   ;86EB3D|        |      ;
                       db $05,$00,$E0,$12,$64,$05,$00,$D8   ;86EB45|        |      ;
                       db $02,$64,$F5,$81,$D8,$03,$64,$FD   ;86EB4D|        |      ;
                       db $81,$E8,$22,$64,$0D,$00,$08,$61   ;86EB55|        |      ;
                       db $64,$0D,$00,$00,$51,$64,$0D,$00   ;86EB5D|        |      ;
                       db $F8,$41,$64,$ED,$81,$08,$64,$64   ;86EB65|        |      ;
                       db $FD,$81,$08,$62,$64,$FD,$81,$F8   ;86EB6D|        |      ;
                       db $42,$64,$0C,$00,$F5,$81,$D8,$0A   ;86EB75|        |      ;
                       db $64,$05,$00,$E0,$12,$64,$05,$00   ;86EB7D|        |      ;
                       db $D8,$02,$64,$ED,$81,$E8,$24,$64   ;86EB85|        |      ;
                       db $FD,$81,$E8,$22,$64,$0D,$00,$08   ;86EB8D|        |      ;
                       db $61,$64,$0D,$00,$00,$51,$64,$0D   ;86EB95|        |      ;
                       db $00,$F8,$41,$64,$ED,$81,$08,$64   ;86EB9D|        |      ;
                       db $64,$FD,$81,$08,$62,$64,$ED,$81   ;86EBA5|        |      ;
                       db $F8,$44,$64,$FD,$81,$F8,$42,$64   ;86EBAD|        |      ;
                       db $0C,$00,$F5,$81,$D8,$0C,$64,$05   ;86EBB5|        |      ;
                       db $00,$E0,$12,$64,$05,$00,$D8,$02   ;86EBBD|        |      ;
                       db $64,$ED,$81,$E8,$24,$64,$FD,$81   ;86EBC5|        |      ;
                       db $E8,$22,$64,$0D,$00,$08,$61,$64   ;86EBCD|        |      ;
                       db $0D,$00,$00,$51,$64,$0D,$00,$F8   ;86EBD5|        |      ;
                       db $41,$64,$ED,$81,$08,$64,$64,$FD   ;86EBDD|        |      ;
                       db $81,$08,$62,$64,$ED,$81,$F8,$44   ;86EBE5|        |      ;
                       db $64,$FD,$81,$F8,$42,$64,$09,$00   ;86EBED|        |      ;
                       db $F3,$81,$00,$A8,$64,$0D,$00,$E8   ;86EBF5|        |      ;
                       db $15,$64,$FD,$81,$E0,$0E,$64,$F1   ;86EBFD|        |      ;
                       db $81,$F0,$4E,$64,$01,$80,$F0,$48   ;86EC05|        |      ;
                       db $64,$05,$00,$D8,$12,$64,$05,$00   ;86EC0D|        |      ;
                       db $D0,$02,$64,$F5,$81,$D0,$03,$64   ;86EC15|        |      ;
                       db $ED,$81,$E0,$24,$64,$09,$00,$ED   ;86EC1D|        |      ;
                       db $81,$E0,$26,$64,$F1,$81,$F0,$E8   ;86EC25|        |      ;
                       db $64,$F3,$81,$00,$A8,$64,$0D,$00   ;86EC2D|        |      ;
                       db $E8,$15,$64,$FD,$81,$E0,$0E,$64   ;86EC35|        |      ;
                       db $01,$80,$F0,$48,$64,$05,$00,$D8   ;86EC3D|        |      ;
                       db $12,$64,$05,$00,$D0,$02,$64,$F5   ;86EC45|        |      ;
                       db $81,$D0,$03,$64,$09,$00,$ED,$81   ;86EC4D|        |      ;
                       db $E0,$08,$64,$F1,$81,$F0,$E6,$64   ;86EC55|        |      ;
                       db $F3,$81,$00,$A8,$64,$0D,$00,$E8   ;86EC5D|        |      ;
                       db $15,$64,$FD,$81,$E0,$0E,$64,$01   ;86EC65|        |      ;
                       db $80,$F0,$48,$64,$05,$00,$D8,$12   ;86EC6D|        |      ;
                       db $64,$05,$00,$D0,$02,$64,$F5,$81   ;86EC75|        |      ;
                       db $D0,$03,$64,$06,$00,$0D,$00,$07   ;86EC7D|        |      ;
                       db $3A,$64,$0D,$00,$FF,$2A,$64,$ED   ;86EC85|        |      ;
                       db $81,$08,$4C,$64,$FD,$81,$08,$4A   ;86EC8D|        |      ;
                       db $64,$ED,$81,$F8,$2D,$64,$FD,$81   ;86EC95|        |      ;
                       db $F8,$2B,$64,$01,$00,$F9,$81,$F0   ;86EC9D|        |      ;
                       db $00,$2E,$01,$00,$F9,$81,$F0,$20   ;86ECA5|        |      ;
                       db $2E,$01,$00,$F8,$81,$F0,$00,$6E   ;86ECAD|        |      ;
                       db $01,$00,$F8,$81,$F0,$20,$6E,$04   ;86ECB5|        |      ;
                       db $00,$E1,$01,$F0,$3F,$3C,$09,$80   ;86ECBD|        |      ;
                       db $F0,$6A,$3C,$F9,$81,$F0,$68,$3C   ;86ECC5|        |      ;
                       db $E9,$81,$F0,$66,$3C,$01,$00,$FC   ;86ECCD|        |      ;
                       db $01,$FC,$E7,$2D,$01,$00,$FC,$01   ;86ECD5|        |      ;
                       db $FC,$E8,$2D,$01,$00,$FC,$01,$FC   ;86ECDD|        |      ;
                       db $E6,$2D,$02,$00,$FC,$01,$FC,$E9   ;86ECE5|        |      ;
                       db $2D,$FC,$01,$F4,$D9,$2D,$01,$00   ;86ECED|        |      ;
                       db $FC,$01,$FC,$EA,$2D,$02,$00,$03   ;86ECF5|        |      ;
                       db $00,$FC,$DB,$2D,$FB,$01,$FC,$DA   ;86ECFD|        |      ;
                       db $2D,$01,$00,$F8,$81,$F8,$DC,$2D   ;86ED05|        |      ;
                       db $01,$00,$F8,$81,$F8,$DE,$2D,$01   ;86ED0D|        |      ;
                       db $00,$F8,$81,$F8,$3E,$2D,$0B,$00   ;86ED15|        |      ;
                       db $24,$00,$FC,$2A,$3D,$1C,$00,$FC   ;86ED1D|        |      ;
                       db $29,$3D,$14,$00,$FC,$28,$3D,$0C   ;86ED25|        |      ;
                       db $00,$FC,$27,$3D,$04,$00,$FC,$26   ;86ED2D|        |      ;
                       db $3D,$FC,$01,$FC,$25,$3D,$F4,$01   ;86ED35|        |      ;
                       db $FC,$24,$3D,$EC,$01,$FC,$23,$3D   ;86ED3D|        |      ;
                       db $E4,$01,$FC,$22,$3D,$DC,$01,$FC   ;86ED45|        |      ;
                       db $21,$3D,$D4,$01,$FC,$20,$3D,$01   ;86ED4D|        |      ;
                       db $00,$F8,$81,$F8,$30,$31,$01,$00   ;86ED55|        |      ;
                       db $F8,$81,$F8,$32,$31,$01,$00,$F8   ;86ED5D|        |      ;
                       db $81,$F8,$34,$31,$01,$00,$F8,$81   ;86ED65|        |      ;
                       db $F8,$36,$31,$01,$00,$F8,$81,$F8   ;86ED6D|        |      ;
                       db $38,$31,$01,$00,$F8,$81,$F8,$3A   ;86ED75|        |      ;
                       db $31,$01,$00,$F8,$81,$F8,$3C,$31   ;86ED7D|        |      ;
                       db $01,$00,$F8,$81,$F8,$50,$31,$01   ;86ED85|        |      ;
                       db $00,$F8,$81,$F8,$52,$31,$01,$00   ;86ED8D|        |      ;
                       db $F8,$81,$F8,$54,$31,$01,$00,$F8   ;86ED95|        |      ;
                       db $81,$F8,$56,$31,$01,$00,$F8,$81   ;86ED9D|        |      ;
                       db $F8,$58,$31,$01,$00,$F8,$81,$F8   ;86EDA5|        |      ;
                       db $5A,$31,$01,$00,$F8,$81,$F8,$5C   ;86EDAD|        |      ;
                       db $31,$01,$00,$F8,$81,$F8,$5E,$31   ;86EDB5|        |      ;
                       db $01,$00,$FC,$01,$FC,$C0,$31,$01   ;86EDBD|        |      ;
                       db $00,$FC,$01,$FC,$C1,$31,$01,$00   ;86EDC5|        |      ;
                       db $FC,$01,$FC,$C2,$31,$01,$00,$FC   ;86EDCD|        |      ;
                       db $01,$FC,$C3,$31,$01,$00,$FC,$01   ;86EDD5|        |      ;
                       db $FC,$C4,$31,$01,$00,$FC,$01,$FC   ;86EDDD|        |      ;
                       db $C5,$31,$01,$00,$FC,$01,$FC,$C6   ;86EDE5|        |      ;
                       db $31,$01,$00,$FC,$01,$FC,$C7,$31   ;86EDED|        |      ;
                       db $01,$00,$FC,$01,$FC,$C8,$31,$01   ;86EDF5|        |      ;
                       db $00,$FC,$01,$FC,$C9,$31,$01,$00   ;86EDFD|        |      ;
                       db $FC,$01,$FC,$CA,$31,$01,$00,$FC   ;86EE05|        |      ;
                       db $01,$FC,$CB,$31,$01,$00,$FC,$01   ;86EE0D|        |      ;
                       db $FC,$CC,$31,$01,$00,$FC,$01,$FC   ;86EE15|        |      ;
                       db $CD,$31,$01,$00,$FC,$01,$FC,$CE   ;86EE1D|        |      ;
                       db $31                               ;86EE25|        |      ;
 
       CODE_FL_86EE26:
                       PHB                                  ;86EE26|8B      |      ;
                       PHK                                  ;86EE27|4B      |      ;
                       PLB                                  ;86EE28|AB      |      ;
                       LDX.W $04F0                          ;86EE29|AEF004  |8604F0;
                       LDA.W $05CC,X                        ;86EE2C|BDCC05  |8605CC;
                       ASL A                                ;86EE2F|0A      |      ;
                       TAY                                  ;86EE30|A8      |      ;
                       LDA.W $04E8                          ;86EE31|ADE804  |8604E8;
                       CMP.W #$0003                         ;86EE34|C90300  |      ;
                       BCC +                                ;86EE37|9003    |86EE3C;
                       LDA.W #$0003                         ;86EE39|A90300  |      ;
 
                     + ASL A                                ;86EE3C|0A      |      ;
                       TAX                                  ;86EE3D|AA      |      ;
                       JSR.W (PTR16_86EE55,X)               ;86EE3E|FC55EE  |86EE55;
                       STA.W $198C                          ;86EE41|8D8C19  |86198C;
                       LDX.W $04F0                          ;86EE44|AEF004  |8604F0;
                       LDA.W $05CC,X                        ;86EE47|BDCC05  |8605CC;
                       CMP.W #$0009                         ;86EE4A|C90900  |      ;
                       BEQ +                                ;86EE4D|F004    |86EE53;
                       INC A                                ;86EE4F|1A      |      ;
                       STA.W $05CC,X                        ;86EE50|9DCC05  |8605CC;
 
                     + PLB                                  ;86EE53|AB      |      ;
                       RTL                                  ;86EE54|6B      |      ;
         PTR16_86EE55:
                       dw CODE_86EE5D                       ;86EE55|        |86EE5D;
                       dw CODE_86EE61                       ;86EE57|        |86EE61;
                       dw CODE_86EE65                       ;86EE59|        |86EE65;
                       dw CODE_86EE69                       ;86EE5B|        |86EE69;
 
          CODE_86EE5D:
                       LDA.W DATA8_86EE6D,Y                 ;86EE5D|B96DEE  |86EE6D;
                       RTS                                  ;86EE60|60      |      ;
 
          CODE_86EE61:
                       LDA.W DATA8_86EE81,Y                 ;86EE61|B981EE  |86EE81;
                       RTS                                  ;86EE64|60      |      ;
 
          CODE_86EE65:
                       LDA.W DATA8_86EE95,Y                 ;86EE65|B995EE  |86EE95;
                       RTS                                  ;86EE68|60      |      ;
 
          CODE_86EE69:
                       LDA.W DATA8_86EEA9,Y                 ;86EE69|B9A9EE  |86EEA9;
                       RTS                                  ;86EE6C|60      |      ;
 
         DATA8_86EE6D:
                       db $21,$00,$22,$00,$23,$00,$24,$00   ;86EE6D|        |      ;
                       db $25,$00,$26,$00,$27,$00,$28,$00   ;86EE75|        |      ;
                       db $29,$00,$2A,$00                   ;86EE7D|        |      ;
 
         DATA8_86EE81:
                       db $2B,$00,$2C,$00,$2D,$00,$2E,$00   ;86EE81|        |      ;
                       db $2F,$00,$30,$00,$31,$00,$32,$00   ;86EE89|        |      ;
                       db $33,$00,$34,$00                   ;86EE91|        |      ;
 
         DATA8_86EE95:
                       db $35,$00,$36,$00,$37,$00,$38,$00   ;86EE95|        |      ;
                       db $39,$00,$3A,$00,$3B,$00,$3C,$00   ;86EE9D|        |      ;
                       db $3D,$00,$3E,$00                   ;86EEA5|        |      ;
 
         DATA8_86EEA9:
                       db $41,$00,$42,$00,$43,$00,$44,$00   ;86EEA9|        |      ;
                       db $45,$00,$46,$00,$47,$00,$48,$00   ;86EEB1|        |      ;
                       db $49,$00,$4A,$00                   ;86EEB9|        |      ;
 
       CODE_FL_86EEBD:
                       PHB                                  ;86EEBD|8B      |      ;
                       PHK                                  ;86EEBE|4B      |      ;
                       PLB                                  ;86EEBF|AB      |      ;
                       LDX.W $04F0                          ;86EEC0|AEF004  |8604F0;
                       LDA.W $05CC,X                        ;86EEC3|BDCC05  |8605CC;
                       ASL A                                ;86EEC6|0A      |      ;
                       TAY                                  ;86EEC7|A8      |      ;
                       LDA.W $04E8                          ;86EEC8|ADE804  |8604E8;
                       CMP.W #$0003                         ;86EECB|C90300  |      ;
                       BCC +                                ;86EECE|9003    |86EED3;
                       LDA.W #$0003                         ;86EED0|A90300  |      ;
 
                     + ASL A                                ;86EED3|0A      |      ;
                       TAX                                  ;86EED4|AA      |      ;
                       JSR.W (PTR16_86EEEC,X)               ;86EED5|FCECEE  |86EEEC;
                       STA.W $198A                          ;86EED8|8D8A19  |86198A;
                       LDX.W $04F0                          ;86EEDB|AEF004  |8604F0;
                       LDA.W $05CC,X                        ;86EEDE|BDCC05  |8605CC;
                       CMP.W #$0009                         ;86EEE1|C90900  |      ;
                       BEQ +                                ;86EEE4|F004    |86EEEA;
                       INC A                                ;86EEE6|1A      |      ;
                       STA.W $05CC,X                        ;86EEE7|9DCC05  |8605CC;
 
                     + PLB                                  ;86EEEA|AB      |      ;
                       RTL                                  ;86EEEB|6B      |      ;
         PTR16_86EEEC:
                       dw CODE_86EEF4                       ;86EEEC|        |86EEF4;
                       dw CODE_86EEF8                       ;86EEEE|        |86EEF8;
                       dw CODE_86EEFC                       ;86EEF0|        |86EEFC;
                       dw CODE_86EF00                       ;86EEF2|        |86EF00;
 
          CODE_86EEF4:
                       LDA.W DATA8_86EF04,Y                 ;86EEF4|B904EF  |86EF04;
                       RTS                                  ;86EEF7|60      |      ;
 
          CODE_86EEF8:
                       LDA.W DATA8_86EF18,Y                 ;86EEF8|B918EF  |86EF18;
                       RTS                                  ;86EEFB|60      |      ;
 
          CODE_86EEFC:
                       LDA.W DATA8_86EF2C,Y                 ;86EEFC|B92CEF  |86EF2C;
                       RTS                                  ;86EEFF|60      |      ;
 
          CODE_86EF00:
                       LDA.W DATA8_86EF40,Y                 ;86EF00|B940EF  |86EF40;
                       RTS                                  ;86EF03|60      |      ;
 
         DATA8_86EF04:
                       db $51,$00,$52,$00,$53,$00,$54,$00   ;86EF04|        |      ;
                       db $55,$00,$56,$00,$57,$00,$58,$00   ;86EF0C|        |      ;
                       db $59,$00,$5A,$00                   ;86EF14|        |      ;
 
         DATA8_86EF18:
                       db $5B,$00,$5C,$00,$5D,$00,$5E,$00   ;86EF18|        |      ;
                       db $5F,$00,$60,$00,$61,$00,$62,$00   ;86EF20|        |      ;
                       db $63,$00,$64,$00                   ;86EF28|        |      ;
 
         DATA8_86EF2C:
                       db $65,$00,$66,$00,$67,$00,$68,$00   ;86EF2C|        |      ;
                       db $69,$00,$6A,$00,$6B,$00,$6C,$00   ;86EF34|        |      ;
                       db $6D,$00,$6E,$00                   ;86EF3C|        |      ;
 
         DATA8_86EF40:
                       db $71,$00,$72,$00,$73,$00,$74,$00   ;86EF40|        |      ;
                       db $75,$00,$76,$00,$77,$00,$78,$00   ;86EF48|        |      ;
                       db $79,$00,$7A,$00                   ;86EF50|        |      ;
 
       CODE_FL_86EF54:
                       PHB                                  ;86EF54|8B      |      ;
                       PHK                                  ;86EF55|4B      |      ;
                       PLB                                  ;86EF56|AB      |      ;
                       PHX                                  ;86EF57|DA      |      ;
                       LDA.W $06F8,X                        ;86EF58|BDF806  |8606F8;
                       ASL A                                ;86EF5B|0A      |      ;
                       TAY                                  ;86EF5C|A8      |      ;
                       LDA.W $04EA                          ;86EF5D|ADEA04  |8604EA;
                       CMP.W #$0003                         ;86EF60|C90300  |      ;
                       BCC +                                ;86EF63|9003    |86EF68;
                       LDA.W #$0003                         ;86EF65|A90300  |      ;
 
                     + ASL A                                ;86EF68|0A      |      ;
                       TAX                                  ;86EF69|AA      |      ;
                       JSR.W (PTR16_86EF82,X)               ;86EF6A|FC82EF  |86EF82;
                       STA.W $198C                          ;86EF6D|8D8C19  |86198C;
                       LDX.W $04F2                          ;86EF70|AEF204  |8604F2;
                       LDA.W $06F8,X                        ;86EF73|BDF806  |8606F8;
                       CMP.W #$0009                         ;86EF76|C90900  |      ;
                       BEQ +                                ;86EF79|F004    |86EF7F;
                       INC A                                ;86EF7B|1A      |      ;
                       STA.W $06F8,X                        ;86EF7C|9DF806  |8606F8;
 
                     + PLX                                  ;86EF7F|FA      |      ;
                       PLB                                  ;86EF80|AB      |      ;
                       RTL                                  ;86EF81|6B      |      ;
         PTR16_86EF82:
                       dw CODE_86EF8A                       ;86EF82|        |86EF8A;
                       dw CODE_86EF8E                       ;86EF84|        |86EF8E;
                       dw CODE_86EF92                       ;86EF86|        |86EF92;
                       dw CODE_86EF96                       ;86EF88|        |86EF96;
 
          CODE_86EF8A:
                       LDA.W DATA8_86EF9A,Y                 ;86EF8A|B99AEF  |86EF9A;
                       RTS                                  ;86EF8D|60      |      ;
 
          CODE_86EF8E:
                       LDA.W DATA8_86EFAE,Y                 ;86EF8E|B9AEEF  |86EFAE;
                       RTS                                  ;86EF91|60      |      ;
 
          CODE_86EF92:
                       LDA.W DATA8_86EFC2,Y                 ;86EF92|B9C2EF  |86EFC2;
                       RTS                                  ;86EF95|60      |      ;
 
          CODE_86EF96:
                       LDA.W DATA8_86EFD6,Y                 ;86EF96|B9D6EF  |86EFD6;
                       RTS                                  ;86EF99|60      |      ;
 
         DATA8_86EF9A:
                       db $81,$00,$82,$00,$83,$00,$84,$00   ;86EF9A|        |      ;
                       db $85,$00,$86,$00,$87,$00,$88,$00   ;86EFA2|        |      ;
                       db $89,$00,$8A,$00                   ;86EFAA|        |      ;
 
         DATA8_86EFAE:
                       db $8B,$00,$8C,$00,$8D,$00,$8E,$00   ;86EFAE|        |      ;
                       db $8F,$00,$90,$00,$91,$00,$92,$00   ;86EFB6|        |      ;
                       db $93,$00,$94,$00                   ;86EFBE|        |      ;
 
         DATA8_86EFC2:
                       db $95,$00,$96,$00,$97,$00,$98,$00   ;86EFC2|        |      ;
                       db $99,$00,$9A,$00,$9B,$00,$9C,$00   ;86EFCA|        |      ;
                       db $9D,$00,$9E,$00                   ;86EFD2|        |      ;
 
         DATA8_86EFD6:
                       db $A1,$00,$A2,$00,$A3,$00,$A4,$00   ;86EFD6|        |      ;
                       db $A5,$00,$A6,$00,$A7,$00,$A8,$00   ;86EFDE|        |      ;
                       db $A9,$00,$AA,$00                   ;86EFE6|        |      ;
 
       CODE_FL_86EFEA:
                       REP #$30                             ;86EFEA|C230    |      ;
                       LDA.W #$0000                         ;86EFEC|A90000  |      ;
                       STA.L $7E943E                        ;86EFEF|8F3E947E|7E943E;
                       STA.L $7E9440                        ;86EFF3|8F40947E|7E9440;
                       STA.L $7E9442                        ;86EFF7|8F42947E|7E9442;
                       LDA.L $7E944E                        ;86EFFB|AF4E947E|7E944E;
                       AND.W #$007F                         ;86EFFF|297F00  |      ;
                       STA.L $7E943E                        ;86F002|8F3E947E|7E943E;
                       LDA.L VS_Stage                       ;86F006|AFE2D17E|7ED1E2;
                       AND.W #$000F                         ;86F00A|290F00  |      ;
                       XBA                                  ;86F00D|EB      |      ;
                       LSR A                                ;86F00E|4A      |      ;
                       ORA.L $7E943E                        ;86F00F|0F3E947E|7E943E;
                       STA.L $7E943E                        ;86F013|8F3E947E|7E943E;
                       LDA.L VS_Difficulty-$7E0000          ;86F017|AF801A00|001A80;
                       AND.W #$0003                         ;86F01B|290300  |      ;
                       XBA                                  ;86F01E|EB      |      ;
                       ASL A                                ;86F01F|0A      |      ;
                       ASL A                                ;86F020|0A      |      ;
                       ASL A                                ;86F021|0A      |      ;
                       ORA.L $7E943E                        ;86F022|0F3E947E|7E943E;
                       STA.L $7E943E                        ;86F026|8F3E947E|7E943E;
                       LDA.L $7ED202                        ;86F02A|AF02D27E|7ED202;
                       AND.W #$0001                         ;86F02E|290100  |      ;
                       XBA                                  ;86F031|EB      |      ;
                       ASL A                                ;86F032|0A      |      ;
                       ASL A                                ;86F033|0A      |      ;
                       ASL A                                ;86F034|0A      |      ;
                       ASL A                                ;86F035|0A      |      ;
                       ASL A                                ;86F036|0A      |      ;
                       ORA.L $7E943E                        ;86F037|0F3E947E|7E943E;
                       STA.L $7E943E                        ;86F03B|8F3E947E|7E943E;
                       LDA.L $7ED218                        ;86F03F|AF18D27E|7ED218;
                       AND.W #$0001                         ;86F043|290100  |      ;
                       XBA                                  ;86F046|EB      |      ;
                       ASL A                                ;86F047|0A      |      ;
                       ASL A                                ;86F048|0A      |      ;
                       ASL A                                ;86F049|0A      |      ;
                       ASL A                                ;86F04A|0A      |      ;
                       ASL A                                ;86F04B|0A      |      ;
                       ASL A                                ;86F04C|0A      |      ;
                       ORA.L $7E943E                        ;86F04D|0F3E947E|7E943E;
                       STA.L $7E943E                        ;86F051|8F3E947E|7E943E;
                       LDA.L $7ED216                        ;86F055|AF16D27E|7ED216;
                       AND.W #$0001                         ;86F059|290100  |      ;
                       XBA                                  ;86F05C|EB      |      ;
                       ASL A                                ;86F05D|0A      |      ;
                       ASL A                                ;86F05E|0A      |      ;
                       ASL A                                ;86F05F|0A      |      ;
                       ASL A                                ;86F060|0A      |      ;
                       ASL A                                ;86F061|0A      |      ;
                       ASL A                                ;86F062|0A      |      ;
                       ASL A                                ;86F063|0A      |      ;
                       ORA.L $7E943E                        ;86F064|0F3E947E|7E943E;
                       STA.L $7E943E                        ;86F068|8F3E947E|7E943E;
                       LDA.L $7ED216                        ;86F06C|AF16D27E|7ED216;
                       AND.W #$000E                         ;86F070|290E00  |      ;
                       LSR A                                ;86F073|4A      |      ;
                       STA.L $7E9440                        ;86F074|8F40947E|7E9440;
                       STZ.B $00                            ;86F078|6400    |000000;
                       LDA.L $7ED1E6                        ;86F07A|AFE6D17E|7ED1E6;
                       JSR.W CODE_FN_86F1C2                 ;86F07E|20C2F1  |86F1C2;
                       STA.B $00                            ;86F081|8500    |000000;
                       LDA.L $7ED1E7                        ;86F083|AFE7D17E|7ED1E7;
                       JSR.W CODE_FN_86F1C2                 ;86F087|20C2F1  |86F1C2;
                       ASL A                                ;86F08A|0A      |      ;
                       ORA.B $00                            ;86F08B|0500    |000000;
                       STA.B $00                            ;86F08D|8500    |000000;
                       LDA.L $7ED1E8                        ;86F08F|AFE8D17E|7ED1E8;
                       JSR.W CODE_FN_86F1C2                 ;86F093|20C2F1  |86F1C2;
                       ASL A                                ;86F096|0A      |      ;
                       ASL A                                ;86F097|0A      |      ;
                       ORA.B $00                            ;86F098|0500    |000000;
                       STA.B $00                            ;86F09A|8500    |000000;
                       LDA.L $7ED1E9                        ;86F09C|AFE9D17E|7ED1E9;
                       JSR.W CODE_FN_86F1C2                 ;86F0A0|20C2F1  |86F1C2;
                       ASL A                                ;86F0A3|0A      |      ;
                       ASL A                                ;86F0A4|0A      |      ;
                       ASL A                                ;86F0A5|0A      |      ;
                       ORA.B $00                            ;86F0A6|0500    |000000;
                       STA.B $00                            ;86F0A8|8500    |000000;
                       LDA.L $7ED1EA                        ;86F0AA|AFEAD17E|7ED1EA;
                       JSR.W CODE_FN_86F1C2                 ;86F0AE|20C2F1  |86F1C2;
                       ASL A                                ;86F0B1|0A      |      ;
                       ASL A                                ;86F0B2|0A      |      ;
                       ASL A                                ;86F0B3|0A      |      ;
                       ASL A                                ;86F0B4|0A      |      ;
                       ORA.B $00                            ;86F0B5|0500    |000000;
                       STA.B $00                            ;86F0B7|8500    |000000;
                       LDA.L $7ED1EB                        ;86F0B9|AFEBD17E|7ED1EB;
                       JSR.W CODE_FN_86F1C2                 ;86F0BD|20C2F1  |86F1C2;
                       ASL A                                ;86F0C0|0A      |      ;
                       ASL A                                ;86F0C1|0A      |      ;
                       ASL A                                ;86F0C2|0A      |      ;
                       ASL A                                ;86F0C3|0A      |      ;
                       ASL A                                ;86F0C4|0A      |      ;
                       ORA.B $00                            ;86F0C5|0500    |000000;
                       STA.B $00                            ;86F0C7|8500    |000000;
                       LDA.L $7ED1EC                        ;86F0C9|AFECD17E|7ED1EC;
                       JSR.W CODE_FN_86F1C2                 ;86F0CD|20C2F1  |86F1C2;
                       ASL A                                ;86F0D0|0A      |      ;
                       ASL A                                ;86F0D1|0A      |      ;
                       ASL A                                ;86F0D2|0A      |      ;
                       ASL A                                ;86F0D3|0A      |      ;
                       ASL A                                ;86F0D4|0A      |      ;
                       ASL A                                ;86F0D5|0A      |      ;
                       ORA.B $00                            ;86F0D6|0500    |000000;
                       STA.B $00                            ;86F0D8|8500    |000000;
                       LDA.L $7ED1ED                        ;86F0DA|AFEDD17E|7ED1ED;
                       JSR.W CODE_FN_86F1C2                 ;86F0DE|20C2F1  |86F1C2;
                       ASL A                                ;86F0E1|0A      |      ;
                       ASL A                                ;86F0E2|0A      |      ;
                       ASL A                                ;86F0E3|0A      |      ;
                       ASL A                                ;86F0E4|0A      |      ;
                       ASL A                                ;86F0E5|0A      |      ;
                       ASL A                                ;86F0E6|0A      |      ;
                       ASL A                                ;86F0E7|0A      |      ;
                       ORA.B $00                            ;86F0E8|0500    |000000;
                       STA.B $00                            ;86F0EA|8500    |000000;
                       ASL A                                ;86F0EC|0A      |      ;
                       ASL A                                ;86F0ED|0A      |      ;
                       ASL A                                ;86F0EE|0A      |      ;
                       ORA.L $7E9440                        ;86F0EF|0F40947E|7E9440;
                       STA.L $7E9440                        ;86F0F3|8F40947E|7E9440;
                       LDA.L $7E944E                        ;86F0F7|AF4E947E|7E944E;
                       AND.W #$007F                         ;86F0FB|297F00  |      ;
                       STA.B $00                            ;86F0FE|8500    |000000;
                       LDA.L VS_Stage                       ;86F100|AFE2D17E|7ED1E2;
                       AND.W #$000F                         ;86F104|290F00  |      ;
                       STA.B $02                            ;86F107|8502    |000002;
                       LDA.L VS_Difficulty-$7E0000          ;86F109|AF801A00|001A80;
                       AND.W #$0003                         ;86F10D|290300  |      ;
                       STA.B $04                            ;86F110|8504    |000004;
                       LDA.L $7ED202                        ;86F112|AF02D27E|7ED202;
                       AND.W #$0001                         ;86F116|290100  |      ;
                       STA.B $06                            ;86F119|8506    |000006;
                       LDA.L $7ED216                        ;86F11B|AF16D27E|7ED216;
                       AND.W #$000F                         ;86F11F|290F00  |      ;
                       STA.B $08                            ;86F122|8508    |000008;
                       LDA.L $7ED218                        ;86F124|AF18D27E|7ED218;
                       AND.W #$0001                         ;86F128|290100  |      ;
                       STA.B $0A                            ;86F12B|850A    |00000A;
                       LDA.L $7ED1E6                        ;86F12D|AFE6D17E|7ED1E6;
                       JSR.W CODE_FN_86F1C2                 ;86F131|20C2F1  |86F1C2;
                       STA.B $0C                            ;86F134|850C    |00000C;
                       LDA.L $7ED1E7                        ;86F136|AFE7D17E|7ED1E7;
                       JSR.W CODE_FN_86F1C2                 ;86F13A|20C2F1  |86F1C2;
                       CLC                                  ;86F13D|18      |      ;
                       ADC.B $0C                            ;86F13E|650C    |00000C;
                       STA.B $0C                            ;86F140|850C    |00000C;
                       LDA.L $7ED1E8                        ;86F142|AFE8D17E|7ED1E8;
                       JSR.W CODE_FN_86F1C2                 ;86F146|20C2F1  |86F1C2;
                       CLC                                  ;86F149|18      |      ;
                       ADC.B $0C                            ;86F14A|650C    |00000C;
                       STA.B $0C                            ;86F14C|850C    |00000C;
                       LDA.L $7ED1E9                        ;86F14E|AFE9D17E|7ED1E9;
                       JSR.W CODE_FN_86F1C2                 ;86F152|20C2F1  |86F1C2;
                       CLC                                  ;86F155|18      |      ;
                       ADC.B $0C                            ;86F156|650C    |00000C;
                       STA.B $0C                            ;86F158|850C    |00000C;
                       LDA.L $7ED1EA                        ;86F15A|AFEAD17E|7ED1EA;
                       JSR.W CODE_FN_86F1C2                 ;86F15E|20C2F1  |86F1C2;
                       CLC                                  ;86F161|18      |      ;
                       ADC.B $0C                            ;86F162|650C    |00000C;
                       STA.B $0C                            ;86F164|850C    |00000C;
                       LDA.L $7ED1EB                        ;86F166|AFEBD17E|7ED1EB;
                       JSR.W CODE_FN_86F1C2                 ;86F16A|20C2F1  |86F1C2;
                       CLC                                  ;86F16D|18      |      ;
                       ADC.B $0C                            ;86F16E|650C    |00000C;
                       STA.B $0C                            ;86F170|850C    |00000C;
                       LDA.L $7ED1EC                        ;86F172|AFECD17E|7ED1EC;
                       JSR.W CODE_FN_86F1C2                 ;86F176|20C2F1  |86F1C2;
                       CLC                                  ;86F179|18      |      ;
                       ADC.B $0C                            ;86F17A|650C    |00000C;
                       STA.B $0C                            ;86F17C|850C    |00000C;
                       LDA.L $7ED1ED                        ;86F17E|AFEDD17E|7ED1ED;
                       JSR.W CODE_FN_86F1C2                 ;86F182|20C2F1  |86F1C2;
                       CLC                                  ;86F185|18      |      ;
                       ADC.B $0C                            ;86F186|650C    |00000C;
                       STA.B $0C                            ;86F188|850C    |00000C;
                       CLC                                  ;86F18A|18      |      ;
                       ADC.B $00                            ;86F18B|6500    |000000;
                       CLC                                  ;86F18D|18      |      ;
                       ADC.B $02                            ;86F18E|6502    |000002;
                       CLC                                  ;86F190|18      |      ;
                       ADC.B $04                            ;86F191|6504    |000004;
                       CLC                                  ;86F193|18      |      ;
                       ADC.B $06                            ;86F194|6506    |000006;
                       CLC                                  ;86F196|18      |      ;
                       ADC.B $08                            ;86F197|6508    |000008;
                       CLC                                  ;86F199|18      |      ;
                       ADC.B $0A                            ;86F19A|650A    |00000A;
                       EOR.W #$02DB                         ;86F19C|49DB02  |      ;
                       AND.W #$03FF                         ;86F19F|29FF03  |      ;
                       STA.B $00                            ;86F1A2|8500    |000000;
                       AND.W #$0003                         ;86F1A4|290300  |      ;
                       XBA                                  ;86F1A7|EB      |      ;
                       ASL A                                ;86F1A8|0A      |      ;
                       ASL A                                ;86F1A9|0A      |      ;
                       ASL A                                ;86F1AA|0A      |      ;
                       ASL A                                ;86F1AB|0A      |      ;
                       ASL A                                ;86F1AC|0A      |      ;
                       ASL A                                ;86F1AD|0A      |      ;
                       ORA.L $7E9440                        ;86F1AE|0F40947E|7E9440;
                       STA.L $7E9440                        ;86F1B2|8F40947E|7E9440;
                       LDA.B $00                            ;86F1B6|A500    |000000;
                       AND.W #$03FC                         ;86F1B8|29FC03  |      ;
                       LSR A                                ;86F1BB|4A      |      ;
                       LSR A                                ;86F1BC|4A      |      ;
                       STA.L $7E9442                        ;86F1BD|8F42947E|7E9442;
                       RTL                                  ;86F1C1|6B      |      ;
 
       CODE_FN_86F1C2:
                       AND.W #$00FF                         ;86F1C2|29FF00  |      ;
                       CMP.W #$0000                         ;86F1C5|C90000  |      ;
                       BEQ +                                ;86F1C8|F003    |86F1CD;
                       LDA.W #$0001                         ;86F1CA|A90100  |      ;
 
                     + RTS                                  ;86F1CD|60      |      ;
 
       CODE_FL_86F1CE:
                       REP #$30                             ;86F1CE|C230    |      ;
                       LDA.L $7E943E                        ;86F1D0|AF3E947E|7E943E;
                       AND.W #$007F                         ;86F1D4|297F00  |      ;
                       STA.L $7E944E                        ;86F1D7|8F4E947E|7E944E;
                       LDA.L $7E943E                        ;86F1DB|AF3E947E|7E943E;
                       AND.W #$0780                         ;86F1DF|298007  |      ;
                       ASL A                                ;86F1E2|0A      |      ;
                       XBA                                  ;86F1E3|EB      |      ;
                       STA.L VS_Stage                       ;86F1E4|8FE2D17E|7ED1E2;
                       LDA.L VS_Difficulty-$7E0000          ;86F1E8|AF801A00|001A80;
                       STA.L $7E66CA                        ;86F1EC|8FCA667E|7E66CA;
                       LDA.L $7E943E                        ;86F1F0|AF3E947E|7E943E;
                       AND.W #$1800                         ;86F1F4|290018  |      ;
                       LSR A                                ;86F1F7|4A      |      ;
                       LSR A                                ;86F1F8|4A      |      ;
                       LSR A                                ;86F1F9|4A      |      ;
                       XBA                                  ;86F1FA|EB      |      ;
                       STA.L VS_Difficulty-$7E0000          ;86F1FB|8F801A00|001A80;
                       LDA.L $7E943E                        ;86F1FF|AF3E947E|7E943E;
                       AND.W #$2000                         ;86F203|290020  |      ;
                       XBA                                  ;86F206|EB      |      ;
                       LSR A                                ;86F207|4A      |      ;
                       LSR A                                ;86F208|4A      |      ;
                       LSR A                                ;86F209|4A      |      ;
                       LSR A                                ;86F20A|4A      |      ;
                       LSR A                                ;86F20B|4A      |      ;
                       SEP #$20                             ;86F20C|E220    |      ;
                       STA.L $7ED202                        ;86F20E|8F02D27E|7ED202;
                       REP #$20                             ;86F212|C220    |      ;
                       LDA.L $7E943E                        ;86F214|AF3E947E|7E943E;
                       AND.W #$4000                         ;86F218|290040  |      ;
                       XBA                                  ;86F21B|EB      |      ;
                       LSR A                                ;86F21C|4A      |      ;
                       LSR A                                ;86F21D|4A      |      ;
                       LSR A                                ;86F21E|4A      |      ;
                       LSR A                                ;86F21F|4A      |      ;
                       LSR A                                ;86F220|4A      |      ;
                       LSR A                                ;86F221|4A      |      ;
                       STA.L $7ED218                        ;86F222|8F18D27E|7ED218;
                       LDA.L $7E943E                        ;86F226|AF3E947E|7E943E;
                       AND.W #$8000                         ;86F22A|290080  |      ;
                       XBA                                  ;86F22D|EB      |      ;
                       LSR A                                ;86F22E|4A      |      ;
                       LSR A                                ;86F22F|4A      |      ;
                       LSR A                                ;86F230|4A      |      ;
                       LSR A                                ;86F231|4A      |      ;
                       LSR A                                ;86F232|4A      |      ;
                       LSR A                                ;86F233|4A      |      ;
                       LSR A                                ;86F234|4A      |      ;
                       STA.L $7ED216                        ;86F235|8F16D27E|7ED216;
                       LDA.L $7E9440                        ;86F239|AF40947E|7E9440;
                       AND.W #$0007                         ;86F23D|290700  |      ;
                       ASL A                                ;86F240|0A      |      ;
                       ORA.L $7ED216                        ;86F241|0F16D27E|7ED216;
                       STA.L $7ED216                        ;86F245|8F16D27E|7ED216;
                       LDA.L $7E9440                        ;86F249|AF40947E|7E9440;
                       AND.W #$07F8                         ;86F24D|29F807  |      ;
                       LSR A                                ;86F250|4A      |      ;
                       LSR A                                ;86F251|4A      |      ;
                       LSR A                                ;86F252|4A      |      ;
                       STA.B $00                            ;86F253|8500    |000000;
                       LDX.W #$0000                         ;86F255|A20000  |      ;
 
                     - LDA.B $00                            ;86F258|A500    |000000;
                       LSR A                                ;86F25A|4A      |      ;
                       STA.B $00                            ;86F25B|8500    |000000;
                       BCC +                                ;86F25D|9005    |86F264;
                       LDA.W #$0002                         ;86F25F|A90200  |      ;
                       BRA ++                               ;86F262|8003    |86F267;
 
                     + LDA.W #$0000                         ;86F264|A90000  |      ;
 
                    ++ SEP #$20                             ;86F267|E220    |      ;
                       STA.L $7ED1E6,X                      ;86F269|9FE6D17E|7ED1E6;
                       REP #$20                             ;86F26D|C220    |      ;
                       INX                                  ;86F26F|E8      |      ;
                       CPX.W #$0008                         ;86F270|E00800  |      ;
                       BNE -                                ;86F273|D0E3    |86F258;
                       RTL                                  ;86F275|6B      |      ;
 
       CODE_FL_86F276:
                       REP #$30                             ;86F276|C230    |      ;
                       LDA.L $7E9440                        ;86F278|AF40947E|7E9440;
                       AND.W #$C000                         ;86F27C|2900C0  |      ;
                       XBA                                  ;86F27F|EB      |      ;
                       LSR A                                ;86F280|4A      |      ;
                       LSR A                                ;86F281|4A      |      ;
                       LSR A                                ;86F282|4A      |      ;
                       LSR A                                ;86F283|4A      |      ;
                       LSR A                                ;86F284|4A      |      ;
                       LSR A                                ;86F285|4A      |      ;
                       STA.B $00                            ;86F286|8500    |000000;
                       LDA.L $7E9442                        ;86F288|AF42947E|7E9442;
                       AND.W #$00FF                         ;86F28C|29FF00  |      ;
                       ASL A                                ;86F28F|0A      |      ;
                       ASL A                                ;86F290|0A      |      ;
                       ORA.B $00                            ;86F291|0500    |000000;
                       EOR.W #$02DB                         ;86F293|49DB02  |      ;
                       STA.B $00                            ;86F296|8500    |000000;
                       STZ.B $0C                            ;86F298|640C    |00000C;
                       LDA.L $7ED1E6                        ;86F29A|AFE6D17E|7ED1E6;
                       JSR.W CODE_FN_86F357                 ;86F29E|2057F3  |86F357;
                       STA.B $0C                            ;86F2A1|850C    |00000C;
                       LDA.L $7ED1E7                        ;86F2A3|AFE7D17E|7ED1E7;
                       JSR.W CODE_FN_86F357                 ;86F2A7|2057F3  |86F357;
                       CLC                                  ;86F2AA|18      |      ;
                       ADC.B $0C                            ;86F2AB|650C    |00000C;
                       STA.B $0C                            ;86F2AD|850C    |00000C;
                       LDA.L $7ED1E8                        ;86F2AF|AFE8D17E|7ED1E8;
                       JSR.W CODE_FN_86F357                 ;86F2B3|2057F3  |86F357;
                       CLC                                  ;86F2B6|18      |      ;
                       ADC.B $0C                            ;86F2B7|650C    |00000C;
                       STA.B $0C                            ;86F2B9|850C    |00000C;
                       LDA.L $7ED1E9                        ;86F2BB|AFE9D17E|7ED1E9;
                       JSR.W CODE_FN_86F357                 ;86F2BF|2057F3  |86F357;
                       CLC                                  ;86F2C2|18      |      ;
                       ADC.B $0C                            ;86F2C3|650C    |00000C;
                       STA.B $0C                            ;86F2C5|850C    |00000C;
                       LDA.L $7ED1EA                        ;86F2C7|AFEAD17E|7ED1EA;
                       JSR.W CODE_FN_86F357                 ;86F2CB|2057F3  |86F357;
                       CLC                                  ;86F2CE|18      |      ;
                       ADC.B $0C                            ;86F2CF|650C    |00000C;
                       STA.B $0C                            ;86F2D1|850C    |00000C;
                       LDA.L $7ED1EB                        ;86F2D3|AFEBD17E|7ED1EB;
                       JSR.W CODE_FN_86F357                 ;86F2D7|2057F3  |86F357;
                       CLC                                  ;86F2DA|18      |      ;
                       ADC.B $0C                            ;86F2DB|650C    |00000C;
                       STA.B $0C                            ;86F2DD|850C    |00000C;
                       LDA.L $7ED1EC                        ;86F2DF|AFECD17E|7ED1EC;
                       JSR.W CODE_FN_86F357                 ;86F2E3|2057F3  |86F357;
                       CLC                                  ;86F2E6|18      |      ;
                       ADC.B $0C                            ;86F2E7|650C    |00000C;
                       STA.B $0C                            ;86F2E9|850C    |00000C;
                       LDA.L $7ED1ED                        ;86F2EB|AFEDD17E|7ED1ED;
                       JSR.W CODE_FN_86F357                 ;86F2EF|2057F3  |86F357;
                       CLC                                  ;86F2F2|18      |      ;
                       ADC.B $0C                            ;86F2F3|650C    |00000C;
                       STA.B $0C                            ;86F2F5|850C    |00000C;
                       LDA.L $7E944E                        ;86F2F7|AF4E947E|7E944E;
                       AND.W #$007F                         ;86F2FB|297F00  |      ;
                       STA.B $02                            ;86F2FE|8502    |000002;
                       LDA.L VS_Stage                       ;86F300|AFE2D17E|7ED1E2;
                       AND.W #$000F                         ;86F304|290F00  |      ;
                       STA.B $04                            ;86F307|8504    |000004;
                       LDA.L VS_Difficulty-$7E0000          ;86F309|AF801A00|001A80;
                       AND.W #$0003                         ;86F30D|290300  |      ;
                       STA.B $06                            ;86F310|8506    |000006;
                       LDA.L $7ED202                        ;86F312|AF02D27E|7ED202;
                       AND.W #$0001                         ;86F316|290100  |      ;
                       STA.B $08                            ;86F319|8508    |000008;
                       LDA.L $7ED216                        ;86F31B|AF16D27E|7ED216;
                       AND.W #$000F                         ;86F31F|290F00  |      ;
                       STA.B $0A                            ;86F322|850A    |00000A;
                       LDA.L $7ED218                        ;86F324|AF18D27E|7ED218;
                       AND.W #$0001                         ;86F328|290100  |      ;
                       CLC                                  ;86F32B|18      |      ;
                       ADC.B $02                            ;86F32C|6502    |000002;
                       CLC                                  ;86F32E|18      |      ;
                       ADC.B $04                            ;86F32F|6504    |000004;
                       CLC                                  ;86F331|18      |      ;
                       ADC.B $06                            ;86F332|6506    |000006;
                       CLC                                  ;86F334|18      |      ;
                       ADC.B $08                            ;86F335|6508    |000008;
                       CLC                                  ;86F337|18      |      ;
                       ADC.B $0A                            ;86F338|650A    |00000A;
                       CLC                                  ;86F33A|18      |      ;
                       ADC.B $0C                            ;86F33B|650C    |00000C;
                       AND.W #$03FF                         ;86F33D|29FF03  |      ;
                       CMP.B $00                            ;86F340|C500    |000000;
                       BNE +                                ;86F342|D004    |86F348;
                       STZ.W $0338                          ;86F344|9C3803  |830338;
                       RTL                                  ;86F347|6B      |      ;
 
                     + LDA.W #$0001                         ;86F348|A90100  |      ;
                       STA.W $0338                          ;86F34B|8D3803  |000338;
                       LDA.L $7E66CA                        ;86F34E|AFCA667E|7E66CA;
                       STA.L VS_Difficulty-$7E0000          ;86F352|8F801A00|001A80;
                       RTL                                  ;86F356|6B      |      ;
 
       CODE_FN_86F357:
                       AND.W #$00FF                         ;86F357|29FF00  |      ;
                       BEQ +                                ;86F35A|F003    |86F35F;
                       LDA.W #$0001                         ;86F35C|A90100  |      ;
 
                     + RTS                                  ;86F35F|60      |      ;
 
       CODE_FL_86F360:
                       JSL.L CODE_FL_89D9CC                 ;86F360|22CCD989|89D9CC;
                       BCS +                                ;86F364|B013    |86F379;
                       JSL.L CODE_FL_89DA16                 ;86F366|2216DA89|89DA16;
                       JSL.L CODE_FL_86F1CE                 ;86F36A|22CEF186|86F1CE;
                       JSL.L CODE_FL_86F276                 ;86F36E|2276F286|86F276;
                       LDA.W #$0001                         ;86F372|A90100  |      ;
                       STA.W $1A82                          ;86F375|8D821A  |831A82;
                       RTL                                  ;86F378|6B      |      ;
 
                     + LDA.W #$0001                         ;86F379|A90100  |      ;
                       STA.W $0338                          ;86F37C|8D3803  |000338;
                       LDA.L $7E66CA                        ;86F37F|AFCA667E|7E66CA;
                       STA.L VS_Difficulty-$7E0000          ;86F383|8F801A00|001A80;
                       RTL                                  ;86F387|6B      |      ;
                       db $D5,$00,$00,$F8,$01,$02,$0A,$05   ;86F388|        |      ;
                       db $FC,$0A,$FB,$0C,$C2,$9D,$F3,$A2   ;86F390|        |      ;
                       db $F3,$9D,$F3,$9D,$F3,$F9,$01,$DB   ;86F398|        |      ;
                       db $A4,$F3,$F9,$02,$D1,$F5,$FF,$C2   ;86F3A0|        |      ;
                       db $66,$F8,$49,$F4,$00,$00,$00,$00   ;86F3A8|        |      ;
                       db $C2,$89,$F8,$5A,$F4,$00,$00,$00   ;86F3B0|        |      ;
                       db $00,$C2,$AD,$F8,$6B,$F4,$00,$00   ;86F3B8|        |      ;
                       db $00,$00,$C2,$EF,$F8,$7D,$F4,$00   ;86F3C0|        |      ;
                       db $00,$00,$00,$C2,$34,$F9,$96,$F4   ;86F3C8|        |      ;
                       db $00,$00,$00,$00,$C2,$A1,$F9,$C5   ;86F3D0|        |      ;
                       db $F4,$00,$00,$00,$00,$C2,$0E,$FA   ;86F3D8|        |      ;
                       db $0B,$F5,$00,$00,$00,$00,$C2,$9F   ;86F3E0|        |      ;
                       db $FA,$5C,$F5,$00,$00,$00,$00,$C2   ;86F3E8|        |      ;
                       db $3E,$FB,$CF,$F5,$00,$00,$00,$00   ;86F3F0|        |      ;
                       db $C2,$28,$FC,$52,$F6,$00,$00,$00   ;86F3F8|        |      ;
                       db $00,$C2,$98,$FD,$6B,$F7,$00,$00   ;86F400|        |      ;
                       db $00,$00,$C2,$E3,$FD,$A7,$F7,$00   ;86F408|        |      ;
                       db $00,$00,$00,$C2,$55,$FE,$F3,$F7   ;86F410|        |      ;
                       db $00,$00,$00,$00,$C2,$7A,$FE,$08   ;86F418|        |      ;
                       db $F8,$00,$00,$00,$00,$C2,$9F,$FE   ;86F420|        |      ;
                       db $1F,$F8,$00,$00,$00,$00,$C2,$C3   ;86F428|        |      ;
                       db $FE,$37,$F8,$00,$00,$00,$00,$C2   ;86F430|        |      ;
                       db $E3,$FE,$51,$F8,$00,$00,$00,$00   ;86F438|        |      ;
                       db $C2,$05,$FF,$64,$F8,$00,$00,$00   ;86F440|        |      ;
                       db $00,$F5,$C8,$0F,$24,$1D,$31,$45   ;86F448|        |      ;
                       db $FD,$F6,$18,$0A,$18,$49,$7C,$AB   ;86F450|        |      ;
                       db $96,$FF,$F5,$C8,$0F,$25,$19,$31   ;86F458|        |      ;
                       db $45,$FD,$F6,$18,$0A,$18,$49,$7C   ;86F460|        |      ;
                       db $AB,$96,$FF,$F5,$C8,$0F,$18,$0C   ;86F468|        |      ;
                       db $14,$2D,$F1,$82,$AB,$82,$22,$FD   ;86F470|        |      ;
                       db $17,$1B,$2B,$0B,$FF,$F5,$C8,$0F   ;86F478|        |      ;
                       db $0B,$34,$37,$1E,$F1,$6C,$61,$6F   ;86F480|        |      ;
                       db $A9,$61,$FD,$36,$F1,$13,$13,$45   ;86F488|        |      ;
                       db $4A,$37,$10,$58,$0C,$FF,$F5,$C8   ;86F490|        |      ;
                       db $0F,$0B,$34,$37,$1E,$F1,$17,$59   ;86F498|        |      ;
                       db $1C,$0B,$36,$FD,$16,$32,$1D,$13   ;86F4A0|        |      ;
                       db $34,$E4,$E3,$F5,$11,$35,$15,$11   ;86F4A8|        |      ;
                       db $23,$F1,$17,$1B,$2B,$0B,$FD,$15   ;86F4B0|        |      ;
                       db $58,$36,$F1,$29,$1C,$21,$C8,$0B   ;86F4B8|        |      ;
                       db $3F,$E1,$DB,$96,$F4,$F5,$C8,$0F   ;86F4C0|        |      ;
                       db $8B,$AB,$7A,$5E,$AB,$97,$AB,$28   ;86F4C8|        |      ;
                       db $45,$FD,$9E,$83,$AB,$16,$32,$7C   ;86F4D0|        |      ;
                       db $AB,$96,$E4,$E3,$F5,$8B,$AB,$7A   ;86F4D8|        |      ;
                       db $5E,$AB,$97,$AB,$22,$1D,$10,$FD   ;86F4E0|        |      ;
                       db $22,$F1,$1C,$37,$16,$0C,$1F,$2F   ;86F4E8|        |      ;
                       db $59,$1C,$E3,$F5,$5D,$87,$95,$A2   ;86F4F0|        |      ;
                       db $87,$8A,$38,$FD,$0B,$11,$1B,$0F   ;86F4F8|        |      ;
                       db $0A,$32,$37,$42,$C8,$0B,$3F,$E1   ;86F500|        |      ;
                       db $DB,$C5,$F4,$F5,$C8,$0F,$66,$63   ;86F508|        |      ;
                       db $5A,$36,$FD,$10,$18,$0C,$7C,$AB   ;86F510|        |      ;
                       db $96,$E4,$E3,$F5,$0B,$59,$1C,$0B   ;86F518|        |      ;
                       db $22,$F1,$3E,$0F,$37,$45,$FD,$66   ;86F520|        |      ;
                       db $63,$5A,$1F,$F1,$6A,$A6,$83,$87   ;86F528|        |      ;
                       db $8E,$E3,$F5,$73,$5B,$66,$63,$5A   ;86F530|        |      ;
                       db $36,$FD,$21,$30,$0C,$1F,$23,$AD   ;86F538|        |      ;
                       db $E3,$F5,$33,$37,$14,$2D,$F1,$46   ;86F540|        |      ;
                       db $0C,$3E,$12,$15,$FD,$36,$16,$32   ;86F548|        |      ;
                       db $1D,$F1,$0B,$0B,$2F,$C8,$0B,$3F   ;86F550|        |      ;
                       db $E1,$DB,$0B,$F5,$F5,$C8,$0B,$01   ;86F558|        |      ;
                       db $C8,$0F,$66,$6C,$AB,$8E,$44,$1B   ;86F560|        |      ;
                       db $FD,$61,$81,$5A,$16,$32,$7C,$AB   ;86F568|        |      ;
                       db $96,$E4,$E3,$F5,$C8,$0B,$01,$C8   ;86F570|        |      ;
                       db $0F,$1B,$22,$80,$5C,$87,$96,$38   ;86F578|        |      ;
                       db $FD,$C8,$0B,$05,$C8,$0F,$66,$6C   ;86F580|        |      ;
                       db $AB,$8E,$13,$0C,$17,$0B,$E3,$F5   ;86F588|        |      ;
                       db $40,$37,$49,$45,$F1,$C8,$0B,$03   ;86F590|        |      ;
                       db $00,$C8,$0F,$2C,$22,$FD,$66,$6C   ;86F598|        |      ;
                       db $AB,$8E,$38,$0A,$32,$37,$42,$C8   ;86F5A0|        |      ;
                       db $0B,$3F,$E3,$F5,$C8,$0F,$61,$A9   ;86F5A8|        |      ;
                       db $9C,$36,$FD,$29,$1B,$12,$42,$15   ;86F5B0|        |      ;
                       db $1C,$E3,$F5,$19,$0E,$17,$47,$FD   ;86F5B8|        |      ;
                       db $5D,$87,$95,$A2,$87,$8A,$42,$2F   ;86F5C0|        |      ;
                       db $C8,$0B,$3F,$E1,$DB,$5C,$F5,$F5   ;86F5C8|        |      ;
                       db $C8,$0F,$10,$2B,$30,$33,$19,$F1   ;86F5D0|        |      ;
                       db $1C,$0F,$3F,$45,$FD,$9C,$71,$82   ;86F5D8|        |      ;
                       db $36,$12,$16,$7C,$AB,$96,$E4,$E3   ;86F5E0|        |      ;
                       db $F5,$1B,$28,$31,$F1,$1B,$2B,$9C   ;86F5E8|        |      ;
                       db $8F,$82,$C8,$0B,$3F,$E3,$F5,$06   ;86F5F0|        |      ;
                       db $00,$C8,$0F,$22,$2C,$37,$42,$0B   ;86F5F8|        |      ;
                       db $38,$FD,$2F,$0C,$0B,$14,$33,$1C   ;86F600|        |      ;
                       db $32,$2F,$C8,$0B,$3F,$E3,$F5,$C8   ;86F608|        |      ;
                       db $0F,$14,$0B,$15,$58,$23,$F1,$12   ;86F610|        |      ;
                       db $59,$13,$0C,$FD,$0F,$37,$19,$37   ;86F618|        |      ;
                       db $42,$2F,$C8,$0B,$3F,$E3,$F5,$06   ;86F620|        |      ;
                       db $00,$C8,$0F,$2C,$37,$45,$FD,$2C   ;86F628|        |      ;
                       db $22,$19,$31,$1E,$12,$33,$47,$E3   ;86F630|        |      ;
                       db $F5,$AC,$AC,$AC,$AC,$AC,$18,$33   ;86F638|        |      ;
                       db $23,$FD,$0A,$1D,$22,$F1,$0E,$19   ;86F640|        |      ;
                       db $22,$15,$29,$C8,$0B,$3F,$E1,$DB   ;86F648|        |      ;
                       db $CF,$F5,$F5,$C8,$0F,$63,$87,$9D   ;86F650|        |      ;
                       db $A7,$AB,$69,$1D,$FD,$19,$0B,$17   ;86F658|        |      ;
                       db $37,$16,$32,$7C,$AB,$96,$E4,$E3   ;86F660|        |      ;
                       db $F5,$46,$0C,$3E,$12,$15,$F1,$33   ;86F668|        |      ;
                       db $37,$14,$45,$FD,$0A,$0B,$1C,$36   ;86F670|        |      ;
                       db $F1,$13,$0C,$3B,$10,$C8,$0B,$3F   ;86F678|        |      ;
                       db $E3,$F5,$C8,$0F,$8B,$AB,$7A,$5E   ;86F680|        |      ;
                       db $AB,$97,$AB,$1F,$FD,$14,$17,$19   ;86F688|        |      ;
                       db $30,$F1,$0F,$1A,$42,$2F,$C8,$0B   ;86F690|        |      ;
                       db $3F,$E3,$F5,$C8,$0F,$98,$A9,$61   ;86F698|        |      ;
                       db $81,$9C,$71,$82,$45,$2C,$FD,$13   ;86F6A0|        |      ;
                       db $0C,$3B,$10,$45,$10,$32,$2F,$C8   ;86F6A8|        |      ;
                       db $0B,$3F,$3F,$E3,$F5,$C8,$0F,$11   ;86F6B0|        |      ;
                       db $35,$15,$11,$23,$F1,$17,$1B,$2B   ;86F6B8|        |      ;
                       db $0B,$FD,$15,$58,$36,$F1,$29,$32   ;86F6C0|        |      ;
                       db $0F,$E3,$F5,$C8,$00,$49,$11,$18   ;86F6C8|        |      ;
                       db $20,$F2,$1D,$18,$F2,$19,$15,$0A   ;86F6D0|        |      ;
                       db $22,$49,$F2,$C8,$0F,$22,$FD,$C8   ;86F6D8|        |      ;
                       db $00,$49,$1F,$1C,$47,$F2,$1B,$1E   ;86F6E0|        |      ;
                       db $15,$0E,$49,$F2,$C8,$0F,$36,$29   ;86F6E8|        |      ;
                       db $1C,$21,$E2,$F5,$0A,$1D,$F1,$1B   ;86F6F0|        |      ;
                       db $2F,$11,$1E,$32,$1F,$23,$FD,$C8   ;86F6F8|        |      ;
                       db $00,$49,$11,$18,$20,$F2,$1D,$18   ;86F700|        |      ;
                       db $F2,$12,$16,$19,$1B,$18,$1F,$0E   ;86F708|        |      ;
                       db $49,$3F,$E3,$F5,$C8,$0F,$13,$13   ;86F710|        |      ;
                       db $36,$F1,$15,$59,$0F,$31,$29,$1C   ;86F718|        |      ;
                       db $FD,$4A,$37,$10,$58,$0C,$42,$C8   ;86F720|        |      ;
                       db $0B,$3F,$3F,$E2,$F5,$C8,$0F,$14   ;86F728|        |      ;
                       db $0B,$3C,$1F,$FD,$2C,$0C,$24,$1D   ;86F730|        |      ;
                       db $1B,$C8,$0B,$3F,$E3,$F5,$C8,$0F   ;86F738|        |      ;
                       db $98,$A9,$61,$81,$9C,$71,$82,$36   ;86F740|        |      ;
                       db $FD,$46,$0C,$3E,$12,$15,$16,$32   ;86F748|        |      ;
                       db $1D,$AD,$E3,$F5,$13,$0C,$3B,$10   ;86F750|        |      ;
                       db $31,$58,$11,$38,$FD,$5A,$A9,$9E   ;86F758|        |      ;
                       db $16,$32,$2F,$C8,$0B,$3F,$3F,$E1   ;86F760|        |      ;
                       db $DB,$52,$F6,$F5,$C8,$0F,$66,$63   ;86F768|        |      ;
                       db $5A,$36,$F1,$25,$19,$31,$45,$FD   ;86F770|        |      ;
                       db $10,$18,$0C,$7C,$AB,$96,$E4,$E3   ;86F778|        |      ;
                       db $F5,$73,$87,$95,$A2,$60,$A6,$A9   ;86F780|        |      ;
                       db $9E,$22,$FD,$17,$59,$1C,$0B,$45   ;86F788|        |      ;
                       db $E3,$F5,$66,$63,$5A,$36,$F1,$1A   ;86F790|        |      ;
                       db $58,$0C,$17,$0B,$FD,$45,$10,$32   ;86F798|        |      ;
                       db $37,$42,$2F,$E1,$DB,$6B,$F7,$F5   ;86F7A0|        |      ;
                       db $C8,$0F,$0A,$0B,$1C,$36,$F1,$13   ;86F7A8|        |      ;
                       db $0C,$3B,$10,$15,$FD,$1C,$F1,$15   ;86F7B0|        |      ;
                       db $58,$0C,$49,$C8,$0B,$3F,$E4,$E3   ;86F7B8|        |      ;
                       db $F5,$C8,$0F,$33,$37,$14,$2D,$F1   ;86F7C0|        |      ;
                       db $46,$0C,$3E,$12,$15,$FD,$45,$F1   ;86F7C8|        |      ;
                       db $0A,$0B,$1C,$36,$13,$0C,$3B,$10   ;86F7D0|        |      ;
                       db $E3,$F5,$8B,$AB,$7A,$5E,$AB,$97   ;86F7D8|        |      ;
                       db $AB,$1F,$15,$1C,$FD,$15,$28,$0D   ;86F7E0|        |      ;
                       db $47,$F1,$0F,$1A,$C8,$0B,$3F,$E1   ;86F7E8|        |      ;
                       db $DB,$A7,$F7,$F5,$C8,$0F,$63,$87   ;86F7F0|        |      ;
                       db $6D,$84,$AB,$80,$22,$FD,$18,$0C   ;86F7F8|        |      ;
                       db $14,$22,$F1,$17,$1B,$2B,$0B,$FF   ;86F800|        |      ;
                       db $F5,$C8,$0F,$10,$27,$37,$1C,$10   ;86F808|        |      ;
                       db $1E,$F1,$0A,$18,$48,$FD,$0F,$19   ;86F810|        |      ;
                       db $22,$F1,$17,$1B,$2B,$0B,$FF,$F5   ;86F818|        |      ;
                       db $C8,$0F,$1A,$58,$59,$1D,$15,$19   ;86F820|        |      ;
                       db $F1,$6C,$61,$6F,$FD,$A9,$61,$22   ;86F828|        |      ;
                       db $F1,$15,$58,$0C,$0F,$0B,$FF,$F5   ;86F830|        |      ;
                       db $C8,$0B,$1F,$1C,$C8,$0F,$45,$22   ;86F838|        |      ;
                       db $F1,$13,$0C,$3B,$10,$22,$FD,$15   ;86F840|        |      ;
                       db $0F,$19,$22,$F1,$17,$1B,$2B,$0B   ;86F848|        |      ;
                       db $FF,$F5,$C8,$0F,$0E,$3E,$56,$28   ;86F850|        |      ;
                       db $22,$12,$15,$0F,$19,$22,$FD,$17   ;86F858|        |      ;
                       db $1B,$2B,$0B,$FF,$F5,$FF,$F5       ;86F860|        |      ;
 
  Menu_1PlayerText_EN:
                       db $C8,$00,$1D,$2B,$28,$36,$28,$F2   ;86F867|        |      ;
                       db $2A,$24,$30,$28,$36,$F2,$24,$35   ;86F86F|        |      ;
                       db $28,$FD,$29,$32,$35,$F2,$32,$31   ;86F877|        |      ;
                       db $28,$F2,$33,$2F,$24,$3C,$28,$35   ;86F87F|        |      ;
                       db $47,$FF,$F5                       ;86F887|        |      ;
 
  Menu_2PlayerText_EN:
                       db $C8,$00,$1D,$2B,$28,$36,$28,$F2   ;86F88A|        |      ;
                       db $2A,$24,$30,$28,$36,$F2,$24,$35   ;86F892|        |      ;
                       db $28,$FD,$29,$32,$35,$F2,$37,$3A   ;86F89A|        |      ;
                       db $32,$F2,$33,$2F,$24,$3C,$28,$35   ;86F8A2|        |      ;
                       db $36,$47,$FF,$F5                   ;86F8AA|        |      ;
 
Menu_HowToPlayText_EN:
                       db $C8,$00,$1C,$28,$28,$F2,$26,$32   ;86F8AE|        |      ;
                       db $31,$37,$35,$32,$2F,$2F,$28,$35   ;86F8B6|        |      ;
                       db $FD,$29,$38,$31,$26,$37,$2C,$32   ;86F8BE|        |      ;
                       db $31,$36,$F2,$24,$31,$27,$E4,$E3   ;86F8C6|        |      ;
                       db $F5,$2F,$28,$24,$35,$31,$F2,$2B   ;86F8CE|        |      ;
                       db $32,$3A,$F2,$37,$32,$F2,$33,$2F   ;86F8D6|        |      ;
                       db $24,$3C,$FD,$37,$2B,$2C,$36,$F2   ;86F8DE|        |      ;
                       db $2A,$24,$30,$28,$47,$E1,$DB,$AD   ;86F8E6|        |      ;
                       db $F8,$F5                           ;86F8EE|        |      ;
 
Menu_HowToImproveText_EN:
                       db $C8,$00,$1D,$2B,$2C,$36,$F2,$30   ;86F8F0|        |      ;
                       db $32,$27,$28,$F2,$36,$2B,$32,$3A   ;86F8F8|        |      ;
                       db $36,$FD,$3C,$32,$38,$F2,$37,$2C   ;86F900|        |      ;
                       db $33,$36,$F2,$24,$31,$27,$F2,$3A   ;86F908|        |      ;
                       db $2C,$2F,$2F,$E4,$E3,$F5,$37,$28   ;86F910|        |      ;
                       db $24,$26,$2B,$F2,$24,$27,$39,$24   ;86F918|        |      ;
                       db $31,$26,$28,$27,$FD,$37,$28,$26   ;86F920|        |      ;
                       db $2B,$31,$2C,$34,$38,$28,$36,$47   ;86F928|        |      ;
                       db $E1,$DB,$EF,$F8,$F5               ;86F930|        |      ;
 
  Menu_OptionsText_EN:
                       db $C8,$00,$22,$32,$38,$F2,$26,$24   ;86F935|        |      ;
                       db $31,$F2,$26,$2B,$24,$31,$2A,$28   ;86F93D|        |      ;
                       db $FD,$37,$2B,$28,$F2,$36,$28,$37   ;86F945|        |      ;
                       db $37,$2C,$31,$2A,$36,$F2,$29,$32   ;86F94D|        |      ;
                       db $35,$E4,$E3,$F5,$36,$28,$39,$28   ;86F955|        |      ;
                       db $35,$24,$2F,$F2,$32,$33,$37,$2C   ;86F95D|        |      ;
                       db $32,$31,$36,$FD,$38,$36,$2C,$31   ;86F965|        |      ;
                       db $2A,$F2,$37,$2B,$2C,$36,$F2,$30   ;86F96D|        |      ;
                       db $32,$27,$28,$47,$E3,$F5,$0F,$32   ;86F975|        |      ;
                       db $35,$F2,$27,$28,$37,$24,$2C,$2F   ;86F97D|        |      ;
                       db $36,$44,$F2,$36,$28,$28,$FD,$37   ;86F985|        |      ;
                       db $2B,$28,$F2,$2C,$31,$36,$37,$35   ;86F98D|        |      ;
                       db $38,$26,$37,$2C,$32,$31,$36,$47   ;86F995|        |      ;
                       db $E1,$DB,$34,$F9,$F5               ;86F99D|        |      ;
 
  Menu_EndlessText_EN:
                       db $C8,$00,$1D,$2B,$2C,$36,$F2,$30   ;86F9A2|        |      ;
                       db $32,$27,$28,$F2,$33,$2F,$24,$3C   ;86F9AA|        |      ;
                       db $36,$FD,$38,$31,$37,$2C,$2F,$F2   ;86F9B2|        |      ;
                       db $10,$24,$30,$28,$F2,$18,$39,$28   ;86F9BA|        |      ;
                       db $35,$47,$E4,$E3,$F5,$1D,$2B,$28   ;86F9C2|        |      ;
                       db $35,$28,$F2,$24,$35,$28,$F2,$36   ;86F9CA|        |      ;
                       db $28,$39,$28,$35,$24,$2F,$FD,$28   ;86F9D2|        |      ;
                       db $31,$27,$2C,$31,$2A,$36,$F2,$37   ;86F9DA|        |      ;
                       db $32,$F2,$36,$28,$28,$47,$E3,$F5   ;86F9E2|        |      ;
                       db $1C,$26,$32,$35,$28,$F2,$2B,$2C   ;86F9EA|        |      ;
                       db $2A,$2B,$28,$35,$F2,$29,$32,$35   ;86F9F2|        |      ;
                       db $FD,$25,$28,$37,$37,$28,$35,$F2   ;86F9FA|        |      ;
                       db $28,$31,$27,$2C,$31,$2A,$36,$47   ;86FA02|        |      ;
                       db $E1,$DB,$A1,$F9,$F5               ;86FA0A|        |      ;
 
Menu_TimeTrialText_EN:
                       db $C8,$00,$22,$32,$38,$F2,$2B,$24   ;86FA0F|        |      ;
                       db $39,$28,$F2,$2F,$2C,$30,$2C,$37   ;86FA17|        |      ;
                       db $28,$27,$FD,$37,$2C,$30,$28,$F2   ;86FA1F|        |      ;
                       db $2C,$31,$F2,$37,$2B,$2C,$36,$F2   ;86FA27|        |      ;
                       db $30,$32,$27,$28,$47,$E4,$E3,$F5   ;86FA2F|        |      ;
                       db $1D,$35,$3C,$F2,$37,$32,$F2,$36   ;86FA37|        |      ;
                       db $26,$32,$35,$28,$F2,$24,$36,$FD   ;86FA3F|        |      ;
                       db $2B,$2C,$2A,$2B,$F2,$24,$36,$F2   ;86FA47|        |      ;
                       db $3C,$32,$38,$F2,$26,$24,$31,$47   ;86FA4F|        |      ;
                       db $E3,$F5,$1D,$32,$F2,$2A,$28,$37   ;86FA57|        |      ;
                       db $F2,$37,$2B,$28,$F2,$2B,$2C,$2A   ;86FA5F|        |      ;
                       db $2B,$FD,$36,$26,$32,$35,$28,$47   ;86FA67|        |      ;
                       db $47,$47,$E3,$F5,$22,$32,$38,$48   ;86FA6F|        |      ;
                       db $2F,$2F,$F2,$3A,$24,$31,$37,$F2   ;86FA77|        |      ;
                       db $37,$32,$F2,$27,$32,$FD,$F4,$01   ;86FA7F|        |      ;
                       db $0C,$2B,$24,$2C,$31,$36,$F2,$24   ;86FA87|        |      ;
                       db $31,$27,$F2,$0C,$32,$30,$25,$32   ;86FA8F|        |      ;
                       db $36,$3F,$F4,$02,$E1,$DB,$0E,$FA   ;86FA97|        |      ;
                       db $F5                               ;86FA9F|        |      ;
 
Menu_StageClearText_EN:
                       db $C8,$00,$0C,$2F,$28,$24,$35,$F2   ;86FAA0|        |      ;
                       db $24,$2F,$2F,$F2,$36,$37,$24,$2A   ;86FAA8|        |      ;
                       db $28,$36,$FD,$32,$31,$28,$F2,$25   ;86FAB0|        |      ;
                       db $3C,$F2,$32,$31,$28,$47,$E4,$E3   ;86FAB8|        |      ;
                       db $F5,$0E,$24,$26,$2B,$F2,$35,$32   ;86FAC0|        |      ;
                       db $38,$31,$27,$F2,$2B,$24,$36,$FD   ;86FAC8|        |      ;
                       db $29,$2C,$39,$28,$F2,$36,$37,$24   ;86FAD0|        |      ;
                       db $2A,$28,$36,$47,$E3,$F5,$1D,$2B   ;86FAD8|        |      ;
                       db $28,$35,$28,$48,$36,$F2,$24,$F2   ;86FAE0|        |      ;
                       db $37,$32,$37,$24,$2F,$FD,$32,$29   ;86FAE8|        |      ;
                       db $F2,$03,$00,$F2,$36,$37,$24,$2A   ;86FAF0|        |      ;
                       db $28,$36,$3F,$E3,$F5,$0F,$2C,$31   ;86FAF8|        |      ;
                       db $27,$F2,$37,$2B,$28,$F2,$14,$2C   ;86FB00|        |      ;
                       db $31,$2A,$F2,$18,$29,$FD,$1D,$2B   ;86FB08|        |      ;
                       db $28,$F2,$14,$32,$32,$33,$24,$36   ;86FB10|        |      ;
                       db $47,$E3,$F5,$0D,$28,$29,$28,$24   ;86FB18|        |      ;
                       db $37,$F2,$2B,$2C,$30,$F2,$37,$32   ;86FB20|        |      ;
                       db $FD,$35,$28,$24,$26,$2B,$F2,$37   ;86FB28|        |      ;
                       db $2B,$28,$F2,$28,$31,$27,$2C,$31   ;86FB30|        |      ;
                       db $2A,$3F,$E1,$DB,$9F,$FA,$F5       ;86FB38|        |      ;
 
   Menu_PuzzleText_EN:
                       db $C8,$00,$22,$32,$38,$F2,$30,$38   ;86FB3F|        |      ;
                       db $36,$37,$F2,$26,$2F,$28,$24,$35   ;86FB47|        |      ;
                       db $FD,$24,$2F,$2F,$F2,$32,$29,$F2   ;86FB4F|        |      ;
                       db $37,$2B,$28,$F2,$33,$24,$31,$28   ;86FB57|        |      ;
                       db $2F,$36,$E4,$E3,$F5,$38,$36,$2C   ;86FB5F|        |      ;
                       db $31,$2A,$F2,$32,$31,$2F,$3C,$F2   ;86FB67|        |      ;
                       db $2F,$2C,$30,$2C,$37,$28,$27,$FD   ;86FB6F|        |      ;
                       db $36,$3A,$2C,$37,$26,$2B,$28,$36   ;86FB77|        |      ;
                       db $47,$E3,$F5,$12,$37,$F2,$30,$2C   ;86FB7F|        |      ;
                       db $2A,$2B,$37,$F2,$36,$28,$28,$30   ;86FB87|        |      ;
                       db $FD,$28,$24,$36,$3C,$F2,$24,$37   ;86FB8F|        |      ;
                       db $F2,$37,$2B,$28,$F2,$36,$37,$24   ;86FB97|        |      ;
                       db $35,$37,$44,$E3,$F5,$25,$38,$37   ;86FB9F|        |      ;
                       db $F2,$2C,$37,$F2,$27,$32,$28,$36   ;86FBA7|        |      ;
                       db $31,$48,$37,$FD,$36,$37,$24,$3C   ;86FBAF|        |      ;
                       db $F2,$37,$2B,$24,$37,$F2,$3A,$24   ;86FBB7|        |      ;
                       db $3C,$47,$E3,$F5,$1D,$2B,$28,$35   ;86FBBF|        |      ;
                       db $28,$F2,$24,$35,$28,$F2,$36,$2C   ;86FBC7|        |      ;
                       db $3B,$37,$3C,$FD,$33,$38,$3D,$3D   ;86FBCF|        |      ;
                       db $2F,$28,$36,$F2,$37,$32,$F2,$27   ;86FBD7|        |      ;
                       db $32,$3F,$E3,$F5,$0B,$38,$37,$F2   ;86FBDF|        |      ;
                       db $2C,$29,$F2,$36,$2C,$3B,$37,$3C   ;86FBE7|        |      ;
                       db $F2,$24,$35,$28,$31,$48,$37,$FD   ;86FBEF|        |      ;
                       db $28,$31,$32,$38,$2A,$2B,$F2,$29   ;86FBF7|        |      ;
                       db $32,$35,$F2,$3C,$32,$38,$47,$47   ;86FBFF|        |      ;
                       db $47,$E3,$F5,$47,$47,$47,$2D,$38   ;86FC07|        |      ;
                       db $36,$37,$F2,$3C,$32,$38,$F2,$FD   ;86FC0F|        |      ;
                       db $3A,$24,$2C,$37,$F2,$24,$31,$27   ;86FC17|        |      ;
                       db $F2,$36,$28,$28,$3F,$E1,$DB,$3E   ;86FC1F|        |      ;
                       db $FB,$F5                           ;86FC27|        |      ;
 
       Menu_VSText_EN:
                       db $C8,$00,$19,$2F,$24,$3C,$F2,$37   ;86FC29|        |      ;
                       db $2B,$2C,$36,$F2,$30,$32,$27,$28   ;86FC31|        |      ;
                       db $FD,$24,$2A,$24,$2C,$31,$36,$37   ;86FC39|        |      ;
                       db $F2,$37,$2B,$28,$F2,$0C,$19,$1E   ;86FC41|        |      ;
                       db $47,$E4,$E3,$F5,$1D,$32,$F2,$24   ;86FC49|        |      ;
                       db $37,$37,$24,$26,$2E,$44,$F2,$38   ;86FC51|        |      ;
                       db $36,$28,$FD,$F4,$01,$0C,$2B,$24   ;86FC59|        |      ;
                       db $2C,$31,$36,$F2,$24,$31,$27,$F2   ;86FC61|        |      ;
                       db $0C,$32,$30,$25,$32,$36,$3F,$F4   ;86FC69|        |      ;
                       db $02,$E3,$F5,$22,$32,$38,$F2,$3A   ;86FC71|        |      ;
                       db $2C,$31,$F2,$3A,$2B,$28,$31,$F2   ;86FC79|        |      ;
                       db $3C,$32,$38,$35,$FD,$32,$33,$33   ;86FC81|        |      ;
                       db $32,$31,$28,$31,$37,$F2,$2F,$32   ;86FC89|        |      ;
                       db $36,$28,$36,$3F,$E3,$F5,$1C,$2B   ;86FC91|        |      ;
                       db $32,$26,$2E,$F2,$19,$24,$31,$28   ;86FC99|        |      ;
                       db $2F,$36,$FD,$3A,$2C,$2F,$2F,$F2   ;86FCA1|        |      ;
                       db $24,$37,$37,$24,$26,$2E,$F2,$37   ;86FCA9|        |      ;
                       db $32,$32,$3F,$E3,$F5,$0F,$32,$35   ;86FCB1|        |      ;
                       db $F2,$27,$28,$37,$24,$2C,$2F,$36   ;86FCB9|        |      ;
                       db $44,$F2,$36,$28,$28,$FD,$37,$2B   ;86FCC1|        |      ;
                       db $28,$F2,$2C,$31,$36,$37,$35,$38   ;86FCC9|        |      ;
                       db $26,$37,$2C,$32,$31,$36,$44,$E3   ;86FCD1|        |      ;
                       db $F5,$32,$35,$F2,$36,$28,$28,$F2   ;86FCD9|        |      ;
                       db $11,$32,$3A,$F2,$1D,$32,$FD,$19   ;86FCE1|        |      ;
                       db $2F,$24,$3C,$F2,$3E,$F2,$1F,$36   ;86FCE9|        |      ;
                       db $47,$F2,$1B,$38,$2F,$28,$47,$E3   ;86FCF1|        |      ;
                       db $F5,$0A,$2F,$36,$32,$44,$F2,$2C   ;86FCF9|        |      ;
                       db $29,$F2,$3C,$32,$38,$F2,$3A,$24   ;86FD01|        |      ;
                       db $31,$37,$FD,$37,$32,$F2,$2C,$30   ;86FD09|        |      ;
                       db $33,$35,$32,$39,$28,$47,$47,$47   ;86FD11|        |      ;
                       db $E3,$F5,$36,$28,$28,$F2,$37,$2B   ;86FD19|        |      ;
                       db $28,$F2,$11,$32,$3A,$F2,$1D,$32   ;86FD21|        |      ;
                       db $FD,$12,$30,$33,$35,$32,$39,$28   ;86FD29|        |      ;
                       db $F2,$30,$32,$27,$28,$3F,$E3,$F5   ;86FD31|        |      ;
                       db $18,$2B,$47,$47,$47,$FD,$18,$31   ;86FD39|        |      ;
                       db $28,$F2,$30,$32,$35,$28,$F2,$37   ;86FD41|        |      ;
                       db $2B,$2C,$31,$2A,$3F,$E3,$F5,$12   ;86FD49|        |      ;
                       db $29,$F2,$3C,$32,$38,$F2,$26,$2F   ;86FD51|        |      ;
                       db $28,$24,$35,$F2,$1C,$2B,$32,$26   ;86FD59|        |      ;
                       db $2E,$FD,$19,$24,$31,$28,$2F,$F2   ;86FD61|        |      ;
                       db $0C,$32,$30,$25,$32,$36,$47,$47   ;86FD69|        |      ;
                       db $47,$E3,$F5,$22,$32,$38,$35,$F2   ;86FD71|        |      ;
                       db $24,$37,$37,$24,$26,$2E,$F2,$33   ;86FD79|        |      ;
                       db $32,$3A,$28,$35,$FD,$3A,$2C,$2F   ;86FD81|        |      ;
                       db $2F,$F2,$2C,$31,$26,$35,$28,$24   ;86FD89|        |      ;
                       db $36,$28,$3F,$E1,$DB,$28,$FC,$F5   ;86FD91|        |      ;
 
Menu_2PTimeTrialText_EN:
                       db $C8,$00,$0C,$32,$30,$33,$28,$37   ;86FD99|        |      ;
                       db $28,$F2,$29,$32,$35,$F2,$37,$2B   ;86FDA1|        |      ;
                       db $28,$FD,$2B,$2C,$2A,$2B,$28,$36   ;86FDA9|        |      ;
                       db $37,$F2,$36,$26,$32,$35,$28,$47   ;86FDB1|        |      ;
                       db $E4,$E3,$F5,$1D,$2B,$28,$F2,$11   ;86FDB9|        |      ;
                       db $24,$31,$27,$2C,$26,$24,$33,$F2   ;86FDC1|        |      ;
                       db $3A,$2C,$2F,$2F,$FD,$24,$27,$2D   ;86FDC9|        |      ;
                       db $38,$36,$37,$F2,$37,$2B,$28,$F2   ;86FDD1|        |      ;
                       db $36,$26,$32,$35,$28,$47,$E1,$DB   ;86FDD9|        |      ;
                       db $98,$FD,$F5                       ;86FDE1|        |      ;
 
     Menu_2PVSText_EN:
                       db $C8,$00,$12,$31,$F2,$37,$2B,$2C   ;86FDE4|        |      ;
                       db $36,$F2,$30,$32,$27,$28,$44,$F2   ;86FDEC|        |      ;
                       db $3C,$32,$38,$FD,$30,$38,$36,$37   ;86FDF4|        |      ;
                       db $F2,$33,$2F,$24,$3C,$F2,$37,$32   ;86FDFC|        |      ;
                       db $F2,$3A,$2C,$31,$3F,$E4,$E3,$F5   ;86FE04|        |      ;
                       db $16,$24,$2E,$28,$F2,$36,$38,$35   ;86FE0C|        |      ;
                       db $28,$F2,$37,$32,$F2,$38,$36,$28   ;86FE14|        |      ;
                       db $FD,$0C,$2B,$24,$2C,$31,$36,$F2   ;86FE1C|        |      ;
                       db $24,$31,$27,$F2,$0C,$32,$30,$25   ;86FE24|        |      ;
                       db $32,$36,$47,$E3,$F5,$12,$29,$F2   ;86FE2C|        |      ;
                       db $3C,$32,$38,$35,$F2,$32,$33,$33   ;86FE34|        |      ;
                       db $32,$31,$28,$31,$37,$FD,$2F,$32   ;86FE3C|        |      ;
                       db $36,$28,$36,$44,$F2,$3C,$32,$38   ;86FE44|        |      ;
                       db $F2,$3A,$2C,$31,$3F,$E1,$DB,$E3   ;86FE4C|        |      ;
                       db $FD,$F5                           ;86FE54|        |      ;
 
Menu_OperationText_EN:
                       db $C8,$00,$1D,$2B,$2C,$36,$F2,$36   ;86FE56|        |      ;
                       db $2B,$32,$3A,$36,$F2,$37,$2B,$28   ;86FE5E|        |      ;
                       db $FD,$26,$32,$31,$37,$35,$32,$2F   ;86FE66|        |      ;
                       db $2F,$28,$35,$F2,$2F,$24,$3C,$32   ;86FE6E|        |      ;
                       db $38,$37,$47,$FF,$F5               ;86FE76|        |      ;
 
    Menu_Rule1Text_EN:
                       db $C8,$00,$0B,$24,$36,$2C,$26,$F2   ;86FE7B|        |      ;
                       db $28,$3B,$33,$2F,$24,$31,$24,$37   ;86FE83|        |      ;
                       db $2C,$32,$31,$FD,$32,$29,$F2,$2B   ;86FE8B|        |      ;
                       db $32,$3A,$F2,$37,$32,$F2,$33,$2F   ;86FE93|        |      ;
                       db $24,$3C,$47,$FF,$F5               ;86FE9B|        |      ;
 
    Menu_Rule2Text_EN:
                       db $C8,$00,$1D,$2B,$2C,$36,$F2,$2C   ;86FEA0|        |      ;
                       db $31,$37,$35,$32,$27,$38,$26,$28   ;86FEA8|        |      ;
                       db $36,$FD,$30,$32,$35,$28,$F2,$37   ;86FEB0|        |      ;
                       db $28,$26,$2B,$31,$2C,$34,$38,$28   ;86FEB8|        |      ;
                       db $36,$47,$FF,$F5                   ;86FEC0|        |      ;
 
  Menu_VSRule1Text_EN:
                       db $C8,$00,$15,$28,$24,$35,$31,$F2   ;86FEC4|        |      ;
                       db $37,$32,$F2,$24,$37,$37,$24,$26   ;86FECC|        |      ;
                       db $2E,$FD,$2C,$31,$F2,$1F,$1C,$47   ;86FED4|        |      ;
                       db $F2,$30,$32,$27,$28,$47,$FF,$F5   ;86FEDC|        |      ;
 
   Menu_VSRule2TextEN:
                       db $C8,$00,$15,$28,$24,$35,$31,$F2   ;86FEE4|        |      ;
                       db $37,$32,$F2,$26,$2F,$28,$24,$35   ;86FEEC|        |      ;
                       db $FD,$2A,$24,$35,$25,$24,$2A,$28   ;86FEF4|        |      ;
                       db $F2,$25,$2F,$32,$26,$2E,$36,$47   ;86FEFC|        |      ;
                       db $FF,$F5,$FF,$00,$00,$00,$00,$00   ;86FF04|        |      ;
                       db $00                               ;86FF0C|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF0D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF15|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF1D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF25|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF2D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF35|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF3D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF45|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF4D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF55|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF5D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF65|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF6D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF75|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF7D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF85|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF8D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF95|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FF9D|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFA5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFAD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFB5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFBD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFC5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFCD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFD5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFDD|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFE5|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFED|        |      ;
                       db $00,$00,$00,$00,$00,$00,$00,$00   ;86FFF5|        |      ;
                       db $00,$00,$00                       ;86FFFD|        |      ;
