import'package:mobx/mobx.dart';
part 'counter.g.dart';
class Counter = _counter with _$Counter;
abstract class _counter with Store{
  @observable
  int count=0;

  @action
  void increment(){
    count++;
  }

  @action
  void decrement(){
    count--;

  }
}