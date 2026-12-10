class ProductModel {
<<<<<<< HEAD
  String? id;
  String? sellerId;
  String? productCode;
  String? name;
  String? description;
  String? nameArabic;
  String? descriptionArabic;
  String? coverPictureUrl;
  int? price;
  int? stock;
  int? weight;
  String? color;
  int? discountPercentage;
  List<String>? categories;

  ProductModel({
    this.id,
    this.sellerId,
    this.productCode,
    this.name,
    this.description,
    this.nameArabic,
    this.descriptionArabic,
    this.coverPictureUrl,
    this.price,
    this.stock,
    this.weight,
    this.color,
    this.discountPercentage,
    this.categories,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    sellerId = json['sellerId']?.toString();
    productCode = json['productCode']?.toString();
    name = json['name']?.toString();
    description = json['description']?.toString();
    nameArabic = (json['nameArabic'] ?? json['arabicName'] ?? json['nameAr'])?.toString();
    descriptionArabic = (json['descriptionArabic'] ?? json['arabicDescription'] ?? json['descriptionAr'])?.toString();
    coverPictureUrl = json['coverPictureUrl']?.toString();
    price = (json['price'] as num?)?.toInt();
    stock = (json['stock'] as num?)?.toInt();
    weight = (json['weight'] as num?)?.toInt();
    color = json['color']?.toString();
    discountPercentage = (json['discountPercentage'] as num?)?.toInt();
    if (json['categories'] != null) {
      categories = List<String>.from(json['categories'].map((v) => v.toString()));
=======
  String? _id;
  String? _sellerId;
  String? _productCode;
  String? _name;
  String? _description;
  String? _nameArabic;
  String? _descriptionArabic;
  String? _coverPictureUrl;
  int? _price;
  int? _stock;
  int? _weight;
  String? _color;
  int? _discountPercentage;
  List<Categories>? _categories;
  List<Pictures>? _pictures;

  ProductModel(
      {String? id,
      String? sellerId,
      String? productCode,
      String? name,
      String? description,
      String? nameArabic,
      String? descriptionArabic,
      String? coverPictureUrl,
      int? price,
      int? stock,
      int? weight,
      String? color,
      int? discountPercentage,
      List<Categories>? categories,
      List<Pictures>? pictures}) {
    if (id != null) {
      this._id = id;
    }
    if (sellerId != null) {
      this._sellerId = sellerId;
    }
    if (productCode != null) {
      this._productCode = productCode;
    }
    if (name != null) {
      this._name = name;
    }
    if (description != null) {
      this._description = description;
    }
    if (nameArabic != null) {
      this._nameArabic = nameArabic;
    }
    if (descriptionArabic != null) {
      this._descriptionArabic = descriptionArabic;
    }
    if (coverPictureUrl != null) {
      this._coverPictureUrl = coverPictureUrl;
    }
    if (price != null) {
      this._price = price;
    }
    if (stock != null) {
      this._stock = stock;
    }
    if (weight != null) {
      this._weight = weight;
    }
    if (color != null) {
      this._color = color;
    }
    if (discountPercentage != null) {
      this._discountPercentage = discountPercentage;
    }
    if (categories != null) {
      this._categories = categories;
    }
    if (pictures != null) {
      this._pictures = pictures;
    }
  }

  String? get id => _id;
  set id(String? id) => _id = id;
  String? get sellerId => _sellerId;
  set sellerId(String? sellerId) => _sellerId = sellerId;
  String? get productCode => _productCode;
  set productCode(String? productCode) => _productCode = productCode;
  String? get name => _name;
  set name(String? name) => _name = name;
  String? get description => _description;
  set description(String? description) => _description = description;
  String? get nameArabic => _nameArabic;
  set nameArabic(String? nameArabic) => _nameArabic = nameArabic;
  String? get descriptionArabic => _descriptionArabic;
  set descriptionArabic(String? descriptionArabic) =>
      _descriptionArabic = descriptionArabic;
  String? get coverPictureUrl => _coverPictureUrl;
  set coverPictureUrl(String? coverPictureUrl) =>
      _coverPictureUrl = coverPictureUrl;
  int? get price => _price;
  set price(int? price) => _price = price;
  int? get stock => _stock;
  set stock(int? stock) => _stock = stock;
  int? get weight => _weight;
  set weight(int? weight) => _weight = weight;
  String? get color => _color;
  set color(String? color) => _color = color;
  int? get discountPercentage => _discountPercentage;
  set discountPercentage(int? discountPercentage) =>
      _discountPercentage = discountPercentage;
  List<Categories>? get categories => _categories;
  set categories(List<Categories>? categories) => _categories = categories;
  List<Pictures>? get pictures => _pictures;
  set pictures(List<Pictures>? pictures) => _pictures = pictures;

  ProductModel.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _sellerId = json['sellerId'];
    _productCode = json['productCode'];
    _name = json['name'];
    _description = json['description'];
    _nameArabic = json['nameArabic'];
    _descriptionArabic = json['descriptionArabic'];
    _coverPictureUrl = json['coverPictureUrl'];
    _price = json['price'];
    _stock = json['stock'];
    _weight = json['weight'];
    _color = json['color'];
    _discountPercentage = json['discountPercentage'];
    if (json['categories'] != null) {
      _categories = <Categories>[];
      json['categories'].forEach((v) {
        _categories!.add(new Categories.fromJson(v));
      });
    }
    if (json['pictures'] != null) {
      _pictures = <Pictures>[];
      json['pictures'].forEach((v) {
        _pictures!.add(new Pictures.fromJson(v));
      });
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
    }
  }

  Map<String, dynamic> toJson() {
<<<<<<< HEAD
    return {
      'sellerId': sellerId ?? "d051dbf3-f5d8-410d-0e50-08de06562562",
      'productCode': productCode ?? "PRD-${DateTime.now().millisecondsSinceEpoch}",
      'name': name,
      'description': description,
      'nameArabic': nameArabic,
      'descriptionArabic': descriptionArabic,
      'coverPictureUrl': coverPictureUrl ?? "https://images.unsplash.com/photo-1535632066927-ab7c9ab60908",
      'price': price,
      'stock': stock,
      'weight': weight ?? 150,
      'color': color ?? "Gold",
      'discountPercentage': discountPercentage ?? 0,
      'categoryIds': [], 
    };
  }
}
=======
    final Map<String, dynamic> data = {};
    data['id'] =_id;
    data['sellerId'] = _sellerId;
    data['productCode'] = _productCode;
    data['name'] = _name;
    data['description'] =_description;
    data['nameArabic'] = _nameArabic;
    data['descriptionArabic'] = _descriptionArabic;
    data['coverPictureUrl'] = _coverPictureUrl;
    data['price'] = _price;
    data['stock'] = _stock;
    data['weight'] = _weight;
    data['color'] = _color;
    data['discountPercentage'] = _discountPercentage;
    if (_categories != null) {
      data['categories'] = _categories!.map((v) => v.toJson()).toList();
    }
    if (_pictures != null) {
      data['pictures'] = _pictures!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Categories {
  String? _id;
  String? _name;

  Categories({String? id, String? name}) {
    if (id != null) {
      this._id = id;
    }
    if (name != null) {
      this._name = name;
    }
  }

  String? get id => _id;
  set id(String? id) => _id = id;
  String? get name => _name;
  set name(String? name) => _name = name;

  Categories.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this._id;
    data['name'] = this._name;
    return data;
  }
}

class Pictures {
  String? _id;
  String? _pictureUrl;

  Pictures({String? id, String? pictureUrl}) {
    if (id != null) {
      this._id = id;
    }
    if (pictureUrl != null) {
      this._pictureUrl = pictureUrl;
    }
  }

  String? get id => _id;
  set id(String? id) => _id = id;
  String? get pictureUrl => _pictureUrl;
  set pictureUrl(String? pictureUrl) => _pictureUrl = pictureUrl;

  Pictures.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _pictureUrl = json['pictureUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this._id;
    data['pictureUrl'] = this._pictureUrl;
    return data;
  }
}
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
