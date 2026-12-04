import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:vence_quando/controllers/alimentos_controller.dart';
import 'package:vence_quando/models/alimento.dart';
import 'package:vence_quando/utils/datas.dart';

void main() {
  test('define a situação conforme os dias restantes', () {
    expect(Alimento('A', daquiA(-1)).status, Status.vencido);
    expect(Alimento('B', daquiA(0)).status, Status.atencao);
    expect(Alimento('C', daquiA(3)).status, Status.atencao);
    expect(Alimento('D', daquiA(4)).status, Status.emDia);
  });

  test('mantém os alimentos salvos ao abrir o app de novo', () async {
    // Armazenamento falso, em memória, só para o teste
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();

    final primeiraVez = AlimentosController();
    await primeiraVez.carregar();
    await primeiraVez.adicionar(Alimento('Queijo', daquiA(10)));

    final segundaVez = AlimentosController();
    await segundaVez.carregar();

    expect(segundaVez.alimentos.map((a) => a.nome), contains('Queijo'));
  });
}
