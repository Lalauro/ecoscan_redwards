LAURA XIMENA HERNANDEZ CRUZ 

Preguntas de reflexión  

 Por qué estos widgets se construyen como StatefulWidget y no como StatelessWidget?  

 

R// Porque en una animación se necesita que se vea su actualización o cambios en tiempo real, por ende, necesitan un widget que pueda actualizarse. Por eso se usa StatefulWidget. 

En cambio, StatefulWidget no cambia. 

 

 Que papel cumple AnimationController dentro de una animacion?  

 

R// Es todo el cuerpo de la animación, desde donde empieza, lo que hace, hasta donde termina. 

 

 Qué diferencia hay entre FadeTransition, SlideTransition y ScaleTransition? 

 

R// FadeTransition, se encarga de cambiar la opacidad. 

 SlideTransition, cambia la posición. 

ScaleTransition, Cambia el tamaño. 

 

 Para que sirve el parámetro delay en una pantalla con multiples elementos? 

 

R// Al tener varios elementos el DELAY permite que las animaciones se vean más fluidos y no amontonados. 

 

 Por qué es importante llamar dispose sobre el AnimationController? 

 

R// porque se utiliza para liberar los recursos utilizados por un controlador o widget cuando ya no es necesario, evitando fugas de memoria y consumo innecesario del sistema. 

 