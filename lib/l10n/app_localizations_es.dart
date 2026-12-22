// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'HandwritingAnalysis';

  @override
  String get languageTooltip => 'Idioma';

  @override
  String get languageSystemDefault => 'Predeterminado del sistema';

  @override
  String get privacyTooltip => 'Privacidad y aviso legal';

  @override
  String get loadingPrivacySettings => 'Cargando ajustes de privacidad…';

  @override
  String get tickConsentBeforeContinuing => 'Marca la casilla de consentimiento antes de continuar.';

  @override
  String get consentSavedCameraEnabled => 'Consentimiento guardado. Captura con cámara activada.';

  @override
  String get analyzingPreparingResultPopup => 'Analizando la escritura y preparando el resultado…';

  @override
  String get headerSubtitle => 'Análisis con la cámara en vivo. Resultado en una ventana moderna con indicadores tipo semáforo.';

  @override
  String get captureLivePhoto => 'Capturar foto en vivo';

  @override
  String get trustLiveCameraOnly => 'Solo cámara en vivo';

  @override
  String get trustNoGalleryOrFile => 'Sin galería ni archivos';

  @override
  String get trustTemporaryCleanup => 'Fotos temporales eliminadas';

  @override
  String get consentRequiredTitle => 'Se requiere consentimiento de privacidad y aviso legal';

  @override
  String get consentRequiredBody => 'Revisa la privacidad y el aviso legal antes del primer análisis. La app es educativa y no diagnóstica.';

  @override
  String get consentCheckbox => 'He leído y acepto la política.';

  @override
  String get readPolicy => 'Leer la política';

  @override
  String get acceptAndContinue => 'Aceptar y continuar';

  @override
  String get noCaptureYet => 'Aún no hay captura. Usa la cámara en vivo.';

  @override
  String get resultPopupReadyTitle => 'Tu resultado está listo';

  @override
  String get resultPopupBody => 'Abre el resultado para ver el resumen, todas las métricas y las opciones para compartir.';

  @override
  String get openResultPopup => 'Abrir resultado';

  @override
  String get share => 'Compartir';

  @override
  String get openingSecureCheckout => 'Abriendo el pago seguro…';

  @override
  String get purchaseFailed => 'Pago no completado.';

  @override
  String get purchaseCanceled => 'Pago cancelado.';

  @override
  String get privacyAccepted => 'Privacidad y aviso legal aceptados.';

  @override
  String get consentWithdrawn => 'Consentimiento retirado. Captura desactivada.';

  @override
  String get shareMyResult => 'Mi resultado de HandwritingAnalysis:';

  @override
  String shareConfidenceLine(Object label, Object percent) {
    return 'Fiabilidad: $label ($percent %)';
  }

  @override
  String get shareDetailedMetricsHeader => 'Métricas detalladas:';

  @override
  String get shareTryApp => 'Prueba HandwritingAnalysis.';

  @override
  String get graphometryResult => 'Resultado de HandwritingAnalysis';

  @override
  String reliabilityLine(Object label, Object percent) {
    return 'Fiabilidad: $label ($percent %)';
  }

  @override
  String get confidenceHigh => 'Alta';

  @override
  String get confidenceMedium => 'Media';

  @override
  String get confidenceLow => 'Baja';

  @override
  String photoQualityShortLine(Object percent) {
    return 'Calidad de la foto: $percent %';
  }

  @override
  String get overallSummaryGreen => 'Muestra regular: patrón gráfico equilibrado y sin marcadores fuertes de carga.';

  @override
  String get overallSummaryOrange => 'Muestra variable: sensibilidad al estrés y tensión, para leer con cautela.';

  @override
  String get overallSummaryRed => 'Muestra más cargada o discontinua: posibles marcadores de fatiga y tensión.';

  @override
  String get overallDescriptionGreen => 'Perfil verde: esta muestra se sitúa en el rango más regular, con un ritmo más estable, activación contenida y una ejecución visual más ordenada en conjunto.';

  @override
  String get overallDescriptionOrange => 'Perfil naranja: esta muestra presenta más variabilidad, posible sensibilidad a la presión situacional y fluctuaciones del ritmo que deben contextualizarse con otras observaciones.';

  @override
  String get overallDescriptionRed => 'Perfil rojo: esta muestra presenta mayor carga gráfica o una discontinuidad marcada. Estos marcadores pueden acompañar tensión, fatiga o ejecución inestable, pero no son un diagnóstico.';

  @override
  String quickSummaryCompact(Object state, Object baseline, Object slant) {
    return '$state Tendencia de la línea base: $baseline. Estilo relacional: $slant.';
  }

  @override
  String get quickBaselineUp => 'ascendente';

  @override
  String get quickBaselineDown => 'descendente';

  @override
  String get quickBaselineStable => 'estable';

  @override
  String get quickSlantRight => 'más abierto';

  @override
  String get quickSlantLeft => 'más reservado';

  @override
  String get quickSlantNeutral => 'equilibrado';

  @override
  String detailedSpacingNarrative(Object value, Object tendency) {
    return 'La proporción de espaciado $value sugiere $tendency.';
  }

  @override
  String get detailedSpacingAutonomy => 'una tendencia más fuerte a la autonomía';

  @override
  String get detailedSpacingCloseness => 'una tendencia más fuerte a la cercanía relacional';

  @override
  String detailedSizeNarrative(Object value, Object tendency) {
    return 'La variación de tamaño $value sugiere $tendency.';
  }

  @override
  String get detailedSizeFluctuating => 'una constancia atencional fluctuante';

  @override
  String get detailedSizeStable => 'un ritmo atencional estable';

  @override
  String detailedPenLiftNarrative(Object value, Object tendency) {
    return 'La frecuencia de levantamientos del bolígrafo $value sugiere $tendency.';
  }

  @override
  String get detailedPenLiftSegmented => 'una secuenciación cognitiva segmentada';

  @override
  String get detailedPenLiftFluid => 'una continuidad cognitiva fluida';

  @override
  String psychologicalSnapshot(Object baseline, Object slant, Object pressure, Object spacing, Object rhythm) {
    return 'Lectura psicológica prudente: línea base $baseline, inclinación $slant, la presión sugiere $pressure, el espaciado es compatible con $spacing y el ritmo de escritura se acerca más a $rhythm.';
  }

  @override
  String get psychPressureHigh => 'una mayor activación interna';

  @override
  String get psychPressureBalanced => 'una modulación tónica bastante equilibrada';

  @override
  String get psychPressureLow => 'una activación contenida o un trazo más ligero';

  @override
  String get confidenceAdviceHigh => 'La fiabilidad es buena para una lectura exploratoria, pero la imagen sigue siendo solo una pista visual.';

  @override
  String get confidenceAdviceMedium => 'La fiabilidad es media: usa el resultado como pista, no como conclusión.';

  @override
  String get confidenceAdviceLow => 'La fiabilidad es baja: repite la foto y compara varias muestras antes de interpretarla.';

  @override
  String get wellbeingSuggestionTitle => 'Sugerencia de bienestar';

  @override
  String get wellbeingSuggestionGreen => 'Si la muestra parece coherente, protege ese equilibrio con rutinas sencillas: sueño regular, pausas breves y escritura más lenta, sin prisa.';

  @override
  String get wellbeingSuggestionOrange => 'Si la tensión es recurrente, prueba pausas cortas, una respiración más lenta, menos prisa y unas líneas de diario para descargar tensión.';

  @override
  String get wellbeingSuggestionRed => 'Si estas señales se repiten en varias muestras o junto con un malestar real, reduce la sobrecarga, protege el sueño y las pausas, y considera hablar con un profesional cualificado.';

  @override
  String get detailedInterpretationNote => 'Nota de interpretación: los marcadores grafomotores pueden describir la calidad del gesto, pero la grafología de la personalidad carece de una validación sólida; esta lectura sigue siendo exploratoria y no diagnóstica.';

  @override
  String get psychCuesTitle => 'Claves psicológicas exploratorias';

  @override
  String get psychCuesBody => 'Son etiquetas orientativas derivadas de la presión, la regularidad y el ritmo del gesto. Hacen el perfil más psicológico, pero no definen a la persona de forma definitiva.';

  @override
  String get psychCueSerenity => 'Serenidad';

  @override
  String get psychCueSerenityDetail => 'El gesto parece bien regulado, con carga contenida y una continuidad bastante ordenada.';

  @override
  String get psychCueActivation => 'Activación';

  @override
  String get psychCueActivationDetail => 'Hay energía presente pero no extrema; la muestra debe leerse a la luz del contexto y del momento.';

  @override
  String get psychCueStress => 'Estrés';

  @override
  String get psychCueStressDetail => 'Una presión o fragmentación más altas pueden acompañar tensión y sobrecarga situacional.';

  @override
  String get psychCueStability => 'Estabilidad';

  @override
  String get psychCueStabilityDetail => 'La línea y las proporciones se mantienen bastante coherentes, lo que sugiere un gesto más estable.';

  @override
  String get psychCueSensitivity => 'Sensibilidad';

  @override
  String get psychCueSensitivityDetail => 'Pequeñas oscilaciones del gesto pueden reflejar reactividad al contexto o variabilidad del momento.';

  @override
  String get psychCueDiscontinuity => 'Discontinuidad';

  @override
  String get psychCueDiscontinuityDetail => 'Cambios marcados del gesto pueden indicar un patrón menos regular.';

  @override
  String get psychCueFluidity => 'Fluidez';

  @override
  String get psychCueFluidityDetail => 'La secuencia de escritura parece bastante continua y poco interrumpida.';

  @override
  String get psychCueVariability => 'Variabilidad';

  @override
  String get psychCueVariabilityDetail => 'El ritmo alterna entre tramos más continuos y otros más controlados o segmentados.';

  @override
  String get psychCueFragmentation => 'Fragmentación';

  @override
  String get psychCueFragmentationDetail => 'El ritmo parece más interrumpido o quebrado, con menor continuidad motora.';

  @override
  String get metricBaselineName => 'Ángulo de la línea base';

  @override
  String get metricBaselineExplanation => 'Mide la estabilidad de la línea y la deriva de dirección en la muestra.';

  @override
  String get metricBaselineRule => 'Regla del semáforo: Verde ≤ 4,0°, Naranja ≤ 8,1°, Rojo > 8,1°.';

  @override
  String get metricSlantName => 'Ángulo de inclinación';

  @override
  String get metricSlantExplanation => 'Capta la apertura emocional frente a un estilo comunicativo más defensivo.';

  @override
  String get metricSlantRule => 'Regla del semáforo: Verde ≤ 11,3°, Naranja ≤ 18,0°, Rojo > 18,0°.';

  @override
  String get metricPressureName => 'Índice de presión';

  @override
  String get metricPressureExplanation => 'Estima la fuerza expresiva a partir de la densidad y la oscuridad del trazo.';

  @override
  String get metricPressureRule => 'Regla del semáforo: Verde 0,38–0,68, Naranja 0,28–0,78, Rojo fuera de rango.';

  @override
  String get metricSpacingName => 'Proporción de espaciado';

  @override
  String get metricSpacingExplanation => 'Mide el equilibrio medio de los espacios entre grupos de trazos.';

  @override
  String get metricSpacingRule => 'Regla del semáforo: Verde 0,89–1,48, Naranja 0,66–1,82, Rojo fuera de rango.';

  @override
  String get metricSizeVarianceName => 'Variación de tamaño';

  @override
  String get metricSizeVarianceExplanation => 'Refleja la constancia de la altura de las letras y del ritmo visual.';

  @override
  String get metricSizeVarianceRule => 'Regla del semáforo: Verde ≤ 0,38, Naranja ≤ 0,59, Rojo > 0,59.';

  @override
  String get metricPenLiftsName => 'Levantamientos del bolígrafo';

  @override
  String get metricPenLiftsExplanation => 'Aproxima cuán segmentada o continua parece la secuencia motora.';

  @override
  String get metricPenLiftsRule => 'Regla del semáforo: Verde ≤ 0,41, Naranja ≤ 0,63, Rojo > 0,63.';

  @override
  String get qualityGateTitle => 'Control de calidad de la captura';

  @override
  String get qualityGateBody => 'Algunas condiciones de captura reducen la fiabilidad. Mejora la foto antes de confiar en los detalles.';

  @override
  String qualityGateScoreLine(Object percent) {
    return 'Calidad de la captura: $percent %';
  }

  @override
  String get qualityHintCoverageLow => 'El área de escritura es demasiado pequeña en el encuadre.';

  @override
  String get qualityHintContrastLow => 'Contraste bajo: aumenta la luz y evita las sombras.';

  @override
  String get qualityHintSharpnessLow => 'La imagen se ve borrosa: mantén la cámara estable y vuelve a enfocar.';

  @override
  String get qualityHintGeneric => 'Uno o más factores de calidad están por debajo del nivel óptimo.';

  @override
  String get qualityRetakeHint => 'Consejo: repite la foto más cerca, con luz uniforme y sin reflejos.';

  @override
  String get scienceRefsTitle => 'Referencias científicas';

  @override
  String get scienceRefsDisclaimer => 'Fuentes primarias en tres ámbitos: límites de la grafología de la personalidad, marcadores grafomotores en contextos motores y cognitivos, y posibles beneficios modestos de la escritura expresiva. No validan diagnósticos ni perfiles psicológicos individuales a partir de una sola muestra.';

  @override
  String get openSource => 'Abrir fuente';

  @override
  String get errorUnsupportedImageFormat => 'Formato de imagen no compatible.';

  @override
  String get errorImageTooSmall => 'Imagen demasiado pequeña. Haz una foto más cercana y nítida.';

  @override
  String get errorNotEnoughHandwriting => 'No se detecta suficiente escritura. Prueba con un mejor encuadre.';

  @override
  String get errorHandwritingRequired => 'Fotografía un texto escrito a mano y vuelve a intentarlo.';

  @override
  String get tabShare => 'Compartir';

  @override
  String get legendTitle => 'Leyenda psicológica del semáforo';

  @override
  String get legendBody => 'Verde: patrón más regular y menos cargado.\nNaranja: variabilidad y tensión que conviene contextualizar.\nRojo: mayor discontinuidad o carga gráfica; no es un diagnóstico.';

  @override
  String get sharePanelText => 'Comparte en WhatsApp, Telegram, TikTok, Instagram, Facebook o con el menú de compartir del sistema.';

  @override
  String get openPrivacyDisclaimer => 'Abrir privacidad y aviso legal';

  @override
  String get policyTitle => 'Privacidad y aviso legal';

  @override
  String get policyBody => 'Actualizado: 22 de diciembre de 2026\n\n1) Finalidad y base jurídica\nUso exclusivamente educativo. El tratamiento se basa en el consentimiento explícito (RGPD art. 6.1.a y, cuando corresponda, art. 9.2.a).\n\n2) Minimización de datos\nSolo cámara en vivo. Sin acceso a la galería ni a archivos. El análisis se realiza en el dispositivo y las fotos temporales se eliminan en la medida de lo posible. Se aplican los principios de minimización y limitación de la finalidad (RGPD art. 5 y art. 25).\n\n3) Límites de la elaboración de perfiles\nNo uses esta app para decisiones de empleo, crédito, seguros, ámbito legal u otras de alto impacto. Ninguna decisión debe basarse únicamente en este resultado automatizado (RGPD art. 22).\n\n4) Terceros y pagos\nLa app no muestra publicidad ni usa identificadores publicitarios. Las contribuciones voluntarias se gestionan con Google Play Billing: Google puede tratar identificadores del dispositivo y de la transacción según su propia política de privacidad. Una contribución no desbloquea ninguna función.\n\n5) Transparencia\nSe informa a los usuarios de que interactúan con contenido generado por IA (AI Act art. 50, principio de transparencia).\n\n6) Límites de uso prohibido\nLa app no debe usarse con fines manipuladores o dañinos de tipo puntuación social (AI Act art. 5, prácticas prohibidas).\n\n7) Derechos del usuario\nPuedes retirar el consentimiento en cualquier momento desde este panel. Los deberes de información y los derechos también se describen en la política de privacidad pública (RGPD art. 13 y arts. 15-17).\n\n8) Aviso médico\nNo se proporciona ningún diagnóstico médico ni clínico. Un resultado rojo indica posibles marcadores de riesgo, no un trastorno confirmado.';

  @override
  String get withdrawConsent => 'Retirar consentimiento';

  @override
  String get keepDisabled => 'Mantener desactivado';

  @override
  String get accept => 'Aceptar';

  @override
  String get signalBalance => 'Equilibrio';

  @override
  String get signalVulnerability => 'Vulnerabilidad';

  @override
  String get signalPotentialPathology => 'Carga alta';

  @override
  String get overallGreenTitle => 'PERFIL VERDE – Muestra más regular';

  @override
  String get overallOrangeTitle => 'PERFIL NARANJA – Variabilidad y tensión';

  @override
  String get overallRedTitle => 'PERFIL ROJO – Carga o discontinuidad';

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
  String get moreLabel => 'Más';

  @override
  String homeIntro(Object price) {
    return 'Gratis y sin anuncios: el informe completo es para todos. Cada 3 análisis puedes dejar una contribución voluntaria de $price para apoyar el desarrollo.';
  }

  @override
  String get trustNoAds => 'Sin anuncios';

  @override
  String get supportTooltip => 'Apoya la app';

  @override
  String get contributionTitle => 'Apoya HandwritingAnalysis';

  @override
  String contributionBody(Object price) {
    return 'La app es gratuita, sin anuncios y está totalmente desbloqueada. Si te resulta útil, puedes dejar una contribución voluntaria de $price. Es opcional y no desbloquea nada más.';
  }

  @override
  String contributionButton(Object price) {
    return 'Contribuir con $price';
  }

  @override
  String get contributionNotNow => 'Ahora no';

  @override
  String get contributionThanks => '¡Gracias por tu apoyo!';

  @override
  String get contributionUnavailable => 'Las contribuciones no están disponibles en este momento. Inténtalo más tarde.';

  @override
  String get contributionPending => 'Pago pendiente: Google Play lo confirmará en breve.';

  @override
  String get tabSummary => 'Resumen';

  @override
  String get tabDetails => 'Detalles';

  @override
  String get seeAllMetrics => 'Ver todas las métricas';

  @override
  String get errorAnalysisFailed => 'El análisis no se ha completado. Repite la foto y vuelve a intentarlo.';

  @override
  String get cameraUnavailable => 'Cámara no disponible. Revisa el permiso de cámara en los ajustes del sistema.';

  @override
  String get linkOpenFailed => 'No se puede abrir el enlace.';

  @override
  String get shareFailed => 'Compartir no está disponible en este momento.';
}
