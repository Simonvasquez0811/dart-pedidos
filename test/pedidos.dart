abstract class Usuario {
  String nombre;
  Usuario(this.nombre);

  // Método abstracto
  void login();
}
//Enum para verificar el estado del pedido.
enum EstadoPedido {
  pendiente,
  procesando,
  enviado,
  entregado,
}

//Clase pedido, donde se implementan cosas para mejorar la aplicacion.
class Pedido {
  String producto;
  double precio;
  EstadoPedido estado;

  Pedido(this.producto, this.precio, this.estado) {
    assert(precio >=0, "El precio no puede ser negativo");
    print("El precio es: $precio");
  }
  //Getter para obtener el total con impuestos
  double get totalConImpuestos{
    const impuestos=0.19;
    return precio+(precio*impuestos);
  }
  //Setter para poner el descuento
  set descuento(double porcentaje){
    assert(porcentaje>0 && porcentaje<=50, "El porcentaje de descuento debe ser menor del 50%");
    precio = precio-(precio * (porcentaje/100));
  }

}

class Cliente extends Usuario {
  Cliente(String nombre) : super(nombre);

  @override
  void login() { 
    
  }
}