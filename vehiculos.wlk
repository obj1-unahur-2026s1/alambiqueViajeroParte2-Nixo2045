object alambiqueVeloz {
    var rapido = true
    var combustible = 20
    const consumoPorViaje = 10
    var patente = "AB123JK"
    var tiempo = 0
    method tiempo() = tiempo
    method sumarTiempo(cantidad) {tiempo += cantidad}
    method viajarA(ciudad) { 
        tiempo + ciudad.tiempoDeCruce()
        self.desgaste()
    }
    method puedeFuncionar() = combustible >= consumoPorViaje
    method desgaste() {
        combustible = combustible - consumoPorViaje
    }
    method rapido() = rapido
    method patenteValida() = patente.head() == "A"
}

object antigualla {
    var gangsters = 7
    var tiempo = 0
    method tiempo() = tiempo
    method viajarA(ciudad) { 
        tiempo + ciudad.tiempoDeCruce()
        self.desgaste()
    }
    method sumarTiempo(cantidad) {tiempo += cantidad}
    method puedeFuncionar() = gangsters.even()
    method rapido() = gangsters > 6
    method desgaste(){
        gangsters = gangsters -1
    }
    method patenteValida() = chatarra.rapido() 

}
object chatarra {
    var cañones = 10
    var municiones = "ACME"
    var tiempo = 0
    method tiempo() = tiempo
    method sumarTiempo(cantidad) {tiempo += cantidad}
    method viajarA(ciudad) { 
        tiempo + ciudad.tiempoDeCruce()
        self.desgaste()
    }
    method puedeFuncionar() = municiones == "ACME" and cañones.between(6,12)
    method rapido() = municiones.size() < cañones
    method desgaste(){
        cañones = (cañones / 2).roundUp(0)
        if (cañones < 5 )
          municiones = municiones + " Obsoleto"
    }
    method patenteValida() = municiones.take(4) == "ACME" 
    method cañones() = cañones

}

object convertible{
    var convertido = antigualla
    var tiempo = 0
    method tiempo() = tiempo
    method sumarTiempo(cantidad) {tiempo += cantidad}
    method viajarA(ciudad) { 
        tiempo + ciudad.tiempoDeCruce()
        self.desgaste()
    }
    method puedeFuncionar() = convertido.puedeFuncionar() 
    method rapido() = convertido.rapido()
    method desgaste(){
        convertido.desgaste()
    }
    method convertir(vehiculo){
        convertido = vehiculo
    }
    method patenteValida() = convertido.patenteValida()
 
}

object moto{
    var tiempo = 0
    method tiempo() = tiempo
    method sumarTiempo(cantidad) {tiempo += cantidad}
    method viajarA(ciudad) { 
        tiempo + ciudad.tiempoDeCruce()
        self.desgaste()
    }
    method rapido() = true
    method puedeFuncionar() = not self.rapido()
    method desgaste() { }
    method patenteValida() = false
}

object antiguallaBlindada {
    const gangsters = ["Pepe", "Carlos", "Messi", "Higuain", "Maradona", "MichaelJackson", "Pablo"]
    
    var tiempo = 0
    var velocidad = 7
    method tiempo() = tiempo
    method sumarTiempo(cantidad) {tiempo += cantidad}
    method viajarA(ciudad) { 
        tiempo + ciudad.tiempoDeCruce()
        self.desgaste()
    }
    method velocidad() {velocidad = gangsters.size()}
    method rapido() = velocidad >= 5
    method puedeFuncionar() = self.rapido()
    method desgaste() { }
    method patenteValida() = true

    method subirGangster(gangster) { gangsters.add(gangster) }
    method bajarGangaster(gangster) { gangsters.remove(gangster) }
}

object autoTramposo {
    var tiempo = 0
    method tiempo() = tiempo
    method sumarTiempo(cantidad) {tiempo += cantidad}
    method viajarA(ciudad) { 
        tiempo + ciudad.tiempoDeCruce() + 50
        self.desgaste()
    }
    method rapido() = true
    method puedeFuncionar() = self.rapido()
    method desgaste() { }
    method patenteValida() = true
}

object autoTransformador {
    var formaActual = moto
    method formaActual() = formaActual
    method cambiarForma(nuevaForma) {formaActual = nuevaForma}
    method tiempo() = self.formaActual().tiempo()
    method viajarA(ciudad) = self.formaActual().viajar(ciudad)
    method rapido() = self.formaActual().rapido()
    method puedeFuncionar() = self.rapido()
    method desgaste() {self.formaActual().desgaste()}
    method patenteValida() = self.formaActual().patenteValida()
}