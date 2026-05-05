import 'package:flutter/material.dart';

class CategoryItem extends StatefulWidget {
    final String title;
    final IconData icon;
    final Color color;

    const CategoryItem({
        super.key,
        required this.title,
        required this.icon,
        required this.color,
    });

    @override
    State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
    @override
    Widget build(BuildContext context) {
        return Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Column(
                children: [
                    Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                        ),
                        
                        child: Icon(widget.icon, color: widget.color),
                    ),
                    
                    const SizedBox(height: 6),
                    
                    Text(widget.title, style: const TextStyle(fontSize: 12)),
                ],
            ),
        );
    }
}
