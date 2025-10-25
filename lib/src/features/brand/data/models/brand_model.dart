import 'package:Pitstop_Partner/src/features/brand/domain/entities/brand_entity.dart';

class BrandModel extends BrandEntity {
    const BrandModel({
         super.collection,
         super.data
    });  

    factory BrandModel.fromJson(Map<String, dynamic> json) {
      return BrandModel(
        collection: json["collection"] != null ? CollectionModel.fromJson(json["collection"] as Map<String, dynamic>) : null,
        data: (json["data"] as List<dynamic>).map((e) => DatumModel.fromJson(e as Map<String, dynamic>)).toList()
      );
    }

}

class CollectionModel extends CollectionEntity{
    CollectionModel({
        super.url,
        super.count,
        super.pages,
        super.total,
        super.next,
        super.prev,
        super.first,
        super.last,
    });


    factory CollectionModel.fromJson(Map<String, dynamic> json){ 
        return CollectionModel(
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

class DatumModel extends DatumEntity {
    DatumModel({
        super.id,
        super.name,
    });


    factory DatumModel.fromJson(Map<String, dynamic> json){ 
        return DatumModel(
            id: json["id"],
            name: json["name"],
        );
    }

}
