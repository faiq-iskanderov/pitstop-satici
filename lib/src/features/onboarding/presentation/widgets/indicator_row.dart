import 'package:flutter/material.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/state/index_notifier.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/widgets/indicator.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class IndicatorRow extends StatelessWidget {
  const IndicatorRow({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
              valueListenable: getIt<IndexNotifier>(),
              builder: (context, value, child) {
                return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Indicator(expanded: value == 0 ? true : false,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: Indicator(expanded: value == 1 ? true : false,),
                  ),
                  Indicator(expanded: value == 2 ? true : false,)
                ],
              );
              },
            );
  }
}