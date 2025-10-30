assembler: assembler.o preAssembler.o preAssemblerFunctions.o firstPass.o secondPass.o symbols.o
	gcc -ansi -Wall -pedantic -o assembler assembler.o preAssembler.o preAssemblerFunctions.o firstPass.o secondPass.o symbols.o
assembler.o: assembler.c preAssembler.h firstPass.h secondPass.h
	gcc -c -ansi -Wall -pedantic assembler.c
preAssembler.o: preAssembler.c preAssembler.h
	gcc -c -ansi -Wall -pedantic preAssembler.c
preAssemblerFunctions.o: preAssemblerFunctions.c preAssembler.h
	gcc -c -ansi -Wall -pedantic preAssemblerFunctions.c
firstPass.o: firstPass.c firstPass.h symbols.h
	gcc -c -ansi -Wall -pedantic firstPass.c
secondPass.o: secondPass.c secondPass.h symbols.h
	gcc -c -ansi -Wall -pedantic secondPass.c
symbols.o: symbols.c symbols.h
	gcc -c -ansi -Wall -pedantic symbols.c
clean:
	rm -f *.o assembler *.am *.ob *.ent *.ext
