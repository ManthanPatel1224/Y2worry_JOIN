import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../utils/app_size.dart';
import 'network_provider.dart';

class ConnectivityBanner extends StatelessWidget {
  const ConnectivityBanner({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Consumer<NetworkProvider>(
      builder: (_, provider, __) {
        return IgnorePointer(
          ignoring: provider.isConnected,
          child: AnimatedSlide(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOut,
            offset: provider.isConnected
                ? const Offset(0, -1)
                : Offset.zero,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 350),
              opacity: provider.isConnected ? 0 : 1,
              child: Material(
                elevation: 10,
                color: Colors.transparent,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).padding.top + 8,
                    bottom: 12,
                    left: 18,
                    right: 18,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xffD32F2F),
                  ),
                  child: Row(
                    children: const [
                      Icon(
                        Icons.wifi_off_rounded,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "No Internet Connection",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}