 
import 'dart:developer' as developer;

void main() {
 final service=UserService();
 service.getUser("volkantolkan");
}
 
// --------MIXIN ' LER
mixin  Logger{
  void logMixer(String message){
    developer.log("[LOG] $message");
    
  }
}

mixin TimerMixin{
  void startTimer(String message){
    developer.log("[LOG] $message");
  }

}


//------INTERFACE----------------
abstract class Cacheable{
  void saveToCache(String key,dynamic value);
}

//--------BASE CLASS ----------
class BaseService {
  void connect(){
    developer.log("Sunucuya bağlanildi");
  }
}

// ---- FINAL CLASS : herşey bir arada -----------
class UserService extends BaseService 
                  with Logger,TimerMixin 
                  implements Cacheable{
   
  @override
  void saveToCache(String key, dynamic value) {
     developer.log("Cache' e kaydedildi : $key:$value");
  }

  void getUser(String message){
    developer.log("Kullanici çekiliyor.... $message");
    startTimer(message);
    connect();
    saveToCache("user",{"id":1,"name":"Volkan"});
  }
}
