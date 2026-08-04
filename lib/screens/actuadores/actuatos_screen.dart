import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/loading_indicator.dart';

class ActuatorsGridView extends StatefulWidget {
  const ActuatorsGridView({Key? key}) : super(key: key);

  @override
  State<ActuatorsGridView> createState() => _ActuatorsGridViewState();
}

class _ActuatorsGridViewState extends State<ActuatorsGridView>
    with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    super.initState();
    controller = TabController(length: 2, vsync: this);
    context
        .read<CrudFirestoreBloc>()
        .add(const ReadFirestoreDocument('hidroponico', 'Actuadores'));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Estado de Actuadores',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: const Color(0xffd9eafc),
        elevation: 0,
        centerTitle: true,
        bottom: TabBar(
          isScrollable: true,
          controller: controller,
          padding: const EdgeInsets.all(5),
          indicatorWeight: 2.5,
          indicatorSize: TabBarIndicatorSize.label,
          indicatorPadding: const EdgeInsets.all(5.0),
          indicatorColor: const Color(0xff03ae94),
          labelColor: Colors.black,
          onTap: (value) {
            if (value == 0) {
              context
                  .read<CrudFirestoreBloc>()
                  .add(const ReadFirestoreDocument('hidroponico', 'Actuadores'));
            } else if (value == 1) {
              context
                  .read<CrudFirestoreBloc>()
                  .add(const ReadFirestoreDocument('germinador', 'Actuadores'));
            }
          },
          tabs: const <Widget>[
            Tab(text: 'Hidroponico'),
            Tab(text: 'Germinador'),
          ],
        ),
      ),
      body: BlocBuilder<CrudFirestoreBloc, CrudFirestoreState>(
        builder: (context, state) {
          if (state is LoadingCrudFirestoreState) {
            return LoadingIndicator();
          }
          if (state is LoadedCrudFirestoreState) {
            return Container(
              color: const Color(0xffd9eafc),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                padding: const EdgeInsets.all(10),
                children: _generarListaDeCards(state.crudCollection),
              ),
            );
          }
          if (state is FailLoadingCrudFirestoreState) {
            return const Center(
              child: Text('No se pudo cargar el estado de actuadores'),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

List<Widget> _generarListaDeCards(GenericCollection collection) {
  final data = collection.toEntity().toDocument();
  final childs = <Widget>[];

  data.forEach((key, value) {
    if (key == 'id' ||
        key == 'timestamp' ||
        key == 'timeStamp' ||
        key == 'mensaje') {
      return;
    }
    childs.add(_ActuatorCard(
      name: key.toString(),
      isOn: value == true || value?.toString().toLowerCase() == 'true',
    ));
  });
  return childs;
}

class _ActuatorCard extends StatelessWidget {
  final String name;
  final bool isOn;

  const _ActuatorCard({
    required this.name,
    required this.isOn,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.white70, width: 12),
        borderRadius: BorderRadius.circular(35),
      ),
      color: Colors.white,
      margin: const EdgeInsets.all(15),
      elevation: 20,
      child: SizedBox(
        width: 120,
        height: 120,
        child: Column(
          children: <Widget>[
            Container(
              height: 40,
              width: 40,
              margin: const EdgeInsets.all(15),
              alignment: Alignment.bottomLeft,
              child: Icon(
                _iconForActuator(name),
                size: 32,
                color: isOn ? const Color(0xff03ae94) : Colors.black45,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 20, right: 12),
              alignment: Alignment.centerLeft,
              child: Text(
                _labelForActuator(name),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                  color: Colors.black,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 20),
              alignment: Alignment.centerLeft,
              child: Switch(
                value: isOn,
                activeColor: const Color(0xff03ae94),
                inactiveTrackColor: Colors.red.shade200,
                onChanged: (_) {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _labelForActuator(String key) {
  switch (key) {
    case 'bombaA':
      return 'Bomba A';
    case 'bombaB':
      return 'Bomba B';
    case 'bombaC':
      return 'Bomba C';
    case 'bombaAcidoA':
      return 'Bomba ácido A';
    case 'bombaAcidoB':
      return 'Bomba ácido B';
    case 'electrobomba':
      return 'Electrobomba';
    case 'solenoide':
      return 'Solenoide';
    default:
      return key;
  }
}

IconData _iconForActuator(String key) {
  switch (key) {
    case 'bombaA':
    case 'bombaB':
    case 'bombaC':
    case 'electrobomba':
      return Icons.water_drop;
    case 'bombaAcidoA':
    case 'bombaAcidoB':
      return Icons.science;
    case 'solenoide':
      return Icons.settings_input_component;
    default:
      return Icons.electrical_services;
  }
}
