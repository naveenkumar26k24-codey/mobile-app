import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../models/maintenance_task.dart';
import '../themes/app_colors.dart';
import '../themes/app_spacing.dart';
import '../utils/responsive.dart';
import '../widgets/metric_card.dart';
import '../widgets/page_frame.dart';

class MaintenanceTeamDashboardScreen extends StatefulWidget {
  const MaintenanceTeamDashboardScreen({
    super.key,
    required this.onOpenTask,
  });

  final ValueChanged<MaintenanceTask> onOpenTask;

  @override
  State<MaintenanceTeamDashboardScreen> createState() =>
      _MaintenanceTeamDashboardScreenState();
}

class _MaintenanceTeamDashboardScreenState
    extends State<MaintenanceTeamDashboardScreen> {
  int _selectedIndex = 0;

  static const _destinations = <NavigationDestination>[
    NavigationDestination(
      icon: Icon(Icons.dashboard_outlined),
      selectedIcon: Icon(Icons.dashboard_rounded),
      label: 'Overview',
    ),
    NavigationDestination(
      icon: Icon(Icons.build_outlined),
      selectedIcon: Icon(Icons.build_rounded),
      label: 'Tasks',
    ),
    NavigationDestination(
      icon: Icon(Icons.groups_outlined),
      selectedIcon: Icon(Icons.groups_rounded),
      label: 'Team',
    ),
  ];

  void _selectPage(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _MaintenanceOverview(
        onViewTasks: () => _selectPage(1),
        onOpenTask: widget.onOpenTask,
      ),
      _MaintenanceTasksPage(onOpenTask: widget.onOpenTask),
      const _MaintenanceTeamPage(),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = Responsive.sizeClassForWidth(constraints.maxWidth);
        final useRail = sizeClass != ScreenSizeClass.compact;
        final isExpanded = sizeClass == ScreenSizeClass.expanded;

        return Scaffold(
          appBar: AppBar(
            title: const Text('SignalSync Field Team'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.medium),
                child: Tooltip(
                  message: 'Sample maintenance team',
                  child: CircleAvatar(
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    foregroundColor:
                        Theme.of(context).colorScheme.onPrimaryContainer,
                    child: const Icon(Icons.engineering_outlined),
                  ),
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: Row(
              children: [
                if (useRail) ...[
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: _selectPage,
                    extended: isExpanded,
                    labelType: isExpanded
                        ? NavigationRailLabelType.none
                        : NavigationRailLabelType.all,
                    destinations: _destinations
                        .map(
                          (destination) => NavigationRailDestination(
                            icon: destination.icon,
                            selectedIcon: destination.selectedIcon,
                            label: Text(destination.label),
                          ),
                        )
                        .toList(),
                  ),
                  const VerticalDivider(width: 1, thickness: 1),
                ],
                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: pages,
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: useRail
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _selectPage,
                  destinations: _destinations,
                ),
        );
      },
    );
  }
}

class _MaintenanceOverview extends StatelessWidget {
  const _MaintenanceOverview({
    required this.onViewTasks,
    required this.onOpenTask,
  });

  final VoidCallback onViewTasks;
  final ValueChanged<MaintenanceTask> onOpenTask;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tasks = SignalSyncData.maintenanceTasks;
    final assignedCount = _countTasks(tasks, MaintenanceTaskStatus.assigned);
    final pendingCount =
        _countTasks(tasks, MaintenanceTaskStatus.pendingRepair);
    final ongoingCount = _countTasks(tasks, MaintenanceTaskStatus.ongoing);
    final completedCount = _countTasks(tasks, MaintenanceTaskStatus.completed);
    final metrics = <Widget>[
      MetricCard(
        icon: Icons.assignment_turned_in_outlined,
        value: '$assignedCount',
        label: 'Assigned tasks',
        footnote: 'Ready for field work',
        color: colors.primary,
      ),
      MetricCard(
        icon: Icons.pending_actions_rounded,
        value: '$pendingCount',
        label: 'Pending repairs',
        footnote: 'Waiting to begin',
        color: _statusColor(MaintenanceTaskStatus.pendingRepair, theme),
      ),
      MetricCard(
        icon: Icons.engineering_outlined,
        value: '$ongoingCount',
        label: 'Ongoing repairs',
        footnote: 'Being worked on',
        color: colors.secondary,
      ),
      MetricCard(
        icon: Icons.task_alt_rounded,
        value: '$completedCount',
        label: 'Completed repairs',
        footnote: 'Checks completed',
        color: AppColors.successFor(theme),
      ),
    ];

    return PageFrame(
      maxWidth: 1120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            eyebrow: 'FIELD OPERATIONS',
            title: 'Maintenance Team Dashboard',
            subtitle: 'Coordinate assigned signal repairs across your area.',
            trailing: const _ShiftBadge(),
          ),
          const SizedBox(height: AppSpacing.large),
          _MaintenanceBanner(
            activeCount: assignedCount + pendingCount + ongoingCount,
          ),
          const SizedBox(height: AppSpacing.large),
          Text('Workload summary', style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.medium),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 900 ? 4 : 2;
              final spacing = AppSpacing.medium;
              final cardWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final metric in metrics)
                    SizedBox(width: cardWidth, child: metric),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xLarge),
          Row(
            children: [
              Expanded(
                child: Text('Task lists', style: theme.textTheme.titleLarge),
              ),
              TextButton.icon(
                onPressed: onViewTasks,
                icon: const Icon(Icons.list_alt_rounded),
                label: const Text('All tasks'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.small),
          for (final status in MaintenanceTaskStatus.values) ...[
            _TaskStatusSection(
              status: status,
              tasks: tasks
                  .where((task) => task.status == status)
                  .take(status == MaintenanceTaskStatus.completed ? 2 : 3)
                  .toList(),
              totalCount: _countTasks(tasks, status),
              onViewAll: onViewTasks,
              onOpenTask: onOpenTask,
            ),
            const SizedBox(height: AppSpacing.medium),
          ],
          Text(
            'Task assignments and repair updates are sample data only.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _TaskStatusSection extends StatelessWidget {
  const _TaskStatusSection({
    required this.status,
    required this.tasks,
    required this.totalCount,
    required this.onViewAll,
    required this.onOpenTask,
  });

  final MaintenanceTaskStatus status;
  final List<MaintenanceTask> tasks;
  final int totalCount;
  final VoidCallback onViewAll;
  final ValueChanged<MaintenanceTask> onOpenTask;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _sectionTitle(status),
                style: theme.textTheme.titleMedium,
              ),
            ),
            Text(
              '$totalCount',
              style: theme.textTheme.labelLarge?.copyWith(
                color: _statusColor(status, theme),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.small),
        if (tasks.isEmpty)
          _EmptyTaskState(status: status)
        else
          for (final task in tasks) ...[
            _MaintenanceTaskCard(
              task: task,
              onOpenTask: () => onOpenTask(task),
            ),
            const SizedBox(height: AppSpacing.small),
          ],
        if (tasks.length < totalCount)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onViewAll,
              child: const Text('View all tasks'),
            ),
          ),
      ],
    );
  }
}

class _MaintenanceTasksPage extends StatefulWidget {
  const _MaintenanceTasksPage({required this.onOpenTask});

  final ValueChanged<MaintenanceTask> onOpenTask;

  @override
  State<_MaintenanceTasksPage> createState() => _MaintenanceTasksPageState();
}

class _MaintenanceTasksPageState extends State<_MaintenanceTasksPage> {
  final _searchController = TextEditingController();
  MaintenanceTaskStatus? _statusFilter;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() => _statusFilter = null);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _searchController.text.trim().toLowerCase();
    final tasks = SignalSyncData.maintenanceTasks.where((task) {
      final matchesStatus =
          _statusFilter == null || task.status == _statusFilter;
      final searchableValues = [
        task.taskId,
        task.reportId,
        task.junctionName,
        task.locationLabel,
        task.faultType,
        task.status.label,
        task.technician,
        task.priority.label,
      ];
      final matchesSearch = query.isEmpty ||
          searchableValues.any((value) => value.toLowerCase().contains(query));

      return matchesStatus && matchesSearch;
    }).toList();
    final countLabel = tasks.length == 1 ? 'task' : 'tasks';

    return PageFrame(
      maxWidth: 1000,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(
            eyebrow: 'FIELD WORK QUEUE',
            title: 'Assigned tasks',
            subtitle: 'Find repair work by task, location, status, or crew.',
          ),
          const SizedBox(height: AppSpacing.large),
          TextField(
            key: const ValueKey('maintenance-task-search'),
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: 'Search tasks',
              hintText: 'Task ID, report, junction, or technician',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchController.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: _clearSearch,
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          SizedBox(
            height: 48,
            child: SingleChildScrollView(
              key: const ValueKey('maintenance-task-status-filters'),
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _TaskFilterChip(
                    label: 'All',
                    selected: _statusFilter == null,
                    onSelected: () => setState(() => _statusFilter = null),
                  ),
                  for (final status in MaintenanceTaskStatus.values)
                    _TaskFilterChip(
                      label: status.label,
                      selected: _statusFilter == status,
                      onSelected: () =>
                          setState(() => _statusFilter = status),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${tasks.length} $countLabel',
                style: theme.textTheme.labelLarge,
              ),
              Text(
                'Sample tasks',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.small),
          if (tasks.isEmpty)
            _NoTasksFound(onClear: _clearFilters)
          else
            for (final task in tasks) ...[
              _MaintenanceTaskCard(
                task: task,
                onOpenTask: () => widget.onOpenTask(task),
              ),
              const SizedBox(height: AppSpacing.small),
            ],
        ],
      ),
    );
  }
}

class _TaskFilterChip extends StatelessWidget {
  const _TaskFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.small),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onSelected(),
      ),
    );
  }
}

class _MaintenanceTaskCard extends StatelessWidget {
  const _MaintenanceTaskCard({
    required this.task,
    required this.onOpenTask,
  });

  final MaintenanceTask task;
  final VoidCallback onOpenTask;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final statusColor = _statusColor(task.status, theme);

    return Card(
      child: ExpansionTile(
        key: PageStorageKey<String>(task.taskId),
        leading: CircleAvatar(
          backgroundColor: statusColor.withValues(alpha: 0.12),
          foregroundColor: statusColor,
          child: Icon(_statusIcon(task.status)),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(task.taskId, style: theme.textTheme.titleSmall),
            ),
            _TaskStatusBadge(status: task.status, color: statusColor),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xSmall),
          child: Text(
            '${task.reportId} · ${task.faultType} · ${task.junctionName}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.standard,
          0,
          AppSpacing.standard,
          AppSpacing.standard,
        ),
        children: [
          Divider(color: colors.outlineVariant),
          Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              _TaskDetailBadge(
                icon: Icons.person_outline_rounded,
                label: task.technician,
              ),
              _TaskDetailBadge(
                icon: Icons.priority_high_rounded,
                label: '${task.priority.label} priority',
              ),
              _TaskDetailBadge(
                icon: Icons.schedule_rounded,
                label: task.dateLabel,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          _TaskTextDetail(
            label: 'Location',
            value: '${task.junctionName}, ${task.locationLabel}',
          ),
          const SizedBox(height: AppSpacing.small),
          _TaskTextDetail(
            label: 'Task details',
            value: task.description,
          ),
          const SizedBox(height: AppSpacing.small),
          _TaskTextDetail(
            label: 'Team notes',
            value: task.teamNotes,
          ),
          const SizedBox(height: AppSpacing.medium),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onOpenTask,
              icon: const Icon(Icons.open_in_new_rounded),
              label: const Text('Open task details'),
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskDetailBadge extends StatelessWidget {
  const _TaskDetailBadge({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: colors.secondary),
          const SizedBox(width: AppSpacing.xSmall),
          Text(label, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}

class _TaskTextDetail extends StatelessWidget {
  const _TaskTextDetail({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: AppSpacing.xSmall),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _TaskStatusBadge extends StatelessWidget {
  const _TaskStatusBadge({
    required this.status,
    required this.color,
  });

  final MaintenanceTaskStatus status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        status.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _MaintenanceBanner extends StatelessWidget {
  const _MaintenanceBanner({required this.activeCount});

  final int activeCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.standard),
        child: Row(
          children: [
            Icon(
              Icons.health_and_safety_rounded,
              color: colors.onPrimaryContainer,
              size: 28,
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Field response overview',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    '$activeCount open repair tasks in this sample queue.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            Icon(Icons.route_outlined, color: colors.onPrimaryContainer),
          ],
        ),
      ),
    );
  }
}

class _ShiftBadge extends StatelessWidget {
  const _ShiftBadge();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        'DAY SHIFT',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colors.onSecondaryContainer,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _MaintenanceTeamPage extends StatelessWidget {
  const _MaintenanceTeamPage();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return PageFrame(
      maxWidth: 900,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(
            eyebrow: 'CREW INFORMATION',
            title: 'Maintenance team',
            subtitle: 'Sample crew roster for today’s signal response shift.',
          ),
          const SizedBox(height: AppSpacing.large),
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: colors.surface,
                    foregroundColor: colors.primary,
                    child: const Icon(Icons.engineering_rounded, size: 30),
                  ),
                  const SizedBox(width: AppSpacing.medium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Signal Response Crew',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xSmall),
                        Text(
                          'On duty · Springfield service area',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.large),
          Text('Today’s roster', style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.medium),
          for (final member in _sampleCrew) ...[
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colors.secondaryContainer,
                  foregroundColor: colors.onSecondaryContainer,
                  child: Text(member.initials),
                ),
                title: Text(member.name),
                subtitle: Text('${member.role} · ${member.assignment}'),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.small,
                    vertical: AppSpacing.xSmall,
                  ),
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    'On duty',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSecondaryContainer,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.small),
          ],
          Text(
            'Roster and assignments are sample data only.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _CrewMember {
  const _CrewMember({
    required this.name,
    required this.initials,
    required this.role,
    required this.assignment,
  });

  final String name;
  final String initials;
  final String role;
  final String assignment;
}

const _sampleCrew = <_CrewMember>[
  _CrewMember(
    name: 'Jordan Patel',
    initials: 'JP',
    role: 'Field technician',
    assignment: 'Crew A',
  ),
  _CrewMember(
    name: 'Morgan Lee',
    initials: 'ML',
    role: 'Electrical technician',
    assignment: 'Crew B',
  ),
  _CrewMember(
    name: 'Casey Rivera',
    initials: 'CR',
    role: 'Signal specialist',
    assignment: 'Crew C',
  ),
];

class _EmptyTaskState extends StatelessWidget {
  const _EmptyTaskState({required this.status});

  final MaintenanceTaskStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Row(
          children: [
            Icon(_statusIcon(status), color: colors.onSurfaceVariant),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Text(
                'No ${status.label.toLowerCase()} tasks in this sample queue.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoTasksFound extends StatelessWidget {
  const _NoTasksFound({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          children: [
            Icon(Icons.search_off_rounded, color: colors.onSurfaceVariant),
            const SizedBox(height: AppSpacing.small),
            Text('No tasks found', style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Try another search or status filter.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.small),
            TextButton(
              onPressed: onClear,
              child: const Text('Clear filters'),
            ),
          ],
        ),
      ),
    );
  }
}

int _countTasks(List<MaintenanceTask> tasks, MaintenanceTaskStatus status) {
  return tasks.where((task) => task.status == status).length;
}

String _sectionTitle(MaintenanceTaskStatus status) {
  return switch (status) {
    MaintenanceTaskStatus.assigned => 'Assigned tasks',
    MaintenanceTaskStatus.pendingRepair => 'Pending repairs',
    MaintenanceTaskStatus.ongoing => 'Ongoing repairs',
    MaintenanceTaskStatus.completed => 'Completed repairs',
  };
}

Color _statusColor(MaintenanceTaskStatus status, ThemeData theme) {
  final colors = theme.colorScheme;

  return switch (status) {
    MaintenanceTaskStatus.assigned => colors.primary,
    MaintenanceTaskStatus.pendingRepair => theme.brightness == Brightness.dark
        ? colors.tertiary
        : AppColors.amber,
    MaintenanceTaskStatus.ongoing => colors.secondary,
    MaintenanceTaskStatus.completed => AppColors.successFor(theme),
  };
}

IconData _statusIcon(MaintenanceTaskStatus status) {
  return switch (status) {
    MaintenanceTaskStatus.assigned => Icons.assignment_turned_in_outlined,
    MaintenanceTaskStatus.pendingRepair => Icons.pending_actions_rounded,
    MaintenanceTaskStatus.ongoing => Icons.engineering_outlined,
    MaintenanceTaskStatus.completed => Icons.task_alt_rounded,
  };
}
