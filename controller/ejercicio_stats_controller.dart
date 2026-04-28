import 'package:pry_atomic_leccion/model/ejercicio_stats_model.dart';

class EjercicioStatsController {
  // Instancia del modelo
  late EjercicioStatsModel model;

  EjercicioStatsController() {
    model = EjercicioStatsModel();
  }

  void procesarValor(int indice, double valor) {
    model.agregarValor(indice, valor);
  }

  void finalizarProcesamiento() {
    model.calcularPromedio();
  }

  double get suma => model.suma;
  double get sumaCuadrados => model.sumaCuad;
  double get promedio => model.promedio;
  double get maximo => model.max;
  double get minimo => model.min;

  void resetear() {
    model.reset();
  }
}
