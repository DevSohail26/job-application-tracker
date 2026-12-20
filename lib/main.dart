import 'package:flutter/material.dart';
void main() {
  runApp(const JobApplicationTrackerApp());
}
/// Job Application Tracker — an unpublished portfolio app for following job
/// applications through a status pipeline with deadlines and interview
/// notes. Sample data only, in-memory state, no backend.
class JobApplicationTrackerApp extends StatefulWidget {
  const JobApplicationTrackerApp({super.key});
  @override
  State<JobApplicationTrackerApp> createState() => _JobApplicationTrackerAppState();
}
class _JobApplicationTrackerAppState extends State<JobApplicationTrackerApp> {
  ThemeMode _themeMode = ThemeMode.system;
  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp( title: 'Job Application Tracker',
      debugShowCheckedModeBanner: false, themeMode: _themeMode,
      theme: ThemeData( useMaterial3: true,
        colorScheme: ColorScheme.fromSeed( seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ), darkTheme: ThemeData(
        useMaterial3: true, colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo, brightness: Brightness.dark,
        ),
      ), home: TrackerHomePage(onToggleTheme: _toggleTheme),
    );
  }
}
class JobApplication {
  JobApplication({
    required this.id, required this.company,
    required this.role, required this.location,
    required this.workType, required this.status,
    required this.deadline, required this.salary,
    required this.source, required this.interviewNotes,
  });
  final int id;
  String company;
  String role;
  String location;
  String workType; // Sargodha Onsite, Remote Pakistan, Hybrid
  String status; // Saved, Applied, Shortlisted, Interview, Offer, Rejected
  DateTime deadline;
  String salary;
  String source;
  String interviewNotes;
}
const List<String> kStatuses = <String>[
  'Saved', 'Applied',
  'Shortlisted', 'Interview',
  'Offer', 'Rejected',
];
const List<String> kWorkTypes = <String>[
  'Sargodha Onsite', 'Remote Pakistan',
  'Hybrid',
];
String formatDate(DateTime date) {
  const months = <String>[
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
class TrackerHomePage extends StatefulWidget {
  const TrackerHomePage({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;
  @override
  State<TrackerHomePage> createState() => _TrackerHomePageState();
}
class _TrackerHomePageState extends State<TrackerHomePage> {
  final List<JobApplication> _applications = <JobApplication>[
    JobApplication( id: 1,
      company: 'SprintSynergy', role: 'SQA Engineer (Fresh Graduate)',
      location: 'Sargodha', workType: 'Sargodha Onsite',
      status: 'Applied', deadline: DateTime.now().add(const Duration(days: 2)),
      salary: 'Not stated', source: 'Company careers page',
      interviewNotes: 'Application acknowledged by email. Revise SDLC, STLC, '
          'severity vs priority and bug-report fields.',
    ), JobApplication(
      id: 2, company: 'Study World Consultants',
      role: 'Student Counselor', location: 'Sargodha',
      workType: 'Sargodha Onsite', status: 'Applied',
      deadline: DateTime.now().add(const Duration(days: 6)), salary: 'PKR 40,000-60,000 / month',
      source: 'Indeed', interviewNotes: 'Prepare answers on student guidance and documentation.',
    ), JobApplication(
      id: 3, company: 'Times Consultant',
      role: 'Education Consultant', location: 'Sargodha',
      workType: 'Sargodha Onsite', status: 'Shortlisted',
      deadline: DateTime.now().add(const Duration(days: 4)), salary: 'PKR 45,000-60,000 / month',
      source: 'Indeed', interviewNotes: 'Shortlist email received. Keep CV and documents ready.',
    ), JobApplication(
      id: 4, company: 'Nortec',
      role: 'Customer Support Representative', location: 'Remote, Pakistan',
      workType: 'Remote Pakistan', status: 'Interview',
      deadline: DateTime.now().add(const Duration(days: 3)), salary: 'From PKR 50,000 / month',
      source: 'Indeed', interviewNotes:
          'Online interview. Test microphone, prepare English introduction.',
    ), JobApplication(
      id: 5, company: 'LimeoX',
      role: 'Content Manager', location: 'Sargodha',
      workType: 'Sargodha Onsite', status: 'Applied',
      deadline: DateTime.now().add(const Duration(days: 9)), salary: 'PKR 40,000-55,000 / month',
      source: 'Indeed', interviewNotes: 'Writing samples may be asked. Keep two samples ready.',
    ), JobApplication(
      id: 6, company: 'Punjab College Sargodha',
      role: 'Computer Science Lecturer', location: 'Sargodha',
      workType: 'Sargodha Onsite', status: 'Saved',
      deadline: DateTime.now().add(const Duration(days: 12)), salary: 'Not stated',
      source: 'College office', interviewNotes:
          'Demo class on Software Development Methodologies already taught. '
          'Follow up politely once.',
    ), JobApplication(
      id: 7, company: 'AAziz and Co',
      role: 'CMD Assistant', location: 'Remote, Pakistan',
      workType: 'Remote Pakistan', status: 'Applied',
      deadline: DateTime.now().add(const Duration(days: 7)), salary: 'PKR 40,000-60,000 / month',
      source: 'Indeed', interviewNotes:
          'Confirm internet, backup power and contract terms if contacted.',
    ), JobApplication(
      id: 8, company: 'Islamic Alta Vista School',
      role: 'Computer Science Teacher', location: 'Sargodha',
      workType: 'Sargodha Onsite', status: 'Rejected',
      deadline: DateTime.now().subtract(const Duration(days: 5)), salary: 'Not stated',
      source: 'School advert',
      interviewNotes: 'Closed. Keep the application pack for future adverts.',
    ),
  ];
  String _searchQuery = '';
  String _filter = 'All';
  int _nextId = 9;
  List<JobApplication> get _filteredApplications {
    final query = _searchQuery.trim().toLowerCase();
    final result = _applications.where((application) {
      final matchesFilter = _filter == 'All' || application.status == _filter;
      final matchesSearch = query.isEmpty || application.company.toLowerCase().contains(query) ||
          application.role.toLowerCase().contains(query) ||
          application.location.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();
    result.sort((a, b) => a.deadline.compareTo(b.deadline));
    return result;
  }
  int _countByStatus(String status) =>
      _applications.where((entry) => entry.status == status).length;
  int get _upcomingDeadlines {
    final now = DateTime.now();
    final weekLater = now.add(const Duration(days: 7));
    return _applications
        .where((entry) => entry.deadline.isAfter(now) &&
            entry.deadline.isBefore(weekLater) && entry.status != 'Rejected' &&
            entry.status != 'Offer')
        .length;
  }
  Color _statusColor(BuildContext context, String status) {
    final scheme = Theme.of(context).colorScheme;
    switch (status) {
      case 'Offer': return Colors.green;
      case 'Interview': return Colors.deepPurple;
      case 'Shortlisted': return Colors.teal;
      case 'Applied': return scheme.primary;
      case 'Rejected': return scheme.error;
      default: return scheme.outline;
    }
  }
  String? _nextStatus(String status) {
    const pipeline = <String>[
      'Saved', 'Applied',
      'Shortlisted', 'Interview',
      'Offer',
    ];
    final index = pipeline.indexOf(status);
    if (index < 0 || index >= pipeline.length - 1) {
      return null;
    }
    return pipeline[index + 1];
  }
  void _advanceStatus(JobApplication application) {
    final next = _nextStatus(application.status);
    if (next == null) {
      return;
    }
    setState(() => application.status = next);
    ScaffoldMessenger.of(context).showSnackBar( SnackBar(
        content: Text('${application.company} moved to $next'),
      ),
    );
  }
  Future<void> _confirmDelete(JobApplication application) async {
    final confirmed = await showDialog<bool>( context: context,
      builder: (dialogContext) => AlertDialog( title: const Text('Delete application?'),
        content: Text( 'Remove the ${application.role} application at '
          '${application.company}? This cannot be undone.',
        ), actions: [
          TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ), FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true), child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      setState(() => _applications.removeWhere((entry) => entry.id == application.id));
    }
  }
  void _showDetails(JobApplication application) {
    final next = _nextStatus(application.status);
    showModalBottomSheet<void>( context: context,
      showDragHandle: true, builder: (sheetContext) {
        return Padding( padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column( mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row( children: [
                  const Icon(Icons.work, size: 32), const SizedBox(width: 12),
                  Expanded( child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text( application.role,
                          style: Theme.of(sheetContext).textTheme.titleLarge,
                        ), Text(application.company),
                      ],
                    ),
                  ), Chip(
                    label: Text(application.status), backgroundColor:
                        _statusColor(sheetContext, application.status)
                            .withValues(alpha: 0.15),
                  ),
                ],
              ), const SizedBox(height: 16),
              _pipelineRow(sheetContext, application.status), const SizedBox(height: 16),
              _detailRow(sheetContext, Icons.location_on, 'Location',
                  '${application.location} • ${application.workType}'),
              _detailRow(sheetContext, Icons.event, 'Deadline', formatDate(application.deadline)),
              _detailRow(sheetContext, Icons.payments, 'Salary', application.salary),
              _detailRow(sheetContext, Icons.source, 'Source', application.source),
              _detailRow(sheetContext, Icons.notes, 'Interview notes', application.interviewNotes),
              const SizedBox(height: 20), Wrap(
                spacing: 8, runSpacing: 8,
                children: [
                  if (next != null)
                    FilledButton.icon( onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _advanceStatus(application);
                      }, icon: const Icon(Icons.arrow_forward),
                      label: Text('Move to $next'),
                    ), OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _openEditor(application);
                    }, icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ), OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _confirmDelete(application);
                    }, icon: const Icon(Icons.delete_outline),
                    label: const Text('Delete'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _pipelineRow(BuildContext context, String currentStatus) {
    const pipeline = <String>[
      'Saved', 'Applied',
      'Shortlisted', 'Interview',
      'Offer',
    ];
    final currentIndex = pipeline.indexOf(currentStatus);
    return Row( children: [
        for (var i = 0; i < pipeline.length; i++) ...[
          Expanded( child: Column(
              children: [
                Icon( i <= currentIndex
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked, size: 20,
                  color: i <= currentIndex
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.outline,
                ), const SizedBox(height: 4),
                Text( pipeline[i],
                  style: Theme.of(context).textTheme.labelSmall, textAlign: TextAlign.center,
                ),
              ],
            ),
          ), if (i < pipeline.length - 1)
            Container( width: 12,
              height: 2, color: Theme.of(context).colorScheme.outlineVariant,
            ),
        ],
      ],
    );
  }
  Widget _detailRow(
      BuildContext context, IconData icon, String label, String value) {
    return Padding( padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row( crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20), const SizedBox(width: 12),
          SizedBox( width: 120,
            child: Text( label,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ), Expanded(child: Text(value)),
        ],
      ),
    );
  }
  Future<void> _openEditor([JobApplication? existing]) async {
    final formKey = GlobalKey<FormState>();
    final companyController = TextEditingController(text: existing?.company ?? '');
    final roleController = TextEditingController(text: existing?.role ?? '');
    final locationController = TextEditingController(text: existing?.location ?? 'Sargodha');
    final salaryController = TextEditingController(text: existing?.salary ?? 'Not stated');
    final sourceController = TextEditingController(text: existing?.source ?? 'Indeed');
    final notesController = TextEditingController(text: existing?.interviewNotes ?? '');
    var workType = existing?.workType ?? kWorkTypes.first;
    var status = existing?.status ?? 'Saved';
    var deadline = existing?.deadline ?? DateTime.now().add(const Duration(days: 7));
    final saved = await showDialog<bool>( context: context,
      builder: (dialogContext) {
        return StatefulBuilder( builder: (context, setDialogState) {
            return AlertDialog( title: Text(
                  existing == null ? 'Add application' : 'Edit application'),
              content: SingleChildScrollView( child: Form(
                  key: formKey, child: Column(
                    mainAxisSize: MainAxisSize.min, children: [
                      TextFormField( controller: companyController,
                        decoration: const InputDecoration( labelText: 'Company / organisation',
                        ), validator: (value) =>
                            value == null || value.trim().isEmpty
                                ? 'Company is required'
                                : null,
                      ), const SizedBox(height: 12),
                      TextFormField( controller: roleController,
                        decoration: const InputDecoration(labelText: 'Job role'),
                        validator: (value) => value == null || value.trim().isEmpty
                                ? 'Role is required'
                                : null,
                      ), const SizedBox(height: 12),
                      TextFormField( controller: locationController,
                        decoration: const InputDecoration(labelText: 'Location'),
                      ), const SizedBox(height: 12),
                      DropdownButtonFormField<String>( value: workType,
                        decoration: const InputDecoration(labelText: 'Work type'),
                        items: kWorkTypes
                            .map((entry) => DropdownMenuItem<String>( value: entry,
                                  child: Text(entry),
                                ))
                            .toList(), onChanged: (value) => setDialogState(
                            () => workType = value ?? workType),
                      ), const SizedBox(height: 12),
                      DropdownButtonFormField<String>( value: status,
                        decoration: const InputDecoration(labelText: 'Status'),
                        items: kStatuses
                            .map((entry) => DropdownMenuItem<String>( value: entry,
                                  child: Text(entry),
                                ))
                            .toList(), onChanged: (value) =>
                            setDialogState(() => status = value ?? status),
                      ), const SizedBox(height: 12),
                      ListTile( contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.event), title: const Text('Deadline'),
                        subtitle: Text(formatDate(deadline)),
                        trailing: const Icon(Icons.calendar_month), onTap: () async {
                          final picked = await showDatePicker( context: context,
                            initialDate: deadline, firstDate:
                                DateTime.now().subtract( const Duration(days: 365)),
                            lastDate: DateTime.now().add(
                                    const Duration(days: 730)),
                          );
                          if (picked != null) {
                            setDialogState(() => deadline = picked);
                          }
                        },
                      ), TextFormField(
                        controller: salaryController, decoration: const InputDecoration(
                          labelText: 'Salary as stated',
                          hintText: 'PKR 50,000 / month or Not stated',
                        ),
                      ), const SizedBox(height: 12),
                      TextFormField( controller: sourceController,
                        decoration: const InputDecoration( labelText: 'Source',
                          hintText: 'Indeed, LinkedIn, college office',
                        ),
                      ), const SizedBox(height: 12),
                      TextFormField( controller: notesController,
                        maxLines: 3, decoration: const InputDecoration(
                          labelText: 'Interview notes',
                        ),
                      ),
                    ],
                  ),
                ),
              ), actions: [
                TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ), FilledButton(
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      Navigator.of(dialogContext).pop(true);
                    }
                  }, child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
    if (saved != true) {
      return;
    }
    setState(() {
      if (existing == null) {
        _applications.add( JobApplication(
            id: _nextId++, company: companyController.text.trim(),
            role: roleController.text.trim(), location: locationController.text.trim(),
            workType: workType, status: status,
            deadline: deadline, salary: salaryController.text.trim(),
            source: sourceController.text.trim(), interviewNotes: notesController.text.trim(),
          ),
        );
      } else {
        existing.company = companyController.text.trim();
        existing.role = roleController.text.trim();
        existing.location = locationController.text.trim();
        existing.workType = workType;
        existing.status = status;
        existing.deadline = deadline;
        existing.salary = salaryController.text.trim();
        existing.source = sourceController.text.trim();
        existing.interviewNotes = notesController.text.trim();
      }
    });
  }
  Widget _statCard(String label, int value, IconData icon, Color color) {
    return Expanded( child: Card(
        child: Padding( padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column( children: [
              Icon(icon, color: color), const SizedBox(height: 6),
              Text( '$value',
                style: Theme.of(context).textTheme.titleLarge,
              ), Text(
                label, style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final visible = _filteredApplications;
    return Scaffold( appBar: AppBar(
        title: const Text('Job Application Tracker'), actions: [
          IconButton( tooltip: 'Toggle dark mode',
            onPressed: widget.onToggleTheme, icon: const Icon(Icons.brightness_6),
          ),
        ],
      ), floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openEditor(), icon: const Icon(Icons.add),
        label: const Text('Add application'),
      ), body: Column(
        children: [
          Padding( padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column( crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text( 'My Applications',
                  style: Theme.of(context).textTheme.headlineSmall,
                ), const SizedBox(height: 4),
                Text( 'Sample applications in Sargodha and remote Pakistan, '
                  'sorted by nearest deadline.', style: Theme.of(context).textTheme.bodyMedium,
                ), const SizedBox(height: 12),
                Row( children: [
                    _statCard('Total', _applications.length, Icons.work, scheme.primary),
                    const SizedBox(width: 8), _statCard('Interviews', _countByStatus('Interview'),
                        Icons.record_voice_over, Colors.deepPurple), const SizedBox(width: 8),
                    _statCard('Offers', _countByStatus('Offer'), Icons.celebration, Colors.green),
                    const SizedBox(width: 8), _statCard('Due in 7 days', _upcomingDeadlines,
                        Icons.alarm, Colors.orange),
                  ],
                ), const SizedBox(height: 12),
                SearchBar( hintText: 'Search company, role or location',
                  leading: const Icon(Icons.search), onChanged: (value) =>
                      setState(() => _searchQuery = value),
                ), const SizedBox(height: 12),
                SingleChildScrollView( scrollDirection: Axis.horizontal,
                  child: Row( children: [
                      for (final filter in <String>['All', ...kStatuses])
                        Padding( padding: const EdgeInsets.only(right: 8),
                          child: FilterChip( label: Text(filter),
                            selected: _filter == filter, onSelected: (_) =>
                                setState(() => _filter = filter),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ), Expanded(
            child: visible.isEmpty
                ? Center( child: Padding(
                      padding: const EdgeInsets.all(32), child: Column(
                        mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.search_off, size: 56, color: scheme.outline),
                          const SizedBox(height: 12), Text(
                            'No applications found', style:
                                Theme.of(context).textTheme.titleMedium,
                          ), const SizedBox(height: 4),
                          const Text( 'Try a different search or status filter.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder( padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                    itemCount: visible.length, itemBuilder: (context, index) {
                      final application = visible[index];
                      final daysLeft = application.deadline
                          .difference(DateTime.now())
                          .inDays;
                      return Card( child: ListTile(
                          leading: CircleAvatar( backgroundColor:
                                _statusColor(context, application.status)
                                    .withValues(alpha: 0.15), child: Icon(
                              Icons.business, color:
                                  _statusColor(context, application.status),
                            ),
                          ), title: Text(application.role),
                          subtitle: Text( '${application.company} • '
                            '${application.location}\n'
                            'Deadline ${formatDate(application.deadline)}'
                            '${daysLeft >= 0 ? ' ($daysLeft days left)' : ' (passed)'}'
                            ' • ${application.salary}',
                          ), isThreeLine: true,
                          trailing: Chip( label: Text(application.status),
                            visualDensity: VisualDensity.compact,
                          ), onTap: () => _showDetails(application),
                          onLongPress: () => _confirmDelete(application),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
