// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'HandwritingAnalysis';

  @override
  String get languageTooltip => 'Lingua';

  @override
  String get languageSystemDefault => 'Predefinita di sistema';

  @override
  String get privacyTooltip => 'Privacy e disclaimer';

  @override
  String get loadingPrivacySettings => 'Caricamento impostazioni privacy...';

  @override
  String get tickConsentBeforeContinuing => 'Seleziona il consenso prima di continuare.';

  @override
  String get consentSavedCameraEnabled => 'Consenso salvato. Acquisizione fotocamera abilitata.';

  @override
  String get analyzingPreparingResultPopup => 'Analisi della scrittura e preparazione del popup risultato...';

  @override
  String get headerSubtitle => 'Analisi con fotocamera live. Risultato moderno in popup con indicatori semaforici chiari.';

  @override
  String get captureLivePhoto => 'Scatta Foto Live';

  @override
  String get trustLiveCameraOnly => 'Solo fotocamera live';

  @override
  String get trustNoGalleryOrFile => 'Nessuna galleria o file';

  @override
  String get trustTemporaryCleanup => 'Pulizia foto temporanee';

  @override
  String get consentRequiredTitle => 'Consenso privacy e disclaimer richiesto';

  @override
  String get consentRequiredBody => 'Leggi privacy/disclaimer prima della prima analisi. L\'app è divulgativa e non diagnostica.';

  @override
  String get consentCheckbox => 'Ho letto e accetto la policy.';

  @override
  String get readPolicy => 'Leggi policy';

  @override
  String get acceptAndContinue => 'Accetta e continua';

  @override
  String get noCaptureYet => 'Nessuna acquisizione. Usa la fotocamera live.';

  @override
  String get resultPopupReadyTitle => 'Il tuo risultato è pronto';

  @override
  String get resultPopupBody => 'Apri il risultato per riepilogo, tutte le metriche e condivisione.';

  @override
  String get openResultPopup => 'Apri risultato';

  @override
  String get share => 'Condividi';

  @override
  String get openingSecureCheckout => 'Apertura checkout sicuro...';

  @override
  String get purchaseFailed => 'Pagamento non completato.';

  @override
  String get purchaseCanceled => 'Pagamento annullato.';

  @override
  String get privacyAccepted => 'Privacy e disclaimer accettati.';

  @override
  String get consentWithdrawn => 'Consenso revocato. Acquisizione disabilitata.';

  @override
  String get shareMyResult => 'Il mio risultato HandwritingAnalysis:';

  @override
  String shareConfidenceLine(Object label, Object percent) {
    return 'Affidabilità: $label ($percent%)';
  }

  @override
  String get shareDetailedMetricsHeader => 'Metriche dettagliate:';

  @override
  String get shareTryApp => 'Prova HandwritingAnalysis.';

  @override
  String get graphometryResult => 'Risultato HandwritingAnalysis';

  @override
  String reliabilityLine(Object label, Object percent) {
    return 'Affidabilità: $label ($percent%)';
  }

  @override
  String get confidenceHigh => 'Alta';

  @override
  String get confidenceMedium => 'Media';

  @override
  String get confidenceLow => 'Bassa';

  @override
  String photoQualityShortLine(Object percent) {
    return 'Qualità foto: $percent%';
  }

  @override
  String get overallSummaryGreen => 'Campione regolare: equilibrio grafico discreto e carico non elevato.';

  @override
  String get overallSummaryOrange => 'Campione variabile: stress e tensione da leggere con cautela.';

  @override
  String get overallSummaryRed => 'Campione piu carico: possibili marker di fatica e tensione.';

  @override
  String get overallDescriptionGreen => 'Profilo verde: il campione appare piu stabile del resto della scala, con ritmo grafico abbastanza continuo, attivazione contenuta e una regolazione visiva complessivamente ordinata.';

  @override
  String get overallDescriptionOrange => 'Profilo arancione: il campione mostra maggiore variabilita, possibile sensibilita alla pressione situazionale e oscillazioni del ritmo grafico da contestualizzare con altre osservazioni.';

  @override
  String get overallDescriptionRed => 'Profilo rosso: il campione mostra carico grafico elevato o discontinuita marcate. Questi marker possono accompagnare tensione, affaticamento o instabilita del gesto, ma non equivalgono a una diagnosi.';

  @override
  String quickSummaryCompact(Object state, Object baseline, Object slant) {
    return '$state Andamento baseline: $baseline. Stile relazionale: $slant.';
  }

  @override
  String get quickBaselineUp => 'in crescita';

  @override
  String get quickBaselineDown => 'in calo';

  @override
  String get quickBaselineStable => 'stabile';

  @override
  String get quickSlantRight => 'più aperto';

  @override
  String get quickSlantLeft => 'più riservato';

  @override
  String get quickSlantNeutral => 'equilibrato';

  @override
  String detailedSpacingNarrative(Object value, Object tendency) {
    return 'Il rapporto di spaziatura $value suggerisce $tendency.';
  }

  @override
  String get detailedSpacingAutonomy => 'una maggiore tendenza all\'autonomia';

  @override
  String get detailedSpacingCloseness => 'una maggiore tendenza alla vicinanza relazionale';

  @override
  String detailedSizeNarrative(Object value, Object tendency) {
    return 'La varianza dimensionale $value suggerisce $tendency.';
  }

  @override
  String get detailedSizeFluctuating => 'una continuità attentiva fluttuante';

  @override
  String get detailedSizeStable => 'un ritmo attentivo stabile';

  @override
  String detailedPenLiftNarrative(Object value, Object tendency) {
    return 'La frequenza dei sollevamenti penna $value suggerisce $tendency.';
  }

  @override
  String get detailedPenLiftSegmented => 'una sequenza cognitiva piu segmentata';

  @override
  String get detailedPenLiftFluid => 'una continuita cognitiva piu fluida';

  @override
  String psychologicalSnapshot(Object baseline, Object slant, Object pressure, Object spacing, Object rhythm) {
    return 'Lettura psicologica prudente: baseline $baseline, inclinazione $slant, pressione $pressure, spaziatura compatibile con $spacing, ritmo grafico vicino a $rhythm.';
  }

  @override
  String get psychPressureHigh => 'attivazione interna elevata';

  @override
  String get psychPressureBalanced => 'modulazione tonica abbastanza equilibrata';

  @override
  String get psychPressureLow => 'attivazione contenuta o tratto leggero';

  @override
  String get confidenceAdviceHigh => 'Affidabilita buona per una lettura esplorativa, ma l\'immagine resta solo un indizio visivo.';

  @override
  String get confidenceAdviceMedium => 'Affidabilita intermedia: usa il risultato come spunto e non come conclusione.';

  @override
  String get confidenceAdviceLow => 'Affidabilita bassa: prima di interpretare, rifai la foto e confronta piu campioni.';

  @override
  String get wellbeingSuggestionTitle => 'Suggerimento benessere';

  @override
  String get wellbeingSuggestionGreen => 'Se il campione ti sembra coerente, mantieni routine semplici che proteggono equilibrio: sonno regolare, pause e scrittura lenta senza fretta.';

  @override
  String get wellbeingSuggestionOrange => 'Se noti tensione ricorrente, prova pause brevi, respiro lento, riduzione della fretta e qualche riga di journaling per scaricare il carico.';

  @override
  String get wellbeingSuggestionRed => 'Se questi segnali si ripetono su piu campioni o insieme a disagio reale, riduci il carico, cura sonno e pause, e considera un confronto con un professionista qualificato.';

  @override
  String get detailedInterpretationNote => 'Nota interpretativa: i marker grafomotori possono descrivere qualita del gesto, ma la grafologia di personalita non ha validazione robusta; questa lettura resta esplorativa e non diagnostica.';

  @override
  String get psychCuesTitle => 'Voci psicologiche esplorative';

  @override
  String get psychCuesBody => 'Sono etichette orientative derivate da pressione, regolarita e ritmo del gesto. Rendono il profilo piu psicologico, ma non definiscono in modo definitivo la persona.';

  @override
  String get psychCueSerenity => 'Serenità';

  @override
  String get psychCueSerenityDetail => 'Il gesto appare ben regolato, con carico contenuto e continuita sufficientemente ordinata.';

  @override
  String get psychCueActivation => 'Attivazione';

  @override
  String get psychCueActivationDetail => 'Si nota energia presente ma non estrema; il campione va letto alla luce del contesto e del momento.';

  @override
  String get psychCueStress => 'Stress';

  @override
  String get psychCueStressDetail => 'Pressione o frammentazione elevate possono accompagnare tensione e sovraccarico situazionale.';

  @override
  String get psychCueStability => 'Stabilità';

  @override
  String get psychCueStabilityDetail => 'Linea e proporzioni abbastanza coerenti suggeriscono un assetto del gesto piu stabile.';

  @override
  String get psychCueSensitivity => 'Sensibilità';

  @override
  String get psychCueSensitivityDetail => 'Piccole oscillazioni del gesto possono riflettere reattivita al contesto o variabilita del momento.';

  @override
  String get psychCueDiscontinuity => 'Discontinuità';

  @override
  String get psychCueDiscontinuityDetail => 'Scarti marcati del gesto possono indicare un andamento poco regolare del campione.';

  @override
  String get psychCueFluidity => 'Fluidità';

  @override
  String get psychCueFluidityDetail => 'La sequenza scrittoria appare abbastanza continua e poco spezzata.';

  @override
  String get psychCueVariability => 'Variabilità';

  @override
  String get psychCueVariabilityDetail => 'Il ritmo alterna tratti piu continui e altri piu controllati o segmentati.';

  @override
  String get psychCueFragmentation => 'Frammentazione';

  @override
  String get psychCueFragmentationDetail => 'Il ritmo appare piu interrotto o spezzato, con minore continuita motoria.';

  @override
  String get metricBaselineName => 'Angolo baseline';

  @override
  String get metricBaselineExplanation => 'Traccia stabilità della linea e deriva direzionale nel campione di scrittura.';

  @override
  String get metricBaselineRule => 'Regola segnale: Verde <= 4.0°, Arancione <= 8.1°, Rosso > 8.1°.';

  @override
  String get metricSlantName => 'Angolo inclinazione';

  @override
  String get metricSlantExplanation => 'Rileva apertura emotiva rispetto a uno stile comunicativo più difensivo.';

  @override
  String get metricSlantRule => 'Regola segnale: Verde <= 11.3°, Arancione <= 18.0°, Rosso > 18.0°.';

  @override
  String get metricPressureName => 'Indice pressione';

  @override
  String get metricPressureExplanation => 'Stima la forza espressiva da densità e scurezza del tratto.';

  @override
  String get metricPressureRule => 'Regola segnale: Verde 0.38-0.68, Arancione 0.28-0.78, Rosso fuori range.';

  @override
  String get metricSpacingName => 'Rapporto spaziatura';

  @override
  String get metricSpacingExplanation => 'Misura l\'equilibrio medio degli spazi tra i gruppi di tratto.';

  @override
  String get metricSpacingRule => 'Regola segnale: Verde 0.89-1.48, Arancione 0.66-1.82, Rosso fuori range.';

  @override
  String get metricSizeVarianceName => 'Varianza dimensione';

  @override
  String get metricSizeVarianceExplanation => 'Riflette la coerenza di altezza delle lettere e del ritmo visivo.';

  @override
  String get metricSizeVarianceRule => 'Regola segnale: Verde <= 0.38, Arancione <= 0.59, Rosso > 0.59.';

  @override
  String get metricPenLiftsName => 'Sollevamenti penna';

  @override
  String get metricPenLiftsExplanation => 'Approssima quanto la sequenza motoria appaia segmentata o continua.';

  @override
  String get metricPenLiftsRule => 'Regola segnale: Verde <= 0.41, Arancione <= 0.63, Rosso > 0.63.';

  @override
  String get qualityGateTitle => 'Controllo qualità acquisizione';

  @override
  String get qualityGateBody => 'Alcune condizioni di acquisizione riducono l\'affidabilità. Migliora la foto prima di fidarti dei dettagli.';

  @override
  String qualityGateScoreLine(Object percent) {
    return 'Qualità acquisizione: $percent%';
  }

  @override
  String get qualityHintCoverageLow => 'Area di scrittura troppo piccola nell\'inquadratura.';

  @override
  String get qualityHintContrastLow => 'Contrasto basso: aumenta la luce ed evita ombre.';

  @override
  String get qualityHintSharpnessLow => 'Immagine poco nitida: tieni ferma la camera e rifocalizza.';

  @override
  String get qualityHintGeneric => 'Uno o più fattori qualitativi sono sotto il livello ottimale.';

  @override
  String get qualityRetakeHint => 'Suggerimento: rifai la foto più vicina, con luce uniforme e senza riflessi.';

  @override
  String get scienceRefsTitle => 'Riferimenti scientifici';

  @override
  String get scienceRefsDisclaimer => 'Fonti primarie su tre piani: limiti della grafologia di personalita, marker grafomotori in ambito motorio-cognitivo e possibili benefici modesti della scrittura espressiva. Non validano diagnosi o profili psicologici individuali dal singolo campione.';

  @override
  String get openSource => 'Apri fonte';

  @override
  String get errorUnsupportedImageFormat => 'Formato immagine non supportato.';

  @override
  String get errorImageTooSmall => 'Immagine troppo piccola. Scatta una foto più vicina e nitida.';

  @override
  String get errorNotEnoughHandwriting => 'Scrittura insufficiente rilevata. Riprova con un\'inquadratura migliore.';

  @override
  String get errorHandwritingRequired => 'Fotografa un testo scritto a mano! Riprova.';

  @override
  String get tabShare => 'Condividi';

  @override
  String get legendTitle => 'Legenda psicologica semaforica';

  @override
  String get legendBody => 'Verde: pattern piu regolare e meno carico.\nArancione: variabilita e tensione da contestualizzare.\nRosso: maggiore discontinuita o carico grafico; non e diagnosi.';

  @override
  String get sharePanelText => 'Condividi su WhatsApp, Telegram, TikTok, Instagram, Facebook o share di sistema.';

  @override
  String get openPrivacyDisclaimer => 'Apri privacy e disclaimer';

  @override
  String get policyTitle => 'Privacy e Disclaimer';

  @override
  String get policyBody => 'Aggiornato: 22 dicembre 2026\n\n1) Finalità e base giuridica\nUso esclusivamente divulgativo. Il trattamento si basa su consenso esplicito (GDPR Art. 6(1)(a) e, se applicabile, Art. 9(2)(a)).\n\n2) Minimizzazione dei dati\nSolo fotocamera live. Nessun accesso a galleria/file. L’analisi avviene sul dispositivo e le foto temporanee sono eliminate in best-effort. Applicati i principi di minimizzazione e limitazione della finalità (GDPR Art. 5 e Art. 25).\n\n3) Limiti di profilazione\nNon usare l’app per assunzioni, credito, assicurazioni, ambito legale o decisioni ad alto impatto. Nessuna decisione deve basarsi solo su questo output automatizzato (GDPR Art. 22).\n\n4) Terze parti e pagamenti\nL’app non mostra pubblicità e non usa identificativi pubblicitari. I contributi volontari sono gestiti da Google Play Billing: Google può trattare identificativi di dispositivo e transazione secondo la propria privacy policy. Un contributo non sblocca alcuna funzione.\n\n5) Trasparenza\nGli utenti sono informati che interagiscono con contenuti generati da AI (principio di trasparenza AI Act Art. 50).\n\n6) Confini d’uso vietato\nL’app non deve essere usata per pratiche manipolative o simili al social scoring dannoso (AI Act Art. 5 pratiche vietate).\n\n7) Diritti utente\nL’utente può revocare il consenso in qualsiasi momento da questo pannello. Informative e diritti devono essere riportati anche nella privacy policy pubblica (GDPR Art. 13 e Artt. 15-17).\n\n8) Disclaimer medico\nNon viene fornita diagnosi medica o clinica. Un risultato rosso indica marcatori di rischio potenziale, non un disturbo confermato.';

  @override
  String get withdrawConsent => 'Revoca consenso';

  @override
  String get keepDisabled => 'Lascia disabilitato';

  @override
  String get accept => 'Accetta';

  @override
  String get signalBalance => 'Equilibrio';

  @override
  String get signalVulnerability => 'Vulnerabilità';

  @override
  String get signalPotentialPathology => 'Carico elevato';

  @override
  String get overallGreenTitle => 'PROFILO VERDE - Campione piu regolare';

  @override
  String get overallOrangeTitle => 'PROFILO ARANCIONE - Variabilita e tensione';

  @override
  String get overallRedTitle => 'PROFILO ROSSO - Carico o discontinuita';

  @override
  String get whatsappLabel => 'WhatsApp';

  @override
  String get telegramLabel => 'Telegram';

  @override
  String get tiktokLabel => 'TikTok';

  @override
  String get instagramLabel => 'Instagram';

  @override
  String get facebookLabel => 'Facebook';

  @override
  String get moreLabel => 'Altro';

  @override
  String homeIntro(Object price) {
    return 'Gratis e senza pubblicità: il report completo è per tutti. Ogni 3 analisi puoi lasciare un contributo volontario di $price per sostenere lo sviluppo.';
  }

  @override
  String get trustNoAds => 'Nessuna pubblicità';

  @override
  String get supportTooltip => 'Sostieni l’app';

  @override
  String get contributionTitle => 'Sostieni HandwritingAnalysis';

  @override
  String contributionBody(Object price) {
    return 'L’app è gratuita, senza pubblicità e tutta sbloccata. Se ti è utile, puoi lasciare un contributo volontario di $price. È facoltativo e non sblocca nulla in più.';
  }

  @override
  String contributionButton(Object price) {
    return 'Contribuisci $price';
  }

  @override
  String get contributionNotNow => 'Non ora';

  @override
  String get contributionThanks => 'Grazie per il tuo sostegno!';

  @override
  String get contributionUnavailable => 'I contributi non sono disponibili in questo momento. Riprova più tardi.';

  @override
  String get contributionPending => 'Pagamento in attesa: Google Play lo confermerà a breve.';

  @override
  String get tabSummary => 'Riepilogo';

  @override
  String get tabDetails => 'Dettagli';

  @override
  String get seeAllMetrics => 'Vedi tutte le metriche';

  @override
  String get errorAnalysisFailed => 'Analisi non riuscita. Rifai la foto e riprova.';

  @override
  String get cameraUnavailable => 'Fotocamera non disponibile. Controlla il permesso fotocamera nelle impostazioni di sistema.';

  @override
  String get linkOpenFailed => 'Impossibile aprire il link.';

  @override
  String get shareFailed => 'Condivisione non disponibile al momento.';
}
