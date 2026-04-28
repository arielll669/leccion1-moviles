import 'package:flutter/material.dart';
import 'package:pry_atomic_leccion/controller/ejercicio_stats_controller.dart';

class EjercicioStatsView extends StatefulWidget {
  const EjercicioStatsView({Key? key}) : super(key: key);

  @override
  State<EjercicioStatsView> createState() => _EjercicioStatsViewState();
}

class _EjercicioStatsViewState extends State<EjercicioStatsView> {
  late EjercicioStatsController controller;
  int valorActual = 1;
  final TextEditingController inputController = TextEditingController();
  bool processoFinalizado = false;

  @override
  void initState() {
    super.initState();
    controller = EjercicioStatsController();
  }

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  void ingresarValor() {
    final valor = double.tryParse(inputController.text);

    if (valor == null) {
      _mostrarError('Por favor, ingrese un número válido');
      return;
    }

    // CONTROLLER
    controller.procesarValor(valorActual - 1, valor);
    inputController.clear();

    if (valorActual < 10) {
      setState(() {
        valorActual++;
      });
    } else {
      controller.finalizarProcesamiento();
      setState(() {
        processoFinalizado = true;
      });
    }
  }

  void _mostrarError(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  void reiniciar() {
    controller.resetear();
    inputController.clear();
    setState(() {
      valorActual = 1;
      processoFinalizado = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estadísticas de 10 Valores'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: !processoFinalizado ? _buildInputForm() : _buildResultados(),
        ),
      ),
    );
  }

  // --- Átomos ---
  Widget _atomoTitulo(String texto) {
    return Text(
      texto,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _atomoSubtitulo(String texto) {
    return Text(
      texto,
      style: const TextStyle(
        fontSize: 14,
        color: Colors.grey,
      ),
    );
  }

  // --- Moléculas ---
  Widget _moleculaInputField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _atomoSubtitulo('Ingrese el valor $valorActual:'),
        const SizedBox(height: 8),
        TextField(
          controller: inputController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            hintText: 'Ej: 5.5',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.grey[100],
          ),
          onSubmitted: (_) => ingresarValor(),
        ),
      ],
    );
  }

  Widget _moleculaBoton(String etiqueta, VoidCallback onPressed, Color color) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          etiqueta,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  Widget _moleculaResultadoItem(String titulo, dynamic valor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        border: Border.all(color: Colors.blue[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            titulo,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          Text(
            valor.toString(),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  // ---Organismos ---
  Widget _buildInputForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _atomoTitulo('Estadísticas de 10 Valores'),
        const SizedBox(height: 8),
        _atomoSubtitulo('Ingrese 10 valores para calcular estadísticas'),
        const SizedBox(height: 30),
        // Progreso
        LinearProgressIndicator(
          value: valorActual / 10,
          minHeight: 8,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation(Colors.blue[600]),
        ),
        const SizedBox(height: 20),
        Text(
          'Progreso: $valorActual/10',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 30),
        // INPUT FORM (Organismo)
        _moleculaInputField(),
        const SizedBox(height: 20),
        _moleculaBoton('Siguiente', ingresarValor, Colors.blue[600]!),
      ],
    );
  }

  Widget _buildResultados() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _atomoTitulo('Resultados Finales'),
        const SizedBox(height: 30),
        // RESULTS PANEL (Organismo)
        _moleculaResultadoItem(
          'Suma de valores:',
          controller.suma.toStringAsFixed(2),
        ),
        const SizedBox(height: 12),
        _moleculaResultadoItem(
          'Suma de cuadrados:',
          controller.sumaCuadrados.toStringAsFixed(2),
        ),
        const SizedBox(height: 12),
        _moleculaResultadoItem(
          'Promedio:',
          controller.promedio.toStringAsFixed(2),
        ),
        const SizedBox(height: 12),
        _moleculaResultadoItem(
          'Valor máximo:',
          controller.maximo.toStringAsFixed(2),
        ),
        const SizedBox(height: 12),
        _moleculaResultadoItem(
          'Valor mínimo:',
          controller.minimo.toStringAsFixed(2),
        ),
        const SizedBox(height: 30),
        _moleculaBoton('Reiniciar', reiniciar, Colors.green[600]!),
      ],
    );
  }
}
