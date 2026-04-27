import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
   LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginKey=GlobalKey<FormState>();

  bool isObscure=true;


  final TextEditingController emailController=TextEditingController();
  final TextEditingController editingController=TextEditingController();
  final TextEditingController passwordController=TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: Padding(
    padding: EdgeInsets.all(15),
    child:Column(
      spacing: 15,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextFormField(
          controller: emailController,
          validator: (String?value){
            if(value!.isEmpty){
              return"email can't empty";
            }
          },
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7)
            ),
          hintText:"email",
              prefixIcon: Icon(Icons.email)
        ),
        ),
        TextFormField(
          validator: (String? value){
            if (value!.isEmpty){
        return "password is required";
            }
          },
          obscureText: isObscure,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7)
            ),
            hintText: "password",
            prefixIcon: Icon(Icons.security),
            suffixIcon:IconButton(onPressed: (){
              setState(() {
                isObscure =!isObscure;
              });
            }, icon: Icon(isObscure ? Icons.visibility : Icons.visibility_off)
            ),
          )),
  Align(
      alignment: Alignment.centerRight,
      child: TextButton(onPressed: (){print("button pressed");},

          child:Text("Forgot Password"),
      ),
  ),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
                onPressed: (){},
                child:Text("Login"),
          ),
        ),
  ],
     ),
        )

    );

  }
}
