import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with SingleTickerProviderStateMixin {
  AnimationController? mController;
  Animation<double>? doubleAnimation;
  Animation<double>? borderAnimation;
  Animation<Color?>? colorAnimation;
  Animation<Size?>? sizeAnimation;




  @override
  void initState() {
    super.initState();

    mController = AnimationController(vsync: this, duration: Duration(milliseconds: 1000));


    doubleAnimation = Tween<double>(begin: 100.0, end: 200.0).animate(mController!);

    borderAnimation = Tween<double>(begin: 5.0, end: 34.0).animate(mController!);

    colorAnimation =ColorTween(begin: Colors.blue, end: Colors.orange).animate(mController!);

    /*doubleAnimation = Tween<double>(begin: 100.0, end: 200.0).animate(CurvedAnimation(
      parent: mController!,
      curve: Curves.easeInCubic,
    ));*/

    sizeAnimation = SizeTween(begin: Size(200.0, 100.0), end: Size(100.0, 200.0)).animate(mController!);



    mController!.addListener((){
      print(colorAnimation!.value);
      setState(() {

      });
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: sizeAnimation!.value!.width,
              height: sizeAnimation!.value!.height,
              decoration: BoxDecoration(
                color: colorAnimation!.value,
                borderRadius: BorderRadius.circular(borderAnimation!.value)
              ),

            ),
            ElevatedButton(
                onPressed: (){
                  mController!.repeat(
                    reverse: true
                  );
                },
                child: Text("Start")
            )
          ],
        ),
      ),
    );
  }
}
