import 'package:flutter/material.dart'; 

void main(){ 
runApp( 
	MyApp() 
); 
} 

class MyApp extends StatelessWidget { 
@override 
Widget build(BuildContext context) { 
	return MaterialApp( 
	debugShowCheckedModeBanner: false, 
	home: Loader(), 
	); 
} 
} 

class Loader extends StatelessWidget { 
@override 
Widget build(BuildContext context) { 
	return Scaffold( 
	appBar: AppBar( 
		title: Text('Determinate Progress Indicator'), 
		backgroundColor: Color.fromARGB(255, 240, 174, 215),
    	foregroundColor: Colors.white, 
		centerTitle: true, 
		), 
	body: Center( 
		child: Column( 
		mainAxisAlignment: MainAxisAlignment.center, 
		children: [ 
			CircularProgressIndicator( 
			backgroundColor: const Color.fromARGB(255, 19, 118, 199), 
			valueColor: AlwaysStoppedAnimation(const Color.fromARGB(255, 255, 255, 255)), 
			strokeWidth: 20, 
			), 
			SizedBox( 
			height: 15, 
			), 
			LinearProgressIndicator( 
			backgroundColor: const Color.fromARGB(255, 92, 126, 227), 
			valueColor: AlwaysStoppedAnimation(const Color.fromRGBO(247, 255, 248, 1)), 
			minHeight: 20, 
			) 
			], 
		), 
		), 
	); 
} 
}