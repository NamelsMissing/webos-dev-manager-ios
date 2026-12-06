# webOS Dev Manager für iOS

Dieser Port basiert auf [webosbrew/dev-manager-desktop](https://github.com/webosbrew/dev-manager-desktop). Lizenz und Commit-Historie sind übernommen. Die Datei ios-upstream.txt enthält die genaue Revision. Das Paket verwendet die Oberfläche und das SSH-Backend des Originals.

## AppHub und KravaSigner

In AppHub über **+** diese GitHub-URL einfügen und Releases als Quelle wählen:

https://github.com/NamelsMissing/webos-dev-manager-ios

AppHub liest Besitzer und Repository aus der URL, findet IPA-Dateien in den GitHub Releases und identifiziert einzelne Builds über die Asset-ID. Nach der ersten Veröffentlichung in AppHub **Verbindung testen** wählen. Über **IPA in Dateien speichern** in einen Ordner auf dem iPhone exportieren. In KravaSigner die Datei importieren, mit einem zum Gerät passenden Zertifikat und Profil signieren und installieren.

## Build und Updates

Der Workflow Build iOS baut das Tauri-Projekt mit GitHubs macOS-Runner für das Geräte-SDK. workflow_dispatch startet den Build manuell. force erstellt für dieselbe Revision einen neuen Release-Tag. Die Release-Beschreibung enthält Revisionen, Mindestversion, Dateigröße, Prüfsumme und den von codesign gemeldeten Status.

Für ein Upstream-Update in einem sauberen vollständigen Checkout mit origin auf diesen Port und angemeldetem GitHub CLI auf main `bash scripts/update-ios-upstream.sh` ausführen. Bei einem Mergekonflikt hält Git vor dem Push an.

## Gerätetest

Am iPhone die lokale Netzwerkberechtigung erlauben und den Fernseher mit seiner aktuellen IP oder seinem Hostnamen hinzufügen. Verbindung, Terminaleingabe, Dateiimport und -export, IPK-Installation, Screenshots und Session-Verlängerung benötigen einen separaten Praxistest. Ein erfolgreicher Gerätebuild bestätigt diese Funktionen allein noch nicht.
