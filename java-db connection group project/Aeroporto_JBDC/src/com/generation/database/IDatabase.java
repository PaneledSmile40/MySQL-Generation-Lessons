package com.generation.database;

import java.util.Map;

public interface IDatabase {

    Map<Integer,Map<String,String>> executeDQL(String query, String... parametri);
    
    Integer executeUpdate(String comando, String... parametri);

}
