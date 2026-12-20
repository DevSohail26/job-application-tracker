import 'package:flutter_test/flutter_test.dart';
import 'package:job_application_tracker/main.dart';

void main() {
  testWidgets('Job Application Tracker app loads with its title', (tester) async {
    await tester.pumpWidget(const JobApplicationTrackerApp());
    expect(find.text('Job Application Tracker'), findsWidgets);
  });
}
