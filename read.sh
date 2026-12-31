#!/bin/bash

BOLD='\033[1m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
GREEN='\033[1;32m'
DIM='\033[2m'
RESET='\033[0m'

LINE="${DIM}======================================================================${RESET}"

echo -e "\n$LINE"
echo -e "${CYAN}  SECTION 1: C CODE (COUNTDOWN 9 TO 3 BY 2)${RESET}"
echo -e "$LINE"
cat << 'EOF'
  for (int i = 9; i >= 3; i -= 2) {
      printf("%d ", i);
  }
EOF

echo -e "\n$LINE"
echo -e "${YELLOW}  SECTION 2: INSTRUCTION SET (4-BIT BINARY OPCODES)${RESET}"
echo -e "$LINE"
cat << 'EOF'
  0001  ->  Load a value (if previous value is 0) / add to register
  0010  ->  Subtraction
  0011  ->  Jump (jmp) to a particular address (conditional after cmp)
  0100  ->  Compare (cmp)

  Notes:
  * RAM Format  : [4-bit Opcode] [4-bit Argument]  (e.g., 0001 1100)
  * JMP Behavior: After jumping to an address, execution continues at
                  the NEXT address (target + 1), not the target itself.
  * Display Out : Whatever value is currently in the register is
                  automatically displayed on our 8-bit computer.
EOF

echo -e "\n$LINE"
echo -e "${GREEN}  SECTION 3: BINARY REPRESENTATION IN RAM${RESET}"
echo -e "$LINE"
printf "  ${BOLD}%-16s %-14s %-16s %s${RESET}\n" "RAM Address" "Binary Code" "Split (Op|Arg)" "Meaning"
echo -e "  ${DIM}------------------------------------------------------------------${RESET}"
printf "  %-16s %-14s %-16s %s\n" "00000001" "00011001" "0001 1001" "LOAD 9 (Displays 9)"
printf "  %-16s %-14s %-16s %s\n" "00000010" "00100010" "0010 0010" "SUB 2  (Displays 7, 5, 3...)"
printf "  %-16s %-14s %-16s %s\n" "00000011" "01000011" "0100 0011" "CMP 3"
printf "  %-16s %-14s %-16s %s\n" "00000100" "00110001" "0011 0001" "JMP 0001 (-> next: 0010)"
echo -e "$LINE\n"
