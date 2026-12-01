CSCI 304 - Lab 3 README

STUDENT NAMES
    Luka He
    Scarlett Seybold

EFFORT DISTRIBUTION
    Luka He: 50% - lab3p1.ys (Main, Mul), raise2pwr, mul_op,
    testing lab3p2.ys
    Scarlett Seybold: 50% - lab3p2.ys setup and data, main, get_pair,
    merging lab3p2.ys, testing lab3p1.ys, README, extra credit

TOTAL TIME TO COMPLETE THE LAB
    4 hours

CONCERNS, INTERESTING PROBLEMS, AND DISCOVERIES
    - yas gave a "Can't find label" error for Stack bc the file
      didn't end w/ a newline after the last label
        Adding an empty line at the end of the file fixed it
    - Y86 has no multiply or compare instructions, so mul_op uses
      repeated addition + the loops compare values using subl and
      the condition flags
    - get_pair + raise2pwr save %ebx, %esi, and %edi on the stack
      bc their values need to survive function calls\
      - These registers do not appear in yis's register changes, which shows
      they were restored correctly.

DIRECTIONS TO RUN

Part 1: yas lab3p1.ys && yis lab3p1.yo
      The answers for each input appear under "Changes to memory"
      at addresses 0x0800 and up (0x78 = 120, 0x1c8cfc00 = 479001600,
      0x6 = 6, 0x1 = 1)
Part 2: yas lab3p2.ys && yis lab3p2.yo
      %eax holds the result of the last pair at the end
      (0x24 = 36). Each pair's result is in %eax after each call
      to raise2pwr (see the RESULT comment in get_pair)
    - To test new data, edit the Input list in lab3p1.ys, or array
      and npairs in lab3p2.ys, then run the commands again.