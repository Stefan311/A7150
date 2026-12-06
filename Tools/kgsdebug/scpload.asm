org         0h

            db          1       ; Codesegment
            dw          4       ; 4*16 Bytes lang
            dw          0       ; Adresse egal
            dw          4       ; max
            dw          0       ; min
            db          2       ; Datensegment
            dw          80h     ; 2K lang
            dw          0       ; Adresse egal
            dw          80h     ; max
            dw          0       ; min
            db          110 dup (0) ; header voll machen

org         80h

            cli
            mov     bx,offset LoadCmd-dataseg
            mov     cx,806h
            call    ByteOut
            mov     bx,offset RunCmd-dataseg
            mov     cx,4
            call    ByteOut
            sti
            mov     dx,offset GeladenTxt-dataseg
            mov     cl,9            ; Print String$
            int     224
            mov     cl,0            ; Programm beenden
            int     224

ByteOut:    mov     dx,200h
            in      al,dx           ; Statusport
            and     al,2
            jnz     ByteOut
            mov     al,[bx]
            mov     dx,202h
            out     dx,al           ; Datenport
            inc     bx
            dec     cx
            jnz     ByteOut
            ret


org         0c0h
dataseg:    db      256 dup 0   ; aus irgendeinem Grund will SCP hier 256 Bytes padding haben
GeladenTxt: db      'KGS-Debugger geladen',13,10,'$'
RunCmd:     db      27,'_',0,0f8h
LoadCmd:    db      27,'P',0,8,0,0f8h
