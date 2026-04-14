import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/widgets/upload_card.dart';
import '../../../core/widgets/app_button.dart';
import '../cubit/itr_request_cubit.dart';
import '../cubit/itr_request_state.dart';

class ItrRequestFormScreen extends StatelessWidget {
  const ItrRequestFormScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ItrRequestCubit, ItrRequestState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: ListView(
            children: [
              const Text('ITR Request'),
              SizedBox(height: 8.h),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'salaried', label: Text('Salaried')),
                  ButtonSegment(value: 'freelancer', label: Text('Freelancer')),
                  ButtonSegment(value: 'business', label: Text('Business')),
                ],
                selected: {state.userType},
                onSelectionChanged: (sel) => context.read<ItrRequestCubit>().setUserType(sel.first),
              ),
              SizedBox(height: 16.h),
              const _AssessmentYearField(), 
              SizedBox(height: 16.h),
              if (state.loading) const LinearProgressIndicator(),
              ...state.sections.entries.map((entry) => _SectionCard(title: entry.key, items: entry.value)),
              SizedBox(height: 20.h),
              AppButton(text: 'Submit (dummy)', onPressed: () {}),
            ],
          ),
        );
      },
    );
  }
}
class _AssessmentYearField extends StatefulWidget {
  const _AssessmentYearField();
  @override
  State<_AssessmentYearField> createState() => _AssessmentYearFieldState();
}

class _AssessmentYearFieldState extends State<_AssessmentYearField> {
  late final List<String> years;
  late String selected;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final current = now.month >= 4 ? now.year : now.year - 1; // AY starts after April typically
    years = List.generate(6, (i) {
      final y = current - i;
      final nextShort = (y + 1).toString().substring(2);
      return '$y-$nextShort';
    });
    selected = years.first;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selected,
      decoration: const InputDecoration(labelText: 'Assessment Year'),
      items: years.map((y) => DropdownMenuItem(value: y, child: Text(y))).toList(),
      onChanged: (v) => setState(() => selected = v ?? selected),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<String> items;
  const _SectionCard({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            SizedBox(height: 8.h),
            ...items.map((label) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  child: Row(
                    children: [
                      Expanded(child: Text(label)),
                      SizedBox(width: 8.w),
                      const Flexible(child: UploadCard()),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
