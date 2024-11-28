import 'package:flutter/material.dart';

String GenerarIcono(String etiqueta){
  Icon icono;
  switch (etiqueta){
    case "cePlantas":
      {
        return "assets/speed.png";
      }break;
    case "ceTanque":{
      return  "assets/ce-meter.png";
    }break;
    case "humedadMedio":{
      return "assets/humidity-1.png";
    }break;
    case "luzMedio":{
      return "assets/brightness.png";
    }break;
    case "odPlantas":{
      return "assets/oxygen-saturation.png";
    }break;
    case "phPlantas":{
      return "assets/ph-meter.png";
    }break;
    case "phTanque":{
      return "assets/ph.png";
    }break;
    case "ds18b":{
      return "assets/humidity-sensor.png";
    }break;
    case "luz":{
      return "assets/brightness.png";
    }break;
    case "temperatura":{
      return "assets/warm.png";
    }break;
    default :{
      return "assets/metering.png";
    }break;
  }
}
String GenerarIconoSensores(String etiqueta){
  Icon icono;
  switch (etiqueta){
    case "cePlantas":
      {
        return "assets/speed.png";
      }break;
    case "conductividadElectrica":{
      return  "assets/ce-meter.png";
    }break;
    case "humedad":{
      return "assets/humidity-1.png";
    }break;
    case "lux":{
      return "assets/brightness.png";
    }break;
    case "oxigenoDisuelto":{
      return "assets/oxygen-saturation.png";
    }break;
    case "potencialHidrogeno":{
      return "assets/ph-meter.png";
    }break;
    case "phTanque":{
      return "assets/ph.png";
    }break;
    case "tempAgua":{
      return "assets/humidity-sensor.png";
    }break;
    case "luz":{
      return "assets/brightness.png";
    }break;
    case "tempMedio":{
      return "assets/warm.png";
    }break;
    default :{
      return "assets/metering.png";
    }break;
  }
}

String _GenerarValorAMostrar(String etiqueta, String valor){
  switch (etiqueta){
    case "temperatura":
      {
        return valor +" °C";
      }break;
    case "humedad":{
      return valor + " %";
    }break;
    case "luz":{
      return valor + " lux";
    }break;
    case "tempMedio":{
      return valor + " °C";
    }break;
    default :{
      return valor;
    }break;
  }
}