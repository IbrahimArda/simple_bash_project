# Log takibi ve log taki istekleri ip leri http durum kodlarını çıkarma log ile.


RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
RESET="\e[0m"

LOG_FILE="$HOME/access.log"
OUTPUT_LOG="$HOME/log_analyzer.log"


log_error(){
     
	echo -e "${RED}[ERROR]${RESET} $1 " | tee -a "$OUTPUT_LOG";}

log_success(){
	echo -e "${GREEN}[SUCCESS]${RESET} $1 " | tee -a "$OUTPUT_LOG"; }

log_warning(){
	echo -e "${YELLOW}[WARNING]${RESET} $1 " | tee -a "$OUTPUT_LOG"; }

log_info(){
	echo -e "${BLUE}[INFO]${RESET} $1 " | tee -a "$OUTPUT_LOG"; }


   if [ ! -f "$LOG_FILE" ]; then
	   log_error "Log dosyası bulunamadı...."
	   exit 1
   fi

TOTAL_REQUEST=$(wc -l < "$LOG_FILE")
 log_info "Yapılan toplam istek: $TOTAL_REQUEST"

 TOP_IP=$(awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n -1)
  log_info "En çok istek yapan ip: $TOP_IP"
 
 awk '{print $9}' "$LOG_FILE" | sort | uniq -c | sort -nr | while read count code; do
        if [ "$code" -ge 400 ]; then
		log_warning "$code -> $count"
	else
		log_success "$code -> $count"
	fi
done

log_info "Log analizi tamamlandı"

