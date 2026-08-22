/** First Wollok example */
object paquete {
	var pago = false
	var destino = null
	method precio(destinoo){
		 return destinoo.precio()
	}
	method pago(){
		return pago
	}
	method pagado(){
		pago = true
	}
	method destinoNuevo(destinoo){
		destino = destinoo
	}
	method destino(){
		return destino
	}
	method puedeEntregar(mensajero){
		 self.pago() and destino.dejaPasar(mensajero)
		 return self.pago() and destino.dejaPasar(mensajero)
	}
	
}

object matrix{
	var precio = 500
	method precio(){
		return precio
	}
	method dejaPasar(mensajero){
		 return mensajero.puedeLlamar()
	}
}

object brooklyn{
	var precio = 150
	method precio(){
		return precio
	}
	method dejaPasar(mensajero){
		return mensajero.peso() <= 1000
	}
}

object jean{
	var peso = 65
	const puedeLlamar = true
	method puedeLlamar(){
		return puedeLlamar
	}
	method peso(){
		return peso
	}
}

object neo{
	var peso = 0
	var puedeLlamar = false
	var credito = true
	method puedeLlamar(){
		puedeLlamar = credito
		return puedeLlamar
	}
	method sinCredito(){
		credito = false
	}
}

object sara{
	var peso = 0
	var vehiculo = null
	const puedeLlamar = false
	method peso(){
		peso = peso + vehiculo.peso()
		return peso
	}
	method pesoPropio(kg){
		peso = kg
	}
	method viajaEnMoto(){
		vehiculo = moto
	}
	method viajaEnCamion(){
		vehiculo = camion
	
	}
	method vehiculo(){
		return vehiculo
	}
}

object moto{
	var peso = 100
	method peso(){
		return peso
	}
}
object camion{
	var peso = 0
	method pesoConAcoplado(acoplados){
		if (acoplados > 0) {
			peso = peso + (acoplados * 500)
		}else{
			peso = 500
		}
	}
	method peso(){
		return peso
	}
}