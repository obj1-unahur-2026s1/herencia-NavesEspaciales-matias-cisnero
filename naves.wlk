class Nave {
  var velocidad = 0
  var direccion = 0
  var combustible = 0
  
  method acelerar(cuanto) {
    velocidad = (velocidad + cuanto).min(100000)
  }
  method desacelerar(cuanto) {
    velocidad = (velocidad - cuanto).max(0)
  }
  
  method irHaciaElSol() {
    direccion = 10
  }
  method escaparDelSol() {
    direccion = -10
  }
  method ponerseParaleloAlSol() {
    direccion = 0
  }
  
  method acercarseUnPocoAlSol() {
    direccion = (direccion + 1).min(10)
  }
  method alejarseUnPocoDelSol() {
    direccion = (direccion - 1).max(-10)
  }
  
  method cargarCombustible(cantidad) {
    combustible += cantidad
  }
  method descargarCombustible(cantidad) {
    combustible = (combustible - cantidad).max(0)
  }
  
  method prepararViaje() {
    self.cargarCombustible(30000)
    self.acelerar(5000)
  }
  
  method estaTranquila() {
    return combustible >= 4000
    && velocidad <= 12000
    && self.condicionAdicional()
  }
  method condicionAdicional()
  
  method recibirAmenaza() {
    self.escapar()
    self.avisar()
  }
  method escapar()
  method avisar()
  
  method estaDeRelajo() {
    return self.estaTranquila() && self.tienePocaActividad()
  }
  method tienePocaActividad() {
    return true
  }
}

class NaveBaliza inherits Nave {
  var baliza
  var cambioDeColor = false
  
  method baliza() {
    return baliza
  }
  method cambiarColorDeBaliza(colorNuevo) {
    baliza = colorNuevo
    cambioDeColor = true
  }
  
  override method prepararViaje() {
    super()
    self.cambiarColorDeBaliza("verde")
    self.ponerseParaleloAlSol()
  }
  override method condicionAdicional() {
    return baliza != "rojo"
  }
  
  override method escapar() {
    self.irHaciaElSol()
  }
  override method avisar() {
    self.cambiarColorDeBaliza("rojo")
  }
  
  override method tienePocaActividad() {
    return !cambioDeColor
  }
}

class NaveDePasajero inherits Nave {
  const pasajeros
  var comida
  var bebida
  var racionesServidas = 0
  
  method cargarComida(cantidad) {
    comida += cantidad
    racionesServidas += cantidad
  }
  method descargarComida(cantidad) {
    comida = (comida - cantidad).max(0)
  }
  method cargarBebida(cantidad) {
    bebida += cantidad
    racionesServidas += cantidad
  }
  method descargarBebida(cantidad) {
    bebida = (bebida - cantidad).max(0)
  }
  
  override method prepararViaje() {
    super()
    self.cargarComida(4 * pasajeros)
    self.cargarBebida(6 * pasajeros)
    self.acercarseUnPocoAlSol()
  }
  override method condicionAdicional() {
    return true
  }
  
  override method escapar() {
    self.acelerar(velocidad)
  }
  override method avisar() {
    self.descargarComida(pasajeros)
    self.descargarBebida(pasajeros * 2)
  }
  
  override method tienePocaActividad() {
    return racionesServidas < 50
  }
}

class NaveDeCombate inherits Nave {
  var estaVisible = true
  var misilesDesplegados = false
  const mensajes = []
  
  method ponerseVisible() {
    estaVisible = true
  }
  method ponerseInvisible() {
    estaVisible = false
  }
  method estaInvisible() {
    return !estaVisible
  }
  
  method desplegarMisiles() {
    misilesDesplegados = true
  }
  method replegarMisiles() {
    misilesDesplegados = false
  }
  method misilesDesplegados() {
    return misilesDesplegados
  }
  
  method emitirMensaje(mensaje) {
    mensajes.add(mensaje)
  }
  method mensajesEmitidos() {
    return mensajes
  }
  method primerMensajeEmitido() {
    return mensajes.first()
  }
  method ultimoMensajeEmitido() {
    return mensajes.last()
  }
  method esEscueta() {
    return !mensajes.any({ m => m.lenght() > 30 })
  }
  method emitioMensaje(mensaje) {
    return mensajes.contains(mensaje)
  }
  
  override method prepararViaje() {
    super()
    self.ponerseVisible()
    self.misilesDesplegados()
    self.acelerar(15000)
    self.emitirMensaje("Saliendo en misión")
  }
  override method condicionAdicional() {
    return !misilesDesplegados
  }
  
  override method escapar() {
    self.acercarseUnPocoAlSol()
    self.acercarseUnPocoAlSol()
  }
  override method avisar() {
    self.emitirMensaje("Amenaza recibida")
  }
}

class NaveHospital inherits NaveDePasajero {
  var tienePreparadosQuirofanos = false
  
  method tienePreparadosQuirofanos() {
    return tienePreparadosQuirofanos
  }
  method prepararQuirofanos() {
    tienePreparadosQuirofanos = true
  }
  method inhabilitarQuirofanos() {
    tienePreparadosQuirofanos = false
  }
  override method condicionAdicional() {
    return !tienePreparadosQuirofanos
  }
  
  override method recibirAmenaza() {
    super()
    self.prepararQuirofanos()
  }
}

class NaveSigilosa inherits NaveDeCombate {
  override method condicionAdicional() {
    return super() && estaVisible
  }
  
  override method escapar() {
    super()
    self.desplegarMisiles()
    self.ponerseInvisible()
  }
}


