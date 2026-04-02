import 'package:dots/src/features/ranking/presentation/widgets/podium_bar.dart';
import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:gap/gap.dart';

class RankingPage extends StatelessWidget {
const RankingPage({ super.key });

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 1,
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(15, 20, 15, 110),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Logo(width: 60, height: 60),
                ]
              ),
              Gap(20),
              Container(
                color: Color.fromARGB(100, 0, 0, 0),
                height: 380,
                width: 90,
                child: Row(
                  children: [
                    Text("Hello")
                  ],
                ),
              )
            ]
          ),
        ),
      ),
    );
  }
}