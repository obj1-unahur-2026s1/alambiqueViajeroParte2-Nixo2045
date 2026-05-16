import luke.*
import vehiculos.*
import lugares.*

object centroDeInscripcion {
    const vehiculosAnotados = []
    const vehiculosRechazados = []
    var ciudad = paris

    method ciudad() = ciudad
    method vehiculosAnotados() = vehiculosAnotados
    method vehiculosRechazados() = vehiculosRechazados
    
    method inscribirEnAnotados(unVehiculo) {vehiculosAnotados.add(unVehiculo)}
    method inscribirEnRechazados(unVehiculo) {vehiculosRechazados.add(unVehiculo)}

    method asignarVehiculo(unVehiculo) {
        if (unVehiculo.puedeFuncionar()) {
            self.inscribirEnAnotados(unVehiculo)
        }
        else {
            self.inscribirEnRechazados(unVehiculo)
        }
    }
    method cambiarCiudadDeCarrera(nuevaCiudad) {ciudad = nuevaCiudad}
    method replanificacion(nuevaCiudad) {
        self.cambiarCiudadDeCarrera(nuevaCiudad)
        self.verificarTodosLosAutos()
    }
    method verificarTodosLosAutos() {
        self.evaluarYAsignarAnotados()
        self.evaluarYAsignarRechazados()
    } 

    method evaluarYAsignarAnotados() {
        vehiculosAnotados.filter({ a => !a.puedeFuncionar() !self.ciudad().puedeLlegar(a) }).forEach({ a => self.asignarVehiculo(a)
                                                                        vehiculosAnotados.remove(a) 
                                                                    })      
    }
    method evaluarYAsignarRechazados() {
        vehiculosRechazados.filter({ a => a.puedeFuncionar() self.ciudad().puedeLlegar(a)}).forEach({ a => self.asignarVehiculo(a)
                                                                        vehiculosRechazados.remove(a) 
                                                                    })
    }
    method realizarCarrera() {
        vehiculosAnotados.forEach({a => a.viajarA(self.ciudad())})
    }
    method obtenerGanador() {
        return vehiculosAnotados.min({p => p.tiempo()})
    }


}

// Autos: Chatarra, AlambiqueVeloz, Antigualla, Convertible y Moto 