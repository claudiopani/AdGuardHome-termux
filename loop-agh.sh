#!/data/data/com.termux/files/usr/bin/bash

################################################################################
# 1. VERIFICA AMBIENTE TERMUX
################################################################################
if [ ! -d /data/data/com.termux/files ]; then
  echo "❌ Questo script può essere eseguito solo su Termux"
  exit 1
fi

################################################################################
# 2. GESTIONE ENERGETICA (WAKE-LOCK)
################################################################################
echo "🔒 Attivazione wake-lock per prevenire lo sleep..."
termux-wake-lock

################################################################################
# 2.5 GESTIONE USCITA PULITA (TRAP)
################################################################################
# Se premi Ctrl+C (SIGINT) o killi il processo (SIGTERM), sblocca il wake-lock ed esce dal loop
trap "echo -e '\n🛑 Arresto forzato rilevato. Rilascio il wake-lock ed esco...'; termux-wake-unlock; exit 0" SIGINT SIGTERM

################################################################################
# 3. VERIFICA DIPENDENZE (tsu/sudo)
################################################################################
if ! command -v sudo &> /dev/null; then
    echo "❌ Comando 'sudo' non trovato. Devi prima eseguire: pkg install tsu"
    termux-wake-unlock
    exit 1
fi

################################################################################
# 4. AVVIO DI ADGUARD HOME IN LOOP
################################################################################
echo "📂 Spostamento nella cartella di AdGuard Home..."

while true; do
    echo "🚀 Avvio AdGuard Home..."
    
    sudo SSL_CERT_FILE=/data/data/com.termux/files/usr/etc/tls/cert.pem ./AdGuardHome
    
    echo "⚠️ AdGuard Home si è chiuso. Riavvio tra 5 secondi..."
    sleep 5
done