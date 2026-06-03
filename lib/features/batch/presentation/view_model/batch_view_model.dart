// import 'package:clean_architecture/features/batch/domain/usecases/create_batch_usecase.dart';
// import 'package:clean_architecture/features/batch/domain/usecases/get_all_batch_usecase.dart';
// import 'package:clean_architecture/features/batch/domain/usecases/update_batch_usecase.dart';
// import 'package:clean_architecture/features/batch/presentation/state/batch_state.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class BatchViewModel extends Notifier<BatchState> {
//   late final GetAllBatchUsecase _getAllBatchUsecase;
//   late final UpdateBatchUsecase _updateBatchUsecase;
//   late final CreateBatchUsecase _createBatchUsecase;

//   @override
//   BatchState build() {
//     _getAllBatchUsecase = ref.read(getAllBatchUsecaseProvider);
//     _updateBatchUsecase = ref.read(updateBatchUsecaseProvider);
//     _createBatchUsecase = ref.read(createBatchUsecaseProvider);

//     return const BatchState();
//   }

//   Future<void> getAllBatches() async {
//     state = state.copyWith(status: BatchStatus.loading);

//     await Future.delayed(const Duration(seconds: 2));

//     final result = await _getAllBatchUsecase();

//     result.fold(
//       (failure) {
//         state = state.copyWith(
//           status: BatchStatus.error,
//           errorMessage: failure.message,
//         );
//       },
//       (batches) {
//         state = state.copyWith(
//           status: BatchStatus.loaded,
//           batches: batches,
//         );
//       },
//     );
//   }

//   Future<void> createBatch(String batchName) async {
//     state = state.copyWith(status: BatchStatus.loading);

//     final result = await _createBatchUsecase(
//       CreateBatchUsecaseParams(batchName: batchName),
//     );

//     result.fold(
//       (failure) {
//         state = state.copyWith(
//           status: BatchStatus.error,
//           errorMessage: failure.message,
//         );
//       },
//       (_) async {
//         await getAllBatches();
//       },
//     );
//   }

//   Future<void> updateBatch({
//     required String batchId,
//     required String batchName,
//   }) async {
//     state = state.copyWith(status: BatchStatus.loading);

//     final result = await _updateBatchUsecase(
//       UpdateBatchUsecaseParams(
//         batchId: batchId,
//         batchName: batchName,
//       ),
//     );

//     result.fold(
//       (failure) {
//         state = state.copyWith(
//           status: BatchStatus.error,
//           errorMessage: failure.message,
//         );
//       },
//       (_) async {
//         await getAllBatches();
//       },
//     );
//   }
// }

// final batchViewmodelProvider = NotifierProvider<BatchViewModel, BatchState>(
//   BatchViewModel.new,
// );