import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/helper/token_manager/token_manager.dart';

class StripeCheckoutScreen extends StatefulWidget {
  const StripeCheckoutScreen({super.key});

  @override
  State<StripeCheckoutScreen> createState() => _StripeCheckoutScreenState();
}

class _StripeCheckoutScreenState extends State<StripeCheckoutScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    final args = Get.arguments as Map<String, dynamic>? ?? {};
    final String url = args['url'] ?? '';
    final String planId = args['planId'] ?? '';

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('''
              Page resource error:
                code: ${error.errorCode}
                description: ${error.description}
                errorType: ${error.errorType}
                isForMainFrame: ${error.isForMainFrame}
            ''');
          },
          onNavigationRequest: (NavigationRequest request) async {
            if (request.url.toLowerCase().contains('success')) {
              // Payment Successful
              debugPrint("Payment Successful! Saving planId: $planId");
              await TokenManager.setActivePlanId(planId);
              Get.snackbar(
                "Success", 
                "Payment completed successfully!",
                backgroundColor: AppColors.red,
                colorText: AppColors.white,
              );
              Get.offAllNamed(AppRoutes.providerNavBar);
              return NavigationDecision.prevent;
            } else if (request.url.toLowerCase().contains('cancel')) {
              // Payment Canceled
              debugPrint("Payment Canceled!");
              Get.snackbar(
                "Canceled", 
                "Payment was canceled.",
                backgroundColor: AppColors.red,
                colorText: AppColors.white,
              );
              Get.back(); // Go back to membership screen
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.black_03),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: AppColors.red),
            ),
        ],
      ),
    );
  }
}
