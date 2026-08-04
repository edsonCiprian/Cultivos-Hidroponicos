import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';

import '../../bloc/blocs.dart';

class GraficoReportes extends StatelessWidget {
  const GraficoReportes({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectReportBloc, SelectReportState>(
      builder: (context, state) {
        final path =
            state is ListaDeReportesCargado ? state.path : 'plantas';
        return _TemperaturaChart(path: path);
      },
    );
  }
}

class _TemperaturaChart extends StatelessWidget {
  final String path;

  const _TemperaturaChart({required this.path});

  @override
  Widget build(BuildContext context) {
    final repository = RtdbSensoresRepository();

    return Container(
      height: 240,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.fromLTRB(12, 14, 16, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 8, bottom: 8),
            child: Text(
              'Temperatura (hoy)',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<List<Sensores>>(
              stream: repository.sensoresDataByDay(path),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xff03ae94),
                      strokeWidth: 2,
                    ),
                  );
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'No se pudo cargar el gráfico',
                      style: TextStyle(color: Colors.red[400], fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                final spots = _buildSpots(snapshot.data ?? const []);
                if (spots.isEmpty) {
                  return const Center(
                    child: Text(
                      'Sin datos de temperatura para hoy',
                      style: TextStyle(color: Colors.black54),
                    ),
                  );
                }

                final maxY = spots.map((s) => s.y).reduce((a, b) => a > b ? a : b);
                final minY = spots.map((s) => s.y).reduce((a, b) => a < b ? a : b);
                final yPadding = ((maxY - minY).abs() * 0.15).clamp(0.5, 5.0);

                return LineChart(
                  LineChartData(
                    minX: 0,
                    maxX: 24,
                    minY: minY - yPadding,
                    maxY: maxY + yPadding,
                    clipData: const FlClipData.all(),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: true,
                      horizontalInterval:
                          ((maxY - minY) / 4).clamp(0.5, 10.0),
                      verticalInterval: 4,
                      getDrawingHorizontalLine: (value) => FlLine(
                        color: Colors.grey.withValues(alpha: 0.2),
                        strokeWidth: 1,
                      ),
                      getDrawingVerticalLine: (value) => FlLine(
                        color: Colors.grey.withValues(alpha: 0.15),
                        strokeWidth: 1,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        axisNameWidget: const Text(
                          'Hora del día',
                          style: TextStyle(fontSize: 11, color: Colors.black54),
                        ),
                        axisNameSize: 18,
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 22,
                          interval: 4,
                          getTitlesWidget: (value, meta) {
                            if (value < 0 || value > 24) {
                              return const SizedBox.shrink();
                            }
                            final hour = value.toInt();
                            if (hour % 4 != 0 && hour != 24) {
                              return const SizedBox.shrink();
                            }
                            return Text(
                              '${hour.toString().padLeft(2, '0')}:00',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.black54,
                              ),
                            );
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        axisNameWidget: const Text(
                          '°C',
                          style: TextStyle(fontSize: 11, color: Colors.black54),
                        ),
                        axisNameSize: 16,
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 42,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              value.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.black54,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: Border.all(
                        color: Colors.grey.withValues(alpha: 0.25),
                      ),
                    ),
                    lineTouchData: LineTouchData(
                      handleBuiltInTouches: true,
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipItems: (touchedSpots) {
                          return touchedSpots.map((spot) {
                            final hour = spot.x.floor();
                            final minute =
                                ((spot.x - hour) * 60).round().clamp(0, 59);
                            final time =
                                '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
                            return LineTooltipItem(
                              '$time\nTemp: ${spot.y.toStringAsFixed(1)} °C',
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            );
                          }).toList();
                        },
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        curveSmoothness: 0.25,
                        color: const Color(0xff03ae94),
                        barWidth: 3,
                        isStrokeCapRound: true,
                        dotData: FlDotData(
                          show: spots.length <= 24,
                          getDotPainter: (spot, percent, bar, index) {
                            return FlDotCirclePainter(
                              radius: 3.5,
                              color: Colors.white,
                              strokeWidth: 2,
                              strokeColor: const Color(0xff03ae94),
                            );
                          },
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          color: const Color(0xff03ae94).withValues(alpha: 0.12),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<FlSpot> _buildSpots(List<Sensores> data) {
    final points = <FlSpot>[];

    for (final item in data) {
      final temperatura = _extractTemperatura(item);
      final ts = _extractTimestamp(item);
      if (temperatura == null || ts == null) continue;
      // Ignora valores por defecto inválidos del modelo (-1)
      if (temperatura < 0) continue;

      final date = ts.toDate();
      final hourOfDay = date.hour + (date.minute / 60.0) + (date.second / 3600.0);
      points.add(FlSpot(hourOfDay, temperatura));
    }

    points.sort((a, b) => a.x.compareTo(b.x));
    return points;
  }

  double? _extractTemperatura(Sensores item) {
    if (item.temperatura > 0) return item.temperatura;
    final doc = item.toEntity().toDocument();
    final raw = doc['temperatura'];
    if (raw is num) return raw.toDouble();
    return double.tryParse(raw?.toString() ?? '');
  }

  Timestamp? _extractTimestamp(Sensores item) {
    if (item is Plantas) return item.timestamp;
    if (item is Tanque) return item.timestamp;
    final doc = item.toEntity().toDocument();
    final raw = doc['timestamp'] ?? doc['timeStamp'];
    if (raw is Timestamp) return raw;
    return null;
  }
}
