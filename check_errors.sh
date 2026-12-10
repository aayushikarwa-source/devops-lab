LOG_FILE=$1

if [ -z "$LOG_FILE" ]; then
    echo "Usage: ./check_errors.sh <filename>"
    exit 1
fi

echo "----- Checking $LOG_FILE -----"
date

if grep -qi "error" "$LOG_FILE"; then
    echo "ALERT: Errors found in $LOG_FILE!"
    grep -i "error" "$LOG_FILE"
else
    echo "SUCCESS: No errors found in $LOG_FILE."
fi
echo "-----starting log check------"
date

if  grep -qi "error" server.log; then
echo "Alert : Error found  in server.log!"
grep -i "error" server.log 
else 
echo "Success: No error Found".
fi

