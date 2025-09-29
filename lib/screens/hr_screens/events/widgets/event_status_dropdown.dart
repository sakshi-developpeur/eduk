import 'package:flutter/material.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../data_modal/event_models.dart';

class EventStatusDropdown extends StatelessWidget {
  final String selectedStatus;
  final Function(String) onChanged;
  final String? hintText;
  final bool isRequired;

  const EventStatusDropdown({
    Key? key,
    required this.selectedStatus,
    required this.onChanged,
    this.hintText,
    this.isRequired = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isRequired) ...[
          Text(
            'Event Status *',
            style: MyTextTheme.smallBCB.copyWith(
              color: AppColor.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.borderColor),
            borderRadius: AppRadius.all(8),
          ),
          child: DropdownButtonFormField<String>(
            value: selectedStatus.isNotEmpty ? selectedStatus : null,
            decoration: InputDecoration(
              hintText: hintText ?? 'Select Event Status',
              hintStyle: MyTextTheme.smallBCB.copyWith(color: Colors.grey[500]),
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 12, v: 8),
            ),
            items: EventStatus.allStatuses.map((status) {
              return DropdownMenuItem<String>(
                value: status,
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _getStatusColor(status),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      EventStatus.getDisplayName(status),
                      style: MyTextTheme.smallBCB,
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                onChanged(value);
              }
            },
            validator: isRequired
                ? (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select event status';
                    }
                    return null;
                  }
                : null,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case EventStatus.pending:
        return Colors.orange;
      case EventStatus.approved:
        return Colors.green;
      case EventStatus.upcoming:
        return Colors.blue;
      case EventStatus.completed:
        return Colors.purple;
      case EventStatus.cancelled:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
