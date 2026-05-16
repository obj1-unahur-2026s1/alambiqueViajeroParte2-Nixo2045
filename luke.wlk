import lugares.*
import vehiculos.*

object luke{
    var cantidadViajes = 0
    var recuerdo = "Mate"
    var vehiculo = alambiqueVeloz

    method cantidadViajes() = cantidadViajes 

    method viajar(lugar){
        if (lugar.puedeLlegar(vehiculo)) {
            cantidadViajes = cantidadViajes + 1
            recuerdo = lugar.recuerdoTipico()
            vehiculo.desgaste()
        }
    }
    method recuerdo() = recuerdo
    method cambiarRecuerdo(pais) {recuerdo = pais.recuerdoTipico()}
    method cambiarVehiculo(nuevoVehiculo) {vehiculo = nuevoVehiculo}
}