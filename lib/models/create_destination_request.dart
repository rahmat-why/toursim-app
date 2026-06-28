import 'package:image_picker/image_picker.dart';

class CreateDestinationRequest {
  final String name;
  final String description;
  final String provinceId;
  final String provinceName;

  final String? startDate;
  final String? endDate;

  final XFile? thumbnailFile;

  CreateDestinationRequest({
    required this.name,
    required this.description,
    required this.provinceId,
    required this.provinceName,
    this.startDate,
    this.endDate,
    this.thumbnailFile,
  });
}