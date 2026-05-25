#!/bin/bash
# ============================================================
#  Bash File Organizer & Cleaner
#  Author  : [Your Name]
#  Version : 1.0
#  OS      : Linux / macOS
# ============================================================

# ----------- CONFIGURATION -----------
TARGET_DIR="${HOME}/Downloads"   # Default target directory
LOG_FILE="file_organizer.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# ----------- COLORS -------------------
RED='\033[0;31m';  GREEN='\033[0;32m'; YELLOW='\033[1;33m'
BLUE='\033[0;34m'; CYAN='\033[0;36m';  BOLD='\033[1m'; NC='\033[0m'

# ----------- LOGGING ------------------
log_action() {
    echo "[$DATE] $1" >> "$LOG_FILE"
}

print_header() {
    clear
    echo -e "${BOLD}${BLUE}"
    echo "╔══════════════════════════════════════════╗"
    echo "║      BASH FILE ORGANIZER & CLEANER       ║"
    echo "╚══════════════════════════════════════════╝${NC}"
    echo ""
}

print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
print_error()   { echo -e "${RED}[ERROR]${NC} $1"; }
print_info()    { echo -e "${CYAN}[INFO]${NC} $1"; }
print_warn()    { echo -e "${YELLOW}[WARN]${NC} $1"; }

# ----------- MODULE 1: FILE ORGANIZER -
organize_files() {
    local dir="${1:-$TARGET_DIR}"
    if [[ ! -d "$dir" ]]; then
        print_error "Directory not found: $dir"
        return 1
    fi

    declare -A ext_map=(
        ["jpg"]="Images"   ["jpeg"]="Images"  ["png"]="Images"
        ["gif"]="Images"   ["bmp"]="Images"   ["svg"]="Images"
        ["webp"]="Images"
        ["mp4"]="Videos"   ["mkv"]="Videos"   ["avi"]="Videos"
        ["mov"]="Videos"   ["wmv"]="Videos"   ["flv"]="Videos"
        ["mp3"]="Music"    ["wav"]="Music"    ["flac"]="Music"
        ["aac"]="Music"    ["ogg"]="Music"
        ["pdf"]="Documents" ["docx"]="Documents" ["doc"]="Documents"
        ["xlsx"]="Documents" ["xls"]="Documents" ["pptx"]="Documents"
        ["txt"]="Documents" ["csv"]="Documents" ["odt"]="Documents"
        ["zip"]="Archives"  ["tar"]="Archives"  ["gz"]="Archives"
        ["rar"]="Archives"  ["7z"]="Archives"   ["bz2"]="Archives"
        ["sh"]="Scripts"   ["py"]="Scripts"    ["js"]="Scripts"
        ["html"]="Scripts"  ["css"]="Scripts"   ["java"]="Scripts"
        ["c"]="Scripts"    ["cpp"]="Scripts"
    )

    local moved=0
    for file in "$dir"/*; do
        [[ -f "$file" ]] || continue
        local ext="${file##*.}"
        ext="${ext,,}"   # lowercase
        local folder="${ext_map[$ext]:-Others}"
        mkdir -p "$dir/$folder"
        mv "$file" "$dir/$folder/"
        log_action "MOVED: $(basename $file) -> $folder"
        ((moved++))
    done

    print_success "Organized $moved file(s) in: $dir"
}

# ----------- MODULE 2: JUNK CLEANER ---
clean_junk_files() {
    local dir="${1:-$TARGET_DIR}"
    local count=0
    local junk_patterns=("*.tmp" "*.log" "*.bak" "*.swp" "*.DS_Store"
                         "Thumbs.db" "*.~lock*" "*.crdownload" "*.part")

    print_info "Scanning for junk files in: $dir"
    for pattern in "${junk_patterns[@]}"; do
        while IFS= read -r -d '' file; do
            rm -f "$file"
            log_action "DELETED JUNK: $file"
            ((count++))
        done < <(find "$dir" -name "$pattern" -print0 2>/dev/null)
    done

    print_success "Removed $count junk file(s)."
}

# ------ MODULE 3: EMPTY DIR REMOVAL ---
remove_empty_dirs() {
    local dir="${1:-$TARGET_DIR}"
    local count=0

    while IFS= read -r -d '' empty_dir; do
        rmdir "$empty_dir"
        log_action "REMOVED EMPTY DIR: $empty_dir"
        ((count++))
    done < <(find "$dir" -mindepth 1 -type d -empty -print0 2>/dev/null)

    print_success "Removed $count empty director(ies)."
}

# ----------- MODULE 4: LOG VIEWER -----
view_logs() {
    if [[ -f "$LOG_FILE" ]]; then
        echo -e "${BOLD}${CYAN}=== Recent Log Entries ===${NC}"
        tail -30 "$LOG_FILE"
    else
        print_warn "No log file found."
    fi
}

clear_logs() {
    > "$LOG_FILE"
    print_success "Log file cleared."
}

# ----------- MODULE 5: MENU -----------
show_menu() {
    print_header
    echo -e "  ${BOLD}Current Target:${NC} ${CYAN}$TARGET_DIR${NC}"
    echo ""
    echo -e "  ${BOLD}1.${NC} Organize Files by Type"
    echo -e "  ${BOLD}2.${NC} Clean Junk/Temporary Files"
    echo -e "  ${BOLD}3.${NC} Remove Empty Directories"
    echo -e "  ${BOLD}4.${NC} Run All (Organize + Clean + Remove)"
    echo -e "  ${BOLD}5.${NC} Change Target Directory"
    echo -e "  ${BOLD}6.${NC} View Logs"
    echo -e "  ${BOLD}7.${NC} Clear Logs"
    echo -e "  ${BOLD}8.${NC} Exit"
    echo ""
    echo -ne "  Enter choice [1-8]: "
}

change_directory() {
    echo -ne "  Enter new target directory path: "
    read -r new_dir
    if [[ -d "$new_dir" ]]; then
        TARGET_DIR="$new_dir"
        print_success "Target directory changed to: $TARGET_DIR"
    else
        print_error "Invalid directory. Keeping: $TARGET_DIR"
    fi
}

# ----------- MAIN LOOP ----------------
main() {
    log_action "=== Session Started ==="
    while true; do
        show_menu
        read -r choice
        echo ""
        case "$choice" in
            1) organize_files "$TARGET_DIR" ;;
            2) clean_junk_files "$TARGET_DIR" ;;
            3) remove_empty_dirs "$TARGET_DIR" ;;
            4)
                organize_files "$TARGET_DIR"
                clean_junk_files "$TARGET_DIR"
                remove_empty_dirs "$TARGET_DIR"
                ;;
            5) change_directory ;;
            6) view_logs ;;
            7) clear_logs ;;
            8)
                log_action "=== Session Ended ==="
                print_info "Goodbye!"
                exit 0
                ;;
            *)
                print_error "Invalid option. Please choose 1-8."
                ;;
        esac
        echo ""
        echo -ne "  Press ENTER to return to menu..."
        read -r
    done
}

main "$@"
