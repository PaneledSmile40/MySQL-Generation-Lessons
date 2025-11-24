package com.generation.entities;

import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;

public interface IMappable {

    // fromMap
    default void fromMap(Map<String,String> map){
        for(Method m : this.getClass().getMethods()){
            
            if(m.getName().startsWith("set") && m.getParameterCount()==1){
                String nome = m.getName().substring(3);
                nome = Character.toLowerCase(nome.charAt(0)) + nome.substring(1);
                
                if(map.containsKey(nome)){
                 
                    String valore = map.get(nome);
                    
                    if(valore == null) continue;
                    String tipoParametro = m.getParameters()[0].getType().getSimpleName().toLowerCase();
                    
                    try {
                        switch (tipoParametro) {
                            case "string":
                                m.invoke(this, valore);
                            break;

                            case "double":
                           
                                if(valore != null){
                                m.invoke(this, Double.parseDouble(valore));
                                }
                            break;
                            
                            case "int":
                            case "integer":
                             if(valore != null){
                                m.invoke(this, Integer.parseInt(valore));
                            }
                            break;
                            
                            default:
                            break;
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        }
    }


    // toMap
    default Map<String,String> toMap(){
        Map<String,String> result = new HashMap<>();
        for (Method m : this.getClass().getMethods()) {
            
            if((m.getName().startsWith("get") || m.getName().startsWith("is")) &&
                !m.getName().equalsIgnoreCase("getClass") && m.getParameterCount() == 0){
                    int index = m.getName().startsWith("get")?3:2;
                    String nome = m.getName().substring(index);
                    nome = Character.toLowerCase(nome.charAt(0)) + nome.substring(1);
                    
                    try {
                        String valore = null;
                        
                        if(index == 2){
                            valore = m.invoke(this).toString().equalsIgnoreCase("true")?"1":"0";
                        
                        } else if(index == 3){
                            valore = String.valueOf(m.invoke(this));
                        }
                        result.put(nome, valore);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
        }
        return result;
    }

}

