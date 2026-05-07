import 'package:course_widget/bloc_udemy/bloc_cubit/cubit/color_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ColorScaffold extends StatelessWidget {
  const ColorScaffold({super.key});

  static List<Color> colors = [
    Colors.white,
    Colors.red,
    Colors.green,
    Colors.pink,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mon premier Cubit")),
      body: BlocBuilder<ColorCubit, Color>(
        builder: (context, color) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: [
              Center(
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.75,
                  width: MediaQuery.of(context).size.width - 50,
                  margin: EdgeInsets.all(16),
                  color: color,
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                mainAxisSize: MainAxisSize.max,
                children: colors
                    .map(
                      (c) => FloatingActionButton.small(
                        onPressed: () {
                          context.read<ColorCubit>().onChangeColor(c);
                        },
                        backgroundColor: c,
                        heroTag: c,
                      )).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}
