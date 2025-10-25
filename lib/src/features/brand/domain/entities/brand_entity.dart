import 'package:equatable/equatable.dart';

class BrandEntity extends Equatable {
    const BrandEntity({
         this.collection,
         this.data,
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
        required this.name,
    });

    final int? id;
    final String? name;

    

}
