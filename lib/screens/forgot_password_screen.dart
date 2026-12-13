import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/providers/my_auth_provider.dart';
import 'package:provider/provider.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  TextEditingController emailCon = TextEditingController();
  GlobalKey<FormState> gkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Forgot Password'),
        centerTitle: true,
      ),

      body: Form(
        key: gkey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            SizedBox(height: 25),
            Image.asset('assets/images/logo.jpeg', height: 150),
            SizedBox(height: 10),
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

            SizedBox(height: 20),
            Consumer<MyAuthProvider>(
              builder: (context, provider, child) {
                return provider.loading ? Center(child: CircularProgressIndicator()) :
                ElevatedButton(
                  onPressed: (){
                    if(gkey.currentState!.validate()){
                      provider.forgotPassword(emailCon.text);
                    }
                  },
                  child: Text('Reset Password'),
                );
              }
            ),
          ],
        ),
      )
    );
  }
}