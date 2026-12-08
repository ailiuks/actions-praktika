#!/usr/bin/env bash

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}--------------------------------------------------${NC}"
echo -e "${CYAN}📊 DABARTINĖ GIT BŪSENA${NC}"
echo -e "${CYAN}--------------------------------------------------${NC}"
git status
echo -e "${CYAN}--------------------------------------------------${NC}"

read -p "$(echo -e ${YELLOW}❓ Ar norite tęsti ir išsiųsti pakeitimus? [y/N]: ${NC})" -n 1 -r atsakymas
echo ""

if [[ "$atsakymas" =~ ^[Yy]$ ]]; then
        echo -e "\n${BLUE}📝 Įveskite commit žinutę:${NC}"
        read -p "> " commit_zinute

        if [ -z "$commit_zinute" ]; then
                echo -e "\n${RED}❌ Klaida: Commit žinutė negali būti tuščia! Nutraukiama.${NC}"
                exit 1
        fi

        echo -e "\n${YELLOW}⏳ Pridedami failai (git add .)...${NC}"
        git add .
        
        echo -e "${YELLOW}⏳ Išsaugomi pakeitimai (git commit)...${NC}"
        git commit -m "$commit_zinute"
        
        echo -e "${YELLOW}⏳ Siunčiama į GitHub (git push)...${NC}"
        git push

        echo -e "\n${GREEN}✅ Darbas baigtas! Pakeitimai sėkmingai išsiųsti į GitHub.${NC}"
        
else    
        echo -e "\n${RED}🛑 Skriptas atšauktas. Jokie pakeitimai nebuvo išsiųsti.${NC}"
        exit 1
fi
