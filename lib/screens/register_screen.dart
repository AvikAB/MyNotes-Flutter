import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/providers/my_auth_provider.dart';
import 'package:notes_with_firebase/utils/route_helper.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameCon = TextEditingController();
  TextEditingController emailCon = TextEditingController();
  TextEditingController passCon = TextEditingController();
  GlobalKey<FormState> gkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register'),
        centerTitle: true,
      ),

      body: Form(
        key: gkey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            SizedBox(height: 10),
            Image.asset('assets/images/logo.png', height: 200),
            TextFormField(
              controller: nameCon,
              decoration: InputDecoration(
                hintText: 'Name',
              ),
              validator: (val) {
                if(val==null || val.isEmpty){
                  return 'Please Enter Name';
                }
                return null;
              },
            ),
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
            Consumer<MyAuthProvider>(         // use consumer to connect with the db & register func
              builder: (context, provider, child){
                return provider.loading ? Center(child: CircularProgressIndicator()):
                ElevatedButton(
                  onPressed: (){
                    if(gkey.currentState!.validate()){
                      provider.register(nameCon.text, emailCon.text, passCon.text);
                    }
                  },
                  child: Text('Register'),
                );
              }
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account?"),
                TextButton(
                  onPressed: (){
                    Navigator.pushNamed(context, RouteHelper.login);
                  }, 
                  child: Text('Login Now'),
                )
              ],
            )
          ],
        ),
      )
    );
  }
}