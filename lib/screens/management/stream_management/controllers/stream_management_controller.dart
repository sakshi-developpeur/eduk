import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/stream_model.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';

class StreamManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  final RxList<StreamModel> streams = <StreamModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isFilterVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadStreams();
  }

  /// Load all streams
  Future<void> loadStreams() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllStreams);
      final List data = response.body?['data'] ?? [];
      streams.assignAll(data.map((e) => StreamModel.fromJson(e)).toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load streams: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh streams list
  Future<void> refreshStreams() async {
    await loadStreams();
  }

  /// Get filtered streams based on search query
  List<StreamModel> get filteredStreams {
    if (searchQuery.value.isEmpty) {
      return streams;
    }
    return streams.where((stream) {
      return stream.streamName.toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  /// Add new stream
  Future<void> addStream(String streamName) async {
    try {
      setLoadingState(true);
      final response = await _api.postApi(
        EndPoints.createStream,
        {
          'streamId': 0,
          'streamName': streamName,
          'isActive': true,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Stream added successfully');
        await loadStreams();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add stream: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update existing stream
  Future<void> updateStream(StreamModel streamModel, String streamName) async {
    try {
      setLoadingState(true);
      final response = await _api.putApiCall(
        EndPoints.updateStream,
        {
          'streamId': streamModel.streamId,
          'streamName': streamName,
          'isActive': streamModel.isActive,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Stream updated successfully');
        await loadStreams();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update stream: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete stream
  Future<void> deleteStream(StreamModel streamModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteStream,
        query: {'streamId': streamModel.streamId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Stream deleted successfully');
        await loadStreams();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete stream: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Toggle filter visibility
  void toggleFilter() {
    isFilterVisible.value = !isFilterVisible.value;
  }

  /// Clear search query
  void clearSearch() {
    searchQuery.value = '';
  }
}
