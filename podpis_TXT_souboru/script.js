// script.js - Verze s HASH (SHA-256)

let currentFileName = '';
let currentContent = '';

// === NAČTENÍ SOUBORU ===
document.addEventListener('DOMContentLoaded', function() {
    const fileInput = document.getElementById('fileInput');

    fileInput.addEventListener('change', function(e) {
        const file = e.target.files[0];
        if (!file) return;

        currentFileName = file.name;

        const reader = new FileReader();

        reader.onload = function(event) {
            currentContent = event.target.result;
            document.getElementById('content').value = currentContent;
            
            // Vyčistit výstup
            document.getElementById('signedOutput').textContent = '';
            document.getElementById('success').style.display = 'none';
        };

        reader.readAsText(file, 'UTF-8');
    });
});

// === Pomocná funkce pro SHA-256 ===
async function calculateSHA256(text) {
    const encoder = new TextEncoder();
    const data = encoder.encode(text);
    const hashBuffer = await crypto.subtle.digest('SHA-256', data);
    
    // Převést na hex string
    const hashArray = Array.from(new Uint8Array(hashBuffer));
    return hashArray.map(b => b.toString(16).padStart(2, '0')).join('');
}

// === PODEPSÁNÍ DOKUMENTU ===
async function signDocument() {
    const signedOutput = document.getElementById('signedOutput');
    const successMsg = document.getElementById('success');

    if (!currentContent) {
        alert('Nejprve vyberte TXT soubor!');
        return;
    }

    const select = document.getElementById('keySelect');
    const selectedKey = select.value;
    const selectedName = select.options[select.selectedIndex].text;

    // Výpočet HASH
    const hash = await calculateSHA256(currentContent);

    const now = new Date().toLocaleString('cs-CZ');

    const signature = `\n\n---SIGNATURE---
KEY: ${selectedKey}
NAME: ${selectedName}
HASH: ${hash}
DATUM: ${now}
`;

    const signedDocument = currentContent + signature;

    // Zobrazení výsledku
    signedOutput.textContent = signedDocument;
    successMsg.style.display = 'block';

    // Nabídka stažení
    setTimeout(() => {
        if (confirm('✅ Dokument byl úspěšně podepsán!\n\nChcete ho stáhnout?')) {
            downloadSignedFile(signedDocument);
        }
    }, 700);
}

// === STAŽENÍ SOUBORU ===
function downloadSignedFile(content) {
    const blob = new Blob([content], { type: 'text/plain;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = currentFileName.replace('.txt', '_signed.txt');
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    URL.revokeObjectURL(url);
}