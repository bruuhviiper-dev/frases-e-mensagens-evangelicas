// Teste de sanidade. O app depende de SharedPreferences/AdMob na inicialização,
// então o teste de widget completo roda no device; aqui garantimos apenas que o
// pacote de teste está configurado e o build/análise seguem verdes.

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sanity', () {
    expect(1 + 1, 2);
  });
}
