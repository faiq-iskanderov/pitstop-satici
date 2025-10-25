import 'package:equatable/equatable.dart';

class CarModelsEntity extends Equatable {
    const CarModelsEntity({
        required this.collection,
        required this.data,
    });

    final CollectionEntity? collection;
    final List<DatumEntity>? data;
    
      @override
      List<Object?> get props => [collection, data];

}

class CollectionEntity {
    CollectionEntity({
        required this.url,
        required this.count,
        required this.pages,
        required this.total,
        required this.next,
        required this.prev,
        required this.first,
        required this.last,
    });

    final String? url;
    final int? count;
    final int? pages;
    final int? total;
    final String? next;
    final String? prev;
    final String? first;
    final String? last;

}

class DatumEntity {
    DatumEntity({
        required this.id,
        required this.makeId,
        required this.make,
        required this.name,
    });

    final int? id;
    final int? makeId;
    final String? make;
    final String? name;


}
