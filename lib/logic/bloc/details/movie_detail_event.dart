// Events
abstract class DetailsEvent {}
class FetchDetailsEvent extends DetailsEvent { final int id; FetchDetailsEvent(this.id); }
