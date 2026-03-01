import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/homepage/homepage.dart';

class HomePage extends StatelessWidget {
const HomePage({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 1,
        child: SafeArea(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(30,0,30,0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 20,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Logo(height: 50, width:50),
                    NavigationSidebar()
                  ],
                ),
                MiniTimerContainer(),
              ]
            ),
          ),
        ),
      ),
    );
  }
}