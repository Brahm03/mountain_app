import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_api_cubit/cubit/mountain_cubit.dart';
import 'package:test_api_cubit/cubit/mountain_state.dart';
import 'package:test_api_cubit/widgets/custom_app_bar_widget.dart';
import 'package:test_api_cubit/widgets/custom_row_widget.dart';

class MountainScreen extends StatelessWidget {
  const MountainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            CustomRowWidget(
              text: 'Popular Nearby',
            ),
            BlocBuilder<MountainCubit, MountainState>(
              builder: (context, state) {
                if (state is MounTainLoadingState) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is MountainErrorState) {
                  return Center(
                    child: Text(state.errorText),
                  );
                } else if (state is MountainLoadedState) {
                  return SizedBox(
                    height: 277,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () => context
                                .read<MountainCubit>()
                                .pickMountain(index),
                            child: Container(
                              width: 240,
                              margin: EdgeInsets.only(right: 20),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    width: 20,
                                      color: state.index == index
                                          ? Colors.green
                                          : Colors.black)),
                              child: Column(
                                children: [
                                  Image.network(
                                    state.data[index].mountainImg,
                                    height: 195,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                      if (loadingProgress != null) {
                                        return Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      } else {
                                        return child;
                                      }
                                    },
                                    errorBuilder:
                                        (context, error, stackTrace) => Center(
                                      child: Text('Rasm yoq'),
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                  ListTile(
                                    title: Text(state.data[index].name),
                                    subtitle: Row(
                                      children: [
                                        Icon(Icons.location_on),
                                        Text(state.data[index].location)
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        }),
                  );
                } else {
                  return SizedBox();
                }
              },
            ),
            CustomRowWidget(text: 'Recommended')
          ],
        ),
      ),
    );
  }
}
