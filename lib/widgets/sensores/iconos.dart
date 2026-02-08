import 'package:flutter/material.dart';

String GenerarIcono(String etiqueta){
  Icon icono;
  switch (etiqueta){
    case "cePlantas":
      {
        return "assets/speed.png";
      }
    case "ceTanque":{
      return  "assets/ce-meter.png";
    }
    case "humedadMedio":{
      return "assets/humidity-1.png";
    }
    case "luzMedio":{
      return "assets/brightness.png";
    }
    case "odPlantas":{
      return "assets/oxygen-saturation.png";
    }
    case "phPlantas":{
      return "assets/ph-meter.png";
    }
    case "phTanque":{
      return "assets/ph.png";
    }
    case "ds18b":{
      return "assets/humidity-sensor.png";
    }
    case "luz":{
      return "assets/brightness.png";
    }
    case "temperatura":{
      return "assets/warm.png";
    }
    default :{
      return "assets/metering.png";
    }
  }
}
String GenerarIconoSensores(String etiqueta){
  Icon icono;
  switch (etiqueta){
    case "cePlantas":
      {
        return "assets/speed.png";
      }
    case "conductividadElectrica":{
      return  "assets/ce-meter.png";
    }
    case "humedad":{
      return "assets/humidity-1.png";
    }
    case "lux":{
      return "assets/brightness.png";
    }
    case "oxigenoDisuelto":{
      return "assets/oxygen-saturation.png";
    }
    case "potencialHidrogeno":{
      return "assets/ph-meter.png";
    }
    case "phTanque":{
      return "assets/ph.png";
    }
    case "tempAgua":{
      return "assets/humidity-sensor.png";
    }
    case "luz":{
      return "assets/brightness.png";
    }
    case "tempMedio":{
      return "assets/warm.png";
    }
    default :{
      return "assets/metering.png";
    }
  }
}

String _GenerarValorAMostrar(String etiqueta, String valor){
  switch (etiqueta){
    case "temperatura":
      {
        return valor +" °C";
      }
    case "humedad":{
      return valor + " %";
    }
    case "luz":{
      return valor + " lux";
    }
    case "tempMedio":{
      return valor + " °C";
    }
    default :{
      return valor;
    }
  }
}