import 'package:flutter/material.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../data_modal/event_models.dart';

class EventTypeDropdown extends StatelessWidget {
  final String selectedType;
  final Function(String) onChanged;
  final String? hintText;
  final bool isRequired;

  const EventTypeDropdown({
    Key? key,
    required this.selectedType,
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
            'Event Type *',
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
            value: selectedType.isNotEmpty ? selectedType : null,
            decoration: InputDecoration(
              hintText: hintText ?? 'Select Event Type',
              hintStyle: MyTextTheme.smallBCB.copyWith(color: Colors.grey[500]),
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 12, v: 8),
            ),
            items: EventType.allTypes.map((type) {
              return DropdownMenuItem<String>(
                value: type,
                child: Row(
                  children: [
                    Icon(
                      _getTypeIcon(type),
                      size: 16,
                      color: _getTypeColor(type),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      EventType.getDisplayName(type),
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
                      return 'Please select event type';
                    }
                    return null;
                  }
                : null,
          ),
        ),
      ],
    );
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case EventType.cultural:
        return Icons.palette;
      case EventType.competition:
        return Icons.emoji_events;
      case EventType.event:
        return Icons.event;
      case EventType.meeting:
        return Icons.people;
      case EventType.other:
        return Icons.category;
      default:
        return Icons.category;
    }
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case EventType.cultural:
        return Colors.purple;
      case EventType.competition:
        return Colors.orange;
      case EventType.event:
        return Colors.blue;
      case EventType.meeting:
        return Colors.green;
      case EventType.other:
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }
}
