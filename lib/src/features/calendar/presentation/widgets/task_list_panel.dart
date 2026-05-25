import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../calendar.dart';

class TaskListPanel extends StatelessWidget {
	const TaskListPanel({
		super.key,
		required this.tasks,
		required this.isLoading,
		required this.emptyText,
		required this.isInCompletedSection,
		required this.onToggle,
	});

	final List<CalendarTask> tasks;
	final bool isLoading;
	final String emptyText;
	final bool isInCompletedSection;
	final void Function(CalendarTask task, bool isCompleted)? onToggle;

	@override
	Widget build(BuildContext context) {
		final panelBody = Scrollbar(
			child: SingleChildScrollView(
				child: Column(
					children: [
						if (tasks.isEmpty)
							Padding(
								padding: const EdgeInsets.symmetric(vertical: 24),
								child: Text(
									emptyText,
									style: GoogleFonts.inter(
										color: const Color(0xFFD4E2F5),
										fontSize: 15,
										fontWeight: FontWeight.w500,
									),
								),
							),
						for (final task in tasks)
							_TaskRow(
								item: task,
								onToggle: onToggle,
								isInCompletedSection: isInCompletedSection,
							),
					],
				)
			),
		);

    if (isLoading) {
      return Skeletonizer(
        enabled: true,
        child: Container(
          height: 270,
				width: double.infinity,
				padding: const EdgeInsets.fromLTRB(16, 12, 14, 62),
				decoration: BoxDecoration(
					borderRadius: BorderRadius.circular(14),
					gradient: const LinearGradient(
						begin: Alignment.topCenter,
						end: Alignment.bottomCenter,
						colors: [Color(0xFF134FAF), Color(0xFF0C357E)],
					),
					boxShadow: [
						BoxShadow(
							color: Colors.black.withValues(alpha: 0.28),
							blurRadius: 14,
							offset: const Offset(0, 10),
						),
					],
				),
          child: const SizedBox.expand(),
        ),
      );
    }

		return Container(
      height: 270,
			width: double.infinity,
			padding: const EdgeInsets.fromLTRB(16, 12, 14, 62),
			decoration: BoxDecoration(
				borderRadius: BorderRadius.circular(14),
				gradient: const LinearGradient(
					begin: Alignment.topCenter,
					end: Alignment.bottomCenter,
					colors: [Color(0xFF134FAF), Color(0xFF0C357E)],
				),
				boxShadow: [
					BoxShadow(
						color: Colors.black.withValues(alpha: 0.28),
						blurRadius: 14,
						offset: const Offset(0, 10),
					),
				],
			),
			child: panelBody,
    );
	}
}

class _TaskRow extends StatelessWidget {
	final CalendarTask item;
	final void Function(CalendarTask task, bool isCompleted)? onToggle;
	final bool isInCompletedSection;

	const _TaskRow({
		required this.item,
		this.onToggle,
		this.isInCompletedSection = false,
	});

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(vertical: 13),
			child: Row(
				children: [
					Expanded(
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Text(
									item.title,
									style: GoogleFonts.inter(
										color: isInCompletedSection ? const Color(0xFFD4E2F5) : Colors.white,
										fontSize: 15,
										fontWeight: FontWeight.w600,
										decoration: isInCompletedSection ? TextDecoration.lineThrough : null,
										decorationColor: const Color(0xFFD4E2F5),
									),
								),
								Text(
									item.subtitle,
									style: GoogleFonts.inter(
										color: const Color(0xFFD4E2F5),
										fontSize: 14,
										fontWeight: FontWeight.w400,
										decoration: isInCompletedSection ? TextDecoration.lineThrough : null,
										decorationColor: const Color(0xFFD4E2F5),
									),
								),
							],
						),
					),
					InkWell(
						onTap: onToggle == null ? null : () => onToggle!(item, !item.isCompleted),
						borderRadius: BorderRadius.circular(20),
						child: Container(
              margin: EdgeInsets.only(right: 20),
							width: 20,
							height: 20,
							decoration: BoxDecoration(
								shape: BoxShape.circle,
								border: Border.all(color: Colors.white, width: 2),
								color: item.isCompleted ? Colors.white : Colors.transparent,
							),
							child: item.isCompleted
									? const Icon(Icons.check, color: Color(0xFF0C357E), size: 14)
									: null,
						),
					),
				],
			),
		);
	}
}
