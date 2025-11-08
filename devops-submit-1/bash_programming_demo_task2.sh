#!/bin/bash
# Filename: bash_programming_demo_task2.sh
# ============================================
# HELPER FUNCTION
# ============================================
log() {
  echo -e "\n[LOG] $1"
}

# ============================================
# ARRAY DEMO
# ============================================
languages=("REACTJS" "HTML" "CSS" "JQUERY")
SORTED=($(printf "%s\n" "${languages[@]}" | sort))

log "Looping through SORTED language array (index + value):"
for i in "${!SORTED[@]}"; do
  echo "[$i] ${SORTED[$i]}"
done

log "Looping through SORTED language array to display the index of the last value and the last value itself:"
last_index=$((${#SORTED[@]} - 1))
echo "[$last_index] ${SORTED[$last_index]}"

read -p "Enter a new language/tool for frontend development: " new_lang
SORTED+=("$new_lang")

log "After adding new language/tool:"
for i in "${!SORTED[@]}"; do
  echo "[$i] ${SORTED[$i]}"
done

echo -e "\nSETUP SUCCESSFULLY COMPLETED!!"
