class Solution {
  List<List<String>> groupAnagrams(List<String> strs) {
    Map<String,List<String>> groups = {};
    for(String word in strs){
        String key = (word.split('')..sort()).join();
        if(!groups.containsKey(key)){
            groups[key] = [];
        }
        groups[key]!.add(word);
    }
    return groups.values.toList();
  }
}