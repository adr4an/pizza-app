abstract class HomeRepository {
  
  // fetch data from db
  Stream<List<String>> fetch();

  // insert data to db
  Future<void> insert();
  
  // is data exist in db
  Future<bool> isExist();

}