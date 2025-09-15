import 'package:flutter/material.dart';

typedef TitleExtractor<T> = String Function(T item);
typedef SubtitleExtractor<T> = String Function(T item);
typedef TrailingExtractor<T> = String Function(T item);
typedef OnTap<T> = void Function(T item);

class BusinessCard<T> extends StatelessWidget {
  final T item;
  final TitleExtractor<T> title;
  final SubtitleExtractor<T> subtitle;
  final TrailingExtractor<T>? trailing;
  final OnTap<T>? onTap;

  const BusinessCard({
    super.key,
    required this.item,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap == null ? null : () => onTap!(item),
        title: Text(title(item)),
        subtitle: Text(subtitle(item)),
        trailing: trailing == null ? null : Text(trailing!(item)),
      ),
    );
  }
}