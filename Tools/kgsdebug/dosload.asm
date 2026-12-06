org         100h
DebuggerAdr equ     0f800h

            mov     ax,cs
            mov     ds,ax
            cli
            mov     bx,offset LoadCmd
            call    ByteOut
            mov     bx,offset SetSCP
            call    ByteOut
            mov     bx,offset RunCmd
            call    ByteOut
            mov     bx,offset SetDOS
            call    ByteOut
            sti

            mov     dx,offset GeladenTxt
            mov     ax,900h
            int     21h
            mov     ah,4ch
            int     21h

ByteOut:    mov     cx,cs:[bx]
            inc     bx
            inc     bx
ByteOut2:   mov     dx,200h
            in      al,dx           ; Statusport
            and     al,2
            jnz     ByteOut2
            mov     al,cs:[bx]
            mov     dx,202h
            out     dx,al           ; Datenport
            inc     bx
            dec     cx
            jnz     ByteOut2
            ret

GeladenTxt: db      'KGS-Debugger geladen',13,10,'$'
SetSCP:     dw      7                       ; SCP-Betriebsmodus fuer Steuerkommandos setzen, die KGS akzepiert sonst das Startkommando nicht.
            db      27,'P',1,0,61h,0,0      ; Wir nutzen hier das Firmware-Lade-Kommando, allerdings auf die Adresse der internen Betriebsmodus-Variable
RunCmd:     dw      4                       ; Debugger starten
            db      27,'_'
            dw      DebuggerAdr             ; Startadresse debugger
SetDOS:     dw      7                       ; DOS-Betribsmodus wiederherstellen
            db      27,'P',1,0,61h,0,82h    ; 82h steht normalerweise in Addresse 61h
LoadCmd:    dw      806h
            db      27,'P',0,8
            dw      DebuggerAdr
; Es folgen 800h bytes Z80-Code fuer den Debugger. Diese werden nach dem Assemblieren mit "copy" angehangen
