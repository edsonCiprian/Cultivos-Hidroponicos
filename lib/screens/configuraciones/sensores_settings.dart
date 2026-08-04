import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/loading_indicator.dart';
import '../../widgets/sensores/iconos.dart';

class SensoresRange extends StatefulWidget {
  const SensoresRange({Key? key}) : super(key: key);

  static const sensorKeys = [
    'conductividadElectrica',
    'humedad',
    'lux',
    'oxigenoDisuelto',
    'potencialHidrogeno',
    'tempAgua',
  ];

  @override
  State<SensoresRange> createState() => _SensoresRangeState();
}

class _SensoresRangeState extends State<SensoresRange> {
  @override
  void initState() {
    super.initState();
    context
        .read<CrudFirestoreBloc>()
        .add(const ReadFirestoreCollectionSnapshot('ConfiguracionSistema', 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rango de Sensores', style: TextStyle(color: Colors.black)),
        backgroundColor: const Color(0xffd9eafc),
        elevation: 0,
      ),
      backgroundColor: const Color(0xffd9eafc),
      body: ListView(
        children: [
          const Card(
            elevation: 1,
            child: ListTile(
              title: Text('Modo de trabajo'),
              subtitle: Text('Manual/Automatico'),
              leading: Icon(Icons.radio_button_checked),
            ),
          ),
          BlocConsumer<CrudFirestoreBloc, CrudFirestoreState>(
            listenWhen: (previous, current) =>
                current is LoadedCrudFirestoreCollectionState,
            listener: (context, state) {
              if (state is LoadedCrudFirestoreCollectionState &&
                  state.crudCollection.isNotEmpty) {
                context.read<SensorRangeSettingsBloc>().add(
                      SensorRangeDocumentLoaded(state.crudCollection[0]),
                    );
              }
            },
            builder: (context, state) {
              if (state is LoadingCrudFirestoreState) {
                return LoadingIndicator();
              }
              if (state is LoadedCrudFirestoreCollectionState) {
                return BlocBuilder<SensorRangeSettingsBloc,
                    SensorRangeSettingsState>(
                  buildWhen: (previous, current) =>
                      previous.sensorRange != current.sensorRange,
                  builder: (context, rangeState) {
                    final sensorRange = rangeState.sensorRange;
                    if (sensorRange is! SensoresRangeSettings) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: SensoresRange.sensorKeys.length,
                      itemBuilder: (context, index) {
                        final key = SensoresRange.sensorKeys[index];
                        final range = sensorRange.rangeFor(key);
                        if (range == null) return const SizedBox.shrink();
                        return _sensorRangeCard(
                          key,
                          range.valorMinimo?.toString() ?? '0',
                          range.valorMaximo?.toString() ?? '0',
                          context,
                        );
                      },
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _sensorRangeCard(
    String name,
    String minvalueController,
    String maxvalueController,
    BuildContext context,
  ) {
    final iconoPath = GenerarIconoSensores(name);
    return Padding(
      padding: const EdgeInsets.only(top: 8, left: 15, right: 15),
      child: SizedBox(
        height: 110,
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: Colors.white70, width: 12),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Text(name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(iconoPath, height: 40, width: 40),
                  const Icon(FontAwesomeIcons.circleMinus,
                      color: Colors.blue, size: 20),
                  _sensorRangeValueBox(minvalueController),
                  const Icon(Icons.add_circle, color: Colors.blue, size: 25),
                  _sensorRangeValueBox(maxvalueController),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      opeDialog(
                          name, minvalueController, maxvalueController, context);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> opeDialog(
    String name,
    String minValue,
    String maxValue,
    BuildContext context,
  ) {
    final sensorRangeBloc = context.read<SensorRangeSettingsBloc>();
    final iconoPath = GenerarIconoSensores(name);
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: BlocProvider.value(
            value: sensorRangeBloc,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 360),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 18, 8, 18),
                    decoration: const BoxDecoration(
                      color: Color(0xffd9eafc),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 48,
                          width: 48,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Image.asset(iconoPath),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Editar rango',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.of(context, rootNavigator: true).pop();
                          },
                          icon: const Icon(Icons.close_rounded),
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Valor mínimo',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        MinValueForm(valueToShow: minValue, name: name),
                        const SizedBox(height: 16),
                        const Text(
                          'Valor máximo',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        MaxValueForm(valueToShow: maxValue, name: name),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.of(context, rootNavigator: true).pop();
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black54,
                              side: const BorderSide(color: Color(0xffd9eafc)),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(35),
                              ),
                            ),
                            child: const Text('Cancelar'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _SaveButton(itemName: name),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _sensorRangeValueBox(String controlador) {
    return SizedBox(
      width: 70,
      height: 30,
      child: TextField(
        controller: TextEditingController()..text = controlador,
        readOnly: true,
        textAlign: TextAlign.left,
        textAlignVertical: TextAlignVertical.center,
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  final String itemName;

  const _SaveButton({
    Key? key,
    required this.itemName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorRangeSettingsBloc, SensorRangeSettingsState>(
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) {
        if (state.status.isInProgress) {
          return const SizedBox(
            height: 48,
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          );
        }
        return ElevatedButton.icon(
          onPressed: () {
            context
                .read<SensorRangeSettingsBloc>()
                .add(SaveRangeSubmitted(itemName));
            Navigator.of(context, rootNavigator: true).pop();
          },
          icon: const Icon(Icons.save_rounded, size: 18),
          label: const Text('Guardar'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff03ae94),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(35),
            ),
          ),
        );
      },
    );
  }
}

InputDecoration _rangeInputDecoration({
  required String hintText,
  required Widget prefixIcon,
  String? errorText,
}) {
  return InputDecoration(
    filled: true,
    fillColor: const Color(0xffe4f5eb),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Color(0xff03ae94), width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
    ),
    hintText: hintText,
    hintStyle: const TextStyle(color: Colors.black38, fontSize: 14),
    prefixIcon: prefixIcon,
    errorText: errorText,
  );
}

class MinValueForm extends StatefulWidget {
  final String valueToShow;
  final String name;

  const MinValueForm({
    Key? key,
    required this.valueToShow,
    required this.name,
  }) : super(key: key);

  @override
  State<MinValueForm> createState() => _MinValueFormState();
}

class _MinValueFormState extends State<MinValueForm> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.valueToShow);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context
          .read<SensorRangeSettingsBloc>()
          .add(MinValueChanged(widget.valueToShow, widget.name));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorRangeSettingsBloc, SensorRangeSettingsState>(
      builder: (context, state) {
        return TextField(
          controller: _controller,
          maxLines: 1,
          textAlign: TextAlign.left,
          textAlignVertical: TextAlignVertical.center,
          decoration: _rangeInputDecoration(
            hintText: 'Valor mínimo',
            prefixIcon: const Icon(
              FontAwesomeIcons.circleMinus,
              size: 18,
              color: Color(0xff03ae94),
            ),
            errorText: state.minValue.isNotValid ? 'Dato incorrecto' : null,
          ),
          onChanged: (minValue) {
            context
                .read<SensorRangeSettingsBloc>()
                .add(MinValueChanged(minValue, widget.name));
          },
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        );
      },
    );
  }
}

class MaxValueForm extends StatefulWidget {
  final String name;
  final String valueToShow;
  const MaxValueForm({
    Key? key,
    required this.valueToShow,
    required this.name,
  }) : super(key: key);

  @override
  State<MaxValueForm> createState() => _MaxValueFormState();
}

class _MaxValueFormState extends State<MaxValueForm> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.valueToShow);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context
          .read<SensorRangeSettingsBloc>()
          .add(MaxValueChanged(widget.valueToShow, widget.name));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorRangeSettingsBloc, SensorRangeSettingsState>(
      builder: (context, state) {
        return TextField(
          controller: _controller,
          maxLines: 1,
          textAlign: TextAlign.left,
          textAlignVertical: TextAlignVertical.center,
          decoration: _rangeInputDecoration(
            hintText: 'Valor máximo',
            prefixIcon: const Icon(
              Icons.add_circle,
              size: 22,
              color: Color(0xff03ae94),
            ),
            errorText: state.maxValue.isNotValid ? 'Dato incorrecto' : null,
          ),
          onChanged: (maxValue) {
            context
                .read<SensorRangeSettingsBloc>()
                .add(MaxValueChanged(maxValue, widget.name));
          },
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        );
      },
    );
  }
}
