# AdGuardHome-termux
AdGuardHome su Termux per dispositivi Android — installazione, configurazione e avvio.

## 🛡️ Licenza

Questo progetto è distribuito sotto la licenza **GNU Affero General Public License versione 3 (AGPLv3)**.  
Puoi consultare il testo completo nel file [`LICENSE`](./LICENSE).

---

## ⚙️ Prerequisiti Fondamentali

A differenza di un normale ambiente Linux, Termux su Android richiede pacchetti specifici per gestire i privilegi di rete e i certificati crittografici necessari ai protocolli DNS moderni.

```bash
# Aggiorna il sistema
pkg update && pkg upgrade -y

# Installa il gestore dei permessi root e i certificati aggiornati
pkg install tsu ca-certificates -y
```

---

## ▶️ Installazione
Scarica la versione corretta per l'architettura del tuo dispositivo (in questo esempio, visto l'ambiente di test sotto, armv7):

```bash
wget https://static.adguard.com/adguardhome/release/AdGuardHome_linux_armv7.tar.gz
tar xvf AdGuardHome_linux_armv7.tar.gz
```

---

## 🚀 Avvio Corretto
Attenzione: Eseguire semplicemente ./AdGuardHome tramite root standard impedirà al binario Go di validare i certificati SSL. Il server rifiuterà le connessioni DoH (es. verso Cloudflare o Quad9) e bloccherà l'aggiornamento delle liste di filtraggio con errore x509: certificate signed by unknown authority.
Per ovviare al problema, è necessario iniettare il percorso corretto dei certificati dello user-space di Termux usando sudo.

```bash
# Entra nell'ambiente corretto
tsu

# Entra nella cartella
cd AdGuardHome

# Esegui AdGuard Home
sudo SSL_CERT_FILE=/data/data/com.termux/files/usr/etc/tls/cert.pem ./AdGuardHome
```

---

## 🔄 Automazione

Per mantenere AdGuard Home sempre attivo e forzare un riavvio automatico in caso di crash, scarica lo script di loop e avvialo localmente.

Esegui questi comandi (da fare solo la prima volta):
```bash
# Entra nell'ambiente corretto
tsu

# Entra nella cartella
cd AdGuardHome

# Scarica e rendi eseguibile lo script
wget https://raw.githubusercontent.com/claudiopani/adguardhome-termux/main/loop-agh.sh && chmod +x loop-agh.sh

# Esegui lo script
./loop-agh.sh
```

---

### 📱 Ambiente di test

* **Dispositivo**: Samsung SM-A310F (Android 7)
* **Kernel**: Custom per sblocco octa-core
* **Terminale**: Termux

---


### ⚠️ Limitazioni e Avvertenze Hardware

Si consiglia di esaminare attentamente il contenuto degli script prima dell’esecuzione, per garantire la sicurezza del proprio sistema.

Per ulteriori dettagli, aggiornamenti o supporto, visita la [pagina del progetto su GitHub](https://github.com/claudiopani/adguardhome-termux).

Mantenere uno smartphone costantemente alimentato e sotto carico di rete ininterrotto per fare da server DNS degrada rapidamente la batteria al litio. Esiste un rischio concreto di rigonfiamento della batteria (Spicy Pillow). Si raccomanda di utilizzare questo setup per test, ambienti di recupero o reti non critiche.

---