import 'package:flutter/material.dart';

import '../../shared/components/components.dart';
import '../Register/RegisterScreen.dart';
import '../home/bmi/bmi_entryScreen/BMI_Screen.dart';

class LoginScreen extends StatefulWidget{
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var redEye = false;
  var checked = false;
  var formKey = GlobalKey<FormState>();
  Icon redEyeIcon = Icon(
    Icons.visibility_off,
  );
  bool visibleOff = true;
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
              Icons.menu
          ),
          onPressed: menuButton,
        ),
        title: Text('Login Page'),
        centerTitle: true,
        backgroundColor: Colors.lightGreenAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 20.0,
            end: 20.0,
            top: 35.0,
            bottom: 20,
          ),
          child:  Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 26.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(
                  height: 100.0,
                ),
                emailTextFormField(
                  controller: emailController,
                  type: TextInputType.emailAddress,
                  validate: (value){
                    if (value!.isEmpty) {
                      return 'email must not be empty';
                    }else if(!value.contains('@')){
                      return 'please enter a valid email';
                    }else{
                      return null;
                    }
                  },
                  label: 'Email Address',
                  prefix: Icon(
                    Icons.email_outlined,
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                passwordTextFormField(
                  controller: passwordController,
                  type: TextInputType.visiblePassword,
                  validate: (value) {
                    if (value!.isEmpty) {
                      return 'password must not be empty';
                    }else if (value.length < 6) {
                      return 'password is too short';
                    }else{
                      return null;
                    }
                  },
                  label: 'Password',
                  prefix: Icon(
                    Icons.lock,
                  ),
                  suffix: redEyeIcon,
                  suffixPressed: removeRedEye,
                  isPassword: visibleOff,
                ),
                SizedBox(
                  height: 10.0,
                ),
                Row(
                  children: [
                    Checkbox(
                      value: checked,
                      activeColor: Colors.blueAccent,
                      onChanged: (value){
                        setState(() {
                          checked = value!;
                        });
                      },
                    ),
                    Text(
                      'Remember Me',
                      style: TextStyle(
                        fontSize: 16.0,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'Forgot Password?',
                      style: TextStyle(
                        fontSize: 16.0,
                      ),
                    ),
                    TextButton(
                      onPressed: forgotPassword,
                      child: Text(
                          'Rest Password',
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.blueAccent,
                          )
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.0,
                ),
                defaultButton(
                  function: () {
                        loginButton();
                      },
                  text: 'Login',
                ),
                SizedBox(
                  height: 10.0,
                ),
                Row(
                  children: [
                    Text(
                      'Don\'t have an account?',
                      style: TextStyle(
                        fontSize: 16.0,
                      ),
                    ),
                    TextButton(
                      onPressed: registerButton,
                      child: Text(
                        'Register Now',
                        style: TextStyle(
                          fontSize: 16.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: Colors.white70,
    );
  }

  var statOfNotify = 'Notification Is Disabled';

  void menuButton(){
    print('menu button pressed');
  }
  void notifyButton(){
    if(statOfNotify == 'Notification Is Disabled'){
      statOfNotify = 'Notification Is Enabled';
      print(statOfNotify);
    }
    else{
      statOfNotify = 'Notification Is Disabled';
      print(statOfNotify);
    }
  }
  void removeRedEye(){
      setState(() {
        switch(redEye){
          case true:
            redEye = false;
            visibleOff =true;
            redEyeIcon = Icon(
              Icons.visibility_off,
            );
            break;
          case false:
            redEye = true;
            visibleOff = false;
            redEyeIcon = Icon(
              Icons.visibility,
            );
            break;
        }
      });
  }
  void registerButton(){
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen()));
    });
  }
  void forgotPassword(){
    print('forgot password');
  }
  void loginButton(){
    if(formKey.currentState!.validate()){
      setState(() {
        Navigator.push(context, MaterialPageRoute(builder: (context) => BmiScreen()));
      });
    }
  }
}