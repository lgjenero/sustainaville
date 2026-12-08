import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/rules/heat.dart';

void main() {
  test('heat bands: cool < 25 <= warm < 50 <= hot < 75 <= burning', () {
    expect(heatBandOf(0), HeatBand.cool);
    expect(heatBandOf(24), HeatBand.cool);
    expect(heatBandOf(25), HeatBand.warm);
    expect(heatBandOf(49), HeatBand.warm);
    expect(heatBandOf(50), HeatBand.hot);
    expect(heatBandOf(74), HeatBand.hot);
    expect(heatBandOf(75), HeatBand.burning);
    expect(heatBandOf(100), HeatBand.burning);
  });
}
