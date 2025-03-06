import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydro_app/bloc/censar_datos/censar_datos_bloc.dart';
import 'package:realtime_repository/src/entities/app_request/peticiones_app_entity.dart';

class CensarDatosButton extends StatelessWidget{
  final PeticionesAppEntity censarDatos;
  const CensarDatosButton({super.key, required this.censarDatos});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CensarDatosBloc, CensarDatosState>(
      listener: (context, state) {
        if (state is CensarDatosError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        } else if (state is CensarDatosSaved) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Datos censados correctamente')),
          );
        }
      },
      builder: (context, state){
        return ElevatedButton(
          onPressed: state is CensarDatosSaving
            ? null
            :() => context.read<CensarDatosBloc>().add(SaveDatosCensados(censarDatos)),
          child: state is CensarDatosSaving
            ? const CircularProgressIndicator()
            :const Text('Guardar en Firebase'),
        );
      }
    );
/*
    return TextButton(
      onPressed: () => context.read<CensarDatosBloc>().add(SaveDatosCensados(censarDatos)),
      style: TextButton.styleFrom(
        minimumSize: Size(40,10),
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.green, width: 2),
          borderRadius: BorderRadius.circular(25),
        )
      ),
      child: const Text('Censar'),
    );*/
  }
}