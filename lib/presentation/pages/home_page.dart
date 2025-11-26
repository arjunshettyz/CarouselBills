import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../injection_container.dart';
import '../bloc/carousel_bloc.dart';
import '../bloc/carousel_event.dart';
import '../bloc/carousel_state.dart';
import '../widgets/carousel_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'CRED Carousel',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocProvider(
        create: (_) => sl<CarouselBloc>()..add(LoadCards()),
        child: BlocBuilder<CarouselBloc, CarouselState>(
          builder: (context, state) {
            if (state is CarouselLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CarouselLoaded) {
              return Center(
                child: CarouselWidget(cards: state.cards),
              );
            } else if (state is CarouselError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
