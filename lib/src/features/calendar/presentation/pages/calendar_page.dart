import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../calendar.dart';
import 'package:gap/gap.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        return CalendarBloc(
          getTasksForMonth: context.read<GetTasksForMonth>(),
          getTaskTabs: context.read<GetTaskTabs>(),
          createTaskTab: context.read<CreateTaskTab>(),
          toggleTaskCompletion: context.read<ToggleTaskCompletion>(),
          upsertTask: context.read<UpsertTask>(),
        )..add(
          CalendarMonthLoadRequested(
            displayedMonth: DateTime(2026, 1, 1),
            selectedDate: DateTime(2026, 1, 15),
          ),
        );
      },
      child: Scaffold(
        body: AppGradientBackground(
          backgroundType: 1,
          child: SafeArea(
            child: BlocBuilder<CalendarBloc, CalendarState>(
              builder: (context, state) {
                final isLoading = state.status == CalendarStatus.loading ||
                    state.status == CalendarStatus.initial;
                if (isLoading) {
                  return Skeletonizer(
                    enabled: true,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(30, 10, 30, 110),
                      children: [
                        const Header(),
                        const SizedBox(height: 22),
                        Container(
                          height: 420,
                          decoration: BoxDecoration(
                            color: const Color(0xff000F22),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        Gap(26),
                        Container(
                          height: 270,
                          decoration: BoxDecoration(
                            color: const Color(0xff000F22),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView(
                  padding: const EdgeInsets.fromLTRB(30, 10, 30, 110),
                  children: [
                    const Header(),
                    // const CalendarTopBarWidget(),
                    const SizedBox(height: 22),
                    CalendarWidget(
                      displayedMonth: state.displayedMonth,
                      selectedDate: state.selectedDate,
                      taskDateKeys: state.taskDateKeys,
                      onDateSelected: (date) => context
                          .read<CalendarBloc>()
                          .add(CalendarDateSelected(date: date)),
                      onMonthChanged: (monthDate) {
                        final daysInMonth = DateTime(
                          monthDate.year,
                          monthDate.month + 1,
                          0,
                        ).day;
                        final safeDay = state.selectedDate.day.clamp(
                          1,
                          daysInMonth,
                        );
                        final selected = DateTime(
                          monthDate.year,
                          monthDate.month,
                          safeDay,
                        );

                        context.read<CalendarBloc>().add(
                          CalendarMonthLoadRequested(
                            displayedMonth: DateTime(
                              monthDate.year,
                              monthDate.month,
                              1,
                            ),
                            selectedDate: selected,
                          ),
                        );
                      },
                    ),
                    Gap(26),
                    TasksWidget(
                      selectedDate: state.selectedDate,
                      tasks: state.selectedTasks,
                      tabs: state.tabs,
                      selectedTabId: state.selectedTabId,
                      isLoading: false,
                      onToggleTask: (task, isCompleted) =>
                          context.read<CalendarBloc>().add(
                            CalendarTaskCompletionToggled(
                              taskId: task.id,
                              isCompleted: isCompleted,
                            ),
                          ),
                      onAddTask: (title, subtitle, tabId) async {
                        context.read<CalendarBloc>().add(
                          CalendarTaskAddRequested(
                            date: state.selectedDate,
                            title: title,
                            subtitle: subtitle,
                            tabId: tabId,
                          ),
                        );
                      },
                      onTabSelected: (tabId) {
                        context.read<CalendarBloc>().add(
                          CalendarTabSelected(tabId: tabId),
                        );
                      },
                      onCreateTab: (label) {
                        context.read<CalendarBloc>().add(
                          CalendarTabCreateRequested(label: label),
                        );
                      },
                    ),
                    if (state.status == CalendarStatus.failure &&
                        state.errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          state.errorMessage!,
                          style: const TextStyle(color: Colors.redAccent),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
