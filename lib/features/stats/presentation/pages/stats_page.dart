import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:intl/intl.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_entity.dart';
import 'package:myapp/features/stats/presentation/cubits/stats_cubit.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  TimeStampType _selectedTimeframe = TimeStampType.day;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      _fetchDataBasedOnActiveTab();
    });
    // Initial data fetch
    _fetchInitialData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appBarColor = Theme.of(context).primaryColor;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Stats'),
          centerTitle: true,
          backgroundColor: appBarColor,
        ),
        body: Column(
          children: [
            // Rounded Tab Bar
            Container(
              decoration: BoxDecoration(
                color: appBarColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20.0),
                  bottomRight: Radius.circular(20.0),
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: TabBar(
                  controller: _tabController,
                  indicator: const BoxDecoration(),
                  dividerColor: Colors.transparent,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'Focus Sessions'),
                    Tab(text: 'Tasks'),
                  ],
                ),
              ),
            ),

            // Tab Bar View
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildFocusSessionsPage(),
                  _buildTasksPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to fetch initial data
  void _fetchInitialData() {
    if (_tabController.index == 0) {
      context.read<StatsCubit>().fetchFocusSessions(
            date: _selectedDate,
            timeSpan: _selectedTimeframe,
          );
    } else if (_tabController.index == 1) {
      context.read<StatsCubit>().fetchTasks(
            date: _selectedDate,
            timeSpan: _selectedTimeframe,
          );
    }
  }

  // Fetch data based on the active tab
  void _fetchDataBasedOnActiveTab() {
    if (_tabController.index == 0) {
      // Focus Sessions tab
      context.read<StatsCubit>().fetchFocusSessions(
            date: _selectedDate,
            timeSpan: _selectedTimeframe,
          );
    } else if (_tabController.index == 1) {
      // Tasks tab
      context.read<StatsCubit>().fetchTasks(
            date: _selectedDate,
            timeSpan: _selectedTimeframe,
          );
    }
  }

  // Fetch data based on timeframe and date selection
  void _fetchDataBasedOnSelection() {
    if (_tabController.index == 0) {
      context.read<StatsCubit>().fetchFocusSessions(
            date: _selectedDate,
            timeSpan: _selectedTimeframe,
          );
    } else if (_tabController.index == 1) {
      context.read<StatsCubit>().fetchTasks(
            date: _selectedDate,
            timeSpan: _selectedTimeframe,
          );
    }
  }

  // Helper method to build Focus Sessions page
  Widget _buildFocusSessionsPage() {
    return Column(
      children: [
        // Timeframe Selector
        SegmentedButton<TimeStampType>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: TimeStampType.day, label: Text('Day')),
            ButtonSegment(value: TimeStampType.week, label: Text('Week')),
            ButtonSegment(value: TimeStampType.month, label: Text('Month')),
            ButtonSegment(value: TimeStampType.year, label: Text('Year')),
          ],
          selected: {_selectedTimeframe},
          onSelectionChanged: (Set<TimeStampType> newSelection) {
            setState(() {
              _changeTimeframe(newSelection.first);
              // _selectedTimeframe = newSelection.first;
            });
          },
        ),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_left),
                onPressed: () => _changeDate(-1), // Decrease date
              ),
              Text(_getFormattedDate()), // Display formatted date

              // Reset button - conditionally transparent and disabled
              IconButton(
                icon: Icon(
                  Icons.refresh,
                  size: 24,
                  color: (_selectedDate.year < DateTime.now().year ||
                          _selectedDate.month < DateTime.now().month ||
                          _selectedDate.day < DateTime.now().day)
                      ? null // Default color (enabled)
                      : Colors.transparent, // Transparent (disabled)
                ),
                onPressed: (_selectedDate.year < DateTime.now().year ||
                        _selectedDate.month < DateTime.now().month ||
                        _selectedDate.day < DateTime.now().day)
                    ? () {
                        setState(() {
                          _selectedDate = DateTime.now();
                        });
                        _fetchDataBasedOnSelection();
                      }
                    : null, // Disabled
              ),

              // Right button - conditionally transparent and disabled
              IconButton(
                icon: Icon(
                  Icons.arrow_right,
                  color: (_selectedDate.year < DateTime.now().year ||
                          _selectedDate.month < DateTime.now().month ||
                          _selectedDate.day < DateTime.now().day)
                      ? null // Default color (enabled)
                      : Colors.transparent, // Transparent (disabled)
                ),
                onPressed: (_selectedDate.year < DateTime.now().year ||
                        _selectedDate.month < DateTime.now().month ||
                        _selectedDate.day < DateTime.now().day)
                    ? () => _changeDate(1) // Increase date
                    : null, // Disabled
              ),
            ],
          ),
        ),

        // Content based on selected timeframe
        Expanded(
          child: _buildFocusSessionsContent(_selectedTimeframe),
        ),
      ],
    );
  }

  // Helper method to build Tasks page
  Widget _buildTasksPage() {
    return const Center(child: Text('Tasks Content'));
  }

  // Build content for Focus Sessions page based on selected timeframe
  Widget _buildFocusSessionsContent(TimeStampType timeframe) {
    return BlocBuilder<StatsCubit, StatsState>(
      builder: (context, state) {
        if (state is FocusSessionsLoaded) {
          // Data for the charts
          final focusSessions = state.focusSessions;

          // Build the chart based on the selected timeframe
          switch (timeframe) {
            case TimeStampType.day:
              return _buildDailyChart(focusSessions);
            case TimeStampType.week:
              return _buildWeeklyChart(focusSessions);
            case TimeStampType.month:
              return _buildMonthlyChart(focusSessions);
            case TimeStampType.year:
              return _buildYearlyChart(focusSessions);
            default:
              return const SizedBox.shrink();
          }
        } else if (state is StatsError) {
          return Center(child: Text(state.message));
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }

  // Get formatted date string based on _selectedTimeframe
  String _getFormattedDate() {
    switch (_selectedTimeframe) {
      case TimeStampType.day:
        return DateFormat('d MMM yyyy').format(_selectedDate);
      case TimeStampType.week:
        final firstDayOfWeek =
            _selectedDate.subtract(Duration(days: _selectedDate.weekday - 1));
        final lastDayOfWeek = firstDayOfWeek.add(const Duration(days: 6));
        return '${DateFormat('d MMM').format(firstDayOfWeek)} - ${DateFormat('d MMM yyyy').format(lastDayOfWeek)}';
      case TimeStampType.month:
        return DateFormat('MMM yyyy').format(_selectedDate);
      case TimeStampType.year:
        return DateFormat('yyyy').format(_selectedDate);
      default:
        return '';
    }
  }

  // Change the selected date by the given increment
  void _changeDate(int increment) {
    setState(() {
      switch (_selectedTimeframe) {
        case TimeStampType.day:
          _selectedDate = _selectedDate.add(Duration(days: increment));
          break;
        case TimeStampType.week:
          _selectedDate = _selectedDate.add(Duration(days: increment * 7));
          break;
        case TimeStampType.month:
          _selectedDate = DateTime(_selectedDate.year,
              _selectedDate.month + increment, _selectedDate.day);
          break;
        case TimeStampType.year:
          _selectedDate = DateTime(_selectedDate.year + increment,
              _selectedDate.month, _selectedDate.day);
          break;
      }
    });
    // Fetch data after date change
    _fetchDataBasedOnSelection();
  }

  // Change selected timeframe
  void _changeTimeframe(TimeStampType timeframe) {
    setState(() {
      _selectedTimeframe = timeframe;
    });

    // Fetch data after timeframe change
    _fetchDataBasedOnSelection();
  }

  Widget _buildDailyChart(List<FocusSessionEntity?> focusSessions) {
    // 1. Process data: Group focus sessions by hour and calculate total focus time
    final hourlyData = <int, double>{}; // hour -> total minutes

    // Initialize all hours with 0 minutes
    for (int hour = 0; hour < 24; hour++) {
      hourlyData[hour] = 0;
    }

    // Iterate through focusSessions and update hourlyData
    for (final session in focusSessions) {
      if (session != null) {
        // Check for null values
        final hour = session.startTime.hour;
        hourlyData[hour] =
            (hourlyData[hour] ?? 0) + (session.focusSeconds / 60);
      }
    }

    // 2. Create BarChartData:
    final barGroups = hourlyData.entries.map((entry) {
      return BarChartGroupData(
        x: entry.key, // Hour (0-23)
        barRods: [
          BarChartRodData(
            toY: entry.value, // Total minutes for the hour
            color: Colors.blue,
            width: 10,
          ),
        ],
      );
    }).toList();

    // 3. Build the BarChart widget:
    return SizedBox(
      // Wrap with SizedBox for better layout control
      height: 200, // Set a desired height for the chart
      child: BarChart(
        BarChartData(
          // Customize chart appearance:
          barTouchData:
              BarTouchData(enabled: false), // Disable touch interactions
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (double value, TitleMeta meta) {
                  final hour = value.toInt();
                  if (hour % 6 == 0) {
                    // Show label only for every 6th hour
                    return Text('${hour.toString().padLeft(2, '0')}:00');
                  } else {
                    return const SizedBox.shrink(); // Hide other labels
                  }
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30, // Reserve space for y-axis labels
                getTitlesWidget: (double value, TitleMeta meta) {
                  return Text('${value.toInt()}'); // Display minutes labels
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false), // Hide chart border
          barGroups: barGroups, // Add the bar groups
          gridData: FlGridData(show: false), // Hide grid lines
        ),
      ),
    );
  }

  Widget _buildWeeklyChart(List<FocusSessionEntity?> focusSessions) {
    // 1. Process data: Group focus sessions by weekday and calculate total focus time
    final weeklyData = <int, double>{}; // weekday (1-7) -> total minutes

    // Initialize all weekdays with 0 minutes
    for (int weekday = 1; weekday <= 7; weekday++) {
      weeklyData[weekday] = 0;
    }

    // Iterate through focusSessions and update weeklyData
    for (final session in focusSessions) {
      if (session != null) {
        final weekday = session.startTime.weekday;
        weeklyData[weekday] =
            (weeklyData[weekday] ?? 0) + (session.focusSeconds / 60);
      }
    }

    // 2. Create BarChartData:
    final barGroups = weeklyData.entries.map((entry) {
      return BarChartGroupData(
        x: entry.key, // Weekday (1-7)
        barRods: [
          BarChartRodData(
            toY: entry.value, // Total minutes for the weekday
            color: Colors.blue,
            width: 10,
          ),
        ],
      );
    }).toList();

    // 3. Build the BarChart widget:
    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (double value, TitleMeta meta) {
                  final weekday = value.toInt();
                  // Get weekday abbreviation (e.g., Mon, Tue, Wed)
                  final weekdayAbbreviation = DateFormat.E().format(
                    DateTime.now().subtract(
                      Duration(days: DateTime.now().weekday - weekday),
                    ),
                  );
                  return Text(weekdayAbbreviation);
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          barGroups: barGroups,
          gridData: FlGridData(show: false),
        ),
      ),
    );
  }

  Widget _buildMonthlyChart(List<FocusSessionEntity?> focusSessions) {
    // 1. Process data: Group focus sessions by day of the month and calculate total focus time
    final monthlyData =
        <int, double>{}; // day of the month (1-31) -> total minutes

    // Initialize all days of the month with 0 minutes
    for (int day = 1; day <= 31; day++) {
      monthlyData[day] = 0;
    }

    // Iterate through focusSessions and update monthlyData
    for (final session in focusSessions) {
      if (session != null) {
        final dayOfMonth = session.startTime.day;
        monthlyData[dayOfMonth] =
            (monthlyData[dayOfMonth] ?? 0) + (session.focusSeconds / 60);
      }
    }

    // 2. Create BarChartData:
    final barGroups = monthlyData.entries.map((entry) {
      return BarChartGroupData(
        x: entry.key, // Day of the month (1-31)
        barRods: [
          BarChartRodData(
            toY: entry.value, // Total minutes for the day
            color: Colors.blue,
            width: 10,
          ),
        ],
      );
    }).toList();

    // 3. Build the BarChart widget:
    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (double value, TitleMeta meta) {
                  final dayOfMonth = value.toInt();
                  if (dayOfMonth == 1 ||
                      dayOfMonth == 8 ||
                      dayOfMonth == 15 ||
                      dayOfMonth == 23 ||
                      dayOfMonth == 30) {
                    return Text('$dayOfMonth');
                  } else {
                    return const SizedBox.shrink(); // Hide other labels
                  }
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          barGroups: barGroups,
          gridData: FlGridData(show: false),
        ),
      ),
    );
  }

  Widget _buildYearlyChart(List<FocusSessionEntity?> focusSessions) {
    // 1. Process data: Group focus sessions by month and calculate total focus time
    final yearlyData = <int, double>{}; // month (1-12) -> total minutes

    // Initialize all months with 0 minutes
    for (int month = 1; month <= 12; month++) {
      yearlyData[month] = 0;
    }

    // Iterate through focusSessions and update yearlyData
    for (final session in focusSessions) {
      if (session != null) {
        final month = session.startTime.month;
        yearlyData[month] =
            (yearlyData[month] ?? 0) + (session.focusSeconds / 60);
      }
    }

    // 2. Create BarChartData:
    final barGroups = yearlyData.entries.map((entry) {
      return BarChartGroupData(
        x: entry.key, // Month (1-12)
        barRods: [
          BarChartRodData(
            toY: entry.value, // Total minutes for the month
            color: Colors.blue,
            width: 10,
          ),
        ],
      );
    }).toList();

    // 3. Build the BarChart widget:
    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (double value, TitleMeta meta) {
                  final month = value.toInt();
                  // Get month abbreviation (e.g., Jan, Feb, Mar)
                  final monthAbbreviation = DateFormat.MMM().format(
                    DateTime(DateTime.now().year, month),
                  );
                  return Text(monthAbbreviation);
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          barGroups: barGroups,
          gridData: FlGridData(show: false),
        ),
      ),
    );
  }
}
