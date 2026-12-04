import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:straight_spine/services/posture_service.dart';

class RiveSpineModel extends StatefulWidget {
  const RiveSpineModel({super.key});

  @override
  State<RiveSpineModel> createState() => _RiveSpineModelState();
}

class _RiveSpineModelState extends State<RiveSpineModel> {
  late File file;
  late RiveWidgetController controller;
  bool initialized = false;
  NumberInput? _dangerInput;

  @override
  void initState() {
    super.initState();
    initRive();
    PostureService.instance.addListener(_onPostureUpdated);
  }

  void _onPostureUpdated() {
    _dangerInput?.value = PostureService.instance.dangerScore;
  }

  Future<void> initRive() async {
    file = (await File.asset(
      "assets/models/straight_spine.riv",
      riveFactory: Factory.rive,
    ))!;
    controller = RiveWidgetController(file);

    _dangerInput = controller.stateMachine.number('danger_score');
    _dangerInput?.value = PostureService.instance.dangerScore;

    if (mounted) {
      setState(() => initialized = true);
    }
  }

  @override
  void dispose() {
    PostureService.instance.removeListener(_onPostureUpdated);
    _dangerInput?.dispose();
    controller.dispose();
    file.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!initialized) {
      return const Center(child: CircularProgressIndicator());
    }
    return RiveWidget(controller: controller, fit: Fit.contain);
  }
}
