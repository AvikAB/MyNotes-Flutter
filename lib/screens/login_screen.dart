import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/providers/my_auth_provider.dart';
import 'package:notes_with_firebase/utils/route_helper.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailCon = TextEditingController();
  TextEditingController passCon = TextEditingController();
  GlobalKey<FormState> gkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        centerTitle: true,
      ),

      body: Form(
        key: gkey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            SizedBox(height: 25),
            Image.asset('assets/images/logo.png', height: 150),
            TextFormField(
              controller: emailCon,
              decoration: InputDecoration(
                hintText: 'Email',
              ),
              validator: (val) {
                if(val==null || val.isEmpty){
                  return 'Please Enter Email';
                }
                return null;
              },
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: passCon,
              decoration: InputDecoration(
                hintText: 'Password',
              ),
              validator: (val) {
                if(val==null || val.isEmpty){
                  return 'Please Enter Password';
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            Consumer<MyAuthProvider>(       // here, elevatedbutton wrap with builder & then consumer for use the provider here
              builder: (context, provider, child) {
                return provider.loading ? Center(child: CircularProgressIndicator()): 
                ElevatedButton(
                  onPressed: (){
                    if(gkey.currentState!.validate()){
                      provider.login(emailCon.text, passCon.text);
                    }
                  },
                  child: Text('Login'),
                );
              }
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: (){
                    Navigator.pushNamed(context, RouteHelper.forgotPassword);
                  }, 
                  child: Text('Forgot Password'),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?"),
                TextButton(
                  onPressed: (){
                    Navigator.pushReplacementNamed(context, RouteHelper.register);
                  }, 
                  child: Text('Register Now'),
                )
              ],
            )
          ],
        ),
      )
    );
  }
}