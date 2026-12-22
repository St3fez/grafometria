// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'HandwritingAnalysis';

  @override
  String get languageTooltip => 'Langue';

  @override
  String get languageSystemDefault => 'Langue du système';

  @override
  String get privacyTooltip => 'Confidentialité et avertissement';

  @override
  String get loadingPrivacySettings => 'Chargement des paramètres de confidentialité…';

  @override
  String get tickConsentBeforeContinuing => 'Cochez la case de consentement avant de continuer.';

  @override
  String get consentSavedCameraEnabled => 'Consentement enregistré. Capture par caméra activée.';

  @override
  String get analyzingPreparingResultPopup => 'Analyse de l’écriture et préparation du résultat…';

  @override
  String get headerSubtitle => 'Analyse avec la caméra en direct. Résultat dans une fenêtre moderne avec des indicateurs type feu tricolore.';

  @override
  String get captureLivePhoto => 'Prendre une photo en direct';

  @override
  String get trustLiveCameraOnly => 'Caméra en direct uniquement';

  @override
  String get trustNoGalleryOrFile => 'Ni galerie ni fichiers';

  @override
  String get trustTemporaryCleanup => 'Photos temporaires supprimées';

  @override
  String get consentRequiredTitle => 'Consentement requis : confidentialité et avertissement';

  @override
  String get consentRequiredBody => 'Consultez la confidentialité et l’avertissement avant la première analyse. L’application est éducative et ne pose aucun diagnostic.';

  @override
  String get consentCheckbox => 'J’ai lu et j’accepte la politique.';

  @override
  String get readPolicy => 'Lire la politique';

  @override
  String get acceptAndContinue => 'Accepter et continuer';

  @override
  String get noCaptureYet => 'Aucune capture pour le moment. Utilisez la caméra en direct.';

  @override
  String get resultPopupReadyTitle => 'Votre résultat est prêt';

  @override
  String get resultPopupBody => 'Ouvrez le résultat pour voir le résumé, toutes les mesures et les options de partage.';

  @override
  String get openResultPopup => 'Ouvrir le résultat';

  @override
  String get share => 'Partager';

  @override
  String get openingSecureCheckout => 'Ouverture du paiement sécurisé…';

  @override
  String get purchaseFailed => 'Paiement non effectué.';

  @override
  String get purchaseCanceled => 'Paiement annulé.';

  @override
  String get privacyAccepted => 'Confidentialité et avertissement acceptés.';

  @override
  String get consentWithdrawn => 'Consentement retiré. Capture désactivée.';

  @override
  String get shareMyResult => 'Mon résultat HandwritingAnalysis :';

  @override
  String shareConfidenceLine(Object label, Object percent) {
    return 'Fiabilité : $label ($percent %)';
  }

  @override
  String get shareDetailedMetricsHeader => 'Mesures détaillées :';

  @override
  String get shareTryApp => 'Essayez HandwritingAnalysis.';

  @override
  String get graphometryResult => 'Résultat HandwritingAnalysis';

  @override
  String reliabilityLine(Object label, Object percent) {
    return 'Fiabilité : $label ($percent %)';
  }

  @override
  String get confidenceHigh => 'Élevée';

  @override
  String get confidenceMedium => 'Moyenne';

  @override
  String get confidenceLow => 'Faible';

  @override
  String photoQualityShortLine(Object percent) {
    return 'Qualité de la photo : $percent %';
  }

  @override
  String get overallSummaryGreen => 'Échantillon régulier : tracé équilibré, sans marqueur de charge marqué.';

  @override
  String get overallSummaryOrange => 'Échantillon variable : sensibilité au stress et tension à lire avec prudence.';

  @override
  String get overallSummaryRed => 'Échantillon plus chargé ou discontinu : marqueurs possibles de fatigue et de tension.';

  @override
  String get overallDescriptionGreen => 'Profil vert : cet échantillon se situe dans la zone la plus régulière, avec un rythme plus stable, une activation contenue et une exécution visuelle globalement plus ordonnée.';

  @override
  String get overallDescriptionOrange => 'Profil orange : cet échantillon montre davantage de variabilité, une sensibilité possible à la pression des situations et des fluctuations du rythme à mettre en perspective avec d’autres observations.';

  @override
  String get overallDescriptionRed => 'Profil rouge : cet échantillon montre une charge graphique plus élevée ou une discontinuité marquée. Ces marqueurs peuvent accompagner tension, fatigue ou exécution instable, mais ne constituent pas un diagnostic.';

  @override
  String quickSummaryCompact(Object state, Object baseline, Object slant) {
    return '$state Tendance de la ligne de base : $baseline. Style relationnel : $slant.';
  }

  @override
  String get quickBaselineUp => 'ascendante';

  @override
  String get quickBaselineDown => 'descendante';

  @override
  String get quickBaselineStable => 'stable';

  @override
  String get quickSlantRight => 'plus ouvert';

  @override
  String get quickSlantLeft => 'plus réservé';

  @override
  String get quickSlantNeutral => 'équilibré';

  @override
  String detailedSpacingNarrative(Object value, Object tendency) {
    return 'Le rapport d’espacement $value suggère $tendency.';
  }

  @override
  String get detailedSpacingAutonomy => 'une tendance plus forte à l’autonomie';

  @override
  String get detailedSpacingCloseness => 'une tendance plus forte à la proximité relationnelle';

  @override
  String detailedSizeNarrative(Object value, Object tendency) {
    return 'La variance de taille $value suggère $tendency.';
  }

  @override
  String get detailedSizeFluctuating => 'une constance attentionnelle fluctuante';

  @override
  String get detailedSizeStable => 'un rythme attentionnel stable';

  @override
  String detailedPenLiftNarrative(Object value, Object tendency) {
    return 'La fréquence des levers de stylo $value suggère $tendency.';
  }

  @override
  String get detailedPenLiftSegmented => 'un enchaînement cognitif segmenté';

  @override
  String get detailedPenLiftFluid => 'une continuité cognitive fluide';

  @override
  String psychologicalSnapshot(Object baseline, Object slant, Object pressure, Object spacing, Object rhythm) {
    return 'Lecture psychologique prudente : ligne de base $baseline, inclinaison $slant, la pression suggère $pressure, l’espacement est compatible avec $spacing et le rythme d’écriture se rapproche de $rhythm.';
  }

  @override
  String get psychPressureHigh => 'une activation interne plus élevée';

  @override
  String get psychPressureBalanced => 'une modulation tonique assez équilibrée';

  @override
  String get psychPressureLow => 'une activation contenue ou un trait plus léger';

  @override
  String get confidenceAdviceHigh => 'La fiabilité est bonne pour une lecture exploratoire, mais l’image reste seulement un indice visuel.';

  @override
  String get confidenceAdviceMedium => 'La fiabilité est moyenne : utilisez le résultat comme piste, pas comme conclusion.';

  @override
  String get confidenceAdviceLow => 'La fiabilité est faible : refaites la photo et comparez plusieurs échantillons avant de l’interpréter.';

  @override
  String get wellbeingSuggestionTitle => 'Conseil bien-être';

  @override
  String get wellbeingSuggestionGreen => 'Si l’échantillon semble cohérent, préservez cet équilibre avec des routines simples : sommeil régulier, pauses courtes et écriture plus lente, sans précipitation.';

  @override
  String get wellbeingSuggestionOrange => 'Si la tension revient souvent, essayez des pauses courtes, une respiration plus lente, moins de précipitation et quelques lignes de journal pour relâcher la pression.';

  @override
  String get wellbeingSuggestionRed => 'Si ces signes se répètent sur plusieurs échantillons ou s’accompagnent d’une réelle détresse, réduisez la surcharge, protégez sommeil et pauses, et envisagez d’en parler à un professionnel qualifié.';

  @override
  String get detailedInterpretationNote => 'Note d’interprétation : les marqueurs graphomoteurs peuvent décrire la qualité du geste, mais la graphologie de la personnalité manque de validation solide ; cette lecture reste exploratoire et non diagnostique.';

  @override
  String get psychCuesTitle => 'Indices psychologiques exploratoires';

  @override
  String get psychCuesBody => 'Ce sont des repères dérivés de la pression, de la régularité et du rythme du geste. Ils rendent le profil plus psychologique, sans définir la personne de façon définitive.';

  @override
  String get psychCueSerenity => 'Sérénité';

  @override
  String get psychCueSerenityDetail => 'Le geste paraît bien régulé, avec une charge contenue et une continuité assez ordonnée.';

  @override
  String get psychCueActivation => 'Activation';

  @override
  String get psychCueActivationDetail => 'L’énergie est présente sans être extrême ; l’échantillon doit être lu selon le contexte et le moment.';

  @override
  String get psychCueStress => 'Stress';

  @override
  String get psychCueStressDetail => 'Une pression ou une fragmentation plus élevée peut accompagner tension et surcharge liées à la situation.';

  @override
  String get psychCueStability => 'Stabilité';

  @override
  String get psychCueStabilityDetail => 'La ligne et les proportions restent assez cohérentes, ce qui suggère un geste plus stable.';

  @override
  String get psychCueSensitivity => 'Sensibilité';

  @override
  String get psychCueSensitivityDetail => 'De petites oscillations du geste peuvent refléter une réactivité au contexte ou une variabilité du moment.';

  @override
  String get psychCueDiscontinuity => 'Discontinuité';

  @override
  String get psychCueDiscontinuityDetail => 'Des écarts plus marqués du geste peuvent indiquer un tracé moins régulier.';

  @override
  String get psychCueFluidity => 'Fluidité';

  @override
  String get psychCueFluidityDetail => 'L’enchaînement de l’écriture paraît assez continu et peu interrompu.';

  @override
  String get psychCueVariability => 'Variabilité';

  @override
  String get psychCueVariabilityDetail => 'Le rythme alterne entre des passages plus continus et d’autres plus contrôlés ou segmentés.';

  @override
  String get psychCueFragmentation => 'Fragmentation';

  @override
  String get psychCueFragmentationDetail => 'Le rythme paraît plus interrompu ou haché, avec une continuité motrice plus faible.';

  @override
  String get metricBaselineName => 'Angle de la ligne de base';

  @override
  String get metricBaselineExplanation => 'Mesure la stabilité de la ligne et la dérive de direction dans l’échantillon.';

  @override
  String get metricBaselineRule => 'Règle du feu : Vert ≤ 4,0°, Orange ≤ 8,1°, Rouge > 8,1°.';

  @override
  String get metricSlantName => 'Angle d’inclinaison';

  @override
  String get metricSlantExplanation => 'Reflète l’ouverture émotionnelle par rapport à un style de communication plus défensif.';

  @override
  String get metricSlantRule => 'Règle du feu : Vert ≤ 11,3°, Orange ≤ 18,0°, Rouge > 18,0°.';

  @override
  String get metricPressureName => 'Indice de pression';

  @override
  String get metricPressureExplanation => 'Estime la force expressive à partir de la densité et de l’intensité du trait.';

  @override
  String get metricPressureRule => 'Règle du feu : Vert 0,38–0,68, Orange 0,28–0,78, Rouge hors plage.';

  @override
  String get metricSpacingName => 'Rapport d’espacement';

  @override
  String get metricSpacingExplanation => 'Mesure l’équilibre moyen des espaces entre groupes de traits.';

  @override
  String get metricSpacingRule => 'Règle du feu : Vert 0,89–1,48, Orange 0,66–1,82, Rouge hors plage.';

  @override
  String get metricSizeVarianceName => 'Variance de taille';

  @override
  String get metricSizeVarianceExplanation => 'Reflète la constance de la hauteur des lettres et du rythme visuel.';

  @override
  String get metricSizeVarianceRule => 'Règle du feu : Vert ≤ 0,38, Orange ≤ 0,59, Rouge > 0,59.';

  @override
  String get metricPenLiftsName => 'Levers de stylo';

  @override
  String get metricPenLiftsExplanation => 'Estime à quel point l’enchaînement moteur paraît segmenté ou continu.';

  @override
  String get metricPenLiftsRule => 'Règle du feu : Vert ≤ 0,41, Orange ≤ 0,63, Rouge > 0,63.';

  @override
  String get qualityGateTitle => 'Contrôle de qualité de la capture';

  @override
  String get qualityGateBody => 'Certaines conditions de capture réduisent la fiabilité. Améliorez la photo avant de vous fier aux détails.';

  @override
  String qualityGateScoreLine(Object percent) {
    return 'Qualité de la capture : $percent %';
  }

  @override
  String get qualityHintCoverageLow => 'La zone d’écriture est trop petite dans le cadre.';

  @override
  String get qualityHintContrastLow => 'Contraste faible : augmentez la lumière et évitez les ombres.';

  @override
  String get qualityHintSharpnessLow => 'Image peu nette : stabilisez l’appareil et refaites la mise au point.';

  @override
  String get qualityHintGeneric => 'Un ou plusieurs facteurs de qualité sont en dessous du niveau optimal.';

  @override
  String get qualityRetakeHint => 'Conseil : reprenez la photo de plus près, avec une lumière uniforme et sans reflets.';

  @override
  String get scienceRefsTitle => 'Références scientifiques';

  @override
  String get scienceRefsDisclaimer => 'Sources primaires dans trois domaines : limites de la graphologie de la personnalité, marqueurs graphomoteurs dans des contextes moteurs et cognitifs, et bénéfices modestes possibles de l’écriture expressive. Elles ne valident ni diagnostic ni profil psychologique individuel à partir d’un seul échantillon.';

  @override
  String get openSource => 'Ouvrir la source';

  @override
  String get errorUnsupportedImageFormat => 'Format d’image non pris en charge.';

  @override
  String get errorImageTooSmall => 'Image trop petite. Prenez une photo plus proche et plus nette.';

  @override
  String get errorNotEnoughHandwriting => 'Écriture insuffisante détectée. Réessayez avec un meilleur cadrage.';

  @override
  String get errorHandwritingRequired => 'Photographiez un texte écrit à la main, puis réessayez.';

  @override
  String get tabShare => 'Partager';

  @override
  String get legendTitle => 'Légende psychologique du feu tricolore';

  @override
  String get legendBody => 'Vert : tracé plus régulier et moins chargé.\nOrange : variabilité et tension à mettre en contexte.\nRouge : discontinuité ou charge graphique plus importante ; pas un diagnostic.';

  @override
  String get sharePanelText => 'Partagez sur WhatsApp, Telegram, TikTok, Instagram, Facebook ou via le menu de partage du système.';

  @override
  String get openPrivacyDisclaimer => 'Ouvrir confidentialité et avertissement';

  @override
  String get policyTitle => 'Confidentialité et avertissement';

  @override
  String get policyBody => 'Mise à jour : 22 décembre 2026\n\n1) Finalité et base juridique\nUsage éducatif uniquement. Le traitement repose sur le consentement explicite (RGPD art. 6, par. 1, a) et, le cas échéant, art. 9, par. 2, a)).\n\n2) Minimisation des données\nCaméra en direct uniquement. Ni galerie ni fichiers. L’analyse a lieu sur l’appareil et les photos temporaires sont supprimées dans la mesure du possible. Les principes de minimisation et de limitation des finalités sont appliqués (RGPD art. 5 et art. 25).\n\n3) Limites du profilage\nN’utilisez pas cette application pour des décisions d’embauche, de crédit, d’assurance, juridiques ou à fort impact. Aucune décision ne doit reposer uniquement sur ce résultat automatisé (RGPD art. 22).\n\n4) Tiers et paiements\nL’application n’affiche aucune publicité et n’utilise aucun identifiant publicitaire. Les contributions volontaires sont traitées par Google Play Billing : Google peut traiter des identifiants d’appareil et de transaction selon sa propre politique de confidentialité. Une contribution ne débloque aucune fonction.\n\n5) Transparence\nLes utilisateurs sont informés qu’ils interagissent avec du contenu généré par IA (AI Act art. 50, principe de transparence).\n\n6) Usages interdits\nL’application ne doit pas être utilisée à des fins manipulatrices ou nuisibles de type notation sociale (AI Act art. 5, pratiques interdites).\n\n7) Droits des utilisateurs\nVous pouvez retirer votre consentement à tout moment depuis ce panneau. Les obligations d’information et les droits figurent aussi dans la politique de confidentialité publique (RGPD art. 13 et art. 15 à 17).\n\n8) Avertissement médical\nAucun diagnostic médical ou clinique n’est fourni. Un résultat rouge indique des marqueurs de risque possibles, pas un trouble confirmé.';

  @override
  String get withdrawConsent => 'Retirer le consentement';

  @override
  String get keepDisabled => 'Laisser désactivé';

  @override
  String get accept => 'Accepter';

  @override
  String get signalBalance => 'Équilibre';

  @override
  String get signalVulnerability => 'Vulnérabilité';

  @override
  String get signalPotentialPathology => 'Charge élevée';

  @override
  String get overallGreenTitle => 'PROFIL VERT – Échantillon plus régulier';

  @override
  String get overallOrangeTitle => 'PROFIL ORANGE – Variabilité et tension';

  @override
  String get overallRedTitle => 'PROFIL ROUGE – Charge ou discontinuité';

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
  String get moreLabel => 'Plus';

  @override
  String homeIntro(Object price) {
    return 'Gratuit et sans publicité : le rapport complet est pour tout le monde. Toutes les 3 analyses, vous pouvez laisser une contribution volontaire de $price pour soutenir le développement.';
  }

  @override
  String get trustNoAds => 'Sans publicité';

  @override
  String get supportTooltip => 'Soutenir l’application';

  @override
  String get contributionTitle => 'Soutenir HandwritingAnalysis';

  @override
  String contributionBody(Object price) {
    return 'L’application est gratuite, sans publicité et entièrement débloquée. Si elle vous est utile, vous pouvez laisser une contribution volontaire de $price. Elle est facultative et ne débloque rien de plus.';
  }

  @override
  String contributionButton(Object price) {
    return 'Contribuer $price';
  }

  @override
  String get contributionNotNow => 'Pas maintenant';

  @override
  String get contributionThanks => 'Merci pour votre soutien !';

  @override
  String get contributionUnavailable => 'Les contributions ne sont pas disponibles pour le moment. Réessayez plus tard.';

  @override
  String get contributionPending => 'Paiement en attente : Google Play le confirmera sous peu.';

  @override
  String get tabSummary => 'Résumé';

  @override
  String get tabDetails => 'Détails';

  @override
  String get seeAllMetrics => 'Voir toutes les mesures';

  @override
  String get errorAnalysisFailed => 'L’analyse a échoué. Reprenez la photo et réessayez.';

  @override
  String get cameraUnavailable => 'Caméra indisponible. Vérifiez l’autorisation de l’appareil photo dans les réglages du système.';

  @override
  String get linkOpenFailed => 'Impossible d’ouvrir le lien.';

  @override
  String get shareFailed => 'Le partage n’est pas disponible pour le moment.';
}
