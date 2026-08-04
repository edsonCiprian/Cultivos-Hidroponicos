import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:realtime_repository/realtime_repository.dart';

class SensorItemsTest extends StatefulWidget {
  final Sensores germinadorCollection;

  const SensorItemsTest({
    Key? key,
    required this.germinadorCollection,
  }) : super(key: key);

  @override
  State<SensorItemsTest> createState() => _SensorItemsTestState();
}

class _SensorItemsTestState extends State<SensorItemsTest> {
  Map<String, Map<String, double>> _ranges = const {};
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    try {
      final raw =
          await rootBundle.loadString('assets/json/configuracion.json');
      final decoded = jsonDecode(raw);
      final Map<String, dynamic> data = decoded is List
          ? Map<String, dynamic>.from(decoded.first as Map)
          : Map<String, dynamic>.from(decoded as Map);

      final ranges = <String, Map<String, double>>{};
      for (final entry in data.entries) {
        final value = entry.value;
        if (value is Map) {
          final map = Map<String, dynamic>.from(value);
          final min = (map['min_value'] as num?)?.toDouble();
          final max = (map['max_value'] as num?)?.toDouble();
          if (min != null && max != null) {
            ranges[entry.key] = {'min': min, 'max': max};
          }
        }
      }

      if (!mounted) return;
      setState(() {
        _ranges = ranges;
        _loaded = true;
      });
    } catch (e) {
      // Fallback con los mismos rangos del JSON si el asset no carga.
      if (!mounted) return;
      setState(() {
        _ranges = {
          'conductividadElectrica': {'min': 1500, 'max': 2000},
          'humedad': {'min': 50, 'max': 70},
          'lux': {'min': 10000, 'max': 30000},
          'oxigenoDisuelto': {'min': 3, 'max': 9},
          'potencialHidrogeno': {'min': 5.5, 'max': 6.5},
          'tempAgua': {'min': 18, 'max': 25},
        };
        _loaded = true;
      });
    }
  }

  /// Mapea el campo del sensor al key del JSON de configuración.
  String? _configKeyFor(String sensorKey) {
    switch (sensorKey) {
      case 'temperatura':
      case 'tempMedio':
      case 'tempAgua':
        return 'tempAgua';
      case 'luz':
        return 'lux';
      case 'potencialHidrogeno':
      case 'oxigenoDisuelto':
      case 'conductividadElectrica':
      case 'humedad':
        return sensorKey;
      default:
        return null;
    }
  }

  bool _isOutOfRange(String sensorKey, dynamic valor) {
    final configKey = _configKeyFor(sensorKey);
    if (configKey == null) return false;
    final range = _ranges[configKey];
    if (range == null) return false;

    final number = valor is num
        ? valor.toDouble()
        : double.tryParse(valor?.toString().replaceAll(',', '.') ?? '');
    if (number == null) return false;
    return number < range['min']! || number > range['max']!;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: Key('__germinador_item_${widget.germinadorCollection.id}'),
      child: _generarListaVariablesFisicas(widget.germinadorCollection),
    );
  }

  Widget _generarListaVariablesFisicas(Sensores germinadorCollection) {
    final germinadorMap =
        germinadorCollection.toEntity().toDocument() as Map;
    return Column(
      children: _createSensorLabel(germinadorMap),
    );
  }

  List<Widget> _createSensorLabel(Map germinadorData) {
    final childs = <Widget>[];
    germinadorData.forEach((key, value) {
      if (key != 'id') {
        childs.add(_sensorItem(key.toString(), value));
      }
    });
    return childs;
  }

  Widget _sensorItem(String name, dynamic valor) {
    final iconoDeSensor = _verificarRegistro(name);
    final newValueToShow = _generarValorAMostrar(name, valor);
    final outOfRange = _loaded && _isOutOfRange(name, valor);

    return ListTile(
      leading: iconoDeSensor,
      title: Text(
        newValueToShow,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16.0,
          color: outOfRange ? Colors.red.shade700 : Colors.black,
        ),
      ),
      subtitle: Text(_etiquetaLegible(name)),
      trailing: outOfRange
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.red.shade300),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.warning_amber_rounded,
                      size: 16, color: Colors.red.shade700),
                  const SizedBox(width: 4),
                  Text(
                    'Alerta',
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            )
          : null,
    );
  }

  String _etiquetaLegible(String etiqueta) {
    switch (etiqueta) {
      case 'timestamp':
      case 'timeStamp':
        return 'Fecha / Hora';
      case 'potencialHidrogeno':
        return 'pH';
      case 'oxigenoDisuelto':
        return 'Oxígeno disuelto';
      case 'conductividadElectrica':
        return 'Conductividad eléctrica';
      case 'estadoPlanta':
        return 'Estado';
      case 'temperatura':
        return 'Temperatura';
      default:
        return etiqueta;
    }
  }

  Icon _verificarRegistro(String etiqueta) {
    const size = 28.0;
    switch (etiqueta) {
      case 'temperatura':
      case 'tempAgua':
      case 'tempMedio':
        return const Icon(FontAwesomeIcons.temperatureHigh,
            size: size, color: Colors.lightBlueAccent);
      case 'humedad':
        return const Icon(FontAwesomeIcons.thermometerEmpty,
            size: size, color: Colors.blueGrey);
      case 'luz':
        return const Icon(FontAwesomeIcons.sun, size: size, color: Colors.amber);
      case 'timestamp':
      case 'timeStamp':
        return const Icon(Icons.watch_later_outlined,
            size: size, color: Color(0xff03ae94));
      case 'potencialHidrogeno':
        return const Icon(Icons.science, size: size, color: Colors.teal);
      case 'oxigenoDisuelto':
        return const Icon(Icons.water_drop, size: size, color: Colors.blue);
      case 'conductividadElectrica':
        return const Icon(Icons.bolt, size: size, color: Colors.orange);
      case 'estadoPlanta':
        return const Icon(Icons.yard, size: size, color: Colors.green);
      default:
        return const Icon(Icons.sensors, size: size);
    }
  }

  String _generarValorAMostrar(String etiqueta, dynamic valor) {
    switch (etiqueta) {
      case 'timestamp':
      case 'timeStamp':
        return _formatearTimestamp(valor);
      case 'temperatura':
      case 'tempMedio':
      case 'tempAgua':
        return '${_numero(valor)} °C';
      case 'humedad':
        return '${_numero(valor)} %';
      case 'luz':
        return '${_numero(valor)} lux';
      case 'potencialHidrogeno':
        return _numero(valor);
      case 'oxigenoDisuelto':
        return _numero(valor);
      case 'conductividadElectrica':
        return _numero(valor);
      case 'estadoPlanta':
        if (valor == true || valor?.toString().toLowerCase() == 'true') {
          return 'Bien';
        }
        return 'Alerta';
      default:
        return valor?.toString() ?? '--';
    }
  }

  String _numero(dynamic valor) {
    if (valor is num) {
      return valor.toStringAsFixed(valor % 1 == 0 ? 0 : 2);
    }
    final parsed = double.tryParse(valor?.toString() ?? '');
    if (parsed == null) return valor?.toString() ?? '--';
    return parsed.toStringAsFixed(parsed % 1 == 0 ? 0 : 2);
  }

  String _formatearTimestamp(dynamic valor) {
    DateTime? date;
    if (valor is Timestamp) {
      date = valor.toDate();
    } else if (valor is DateTime) {
      date = valor;
    } else if (valor is String) {
      date = DateTime.tryParse(valor);
    } else if (valor != null) {
      final asString = valor.toString();
      final match = RegExp(r'seconds=(\d+)').firstMatch(asString);
      if (match != null) {
        date = DateTime.fromMillisecondsSinceEpoch(
          int.parse(match.group(1)!) * 1000,
        );
      }
    }

    if (date == null) return valor?.toString() ?? '--';

    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(date.day)}/${two(date.month)}/${date.year} '
        '${two(date.hour)}:${two(date.minute)}:${two(date.second)}';
  }
}
