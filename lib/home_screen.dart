import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:rezer_pay_api/api_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var amountController=TextEditingController();
  Razorpay?  razorpay;

  @override
  void initState() {
    super.initState();
    razorpay = Razorpay();
    razorpay?.on(
        Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse success) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("payment succsessful${success.paymentId}")));
    });
    razorpay?.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse error) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("payment failed")));
    });
    razorpay?.on(
        Razorpay.EVENT_EXTERNAL_WALLET, (ExternalWalletResponse wailet) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("payment wailet")));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          TextField(
            controller: amountController,
            decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(5),
          ),
            hintText: "amount"
          ),
          ),
          ElevatedButton(onPressed: ()async{
            var amount = int.parse(amountController.text) *100;

           var orderId=await ApiHelper.CreateId(amount);
            var options = {
              'key': 'rzp_test_RD0BiIvkAPO6jt',
              'amount': "$amount",
              'name': 'Acme Corp.',
              'order_id':orderId,
              'description': 'Fine T-Shirt',
              'prefill': {
                'contact': '8888888888',
                'email': 'test@razorpay.com'
              }
            };
            razorpay?.open(options);

          }, child: Text("pay now"))
        ],
      ),
    );
  }
}






// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }
