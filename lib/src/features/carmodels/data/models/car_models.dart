import 'package:Pitstop_Partner/src/features/carmodels/domain/entities/car_models_entity.dart';

class CarModels extends CarModelsEntity {
    const CarModels({
        super.collection,
        super.data,
    });


    factory CarModels.fromJson(Map<String, dynamic> json){ 
        return CarModels(
            collection: json["collection"] != null ? Collection.fromJson(json["collection"] as Map<String, dynamic>) : null,
            data: (json["data"] as List<dynamic>).map((e) => Datum.fromJson(e as Map<String, dynamic>)).toList(),
        );
    }



}

extension CarModelsMapper on CarModels {
  CarModelsEntity toEntity() {
    return CarModelsEntity(collection: collection, data: data);
  }
} 

class Collection extends CollectionEntity {
    Collection({
        super.url,
        super.count,
        super.pages,
        super.total,
        super.next,
        super.prev,
        super.first,
        super.last,
    });

    factory Collection.fromJson(Map<String, dynamic> json){ 
        return Collection(
            url: json["url"],
            count: json["count"],
            pages: json["pages"],
            total: json["total"],
            next: json["next"],
            prev: json["prev"],
            first: json["first"],
            last: json["last"],
        );
    }

}

class Datum extends DatumEntity {
    Datum({
        super.id,
        super.makeId,
        super.make,
        super.name,
    });

    factory Datum.fromJson(Map<String, dynamic> json){ 
        return Datum(
            id: json["id"],
            makeId: json["make_id"],
            make: json["make"],
            name: json["name"],
        );
    }

}
