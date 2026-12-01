import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';

class LoanEmptyDocumentsIllustration extends StatelessWidget {
  const LoanEmptyDocumentsIllustration({
    super.key,
    this.questionImage,
    this.backgroundImage,
  });
  final Widget? questionImage;
  final Widget? backgroundImage;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 142.308,
      height: 120.257,
      child: Stack(
        children: [
          Positioned(
            left: 48.88,
            top: .41,
            child:
                questionImage ??
                const AvpImage(
                  image: '${AppConstants.baseImage}loan_correction_empty_a.svg',
                  width: 31.7849,
                  height: 25.4587,
                ),
          ),
          Positioned(
            left: 0,
            top: 0,
            child:
                backgroundImage ??
                const AvpImage(
                  image: '${AppConstants.baseImage}loan_correction_empty_b.svg',
                  width: 142.308,
                  height: 90.0734,
                ),
          ),
          const Positioned(
            left: 24.34,
            top: 31.56,
            child: AvpImage(
              image: '${AppConstants.baseImage}loan_correction_empty_c.svg',
              width: 93.6276,
              height: 88.6971,
            ),
          ),
        ],
      ),
    );
  }
}
