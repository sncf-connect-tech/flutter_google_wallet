import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_google_wallet/generated/l10n.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
      'I18nGoogleWallet.delegate loads synchronously for all supported locales',
      () async {
    for (final locale in I18nGoogleWallet.delegate.supportedLocales) {
      final future = I18nGoogleWallet.delegate.load(locale);
      expect(
        future,
        isA<SynchronousFuture<I18nGoogleWallet>>(),
        reason:
            'Locale $locale must load synchronously to avoid empty frames in Localizations',
      );
      final translations = await future;
      expect(translations.add_to, isNotEmpty);
    }
  });

  testWidgets(
      'Localizations with I18nGoogleWallet.delegate renders child on the first frame',
      (tester) async {
    await tester.pumpWidget(
      Localizations(
        locale: const Locale('fr'),
        delegates: const [
          I18nGoogleWallet.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        child: Builder(
          builder: (context) => Text(I18nGoogleWallet.of(context).add_to),
        ),
      ),
    );

    // Must be rendered on the initial frame (no extra pump) so GlobalKey reparenting succeeds.
    expect(find.text('Ajouter au'), findsOneWidget);
  });
}
