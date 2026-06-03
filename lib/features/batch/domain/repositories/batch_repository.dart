import 'package:clean_architecture/core/error/failures.dart';
import 'package:clean_architecture/features/batch/domain/entities/batch_entity.dart';
import 'package:dartz/dartz.dart';

//100%

abstract interface class IBatchRepository {
  //34-a, 35-a, 36-b
  Future<Either<Failure, List<BatchEntity>>> getAllBatches();
  Future<Either<Failure, BatchEntity>> getBatchById(String batchId);
  Future<Either<Failure, bool>> createBatch(BatchEntity entity);
  Future<Either<Failure, bool>> updateBatch(BatchEntity entity);
  Future<Either<Failure, bool>> deleteBatch(String batchId);
}

// Return type: J pani huna sakyo
// parameter j pani huna sakyo

// int add(int a, int b)

// double add (double b)

// Generic class 

// T add(Y)

// successType add(Params)