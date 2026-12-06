del kgsdebug.com
del kgsdebug.cmd
as80 -x debugger.z80
a86 dosload.asm
a86 scpload.asm
copy /b dosload.com+debugger.bin kgsdebug.com
copy /b scpload.bin+debugger.bin kgsdebug.cmd
del debugger.bin
del debugger.lst
del dosload.com
del dosload.sym
del scpload.bin
del scpload.sym
