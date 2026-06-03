import 'package:clean_architecture/core/error/failures.dart';
import 'package:clean_architecture/features/batch/data/repositories/batch_repository.dart';
import 'package:clean_architecture/features/batch/domain/entities/batch_entity.dart';
import 'package:clean_architecture/features/batch/domain/repositories/batch_repository.dart';
import 'package:clean_architecture/features/batch/domain/usecases/app_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class CreateBatchUsecaseParams extends Equatable {
  final String batchName;

  const CreateBatchUsecaseParams({required this.batchName});

  @override
  List<Object?> get props => [batchName];
}

final createBatchUsecaseProvider = Provider<CreateBatchUsecase>((ref) {
  return CreateBatchUsecase(batchRepository: ref.read(batchRepositoryProvider));
});

class CreateBatchUsecase
    implements UsecaseWithParams<bool, CreateBatchUsecaseParams> {
  final IBatchRepository _batchRepository;

  CreateBatchUsecase({required IBatchRepository batchRepository})
    : _batchRepository = batchRepository;

  @override
  Future<Either<Failure, bool>> call(CreateBatchUsecaseParams params) {
    final batchEntity = BatchEntity(batchName: params.batchName);

    return _batchRepository.createBatch(batchEntity);
  }
}
