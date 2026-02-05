import 'package:flutter/material.dart';

class Asset {
  final String name;
  final double value;
  final String type;
  final IconData icon;
  final Color color;
  final Color bgColor;
  final String trend;
  final int percent;

  Asset(this.name, this.value, this.type, this.icon, this.color, this.bgColor, this.trend, this.percent);
}

class Transaction {
  final String title;
  final double amount;
  final String date;
  final String category;
  final String type;

  Transaction(this.title, this.amount, this.date, this.category, this.type);
}