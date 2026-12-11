
import 'cliente.dart';

class Celular {
  final int _idCelular;
  String marca;
  String modelo;
  String imei;
  String numeroSerie;
  String estadoConservacao;
  Cliente? cliente;

  Celular({
    required int idCelular,
    required this.marca,
    required this.modelo,
    required this.imei,
    required this.numeroSerie,
    required this.estadoConservacao,
    this.cliente,
  }) : _idCelular = idCelular;

  int get idCelular => _idCelular;

  String get nomeCliente => cliente?.nome ?? 'Cliente não informado';

  bool imeiValido() => imei.trim().isNotEmpty;

  Map<String, dynamic> toMap() {
    return {
      'idCelular': _idCelular,
      'marca': marca,
      'modelo': modelo,
      'imei': imei,
      'numeroSerie': numeroSerie,
      'estadoConservacao': estadoConservacao,
    };
  }

  factory Celular.fromMap(Map<String, dynamic> map) {
    return Celular(
      idCelular: map['idCelular'],
      marca: map['marca'],
      modelo: map['modelo'],
      imei: map['imei'],
      numeroSerie: map['numeroSerie'],
      estadoConservacao: map['estadoConservacao'],
    );
  }

  @override
  String toString() {
    return 'Celular{'
        'idCelular: $_idCelular, '
        'marca: $marca, '
        'modelo: $modelo, '
        'imei: $imei, '
        'numeroSerie: $numeroSerie, '
        'estadoConservacao: $estadoConservacao, '
        'cliente: $nomeCliente'
        '}';
  }
}
