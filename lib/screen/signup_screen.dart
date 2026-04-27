import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {

   SignupScreen ({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final signupkey=GlobalKey<FormState>();

  bool isObscure =true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: Padding(padding: EdgeInsetsGeometry.all(15),
child: Column(
  key: signupkey,
       spacing: 15,
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Expanded(
      child: TextFormField(
      validator:(String?value){
     if(value!.isEmpty){
      return"name is required";
}
},
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius:BorderRadius.circular(7),
        ),
        hintText: "name",
          prefixIcon: (Icon(Icons.person)),
      ),
      ),
    ),
       TextFormField(
    validator: (String? value){
      if(value!.isEmpty){
        return "password is required";

    }
    },
     obscureText: isObscure,
    decoration: InputDecoration(
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(7),
    ),
    hintText: "password",
    prefixIcon: Icon(Icons.security),
      suffixIcon:IconButton(onPressed: (){
        setState(() {
    isObscure=!isObscure;
        });
      }, icon:Icon(isObscure ? Icons.visibility : Icons.visibility_off) )
    ),
    ),
    Align(
      alignment: Alignment.centerRight,
      child: TextButton(onPressed: (){print("button pressed");},
      child: Text("forget password")),
    ),
    TextFormField(
    decoration: InputDecoration(
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10)
    ),
    hintText: "enter ur email",
    prefixIcon: Icon(Icons.email)

    ),
    ),
    SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton(style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue),
    onPressed: (){}, child: Text("Signup")),
    ),
  ],
    ),
    ),
    );
  }
}
