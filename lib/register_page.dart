import 'package:flutter/material.dart';
import 'configuration.dart';
import 'utility.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  TextEditingController useridcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  void validate(){

    String userid = useridcontroller.text.trim();
    String password = passwordcontroller.text.trim();

    // Empty fields check
    if(userid.isEmpty || password.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields"))
      );
      return;
    }

    // Email validation
    if(!Utility.validateEmail(userid)){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter valid Email ID"))
      );
      return;
    }

    // Password validation
    if(!Utility.validatePassword(password)){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Password must contain 8 characters, number and special symbol"
          )
        )
      );
      return;
    }

    // Check if user already exists
    for(var cred in Configurations.credentials){
      if(cred['userid'] == userid){
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User already exists"))
        );
        return;
      }
    }

    // Add new user
    Configurations.credentials.add({
      "userid": userid,
      "password": password
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Registration Successful"))
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              TextField(
                controller: useridcontroller,
                decoration: const InputDecoration(
                  labelText: "User ID",
                  border: OutlineInputBorder()
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: passwordcontroller,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder()
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: validate,
                child: const Text("Register"),
              )

            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    useridcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }
}