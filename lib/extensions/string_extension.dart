extension StringExtension on String{
  String getLeadingLetters(){
    var list = this.split(' ');
    if(list.length == 1){
      return list[0][0].toUpperCase();
    }else if(list.length>1){
      return list.first[0].toUpperCase()+list.last[0].toUpperCase();
    }else{
      return '';
    }
  }
}