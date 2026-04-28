class EjercicioStatsModel {
  List<double> valores = List<double>.filled(10, 0);
  double suma = 0;
  double sumaCuad = 0;
  double promedio = 0;
  double max = double.negativeInfinity;
  double min = double.infinity;

  EjercicioStatsModel() {
    inicializar();
  }

  void inicializar() {
    valores = List<double>.filled(10, 0);
    suma = 0;
    sumaCuad = 0;
    promedio = 0;
    max = double.negativeInfinity;
    min = double.infinity;
  }

  void agregarValor(int indice, double valor) {
    valores[indice] = valor;
    
    suma = suma + valor;
    sumaCuad = sumaCuad + (valor * valor);

    if (valor > max) {
      max = valor;
    }

    if (valor < min) {
      min = valor;
    }
  }

  void calcularPromedio() {
    promedio = suma / 10;
  }

  void reset() {
    inicializar();
  }
}
