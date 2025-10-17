fun filterStrings(list: List<String>): List<String> = list.filter { it.firstOrNull()?.isUpperCase() == true }
