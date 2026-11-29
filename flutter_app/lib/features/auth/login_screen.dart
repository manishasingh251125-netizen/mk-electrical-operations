import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class LoginScreen extends StatefulWidget{const LoginScreen({super.key});@override State<LoginScreen> createState()=>_LoginScreenState();}
class _LoginScreenState extends State<LoginScreen>{final email=TextEditingController();final password=TextEditingController();bool obscure=true;
@override void dispose(){email.dispose();password.dispose();super.dispose();}
@override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:Center(child:SingleChildScrollView(padding:const EdgeInsets.all(24),child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:440),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
const Icon(Icons.electrical_services,size:72,color:Color(0xFF123B67)),const SizedBox(height:12),const Text('MK Electricals',textAlign:TextAlign.center,style:TextStyle(fontSize:28,fontWeight:FontWeight.bold)),const SizedBox(height:8),const Text('Sign in to your workspace',textAlign:TextAlign.center),const SizedBox(height:32),
TextField(controller:email,keyboardType:TextInputType.emailAddress,decoration:const InputDecoration(labelText:'Email',prefixIcon:Icon(Icons.email_outlined),border:OutlineInputBorder())),const SizedBox(height:16),
TextField(controller:password,obscureText:obscure,decoration:InputDecoration(labelText:'Password',prefixIcon:const Icon(Icons.lock_outline),suffixIcon:IconButton(icon:Icon(obscure?Icons.visibility:Icons.visibility_off),onPressed:()=>setState(()=>obscure=!obscure)),border:const OutlineInputBorder())),
const SizedBox(height:24),FilledButton(onPressed:()=>context.go('/dashboard'),child:const Text('Preview dashboard')),const SizedBox(height:8),const Text('Preview mode — this button does not authenticate yet.',textAlign:TextAlign.center,style:TextStyle(color:Colors.black54))
])))))));
}