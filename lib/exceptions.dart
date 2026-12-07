import 'thing.dart';

/// Mère de toutes les exceptions du MUD
abstract class MudException implements Exception{
    final String message;

    MudException(this.message);

    @override
    String toString() => message;
}

class ThingNotFoundException extends MudException{
    ThingNotFoundException(Thing thing):super("$thing n'est pas dans la Box !");
}

class BoxClosedException extends MudException{
    BoxClosedException():super("La boîte est fermée !");
}

class NoRoomException extends MudException{
    NoRoomException(Thing thing):super("Pas assez de place pour $thing !");
}