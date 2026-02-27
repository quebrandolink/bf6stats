import 'dart:developer' as developer;

import 'package:ansicolor/ansicolor.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

/// Configura o sistema de logging da aplicação com cores e formatação
///
/// Define como os logs serão exibidos no console durante o desenvolvimento:
/// - INFO: Verde (ℹ️)
/// - WARNING: Amarelo (⚠️)
/// - SEVERE: Vermelho (❌)
/// - FINE: Azul (🐛)
///
/// **Nota sobre cores:**
/// As cores ANSI podem não funcionar em todos os consoles:
/// - ✅ Terminal nativo (PowerShell, CMD, Bash)
/// - ⚠️ IDE integrado (pode mostrar códigos ANSI como texto)
/// - 💡 Solução: Use terminal externo ou configure IDE para suportar ANSI
void setupLogging() {
  // Habilita cores ANSI (necessário para Windows e alguns terminais)
  ansiColorDisabled = false;

  const String divider = '=========================================';

  // Configurar as cores com ansicolor
  final infoColor = AnsiPen()..green();
  final warningColor = AnsiPen()..yellow();
  final errorColor = AnsiPen()..red();
  final fineColor = AnsiPen()..cyan(); // Cyan é mais visível que blue
  final defaultColor = AnsiPen()..white();

  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((record) {
    // Ignora logs muito verbosos
    if (record.level.name == 'FINER' || record.level.name == 'FINEST') {
      return;
    }

    String icon;
    AnsiPen levelColor;

    switch (record.level.name) {
      case 'INFO':
        icon = 'ℹ️';
        levelColor = infoColor;
        break;
      case 'WARNING':
        icon = '⚠️';
        levelColor = warningColor;
        break;
      case 'SEVERE':
        icon = '❌';
        levelColor = errorColor;
        break;
      case 'FINE':
      case 'FINER':
      case 'FINEST':
        icon = '🐛';
        levelColor = fineColor;
        break;
      default:
        icon = '📄';
        levelColor = defaultColor;
    }

    if (kDebugMode) {
      // Usa debugPrint ao invés de print para melhor compatibilidade
      debugPrint(divider);

      // Formata a mensagem principal com cores
      final timestamp = record.time.toString().substring(0, 23);
      final loggerName = record.loggerName.isNotEmpty
          ? '[${record.loggerName}]'
          : '';
      final message = levelColor(
        '$icon ${record.level.name} $loggerName: $timestamp',
      );

      debugPrint(message);
      debugPrint(levelColor('Message: ${record.message}'));

      // Mostra erro se existir
      if (record.error != null) {
        debugPrint(errorColor('❌ Error: ${record.error}'));
      }

      // Mostra stack trace se existir
      if (record.stackTrace != null) {
        debugPrint(fineColor('🔍 StackTrace:'));
        // Limita stack trace para não poluir o console
        final stackLines = record.stackTrace.toString().split('\n');
        final limitedStack = stackLines.take(10).join('\n');
        debugPrint(fineColor(limitedStack));
        if (stackLines.length > 10) {
          debugPrint(fineColor('... (${stackLines.length - 10} more lines)'));
        }
      }

      debugPrint(divider);

      // ALTERNATIVA: Use developer.log para melhor integração com DevTools
      // Este método funciona melhor com Flutter DevTools e mantém cores
      developer.log(
        record.message,
        time: record.time,
        sequenceNumber: record.sequenceNumber,
        level: record.level.value,
        name: record.loggerName,
        error: record.error,
        stackTrace: record.stackTrace,
      );
    }
  });
}
