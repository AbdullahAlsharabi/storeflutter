import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/product.dart';

class AppData {
  const AppData._();

  static const List<Category> categories = [
    Category(id: 'bedrooms', name: 'غرف نوم', icon: Icons.bed),
    Category(id: 'sofas', name: 'كنب ومجالس', icon: Icons.weekend),
    Category(id: 'tables', name: 'طاولات', icon: Icons.table_restaurant),
    Category(id: 'curtains', name: 'ستائر', icon: Icons.curtains),
    Category(id: 'carpets', name: 'سجاد', icon: Icons.texture),
    Category(id: 'mattresses', name: 'مراتب', icon: Icons.hotel),
  ];

  static const List<Product> products = [
    Product(
      id: 'bed-wood-luxury',
      name: 'سرير خشبي فاخر',
      categoryId: 'bedrooms',
      categoryName: 'غرف نوم',
      imageUrl:
          'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=900&q=80',
      price: 1850,
      description:
          'سرير خشبي بتصميم أنيق يناسب غرف النوم العصرية، مع هيكل قوي وتشطيب دافئ يضيف لمسة فاخرة للمكان.',
    ),
    Product(
      id: 'bedroom-set-modern',
      name: 'طقم غرفة نوم مودرن',
      categoryId: 'bedrooms',
      categoryName: 'غرف نوم',
      imageUrl:
          'https://images.unsplash.com/photo-1617103996702-96ff29b1c467?auto=format&fit=crop&w=900&q=80',
      price: 4200,
      description:
          'طقم متكامل لغرفة النوم يشمل سريرًا وخزانة وتسريحة بتصميم هادئ ومساحات تخزين عملية.',
    ),
    Product(
      id: 'gray-corner-sofa',
      name: 'كنب زاوية رمادي',
      categoryId: 'sofas',
      categoryName: 'كنب ومجالس',
      imageUrl:
          'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?auto=format&fit=crop&w=900&q=80',
      price: 2650,
      description:
          'كنب زاوية واسع ومريح بلون رمادي هادئ، مناسب لغرف المعيشة والمجالس العائلية.',
    ),
    Product(
      id: 'arabic-majlis-set',
      name: 'جلسة مجلس عائلية',
      categoryId: 'sofas',
      categoryName: 'كنب ومجالس',
      imageUrl:
          'https://images.unsplash.com/photo-1618220179428-22790b461013?auto=format&fit=crop&w=900&q=80',
      price: 3100,
      description:
          'جلسة مريحة بتفاصيل أنيقة وأقمشة سهلة التنظيف، مثالية للاستقبال والجلوس اليومي.',
    ),
    Product(
      id: 'dining-table-six',
      name: 'طاولة طعام 6 كراسي',
      categoryId: 'tables',
      categoryName: 'طاولات',
      imageUrl:
          'https://images.unsplash.com/photo-1617806118233-18e1de247200?auto=format&fit=crop&w=900&q=80',
      price: 2350,
      description:
          'طاولة طعام عملية تتسع لستة أشخاص، مناسبة للعائلات وتأتي بتصميم خشبي أنيق.',
    ),
    Product(
      id: 'coffee-table-wood',
      name: 'طاولة قهوة خشبية',
      categoryId: 'tables',
      categoryName: 'طاولات',
      imageUrl:
          'https://images.unsplash.com/photo-1533090481720-856c6e3c1fdc?auto=format&fit=crop&w=900&q=80',
      price: 720,
      description:
          'طاولة قهوة صغيرة بتصميم بسيط وسطح عملي يناسب غرف المعيشة والمساحات الصغيرة.',
    ),
    Product(
      id: 'modern-fabric-curtain',
      name: 'ستارة قماشية عصرية',
      categoryId: 'curtains',
      categoryName: 'ستائر',
      imageUrl:
          'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?auto=format&fit=crop&w=900&q=80',
      price: 390,
      description:
          'ستارة قماشية ناعمة تمنح الغرفة خصوصية وإضاءة مريحة، وتناسب الديكورات الحديثة.',
    ),
    Product(
      id: 'blackout-curtain',
      name: 'ستارة تعتيم فاخرة',
      categoryId: 'curtains',
      categoryName: 'ستائر',
      imageUrl:
          'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?auto=format&fit=crop&w=900&q=80',
      price: 520,
      description:
          'ستارة تعتيم بجودة عالية تساعد على حجب الضوء وتحسين راحة النوم في غرف النوم.',
    ),
    Product(
      id: 'turkish-carpet',
      name: 'سجادة تركية',
      categoryId: 'carpets',
      categoryName: 'سجاد',
      imageUrl:
          'https://images.unsplash.com/photo-1600166898405-da9535204843?auto=format&fit=crop&w=900&q=80',
      price: 980,
      description:
          'سجادة تركية بنقوش راقية وخامة ناعمة تضيف دفئًا وأناقة لغرفة المعيشة.',
    ),
    Product(
      id: 'living-room-carpet',
      name: 'سجادة غرفة معيشة',
      categoryId: 'carpets',
      categoryName: 'سجاد',
      imageUrl:
          'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?auto=format&fit=crop&w=900&q=80',
      price: 760,
      description:
          'سجادة متوسطة الحجم بألوان هادئة، سهلة التنظيف ومناسبة للاستخدام اليومي.',
    ),
    Product(
      id: 'medical-mattress',
      name: 'مرتبة طبية مريحة',
      categoryId: 'mattresses',
      categoryName: 'مراتب',
      imageUrl:
          'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=900&q=80',
      price: 1450,
      description:
          'مرتبة طبية داعمة للظهر مصممة لتوفير نوم مريح وتقليل الضغط أثناء النوم.',
    ),
    Product(
      id: 'hotel-mattress',
      name: 'مرتبة فندقية ناعمة',
      categoryId: 'mattresses',
      categoryName: 'مراتب',
      imageUrl:
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?auto=format&fit=crop&w=900&q=80',
      price: 1680,
      description:
          'مرتبة فندقية بطبقات مريحة وجودة عالية، مناسبة لمن يبحث عن إحساس فاخر في النوم.',
    ),
  ];
}
