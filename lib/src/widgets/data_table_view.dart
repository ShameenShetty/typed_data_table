import 'package:flutter/widgets.dart';

class TypedDataTable<T> extends StatefulWidget {
  final List<String> columns;
  final List<List<String>> data;
  final double? maxHeight;

  const TypedDataTable({
    required this.columns,
    required this.data,
    this.maxHeight,
    super.key,
  });

  @override
  State<TypedDataTable> createState() => _TypedDataTableState();
}

class _TypedDataTableState<T> extends State<TypedDataTable<T>> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // sticky table header section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: widget.columns
              .map((col) => Expanded(flex: 1, child: Text(col)))
              .toList(),
        ),

        // Table body
        SizedBox(
          height: widget.maxHeight ?? 300,
          child: ListView.builder(
            itemCount: widget.data.length,
            itemBuilder: (BuildContext ctx, int index) {
              final row = widget.data[index];

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: row
                    .map((cell) => Expanded(flex: 1, child: Text(cell)))
                    .toList(),
              );
            },
          ),
        ),
      ],
    );
  }
}
