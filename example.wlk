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
	method destino(_destino){
		destino = _destino
		return destino
	}
	method puedeEntregar(mensajero){
		 self.pago() and destino.dejaPasar(mensajero)
		 return self.pago() and destino.dejaPasar(mensajero)
	}
	
}

object matrix{
	const precio = 500
	method precio(){
		return precio
	}
	method dejaPasar(mensajero){
		 return mensajero.puedeLlamar()
	}
}

object brooklyn{
	const precio = 150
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
	method peso(_peso){
		peso = _peso 
	}
	method peso(){
		return peso + vehiculo.peso()
	}
	method vehiculo(_vehiculo){
		vehiculo = _vehiculo
	}
}

object moto{
	var peso = 100
	method peso(){
		return peso
	}
}
object camion{
	var peso = 500
	var acoplados = 0
	method acoplados(_acoplados){
		acoplados = _acoplados
		return acoplados
	}
	method peso(){
		return peso + (acoplados * 500)
	}
}

/*
a)Cuales son los polimorfismos?
b)definir Tipo de los objetos polimórficos
c)mensajes de los tipos de los obejtos polimorficos
d)quienes usan los mensajes polimórficos
*/

//a)destino, vehiculo, mensajero
/*b)destino: number(precio), bool(dejaPasar(mensajero))
	vehiculo: number(peso)
	mensajero: bool(puedeLlamar), number(peso)
*/  
/*c)precio: devuelve el precio del destino
	dejaPasar: devuelve si el mensajero puede pasar
	peso: devuelve el peso del vehiculo
	puedeLlamar: devuelve si el mensajero puede llamar
	peso: devuelve el peso del mensajero
*/
/*d)destino lo usa paquete
	vehiculo lo usa sara
	destino lo usa mensajero(??)
*/
/*
						paquete
						 ____|
						|		
						|
					 destino		vehiculo
					 	|     		(moto, camion)
			    (matrix, brooklyn)		|
					    |				|
						|		  ______|
					mensajero     |
				(jean, neo, 	sara)
*/



/*Mencionar un mensaje que sea una orden y otro que sea una consulta
	
	orden: pagado
  	consulta: peso
*/

/*En tu solución, el mensajero es un atributo del paquete o no? Por qué? Pensar como sería la manera alternativa.
	
	En este caso, el mensajero no es un atributo del paquete, ya que el paquete no sabe quien es el mensajero en si, sino que lo recibe como parametro. La manera alternativa seria que paquete tuviera un atributo 'mensajero'. 
*/
