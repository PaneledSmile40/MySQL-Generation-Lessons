package com.generation.entities;

import java.util.Map;

public interface IFactoryEntities {
  
    Entity make(Map<String,String> map);
   
}

