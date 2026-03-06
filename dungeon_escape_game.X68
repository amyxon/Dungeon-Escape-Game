*-----------------------------------------------------------
* DUNGEON ESCAPE GAME
* CREATED BY: AMY ONEILL
* STUDENT NUMBER: C00306833
* DATE CREATED: 20/02/2026
* DESCRIPTION: TURNED BASED DUNEGON ESCAPE GAME. YOU CHOOSE A CHARACTER CLASS
* FIGHT AGAINST FOUR UNQIUE ENEMIES THAT INCLUDE SLIME, SKELETON, CORRUPTED KNIGHT AND FINAL BOSS NECROMANCER
* YOU GAIN GOLD THROUGH DFEATING ENEMIES AND BETWEEN FIGHTS THE SHOP OPENS LETTING YOU BUY HEALS, ENERGY RESTORE AND DAMAGE BUFFS
* HIDDEN OPTIONAL FIGHT BEHIND A CRACK IN THE WALL
* BEAT THE NECROMANCER AND YOU ESCAPE
*-----------------------------------------------------------

        ORG     $1000           * program starts at memory address $1000

*-----------------------------------------------------------
* MAIN ENTRY POINT
*-----------------------------------------------------------
START:
        JSR     WELCOME                 * show the welcome screen
        JSR     CHOOSE_CHAR             * player picks warrior, mage or assassin
        JSR     DUNGEON_INTRO           * show dunegon intro text

        JSR     PRE_FIGHT_SLIME         * slime enraged or normal, player approach attack
        JSR     FIGHT_SLIME             * fight slime
        JSR     SLIME_DEFEATED_SCREEN   * slime defeated, give gold, open shop

        JSR     PRE_FIGHT_SKELETON      *  skeleton enraged or normal, player approach attack
        JSR     FIGHT_SKELETON          * fight skeleton
        JSR     SKEL_DEFEATED_SCREEN    * skeleton defeated, give gold, open shop

        JSR     PRE_FIGHT_KNIGHT        * knight enraged or normal, player approach attack
        JSR     FIGHT_KNIGHT            * fight corrupted knight
        JSR     KNIGHT_DEFEATED_SCREEN  * knight defeated, give gold, open shop

        JSR     AFTER_SKELETON          * show the crack in the wall, player chooses to explore or skip the crack in the wall

        JSR     PRE_FIGHT_NECRO         * necromancer enraged or normal, player approach attack
        JSR     FIGHT_NECROMANCER       * fight the necromancer 
        STOP    #$2700                  * stop the cpu , game ends if player wins

*-----------------------------------------------------------
* VARIABLES
*-----------------------------------------------------------
PLAYER_HP       DC.W    100     * player health 100, drops when hit
PLAYER_ENERGY   DC.W    150     * player energy starts at 150
PLAYER_GOLD     DC.W    0       * player gold earned by defeating enemies, spent in the shop
PLAYER_BONUS    DC.W    0       * extra damage added to every attack increases from items
ENEMY_HP        DC.W    0       * current enemy health, set fresh before each fight
CHAR_CHOICE     DC.W    0       * which character the player chose 
CRIT_FLAG       DC.W    0       * 1 if the enemy just landed a crit, 0 for a normal hit
SNEAK_FLAG      DC.W    0       * 1 if player sneaked, 0 if player charged in
MOD_FLAG        DC.W    0       * enemy modifier this fight, 0=normal 1=enraged 2=weakened
ENEMY_BASE_DMG  DC.W    0       * enemy base damage saved here so we can restore it each turn
SNEAK_DMG       DC.W    0       * how much damage the sneak attack deals for this enemy
CHARGE_DMG      DC.W    0       * how much hp the charge attack removes for this enemy

*-----------------------------------------------------------
* PRESS ANY KEY TO CONTINUE
*-----------------------------------------------------------
PRESS_ENTER:
        LEA     MSG_PRESS_ENTER,A1      *loads press enter message address into a1
        MOVE.B  #14,D0                  * task 14 prints the string at a1
        TRAP    #15                     * prints string to console
        MOVE.B  #5,D0                   * task 5 pauses, waits for any key
        TRAP    #15                     * wait until a key is pressed
        LEA     MSG_NEWLINE,A1          * load newline string address into a1
        MOVE.B  #14,D0                  * task 14 prints the string at a1
        TRAP    #15                     * print blank line 
        RTS                             * return to subroutine

*-----------------------------------------------------------
* WELCOME SCREEN
*-----------------------------------------------------------
WELCOME:
        LEA     MSG_WELCOME,A1          * load welcome message address into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * prints string to console
        JSR     PRESS_ENTER             * wait for the player to press a key
        RTS                             * return to subroutine

*-----------------------------------------------------------
* CHOOSE CHARACTER
*-----------------------------------------------------------
CHOOSE_CHAR:
        LEA     MSG_CHOOSE_CHAR,A1      * load character menu address into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print character selection menu

CHAR_LOOP:
        MOVE.B  #4,D0                   * task 4 reads number the player types
        TRAP    #15                     * the number typed is stored in d1
        MOVE.W  D1,CHAR_CHOICE          * save choice to char_choice 

        CMP.W   #1,D1                   * did they type 1: warrior
        BEQ     CHAR_WARRIOR            * yes goes to the warrior section
        CMP.W   #2,D1                   * did they type 2 mage
        BEQ     CHAR_MAGE               * yes goes to the mage section
        CMP.W   #3,D1                   * did they type 3:assassin
        BEQ     CHAR_ASSASSIN           * yes goes to the assassin section

        LEA     MSG_INVALID,A1          * user inputs something invalid load the error message
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the invalid choice message
        BRA     CHAR_LOOP               * branch to char_loop and ask again

CHAR_WARRIOR:
        LEA     MSG_CHOSE_WARRIOR,A1    *load warrior confirmation message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print to console
        RTS                             * return to subroutine

CHAR_MAGE:
        LEA     MSG_CHOSE_MAGE,A1       * load mage confirmation message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print to console
        RTS                             * return to subroutine

CHAR_ASSASSIN:
        LEA     MSG_CHOSE_ASSASSIN,A1   * load assassin confirmation message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print to console
        RTS                             * return to subroutine

*-----------------------------------------------------------
* DUNGEON INTRO
*-----------------------------------------------------------
DUNGEON_INTRO:
        LEA     MSG_DUNGEON_INTRO,A1    * load intro text address into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the intro text
        JSR     PRESS_ENTER             * jump to subroutine press_enter wait for the player to press a key

        LEA     MSG_VENTURE_DEEPER,A1   * load venture deeper message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print to console
        JSR     PRESS_ENTER             * jump to subroutine press_enter wait for the player to press a key
        RTS                             * return to subroutine

*-----------------------------------------------------------
* ROLL ENCOUNTER MODIFIER
* Randomly sets MOD_FLAG: 0=normal 1=enraged 2=weakened
* Input: D6 = base enemy damage, ENEMY_HP already set
*-----------------------------------------------------------
ROLL_MODIFIER:
        MOVE.W  #0,MOD_FLAG             * reset the modifier to 0, normal, before rolling

        MOVE.B  #22,D0                  * task 22 gives a random number in d1
        TRAP    #15                     * get the random number

        MOVE.W  D1,D5                   * copy it to d5 to work with
        ANDI.W  #$7FFF,D5               * clear the top bit so the number is always positive
        DIVU    #3,D5                   * divide by 3 - the remainder will be 0, 1 or 2
        SWAP    D5                      * after dividing, the remainder is in the upper word, swap it down
        ANDI.W  #$FFFF,D5               * clear the upper bits to keep only the remainder

        CMP.W   #0,D5                   * if remainder is 0 the enemy is enraged
        BEQ     MOD_ENRAGED             * go to the enraged section
        CMP.W   #1,D5                   * if remainder is 1 the enemy is weakened
        BEQ     MOD_WEAKENED            * go to the weakened section
        BRA     MOD_NORMAL              * remainder was 2 so the enemy is normal

MOD_ENRAGED:
        MOVE.W  #1,MOD_FLAG             * mark this enemy as enraged
        ADD.W   #5,D6                   * enraged enemies hit 5 harder
        MOVE.W  D6,ENEMY_BASE_DMG       * save the new higher damage value
        LEA     MSG_MOD_ENRAGED,A1      * load enraged warning message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print string to console, player knows opponent is enraged
        RTS                             * return to subroutine

MOD_WEAKENED:
        MOVE.W  #2,MOD_FLAG             * mark this enemy as weakened
        MOVE.W  ENEMY_HP,D5             * put the enemy hp into d1 so can print it
        SUB.W   #20,D5                  * weakened enemies lose 20 hp
        MOVE.W  D5,ENEMY_HP             * save the lower hp value
        LEA     MSG_MOD_WEAKENED,A1     * load weakened message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                      * print string to console, player knows opponent is weakened
        RTS                             * return to subroutine

MOD_NORMAL:
        LEA     MSG_MOD_NORMAL,A1       * put the normal message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it to the console
        RTS                             * return to subroutine
*-----------------------------------------------------------
* PRE FIGHT CHOICE, APPROACH THE ENEMY
* Uses SNEAK_DMG and CHARGE_DMG set by each PRE_FIGHT wrapper
* Sets SNEAK_FLAG: 1=sneak 0=charge
* After the choice, prints how much damage was dealt
*-----------------------------------------------------------
PRE_FIGHT_CHOICE:
        LEA     MSG_PRE_FIGHT,A1        * load sneak/charge menu into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * prints to console, shows player the two approach options

PRE_FIGHT_LOOP:
        MOVE.B  #4,D0                   * task 4 reads number the player types
        TRAP    #15                     * their choice is stored in d1

        CMP.W   #1,D1                   * did they type 1 sneak attack
        BEQ     PRE_SNEAK               * yes, go to the sneak section
        CMP.W   #2,D1                   * did they type 2 charge in
        BEQ     PRE_CHARGE              * yes, go to the charge section

        LEA     MSG_INVALID,A1          * they typed something invalid
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print to console the invalid choice message
        BRA     PRE_FIGHT_LOOP          * go back and ask again

PRE_SNEAK:
        MOVE.W  #1,SNEAK_FLAG           * remember that the player sneaked
        MOVE.W  ENEMY_HP,D5             * load enemy hp so we can reduce it
        SUB.W   SNEAK_DMG,D5            * subtract the sneak damage from the enemy
        MOVE.W  D5,ENEMY_HP             * save the lower hp

        LEA     MSG_SNEAK_SUCCESS,A1    * load the sneak text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it to console

        LEA     MSG_APPROACH_DEALT,A1   * load the msg_approach-dealt text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it to console
        MOVE.W  SNEAK_DMG,D1            * put the sneak damage number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print it to console
        LEA     MSG_APPROACH_SUFFIX,A1  * put the suffix string into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it to console
        RTS                             * return to subroutine

PRE_CHARGE:
        MOVE.W  #0,SNEAK_FLAG           * remember that the player charged in
        MOVE.W  ENEMY_HP,D5             * load enemy hp so we can reduce it
        SUB.W   CHARGE_DMG,D5           * subtract the charge damage from the enemy
        MOVE.W  D5,ENEMY_HP             * save the lower hp

        LEA     MSG_CHARGE_IN,A1        * load the charge text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it to console

        LEA     MSG_APPROACH_DEALT,A1   * load the msg_approacg_dealt text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it to console
        MOVE.W  CHARGE_DMG,D1           * put the charge damage number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print it
        LEA     MSG_APPROACH_SUFFIX,A1  * put the suffix text into a1
        MOVE.B  #14,D0                  * task 14 tells the simulator to print the string at a1
        TRAP    #15                     * print it to console
        RTS                             * return to subroutine

*-----------------------------------------------------------
* PRE FIGHT WRAPPERS
* Each sets ENEMY_HP, D6, SNEAK_DMG, CHARGE_DMG then rolls modifier
*-----------------------------------------------------------
PRE_FIGHT_SLIME:
        MOVE.W  #60,ENEMY_HP            * slime starts with 60 hp
        MOVE.W  #10,D6                  * slime hits for 10 damage per turn
        MOVE.W  D6,ENEMY_BASE_DMG       * save this so fights can reload it each turn
        MOVE.W  #8,SNEAK_DMG            * sneaking on the slime does 8 damage before the fight
        MOVE.W  #5,CHARGE_DMG           * charging the slime knocks off 5 hp before the fight
        JSR     ROLL_MODIFIER           * randomly decide if this enemy is enraged, weakened or normal
        JSR     PRE_FIGHT_CHOICE        * ask the player to sneak or charge
        RTS                             * return to subroutine

PRE_FIGHT_SKELETON:
        MOVE.W  #100,ENEMY_HP           * skeleton starts with 100 hp
        MOVE.W  #15,D6                  * skeleton hits for 15 damage per turn
        MOVE.W  D6,ENEMY_BASE_DMG       * save this so fights can reload it each turn
        MOVE.W  #12,SNEAK_DMG           * sneaking on the skeleton does 12 damage before the fight
        MOVE.W  #8,CHARGE_DMG           * charging the skeleton knocks off 8 hp before the fight
        JSR     ROLL_MODIFIER           * randomly decide if this enemy is enraged, weakened or normal
        JSR     PRE_FIGHT_CHOICE        * ask the player to sneak or charge
        RTS                             * return to subroutine

PRE_FIGHT_KNIGHT:
        MOVE.W  #120,ENEMY_HP           * knight starts with 120 hp
        MOVE.W  #18,D6                  * knight hits for 18 damage per turn
        MOVE.W  D6,ENEMY_BASE_DMG       * save this so fights can reload it each turn
        MOVE.W  #18,SNEAK_DMG           * sneaking on the knight does 18 damage before the fight
        MOVE.W  #12,CHARGE_DMG          * charging the knight knocks off 12 hp before the fight
        JSR     ROLL_MODIFIER           * randomly decide if this enemy is enraged, weakened or normal
        JSR     PRE_FIGHT_CHOICE        * ask the player to sneak or charge
        RTS                             * return to subroutine

PRE_FIGHT_ENRAGED_SKEL:
        MOVE.W  #130,ENEMY_HP           * enraged skeleton starts with 130 hp
        MOVE.W  #25,D6                  * enraged skeleton hits for 25 damage per turn
        MOVE.W  D6,ENEMY_BASE_DMG       * save this so fights can reload it each turn
        MOVE.W  #20,SNEAK_DMG           * sneaking on the enraged skeleton does 20 damage before the fight
        MOVE.W  #14,CHARGE_DMG          * charging the enraged skeleton knocks off 14 hp before the fight
        JSR     PRE_FIGHT_CHOICE        * ask the player to sneak or charge (no modifier for this hidden fight)
        RTS                             * return to subroutine

PRE_FIGHT_NECRO:
        MOVE.W  #150,ENEMY_HP           * necromancer starts with 150 hp
        MOVE.W  #20,D6                  * necromancer hits for 20 damage per turn
        MOVE.W  D6,ENEMY_BASE_DMG       * save this so fights can reload it each turn
        MOVE.W  #25,SNEAK_DMG           * sneaking on the necromancer does 25 damage before the fight
        MOVE.W  #15,CHARGE_DMG          * charging the necromancer knocks off 15 hp before the fight
        JSR     ROLL_MODIFIER           * randomly decide if this enemy is enraged, weakened or normal
        JSR     PRE_FIGHT_CHOICE        * ask the player to sneak or charge
        RTS                             * return to subroutine

*-----------------------------------------------------------
* SHOP
* Player spends gold on items between fights
*-----------------------------------------------------------
SHOP:
        LEA     MSG_SHOP_HEADER,A1      * load shop header text into a1
        MOVE.B  #14,D0                  * task 14  print the string at a1
        TRAP    #15                     * print the shop header to console

SHOP_PRINT_GOLD:
        LEA     MSG_YOUR_GOLD,A1        * load gold label into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it to the console
        MOVE.W  PLAYER_GOLD,D1          * players gold amount into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1 (gold)
        TRAP    #15                     * print the number to the console

        LEA     MSG_SHOP_MENU,A1        * load the shop options text into a1
        MOVE.B  #14,D0                  * task 14 the string at a1
        TRAP    #15                     * print all the shop options to the console

SHOP_INPUT:
        MOVE.B  #4,D0                   * task 4 reads number the player types
        TRAP    #15                     * their choice is now stored d1

        CMP.W   #1,D1                   * did they pick 1 hp potion
        BEQ     SHOP_HP_POTION          * yes buy the hp potion
        CMP.W   #2,D1                   * did they pick 2 energy +50
        BEQ     SHOP_ENERGY_50          * yes buy the small energy restore
        CMP.W   #3,D1                   * did they pick 3 energy +100
        BEQ     SHOP_ENERGY_100         * yes buy the medium energy restore
        CMP.W   #4,D1                   * did they pick 4 full energy
        BEQ     SHOP_ENERGY_150         * yes buy the full energy restore
        CMP.W   #5,D1                   * did they pick 5 damage buff
        BEQ     SHOP_DMG_BUFF           * yes buy the damage buff
        CMP.W   #6,D1                   * did they pick 6 leave
        BEQ     SHOP_LEAVE              * yes leave the shop

        LEA     MSG_INVALID,A1          * load typed something invalid
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the invalid choice message
        BRA     SHOP_INPUT              * branch and go back and ask again

SHOP_HP_POTION:
        MOVE.W  PLAYER_GOLD,D5          * load the players gold into d5
        CMP.W   #40,D5                  * do they have 40 gold to pay
        BLT     SHOP_NO_GOLD            * no they cant afford it go to the no gold message

        SUB.W   #40,D5                  * take 40 gold away from the player
        MOVE.W  D5,PLAYER_GOLD          * save the new lower gold amount

        MOVE.W  PLAYER_HP,D5            * load the players current hp
        ADD.W   #50,D5                  * add 50 hp to the player
        CMP.W   #100,D5                 * would this go over the 100 hp max
        BLE     SHOP_HP_OK              * no hp is fine skip the cap
        MOVE.W  #100,D5                 * yes cap it at 100 so it doesnt go over

SHOP_HP_OK:
        MOVE.W  D5,PLAYER_HP            * save the new hp value
        LEA     MSG_SHOP_HP_BOUGHT,A1   * load the purchase confirmation message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the confirmation message
        BRA     SHOP_PRINT_GOLD         * go back and show the menu again

SHOP_ENERGY_50:
        MOVE.W  PLAYER_GOLD,D5          * load the players gold into d5
        CMP.W   #20,D5                  * do they have 20 gold to pay
        BLT     SHOP_NO_GOLD            * no they cant afford it go to the no gold message

        SUB.W   #20,D5                  * take 20 gold away from the player
        MOVE.W  D5,PLAYER_GOLD          * save the new lower gold amount

        MOVE.W  PLAYER_ENERGY,D5        * load the players current energy into d5
        ADD.W   #50,D5                  * add 50 to their energy
        CMP.W   #150,D5                 * would this go over the 150 energy max
        BLE     SHOP_EN50_OK            * no energy is fine skip the cap
        MOVE.W  #150,D5                 * yes cap it at 150 so it doesnt go over

SHOP_EN50_OK:
        MOVE.W  D5,PLAYER_ENERGY        * save the new energy value
        LEA     MSG_SHOP_EN50_BOUGHT,A1 * load the purchase confirmation message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the confirmation message
        BRA     SHOP_PRINT_GOLD         * go back and show the menu again

SHOP_ENERGY_100:
        MOVE.W  PLAYER_GOLD,D5          * load the players gold into d5
        CMP.W   #50,D5                  * do they have 50 gold to pay
        BLT     SHOP_NO_GOLD            * no they cant afford it go to the no gold message

        SUB.W   #50,D5                  * take 50 gold away from the player
        MOVE.W  D5,PLAYER_GOLD          * save the new lower gold amount

        MOVE.W  PLAYER_ENERGY,D5        * load the players current energy into d5
        ADD.W   #100,D5                 * add 100 to their energy
        CMP.W   #150,D5                 * would this go over the 150 energy max
        BLE     SHOP_EN100_OK           * no energy is fine skip the cap
        MOVE.W  #150,D5                 * yes cap it at 150 so it doesnt go over

SHOP_EN100_OK:
        MOVE.W  D5,PLAYER_ENERGY        * save the new energy value
        LEA     MSG_SHOP_EN100_BOUGHT,A1 * load the purchase confirmation message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the confirmation message
        BRA     SHOP_PRINT_GOLD         * go back and show the menu again

SHOP_ENERGY_150:
        MOVE.W  PLAYER_GOLD,D5          * load the players gold into d5
        CMP.W   #80,D5                  * do they have 80 gold to pay
        BLT     SHOP_NO_GOLD            * no they cant afford it go to the no gold message

        SUB.W   #80,D5                  * take 80 gold away from the player
        MOVE.W  D5,PLAYER_GOLD          * save the new lower gold amount

        MOVE.W  #150,PLAYER_ENERGY      * set energy straight back to the 150 max
        LEA     MSG_SHOP_EN150_BOUGHT,A1 * load the purchase confirmation message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the confirmation message
        BRA     SHOP_PRINT_GOLD         * go back and show the menu again

SHOP_DMG_BUFF:
        MOVE.W  PLAYER_GOLD,D5          * load the players gold into d5
        CMP.W   #60,D5                  * do they have 60 gold to pay
        BLT     SHOP_NO_GOLD            * no they cant afford it go to the no gold message

        SUB.W   #60,D5                  * take 60 gold away from the player
        MOVE.W  D5,PLAYER_GOLD          * save the new lower gold amount

        ADD.W   #5,PLAYER_BONUS         * add 5 to the players permanent damage bonus
        LEA     MSG_SHOP_BUFF_BOUGHT,A1 * load the purchase confirmation message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the confirmation message
        BRA     SHOP_PRINT_GOLD         * go back and show the menu again

SHOP_NO_GOLD:
        LEA     MSG_SHOP_NO_GOLD,A1     * load the not enough gold message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the not enough gold message
        BRA     SHOP_INPUT              * branch back to shop input and ask again

SHOP_LEAVE:
        LEA     MSG_SHOP_LEAVE,A1       * load the leaving shop message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the leaving shop message
        RTS                             * return to subroutine

*-----------------------------------------------------------
* AWARD GOLD
* Input: D5 = enemy max HP
* Gold = HP / 2 added to PLAYER_GOLD
* Prints "You earned X gold!" with the actual number
*-----------------------------------------------------------
AWARD_GOLD:
        DIVU    #2,D5                   * gold earned is enemy max hp divided by 2
        ANDI.L  #$FFFF,D5               * clear the upper word after dividing to keep only the result
        ADD.W   D5,PLAYER_GOLD          * add the earned gold to the players total

        LEA     MSG_GOLD_EARNED,A1      * load the you earned text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it
        MOVE.W  D5,D1                   * put the gold number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the gold number
        LEA     MSG_GOLD_SUFFIX,A1      * load the gold suffix text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it to finish the sentence
        RTS                             * return to subroutine

*-----------------------------------------------------------
* PRINT STATS
*-----------------------------------------------------------
PRINT_STATS:
        LEA     MSG_STATS_HEADER,A1     * load the stats header text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the stats header

        LEA     MSG_YOUR_HP,A1          * load the hp label into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the hp label
        MOVE.W  PLAYER_HP,D1            * put the players hp into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the hp number

        LEA     MSG_YOUR_ENERGY,A1      * load the energy label into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the energy label
        MOVE.W  PLAYER_ENERGY,D1        * put the players energy into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the energy number

        LEA     MSG_YOUR_GOLD_STAT,A1   * load the gold label into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the gold label
        MOVE.W  PLAYER_GOLD,D1          * put the players gold into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the gold number

        LEA     MSG_ENEMY_HP,A1         * load the enemy hp label into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the enemy hp label
        MOVE.W  ENEMY_HP,D1             * put the enemy hp into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the enemy hp number

        LEA     MSG_NEWLINE,A1          * load the newline into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print a blank line for spacing
        RTS                             * return to subroutine

*-----------------------------------------------------------
* SHOW ATTACK MENU
*-----------------------------------------------------------
SHOW_ATTACK_MENU:
        CMP.W   #1,CHAR_CHOICE          * is the player a warrior
        BEQ     SAM_WARRIOR             * yes show the warrior attacks
        CMP.W   #2,CHAR_CHOICE          * is the player a mage
        BEQ     SAM_MAGE                * yes show the mage attacks
        LEA     MSG_ATTACK_ASSASSIN,A1  * not warrior or mage so they must be the assassin load that menu
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the assassin attack options
        RTS                             * return to subroutine
SAM_WARRIOR:
        LEA     MSG_ATTACK_WARRIOR,A1   * load the warrior attack menu into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the warrior attack options
        RTS                             * return to subroutine
SAM_MAGE:
        LEA     MSG_ATTACK_MAGE,A1      * load the mage attack menu into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the mage attack options
        RTS                             * return to subroutine

*-----------------------------------------------------------
* GET ATTACK
* Input:  D2 = choice (1/2/3)
* Output: D3 = damage (including PLAYER_BONUS), D4 = energy cost
*         D3 = -1 if invalid or not enough energy
*-----------------------------------------------------------
GET_ATTACK:
        CMP.W   #1,D2                   * did they pick 1 strike
        BEQ     ATK_STRIKE              * yes go set up strike values
        CMP.W   #2,D2                   * did they pick 2 mid attack
        BEQ     ATK_MID                 * yes go set up mid attack values
        CMP.W   #3,D2                   * did they pick 3 heavy attack
        BEQ     ATK_HEAVY               * yes go set up heavy attack values

        LEA     MSG_INVALID,A1          * they typed something invalid load the error message
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the invalid choice message
        MOVE.W  #-1,D3                  * put -1 in d3 to tell the fight loop the input was bad
        RTS                             * return to subroutine

ATK_STRIKE:
        MOVE.W  #25,D3                  * strike does 25 damage
        MOVE.W  #10,D4                  * strike costs 10 energy
        BRA     ATK_CHECK_ENERGY        * branch to check if the player can afford it

ATK_MID:
        MOVE.W  #40,D3                  * mid attack does 40 damage
        MOVE.W  #30,D4                  * mid attack costs 30 energy
        BRA     ATK_CHECK_ENERGY        * branch to check if the player can afford it

ATK_HEAVY:
        MOVE.W  #45,D3                  * heavy attack does 45 damage
        MOVE.W  #60,D4                  * heavy attack costs 60 energy

ATK_CHECK_ENERGY:
        MOVE.W  PLAYER_ENERGY,D5        * load the players current energy into d5
        CMP.W   D4,D5                   * can they afford this attack
        BGE     ATK_ADD_BONUS           * yes go add the bonus damage

        LEA     MSG_NO_ENERGY,A1        * they cant afford it load the not enough energy message
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the not enough energy message
        MOVE.W  #-1,D3                  * put -1 in d3 to tell the fight loop to ask again
        RTS                             * return to subroutine

ATK_ADD_BONUS:
        ADD.W   PLAYER_BONUS,D3         * add any bonus damage from items to the total
        RTS                             * return the final damage value back to the fight loop

*-----------------------------------------------------------
* DO PLAYER ATTACK
*-----------------------------------------------------------
DO_PLAYER_ATTACK:
        MOVE.W  PLAYER_ENERGY,D5        * load the players current energy into d5
        SUB.W   D4,D5                   * subtract the energy cost from the players energy
        MOVE.W  D5,PLAYER_ENERGY        * save the new lower energy value

        MOVE.W  ENEMY_HP,D5             * load the enemy hp into d5
        SUB.W   D3,D5                   * subtract the player damage from the enemy hp
        MOVE.W  D5,ENEMY_HP             * save the enemys new lower hp
        RTS                             * return to subroutine

*-----------------------------------------------------------
* CHECK ENERGY DEATH
* Only kills player if energy hits 0 AND enemy is still alive
*-----------------------------------------------------------
CHECK_ENERGY_DEATH:
        CMP.W   #10,PLAYER_ENERGY       * can the player still afford a strike which costs 10
        BGE     ENERGY_OK               * yes they can still fight carry on normally

        TST.W   ENEMY_HP                * they cant afford any attack is the enemy still alive
        BLE     ENERGY_OK               * enemy is already dead so player wins no need to die

        LEA     MSG_ENERGY_DEAD,A1      * cant attack and enemy is alive load the exhaustion death message
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the exhaustion death message
        BRA     PLAYER_DEAD             * branch to the player dead screen

ENERGY_OK:
        RTS                             * all fine return to the fight loop

*-----------------------------------------------------------
* DO ENEMY ATTACK WITH CRITICAL HIT CHANCE
* Input:  D6 = base enemy damage
* Sets CRIT_FLAG: 1=crit 0=normal
* Stores actual damage in D7
*-----------------------------------------------------------
DO_ENEMY_ATTACK:
        MOVE.W  #0,CRIT_FLAG            * reset the crit flag to 0 assume normal hit

        MOVE.B  #22,D0                  * task 22 gives a random number
        TRAP    #15                     * the random number is now in d1

        MOVE.W  D1,D5                   * copy it to d5 to work with
        ANDI.W  #$7FFF,D5               * clear the top bit so the number is always positive
        DIVU    #3,D5                   * divide by 3 remainder 0 means a critical hit
        SWAP    D5                      * after dividing swap the remainder into the lower word
        ANDI.W  #$FFFF,D5               * clear the upper bits to keep only the remainder
        TST.W   D5                      * is the remainder zero
        BNE     ENEMY_NORMAL_HIT        * no its not zero so its a normal hit

        MOVE.W  #1,CRIT_FLAG            * remainder was 0 so mark this as a critical hit
        MOVE.W  D6,D7                   * copy the base damage into d7
        ADD.W   D6,D7                   * crit does double damage so add it again
        MOVE.W  PLAYER_HP,D5            * load the players hp into d5
        SUB.W   D7,D5                   * subtract the doubled damage from the player hp
        MOVE.W  D5,PLAYER_HP            * save the new lower hp value
        RTS                             * return to subroutine

ENEMY_NORMAL_HIT:
        MOVE.W  D6,D7                   * copy the base damage into d7
        MOVE.W  PLAYER_HP,D5            * load the players hp into d5
        SUB.W   D6,D5                   * subtract the normal damage from the player hp
        MOVE.W  D5,PLAYER_HP            * save the new lower hp value
        RTS                             * return to subroutine

*-----------------------------------------------------------
* PRINT ENEMY ATTACK RESULT
* A1 = pointer to normal attack message
* D7 = actual damage dealt
*-----------------------------------------------------------
PRINT_ENEMY_ATTACK:
        CMP.W   #1,CRIT_FLAG            * was this a critical hit
        BEQ     PRINT_CRIT              * yes branch to the crit message

        MOVE.B  #14,D0                  * no crit task 14 print the normal attack message passed in via a1
        TRAP    #15                     * print the normal attack message
        RTS                             * return to subroutine

PRINT_CRIT:
        LEA     MSG_CRIT_HIT,A1         * load the crit hit message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the crit message
        MOVE.W  D7,D1                   * put the crit damage number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the crit damage number
        LEA     MSG_DAMAGE,A1           * load the damage suffix text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it
        RTS                             * return to subroutine

*-----------------------------------------------------------
* FIGHT SLIME  (60 HP base, 10 dmg base)
* Intro text changes based on SNEAK_FLAG
*-----------------------------------------------------------
FIGHT_SLIME:
        CMP.W   #1,SNEAK_FLAG           * did the player sneak or charge
        BEQ     SLIME_INTRO_SNEAK       * they sneaked branch to the sneak intro
        LEA     MSG_SLIME_APPEAR,A1     * they charged load the normal slime intro
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the slime charge intro
        BRA     SLIME_FIGHT_START       * skip past the sneak intro section

SLIME_INTRO_SNEAK:
        LEA     MSG_SLIME_APPEAR_SNEAK,A1   * load the sneak slime intro into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the sneak slime intro

SLIME_FIGHT_START:
        MOVE.W  ENEMY_BASE_DMG,D6       * reload the enemy damage the modifier may have changed it

SLIME_TURN:
        JSR     PRINT_STATS             * jump to print stats subroutine
        JSR     CHECK_ENERGY_DEATH      * check if the player has enough energy before picking an attack
        JSR     SHOW_ATTACK_MENU        * jump to show the attack menu

SLIME_INPUT:
        MOVE.B  #4,D0                   * task 4 reads the number the player types
        TRAP    #15                     * their choice is now in d1
        MOVE.W  D1,D2                   * copy d1 to d2 so get_attack can use it

        JSR     GET_ATTACK              * jump to work out the damage and energy for this attack
        CMP.W   #-1,D3                  * was the input bad or did they not have enough energy
        BEQ     SLIME_INPUT             * yes branch back and ask them to pick again

        JSR     DO_PLAYER_ATTACK        * jump to hit the enemy and spend the energy

        TST.W   ENEMY_HP                * did that kill the slime
        BLE     SLIME_DEAD              * yes branch to the win screen

        LEA     MSG_YOU_ATTACKED,A1     * load the attack message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it
        MOVE.W  D3,D1                   * put the damage number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the damage number
        LEA     MSG_DAMAGE,A1           * load the damage suffix text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it

        JSR     DO_ENEMY_ATTACK         * jump to do the enemy attack
        LEA     MSG_SLIME_ATTACKS,A1    * load the slime attack text into a1
        JSR     PRINT_ENEMY_ATTACK      * jump to print the crit or normal attack result

        TST.W   PLAYER_HP               * did the enemy kill the player
        BLE     PLAYER_DEAD             * yes branch to the death screen

        BRA     SLIME_TURN              * nobody died branch back and start the next turn

SLIME_DEAD:
        RTS                             * slime is dead return to the caller

*-----------------------------------------------------------
* SLIME DEFEATED SCREEN
*-----------------------------------------------------------
SLIME_DEFEATED_SCREEN:
        LEA     MSG_OPPONENT_DEFEATED,A1    * load the opponent defeated message into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the opponent defeated message

        MOVE.W  #60,D5                      * put 60 which is the slime max hp into d5 for award_gold
        JSR     AWARD_GOLD                  * jump to award gold gives the player 30 gold

        JSR     PRESS_ENTER                 * jump to press enter wait for the player to press a key
        JSR     SHOP                        * jump to the shop so they can spend their gold

        LEA     MSG_EXPLORE_DEEPER,A1       * load the transition message into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the transition message
        JSR     PRESS_ENTER                 * jump to press enter wait for the player to press a key
        RTS                                 * return to subroutine

*-----------------------------------------------------------
* FIGHT SKELETON  (100 HP base, 15 dmg base)
* Intro text changes based on SNEAK_FLAG
*-----------------------------------------------------------
FIGHT_SKELETON:
        CMP.W   #1,SNEAK_FLAG           * did the player sneak or charge
        BEQ     SKEL_INTRO_SNEAK        * they sneaked branch to the sneak intro
        LEA     MSG_SKELETON_APPEAR,A1  * they charged load the normal skeleton intro
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the normal skeleton intro
        BRA     SKEL_FIGHT_START        * skip past the sneak intro section

SKEL_INTRO_SNEAK:
        LEA     MSG_SKELETON_APPEAR_SNEAK,A1    * load the sneak skeleton intro into a1
        MOVE.B  #14,D0                          * task 14 print the string at a1
        TRAP    #15                             * print the sneak skeleton intro

SKEL_FIGHT_START:
        MOVE.W  ENEMY_BASE_DMG,D6       * reload enemy damage in case the modifier changed it

SKEL_TURN:
        JSR     PRINT_STATS             * jump to print stats subroutine
        JSR     CHECK_ENERGY_DEATH      * check if the player has enough energy before picking an attack
        JSR     SHOW_ATTACK_MENU        * jump to show the attack menu

SKEL_INPUT:
        MOVE.B  #4,D0                   * task 4 reads the number the player types
        TRAP    #15                     * their choice is now in d1
        MOVE.W  D1,D2                   * copy d1 to d2 so get_attack can use it

        JSR     GET_ATTACK              * jump to work out the damage and energy for this attack
        CMP.W   #-1,D3                  * was the input bad or did they not have enough energy
        BEQ     SKEL_INPUT              * yes branch back and ask them to pick again

        JSR     DO_PLAYER_ATTACK        * jump to hit the enemy and spend the energy

        TST.W   ENEMY_HP                * did that kill the skeleton
        BLE     SKEL_DEAD               * yes branch to the win screen

        LEA     MSG_YOU_ATTACKED,A1     * load the attack message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it
        MOVE.W  D3,D1                   * put the damage number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the damage number
        LEA     MSG_DAMAGE,A1           * load the damage suffix text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it

        JSR     DO_ENEMY_ATTACK         * jump to do the enemy attack
        LEA     MSG_SKEL_ATTACKS,A1     * load the skeleton attack text into a1
        JSR     PRINT_ENEMY_ATTACK      * jump to print the crit or normal attack result

        TST.W   PLAYER_HP               * did the enemy kill the player
        BLE     PLAYER_DEAD             * yes branch to the death screen

        BRA     SKEL_TURN               * nobody died branch back and start the next turn

SKEL_DEAD:
        RTS                             * skeleton is dead return to the caller

*-----------------------------------------------------------
* SKELETON DEFEATED SCREEN
*-----------------------------------------------------------
SKEL_DEFEATED_SCREEN:
        LEA     MSG_OPPONENT_DEFEATED,A1    * load the opponent defeated message into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the opponent defeated message

        MOVE.W  #100,D5                     * put 100 which is the skeleton max hp into d5 for award_gold
        JSR     AWARD_GOLD                  * jump to award gold gives the player 50 gold

        JSR     PRESS_ENTER                 * jump to press enter wait for the player to press a key
        JSR     SHOP                        * jump to the shop so they can spend their gold

        LEA     MSG_EXPLORE_EVEN_DEEPER,A1  * load the transition message into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the transition message
        JSR     PRESS_ENTER                 * jump to press enter wait for the player to press a key
        RTS                                 * return to subroutine

*-----------------------------------------------------------
* FIGHT CORRUPTED KNIGHT  (120 HP base, 18 dmg base)
* Intro text changes based on SNEAK_FLAG
*-----------------------------------------------------------
FIGHT_KNIGHT:
        CMP.W   #1,SNEAK_FLAG           * did the player sneak or charge
        BEQ     KNIGHT_INTRO_SNEAK      * they sneaked branch to the sneak intro
        LEA     MSG_KNIGHT_APPEAR,A1    * they charged load the normal knight intro
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the normal knight intro
        BRA     KNIGHT_FIGHT_START      * skip past the sneak intro section

KNIGHT_INTRO_SNEAK:
        LEA     MSG_KNIGHT_APPEAR_SNEAK,A1  * load the sneak knight intro into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the sneak knight intro

KNIGHT_FIGHT_START:
        MOVE.W  ENEMY_BASE_DMG,D6       * reload enemy damage in case the modifier changed it

KNIGHT_TURN:
        JSR     PRINT_STATS             * jump to print stats subroutine
        JSR     CHECK_ENERGY_DEATH      * check if the player has enough energy before picking an attack
        JSR     SHOW_ATTACK_MENU        * jump to show the attack menu

KNIGHT_INPUT:
        MOVE.B  #4,D0                   * task 4 reads the number the player types
        TRAP    #15                     * their choice is now in d1
        MOVE.W  D1,D2                   * copy d1 to d2 so get_attack can use it

        JSR     GET_ATTACK              * jump to work out the damage and energy for this attack
        CMP.W   #-1,D3                  * was the input bad or did they not have enough energy
        BEQ     KNIGHT_INPUT            * yes branch back and ask them to pick again

        JSR     DO_PLAYER_ATTACK        * jump to hit the enemy and spend the energy

        TST.W   ENEMY_HP                * did that kill the knight
        BLE     KNIGHT_DEAD             * yes branch to the win screen

        LEA     MSG_YOU_ATTACKED,A1     * load the attack message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it
        MOVE.W  D3,D1                   * put the damage number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the damage number
        LEA     MSG_DAMAGE,A1           * load the damage suffix text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it

        JSR     DO_ENEMY_ATTACK         * jump to do the enemy attack
        LEA     MSG_KNIGHT_ATTACKS,A1   * load the knight attack text into a1
        JSR     PRINT_ENEMY_ATTACK      * jump to print the crit or normal attack result

        TST.W   PLAYER_HP               * did the enemy kill the player
        BLE     PLAYER_DEAD             * yes branch to the death screen

        BRA     KNIGHT_TURN             * nobody died branch back and start the next turn

KNIGHT_DEAD:
        RTS                             * knight is dead return to the caller

*-----------------------------------------------------------
* KNIGHT DEFEATED SCREEN
*-----------------------------------------------------------
KNIGHT_DEFEATED_SCREEN:
        LEA     MSG_OPPONENT_DEFEATED,A1    * load the opponent defeated message into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the opponent defeated message

        MOVE.W  #120,D5                     * put 120 which is the knight max hp into d5 for award_gold
        JSR     AWARD_GOLD                  * jump to award gold gives the player 60 gold

        JSR     PRESS_ENTER                 * jump to press enter wait for the player to press a key
        JSR     SHOP                        * jump to the shop so they can spend their gold

        LEA     MSG_AFTER_KNIGHT,A1         * load the after knight message into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print it
        JSR     PRESS_ENTER                 * jump to press enter wait for the player to press a key
        RTS                                 * return to subroutine

*-----------------------------------------------------------
* AFTER SKELETON - crack in the wall
* Messages are vague - player does not know what either choice gives
*-----------------------------------------------------------
AFTER_SKELETON:
        LEA     MSG_AFTER_SKEL,A1       * load the crack in the wall prompt into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the crack prompt and the two options

CRACK_LOOP:
        MOVE.B  #4,D0                   * task 4 reads the number the player types
        TRAP    #15                     * their choice is now in d1
        MOVE.W  D1,D2                   * copy d1 to d2 to work with

        CMP.W   #1,D2                   * did they pick 1 explore the crack
        BEQ     EXPLORE_CRACK           * yes branch to the crack fight
        CMP.W   #2,D2                   * did they pick 2 press on
        BEQ     SKIP_CRACK              * yes branch to the skip section

        LEA     MSG_INVALID,A1          * they typed something invalid load the error message
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the invalid choice message
        BRA     CRACK_LOOP              * branch back and ask again

EXPLORE_CRACK:
        LEA     MSG_CRACK_EXPLORE,A1    * load the first crack message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the first crack message

        LEA     MSG_CRACK_SKELETON,A1   * load the skeleton reveal message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the skeleton reveal message
        JSR     PRESS_ENTER             * jump to press enter let the player read before asking how to approach

        JSR     PRE_FIGHT_ENRAGED_SKEL  * jump to set the enraged skeleton stats and ask sneak or charge

        LEA     MSG_ENRAGED_SKEL_APPEAR,A1  * load the enraged skeleton intro into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the enraged skeleton intro

ENRAGED_SKEL_TURN:
        JSR     PRINT_STATS             * jump to print stats subroutine
        JSR     CHECK_ENERGY_DEATH      * check if the player has enough energy before picking an attack
        JSR     SHOW_ATTACK_MENU        * jump to show the attack menu

ENRAGED_SKEL_INPUT:
        MOVE.B  #4,D0                   * task 4 reads the number the player types
        TRAP    #15                     * their choice is now in d1
        MOVE.W  D1,D2                   * copy d1 to d2 so get_attack can use it

        JSR     GET_ATTACK              * jump to work out the damage and energy for this attack
        CMP.W   #-1,D3                  * was the input bad or did they not have enough energy
        BEQ     ENRAGED_SKEL_INPUT      * yes branch back and ask them to pick again

        JSR     DO_PLAYER_ATTACK        * jump to hit the enemy and spend the energy

        TST.W   ENEMY_HP                * did that kill the enraged skeleton
        BLE     ENRAGED_SKEL_DEAD       * yes branch to the win screen

        LEA     MSG_YOU_ATTACKED,A1     * load the attack message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it
        MOVE.W  D3,D1                   * put the damage number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the damage number
        LEA     MSG_DAMAGE,A1           * load the damage suffix text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it

        JSR     DO_ENEMY_ATTACK         * jump to do the enemy attack
        LEA     MSG_ENRAGED_SKEL_ATTACKS,A1 * load the enraged skeleton attack text into a1
        JSR     PRINT_ENEMY_ATTACK      * jump to print the crit or normal attack result

        TST.W   PLAYER_HP               * did the enemy kill the player
        BLE     PLAYER_DEAD             * yes branch to the death screen

        BRA     ENRAGED_SKEL_TURN       * nobody died branch back and start the next turn

ENRAGED_SKEL_DEAD:
        LEA     MSG_OPPONENT_DEFEATED,A1    * load the opponent defeated message into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the opponent defeated message

        MOVE.W  #130,D5                     * put 130 which is the enraged skeleton max hp into d5 for award_gold
        JSR     AWARD_GOLD                  * jump to award gold gives the player 65 gold

        MOVE.W  #100,PLAYER_HP          * fully heal the player they found the crack treasure
        LEA     MSG_FULL_HEAL,A1        * load the full heal message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the full heal message

        JSR     PRESS_ENTER             * jump to press enter wait for the player to press a key
        JSR     SHOP                    * jump to the shop the player has more gold from the mini boss

        LEA     MSG_BACK_TO_DUNGEON,A1  * load the back to dungeon message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it
        JSR     PRESS_ENTER             * jump to press enter wait for the player to press a key
        RTS                             * return to subroutine

SKIP_CRACK:
        LEA     MSG_SKIP_CRACK,A1       * load the skip crack message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the skip crack message

        ADD.W   #5,PLAYER_BONUS         * add 5 permanent damage bonus silently
        LEA     MSG_SKIP_BONUS,A1       * load the weapon bonus message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the weapon bonus message

        JSR     PRESS_ENTER             * jump to press enter wait for the player to press a key
        RTS                             * return to subroutine

*-----------------------------------------------------------
* FIGHT NECROMANCER  (150 HP base, 20 dmg base)
* Intro text changes based on SNEAK_FLAG
*-----------------------------------------------------------
FIGHT_NECROMANCER:
        CMP.W   #1,SNEAK_FLAG           * did the player sneak or charge
        BEQ     NECRO_INTRO_SNEAK       * they sneaked branch to the sneak intro
        LEA     MSG_NECRO_APPEAR,A1     * they charged load the normal necromancer intro
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the normal necromancer intro
        BRA     NECRO_FIGHT_START       * skip past the sneak intro section

NECRO_INTRO_SNEAK:
        LEA     MSG_NECRO_APPEAR_SNEAK,A1   * load the sneak necromancer intro into a1
        MOVE.B  #14,D0                      * task 14 print the string at a1
        TRAP    #15                         * print the sneak necromancer intro

NECRO_FIGHT_START:
        MOVE.W  ENEMY_BASE_DMG,D6       * reload enemy damage in case the modifier changed it

NECRO_TURN:
        JSR     PRINT_STATS             * jump to print stats subroutine
        JSR     CHECK_ENERGY_DEATH      * check if the player has enough energy before picking an attack
        JSR     SHOW_ATTACK_MENU        * jump to show the attack menu

NECRO_INPUT:
        MOVE.B  #4,D0                   * task 4 reads the number the player types
        TRAP    #15                     * their choice is now in d1
        MOVE.W  D1,D2                   * copy d1 to d2 so get_attack can use it

        JSR     GET_ATTACK              * jump to work out the damage and energy for this attack
        CMP.W   #-1,D3                  * was the input bad or did they not have enough energy
        BEQ     NECRO_INPUT             * yes branch back and ask them to pick again

        JSR     DO_PLAYER_ATTACK        * jump to hit the enemy and spend the energy

        TST.W   ENEMY_HP                * did that kill the necromancer
        BLE     NECRO_DEAD              * yes branch to the win screen

        LEA     MSG_YOU_ATTACKED,A1     * load the attack message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it
        MOVE.W  D3,D1                   * put the damage number into d1 so we can print it
        MOVE.B  #3,D0                   * task 3 prints the number in d1
        TRAP    #15                     * print the damage number
        LEA     MSG_DAMAGE,A1           * load the damage suffix text into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print it

        JSR     DO_ENEMY_ATTACK         * jump to do the enemy attack
        LEA     MSG_NECRO_ATTACKS,A1    * load the necromancer attack text into a1
        JSR     PRINT_ENEMY_ATTACK      * jump to print the crit or normal attack result

        TST.W   PLAYER_HP               * did the enemy kill the player
        BLE     PLAYER_DEAD             * yes branch to the death screen

        BRA     NECRO_TURN              * nobody died branch back and start the next turn

NECRO_DEAD:
        LEA     MSG_VICTORY,A1          * load the victory message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the win screen
        BRA     REPLAY_PROMPT           * branch to the replay or quit prompt

*-----------------------------------------------------------
* PLAYER DEAD
*-----------------------------------------------------------
PLAYER_DEAD:
        LEA     MSG_YOU_DIED,A1         * load the death message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the defeat screen

REPLAY_PROMPT:
        LEA     MSG_REPLAY,A1           * load the replay quit prompt into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the replay and quit options

REPLAY_LOOP:
        MOVE.B  #4,D0                   * task 4 reads the number the player types
        TRAP    #15                     * their choice is now in d1
        CMP.W   #1,D1                   * did they pick 1 replay
        BEQ     RESTART                 * yes branch to restart the game
        CMP.W   #2,D1                   * did they pick 2 quit
        BEQ     QUIT_GAME               * yes branch to quit the game
        LEA     MSG_INVALID,A1          * they typed something invalid load the error message
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the invalid choice message
        BRA     REPLAY_LOOP             * branch back and ask again

RESTART:
        MOVE.W  #100,PLAYER_HP          * reset health back to 100
        MOVE.W  #150,PLAYER_ENERGY      * reset energy back to 150
        MOVE.W  #0,PLAYER_GOLD          * reset gold back to 0
        MOVE.W  #0,PLAYER_BONUS         * clear any bonus damage the player had
        MOVE.W  #0,ENEMY_HP             * reset enemy hp to 0
        MOVE.W  #0,CHAR_CHOICE          * clear the character choice so the player can pick again
        MOVE.W  #0,CRIT_FLAG            * clear the crit flag
        MOVE.W  #0,SNEAK_FLAG           * clear the sneak flag
        MOVE.W  #0,MOD_FLAG             * clear the modifier flag
        MOVE.W  #0,ENEMY_BASE_DMG       * clear the stored base damage
        MOVE.W  #0,SNEAK_DMG            * clear the stored sneak damage
        MOVE.W  #0,CHARGE_DMG           * clear the stored charge damage
        JMP     START                   * jump back to the beginning to restart

QUIT_GAME:
        LEA     MSG_GOODBYE,A1          * load the goodbye message into a1
        MOVE.B  #14,D0                  * task 14 print the string at a1
        TRAP    #15                     * print the goodbye message
        STOP    #$2700                  * stop the cpu game is over

*-----------------------------------------------------------
* MESSAGES
*-----------------------------------------------------------

MSG_WELCOME:
        DC.B    '========================================',13,10
        DC.B    '        WELCOME TO DUNGEON ESCAPE       ',13,10
        DC.B    '========================================',13,10
        DC.B    'You stand at the entrance of a dungeon.',13,10
        DC.B    'No one who has entered has returned...',13,10
        DC.B    'Will you be the first to escape?',13,10,13,10
        DC.B    0

MSG_PRESS_ENTER:
        DC.B    '[ Press any key to continue... ]',13,10,0

MSG_CHOOSE_CHAR:
        DC.B    '--- CHOOSE YOUR CHARACTER ---',13,10
        DC.B    '1. WARRIOR  - Strike(25) | Slash(40) | Shield Bash(45)',13,10
        DC.B    '2. MAGE     - Strike(25) | Fireball(40) | Tsunami(45)',13,10
        DC.B    '3. ASSASSIN - Strike(25) | Stab(40) | Poison(45)',13,10
        DC.B    'All attacks cost energy. Bonus damage stacks on all attacks.',13,10
        DC.B    'Enter 1, 2, or 3: ',0

MSG_CHOSE_WARRIOR:
        DC.B    13,10,'You chose the WARRIOR!',13,10,0

MSG_CHOSE_MAGE:
        DC.B    13,10,'You chose the MAGE!',13,10,0

MSG_CHOSE_ASSASSIN:
        DC.B    13,10,'You chose the ASSASSIN!',13,10,0

MSG_DUNGEON_INTRO:
        DC.B    13,10,'You have spawned in a dungeon.',13,10
        DC.B    'You need to find your way out.',13,10
        DC.B    'The gate behind you slams shut.',13,10,13,10,0

MSG_VENTURE_DEEPER:
        DC.B    'You step into the darkness and venture deeper...',13,10,13,10,0

MSG_MOD_ENRAGED:
        DC.B    '*** This enemy is ENRAGED! It hits harder than usual! ***',13,10,13,10,0

MSG_MOD_WEAKENED:
        DC.B    '*** This enemy looks WEAKENED! ***',13,10,13,10,0

MSG_MOD_NORMAL:
        DC.B    'The enemy looks like a standard threat.',13,10,13,10,0

MSG_PRE_FIGHT:
        DC.B    '--- CHOOSE YOUR APPROACH ---',13,10
        DC.B    '1. Strike from the shadows',13,10
        DC.B    '2. Charge in',13,10
        DC.B    'Enter 1 or 2: ',0

MSG_SNEAK_SUCCESS:
        DC.B    13,10,'You slip into the shadows and strike before they notice you.',13,10,0

MSG_CHARGE_IN:
        DC.B    13,10,'You burst around the corner - the enemy spins around to face you.',13,10,0

MSG_APPROACH_DEALT:
        DC.B    'You dealt ',0          * Printed after sneak or charge, followed by the number

MSG_APPROACH_SUFFIX:
        DC.B    ' damage before the fight begins!',13,10,13,10,0

MSG_SHOP_HEADER:
        DC.B    13,10,'========================================',13,10
        DC.B    '              THE SHOP                  ',13,10
        DC.B    '========================================',13,10,0

MSG_YOUR_GOLD:
        DC.B    'Gold: ',0

MSG_YOUR_GOLD_STAT:
        DC.B    13,10,'Your Gold:   ',0

MSG_SHOP_MENU:
        DC.B    13,10,'1. HP Potion       (+50 HP)        - 40 gold',13,10
        DC.B    '2. Energy Restore  (+50 energy)   - 20 gold',13,10
        DC.B    '3. Energy Restore  (+100 energy)  - 50 gold',13,10
        DC.B    '4. Full Energy     (+150 energy)  - 80 gold',13,10
        DC.B    '5. Damage Buff     (+5 perm dmg)  - 60 gold',13,10
        DC.B    '6. Leave Shop',13,10
        DC.B    'Enter choice: ',0

MSG_SHOP_HP_BOUGHT:
        DC.B    'You drink a health potion. +50 HP!',13,10,0

MSG_SHOP_EN50_BOUGHT:
        DC.B    'You recover some energy. +50 energy!',13,10,0

MSG_SHOP_EN100_BOUGHT:
        DC.B    'You recover a lot of energy. +100 energy!',13,10,0

MSG_SHOP_EN150_BOUGHT:
        DC.B    'You feel fully recharged. Energy fully restored!',13,10,0

MSG_SHOP_BUFF_BOUGHT:
        DC.B    'Your weapon glows. +5 permanent damage to all attacks!',13,10,0

MSG_SHOP_NO_GOLD:
        DC.B    'Not enough gold for that!',13,10,0

MSG_SHOP_LEAVE:
        DC.B    'You leave the shop and press on.',13,10,13,10,0

MSG_GOLD_EARNED:
        DC.B    'You loot the remains and earned ',0  * Number printed after, then MSG_GOLD_SUFFIX

MSG_GOLD_SUFFIX:
        DC.B    ' gold!',13,10,13,10,0  * Printed after the gold number to complete the sentence

MSG_ENERGY_DEAD:
        DC.B    13,10,'Your body gives out... you are too exhausted to lift your weapon.',13,10
        DC.B    'The enemy slashes you down.',13,10
        DC.B    '*** DEFEATED ***',13,10,13,10,0

MSG_EXPLORE_DEEPER:
        DC.B    'You explore deeper into the dungeon...',13,10
        DC.B    'The torches flicker as you press further in.',13,10,13,10,0

MSG_EXPLORE_EVEN_DEEPER:
        DC.B    'You press even further into the dungeon...',13,10
        DC.B    'The air grows colder and the walls close in.',13,10,13,10,0

MSG_AFTER_KNIGHT:
        DC.B    'The corrupted knight crumbles to dust.',13,10
        DC.B    'You catch your breath and press on...',13,10,13,10,0

MSG_STATS_HEADER:
        DC.B    '--- YOUR STATS ---',13,10,0

MSG_YOUR_HP:
        DC.B    'Your HP:     ',0

MSG_YOUR_ENERGY:
        DC.B    13,10,'Your Energy: ',0

MSG_ENEMY_HP:
        DC.B    13,10,'Enemy HP:    ',0

MSG_NEWLINE:
        DC.B    13,10,0

MSG_ATTACK_WARRIOR:
        DC.B    13,10,'--- YOUR ATTACKS ---',13,10
        DC.B    '1. Strike      (25 dmg, 10 energy)',13,10
        DC.B    '2. Slash       (40 dmg, 30 energy)',13,10
        DC.B    '3. Shield Bash (45 dmg, 60 energy)',13,10
        DC.B    'Choose attack (1/2/3): ',0

MSG_ATTACK_MAGE:
        DC.B    13,10,'--- YOUR ATTACKS ---',13,10
        DC.B    '1. Strike   (25 dmg, 10 energy)',13,10
        DC.B    '2. Fireball (40 dmg, 30 energy)',13,10
        DC.B    '3. Tsunami  (45 dmg, 60 energy)',13,10
        DC.B    'Choose attack (1/2/3): ',0

MSG_ATTACK_ASSASSIN:
        DC.B    13,10,'--- YOUR ATTACKS ---',13,10
        DC.B    '1. Strike (25 dmg, 10 energy)',13,10
        DC.B    '2. Stab   (40 dmg, 30 energy)',13,10
        DC.B    '3. Poison (45 dmg, 60 energy)',13,10
        DC.B    'Choose attack (1/2/3): ',0

MSG_NO_ENERGY:
        DC.B    13,10,'Not enough energy for that attack!',13,10
        DC.B    'Choose a different attack.',13,10,0

MSG_YOU_ATTACKED:
        DC.B    13,10,'You attacked for ',0

MSG_DAMAGE:
        DC.B    ' damage!',13,10,0

MSG_CRIT_HIT:
        DC.B    13,10,'*** CRITICAL HIT! ***',13,10
        DC.B    'The enemy lands a devastating blow for ',0

MSG_SLIME_ATTACKS:
        DC.B    'The Slime lunges at you!',13,10,0

MSG_SKEL_ATTACKS:
        DC.B    'The Skeleton swings its bony arm at you!',13,10,0

MSG_KNIGHT_ATTACKS:
        DC.B    'The Corrupted Knight drives its sword toward you!',13,10,0

MSG_ENRAGED_SKEL_ATTACKS:
        DC.B    'The Enraged Skeleton strikes with fury!',13,10,0

MSG_NECRO_ATTACKS:
        DC.B    'The Necromancer channels dark energy at you!',13,10,0

MSG_OPPONENT_DEFEATED:
        DC.B    13,10,'*** OPPONENT DEFEATED! ***',13,10,0

* --- SLIME INTROS ---
MSG_SLIME_APPEAR:
        DC.B    'Something stirs in the dark ahead...',13,10
        DC.B    'A SLIME drops from the ceiling!',13,10
        DC.B    'Slime HP: 60',13,10,13,10,0

MSG_SLIME_APPEAR_SNEAK:
        DC.B    'You hear a faint squelching above you.',13,10
        DC.B    'You press against the wall just in time to see a SLIME overhead.',13,10
        DC.B    'It has not spotted you yet...',13,10,13,10,0

* --- SKELETON INTROS ---
MSG_SKELETON_APPEAR:
        DC.B    'The sound of rattling bones fills the corridor...',13,10
        DC.B    'A SKELETON charges toward you!',13,10
        DC.B    'Skeleton HP: 100',13,10,13,10,0

MSG_SKELETON_APPEAR_SNEAK:
        DC.B    'You spot a SKELETON patrolling the corridor ahead.',13,10
        DC.B    'Its back is turned. You move without a sound.',13,10
        DC.B    'Skeleton HP: 100',13,10,13,10,0

* --- KNIGHT INTROS ---
MSG_KNIGHT_APPEAR:
        DC.B    'Heavy footsteps echo through the stone corridor...',13,10
        DC.B    'A CORRUPTED KNIGHT steps into the torchlight!',13,10
        DC.B    'His armour is cracked, his eyes glow red.',13,10
        DC.B    'Corrupted Knight HP: 120',13,10,13,10,0

MSG_KNIGHT_APPEAR_SNEAK:
        DC.B    'You hear clanking armour around the corner.',13,10
        DC.B    'You peer through the dim light - a CORRUPTED KNIGHT, motionless.',13,10
        DC.B    'You creep closer before it senses you.',13,10
        DC.B    'Corrupted Knight HP: 120',13,10,13,10,0

* --- ENRAGED SKELETON INTRO ---
MSG_ENRAGED_SKEL_APPEAR:
        DC.B    13,10,'A skeleton lurches out of the darkness, eyes burning red!',13,10
        DC.B    'This is no ordinary skeleton.',13,10
        DC.B    'Enraged Skeleton HP: 130',13,10,13,10,0

* --- NECROMANCER INTROS ---
MSG_NECRO_APPEAR:
        DC.B    'Light bleeds through the far end of the dungeon.',13,10
        DC.B    'The EXIT! Freedom is within reach...',13,10
        DC.B    'But a towering cloaked figure blocks the way.',13,10
        DC.B    'THE NECROMANCER turns to face you.',13,10
        DC.B    '"No soul escapes my dungeon."',13,10
        DC.B    'Necromancer HP: 150',13,10,13,10,0

MSG_NECRO_APPEAR_SNEAK:
        DC.B    'Light bleeds through the far end of the dungeon.',13,10
        DC.B    'The EXIT! And there - a cloaked figure, robes sweeping the floor.',13,10
        DC.B    'THE NECROMANCER, back turned, unaware.',13,10
        DC.B    'You steady your breath and close the distance silently.',13,10
        DC.B    'Necromancer HP: 150',13,10,13,10,0

* --- CRACK MESSAGES ---
MSG_AFTER_SKEL:
        DC.B    'You notice a CRACK in the stone wall.',13,10
        DC.B    'A faint golden glow seeps through it...',13,10
        DC.B    '1. Squeeze through the crack',13,10
        DC.B    '2. Press on into the dungeon',13,10
        DC.B    'Enter 1 or 2: ',0

MSG_CRACK_EXPLORE:
        DC.B    13,10,'You squeeze through the crack into darkness...',13,10
        DC.B    'Something stirs on the other side.',13,10,0

MSG_CRACK_SKELETON:
        DC.B    'You squint into the gloom and see it...',13,10
        DC.B    'A skeleton - but bigger. Much bigger.',13,10
        DC.B    'Its bones are thick and its eyes burn a deep red.',13,10,0

MSG_FULL_HEAL:
        DC.B    13,10,'You find a glowing health potion among the dust.',13,10
        DC.B    'You drink it. Your wounds seal shut instantly.',13,10
        DC.B    'HP fully restored to 100!',13,10,13,10,0

MSG_BACK_TO_DUNGEON:
        DC.B    'You crawl back through the crack.',13,10
        DC.B    'The exit must be close now...',13,10,13,10,0

MSG_SKIP_CRACK:
        DC.B    'You ignore the crack and press on.',13,10
        DC.B    'Further down the corridor something catches your eye...',13,10
        DC.B    'A weapon, resting against the wall. Better than what you have.',13,10,0

MSG_SKIP_BONUS:
        DC.B    'You pick it up and feel the difference immediately.',13,10
        DC.B    'All your attacks now deal +5 permanent bonus damage!',13,10,13,10,0

MSG_VICTORY:
        DC.B    13,10,'========================================',13,10
        DC.B    '     THE NECROMANCER HAS FALLEN!        ',13,10
        DC.B    '========================================',13,10
        DC.B    'His staff clatters to the floor.',13,10
        DC.B    'The exit door swings open wide.',13,10
        DC.B    'Cool night air rushes in...',13,10
        DC.B    'You step through into the moonlight, free.',13,10
        DC.B    13,10
        DC.B    '  *** YOU ESCAPED THE DUNGEON! ***',13,10
        DC.B    '  ***     CONGRATULATIONS!     ***',13,10,13,10,0

MSG_YOU_DIED:
        DC.B    13,10,'========================================',13,10
        DC.B    '        YOU HAVE BEEN DEFEATED!         ',13,10
        DC.B    '========================================',13,10
        DC.B    'The dungeon grows silent around you.',13,10,13,10,0

MSG_REPLAY:
        DC.B    '1. Replay',13,10
        DC.B    '2. Quit',13,10
        DC.B    'Enter 1 or 2: ',0

MSG_GOODBYE:
        DC.B    'Thanks for playing. Farewell, adventurer.',13,10,0

MSG_INVALID:
        DC.B    'Invalid choice. Try again: ',0

        END     START           


*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
